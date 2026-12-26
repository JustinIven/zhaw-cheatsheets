= Datenbankprogrammierung

- SQL ist deklarativ → prozedurale Erweiterungen (PL/pgSQL, T-SQL, PL/SQL; untereinander *nicht kompatibel*) oder embedded SQL (in Java/Python)
- *Stored Procedure/Function:* SQL-Anweisungen unter einem Namen im Systemkatalog, vom DBMS als Einheit ausgeführt; *Funktion* gibt Resultat zurück → in Ausdrücken nutzbar. `CREATE | ALTER | DROP {FUNCTION | PROCEDURE | TRIGGER}`
- *+* weniger Netzwerkverkehr, gekapselte business rules, Sicherheit (nur Ausführungsrecht), Parametrisierung · *−* nicht portabel, Verwaltungsaufwand, Fehlerbehandlung

```sql
CREATE OR REPLACE FUNCTION namen(p_ort VARCHAR)
RETURNS void AS $$
DECLARE                    -- optional
  n INTEGER := 0;          -- Default NULL
  id users.id%TYPE;        -- Typ eines Attributs
  z users%ROWTYPE;         -- ganze Zeile
  rec RECORD;              -- untypisierte Zeile
  c CURSOR FOR SELECT Name FROM Besucher
    WHERE Ort = p_ort;
BEGIN
  OPEN c;                  -- jetzt Datenzugriff
  LOOP
    FETCH c INTO rec;      -- zeilenweise
    EXIT WHEN NOT FOUND;
    n := n + 1;
    RAISE NOTICE 'Name: %', rec.Name;
  END LOOP;
  CLOSE c;
-- EXCEPTION ...           -- optional
END; $$ LANGUAGE plpgsql;
SELECT namen('ZH');
```
- Weiter: `IF ... ELSIF ... END IF`, `CASE WHEN`, `WHILE`/`FOR ... LOOP`

== Trigger
- Vom DBMS *implizit* ausgeführt bei `INSERT`/`UPDATE`/`DELETE` auf *einer* Tabelle; ECA: Event – Condition – Action; kaskadierend möglich
- `BEFORE` / `AFTER` / `INSTEAD OF` der DML-Operation; `NEW` = eingefügte/neue, `OLD` = gelöschte/alte Werte
```sql
CREATE FUNCTION log_str() RETURNS TRIGGER AS $$
BEGIN
  IF NEW.Strasse <> OLD.Strasse THEN
    INSERT INTO Log VALUES (OLD.Name,
      OLD.Strasse, NEW.Strasse, now());
  END IF;
  RETURN NEW;
END; $$ LANGUAGE plpgsql;
CREATE TRIGGER t_str BEFORE UPDATE ON Besucher
  FOR EACH ROW EXECUTE PROCEDURE log_str();
```
- `INSTEAD OF`: unerlaubte DML verhindern, nicht änderbare Sichten änderbar machen. `AFTER`: Folgeoperationen, Berechnungen, Historisierung
- *Procedure vs. Trigger:* explizit vs. implizit; Transaktionskontrolle ja vs. nein; Trigger: Reihenfolge nicht determiniert, schwer testbar
