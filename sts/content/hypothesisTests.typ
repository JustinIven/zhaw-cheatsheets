#import "@preview/cetz:0.4.2"

= Hypothesentests
Prüfen einer Behauptung anhand einer Stichprobe: Sind die Abweichungen von der Behauptung noch zufällig ("im Rahmen")?

== Begriffe
- *Nullhypothese $H_0$:* die Behauptung, z.~B. $mu = mu_0$. Wird bevorzugt: gilt als wahr, bis Gegenteil gezeigt ("im Zweifel für den Angeklagten").
- *Alternativhypothese $H_A$:* gilt, falls $H_0$ abgelehnt. Weniger spezifisch. \
  $mu != mu_0$ (2-seitig), $mu > mu_0$ bzw. $mu < mu_0$ (1-seitig, nur relevante Richtung)
- *Testvariable:* $T = g(X_1, ..., X_n)$, standardisiert *unter Annahme $H_0$*
- *Signifikanzzahl $alpha$:* üblich 5~% oder 1~%
- *Kritische Grenzen* $c_u, c_o$: $P(c_u <= T <= c_o) = 1 - alpha$. 2-seitig: $alpha/2$ je links/rechts; 1-seitig: $alpha$ nur auf einer Seite ($H_A: mu > mu_0$ rechts, $mu < mu_0$ links)
- *Testwert* $hat(t)$: Stichprobenwerte in $T$ einsetzen
- *Entscheid:* $c_u <= hat(t) <= c_o$ (Annahmebereich) $=> H_0$ plausibel (nicht bewiesen!); sonst (kritischer Bereich) $=> H_0$ abgelehnt
- $t$-Test: $t$-verteilte Testvariable; Gauss-Test: normalverteilte

#block(breakable: false)[
  *Vorgehen Parametertest:*
  + $H_0$ aufstellen (welcher Parameter, welcher Wert, oder Vergleich zweier Parameter?)
  + $H_A$ aufstellen (1- oder 2-seitig?)
  + Zeile in Übersichtstabelle wählen
  + Kritische Grenze(n) $c_u, c_o$ aus Verteilung, $alpha$ und Seite(n). Quantile: 2-seitig $p = 1 - alpha/2$, 1-seitig $p = 1 - alpha$
  + Testwert berechnen
  + Testentscheid: Annahme- oder kritischer Bereich?
]

#table(
  columns: 4,
  align: center,
  [$alpha$], [10~%], [5~%], [1~%],
  [$u$ 2-seitig], [$plus.minus 1.645$], [$plus.minus 1.960$], [$plus.minus 2.576$],
  [$u$ 1-seitig], [1.282], [1.645], [2.326],
)

Falls $sigma^2$ unbekannt und $n$ (bzw. $n_1$ und $n_2$) $> 30$: Fall mit bekannter Varianz verwenden, $s$ als Schätzwert für $sigma$.

*Abhängige Stichproben:* gleicher Umfang und jedem Wert der einen entspricht genau ein Wert der anderen (und umgekehrt), z.~B. dieselben Bauteile auf zwei Messgeräten. Getestet werden die Differenzen $z_i = x_i - y_i$.

== Stichprobengrösse
+ Relevante Abweichung $delta$ von $H_0$ festlegen (nicht mathematisch!)
+ $s$ schätzen (ähnliche Erhebungen oder Vorlaufstichprobe)
+ $n$ so wählen, dass $delta$ sicher im kritischen Bereich: $delta > c_o dot s / sqrt(n)$; $c_o$ hängt bei $t$ von $n$ ab $=>$ Werte probieren

== Fehler 1. und 2. Art
#table(
  columns: 3,
  align: center,
  [Realität], [$H_0$ angenommen], [$H_0$ abgelehnt],
  [$H_0$ wahr], [✓], [Fehler 1. Art ($alpha$)],
  [$H_0$ falsch], [Fehler 2. Art ($beta$)], [✓],
)
- *1. Art:* Alarm ohne Feuer (Produzentenrisiko). $P = alpha$
- *2. Art:* Feuer ohne Alarm (Konsumentenrisiko). $beta$ hängt vom wahren (unbekannten) Parameter ab: je näher an $H_0$, desto grösser $beta$
- Bei gleichem $n$: $alpha$ kleiner $=>$ $beta$ grösser und umgekehrt

#let _phi(x) = calc.exp(-0.5 * x * x) / calc.sqrt(2 * calc.pi)
#let _pts(f, a, b, n: 40) = range(n + 1).map(i => {
  let x = a + (b - a) * i / n
  (x, f(x))
})
#align(center, cetz.canvas(length: 0.6cm, {
  import cetz.draw: *
  let k = 3.5
  let c = 1.645
  let d = 2.5
  let mk = (end: "stealth", fill: black, scale: 0.4)
  line((-3.4, 0), (6, 0), mark: mk, stroke: 0.5pt)
  line(
    ..(_pts(x => k * _phi(x - d), d - 3.3, c)),
    (c, 0),
    (d - 3.3, 0),
    close: true,
    fill: blue.lighten(70%),
    stroke: none,
  )
  line(..(_pts(x => k * _phi(x), c, 3.3)), (3.3, 0), (c, 0), close: true, fill: red.lighten(60%), stroke: none)
  line(..(_pts(x => k * _phi(x), -3.3, 3.3, n: 60)), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  line(..(_pts(x => k * _phi(x - d), d - 3.3, d + 3.3, n: 60)), stroke: 0.8pt)
  line((c, 0), (c, k * _phi(c - d)), stroke: 0.5pt)
  content((-1.3, 1.3), text(6pt)[$H_0$])
  content((d + 1.4, 1.3), text(6pt)[wahr])
  content((1.0, 0.25), text(6pt)[$beta$])
  content((2.05, 0.12), text(6pt)[$alpha$])
  content((c, 0), text(6pt)[$c_o$], anchor: "north", padding: 0.08)
}))

== Bemerkungen
- *$p$-Wert:* Wahrscheinlichkeit, unter $H_0$ einen mindestens so extremen Testwert zu erhalten. $p >= alpha => H_0$ angenommen, $p < alpha => H_A$. 1-seitig z.~B. $p = 1 - Phi(hat(u))$; 2-seitig $p = P(|U| >= |hat(u)|) = 2(1 - Phi(|hat(u)|))$. Gibt an, zu welchem Niveau $H_0$ gerade noch verworfen würde. Missbrauch: $alpha$ erst nachträglich festlegen.
- *Signifikant = nicht zufallsbedingt*, nicht "bedeutsam": bei grossem $n$ ist schon ein kleiner Unterschied signifikant
- Test erklärt Unterschiede nicht, interpretiert nicht, kontrolliert Studiendesign nicht
- Setzt *Zufallsstichprobe* voraus (keine "praktische" Stichprobe)
- *Test vs. Vertrauensintervall:* Test geht vom behaupteten Parameterwert aus (Annahmebereich um $mu_0$), VI vom Schätzwert
