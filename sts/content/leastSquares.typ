#import "@preview/cetz:0.4.2"

= Methode der kleinsten Quadrate (KQM)

== Lineare Regression
Datenpunkte $(x_i, y_i)$, $1 <= i <= n$, Gerade $g(x) = m x + d$.
- *Residuen* (Fehler): $epsilon_i = y_i - g(x_i) = y_i - hat(y)_i$ = Abstand in $y$-Richtung zur Geraden \
  $y_i$: beobachtet, $hat(y)_i = g(x_i)$: prognostiziert (erklärt)
- *Regressions-/Ausgleichsgerade:* Gerade, für die $sum_(i=1)^n epsilon_i^2$ minimal ist, d.~h. die *Residualvarianz*
  $ tilde(s)_epsilon^2 = 1/n sum_(i=1)^n (y_i - m x_i - d)^2 -> min $

#align(center, cetz.canvas(length: 0.45cm, {
  import cetz.draw: *
  let mk = (end: "stealth", fill: black, scale: 0.4)
  let g = x => 0.5 * x + 1
  line((0, 0), (7.5, 0), mark: mk, stroke: 0.5pt)
  line((0, 0), (0, 5), mark: mk, stroke: 0.5pt)
  line((0.3, g(0.3)), (7, g(7)), stroke: 1pt + blue)
  for (x, y) in ((1.5, 3), (3, 1.4), (5, 4.6), (6.3, 3.4)) {
    line((x, g(x)), (x, y), stroke: 0.6pt + red)
    circle((x, g(x)), radius: 0.08, fill: black, stroke: none)
    circle((x, y), radius: 0.08, fill: white, stroke: 0.5pt)
  }
  content((1.5, 2.2), text(6pt)[$epsilon_i$], anchor: "east", padding: 0.08)
  content((1.5, 3), text(6pt)[$y_i$], anchor: "south", padding: 0.08)
  content((1.5, g(1.5)), text(6pt)[$hat(y)_i$], anchor: "north-west", padding: 0.05)
  circle((3.95, g(3.95)), radius: 0.1, fill: blue, stroke: none)
  content((3.95, g(3.95)), text(6pt)[$(overline(x), overline(y))$], anchor: "south-east", padding: 0.1)
  content((7, g(7)), text(6pt)[$g$], anchor: "west", padding: 0.08)
}))

*Lösung* (Nullstellen von $partial / (partial m) tilde(s)_epsilon^2$ und $partial / (partial d) tilde(s)_epsilon^2$):
$
  m = tilde(s)_(x y) / tilde(s)_x^2 = (overline(x y) - overline(x) dot overline(y)) / (overline(x^2) - overline(x)^2), quad d = overline(y) - m overline(x)
$
- Gerade geht durch den *Schwerpunkt* $(overline(x), overline(y))$ der Punktmenge
- Minimale Residualvarianz: $ tilde(s)_epsilon^2 = tilde(s)_y^2 - tilde(s)_(x y)^2 / tilde(s)_x^2 $
- Rechnung auch mit korrigierten $s_x^2, s_y^2, s_(x y)$ möglich (gleiches $m$)

== Varianzzerlegung und Bestimmtheitsmass
Mittel der Prognosen $overline(hat(y)) = m overline(x) + d = overline(y)$. *Erklärte Varianz:*
$
  tilde(s)_(hat(y))^2 = 1/n sum_(i=1)^n (hat(y)_i - overline(y))^2 = m^2 tilde(s)_x^2 = tilde(s)_(x y)^2 / tilde(s)_x^2
$
*Varianzzerlegung* (total = residual + erklärt):
$ tilde(s)_y^2 = tilde(s)_epsilon^2 + tilde(s)_(hat(y))^2 quad "bzw." quad s_y^2 = s_epsilon^2 + s_(hat(y))^2 $
*Bestimmtheitsmass* $R^2$ (globale Anpassungsgüte) = Anteil der erklärten an der totalen Varianz:
$
  R^2 = tilde(s)_(hat(y))^2 / tilde(s)_y^2 = s_(hat(y))^2 / s_y^2 = tilde(s)_(x y)^2 / (tilde(s)_x^2 tilde(s)_y^2) = r_(x y)^2
