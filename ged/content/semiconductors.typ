#import "../circuitDiagram.typ": *

#let _ground(p) = {
  import cetz.draw: *
  let (x, y) = p
  for (i, w) in (0.14, 0.09, 0.04).enumerate() {
    line((x - w, y - 0.05 * i), (x + w, y - 0.05 * i), stroke: 0.7pt)
  }
}
// Enhancement MOSFET, 0.6 high; drain-source line at p, gate lead ends 0.5 left of it
#let _fet(p, kind) = {
  import cetz.draw: *
  let (x, y) = p
  let c = x - 0.2
  let source = if kind == "n" { -1 } else { 1 }
  line((x - 0.5, y), (x - 0.28, y), stroke: _wire)
  line((x - 0.28, y - 0.2), (x - 0.28, y + 0.2), stroke: 0.8pt)
  for d in (-0.17, 0, 0.17) { line((c, y + d - 0.06), (c, y + d + 0.06), stroke: 0.8pt) }
  for s in (-1, 1) { line((c, y + s * 0.17), (x, y + s * 0.17), (x, y + s * 0.3), stroke: _wire) }
  line((x, y), (x, y + source * 0.17), stroke: _wire)
  if kind == "n" {
    line((x, y), (c, y), stroke: _wire, mark: _tip(black))
  } else {
    line((c, y), (x, y), stroke: _wire, mark: _tip(black))
  }
}

#let _fetSymbol(kind) = cetz.canvas({
  import cetz.draw: *
  _fet((0, 0), kind)
  content((-0.5, 0), _lbl[Gate], anchor: "east", padding: 0.05)
  let (top, bottom) = if kind == "n" { ([Drain], [Source]) } else { ([Source], [Drain]) }
  content((0, 0.3), _lbl(top), anchor: "south", padding: 0.05)
  content((0, -0.3), _lbl(bottom), anchor: "north", padding: 0.05)
  _i((0.2, 0.25), (0.2, -0.25), $I$, "west")
})

// pn junction with depletion zone of half width d
#let _junction(d, left, right, current: false) = cetz.canvas({
  import cetz.draw: *
  let (w, h) = (1.05, 0.6)
  rect((-w, 0), (0, h), fill: orange.lighten(80%), stroke: none)
  rect((0, 0), (w, h), fill: blue.lighten(80%), stroke: none)
  rect((-d, 0), (d, h), fill: luma(200), stroke: none)
  rect((-w, 0), (w, h), stroke: 0.6pt)
  line((0, 0), (0, h), stroke: _dash)
  for (s, sign, name) in ((-1, $+$, [p]), (1, $-$, [n])) {
    for (x, y) in ((0.92, 0.15), (0.78, 0.44), (0.62, 0.17), (0.48, 0.42), (0.3, 0.16), (0.17, 0.42)) {
      if x > d + 0.07 { content((s * x, y), text(5.5pt, sign)) }
    }
    line((s * w, h / 2), (s * (w + 0.18), h / 2), stroke: _wire)
    content((s * w / 2, h), _lbl(name), anchor: "south", padding: 0.05)
  }
  content((-w - 0.18, h / 2), left, anchor: "east", padding: 0.03)
  content((w + 0.18, h / 2), right, anchor: "west", padding: 0.03)
  if current { _i((-0.4, -0.15), (0.4, -0.15), $I$, "north") }
})
#let _diode = box(baseline: 20%, cetz.canvas({
  import cetz.draw: *
  line((-0.4, 0), (0.4, 0), stroke: _wire)
  line((-0.12, -0.12), (-0.12, 0.12), (0.1, 0), close: true, fill: white, stroke: 0.6pt)
  line((0.1, -0.12), (0.1, 0.12), stroke: 0.8pt)
  content((-0.4, 0), _lbl[p], anchor: "east", padding: 0.05)
  content((0.4, 0), _lbl[n], anchor: "west", padding: 0.05)
}))

