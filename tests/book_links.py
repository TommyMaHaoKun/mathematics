"""Read textbook metadata, follow subject links and compare real downloads to the built PDFs."""
import json
from preview import base, end, errors, goto, p, q, root, size

books = root / 'public/textbooks'
index = json.loads((books / 'index.json').read_text(encoding='utf-8'))
p.set_default_timeout(20000)


def check(path, volume, *, child='', save=False):
    goto(path)
    filename = f'{volume}.pdf'
    meta = index[volume]
    anchor = q(f'a.volume-link[download="{filename}"]')
    anchor.first.wait_for(state='visible')
    assert anchor.count() == 1 and anchor.get_attribute('href') == '/textbooks/' + filename, path
    if child:
        assert child + ' textbook PDF' in anchor.text_content(), path
    assert p.evaluate('document.documentElement.scrollWidth - innerWidth') <= 1, path
    assert anchor.evaluate('a=>a.scrollWidth<=a.clientWidth+1 && a.scrollHeight<=a.clientHeight+1'), path
    p.wait_for_function('name=>document.querySelector("[download=\\""+name+"\\"]").title.includes(" lessons")', arg=filename)
    title = anchor.get_attribute('title')
    ages = 'Ages ' + '–'.join(map(str, meta['ages']))
    assert anchor.get_attribute('aria-label') == title
    assert ages in title and f"{meta['lessons']} lessons" in title and f"{meta['pages']} pages" in title, path
    if path.startswith(('/read/', '/recent/', '/research/')):
        assert anchor.locator('small').inner_text() == f"{ages} · {meta['pages']} pages", path
        assert anchor.evaluate("""a => {
            const box = a.getBoundingClientRect()
            const text = a.querySelector('span').getBoundingClientRect()
            return text.top >= box.top - 1 && text.bottom <= box.bottom + 1
        }"""), f'Text outside download target on {path}'
    if save:
        url = p.url
        anchor.scroll_into_view_if_needed()
        position = '() => [scrollY, document.querySelector(".topic-list")?.scrollTop, history.length]'
        before = p.evaluate(position)
        with p.expect_download() as event:
            anchor.click()
        download = event.value
        assert download.suggested_filename == filename, download.suggested_filename
        assert download.path().read_bytes() == (books / filename).read_bytes(), download.url
        assert url == p.url, 'The download replaced the current article'
        assert p.evaluate(position) == before, f'The download changed the reading position on {path}'
        download.delete()


def check_tree():
    goto('/tree/counting')
    p.wait_for_function('document.querySelector(".volume-link").title.includes(" lessons")')
    # Follow the field and subject links in place, including the last subject in each field.
    linked = p.evaluate("""() => {
        const visit = href => document.querySelector('a.twig[href="'+href+'"]').click()
        const paths = selector => Array.from(document.querySelectorAll(selector), a => a.pathname)
        const books = {}
        for (const path of paths('.field')) {
            visit(path)
            for (const topic of paths('.subject')) {
                visit(topic)
                const anchor = document.querySelector('a.volume-link')
                const id = topic.split('/').at(-1)
                const box = anchor.getBoundingClientRect()
                if (anchor.download !== id + '.pdf' || anchor.pathname !== '/textbooks/'+id+'.pdf' ||
                    box.left < -1 || box.right > innerWidth + 1 || !box.width || !box.height ||
                    !anchor.title.includes(document.querySelector('h1').innerText)) throw Error(topic)
                books[id] = anchor.title
            }
        }
        return books
    }""")
    assert set(linked) == set(index), set(linked) ^ set(index)
    assert not p.evaluate("""performance.getEntriesByType("resource")
        .some(resource => new URL(resource.name).pathname.endsWith(".pdf"))"""), (
        'Opening a subject should not fetch a book until its link is activated')
    for slug, title in linked.items():
        assert f"{index[slug]['pages']} pages" in title, slug
    print('All', len(index), 'tree downloads at width', p.viewport_size['width'])


try:
    for width in (1366, 900, 390, 320):
        size(width, 844)
        check('/tree/counting', 'counting', save=width == 1366)
        check('/read/pythagorean-theorem', 'pythagorean-theorem')
        check('/read/algebraic-variety', 'algebraic-geometry', child='Algebraic geometry', save=width == 900)
        check('/path/euler-lagrange-equation', 'calculus-of-variations',
              child='Calculus of variations', save=width == 900)
        check('/network/beta-finance', 'statistics', child='Statistics', save=width == 390)
        check('/read/beta-finance', 'statistics', child='Statistics', save=width == 320)
        if width in (1366, 320):
            check_tree()
        print('Book links passed at width', width)
    size(1152)
    check('/recent/openai-386', 'algebraic-number-theory', child='Algebraic number theory')
    check('/research/42A38', 'fourier-analysis', child='Fourier analysis')
    check('/read/logic', 'logic', save=True)
    # A slow metadata response must leave the link and the current topic filter usable.
    pending = []
    p.route('**/textbooks/index.json', lambda route: pending.append(route))
    p.goto(base + '/read/beta-finance', wait_until='domcontentloaded')
    anchor = q('.volume-link')
    anchor.wait_for(state='visible')
    assert len(pending) == 1 and anchor.inner_text() == 'Statistics textbook PDF'
    assert anchor.get_attribute('download') == 'statistics.pdf'
    q('.directory .filter').fill('beta finance')
    anchor.focus()
    pending.pop().fulfill(json=index)
    q('.volume-link small').wait_for()
    assert anchor.evaluate('a => a === document.activeElement')
    assert q('.directory .filter').input_value() == 'beta finance'
    assert q('.topic-link:visible').count() == 1
    p.unroute('**/textbooks/index.json')
    p.route('**/textbooks/index.json', lambda route: route.fulfill(json={'counting': {'ages': None}}))
    goto('/read/counting')
    assert q('a.volume-link').get_attribute('href') == '/textbooks/counting.pdf'
    assert q('a.volume-link').text_content() == 'Textbook PDF'
    assert not errors, errors
finally:
    end()
print('Verified article, tree, prerequisite, network, recent work and research links on', base)
