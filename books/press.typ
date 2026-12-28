// Shared typography, navigation and page furniture for the mathematics library.
#let ink = rgb("#192D36")
#let accent = rgb("#00645F")
#let rust = rgb("#A24423")
#let muted = rgb("#486069")
#let wash = rgb("#EDF5F3")
#let rulecolor = rgb("#B9CFCC")
#let sans = ("DM Sans 9pt", "Libertinus Serif", "New Computer Modern Math")
#let serif = ("Libertinus Serif", "New Computer Modern Math", "DejaVu Sans Mono")
#let display-face = ("EB Garamond", "Libertinus Serif")
#let series = json("subjects.json")
#let site = "https://mathematics-henna.vercel.app"
#let hairline = 0.55pt + rulecolor
#let divider() = line(length: 100%, stroke: hairline)
#let subtitle(body, shade: accent) = text(font: sans, weight: 500, fill: shade, size: 0.91em, body)

#let worked(title, body) = block(width: 100%, above: 1.05em, below: 1em,
  stroke: (left: 1.7pt + accent), inset: (left: 1em, top: 0.1em, bottom: 0.1em))[
  #block(sticky: true, below: .55em)[#subtitle(title)]
  #body
]

#let idea(title, body) = block(width: 100%, above: 1em, below: 1em,
  inset: (x: 0.95em, y: 0.8em), fill: wash)[
  #block(sticky: true, below: .5em)[#subtitle(title)]
  #body
]

#let plate(body, caption) = block(width: 100%, above: 1em, below: 1em, breakable: false)[
  #set align(center)
  #body
  #block(above: .57em, width: 95%)[
    #set par(leading: .48em)
    #text(font: sans, size: .81em, fill: muted, caption)
  ]
]

#let practice(questions, answers) = [
  #block(width: 100%, sticky: true, above: 1.35em, below: .55em)[
    #metadata(answers) <book-answer>
    #divider()
    #v(.2em)
    #context {
      let n = counter(heading).get().first()
      let target = label("solutions-" + str(n))
      text(font: display-face, size: 1.42em, fill: rust)[Practice]
      h(1fr)
      link(target, text(font: sans, size: .82em, fill: accent)[
        Solutions on page #counter(page).at(target).first()
      ])
    }
  ]
  #questions
]

#let all-solutions() = context {
  let lessons = query(heading.where(level: 1)).filter(h => h.numbering != none)
  let sets = query(<book-answer>)
  if sets.len() == 0 { return }
  heading(level: 1, numbering: none)[Worked solutions]
  for (i, key) in sets.enumerate() {
    let n = i + 1
    let lesson = lessons.at(i, default: none)
    let title = if lesson != none { lesson.body } else { [Practice] }
    let target = key.location()
    [
      #block(sticky: true, width: 100%, above: .90em, below: .94em)[
        #link(target)[#text(font: sans, size: .85em, fill: muted)[Practice on page #counter(page).at(target).first()]]
        #v(.18em)
        #{
          let face = text.size
          show heading.where(level: 2): it => link(target,
            text(font: display-face, size: 1.28 * face, weight: "regular", fill: accent)[#n#h(.5em)#title])
          heading(level: 2, numbering: none, outlined: false, bookmarked: true)[#n #title]
        }
      ]#label("solutions-" + str(n))
      #key.value
    ]
  }
}

#let start(before, goal) = [
  #block(below: 1.5em)[
    #set par(leading: .52em)
    #set text(font: serif, size: 11.8pt)
    #block(below: .36em)[#subtitle[Before you begin]]
    #before
    #block(above: .92em, below: .36em)[#subtitle[What you will learn]]
    #goal
  ]
  #divider()
  #v(.3em)
  #{
    show heading.where(level: 1): it => text(font: display-face, fill: ink, size: 24pt, it.body)
    [#heading(level: 1, numbering: none, outlined: false, bookmarked: true)[Contents] <book-contents>]
  }
  #v(.35em)
  #{
    set text(font: serif, size: 12pt)
    set par(leading: .49em, spacing: .49em)
    show outline.entry: it => block(above: .74em, below: .74em, it)
    outline(title: none, depth: 1, indent: 0pt)
  }
]

#let colophon() = {
  pagebreak(weak: true)
  set text(font: serif, size: 8.25pt, fill: ink)
  set par(leading: .33em, spacing: .53em)
  let lines = read("/LICENSE").trim().split("\n\n")
  for (i, part) in lines.enumerate() {
    let plain = part.trim().replace(regex("\s+"), " ")
    if i == 0 {
      block(below: 1.2em)[
        #text(font: display-face, size: 17pt, fill: accent, part.split("\n").first())
        #v(.43em)
        #text(font: sans, size: 8.2pt, part.split("\n").last())
      ]
    } else {
      par(plain)
    }
  }
}

