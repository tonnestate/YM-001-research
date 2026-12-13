# YM-T158 — Pflicht-Konsolidierung: Abhängigkeitsgraph, Wiederentdeckungen, ein Argument, offener Kern

Datum: 2026-12-06. Auftrag: „YM-001 — Mandatory Research Consolidation“ (Owner).
- Keine neuen Experimente.
- Keine neuen Satznummern für Bekanntes.
- Gelesen wurden T041/42, T084–T108, T122–T124 und T152–T157, vollständig durch drei Extraktionsläufe mit Zeilenbelegen in den jeweiligen Dateien.
- Dazu das Register `ledger/registry.json` (T001–T078, unter anderem T013 und T043), `protocol/DIRECTION-CONTROL.md` und PNP-T363.

## 1. Wiederentdeckungen (T152–T157 gegen frühere Ergebnisse) — verbindliche Zuordnung

| Neuere Aussage | Bereits vorhanden | Urteil |
|---|---|---|
| T152 Satz 62, 66; T155 Satz 74′ (★′) | **T13-P2**: H−E₀ = Ω(g²/2a)(−L)Ω⁻¹, CD(κ) ⇒ gap ≥ g²κ/2a | identisch; T13-P2 ist die Referenz |
| T155 §8, T157 Satz 86 („UV-Scheinmasse muss aufgehoben werden“; genauer: integriertes Bochner an der Eigenfunktion, T13-P7.2, mit punktweiser Fassung T13-P3) | **T13-P3** (BEWIESEN): gap > 0 im Kontinuum ⇒ κ_a ≤ 2aΔ/g² → 0. **T13-P8.2** (BEDINGT): Haar-Jacobi-Krümmung +C_A/12 wird ordnungsweise aufgehoben | identisch; T157 Satz 86 wird als Zitat von T13-P3/P8.2 geführt |
| T156 Satz 76 (Polarzerlegung, exakter Sektor) | **T13-P7.2** (skalare Γ₂-Form λ∫|∇f|² ≥ ∫Ric_BE + ∫|Hess f|²) und **T43-P1** (Helffer–Sjöstrand auf SU(2)^E, H¹ = 0); **OBL-WITTEN** „auf allen Formen strikt stärker als die Lücke“ | Äquivalenz-Umformulierung, Gate G2: kein Stärkegewinn. Neu ist nur: Auf dem exakten invarianten Sektor gilt Gleichheit. Die koexakte Pflicht aus T155 war ein Artefakt gegenüber T13-P7.2 |
| T156 Satz 79 (IMS-Klein/Großfeld) | **T086 §1** ((SF)+(KL) ⇒ D_b ≥ η*Var_b) mit notwendiger Bedingung ε_L ≤ min(1, ν(G)/ν(L)) | gleiche Komposition. Die IMS-Form ist eine Variante, kein neuer Inhalt |
| T156 Satz 80 (Vermutung: eine Skala reicht nicht) | **T086 Prop 4.1** (BEWIESEN: N_c π(a) → ∞ ⇒ η_loc → 0; Lokalisierung in Raum und Skala erzwungen) | Satz 80 wird zurückgezogen und durch T086 Prop 4.1 ersetzt |
| Owner-Einwand „geringe Großfeldwahrscheinlichkeit genügt nicht“ | **T13-P30.4** (Lyapunov-Kriterium BBCG08 nötig), **T087 §2** (unbedingte ≠ a-posteriori-Unterdrückung), **T088 U2** | bekannt; Werkzeug: Lyapunov oder Hintergrund-relative Nicht-Persistenz |
| T157 Satz 82 (‖B‖² = 2Ric) | **T13-P5**: Σ‖[T_a,X]‖² = C_A‖X‖² = 4Ric_G | Identität bekannt. Neu ist die Struktur B = −½ad_ω C |
| T156 Satz 78′ / T157 Satz 81–84 (𝒱 ≥ Ric/d_max) | S-SINGER-ORBIT (O'Neill ¾|[X,Y]_vert|², EXTERN); T13-P9 (O'Neill, Schnittkrümmung ≥ 0) | **neu (quantitativ)**: punktweise, volumenunabhängig, inversenfrei. Wirkt aber nur auf Konstantenebene, wegen T13-P3 |
| T156 Satz 77 (Decke für skalare Gewichte) | verwandt: T090 §2(c), T093 §1.4 (Gewichte retten Dobrushin nicht) | **neu (negativ)**, für Bochner-Gewichte |
| T156 Satz 78 (Jet-Zertifikat (J)) | isotroper Fall = **T13-P10.1** (verfeinertes Kato + Schrödinger-Unterkante) | Korrektheit neu, Inhalt erst mit nicht-isotropem Ψ |

