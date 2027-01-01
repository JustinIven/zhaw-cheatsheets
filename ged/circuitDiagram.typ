// Shared helpers for circuit diagrams, plots and highlighted formulas.

#import "@preview/cetz:0.4.2"

#let _lbl(body) = text(6.5pt, body)
#let _wire = 0.5pt + black
#let _hl = blue.lighten(92%)
#let _tip(color, scale: 0.4) = (end: "stealth", fill: color, scale: scale)

#let _res(p, horizontal: false) = {
  import cetz.draw: *
  let (w, h) = if horizontal { (0.25, 0.1) } else { (0.1, 0.25) }
  let (x, y) = p
  rect((x - w, y - h), (x + w, y + h), fill: white, stroke: 0.6pt)
}
#let _src(p) = {
  import cetz.draw: *
  let (x, y) = p
  circle(p, radius: 0.2, fill: white, stroke: 0.6pt)
  line((x, y - 0.2), (x, y + 0.2), stroke: _wire)
}
#let _node(p) = cetz.draw.circle(p, radius: 0.05, fill: black, stroke: none)
// Voltage arrow (blue) and current arrow on a wire (red)
#let _u(from, to, label, side) = {
  import cetz.draw: *
  line(from, to, stroke: 0.7pt + blue, mark: _tip(blue))
  content((from, 50%, to), _lbl(text(blue, label)), anchor: side, padding: 0.06)
}
#let _i(from, to, label, side) = {
  import cetz.draw: *
  line(from, to, stroke: 0.7pt + red, mark: _tip(red))
  content((from, 50%, to), _lbl(text(red, label)), anchor: side, padding: 0.08)
}
#let _mesh(p, label) = {
  import cetz.draw: *
  let (r, start) = (0.24, 120deg)
  arc((p.at(0) + r * calc.cos(start), p.at(1) + r * calc.sin(start)), start: start, delta: 300deg, radius: r, stroke: 0.6pt + gray, mark: _tip(gray))
  content(p, _lbl(text(gray.darken(40%), label)))
}

#let _cap(p, horizontal: false) = {
  import cetz.draw: *
  let (x, y) = p
  let (g, w) = (0.05, 0.2)
  if horizontal {
    rect((x - g, y - w), (x + g, y + w), fill: white, stroke: none)
    for s in (-g, g) { line((x + s, y - w), (x + s, y + w), stroke: 1pt) }
  } else {
    rect((x - w, y - g), (x + w, y + g), fill: white, stroke: none)
    for s in (-g, g) { line((x - w, y + s), (x + w, y + s), stroke: 1pt) }
  }
}
#let _coil(p) = {
  import cetz.draw: *
  let (x, y) = p
  rect((x - 0.1, y - 0.25), (x + 0.1, y + 0.25), fill: black, stroke: 0.6pt)
}
#let _acSrc(p) = {
  import cetz.draw: *
  let (x, y) = p
  circle(p, radius: 0.2, fill: white, stroke: 0.6pt)
  line(..range(0, 21).map(i => (x - 0.12 + 0.012 * i, y + 0.06 * calc.sin(i * 18deg))), stroke: 0.6pt)
}

#let _axes(w, h, x, y) = {
  import cetz.draw: *
  line((0, 0), (w, 0), stroke: _wire, mark: _tip(black))
  line((0, 0), (0, h), stroke: _wire, mark: _tip(black))
  content((w, 0), _lbl(x), anchor: "south-east", padding: 0.1)
  content((0, h), _lbl(y), anchor: "west", padding: 0.1)
}
#let _dash = (paint: gray, dash: "dashed", thickness: 0.4pt)
// Graph of f on [0, b], scaled by sx and sy
#let _curve(f, b, sx, sy, color: blue, n: 60) = cetz.draw.line(
  ..range(n + 1).map(i => (sx * b * i / n, sy * f(b * i / n))),
  stroke: 0.8pt + color,
)

// Highlighted formula with its quantities and units next to it
#let _formula(eq, ..units) = block(breakable: false, above: 0.8em, below: 0.8em, grid(
  columns: (auto, 1fr),
  column-gutter: 8pt,
  align: horizon,
  box(fill: _hl, inset: 5pt, radius: 2pt, math.equation(block: false, math.display(eq))),
  stack(spacing: 0.5em, ..units),
))