#let _openDrain = cetz.canvas({
  import cetz.draw: *
  line((1, 2.1), (1, 0.95), stroke: _wire)
  line((1, 1.1), (1.5, 1.1), stroke: _wire)
  _res((1, 1.6))
  content((1.1, 1.6), _lbl($R_"PU"$), anchor: "west", padding: 0.04)
  _fet((1, 0.65), "n")
  line((1, 0.35), (1, 0.2), stroke: _wire)
  _ground((1, 0.2))
  _node((1, 1.1))
  content((1, 2.1), _lbl($+U_B$), anchor: "south", padding: 0.05)
  content((0.5, 0.65), _lbl[In], anchor: "east", padding: 0.05)
  content((1.5, 1.1), _lbl[Out], anchor: "west", padding: 0.05)
})
#let _pushPull = cetz.canvas({
  import cetz.draw: *
  line((1, 2.1), (1, 1.85), stroke: _wire)
  line((1, 1.25), (1, 0.95), stroke: _wire)
  line((1, 1.1), (1.5, 1.1), stroke: _wire)
  _fet((1, 1.55), "p")
  _fet((1, 0.65), "n")
  line((0.5, 1.55), (0.5, 0.65), stroke: _wire)
  line((0.5, 1.1), (0.25, 1.1), stroke: _wire)
  line((1, 0.35), (1, 0.2), stroke: _wire)
  _ground((1, 0.2))
  _node((1, 1.1))
  _node((0.5, 1.1))
  content((1, 2.1), _lbl($+U_B$), anchor: "south", padding: 0.05)
  content((0.25, 1.1), _lbl[In], anchor: "east", padding: 0.05)
  content((1.5, 1.1), _lbl[Out], anchor: "west", padding: 0.05)
})

#let _nand = cetz.canvas({
  import cetz.draw: *
  line((0.85, 2.6), (0.85, 2.7), (1.85, 2.7), (1.85, 2.6), stroke: _wire)
  line((1.35, 2.7), (1.35, 2.8), stroke: _wire)
  line((0.85, 2), (0.85, 1.85), (2.2, 1.85), stroke: _wire)
  line((1.85, 2), (1.85, 1.65), stroke: _wire)
  line((1.85, 1.05), (1.85, 0.9), stroke: _wire)
  _fet((0.85, 2.3), "p")
  _fet((1.85, 2.3), "p")
  _fet((1.85, 1.35), "n")
  _fet((1.85, 0.6), "n")
  _ground((1.85, 0.3))
  line((0, 1.35), (1.35, 1.35), (1.35, 2.3), stroke: _wire)
  line((0, 0.6), (1.35, 0.6), stroke: _wire)
  line((0.35, 0.6), (0.35, 2.3), stroke: _wire)
  for p in ((1.35, 2.7), (1.85, 1.85), (1.35, 1.35), (0.35, 0.6)) { _node(p) }
  content((1.35, 2.8), _lbl($+U_B$), anchor: "south", padding: 0.04)
  content((0, 1.35), _lbl($A$), anchor: "east", padding: 0.04)
  content((0, 0.6), _lbl($B$), anchor: "east", padding: 0.04)
  content((2.2, 1.85), _lbl($Y$), anchor: "west", padding: 0.04)
})
#let _nor = cetz.canvas({
  import cetz.draw: *
  line((1.85, 2.6), (1.85, 2.8), stroke: _wire)
  line((1.85, 2), (1.85, 1.85), stroke: _wire)
  line((1.85, 1.25), (1.85, 0.9), stroke: _wire)
  line((0.85, 0.9), (0.85, 1.05), (2.2, 1.05), stroke: _wire)
  _fet((1.85, 2.3), "p")
  _fet((1.85, 1.55), "p")
  _fet((0.85, 0.6), "n")
  _fet((1.85, 0.6), "n")
  _ground((0.85, 0.3))
  _ground((1.85, 0.3))
  line((0, 2.3), (1.35, 2.3), stroke: _wire)
  line((0.35, 2.3), (0.35, 0.6), stroke: _wire)
  line((0, 1.55), (1.35, 1.55), (1.35, 0.6), stroke: _wire)
  for p in ((1.85, 1.05), (0.35, 2.3), (1.35, 1.55)) { _node(p) }
  content((1.85, 2.8), _lbl($+U_B$), anchor: "south", padding: 0.04)
  content((0, 2.3), _lbl($A$), anchor: "east", padding: 0.04)
  content((0, 1.55), _lbl($B$), anchor: "east", padding: 0.04)
  content((2.2, 1.05), _lbl($Y$), anchor: "west", padding: 0.04)
})

