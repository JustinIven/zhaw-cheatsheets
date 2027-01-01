#import "../circuitDiagram.typ": *

// Radiation hitting the surface from outside (top) and from inside (bottom);
// a is the absorbed and emitted fraction
#let _surface(a, body, out, back, color: black) = cetz.canvas({
  import cetz.draw: *
  rect((-1.05, -0.95), (0, 0.95), fill: blue.lighten(92%), stroke: none)
  rect((0, -0.95), (1.05, 0.95), fill: body, stroke: none)
  let ray(from, to) = line(from, to, stroke: 1pt + red, mark: _tip(red, scale: 0.35))
  let tag(p, label, side) = content(p, _lbl(text(if p.at(0) > 0 { color } else { black }, label)), anchor: side, padding: 0.05)
  for (s, y, through) in ((1, 0.55, $alpha I$), (-1, -0.35, $epsilon I$)) {
    ray((-s * 0.9, y), (0, y))
    tag((-s * 0.55, y), $I$, "south")
    if a > 0 {
      ray((0, y), (s * (0.25 + 0.65 * a), y))
      tag((s * (0.08 + 0.32 * a), y), if out == auto { through } else { out }, "south")
    }
    if a < 1 {
      ray((0, y - 0.17), (-s * (0.9 - 0.45 * a), y - 0.17))
      tag((-s * (0.45 - 0.2 * a), y - 0.17), if back == auto { $rho I$ } else { back }, "north")
    }
  }
})

// Planck curves relative to the maximum at 6000 K, wavelength in micrometres
#let _planck = cetz.canvas({
  import cetz.draw: *
  let (sx, sy) = (2.2, 1.9)
  let s(T) = x => if x < 0.1 { 0 } else { 1 / calc.pow(x, 5) / (calc.exp(14388 / (x * T)) - 1) / 0.2673 }
  rect((0.4 * sx, 0), (0.7 * sx, 2.1), stroke: none, fill: gradient.linear(
    ..(purple, blue, green, yellow, orange, red).map(c => c.lighten(70%)),
  ))
  content((0.55 * sx, 2.1), _lbl[sichtbar], anchor: "south", padding: 0.04)
  _axes(5.9, 2.4, $lambda$, $S$)
  for (i, (T, color)) in ((6000, blue), (5000, purple), (4000, orange.darken(10%)), (3000, red)).enumerate() {
    _curve(s(T), 2.5, sx, sy, color: color, n: 120)
    content((4.3, 1.95 - 0.27 * i), _lbl(text(color)[#T K: $lambda_"max" = #calc.round(2897.8 / T * 1000)$ nm]))
  }
  line(..range(0, 41).map(i => 0.483 + i * 0.02).map(x => (sx * x, sy * calc.pow(0.483 / x, 5))), stroke: (paint: black, dash: "dashed", thickness: 0.5pt))
  for x in (0.5, 1, 1.5, 2) {
    line((sx * x, 0), (sx * x, -0.06), stroke: 0.4pt)
    content((sx * x, -0.06), _lbl[#x µm], anchor: "north", padding: 0.04)
  }
})

#let _balance = cetz.canvas({
  import cetz.draw: *
  rect((-0.7, -0.35), (0.7, 0.35), fill: orange.lighten(75%), stroke: 0.6pt)
  content((0, 0), _lbl[$T$, $A$, $epsilon$])
  _vec((-1.5, 0), (-0.7, 0), none, "east", blue)
  content((-1.5, 0), _lbl(text(blue, $P_"zu"$)), anchor: "east", padding: 0.05)
  _vec((0.7, 0.18), (1.5, 0.18), $I_"E,rad"$, "west", red)
  _vec((0.7, -0.18), (1.5, -0.18), $I_"E,cond"$, "west", red)
  content((0, -0.35), _lbl[Umgebung $T_"env"$], anchor: "north", padding: 0.08)
})

= Thermische Strahlung
Jeder Körper mit $T > 0 "K"$ strahlt elektromagnetische Wellen ab. Alltagstemperaturen: *Infrarot* (Wärmebildkamera), ab einigen hundert °C sichtbar (glüht).
#_formula(
  $T_"K" = T_"°C" + 273.15$,
  [*Immer in Kelvin [K]*],
  [rechnen! Minimum: 0~K],
)

== Absorption, Reflexion, Emission
#_formula(
  $alpha + rho = 1, quad epsilon = alpha$,
  [undurchsichtiger Körper,],
  [alle ohne Einheit, 0 bis 1],
)
- $alpha$: Absorptions-, $rho$: Reflexions-, $epsilon$: Emissionskoeffizient. Dieses $alpha$ ist ein Anteil, nicht die Dämpfung in [1/m]
- *Kirchhoff* ($epsilon = alpha$ bei gleicher Wellenlänge): Wer gut absorbiert, strahlt auch gut. Gilt von aussen wie von innen:
#block(breakable: false, grid(
  columns: (1fr, 1fr, 1fr),
  align: center,
  row-gutter: 4pt,
  _surface(1, black, $I$, none, color: white),
  _surface(0.5, gray.lighten(40%), auto, auto),
  _surface(0, gray.lighten(85%), none, $I$),
  _lbl[*Schwarzer Strahler* \ $alpha = epsilon = 1$, $rho = 0$],
  _lbl[*Grauer Strahler* \ $alpha = epsilon < 1$],
  _lbl[*Perfekter Reflektor* \ $alpha = epsilon = 0$, $rho = 1$],
))
- «Schwarz» heisst: reflektiert nichts. Kann trotzdem leuchten (Sonne!)
- Koeffizienten hängen von $f$ ab → Farben (Kupfer reflektiert nur tiefe Frequenzen → rötlich)
- *Haus in der Antarktis:* silbrig. Nimmt weniger Sonne auf, verliert aber auch weniger Wärme