#let jacket(id, book, lo, hi, hook) = {
  let tint = (rgb("#AD4328"), rgb("#1F6280"), rgb("#233F8B"), rgb("#5B428B"), rgb("#116F64"),
    rgb("#9C3824"), rgb("#245E80"), rgb("#854523"), rgb("#17636C"), rgb("#4F438E"), rgb("#823954"), rgb("#225651")).at(book.group)
  set text(font: display-face, fill: ink, size: 12pt)
  set par(leading: .45em)
  block(width: 100%)[
    #box(baseline: 2.5pt, image("/public/mark.svg", height: 17pt, alt: "mathematics"))
    #h(2pt)
    #text(size: 21pt, tracking: -.04em)[mathematics]
    #h(1fr)
    #text(font: sans, size: 10pt, fill: muted, book.field)
  ]
  v(1.1em)
  divider()
  v(8mm)
  let size = if book.title.len() > 18 { 40pt } else if book.title.len() > 12 { 46pt } else { 54pt }
  block(width: 100%)[
    #set par(leading: .2em)
    #text(size: size, tracking: -.035em, book.title)
  ]
  v(3mm)
  block(width: 94%)[
    #set par(leading: .48em)
    #text(size: 16.2pt, style: "italic", fill: tint, hook)
  ]
  v(1fr)
  if "art" in sys.inputs {
    align(center, image(sys.inputs.at("art"), width: 96%, height: 87mm, fit: "contain", alt: book.title))
  } else {
    align(center, image("/public/mark.svg", width: 54mm, alt: "mathematics"))
  }
  v(1fr)
  divider()
  v(1em)
  block(width: 100%)[
    #text(size: 10pt, font: sans, fill: tint)[Ages #lo–#hi]
    #h(1fr)
    #link(site + "/read/" + id, text(font: sans, size: 10pt, fill: muted)[Online article ↗])
  ]
}

#let course(id, lo, hi, hook, body) = {
  let book = series.at(id)
  let size = if lo <= 7 { 16pt } else if lo <= 10 { 14pt } else if lo <= 13 { 12.5pt } else { 11.6pt }
  set document(title: book.title + " — mathematics", author: "mathematics", date: none,
    description: "Mathematics textbook for ages " + str(lo) + "–" + str(hi) + " with worked examples, practice and solutions.")
  set text(lang: "en", region: "US", font: serif, size: size, fill: ink)
  set page(width: 176mm, height: 250mm, margin: (x: 20mm, y: 20mm), fill: rgb("#FAF9F4"))
  jacket(id, book, lo, hi, hook)
  set page(fill: white, margin: (x: 20mm, top: 22mm, bottom: 21mm), header-ascent: 44%, footer-descent: 46%,
    header: [
      #set text(font: sans, size: 9pt, fill: muted)
      #link(site + "/read/" + id, book.title)
      #h(1fr)
      #book.field
      #v(4pt)
      #divider()
    ], footer: [
      #set text(font: sans, size: 9pt, fill: muted)
      #link(site)[#text(font: display-face, size: 12pt, tracking: -.025em)[mathematics]]
      #h(1fr)
      #link(<book-contents>)[#context counter(page).display()]
    ])
  set par(leading: .61em, spacing: .84em, justify: false)
  set enum(spacing: .63em, body-indent: .65em, numbering: n => text(font: sans, fill: accent, size: .88em)[#n.])
  set list(spacing: .54em, marker: text(fill: accent)[•])
  set table(stroke: hairline, inset: (x: .55em, y: .47em), align: horizon + center)
  show math.equation: set text(font: "New Computer Modern Math")
  show math.equation.where(block: true): set block(above: .75em, below: .75em)
  set heading(numbering: "1.1")
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    block(width: 100%, above: 0pt, below: 1.12em, sticky: true, breakable: false)[
      #set par(leading: .35em, spacing: .38em)
      #if it.numbering != none {
        text(font: sans, size: 10pt, fill: rust)[Lesson #context counter(heading).display("1")]
        v(.35em)
      }
      #text(font: display-face, size: if lo < 9 { 30pt } else { 26pt }, tracking: -.018em, it.body)
    ]
  }
  show heading.where(level: 2): it => block(width: 100%, above: 1.2em, below: .6em, sticky: true)[
    #set par(leading: .42em)
    #text(font: display-face, size: 1.38em, fill: accent, it.body)
  ]
  show heading.where(level: 3): it => block(above: 1em, below: .52em, sticky: true)[#subtitle(it.body)]
  body
  {
    set text(font: serif, size: calc.min(12.8pt, size))
    set par(leading: .52em, spacing: .67em)
    set enum(spacing: .61em)
    all-solutions()
  }
  colophon()
}
