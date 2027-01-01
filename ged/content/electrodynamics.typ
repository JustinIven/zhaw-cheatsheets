#import "../circuitDiagram.typ": *

#let _surface = green.lighten(75%)
#let _edge = 0.6pt + green.darken(30%)
#let _up(x, y, len) = {
  cetz.draw.line((x, y), (x, y + len), stroke: 0.6pt + red, mark: _tip(red, scale: 0.3))
}

// Surfaces with simple flux
#let _fluxPlane = cetz.canvas({
  import cetz.draw: *
  line((0, 0), (1.2, 0), (1.6, 0.35), (0.4, 0.35), close: true, fill: _surface, stroke: _edge)
  for (x, y) in ((0.3, 0.1), (0.6, 0.1), (0.9, 0.1), (1.2, 0.1), (0.5, 0.25), (0.8, 0.25), (1.1, 0.25), (1.4, 0.25)) {
    _up(x, y, 0.4)
  }
  content((0, 0.1), _lbl($A$), anchor: "east", padding: 0.05)
  content((1.45, 0.6), _lbl(text(red, $E$)), anchor: "west", padding: 0.04)
})
#let _fluxSphere = cetz.canvas({
  import cetz.draw: *
  circle((0, 0), radius: 0.38, fill: _surface, stroke: _edge)
  for i in range(8) {
    let a = 22.5deg + i * 45deg
    line((0.38 * calc.cos(a), 0.38 * calc.sin(a)), (0.68 * calc.cos(a), 0.68 * calc.sin(a)), stroke: 0.6pt + red, mark: _tip(red, scale: 0.3))
  }
  line((0, 0), (0.38, 0), stroke: 0.4pt)
  content((0.19, 0), _lbl($r$), anchor: "south", padding: 0.03)
})
#let _fluxCaps = cetz.canvas({
  import cetz.draw: *
  for x in (-0.4, -0.2, 0, 0.2, 0.4) { _up(x, -0.05, -0.38) }
  circle((0, 0), radius: (0.55, 0.12), fill: _surface, stroke: _edge)
  rect((-0.55, 0), (0.55, 0.25), fill: _surface, stroke: none)
  for s in (-1, 1) { line((s * 0.55, 0), (s * 0.55, 0.25), stroke: _edge) }
  circle((0, 0.25), radius: (0.55, 0.12), fill: _surface, stroke: _edge)
  for x in (-0.4, -0.2, 0, 0.2, 0.4) { _up(x, 0.28, 0.38) }
})
#let _fluxMantle = cetz.canvas({
  import cetz.draw: *
  for x in (0.15, 0.4, 0.65, 0.9, 1.15) { _up(x, 0, -0.32) }
  rect((0, 0), (1.3, 0.4), fill: _surface, stroke: none)
  circle((0, 0.2), radius: (0.08, 0.2), fill: _surface, stroke: _edge)
  rect((0, 0.01), (0.1, 0.39), fill: _surface, stroke: none)
  for y in (0, 0.4) { line((0, y), (1.3, y), stroke: _edge) }
  circle((1.3, 0.2), radius: (0.08, 0.2), fill: green.lighten(55%), stroke: _edge)
  for x in (0.15, 0.4, 0.65, 0.9, 1.15) { _up(x, 0.4, 0.32) }
  content((0.65, 0.2), _lbl($h$))
})

// Side views of charged plates; the dashed box is the Gaussian cylinder
#let _plate(y, color, sign) = {
  import cetz.draw: *
  rect((0, y), (1.9, y + 0.1), fill: color.lighten(60%), stroke: none)
  for i in range(7) { content((0.2 + 0.25 * i, y + 0.05), text(5pt, sign)) }
}
#let _singlePlate = cetz.canvas({
  import cetz.draw: *
  for i in range(6) {
    _up(0.325 + 0.25 * i, 0.1, 0.45)
    _up(0.325 + 0.25 * i, 0, -0.45)
  }
  _plate(0, red, $+$)
  rect((0.48, -0.17), (1.42, 0.27), stroke: (paint: green.darken(30%), thickness: 0.7pt, dash: "dashed"))
})
#let _twoPlates = cetz.canvas({
  import cetz.draw: *
  for i in range(6) { _up(0.325 + 0.25 * i, 0.3, -0.58) }
  _plate(0.3, red, $+$)
  _plate(-0.4, blue, $-$)
  content((0.95, 0.4), _lbl($E = 0$), anchor: "south", padding: 0.05)
  content((0.95, -0.4), _lbl($E = 0$), anchor: "north", padding: 0.05)
  line((2, -0.3), (2, 0.3), stroke: 0.4pt, mark: (start: "stealth", end: "stealth", fill: black, scale: 0.3))
  content((2, 0), _lbl($d$), anchor: "west", padding: 0.05)
})