$
- $0 <= R^2 <= 1$; $R^2 = 0$: erklärte Varianz $= 0$, Modell denkbar schlecht
- $R^2 = 0.75$: 75~% der Varianz durch Regression erklärt, restliche 25~% Zufallsstreuung

== Residuenbetrachtung
$R^2 approx 1$ ⇏ linearer Trend; linearer Trend auch bei kleinem $R^2$ möglich. Daher zusätzlich Streudiagramm und *Residuenplot* prüfen: horizontal $hat(y)_i$, vertikal $epsilon_i$.
- *Gut:* Residuen unsystematisch (zufällig), überall etwa gleich stark um die horizontale Achse; kleine $|epsilon_i|$ häufiger als grosse
- *Schlecht:* systematisches Muster, grosse Streuung, Streuung ändert sich mit $hat(y)$ (z.~B. bei grossen Werten stärker)

== Nichtlineares Verhalten
KQM auch für nichtlineare Ansätze (z.~B. $y_i approx alpha e^(beta x_i)$); Schätzer aber nicht immer explizit $=>$ numerische Verfahren. Oft *Linearisierung* durch Transformation, dann lineare Regression auf transformierte Daten und Parameter zurückrechnen:
$ ln(y_i) approx ln(alpha) + beta x_i quad => quad "Steigung" beta, "Achsenabschnitt" ln(alpha) $
#table(
  columns: 2,
  align: left,
  [*Ausgangsfunktion*], [*Transformation*],
  [$y = q dot x^m$], [$log(y) = log(q) + m dot log(x)$],
  [$y = q dot m^x$], [$log(y) = log(q) + log(m) dot x$],
  [$y = q dot e^(m x)$], [$ln(y) = ln(q) + m dot x$],
  [$y = 1 / (q + m x)$], [$V = q + m x$; $V = 1 / y$],
  [$y = q + m ln(x)$], [$y = q + m U$; $U = ln(x)$],
  [$y = 1 / (q dot m^x)$], [$log(1 / y) = log(q) + log(m) dot x$],
)

== Allgemeines Vorgehen (Matrixform)
$n$ Gleichungen, $k$ Parameter $p_1, ..., p_k$, $(k - 1)$ Merkmale (lineares Modell):
$ y_i = underbrace(p_1 x_(i 1) + ... + p_(k-1) x_(i (k-1)) + p_k, = hat(y)_i) + epsilon_i, quad i = 1, ..., n $
$
  y = X p + epsilon, quad X = mat(
    x_(1 1), ..., x_(1 (k-1)), 1;
    dots.v, dots.down, dots.v, dots.v;
    x_(n 1), ..., x_(n (k-1)), 1
  ), quad p = vec(p_1, dots.v, p_k)
$
KQM: $sum epsilon_i^2 = |y - X p|^2 = |epsilon|^2 -> min$. Minimal genau dann, wenn $p$ die *Normalengleichung* löst:
$ X^T X p = X^T y $
Falls $X^T X$ invertierbar ($<=>$ Spalten von $X$ linear unabhängig, $X$ voller Rang): eindeutige Lösung
$ p = (X^T X)^(-1) X^T y $
- *Analytisch:* $S_(epsilon^2)(p) = (y - X p)^T (y - X p) = y^T y - 2 p^T X^T y + p^T X^T X p$, \
  $partial / (partial p) S_(epsilon^2)(p) = -2 X^T y + 2 X^T X p = 0$
- *Geometrisch:* $X p$ ist die *Orthogonalprojektion* von $y$ auf $"Bild"(X)$ (Spann der Spalten von $X$), $epsilon = y - X p perp "Bild"(X)$ $=> X^T epsilon = 0 => X^T y = X^T X p$
- *Quadratsummenzerlegung:* $|y|^2 = |X p|^2 + |epsilon|^2$; Fehler der Approximation $S_(epsilon^2) = |epsilon|^2 = sum epsilon_i^2$
- Gerade als Spezialfall: Zeilen von $X$: $(x_i, 1)$, $p = (m, d)^T$
