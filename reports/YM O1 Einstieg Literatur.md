# O-1 trifft den ungelösten Kern des Clay-Problems

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4


> **Korrektur D291 (2026-12-17):** Die hier als HEURISTIK genannte Reduktion von O-1 auf „ein festes endliches effektives Modell bei Kopplung O(1)“ ist an der Primärquelle WIDERLEGT. In der OpenAI-Konstruktion ist Ebene 0 schwach gekoppelt (β̄ ≳ 10⁶), kein Wilson-Modell (Wirkung + Polymeraktivitäten) und hat unbeschränktes Volumen L_p; oberhalb der Einheitsskala gibt es keinen RG-Schritt. Siehe `protocol/RESEARCH-LOG.md`, D291.


Stand 2026-12-17. Synthese aus vier Rechercheberichten in `/root/fruits/research/YM-001/research_notes/YM O1 Einstieg Literatur/` (`balaban_rg.md`, `crossover_bootstrap_cap.md`, `probabilistic_massgap.md`, `rp_blocking_claims.md`). Die Statuslabels BEWIESEN / BEHAUPTET / HEURISTIK / EXTERN und die Konfidenzzahlen stammen unverändert aus den Notizen. Wo zwei Notizen voneinander abweichen, ist das ausdrücklich als **ungeklärt** markiert.