// Closed paths for line integrals
#let _circlePath = cetz.canvas({
  import cetz.draw: *
  let r = 0.5
  circle((0, 0), radius: r, stroke: _edge)
  for i in range(8) {
    let (c, s) = (calc.cos(i * 45deg), calc.sin(i * 45deg))
    line((r * c, r * s), (r * c - 0.35 * s, r * s + 0.35 * c), stroke: 0.6pt + red, mark: _tip(red, scale: 0.3))
  }
  line((0, 0), (r * 0.92, 0), stroke: 0.4pt, mark: _tip(black, scale: 0.3))
  content((0.22, 0), _lbl($r$), anchor: "south", padding: 0.04)
  content((-0.15, -0.28), _lbl(text(green.darken(30%), $gamma$)))
})
#let _rectPath = cetz.canvas({
  import cetz.draw: *
  let (w, a) = (1.2, 0.8)
  for i in range(5) { for y in (0.06, 0.45) { _up(w * i / 4, y, 0.14 + 0.05 * i) } }
  let arrow = (end: "stealth", fill: green.darken(30%), scale: 0.4)
  let side(from, to) = {
    line(from, to, stroke: _edge)
    line(from, (from, 62%, to), stroke: _edge, mark: arrow)
  }
  side((w, 0), (w, a))
  side((w, a), (0, a))
  side((0, a), (0, 0))
  side((0, 0), (w, 0))
  content((w, a / 2), _lbl($+a E_1$), anchor: "west", padding: 0.07)
  content((0, a / 2), _lbl($-a E_5$), anchor: "east", padding: 0.07)
  content((w / 2, a), _lbl($0$), anchor: "south", padding: 0.05)
  content((w / 2, 0), _lbl($0$), anchor: "north", padding: 0.05)
})

// Tilted loop seen from the side: field lines and surface normal
#let _tiltedLoop = cetz.canvas({
  import cetz.draw: *
  let t = 35deg
  for y in (-0.4, -0.2, 0, 0.2, 0.4) {
    line((-0.9, y), (0.95, y), stroke: 0.5pt + blue, mark: _tip(blue, scale: 0.3))
  }
  let (s, c) = (0.5 * calc.sin(t), 0.5 * calc.cos(t))
  line((s, -c), (-s, c), stroke: 1.4pt + green.darken(30%))
  line((0, 0), (0.75 * calc.cos(t), 0.75 * calc.sin(t)), stroke: 0.8pt, mark: _tip(black))
  arc((0.4, 0), start: 0deg, delta: t, radius: 0.4, stroke: 0.5pt)
  content((0.5, 0.1), _lbl($theta$))
  content((0.75 * calc.cos(t), 0.75 * calc.sin(t)), _lbl($hat(n)$), anchor: "south-west", padding: 0.02)
  content((-s, c), _lbl(text(green.darken(30%), $A$)), anchor: "south", padding: 0.05)
  content((0.95, -0.4), _lbl(text(blue, $B$)), anchor: "west", padding: 0.04)
})

// Loop seen from the magnet's north pole; the external field points into the page
#let _lenz(approaching) = cetz.canvas({
  import cetz.draw: *
  let (r, s) = (0.5, if approaching { -1 } else { 1 })
  circle((0, 0), radius: r, stroke: 0.9pt + red)
  for side in (-1, 1) {
    line((-0.05 * s * side, side * r), (0.07 * s * side, side * r), stroke: 0.9pt + red, mark: _tip(red))
  }
  for (x, y) in ((-0.24, 0.24), (0.24, 0.24), (-0.24, -0.24), (0.24, -0.24)) {
    content((x, y), _lbl(text(blue, $times$)))
  }
  _perp((0, 0), approaching, color: red)
  content((r, 0), _lbl(text(red, $I_"ind"$)), anchor: "west", padding: 0.06)
})

