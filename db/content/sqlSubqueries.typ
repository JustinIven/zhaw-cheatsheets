= SQL Subqueries

== IN
- `x IN (Werteliste)` oder `x IN (Subquery)`; Tupelform (SQL92, nicht in jedem System): `(a, b) IN (SELECT c, d ...)`
- `= ANY` $equiv$ `IN`
```sql
SELECT Name, Strasse, Wirtsname FROM Restaurant
WHERE Name IN (SELECT Rname FROM Sortiment
    WHERE Bsorte = 'Sorte1' AND AnLager > 0);
```
- *`NOT IN` Vorsicht:* liefert auch Tupel, für die die Subquery *leer* ist (z.~B. Angestellte ganz ohne Angehörige statt nur "keine Angehörigen gleichen Geschlechts"); mit NULL in der Subquery nie true $->$ `NOT EXISTS` bevorzugen

== ALL, ANY / SOME
- `x θ ALL (Subquery)`: Vergleich gilt für *alle* Werte; `x θ ANY (Subquery)`: für *mindestens einen* Wert; `SOME` = `ANY`; $theta in {=, <>, <, <=, >, >=}$
```sql
SELECT * FROM Gast WHERE Frequenz > ALL
  (SELECT Frequenz FROM Gast WHERE Rname = 'Ochsen');
-- scheinbar äquivalent:
SELECT * FROM Gast g1 WHERE NOT EXISTS
  (SELECT 1 FROM Gast g2
   WHERE Rname = 'Ochsen' AND g2.Frequenz >= g1.Frequenz);
```
- *Nicht äquivalent bei NULL:* ist eine Frequenz von Ochsen NULL, liefert `ALL` *nichts*; `NOT EXISTS` liefert zusätzlich Gäste mit Frequenz NULL

== Muster mit EXISTS / Bereichsvariablen
- *Bestes pro Gruppe* (kleinere Note = besser): kein anderes Tupel desselben Besuchers mit besserer Note
```sql
SELECT Name, Vorname, Gebtag, Bsorte, Literprowoche
FROM Besucher b, Lieblingsbier l
WHERE b.Name = l.Bname AND b.Vorname = l.BVorname
  AND NOT EXISTS (SELECT 1 FROM Lieblingsbier l2
    WHERE l.Bname = l2.Bname AND l.BVorname = l2.BVorname
      AND l2.Bewertung < l.Bewertung)
```
- Bei Gleichstand mehrere Zeilen pro Besucher möglich
- *Mehrere Bedingungen an verschiedene Tupel* ("hat Sorte 1 *und* Sorte 2"): zwei `EXISTS` (jede Bereichsvariable hat eigenen Scope) $equiv$ Kreuzprodukt mit mehreren Aliasen ohne `EXISTS`
```sql
SELECT r.Name, r.Strasse, r.Suppenpreis
FROM Restaurant r, Sortiment x, Sortiment y
WHERE x.Rname = r.Name AND x.Bsorte = 'Sorte1'
  AND y.Rname = r.Name AND y.Bsorte = 'Sorte2'
```
- Resultat ist wieder Relation (kein `DISTINCT` nötig), wenn die Schlüssel der beteiligten Tabellen im Resultat eindeutig bleiben (hier: durch Gleichheit und Konstanten ist $(r."Name", x."Bsorte", y."Bsorte")$ eindeutig)

== Tabellenausdrücke
Benannte Abfragen, die wie Basistabellen benutzt werden, Daten aber nur zur Laufzeit erzeugen (nicht persistent). Alle Attribute (auch berechnete) brauchen einen *eindeutigen Namen* (ggf. Alias).
- *Abgeleitete Tabellen* (Subquery in Klammern, nur während der umgebenden Abfrage verfügbar): Alias in der Regel nötig
- *Sichten* («views») und *CTE* (`WITH name AS (query) SELECT ...`)

```sql
-- Subquery in SELECT (nicht korreliert, 1 Wert)
SELECT r.Name, r.Suppenpreis,
  (SELECT AVG(Suppenpreis) FROM Restaurant) AS Durchschnitt
FROM Restaurant r;
-- Subquery in FROM
SELECT x.Name, x.Suppenpreis, y.Durchschnittspreis
FROM Restaurant x JOIN
  (SELECT Strasse, AVG(Suppenpreis) AS Durchschnittspreis
   FROM Restaurant GROUP BY Strasse) AS y
ON x.Strasse = y.Strasse;
```

== Sichten (Views)
- *Gespeicherte Abfrage* (nur Abfrage, nicht Resultat); überall verwendbar, wo ein Tabellenname steht → auch «Sichten auf Sichten»
- Im Allgemeinen *nicht aktualisierbar* (keine DML)
- DDL: `CREATE VIEW Name AS Abfrage;` · `DROP VIEW Name;` · `ALTER VIEW Name ...;` (einfacher: neu erstellen)
```sql
CREATE VIEW Ochsengast AS
SELECT x.Name, x.Vorname, x.Strasse, x.Gebtag, y.Frequenz
FROM Besucher x, Gast y
WHERE x.Name = y.Bname AND x.Vorname = y.Bvorname
  AND y.Rname = 'Ochsen';
SELECT * FROM Ochsengast WHERE Vorname = 'Hans';
CREATE VIEW MNamen AS
SELECT Name FROM Ochsengast WHERE Name LIKE 'M%';
```
