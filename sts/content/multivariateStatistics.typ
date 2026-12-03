= Deskriptive Statistik (mehrere Merkmale)
- *Bivariat:* 2 Merkmale pro Merkmalsträger; *multivariat:* mehrere Merkmale

== Grafische Darstellung bivariater Daten
#table(
  columns: 2,
  align: left,
  [2 kategorielle],
  [*Kontingenztabelle* (Zeilen = Merkmal $A$, Spalten = Merkmal $B$, Eintrag = abs./rel. Häufigkeit der Kombination; Ordnung ordinaler Merkmale beachten), *Mosaikplot*],

  [Kategoriell + metrisch],
  [Pro Ausprägung des kategoriellen Merkmals eigene Statistik des metrischen: Histogramm, *Boxplot*, Stripchart, Kennwerte (Mittel, Std.abw.)],

  [2 metrisch], [*Streudiagramm* (Scatterplot): Punkte $(x_i, y_i)$; zeigt gemeinsame Verteilung und Ausreisser],
)
Aus dem Streudiagramm ablesbar:
- *Form:* linear (Punkte streuen um Gerade), gekrümmt/andere Funktion, mehrere separate Punktwolken
- *Richtung:* positiv/gleichsinnig (x gross → y gross), negativ/gegensinnig (x gross → y klein)
- *Stärke:* wenig Streuung ⇒ starker Zusammenhang (y aus x gut vorhersagbar)

== Kovarianz und Pearson-Korrelation
Wertepaare $(x_1, y_1), ..., (x_n, y_n)$, Mittel $overline(x), overline(y)$.

Empirisch (Faktor $1/n$, mit Tilde) bzw. korrigiert (Faktor $1/(n-1)$):
$
  tilde(s)_x = sqrt(1/n sum (x_i - overline(x))^2), \
  tilde(s)_(x y) = 1/n sum (x_i - overline(x))(y_i - overline(y)), quad r_(x y) = tilde(s)_(x y) / (tilde(s)_x dot tilde(s)_y)
$
$
  s_x = sqrt(1/(n-1) sum (x_i - overline(x))^2), \
  s_(x y) = 1/(n-1) sum (x_i - overline(x))(y_i - overline(y)), quad r_(x y) = s_(x y) / (s_x dot s_y)
$
$r_(x y)$ ist unabhängig davon, ob korrigiert oder nicht (Vorfaktoren $1/n$ alle durch $1/(n-1)$ ersetzen oder alle weglassen).

*Verschiebungssatz* (Handrechnung): mit $overline(x y) = 1/n sum x_i y_i$, $overline(x^2) = 1/n sum x_i^2$
$
  tilde(s)_x^2 = overline(x^2) - overline(x)^2, quad tilde(s)_(x y) = overline(x y) - overline(x) dot overline(y), \
  r_(x y) = (overline(x y) - overline(x) dot overline(y)) / (sqrt(overline(x^2) - overline(x)^2) dot sqrt(overline(y^2) - overline(y)^2))
$
Vorgehen: Tabelle mit $x_i, y_i, x_i^2, y_i^2, x_i y_i$ und deren Mitteln.

*Eigenschaften* von $r_(x y)$: $-1 <= r_(x y) <= 1$
- $r > 0$: gleichsinnig (positiv korreliert); $r < 0$: gegensinnig (negativ korreliert); $r approx 0$: *unkorreliert*, kein _linearer_ Zusammenhang
- $r = +1$ ($-1$) genau dann, wenn alle Punkte auf Gerade mit positiver (negativer) Steigung liegen
- Je näher $|r|$ bei 1, desto enger liegen Punkte um eine Gerade
- Kovarianz: Vorzeichen = Richtung; Stärke erst relativ zu Varianzen (via $r$) beurteilbar
- *Nicht robust:* einzelner Ausreisser kann $r$ stark verändern (v.~a. kleines $n$)
- $r = 0$ ⇏ kein Zusammenhang: z.~B. $y = x^2 + 1$ auf $x in {-2, ..., 2}$ ergibt $r = 0$ (nichtlinear)

== Spearman-Rangkorrelation
Misst Stärke und Richtung des *monotonen* Zusammenhangs; nichtparametrisch (keine Verteilungsannahme). Wertebereich $[-1, 1]$, $r_(S p) = plus.minus 1$ bei streng monoton steigendem/fallendem Zusammenhang, $approx 0$ ohne Monotonie. Bei linearem Zusammenhang $approx$ Pearson.

*Rang* $"rg"(x_i)$: Position in der aufsteigend sortierten Stichprobe ($1, ..., n$). *Verbundene Ränge* (gleiche Werte): Durchschnitt der belegten Ränge, z.~B. $35, 35$ auf Rang 3, 4 $=>$ beide $3.5$.

$r_(S p)$ = Pearson-Korrelation der Ränge:
$
  r_(S p) = (sum_(i=1)^n (("rg"(x_i) - overline("rg"(x)))("rg"(y_i) - overline("rg"(y))))) / (sqrt(sum ("rg"(x_i) - overline("rg"(x)))^2) dot sqrt(sum ("rg"(y_i) - overline("rg"(y)))^2))
$
Mittlerer Rang $= (n+1)/2$.

Falls *alle Ränge verschieden*: $ r_(S p) = 1 - (6 sum_(i=1)^n d_i^2) / (n (n^2 - 1)), quad d_i = "rg"(x_i) - "rg"(y_i) $

== Grenzen der Korrelation
- Korrelation $arrow.r.double.not$ *Kausalität*. *Scheinkorrelation:* ein drittes, übersehenes Merkmal hängt mit beiden zusammen (z.~B. Störche/Babys: Industrialisierung)
- *Anscombe-Quartett:* 4 Datensätze mit gleichem $r = 0.816$ (gleiche Regressionsgerade), aber nur einer linear; einer nichtlinear, einer mit Ausreisser (verfälschte Gerade), einer mit Ausreisser (zu hohes $r$)
- ⇒ Daten immer *visualisieren*, $r$ nie ohne Scatterplot angeben, keine voreiligen Schlüsse

== Mehrere Merkmale
- Kategoriell (und/oder gemischt): gleiche Diagramme wie bivariat, weitere Dimension z.~B. über *Farbe*
- Nur metrisch: *Streudiagramm-Matrix* (alle Merkmalspaare) + *Korrelationsmatrix* (Pearson für jedes Paar, symmetrisch, Diagonale $= 1$); Letztere nur als Ergänzung zur Scatter-Matrix, hohes $|r|$ beweist keine Kausalität
- 3D-Streudiagramm: schlechte Übersicht
