"""Audit the reader's copy of each textbook and its navigation."""
import argparse
from collections import Counter
import gzip
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / '.venv/book-deps'))
import fitz

BOOKS = ROOT / 'books'
PUBLIC = ROOT / 'public'
ORIGIN = 'https://mathematics-henna.vercel.app'
SHELF = json.loads((BOOKS / 'subjects.json').read_text(encoding='utf-8'))


def exercises(source):
    lessons = re.split(r'(?m)^= ', source)[1:]
    counts = []
    for n, lesson in enumerate(lessons, 1):
        assert lesson.count('#practice[') == 1, f'Lesson {n} needs one exercise set'
        parts = re.split(r'(?m)^\]\s*\[', lesson.split('#practice[')[1], maxsplit=1)
        totals = [len(re.findall(r'(?m)^\+ ', block)) for block in parts]
        assert len(totals) == 2 and totals[0] == totals[1] and totals[0] >= 3, (
            f'Lesson {n} has mismatched question and answer counts {totals}')
        counts.append(totals[0])
    return counts


def audit_atlas(atlas):
    official = {i['id']: i['name'] for i in atlas['items'] if i['type'] == 'branch'}
    assert official == {slug: b['title'] for slug, b in SHELF.items()}, 'Book subjects differ from the atlas'
    fields = {}
    for group, (field, slugs) in enumerate(atlas['groups']):
        for order, slug in enumerate(slugs):
            assert slug not in fields, f'{slug} appears in two fields'
            fields[slug] = dict(field=field, group=group, order=order, title=official[slug])
    assert fields == SHELF, 'Field, position or title differs from the atlas'
    for item in atlas['items']:
        course = item.get('parent') or item['id']
        assert course in SHELF, f"No book for {item['id']}"
    print(len(fields), 'volumes cover', len(atlas['groups']), 'fields and', len(atlas['items']), 'topic links')


def read_numbering(textpage, sets, active):
    """Read the actual list numbers. A page break can split a set across pages."""
    for block in textpage.extractDICT()['blocks']:
        for line in block.get('lines', []):
            for span in line['spans']:
                if not span['font'].startswith('DMSans'):
                    continue
                label = span['text'].strip()
                if re.fullmatch(r'(Solutions|Practice) on page \d+', label):
                    active = []
                    sets.append(active)
                elif active is not None and re.fullmatch(r'\d+\.', label):
                    active.append(int(label[:-1]))
    return active


def check_solution_spacing(page):
    """Catch a tall fraction or radical touching the title of a worked solution."""
    runs = page.get_texttrace()
    boxes = page.get_bboxlog()
    for title, label in zip(runs, runs[1:]):
        if not title['font'].startswith('EBGaramond') or not label['font'].startswith('DMSans'):
            continue
        if ''.join(chr(c[0]) for c in label['chars']).strip() != '1.':
            continue
        end = title['seqno']
        bottom = boxes[end][1][3]
        # The ink boxes include a small margin. Include the rule over a square root
        # as well as the surrounding glyphs when checking the first answer line.
        for kind, rect in boxes[end + 1:]:
            if rect[1] > bottom + 36:
                break
            if kind in ('fill-text', 'fill-path', 'stroke-path'):
                assert rect[1] >= bottom, f'Solution heading too close to the answer on p{page.number + 1}'


def audit_illustrations(doc, source):
    """Match the illustrations' descriptions to the Alt entries in the PDF structure tree."""
    figures = re.findall(r'image\("\.\./art/([^"]+\.svg)"', source)
    if not figures:
        return
    captions = re.findall(
        r'image\("\.\./art/[^"]+\.svg"[^)]*?\balt:\s*("(?:\\.|[^"\\])*")', source)
    descriptions = [json.loads(caption) for caption in captions]
    assert len(descriptions) == len(figures) and all(s.strip() for s in descriptions), (
        'Every illustration needs a description')
    embedded = Counter()
    for xref in range(1, doc.xref_length()):
        kind, value = doc.xref_get_key(xref, 'Alt')
        if kind == 'string':
            embedded[value] += 1
    missing = Counter(descriptions) - embedded
    assert not missing, f'Illustration description absent from PDF: {next(iter(missing))}'