**Status-Korrektur:** T157 Satz 86 und T156 Satz 80 erhalten keine eigenen Nummern mehr; sie werden als T13-P3/P8.2 bzw. T086 Prop 4.1 geführt. Siehe die Ledger-Zeile.

## 2. Abgeschlossene Wege (DO-NOT-RE-ATTACK, mit Beleg)

1. **Punktweises Bakry–Émery auf Gitterskala und perturbativen Skalen** (Refuter-Korrektur: nicht „jede Skala“).
   - Nackte Skala: T13-P3 (κ_a → 0), T103 Satz 4.1 (global unmöglich für β > ½), T152 Kor. 67.
   - Horizontal für das exakte Wilson-Blockmaß bei ℓ ≤ ℓ_A(β): T104 Satz 3.1.
   - Perturbative Skalen: T104 Satz 3.3 (BEDINGT).
   - **Bei ℓ★Λ = O(1) ist punktweises IR-BE OFFEN** (T104 §3.4). Für geglättete Pfadprodukte gilt es sogar kinematisch, κ → 2 (T105 Satz 3.1/3.2). Dort ist es aber nutzlos, weil B3 das Ausgangsproblem ist (T105 Satz 4.2).
   - Die Zusatzterme aus T157 verschieben nur Schwellen um O(1).
2. **Einstufige und Pfadprodukt-Blockungen**: T105 Satz 4.2 (Brücke tautologisch), T106 Satz 1.2. Lokale modellunabhängige Tensorisierung: T108 Kor. 2.2, BEDINGT auf die Coulomb-Phase (EXTERN). Rekursive R₄-Bisektion: T108 Satz 3.4/3.5.
3. **Weitere geschlossene Routen**:
   - Momenten- und Vakuumdaten-Zertifikate: T154 Satz 72/72″.
   - Komponentenweise Annihilatoren: T155 Satz 74(c).
   - Skalare Gewichtskompensation über die Unterkante aller Formen hinaus: T156 Satz 77.
4. **Schmale Ausschlüsse**:
   - Sandwich-Subtraktion: T153 Satz 68.
   - Eingefrorene Korridore für B2: T087 Satz 2.1.
   - Determinanten- und Twistvergleich mit identischen lokalen Operatoren: T103 S1.
   - Kinematische Zentrumsunordnung: T042.

## 3. Das zusammengeführte Argument

**Korrektur beim Quellencheck (T104 Zeile 158–169).** Die euklidische Brücke T104 Thm 4.2 verlangt *punktweises* IR-BE (Ric + Hess S★ ≥ κ auf allen 1-Formen) und Hesse-Lokalität J < ∞. Der Grund: Die gewichtete Helffer–Sjöstrand-Darstellung wirkt auf W·dF̄, und diese Form ist weder exakt noch horizontal; das ist die Eichobstruktion aus T043. Genau dort gilt die Decke aus T156 Satz 77. **Eine integrierte Schranke (Merge-Lemma M1) speist T104 Thm 4.2 deshalb nicht.** M1 gehört in die Hamilton-Route R1-H. Für die euklidische Route R1-E bleibt nur punktweises IR-BE, das nach §2.1 teilweise obstruiert ist.

### Route R1-H (Hamilton, Poincaré-Form; hier ist M1 der passende Baustein)