#let _generatorPlot = cetz.canvas({
  import cetz.draw: *
  let (sx, sy) = (3.6 / 360, 0.42)
  line((0, 0), (5.7, 0), stroke: _wire, mark: _tip(black))
  line((0, -0.5), (0, 0.65), stroke: _wire, mark: _tip(black))
  for t in (90, 180, 270, 360, 450) {
    line((sx * t, -0.48), (sx * t, 0.48), stroke: _dash)
    content((sx * t, -0.48), _lbl[#t°], anchor: "north", padding: 0.04)
  }
  _curve(t => calc.cos(t * 1deg), 540, sx, sy, n: 120)
  _curve(t => calc.sin(t * 1deg), 540, sx, sy, color: red, n: 120)
  content((5.7, 0), _lbl($theta = omega t$), anchor: "south-west", padding: 0.03)
  content((0, sy), _lbl(text(blue, $Phi_B$)), anchor: "east", padding: 0.06)
  content((0, 0), _lbl(text(red, $U_"ind"$)), anchor: "east", padding: 0.06)
})

#let _transformer = cetz.canvas({
  import cetz.draw: *
  rect((0, 0), (2.4, 1.5), fill: luma(215), stroke: 0.5pt, radius: 0.1)
  rect((0.4, 0.4), (2, 1.1), fill: white, stroke: 0.5pt)
  let flux = ((0.2, 0.2), (0.2, 1.3), (2.2, 1.3), (2.2, 0.2))
  line(..flux, close: true, stroke: 0.6pt + blue)
  line((1, 1.3), (1.25, 1.3), stroke: 0.6pt + blue, mark: _tip(blue))
  line((1.4, 0.2), (1.15, 0.2), stroke: 0.6pt + blue, mark: _tip(blue))
  content((1.2, 1.1), _lbl(text(blue, $Phi_B$)), anchor: "north", padding: 0.06)
  let wire = 0.9pt + orange.darken(10%)
  for i in range(8) { line((-0.06, 0.46 + 0.08 * i), (0.46, 0.5 + 0.08 * i), stroke: wire) }
  for i in range(4) { line((1.94, 0.55 + 0.13 * i), (2.46, 0.51 + 0.13 * i), stroke: wire) }
  for (x, edge, lo, hi) in ((-0.8, -0.06, 0.46, 1.02), (3.2, 2.46, 0.51, 0.9)) {
    line((edge, lo), (x, lo), stroke: _wire)
    line((edge, hi), (x, hi), stroke: _wire)
  }
  _u((-0.7, 0.98), (-0.7, 0.5), $U_1$, "east")
  _u((3.1, 0.87), (3.1, 0.54), $U_2$, "west")
  _i((-0.55, 1.02), (-0.2, 1.02), $I_1$, "south")
  _i((2.6, 0.9), (2.95, 0.9), $I_2$, "south")
  content((0.46, 0.75), _lbl($N_1$), anchor: "west", padding: 0.05)
  content((1.94, 0.75), _lbl($N_2$), anchor: "east", padding: 0.05)
})

= Elektrodynamik

== Fluss
#block(sticky: true)[Wie viel Feld durch eine Fläche $A$ tritt:]
#_formula(
  $Phi = A E cos(theta)$,
  [$theta$: Winkel zwischen Feld und \ Flächennormale $hat(n)$],
  [$Phi_E$ [Vm], $Phi_B$ [Vs] = [T m²]],
)
- Feld senkrecht auf der Fläche ($theta = 0$): $Phi = A E$. Feld in der Fläche ($theta = 90°$): $Phi = 0$
- *Geschlossene Fläche* (Kugel, Quader): hat Innen und Aussen. Feld nach aussen zählt $+$, nach innen $-$
*Spezialfälle* (Feld senkrecht auf der genannten Fläche, überall gleich gross):
#block(breakable: false, table(
  columns: (1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [*ebene Fläche*], [*Kugel*],
  _fluxPlane, _fluxSphere,
  table.cell(fill: _hl, $Phi = A E$), table.cell(fill: _hl, $Phi = 4 pi r^2 E$),
  [*Zylinder: Boden, Deckel*], [*Zylinder: Mantel*],
  _fluxCaps, _fluxMantle,
  table.cell(fill: _hl, $Phi = 2 pi r^2 E$), table.cell(fill: _hl, $Phi = 2 pi r h E$),
))

