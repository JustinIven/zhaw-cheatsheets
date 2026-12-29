= Lineare Gleichungssysteme
$n$ Gleichungen, $n$ Unbekannte: $bold(A) bold(x) = bold(b)$ mit $bold(A) = (a_(i j)) in RR^(n times n)$, $bold(b) in RR^n$ gegeben, $bold(x) in RR^n$ gesucht.\
*Eindeutig lösbar* $<=> det(bold(A)) != 0 <=> bold(A)$ regulär/invertierbar ($bold(A) bold(A)^(-1) = bold(A)^(-1) bold(A) = bold(I)_n$).
- *Direkte Verfahren:* endlich viele Schritte $->$ exakte Lösung (Rundungsfehler vernachlässigt)
- *Iterative Verfahren:* Folge von Vektoren, die gegen Lösung konvergiert

$bold(A)^(-1)$ berechnen ist nicht praktikabel ($n$ LGS lösen).

== Dreiecksmatrizen
$n times n$ Matrix
- $bold(L) = (l_(i j))$ *untere Dreiecksmatrix*: $l_(i j) = 0$ für $j > i$; *normiert*, wenn zusätzlich $l_(i i) = 1 thick forall i$
- $bold(R) = (r_(i j))$ *obere Dreiecksmatrix*: $r_(i j) = 0$ für $i > j$; *normiert*, wenn zusätzlich $r_(i i) = 1 thick forall i$

*Rückwärtseinsetzen* ($bold(A)$ obere Dreiecksmatrix):
$ x_i = (b_i - sum_(j=i+1)^n a_(i j) x_j) / a_(i i), quad i = n, n-1, ..., 1 $
*Vorwärtseinsetzen* ($bold(L)$ untere Dreiecksmatrix):
$ y_i = (b_i - sum_(j=1)^(i-1) l_(i j) y_j) / l_(i i), quad i = 1, 2, ..., n $

== Gauss-Algorithmus
$bold(A) bold(x) = bold(b)$ in äquivalentes System $tilde(bold(A)) bold(x) = tilde(bold(b))$ mit $tilde(bold(A))$ obere Dreiecksmatrix umformen, dann Rückwärtseinsetzen. Erlaubt ($z_i$ = $i$-te Zeile, Umformungen immer auch auf $bold(b)$ anwenden):
- $z_j := z_j - lambda z_i$ mit $i < j$, $lambda in RR$
- $z_i <-> z_j$ (Zeilen vertauschen)

*Algorithmus:* für $i = 1, ..., n$:
+ Falls $a_(i i) = 0$: kleinstes $j >= i+1$ mit $a_(j i) != 0$ suchen, $z_i <-> z_j$. Existiert keines: $bold(A)$ nicht regulär, stop.
+ Für $j = i+1, ..., n$: $z_j := z_j - a_(j i) / a_(i i) dot z_i$

- *Neue rechte Seite* $bold(A) bold(x) = bold(c)$: gleiche Zeilenumformungen nur auf $bold(c)$ anwenden, dann Rückwärtseinsetzen.
- *Determinante* ($l$ = Anzahl Zeilenvertauschungen):
$ det(bold(A)) = (-1)^l det(tilde(bold(A))) = (-1)^l product_(i=1)^n tilde(a)_(i i) $

=== Spaltenpivotisierung
Jeder Eliminationsschritt vergrössert den abs. Fehler um $|lambda| = |a_(j i) / a_(i i)|$ $->$ Ziel: $|lambda| <= 1$. Betragsgrösstes Element der Spalte (ab Diagonale) zum Diagonalelement machen.\
*Algorithmus:* für $i = 1, ..., n$:
+ Wähle $k$ mit $|a_(k i)| = max{|a_(j i)| | j = i, ..., n}$.\
  $a_(k i) = 0$: $bold(A)$ nicht regulär, stop; sonst $z_k <-> z_i$
+ Für $j = i+1, ..., n$: $z_j := z_j - a_(j i) / a_(i i) dot z_i$