| Schritt | Aussage | Status | Quelle |
|---|---|---|---|
| S1 | Endliches Volumen: gap = (g²/2)/C_P(μ_Ω), nur eichinvariante f | BEWIESEN | T152 Satz 62, T13-P2 |
| S2 | Exakte Blockung: ν★ = Q_*μ, Riemannsche Submersion, Hess S★ = βE[D²A\|V] − β²Var(D_YA\|V), Kovarianzzerlegung | BEWIESEN | T104 Satz 1.1–1.3, 4.1 |
| S3 | Zwei-Skalen-Satz: q ≥ d*‖Qf‖² (feine bedingte Poincaré-Ungleichung) und s(p) ≥ m_IR‖p‖² (grobe Skala) ⇒ m_phys ≥ [1/m_IR + 1/d*]⁻¹, ohne Vakuumfaktor. In UV/IR-Form: m_phys ≥ m_IR/(1 + C_UV ℓ_UV m_IR) | BEWIESEN als Implikation | T084 §1, §5; T088 §1 |
| S4′ | **Kopplung grob ↔ fein (G10).** T084 §1 verlangt das Schur-Komplement s(p) = inf_{u∈Ran Q} q(p+u) ≥ m_IR‖p‖²; T084 §5 verlangt die spektrale Größe m_B. Beides ist stärker als q(p) ≥ κ‖p‖². Hinreichend ist eine verschärfte Cauchy–Schwarz-Ungleichung |q(p,u)| ≤ θ√(q(p)q(u)) mit θ < 1 gleichmäßig in a und L. Dann gilt s(p) = q(p) − sup_u q(p,u)²/q(u) ≥ (1−θ²)q(p), also m_IR ≥ (1−θ²)κ. Bei θ = 1 kann ein feiner Anteil die grobe Energie aufheben | Ungleichung BEWIESEN (elementar); θ < 1 OFFEN | T084 §1/§5, Gate G10, T153 Satz 69 (Transport nur fein → grob) |
| S4 | **m_IR aus Merge-Lemma M1 (§4)**, angewandt auf die Grobmarginale ν★ = Q_*μ_Ω bei ℓ★. Q ist eine Riemannsche Submersion; der grobe Dirichlet-Anteil ist der Dirichlet-Anteil von ν★ in der Metrik g/ℓ. Ergebnis: λ ≥ inf spec(−Δ_{ν★} + ρ̃★) auf invarianten Funktionen. Das ist die konkrete Form von OBL-1b („Gewicht = Marginale von Ω², grobe Skala erzwungen durch T13-P3“) | Lemma BEWIESEN; Eingabe OFFEN | T13-P10.1 × T157 Satz 84; OBL-1b; T104 Satz 1.2 (Submersion) |
| S5 | Räumliche Komposition der Schrödinger-Unterkante: gute Blöcke R-dicht ⇒ volumenuniform | BEWIESEN (Graphversion); Mannigfaltigkeitsversion OFFEN | T13-P11.1, P11.2, OBL-1b-perc, T13-P12.1 |
| S6 | Großfeld: negative Bereiche von ρ̃★ Kato-klein bzw. Lyapunov-kontrolliert; Komposition | Komposition BEWIESEN; Eingabe OFFEN | T086 §1, T13-P30.4, T088 U2 |
| S7 | UV: d* ≥ c/ℓ★, d. h. bedingte feine Poincaré-Ungleichung, gleichmäßig in a. Gaußisch BEWIESEN (T087 §1: d* ≥ 1/(120ℓ*)); wechselwirkend OFFEN über ρ_j² ≤ ½ − δ pro Skala (T088 Satz 3.1), mit (H_traj) | Gauß BEWIESEN / wechselwirkend OFFEN | T087, T088 U1–U3, OBL-8, T122–T124 |
| S8 | Kontinuum: m_lat/a gleichmäßig (OBL-Omega), OS-Rekonstruktion | BEDINGT | T5.2, P3.11 |

### Route R1-E (euklidisch; nur mit punktweisem IR-BE)
T104 Thm 4.2/4.3: (IR-BE punktweise, J < ∞) + (B2) + (B3) ⇒ Transfer-Lücke in allen e-Fluss- und n-Twist-Sektoren (BEWIESEN als Implikation). Punktweises IR-BE ist für ℓ ≤ ℓ_A(β) widerlegt (T104 Satz 3.1) und BEDINGT widerlegt auf perturbativen Skalen (T104 Satz 3.3). Bei ℓ★Λ = O(1) ist es OFFEN und mit den vorhandenen Eingaben nicht entscheidbar (T104 §3.4). Für Pfadprodukte ist B3 tautologisch (T105). Alternative Einzelzielgröße: BP (T107); lokale Wege dorthin sind widerlegt (T108).

**Sektoren in R1-H:** Die Poincaré-Konstante von μ_Ω auf ℋ_L = L²_inv umfasst alle e-Fluss-Sektoren (T104 Thm 4.3 (iii)–(iv), dieselbe Dichtheit). Magnetische Twists: Für die periodische Theorie nicht nötig. Für getwistete Randbedingungen gilt dasselbe Argument mit dem eigenen Vakuum Ω_n.
| G4 | Maxwell: Ric = 𝒱 = 0, Hess S★ ≤ 0 im Maximum ⇒ ρ̃★ ≤ 0, S4 scheitert wie gefordert. G₂: c_adj = 8 > 0 | BEWIESEN | T104 Satz 2.4, T157 Satz 84 |