== Spektrum (Planck)
Beim schwarzen Strahler bestimmt *nur die Temperatur* das Spektrum, nicht das Material:
#align(center, _planck)
- Heisser → bei *jeder* Wellenlänge stärker, und Maximum bei *kürzerem* $lambda$ («blauer», gestrichelt)
#_formula(
  $S(lambda, T) = epsilon (2 pi h c^2) / lambda^5 dot 1 / (e^((h c) / (lambda k_B T)) - 1)$,
  [$S$ [W/m³]: Intensität],
  [pro Wellenlänge],
)
- $h = 6.626 dot 10^(-34) "Js"$ (Planck), $k_B = 1.38 dot 10^(-23) "J/K"$ (Boltzmann), $c$ [m/s]: Lichtgeschwindigkeit

=== Wien'sches Verschiebungsgesetz
#_formula(
  $lambda_"max" = b / T, quad T = b / lambda_"max"$,
  [$lambda_"max"$ [m]: Maximum von $S$],
  [$b = 2.8978 dot 10^(-3) "m K"$],
)
- CPU 80 °C: $b \/ 353.15 "K" = 8.2 "µm"$ (Infrarot). Sonne 5778 K: 502 nm
- *Farbe:* 1000 K rot, 2000 K orange, 6500 K weiss, darüber bläulich. Nie grün: Liegt das Maximum bei Grün, ergibt die Mischung mit Rot und Blau Weiss

=== Stefan-Boltzmann-Gesetz
Gesamte abgestrahlte Leistung (Summe über alle Wellenlängen):
#_formula(
  $P_"rad" = epsilon sigma A T^4$,
  [$P_"rad"$ [W], $A$ [m²]: Oberfläche],
  [$sigma = 5.67 dot 10^(-8) "W/(m² K⁴)"$],
)
- Schwarz: $epsilon = 1$. *Doppeltes $T$ [K] → #box($16 P_"rad"$)*
- Intensität an der Oberfläche: $I = P_"rad" \/ A = epsilon sigma T^4$. Kugel: $A = 4 pi R^2$

== Wärmeübertragung
#block(breakable: false, table(
  columns: (auto, 1fr),
  align: left + horizon,
  inset: 4pt,
  [*Leitung*], [durch Berührung (Tasse → Finger)],
  [*Strömung* \ (Konvektion)], [bewegtes Material trägt Wärme weg. _Natürlich:_ warme Luft steigt auf (Kühlkörper), _erzwungen:_ Lüfter],
  [*Strahlung*], [elektromagnetische Wellen, auch im Vakuum],
))
#_formula(
  $I_"E,rad" = epsilon sigma A (T^4 - T_"env"^4)$,
  [*Strahlung* netto:],
  [abgegeben $-$ absorbiert],
)
#_formula(
  $I_"E,cond" = h A (T - T_"env")$,
  [*Leitung* an Grenzfläche],
  [$A$ [m²]: Kontaktfläche],
)
- $I_"E"$ [W]: *Energiestrom* = Leistung, kein Strom in Ampere. Positiv: fliesst aus dem Körper
- $T$: Körper, $T_"env"$: Umgebung [K]. $h$ [W/(m²~K)]: Wärmeübergangskoeffizient, nicht die Planck-Konstante

=== Energiebilanz
#_formula(
  $I_"E,total" = sum_n plus.minus I_("E", n)$,
  [Summe mit Vorzeichen],
  [*Stationär* ($T$ konst.): #box($= 0$)],
)
#align(center, _balance)
+ Temperaturen in Kelvin umrechnen
+ Zuflüsse (elektrische Leistung, absorbiertes Licht #box($alpha I A_"bestrahlt"$)) und Abflüsse (Strahlung, Leitung) aufstellen
+ Stationär: $P_"zu" = I_"E,rad" + I_"E,cond"$, nach Gesuchtem auflösen
#block(breakable: false, table(
  columns: (1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [*nur Strahlung*], [*nur Leitung*],
  table.cell(fill: _hl, $display(T = root(4, T_"env"^4 + P_"zu" / (epsilon sigma A)))$),
  table.cell(fill: _hl, $display(T = T_"env" + P_"zu" / (h A))$),
))
- *Treibhauseffekt:* Sonnenlicht (sichtbar) dringt durch die Atmosphäre, die Erde strahlt Infrarot ab. CO#sub[2] absorbiert dieses und strahlt einen Teil zurück → Erde wird wärmer
