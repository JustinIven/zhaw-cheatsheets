#import "../circuitDiagram.typ": *

// Digital signals are given by their start level and the times at which they toggle
#let _level(init, edges, t) = calc.odd(init + edges.filter(e => e <= t).len())
#let _trace(y, label, init, edges, end, sx, color: blue, h: 0.26) = {
  import cetz.draw: *
  let level = init
  let pts = ((0, y + h * level),)
  for e in edges {
    pts.push((sx * e, y + h * level))
    level = 1 - level
    pts.push((sx * e, y + h * level))
  }
  pts.push((sx * end, y + h * level))
  line((0, y), (sx * end, y), stroke: 0.3pt + gray)
  line(..pts, stroke: 0.8pt + color)
  content((0, y + h / 2), _lbl(label), anchor: "east", padding: 0.08)
}

#let _fullAdder = cetz.canvas({
  import cetz.draw: *
  let wire(..pts) = line(..pts, stroke: _wire)
  wire((0.3, 2.52), (1.36, 2.52))
  wire((0.3, 2.28), (1.36, 2.28))
  wire((0.3, 1.98), (2.75, 1.98), (2.75, 2.28), (3.06, 2.28))
  wire((1.8, 2.4), (2.4, 2.4), (2.4, 2.52), (3.06, 2.52))
  wire((3.5, 2.4), (5.4, 2.4))
  wire((2.55, 1.98), (2.55, 1.62), (3, 1.62))
  wire((2.2, 2.4), (2.2, 1.38), (3, 1.38))
  wire((0.95, 2.28), (0.95, 0.92), (3, 0.92))
  wire((0.7, 2.52), (0.7, 0.68), (3, 0.68))
  wire((3.5, 1.5), (3.8, 1.5), (3.8, 1.27), (4.16, 1.27))
  wire((3.5, 0.8), (3.8, 0.8), (3.8, 1.03), (4.16, 1.03))
  wire((4.6, 1.15), (5.4, 1.15))
  _gate((1.3, 2.4), "xor")
  _gate((3, 2.4), "xor")
  _gate((3, 1.5), "and")
  _gate((3, 0.8), "and")
  _gate((4.1, 1.15), "or")
  for p in ((0.7, 2.52), (0.95, 2.28), (2.2, 2.4), (2.55, 1.98)) { _node(p) }
  for (y, l) in ((2.52, $A$), (2.28, $B$), (1.98, $C_"in"$)) { content((0.3, y), _lbl(l), anchor: "east", padding: 0.05) }
  for (y, l) in ((2.4, $S$), (1.15, $C_"out"$)) { content((5.4, y), _lbl(l), anchor: "west", padding: 0.05) }
})

#let _glitchCircuit = cetz.canvas({
  import cetz.draw: *
  line((0, 0.62), (1.66, 0.62), stroke: _wire)
  line((0.25, 0.62), (0.25, 0), (0.5, 0), stroke: _wire)
  line((0.98, 0), (1.3, 0), (1.3, 0.38), (1.66, 0.38), stroke: _wire)
  line((2.18, 0.5), (2.5, 0.5), stroke: _wire)
  _gate((0.5, 0), "not")
  _gate((1.6, 0.5), "xnor")
  _node((0.25, 0.62))
  content((0, 0.62), _lbl[CLK], anchor: "east", padding: 0.05)
  content((1.2, 0.62), _lbl($A$), anchor: "south", padding: 0.05)
  content((1.3, 0.1), _lbl($B$), anchor: "west", padding: 0.05)
  content((2.5, 0.5), _lbl($Q$), anchor: "west", padding: 0.05)
})
#let _glitchTiming = cetz.canvas({
  import cetz.draw: *
  let (sx, d, end) = (0.68, 0.25, 4.6)
  let edges = (1, 2, 3, 4)
  _trace(0.9, $A$, 0, edges, end, sx)
  _trace(0.45, $B$, 1, edges.map(e => e + d), end, sx)
  _trace(0, $Q$, 0, edges.map(e => (e, e + d)).flatten(), end, sx, color: red)
  for x in (1, 1 + d) { line((sx * x, -0.12), (sx * x, 1.25), stroke: _dash) }
  content((sx * (1 + d / 2), -0.1), _lbl($t_"pd"$), anchor: "north", padding: 0.03)
  content((sx * 3.1, -0.1), _lbl(text(red)[Glitches]), anchor: "north", padding: 0.03)
})

