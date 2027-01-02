#import "../circuitDiagram.typ": *

// Power of a point source spreading over 1, 4 and 9 unit areas
#let _spreading = cetz.canvas({
  import cetz.draw: *
  let corner(r, y, z) = (1.25 * r + 0.14 * r * y, 0.3 * r * z + 0.1 * r * y)
  for r in (3, 2, 1) {
    let grid = range(r + 1).map(i => i / r * 2 - 1)
    line(corner(r, -1, -1), corner(r, 1, -1), corner(r, 1, 1), corner(r, -1, 1), close: true, fill: yellow.lighten(80%).transparentize(25%), stroke: 0.5pt)
    for g in grid {
      line(corner(r, g, -1), corner(r, g, 1), stroke: 0.4pt)
      line(corner(r, -1, g), corner(r, 1, g), stroke: 0.4pt)
    }
    content(corner(r, -1, -1), _lbl(([$r$: $I$], [$2r$: $I\/4$], [$3r$: $I\/9$]).at(r - 1)), anchor: "north-east", padding: 0.04)
  }
  for (y, z) in ((-1, -1), (1, -1), (1, 1), (-1, 1)) { line((0, 0), corner(3, y, z), stroke: 0.4pt + red) }
  circle((0, 0), radius: 0.08, fill: orange, stroke: none)
  content((0, 0), _lbl($P$), anchor: "east", padding: 0.12)
})

#let _decay = cetz.canvas({
  import cetz.draw: *
  let (sx, sy) = (0.62, 0.95)
  rect((0, 0), (2.2, 1.1), fill: orange.lighten(88%), stroke: none)
  line((-0.5, sy), (0, sy), stroke: 0.8pt + blue)
  _axes(2.4, 1.3, $x$, $I_L$)
  _curve(x => calc.exp(-x), 3.5, sx, sy)
  line((0, sy / calc.e), (sx, sy / calc.e), (sx, 0), stroke: _dash)
  content((-0.03, sy), _lbl($I_(L_0)$), anchor: "south-east", padding: 0.05)
  content((0, sy / calc.e), _lbl[37%], anchor: "east", padding: 0.05)
  content((sx, 0), _lbl($1\/alpha$), anchor: "north", padding: 0.05)
})

// Two neighbouring pulses; each keeps its area while it spreads
#let _pulses(width) = cetz.canvas({
  import cetz.draw: *
  let pulse(x, m) = 0.2 / width * calc.exp(-calc.pow((x - m) / width, 2) / 2)
  line((0, 0), (2.1, 0), stroke: _wire)
  for m in (0.95, 1.85) { _curve(x => pulse(x, m), 2.8, 0.75, 0.75, color: gray) }
  _curve(x => pulse(x, 0.95) + pulse(x, 1.85), 2.8, 0.75, 0.75)
})

// Sine with pseudo-random noise of the given strength
#let _noisy(strength) = cetz.canvas({
  import cetz.draw: *
  let random(i) = {
    let v = calc.sin(i * 12.9898) * 43758.5453
    2 * (v - calc.floor(v)) - 1
  }
  line((0, 0), (1.95, 0), stroke: 0.4pt)
  line(..range(101).map(i => (
    0.0185 * i,
    0.42 / (1 + strength) * (calc.sin(i * 10.8deg) + strength * (random(i) + random(i + 300))),
  )), stroke: 0.5pt + blue)
})

= Signalübertragung

== Intensität
#_formula(
  $I = P / A$,
  [$I$ [W/m²]: Leistung pro Fläche],
  [$P$ [W]: Leistung, $A$ [m²]: Fläche],
)
*Kugelwelle* (strahlt in alle Richtungen gleich, ohne Verluste):
#_formula(
  $I = P / (4 pi r^2), quad I_2 = I_1 (r_1 / r_2)^2$,
  [$r$ [m]: Distanz],
  [zur Quelle],
)
#align(center, _spreading)
- Gesamtleistung bleibt gleich, Fläche wächst mit $r^2$: doppelte Distanz → $1\/4$ ($-6$ dB). Gilt für Licht, Funk, Schall
- Empfangene Leistung: $P_"empf" = I dot A_"Empfänger"$

== Absorption
Materie nimmt Energie aus der Welle auf → Intensität nimmt *exponentiell mit der Strecke* ab:
#block(breakable: false, grid(
  columns: (1fr, auto),
  column-gutter: 4pt,
  align: horizon,
  _formula($I_L (x) = I_(L_0) e^(-alpha x)$, [[W/m²]]),
  _decay,
))
- $I_(L_0)$ [W/m²]: Intensität beim Eintritt, $x$ [m]: Strecke im Material, $alpha$ [1/m]: Absorptionskoeffizient (Dämpfungskoeffizient)
- Nach $1\/alpha$: noch 37%. Halbiert nach $ln(2)\/alpha$. Nach $x$ auflösen: $x = 1/alpha ln(I_(L_0)\/I_L)$
- $alpha$ hängt von *Material und Frequenz* ab (Meer: Rot wird stärker absorbiert → Tiefe wirkt blau)
- Gebündelter Strahl (Glasfaser): nur Absorption. Kugelwelle im Medium: *beide* Effekte, $1\/r^2$ und $e^(-alpha r)$
- *Radioaktive Strahlung* stoppen: Alpha (Heliumkerne): Papier; Beta (Elektronen, Positronen): Aluminium; Gamma (elektromagnetisch): dickes Blei, wird nie ganz 0; Neutronen: Wasser, Paraffin

