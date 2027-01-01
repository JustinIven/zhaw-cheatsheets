#import "../circuitDiagram.typ": *

// Follows the field of a positive pole at (-a, 0) and a negative pole at (a, 0) inside a w x h box
#let _trace(a, angle, w, h, from: 1) = {
  let (x, y) = (-from * a + 0.1 * calc.cos(angle), 0.1 * calc.sin(angle))
  let pts = ((x, y),)
  let hit = false
  for _ in range(200) {
    let (r1, r2) = (calc.norm(x + a, y), calc.norm(x - a, y))
    if (if from > 0 { r2 } else { r1 }) < 0.1 {
      hit = true
      break
    }
    if calc.abs(x) > w or calc.abs(y) > h { break }
    let ex = (x + a) / calc.pow(r1, 3) - (x - a) / calc.pow(r2, 3)
    let ey = y / calc.pow(r1, 3) - y / calc.pow(r2, 3)
    let n = calc.norm(ex, ey)
    x += from * 0.04 * ex / n
    y += from * 0.04 * ey / n
    pts.push((x, y))
  }
  (if from > 0 { pts } else { pts.rev() }, hit)
}
#let _poles(a, w, h, angles) = for angle in angles {
  let (pts, hit) = _trace(a, angle, w, h)
  _flow(pts)
  if not hit { _flow(_trace(a, 180deg - angle, w, h, from: -1).first()) }
}

#let _pointCharge(positive) = cetz.canvas({
  for i in range(8) {
    let p(r) = (r * calc.cos(i * 45deg), r * calc.sin(i * 45deg))
    _flow(if positive { (p(0.1), p(0.45), p(0.65)) } else { (p(0.65), p(0.35), p(0.1)) })
  }
  _charge((0, 0), positive)
})
#let _dipole = cetz.canvas({
  _poles(0.4, 0.95, 0.65, (0deg, 40deg, -40deg, 80deg, -80deg, 125deg, -125deg, 180deg))
  _charge((-0.4, 0), true)
  _charge((0.4, 0), false)
})
#let _plates = cetz.canvas({
  import cetz.draw: *
  for x in range(5) { _flow(((0.12 + 0.24 * x, 0.9), (0.12 + 0.24 * x, 0.45), (0.12 + 0.24 * x, 0.1))) }
  rect((0, 0.9), (1.2, 1), fill: red.lighten(50%), stroke: 0.5pt)
  rect((0, 0), (1.2, 0.1), fill: blue.lighten(50%), stroke: 0.5pt)
  content((0, 0.95), _lbl($+$), anchor: "east", padding: 0.05)
  content((0, 0.05), _lbl($-$), anchor: "east", padding: 0.05)
  content((1.2, 0.5), _lbl($d$), anchor: "west", padding: 0.05)
})

#let _barMagnet = cetz.canvas({
  import cetz.draw: *
  _poles(0.45, 1.02, 0.75, (50deg, -50deg, 90deg, -90deg, 140deg, -140deg, 180deg))
  rect((-0.55, -0.13), (0, 0.13), fill: red.lighten(50%), stroke: 0.5pt)
  rect((0, -0.13), (0.55, 0.13), fill: green.lighten(50%), stroke: 0.5pt)
  content((-0.4, 0), _lbl[*N*])
  content((0.4, 0), _lbl[*S*])
  line((0.22, 0), (-0.22, 0), stroke: 0.5pt + blue, mark: _tip(blue, scale: 0.3))
})
#let _wireField = cetz.canvas({
  import cetz.draw: *
  for r in (0.28, 0.48, 0.7) {
    circle((0, 0), radius: r, stroke: 0.5pt + blue)
    line((r, -0.02), (r, 0.04), stroke: 0.5pt + blue, mark: _tip(blue, scale: 0.3))
    line((-r, 0.02), (-r, -0.04), stroke: 0.5pt + blue, mark: _tip(blue, scale: 0.3))
  }
  _perp((0, 0), true, color: red)
  content((0.07, 0.05), _lbl(text(red, $I$)), anchor: "south-west", padding: 0.03)
  content((0.7, 0), _lbl(text(blue, $B$)), anchor: "west", padding: 0.06)
})
#let _coilField = cetz.canvas({
  import cetz.draw: *
  for y in (-0.16, 0, 0.16) { _flow(((-0.9, 1.6 * y), (-0.5, y), (0.1, y), (0.5, y), (0.9, 1.6 * y))) }
  for s in (-1, 1) {
    bezier((0.6, s * 0.24), (-0.6, s * 0.24), (1.3, s * 0.85), (-1.3, s * 0.85), stroke: 0.5pt + blue)
    line((0.02, s * 0.697), (-0.04, s * 0.697), stroke: 0.5pt + blue, mark: _tip(blue, scale: 0.3))
  }
  for i in range(5) {
    _perp((-0.48 + 0.24 * i, 0.38), true, color: red)
    _perp((-0.48 + 0.24 * i, -0.38), false, color: red)
  }
  content((0.9, 0), _lbl[*N*], anchor: "west", padding: 0.03)
  content((-0.9, 0), _lbl[*S*], anchor: "east", padding: 0.03)
})

