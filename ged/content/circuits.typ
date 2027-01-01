#import "../circuitDiagram.typ": *

#let _kirchhoff = cetz.canvas({
  import cetz.draw: *
  rect((0, 0), (3.1, 2), stroke: _wire)
  line((2.1, 0), (2.1, 2), stroke: _wire)
  _src((0, 1))
  _u((-0.32, 1.4), (-0.32, 0.6), $U_0$, "east")
  _res((0.8, 2), horizontal: true)
  content((0.8, 2.1), _lbl($R_1$), anchor: "south", padding: 0.05)
  _u((0.45, 1.78), (1.15, 1.78), $U_1$, "north")
  _res((2.1, 1))
  content((2.2, 1), _lbl($R_2$), anchor: "west", padding: 0.04)
  _u((1.88, 1.35), (1.88, 0.65), $U_2$, "east")
  _res((3.1, 1))
  content((3.0, 1), _lbl($R_3$), anchor: "east", padding: 0.04)
  _u((3.32, 1.35), (3.32, 0.65), $U_3$, "west")
  _i((1.4, 2), (1.75, 2), $I_1$, "south")
  _i((2.1, 1.75), (2.1, 1.42), $I_2$, "west")
  _i((2.45, 2), (2.8, 2), $I_3$, "south")
  _node((2.1, 2))
  _node((2.1, 0))
  content((2.1, 2), _lbl($K$), anchor: "south", padding: 0.08)
  _mesh((0.8, 0.75), $M_1$)
  _mesh((2.6, 0.4), $M_2$)
})

#let _series = cetz.canvas({
  import cetz.draw: *
  rect((0, 0), (1.5, 1.8), stroke: _wire)
  _src((0, 0.9))
  _u((-0.32, 1.3), (-0.32, 0.5), $U_0$, "east")
  for (n, y) in ((1, 1.35), (2, 0.45)) {
    _res((1.5, y))
    content((1.4, y), _lbl($R_#n$), anchor: "east", padding: 0.04)
    _u((1.72, y + 0.3), (1.72, y - 0.3), $U_#n$, "west")
  }
  _i((0.6, 1.8), (0.95, 1.8), $I$, "south")
})

#let _parallel = cetz.canvas({
  import cetz.draw: *
  rect((0, 0), (1.9, 1.8), stroke: _wire)
  line((0.9, 0), (0.9, 1.8), stroke: _wire)
  _src((0, 0.9))
  _u((-0.32, 1.3), (-0.32, 0.5), $U_0$, "east")
  for (n, x) in ((1, 0.9), (2, 1.9)) {
    _res((x, 0.8))
    content((x - 0.1, 0.8), _lbl($R_#n$), anchor: "east", padding: 0.04)
    _u((x + 0.2, 1.1), (x + 0.2, 0.5), $U_#n$, "west")
    _i((x, 1.6), (x, 1.27), $I_#n$, "west")
  }
  _i((0.3, 1.8), (0.65, 1.8), $I_0$, "south")
  _node((0.9, 1.8))
  _node((0.9, 0))
})

#let _battery = cetz.canvas({
  import cetz.draw: *
  rect((-0.27, 0.12), (0.52, 1.88), fill: luma(225), stroke: none)
  rect((0, 0), (1.5, 2), stroke: _wire)
  _src((0, 0.6))
  _res((0, 1.45))
  content((0.1, 1.45), _lbl($R_"in"$), anchor: "west", padding: 0.04)
  _u((-0.4, 0.95), (-0.4, 0.25), $U_0$, "east")
  _u((-0.4, 1.12), (-0.4, 1.78), $U_"in"$, "east")
  _res((1.5, 1))
  content((1.4, 1), _lbl($R_"Last"$), anchor: "east", padding: 0.04)
  _u((1.72, 1.35), (1.72, 0.65), $U_"Last"$, "west")
  _i((0.6, 2), (0.95, 2), $I$, "south")
})

#let _loadLine = cetz.canvas({
  import cetz.draw: *
  rect((0, 0), (1.05, 0.55), fill: green.lighten(75%), stroke: none)
  content((0.52, 0.27), _lbl($P_"max"$))
  _axes(2.7, 1.5, $I$, $U_"Last"$)
  line((0, 1.1), (2.1, 0), stroke: 0.8pt + blue)
  content((0, 1.1), _lbl($U_0$), anchor: "east", padding: 0.05)
  content((2.1, 0), _lbl($I_K$), anchor: "north", padding: 0.06)
})
#let _loadPower = cetz.canvas({
  import cetz.draw: *
  // P normalised to P_max, x = R_Last / R_in
  let p(x) = 4 * x / calc.pow(1 + x, 2)
  _axes(2.7, 1.5, $R_"Last"$, $P_"Last"$)
  line((0.4, 0), (0.4, 1.1), stroke: _dash)
  _curve(p, 6, 0.4, 1.1)
  content((0, 1.1), _lbl($P_"max"$), anchor: "east", padding: 0.05)
  content((0.4, 0), _lbl($R_"in"$), anchor: "north", padding: 0.06)
})