**Kurzantwort.** Bis Ende 2026 gibt es weder Literatur noch eine Technik, die für 4D-SU(N)-Gitter-Yang–Mills mit Wilson-Wirkung auf der physikalischen Trajektorie (β→∞, a→0, feste Box ℓ₀) eine kleine Defekt- oder Clusterbedingung gleichmäßig in a liefert. O-1 („R3entry") bleibt **OFFEN**, und damit bleibt auch **Theorem A nur BEDINGT**: Es ist ausdrücklich nicht bewiesen.

Die rigorosen Werkzeuge zerfallen in zwei Lager, und dazwischen liegt eine Lücke:

- **Schwache Kopplung.** Die Balaban-RG, Dimocks Neufassungen, MRS und die OpenAI-Lean-Konstruktion von 2026 kontrollieren die Theorie gleichmäßig in a. Das gilt aber nur bis zu einer „Einheitsskala", die per Konstruktion dort liegt, wo die laufende Kopplung noch klein ist (Konfidenz **0.93**, dass kein Balaban-Resultat ḡ² = O(1) erreicht).
- **Starke Kopplung.** Alle probabilistischen Clustering- und Massenlücken-Sätze für isotropes 4D-SU(N) gelten nur bei starker Kopplung. Die beste Schranke ist β_W < N²/48 (Shen–Zhu–Zhu) bzw. β_W < N²/24 für das Flächengesetz. Das liegt grob 15- bis 35-mal unter dem Skalierungsfenster (Konfidenz **0.95**).

Gerade auf dem Skalenband dazwischen, wo ḡ² von klein auf O(1) läuft, müsste O-1 eine Aussage machen. Dieses Band ist das klassische Infrarotproblem. Auch die Expertengruppe um Gross, Douglas und Jaffe hält es im Statusbericht vom 30.11.2026 für unberührt.

Die hinreichenden Bedingungen (M1′)(a)–(d) und das D271-Matching zerfallen unterschiedlich:

- **Teilweise zitierbar:** Eichinvarianz, exakte Normierung der Blockkerne und Reflexionspositivität für Push-forward-Maße.
- **Nicht zitierbar:** die KP-Kleinheit mit Haar-verschwindenden Aktivitäten bei ḡ² = O(1) und der a-gleichmäßige Defektabgleich. Diese beiden Bedingungen sind im Kern so schwer wie die Massenlücke selbst.

## Die RG-Kontrolle endet dort, wo die Kopplung groß wird

**Balabans 4D-Programm.** Es umfasst die CMP-Arbeiten 1984–1989, darunter die beiden Arbeiten „Large field renormalization" (CMP 122). Das Programm ist ein Resultat über **Ultraviolett-Stabilität**:

- Auf einem festen Torus laufen Block-Spin-Schritte vom Gitterabstand a bis zu einer Einheitsskala.
- Jede Abschätzung setzt eine kleine laufende Kopplung g_k in jedem Schritt voraus.
- Die Arbeiten selbst wurden in dieser Recherche **nicht im Original gelesen**. Alle Aussagen zu Balabans Satznummern sind daher EXTERN ([Dimock 2011](https://arxiv.org/abs/1108.1335); [Chatterjee 2018](https://arxiv.org/abs/1803.01950)).

**Belege für die Kleinheitsannahme (BEWIESEN in den gelesenen Analoga).** In Dimocks φ⁴₃- und QED₃-Neufassungen der Methode ist sie in jedem Schritt Hypothese:

- In der QED₃-Arbeit heißt es, für größeres e könne man die Analyse durchführen, solange e_k klein ist, man müsse „just … stop the iteration sooner" ([Dimock QED3](https://arxiv.org/abs/2009.01156)).
- Die Kleinfeld-Schnitte p_k = (−log g_k)^p sind nur für g_k ≪ 1 sinnvoll ([Dimock I](https://arxiv.org/abs/1108.1335)).

**MRS.** Magnen–Rivasseau–Sénéor (CMP 155, 1993) konstruieren SU(2)-Schwinger-Funktionen mit festem Infrarot-Cutoff. Sie lehnen es ausdrücklich ab, den Cutoff zu entfernen, weil das „would lead to large values of the coupling constant". Konfidenz, dass MRS bei kleiner Kopplung bleibt: **0.85**. OS-Positivität ist dort nicht bewiesen ([MRS mp_arc 92-38](https://web.ma.utexas.edu/mp_arc/e/92-38.tex)).

**Die OpenAI-Lean-Konstruktion von 2026 (BEHAUPTET).** Sie hat dieselbe Architektur. Die Effektivkopplung auf Stufe 0 ist eine feste, **große** Zahl β̄, und „No RG step is taken above the unit scale". Unendliches Volumen wird nur per Kompaktheit entlang einer Teilfolge erreicht. Ausdrücklich nicht behauptet werden:

- eine Massenlücke („the available spectral bounds in every phase are polynomial"),
- Clustering des gemischten Zustands,
- Eindeutigkeit des Limes.

Quellen: [Armstrong et al., summary.md](https://github.com/scottnarmstrong/yang-mills-informalization/blob/main/summary.md) und [YM-Mass-Gap-Status 2026-11-30](https://ncatlab.org/nlab/files/YM-Mass-Gap-Status_2026-11-30.pdf). Meurice fasst zusammen: Die Einreichung beweise die Konstruktion einer Wightman-QFT als Skalenlimes, „It does not prove that the infinite-volume limit is unique, nor that there is a mass gap" ([Meurice 2612.06189](https://arxiv.org/abs/2612.06189)).

**Jaffe–Witten (ZITAT).** Bereits im Clay-Text heißt es, Balabans Resultate „need to be extended to the study of expectations of gauge-invariant functions of the fields" ([Clay-PDF](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf)). Korrelationen und Observable sind also selbst im UV-Bereich nicht abgedeckt. Für O-1 ist das wichtig, weil der Defekt D₄ eine Observable ist.

**Reduktion von O-1 (HEURISTIK, Konfidenz 0.85).** Die Balaban-Notiz zieht daraus eine saubere Reduktion:

- Falls die 2026-Konstruktion korrekt ist, ist eine ℓ₀-Box-Observable gleich einer Observable eines festen, a-gleichmäßig kontrollierten effektiven Gittermodells. Dieses Modell hat schwache Kopplung β̄ und lebt auf etwa (ℓ₀/Einheit)⁴ Plätzen.
- Der offene Inhalt von O-1 ist dann eine rein nicht-perturbative Endlichvolumen-Aussage bei Kopplung O(1) für dieses Modell.
- Die Gleichmäßigkeit in a würde von der RG geerbt.

Diese Reduktion ist der wertvollste Befund der Recherche. Sie verlegt das Problem aus dem a→0-Limes in eine **endliche**, aber nicht-perturbative Frage. Lösen kann sie es nicht.

**Ungeklärt: der Abschluss von Balabans 4D-Resultat.** Chatterjee schreibt, die UV-Stabilität sei „famously established". Das Abstract von CMP 122-I nennt die Großfeldregionen dagegen als das Hindernis und verschiebt den vollen Beweis auf Teil II. Ob jemals ein einzelner Satz „Z/Z₀ gleichmäßig in a beschränkt auf festem Torus" für 4D formuliert wurde, ist nicht bestätigt (BEHAUPTET/EXTERN). Die Notiz `crossover_bootstrap_cap.md` behandelt Balabans Programm ohne diesen Vorbehalt als „die einzige rigorose β-gleichmäßige Kontrolle". Diese Abweichung ist **ungeklärt**.

## Probabilistische Sätze bleiben bei starker Kopplung stecken

**Shen–Zhu–Zhu (BEWIESEN, CMP 400 (2023)).** Unter der Bakry–Émery-Bedingung K_S = (N+2)/2 − 1 − 8N|β|(d−1) > 0 gelten für SU(N) mit Wirkung Nβ Re Tr Q_p:

- Eindeutigkeit des unendlichen Volumenmaßes,
- Log-Sobolev- und Poincaré-Ungleichung,
- exponentieller Zerfall von Korrelationen.

Quelle: [SZZ 2204.12737](https://arxiv.org/abs/2204.12737). Der Mechanismus ist strukturell auf kleine β beschränkt: Die Ricci-Krümmung von SU(N) ist konstant, die Hesse-Schranke |Hess S| ≤ 8(d−1)N|β| wächst linear in β.

**Weitere Sätze (Status ungleich gelabelt, siehe unten).**

- **CNS-dynamisch:** Flächengesetz bis β < 1/(8(d−1)) ([2509.04688](https://arxiv.org/abs/2509.04688)).
- **Nissim:** U(N) im 't-Hooft-Regime ([2510.22788](https://arxiv.org/abs/2510.22788)).
- **CNS-erweitert:** Schwelle β₀(d) ≤ 10^{−10d} ([2505.16585](https://arxiv.org/abs/2505.16585)).
- **Shen, anisotrop (Nov. 2026):** Zerfallsrate **m = ½ log 2**, wobei die Kopplungen in disjunkten Ebenenpaaren beliebig sein dürfen. Alle übrigen Orientierungen müssen aber N²β_r ≤ b* erfüllen. Der Autor schreibt selbst: „Our method does not seem to apply to the case that all β_p are large" ([Shen 2611.39042](https://arxiv.org/abs/2611.39042)).
- **Piazza–Shen (2D):** Log-Sobolev bei allen β. Die Konstante divergiert aber mit β (C_LS ≥ cβ^{1/3} für SU(4k)), und gleichmäßige Konstanten in β werden „nicht erwartet" ([2610.35286](https://arxiv.org/abs/2610.35286)).
- **Adhikari–Cao:** Zerfall bei schwacher Kopplung, aber nur für endliche Gruppen. Die Schwelle degeneriert für kontinuierliche Gruppen, weil Δ_G → 0 ([2202.10375](https://arxiv.org/abs/2202.10375)).

**Zwei Befunde für O-1.**

Erstens sind alle bewiesenen Zerfallsraten in Gittereinheiten entweder β-unabhängig oder wachsen mit β. Eine physikalische Lücke bei fester Skala verlangt aber m_lat(β) ≈ a(β)·m_phys → 0. Die vorhandenen Sätze zeigen Unordnung auf der Gitterskala, nicht Clustering auf ℓ₀. Sie haben strukturell den falschen Typ (HEURISTIK).

Zweitens benennt Piazza–Shen, was fehlt: Ein Funktionalungleichungsargument bei großem β braucht eine Vergröberung, die die effektive Hesse-Matrix β-unabhängig macht. In d ≥ 3 erzeugt die bedingte Integration aber „nonlocal, larger Wilson loops". Genau an dieser Stelle müsste eine Defekt- oder Clusterbedingung auf fester physikalischer Skala eingreifen. Kein solches Mehrskalen-Log-Sobolev-Resultat existiert für 4D.

**Bedingte Reduktionen (BEWIESEN, Autor).** Chatterjee zeigt: Ist der Zerfall gleichmäßig in allen Randbedingungen, so folgen Zentrumssymmetrie und Flächengesetz ([Chatterjee 2006.16229](https://arxiv.org/abs/2006.16229)). Durhuus–Fröhlich verlangt einen randgleichmäßigen σ-Modell-Gap. Beide setzen genau das voraus, was fehlt. Chatterjee schreibt selbst, es sei „not clear", ob die Massenlücken-Vermutung bei großem β diese starke Version einschließt.

**Misumi (BEHAUPTET, KI-assistiert, nicht begutachtet).** Er beweist Clustering bei schwacher Kopplung auf ℝ²×T² mit 't-Hooft-Fluss ([2612.00849](https://arxiv.org/abs/2612.00849)). Die Geometrie lässt die Box in physikalischen Einheiten schrumpfen, also genau den umgekehrten Limes. Als Technik für das UV-Ende eines Mehrskalenprogramms ist die Arbeit trotzdem relevant.

**Ledger.** Die Notiz trägt zwei Einträge als DO-NOT-RE-ATTACK ein:

- Einskaliges Bakry–Émery-Argument in 4D bei großem β.
- Übertragung der Adhikari–Cao-Resultate von endlichen auf kontinuierliche Gruppen.

### Normierungswiderspruch β_SZZ → β_W: ungeklärt

Die beiden Notizen rechnen die SZZ-Schwelle unterschiedlich in Wilson-Normierung um:

| Notiz | Umrechnung | SU(2), d=4 | SU(3), d=4 | Faktor zum Skalierungsfenster |
|---|---|---|---|---|
| `probabilistic_massgap.md` | β_W = N²·β_SZZ → β_W < N²/48 | 0.083 | **0.1875** | ~15–35 |
| `crossover_bootstrap_cap.md` | β_W = 2N·β_SZZ → β_W < 2N/48 | 0.083 | **0.125** | ~30 (SU(2)), ~50 (SU(3)) |

Für N = 2 stimmen beide überein, weil N² = 2N gilt. Für N ≥ 3 weichen sie ab. Diese Synthese ist kein unabhängiger Abgleich. Eine elementare Rechnung (HEURISTIK) stützt aber N²:

- Die Wilson-Wirkung β_W Σ(1 − (1/N) Re Tr U_p) hat das Gewicht exp((β_W/N) Re Tr).
- Gleichsetzen mit Nβ Re Tr ergibt β_W = N²β.

Der Faktor 2N entsteht vermutlich durch Verwechslung mit der CNS-erweiterten U(N)-Konvention 2β Re Tr. Dort ist β_W = 2Nβ korrekt, wie die probabilistische Notiz selbst vermerkt. Die Crossover-Notiz verlangt selbst eine Gegenprüfung an SZZ Gl. (1.2). Bis dahin bleibt der Widerspruch **ungeklärt**. Die qualitative Aussage, dass die Schwelle mindestens eine Größenordnung unter dem Skalierungsfenster liegt, hängt davon nicht ab.

Auch das Skalierungsfenster selbst (β_W ≈ 2.3–3 für SU(2), 5.7–6.5 für SU(3)) ist in der probabilistischen Notiz als HEURISTIK ohne geholte Quelle markiert.

### Abweichende Statuslabels: ungeklärt

Shen 2611.39042 heißt in `probabilistic_massgap.md` „BEWIESEN (Autor), preprint", in `crossover_bootstrap_cap.md` „BEHAUPTET". Die probabilistische Notiz definiert „BEWIESEN (Autor)" ausdrücklich so: Die Satzaussage wurde in der Primärquelle gelesen, der Beweis wurde nicht geprüft. Nach der Projektmethodik (`/root/.claude/CLAUDE.md`, Abschnitt 1) entspricht das eher EXTERN/BEHAUPTET als einem unabhängig geprüften Satz. Dasselbe gilt für die CNS-, Nissim- und Piazza–Shen-Preprints. Die beiden Notizen sind hier **nicht** konsistent.

## Bootstrap und Computerbeweise erreichen keine feste physikalische Box

**Loop-Gleichungs-Bootstraps (BEHAUPTET).** Gemeint sind die Arbeiten von Anderson–Kruczenski, Kazakov–Zheng und Guo–Li–Yang–Zhu. Sie liefern zweiseitige Schranken an Plaquette und kleine Wilson-Loops bei jedem β:

- Für 4D-SU(2) mit Loops bis Länge 24 liegen sie nach Angabe der Autoren auf etwa **0.1 %** an Monte-Carlo-Werten im physikalisch relevanten Bereich. In 4D konnten nur **drei** Schrankenpaare berechnet werden ([Kazakov–Zheng 2404.16925](https://www.alphaxiv.org/abs/2404.16925)).
- Die Zahlen stammen aus Gleitkomma-SDPs (MOSEK, Präzision 1e-5). Ein zertifizierter dualer Punkt fehlt in allen gelesenen Arbeiten ([Guo et al. 2502.14421](https://www.alphaxiv.org/abs/2502.14421)).
- Die Zahl der kanonischen 4D-Loops wächst wie ~7^L/L³, zum Beispiel 4.48 Mio. bei L = 16 ([Liu–Yang 2601.04316](https://www.alphaxiv.org/abs/2601.04316)).
- Das auflösbare physikalische Fenster beträgt etwa 2–6 Gittereinheiten ([2203.11360](https://www.alphaxiv.org/abs/2203.11360)).

**Folgerung (HEURISTIK, Konfidenz 0.9).** Gleichmäßigkeit entlang der Trajektorie ist mit festem L_max unmöglich. Die Box ℓ₀/a wächst exponentiell in β, die Kosten also doppelt exponentiell. Hinzu kommt: Der Bootstrap beschränkt Einpunktfunktionen, aber keine Kovarianzen oder Mischungskoeffizienten. Für eine Defekt- oder Zerfallsbedingung allein reicht er daher nicht.

**Computergestützte Beweise.** Es wurde kein begutachteter, intervallverifizierter Cluster- oder Kotecký–Preiss-Beweis für 4D-nichtabelsche Gittereichtheorie gefunden (Konfidenz **0.8**).

- Einzige gefundene Ausnahme ist ein nicht begutachtetes Zenodo-Preprint mit Lean-Gap für U(1) bei starker Kopplung (EXTERN; [Zenodo 20547755](https://zenodo.org/records/20547755)).
- Ein zertifizierter KP-Check für SU(2)/SU(3) wäre bei starker Kopplung machbar, weil Bessel-Verhältnisse intervallberechenbar sind (HEURISTIK 0.75). Er bliebe aber unterhalb des Skalierungsfensters.

**Schrödinger-Funktional-Step-Scaling.** Es ist nicht rigoros. Seine Renormierbarkeit beruht auf Symanzik-Argumenten und 1–2-Schleifen-Rechnungen ([hep-lat/9207009](https://arxiv.org/pdf/hep-lat/9207009)).

**Endlichvolumen-Kriterien.** Kein Kriterium vom Dobrushin–Shlosman- oder Martinelli–Olivieri-Typ für kontinuierliche nichtabelsche Gruppen bei mittlerer Kopplung wurde gefunden (Konfidenz **0.85**; [cond-mat/9905434](https://arxiv.org/pdf/cond-mat/9905434) nur für Spinsysteme).

Die Crossover-Notiz benennt die fehlende Architektur präzise in drei Teilen (HEURISTIK):

- **(a)** eine skalengleichmäßige Abbildung auf ℓ₀. Balaban ist der einzige Kandidat, aber unvollständig für Observable und nicht explizit.
- **(b)** ein Endlichvolumen-Kriterium bei g(ℓ₀) = O(1). Existiert nicht.
- **(c)** eine zertifizierte Prüfmaschine dafür. Existiert nicht.

## Bedingungen (M1′) und D271: was zitierbar ist und was das Problem selbst ist

Die Projektbedingungen stehen in `/root/fruits/research/YM-001/manuscript/YM-PROOF-COMPLETE.md`, §4 (O-1). Die Tabelle ordnet ihnen den Literaturstand zu.

| Bedingung | Was die Literatur liefert | Was fehlt | Einschätzung |
|---|---|---|---|
| (a) Eichinvarianz + Haar-Verschwinden | Eichinvariante Polymeraktivitäten bei Dimock QED₃ (BEWIESEN in der Quelle, [2009.01156](https://arxiv.org/abs/2009.01156)); eichkovarianter, exakt normierter Kern in der 2026-Konstruktion (BEHAUPTET); Charakterform bei MK/Tomboulis | Balaban-Aktivitäten sind um eine Gauß- bzw. Hintergrundfeld-Entwicklung klein, **nicht** als Haar-mittelwertfreie Charakteraktivitäten | Eichinvarianz zitierbar; Haar-Verschwinden in Balaban-Form nicht |
| (b) KP-Kleinheit ρ_eff ≤ 1/2 | Kleine Aktivitäten nur bei schwacher Kopplung (Balaban) oder starker Kopplung (Cluster-Entwicklung) | In Haar-Charakterform bei großem β ist (b) im Kern die Aussage „die effektive Theorie liegt im Bereich starker Kopplung", also äquivalent schwer zum Confinement (HEURISTIK 0.75); deckt sich mit dem Projektbefund D267 (kein kleiner Parameter bei ḡ² = O(1)) | Kern des Problems |
| (c) RP von μ_eff | Push-forward unter halbraumlokaler, reflexionskovarianter Blockabbildung ist RP (HEURISTIK 0.9, Anwendbarkeit auf Gitterlinks 0.6); MK-Dezimierung mit ganzzahligem ζ erhält RP (BEWIESEN in [Tomboulis 0707.2179](https://arxiv.org/abs/0707.2179) §2.2), ist aber nicht exakt | Kreuzende grobe Links bei Balaban-Mittelung hängen von beiden Halbräumen ab (HEURISTIK 0.7); axiale Eichung und randomisierte Blockkarten brechen die Reflexionssymmetrie; die 2026-Konstruktion nutzt RP **nur** für das Wilson-Ausgangsmaß; RP effektiver Maße in dieser Literatur nicht etabliert (Konfidenz 0.80) | Lösbar für Push-forward-Maße; das Hindernis ist die Darstellung als exp(−lokale Wirkung) mit kontrollierten Aktivitäten |
| (d) \|D₄^{Stufe 0} − D₄^{eff}\| ≤ 1/320 − B_UV | Balaban: Stabilität von Z/Z₀, keine Observable; Bootstrap: Einpunktschranken nur bei festem β | a-gleichmäßiger Transport einer Observable über das Band [Einheitsskala, ℓ₀] | Nicht zitierbar |
| (e) Negativkontrolle U(1) | Ito–Seiler-Test: der Tomboulis-Mechanismus unterscheidet U(1) nicht von SU(2) ([0803.3019](https://arxiv.org/abs/0803.3019)) | Jede Route muss bei kompaktem U(1) und schwacher Kopplung scheitern | Prüfregel, kein Baustein |
| D271-Matching (relative L¹-Abweichung ≤ 1/12000) | Exakt massenerhaltende Blockkerne existieren (Balaban-δ-Bedingung; Dimock: „same partition function"; 2026: „∫ρ_m equals the Wilson partition function at every level", BEHAUPTET) | Gemeinsames Referenzmaß und globale Dichteschranke auf Volumen r⁴; lokale Aktivitätskontrolle liefert nachweislich keine globale L¹-Schranke (Projekt-Refuter-Gegenbeispiel D271, Produktmaß) | Kerne zitierbar, Schranke nicht |

**Zwei Totalansprüche behaupten den Weg (a)+(b)+(c).** Beide scheitern an derselben Stelle.

*Tomboulis 2007 (BEHAUPTET, bestritten).* Er erfüllt (a) und (c) über MK-Dezimierung mit ganzzahligem ζ. Für (b) stützt er sich auf ein Interpolationsargument. Ito–Seiler zeigen dagegen, dass die Existenz und die Fortsetzung des Parameters t* mit α(t*) = α⁺(t*) unbewiesen ist. Bei großem β und r < 1 fließt die Abbildung nicht zum Fixpunkt starker Kopplung, und bei r = 1 würde der Ansatz auch U(1) confinen ([Ito–Seiler 0803.3019](https://arxiv.org/abs/0803.3019); [Kanazawa 0805.2742](https://arxiv.org/abs/0805.2742)). Konfidenz, dass der Weg ohne eine neue, zentrumssensitive Idee reparierbar ist: **~0.15**.

*Faizal–Shabir 2026 (BEHAUPTET).* Sie behaupten RP-erhaltende eichkovariante Blockabbildungen und Interlacing-Ungleichungen mit summierbaren Defekten ([2606.19362](https://arxiv.org/abs/2606.19362)). Die Arbeit hat drei Schwachstellen:

- Sie ist ausdrücklich bedingt auf die Eingaben (S1)–(S3).
- Die Richtung der Operatorschranke ist für die Lückenerhaltung verdächtig.
- Der Statusbericht vom 30.11.2026, der nach dieser Arbeit entstand, behandelt die Lücke weiter als offen.

Konfidenz, dass es sich um eine gültige Lösung handelt: **≤ 0.03**.

**Gesamtbild aller Beweisansprüche 2005–2026 (HEURISTIK, Konfidenz 0.9 bzw. 0.95).** Kein Anspruch auf eine 4D-Massenlücke oder auf Confinement bei großem β ist akzeptiert. Die übrigen Fälle sind zurückgezogen (Cambridge Engage 2025), randständig (Zenodo), bedingt (Farinelli: Gap ⇒ Confinement) oder Teilresultate (Shen anisotrop, Misumi, Nair 3D-Skizze).

### Status der OpenAI-Lean-Konstruktion: ungeklärt

Die Notizen beschreiben den Status uneinheitlich:

- `rp_blocking_claims.md`: „EXTERN: Existenzbehauptung von der Gruppe validiert (Lean)".
- `balaban_rg.md`: „BEHAUPTET; the Lean proof is not checked here". Die Herkunft der nLab-Status-PDF sei nicht unabhängig verifiziert.
- Die Gruppe selbst: „We do not claim to fully understand the proof yet."

Keine Notiz hat die Dokumente A1/A2 der Arbeitsgruppe oder das Lean-Repository direkt gelesen. Für YM-001 gilt daher: Existenz EXTERN/BEHAUPTET, Massenlücke ausdrücklich **nicht behauptet**.

## Eine Route verlagert die Lücke, keine schließt sie

**Plausibelste Route (HEURISTIK).** Sie hat drei Stufen und verlagert O-1 vollständig in die mittlere.

*UV-Bein.* Die fixvolumige Balaban-RG der 2026-Konstruktion, falls sie korrekt ist, liefert a-gleichmäßig ein effektives Gittermodell auf der Einheitsskala. Die Kopplung dort ist schwach, und die Blockkerne sind exakt normiert und eichkovariant. Damit wären (a) ohne Haar-Teil und die exakten Kerne für D271 abgedeckt.

*Mittleres Band.* Auf ihm muss ein endliches, β-unabhängiges, nicht-perturbatives Zertifikat für das feste effektive Modell auf (ℓ₀/Einheit)⁴ Plätzen erbracht werden. Kandidaten sind:

- ein zertifizierter Bootstrap mit rational gerundetem dualem Punkt. Er beschränkt aber nur Einpunktfunktionen.
- die Tensor-RG nach Meurice und Douglas. Das ist eine Roadmap ohne Sätze ([Meurice 2612.06189](https://arxiv.org/abs/2612.06189)).
- ein neues Endlichvolumen-Kriterium für kontinuierliche Gruppen. Existiert nicht.

*IR-Bein.* Das Projekt hat seine eigene Maschinerie (D265-SC, D284–D288). Laut `REGISTER.md` greift das Lean-Zertifikat `rho_half`/`cert_small` nur bei β ≤ 4.3·10⁻⁴. Die Stufe 0 verlangt dagegen β̂₀ ≥ 2^224. Die Normierung des Projekt-β wurde hier nicht gegen β_W geprüft. Klar ist aber: Die Spanne dazwischen umfasst das gesamte Crossover. O-1 ist damit nicht technisch, sondern strukturell so schwer wie das Clay-Problem.

**RP für (c).** Am ehesten erreichbar ist sie über halbraumlokale Push-forward-Abbildungen statt Balaban-Mittelung. Das kollidiert mit der Exaktheit und der lokalen Wirkungsdarstellung. Eine Konstruktion, die beides leistet, nennt Tomboulis „exceedingly complicated".

**Konsequenz.** Theorem A bleibt BEDINGT auf O-1. O-1 ist nach allen vier Notizen äquivalent schwer zur Kontrolle von Clustering bei ḡ² = O(1).

## Schluss

Die Recherche verschiebt die Lage in einem Punkt. O-1 ist kein Lückenschluss, der in der Literatur nur noch zu finden wäre. Es ist eine Umformulierung des Infrarotproblems:

- **Was die Literatur hergibt:** die a-Gleichmäßigkeit bis zur Einheitsskala (Balaban, 2026), Eichinvarianz, exakte Kerne und RP für Push-forwards.
- **Was nirgends existiert:** die Kleinheit bei Kopplung O(1), also (b) und (d) bzw. die globale L¹-Schranke für D271.

Der produktivste Ertrag ist die Reduktion auf ein festes, endliches effektives Modell. Wer O-1 angreift, muss nicht mehr a→0 kontrollieren, sondern ein konkretes Gittermodell bei Kopplung O(1). Für dieses Problem fehlt aber jedes rigorose Werkzeug. Jede neue Idee muss den U(1)-Negativtest bestehen, und daran sind beide bisherigen Totalansprüche gescheitert.

## Priorisierte nächste Prüfschritte

| Priorität | Schritt | Zweck / entscheidet |
|---|---|---|
| 1 | SZZ arXiv:2204.12737 Gl. (1.2) und §1.2 im Wortlaut lesen; ein Probe-Skript prüft β_W = N²β gegen 2Nβ für N = 2, 3 | Klärt den Normierungswiderspruch (N²/48 vs. 2N/48) |
| 2 | Arbeitsgruppen-Dokumente A1/A2 (10.11.2026) und das Repository yang-mills-group/OpenAI-YM-20261028 direkt lesen; `PROOF-STATUS.md` der Informalisierung prüfen | Status der Existenzaussage (EXTERN → ZITAT); Prüfung, ob das UV-Bein zitierfähig ist |
| 3 | Balaban CMP 109, 116, 119, 122-I/II im Original (Project Euclid) lesen | Klärt, ob ein abgeschlossener 4D-UV-Stabilitätssatz existiert; liefert die genaue Quantorenstruktur der Einheitsskala |
| 4 | In Dimock arXiv:1212.5562 und 1304.0705 sowie Balaban CMP 95/98 nach „reflection" und „Osterwalder" suchen; das Push-forward-RP-Lemma für kreuzende Links schriftlich ausarbeiten | Entscheidet (c) für Balaban-artige Blockkarten |
| 5 | Probe: Die 2026-Einheitsskala β̄ und die Projektkonstanten β̂₀ ≥ 2^224 und β ≤ 4.3·10⁻⁴ (D265-SC) in eine gemeinsame Normierung bringen; die Zahl der Blockschritte und die Plätze (ℓ₀/Einheit)⁴ beziffern | Quantifiziert die Größe des Crossover-Bands, das O-1 überbrücken muss |
| 6 | Zertifizierter Bootstrap-Test: einen veröffentlichten 4D-SU(2)-SDP-Punkt nachrechnen und den dualen Punkt rational runden | Prüft, ob Bootstrap-Schranken überhaupt zertifizierbar sind; eine Kovarianzschranke bleibt separat offen |
| 7 | Ito–Seiler 0711.4930, Kanazawa 0805.2742 (Anhang) und die Versionshistorie von Tomboulis 0707.2179 im Volltext lesen | Bestätigt die Einwände im Wortlaut; prüft, ob es Reparaturversuche nach 2009 gibt |
| 8 | Faizal–Shabir 2606.19362 im Volltext lesen: die Richtung der Interlacing-Ungleichung und den U(1)-Test prüfen | Formale Widerlegung oder Befund statt einer Konfidenz-Schätzung |
| 9 | Ungesuchte Felder abdecken: Bauerschmidt–Brydges–Slade-artige nichtabelsche 4D-RG, hierarchische und Migdal–Kadanoff-Eichmodelle mit Computerbeweis, Borgs 1984 sowie Endlichvolumen-Kriterien für endliche nichtabelsche Gruppen | Verringert das Restrisiko der Konfidenzen 0.8–0.95 |
| 10 | Douglas, Nature Rev. Phys. 8 (2026) 86, und die Tensor-RG-Roadmap lesen | Bewertet den einzigen genannten Kandidaten für das mittlere Band |
