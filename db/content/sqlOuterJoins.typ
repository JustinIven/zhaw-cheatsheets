= SQL Outer Joins

Inner Join (`NATURAL JOIN`, `JOIN ... ON`): Tupel von $r$ ohne Partner in $s$ "fallen heraus". Outer Join behält *nonmatching*-Tupel, ergänzt mit NULL. Ohne `NATURAL`: mit `ON`-Bedingung.

#table(
  columns: 3,
  stroke: none,
  inset: 3pt,
  align: left,
  [`CROSS JOIN`], [$times$], [`FROM a, b` $equiv$ `a CROSS JOIN b`],
  [`[NATURAL] LEFT OUTER JOIN`], [$r bowtie.l s$], [Join + restliche Tupel aus $r$],
  [`[NATURAL] RIGHT OUTER JOIN`], [$r bowtie.r s$], [Join + restliche Tupel aus $s$],
  [`[NATURAL] FULL OUTER JOIN`], [$r bowtie.l.r s$], [Join + restliche Tupel aus $r$ und $s$],
)
```sql
SELECT * FROM Gast NATURAL LEFT OUTER JOIN Lieblingsbier;
```
- *"Nicht-vorhandene" Information suchen* (nicht `= NULL`!):
```sql
SELECT Bname, Bvorname
FROM Gast NATURAL LEFT OUTER JOIN Lieblingsbier
WHERE Bsorte IS NULL;
```
- Vorsicht: nicht immer effizient, uneinheitliche Syntax je System, NULLs nur der Darstellung wegen