PNP-T363 (Lemma M/L, Kontraktion, Theorem S′) ist die Kompositionslogik von S3, S5 und S6; Zuordnung in T156 §7. Für die Uniformität der Konstanten liefert PNP nichts (T153 §6).

## 4. Merge-Lemma M1 (BEWIESEN). Zusammensetzung aus T157 Satz 85 und T13-P10.1; neu ist nur, Kato allein auf den hh-Block anzuwenden

**Rahmen.** Kompakte Riemannsche Mannigfaltigkeit M = G^{E_b}, nämlich der Blockraum, eine Riemannsche Submersion nach T104 Satz 1.2. Darauf wirkt isometrisch die Blockeichgruppe (benutzt wird deren Orbitfaserung, nicht die Abbildung Q aus T104 Satz 1.2); ν = e^{−S}dV mit S invariant. Für ν★ = Q_*μ_Ω gelten T104 Lemma 1.1–1.2 kinematisch auch auf dem räumlichen Hamilton-Gitter. Daher ist q(h∘Q) = c∫|∇h|²dν★. f sei eine invariante Eigenfunktion, L_ν f = λf, f ≠ const. Weiter X := ∇f (horizontal), u := |X|, ρ_hor(x) := λ_min(Ric + Hess S) auf dem horizontalen Raum, ρ_geo(x) := inf_{X hor} 𝒱(X,X)/|X|². Dann gilt

  λ ≥ inf spec_{L²(ν)^𝒢}(−Δ_ν + ρ_hor + ρ_geo),  und ρ_geo ≥ Ric/d_max (einfaches G).

**Beweis.**
1. Integrierte Bochner-Formel: λ∫u² = ∫(Lf)² = ∫|Hess f|² + (Ric + Hess S)(X,X).
2. Zerlegung nach T156 Satz 78′ und T157 Satz 81: |Hess f|² = |Hess_hh f|² + 𝒱(X).
3. u ist invariant, also hat ∇u nur horizontale Komponenten. Für horizontales Z gilt Zu = Hess f(Z, X/|X|). Damit ist |∇u| ≤ ‖Hess_hh f‖_F (Kato nur auf dem hh-Block).
4. 𝒱 benutzt nur die vertikalen Blöcke. Es gibt also keine Doppelzählung, und ∫|Hess f|² ≥ ∫|∇u|² + ρ_geo u².
5. Zusammen: λ∫u² ≥ ⟨u, (−Δ_ν + ρ_hor + ρ_geo)u⟩. Da u ∈ H¹ invariant ist (Kato), folgt die Aussage. ρ_geo ≥ Ric/d_max ist T157 Satz 84. ∎

**Gegenüber T13-P10.1** ist dreierlei neu:
- Das Potential ist nur horizontal.
- Der vertikale O'Neill-Gewinn ρ_geo ≥ Ric/d_max kommt additiv hinzu.
- Der Schrödinger-Operator wirkt nur auf invarianten Funktionen. Damit entfällt die Decke durch den geladenen Sektor aus T156 Satz 77.

**Restdecke (ehrlich).** Der Beweis benutzt nur „invariante horizontale Form mit symmetrischem hh-Block“. Er gilt deshalb für alle invarianten horizontalen geschlossenen Formen, die nach T156 Satz 76′ genau die exakten sind. Die Kato-Ungleichung selbst gilt auch für nicht geschlossene Formen. Nach T156 Satz 77(b) ist die Schranke also durch min(gap, Unterkante auf invarianten horizontalen Formen) gedeckelt. Ob diese Decke bindet, ist OFFEN.

## 5. Echt offene Pflichten (nur diese)