== LR-Zerlegung
*Satz:* Zu jeder regulären $bold(A) in RR^(n times n)$, für die der Gauss-Algorithmus *ohne Zeilenvertauschung* durchführbar ist, gibt es $bold(L), bold(R) in RR^(n times n)$ mit
- $bold(L)$ normierte untere Dreiecksmatrix ($l_(i i) = 1$)
- $bold(R)$ obere Dreiecksmatrix mit $r_(i i) != 0$
- $bold(A) = bold(L) bold(R)$ (LR- bzw. LU-Zerlegung)

*Berechnung:* Gauss-Algorithmus ohne Vertauschung:
- $bold(R) = tilde(bold(A))$ (resultierende obere Dreiecksmatrix)
- $l_(j i) = lambda_(j i) = a_(j i) / a_(i i)$ aus Schritt $z_j := z_j - lambda_(j i) z_i$ (Vorzeichen übernehmen!)
$ mat(-1, 1, 1; 1, -3, -2; 5, 1, 4) = mat(1, 0, 0; -1, 1, 0; -5, -3, 1) mat(-1, 1, 1; 0, -2, -1; 0, 0, 6) $

*Lösen* $bold(A) bold(x) = bold(b) <=> bold(L) bold(R) bold(x) = bold(b)$ ($bold(b)$ bleibt unverändert, gut für mehrere $bold(b)$):
+ $bold(L) bold(y) = bold(b)$ per Vorwärtseinsetzen
+ $bold(R) bold(x) = bold(y)$ per Rückwärtseinsetzen

=== Mit Zeilenvertauschung
*Permutationsmatrix* $bold(P)_k$: $bold(I)_n$ mit vertauschten Zeilen $i, j$ ($p_(i i) = p_(j j) = 0$, $p_(i j) = p_(j i) = 1$). $bold(P)_k bold(A)$ vertauscht Zeilen $i, j$ von $bold(A)$. $bold(P)_k^(-1) = bold(P)_k$.\
Mehrere Vertauschungen: $bold(P) = bold(P)_l dot ... dot bold(P)_1$ (von links, regulär, $bold(P)^(-1) = bold(P)^T$).
$ bold(P) bold(A) = bold(L) bold(R) quad => quad bold(L) bold(y) = bold(P) bold(b), quad bold(R) bold(x) = bold(y) $
*Spalten-/Kolonnenmaximumstrategie:* Gauss mit Spaltenpivotisierung; bei jeder Vertauschung $z_i <-> z_k$:
- $bold(P)_k$ notieren
- in $bold(L)$ dieselben Zeilen vertauschen, aber *nur die bereits berechneten Elemente unterhalb der Diagonalen* ($l_(i i) = 1$ bleibt)

== QR-Zerlegung
// TODO: Ablauf verienfachen
- $bold(Q) in RR^(n times n)$ *orthogonal*, wenn $bold(Q)^T bold(Q) = bold(I)_n$
- *QR-Zerlegung* von $bold(A) in RR^(n times n)$: $bold(A) = bold(Q) bold(R)$, $bold(Q)$ orthogonal, $bold(R)$ rechtsobere Dreiecksmatrix

*Orthogonale Matrizen:*
- regulär, $bold(Q)^(-1) = bold(Q)^T$
- Spalten und Zeilen orthonormal (paarweise senkrecht, Länge $1$)
- Drehungen/Spiegelungen: Längen und Winkel bleiben erhalten, z.~B. $mat(cos alpha, -sin alpha; sin alpha, cos alpha)$
- QR: $approx 2 times$ Aufwand von LR, dafür numerisch stabiler

*Householder-Matrix:* Sei $bold(u) in RR^n$ mit $|bold(u)| = 1$:
$ bold(H) := bold(I)_n - 2 bold(u) bold(u)^T quad (bold(u) bold(u)^T in RR^(n times n)) $
- orthogonal und symmetrisch: $bold(H) = bold(H)^T = bold(H)^(-1)$, $bold(H) bold(H) = bold(I)_n$
- Spiegelung an Hyperebene $perp bold(u)$

