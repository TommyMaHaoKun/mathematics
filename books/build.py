"""Typeset one volume for review, or release the complete collection."""
import argparse
from io import BytesIO
import json
import os
from pathlib import Path
import re
import sys

BOOKS = Path(__file__).resolve().parent
ROOT = BOOKS.parent
WORK = ROOT / '.venv'
sys.path.insert(0, str(WORK / 'book-deps'))
import fitz
import typst
from covers import cover
from fontTools.ttLib import TTFont

SHELF = json.loads((BOOKS/'subjects.json').read_text(encoding='utf8'))
PRESS_FONTS = WORK / 'textbook-fonts'
SCRATCH = ROOT / 'tests/shots/books'
PUBLISHED = ROOT / 'public/textbooks'
META = re.compile(r'#show:\s*course\.with\(\s*"([^"]+)"\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*\[([^\n]*)\]\s*\)')


def fonts():
    PRESS_FONTS.mkdir(exist_ok=True, parents=True)
    for source in (ROOT/'public').glob('*.woff2'):
        dest = PRESS_FONTS / (source.stem + '.ttf')
        with TTFont(str(source), recalcTimestamp=False) as font:
            font.flavor = None
            buf = BytesIO()
            font.save(buf)
        data = buf.getvalue()
        if dest.exists() and dest.read_bytes() == data:
            continue
        tmp = dest.with_suffix('.%s.tmp' % os.getpid())
        tmp.write_bytes(data)
        tmp.replace(dest)


def inspect_pdf(slug, doc, source):
    info = SHELF[slug]
    toc = doc.get_toc()
    chapters = [row for row in toc if row[0] == 1 and row[1] != 'Contents']
    lessons = len(chapters)-1
    if not chapters or chapters[-1][1] != 'Worked solutions':
        raise ValueError('Missing solutions section')
    if source.count('#practice[') != lessons:
        raise ValueError('Expected one #practice per chapter')
    words = len(re.findall(r"\b[a-zA-Z][a-zA-Z’'-]+\b", source))
    warns = []
    for n,p in enumerate(doc,1):
        body = [b for b in p.get_text('blocks') if b[3] > 45 and b[1] < 661 and b[6] == 0]
        for x0,y0,x1,y1,text,*_ in body:
            if x0 < 48 or x1 > p.rect.width - 48:
                warns.append(f'p{n} wide text ({x0:.1f}–{x1:.1f} pt) {text[:45].strip()!r}')
        if n>1 and not body:
            warns.append(f'p{n} no text')
        if body and n>2 and n<len(doc) and max(b[3] for b in body)<185:
            warns.append(f'p{n} sparse, check flow')
    if info['title'] not in doc.metadata.get('title',''):
        raise ValueError('Unexpected PDF title')
    return lessons,words,warns


def build(slug, release=False):
    source = BOOKS/'text'/f'{slug}.typ'
    raw = source.read_text(encoding='utf8')
    match = META.search(raw)
    if not match or match.group(1) != slug:
        raise ValueError(f'Check #show: course.with("{slug}", age, age, [question])')
    _,lo,hi,_ = match.groups()
    fields = {}
    art = WORK / 'jackets' / (slug+'.svg')
    art.parent.mkdir(parents=True,exist_ok=True)
    art.write_text(cover(slug),encoding='utf8')
    fields['art'] = '/' + art.relative_to(ROOT).as_posix()
    pdf, warnings = typst.compile_with_warnings(str(source), root=str(ROOT), sys_inputs=fields,
        font_paths=[str(PRESS_FONTS)], ignore_system_fonts=True, timestamp=0)
    SCRATCH.mkdir(parents=True,exist_ok=True)
    (SCRATCH/f'{slug}.pdf').write_bytes(pdf)
    with fitz.open(stream=pdf, filetype='pdf') as doc:
        lessons,words,issues = inspect_pdf(slug, doc, raw)
        pages = len(doc)
    print(f'{slug} | ages {lo}–{hi} | {lessons} lessons | {pages} pages | {words} source words | {len(pdf)//1024} KiB',flush=True)
    for warning in warnings[:10]:
        print(getattr(warning,'diagnostic',str(warning)))
    for issue in issues[:35]:
        print(' ',issue)
    if release and (warnings or lessons<8 or not 3<=int(lo)<int(hi)<=100):
        raise ValueError('Review this volume before release')
    return dict(ages=[int(lo),int(hi)],pages=pages,lessons=lessons)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument('--check', action='store_true', help='Build specified or existing volumes in tests/shots/books')
    mode.add_argument('--publish', action='store_true', help='Require the entire series and refresh public files')
    parser.add_argument('volumes', nargs='*')
    args = parser.parse_args()
    if args.publish and args.volumes:
        parser.error('Publish the whole series together.')
    slugs = args.volumes or [s for s in SHELF if args.publish or (BOOKS/'text'/f'{s}.typ').exists()]
    fonts()
    results = {}
    failed = []
    for slug in slugs:
        try:
            results[slug] = build(slug, args.publish)
        except typst.TypstError as exc:
            print(slug, exc.diagnostic)
            failed.append(slug)
        except (ValueError, OSError, KeyError) as exc:
            print(slug, exc)
            failed.append(slug)
    if failed:
        print('Check:', ', '.join(failed))
        sys.exit(1)
    if args.publish:
        PUBLISHED.mkdir(exist_ok=True)
        for s in results:
            name = s+'.pdf'
            (PUBLISHED/name).write_bytes((SCRATCH/name).read_bytes())
        (PUBLISHED/'index.json').write_bytes((json.dumps(results,ensure_ascii=False,indent=2)+'\n').encode('utf8'))
    print(len(results),'books,',sum(x['pages'] for x in results.values()),'pages,',
          sum(x['lessons'] for x in results.values()),'lessons')


if __name__=='__main__':
    sys.stdout.reconfigure(encoding='utf-8')
    main()