- **K1 (Kern, trägt die Masse; R1-H).** Bei einer physikalischen Skala ℓ★ mit ℓ★Λ = O(1), für die Grobmarginale ν★ = Q_*μ_Ω des Hamilton-Vakuums (OBL-1b) und eine hierarchische Blockung Q:
  - Gesucht ist inf spec(−Δ_{ν★} + ρ_hor★ + ρ_geo★) ≥ κ > 0 auf invarianten Funktionen, gleichmäßig im Volumen.
  - Die Decke aus §4 (Unterkante auf invarianten horizontalen Formen) gehört zu K1.
  - *[Stand T163: Worst-Case-Dominanz entfällt — λ ≥ E_{w_f}[λ_min M(u)] (Satz 98, BEWIESEN). K1 ⟸ (α) Dominanz typischer ν★-Blöcke ∧ (β) Defekt-Gradientenenergie DGE (nicht lokal). Einzelblock-Lyapunov: DO-NOT-RE-ATTACK; offen Cluster-Lyapunov bei unterkritischer Defektperkolation.]*
  - *[Stand T164: Satz 99 (Bochner–Kato, lokaler Schrödinger-Operator −L+V_i, BEWIESEN) ersetzt DGE durch eine lokale Bedingung; leer für S¹/U(1)-Blöcke (Anti-Gibbs-Nullmode), für SU(2)-Blöcke EMPIRISCH fast scharf (1 Block) bzw. r≈β ≫ Satz 97 (2 Blöcke). Paar fast scharf bei β≥4 (r/gap ≥ 0.84). Satz 100: volumen-unabhängige Cluster-Reduktion (BEWIESEN; für ν★ BEDINGT auf endliche Reichweite); Kette zeigt Fenster bei k=β/2 für 2er-Cluster. OFFEN: nicht-kollineare Ränder, Clusterwachstum.]*
  - *[Stand T165: Satz 102 BEWIESEN (SU(2)-Wilson Langevin gap ≥ 3−6(d−1)β, vMF-Lemma gap ≥ n auf S^n). Satz 103: hinreichendes Kriterium für die S4-Eingabe q ≥ κ‖p‖² (Poincaré-Lücke von ν★): ν★ Wilson-artig mit 3e^{−o} − 18β★ − r₂ ≥ κ; zu m_B fehlt weiterhin G10 (θ<1); Normierung der Blockraummetrik offen. Zielschwelle g★² > 24 statt 72; das Fenster bleibt der offene Kern.]*
  - *[Stand T166: Satz 104 BEWIESEN (Refuter 0.88): Satz 97 in Linkvariablen hat die Decke ρ̄ − N̄(β★ − r_pair), ρ_B ≤ 3 bei innerem Platz; Würfel/Sterne schlechter als Einzellinks (3−20β★/3−24β★ vs 3−18β★ exakt). Satz 97 auf ν★ verlangt für lokale Zerlegungen β★ ≲ 1/6 — Eingabe vom Typ der Lücke selbst. OFFEN: Eichfixierung/andere Variablen, N̄ < 2.]*
  - *[Stand T167: Axialeichung rettet Satz 97 nicht (frustrierter Rand + Stabilisator ⇒ ρ_B ≤ 3.28 gleichmäßig in β; Decke 3.28 − 14β★, Refuter 0.87). Verbleibender lokaler Weg zu K1: Verfahren ohne Gleichmäßigkeit über Ränder (T163 gewichtet, Polchinski-Mehrskalen, Endlichgrößen-Mischung in Boxen ≫ ξ).]*
  - *[Stand T172 (dauerhaft übernommen): Kommutator-Kontraktion Γ=1−E[χ_R(UVU⁻¹V⁻¹)]/d für unabhängige Wärmekern-Holonomien. Lemma 118 (Haar: Γ→1−1/d²; U(1): Γ≡0) BEWIESEN; Lemma 119 Γ = 2·C₂(adj)/C₂(R)·δ² + O(δ³), δ=1−E[χ_R(U)]/d, BEWIESEN (exakte e^{sΔ}-Entwicklung; SU(2) 16/3, G₂ 4, Refuter 0.93); Lemma 120 SU(2) exakt Γ=¾[1−(1−δ)^{8/3}]². Nur Modell unabhängiger Holonomien (U=V ⇒ Γ=0: gemeinsame Dekorrelation nötig).]*
- Benötigt wird die Hamilton-Fassung von T104 Satz 1.3: Hess S★ = E[D²U|V] − Var(D_YU|V) mit U = −2 log Ω. Die Wilson-Schranke ≤ 6β entfällt dort, und D²U ist nicht a priori beschränkt.
  - Notwendige Bedingung (für die punktweise Variante): E(1 − Re V_p) ≥ 2/(1 + e^{2π²}), nach T104 Satz 3.4 / 2.2.
  - Die integrierte Form ist **durch T104 Satz 3.1 nicht widerlegt**, denn dort wird nur die punktweise Bedingung verletzt. Sie verlangt, dass die Gebiete mit ρ̃★ < 0 Kato-klein bzw. Lyapunov-beschränkt sind (S6).