=== Householder-Schritt
Für $bold(a)$ = erste Spalte der aktuellen Matrix, $bold(e)$ = erster Einheitsvektor (passende Länge):
$
  bold(v) & := bold(a) + "sign"(a_1) dot |bold(a)| dot bold(e), quad "sign"(x) = cases(+1 & "für" x >= 0, -1 & "für" x < 0) \
  bold(u) & := bold(v) / (|bold(v)|), quad bold(H) := bold(I) - 2 bold(u) bold(u)^T
$
$bold(H) bold(a) = (-"sign"(a_1) |bold(a)|, 0, ..., 0)^T$ (Kontrolle!).

*Algorithmus:* $bold(R) := bold(A)$, $bold(Q) := bold(I)_n$. Für $i = 1, ..., n-1$:
+ $bold(H)_i$ ($(n-i+1) times (n-i+1)$) aus erster Spalte des rechten unteren Blocks von $bold(R)$ (ohne erste $i-1$ Zeilen/Spalten)
+ $bold(Q)_i := mat(bold(I)_(i-1), bold(0); bold(0), bold(H)_i)$
+ $bold(R) := bold(Q)_i bold(R), quad bold(Q) := bold(Q) bold(Q)_i^T$

Ergebnis: $bold(R) = bold(Q)_(n-1) dots.c bold(Q)_1 bold(A)$, $bold(Q) = bold(Q)_1^T dots.c bold(Q)_(n-1)^T$ (keine Inversen nötig).\
*Lösen:* $bold(A) bold(x) = bold(b) <=> bold(Q) bold(R) bold(x) = bold(b) <=> bold(R) bold(x) = bold(Q)^T bold(b)$ (Rückwärtseinsetzen).

== Fehlerrechnung
Berechnet wird statt $bold(x)$ eine Näherung $tilde(bold(x))$, die exakte Lösung des *gestörten Systems* ist:
$ bold(A) tilde(bold(x)) = tilde(bold(b)) = bold(b) + Delta bold(b) $
- *Residuum / Defekt:* $Delta bold(b)$
- *Fehler:* $Delta bold(x) = tilde(bold(x)) - bold(x)$
Ziel: von $||Delta bold(b)||$ auf $||Delta bold(x)||$ schliessen (unabhängig vom Lösungsverfahren).

*Vektornorm:* $||dot||: RR^n -> RR$ mit $forall bold(x), bold(y) in RR^n, lambda in RR$:
- $||bold(x)|| >= 0$ und $||bold(x)|| = 0 <=> bold(x) = bold(0)$
- $||lambda bold(x)|| = |lambda| dot ||bold(x)||$
- $||bold(x) + bold(y)|| <= ||bold(x)|| + ||bold(y)||$ (Dreiecksungleichung)

=== Vektor- und Matrixnormen
$bold(x) in RR^n$, $bold(A) in RR^(n times n)$ (Matrixnormen erfüllen dieselben Axiome):
#table(
  columns: 3,
  align: left + horizon,
  [], [Vektornorm], [Matrixnorm],
  [$1$],
  [$||bold(x)||_1 = sum_(i=1)^n |x_i|$\ Summennorm],
  [$||bold(A)||_1 = max_j sum_(i=1)^n |a_(i j)|$\ Spaltensummennorm],

  [$2$],
  [$||bold(x)||_2 = sqrt(sum_(i=1)^n x_i^2)$\ euklidische Norm],
  [$||bold(A)||_2 = sqrt(rho(bold(A)^T bold(A)))$\ Spektralnorm],

  [$infinity$],
  [$||bold(x)||_infinity = max_i |x_i|$\ Maximumnorm],
  [$||bold(A)||_infinity = max_i sum_(j=1)^n |a_(i j)|$\ Zeilensummennorm],
)
$rho$ = Spektralradius (betragsgrösster Eigenwert). *Verträglichkeit:*
$ ||bold(A) bold(x)||_p <= ||bold(A)||_p dot ||bold(x)||_p quad (p = 1, 2, infinity) $

