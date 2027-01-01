#import "../circuitDiagram.typ": *

#let _both(color: black) = (start: "stealth", end: "stealth", fill: color, scale: 0.3)
#let _light = orange.darken(10%)

// Plane wave travelling along y, E along z and B along x, in oblique projection
#let _planeWave = cetz.canvas({
  import cetz.draw: *
  let p(x, y, z) = (1.1 * y - 0.5 * x, z - 0.12 * y - 0.36 * x)
  let wave(y) = 0.55 * calc.sin(y * 180deg)
  let steps = range(0, 81).map(i => i / 20)
  line(p(0, -0.2, 0), p(0, 4.5, 0), stroke: _wire, mark: _tip(black))
  line(p(0, 0, 0), p(0, 0, 0.85), stroke: _wire, mark: _tip(black))
  line(p(0, 0, 0), p(1.1, 0, 0), stroke: _wire, mark: _tip(black))
  for i in range(1, 32) {
    let y = i / 8
    line(p(0, y, 0), p(1.3 * wave(y), y, 0), stroke: 0.3pt + red)
    line(p(0, y, 0), p(0, y, wave(y)), stroke: 0.3pt + blue)
  }
  line(..steps.map(y => p(1.3 * wave(y), y, 0)), stroke: 0.8pt + red)
  line(..steps.map(y => p(0, y, wave(y))), stroke: 0.8pt + blue)
  content(p(0, 4.5, 0), _lbl($y$), anchor: "west", padding: 0.04)
  content(p(0, 0, 0.85), _lbl($z$), anchor: "east", padding: 0.05)
  content(p(1.1, 0, 0), _lbl($x$), anchor: "east", padding: 0.05)
  content(p(0, 0.5, 0.55), _lbl(text(blue, $arrow(E)$)), anchor: "south", padding: 0.05)
  content(p(0.75, 0.5, 0), _lbl(text(red, $arrow(B)$)), anchor: "north", padding: 0.05)
  content(p(0, 4.1, 0.1), _lbl($c_0$), anchor: "south", padding: 0.05)
})

#let _waveAxes(x) = {
  import cetz.draw: *
  line((0, 0), (3.05, 0), stroke: _wire, mark: _tip(black))
  line((0, -0.5), (0, 0.8), stroke: _wire, mark: _tip(black))
  content((3.05, 0), _lbl(x), anchor: "south-east", padding: 0.05)
  content((0, 0.8), _lbl($E_z$), anchor: "west", padding: 0.08)
}
#let _overSpace = cetz.canvas({
  import cetz.draw: *
  _waveAxes($y$)
  let wave(shift) = range(0, 91).map(i => (i / 32, 0.42 * calc.cos((i / 32 - shift) / 1.3 * 360deg)))
  line(..wave(0.6), stroke: (paint: red, thickness: 0.6pt, dash: "dashed"))
  line(..wave(0.4), stroke: 0.8pt + blue)
  line((0.4, 0.52), (1.7, 0.52), stroke: 0.4pt, mark: _both())
  content((1.05, 0.52), _lbl($lambda$), anchor: "south", padding: 0.04)
  content((1.05, -0.45), _lbl[#text(blue)[$t_1$], #text(red)[$t_2 > t_1$]], anchor: "north", padding: 0.05)
})
#let _overTime = cetz.canvas({
  import cetz.draw: *
  _waveAxes($t$)
  _curve(t => calc.sin(t * 360deg), 2.2, 1.3, 0.42, n: 90)
  line((0.325, 0.52), (1.625, 0.52), stroke: 0.4pt, mark: _both())
  content((0.975, 0.52), _lbl($T$), anchor: "south", padding: 0.04)
  content((1.3, -0.45), _lbl[an festem Ort $y$], anchor: "north", padding: 0.05)
})