#let _rightHand = cetz.canvas({
  import cetz.draw: *
  _vec((0, 0), (0.9, 0), [$arrow(v)$ bzw. $I$: Daumen], "west", green.darken(30%))
  _vec((0, 0), (0, 0.8), [$arrow(B)$: Zeigefinger], "west", blue)
  _vec((0, 0), (-0.5, -0.4), [$arrow(F)_L$: Mittelfinger], "north-west", red)
})

#let _spectrometer = cetz.canvas({
  import cetz.draw: *
  let (x, r) = (2.1, 0.65)
  for i in range(4) {
    for j in range(5) { _perp((x + 0.2 + 0.32 * i, 0.15 - 0.4 * j), true, color: blue.lighten(40%), r: 0.06) }
  }
  content((x + 1.3, -0.65), _lbl(text(blue, $B$)), anchor: "west", padding: 0.05)
  line((0, 0), (x, 0), stroke: 0.8pt)
  arc((x, 0), start: 90deg, delta: -180deg, radius: r, stroke: 0.8pt)
  for px in (0, 1.1) { for s in (-1, 1) { line((px, s * 0.05), (px, s * 0.3), stroke: 1.2pt + gray) } }
  _charge((0, 0), true)
  content((0, 0.3), _lbl($phi = U$), anchor: "south", padding: 0.04)
  content((1.1, 0.3), _lbl($phi = 0$), anchor: "south", padding: 0.04)
  _vec((1.2, 0), (1.7, 0), $v$, "south", green.darken(30%))
  _vec((x + r, -r), (x + 0.27, -r), $F_L$, "south", red)
  line((x, -0.85), (x, -1.55), stroke: 1.2pt + gray)
  content((x, -1.45), _lbl[Schirm], anchor: "east", padding: 0.08)
  let both = (start: "stealth", end: "stealth", fill: black, scale: 0.3)
  line((x - 0.25, -0.02), (x - 0.25, -2 * r), stroke: 0.4pt, mark: both)
  content((x - 0.25, -r), _lbl($d = 2 r$), anchor: "east", padding: 0.05)
})

// Loop seen along its axis, B upwards; the marked side a starts on the left and turns clockwise by theta.
// Force on a current I in direction z (towards the viewer): z x B = -x
#let _loop(theta, aTowards) = cetz.canvas({
  import cetz.draw: *
  let l = 0.5
  let a = (-l * calc.cos(theta), l * calc.sin(theta))
  let b = (-a.at(0), -a.at(1))
  line((-0.75, 0), (0.75, 0), stroke: _dash)
  line(a, b, stroke: 1pt + gray)
  for (p, towards, name) in ((a, aTowards, [a]), (b, not aTowards, [b])) {
    let dir = if towards { -1 } else { 1 }
    line(p, (p.at(0) + 0.5 * dir, p.at(1)), stroke: 0.8pt + red, mark: _tip(red))
    _perp(p, towards)
    let up = p.at(1) > 0
    content(
      (p.at(0), p.at(1) + if up { 0.07 } else { -0.07 }),
      _lbl(name),
      anchor: if up { "south" } else { "north" },
      padding: 0.04,
    )
  }
})

= Elektrische und magnetische Felder

== Feld
- *Feld:* ordnet jedem Raumpunkt $arrow(r)$ zu jeder Zeit $t$ eine Grösse zu. _Skalarfeld:_ Zahl (z.~B. Temperatur), _Vektorfeld:_ Vektor (z.~B. Wind, $arrow(E)$, $arrow(B)$)
- *Superposition:* Felder mehrerer Quellen vektoriell addieren. Beträge nur auf einer Linie: gleiche Richtung $+$, entgegengesetzt $-$
- *Ohne Pfeil = Betrag:* $E = |arrow(E)|$, $B = |arrow(B)|$, $F = |arrow(F)|$, $v = |arrow(v)|$; Richtung separat bestimmen
#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [], [*elektrisch* $arrow(E)$], [*magnetisch* $arrow(B)$],
  [Einheit], [$["N/C"] = ["V/m"]$], [Tesla $["T"] = ["kg/(C s)"]$],
  [erzeugt durch], [Ladungen, \ veränderliches $arrow(B)$], [Ströme, \ veränderliches $arrow(E)$],
  [Kraft auf], [jede Ladung], [nur *bewegte* Ladung],
  [Feldlinien], [von $+$ nach $-$], [aussen von N nach S, geschlossen],
))