#let _balanced = cetz.canvas({
  import cetz.draw: *
  let wire(..pts) = line(..pts, stroke: _wire)
  wire((0.3, 1.75), (3, 1.75), (3, 0.77), (3.4, 0.77))
  wire((0.3, 1.1), (1.5, 1.1), (1.5, 0.53), (2.06, 0.53))
  wire((0.3, 0.41), (0.66, 0.41))
  wire((0.3, 0.17), (0.66, 0.17))
  wire((1.1, 0.29), (2.06, 0.29))
  wire((2.5, 0.41), (3, 0.41), (3, 0.53), (3.4, 0.53))
  wire((3.9, 0.65), (4.3, 0.65))
  _gate((0.6, 1.75), "not")
  _gate((2, 1.75), "not")
  _gate((0.6, 1.1), "buffer")
  _gate((0.6, 0.29), "or")
  _gate((2, 0.41), "or")
  _gate((3.4, 0.65), "and")
  for (y, l) in ((1.75, $A$), (1.1, $B$), (0.41, $C$), (0.17, $D$)) { content((0.3, y), _lbl(l), anchor: "east", padding: 0.05) }
  content((1.5, 0.29), _lbl($X$), anchor: "north", padding: 0.05)
  content((2.75, 0.41), _lbl($Y$), anchor: "north", padding: 0.05)
  content((4.3, 0.65), _lbl[out], anchor: "west", padding: 0.05)
})

// Eye diagram: all three-bit sequences overlaid, bit changes at 0.3 and 1.3 periods
#let _eye = cetz.canvas({
  import cetz.draw: *
  let (sx, sy) = (2.5, 1.2)
  let step(u) = if u <= 0 { 0 } else { 1 - calc.exp(-u / 0.13) * (1 - 0.35 * calc.sin(u * 2400deg)) }
  for bits in range(8) {
    let (a, b, c) = (calc.rem(bits, 2), calc.rem(calc.quo(bits, 2), 2), calc.quo(bits, 4))
    for jitter in (-0.03, 0.02) {
      let f(t) = a + (b - a) * step(t - 0.3 - jitter) + (c - b) * step(t - 1.3 - jitter)
      line(..range(121).map(i => (sx * i / 60, sy * f(i / 60))), stroke: 0.35pt + gray.darken(20%))
    }
  }
  let both = (start: "stealth", end: "stealth", fill: blue, scale: 0.3)
  let (l, r, m) = (0.52, 1.3, 0.91)
  line(..((l, 0.5), (0.72, 0.9), (1.18, 0.9), (r, 0.5), (1.18, 0.1), (0.72, 0.1)).map(((x, y)) => (sx * x, sy * y)), close: true, stroke: 0.7pt + blue)
  line((sx * m, sy * 0.1), (sx * m, sy * 0.9), stroke: 0.6pt + blue, mark: both)
  content((sx * m, sy * 0.5), _lbl(text(blue)[Augen-\ höhe]), anchor: "west", padding: 0.06)
  for x in (l, r) { line((sx * x, sy * 0.5), (sx * x, -0.25), stroke: _dash) }
  line((sx * l, -0.2), (sx * r, -0.2), stroke: 0.6pt + blue, mark: both)
  content((sx * m, -0.2), _lbl(text(blue)[Augenweite]), anchor: "north", padding: 0.05)
  content((0, 0), _lbl[0], anchor: "east", padding: 0.08)
  content((0, sy), _lbl[1], anchor: "east", padding: 0.08)
})