// Half-wave dipole with its radiation pattern I ~ sin^2(theta)
#let _dipoleAntenna = cetz.canvas({
  import cetz.draw: *
  for s in (-1, 1) {
    line(
      ..range(0, 46).map(i => {
        let a = i * 4deg
        let r = 1.15 * calc.pow(calc.sin(a), 2)
        (s * r * calc.sin(a), r * calc.cos(a))
      }),
      close: true,
      stroke: 0.7pt + _light,
      fill: _light.lighten(85%),
    )
    line((0, s * 0.05), (0, s * 0.6), stroke: 2pt + gray.darken(20%))
  }
  let a = 62deg
  let r = 1.15 * calc.pow(calc.sin(a), 2)
  line((0, 0), (r * calc.sin(a), r * calc.cos(a)), stroke: 0.5pt, mark: _tip(black, scale: 0.3))
  arc((0, 0.32), start: 90deg, delta: -a, radius: 0.32, stroke: 0.4pt)
  content((0.1, 0.3), _lbl($theta$), anchor: "south-west", padding: 0.02)
  content((0.62, 0.27), _lbl($I(theta)$), anchor: "north-west", padding: 0.02)
  line((-1.35, -0.6), (-1.35, 0.6), stroke: 0.4pt, mark: _both())
  for y in (-0.6, 0.6) { line((-1.4, y), (-0.05, y), stroke: _dash) }
  content((-1.35, 0), _lbl($ell$), anchor: "east", padding: 0.05)
})

#let _modulation = cetz.canvas({
  import cetz.draw: *
  let bits = (0, 1, 0, 0, 1)
  let w = 1
  let signal(y, label, f) = {
    content((0, y), _lbl(label), anchor: "east", padding: 0.08)
    for (i, bit) in bits.enumerate() {
      line(
        ..range(0, 49).map(k => (w * (i + k / 48), y + 0.2 * f(bit, k / 48))),
        stroke: 0.6pt + if bit == 1 { red } else { blue },
      )
    }
  }
  signal(1.1, [Amplitude (ASK)], (bit, t) => bit * calc.sin(t * 1080deg))
  signal(0.55, [Frequenz (FSK)], (bit, t) => calc.sin(t * 720deg * (1 + bit)))
  signal(0, [Phase (PSK)], (bit, t) => calc.sin(t * 1080deg + bit * 180deg))
  for i in range(6) { line((w * i, -0.25), (w * i, 1.6), stroke: _dash) }
  for (i, bit) in bits.enumerate() { content((w * (i + 0.5), 1.38), _lbl[#bit], anchor: "south", padding: 0.02) }
})

// Plane wave hitting a wall with a hole of half width d
#let _hole(d, spherical) = cetz.canvas({
  import cetz.draw: *
  for x in (-0.75, -0.6, -0.45, -0.3, -0.15) { line((x, -0.6), (x, 0.6), stroke: 0.6pt + blue) }
  for s in (-1, 1) { line((0, s * d), (0, s * 0.65), stroke: 2pt + gray.darken(30%)) }
  for i in range(1, 7) {
    let r = 0.15 * i
    if spherical {
      arc((r * calc.cos(75deg), -r * calc.sin(75deg)), start: -75deg, delta: 150deg, radius: r, stroke: 0.6pt + blue)
    } else {
      line((r, -d), (r, d), stroke: 0.6pt + blue)
      for s in (-1, 1) { arc((r, s * d), start: 0deg, delta: s * 35deg, radius: r, stroke: 0.3pt + blue.lighten(40%)) }
    }
  }
})

