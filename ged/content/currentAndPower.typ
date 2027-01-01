= Veränderungsraten, Leistung, Strom, Schaltungen

== Veränderungsraten
- Zukunft vollständig durch momentanen Zustand bestimmt → Physik: aus momentanem Zustand Veränderungsraten bestimmen
$ "Veränderungsrate" = "Veränderung" / "Zeit" = (d f) / (d t) = d / (d t) f(t) $
- Einheit: $X$ pro Zeit (Ableitung nach der Zeit)
- Bild: $f$ = Füllstand Badewanne, $(d f)/(d t)$ = Zufluss (Wasserhahn); grosser Zufluss → steiles Wachstum
$ v(t) = (d s) / (d t), quad a(t) = (d v) / (d t) $

== Ströme
- *Volumenstrom* $I_V$: Volumen $Delta V$ pro Zeit $Delta t$; Strom aus Tank $= -$Veränderungsrate des Tankvolumens
$ I_V = A v quad (A: "Querschnitt", v: "Fliessgeschw.") $

=== Elektrischer Strom
- Positive Ladung pro Zeit durch Fläche $A$; *Referenzrichtung* nötig: Ladung entlang → $I > 0$, entgegen → $I < 0$
- Referenzrichtung unabhängig vom tatsächlichen Strom; legt nur fest, was positiv zählt
- Positive Ladung in eine Richtung $equiv$ negative Ladung in Gegenrichtung
- *Technische Stromrichtung:* Rechnen, als ob positive Ladungsträger fliessen (physikalisch: Elektronen, negativ, entgegen)
$ I = (d q) / (d t), quad ["A"] = ["C s"^(-1)] $

== Potential und Spannung
- *Potential:* pot. Energie pro Menge $X$ des Energieträgers $S$ (unabhängig von Grösse/Vorzeichen von $X$), ortsabhängig
$ phi_S (A) = (E_"pot" (A)) / X, quad Delta E_"pot" = X (phi_S (A) - phi_S (B)) $
#block(breakable: false, table(
  columns: 3,
  align: left,
  [*Träger*], [*$Delta E$*], [*$phi(A) - phi(B)$*],
  [Masse $m$], [$m g h_"diff"$], [$g h_"diff"$],
  [Ladung $q$], [$U q$], [$U$ (Spannung)],
))
- *Spannung* [V] = Potentialdifferenz → immer Funktion *zweier Orte*
- $phi(A) > phi(B)$: $U_(A B) > 0$; positive Ladung $A -> B$ gibt Energie ab, negative benötigt Energie. $U$ unabhängig von bewegter Ladung

== Leistung
- *Leistung* $P$: Energiestrom (Energieänderung pro Zeit); Referenzrichtung meist: $P > 0$ → Energie in den Speicher
- Einheiten und Umrechnungen:
#block(breakable: false, table(
  columns: 3,
  align: left,
  [*Grösse*], [*Einheit*], [*Umrechnung*],
  [Leistung], [$["W"] = ["J"/"s"]$], [$1 "kW" = 1000 "W"$],
  [Energie], [$["Wh"]$], [$1 "Wh" = 3600 "Ws" = 3600 "J"$],
))
- kWh bezeichnet *Energie*, nicht Leistung.
$ P = "Energieänd." / "Ladung" dot "Ladung" / "Zeit" = U dot I $
Herleitung: $d q = I d t$ fällt $U$ hinunter → $d E = I d t U$ → $P_"el" = (d E)/(d t) = U I$

*Wirkungsgrad:* Anteil der antreibenden Leistung, der in gewünschte Form umgewandelt wird (Rest z.~B. Wärme)
$ eta = P_"desired" / P_"driving" <= 1 $

== Widerstände
*Ohm'sches Gesetz* (Beobachtung, nur Näherung), $R$ in Ohm [$Omega$]:
$ U_R = R I <=> I = U_R / R <=> R = U_R / I $
- Widerstand speichert keine Ladung: Strom rein = Strom raus
- Verheizte Leistung: $ P = I U_R = U_R^2 / R = I^2 R $

== Batterien
- Erzeugt durch chem. Reaktionen *Ladungsungleichgewicht* zwischen zwei Polen (Elektronen an einem, positive Ladungen am anderen) → Spannung
- Pole über Widerstand verbunden → Strom fliesst; Ungleichgewicht wird laufend wiederhergestellt
- Bei zu hoher Entnahme kommt Chemie nicht nach → Spannung sinkt