=== Kondition
*Satz (fehlerbehafteter Vektor):* Sei $||dot||$ eine Norm, $bold(A) in RR^(n times n)$ regulär, $bold(x), tilde(bold(x)), bold(b), tilde(bold(b)) in RR^n$ mit $bold(A) bold(x) = bold(b)$ und $bold(A) tilde(bold(x)) = tilde(bold(b))$. Dann:
$
  ||bold(x) - tilde(bold(x))|| & <= ||bold(A)^(-1)|| dot ||bold(b) - tilde(bold(b))|| \
  (||bold(x) - tilde(bold(x))||) / (||bold(x)||) & <= "cond"(bold(A)) dot (||bold(b) - tilde(bold(b))||) / (||bold(b)||) quad "falls" ||bold(b)|| != 0
$
*Konditionszahl* (bzgl. verwendeter Norm):
$ "cond"(bold(A)) = ||bold(A)|| dot ||bold(A)^(-1)|| $
Gross $=>$ *schlecht konditioniert*: kleine Fehler in $bold(b)$ (bzw. Rundungsfehler) werden zu grossen Fehlern in $bold(x)$ verstärkt.

*Satz (fehlerbehaftete Matrix):* Zusätzlich $tilde(bold(A)) in RR^(n times n)$ regulär mit $tilde(bold(A)) tilde(bold(x)) = tilde(bold(b))$. Falls $"cond"(bold(A)) dot (||bold(A) - tilde(bold(A))||) / (||bold(A)||) < 1$:
$
  (||bold(x) - tilde(bold(x))||) / (||bold(x)||) <= "cond"(bold(A)) / (1 - "cond"(bold(A)) (||bold(A) - tilde(bold(A))||) / (||bold(A)||)) (( ||bold(A) - tilde(bold(A))|| ) / (||bold(A)||) + (||bold(b) - tilde(bold(b))||) / (||bold(b)||))
$
Für $tilde(bold(A)) = bold(A)$ folgt der erste Satz.

*Praxis* ($infinity$-Norm): Komponenten von $bold(b)$ um max. $epsilon$ gestört $=> ||bold(b) - tilde(bold(b))||_infinity <= epsilon$; Elemente von $bold(A)$ um max. $epsilon$ gestört $=> ||bold(A) - tilde(bold(A))||_infinity <= n epsilon$.\
$2 times 2$: $mat(a, b; c, d)^(-1) = 1 / (a d - b c) mat(d, -b; -c, a)$

== Aufwandabschätzung
Gezählt werden Gleitkommaoperationen ($+, -, dot, \/$) in Abhängigkeit von $n$. Hilfreich:
$ sum_(i=1)^n i = (n(n+1)) / 2, quad sum_(i=1)^n i^2 = 1/3 n^3 + 1/2 n^2 + 1/6 n $
#table(
  columns: 2,
  align: left + horizon,
  [Verfahren], [Ops (inkl. Einsetzen)],
  [Vor-/Rückw.-Einsetzen], [$n^2$],
  [Gauss], [$2/3 n^3 + 5/2 n^2 - 13/6 n$],
  [LR-Zerlegung], [$2/3 n^3 + 7/2 n^2 - 13/6 n$],
  [QR-Zerlegung], [$5/3 n^3 + 4 n^2 + 7/3 n - 7$],
  [Cramersche Regel], [$n(n+1)! - 1$ (unbrauchbar)],
)


== Iterative Verfahren
Niedrigere Ordnung als direkte Verfahren ($O(n^3)$), liefern aber nur eine Näherung. Startvektor $bold(x)^((0))$, Rechenvorschrift $F: RR^n -> RR^n$:
$ bold(x)^((k+1)) = F(bold(x)^((k))), quad k = 0, 1, 2, ... $
konvergiert gegen Lösung von $bold(A) bold(x) = bold(b)$; Abbruch bei gewünschter Genauigkeit.\
$bold(x)^((k))$ = Vektor nach $k$-ter Iteration, $x_i^((k))$ = dessen $i$-te Komponente.

*Zerlegung* $bold(A) = bold(L) + bold(D) + bold(R)$ ($a_(i i) != 0$):
$
  underbrace(mat(0, 0, 0; a_21, 0, 0; a_31, a_32, 0), bold(L)) + underbrace(mat(a_11, 0, 0; 0, a_22, 0; 0, 0, a_33), bold(D)) + underbrace(mat(0, a_12, a_13; 0, 0, a_23; 0, 0, 0), bold(R))
