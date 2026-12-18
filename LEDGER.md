# Research ledger: Theorem A (Clay, Jaffe–Witten), unbedingt

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4

**Status (2026-12-18):**
- **Theorem A ist bedingt bewiesen: T1 ⇒ Theorem A** (R7; Lean-Kette R3–R6 + geschlossene Brücken R20–R23, auf der vom Owner akzeptierten Grundlage X1). Für die unbedingte Fassung fehlt allein T1.
- Darin enthalten: die Implikation T1 ⇒ gleichmäßige Gitter-Massenlücke m ≥ log(32/15)/ℓ₀ in allen Volumina und im iterierten Kontinuumslimes. Das ist in Lean geprüft (R3–R6).
- Die Brücken zu Theorem A sind geschlossen: Phasenkollaps (R20, Kern in Lean `PhaseCollapse.collapse`), Token-Abschluss E1-tok (R21, BEWIESEN D22), (B-ch) (R22, BEWIESEN) und Tok-YM-Labels (R23, BEWIESEN). Theorem A folgt damit aus T1 allein, auf der vom Owner akzeptierten Grundlage X1 (externe Konstruktion).
- Einziges offenes mathematisches Ziel: T1, der endlichvolumige Verdopplungsdefekt auf fester physikalischer Skala, gleichmäßig in a.

Goal: Für jede kompakte einfache G eine nichttriviale 4D-Quanten-Yang–Mills-Theorie (OS/Wightman) mit spec(H) ⊆ {0} ∪ [m,∞), m > 0. Ohne unbewiesene Hypothesen.

Current best: R7, Theorem A bedingt nur auf T1 (Grundlage X1; Lean `formal/YM001/TheoremAChain.lean`, `formal/YM001/PhaseCollapse.lean` + Handbrücken R17, R21–R23).

Status words. Results:
- VERIFIED: unabhängig geprüft (Lean-Kernel oder Refuter in frischem Kontext).
- UNVERIFIED: vollständig, aber nicht unabhängig geprüft.
- CONDITIONAL(IDs): gilt unter den genannten Annahmen.
- PRELIMINARY: heuristisch, explorativ, Trend.
- NEGATIVE: geprüft, gilt nicht.
- RETRACTED: zurückgenommen.

Routes: FAILED, BLOCKED, INCONCLUSIVE, PARTIAL, SUPERSEDED, IN-PROGRESS, SUCCEEDED.

Lean-VERIFIED heißt immer: Die **Implikation** ist geprüft, nicht die Wahrheit ihrer Hypothesen.

## 1. Results