- **K1′ (Kopplung, R1-H).** *[Stand T159–T161: Gauss-Fall BEWIESEN für Skalar (T159 Satz 88) und transversales Eichfeld inkl. Nullmoden (T161 Satz 96); wechselwirkend = gleichmäßige H⁻¹-/Transport-Schranke C₋₁ (T159 Satz 91, T160 Satz 92/93) — OFFEN.]* Gleichmäßiger Energiewinkel θ < 1 zwischen groben Funktionen (Ran P) und feinen Fluktuationen (Ran Q) in der q-Form (S4′). Ohne K1′ liefert K1 nur eine Energieuntergrenze der Grobvariablen, keine Lücke (G10). Gaußischer Fall: offen in dieser Form, als Nächstes berechenbar.
- **K2 (UV, R1-H).** *[Stand T160: hinreichend ist C₁(τ)C₁′(τ) ≤ 1−δ bei τ ≍ ℓ★ (H⁻¹-PF, Satz 94; Gauss 0.21 bei τ=ℓ★/4); Fisher-Rate und C_P entfallen, Zerfallsgehalt bleibt — OFFEN.]* d* ≥ c/ℓ★ wechselwirkend, also ρ_j² ≤ ½ − δ pro Skala (T088 Satz 3.1) mit Hintergrund-relativer Nicht-Persistenz (T088 U2) und Volumenuniformität (U3), unter (H_traj)/OBL-8. Die lokalen Restglieder aus T122–T124 sind nicht extensiv; die Polymerform (T124-Vorschlag) ist OFFEN.
- **K3 (nur falls R1-E statt R1-H).** Punktweises IR-BE + (B2) + (B3) für eine Blockung, nicht tautologisch (T104, T105), oder BP (T107).
- **K4.** Mannigfaltigkeitsversion der R-dichten Kompositionsschranke T13-P11.1 bzw. Otto–Reznikoff (T13-P10.2). *[Stand T162: als Werkzeug BEWIESEN (Satz 97, SG-Otto–Reznikoff auf kompakten Produktmannigfaltigkeiten + Kor. 97.1); Eingabe (i)/(ii) für ν★ = K1.]*
- **K5.** Kontinuum und Nicht-Trivialität: E1/OBL-5/OBL-11 (EXTERN/OFFEN).

Nicht mehr gesondert offen sind:
- die koexakte Pflicht (T156 Satz 76);
- der Fluss-Sektor F1: Die e-Sektoren liegen in L²_inv und werden von S1 mit abgedeckt.
- C1/(V) ist eine Schranke an die freie Energie physikalischer Vortizes (T093/T095/T097). Route R1-H benötigt sie nicht; sie bleibt eine Pflicht von Route R1-E.

**Nächster mathematischer Schritt (nur Herleitung, kein Experiment):** K1 in der Form von Merge-Lemma M1, auf der Grobmarginale des Hamilton-Vakuums. Gebraucht wird eine Lyapunov-Funktion W auf dem Blockraum mit −L_{ν★}W ≥ θW − b·1_C, wobei C die Menge ist, auf der ρ̃★ ≥ κ gilt. Der Ansatz ist W = e^{c·Σ_p(1 − Re V_p)}. Das ist das BBCG08-Kriterium aus T13-P30.4, angewandt auf ν★ mit der Hamilton-Fassung von T104 Satz 1.3, wobei U = −2 log Ω an die Stelle von βA tritt.


**Refuter (frischer Kontext, 2026-12-06):** prototype 0.75 (Kernmathematik M1/S4′ ≈ 0.9). Korrigiert: §2 Punkt 1 auf Gitterskala, ℓ ≤ ℓ_A und perturbative Skalen eingeschränkt; T108 Kor. 2.2 BEDINGT; Rahmen von M1 (Orbitfaserung statt Q); C1/(V) nur für R1-E; Hamilton-Fassung der Hesse-Formel und die M1-Decke in K1 aufgenommen. Die Schwelle 2/(1+e^{2π²}) ist notwendig für *ambientes* punktweises BE und nicht scharf (aus Prop 2.2 mit κ = 0 folgt 2/(1+e^{π²})).
