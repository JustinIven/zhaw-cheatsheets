#import "@preview/cetz:0.4.2"

#let _lbl(body) = text(6pt, body)
#let _arrow = (end: "stealth", fill: black, scale: 0.4)

// Gaussian plane: z as point/pointer with normal (x, y) and polar (r, phi) form
#let _gaussPlane = cetz.canvas({
  import cetz.draw: *
  let (x, y) = (2.2, 1.4)
  let ang = calc.atan2(x, y)
  line((-0.3, 0), (2.9, 0), mark: _arrow, stroke: 0.5pt)
  line((0, -0.3), (0, 1.9), mark: _arrow, stroke: 0.5pt)
  content((2.9, 0), _lbl($"Re"$), anchor: "north-east", padding: 0.05)
  content((0, 1.9), _lbl($"Im"$), anchor: "north-west", padding: 0.05)
  line((x, 0), (x, y), stroke: 0.6pt + red)
  line((0, y), (x, y), stroke: (paint: gray, dash: "dashed", thickness: 0.4pt))
  line((0, 0), (x, 0), stroke: 0.6pt + red)
  arc((0, 0), start: 0deg, stop: ang, radius: 0.6, anchor: "origin", stroke: 0.5pt + blue)
  content((0.45 * calc.cos(ang / 2), 0.45 * calc.sin(ang / 2)), _lbl(text(blue)[$phi$]))
  line((0, 0), (x, y), mark: _arrow, stroke: 0.8pt + blue)
  circle((x, y), radius: 0.04, fill: black, stroke: none)
  content((x, y), _lbl($z = x + i y$), anchor: "south-west", padding: 0.04)
  content((x / 2, y / 2), _lbl(text(blue)[$r = |z|$]), anchor: "south-east", padding: 0.04)
  content((x / 2, 0), _lbl(text(red)[$x = r cos phi$]), anchor: "north", padding: 0.05)
  content((x, y / 2), _lbl(text(red)[$y = r sin phi$]), anchor: "west", padding: 0.05)
  content((0, y), _lbl($y$), anchor: "east", padding: 0.05)
})

= Komplexe Zahlen
== Grundbegriffe
$ CC = {z | z = x + i y "mit" x, y in RR}, quad i^2 = -1, quad RR subset CC $
- *Realteil* $"Re"(z) = x$, *Imaginärteil* $"Im"(z) = y$
- Darstellung als Punkt $P_z = (x, y)$ bzw. Zeiger in der *Gaussschen Zahlenebene*
- *Konjugiert komplex:* $z^* = x - i y$ (Spiegelung an $x$-Achse)
- *Betrag:* $|z| = sqrt(x^2 + y^2) = sqrt(z dot z^*)$ (Zeigerlänge)

== Darstellungsformen
#table(
  columns: 2,
  align: left + horizon,
  [Normalform], [$z = x + i y$],
  [Trigonometrisch], [$z = r(cos phi + i sin phi)$],
  [Exponential], [$z = r e^(i phi)$],
)
$r = |z|$, $phi$ = Argument/Phase (Winkel zur $x$-Achse):
$ x = r cos phi, quad y = r sin phi, quad phi = arctan(y/x) $
#align(center, _gaussPlane)
*Euler:* $e^(i phi) = cos phi + i sin phi$, $2 pi$-periodisch: $e^(i(phi + k 2 pi)) = e^(i phi)$.
Winkel: $phi = arctan(y\/x)$ und Quadrant beachten ($x < 0$: $+pi$).

== Grundrechenarten
$z_1 = x_1 + i y_1$, $z_2 = x_2 + i y_2$:
$
  z_1 plus.minus z_2 & = (x_1 plus.minus x_2) + i(y_1 plus.minus y_2) \
  z_1 dot z_2 & = (x_1 x_2 - y_1 y_2) + i(x_1 y_2 + x_2 y_1) \
  z_1 / z_2 & = (z_1 z_2^*) / (z_2 z_2^*) = (x_1 x_2 + y_1 y_2) / (x_2^2 + y_2^2) + i (y_1 x_2 - x_1 y_2) / (x_2^2 + y_2^2)
$
Polarform:
$
   z_1 z_2 = & r_1 r_2 e^(i(phi_1 + phi_2)) \
  z_1/ z_2 = & r_1 / r_2 e^(i(phi_1 - phi_2))
$
Abgeschlossen ($z_2 != 0$), kommutativ, assoziativ, distributiv.

== Potenzen und Wurzeln
*Potenz* ($n in NN$): $z^n = r^n e^(i n phi) = r^n (cos(n phi) + i sin(n phi))$

*Fundamentalsatz der Algebra:* $a_n z^n + ... + a_1 z + a_0 = 0$ mit $a_i, z in CC$ hat in $CC$ genau $n$ Lösungen:
$ P_n (z) = a_n (z - z_1)(z - z_2) dots.c (z - z_n) $
Alle $a_i in RR$ $=>$ komplexe Lösungen treten als konjugiert komplexe Paare auf.

*Wurzel:* $z = root(n, a)$, falls $z^n = a$. Für $a = r_0 e^(i phi)$ ($r_0 > 0$, $n >= 2$) genau $n$ Lösungen:
$ z_k = root(n, r_0) e^(i phi_k), quad phi_k = (phi + k dot 2 pi) / n, quad k = 0, ..., n - 1 $
Liegen auf Kreis mit Radius $root(n, r_0)$, bilden regelmässiges $n$-Eck.