| ID | Result (exact statement or pointer) | Status | Depends on | Evidence | Reviewed / verified (by, date) |
|---|---|---|---|---|---|
| R1 | Wilson-Transfermatrix ≥ 0, spurklasse, jede Periode, jede kompakte G, β ≥ 0. Daraus log Z = ℓc + log Σμ_n^ℓ in jeder Richtung (H1, H4) | VERIFIED | | `manuscript/YM-FINAL-PROOF.md` (RECON-D20) | Refuter 0.82, 2026-12-11; nicht in Lean |
| R2 | 2[(Σa²)² − Σa⁴] ≤ [(Σa)² − Σa²]² (a ≥ 0). Verdopplungsschritt 2log S₂ − log S₄ ≤ F(2log S₁ − log S₂) | VERIFIED | | `formal/YM001/TransferGap.lean` (`satz25_tsum`, `one_direction_step`) | Lean-Kernel, Build-Log 2026-12-17 |
| R3 | Aus R1 und D(L₀) ≤ 1/160 folgt 75·D(2^jL₀) ≤ (75·D(L₀))^{2^j}. Dubletten: RECON-D7 (M = 2, Konstanten f64) = D263 = `hstep`. K₂ = 75 und δ₂ = 1/160 sind zertifiziert | VERIFIED | R1, R2 | `formal/YM001/TransferGap.lean` (`chain_seq`), `formal/YM001/WeightedGrover.lean` (`chain`) | Lean-Kernel, 2026-12-17 |
| R4 | Aus R1 und D(L₀) ≤ 1/160 folgt (μ_k/μ₀)^{L₀} ≤ 15/32 auf jedem Würfel 2^jL₀, also Gitterlücke ≥ log(32/15)/ℓ₀ gleichmäßig in a und L. Jede Periode mit Rate m_*/2. Dubletten: RECON-D16 = R3-Kriterium vom 10.12. = D284/D287 | VERIFIED | R1, R3 | `formal/YM001/TheoremAChain.lean` (`uniform_physical_gap`, `theoremA_allperiods`) | Lean-Kernel, 2026-12-17/18 |
| R5 | Halbperioden-Thermik: Σ_{k≥1}(μ_k/μ₀)^{2^jL₀} ≤ e^{(15/32)^{2^j}/75} − 1. Torus↔Vakuum: \|C_per − C_vac\| ≤ 6M²Σ… | VERIFIED | R1, R3 | `formal/YM001/Continuum.lean` (`half_period_thermal`, `bounded_connected_close`) | Lean-Kernel, D295-Neubau 2026-12-18 |
| R6 | `theoremA_bounded`/`theoremA_allperiods`: R1, Eintritt, Konvergenz, Laplace-Form, OS ⇒ ν_F([0,m_*)) = 0, P = 0 | VERIFIED | R1, R4, R5 | `formal/YM001/TheoremAChain.lean` | Lean-Kernel, D295 (74 Axiomzeilen, alle Standard) |
| R7 | Theorem A für die Felder der Konstruktion mit m ≥ log(32/15)/(2ℓ₀) | CONDITIONAL(T1, X1, R17, R20) | R6, T1, X1, R17, R20, R21 | `manuscript/YM-001-GESAMTFASSUNG-2026-12-18.md` §2–§3 | nicht unabhängig geprüft als Ganzes. Die Abhängigkeit von R17 besteht nur für unbeschränkte Felder; für beschränkte Observable trägt `theoremA_bounded` (R6) |
| R8 | Zweiseitenschranke: log(1+2ε₁/(1+ε₁²)) ≤ −log P ≤ 2log(1+ε₁). Folglich ist D₄ klein genau dann, wenn die angeregten Gewichte der vier Boxen klein sind (Faktor ≈ 2). Satz R3-F (notwendige Flussbedingung). Dublette: RECON-D9 | VERIFIED | R1 | `protocol/RESEARCH-LOG.md` (D252 Pkt. 2–3) | Refuter 2026-12-13 (confirmed mit Korrekturen) |
| R9 | R3-0: 16 log J_L − log J_{2L} = D₄^W − Σ_mΔ_m exakt | CONDITIONAL(X3) | X3 | `protocol/RESEARCH-LOG.md` (D252 Pkt. 1) | Refuter 2026-12-13 confirmed relativ X3 |
| R10 | UV-Anteil: \|Σ_mΔ_m\| ≤ B_UV ≤ 1/320 | CONDITIONAL(X3) | X3 | `protocol/RESEARCH-LOG.md` (D248, D251) | Refuter prototype 0.65–0.72 |
| R11 | Theorem C: Für β ≤ 4.3·10⁻⁴ und L ≥ 8 ist D_eff ≤ 27/16384, und die Transferlücke ist ≥ 0.80 | CONDITIONAL(X4) | R4, X4 | `formal/YM001/ResidualCert.lean`, `protocol/RESEARCH-LOG.md` (D265) | Lean-Arithmetik; KP-Anwendung EXTERN |
| R12 | Gruppenblinder No-go: Jedes Argument, das nur Kettenregel, Haar/Gauß, Charakterpositivität, RP und Eichfixierung benutzt, liefert T1 nicht, weil Maxwell D ≥ 0.0219 > 1/160 hat | CONDITIONAL(R13) | R13 | `formal/YM001/RelEntropy.lean` (`maxwell_excludes`), `protocol/RESEARCH-LOG.md` (D264 §4) | Lean-Kernel für die Implikation |
| R13 | Maxwell-Kontrolle D263-CTRL: 1 − P ≥ 0.02192 für jedes L | VERIFIED | | `protocol/RESEARCH-LOG.md` Z. 8771–8775, 8814; `REGISTER.md` D263-CTRL (BEWIESEN); `formal/YM001/RelEntropy.lean` (`maxwell_excludes`, Folgerung) | Nachrechnung 2026-12-18. Analytisch: sin x ≤ x und arcsinh x < x ⇒ Lω < 2π; x/(1+x) monoton ⇒ 1 − P ≥ 12e^{−2π}/(1+12e^{−2π}) = 0.021918. Numerisch: max_{2≤L≤10⁵} Lω = 6.2831853051 < 2π. Dazu der D263-R-Korrekturpass. Nicht nachgerechnet: die Aussage, dass die Nullmoden-Sektoren die Ablehnung nur erhöhen |
| R14 | Referenzvergleich ⇔ Zielübertragung: \|16A_L − A_{2L}\| ≤ 17·max\|a_r\|, Gleichheit erreichbar. Maxwell erzwingt Toleranz > 1/12000 | VERIFIED | | `formal/YM001/ReferenceTransfer.lean` | Lean-Kernel, 2026-12-18 |
| R15 | Δ₂(n;β) = 96n⁴∫₀^β(u_n − u_{2n})dβ′ exakt (Z(0) = 1). Dublette: D178 | VERIFIED | R1 | `manuscript/YM-FINAL-PROOF.md` (RECON-D18), `protocol/RESEARCH-LOG.md` (D178) | Refuter 0.88, 2026-12-11 |
| R16 | Gleichmäßige Lücke und summierbare Thermik erzwingen keine Konvergenz | VERIFIED | | `formal/YM001/Recombination.lean` (`marked_not_from_gap`) | Lean-Kernel |
| R17 | Lemma 5.3 für unbeschränkte Felder der Konstruktion (Rate m_*/2), in der in Lean benutzten Form `hL53`. Präzisiert 2026-12-18: (i) auf jedem festen Gitter (F beschränkte Funktion der Linkvariablen, ‖F‖ ~ a^{−k}; Transfermatrix ≥ 0, spurklasse) gelten (a)–(d); (ii) die Form `hL53` braucht zusätzlich eine in N und p gleichmäßige Schranke B(F,t) für C_L und Z_L·M_{4,L} | CONDITIONAL(X1) | R4, R1, X1 | `protocol/second-checks/2026-12-18_R17_lemma53_codex.md`, `manuscript/YM-FINAL-PROOF.md` Z. 117–140, `formal/YM001/TheoremAChain.lean` Z. 165–166, 193–197 | Zweitprüfung: Codex (read-only), 2026-12-18. Rechenschritte (a)–(d): prototype 0.94, gültig unter Spur- und Bereichsannahmen. Diese sind auf festem Gitter erfüllt (F beschränkt, RECON-D20); Quellabgleich 2026-12-18, Konfidenz 0.85. Gleichmäßiges B ist in Lean Hypothese („the moment bound is what `Converges` gives“, also X1). Codex-„kill“ betrifft nur die Manuskriptfassung „PROVED für unbeschränktes F“ ohne benannte Annahmen |
| R18 | (R1)∧(R2) vom 10.12. ⇒ volumengleichmäßige Lücke | NEGATIVE | | `formal/YM001/FinalChain.lean` (`cex_R1`, `cex_R2`), `manuscript/YM-FINAL-PROOF.md` §12 | Owner-Gegenbeispiel, Lean |
| R19 | RECON-D17: Vakuumnorm und Clustering im iterierten Limes für t ≥ t₀ | CONDITIONAL(T1, X1) | T1, X1 | `manuscript/YM-FINAL-PROOF.md` (Addendum RECON D16–D19) | Refuter 0.80. Zweitprüfung Codex 2026-12-18: research 0.90 (Darstellungslücken, s. Log); von Hand geschlossen, Schließungen nicht erneut unabhängig geprüft. Datei `protocol/second-checks/2026-12-18_R19_codex.md` |
| R20 | RECON-D19: Phasenkollaps, eine Phase, Spektrum ⊆ {0} ∪ [μ,∞), Wightman-Lücke ≥ μ. Kern (stetiges A mit ∫A² = (∫A)² auf kompaktem Raum mit vollem Träger ist konstant) in Lean | CONDITIONAL(T1, X1, R19) | R19, R21, R22, X1 | `formal/YM001/PhaseCollapse.lean` (`collapse`, RECON-LEAN-PC, Build PASS 2026-12-17), `manuscript/YM-FINAL-PROOF.md` (RECON-D19, Addendum D20–D22) | Lean-Kernel für den Kern; Refuter 0.60 (2026-12-11) betraf den Stand vor (B-ch)/(E1-tok)-Schluss. Zweitprüfung Codex 2026-12-18: prototype 0.78 (Darstellungslücken, s. Log); von Hand geschlossen, Schließungen nicht erneut unabhängig geprüft. Datei `protocol/second-checks/2026-12-18_R20_codex.md` |
| R21 | RECON-D22 (E1-tok): Tokenabschluss unter Spiegelung und Konjugation: Quell-Lemmata reality/oriented/real_eval/token_adjoint + G_{θ̄F} = G* | VERIFIED | R1 | `REGISTER.md` (RECON-D22-E1TOK BEWIESEN), `manuscript/YM-FINAL-PROOF.md` Z. 351, `protocol/RESEARCH-LOG.md` (D295: „der Punkt war BEWIESEN in D22“) | D22-Reparatur 2026-12-11, D295-Abgleich |
| R22 | (B-ch): correlation(some i) = useAt(ensemble i) = Gram/Halbgruppe der Kammer i (Aussage über den Quellcode) | VERIFIED | | `REGISTER.md` (RECON-BCH BEWIESEN), `manuscript/YM-FINAL-PROOF.md` Z. 350 | Refuter 0.80, 2026-12-11 |
| R23 | Tok-YM-Labels: Labelraum = eichinvariante lokale Polynome in D^kF (Fock–Schwinger, Bijektion, Resteichung) | VERIFIED | | `REGISTER.md` (RECON-D22-LABELS BEWIESEN) | D22.1, 2026-12-11 |
| R24 | Perturbative Anti-Abschirmung (Ebene P): bilinearer Spin-Kanal, Netto-Koeffizient −11/(12π²) je ln(Bandverhältnis) für SU(2); allgemein ∝ C_A > 0, U(1): 0, 5D: kein Log. Nur Gauß-/Einschleifen-Niveau; keine Aussage bei ḡ² = O(1) | VERIFIED | | `protocol/RESEARCH-LOG.md` (D260 §2–§4), `code/d260/bil.rs` | Refuter 0.92 (2026-12-13); C_A-Verallgemeinerung EXTERN |
| R25 | ODE-Gegenbeispiel: dy/ds = −κ(1 − e^{−y}), y = β − β_c, stimmt in jeder Ordnung Störungstheorie mit der Einschleifen-Drift überein und hat trotzdem den Fixpunkt β_c. Perturbative Anti-Abschirmung (R24, alle Ordnungen) schließt also keinen IR-Fixpunkt aus | VERIFIED | | `protocol/RESEARCH-LOG.md` Z. 3947–3950 | Owner-Vorschlag, von Hand geprüft 2026-12-12 |
| R26 | V6-Implikation: Gilt je RG-Schritt R_k ≤ (1−η)κ log b_k, so β_n ≤ β̄ − ηκΣ_k log b_k. Für U(1)/Z_q ist κ = 0, der Vordersatz also unmöglich. Nur sinnvoll mit physikalisch definierter Kopplung (Z. 3954 (a)). Der Vordersatz (Ebene N) ist unbewiesen | VERIFIED | | `protocol/RESEARCH-LOG.md` Z. 3951–3955 | von Hand 2026-12-12 (triviale Summation) |
| R27 | Spin-2-Zeuge (Implikation): Ist der IR-Grenzwert (Konvergenz der reskalierten Korrelationen) eine unitäre nichttriviale CFT, dann r⁸G₁₂(r) → C_T^IR/2 > 0. Kontraposition: r⁸G₁₂ → 0 schließt jede nichttriviale IR-CFT aus. Strikt schwächer als die Lücke; Maxwell besteht den U(1)-Test korrekt nicht | VERIFIED | | `protocol/RESEARCH-LOG.md` Z. 3933–3942 | von Hand 2026-12-12; C_T-Kalibrierung EXTERN (Osborn–Petkou, aus Erinnerung) |