#let _media(w, h) = {
  import cetz.draw: *
  rect((-w, -h), (w, 0), fill: blue.lighten(88%), stroke: none)
  line((-w, 0), (w, 0), stroke: 0.6pt + blue)
}
#let _ray(from, to, thick: true, at: 60%) = {
  import cetz.draw: *
  let stroke = (if thick { 1pt } else { 0.5pt }) + _light
  line(from, to, stroke: stroke)
  line(from, (from, at, to), stroke: stroke, mark: _tip(_light, scale: 0.35))
}
#let _refraction = cetz.canvas({
  import cetz.draw: *
  _media(1.2, 0.95)
  line((0, -0.95), (0, 0.95), stroke: _dash)
  let (a, b) = (45deg, 32.1deg)
  _ray((-0.9, 0.9), (0, 0))
  _ray((0, 0), (0.9, 0.9), thick: false)
  _ray((0, 0), (0.95 * calc.tan(b), -0.95))
  arc((0, 0.4), start: 90deg, delta: a, radius: 0.4, stroke: 0.4pt)
  arc((0, 0.4), start: 90deg, delta: -a, radius: 0.4, stroke: 0.4pt)
  arc((0, -0.45), start: -90deg, delta: b, radius: 0.45, stroke: 0.4pt)
  content((-0.12, 0.43), _lbl($alpha$), anchor: "south", padding: 0.03)
  content((0.14, 0.43), _lbl($alpha$), anchor: "south", padding: 0.03)
  content((0.1, -0.45), _lbl($beta$), anchor: "north", padding: 0.03)
  content((-1.15, 0.12), _lbl($n_1$), anchor: "south-west", padding: 0.02)
  content((-1.15, -0.12), _lbl($n_2 > n_1$), anchor: "north-west", padding: 0.02)
})
#let _totalReflection = cetz.canvas({
  import cetz.draw: *
  let h = 0.75
  translate((-1.15, 0))
  rect((-0.25, -0.95), (2.75, 0), fill: blue.lighten(88%), stroke: none)
  line((-0.25, 0), (2.75, 0), stroke: 0.6pt + blue)
  let hit(b) = (h * calc.tan(b), 0)
  let (x1, x2, x3) = (30deg, 48.8deg, 61deg).map(b => h * calc.tan(b))
  _ray((0, -h), (x1, 0))
  _ray((x1, 0), (x1 + 0.8 * calc.tan(41.7deg), 0.8))
  _ray((0, -h), (x2, 0))
  _ray((x2, 0), (x3 - 0.06, 0), at: 75%)
  _ray((0, -h), (x3, 0))
  _ray((x3, 0), (x3 + 0.95 * calc.tan(61deg) * 0.75, -0.95 * 0.75))
  _node((0, -h))
  line((x2, -0.55), (x2, 0.3), stroke: _dash)
  arc((x2, -0.35), start: -90deg, delta: -48.8deg, radius: 0.35, stroke: 0.4pt)
  content((x2, -0.36), _lbl($beta_G$), anchor: "north", padding: 0.03)
  content((x2 + 0.1, 0.04), _lbl($alpha = 90°$), anchor: "south-west", padding: 0.05)
  content((-0.2, 0.12), _lbl($n_1$), anchor: "south-west", padding: 0.02)
  content((-0.2, -0.12), _lbl($n_2$), anchor: "north-west", padding: 0.02)
})

= Elektromagnetische Wellen

== Entstehung
Veränderliche Felder erzeugen sich gegenseitig:
#_formula(
  $integral_gamma arrow(E) dot dif arrow(gamma) = -(dif Phi_B) / (dif t)$,
  [veränderliches $arrow(B)$ → $arrow(E)$],
  [(Induktionsgesetz)],
)
#_formula(
  $integral_gamma arrow(B) dot dif arrow(gamma) = mu_0 I + mu_0 epsilon_0 (dif Phi_E) / (dif t)$,
  [Strom oder veränder-],
  [liches $arrow(E)$ → $arrow(B)$],
)
- *Primärfelder:* von Ladungen und Strömen. *Sekundärfelder:* von veränderlichen Flüssen
- Sekundärfelder ändern sich selbst wieder → erzeugen neue Felder → *Welle*, breitet sich auch ohne Ladungen und im Vakuum aus
- Quelle: *beschleunigte Ladungen*, z.~B. Wechselstrom in einer Antenne

== Ebene Welle
#align(center, _planeWave)
- $arrow(E)$, $arrow(B)$ und Ausbreitungsrichtung stehen paarweise *senkrecht*. Senkrecht zur Ausbreitung ist das Feld überall gleich
#_formula(
  $E_z (y, t) = E_0 sin(2 pi f t - k y)$,
  [$E_0$ [V/m]: Amplitude],
  [$k$ [1/m]: Wellenzahl],
)
#grid(
  columns: (1fr, 1fr),
  align: center,
  _overSpace, _overTime,
)
- $-k y$: Welle läuft nach *rechts* ($+y$), $+k y$: nach *links*
#_formula(
  $c_0 = lambda / T = lambda f$,
  [$lambda$ [m]: Wellenlänge],
  [$c_0 approx 3 dot 10^8 "m/s"$ (Vakuum, Luft)],
)
#_formula(
  $k = (2 pi) / lambda, quad lambda = c_0 / f, quad T = 1 / f$,
  [$f$ [Hz]: Frequenz],
  [$T$ [s]: Periode],
)
- Laufzeit für Strecke $s$: $t = s \/ c$. Es gilt $c_0 = 1 \/ sqrt(mu_0 epsilon_0)$

