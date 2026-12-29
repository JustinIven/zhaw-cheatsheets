= Eigenwerte und Eigenvektoren
== Grundbegriffe
*Def.:* Sei $bold(A) in RR^(n times n)$. $lambda in CC$ heisst *Eigenwert*, wenn ein $bold(x) in CC^n without {bold(0)}$ existiert mit
$ bold(A) bold(x) = lambda bold(x) $
$bold(x)$ heisst *Eigenvektor*. I.~d.~R. normiert: $|bold(z)| = sqrt(z_1 z_1^* + ... + z_n z_n^*) = 1$.

*Satz:* Sei $bold(A) in RR^(n times n)$, $lambda in CC$.
- $lambda$ Eigenwert $<=> det(bold(A) - lambda bold(I)_n) = 0$
- *Charakteristisches Polynom* $p(lambda) = det(bold(A) - lambda bold(I)_n)$ hat Grad $n$ $=>$ genau $n$ Eigenwerte (evtl. mehrfach, komplex als konj. Paare)
- $det bold(A) = lambda_1 dot lambda_2 dots.c lambda_n$
- *Spur:* $"tr" bold(A) = a_11 + ... + a_(n n) = lambda_1 + ... + lambda_n$
- $lambda$ EW von regulärem $bold(A)$ $=> 1\/lambda$ EW von $bold(A)^(-1)$
- *Algebraische Vielfachheit:* Vielfachheit von $lambda$ als Nullstelle von $p$
- *Spektrum* $sigma(bold(A))$: Menge aller Eigenwerte
- Diagonal-/Dreiecksmatrix: Eigenwerte = Diagonalelemente
- $2 times 2$: $p(lambda) = (a_11 - lambda)(a_22 - lambda) - a_12 a_21$
EW für $n > 3$ nie über $p(lambda)$ berechnen (aufwändig, schlecht konditioniert, vgl. Wilkinson)!

$3 times 3$: $det bold(B) = b_11(b_22 b_33 - b_23 b_32) - b_12(b_21 b_33 - b_23 b_31) + b_13(b_21 b_32 - b_22 b_31)$

== Eigenraum
*Satz:* Sei $lambda$ Eigenwert von $bold(A) in RR^(n times n)$.
- Eigenvektoren zu $lambda$ bilden mit $bold(0)$ einen Unterraum von $CC^n$, den *Eigenraum* $E_lambda_n$ = Lösungsmenge von $(bold(A) - lambda bold(I)_n) bold(x) = bold(0)$ (nicht-trivial nur falls $"Rg"(bold(A) - lambda bold(I)_n) < n$)
- *Geometrische Vielfachheit* = $dim$ Eigenraum $= n - "Rg"(bold(A) - lambda bold(I)_n)$ = Anzahl lin. unabh. Eigenvektoren zu $lambda$
- $1 <=$ geom. Vf. $<=$ alg. Vf.
- Alle $n$ EW verschieden $=>$ je genau ein lin. unabh. EV
- EV zu verschiedenen EW sind lin. unabhängig
- EV zu konj. komplexen EW sind konj. komplex
*Vorgehen:* $(bold(A) - lambda bold(I)_n | bold(0))$ mit Gauss auf Zeilenstufenform, $n - "Rg"$ freie Parameter wählen (z.~B. $x_n = 1$), Rest einsetzen.

== Ähnliche Matrizen
*Def.:* $bold(A), bold(B) in RR^(n times n)$, $bold(T)$ regulär mit $bold(B) = bold(T)^(-1) bold(A) bold(T)$ $=>$ $bold(A)$, $bold(B)$ *ähnlich*. Ist $bold(B) = bold(D)$ diagonal, heisst $bold(A)$ *diagonalisierbar*.\
*Satz:* $bold(A)$, $bold(B)$ ähnlich, dann:
+ Gleiche Eigenwerte inkl. alg. Vielfachheit
+ $bold(x)$ EV von $bold(B)$ zu $lambda$ $=> bold(T) bold(x)$ EV von $bold(A)$ zu $lambda$
+ $bold(D) = bold(T)^(-1) bold(A) bold(T)$ diagonal $=>$ Diagonale von $bold(D)$ = EW von $bold(A)$, Spalten von $bold(T)$ = $n$ lin. unabh. EV von $bold(A)$

== QR-Verfahren
Ähnlichkeitstransformationen mit orthogonalem $bold(Q)$ ($bold(Q)^(-1) = bold(Q)^T$). Sei $bold(A) in RR^(n times n)$, $bold(A)_0 := bold(A)$, $bold(P)_0 := bold(I)_n$. Für $i = 0, 1, 2, ...$:
+ $bold(A)_i = bold(Q)_i bold(R)_i$ (QR-Zerlegung)
+ $bold(A)_(i+1) := bold(R)_i bold(Q)_i$ $(= bold(Q)_i^T bold(A)_i bold(Q)_i)$
+ $bold(P)_(i+1) := bold(P)_i bold(Q)_i$
$bold(A)_i -> bold(A)_infinity$: obere Block-Dreiecksmatrix mit $1 times 1$- oder $2 times 2$-Blöcken auf der Diagonalen. EW = Diagonalelemente bzw. EW der $2 times 2$-Blöcke (konj. komplexe Paare, via $p(lambda)$).
- $|lambda_i| != |lambda_j|$ für $i != j$ $=>$ $n$ reelle EW, $bold(A)_infinity$ echte obere Dreiecksmatrix
- Liefert nur EW; EV separat via $(bold(A) - lambda_i bold(I)_n) bold(x)_i = bold(0)$
- Ausnahme $bold(A)^T = bold(A)$ und $|lambda_i| != |lambda_j|$: $bold(P)_k = bold(Q)_0 dots.c bold(Q)_k$ konvergiert gegen orthogonale Matrix mit EV als Spalten

== Vektoriteration (von Mises)
*Spektralradius:*
$ rho(bold(A)) = max{|lambda| | lambda "Eigenwert von" bold(A)} $
Sei $bold(A) in RR^(n times n)$ diagonalisierbar mit $|lambda_1| > |lambda_2| >= ... >= |lambda_n|$. Für (fast) jeden Startvektor $bold(v)^((0)) in CC^n$ mit Länge 1 konvergieren
$
  bold(v)^((k+1)) = (bold(A) bold(v)^((k))) / (||bold(A) bold(v)^((k))||_2), quad
  lambda^((k+1)) = ((bold(v)^((k)))^T bold(A) bold(v)^((k))) / ((bold(v)^((k)))^T bold(v)^((k)))
$
gegen einen Eigenvektor $bold(v)$ zu $lambda_1$ bzw. gegen $lambda_1$.