= Halbleiter und Digitaltechnik

== Analog und Digital
- *Digital:* Der Signalwert (Spannung) ist diskretisiert, nicht die Zeit. Binär: 0 = LOW = `false`, 1 = HIGH = `true`
- *Vorteil:* unempfindlich gegen Rauschen, solange die Spannung im Bereich bleibt
- 1 Leitung = 1 Bit; grössere Zahlen: parallele Leitungen oder Bits nacheinander

#block(breakable: false, table(
  columns: (1fr, auto, auto, auto),
  align: center + horizon,
  inset: 4pt,
  [*Pegel* [V]], [*TTL*], [*5V-CMOS*], [*3.3V-CMOS*],
  [Eingang HIGH], [$>= 2.0$], [$>= 3.5$], [$>= 2.0$],
  [Eingang LOW], [$<= 0.8$], [$<= 1.5$], [$<= 0.8$],
  [Ausgang HIGH], [$>= 2.4$], [$>= 4.44$], [$>= 2.4$],
  [Ausgang LOW], [$<= 0.4$], [$<= 0.5$], [$<= 0.4$],
))
- Spannungsbereiche je *Logikfamilie* vereinbart; dazwischen *undefiniert* (im Skript "Störspannungsabstand" $V_(H L)$)
- Ausgang strenger als Eingang → Signal darf auf dem Weg etwas schlechter werden (TTL: $0.4 "V"$ Reserve)

== Dotierung
Silizium: 4 Valenzelektronen, alle gebunden → schlechter Leiter. *Dotierung* = gezielte Verunreinigung → freie Ladungsträger:
#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [], [*n-Dotierung*], [*p-Dotierung*],
  [Fremdatom], [Phosphor \ (5 Valenzel.)], [Aluminium, Bor \ (3 Valenzel.)],
  [frei], [Elektronen ($-$)], [Löcher ($+$)],
  [ortsfest], [positive Ionen], [negative Ionen],
))
- *Loch* (Defektelektron): fehlendes Elektron. Elektronen rutschen nach → Loch wandert wie eine positive Ladung in technischer Stromrichtung

== pn-Übergang und Diode
Am Übergang fallen Elektronen in Löcher → *Sperrschicht* (depletion zone, grau) ohne freie Ladungsträger.
#block(breakable: false, table(
  columns: (1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [*Durchlassrichtung*], [*Sperrrichtung*],
  _junction(0.06, $+$, $-$, current: true), _junction(0.55, $-$, $+$),
  [$+$ an p, $-$ an n], [$-$ an p, $+$ an n],
  [Sperrschicht schmaler], [Sperrschicht breiter],
  [Strom fliesst von p nach n], [kein Strom],
))
- *Diode* #_diode: Einbahnstrasse, Strom nur in Pfeilrichtung
- Wechselspannung: nur positive Halbwelle kommt durch. Reale Diode: kleiner Spannungsabfall auch in Durchlassrichtung

