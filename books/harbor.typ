#import "press.typ": ink, accent, rust, muted, wash, rulecolor, sans
#let art = json("harbor.json")

#let sign(kind, length: 32pt, turn: 0, flip: false) = {
  let transform = "rotate(" + str(turn) + " 30 30)" + if flip { " translate(60 0) scale(-1 1)" } else { "" }
  let svg = "<svg viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'>" + "<g stroke='#183c46' stroke-width='2.15' stroke-linejoin='round' stroke-linecap='round' transform='" + transform + "'>" + art.at(kind) + "</g></svg>"
  image(bytes(svg), format: "svg", width: length, height: length, alt: kind)
}

#let row(kinds, size: 32pt, gap: 4pt, flip: false) = box(grid(
  columns: kinds.len(), column-gutter: gap, align: center + horizon,
  ..kinds.map(k => if k == "" { box(width: size) } else if type(k) == str { sign(k, length: size, flip: flip) } else { k })
))
#let toys(k, n, size: 32pt, gap: 4pt, flip: false) = row((k,) * n, size: size, gap: gap, flip: flip)
#let badge(n, size: 24pt) = box(width: size, height: size, fill: wash, radius: 50%, inset: 2pt,
  align(center+horizon)[#text(font: sans, fill: accent, size: size * .54, str(n))])
#let ten(n, k: "dot", size: 22pt) = table(
  columns: 5, stroke: .85pt + muted, inset: 2.8pt, align: center + horizon,
  ..range(10).map(i => if i < n { sign(k, length: size) } else { box(width: size, height: size) })
)
#let scatter(w, h, items, width: 90%, background: "", desc: "Objects to count") = {
  let parts = items.map(obj => {
    let (kind, x, y, scale, ..rest) = obj
    let turn = rest.at(0,default: 0)
    "<g transform='translate(" + str(x) + " " + str(y) + ") scale(" + str(scale) + ") rotate(" + str(turn) + " 30 30)'>" + art.at(kind) + "</g>"
  })
  let svg = "<svg viewBox='0 0 " + str(w) + " " + str(h) + "' xmlns='http://www.w3.org/2000/svg'>" + background + "<g stroke='#183c46' stroke-width='2.15' stroke-linejoin='round' stroke-linecap='round'>" + parts.join("") + "</g></svg>"
  image(bytes(svg), format: "svg", width: width, alt: desc)
}
#let marks(n) = {
  let group(m) = {
    let strokes = range(calc.min(4,m)).map(i => {
      let x = str(5 + i * 10)
      "<path d='M" + x + " 4v32'/>"
    }).join("")
    if m == 5 {strokes += "<path d='M1 32L39 7' stroke='#a24423'/>"}
    let svg = "<svg viewBox='0 0 41 40' xmlns='http://www.w3.org/2000/svg'><g stroke='#00645f' stroke-width='3.4' stroke-linecap='round'>" + strokes + "</g></svg>"
    image(bytes(svg), format: "svg", width: 39pt, height: 38pt, alt: str(m)+" tally marks")
  }
  box(grid(columns: calc.ceil(n/5), column-gutter: 8pt,
    ..range(0, n, step: 5).map(i => group(calc.min(5, n - i)))))
}
#let pair(a, b, gap: 18pt) = grid(columns: 2, gutter: gap, align: center + horizon, a, b)
#let track(nums, width: 93%, dots: (), color: accent) = {
  let len = nums.len()
  let dx = 100% / (len - 1)
  block(width: width, height: 36pt, inset: (x: 8pt, top: 8pt))[
    #line(length: 100%, stroke: 1.2pt + ink)
    #for (i, n) in nums.enumerate() {
      let x = i * dx
      place(top + left, dx: x, dy: -5pt, line(angle: 90deg, length: 10pt,stroke: 1.1pt + ink))
      if i in dots {
        place(top + left, dx: x - 4.5pt, dy: -4.5pt, circle(radius: 4.5pt, fill: color))
      }
      place(top + left, dx: x - 16pt, dy: 10pt, box(width: 32pt, align(center, text(font: sans, size: 11.8pt, fill: if i in dots {color} else {ink}, str(n)))))
    }
  ]
}
#let graphic(w, h, d, alt, width: 96%) = {
  let svg = ("<svg viewBox='0 0 " + str(w) + " " + str(h) + "' xmlns='http://www.w3.org/2000/svg'>" +
    "<g stroke='#193946' stroke-width='2.2' stroke-linecap='round' stroke-linejoin='round' fill='none'>" +
    d + "</g></svg>")
  image(bytes(svg), format: "svg", width: width, alt: alt)
}
