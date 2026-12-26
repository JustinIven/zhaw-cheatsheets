= Datenorganisation, Indexe

- *Zugriffslücke:* RAM ($approx 60$ ns) vs. Disk ($approx 10$ ms) $approx 10^5$ (SSD $approx 10^3$) → Diskzugriffe minimieren; Transfer *seitenweise* (PG: 8 KB)
- *Vorgehen:* korrekte Query → `EXPLAIN` → indexieren → Partitionierung, Hardware, Optimizer hints
- *Heap:* unsortiert; Einfügen schnell, Suche = Tablescan · *Hash:* Bereich via Hashfunktion; exact-match schnell, *keine* Bereichsanfragen/Sortierung · *ISAM:* Daten sortiert + Indexdatei; Lesen schnell, Einfügen aufwändig · *B\*-Baum:* Index über Index, Mehrweg, balanciert, Knoten nur Verweise; ideal für Lesen · *Sekundärindex:* auf weiteres Merkmal, DML teurer
- *Index:* redundante Struktur zur Beschleunigung von Abfragen. *Geclustert:* Daten physisch danach sortiert → max. 1 (= *Primärindex*, PK); *Sekundärindexe* ungeclustert
- *Dicht* (Eintrag je Tupel) / *dünn* (nur geclustert); *abdeckend* (weitere Attr. → kein Tabellenzugriff); *partiell* (Teil der Tupel)
- PG indexiert automatisch PK (geclustert) und `UNIQUE`, *sonst nie*
```sql
EXPLAIN SELECT * FROM p WHERE fn='D' AND ln='W';
CREATE INDEX ix_p ON p(fn, ln); -- Seq → Index Scan
```
- *Update–Query-Tradeoff:* Indexe bei DML nachführen; `INSERT` profitiert nie, `UPDATE`/`DELETE` evtl. (`WHERE`)
- *Lohnt sich*, wenn Anteil $n/r < 1 / ((l+1) dot r/s)$ (Baumtiefe $l$, $r/s$ Tupel/Seite); $l=3$, $r/s = 6$: $< 1/24 approx 4%$
- *Indexieren:* oft abgefragte Attr., FKs, Join-Attr. (mehrere → zusammengesetzt); *nicht* bei niedriger Kardinalität (Flags). Überindexierung kostet Zeit/Platz, täuscht Optimizer