## 2. Data and numerical evidence

| ID | Test / experiment / analysis | Range or sample covered | Result | Evidence |
|---|---|---|---|---|
| E1 | D141-Modell der Purity-Schwelle | Modell, nicht Wilson | A erfüllbar ab ℓ*√σ ≳ 3.3 | `solver/ym_d141_d4_purity_threshold.rs` |
| E2 | D252-Flussmodell E(e) ≈ σℓ | Modell | ℓ√σ ≥ 3.159 (SU(2)), 3.267 (SU(3)) | `protocol/RESEARCH-LOG.md` (D252 Pkt. 3) |
| E3 | RECON-Startkonstante δ₂ | f64 | 2.02·10⁻³; überholt durch R3 (1/160, zertifiziert) | `protocol/RESEARCH-LOG.md` (Z. 841) |
| E4 | D294-Torelon-Spektren | kleine Gitter | Flusslücken-Notwendigkeit konsistent | `solver/ym_d294_torelon` |
| E5 | Ebene N (vermutet): monoton wachsende physikalische Kopplung ḡ²(L) ohne IR-Fixpunkt | SF-Kopplung SU(2)/SU(3), Literatur | stützt ¬IR-Fixpunkt; kein Beweis | `protocol/RESEARCH-LOG.md` Z. 3957 (d) — EXTERN aus Erinnerung, nicht nachgeprüft |

## 3. Open targets (ranked)

| ID | Target statement | Would give | Depends on | Why hard / barrier |
|---|---|---|---|---|
| T1 | 4D-Wilson, G kompakt einfach, Trajektorie β(a) → ∞: ∃ℓ₀ ∃L₀(a) mit a·L₀ ≤ ℓ₀, sodass für alle kleinen a gilt: 16 log Z(L₀⁴) − log Z((2L₀)⁴) < 1/160. Äquivalent (R8): endlichvolumige Lücke auf Skala ℓ₀ gleichmäßig in a. Nach R15: Integral über den Crossover-Abschnitt. Frühere Namen: OBL-1/OBL-Ω, ~~H_start^it~~ [2026-12-18: H_start^it ist nach D297-R eine andere Bedingung (RECON-Route) und kein Name von T1; für R7 nicht gebraucht, siehe Log], A, R3, O-1, R3entry. **Kopplung und Quantoren (2026-12-18; nur dokumentiert, Aussage unverändert, nicht verschärft):** In der Konstruktion (X1) ist β = C.beta N p = `C.path.β N p N` (YM/Source/Construction.lean:38) mit a = a_N. β darf vom Volumenindex p abhängen; fixiert ist nur β/log(1/a) → slope, gleichmäßig in p (ChallengeSpec.lean:13–14). Für jedes feste p ist a ↦ C.beta N p eine Trajektorie im Sinne von T1. Die Kette zu R7 wendet T1 auf diese Trajektorien an, in der Lean-Form `R3entry`: für jedes p, schließlich in N, rectDefect(Z N p, L0 N p) + BUV N p < 1/160 mit a_N·L0 N p ≤ ℓ₀. Gebraucht wird das nach D17 nur für schließlich alle p entlang `volumeOrder`. Ist β von p unabhängig, fallen beide Formen zusammen. Ist β von p abhängig, ist T1 für jede dieser Trajektorien zu zeigen; das ist dieselbe Aussage, mehrfach angewandt, keine stärkere | R7 (mit X1, X2) | R1 | B1, B2, B3, B4 |
| X1 | OpenAI-YM-Konstruktion @3456e5e korrekt: Wightman-QFT für jede einfache kompakte G | Existenzteil | | EXTERN; Lean-Rebuild durch Dritte; Gutachter: „do not fully understand the proof yet“. Vom Owner als Grundlage akzeptiert |
| X2 | ~~(Tok-YM) als eigene Lücke~~ (2026-12-18 korrigiert: Label-Teil BEWIESEN = R23; der Rest `Sound.projects`/`Makes.calibrated` ist Teil der Quellkorrektheit X1, keine zusätzliche Voraussetzung) | — | X1 | in X1 enthalten |
| X3 | Kernexaktheit und Manuskriptlemmata 11.12–13.19 der Konstruktion | R9, R10 | X1 | EXTERN; nur für die Stufe-0-Route nötig, nicht für R7 |
| X4 | Kotecký–Preiss-Konvergenz in der D265-Anwendung | R11 | | EXTERN; nur für Theorem C nötig, nicht für R7 |

## 4. Routes tried