$
$bold(L)$/$bold(R)$ strikte untere/obere Dreiecksmatrix ($l_(i i) = r_(i i) = 0$), *nicht* die $bold(L)$, $bold(R)$ der LR-Zerlegung! $bold(D)^(-1) = "diag"(1/a_11, ..., 1/a_(n n))$.

=== Jacobi- / Gesamtschrittverfahren
$
  bold(D) bold(x)^((k+1)) & = -(bold(L) + bold(R)) bold(x)^((k)) + bold(b) \
          bold(x)^((k+1)) & = -bold(D)^(-1) (bold(L) + bold(R)) bold(x)^((k)) + bold(D)^(-1) bold(b)
$
Komponentenweise (nur alte Werte $bold(x)^((k))$):
$ x_i^((k+1)) = 1 / a_(i i) (b_i - sum_(j=1, j != i)^n a_(i j) x_j^((k))), quad i = 1, ..., n $

=== Gauss-Seidel- / Einzelschrittverfahren
Bereits berechnete neue Komponenten $x_j^((k+1))$ ($j < i$) sofort verwenden:
$
  (bold(D) + bold(L)) bold(x)^((k+1)) & = -bold(R) bold(x)^((k)) + bold(b) \
  bold(x)^((k+1)) & = -(bold(D) + bold(L))^(-1) bold(R) bold(x)^((k)) + (bold(D) + bold(L))^(-1) bold(b)
$
Komponentenweise (ohne $(bold(D) + bold(L))^(-1)$):
$ x_i^((k+1)) = 1 / a_(i i) (b_i - sum_(j=1)^(i-1) a_(i j) x_j^((k+1)) - sum_(j=i+1)^n a_(i j) x_j^((k))) $
Konvergiert i.~d.~R. schneller als Jacobi.

=== Konvergenz
*Def.:* Fixpunktiteration $bold(x)^((k+1)) = bold(B) bold(x)^((k)) + bold(c) =: F(bold(x)^((k)))$, $bold(B) in RR^(n times n)$, $bold(c) in RR^n$, $overline(bold(x)) = bold(B) overline(bold(x)) + bold(c)$.\
$
      bold(B_J) = & -bold(D)^(-1)(bold(L) + bold(R)) quad "Jacobi" \
  bold(B_(G S)) = & -(bold(D) + bold(L))^(-1) bold(R) quad "Gauss-Seidel"
$

*Voraussetzungen für Konvergenz*\
Bzgl. einer Norm heisst $overline(bold(x))$ *anziehend*, falls $||bold(B)|| < 1$, *abstossend*, falls $||bold(B)|| > 1$.\
*Satz:* Ist $overline(bold(x))$ anziehend, konvergiert die Iteration für alle $bold(x)^((0)) in RR^n$ gegen $overline(bold(x))$.

*Diagonaldominanz:* $bold(A)$ diagonaldominant, falls
- $forall i: |a_(i i)| > sum_(j != i) |a_(i j)|$ (Zeilensummenkriterium) oder
- $forall j: |a_(j j)| > sum_(i != j) |a_(i j)|$ (Spaltensummenkriterium)
*Satz:* $bold(A)$ diagonaldominant $=>$ Jacobi und Gauss-Seidel konvergieren für $bold(A) bold(x) = bold(b)$. Nur hinreichend! Notwendig und hinreichend: Spektralradius $rho(bold(B)) < 1$.

*Fehlerabschätzung* (falls $overline(bold(x))$ anziehend)
$
  ||bold(x)^((k)) - overline(bold(x))|| & <= (||bold(B)||^k) / (1 - ||bold(B)||) ||bold(x)^((1)) - bold(x)^((0))|| quad "a-priori" \
  ||bold(x)^((k)) - overline(bold(x))|| & <= (||bold(B)||) / (1 - ||bold(B)||) ||bold(x)^((k)) - bold(x)^((k-1))|| quad "a-posteriori"
$

Für die bestimmung der Anzahl Iterationen $k$ anhand des Fehlers $epsilon$ gilt:
$ k >= log_(||bold(B)||)(epsilon (1 - ||bold(B)||) / (||bold(x)^((1)) - bold(x)^((0))||)) $