== Dezibel
Verhältnis zweier Leistungen oder Intensitäten, logarithmisch:
#_formula(
  $Q = 10 log_10 (P_1 / P_2) = 10 log_10 (I_1 / I_2)$,
  [$Q$ [dB]],
)
#_formula(
  $P_1 / P_2 = 10^(Q\/10)$,
  [zurück zum Faktor],
  [$Q > 0$: Gewinn, $Q < 0$: Verlust],
)
#block(breakable: false, table(
  columns: (auto,) + (1fr,) * 8,
  align: center + horizon,
  inset: (x: 1pt, y: 4pt),
  [*dB*], [$-20$], [$-10$], [$-3$], [$0$], [$3$], [$6$], [$10$], [$20$],
  [*Faktor*], [0.01], [0.1], [$approx$0.5], [1], [$approx$2], [$approx$4], [10], [100],
))
- *dB addieren = Faktoren multiplizieren*: $17 "dB" = 10 + 10 - 3$ → $10 dot 10 dot 0.5 = 50$
- *Kette:* Antenne $+30$, Verstärker $+10$, Kabel $-4$ → $36 "dB"$ → Faktor 4000
- Aus Amplituden ($P prop A^2$): $Q = 20 log_10 (A_1 \/ A_2)$

=== Dämpfung im Kabel
Leistung nach der Kabellänge $x$:
#_formula(
  $P(x) = P_0 dot 10^(-(a x) \/ 10) = P_0 e^(-alpha x)$,
  [$P_0$ [W]: am Anfang],
  [$x$ [km]: Länge],
)
- $a$ [dB/km]: Dämpfung pro Länge, $alpha$ [1/km]: Absorptionskoeffizient, #box($a = 4.34 thin alpha$)
- Verlust in dB: $a x$. Beispiel 0.4~dB/km, 14~km: $5.6 "dB"$ → $10^(-0.56) = 0.28$ (Rest 28%)
- Maximale Länge: $x = 10/a log_10 (P_0 \/ P_"min")$

=== Absolute Pegel (Schall)
Mit festem Referenzwert $I_0$ wird dB zu einer absoluten Grösse:
#_formula(
  $L = 10 log_10 (I / I_0), quad I = I_0 dot 10^(L\/10)$,
  [$L$ [dB]: Pegel],
)
- Hörschwelle $I_0 = 10^(-12) "W/m²"$ (0 dB). Gespräch 60 dB, Hörschäden ab 90 dB (dauernd), Schmerzgrenze 120 dB
- Mehrere Quellen: *Intensitäten* addieren, nicht dB (zwei gleiche: $+3$ dB)

== Dispersion
Ausbreitungsgeschwindigkeit $c_M (f)$ im Material hängt von der Frequenz ab. Ein Puls besteht aus vielen Frequenzen (Fourier) → Anteile laufen auseinander → Puls wird *breiter*:
#block(breakable: false, grid(
  columns: (1fr, 1fr, 1fr),
  align: center,
  row-gutter: 4pt,
  _pulses(0.2), _pulses(0.3), _pulses(0.5),
  _lbl[Start], _lbl[knapp trennbar], _lbl[nicht mehr trennbar],
))
- Benachbarte Bits überlagern sich (_Intersymbol Interference_) → nicht mehr decodierbar
- Stärker bei *längerem Kabel* und *höherer Bitrate* (kürzere Pulse → mehr Bandbreite, weniger Abstand)

== Rauschen (Noise)
Signal ohne nützliche Information für den Empfänger. Ursachen: äussere Felder, Induktion durch Nachbarleitungen, Wärmebewegung der Elektronen in jedem Widerstand.
#_formula(
  $"SNR" = P_"signal" / P_"noise" = I_"signal" / I_"noise" = A_"signal"^2 / A_"noise"^2$,
  [*Signal to*],
  [*Noise Ratio*],
)
#_formula(
  $"SNR"_"dB" = 10 log_10 ("SNR")$,
  [$P$ [W]: mittlere Leistung],
  [$A$: Amplitude, z.~B. [V]],
)
#block(breakable: false, grid(
  columns: (1fr, 1fr, 1fr),
  align: center,
  row-gutter: 4pt,
  _noisy(0), _noisy(0.5), _noisy(3),
  _lbl[ohne Rauschen], _lbl[SNR hoch], _lbl[SNR tief],
))
- Entscheidend ist das *Verhältnis*: Ein Verstärker verstärkt Signal und Rauschen gleich, SNR wird nicht besser
- SNR = 1 (0 dB): gleich stark. Doppelte Amplitude: SNR $times 4$ ($+6$ dB)
- *Humbucker* (E-Gitarre): zwei Spulen mit entgegengesetzten Magneten, so verschaltet, dass sich Saitensignale addieren und Störungen von aussen aufheben

== Effekte im Kabel
#block(breakable: false, table(
  columns: (auto, 1fr),
  align: left + horizon,
  inset: 4pt,
  [*Laufzeit*], [$t = ell \/ c_M$, begrenzt die Kabellänge],
  [*Absorption*], [längeres Kabel → schwächeres Signal],
  [*Filterwirkung*], [hohe Frequenzen stärker gedämpft → Signal verzerrt],
  [*Dispersion*], [Pulse verschmieren und überlappen],
  [*Rauschen*], [SNR darf nicht zu tief sein],
  [*Bandbreite*], [kürzere Pulse brauchen mehr; Kabel muss dafür ausgelegt sein],
))
