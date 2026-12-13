# YM-T182 — Übernahme der 20 Aurora-Missionsergebnisse (YM, 2026-12-03) in den Korpus (2026-12-10)

Quelle: /var/lib/aurora/missions/<id>.result.json (www-data, 0750). Die Briefings stammen vom PI vom 2026-12-03. Die Läufe nutzten vor allem openai/gpt-oss-20b sowie gpt-6-luna als Kritiker. Alle 20 enden in COMPLETED/BOUNDED_ANSWER; keines liefert proved_statements. Evidenzlabels: 13 UNVERIFIED, 7 PARTLY_VERIFIED.
Status aller übernommenen Aussagen: EXTERN, solange hier nichts anderes steht. „SUPPORTED/REFUTED“ von Aurora beruht auf Host-Programmchecks und ist kein Beweis.

## A. Echter Mehrwert — übernommen als präzisierte Ziele/Kontrollen
- **A1 (2ae55f2c, gpt-6-luna-Revision)** „Erste fehlende Ungleichung = gleichmäßige, volumenunabhängige Zerfallsschranke für die Block-*Disagreement*-Konnektivität entlang der Kontinuumstrajektorie“. Dazu die Replik-XOR-Schranke |Cov(F_A,F_B)| ≤ 2‖F_A‖‖F_B‖·P(A↔B) (Disagreement-Percolation, van den Berg–Maes; EXTERN).
  → Das ist exakt die korrigierte Fassung von T181 Lemma 142(ii), am 03.12. bereits vorhanden. Übernommen als **Ziel K1-DP**: P(A↔B) ≤ Ce^{−m·dist} gleichmäßig in a, L für die Disagreement-Kopplung zweier bedingter Blockmaße bei ℓ★. Status OFFEN.
- **A2 (3f8d524a)** Gewichtete Dobrushin-Bedingung auf dem renormierten Wechselwirkungs-Hypergraphen:
  sup_i Σ_{X∋i}(|X|−1)e^{s·diam X}·osc(Φ_X) < 1 auf einer festen physikalischen Skala.
  → Präzise Fassung von Owner-Punkt 5 (07.12.) und Frage 4. Übernommen als **Ziel K1-DS**, OFFEN. Aurora meldet „hinreichend fürs Endtheorem: SUPPORTED“; das ist nur ein Programmcheck, also Implikation EXTERN (Dobrushin–Shlosman-Typ).
- **A3 (8fceef81)** c_BCYL ≥ 1−(1−e^{−2J_a})^{2k} mit J_a ≈ 6β(b/a)³: die naive Minorisierung verschwindet für a→0. Das ist eine Negativkontrolle für Doeblin-aus-Oszillation auf Gitterskala und deckt sich mit T181 Lemma 142(i).
  Korrektur: Aurora schließt daraus „lim c_BCYL = 0“. Das folgt nicht, eine degenerierende *untere* Schranke sagt nichts über c selbst. Übernommen nur als „Schranke degeneriert“.
- **A4 (8fceef81)** Zieleinheit Var F ≤ C*·Σ_j E[c_j(ξ) Var(F|ext_j)] gleichmäßig in a, L (Block-Faktorisierung mit zufälligen Gewichten). Das ist eine Block-Variante von K1, OFFEN; als alternative Zielform zu K1-DS vermerkt.

## B. Bereits im Korpus (keine neue Information)
- 2ae55f2c: Ward K(0)=0, kein lokaler Cartan-Massenterm = T038.
- e46dc2c7: Σ_j‖[X,e_j]‖² = C_A‖X‖², ein Standardidentität (Basis von Lemma 119).
- 1973c486, 73aca60a, ae0f884b, 78f92a1a, c7e2dcfb, d73152f6, e8924254, 6d887378, 7a836ec7, 2c1bb100, e9aaf559, ce551b37, ea46cbec, 38625c38, 69e5eca8, c22c502f: Sie wiederholen die Briefing-Prämissen (F1–F5, T031–T042, Kettenmodell) als „Claims“ und schließen mit OPEN/UNRESOLVED.

## C. Fehlerhafte Aurora-Urteile (nicht übernehmen)
- e8924254 meldet die abelsche Phonon-Dispersion ω(q) = 2g√(2κ)|sin(q/2)| als „REFUTED (computed 0)“. Die Formel ist **richtig**: harmonische Kette mit Masse 1/g² und Federkonstante 2κ, nachgerechnet 2026-12-10 mit (g,κ,q) = (0.7,1.3,0.9), beide Seiten 0.98191. Das ist ein Checker-Artefakt.
- 69e5eca8, 6d887378, 73aca60a: „REFUTED, computed instead: 0/4“. Sinnfreie Programmchecks, also kein Widerlegungsbeleg.
- 49a6449e (Literaturcheck): Aurora hält „Kozitsky–Pasurek, Menz, Caputo–Parisi nicht nachweisbar“. Mindestens Caputo–Parisi (Block-Faktorisierung der relativen Entropie via Spatial Mixing, CMP 2021) existiert; aus dem Gedächtnis, nicht nachgelesen. Das Urteil ist ein Suchversagen, nicht ein Nichtexistenz-Beleg.

## D. Konsequenz für das Programm
Die Routen K1-DP (A1) und K1-DS (A2) sind die zwei präzisen Fassungen von „kein Kanal entgeht der Kontraktion“ (Owner 07.12.). Beide verlangen dieselbe Eingabe: die Kontrolle der effektiven Blockwirkung bei ℓ★ (K2-Crossover).
Satz 141 (T180) liefert die Kontraktion einer Kommutator-Mittelung, *falls* die bedingte Blockverteilung einen Haar-/Heat-Kernel-Anteil hat. Die Verbindung Satz 141 → Disagreement-Wahrscheinlichkeit P(A↔B) ist der nächste konkrete Schritt, OFFEN.

## E. Nachtrag 2026-12-10: 6 weitere YM-Missionen (Suche nach „YM-|H_G|Wilson“; insgesamt 26, c22c502f stand schon in B)
- 1eb55e17 YM-INFOCON-01: Maxwell δ(k)=1−e^{−2l|k|}; (A) scheitert, (B) gilt für Maxwell — UNVERIFIED, deckt sich mit T044 §2.
- 07110f76 / f97c693f YM-OBSQ-01: Projektorungleichung mit gemeinsamem δ; UNRESOLVED. f97c693f markiert das Endtheorem als „SUPPORTED“ — Programmcheck, AUSGESCHLOSSEN (kein Beweis).
- 402f719b YM-MULTI-D: fehlende Ungleichung inf spec(A_hor)/J_a ≥ c a² (gpt-6-luna); Maxwell-Verhältnis O(a²/L²) — deckt sich mit T043 §3.
- af957c46 YM-MULTI-A: SU(2)-Charakterkoeffizienten wachsen wie √β bei j ≍ √β ⇒ naive Sektorunterdrückung blockiert — neue, EXTERN geführte Obstruktion; übernommen in YM-FINAL-PROOF-01 §4.4.
