#import "@preview/cetz:0.4.2"

= Vertrauensintervalle
Punktschätzungen sagen nichts über Genauigkeit/Sicherheit aus. Ein Intervall, das $theta$ _mit Sicherheit_ enthält, existiert nur trivial (alle möglichen Werte).

== Definition
Wähle _Vertrauensniveau_ (statistische Sicherheit) $gamma$ (z.~B. 95~%, 99~%); $alpha = 1 - gamma$ heisst _Irrtumswahrscheinlichkeit_. Bestimme Stichprobenfunktionen $Theta_u = g_u (X_1, ..., X_n)$ und $Theta_o = g_o (X_1, ..., X_n)$ mit
$ P(Theta_u <= theta <= Theta_o) = gamma $
Einsetzen von $x_1, ..., x_n$ liefert $c_u, c_o$; $[c_u; c_o]$ heisst _Vertrauensintervall_ für $theta$.
- $theta$ ist fix (nicht zufällig), $c_u, c_o$ hängen von der Stichprobe ab: erwartungsgemäss enthalten $gamma dot 100$~% der Intervalle $theta$. Ein konkretes Intervall enthält $theta$ oder nicht.
- Verteilung der Schätzfunktion $Theta$ muss bekannt sein
- Länge $l = c_o - c_u$ = Mass für Genauigkeit. $gamma$ grösser $=>$ Intervall länger; $n$ grösser $=>$ kürzer (konsistente Schätzer); $sigma$ unbekannt $=>$ länger (weniger Information)

== Konstruktion ($mu$, Normalverteilung, $sigma^2$ bekannt)
$overline(X) tilde N(mu; sigma / sqrt(n))$, standardisiert $U = (overline(X) - mu) / (sigma / sqrt(n)) tilde N(0; 1)$. Gesucht $e$ mit $P(|overline(X) - mu| <= e) = gamma <=> P(|U| <= c) = gamma$, $c = e / (sigma / sqrt(n))$:
$ phi.alt(c) = (1 + gamma) / 2 quad => quad e = c dot sigma / sqrt(n), quad [overline(x) - e; overline(x) + e] $
$c = u_p$ ist das $p = (1 + gamma)/2$-Quantil von $N(0; 1)$.

#let _phi(x) = calc.exp(-0.5 * x * x) / calc.sqrt(2 * calc.pi)
#let _pts(f, a, b, n: 40) = range(n + 1).map(i => {
  let x = a + (b - a) * i / n
  (x, f(x))
})
#align(center, cetz.canvas(length: 0.5cm, {
  import cetz.draw: *
  let k = 3.5
  let c = 1.4
  let mk = (end: "stealth", fill: black, scale: 0.4)
  line((-3.4, 0), (3.6, 0), mark: mk, stroke: 0.5pt)
  line(..(_pts(x => k * _phi(x), -c, c)), (c, 0), (-c, 0), close: true, fill: blue.lighten(75%), stroke: none)
  for (a, b) in ((-3.3, -c), (c, 3.3)) {
    line(..(_pts(x => k * _phi(x), a, b)), (b, 0), (a, 0), close: true, fill: red.lighten(70%), stroke: none)
  }
  line(..(_pts(x => k * _phi(x), -3.3, 3.3, n: 60)), stroke: 1pt + blue)
  content((0, 0.5), text(6pt)[$gamma$])
  content((-2.1, 0.45), text(6pt)[$alpha/2$])
  content((2.1, 0.45), text(6pt)[$alpha/2$])
  content((-c, 0), text(6pt)[$-c$], anchor: "north", padding: 0.08)
  content((c, 0), text(6pt)[$c$], anchor: "north", padding: 0.08)
}))

#table(
  columns: 4,
  align: center,
  [$gamma$], [90~%], [95~%], [99~%],
  [$p = (1+gamma)/2$], [0.95], [0.975], [0.995],
  [$c = u_p$], [1.645], [1.960], [2.576],
)

== Weitere Stichprobenverteilungen
- *$t$-Verteilung:* standardisierter Mittelwert normalverteilter Daten, wenn $sigma^2$ unbekannt und durch $S^2$ geschätzt wird
- *$chi^2$-Verteilung:* Vertrauensintervall für die Varianz $sigma^2$
Quantile aus Tabellen: $t_((p; f))$, $z_((p; f))$ mit $f$ Freiheitsgraden.

$chi^2$ ist nicht symmetrisch: $alpha$ gleichmässig auf beide Seiten verteilen, daher zwei Quantile; $c_2$ (grösser) gibt die *untere* Grenze.

#block(breakable: false)[
  *Vorgehen:*
  + Zeile wählen (Verteilung der Grundgesamtheit, gesuchter Parameter, Faustregel)
  + Schätzwerte $overline(x)$, $s$ bzw. $s^2$, $hat(p)$ berechnen
  + $gamma$, $p$ (bzw. $p_1, p_2$), $f = n - 1$ bestimmen, Quantil $c$ aus Tabelle
  + $e = c dot s / sqrt(n)$ (bzw. analog), Intervall $[overline(x) - e; overline(x) + e]$
]