== Satz von Gauss
#_formula(
  $Phi_E = q / epsilon_0$,
  [durch jede *geschlossene* Fläche],
  [$q$ [C]: eingeschlossene Ladung],
  [$epsilon_0 = 8.85 dot 10^(-12) "As/(Vm)"$],
)
#_formula(
  $Phi_B = 0$,
  [durch jede *geschlossene* Fläche: keine],
  [magnetischen Ladungen (Monopole)],
)
- Ladung ausserhalb ändert $Phi_E$ nicht; Verteilung im Innern ist egal. $q > 0$: $Phi_E > 0$, $q < 0$: $Phi_E < 0$
- $arrow(B)$-Feldlinien haben weder Anfang noch Ende (Schlaufen)
*E-Feld berechnen:*
+ Geschlossene Fläche passend zur Symmetrie wählen ($arrow(E)$ senkrecht oder parallel zu jeder Teilfläche)
+ Fluss als Spezialfall aufschreiben, mit $q \/ epsilon_0$ gleichsetzen, nach $E$ auflösen
#block(breakable: false, table(
  columns: (1fr, auto),
  align: (left + horizon, center + horizon),
  inset: 4pt,
  [*Punktladung*, geladene Kugel (ausserhalb), Fläche: Kugel], table.cell(fill: _hl, $display(E = q / (4 pi epsilon_0 r^2))$),
  [*Langer Draht* mit Ladung $q$ auf Länge $h$, Fläche: Mantel], table.cell(fill: _hl, $display(E = q / (2 pi epsilon_0 r h))$),
  [*Einzelne Platte* mit Ladung $q$ auf Fläche $A$, Fläche: Boden und Deckel], table.cell(fill: _hl, $display(E = q / (2 epsilon_0 A))$),
))

=== Plattenkondensator
#block(breakable: false, table(
  columns: (1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  _singlePlate, _twoPlates,
  [eine Platte: $E$ auf beiden Seiten, unabhängig vom Abstand], [beide: innen verdoppelt, aussen aufgehoben],
))
#_formula(
  $E = q / (epsilon_0 A), quad C = (epsilon_0 A) / d$,
  [$A$ [m²]: Plattenfläche],
  [$d$ [m]: Abstand, $C$ [F]],
)
- Gilt für grosse Platten mit kleinem Abstand (Ränder vernachlässigt). Herleitung: $C = q \/ U$ mit $U = E d$

== Linienintegral
Feld entlang eines Weges $gamma$ aufsummieren. Im $arrow(E)$-Feld ergibt das die Spannung:
#_formula(
  $U = integral_gamma arrow(E) dot dif arrow(gamma) = phi(arrow(r)_1) - phi(arrow(r)_2)$,
  [$gamma$: Weg von $arrow(r)_1$ nach $arrow(r)_2$],
)
#block(breakable: false, table(
  columns: (auto, 1fr),
  align: center + horizon,
  inset: 4pt,
  [*Kreis*, Feld tangential], [*gerade Stücke* der Länge $a$],
  _circlePath, _rectPath,
  table.cell(fill: _hl, $integral_gamma arrow(E) dot dif arrow(gamma) = 2 pi r E$), table.cell(fill: _hl, $integral_gamma arrow(E) dot dif arrow(gamma) = a E_1 - a E_5$),
))
- In Laufrichtung: $+a E$, dagegen: $-a E$, senkrecht: $0$
- Plattenkondensator entlang der Feldlinien: $U = E d$

== Durchflutungsgesetz (Ampère)
Für konstante Ströme und jeden *geschlossenen* Weg $gamma$:
#_formula(
  $integral_gamma arrow(B) dot dif arrow(gamma) = mu_0 I$,
  [$I$ [A]: eingeschlossener Strom],
  [$mu_0 = 1.26 dot 10^(-6) "Tm/A"$],
)
#_formula(
  $B = (mu_0 I) / (2 pi r)$,
  [*gerader Leiter*],
  [$r$ [m]: Abstand vom Draht],
)
#_formula(
  $B = mu_r mu_0 N / L I$,
  [*lange Spule*, im Innern],
  [$N$: Windungen, $L$ [m]: Spulenlänge],
  [$mu_r$: Permeabilitätszahl des Kerns],
)
- Richtung: Faustregel mit der rechten Hand. Auch ein veränderliches $arrow(E)$-Feld erzeugt ein $arrow(B)$-Feld
#block(breakable: false, table(
  columns: (auto, auto, 1fr),
  align: center + horizon,
  inset: 4pt,
  [*Material*], [$mu_r$], [*Beispiele*],
  [ferromagnetisch], [$>> 1$], [Eisen (bis 5000), Nickel (bis 1000)],
  [paramagnetisch], [knapp $> 1$], [Aluminium, Luft ($approx 1$)],
  [diamagnetisch], [knapp $< 1$], [Wasser, Kupfer],
))
- *Eisenkern* verstärkt $B$ und die Induktivität stark: Atome richten ihr Magnetfeld aus