| ID | Date | Route (one line) | Outcome | Stops at (barrier or step) | Evidence | Reopen only if |
|---|---|---|---|---|---|---|
| X01 | 2026-12-03 | Baum-Routen T001–T078: Dobrushin, Spaltenfaktorisierung, Witten-Laplace, KS-Form, Holonomie-Blocking | FAILED | B2 (Maxwell/U(1)-Gegenzeugen), Gegenzeugen je Route | `manuscript/YM-FINAL-PROOF.md` §8 | eine Route mit nichtabelscher Eingabe, die die Gegenzeugen umgeht |
| X02 | 2026-12-10 | (R1) + (R2): Mischung plus Cutoff-Vergleich | FAILED | Volumen-Gegenbeispiel (R18) | `manuscript/YM-FINAL-PROOF.md` §12 | — (durch R4 ersetzt) |
| X03 | 2026-12-11 | RECON-Routen zu H_start^it: ZF-B, UB, UB-SPEC, AN, FLUX-M, MIXED-FS, HSEED, anisotrop | SUPERSEDED | alle ⇔ T1 (gleiche Größe Δ₂); D26-NOGO bei Koexistenz | `manuscript/YM-FINAL-PROOF.md` (RECON D23–D30) | Eingabe gegen B1 |
| X04 | 2026-12-12 | R3-Ausschlussliste D156–D175: Stufe-0-Quotient, SDP f_L, endliche Gruppen, KL, Zentrumsfluss, Twist-Mittelung, Pfadkollision, Einteilchenbild | FAILED | B2, B4 | `protocol/R3-EXCLUSIONS.md` | Vorfilter D174 bestanden |
| X05 | 2026-12-13 | D253–D259: O-cross/O-ext, R3-X, Kommutator-Tal, H-hol, nullstellenfreier Korridor, lineare Scores | FAILED (Realisierung) | B1, B4; Owner: Mechanismen nicht ausgeschlossen | `protocol/R3-EXCLUSIONS.md` (D256–D259) | nichtabelsche Kompensation konkret |
| X06 | 2026-12-13 | D260–D262: bilineare Fluktuation, kollektive Tensorkontraktion, Farbdekohärenz | SUPERSEDED | war INCONCLUSIVE; 2026-12-18: D261 wiederholt T171–T181 (06./07.12.), Rest = T1 (siehe Log) | `protocol/RESEARCH-LOG.md` (D260–D262) | Kontraktionsschranke, die die Entropie 7^n schlägt |
| X07 | 2026-12-13/14 | D263/D264: gewichtete Rekursion, Relativentropie | PARTIAL | Kette gelöst (R3); Eintritt an B2 (R12) | `formal/YM001/WeightedGrover.lean`, `formal/YM001/RelEntropy.lean` | — |
| X08 | 2026-12-14 | D265–D267: Starkkopplungsstart und Übertrag zur schwachen Kopplung | FAILED | B1: Regime β ≤ 4.3·10⁻⁴ gegen Trajektorie β → ∞ | `protocol/RESEARCH-LOG.md` (D265–D267) | Kontrolle durch den Crossover |
| X09 | 2026-12-14 | D268/D269: exakte Renormierungsbrücke (M1′) | FAILED | Gate-Abbruch; (M1′) nur hinreichend | `protocol/RESEARCH-LOG.md` (D268, D269) | — |
| X10 | 2026-12-17 | D271: Anpassungsbudget, χ² ≤ 1/144000000 | FAILED | χ² = (r−1)² + r²χ²; Produktmaß-Gegenbeispiel; Anpassung ⇔ Ziel (R14) | `protocol/RESEARCH-LOG.md` (D271, Owner-Nachtrag 12-18) | — |
| X11 | 2026-12-17 | D282: Wickel-Clusterschwanz | PARTIAL | nur Starkkopplungs-/Cluster-Regime | `formal/YM001/D282Winding.lean` | Clusterschranke im O(1)-Fenster |
| X12 | 2026-12-17 | D289–D294: Literatur, endliches Modell, RG-Femtobox, 4D aus 3D, Fluss | FAILED | D291 widerlegt; D292 Umbenennung/widerlegt; D293 falsifiziert | `protocol/RESEARCH-LOG.md` (D289–D294) | — |
| X13 | 2026-12-18 | D297–D302: DS-Äquivalenz, Wärmespur-Audit, Kartenüberlappungen, Grenzflächenenergie | FAILED | Grenzflächenenergie notwendig, nicht hinreichend; alles endet in R3-X | `formal/YM001/InterfaceEnergy.lean`, `protocol/RESEARCH-LOG.md` (D297–D302) | — |
| X14 | 2026-12-18 | D303/D304: RG-Historie, Referenzvergleich zur Starkkopplung | FAILED | B3 (R14); β > 1/2 auf jeder Stufe | `formal/YM001/RGHistoryEntry.lean`, `formal/YM001/ReferenceTransfer.lean` | — |

## 5. Barriers

| Barrier | What it says | Routes that hit it |
|---|---|---|
| B1 Crossover | Keine Kontrolle des Wilson-Maßes bei effektiver Kopplung O(1) auf physikalischer Skala, gleichmäßig in a. Bałaban gilt nur bei kleiner laufender Kopplung, Cluster/KP nur bei kleinem β. Die Konstruktion macht oberhalb der Einheitsskala keinen RG-Schritt | X03, X05, X06, X08, X11, X12 |
| B2 Gruppenblindheit | Eingaben, die auch für Maxwell/U(1) gelten, können T1 nicht liefern (R12) | X01, X04, X07, X13 |
| B3 Äquivalenzfalle | Jede Umformulierung des Eintritts (Stufe-0-Aufteilung R9, Referenzvergleich R14, Anpassung X10) ist äquivalent zu T1. Umbenennung ist kein Fortschritt | X09, X10, X14 |
| B4 Extensiver Fehler | Getrennte Schranken an f_L haben Fehler ∝ L³; gebraucht wird absolute Genauigkeit ~10⁻⁴ | X04, X05 |

## 6. Stop rules

Vorschlag; Bestätigung durch den Owner steht aus.

- **Budget:** vom Owner festzulegen.
- **Stop or pivot when:**
  - Eine neue Route auf T1 beginnt nur mit Ideenkarte und Unterschiedserklärung. Diese muss benennen, welche **nichtabelsche Infrarot-Eingabe** B1 und B2 überwindet. Ohne sie wird nicht gestartet, und das wird dem Owner offen gesagt.
  - Stoppen zwei Routen hintereinander an derselben Barriere, gilt Stopp und Owner-Entscheid.
  - Keine neuen Namen für T1.
- **Review date:** vom Owner festzulegen.

## 7. Log