= Schaltungen

== Referenzrichtungen
- Richtungen von $U$ und $I$ frei wählbar; negatives Resultat = tatsächlich entgegen der Referenzrichtung
- *Verbraucher:* $U$ in Richtung $I$ (nur dann gilt #box($U = R I$)). *Quelle:* $U$ entgegen $I$
- *Drähte* ideal: $R = 0 thin Omega$, kein Spannungsabfall
- *Ideale Spannungsquelle:* $U$ unabhängig vom Strom

== Kirchhoffsche Regeln
Gelten für beliebige Bauteile.

=== Knotenregel (Ladungserhaltung)
#_formula(
  $sum_n I_n = 0 "A"$,
  [$I_n$ [A]: Ströme am Knoten],
  [hinein: $+$, hinaus: $-$],
)
Summe zufliessender = Summe wegfliessender Ströme. Gilt immer.

=== Maschenregel (Energieerhaltung)
#_formula(
  $sum_n U_n = 0 "V"$,
  [$U_n$ [V]: Spannungen der Masche],
  [in Pfeilrichtung: $+$, entgegen: $-$],
)
*Masche:* beliebiger geschlossener Weg. Gilt nur ohne zeitlich veränderliche äussere Felder.

=== Schaltung analysieren
#block(breakable: false, grid(
  columns: (auto, 1fr),
  column-gutter: 4pt,
  align: horizon,
  _kirchhoff,
  [
    $K$: $I_1 = I_2 + I_3$ \
    $M_1$: $U_0 = U_1 + U_2$ \
    $M_2$: $U_2 = U_3$
  ],
))
+ Referenzrichtungen für alle $I$, $U$ einzeichnen
+ Knotengleichungen (eine weniger als Knoten), Rest mit unabhängigen Maschen auffüllen
+ $U_n = R_n I_n$ einsetzen, lineares Gleichungssystem lösen

== Widerstand eines Drahtes
#_formula(
  $R = rho L / A$,
  [$R$ [$Omega$]: Widerstand, $L$ [m]: Länge],
  [$A$ [$"mm"^2$]: Querschnitt (rund: $A = pi d^2 \/ 4$)],
  [$rho$ [$Omega thin "mm"^2 thin "m"^(-1)$]: spez. Widerstand],
)
- Länger → $R$ grösser; dicker → $R$ kleiner
- *Kabel:* Hin- und Rückleiter zählen → $2 L$
- Gilt für homogenes Material und Gleichstrom (50 Hz: gute Näherung). $rho$ in $Omega thin "mm"^2 thin "m"^(-1)$:
#block(breakable: false, table(
  columns: 5,
  align: center,
  [], [*Silber*], [*Kupfer*], [*Gold*], [*Eisen*],
  [$rho$], [$0.016$], [$0.017$], [$0.022$], [$0.1$ – $0.15$],
))
- *Temperatur:* PTC (z.~B. Metalle): $T$ steigt → $R$ steigt; NTC: $T$ steigt → $R$ sinkt
- *Kennlinie* $I(U)$: ohmsch = Gerade mit Steigung $1 \/ R$; nicht-ohmsch = nichtlinear