== Induktionsgesetz (Faraday)
#block(breakable: false, grid(
  columns: (1fr, auto),
  align: horizon,
  column-gutter: 4pt,
  [
    Nur eine *Änderung* des Flusses durch eine Schlaufe ($N$ Windungen) induziert Spannung:
    #_formula($U_"ind" = -N (dif Phi_B) / (dif t)$, [[V]])
  ],
  _tiltedLoop,
))
- $Phi_B = B A cos(theta)$ ändert sich durch $B$ (Wechselstrom), $A$ (Verschieben) oder $theta$ (Drehen)
- Gleichmässige Änderung: $abs(U_"ind") = N abs(Delta Phi_B) \/ Delta t$

=== Lenzsche Regel (Minuszeichen)
Der induzierte Strom erzeugt ein Magnetfeld, das der *Änderung* des Flusses entgegenwirkt. Blick vom Nordpol auf die Schlaufe (blau: Magnet, rot: induziert):
#block(breakable: false, table(
  columns: (1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [*Nordpol nähert sich*], [*Nordpol entfernt sich*],
  _lenz(true), _lenz(false),
  [$abs(Phi_B)$ wächst → Gegenfeld $dot.o$, Strom ↺], [$abs(Phi_B)$ sinkt → gleiches Feld $times.o$, Strom ↻],
  [Magnet wird abgestossen], [Magnet wird angezogen],
))
- Die Kraft bremst immer die Bewegung (Energieerhaltung)

=== Generator (Dynamo)
Schlaufe dreht mit $theta = omega t$ im konstanten Feld:
#_formula(
  $U_"ind" = underbrace(N omega B A, U_0) sin(omega t)$,
  [$omega = 2 pi f$ [1/s]: Winkel-],
  [geschwindigkeit, $A$ [m²]],
)
#align(center, _generatorPlot)
- $U_"ind"$ maximal, wenn $Phi_B = 0$ (Fluss ändert sich am schnellsten); null, wenn $|Phi_B|$ maximal

=== Effektivwert
Gleichspannung mit derselben Leistung an $R$:
#_formula(
  $U_"eff" = sqrt(1/T integral_0^T U(t)^2 dif t) = U_0 / sqrt(2)$,
  [$U_0 \/ sqrt(2)$ nur für Sinus],
  [$T$ [s]: Periode],
)
- Netz: $U_"eff" = 230 "V"$ → $U_0 = sqrt(2) dot 230 "V" = 325 "V"$. Leistung: $P = U_"eff"^2 \/ R$

=== Transformator
#align(center, _transformer)
#_formula(
  $U_1 / U_2 = N_1 / N_2 = I_2 / I_1$,
  [ohne Verluste: $U_1 I_1 = U_2 I_2$],
  [1: Primär-, 2: Sekundärseite],
)
- Eisenkern führt denselben Fluss $Phi_B$ durch beide Spulen, jede Windung erhält die gleiche Spannung
- Mehr Windungen → mehr Spannung, weniger Strom
- Nur mit *Wechselspannung* (Gleichstrom: $U_2 = 0$)

=== Anwendungen
- *RFID* (kontaktlos bezahlen): Wechselstrom in Sendeschlaufe induziert Spannung in Empfangsschlaufe
- *Induktionsherd:* Wechselfeld (ca. 25 kHz) induziert Strom im Pfannenboden, dessen Widerstand heizt. Braucht magnetisierbaren Boden
- *Lautsprecher:* Strom in Membranspule erzeugt $arrow(B)$ → Kraft zum Permanentmagneten bewegt Membran