#let _srCircuit = cetz.canvas({
  import cetz.draw: *
  let wire(..pts) = line(..pts, stroke: _wire)
  wire((0.2, 1.47), (0.86, 1.47))
  wire((0.2, 0.23), (0.86, 0.23))
  wire((1.38, 1.35), (2, 1.35))
  wire((1.38, 0.35), (2, 0.35))
  wire((1.7, 1.35), (1.7, 1.02), (0.55, 0.68), (0.55, 0.47), (0.86, 0.47))
  wire((1.7, 0.35), (1.7, 0.68), (0.55, 1.02), (0.55, 1.23), (0.86, 1.23))
  _gate((0.8, 1.35), "nor")
  _gate((0.8, 0.35), "nor")
  _node((1.7, 1.35))
  _node((1.7, 0.35))
  for (x, y, l, a) in ((0.2, 1.47, $S$, "east"), (0.2, 0.23, $R$, "east"), (2, 1.35, $overline(Q)$, "west"), (2, 0.35, $Q$, "west")) {
    content((x, y), _lbl(l), anchor: a, padding: 0.05)
  }
})
// Flip-flop box with lower left corner p; inputs from top to bottom, "clk" draws the clock triangle
#let _flipflop(p, ..inputs) = {
  import cetz.draw: *
  let (x, y) = p
  let names = inputs.pos()
  rect(p, (x + 0.75, y + 0.9), fill: white, stroke: 0.6pt)
  for (i, name) in names.enumerate() {
    let py = y + 0.72 - 0.54 * i / (names.len() - 1)
    line((x - 0.2, py), (x, py), stroke: _wire)
    if name == "clk" {
      line((x, py + 0.08), (x + 0.14, py), (x, py - 0.08), stroke: 0.6pt)
    } else {
      content((x, py), _lbl(name), anchor: "west", padding: 0.05)
    }
  }
  for (py, name) in ((0.72, $Q$), (0.18, $overline(Q)$)) {
    line((x + 0.75, y + py), (x + 0.95, y + py), stroke: _wire)
    content((x + 0.75, y + py), _lbl(name), anchor: "east", padding: 0.05)
  }
}
#let _symbol(..inputs) = cetz.canvas(_flipflop((0, 0), ..inputs))
#let _truth(columns, ..cells) = table(columns: columns, align: center, inset: 2.5pt, ..cells)

#let _dTiming = cetz.canvas({
  import cetz.draw: *
  let (sx, end) = (0.62, 9.2)
  let clk = range(1, 10)
  let d = (0.5, 2.4, 3.4, 4.3, 4.6, 6.2)
  let rising = clk.filter(calc.odd)
  let q = ()
  let state = false
  for t in rising {
    if _level(0, d, t) != state {
      state = not state
      q.push(t)
    }
  }
  _trace(0.9, [CLK], 0, clk, end, sx, color: black)
  _trace(0.45, $D$, 0, d, end, sx)
  _trace(0, $Q$, 0, q, end, sx, color: red)
  for t in rising { line((sx * t, -0.05), (sx * t, 1.25), stroke: _dash) }
})

#let _counter = cetz.canvas({
  import cetz.draw: *
  for i in range(3) {
    let x = 2 * i
    _flipflop((x, 0), $J$, "clk", $K$)
    for y in (0.72, 0.18) { content((x - 0.2, y), _lbl[1], anchor: "east", padding: 0.04) }
    if i < 2 { line((x + 0.95, 0.72), (x + 1.2, 0.72), (x + 1.2, 0.45), (x + 1.8, 0.45), stroke: _wire) }
    line((x + 0.95, 0.18), (x + 0.95, -0.2), stroke: _wire)
    content((x + 0.95, -0.2), _lbl($b_#i$), anchor: "north", padding: 0.04)
  }
  line((-0.5, 0.45), (-0.2, 0.45), stroke: _wire)
  content((-0.5, 0.45), _lbl[CLK], anchor: "east", padding: 0.04)
})
#let _counterTiming = cetz.canvas({
  import cetz.draw: *
  let (sx, end) = (0.6, 9.6)
  _trace(1.35, [CLK], 0, range(1, 10).map(k => (k, k + 0.5)).flatten(), end, sx, color: black)
  for i in range(3) {
    _trace(0.9 - 0.45 * i, $b_#i$, 0, range(1, 10).filter(k => calc.rem(k, calc.pow(2, i)) == 0), end, sx)
  }
  for k in range(10) { content((sx * (k + 0.5), -0.02), _lbl[#calc.rem(k, 8)], anchor: "north", padding: 0.05) }
})

= Digitale Schaltungen

== Logikgatter
#block(breakable: false, table(
  columns: (auto, 1fr, auto, auto),
  align: center + horizon,
  inset: 4pt,
  [], [*IEC* / *US-Symbol*], [$Y =$], [*mit Kreis*],
  [*AND*], _symbols("and"), $A and B$, [NAND],
  [*OR*], _symbols("or"), $A or B$, [NOR],
  [*XOR*], _symbols("xor"), $A xor B$, [XNOR],
))
#block(breakable: false, table(
  columns: (1fr, 1fr) + (auto,) * 6,
  align: center,
  inset: (x: 4pt, y: 3.5pt),
  [$A$], [$B$], [*AND*], [*OR*], [*XOR*], [*NAND*], [*NOR*], [*XNOR*],
  [0], [0], [0], [0], [0], [1], [1], [1],
  [0], [1], [0], [1], [1], [1], [0], [0],
  [1], [0], [0], [1], [1], [1], [0], [0],
  [1], [1], [1], [1], [0], [0], [0], [1],
))
- *Kreis* an einem Anschluss = invertiert (NOT)
- *XOR* (im Skript $underline(or)$): 1, wenn Eingänge verschieden; $A xor 0 = A$, #box($A xor 1 = overline(A)$). Verkettet: 1 bei ungerader Anzahl Einsen (Parität)

