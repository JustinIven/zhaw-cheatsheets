= SQL Subqueries

#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: 2pt,
  align: left,
  [`EXISTS (q)`], [true, falls `q` $>= 1$ Tupel; korreliert = innere Schleife pro äusserem Tupel],
  [`x IN (q)`], [$equiv$ `x = ANY (q)` $equiv$ `= SOME`; auch `(a, b) IN (SELECT c, d ...)`],
  [`x θ ALL (q)`], [für alle Werte; `ANY`: für mind. einen],
  [`(SELECT AVG(a) ...)`], [in `SELECT`: muss genau 1 Wert liefern],
)
- Von Relation ausgehen + `EXISTS`/`IN` statt Join → *kein `DISTINCT`* nötig
- Gleiche Tabelle 2× → Bereichsvariablen (Aliase), sonst `a = a` immer wahr
- `0 < (SELECT COUNT(*) ...)` $equiv$ `EXISTS` (fragwürdig)
- *`NOT IN`:* true auch bei leerer Subquery; NULL in Subquery → nie true → `NOT EXISTS` bevorzugen
- *`> ALL (q)`:* NULL in `q` → leeres Resultat; die `NOT EXISTS`-Variante liefert dagegen zusätzlich Tupel mit NULL
```sql
-- Beste Bewertung pro Besucher (Gleichstand: n)
SELECT * FROM Lieblingsbier l WHERE NOT EXISTS (
  SELECT 1 FROM Lieblingsbier l2
  WHERE l2.Bname = l.Bname
    AND l2.Bewertung < l.Bewertung);
-- Bedingungen an versch. Tupel: mehrere Aliase
SELECT r.Name
FROM Restaurant r, Sortiment x, Sortiment y
WHERE x.Rname = r.Name AND x.Bsorte = 'S1'
  AND y.Rname = r.Name AND y.Bsorte = 'S2';
```

== Division ("für alle")
"Alle $x$ erfüllen $B$" $<=>$ "*kein* $x$ erfüllt $B$ *nicht*"
```sql
-- Teile, die an alle Projekte in Winterthur gehen
SELECT TNr FROM T WHERE NOT EXISTS (
  SELECT 1 FROM P WHERE P.Stadt = 'Winterthur'
  AND NOT EXISTS (SELECT 1 FROM LTP
    WHERE LTP.PNr = P.PNr AND LTP.TNr = T.TNr));
-- Projekte, die alle Teile von Sulzer erhalten
SELECT PNr FROM P WHERE NOT EXISTS (
  SELECT 1 FROM LTP x JOIN L ON x.LNr = L.LNr
  WHERE L.LName = 'Sulzer' AND NOT EXISTS (
    SELECT 1 FROM LTP y -- Lieferant beliebig
    WHERE y.TNr = x.TNr AND y.PNr = P.PNr));
```

== Sichten, CTE
// TODO: kleineres Beispiel§
```sql
CREATE VIEW Ochsengast AS -- View/Sicht;
SELECT b.Name, g.Frequenz FROM Besucher b
JOIN Gast g ON b.Name = g.Bname
WHERE g.Rname = 'Ochsen';
WITH DP AS (SELECT Strasse, AVG(Preis) AS avg
            FROM Restaurant GROUP BY Strasse),
     q2 AS (SELECT ... FROM DP ...) -- verkettbar
SELECT r.Name, r.Preis, DP.avg FROM Restaurant r
JOIN DP ON r.Strasse = DP.Strasse;
```
- *Sicht:* gespeicherte Abfrage, bei *jeder* Verwendung neu ausgewertet → immer aktuell, aber langsamer; `CREATE TABLE AS` = einmaliger Snapshot. _Materialisierte_ Sicht: gespeichert + automatisch nachgeführt
- Sichten *nicht aktualisierbar* (mehrdeutig, Aggregate) → Basistabelle ändern; kein `ORDER BY`
- *+* Komplexität verbergen, logische Datenunabhängigkeit, Sicherheit (Rechte nur auf Sicht) · *−* Wildwuchs
- *CTE:* nur für die folgende Abfrage gültig; lesbarer als verschachtelte Subqueries, ermöglicht Rekursion
- Berechnete Attribute in Sicht/CTE/abgeleiteter Tabelle brauchen eindeutigen Namen (`AS`)