== MOSFET (Anreicherungstyp)
Elektrisch gesteuerter Schalter zwischen *Drain* und *Source*, gesteuert mit *Gate*:
#_formula(
  $U_(G S) = phi_G - phi_S$,
  [$U_(G S)$ [V]: Gate-Source-Spannung],
  [$U_"th"$ [V]: Grenzwert des Transistors],
)
#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [], [*n-FET*], [*p-FET*],
  [], _fetSymbol("n"), _fetSymbol("p"),
  table.cell(fill: _hl)[leitet],
  table.cell(fill: _hl, $U_(G S) > U_"th" > 0$),
  table.cell(fill: _hl, $U_(G S) < U_"th" < 0$),
  [Source an], [$0 "V"$], [$+U_B$],
  [Gate HIGH], [*ein*], [aus ($U_(G S) = 0$)],
  [Gate LOW], [aus ($U_(G S) = 0$)], [*ein* ($U_(G S) = -U_B$)],
))
- Pfeil im Symbol: n-FET zum Gate hin, p-FET vom Gate weg. Zweiter Symbolsatz ohne Pfeil: p-FET hat Kreis am Gate
- *Aufbau n-FET:* zwei n-Gebiete (Drain, Source) in p-Silizium → pn-Übergänge sperren. Positives Gate zieht Elektronen an → leitender *Kanal*
- Gate durch Siliziumdioxid isoliert → kein Dauerstrom ins Gate, aber empfindlich auf elektrostatische Entladung

== Inverter (NOT)
#align(center, _symbols("not"))
#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [], [*Open Drain*], [*Push-Pull*],
  [], _openDrain, _pushPull,
  [In = 1], [n ein \ → Out = 0], [n ein, p aus \ → Out = 0],
  [In = 0], [n aus, über $R_"PU"$ \ → Out = 1], [n aus, p ein \ → Out = 1],
  [Verlust], [Dauerstrom durch $R_"PU"$ bei Out = 0], [nur beim Umschalten],
  [Last], [nur Stromsenke], [Senke und Quelle],
  [$U_"HIGH"$], [frei wählbar], [fix $U_B$],
))
- *CMOS* = #strong[C]omplementary MOS: n- und p-FET als Paar
- *Open Drain* für Lasten mit anderer Spannung (z.~B. 24-V-Ventilator zwischen 24 V und Drain)

=== Open Drain berechnen
#_formula(
  $I approx U_B / R_"PU", quad P = I^2 R_"PU"$,
  [Out = 0: Verlust im Pull-Up],
  [$I$ [A], $P$ [W], $R_"PU"$ [$Omega$]],
)
#_formula(
  $U_"out" = U_B R_"Last" / (R_"PU" + R_"Last")$,
  [Out = 1 mit Last gegen 0 V],
  [(Spannungsteiler)],
)
#_formula(
  $R_"Last" >= R_"PU" U_"min" / (U_B - U_"min")$,
  [Mindestlast, damit Out = 1],
  [$U_"min"$ [V]: Ausgang HIGH],
)

=== Realer CMOS-Inverter
- Gate wirkt als Kondensator (*parasitäre Kapazität*) → Umladen braucht Strom und Zeit: $tau = R C$
- *Propagation delay* $t_"pd"$ [s]: Verzögerung Eingang → Ausgang; summiert sich bei verketteten Gattern
- Beim Umschalten leiten kurz beide FETs. Viele Transistoren im Takt → grosse Stromspitzen → *Stützkondensatoren* liefern Ladung lokal

== Logikgatter in CMOS
#block(breakable: false, table(
  columns: (1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [*NAND:* $Y = overline(A and B)$], [*NOR:* $Y = overline(A or B)$],
  _symbols("nand"), _symbols("nor"),
  _nand, _nor,
  [n-FETs in *Serie*, \ p-FETs *parallel*], [n-FETs *parallel*, \ p-FETs in *Serie*],
))
- NAND = 0 nur, wenn alle Eingänge 1. NOR = 1 nur, wenn alle Eingänge 0
- AND = NAND + Inverter
- Pro Eingang je ein n-FET und ein p-FET
- Mit NAND (oder NOR) allein lassen sich alle logischen Funktionen bauen.