- 2026-12-18:
  - Ledger nach Skill `dead-end-ledger` angelegt und aus Log, Register, Manuskripten und Lean nachgetragen. Keine neue Rechnung.
  - Dubletten: RECON-D7 = R3; RECON-D9 = R8; RECON-D16 = R4; RECON-D18 = D178 = R15.
  - Alle Eintrittsnamen bezeichnen T1.
  - Korrektur nach Owner-Einwand: Die Brücken R20/R21 als „ungeprüft“ und X2 als eigene Voraussetzung zu führen, war falsch. Belege: PhaseCollapse.lean (Build PASS), REGISTER RECON-D22-E1TOK/RECON-BCH/RECON-D22-LABELS = BEWIESEN, D295. Neu eingetragen: R22, R23.
  - Statuszeile korrigiert (Owner): Theorem A wird als bedingt bewiesen (T1 ⇒ Theorem A) geführt, nicht als „nicht bewiesen“. Unbedingt offen ist nur T1.
  - Gemeinsame Auswertung D256–D261 auf T1 (Owner-Auftrag, keine neue D-Nummer, nur Lektüre von `protocol/RESEARCH-LOG.md` Z. 7772–8491 und `protocol/R3-EXCLUSIONS.md`):
    - COMPOSE ergibt keine Kontrolle von T1; kein Ziel entlastet, T1 unverändert.
    - D260 (Spin-Kanal −11/(12π²), Maxwell 0) und D261 (Schur-Faktor ⟨1/d⟩_t ≈ √(2/(πt)), U(1) d = 1) sind gruppenspezifisch. Sie sind aber nur in getrennten Entwicklungen kontrolliert: D260 Gauß/schwach, D261 Charakter/stark. Beide treffen sich im Fenster t = O(1), wo keine kontrolliert ist (D261 §3).
    - Brücke über Analytizität (D258) bedingt gescheitert (Kontraposition D258-R 0.8); G₂-Bulk-Übergang EXTERN ungelesen.
    - D257 + R8 (Flussbedingung): Übersetzung, keine Kontrolle (B3).
    - D256: Lokal→Global-Sätze nicht anwendbar (L2 Frustration).
    - Offen innerhalb der sechs, ohne neue Verpflichtung: D260 nächste Probe (kovariante Testfunktion, klärt Hindernis (a)); D261 §4 kollektive Kontraktion (6j, Überlappungen), SU(3)/G₂-Aktivierung.
    - Konfidenz für „die sechs ergeben zusammen T1 nicht“: 0.8. Residuum: nicht ausgewertete kollektive Auslöschung D261 §4.
  - D261 §4 priorisiert (Owner). Wiederverwendungsprüfung vor jedem Angriff (nur Lektüre):
    - Schon behandelt:
      - D262: Dekohärenz 1 − c ≈ 4/t.
      - D263 §2: Donnelly 1/d je kreuzender Kante, flächenexponentiell, nur Teilblock-Zustände.
      - D266: Einzel-Spannflächen; Entropiebarriere β > 3/(2s); U(1)-Kontrolle ⇒ der nichtabelsche Unterschied steckt nicht in Einzelflächen-Gewichten.
      - D267 (O1)–(O3): Fensterkontrolle ist inhaltlich T1.
    - Echter Rest von D261 §4: Auslöschung an Verzweigungen/Überlappungen (6j, mehrere geteilte Links), von D266 nicht behandelt.
    - Pfadprüfung: D261 §4 betrifft das nackte Wilson-Maß bei t = O(1), also nacktes β = O(1). T1 verlangt β(a) → ∞ (D267 §1: Trajektoriengröße = F_k(ḡ²(ℓ₀))). Ein Erfolg am nackten Maß erreicht T1 nur über den Transport zur Trajektorie (B1, wie X08). Die exakte SU(2)-Ein-Link-Form (D261 §2) gilt nur für Wilson-Form.
    - Owner-Entscheid zur Formulierung offen.
  - Option B (Owner) ausgewertet, nur Lektüre (`protocol/RESEARCH-LOG.md` Z. 391–466):
    - Ergebnis: D261 ist eine Wiederholung von T171–T181 (06./07.12.).
    - D261 §1 = T174 (2): ‖P_AP_B‖ = 1/d (Brauer/Weingarten). Gilt für jede Wirkung, reine lineare Algebra.
    - Exakte Blockung mit Haar-Struktur existiert: T171, Wärmekern-Blockung, Satz 112–117.
      - Dort sind Schur-1/d und Fusionskanäle vorhanden; die exakte SU(2)-Ein-Link-Form nicht.
      - Bałaban-Kleinfeld: keine Haar-Struktur. MK: gruppenblind, DO-NOT-RE-ATTACK (Z. 1742).
    - Kollektive Auslöschung (D261 §4) = T174/T175 (DO-NOT-RE-ATTACK „Gap durch Fusionswechsel“). Bei positiven Gewichten kann ein Kanalwechsel den Spektralradius nur erhöhen; Kontraktion ist nur über Vorzeichen möglich (6j, Frobenius–Schur, Weingarten, Ursell).
    - Vorzeichen der geblockten Koeffizienten = Vorzeichen von E_μ[Ψ∘Q], also nichtperturbative Daten auf Skala ℓ₀. Nach T171 Satz 117 gilt: Lücke(μ) ⇔ gleichmäßige Rate von ν_t. Nach T171(E) ist Kleinheit der Koeffizienten kein Lückenkriterium.
    - Rest = T1. Keine Verpflichtung entlastet.
    - Prozessbefund: D261 (13.12.) hat T171–T181 nicht herangezogen, und die Auswertung vom 18.12. hat das zunächst ebenfalls übersehen.
  - Externe Suche zu T1 (Owner-Auftrag), Protokoll: `research_notes/YM O1 Einstieg Literatur/search_2026-12-18_T1_extern.md`.
    - Kein Treffer mit nichtabelscher Kontrolle bei ḡ² = O(1); T1 bleibt RESEARCH.
    - Neu bewertet: arXiv 2606.19362 setzt gleichmäßiges Clustering und Interlacing als Hypothesen voraus und steigt per IFT ein (Einwand E-IFT). 2612.wilson-gauge-haar-mixing liefert ausdrücklich keine Lücke.
    - Bestätigt den Bericht vom 2026-12-17.
  - Befund „Eigenschaft außerhalb aller Negativkontrollen“ (Owner-Auftrag; keine neue Verpflichtung, T1 unverändert). Drei Ebenen streng getrennt:
    - (P) Perturbative Anti-Abschirmung b₀ ∝ C_A > 0 = R24, Gauß-/Einschleifen-Niveau, bewiesen. Diese Eigenschaft fehlt allen Negativkontrollen: U(1) b₀ = 0; 5D irrelevant; starke Kopplung trennt nicht; Gauß-Kontrolle nur Einschleifen.
    - (N) Vermutetes nichtperturbatives RG-Verhalten (monotones ḡ²(L), kein IR-Fixpunkt) = Vordersatz von R26 bzw. E5. Unbewiesen. R25 zeigt: (P) in allen Ordnungen entscheidet (N) nicht.
    - (T) Für T1 nötig ist Δ₂(L₀, β(a)) < 1/160 bei aL₀ ≤ ℓ₀ für alle kleinen a.
      - (P) ⇏ T1 (D267 (O2)).
      - (N) ⇏ T1: große Kopplung ≠ konvergente Starkkopplungsentwicklung (Z. 3955 (b)); Fensterkontrolle ist T1 (D267 (O3)).
      - Umgekehrt T1 ⇒ (über R4–R7) Lücke ⇒ r⁸G₁₂ → 0 exponentiell ⇒ keine nichttriviale IR-CFT (R27). „Kein IR-CFT“ ist also eine Folgerung aus T1, keine Voraussetzung.
  - V6 + Spin-2-Zeuge gemeinsam geprüft: keine unbedingte Information über den IR-Fluss jenseits der Störungstheorie.
    - R26 und R27 sind Implikationen mit unbewiesenen Vordersätzen: (N) bzw. r⁸G₁₂ → 0.
    - Kombiniert ergeben sie nur eine bedingte Fallunterscheidung. Unter den Annahmen „IR-Grenzwert existiert als Konvergenz reskalierter Korrelationen“ und „physikalisch definierte Kopplung“ gilt: IR-Fixpunkt ⇒ IR-CFT ⇒ r⁸G₁₂ ↛ 0. Offen bleiben Drift, gaplose Nicht-CFT-Phase und Gitter-Bulk-Übergang.
    - Kein Fall ist unbedingt ausgeschlossen. Die UV-Seite (r⁸G₁₂ → 6/π⁴ für SU(2)) ist EXTERN und betrifft r → 0.
    - Es gibt keinen C_T-Satz in 4D, also keine Monotonie. Der a-Satz (EXTERN) schließt eine IR-CFT nicht aus.
  - Korrekturen:
    - Log Z. 3956 (c) „is also excluded by the spin-2 witness“ gilt nur, wenn r⁸G₁₂ → 0 bewiesen ist; das erfordert IR-Kontrolle (Z. 3942).
    - Meine Antwort vom 2026-12-18 („durch den Spin-2-Zeugen strukturell ausgeschlossen“) war ebenso zu stark.
    - Ebenfalls zu stark war die Antwort, „monotones Wachsen ohne IR-Fixpunkt“ sei eine Eigenschaft der tatsächlichen Theorie: belegt ist nur (P); (N) ist Vermutung.
  - Beobachtung zum Kontrollsatz (Hypothese, 0.6, nicht gestartet): Es fehlt eine Negativkontrolle „asymptotisch frei, nichtabelsch, 4D, ohne Lücke“, etwa SU(2) mit adjungiertem Higgs in der Coulomb-Phase oder das konforme Fenster (beide mit Materie, EXTERN aus Erinnerung). Ohne sie ist ein Argument, das nur (P) benutzt, ungetestet.
