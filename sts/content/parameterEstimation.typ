= Schliessende Statistik: Parameterschätzung

*Deskriptive Statistik:* Werte einer Stichprobe übersichtlich darstellen und durch Masszahlen zusammenfassen. \
*Schliessende Statistik:* aufgrund der Werte einer Stichprobe Aussagen über die *Grundgesamtheit* machen.

== Zufallsstichproben
Eine _einfache Zufallsstichprobe_ vom Umfang $n$ ist eine Folge von ZV $X_1, ..., X_n$ (_Stichprobenvariablen_), $X_i$ = Merkmalsausprägung des $i$-ten Elements. Die beobachteten Werte $x_1, ..., x_n$ sind Realisierungen davon (_Stichprobenwerte_).
- Jedes Element der Grundgesamtheit gelangt mit gleicher Wahrscheinlichkeit in die Stichprobe, Ziehungen unabhängig (sonst stimmt die Mathematik nicht!)
- $=>$ $X_1, ..., X_n$ *stochastisch unabhängig* und alle mit derselben Verteilung $F(x)$ (der Grundgesamtheit)

== Schätzfunktionen
Verteilungstyp folgt aus dem Merkmal (z.~B. Ja/Nein $->$ Bernoulli, Parameter $p$; Abweichung vom Sollwert $->$ Normal, Parameter $mu, sigma$). Parameter $theta$ unbekannt:
- *Punktschätzung:* Schätzfunktion liefert Schätzwert
- *Intervallschätzung:* Vertrauensintervall (Genauigkeit, Sicherheit)

Eine _Stichprobenfunktion_ ist eine Funktion von $X_1, ..., X_n$. Eine _Schätzfunktion_ für den Parameter $theta$ ist eine Stichprobenfunktion
$ Theta = g(X_1, ..., X_n) $
Einsetzen einer konkreten Stichprobe liefert den _Schätzwert_ $hat(theta) = g(x_1, ..., x_n)$. $Theta$ ist selber eine *Zufallsvariable* (hängt von der Stichprobe ab) mit eigener Verteilung.

=== Kriterien
Schätzfunktion $Theta$ für $theta$ heisst
- _erwartungstreu_, falls $E(Theta) = theta$
- _effizienter_ als $Theta_2$ (beide erwartungstreu für $theta$), falls $V(Theta_1) < V(Theta_2)$
- _konsistent_, falls $E(Theta) -> theta$ und $V(Theta) -> 0$ für $n -> infinity$

=== Wichtigste Schätzfunktionen
#table(
  columns: (auto, 1fr, auto),
  align: left,
  [*Param.*], [*Schätzfunktion*], [*Schätzwert*],
  [$mu$], [$overline(X) = 1/n sum_(i=1)^n X_i$], [$hat(mu) = overline(x)$],
  [$sigma^2$], [$S^2 = 1/(n-1) sum (X_i - overline(X))^2$], [$hat(sigma)^2 = s^2$],
  [$sigma$], [$S = sqrt(S^2)$], [$hat(sigma) = s$],
  [$p$], [$overline(X)$, $X_i in {0, 1}$, $P(X_i = 1) = p$], [$hat(p) = overline(x)$ (rel.~H.)],
)
Alle drei ($overline(X)$ für $mu$, $S^2$, $overline(X)$ für $p$) sind *erwartungstreu und konsistent*:
- $E(overline(X)) = E(X_i) = mu$, $quad V(overline(X)) = V(X_i) / n -> 0$
- $E(S^2) = V(X_i)$, $quad V(S^2) = mu_4 / n - ((n-3) mu_2^2) / (n(n-1)) -> 0$ \
  mit $mu_4 = E((X_i - mu)^4)$, $mu_2 = V(X_i)$
- Bernoulli: $E(overline(X)) = p$, $quad V(overline(X)) = (p(1-p)) / n -> 0$

$tilde(S)^2 = 1/n sum_(i=1)^n (X_i - overline(X))^2$ wird auch verwendet, ist aber *nicht erwartungstreu*!

Konstruktionsmethoden für Punktschätzer: Maximum-Likelihood, kleinste Quadrate, Momentenmethode.

== Maximum-Likelihood-Schätzung
Wähle das Modell, das die Beobachtung am wahrscheinlichsten macht. ZV $X$ mit Dichte (PDF) $f_X (x | theta)$, abhängig von einem oder mehreren Parametern $theta$. Für Stichprobe $x_1, ..., x_n$ ist die _Likelihood-Funktion_
$ L(theta) = f_X (x_1 | theta) dot ... dot f_X (x_n | theta) = product_(i=1)^n f_X (x_i | theta) $
(= gemeinsame Dichte wegen Unabhängigkeit). ML-Schätzer $hat(theta)_(M L)$: Stelle des *globalen Maximums* von $L(theta)$.

*Vorgehen:*
+ $L(theta)$ aufstellen
+ Logarithmieren ($ln$ streng monoton $=>$ gleiche Maximalstelle): $ln L(theta) = sum_(i=1)^n ln f_X (x_i | theta)$
+ (Partielle) Ableitungen nach allen Parametern $= 0$ setzen, auflösen
+ Maximum prüfen (z.~B. 2. Ableitung $< 0$, oder einzige krit. Stelle und $L$ nach oben beschränkt)

*Normalverteilung* ($mu, sigma^2$ unbekannt):
$ ln L(mu, sigma^2) = -n/2 ln(2 pi sigma^2) - 1/(2 sigma^2) sum_(i=1)^n (x_i - mu)^2 $
$ hat(mu)_(M L) = 1/n sum_(i=1)^n x_i = overline(x), quad hat(sigma)^2_(M L) = 1/n sum_(i=1)^n (x_i - overline(x))^2 = tilde(s)^2 $
*Exponentialverteilung* $f(t; lambda) = lambda e^(-lambda t)$, $t >= 0$:
$ ln L(lambda) = n ln lambda - lambda sum x_i, quad hat(lambda)_(M L) = n / (sum x_i) = 1 / overline(x) $