== Schaltnetz analysieren
- *Schaltnetz:* ohne Rückkopplung, Ausgang hängt nur von den aktuellen Eingängen ab
- *Schaltwerk:* mit Rückkopplung → kann speichern (Flipflop)
+ Alle Ein- und Ausgänge benennen
+ *Hilfsvariablen* ($X, Y, ...$) für jeden inneren Knoten einführen, Formel je Gatter aufschreiben
+ Wahrheitstabelle: $n$ Eingänge → $2^n$ Zeilen; zuerst Hilfsvariablen, dann Ausgänge
+ Zeitverlauf: pro Bitdauer $T$ den Ausgang ablesen
#_formula(
  $T = 1 / f$,
  [$T$ [s]: Pulsdauer (1 Bit)],
  [$f$ [Hz]: Bitrate, 10 ns ↔ 100 MHz],
)
- *Vorsätze:* #box($"m" 10^(-3)$), #box($"µ" 10^(-6)$), #box($"n" 10^(-9)$), #box($"p" 10^(-12)$), #box($"f" 10^(-15)$); #box($"k" 10^3$), #box($"M" 10^6$), #box($"G" 10^9$), #box($"T" 10^12$), #box($"P" 10^15$)

== Addierer
#_formula(
  $S = A xor B, quad C_"out" = A and B$,
  [*Halbaddierer:* 2 Bits],
  [$S$: Summe, $C$: Übertrag],
)
*Volladdierer* (mit Übertrag $C_"in"$ der vorherigen Stelle):
#block(fill: _hl, inset: 5pt, radius: 2pt, width: 100%, above: 0.6em, breakable: false)[
  $ S &= A xor B xor C_"in" \
    C_"out" &= (A and B) or (C_"in" and (A xor B)) $
]
#align(center, _fullAdder)
#block(breakable: false, table(
  columns: (1fr, auto, auto, auto, auto),
  align: center,
  inset: 3.5pt,
  [Anzahl Einsen in $A, B, C_"in"$], [0], [1], [2], [3],
  [$C_"out" thin S$ (binär)], [0 0], [0 1], [1 0], [1 1],
))
- *$n$-Bit-Addierer:* $n$ Volladdierer verketten, $C_"out"$ → $C_"in"$ der nächsten Stelle, erstes $C_"in" = 0$. Resultat hat $n + 1$ Bits

== Laufzeit und reale Signale
#_formula(
  $t_"tot" = sum_"Pfad" t_"pd", quad f_"max" approx 1 / t_"tot"$,
  [$t_"pd"$ [s]: Gatterlaufzeit],
  [längster Pfad zählt],
)
- *$n$-Bit-Addierer*, gleiches $t_"pd"$ je Gatter: #box($t_"tot" = (2n + 1) thin t_"pd"$) (Übertrag durch alle Stufen)
- *Parasitäres $R$, $C$:* Flanke folgt der Ladekurve mit $tau = R C$, stabil nach ca. $5 tau$. Schneller: kleinere Transistoren → kleineres $R$ und $C$
- *Parasitäres $L$* (Leitung) mit Gate-$C$: Schwingkreis, Flanke überlagert mit $T_(L C) = 2 pi sqrt(L C)$
- *Cross talk:* Signal koppelt in Nachbarleitung ein; bei steilen Flanken wirken Leitungen als Antennen
- *Logikfamilien* ($U_B$, $t_"pd"$, Leistung verschieden): schneller → meist mehr Leistung (CMOS 35~ns, 10~nW; ECL 1.5~ns, 35~mW)

