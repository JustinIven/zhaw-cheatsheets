= SQL Queries

*Auswertung:* `FROM` → `WHERE` → `GROUP BY` → `HAVING` → `SELECT` → `ORDER BY`
```sql
SELECT DISTINCT p.name, s.betrag * 1.025 AS neu
FROM Person AS p JOIN Salaer AS s ON p.pNr = s.pNr
WHERE p.name LIKE 'M__er%' -- _: 1 Zeichen, %: n
  AND s.betrag BETWEEN 1000 AND 5000 -- inkl.
  AND p.ort IN ('ZH', 'BE')
  AND p.tel IS NULL -- nie "= NULL"!
ORDER BY p.name, neu DESC;
```
- `SELECT a FROM R WHERE P` $= pi_a (sigma_P (R))$ als *Bag*; `DISTINCT` $= delta$
- `SELECT` Default *`ALL`* (Duplikate); `DISTINCT` teuer ($n log n$), unnötig, wenn Resultat Schlüssel enthält
- `SELECT 1 FROM T` → eine `1` pro Tupel von `T`
- Attribute qualifizieren (`T.a`), bis eindeutig
- Ohne `ORDER BY` Reihenfolge nicht garantiert; stabil nur, wenn Sortierkriterium Schlüssel enthält
- *Lexikographisch* $chevron.l a,b chevron.r >= chevron.l x,y chevron.r$: `(a = x AND b >= y) OR a > x`
- `q1 UNION | INTERSECT | EXCEPT [ALL] q2`: kompatible Formate; Default *`DISTINCT`*, `ALL` = Bag ($union.sq$)

== Joins
#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: 2pt,
  align: left,
  [`a, b` / `a CROSS JOIN b`], [$a times b$],
  [`a NATURAL JOIN b`], [$bowtie$ über gleichnamige Attr. (je 1×)],
  [`a [INNER] JOIN b ON a.x = b.x`], [Equi-Join, *beide* `x`-Spalten],
  [`a JOIN b USING (x)`], [wie `ON`, `x` nur 1×],
  [`a, b WHERE a.x = b.x`], [klassisch; Join-/Filterbed. gemischt],
  [`LEFT`/`RIGHT`/`FULL OUTER`], [$bowtie.l$ $bowtie.r$ $bowtie.l.r$: + Tupel ohne Partner, Rest NULL],
)
- Zusammengesetzter Schlüssel → *alle* Attribute in `ON`
- Subquery in `FROM` braucht Alias (PG); `(SELECT ...) AS x`

```sql
-- Fehlende Information: Gäste ohne Lieblingsbier
SELECT Bname FROM Gast
  NATURAL LEFT OUTER JOIN Lieblingsbier
WHERE Bsorte IS NULL;
```

== Aggregation
```sql
SELECT kdNr, SUM(menge * preis) AS Umsatz
FROM Bestellung
WHERE jahr = 2025               -- filtert Tupel
GROUP BY kdNr
HAVING SUM(menge * preis) > 500; -- filtert Gruppen
-- Aggregat über Aggregat: abgeleitete Tabelle
SELECT MAX(u) FROM (SELECT SUM(betrag) AS u
  FROM Bestellung GROUP BY kdNr) AS x;
SELECT bname, CASE WHEN SUM(frequenz) > 10
  THEN 'viel' ELSE 'wenig' END AS typ
FROM Gast GROUP BY bname;
```
- `COUNT`, `MIN`, `MAX`, `SUM`, `AVG` (letzte 2 numerisch); ohne `GROUP BY` → *ein* Tupel
- `SELECT` darf nur Gruppierungsattribute und Aggregate enthalten; `SELECT`-Alias in `HAVING` unbekannt
- Aggregate ignorieren NULL, ausser `COUNT(*)`; `COUNT(a)` zählt nur `a` $!=$ NULL; `COUNT(DISTINCT a)`
