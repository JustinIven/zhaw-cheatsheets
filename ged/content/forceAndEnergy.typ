= Grundbegriffe: Energie, Kraft, Ladung, Spannung

== Physikalische Modelle
- *Modell:* math. Beschreibung von Objekten, Interaktionen, Veränderungen durch Datenstrukturen; immer nur Näherung von Teilaspekten → Grenzen beachten
- Zustand $A_1 (t), ..., A_n (t)$; diskret: Regeln berechnen $A_i (t_(m+1))$ aus $A_i (t_m)$
- *Gutes Modell:* Zustand bei $t_0$ bestimmt alle $A_i (t)$ für $t > t_0$ vollständig ("Jetzt" bestimmt "Zukunft", Vergangenheit unnötig)

== Kräfte
- *Kraft:* Grund für Veränderung; mehrere Kräfte addieren sich (Summe $0$ → Gleichgewicht)
- Wirkung: hartes Teilchen → Geschwindigkeitsänderung (ev. Rotation); weiches → Deformation; Kernkräfte → Teilchenumwandlung
- Klassisch: Kräfte sind Vektoren. In 1D als Zahlen → *Vorzeichen beachten*

=== Kraft und Beschleunigung (Newton)
$ arrow(F) = m arrow(a) quad "bzw. 1D:" quad F = m a $
Einheiten: $[F] = "N" = "kg m s"^(-2)$, $[a] = "m s"^(-2)$. Jede Geschwindigkeitsänderung (auch Bremsen) ist Beschleunigung. Erdbeschleunigung $g = 9.81 "m s"^(-2) approx 10 "m s"^(-2)$.

=== Konstante Beschleunigung (1D)
$a = "konst."$, Startzeit $t_0$, $v_0 = v(t_0)$, $s_0 = s(t_0)$:
$
  v(t) & = v_0 + a(t - t_0) \
  s(t) & = s_0 + v_0 (t - t_0) + a/2 (t - t_0)^2
$
- $a = 0$, $t_0 = 0$: $v(t) = v_0$, $s(t) = v_0 t$ (linear)
- *Anhalteweg* (Reaktionszeit $t_R approx 1 "s"$, Bremsbeschl. $a_B < 0$; Auto $-8$ bis $-10 "m/s"^2$, Velo $-5.5$ bis $-7 "m/s"^2$):
  $ s_R = v_0 t_R, quad t_B = -v_0 / a_B, quad s_B = -v_0^2 / (2 a_B) $
  $ s_A = s_R + s_B = v_0 t_R - v_0^2 / (2 a_B) $

*Bewegungsformeln* (nur für $a = "konst." != 0$, $s(0) = v(0) = 0$, 1D). Zeile = Variable, die *nicht* vorkommt:
#block(breakable: false, table(
  columns: 4,
  align: center,
  [ohne], table.cell(colspan: 3)[Formeln],
  [$t$], [$s = v^2 / (2a)$], [$v = sqrt(2 a s)$], [$a = v^2 / (2s)$],
  [$s$], [$t = v / a$], [$v = a t$], [$a = v / t$],
  [$v$], [$s = 1/2 a t^2$], [$t = sqrt((2s) / a)$], [$a = (2s) / t^2$],
  [$a$], [$s = (v t) / 2$], [$v = (2s) / t$], [$t = (2s) / v$],
))

=== Freier Fall / schiefer Wurf
Nahe Erdboden, ohne Reibung, $z$ = Vertikale, $t_0 = 0$, masseunabhängig:
$
  arrow(a) = vec(0, 0, -g), quad
  arrow(v)(t) = vec(v_(x,0), v_(y,0), v_(z,0) - g t) \
  arrow(s)(t) = vec(s_(x,0) + v_(x,0) t, s_(y,0) + v_(y,0) t, s_(z,0) + v_(z,0) t - g t^2 / 2)
$
Vertikale und horizontale Bewegung sind *unabhängig*.

== Physikalische Kräfte
#table(
  columns: 2,
  stroke: none,
  align: left,
  [*Fundamental*],
  [zwischen Elementarteilchen; Grundlage aller anderen Kräfte; exakt berechenbar; fluktuieren nicht klassisch. *Gravitation*, *Elektromagnetismus*, starke & schwache Kernkraft],

  [*Nicht-fund.*],
  [Mittelwerte vieler Teilchen-Interaktionen; phänomenologisch beschrieben; fluktuieren. Reibung, Luftwiderstand, Kapillar-, elastische Kräfte],
)