== Elektrisches Feld
*Kraft pro Ladung*, unabhängig von der Probeladung:
#_formula(
  $arrow(F) = q_p arrow(E), quad F = |q_p| E$,
  [$arrow(E)$ [N/C]: Feld am Ort von $q_p$],
  [$q_p$ [C]: Probeladung],
)
- $q_p > 0$: Kraft in Feldrichtung, $q_p < 0$ (Elektron): dagegen
#_formula(
  $arrow(E)(arrow(r)) = 1 / (4 pi epsilon_0) q / (|arrow(r) - arrow(r)_q|^2) (arrow(r) - arrow(r)_q) / (|arrow(r) - arrow(r)_q|)$,
  [Feld einer Punktladung],
  [$q$ [C] am Ort $arrow(r)_q$],
)
#_formula(
  $E = 1 / (4 pi epsilon_0) (|q|) / r^2$,
  [Betrag, $r = |arrow(r) - arrow(r)_q|$ [m]: Abstand],
  [doppelter Abstand → $1 \/ 4$ des Feldes],
)
#_formula(
  $E = U / d$,
  [homogenes Feld (Plattenkond.)],
  [$U$ [V], $d$ [m]: Plattenabstand],
)
#block(breakable: false, table(
  columns: (1fr, 1fr, auto, auto),
  align: center + horizon,
  inset: 3pt,
  _pointCharge(true), _pointCharge(false), _dipole, _plates,
  [$+$: weg], [$-$: hin], [Dipol], [Kondensator],
))
#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [], [*mit Ladung $q_p$*], [*pro Ladung* ($div q_p$)],
  [Vektor], [Kraft $arrow(F)$ [N]], [Feld $arrow(E)$ [N/C]],
  [Skalar], [Pot. Energie $cal(E)$ [J]], [Potential $phi$ [V]],
))

== Magnetfeld
- Immer Nord- *und* Südpol; Teilen ergibt zwei ganze Magnete
- Gleiche Pole stossen sich ab, ungleiche ziehen sich an. Magnet (Dipol) richtet sich entlang der Feldlinien aus
- Symbole: $dot.o$ aus der Ebene heraus, $times.o$ in die Ebene hinein
#block(breakable: false, table(
  columns: (1fr, 1fr, 1fr),
  align: center + horizon,
  inset: (x: 2pt, y: 4pt),
  _barMagnet, _wireField, _coilField,
  [Stabmagnet], [gerader Leiter], [Spule (Schnitt)],
))
- *Faustregel (rechte Hand):* Daumen = technische Stromrichtung $I$, gekrümmte Finger = Richtung von $B$. Feld wird mit Abstand zum Leiter schwächer
- *Spule:* Finger = Strom, Daumen = Feld im Innern (Nordpol). Mehr Windungen → stärkeres Feld

== Lorentzkraft
#_formula(
  $arrow(F)_L = q arrow(v) times arrow(B), quad F_L = |q| v B sin(phi)$,
  [$v$ [m/s], $B$ [T]],
  [$phi$: Winkel $arrow(v)$, $arrow(B)$],
)
#block(breakable: false, grid(
  columns: (auto, 1fr),
  column-gutter: 6pt,
  align: horizon,
  _rightHand, [*Rechte-Hand-Regel* für $q > 0$. Für $q < 0$ (Elektron) Kraft umkehren],
))
- $arrow(v) = 0$ oder $arrow(v) parallel arrow(B)$: *keine Kraft*; $arrow(v) perp arrow(B)$: maximal
- $arrow(F)_L perp arrow(v)$: ändert nur die Richtung, nicht den Betrag von $v$
#_formula(
  $arrow(F)_"elmag" = q (arrow(E) + arrow(v) times arrow(B))$,
  [Gesamtkraft auf eine Ladung],
  [(elektrisch + Lorentz)],
)
#_formula(
  $F_"elmag" = |q| |E plus.minus v B|$,
  [falls $arrow(v) perp arrow(B)$ und $arrow(E) parallel arrow(F)_L$],
  [$+$ gleiche, $-$ Gegenrichtung],
)
#_formula(
  $F = I ell B sin(phi)$,
  [Leiter senkrecht zu $arrow(B) => sin(phi) = 1$],
  [$ell$ [m]: Leiterlänge im Feld],
)

