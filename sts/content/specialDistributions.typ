#import "@preview/cetz:0.4.2"

= Spezielle Verteilungen

== Stetige Zufallsvariablen
*Diskret:* zählt etwas, Lücken zwischen den Werten (meist ganzzahlig). \
*Stetig:* kontinuierliches Spektrum von Werten, entsteht meist durch Messung.

=== CDF und PDF
- *CDF* (diskret und stetig): $F(x) = P(X <= x)$
- *Dichtefunktion (PDF)* $f$ einer stetigen ZV $X$:
  $ F(x) = P(X <= x) = integral_(-infinity)^x f(u) d u $
- Es gilt immer:
  $ f(x) >= 0 quad "für alle" x in RR, quad quad integral_(-infinity)^infinity f(u) d u = 1 $
- $P(X = x) = 0$ für jedes $x$ (Ereignis aber nicht unmöglich), \
  $f(x) = F'(x) != P(X = x)$. Nur Flächen unter $f$ sind Wahrscheinlichkeiten.

=== Intervallwahrscheinlichkeiten
$
      P(X <= x) & = F(x) = integral_(-infinity)^x f(u) d u \
  P(a < X <= b) & = F(b) - F(a) = integral_a^b f(u) d u \
       P(X > x) & = 1 - F(x) = integral_x^infinity f(u) d u
$
Wegen $P(X = x) = 0$ ist es egal, ob $<$ oder $<=$ steht.

=== Erwartungswert und Varianz
Bei stetigen ZV Integrale statt Summen:
$ mu = E(X) = integral_(-infinity)^infinity f(x) dot x d x $
$ sigma^2 = V(X) = integral_(-infinity)^infinity f(x) dot (x - E(X))^2 d x, quad sigma = sqrt(V(X)) $

=== Diskret vs. stetig
#table(
  columns: (auto, 1fr),
  align: (left, left),
  [PMF / PDF], [diskret: $f(x) = P(X = x)$ \ stetig: $f(x) = F'(x) != P(X = x)$],

  [CDF], [diskret: $F(x) = sum_(u <= x) f(u)$ \ stetig: $F(x) = integral_(-infinity)^x f(u) d u$],

  [$P(a <= X <= b)$], [diskret: $sum_(a <= x <= b) f(x)$ \ stetig: $integral_a^b f(x) d x$],

  [$E(X)$], [diskret: $sum_(x in RR) f(x) dot x$ \ stetig: $integral_(-infinity)^infinity f(x) dot x d x$],

  [$V(X)$],
  [
    diskret: $sum_(x in RR) f(x) (x - E(X))^2$ \
    stetig: $integral_(-infinity)^infinity f(x) (x - E(X))^2 d x$
  ],

  [Darstellung $f$], [diskret: Stabdiagramm \ stetig: Graph],
)

=== Rechenregeln (diskret und stetig)
+ Linearität: $E(X + Y) = E(X) + E(Y), quad E(alpha X) = alpha E(X)$
+ Verschiebungssatz: $V(X) = E(X^2) - E(X)^2$ mit $E(X^2) = integral_(-infinity)^infinity f(x) dot x^2 d x$
+ $V(alpha X + beta) = alpha^2 V(X)$ für $alpha, beta in RR$
+ Sind $X, Y$ *unkorreliert* ($"COV"(X, Y) = 0$): $V(X + Y) = V(X) + V(Y)$

== Diskrete Verteilungen
=== Bernoulli
Experiment mit nur zwei Ergebnissen 1 und 0: $P(X = 1) = p$, $P(X = 0) = 1 - p = q$. \
$E(X) = p$, $quad V(X) = E(X^2) - E(X)^2 = p - p^2 = p q$

=== Hypergeometrisch $X tilde H(N, M, n)$
Ziehen *ohne* Zurücklegen: Urne mit $N$ Objekten, davon $M$ Merkmalsträger; Stichprobe vom Umfang $n$. $X$ = Anzahl Merkmalsträger in der Stichprobe.
$ P(X = x) = (binom(M, x) binom(N - M, n - x)) / binom(N, n) $
$ E(X) = n M / N, quad V(X) = n M / N (1 - M / N) (N - n) / (N - 1) $

=== Binomial $X tilde B(n, p)$
$n$ unabhängige Wiederholungen desselben Bernoulli-Experiments (Ziehen *mit* Zurücklegen, $p = M / N$). $X = X_1 + ... + X_n$ mit $X_i$ Bernoulli-verteilt = Anzahl Ergebnisse 1.
$ P(X = x) = binom(n, x) p^x q^(n - x), quad q = 1 - p $
$ E(X) = n p, quad V(X) = n p q $
Herleitung: $E$ linear, $V$ additiv wegen Unabhängigkeit der $X_i$.

