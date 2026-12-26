= Transaktionen

*ACID:* #strong[A]tomarität (Unit of Work: ganz `COMMIT` oder ganz `ROLLBACK`) · #strong[C]onsistency (konsistenter Endzustand) · #strong[I]solation (nebenläufige T. beeinflussen sich nicht) · #strong[D]urability (Recovery)
- Entwickler setzt nur Grenzen: `BEGIN`, `COMMIT` (permanent), `ROLLBACK` (alles annulliert)
- *Offen:* Before-Images gespeichert, Sätze gesperrt, für andere unsichtbar · *COMMIT:* Before-/After-Images im Log, kein Rollback mehr, Sperren frei · *ROLLBACK:* Before-Images eingesetzt, Sperren frei
- *DDL:* PG/SQL Server in laufender T.; Oracle eigene T. (committet laufende!) · *Constraints:* sofort geprüft oder _deferred_ (am T.-Ende; PG nicht für `NOT NULL`/`CHECK`)

== Anomalien, Isolationsebenen
#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: 2pt,
  align: left,
  [Lost Update], [$r_1(x) r_2(x) w_1(x) w_2(x)$: $w_1$ überschrieben; fast nie tolerierbar],
  [Dirty Read], [liest uncommittete Änderung (evtl. zurückgerollt)],
  [Non-Repeatable], [2. Lesen liefert anderen Wert (committetes `UPDATE`/`DELETE`)],
  [Phantom], [2. Lesen liefert neue Tupel (committetes `INSERT`), z.~B. `COUNT(*)`],
)
`SET TRANSACTION ISOLATION LEVEL ...` (✓ verhindert, – möglich)
#table(
  columns: 5,
  stroke: none,
  inset: 2pt,
  align: left,
  [], [Dirty], [Non-Rep.], [Phantom], [Lost Upd.],
  [RU], [– (PG ✓)], [–], [–], [– (PG ✓)],
  [RC], [✓], [–], [–], [✓],
  [RR], [✓], [✓], [– (PG ✓)], [✓],
  [SER], [✓], [✓], [✓], [✓],
)
- `READ UNCOMMITTED`, `READ COMMITTED` (Praxis; PG: RU = RC), `REPEATABLE READ`, `SERIALIZABLE`

== Schedules
- *Schedule:* Folge von $r_n (x)$, $w_n (x)$, $c_n$ (commit), $a_n$ (abort) mehrerer T.; *History* = vollständig inkl. Terminierung
- *Seriell:* T. nacheinander ($n!$ Möglichkeiten), konsistenzerhaltend aber langsam; *serialisierbar:* gleicher Effekt wie ein serieller
- *Konflikt:* versch. T., gleiches Objekt, mind. ein Write: $w_1 r_2$, $r_1 w_2$, $w_1 w_2$ → Kante $T_1 -> T_2$ im Abhängigkeitsgraph. *Konfliktserialisierbar* $<=>$ Graph *zyklenfrei* ($O(n^2)$)
- *Scheduler:* erzeugt serialisierbaren Ablauf, pro Schritt execute / delay / reject (→ aborted); _aggressiv_ (Konflikte zulassen, spät auflösen; MVCC: PG, Oracle) vs. _konservativ_ (Sperren, Verzögerung; SQL Server)

== Sperren
- *Lesesperre* `rl` (shared): weitere `rl` erlaubt, kein `wl` · *Schreibsperre* `wl` (exclusive): nur wenn keine Sperre auf $x$
- $w(x)$ nur nach `wl`, $r(x)$ nach `rl` oder `wl`; nach Unlock `u(x)` kein erneutes Sperren von $x$; bei Commit/Rollback alle Sperren frei
#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: 2pt,
  align: left,
  [Blocking], [Warten auf Freigabe; unvermeidbar → kurze T., gute Indexe, keine Benutzereingaben in T., Lock-Timeouts],
  [Livelock], [T. kommt nie dran (Verhungern) → faire Auswahl],
  [Deadlock], [$w l_1(x) w l_2(y) w l_1(y) w l_2(x)$: Zyklus im Wartegraph → Opfer zurücksetzen; vermeiden: Objekte stets gleiche Reihenfolge, teure zuletzt],
  [Phantom], [Tupelsperren reichen nicht → Zugriffsweg (Index-Bereich) sperren, Snapshot oder `LOCK TABLE`],
)

== Recovery
- Scheduler sichert *I, C*; Recovery-Manager *A, D*. Fehlerarten:
#table(
  columns: (auto, 1fr),
  stroke: none,
  inset: 2pt,
  align: left,
  [Transakt.], [lokal (Div. durch 0, Deadlock) → UNDO der T.],
  [System], [RAM weg → 1. REDO committeter, 2. UNDO offener T.],
  [Media], [Platte weg → DB-Archiv + Log-Archiv, REDO/UNDO],
)
- *Log:* $(T_1, "begin")$, $(T_1, A, "alt", "neu")$ (Before-/After-Image), $(T_1, "commit"|"abort")$
- *WAL:* Log-Einträge stabil schreiben 1. vor Commit (REDO), 2. vor Auslagern einer geänderten Seite (UNDO)
- *Checkpoint:* dirty pages + Log-Puffer schreiben, loggen → nur Änderungen danach wiederholen