== Glitches
Kurzzeitig falscher Ausgang, weil Signale über *verschieden lange Pfade* zu verschiedenen Zeiten am Gatter ankommen. Ideal wäre hier immer $Q = 0$:
#block(breakable: false, grid(
  columns: (1fr, auto),
  align: center + horizon,
  _glitchCircuit, _glitchTiming,
))

=== Glitch-Free-Design
- *Gleiche Laufzeiten:* Puffer oder Inverterpaare in kürzere Pfade einbauen, Logik bleibt gleich (hier alle Pfade $3 thin t_"pd"$):
#align(center, _balanced)
- *Getaktet:* D-Flipflops übernehmen Signale erst an der Taktflanke, wenn alle stabil sind. Alle parallelen Pfade brauchen gleich viele Flipflops, da jedes um einen Takt verzögert

== Augendiagramm
Viele Bits eines Signals übereinandergelegt (Oszilloskop):
#align(center, _eye)
- *Auge* = Bereich ohne Signalverläufe; Bit wird in der Mitte abgelesen
- *Weit offen:* 0 und 1 sicher unterscheidbar. *Fast geschlossen* (Laufzeitunterschiede, Glitches, Rauschen): Bitfehler

== Flipflops (1-Bit-Speicher)
#block(breakable: false, table(
  columns: (1fr, 1fr, 1fr),
  align: center + horizon,
  inset: (x: 2pt, y: 4pt),
  [*SR* (RS)], [*JK*], [*D*],
  _symbol($S$, $R$), _symbol($J$, "clk", $K$), _symbol($D$, "clk"),
  _truth(3, $S$, $R$, $Q_"next"$, [0], [0], $Q$, [1], [0], [1], [0], [1], [0], [1], [1], [verboten]),
  _truth(4, $J$, $K$, $gt.closed$, $Q_"next"$, [0], [0], [↑], $Q$, [1], [0], [↑], [1], [0], [1], [↑], [0], [1], [1], [↑], $overline(Q)$),
  _truth(3, $D$, $gt.closed$, $Q_"next"$, [0], [↑], [0], [1], [↑], [1], [X], [sonst], $Q$),
  [ohne Takt, reagiert sofort], [$J$: set, $K$: reset \ beide 1: wechselt], [übernimmt $D$ an der Flanke],
))
- *$gt.closed$ Clock-Eingang:* JK und D ändern $Q$ *nur bei steigender Flanke* (↑). Bei 0, 1 und fallender Flanke bleibt $Q$. X = egal

#block(breakable: false, grid(
  columns: (auto, 1fr),
  column-gutter: 8pt,
  align: horizon,
  _srCircuit,
  [
    *SR aus zwei NOR:* Rückkopplung speichert.
    - $S = 1$ setzt $Q = 1$
    - $R = 1$ setzt $Q = 0$
    - $S = R = 1$ verboten: #box($Q = overline(Q) = 0$)
  ],
))

*D-Flipflop im Zeitverlauf:* $D$ nur an den gestrichelten Flanken ablesen, dazwischen ist $D$ egal:
#align(center, _dTiming)

== Asynchronzähler
JK-Flipflops mit $J = K = 1$ wechseln bei jeder steigenden Flanke → jede Stufe *halbiert die Frequenz*:
#_formula(
  $f_n = f_"CLK" / 2^n$,
  [$f_n$ [Hz]: Frequenz nach $n$ Stufen],
  [$n$ Flipflops zählen $0$ bis $2^n - 1$],
)
#align(center, _counter)
#align(center, _counterTiming)
- Takt der nächsten Stufe von $Q$, Zählbit $b_i = overline(Q)_i$: $b_(i+1)$ wechselt, wenn $b_i$ von 1 auf 0 fällt. Bits an $Q$ abgelesen zählen rückwärts
- *Asynchron:* Stufen schalten nacheinander (je $t_"pd"$ später)
- Gleich mit D-Flipflop: $overline(Q)$ auf $D$ zurückführen