// Logic gates: p is the left edge at mid height, body is 0.5 x 0.5, inputs at y +- 0.12
#let _bubble(p) = cetz.draw.circle(p, radius: 0.045, fill: white, stroke: 0.6pt)
#let _inverting = ("not", "nand", "nor", "xnor")
#let _gate(p, kind) = {
  import cetz.draw: *
  let (x, y) = p
  let s = 0.6pt
  if kind in ("not", "buffer") {
    line((x, y - 0.25), (x, y + 0.25), (x + 0.4, y), close: true, fill: white, stroke: s)
  } else if kind in ("and", "nand") {
    line((x + 0.25, y - 0.25), (x, y - 0.25), (x, y + 0.25), (x + 0.25, y + 0.25), stroke: s)
    arc((x + 0.25, y - 0.25), start: -90deg, delta: 180deg, radius: 0.25, stroke: s)
  } else {
    bezier((x, y - 0.25), (x, y + 0.25), (x + 0.16, y), stroke: s)
    bezier((x, y - 0.25), (x + 0.5, y), (x + 0.35, y - 0.25), stroke: s)
    bezier((x, y + 0.25), (x + 0.5, y), (x + 0.35, y + 0.25), stroke: s)
    if kind in ("xor", "xnor") { bezier((x - 0.07, y - 0.25), (x - 0.07, y + 0.25), (x + 0.09, y), stroke: s) }
  }
  if kind in _inverting { _bubble((x + if kind == "not" { 0.445 } else { 0.545 }, y)) }
}
// IEC symbol (left) and US symbol (right)
#let _symbols(kind) = cetz.canvas({
  import cetz.draw: *
  let inputs = if kind == "not" { (0,) } else { (-0.12, 0.12) }
  let leads(x, inset, end) = {
    for y in inputs { line((x - 0.18, y), (x + inset, y), stroke: _wire) }
    line((x + end, 0), (x + end + 0.25, 0), stroke: _wire)
  }
  leads(0, 0, 0.42)
  rect((0, -0.25), (0.42, 0.25), stroke: 0.6pt)
  if kind in _inverting { _bubble((0.465, 0)) }
  let label = ("not": $1$, "and": $\&$, nand: $\&$, "or": $>= 1$, nor: $>= 1$, xor: $= 1$, xnor: $= 1$)
  content((0.21, 0.05), _lbl(label.at(kind)))
  leads(1.2, if kind in ("or", "nor", "xor", "xnor") { 0.06 } else { 0 }, if kind == "not" { 0.4 } else { 0.5 })
  _gate((1.2, 0), kind)
})

// Vector perpendicular to the page: dot = towards the viewer, cross = away
#let _perp(p, towards, color: black, r: 0.09) = {
  import cetz.draw: *
  let (x, y) = p
  circle(p, radius: r, fill: white, stroke: 0.5pt + color)
  if towards {
    circle(p, radius: 0.025, fill: color, stroke: none)
  } else {
    let d = r * 0.7
    for s in (-1, 1) { line((x - d, y - s * d), (x + d, y + s * d), stroke: 0.5pt + color) }
  }
}
#let _vec(from, to, label, side, color) = {
  import cetz.draw: *
  line(from, to, stroke: 0.8pt + color, mark: _tip(color))
  content(to, _lbl(text(color, label)), anchor: side, padding: 0.06)
}
// Field line with an arrow head in the middle
#let _flow(pts, color: blue, at: 0.5) = {
  import cetz.draw: *
  line(..pts, stroke: 0.5pt + color)
  let i = calc.max(1, int(pts.len() * at))
  line(pts.at(i - 1), pts.at(i), stroke: 0.5pt + color, mark: _tip(color, scale: 0.3))
}
#let _charge(p, positive) = {
  import cetz.draw: *
  circle(p, radius: 0.12, fill: if positive { red.lighten(50%) } else { blue.lighten(50%) }, stroke: 0.5pt)
  content(p, text(6pt, if positive { $+$ } else { $-$ }))
}