- 2026-12-18 Abgleich der beiden UNVERIFIED-Zeilen gegen REGISTER, Lean und Log (Konsolidierung; keine neue Verpflichtung):
  - R13 hochgestuft auf VERIFIED. Die Zeile stand im Widerspruch zu `REGISTER.md` D263-CTRL (BEWIESEN). Die Nachrechnung ist in der Zeile vermerkt; offen bleibt nur der Nebensatz zu den Nullmoden-Sektoren, und der geht nicht in die Schranke ein.
  - R17 bleibt UNVERIFIED (Lemma 5.3 nur von Hand). Der Geltungsbereich ist jetzt korrekt angegeben: Seit D288 (Lean `theoremA_bounded`) wird R17 für beschränkte Observable nicht gebraucht. Die Ledger-Zeile R7 hat das bisher nicht ausgewiesen; die Anmerkung ist ergänzt.
  - Keine Statusänderung an R7 selbst: Bedingung T1 (mit Grundlage X1) unverändert.
- 2026-12-18 Zweitprüfung R17 (Lemma 5.3, unbeschränkte Felder) durch eine read-only Codex-Instanz (reuse-first §7b). Auftrag und Bericht: `protocol/second-checks/2026-12-18_R17_lemma53_{prompt,codex}.md`.
  - Codex-Befunde:
    - (1) Rechenschritte (a)–(d) korrekt unter Spur- und Bereichsannahmen: prototype 0.94.
    - (2) In der Allgemeinheit „H ≥ 0, e^{−LH} spurklasse, F unbeschränkt“ falsch beweisbar. Gegenbeispiel: H|n⟩ = n|n⟩, F|n⟩ = e^{n²}|n⟩, dann divergieren die Momente. Urteil kill 0.98 für die Formulierung.
    - (3) `hL53` nimmt die verstärkte Folgerung samt einer in N, p gleichmäßigen Schranke B an: prototype 0.97.
    - (4) `lemma53a/b/d` sind nur endliche Spektren bzw. skalare Algebra: confirmed 0.99.
  - Quellabgleich (ich):
    - In der Anwendung ist F auf jedem festen Gitter eine beschränkte Funktion der Linkvariablen auf einer kompakten Gruppe (‖A‖ ~ a^{−k}, Log Z. 9564). Die Transfermatrix ist ≥ 0 und spurklasse (RECON-D20).
    - Damit sind alle Spuren endlich, die Zyklizität gilt für beschränkte Operatoren mit spurklassigem Faktor, und das Codex-Gegenbeispiel (2) ist kein Operator dieses Typs.
    - „Unbeschränkt“ heißt hier „nicht gleichmäßig in a beschränkt“, nicht „unbeschränkter Operator“.
  - Ergebnis: R17 von UNVERIFIED auf CONDITIONAL(X1) präzisiert.
    - (i) Lemma 5.3 auf festem Gitter: zweitgeprüft.
    - (ii) Die Gleichmäßigkeit von B in N, p ist eine Hypothese in Lean (aus `Converges`, also X1). Laut Codex braucht sie zusätzlich Kontrolle von Z_L = 1 + z_L und C_L.
    - Keine neue Verpflichtung: B ist bereits die benannte Hypothese `hL53`/(M-sep), der Status von R7 ist unverändert.
  - Korrektur (sichtbar, Manuskript nicht geändert): `manuscript/YM-FINAL-PROOF.md` Z. 117 „PROVED“ ohne benannte Annahmen ist zu weit. Richtig ist: PROVED für beschränktes F mit spurklassigem e^{−sH}, s > 0 (festes Gitter); die Gleichmäßigkeit liegt in (M-sep). Eine Manuskriptänderung erfolgt nur nach Owner-Freigabe.
