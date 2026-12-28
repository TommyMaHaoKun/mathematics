"""Test post-snapshot editorial updates and browser rendering in a scratch copy only."""
from datetime import date, timedelta
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from recent_updates import apply, read_data, today

AS_OF = today() + timedelta(days=1)
FIXTURE_ID = 'local-rollover-fixture-42qyz'
FIXTURE = dict(id=FIXTURE_ID, date=AS_OF.isoformat(), labs=['OpenAI'],
               name='Rollover fixture 42qyz', desc='Synthetic local test only.',
               kind='Research', origin='OpenAI mathematics collection', source='OpenAI',
               refs=[['Local test reference', 'https://example.invalid/test']],
               papers=[['Synthetic manuscript 42qyz', 'https://example.invalid/paper', False]],
               sections=[['Verification', 'Not a real result.']])
BROWSER = """
from preview import *
goto('/recent')
assert q('.report').first.get_attribute('href') == '/recent/local-rollover-fixture-42qyz'
q('select[aria-label="All organizations"]').select_option('OpenAI')
q('select[aria-label="All types"]').select_option('company')
q('input[aria-label="Search recent work"]').fill('Synthetic manuscript 42qyz')
assert q('.report').count() == 1
q('.report').first.click()
wait()
assert p.url.endswith('local-rollover-fixture-42qyz?q=Synthetic+manuscript+42qyz&org=OpenAI&type=company')
assert 'Not a real result.' in q('.work-text').inner_text()
assert q('.work-text .sources a[href="https://example.invalid/test"]').count() == 1
assert q('.work-text .sources a[href="https://example.invalid/paper"]').count() == 1
goto('/recent/openai-386')
assert 'Birch' in p.title()
end()
assert not errors, errors
print('Future-dated list, search, source links and detail passed.')
"""


def hashes(data_dir):
    return [hashlib.sha1((data_dir / (k + '.bin')).read_bytes()).hexdigest()
            for k in ('work', 'references')]


def records(data_dir):
    return {w['id']: {**w, **refs[w['id']]} for refs in [read_data(data_dir, 'references')]
            for w in read_data(data_dir, 'work')}


def run(stage, args):
    env = os.environ.copy()
    env.pop('TARGET_URL', None)
    subprocess.run([sys.executable, *args], cwd=stage, env=env, check=True)


def main():
    original = ROOT / 'public/data'
    before = hashes(original)
    baseline = records(original)
    assert FIXTURE_ID not in baseline
    with tempfile.TemporaryDirectory(prefix='recent-rollover-') as tmp:
        stage = Path(tmp)
        for folder in ('public', 'tools', 'tests', 'api'):
            shutil.copytree(ROOT / folder, stage / folder,
                            ignore=shutil.ignore_patterns('__pycache__', 'shots', 'textbooks'))
        shutil.copy2(ROOT / 'mathtext.py', stage)
        # Recent pages load the textbook index for site-wide search. The PDF
        # payloads themselves are not used by this test.
        index = ROOT / 'public/textbooks/index.json'
        if index.exists():
            (stage / 'public/textbooks').mkdir()
            shutil.copy2(index, stage / 'public/textbooks/index.json')
        for folder in ('source/recent', 'source/deps/papers'):
            shutil.copytree(ROOT / folder, stage / folder)
        data = stage / 'public/data'
        synthetic_updates = [FIXTURE]
        # Apply in isolation. Never modify the live source or deploy the fixture.
        assert apply(data, synthetic_updates, AS_OF)
        after = records(data)
        assert set(after) == set(baseline) | {FIXTURE_ID}
        assert all(after[k] == v for k, v in baseline.items())
        first = hashes(data)
        assert not apply(data, synthetic_updates, AS_OF)
        assert hashes(data) == first
        try:
            apply(data, [FIXTURE, FIXTURE], AS_OF)
        except ValueError:
            pass
        else:
            raise AssertionError('Duplicate update was accepted')
        assert hashes(data) == first
        try:
            apply(data, synthetic_updates, AS_OF - timedelta(days=1))
        except ValueError:
            pass
        else:
            raise AssertionError('Future date was accepted before the as-of date')
        assert hashes(data) == first
        # Simulate an existing record revision without a second stable ID.
        modified = dict(FIXTURE, desc='Synthetic updated test record.')
        assert apply(data, [modified], AS_OF)
        assert records(data)[FIXTURE_ID]['desc'] == modified['desc']
        assert set(records(data)) == set(after)
        assert apply(data, synthetic_updates, AS_OF)
        # Verify a full snapshot rebuild preserves the incremental addition.
        ledger_path = stage / 'tools/recent_updates.json'
        ledger = json.loads(ledger_path.read_text(encoding='utf8'))
        ledger_path.write_text(json.dumps(ledger + synthetic_updates),
                                                       encoding='utf8')
        common = ("import sys,runpy; from datetime import date; "
                  "sys.path.insert(0,'tools'); import recent_updates; "
                  f"recent_updates.today=lambda: date.fromisoformat('{AS_OF.isoformat()}'); ")
        run(stage, ['-c', common + "runpy.run_path('tools/recent.py',run_name='__main__')"])
        assert records(data) == after
        run(stage, ['-c', common + "runpy.run_path('tests/archive_audit.py',run_name='__main__')"])
        (stage / 'tests/rollover_browser.py').write_text(BROWSER, encoding='utf8')
        run(stage, ['tests/recent.py'])
        run(stage, ['tests/rollover_browser.py'])
    assert hashes(original) == before
    print('Rollover, rebuild, revision and idempotence checks passed; live data unchanged.')


if __name__ == '__main__':
    main()
