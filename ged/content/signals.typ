#import "../circuitDiagram.typ": *

#let _wide(title, eq) = block(breakable: false)[
  *#title:*
  #block(fill: _hl, inset: 5pt, radius: 2pt, width: 100%, above: 0.6em, eq)
]

// Axes for a signal around zero; h is the half height
#let _signalAxes(w, h, y) = {
  import cetz.draw: *
  line((0, 0), (w, 0), stroke: _wire, mark: _tip(black))
  line((0, -h), (0, h + 0.15), stroke: _wire, mark: _tip(black))
  content((w, 0), _lbl($t$), anchor: "south-east", padding: 0.06)
  content((0, h + 0.1), _lbl(y), anchor: "west", padding: 0.1)
}
#let _polyline(pts, sx, sy, color: blue) = cetz.draw.line(
  ..pts.map(((x, y)) => (sx * x, sy * y)),
  stroke: 0.8pt + color,
)
// Spectral lines as (frequency, amplitude)
#let _stems(lines, sx, sy, color: blue) = {
  import cetz.draw: *
  for (f, a) in lines {
    line((sx * f, 0), (sx * f, sy * a), stroke: 0.8pt + color)
    circle((sx * f, sy * a), radius: 0.035, fill: color, stroke: none)
  }
}

#let _sine = cetz.canvas({
  import cetz.draw: *
  let (sx, sy) = (2.6, 0.6)
  let both = (start: "stealth", end: "stealth", fill: black, scale: 0.3)
  _signalAxes(5.7, 0.7, $U$)
  _curve(t => calc.sin(t * 360deg), 2, sx, sy, n: 100)
  _curve(t => calc.cos(t * 360deg), 2, sx, sy, color: red, n: 100)
  line((0.25 * sx, sy + 0.12), (1.25 * sx, sy + 0.12), stroke: 0.4pt, mark: both)
  content((0.75 * sx, sy + 0.12), _lbl($T$), anchor: "south", padding: 0.04)
  line((1.25 * sx, 0), (1.25 * sx, sy), stroke: 0.4pt, mark: both)
  content((1.25 * sx, sy * 0.45), _lbl($U_0$), anchor: "west", padding: 0.05)
  content((0.56 * sx, -sy - 0.02), _lbl(text(blue, $phi = 0$)), anchor: "north-west", padding: 0.04)
  content((0.5 * sx, -sy - 0.02), _lbl(text(red, $phi = pi \/ 2$)), anchor: "north-east", padding: 0.04)
})

#let _timePlot(f, color: blue) = cetz.canvas({
  _signalAxes(1.95, 0.6, $U$)
  _curve(f, 2, 0.85, 0.3, color: color, n: 100)
})
#let _freqPlot(..groups) = cetz.canvas({
  import cetz.draw: *
  _axes(1.95, 0.75, $f$, $U$)
  for (f, color, name) in groups.pos() {
    _stems(((f, 1),), 0.45, 0.45, color: color)
    content((0.45 * f, 0), _lbl(name), anchor: "north", padding: 0.05)
  }
})

#let _shapeTime(pts) = cetz.canvas({
  _signalAxes(2.4, 0.45, [])
  _polyline(pts, 1.05, 0.4)
})
#let _shapeSpectrum(lines) = cetz.canvas({
  import cetz.draw: *
  _axes(2.4, 0.8, $f$, [])
  _stems(lines, 0.27, 0.5)
  for n in range(1, 8) { content((0.27 * n, 0), text(5pt)[#n], anchor: "north", padding: 0.05) }
})
#let _odd = (1, 3, 5, 7)
#let _pi = calc.pi

// Square wave with partial Fourier sum up to harmonic N
#let _partialSum(N) = cetz.canvas({
  import cetz.draw: *
  let sum(t) = range(1, N + 1, step: 2).map(n => 4 / (_pi * n) * calc.sin(n * t * 360deg)).sum()
  _signalAxes(3.1, 0.55, [])
  _polyline(((0, 0), (0, 1), (0.5, 1), (0.5, -1), (1, -1), (1, 1), (1.5, 1), (1.5, 0)), 1.85, 0.42, color: gray)
  _curve(sum, 1.5, 1.85, 0.42, n: 150)
  content((1.5, -0.55), _lbl($N = #N$), anchor: "north", padding: 0.04)
})

// Steady state of a square wave (T = 1) behind an RC low pass
#let _filtered(tau, caption) = cetz.canvas({
  import cetz.draw: *
  let m = calc.tanh(1 / (4 * tau))
  let u(t) = {
    let x = calc.rem(t, 1)
    let half = calc.rem(x, 0.5)
    let v = 1 - (1 + m) * calc.exp(-half / tau)
    if x < 0.5 { v } else { -v }
  }
  _signalAxes(3.1, 0.55, [])
  _polyline(((0, 0), (0, 1), (0.5, 1), (0.5, -1), (1, -1), (1, 1), (1.5, 1), (1.5, 0)), 1.85, 0.42, color: gray)
  _curve(u, 1.49, 1.85, 0.42, n: 149)
  content((1.5, -0.55), _lbl(caption), anchor: "north", padding: 0.04)
})