== Serie- und Parallelschaltung
*Ersatzwiderstand* $R$ [$Omega$]: einzelner Widerstand, bei dem gleich viel Strom fliesst. $I$ [A], $U$ [V].
#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  align: center + horizon,
  [], [*Serie*], [*Parallel*],
  [], table.cell(inset: 3pt, _series), table.cell(inset: 3pt, _parallel),
  [$I$], [$I = I_1 = I_2$], [$I_0 = I_1 + I_2$],
  [$U$], [$U_0 = U_1 + U_2$], [$U_0 = U_1 = U_2$],
  table.cell(fill: blue.lighten(92%))[$R$],
  table.cell(fill: blue.lighten(92%), $ R = R_1 + R_2 $),
  table.cell(fill: blue.lighten(92%), $ 1/R = 1/R_1 + 1/R_2 \ R = (R_1 R_2) / (R_1 + R_2) $),
  [], [$R$ > grösster $R_n$], [$R$ < kleinster $R_n$],
))
- $n$ Widerstände: Serie $R = sum R_n$, parallel $1/R = sum 1/R_n$
- *Gemischt:* von innen nach aussen zusammenfassen. Schaltung oben: $R_(23) = (R_2 R_3)/(R_2 + R_3)$, #box($R_"ges" = R_1 + R_(23)$), #box($I_1 = U_0 \/ R_"ges"$)

=== Spannungsteiler (Serie)
#_formula(
  $U_1 = U_0 R_1 / (R_1 + R_2)$,
  [$U_1$ [V]: Spannung über $R_1$],
  [$U_0$ [V]: Gesamtspannung, $R_n$ [$Omega$]],
)
Analog $U_2 = U_0 R_2 / (R_1 + R_2)$. Grösserer Widerstand → grössere Spannung. Nur gültig, wenn durch beide derselbe Strom fliesst.

== Reale Batterie
Ideale Quelle $U_0$ in Serie mit Innenwiderstand $R_"in"$ (grau). Strom verursacht Abfall $U_"in" = R_"in" I$ → Last erhält weniger als $U_0$.
#block(breakable: false, grid(
  columns: (auto, 1fr),
  column-gutter: 8pt,
  align: horizon,
  _battery,
  stack(
    spacing: 0.6em,
    [$U_0$ [V]: Leerlaufspannung],
    [$U_"Last"$ [V]: Klemmenspannung],
    [$R_"in"$, $R_"Last"$ [$Omega$]],
    [$I$ [A]: Laststrom],
    [$P_"Last"$ [W]: Leistung an Last],
  ),
))
#block(breakable: false, fill: blue.lighten(92%), inset: 5pt, radius: 2pt, width: 100%, $
  I & = U_0 / (R_"in" + R_"Last") \
  U_"Last" & = U_0 - R_"in" I = U_0 R_"Last" / (R_"in" + R_"Last") \
  P_"Last" & = U_"Last" I = U_0^2 R_"Last" / (R_"in" + R_"Last")^2
$)
- *Leerlauf* ($R_"Last" -> infinity$): $I = 0$, $U_"Last" = U_0$
- *Kurzschluss* ($R_"Last" = 0$): $U_"Last" = 0$, $I_K = U_0 \/ R_"in"$
- *Maximale Leistung* bei $R_"Last" = R_"in"$: $U_"Last" = U_0 \/ 2$, #box($P_"max" = U_0^2 \/ (4 R_"in")$)
#block(breakable: false, grid(
  columns: (1fr, 1fr),
  align: center,
  _loadLine, _loadPower,
))
- *Kabelverluste* (z.~B. USB) analog: \ $U_"Gerät" = U_0 - (R_"hin" + R_"rück") I$; je mehr parallele Geräte, desto grösser $I$ und Verlust