=== Skalar- und Kreuzprodukt
#block(fill: _hl, inset: 5pt, radius: 2pt, width: 100%, breakable: false)[
  $ arrow(a) dot arrow(b) = a_x b_x + a_y b_y + a_z b_z = |arrow(a)| |arrow(b)| cos(phi) $
  $
    arrow(a) times arrow(b) = vec(a_y b_z - a_z b_y, a_z b_x - a_x b_z, a_x b_y - a_y b_x), quad |arrow(a) times arrow(b)| = |arrow(a)| |arrow(b)| sin(phi)
  $
]
- *Skalarprodukt:* Zahl; $0$ falls senkrecht. $arrow(a) dot arrow(a) = |arrow(a)|^2$
- *Kreuzprodukt:* Vektor senkrecht zu $arrow(a)$ und $arrow(b)$; $arrow(0)$ falls parallel. #box($arrow(b) times arrow(a) = -arrow(a) times arrow(b)$)

== Kreisbahn und Massenspektrometer
$arrow(v) perp arrow(B)$, $B$ konstant: Lorentzkraft wirkt als Zentripetalkraft → *Kreisbahn*:
#_formula(
  $q v B = m v^2 / r quad => quad m = (q B r) / v$,
  [$r$ [m]: Bahnradius],
  [$m$ [kg], $v$ [m/s]],
)
- $B$ aus der Ebene ($dot.o$): $q > 0$ dreht im Uhrzeigersinn, $q < 0$ dagegen
- Krümmungsrichtung → Vorzeichen von $q$; Radius → Impuls $m v = q B r$. Spirale: Teilchen wird langsamer
#align(center, _spectrometer)
+ Beschleunigen mit $U$: $q U = 1/2 m v^2 => v = sqrt(2 q U \/ m)$
+ Halbkreis im Magnetfeld: $d = 2 r = (2 m v) / (q B)$
+ Einsetzen:
#_formula(
  $d = 2 / B sqrt((2 m U) / q), quad m = (q B^2 d^2) / (8 U)$,
  [$d$ [m]: Abstand],
  [$U$ [V], $B$ [T]],
)

== Energie im Feld
#_formula(
  $w = epsilon_0 / 2 E^2 + (epsilon_0 c^2) / 2 B^2$,
  [$w$ [J/m³]: Energiedichte],
  [$c approx 3 dot 10^8 "m/s"$],
)
#_formula(
  $cal(E) = integral_V w dif V$,
  [$cal(E)$ [J]: Energie im Volumen $V$],
  [homogenes Feld: $cal(E) = w V$],
)
- Kondensator speichert im $arrow(E)$-Feld, Spule im $arrow(B)$-Feld

== Motor und Generator
#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [], [*Motor*], [*Generator*],
  [Ursache], [Strom durch Leiter], [Leiter wird bewegt],
  [$arrow(F)_L$], [senkrecht zum Leiter], [entlang des Leiters],
  [Folge], [Leiter bewegt sich], [Strom fliesst],
  [Energie], [elektrisch → mech.], [mech. → elektrisch],
))
=== Gleichstrommotor
Leiterschlaufe (Blick entlang der Achse), $arrow(B)$ nach oben, $theta$: Drehwinkel der Seite a, rot: Kraft
#block(breakable: false, table(
  columns: (1fr, 1fr, 1fr),
  align: center + horizon,
  inset: (x: 2pt, y: 4pt),
  _loop(40deg, false), _loop(215deg, false), _loop(215deg, true),
  [$theta < 180°$: \ dreht ↻], [$theta > 180°$: \ Kraft dreht zurück ↺], [Strom umgepolt: \ dreht weiter ↻],
))
- Stromrichtung bei $theta = 180°$ umkehren → dauernde Drehung. Übernimmt der *Schleifkontakt* (Kommutator) an der Gleichstromquelle
- *Totpunkt* (Kräfte ohne Drehwirkung) überwindet das Schwungrad

=== Generator
#_formula(
  $U(t) = U_0 sin(omega t + phi_0)$,
  [$omega = 2 pi f$ [1/s]: Drehung],
  [$U_0$ [V]: Amplitude],
)
- Gleichmässig drehende Schlaufe → *Wechselspannung*. Maximal, wenn die Leiter quer zu $arrow(B)$ laufen, null bei $arrow(v) parallel arrow(B)$

== Anwendungen
- *Tintenstrahldrucker* (industriell): Tropfen wird geladen und im $arrow(E)$-Feld abgelenkt; mehr Ladung → stärkere Ablenkung
- *Bildschirm-/Röntgenröhre:* $arrow(E)$-Feld beschleunigt Elektronen von Kathode ($-$) zu Anode ($+$)
- *Teilchendetektor:* Bahnkrümmung im $arrow(B)$-Feld → Ladung, Impuls
- *Harddisk:* Ferromagnetisches Material wird abschnittweise dauerhaft magnetisiert, Richtung codiert die Bits