$arrow(n)_(12) = (arrow(r)_1 - arrow(r)_2) / (|arrow(r)_1 - arrow(r)_2|)$: Einheitsvektor von 2 zu 1; $arrow(F)_(12)$: Kraft auf 1 durch 2; $r = |arrow(r)_1 - arrow(r)_2|$.
#block(breakable: false, table(
  columns: 3,
  align: left,
  [*Kraft*], [*Vektor*], [*Zahl*],
  [Gravitation], [$arrow(F)_(12) = -gamma (m_1 m_2) / r^2 arrow(n)_(12)$], [$F = gamma (m_1 m_2) / r^2$],
  [Schwerkraft], [$arrow(F)_G = (0, 0, -m g)^T$], [$F_G = m g$],
  [Coulomb], [$arrow(F)_(12) = 1/(4 pi epsilon_0) (q_1 q_2) / r^2 arrow(n)_(12)$], [$F = 1/(4 pi epsilon_0) (q_1 q_2) / r^2$],
  [Feder], [$arrow(F)_s = -k(|arrow(x)| - L) arrow(x) / (|arrow(x)|)$], [$F_s = -k(x - L)$],
))
$gamma = 6.67 dot 10^(-11) "Nm"^2 "kg"^(-2)$, $epsilon_0 = 8.854 dot 10^(-12) "C"^2 "J"^(-1) "m"^(-1)$, $k$: Federkonstante $["kg/s"^2]$, $L$: Ruhelänge, $x$: Länge der Feder
- *Gravitation:* stets anziehend; $prop m_1 m_2$, $prop 1/r^2$; nicht abschirmbar. Schwerkraft = Gravitation mit Erdmasse/-radius
- *Ladung:* Ursache elektr. Phänomene; positiv/negativ; gleiche stossen sich ab, ungleiche ziehen an; *Ladungserhaltung* exakt. Einheit Coulomb [C]. Elektron: $-e$, $e = 1.602 dot 10^(-19) "C"$
- *Ideale Feder:* Kraft $prop$ Auslenkung (Näherung)

== Energie
- *Energie:* Fähigkeit, auf anderes System Kräfte auszuüben
- *Energieerhaltung:* Gesamtenergie von System + Umgebung bleibt immer erhalten (Folge der zeitlichen Invarianz physikal. Gesetze, keine "Substanz"). Systemgrenze beachten!

=== Mechanische Arbeit
Konstante Kraft $F$ parallel zur Strecke $s$:
- Kraft in Wegrichtung: $Delta E_"mech" = F dot s > 0$
- Kraft bremst (entgegen): $Delta E_"mech" = -F dot s < 0$
Einheit Joule: $["J"] = ["Kraft" times "Weg"] = ["kg m"^2 "s"^(-2)]$. Alle Energieformen über Arbeit hergeleitet.

#block(breakable: false, table(
  columns: 2,
  align: left,
  [*Energieform*], [*Formel*],
  [Pot. Energie (Schwerefeld)], [$E_"pot" = m g h$],
  [Kinetische Energie], [$E_"kin" = (m v^2) / 2$],
  [Federenergie], [$E_s = k (x - L)^2 / 2$],
  [Pot. Energie Ladung], [$E_"pot.el" = U q$ \ ($q$ [C], $U$ [V])],
  [Wärme], [$E_"therm"$],
))
Jede Energieform vollständig in jede andere umwandelbar, *ausser Wärme* (nur teilweise).

=== Potentielle Energie und Spannung
- *Pot. Energie (Lageenergie):* Arbeit, um Objekte in diese Lage zu bringen; immer *relativ zu anderem Objekt* (z.~B. $m g h$: Erdmittelpunkt). $n$ Körper: Summe über $n(n-1)/2$ Paare
- *Spannung* $U$ [V]: Ladung $q$ "fällt" Spannung $U$ hinunter → gibt $E_"pot.el" = U q$ ab. Spannung = *Energie pro Ladung*

=== Anwendung Energieerhaltung (Feder)
Reibungsfrei, Start $x_"start"$, $v_"start" = 0$; $v$ max. bei $E_s = 0$ ($x = L$):
$ k/2 (x_"start" - L)^2 = (m v_"max"^2) / 2 quad => quad v_"max" = sqrt((k (x_"start" - L)^2) / m) $