=== Spektrum
#block(breakable: false, table(
  columns: (1fr, auto, auto),
  align: center + horizon,
  inset: 3.5pt,
  [*Bereich*], [$lambda$], [$f$],
  [Radio], [> 30 cm], [< 1 GHz],
  [Mikrowellen], [30 cm – 1 mm], [1 – 300 GHz],
  [Infrarot], [1 mm – 700 nm], [0.3 – 430 THz],
  [*Licht* (rot – violett)], [700 – 400 nm], [430 – 750 THz],
  [UV], [400 – 10 nm], [0.75 – 30 PHz],
  [Röntgen, $gamma$], [< 10 nm], [> 30 PHz],
))
- UKW-Radio 100 MHz: 3 m, WLAN 2.4 GHz: 12.5 cm. Glasfaser und Fernbedienung: Infrarot
- Höheres $f$ → kürzeres $lambda$, mehr Energie. *Ionisierend* (DNA-Schäden) ab ca. $lambda < 100 "nm"$

== Dipolantenne (Halbwellendipol)
#block(breakable: false, grid(
  columns: (1fr, auto),
  align: horizon,
  column-gutter: 4pt,
  [
    #_formula($ell approx lambda / 2 = c_0 / (2 f)$, [$ell$ [m]: Länge des Dipols])
    - *Richtwirkung:* Intensität $I$ maximal quer zur Antenne ($theta = 90°$), null in Stabrichtung
  ],
  _dipoleAntenna,
))
- *Reziprozität:* Empfangsantenne hat gleiche Länge und Richtwirkung wie Sendeantenne
- *Empfang:* $arrow(F) = q arrow(E)$ verschiebt Ladungen im Stab → Wechselspannung. Am besten Stab parallel zu $arrow(E)$

== Modulation
Welle verändern, um Information zu übertragen:
#align(center, _modulation)
- $2^n$ unterscheidbare Zustände übertragen $n$ Bits pro Symbol (4 Zustände: 00, 01, 10, 11)

== Wellenphänomene
=== Interferenz
Zwei gleiche Wellen auf verschieden langen Wegen:
#block(breakable: false, table(
  columns: (1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [*konstruktiv*], [*destruktiv*],
  table.cell(fill: _hl, $Delta s = m lambda$), table.cell(fill: _hl, $Delta s = (m + 1\/2) lambda$),
))
- $Delta s$ [m]: Wegunterschied, $m = 0, 1, 2, ...$
- Funklöcher durch Reflexionen; _Noise Cancelling_ nutzt invertierten Schall

=== Beugung (Diffraktion)
#block(breakable: false, table(
  columns: (1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  _hole(0.06, true), _hole(0.35, false),
  [Loch $lt.tilde lambda$: *Kugelwelle*], [Loch $>> lambda$: *Strahl*],
))
- Objekt $<< lambda$: Welle schliesst sich dahinter, kein Schatten
- *Auflösung:* Um Strukturen der Grösse $L$ zu sehen, braucht es $lambda lt.tilde L$. Lichtmikroskop: bis ca. 200 nm, keine Atome

== Brechung und Reflexion
#_formula(
  $n = c_0 / c_"Medium"$,
  [$n >= 1$: Brechungsindex, ohne Einheit],
  [Luft $approx 1$, Wasser 1.33, Glas $approx 1.5$],
)
- Im Medium: $c$ und $lambda$ um Faktor $n$ kleiner, *$f$ bleibt gleich*
#block(breakable: false, grid(
  columns: (1fr, 1fr),
  align: center + horizon,
  row-gutter: 5pt,
  _refraction, _totalReflection,
  [*Brechung*], [*Totalreflexion*],
))
#_formula(
  $sin(alpha) / sin(beta) = c_1 / c_2 = n_2 / n_1$,
  [*Snellius:* $n_1 sin(alpha) = n_2 sin(beta)$],
  [Winkel immer *zum Lot* messen],
)
- Ins dichtere Medium (grösseres $n$): *zum Lot hin*, ins dünnere: vom Lot weg. Reflexion: Einfallswinkel = Ausfallswinkel
#_formula(
  $sin(beta_G) = n_1 / n_2$,
  [Grenzwinkel der *Totalreflexion*,],
  [Wasser → Luft: $beta_G = 48.8°$],
)
- Nur vom dichteren ins dünnere Medium: Für $beta > beta_G$ tritt nichts aus. Hält das Licht in der *Glasfaser*
- *Dispersion:* $n$ hängt von $lambda$ ab → Farben werden verschieden stark gebrochen (Prisma, Regenbogen), violett stärker als rot
