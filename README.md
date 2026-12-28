# mathematics

[Open mathematics](https://mathematics-henna.vercel.app/) · [Interface inventory](Interface.md)

## License

The original code, illustrations and original writing in this project use the [MIT No Claude No Huawei License, MITNCNH-1.0](LICENSE) (`LicenseRef-MITNCNH-1.0`). The [published license](https://mathematics-henna.vercel.app/LICENSE.txt) is included with the site.

Third-party materials retain their own licenses. These include the Wikipedia adaptations under CC BY-SA 4.0, MSC2020 classifications under CC BY-NC-SA 4.0, Post-Cutoff records under CC BY 4.0, manuscript metadata and research materials under their applicable source licenses, and fonts under the SIL Open Font License. See [Sources](https://mathematics-henna.vercel.app/credits) and the credits on each article for details.

## Run locally

Use Python 3.9 or later in the project root. The checked-in web files are ready to serve.

```powershell
python -m pip install -r requirements.txt
python tools/serve.py
```

Open [localhost](http://127.0.0.1:4371/). Set a different port with `python tools/serve.py 4400`. Modern browsers provide SVG, MathML and gzip decompression.

## Read and edit the collection

- `public/main.js` provides URL routing, search, reading, graph navigation and dated notices. `public/figures.js` draws the diagrams and interactive examples. `public/style.css` contains the responsive layout and typography.
- `tools/subjects.txt` groups branches under field headings. The seven pipe-delimited columns contain the source title, displayed name, MSC area, prerequisites, related subjects, summary and child topics. Separate multiple items within a column with a semicolon.
- `tools/prerequisites.txt` maps earlier subjects on the left to dependent concepts on the right. Term matches provide additional connections. Only declared prerequisites define a study path.
- `tools/essays.json` contains the individually written proofs and dated research notes. Each record has a stable identifier, a parent in the tree, sections and references. Use primary sources and state the reported status of research results. Review dated notices in `public/main.js` alongside the corresponding essay.
- `source/msc.tsv` supplies the [MSC2020](https://msc2020.org/) directory. The research directory and the topic index are separate collections. See [Sources](https://mathematics-henna.vercel.app/credits) for attribution and licenses.

## Data pipeline

The repository includes the generated articles, search indexes and site assets. Raw source caches stay on the editorial workstation. A fresh checkout can run and deploy directly. Rebuilding the collection requires the original data snapshot in `source/`. Use `python tools/collect.py core` to add missing branch sources or `python tools/collect.py theorems more` for subject lists. Collection uses the network and keeps existing cached files.

To rebuild from the local source snapshot, run the following from the project root.

```powershell
npm ci --prefix source
python tools/build.py
python tools/extend.py
python tests/audit.py
```

Run `python tools/expand.py` between the two build steps to fetch additional static sections for short entries and selected topics. Review the audit totals and source credits before publishing.

The generated files in `public/data/` are gzip-compressed UTF-8 JSON. The atlas records point to numbered article and supplement files. The browser shows the stored introduction first. For entries without stored sections or a custom essay, `api/sections.py` looks up the topic ID in the atlas, requests the corresponding [MediaWiki article](https://www.mediawiki.org/wiki/API:REST_API/Reference#Get_HTML) and extracts sections with `mathtext.py`. The result is cached on Vercel. If there are no usable sections or the source is unavailable, the introduction and its source link stay visible.

## Verify

```powershell
python -m pip install playwright
python -m playwright install chromium
python tests/audit.py
python tests/smoke.py
python tests/sections.py
```

The audit checks entry IDs, parent links, data files, prerequisite cycles, embedded markup and MSC codes. Browser checks cover navigation, deep links, search, proof pages, interactive figures and five viewport widths. The sections test requires an internet connection.

## Recent work

The release snapshot spans June through December 2026. The archive uses a separate index and bibliography. Each record has its own link under `/recent/`. Company filters include independent uses of a model. The Company releases filter selects the publishing organizations. Reading lists are indexed separately from individual records. Author credit and proof status can differ between a source paper and its formalization.

The source snapshot lives in `source/recent/`. It includes the [OpenAI index](https://github.com/openai/math/blob/main/CONTENTS.md), the catalogue from [Post-Cutoff](https://github.com/icyklop/ai-math-catalogue), the [June Erdős archive](https://github.com/teorth/erdosproblems/wiki/AI-contributions-to-Erd%C5%91s-problems), repository lists and institutional announcements. The [Sources page](https://mathematics-henna.vercel.app/credits) gives attribution and licenses.

The archive builder and source audit use the local snapshot outside Git. The browser tests work from a fresh checkout. To reproduce the archive on the editorial workstation, use these commands.

```powershell
python -m pip install --target source/deps/papers pylatexenc==2.10
python tools/recent.py
python tests/archive_audit.py
python tests/recent.py
```

The original June–December 2026 release snapshot is frozen; its historical cutoff remains December 27. For subsequent releases, keep complete, independently reviewed records in `tools/recent_updates.json` (a JSON array keyed by stable record IDs). Reuse an ID for a correction or substantial revision; check primary manuscript URLs, author and organization attribution, dates, and proof status before editing. An existing ID in the updates is a deliberate replacement. Review the current archive before applying changes.

Apply incremental records without the source cache using `python tools/recent_updates.py`. Use `--data-dir` and `--updates` to work on a staging copy. The full builder also merges these editorial records before emitting the archive, so rebuilding the historical snapshot preserves later work. Both indexes must agree and an identical update must be a no-op. The source audit uses the current Shanghai date; when adding OpenAI manuscript paths, refresh the corresponding preprint tree together with the verified records so the source audit can still check those paths.

On the editorial workstation, run `python tests/recent_updates.py` to exercise a future date, a revision, a full rebuild, the list, search, and detail in a temporary local copy. The synthetic test is never added to the published archive.

## Publish and check Vercel

Push changes to [the GitHub repository](https://github.com/TommyMaHaoKun/mathematics). The Vercel project tracks `main` for production. Include changes to generated files under `public/data/` in the same commit as their corresponding content changes.

The production project is `mathematics`. A release consists of `public/`, `api/sections.py`, `mathtext.py`, `requirements.txt` and `vercel.json`. The configuration maps deep links to the document shell and includes the topic registry with the [Python function](https://vercel.com/docs/functions/runtimes/python). Keep raw source caches and editorial files outside the published files.

After publishing, run the browser tests and the public file comparison against the production alias.

```powershell
$env:TARGET_URL = 'https://mathematics-henna.vercel.app'
python tests/published.py
python tests/recent.py
python tests/sections.py
python tests/smoke.py
Remove-Item Env:TARGET_URL
```

