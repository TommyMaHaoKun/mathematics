# Editing the mathematics textbooks

Each subject in the [atlas](../public/data/atlas.bin) has an English course. A subject and its subtopics share one PDF. The website uses the subject ID as the filename and reads age ranges, page counts and lesson counts from `public/textbooks/index.json`.

## Prepare a proof

From the repository root, install the book dependencies in a Python environment. The Typst binding includes the compiler and math fonts. The press converts the site’s WOFF2 files locally. Typesetting works offline after installation.

```powershell
python -m pip install -r books/requirements.txt
python books/build.py --check counting fractions
python tests/textbooks.py --proofs counting fractions
```

Open the results in `tests/shots/books/`. Omit the subject IDs to typeset all available manuscripts. The press uses `.venv/` for intermediate fonts and generated cover drawings.

## Write a lesson

Match the name of the file in `text/` to the ID in [subjects.json](subjects.json). Select a reading age, then state the skills readers need and what they will learn to do. Age determines the body type size. A reader’s prior knowledge guides the mathematical starting point.

A manuscript begins with the shared stylesheet, a cover question and an introduction. Keep each of these declarations on a single line.

```typ
#import "../press.typ": *
#show: course.with("addition", 6, 8, [How many seats will two teams need if they all sit together?])
#start[You can count to twenty.][Find a total and check it by counting in a different order.]

= Two teams meet

There are three players on the blue team. Their coach takes a seat beside them.

#worked[Seats for the blue team][
  Start with three players. Count one more for the coach. They need $3 + 1 = 4$ seats.
]

#practice[
+ Two players and a coach arrive for the red team. How many seats do they need?
+ How many seats do both teams need in all?
+ One row has six seats. How many more do you need?
][
+ Count on one from two. The red team needs three seats.
+ Start at four and count on three more. Five, six, seven. They need seven seats.
+ Six seats are ready. One more makes seven, so bring one seat.
]
```

Use one level-one heading for each lesson. Work from something the reader can already do toward a fresh question. Give young readers things to touch, draw, count and compare. For a proof, state the hypotheses, explain how to find the key step and test what happens when a hypothesis changes. End the course with a problem that asks the reader to choose and combine methods.

- Put examples and proofs in `#worked[title][body]` and central ideas in `#idea[title][body]`. Use `#plate[figure][caption]` to keep an illustration or table with its explanation.
- Keep vector illustrations in `art/` with a subject prefix. Provide meaningful alternative text and label axes and units. [harbor.typ](harbor.typ) provides counting objects, tally marks and other early-years materials. [covers.py](covers.py) draws the jackets.
- End each lesson with a single `#practice[questions][solutions]`. Use one line beginning with `+ ` for each numbered item. Put the separator `][` on a new line. Give both lists the same order. Show how to obtain the answers.
- [press.typ](press.typ) generates bookmarks, a linked contents page, two-way links between practice and solutions, and the [license](../LICENSE). Page numbers return to the contents.
- Check the typeset mathematics. In Typst, `$5! = 120$` needs a space between the factorial and the equals sign. In `$a_n (x)$`, the space ends the subscript before the function argument. Write `$x < -2$` with a space before the minus sign so the inequality stays intact.

## Publish the series

Read each changed proof, solve its problems independently and inspect the diagrams, table widths, line breaks, page turns and worked solutions. Check that every exercise has the information it needs on the page or in the preceding lesson.

```powershell
python books/build.py --publish
python tests/textbooks.py
python -m pip install -r requirements.txt playwright
python -m playwright install chromium
python tests/book_links.py
```

The release build compiles the whole series before writing PDFs and their metadata to `public/textbooks/`. The PDF audit checks the atlas mapping, illustrations and their embedded descriptions, age bands, numbered exercise pairs, bookmarks and return links. The browser test follows the tree, exercises the article and related views at different screen widths and compares downloads with local files. It also checks reading position and keyboard focus when book details arrive slowly. Set `TARGET_URL` to test a deployed site.

Keep the affected manuscripts, artwork, generated PDFs and metadata together in the same revision. Vercel serves the checked-in files directly.