- 2026-12-18 Owner-Auftrag ausgeführt: Lemma 5.3 in `manuscript/YM-FINAL-PROOF.md` präzisiert. Die alte Kopfzeile „PROVED“ bleibt durchgestrichen stehen, Aussage, Beweis und Autorschaft sind unverändert. Neu ist der Block „Scope of Lemma 5.3“: (i) festes Gitter PROVED, (ii) in Cutoff gleichmäßige Momentenkontrolle CONDITIONAL auf X1. Sicherungskopie vor der Änderung: Scratchpad `YM-FINAL-PROOF.before-2026-12-18.md`.
  - Prüfung „liefert X1 (M-sep) für die tatsächlichen Observablen?“: Das war bereits in RECON D17.1–D17.2 erledigt (`theory/YM-RECON-001-consolidated-proof-reconstruction-2026-12-11.md` Z. 749–797, Refuter 0.80). Ich habe es nicht neu hergeleitet, nur mit der Lean-Form abgeglichen.
    - Ergebnis: ja, in iterierter Form ∀ᶠ p ∀ᶠ N, für zeitschicht-verschmierte Token-Wörter einschließlich der Krümmungstoken.
      - C, M₄ und M₂ sind Wörter an paarweise verschiedenen Punkten (Abstand ≥ 2ε für jedes t ≥ 0). `Converges` liefert ihre iterierten Limites, also eine Schranke B durch das Supremum der konvergenten Zeilen.
      - Weitere Eingaben, beide schon vorhanden: (E1-tok) = R21, und Z_L beschränkt über die Lückenkette unter T1.
    - Nicht geliefert, aber auch nicht konsumiert: die gemeinsame Form sup_{a,L} (D17.3) und Einfügungen zu scharfer Zeit. Der t = 0-Einwand von Codex betrifft nur solche Einfügungen.
    - Formhinweis: `theoremA_allperiods` verlangt `hL53` für alle p, X1 liefert ∀ᶠ p. Der Abnehmer `Continuum.continuum_core` (Z. 842) braucht nur ∀ᶠ p. ~~Das wird durch Umindizierung p ↦ p + p₁ geschlossen.~~ Korrektur (2026-12-18, selbst gefunden): Ein einziges p₁ reicht nicht, weil L_p > 2(t+ε) gelten muss, p₁ also von t abhängt. Die passende Form ist ∀ F t, ∀ᶠ p, wie in `continuum_core` und `theoremA_bounded`. Der Wrapper `theoremA_allperiods` ist also stärker formuliert, als X1 liefert. Die Behebung ist eine reine Umformulierung des Wrappers (Hypothese auf ∀ᶠ p abschwächen, `Eventually.of_forall` entfällt), keine neue Verpflichtung. Lean ist unverändert; die Entscheidung liegt beim Owner.
  - Statusfolge: R17 bleibt CONDITIONAL(X1), jetzt mit dieser Prüfung als Beleg. R7 ist unverändert.
- 2026-12-18 Lean-Wrapper angepasst (Owner-Freigabe „Okay, dann weiter“). In `formal/YM001/TheoremAChain.lean` ist `hL53` in `theoremA_concrete` und `theoremA_allperiods` von „∀ p, ∀ᶠ N“ auf „∀ᶠ p, ∀ᶠ N“ abgeschwächt, `Eventually.of_forall` entfällt (4 Zeilen).
  - Nachweis:
    - Einzelkompilat gegen die unveränderten Abhängigkeiten in `formal/.build`, keine davon veraltet (Lean 4.35.0, Mathlib `/opt/lean-mathlib`).
    - Exit 0, 70 s, kein `sorry`, keine Warnung.
    - 9/9 `#print axioms` = [propext, Classical.choice, Quot.sound].
  - Log: `protocol/second-checks/2026-12-18_TheoremAChain_build.log`. sha256 der neuen Datei beginnt mit 823db82cf300d3b8; Sicherung der alten Fassung im Scratchpad `TheoremAChain.before-2026-12-18.lean`.
  - Folge: Die Hypothese hat jetzt genau die Form, die X1 nach D17 liefert. R6 bleibt VERIFIED (schwächere Hypothese, gleiche Folgerung), R17 bleibt CONDITIONAL(X1), R7 ist unverändert.
  - Hinweis zum Reproduce-Befehl: `cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH LEAN_PATH=$(lake env printenv LEAN_PATH):<YM-001>/formal/.build lean -o <out>.olean <YM-001>/formal/YM001/TheoremAChain.lean`.
- 2026-12-18 **Elimination von „O-1 ⇒ H_start^it“ für R7** (Owner-Auftrag, mit Prüfung von Trajektorie, Quantoren und Volumenabhängigkeit). Der D297-„nächste Schritt“ (Herleitung O-1 ⇒ H_start^it) wird für die Kette zu Theorem A nicht gebraucht. Er bleibt nur als Frage der älteren RECON-Route stehen.
  - Was D17 (R19) von H_start^it tatsächlich benutzt (Codex-Zweitprüfung Frage 2, confirmed 0.94):
    - eine von N und p unabhängige physikalische Lücke;
    - eine Spurrestschranke z_{L_p}, deren limsup_N für p → ∞ gegen 0 geht;
    - beides nur entlang `volumeOrder` für schließlich alle p und je p für schließlich alle N, bei β = C.beta N p.
    - Keine gemeinsame sup_{a,L}-Schranke, keine Gleichmäßigkeit für alle p.
  - Was `every_period` (Continuum.lean:518) mit den Hypothesen von `theoremA_allperiods` liefert:
    - Lücke: (μ_i/μ₀)^{2L₀} ≤ 15/32, also Lücke ≥ log(32/15)/(2aL₀) ≥ log(32/15)/(2ℓ₀) wegen `hphys`, gleichmäßig.
    - Spurrest: z_n ≤ (15/32)^{2^k} mit 2^k ≥ n/(2L₀) ≥ Λ p → ∞ (`hΛ`, `hΛinf`).
    - Für die Konstruktion gilt n/L₀ ≈ period p/ℓ₀ → ∞ (`periodStrict`).
  - Quantoren: Lean verlangt `R3entry` für jedes p, schließlich in N. Das ist stärker als das, was D17 braucht, und liefert es; `volumeOrder` ist eine Instanziierung k ↦ volumeOrder k. Die Konstanten δ_M bzw. q von D16 sind für D17 unerheblich, denn dort gehen nur Lücke > 0 und z → 0 ein.
  - Trajektorie und Volumen (Codex Frage 3, „kill“ nur für „exakte Übereinstimmung“):
    - In der Quelle ist β = C.beta N p = `C.path.β N p N` (YM/Source/Construction.lean:38) und darf von p abhängen. `WilsonRegularity` fixiert nur β/log(1/a) → slope, gleichmäßig in p (ChallengeSpec.lean:13–14).
    - T1 wird deshalb so gelesen, wie die Lean-Kette ihn seit D286/D287 verbraucht: `R3entry` an den Wilson-Zustandssummen der Konstruktion bei β = C.beta N p, für jeden Volumenindex p, schließlich in N.
    - Das ist keine neue oder stärkere Annahme und keine Umbenennung, sondern die vorhandene Form von T1 in R6/R7. Die Bindung der abstrakten Z N p, L0 N p, n N p an die Wilson-Größen ist wie bisher die Modellidentifikation (R1, `TransferFamily`).
  - Urteil: Für R7 ist die Elimination CONFIRMED, Konfidenz 0.85.
    - Herleitung: Codex bestätigt die Bedarfsliste (0.94), Lean liefert jede Position, und Quantoren und Kopplung sind abgeglichen.
    - Residuum: die Lesart von T1 bei p-abhängigem β. Sie stimmt mit `R3entry` überein, ist aber in der T1-Zeile („Trajektorie β(a)“) nicht ausgeschrieben.