#let _sampling = cetz.canvas({
  import cetz.draw: *
  let g(x) = 0.55 * calc.sin(x * 360deg) + 0.3 * calc.sin(x * 720deg + 60deg)
  _signalAxes(3.2, 0.65, $g(t)$)
  for r in range(12) {
    line((r * 0.24, 0), (r * 0.24, 0.7 * g(r / 12)), stroke: 0.4pt + red)
    circle((r * 0.24, 0.7 * g(r / 12)), radius: 0.035, fill: red, stroke: none)
  }
  _curve(g, 1, 2.88, 0.7)
})

= Signale und Spektrum

== Sinussignal
#_formula(
  $U(t) = U_0 sin(2 pi f t + phi)$,
  [$U_0$ [V]: Amplitude],
  [$f$ [Hz]: Frequenz, $t$ [s]: Zeit],
  [$phi$ [rad]: Phasenverschiebung],
)
#_formula(
  $f = 1 / T, quad T = 1 / f$,
  [$T$ [s]: Periode (z.~B. Maximum bis],
  [nächstes Maximum)],
)
#align(center, _sine)
- $phi > 0$: Graph nach *links*, $phi < 0$: nach *rechts* verschoben, um $Delta t = phi / (2 pi) T$
- $sin(x + pi/2) = cos(x)$, #h(0.5em) $sin(x) = cos(x - pi/2)$
- Winkel in rad: Taschenrechner auf RAD ($2 pi = 360 degree$)

== Superposition
Signale addieren sich zu jedem Zeitpunkt (z.~B. Spannungsquellen in Serie).

*Verschiedene Frequenzen:* Alle bleiben einzeln im Spektrum sichtbar:
#block(breakable: false, grid(
  columns: (1fr, auto, 1fr, auto, 1fr),
  row-gutter: 5pt,
  align: center + horizon,
  _timePlot(t => calc.sin(t * 360deg), color: red), $+$,
  _timePlot(t => calc.sin(t * 720deg), color: orange), $=$,
  _timePlot(t => calc.sin(t * 360deg) + calc.sin(t * 720deg)),
  _freqPlot((1, red, $f_1$)), $+$,
  _freqPlot((2, orange, $f_2$)), $=$,
  _freqPlot((1, red, $f_1$), (2, orange, $f_2$)),
))
*Gleiche Frequenz* (*Interferenz*), beide mit Amplitude $U_0$:
#block(breakable: false, table(
  columns: (auto, 1fr),
  align: left + horizon,
  inset: 4pt,
  [*$Delta phi$*], [*Summe*],
  [$0$], [Amplitude $2 U_0$: *konstruktiv*],
  [$pi \/ 2$], [Amplitude $sqrt(2) U_0$, Phase dazwischen ($pi \/ 4$)],
  [$pi$], [$0$: *destruktiv* (Auslöschung)],
))

== Fourierzerlegung
Jede (praktisch relevante) periodische Funktion (#box($g(t + T) = g(t)$)) ist eine gewichtete Summe von Sinus- und Cosinusfunktionen.
#_formula(
  $f_1 = 1 / T, quad f_n = n dot f_1$,
  [$f_1$ [Hz]: Grundfrequenz],
  [$f_n$ [Hz]: Obertöne (ab $n = 2$)],
)
#_wide([Sinus-/Cosinusdarstellung], $ g(t) = a_0 / 2 + sum_(n=1)^infinity (a_n cos(2 pi f_n t) + b_n sin(2 pi f_n t)) $)
#_wide([Amplituden-/Phasendarstellung], $
  g(t) = a_0 / 2 + sum_(n=1)^infinity A_n cos(2 pi f_n t + phi_n) \
  A_n = sqrt(a_n^2 + b_n^2), quad cos phi_n = a_n / A_n, quad sin phi_n = -b_n / A_n