def audit_volume(slug, pdf, metadata):
    source = (BOOKS / 'text' / f'{slug}.typ').read_text(encoding='utf-8')
    # Typst interprets "<-" as a left arrow, including in inequalities such as x < -2.
    ambiguous = [i for i, line in enumerate(source.splitlines(), 1) if re.search(r'<-\d', line)]
    assert not ambiguous, f'Separate the less-than and minus signs on lines {ambiguous}'
    counts = exercises(source)
    match = re.search(r'course\.with\(\s*"([^"]+)"\s*,\s*(\d+)\s*,\s*(\d+)', source)
    assert match and match[1] == slug, 'Wrong course ID'
    ages = [int(x) for x in match.groups()[1:]]
    assert 3 <= ages[0] < ages[1] <= 100, ages
    title = SHELF[slug]['title']
    with fitz.open(pdf) as doc:
        assert doc.metadata['title'] == title + ' — mathematics', 'Wrong PDF title'
        audit_illustrations(doc, source)
        outline = doc.get_toc()
        assert outline[0] == [1, 'Contents', 2], 'Missing bookmark for contents'
        chapters = [page for level, _, page in outline[1:] if level == 1]
        assert len(chapters) == 1 + len(counts) and len(counts) >= 8, 'Incomplete course'
        assert chapters == sorted(set(chapters)), 'Lessons must start on fresh pages'
        pages = len(doc)
        if metadata is not None:
            assert metadata == dict(ages=ages, pages=pages, lessons=len(counts)), 'Stale metadata'
        assert f'Ages {ages[0]}–{ages[1]}' in doc[0].get_text(), 'Cover ages'
        assert any(link.get('uri') == ORIGIN + '/read/' + slug for link in doc[0].get_links()), 'Article link'
        assert 'Before you begin' in doc[1].get_text() and 'What you will learn' in doc[1].get_text()
        assert 'LicenseRef-MITNCNH-1.0' in doc[-1].get_text(), 'License'
        links, questions, solutions = {}, [], []
        numbering, current = [], None
        for number, page in enumerate(doc, 1):
            textpage = page.get_textpage()
            text = textpage.extractText()
            assert text.strip() and '\ufffd' not in text, f'Empty or missing text on p{number}'
            if chapters[-1] <= number < pages:
                check_solution_spacing(page)
            if number in chapters:
                current = None
            if chapters[0] <= number < pages:
                current = read_numbering(textpage, numbering, current)
            links[number] = {link['page']+1 for link in page.get_links()
                             if link['kind'] in (fitz.LINK_GOTO, fitz.LINK_NAMED) and 'page' in link}
            assert all(1 <= dst <= pages for dst in links[number]), f'Invalid link on p{number}'
            if number > 1:
                assert 2 in links[number], f'Missing return to contents on p{number}'
            questions.extend((number, int(target)) for target in re.findall(r'Solutions on page\s+(\d+)', text))
            solutions.extend((int(target), number) for target in re.findall(r'Practice on page\s+(\d+)', text))
        toc = set().union(*(links[i] for i in range(2, chapters[0])))
        assert set(chapters) <= toc, f'Missing contents links {set(chapters) - toc}'
        assert len(questions) == len(counts) and questions == solutions, 'Missing or out-of-order answers'
        assert len(numbering) == len(counts)*2, 'Missing numbered set'
        for i, count in enumerate(counts):
            expected = list(range(1, count+1))
            assert numbering[i] == expected == numbering[i+len(counts)], (
                f'Lesson {i+1} needs {expected}, got {numbering[i]} and {numbering[i+len(counts)]}')
        answer_bookmarks = outline[outline.index([1, 'Worked solutions', chapters[-1]])+1:]
        assert [p for level, _, p in answer_bookmarks if level == 2] == [p for _, p in solutions], (
            'Missing or incorrect solution bookmark')
        for i, (question, answer) in enumerate(questions):
            assert chapters[i] <= question < chapters[i+1] and answer >= chapters[-1], (
                f'Lesson {i+1} points outside the correct section')
            assert answer in links[question] and question in links[answer], (
                f'Broken return link between p{question} and p{answer}')
    return Counter(books=1, pages=pages, lessons=len(counts), exercises=sum(counts))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--proofs', action='store_true', help='Audit the local PDFs in tests/shots/books')
    parser.add_argument('slugs', nargs='*')
    args = parser.parse_args()
    atlas = json.loads(gzip.decompress((PUBLIC / 'data/atlas.bin').read_bytes()))
    audit_atlas(atlas)
    directory = ROOT / 'tests/shots/books' if args.proofs else PUBLIC / 'textbooks'
    available = {p.stem for p in directory.glob('*.pdf')}
    if not args.proofs:
        index = json.loads((directory / 'index.json').read_text(encoding='utf-8'))
        assert available == set(SHELF) == set(index), 'Missing or unexpected volume'
        manuscripts = {p.stem for p in (BOOKS / 'text').glob('*.typ')}
        assert manuscripts == set(SHELF), 'Missing or unexpected manuscript'
        figures = {p.name for p in (BOOKS / 'art').glob('*.svg')}
        referenced = {name for p in (BOOKS / 'text').glob('*.typ')
                      for name in re.findall(r'/art/([\w.-]+\.svg)', p.read_text(encoding='utf8'))}
        assert figures == referenced, f'Missing or unused figures: {figures ^ referenced}'
    slugs = args.slugs or sorted(available & SHELF.keys())
    assert slugs, 'No books to audit'
    totals = Counter()
    failed = []
    for slug in slugs:
        try:
            totals.update(audit_volume(slug, directory / (slug+'.pdf'), None if args.proofs else index[slug]))
        except Exception as err:
            print(slug, type(err).__name__, err, flush=True)
            failed.append(slug)
    print(dict(totals))
    if failed:
        raise SystemExit(f'Failed {len(failed)} textbooks')


if __name__ == '__main__':
    sys.stdout.reconfigure(encoding='utf-8')
    main()
