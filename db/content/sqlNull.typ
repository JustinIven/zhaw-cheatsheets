= SQL NULL

Prädikate mit NULL ergeben *UNKNOWN*; `WHERE` behält nur *true*. Constraints sind erfüllt bei *true oder unknown*.

#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: 3pt,
  align: left,
  [Ausgeschlossenes Dritte], [`WHERE g = x OR NOT (g = x)` $equiv.not$ `SELECT *` (Tupel mit `g` NULL fehlen)],
  [`NOT IN` $!=$ `NOT EXISTS`], [`S.A NOT IN (SELECT T.A FROM T)` kann UNKNOWN sein (NULL in `T.A`: nie true), `NOT EXISTS (SELECT 1 FROM T WHERE T.A = S.A)` nie. $S without T = emptyset$ erlaubt daher nicht $S subset.eq T$],
  [Leere Menge], [`SELECT SUM(Preis) FROM R WHERE 0=1` $->$ NULL, nicht 0],
  [Matrix-Checksumme], [`SUM(A) + SUM(B)` $!=$ `SUM(A + B)`: Addition mit NULL ergibt NULL (Zeile fällt weg), `SUM` ignoriert NULL (Spalte)],
  [Durchschnitt], [`SUM`, `AVG` ignorieren NULL, `COUNT(*)` nicht $=>$ `AVG(a)` $!=$ `SUM(a) / COUNT(*)`],
  [Gleichbehandlung], [`GROUP BY`: alle NULL in *einer* Gruppe; bei Vergleichen: NULL $!=$ NULL],
)
- Weitere Unterschiede je nach Datenbanksystem
