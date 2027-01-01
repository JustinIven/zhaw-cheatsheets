#import "../circuitDiagram.typ": *

// Component in series with R; switch at 1 = charging, at 2 = discharging
#let _switched(part, name, voltage) = cetz.canvas({
  import cetz.draw: *
  line((0.9, 2), (0, 2), (0, 0), (1.9, 0), (1.9, 2), (1.5, 2), stroke: _wire)
  line((1.2, 0), (1.2, 1.65), stroke: _wire)
  line((1.2, 1.65), (0.93, 1.98), stroke: 0.8pt)
  for (n, x) in ((1, 0.9), (2, 1.5)) {
    circle((x, 2), radius: 0.04, fill: white, stroke: 0.5pt)
    content((x, 2), _lbl[#n], anchor: "south", padding: 0.07)
  }
  _node((1.2, 0))
  _src((0, 1))
  _u((-0.32, 1.4), (-0.32, 0.6), $U_0$, "east")
  part((1.2, 1.1))
  content((1.0, 1.1), _lbl(name), anchor: "east", padding: 0.04)
  _u((1.45, 1.35), (1.45, 0.85), voltage, "west")
  _res((1.2, 0.42))
  content((1.1, 0.42), _lbl($R$), anchor: "east", padding: 0.04)
  _i((1.2, 1.66), (1.2, 1.4), $I$, "west")
})

#let _transient = cetz.canvas({
  import cetz.draw: *
  let (sx, sy) = (0.95, 1.2)
  let fall(t) = calc.exp(-t)
  let rise(t) = 1 - calc.exp(-t)
  for (y, l) in ((rise(1), [63%]), (fall(1), [37%])) {
    line((0, sy * y), (sx, sy * y), stroke: _dash)
    content((0, sy * y), _lbl(l), anchor: "east", padding: 0.05)
  }
  line((0, sy), (5 * sx, sy), stroke: _dash)
  content((0, sy), _lbl[100%], anchor: "east", padding: 0.05)
  line((sx, 0), (sx, sy * rise(1)), stroke: _dash)
  _axes(5.5, 1.6, $t$, [])
  _curve(rise, 5, sx, sy)
  _curve(fall, 5, sx, sy, color: red)
  for n in range(1, 6) {
    line((n * sx, 0.03), (n * sx, -0.03), stroke: _wire)
    content((n * sx, 0), _lbl(if n == 1 { $tau$ } else { $#n tau$ }), anchor: "north", padding: 0.07)
  }
  content((2.2 * sx, 0.72 * sy), _lbl(text(blue)[steigend: $1 - e^(-t \/ tau)$]), anchor: "west")
  content((2.2 * sx, 0.3 * sy), _lbl(text(red)[fallend: $e^(-t \/ tau)$]), anchor: "west")
})

#let _filter(first, second) = cetz.canvas({
  import cetz.draw: *
  line((1.9, 1.4), (0, 1.4), (0, 0), (1.9, 0), stroke: _wire)
  line((1.4, 0), (1.4, 1.4), stroke: _wire)
  _acSrc((0, 0.7))
  _u((-0.32, 1.1), (-0.32, 0.3), $U_"in"$, "east")
  first((0.7, 1.4), horizontal: true)
  second((1.4, 0.7))
  _node((1.4, 0))
  _node((1.4, 1.4))
  for y in (0, 1.4) { circle((1.9, y), radius: 0.04, fill: white, stroke: 0.5pt) }
  _u((1.9, 1.1), (1.9, 0.3), $U_"out"$, "west")
  let (a, b) = if first == _cap { ($C$, $R$) } else { ($R$, $C$) }
  content((0.7, 1.2), _lbl(a), anchor: "north", padding: 0.05)
  content((1.2, 0.7), _lbl(b), anchor: "east", padding: 0.04)
})

#let _response(g) = cetz.canvas({
  import cetz.draw: *
  let (sx, sy) = (0.45, 0.9)
  line((0, sy * 0.707), (sx, sy * 0.707), (sx, 0), stroke: _dash)
  _axes(2.4, 1.3, $f$, $U_"out" \/ U_"in"$)
  _curve(g, 4.7, sx, sy)
  content((0, sy), _lbl[1], anchor: "east", padding: 0.05)
  content((0, sy * 0.707), _lbl[0.7], anchor: "east", padding: 0.05)
  content((sx, 0), _lbl($f_g$), anchor: "north", padding: 0.05)
})