- 2026-12-18 **Zweitprüfungen R19 (D17) und R20 (D19)** durch zwei read-only Codex-Instanzen (reuse-first §7b). Aufträge und Berichte: `protocol/second-checks/2026-12-18_R19_*`, `2026-12-18_R20_*`. Konkrete Abweichungen und ihre Auflösung (von Hand, ohne neue Verpflichtung):
  - (1) Paarweise Verschiedenheit innerhalb eines Wortes (beide Berichte; D17.1 und D19:893).
    - Einwand: Zeitabstand trennt nur die Blöcke.
    - Auflösung (Präzisierung): Die Wörter in D17/D19 sind Token-Wörter, verschmiert mit einem `SeparatedTest` (Träger kompakt in `separated n`, also intern injektiv), dessen Träger in der Zeitschicht [ε, s] liegt.
    - Dann haben die Produkte θF·F, θF·τ_tF, die Vierpunkt-Momente M₄ und die Zweipunkt-Momente M₂ Testfunktionen mit kompaktem Träger in `separated`: intern injektiv durch den Träger von f, zwischen den Blöcken durch Zeitabstände ≥ ε, auch bei t = 0.
    - Das sind genau die Objekte, für die `Converges` und `mixture`/`characterContinuity` (nur auf `separated`) gelten. Der Text von D17/D19 hatte die Klasse nicht ausgeschrieben.
  - (2) D17.2 schreibt |Z_L C_L − V| statt |C_L − V|: harmloser Schreibfehler, denn Z_L C_L − V = R_L ist durch den Wurzelterm aus Lemma 5.3(a) beschränkt (Codex ebenso).
  - (3) Allgemeines t (D17-Refuter (b), Codex: „nicht hergeleitet“).
    - Auflösung: Mit t_N := ⌊t/a_N⌋a_N wird der Rest δ_N < a_N in die Testfunktion verschoben. smear(N,p,v,·) sind stetige lineare Funktionale auf D_K (K kompakt in `separated`), die für jede Testfunktion konvergieren. Nach Banach–Steinhaus sind sie gleichstetig, und mit g_N → g in D_K folgt smear_N(g_N) → row(p)(g).
    - Lemma 5.3 für zwei verschiedene Wörter gilt mit |A_nn|² ≤ (AA*)_nn; das zugehörige Moment ist wieder ein getrenntes Wort.
    - Konfidenz 0.8, von Hand.
  - (4) D17.3, „Satz 166 verbraucht nur die Grenzaussage“: von Codex nicht unabhängig belegt. Für R7 unerheblich, denn die Lean-Kette (R6) verbraucht die iterierten Formen ausdrücklich über `hconvN`, `hconvp` und `hL53`. R19 geht in R20 nur über das Mischungs-Clustering im Limes ein.
  - (5) R20, `collapse` nur für reelles einzelnes A (Codex confirmed 0.98 als Kern). Komplexe Werte gehen über Re/Im, und die Momentgleichheit leitet D19(i) aus dem Clustering her.
    - Verschmiert statt punktweise: Das Varianzargument für A_i(f) über eine abzählbare dichte Menge von f gibt für μ-fast alle i Gleichheit als Distributionen, mit `smooth` je i also punktweise auf `separated`. Danach folgt mit `characterContinuity` und `fullSupport` die Gleichheit für alle i.
    - Messbarkeit: Carathéodory (stetig in i, glatt in x). Majorante: Refuter-Korrektur 2 (Cauchy–Schwarz).
    - Konfidenz 0.75, von Hand.
  - (6) R20 (iii), Lorentz-Schritt (D19:872): „Einteilchenmasse ins Ruhesystem“ reicht als Begründung nicht.
    - Auflösung über den Träger des gemeinsamen Spektralmaßes, das lorentzinvariant ist und im abgeschlossenen Vorwärtskegel liegt: Jedes p ≠ 0 mit p² < μ² lässt sich auf 0 < p⁰ < μ boosten, lichtartige p auf beliebig kleines p⁰ > 0. Das widerspricht spec(P⁰|Ω^⊥) ⊆ [μ, ∞), also gilt supp ⊆ {0} ∪ {p² ≥ μ²}.
    - Damit sind kontinuierliche und lichtartige Anteile erfasst. Das ist ein Standardargument (Spektralbedingung, EXTERN-Lehrbuch).
  - (7) Tokenlabels gegen renormierte Felder (YM-FINAL-PROOF.md:368): Teil von X1, wie bisher.
  - Statusfolge:
    - R19 bleibt CONDITIONAL(T1, X1), R20 bleibt CONDITIONAL(T1, X1, R19); keine Hochstufung.
    - Die Schließungen (1), (3), (5), (6) sind von Hand und nicht erneut unabhängig geprüft.
    - R7 ist unverändert: bedingt bewiesen, T1 ⇒ Theorem A, Grundlage X1. Kein Ergebnis wieder geöffnet, keine neue Verpflichtung.
- 2026-12-18 **Lean-Neubau und transitive Axiomprüfung** (Owner-Auftrag).
  - Veraltet war nur `TheoremAChain` in `formal/.build`. Ersetzt durch das gegen die vorhandenen Abhängigkeiten gebaute Kompilat; das alte `.olean` ist im Scratchpad `old-build-olean/` gesichert.
  - Sauberer Neubau aller 14 im Ledger zitierten Module (WeightedGrover, ResidualCert, D271Budget, TransferGap, Continuum, TheoremAChain, PhaseCollapse, RelEntropy, ReferenceTransfer, FinalChain, D282Winding, InterfaceEnergy, Recombination, RGHistoryEntry) in einem frischen Verzeichnis: 14/14 Exit 0.
  - Ergebnis: 109/109 Axiomzeilen = [propext, Classical.choice, Quot.sound]. 105 stammen aus dem `#print axioms` der Module, 4 aus der Zusatzdatei für `PhaseCollapse.collapse` und `D282.*`, die selbst kein `#print` enthalten.
  - Kein `sorry`, keine `axiom`/`opaque`/`extern`-Deklarationen. Warnungen nur vom Linter.
  - Nachweis: `protocol/second-checks/2026-12-18_axiom_audit.md`.
- 2026-12-18 Status der vier Handkorrekturen an R19/R20 (Log-Eintrag „Zweitprüfungen R19 (D17) und R20 (D19)“, Punkte 1, 3, 5, 6):
  - (K1) Paarweise Verschiedenheit über `SeparatedTest`-Wörter: ERLEDIGT, unabhängige Nachprüfung AUSSTEHEND.
  - (K2) Allgemeines t über Banach–Steinhaus: ERLEDIGT, unabhängige Nachprüfung AUSSTEHEND.
  - (K3) Verschmierter Phasenkollaps (abzählbare dichte Testfamilie, `smooth`, `characterContinuity`, `fullSupport`): ERLEDIGT, unabhängige Nachprüfung AUSSTEHEND.
  - (K4) Lorentz-Schritt über den Träger des gemeinsamen Spektralmaßes: ERLEDIGT, unabhängige Nachprüfung AUSSTEHEND.
  - Nachprüfung: nur diese vier Punkte, durch eine read-only Codex-Instanz (Owner: Codex ist das „Second Brain“), ohne die vollständigen Beweise D17/D19 wieder zu öffnen. Auftrag: `protocol/second-checks/2026-12-18_K1-K4_prompt.md`. Das Ergebnis wird nachgetragen.