*Approximation von $H$ durch $B$* (grosse Grundgesamtheit): $H(N, M, n) approx B(n, M / N)$ falls $n lt.tilde N / 20$.

=== Poisson $X tilde "Poi"(lambda)$
Anzahl gleichartiger, unabhängiger Ereignisse pro Zeit/Fläche/Länge, gleichverteilt, mittlere Anzahl $lambda > 0$ bekannt. Grenzverteilung von $B(n, lambda / n)$ für $n -> infinity$.
$ P(X = x) = lambda^x / x! e^(-lambda), quad x = 0, 1, 2, ... $
$ E(X) = V(X) = lambda $
$lambda$ immer auf die gefragte Einheit umrechnen (z.~B. 120/h $->$ $lambda = 2$ pro Minute). Unimodal; für $lambda >= 10$ annähernd symmetrisch.

*Approximation von $B$ durch Poi:* $B(n, p) approx "Poi"(n p)$ falls $n gt.tilde 50$ und $p lt.tilde 0.1$.

=== Übersicht
#table(
  columns: (auto, 1fr),
  align: (left, left),
  [$H(N, M, n)$],
  [
    $ P(X = x) = (binom(M, x) binom(N - M, n - x)) / binom(N, n) $
    $ E(X) = n M / N $
    $ V(X) = n M / N (1 - M / N) (N - n) / (N - 1) $
  ],

  [$B(n, p)$],
  [
    $ P(X = x) = binom(n, x) p^x (1 - p)^(n - x) $
    $ E(X) = n p, quad V(X) = n p (1 - p) $
  ],

  [$"Poi"(lambda)$],
  [
    $ P(X = x) = lambda^x / x! e^(-lambda) $
    $ E(X) = V(X) = lambda $
  ],
)
Typische Rechnung: "mindestens" über Gegenereignis, z.~B. $P(X >= 1) = 1 - P(X = 0)$, $P(X > 3) = 1 - F(3)$.

== Normalverteilung $X tilde N(mu; sigma)$
$mu in RR$, $sigma > 0$. Dichte:
$ phi_(mu, sigma)(x) = 1 / (sqrt(2 pi) sigma) e^(-1/2 ((x - mu) / sigma)^2) $
- *Standardnormalverteilung* $X tilde N(0; 1)$:
  $ phi(x) = 1 / sqrt(2 pi) e^(-x^2 / 2) $
- $E(X) = mu$, $V(X) = sigma^2$
- Symmetrisch um $x = mu$; Wendepunkte bei $mu plus.minus sigma$; normiert ($integral = 1$); $mu$ verschiebt in $x$-Richtung, grösseres $sigma$ = breiter und niedriger
- *CDF* $phi.alt_(mu, sigma)(x) = P(X <= x)$ nicht elementar berechenbar → Tabelle der _Standard_\-Normalverteilung $phi.alt(x)$

*Standardisieren:*
$U = (X - mu) / sigma tilde N(0; 1)$, also $P(X <= x) = phi.alt((x - mu) / sigma)$.

*Tabellenrechnen:* Wert $x$ nicht in der Tabelle: linear interpolieren zwischen den Nachbarwerten $x_0 < x < x_1$ der Tabelle:
$ phi.alt(x) approx phi.alt(x_0) + (x - x_0) / 0.01 dot (phi.alt(x_1) - phi.alt(x_0)) $


*Intervallregel der Normalverteilung*
#table(
  columns: 4,
  align: center,
  [Intervall], [$mu plus.minus sigma$], [$mu plus.minus 2 sigma$], [$mu plus.minus 3 sigma$],
  [Anteil], [$68.26%$], [$95.44%$], [$99.74%$],
)