#let _tank = cetz.canvas({
  import cetz.draw: *
  rect((0, 0), (1.3, 1.4), stroke: _wire)
  _cap((0, 0.7))
  content((0.2, 0.7), _lbl($C$), anchor: "west", padding: 0.04)
  _u((-0.32, 1), (-0.32, 0.4), $U_C$, "east")
  _coil((1.3, 0.7))
  content((1.4, 0.7), _lbl($L$), anchor: "west", padding: 0.04)
  _i((0.5, 1.4), (0.85, 1.4), $I$, "south")
})

// U_C (blue) and I (red) over time, optionally damped with envelope
#let _oscillation(w, periods, damping: 0) = cetz.canvas({
  import cetz.draw: *
  let (sx, sy) = ((w - 0.35) / periods, 0.55)
  let env(t) = calc.exp(-damping * t)
  line((0, 0), (w, 0), stroke: _wire, mark: _tip(black))
  line((0, -0.7), (0, 0.85), stroke: _wire, mark: _tip(black))
  content((w, 0), _lbl($t$), anchor: "south-east", padding: 0.08)
  if damping > 0 {
    for s in (1, -1) {
      line(..range(41).map(i => (sx * periods * i / 40, s * sy * env(periods * i / 40))), stroke: _dash)
    }
    content(
      (sx * 1.3, sy * env(1.3)),
      _lbl(text(gray.darken(40%), $e^(-t \/ tau)$)),
      anchor: "south-west",
      padding: 0.04,
    )
  } else {
    _curve(t => calc.sin(t * 360deg), periods, sx, sy, color: red)
    content((sx * 0.25, sy), _lbl(text(red, $I$)), anchor: "south", padding: 0.04)
    line((sx, 0), (sx, -0.62), stroke: _dash)
    content((sx, -0.6), _lbl($T$), anchor: "north", padding: 0.04)
  }
  _curve(t => env(t) * calc.cos(t * 360deg), periods, sx, sy, n: 120)
  content((0, sy), _lbl(text(blue, $U_C$)), anchor: "east", padding: 0.05)
})

= Reaktive Bauteile, Filter, Schwingkreise

== Kondensator
#_formula(
  $Q = C U_C$,
  [$C$ [F] = [C/V]: Kapazität (Farad)],
  [$Q$ [C]: Ladung einer Platte],
  [$U_C$ [V]: Spannung über Kondensator],
)
#_formula(
  $I = (d Q) / (d t) = C (d U_C) / (d t)$,
  [$I$ [A]: Ladestrom],
  [Strom rein = Strom raus],
)
- Zwei Metallplatten mit $+Q$ und $-Q$; Energie im *elektrischen Feld*
- Je voller, desto grösser die Gegenspannung → Strom nimmt ab
- Anwendung: Verzögerung/Taktgeber, lokaler Energiespeicher (CPU), Filter

== Spule
#_formula(
  $U_L = L (d I) / (d t)$,
  [$L$ [H] = [Vs/A]: Induktivität (Henry)],
  [$U_L$ [V]: Spannung über Spule],
)
- Strom erzeugt Magnetfeld; Energie im *magnetischen Feld*. Aufwickeln vergrössert $L$
- Wirkt nur bei *Stromänderung*; Strom konstant → $U_L = 0$
- Beim Abschalten gibt das Feld Energie zurück: Spule treibt den Strom kurz weiter

