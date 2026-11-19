= SQL Aggregation

== Aggregatfunktionen
`COUNT`, `MAX`, `MIN`, `SUM`, `AVG` (`SUM`/`AVG` nur auf numerischer Domain)
- Ohne `GROUP BY`: Resultat = Tabelle mit *einem Tupel, einem Attribut* (weiterverarbeitbar)
- *NULL:* Aggregate ignorieren NULL; `COUNT(a)` zählt nur Tupel mit `a` $!=$ NULL, `COUNT(*)` zählt alle Tupel; `COUNT(DISTINCT a)` = Anzahl verschiedener Werte
- `AVG` $!=$ `SUM / COUNT(*)` bei NULL-Werten; `SUM` über leere Menge = NULL (nicht 0)
- Ergebnis mit `AS` benennen (sonst DBMS-spezifischer Name)
```sql
SELECT COUNT(name) AS anzahlNamen FROM Zubehoerteile;
SELECT COUNT(DISTINCT name) FROM Zubehoerteile;
```

== GROUP BY, HAVING
- `GROUP BY a`: ein Tupel pro Gruppe; alle NULL-Werte bilden *eine* Gruppe
- `SELECT` darf nur Gruppierungsattribute und Aggregate enthalten
```sql
SELECT kdNr, SUM(menge * preis) AS Umsatz
FROM Bestellposition JOIN Kaufhistorie ON bestNr = bNr
GROUP BY kdNr
HAVING SUM(menge * preis) > 500;
```
- *Reihenfolge:* `FROM` $->$ `WHERE` $->$ `GROUP BY` $->$ `HAVING` $->$ `SELECT` $->$ `ORDER BY`
- `WHERE` filtert *Tupel* vor der Gruppierung, `HAVING` schliesst *Gruppen* danach aus
- Alias aus `SELECT` (z.~B. `Umsatz`) ist in `HAVING` noch nicht verfügbar → Ausdruck wiederholen
- Aggregat über Aggregat: Gruppierung als abgeleitete Tabelle (PostgreSQL: Alias nötig); äussere Query ohne Gruppierung
```sql
SELECT MAX(Umsatz) AS GroessterUmsatz
FROM (SELECT kdNr, SUM(menge * preis) AS Umsatz
      FROM Bestellposition JOIN Kaufhistorie ON bestNr = bNr
      GROUP BY kdNr) AS x;
```
```sql
-- Abteilungen mit >= 3 Angestellten mit salary > 35000
SELECT dno, COUNT(*) FROM Employee JOIN WorksFor ON ssn = wssn
WHERE salary > 35000 GROUP BY dno HAVING COUNT(*) > 2;
```

== CASE
Fallunterscheidung (Wert pro Tupel bzw. Gruppe)
```sql
CASE WHEN Bedingung1 THEN Wert1
     {WHEN Bedingung2 THEN Wert2}
     [ELSE Wert3] END
SELECT bname, bvorname,
  CASE WHEN SUM(frequenz) > 10 THEN 'viel' ELSE 'wenig' END
FROM gast GROUP BY bname, bvorname;
```
