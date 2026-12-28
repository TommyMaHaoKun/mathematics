"""Apply reviewed Recent work records without refreshing the frozen source snapshot.

The JSON input contains complete records, keyed by their existing or new stable IDs.
Review canonical source URLs and revisions before editing the input. An existing ID
is a deliberate replacement, not a second entry. No network requests or deployment.
"""
import argparse
from datetime import date, datetime, timedelta, timezone
import gzip
import json
from pathlib import Path
import re
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[1]
UPDATES = ROOT / 'tools/recent_updates.json'
DETAIL = {'refs', 'papers', 'sections', 'pc', 'since'}
INDEX = {'id', 'date', 'name', 'desc', 'kind', 'labs', 'topic', 'link',
         'origin', 'source', 'system', 'state', 'lean', 'hasLean', 'repo'}
KINDS = {'Research', 'Formalization', 'Competition', 'Benchmark', 'Reading list'}


def today():
    return datetime.now(timezone(timedelta(hours=8))).date()


def read_data(data_dir, name):
    with gzip.open(data_dir / (name + '.bin'), 'rt', encoding='utf8') as stream:
        return json.load(stream)


def fail(condition, message):
    if not condition:
        raise ValueError(message)


def valid_pair(pair, size):
    return isinstance(pair, list) and len(pair) == size and all(
        isinstance(x, str) and x.strip() for x in pair[:2])


def normalize(record, topics, as_of):
    fail(isinstance(record, dict), 'Expected a complete record object')
    rid = record.get('id', '')
    fail(isinstance(rid, str) and re.fullmatch('[a-z0-9-]+', rid), 'Invalid record ID')
    fail(not (record.keys() - INDEX - DETAIL), f'{rid}: unknown fields')
    day = date.fromisoformat(record['date'])
    fail(day.isoformat() == record['date'] and date(2026, 6, 1) <= day <= as_of,
         f'{rid}: date outside archive window')
    fail(record.get('kind') in KINDS, f'{rid}: invalid kind')
    for field in ['name', 'desc']:
        fail(isinstance(record.get(field), str), f'{rid}: invalid {field}')
    fail(record['name'].strip(), f'{rid}: empty title')
    labs = record.get('labs', [])
    fail(isinstance(labs, list) and all(isinstance(s, str) and s.strip() for s in labs)
         and len(labs) == len(set(labs)), f'{rid}: invalid labs')
    fail(record['kind'] == 'Reading list' or (labs and record['desc'].strip()),
         f'{rid}: missing attribution or summary')
    for key in ['topic', 'link']:
        fail(not record.get(key) or record[key] in topics, f'{rid}: unknown {key}')
    for key in ['origin', 'source', 'system', 'state', 'pc', 'since']:
        fail(key not in record or isinstance(record[key], str), f'{rid}: invalid {key}')
    for key in ['hasLean', 'lean', 'repo']:
        fail(key not in record or isinstance(record[key], bool), f'{rid}: invalid {key}')
    if record.get('state'):
        # Existing UI labels confirmed/pending/disputed/retracted as Post-Cutoff.
        # Other primary-source verification belongs in the Verification section.
        fail(record['state'] in {'confirmed', 'pending', 'disputed', 'retracted'}
             and record.get('pc', '').startswith('https://postcutoff.com/'),
             f'{rid}: catalogue status requires a Post-Cutoff source')
    refs = record.get('refs', [])
    papers = record.get('papers', [])
    sections = record.get('sections', [])
    fail(isinstance(refs, list) and refs, f'{rid}: missing references')
    fail(isinstance(papers, list) and isinstance(sections, list), f'{rid}: invalid details')
    for pair, size in [(p, 2) for p in refs] + [(p, 3) for p in papers]:
        fail(valid_pair(pair, size), f'{rid}: invalid source')
        if size == 3:
            fail(isinstance(pair[2], bool), f'{rid}: invalid Lean flag')
        source = urlsplit(pair[1])
        fail(source.scheme in ('http', 'https') and source.hostname
             and not re.search(r'[\x00-\x20]', pair[1]), f'{rid}: invalid source URL')
    fail(all(valid_pair(pair, 2) for pair in sections), f'{rid}: invalid section')
    index = {k: v for k, v in record.items() if k in INDEX and v}
    detail = {k: v for k, v in record.items() if k in DETAIL}
    detail.setdefault('sections', [])
    return index, detail


def merge(works, refs, updates, topics, as_of):
    fail(isinstance(updates, list), 'Updates must be a JSON array')
    by_id = {r['id']: r for r in works}
    fail(len(by_id) == len(works) and set(by_id) == set(refs), 'Index/reference IDs differ')
    fail(sorted(r['date'] for r in works)[::-1] == [r['date'] for r in works],
         'Existing archive is not sorted by date')
    details = dict(refs)
    seen = set()
    for record in updates:
        index, detail = normalize(record, topics, as_of)
        rid = index['id']
        fail(rid not in seen, f'{rid}: duplicate update ID')
        seen.add(rid)
        by_id[rid], details[rid] = index, detail
    if not updates:
        return works, refs
    result = sorted(by_id.values(), key=lambda x: (
        x['date'], x['kind'] != 'Reading list', bool(x.get('link')),
        bool(x.get('origin')), bool(details[x['id']].get('papers'))), reverse=True)
    return result, {r['id']: details[r['id']] for r in result}


def load_updates(path=UPDATES):
    return json.loads(path.read_text(encoding='utf8'))


def encode(value):
    return gzip.compress(json.dumps(value, separators=(',', ':'), ensure_ascii=False)
                         .encode(), compresslevel=8, mtime=0)


def apply(data_dir, updates, as_of):
    works, refs = (read_data(data_dir, k) for k in ('work', 'references'))
    topics = {item['id'] for item in read_data(data_dir, 'atlas')['items']}
    new, sources = merge(works, refs, updates, topics, as_of)
    if new == works and sources == refs:
        return False
    # Generate and round-trip both files before replacing either.
    encoded = {k: encode(v) for k, v in [('work', new), ('references', sources)]}
    assert all(json.loads(gzip.decompress(encoded[k])) == v
               for k, v in [('work', new), ('references', sources)])
    for k, blob in encoded.items():
        (data_dir / (k + '.bin.pending')).write_bytes(blob)
    for k in encoded:
        (data_dir / (k + '.bin.pending')).replace(data_dir / (k + '.bin'))
    return True


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--data-dir', type=Path, default=ROOT / 'public/data')
    parser.add_argument('--updates', type=Path, default=UPDATES)
    parser.add_argument('--as-of', type=date.fromisoformat, default=today())
    args = parser.parse_args()
    if args.as_of > today():
        parser.error('An as-of date after today is only permitted in isolated testing')
    changed = apply(args.data_dir, load_updates(args.updates), args.as_of)
    print('Recent work updated.' if changed else 'No changes.')


if __name__ == '__main__':
    main()