$)
- $a_n$, $b_n$: Fourierkoeffizienten, $A_n$: Amplitude (alle in Einheit von $g$, z.~B. [V]), $phi_n$ [rad]: Phase
- $a_0 \/ 2$: Mittelwert des Signals (Gleichanteil)
- *Näherung:* Summe nur bis $n = N$. Je steiler die Flanken, desto mehr Terme nötig; an Sprüngen bleiben Überschwinger (*Overshoots*):
#block(breakable: false, grid(
  columns: (1fr, 1fr),
  align: center,
  _partialSum(3), _partialSum(15),
))

== Time Domain und Frequency Domain
#block(breakable: false, table(
  columns: (auto, 1fr),
  align: left + horizon,
  inset: 4pt,
  [*Time Domain*], [Signal als Funktion der Zeit $t$],
  [*Spektrum* \ (Freq. Domain)], [Amplituden $A_n$ als Funktion der Frequenz $f_n$],
  [*Phasendiagramm*], [Phasen $phi_n$ als Funktion von $f_n$],
))
Eine Periode in der Time Domain $equiv$ Spektrum *und* Phasendiagramm. Spektrum allein reicht für die Rücktransformation (inverse Fouriertransformation) nicht.

== Signalformen und Spektren
Amplitude $U_0$, Frequenzachse in Vielfachen $n$ von $f_1$:
#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  align: center + horizon,
  inset: 3pt,
  [], [*Time Domain*], [*Spektrum*],
  [*Sinus*],
  _shapeTime(range(81).map(i => (i / 40, calc.sin(i * 9deg)))),
  _shapeSpectrum(((1, 1),)),
  [*Rechteck*],
  _shapeTime(((0, 0), (0, 1), (0.5, 1), (0.5, -1), (1, -1), (1, 1), (1.5, 1), (1.5, -1), (2, -1), (2, 0))),
  _shapeSpectrum(_odd.map(n => (n, 4 / (_pi * n)))),
  [*Dreieck*],
  _shapeTime(((0, 0), (0.25, 1), (0.75, -1), (1.25, 1), (1.75, -1), (2, 0))),
  _shapeSpectrum(_odd.map(n => (n, 8 / calc.pow(_pi * n, 2)))),
  [*Sägezahn*],
  _shapeTime(((0, 0), (1, 1), (1, 0), (2, 1), (2, 0))),
  _shapeSpectrum(range(1, 8).map(n => (n, 1 / (_pi * n)))),
))
- *Sinus:* nur $f_1$
- *Rechteck:* nur ungerade $n$, $A_n = (4 U_0) / (pi n)$ (nimmt langsam ab)
- *Dreieck:* nur ungerade $n$, $A_n = (8 U_0) / (pi^2 n^2)$ (nimmt schnell ab)
- *Sägezahn* ($0$ bis $U_0$): alle $n$, $A_n = U_0 / (pi n)$
- *Flanken:* Sprünge (Rechteck, Sägezahn) sind theoretisch; reale Signale haben immer endliche Flankensteilheit
- *Klangfarbe:* Mischung der Obertöne; mehr Obertöne → schärferer Klang

== Filter und Bandbreite
*Tiefpass* dämpft hohe Frequenzanteile → Flanken werden flacher. Kabel und Glasfasern wirken als Tiefpass. $f_g$ zu tief → Bits verstümmelt:
#block(breakable: false, grid(
  columns: (1fr, 1fr),
  align: center,
  _filtered(0.1, $tau = 0.1 thin T$), _filtered(1, $tau = T$),
))
- Wirkung im Spektrum: jede Amplitude $A_n$ einzeln mit $U_"out" \/ U_"in"$ bei $f_n$ multiplizieren (Frequenzgang RC-Filter)
- *Bandbreite* [Hz]: vom Signal belegter Frequenzbereich
- Datenrate höher → $f_1$ höher → Obertöne weiter auseinander → mehr Bandbreite → höhere Anforderung an Kabel/Faser

== Abtastung realer Signale
Statt $g(t)$ sind nur $N$ Messwerte pro Periode bekannt:
#_formula(
  $t_r = ((r - 1) T) / N$,
  [$t_r$ [s]: Zeitpunkt der $r$-ten Messung],
  [$r = 1, ..., N$; Abstand $T \/ N$],
)
#align(center, _sampling)
- Spektrum aus Messwerten: *diskrete Fouriertransformation* (DFT)
- *Nicht periodisch:* gemessenen Ausschnitt periodisch wiederholt denken
- Tiefste erkennbare Frequenz $f_"min"$ verlangt Messdauer $T > 1 \/ f_"min"$