#let _lbl(body) = text(6pt, body)
#let _phi(x, s: 1) = calc.exp(-0.5 * calc.pow(x / s, 2)) / (calc.sqrt(2 * calc.pi) * s)
#let _pts(f, a, b, n: 60) = range(n + 1).map(i => {
  let x = a + (b - a) * i / n
  (x, f(x))
})
#align(center, grid(
  columns: 2,
  gutter: 8pt,
  cetz.canvas(length: 0.5cm, {
    import cetz.draw: *
    let k = 3.5 // y-Skalierung
    let m = (end: "stealth", fill: black, scale: 0.4)
    line((-3.4, 0), (3.6, 0), mark: m, stroke: 0.5pt)
    line((0, 0), (0, 1.75), mark: m, stroke: 0.5pt)
    content((3.6, 0), _lbl($x$), anchor: "north-east", padding: 0.08)
    // Fläche zwischen mu - sigma und mu + sigma
    let area = _pts(x => k * _phi(x), -1, 1)
    line((-1, 0), ..area, (1, 0), fill: blue.transparentize(70%), stroke: none)
    line(..(_pts(x => k * _phi(x), -3.3, 3.3)), stroke: 1pt + blue)
    for x in (-1, 1) {
      line((x, 0), (x, k * _phi(x)), stroke: (paint: gray, dash: "dashed", thickness: 0.4pt))
      circle((x, k * _phi(x)), radius: 0.05, fill: red, stroke: none)
    }
    content((0, 0.4), text(5pt)[$68.26%$])
    content((-1, 0), _lbl($mu - sigma$), anchor: "north", padding: 0.05)
    content((1, 0), _lbl($mu + sigma$), anchor: "north", padding: 0.05)
    content((0, 0), _lbl($mu$), anchor: "north", padding: 0.05)
    content((-1, k * _phi(1)), text(5pt)[WP], anchor: "south-east", padding: 0.05)
    content((0.1, 1.75), _lbl($phi_(mu, sigma)(x)$), anchor: "west", padding: 0.08)
  }),
  cetz.canvas(length: 0.5cm, {
    import cetz.draw: *
    // Standardnormal-CDF via Integration der Dichte
    let cdf = (0,)
    let step = 6.6 / 60
    for i in range(60) {
      let x = -3.3 + step * (i + 0.5)
      cdf.push(cdf.last() + _phi(x) * step)
    }
    let pts = cdf.enumerate().map(((i, v)) => (-3.3 + step * i, 1.5 * v))
    let m = (end: "stealth", fill: black, scale: 0.4)
    line((-3.4, 0), (3.6, 0), mark: m, stroke: 0.5pt)
    line((0, 0), (0, 1.8), mark: m, stroke: 0.5pt)
    content((3.6, 0), _lbl($x$), anchor: "north-east", padding: 0.08)
    line((-3.4, 1.5), (3.3, 1.5), stroke: (paint: gray, dash: "dashed", thickness: 0.4pt))
    content((-3.4, 1.5), _lbl($1$), anchor: "east", padding: 0.05)
    line(..pts, stroke: 1pt + blue)
    content((0.1, 1.8), _lbl($phi.alt_(mu, sigma)(x)$), anchor: "west", padding: 0.08)
    content((0, 0), _lbl($mu$), anchor: "north", padding: 0.05)
    content((0, 0.9), _lbl($0.5$), anchor: "east", padding: 0.08)
    circle((0, 0.75), radius: 0.05, fill: red, stroke: none)
  }),
))

== Zentraler Grenzwertsatz
Seien $X_1, X_2, ...$ *unabhängig und identisch verteilt* (müssen nicht normalverteilt sein) mit
$E(X_i) = mu$, $V(X_i) = sigma^2$. $S_n = sum_(i=1)^n X_i$, $overline(X)_n = S_n / n$:
$ E(S_n) = n mu, quad V(S_n) = n sigma^2, quad E(overline(X)_n) = mu, quad V(overline(X)_n) = sigma^2 / n $
Standardisierte Summe $U_n = (S_n - n mu) / (sqrt(n) sigma) = (overline(X)_n - mu) / (sigma / sqrt(n))$ konvergiert für $n -> infinity$ in Verteilung gegen $N(0; 1)$:
$ lim_(n -> infinity) F_n(u) = phi.alt(u) $
Für grosse $n$ also näherungsweise:
$ S_n approx N(n mu; sqrt(n) sigma), quad overline(X)_n approx N(mu; sigma / sqrt(n)) $
- Sind alle $X_i tilde N(mu; sigma)$: Verteilung exakt (nicht nur näherungsweise)
- $overline(X)_n$ hat denselben Erwartungswert, aber kleinere Standardabweichung als $X_i$ → Messung wiederholen und mitteln

=== Normalapproximation diskreter Verteilungen
$X$ näherungsweise $N(mu; sigma)$ mit
- $X tilde B(n, p)$: $mu = n p$, $sigma^2 = n p q$; Faustregel: $n p q > 9$
- $X tilde "Poi"(lambda)$: $mu = lambda$, $sigma^2 = lambda$; Faustregel: $lambda > 9$

*Stetigkeitskorrektur* ($plus.minus 1/2$ an den Intervallgrenzen):
$ P(a <= X <= b) approx phi.alt_(mu, sigma)(b + 1/2) - phi.alt_(mu, sigma)(a - 1/2) $
$ P(a <= X < b) approx phi.alt_(mu, sigma)(b - 1/2) - phi.alt_(mu, sigma)(a - 1/2) $
$ P(a < X <= b) approx phi.alt_(mu, sigma)(b + 1/2) - phi.alt_(mu, sigma)(a + 1/2) $