== Ein- und Ausschalten (RC, RL)
RL verhält sich *dual* zu RC: Rollen von Strom und Spannung vertauscht. Schalter 1: laden, 2: entladen.
#block(breakable: false, table(
  columns: (auto, 1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [], [*RC* Kondensator], [*RL* Spule],
  [], _switched(_cap, $C$, $U_C$), _switched(_coil, $L$, $U_L$),
  table.cell(fill: _hl)[$tau$], table.cell(fill: _hl, $ tau = R C $), table.cell(fill: _hl, $ tau = L / R $),
  [1: \ laden],
  $ U_C = U_0 (1 - e^(-t \/ tau)) \ I = U_0 / R e^(-t \/ tau) $,
  $ I = U_0 / R (1 - e^(-t \/ tau)) \ U_L = U_0 e^(-t \/ tau) $,
  [2: \ entl.],
  $ U_C = U_0 e^(-t \/ tau) \ I = -U_0 / R e^(-t \/ tau) $,
  $ I = U_0 / R e^(-t \/ tau) \ U_L = -U_0 e^(-t \/ tau) $,
))
$tau$ [s]: Zeitkonstante, $R$ [$Omega$], $C$ [F], $L$ [H], $t$ [s]: Zeit seit Umschalten
#align(center, _transient)
- Nach $tau$: gestiegen auf 63%, gefallen auf 37%. Nach $5 tau$: > 99% erreicht
- *Laden,* $t = 0$: $C$ wie Kurzschluss, $L$ wie Unterbruch. $t -> infinity$: umgekehrt
- Zeit bis $U_C$ beim Laden: $t = -tau ln(1 - U_C \/ U_0)$

== Blindwiderstand (Kondensator)
Widerstand gegenüber *Wechselspannung*:
#_formula(
  $X = 1 / (2 pi f C)$,
  [$X$ [$Omega$]: Blindwiderstand (Reaktanz)],
  [$f$ [Hz]: Frequenz, $C$ [F]: Kapazität],
)
- $f$ oder $C$ grösser → $X$ kleiner → mehr Strom
- $f -> 0$ (Gleichstrom): Unterbruch; $f -> infinity$: Kurzschluss
- *Nicht* direkt mit ohmschem $R$ verrechenbar ($R + X$ ist falsch)

== RC-Filter
#_formula(
  $f_g = 1 / (2 pi R C)$,
  [$f_g$ [Hz]: Grenzfrequenz],
  [dort $U_"out" = 70.7% dot U_"in"$],
)
#block(breakable: false, table(
  columns: (1fr, 1fr),
  align: center + horizon,
  inset: 4pt,
  [*Hochpass*], [*Tiefpass*],
  _filter(_cap, _res), _filter(_res, _cap),
  [$U_"out"$ über $R$], [$U_"out"$ über $C$],
  [lässt $f > f_g$ durch], [lässt $f < f_g$ durch],
  _response(x => x / calc.sqrt(1 + x * x)), _response(x => 1 / calc.sqrt(1 + x * x)),
))
*Merkhilfe:* $C$ leitet hohe Frequenzen. Im Signalweg → Hochpass; parallel zum Ausgang → hohe Frequenzen kurzgeschlossen → Tiefpass

== LC-Schwingkreis (ungedämpft)
#_formula(
  $f = 1 / (2 pi sqrt(L C)), quad T = 2 pi sqrt(L C)$,
  [$f$ [Hz]: Frequenz],
  [$T = 1 \/ f$ [s]: Periode],
  [$L$ [H], $C$ [F]],
)
Energie pendelt zwischen elektrischem Feld ($C$) und magnetischem Feld ($L$):
#block(breakable: false, grid(
  columns: (auto, 1fr),
  column-gutter: 8pt,
  align: center + horizon,
  _tank, _oscillation(4, 1.5),
))
+ $C$ voll: $U_C$ maximal, $I = 0$, Energie in $C$
+ $C$ leer: $U_C = 0$, $I$ maximal, Energie in $L$
+ Spule treibt Strom weiter → $C$ umgekehrt geladen, dann zurück
Bauteil bestimmen: $L = 1 / ((2 pi f)^2 C)$, $C = 1 / ((2 pi f)^2 L)$

== RLC-Schwingkreis (gedämpft)
$R$ (mind. Drahtwiderstand) wandelt Energie in Wärme um → Schwingung klingt ab.
#block(
  breakable: false,
  fill: _hl,
  inset: 5pt,
  radius: 2pt,
  width: 100%,
  $
    f = 1 / (2 pi) sqrt(1 / (L C) - R^2 / (4 L^2)), quad T = 1 / f, quad tau = (2 L) / R
  $,
)
$tau$ [s]: Zeitkonstante der Dämpfung, $R$ [$Omega$], $L$ [H], $C$ [F]
#align(center, _oscillation(5.5, 5, damping: 0.4))
#_formula(
  $R < 2 sqrt(L / C)$,
  [Bedingung für Schwingung],
  [(*unterkritische Dämpfung*)],
)
- $R$ grösser → klingt schneller ab, $f$ kleiner. $R = 0$ → LC-Formel
