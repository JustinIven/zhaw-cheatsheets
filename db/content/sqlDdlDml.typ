= SQL DDL, DML

- Tabellen = *relationale Bags* (Duplikate möglich), Tupel *ungeordnet*; ER → jeder Entitäts- und Beziehungstyp eine Tabelle
- *DDL* (Struktur): `CREATE`, `ALTER`, `DROP` · *DML* (Inhalt): `INSERT`, `UPDATE`, `DELETE`

== Integrität
- *Konsistent:* Daten erfüllen alle Integritätsbedingungen; *$!=$ korrekt* (`33.04.1978` via Datentyp erkennbar, falsches `28.04.1978` nicht)
- *Bereichsintegrität:* Datentyp/Domain, `NOT NULL` · *Entitätsintegrität:* PK eindeutig, nie NULL · *Referentielle Integrität:* FK ist NULL oder referenziert *genau ein* existierendes Tupel
- Constraints (`CHECK`, ...) erfüllt bei *true oder unknown*; nur Bedingungen innerhalb eines Tupels → Regeln über mehrere Tabellen (business rules) mit Triggern

== CREATE
```sql
CREATE SCHEMA shop AUTHORIZATION jim; -- Besitzer
DROP SCHEMA shop CASCADE; -- ohne CASCADE: nur leer
CREATE DOMAIN ssn_t AS CHAR(9); -- DB-weiter Typ
CREATE TABLE Person (
  pNr ssn_t,
  name VARCHAR(20) NOT NULL, -- PG: nicht benennbar
  vorname VARCHAR(20) DEFAULT 'Jim',
  jahre INT CHECK (jahre > 20), -- Attr.-Constraint
  ek NUMERIC(8,2), vk NUMERIC(8,2), modell INT,
  CONSTRAINT ck_preis CHECK (ek >= 0 AND vk >= ek),
  CONSTRAINT pk_p PRIMARY KEY (pNr), -- max. 1
  CONSTRAINT uq_p UNIQUE (name, vorname), -- n-mal
  CONSTRAINT fk_m FOREIGN KEY (modell)
    REFERENCES Smartphone -- ohne Attr.-Liste: PK
    ON UPDATE CASCADE ON DELETE NO ACTION);
CREATE TABLE P2 (LIKE Person); -- Struktur, leer
CREATE TABLE P3 AS (SELECT * FROM Person
  WHERE name LIKE 'M%'); -- Struktur + Daten
```
- Typen: `CHAR(n)` (fix), `VARCHAR(n)`, `INT`, `REAL`, `NUMERIC(p,s)`
- Nur *benannte* Constraints (einfach) änderbar/löschbar; Constraint über mehrere Attribute → Table-Constraint
- `LIKE`/`AS`: Tabellen entkoppelt, Constraints/Schlüssel *nicht* übernommen
- *FK-Trigger* (ausgelöst durch Änderung der *referenzierten* Tabelle): `NO ACTION` verbietet, falls FK ins Leere zeigt; `CASCADE` passt FK an (Update) bzw. löscht referenzierende Tupel (Delete); `SET NULL`/`SET DEFAULT`

== ALTER, DROP
```sql
ALTER TABLE T ADD menge INT NOT NULL
  CONSTRAINT pos CHECK (menge > 0);
ALTER TABLE T DROP CONSTRAINT pos;
ALTER TABLE T ALTER menge SET DEFAULT 1;
ALTER TABLE T ALTER name SET NOT NULL; -- nur PG
ALTER TABLE T DROP eanNr CASCADE; -- RESTRICT:
  -- verboten, solange Constraints/Views zeigen
DROP TABLE T CASCADE; -- nötig, falls FKs auf T
```

== DML
```sql
INSERT INTO S VALUES (12, 35000); -- ganzes Tupel
INSERT INTO S (pNr, betrag) VALUES (12, 35000);
INSERT INTO S2 (SELECT * FROM S WHERE ...);
UPDATE S SET betrag = 1.05 * betrag WHERE pNr = 12;
UPDATE S SET betrag = NULL WHERE ...; -- leeren
DELETE FROM S WHERE pNr = 12; -- ohne WHERE: alles!
```
- `UPDATE` ohne `WHERE` betrifft alle Tupel; ändert es PK-Attribute mehrerer Tupel auf denselben Wert (`SET vorname='Jim' WHERE name='Meier'`) → `duplicate key` Fehler
