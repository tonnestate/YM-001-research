# Research ledger: Theorem A (Clay, Jaffe–Witten), unbedingt

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4

**Status (2026-12-18):**
- **Theorem A ist bedingt bewiesen: T1 ⇒ Theorem A** (R7; Lean-Kette R3–R6 + geschlossene Brücken R20–R23, auf der vom Owner akzeptierten Grundlage X1). Für die unbedingte Fassung fehlt allein T1.
- Darin enthalten: die Implikation T1 ⇒ gleichmäßige Gitter-Massenlücke m ≥ log(32/15)/ℓ₀ in allen Volumina und im iterierten Kontinuumslimes. Das ist in Lean geprüft (R3–R6).
- Die Brücken zu Theorem A sind geschlossen: Phasenkollaps (R20, Kern in Lean `YM_TONN_PhaseCollapse.YM_TONN_collapse`), Token-Abschluss E1-tok (R21, BEWIESEN D22), (B-ch) (R22, BEWIESEN) und Tok-YM-Labels (R23, BEWIESEN). Theorem A folgt damit aus T1 allein, auf der vom Owner akzeptierten Grundlage X1 (externe Konstruktion).
- Einziges offenes mathematisches Ziel: T1, der endlichvolumige Verdopplungsdefekt auf fester physikalischer Skala, gleichmäßig in a.

Goal: Für jede kompakte einfache G eine nichttriviale 4D-Quanten-Yang–Mills-Theorie (OS/Wightman) mit spec(H) ⊆ {0} ∪ [m,∞), m > 0. Ohne unbewiesene Hypothesen.

Current best: R7, Theorem A bedingt nur auf T1 (Grundlage X1; Lean `formal/YM001/YM_TONN_TheoremAChain.lean`, `formal/YM001/YM_TONN_PhaseCollapse.lean` + Handbrücken R17, R21–R23).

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
| R2 | 2[(Σa²)² − Σa⁴] ≤ [(Σa)² − Σa²]² (a ≥ 0). Verdopplungsschritt 2log S₂ − log S₄ ≤ F(2log S₁ − log S₂) | VERIFIED | | `formal/YM001/YM_TONN_TransferGap.lean` (`YM_TONN_satz25_tsum`, `YM_TONN_one_direction_step`) | Lean-Kernel, Build-Log 2026-12-17 |
| R3 | Aus R1 und D(L₀) ≤ 1/160 folgt 75·D(2^jL₀) ≤ (75·D(L₀))^{2^j}. Dubletten: RECON-D7 (M = 2, Konstanten f64) = D263 = `hstep`. K₂ = 75 und δ₂ = 1/160 sind zertifiziert | VERIFIED | R1, R2 | `formal/YM001/YM_TONN_TransferGap.lean` (`YM_TONN_chain_seq`), `formal/YM001/YM_TONN_WeightedGrover.lean` (`YM_TONN_chain`) | Lean-Kernel, 2026-12-17 |
| R4 | Aus R1 und D(L₀) ≤ 1/160 folgt (μ_k/μ₀)^{L₀} ≤ 15/32 auf jedem Würfel 2^jL₀, also Gitterlücke ≥ log(32/15)/ℓ₀ gleichmäßig in a und L. Jede Periode mit Rate m_*/2. Dubletten: RECON-D16 = R3-Kriterium vom 10.12. = D284/D287 | VERIFIED | R1, R3 | `formal/YM001/YM_TONN_TheoremAChain.lean` (`YM_TONN_uniform_physical_gap`, `YM_TONN_theoremA_allperiods`) | Lean-Kernel, 2026-12-17/18 |
| R5 | Halbperioden-Thermik: Σ_{k≥1}(μ_k/μ₀)^{2^jL₀} ≤ e^{(15/32)^{2^j}/75} − 1. Torus↔Vakuum: \|C_per − C_vac\| ≤ 6M²Σ… | VERIFIED | R1, R3 | `formal/YM001/YM_TONN_Continuum.lean` (`YM_TONN_half_period_thermal`, `YM_TONN_bounded_connected_close`) | Lean-Kernel, D295-Neubau 2026-12-18 |
| R6 | `YM_TONN_theoremA_bounded`/`YM_TONN_theoremA_allperiods`: R1, Eintritt, Konvergenz, Laplace-Form, OS ⇒ ν_F([0,m_*)) = 0, P = 0 | VERIFIED | R1, R4, R5 | `formal/YM001/YM_TONN_TheoremAChain.lean` | Lean-Kernel, D295 (74 Axiomzeilen, alle Standard) |
| R7 | Theorem A für die Felder der Konstruktion mit m ≥ log(32/15)/(2ℓ₀) | CONDITIONAL(T1, X1, R17, R20) | R6, T1, X1, R17, R20, R21 | `manuscript/YM-001-GESAMTFASSUNG-2026-12-18.md` §2–§3 | nicht unabhängig geprüft als Ganzes. Die Abhängigkeit von R17 besteht nur für unbeschränkte Felder; für beschränkte Observable trägt `YM_TONN_theoremA_bounded` (R6). ~~**Übernommen aus R20: K3 ist ein unverifizierter Beweisschritt** (2026-12-18), bis zur unabhängigen Nachprüfung~~ [aufgehoben 2026-12-18: K3 zweitgeprüft, siehe Log] |
| R8 | Zweiseitenschranke: log(1+2ε₁/(1+ε₁²)) ≤ −log P ≤ 2log(1+ε₁). Folglich ist D₄ klein genau dann, wenn die angeregten Gewichte der vier Boxen klein sind (Faktor ≈ 2). Satz R3-F (notwendige Flussbedingung). Dublette: RECON-D9 | VERIFIED | R1 | `protocol/RESEARCH-LOG.md` (D252 Pkt. 2–3) | Refuter 2026-12-13 (confirmed mit Korrekturen) |
| R9 | R3-0: 16 log J_L − log J_{2L} = D₄^W − Σ_mΔ_m exakt | CONDITIONAL(X3) | X3 | `protocol/RESEARCH-LOG.md` (D252 Pkt. 1) | Refuter 2026-12-13 confirmed relativ X3 |
| R10 | UV-Anteil: \|Σ_mΔ_m\| ≤ B_UV ≤ 1/320 | CONDITIONAL(X3) | X3 | `protocol/RESEARCH-LOG.md` (D248, D251) | Refuter prototype 0.65–0.72 |
| R11 | Theorem C: Für β ≤ 4.3·10⁻⁴ und L ≥ 8 ist D_eff ≤ 27/16384, und die Transferlücke ist ≥ 0.80 | CONDITIONAL(X4) | R4, X4 | `formal/YM001/YM_TONN_ResidualCert.lean`, `protocol/RESEARCH-LOG.md` (D265) | Lean-Arithmetik; KP-Anwendung EXTERN |
| R12 | Gruppenblinder No-go: Jedes Argument, das nur Kettenregel, Haar/Gauß, Charakterpositivität, RP und Eichfixierung benutzt, liefert T1 nicht, weil Maxwell D ≥ 0.0219 > 1/160 hat | CONDITIONAL(R13) | R13 | `formal/YM001/YM_TONN_RelEntropy.lean` (`YM_TONN_maxwell_excludes`), `protocol/RESEARCH-LOG.md` (D264 §4) | Lean-Kernel für die Implikation |
| R13 | Maxwell-Kontrolle D263-CTRL: 1 − P ≥ 0.02192 für jedes L | VERIFIED | | `protocol/RESEARCH-LOG.md` Z. 8771–8775, 8814; `REGISTER.md` D263-CTRL (BEWIESEN); `formal/YM001/YM_TONN_RelEntropy.lean` (`YM_TONN_maxwell_excludes`, Folgerung) | Nachrechnung 2026-12-18. Analytisch: sin x ≤ x und arcsinh x < x ⇒ Lω < 2π; x/(1+x) monoton ⇒ 1 − P ≥ 12e^{−2π}/(1+12e^{−2π}) = 0.021918. Numerisch: max_{2≤L≤10⁵} Lω = 6.2831853051 < 2π. Dazu der D263-R-Korrekturpass. Nicht nachgerechnet: die Aussage, dass die Nullmoden-Sektoren die Ablehnung nur erhöhen |
| R14 | Referenzvergleich ⇔ Zielübertragung: \|16A_L − A_{2L}\| ≤ 17·max\|a_r\|, Gleichheit erreichbar. Maxwell erzwingt Toleranz > 1/12000 | VERIFIED | | `formal/YM001/YM_TONN_ReferenceTransfer.lean` | Lean-Kernel, 2026-12-18 |
| R15 | Δ₂(n;β) = 96n⁴∫₀^β(u_n − u_{2n})dβ′ exakt (Z(0) = 1). Dublette: D178 | VERIFIED | R1 | `manuscript/YM-FINAL-PROOF.md` (RECON-D18), `protocol/RESEARCH-LOG.md` (D178) | Refuter 0.88, 2026-12-11 |
| R16 | Gleichmäßige Lücke und summierbare Thermik erzwingen keine Konvergenz | VERIFIED | | `formal/YM001/YM_TONN_Recombination.lean` (`YM_TONN_marked_not_from_gap`) | Lean-Kernel |
| R17 | Lemma 5.3 für unbeschränkte Felder der Konstruktion (Rate m_*/2), in der in Lean benutzten Form `hL53`. Präzisiert 2026-12-18: (i) auf jedem festen Gitter (F beschränkte Funktion der Linkvariablen, ‖F‖ ~ a^{−k}; Transfermatrix ≥ 0, spurklasse) gelten (a)–(d); (ii) die Form `hL53` braucht zusätzlich eine in N und p gleichmäßige Schranke B(F,t) für C_L und Z_L·M_{4,L} | CONDITIONAL(X1) | R4, R1, X1 | `protocol/second-checks/2026-12-18_R17_lemma53_codex.md`, `manuscript/YM-FINAL-PROOF.md` Z. 117–140, `formal/YM001/YM_TONN_TheoremAChain.lean` Z. 165–166, 193–197 | Zweitprüfung: Codex (read-only), 2026-12-18. Rechenschritte (a)–(d): prototype 0.94, gültig unter Spur- und Bereichsannahmen. Diese sind auf festem Gitter erfüllt (F beschränkt, RECON-D20); Quellabgleich 2026-12-18, Konfidenz 0.85. Gleichmäßiges B ist in Lean Hypothese („the moment bound is what `Converges` gives“, also X1). Codex-„kill“ betrifft nur die Manuskriptfassung „PROVED für unbeschränktes F“ ohne benannte Annahmen |
| R18 | (R1)∧(R2) vom 10.12. ⇒ volumengleichmäßige Lücke | NEGATIVE | | `formal/YM001/YM_TONN_FinalChain.lean` (`YM_TONN_cex_R1`, `YM_TONN_cex_R2`), `manuscript/YM-FINAL-PROOF.md` §12 | Owner-Gegenbeispiel, Lean |
| R19 | RECON-D17: Vakuumnorm und Clustering im iterierten Limes für t ≥ t₀ | CONDITIONAL(T1, X1) | T1, X1 | `manuscript/YM-FINAL-PROOF.md` (Addendum RECON D16–D19) | Refuter 0.80. Zweitprüfung Codex 2026-12-18: research 0.90 (Darstellungslücken, s. Log); von Hand geschlossen, Schließungen nicht erneut unabhängig geprüft. Datei `protocol/second-checks/2026-12-18_R19_codex.md` |
| R20 | RECON-D19: Phasenkollaps, eine Phase, Spektrum ⊆ {0} ∪ [μ,∞), Wightman-Lücke ≥ μ. Kern (stetiges A mit ∫A² = (∫A)² auf kompaktem Raum mit vollem Träger ist konstant) in Lean | CONDITIONAL(T1, X1, R19) | R19, R21, R22, X1 | `formal/YM001/YM_TONN_PhaseCollapse.lean` (`YM_TONN_collapse`, RECON-LEAN-PC, Build PASS 2026-12-17), `manuscript/YM-FINAL-PROOF.md` (RECON-D19, Addendum D20–D22) | Lean-Kernel für den Kern; Refuter 0.60 (2026-12-11) betraf den Stand vor (B-ch)/(E1-tok)-Schluss. Zweitprüfung Codex 2026-12-18: prototype 0.78 (Darstellungslücken, s. Log); von Hand geschlossen, Schließungen nicht erneut unabhängig geprüft. Datei `protocol/second-checks/2026-12-18_R20_codex.md`. ~~**K3 (verschmierte Mischungsidentität in D19(i)) ist ein UNVERIFIZIERTER Beweisschritt dieser Brücke** (2026-12-18).~~ [2026-12-18, später: K3 zweitgeprüft, Codex prototype 0.86; beide Bedingungen an der Quelle erfüllt; siehe Log.] Herleitung aus X1: `protocol/second-checks/2026-12-18_K3_derivation.md`; unabhängige Nachprüfung ausstehend. Keine neue eigenständige Verpflichtung |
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
| X1 | OpenAI-YM-Konstruktion @3456e5e korrekt: Wightman-QFT für jede einfache kompakte G | Existenzteil | | EXTERN; Lean-Rebuild durch Dritte; Gutachter: „do not fully understand the proof yet“. Vom Owner als Grundlage akzeptiert Ergänzung 2026-12-18: Komitee-Bewertung gelesen (ZITAT: yang-mills-group/YM `docs/assessment-1.pdf`, Release 10.11.2026, Summary, §1, §2, §8; Ankündigung: KITP „3rd Statement“ 9.11.2026). Bestätigt: Wightman-QFT als Skalenlimes der 4D-Wilson-Theorie für jede einfache kompakte G; clean rebuild, Axiom-Audit und Comparator bestanden. Nicht bewiesen laut Komitee: Eindeutigkeit des Unendlichvolumen-Limes (nur Teilfolgen) und des Vakuums (Phasenzerlegung), Massenlücke („no evidence for or against“). Open Question 3 dort = gleichmäßige Massenlücke = unser T1-Ziel. Das Gutachterzitat stammt aus diesem Dokument. Revision geprüft: 3456e5e = „Import original October 28 OpenAI Yang-Mills submission“ in yang-mills-group/OpenAI-YM-20261028 (`gh api`). Status unverändert EXTERN, Owner-Grundlage. |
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
| X07 | 2026-12-13/14 | D263/D264: gewichtete Rekursion, Relativentropie | PARTIAL | Kette gelöst (R3); Eintritt an B2 (R12) | `formal/YM001/YM_TONN_WeightedGrover.lean`, `formal/YM001/YM_TONN_RelEntropy.lean` | — |
| X08 | 2026-12-14 | D265–D267: Starkkopplungsstart und Übertrag zur schwachen Kopplung | FAILED | B1: Regime β ≤ 4.3·10⁻⁴ gegen Trajektorie β → ∞ | `protocol/RESEARCH-LOG.md` (D265–D267) | Kontrolle durch den Crossover |
| X09 | 2026-12-14 | D268/D269: exakte Renormierungsbrücke (M1′) | FAILED | Gate-Abbruch; (M1′) nur hinreichend | `protocol/RESEARCH-LOG.md` (D268, D269) | — |
| X10 | 2026-12-17 | D271: Anpassungsbudget, χ² ≤ 1/144000000 | FAILED | χ² = (r−1)² + r²χ²; Produktmaß-Gegenbeispiel; Anpassung ⇔ Ziel (R14) | `protocol/RESEARCH-LOG.md` (D271, Owner-Nachtrag 12-18) | — |
| X11 | 2026-12-17 | D282: Wickel-Clusterschwanz | PARTIAL | nur Starkkopplungs-/Cluster-Regime | `formal/YM001/YM_TONN_D282Winding.lean` | Clusterschranke im O(1)-Fenster |
| X12 | 2026-12-17 | D289–D294: Literatur, endliches Modell, RG-Femtobox, 4D aus 3D, Fluss | FAILED | D291 widerlegt; D292 Umbenennung/widerlegt; D293 falsifiziert | `protocol/RESEARCH-LOG.md` (D289–D294) | — |
| X13 | 2026-12-18 | D297–D302: DS-Äquivalenz, Wärmespur-Audit, Kartenüberlappungen, Grenzflächenenergie | FAILED | Grenzflächenenergie notwendig, nicht hinreichend; alles endet in R3-X | `formal/YM001/YM_TONN_InterfaceEnergy.lean`, `protocol/RESEARCH-LOG.md` (D297–D302) | — |
| X14 | 2026-12-18 | D303/D304: RG-Historie, Referenzvergleich zur Starkkopplung | FAILED | B3 (R14); β > 1/2 auf jeder Stufe | `formal/YM001/YM_TONN_RGHistoryEntry.lean`, `formal/YM001/YM_TONN_ReferenceTransfer.lean` | — |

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
  - Korrektur nach Owner-Einwand: Die Brücken R20/R21 als „ungeprüft“ und X2 als eigene Voraussetzung zu führen, war falsch. Belege: YM_TONN_PhaseCollapse.lean (Build PASS), REGISTER RECON-D22-E1TOK/RECON-BCH/RECON-D22-LABELS = BEWIESEN, D295. Neu eingetragen: R22, R23.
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
  - R17 bleibt UNVERIFIED (Lemma 5.3 nur von Hand). Der Geltungsbereich ist jetzt korrekt angegeben: Seit D288 (Lean `YM_TONN_theoremA_bounded`) wird R17 für beschränkte Observable nicht gebraucht. Die Ledger-Zeile R7 hat das bisher nicht ausgewiesen; die Anmerkung ist ergänzt.
  - Keine Statusänderung an R7 selbst: Bedingung T1 (mit Grundlage X1) unverändert.
- 2026-12-18 Zweitprüfung R17 (Lemma 5.3, unbeschränkte Felder) durch eine read-only Codex-Instanz (reuse-first §7b). Auftrag und Bericht: `protocol/second-checks/2026-12-18_R17_lemma53_{prompt,codex}.md`.
  - Codex-Befunde:
    - (1) Rechenschritte (a)–(d) korrekt unter Spur- und Bereichsannahmen: prototype 0.94.
    - (2) In der Allgemeinheit „H ≥ 0, e^{−LH} spurklasse, F unbeschränkt“ falsch beweisbar. Gegenbeispiel: H|n⟩ = n|n⟩, F|n⟩ = e^{n²}|n⟩, dann divergieren die Momente. Urteil kill 0.98 für die Formulierung.
    - (3) `hL53` nimmt die verstärkte Folgerung samt einer in N, p gleichmäßigen Schranke B an: prototype 0.97.
    - (4) `YM_TONN_lemma53a/b/d` sind nur endliche Spektren bzw. skalare Algebra: confirmed 0.99.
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
    - Formhinweis: `YM_TONN_theoremA_allperiods` verlangt `hL53` für alle p, X1 liefert ∀ᶠ p. Der Abnehmer `YM_TONN_Continuum.YM_TONN_continuum_core` (Z. 842) braucht nur ∀ᶠ p. ~~Das wird durch Umindizierung p ↦ p + p₁ geschlossen.~~ Korrektur (2026-12-18, selbst gefunden): Ein einziges p₁ reicht nicht, weil L_p > 2(t+ε) gelten muss, p₁ also von t abhängt. Die passende Form ist ∀ F t, ∀ᶠ p, wie in `YM_TONN_continuum_core` und `YM_TONN_theoremA_bounded`. Der Wrapper `YM_TONN_theoremA_allperiods` ist also stärker formuliert, als X1 liefert. Die Behebung ist eine reine Umformulierung des Wrappers (Hypothese auf ∀ᶠ p abschwächen, `Eventually.of_forall` entfällt), keine neue Verpflichtung. Lean ist unverändert; die Entscheidung liegt beim Owner.
  - Statusfolge: R17 bleibt CONDITIONAL(X1), jetzt mit dieser Prüfung als Beleg. R7 ist unverändert.
- 2026-12-18 Lean-Wrapper angepasst (Owner-Freigabe „Okay, dann weiter“). In `formal/YM001/YM_TONN_TheoremAChain.lean` ist `hL53` in `YM_TONN_theoremA_concrete` und `YM_TONN_theoremA_allperiods` von „∀ p, ∀ᶠ N“ auf „∀ᶠ p, ∀ᶠ N“ abgeschwächt, `Eventually.of_forall` entfällt (4 Zeilen).
  - Nachweis:
    - Einzelkompilat gegen die unveränderten Abhängigkeiten in `formal/.build`, keine davon veraltet (Lean 4.35.0, Mathlib `/opt/lean-mathlib`).
    - Exit 0, 70 s, kein `sorry`, keine Warnung.
    - 9/9 `#print axioms` = [propext, Classical.choice, Quot.sound].
  - Log: `protocol/second-checks/2026-12-18_TheoremAChain_build.log`. sha256 der neuen Datei beginnt mit 823db82cf300d3b8; Sicherung der alten Fassung im Scratchpad `YM_TONN_TheoremAChain.before-2026-12-18.lean`.
  - Folge: Die Hypothese hat jetzt genau die Form, die X1 nach D17 liefert. R6 bleibt VERIFIED (schwächere Hypothese, gleiche Folgerung), R17 bleibt CONDITIONAL(X1), R7 ist unverändert.
  - Hinweis zum Reproduce-Befehl: `cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH LEAN_PATH=$(lake env printenv LEAN_PATH):<YM-001>/formal/.build lean -o <out>.olean <YM-001>/formal/YM001/YM_TONN_TheoremAChain.lean`.
- 2026-12-18 **Elimination von „O-1 ⇒ H_start^it“ für R7** (Owner-Auftrag, mit Prüfung von Trajektorie, Quantoren und Volumenabhängigkeit). Der D297-„nächste Schritt“ (Herleitung O-1 ⇒ H_start^it) wird für die Kette zu Theorem A nicht gebraucht. Er bleibt nur als Frage der älteren RECON-Route stehen.
  - Was D17 (R19) von H_start^it tatsächlich benutzt (Codex-Zweitprüfung Frage 2, confirmed 0.94):
    - eine von N und p unabhängige physikalische Lücke;
    - eine Spurrestschranke z_{L_p}, deren limsup_N für p → ∞ gegen 0 geht;
    - beides nur entlang `volumeOrder` für schließlich alle p und je p für schließlich alle N, bei β = C.beta N p.
    - Keine gemeinsame sup_{a,L}-Schranke, keine Gleichmäßigkeit für alle p.
  - Was `YM_TONN_every_period` (YM_TONN_Continuum.lean:518) mit den Hypothesen von `YM_TONN_theoremA_allperiods` liefert:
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
  - (5) R20, `YM_TONN_collapse` nur für reelles einzelnes A (Codex confirmed 0.98 als Kern). Komplexe Werte gehen über Re/Im, und die Momentgleichheit leitet D19(i) aus dem Clustering her.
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
  - Ergebnis: 109/109 Axiomzeilen = [propext, Classical.choice, Quot.sound]. 105 stammen aus dem `#print axioms` der Module, 4 aus der Zusatzdatei für `YM_TONN_PhaseCollapse.YM_TONN_collapse` und `YM_TONN_D282.*`, die selbst kein `#print` enthalten.
  - Kein `sorry`, keine `axiom`/`opaque`/`extern`-Deklarationen. Warnungen nur vom Linter.
  - Nachweis: `protocol/second-checks/2026-12-18_axiom_audit.md`.
- 2026-12-18 Status der vier Handkorrekturen an R19/R20 (Log-Eintrag „Zweitprüfungen R19 (D17) und R20 (D19)“, Punkte 1, 3, 5, 6):
  - (K1) Paarweise Verschiedenheit über `SeparatedTest`-Wörter: ERLEDIGT, unabhängige Nachprüfung AUSSTEHEND.
  - (K2) Allgemeines t über Banach–Steinhaus: ERLEDIGT, unabhängige Nachprüfung AUSSTEHEND.
  - (K3) Verschmierter Phasenkollaps (abzählbare dichte Testfamilie, `smooth`, `characterContinuity`, `fullSupport`): ERLEDIGT, unabhängige Nachprüfung AUSSTEHEND.
  - (K4) Lorentz-Schritt über den Träger des gemeinsamen Spektralmaßes: ERLEDIGT, unabhängige Nachprüfung AUSSTEHEND.
  - Nachprüfung: nur diese vier Punkte, durch eine read-only Codex-Instanz (optionales Validierungswerkzeug, hier benutzt, weil die vier Punkte von Hand sind; kein Standardschritt), ohne die vollständigen Beweise D17/D19 wieder zu öffnen. Auftrag: `protocol/second-checks/2026-12-18_K1-K4_prompt.md`. Das Ergebnis wird nachgetragen.
- 2026-12-18 Ergebnis der Nachprüfung K1–K4 (Codex, read-only; `protocol/second-checks/2026-12-18_K1-K4_codex.md`; Gesamturteil research 0.91). Jeder Einwand ist an der Quelle abgeglichen:
  - **K4 Lorentz-Schritt: zweitgeprüft, confirmed 0.96.** Das Argument über den gemeinsamen Spektralträger erfasst auch kontinuierliche und lichtartige Anteile. Vakuumeindeutigkeit ist für die Trägereinschließung nicht nötig; Ω ist lorentzinvariant, die Zerlegung Ω ⊕ Ω^⊥ also invariant. ABGESCHLOSSEN.
  - **K1 Verschiedenheit: Codex „kill“ 0.95 für die Formulierung „für jedes t ≥ 0 auf festem Torus“.** Das ist berechtigt, aber diese Form wird nicht gebraucht. Präzisierung (von Hand):
    - (a) Gebraucht wird K1 nur für festes (F, t) und schließlich alle p, also die Form von `hL53` und `Converges` (∀ᶠ p, `suitable` schließlich). Für großes L_p passen alle vier Blöcke samt Abständen in eine Periode; damit entfällt die Überlappung modulo Periode.
    - (b) t = 0: Der Transfermatrix-Repräsentant ist G = e^{−εH}·W̃, mit dem ε-Abstand auf der Seite der Reflexionsebene. Dann ist G* e^{−tH} G = W̃* e^{−(2ε+t)H} W̃, mit Abstand 2ε + t auch bei t = 0. In M₄ = Tr(e^{−(L−…)H} A²) liegen zwischen aufeinanderfolgenden Blöcken die Abstände 2ε + t bzw. ε′ und der Torusrest; alle sind > 0. Die Zeiten „0, t“ in Lemma 5.3 sind Blockanfänge, keine Einfügungszeiten.
    - Status: PRÄZISIERT, unabhängige Nachprüfung der Präzisierung AUSSTEHEND (optional, nicht gestartet).
  - **K2 Banach–Steinhaus: prototype 0.88, bedingt nur auf K1.** Codex bestätigt Stetigkeit auf D_K, Fréchet und Gleichstetigkeit.
    - Ergänzung zu den drei genannten Bedingungen: K ist eine kompakte Umgebung des Trägers in `separated` (offen), groß genug für alle Verschiebungen δ_N ≤ a_N, für großes N. `suitable` gilt schließlich in p. g_N := θf ⊗ τ_{t_N} f ist selbst die Gittertestfunktion; eine weitere Identifikation ist nicht nötig.
    - Status: mit K1 ERLEDIGT, keine eigene offene Frage.
  - **K3 verschmierter Phasenkollaps: research 0.87. Auflösung: NICHT erreicht.**
    - Die Schritte „abzählbare dichte Familie → distributionelle → punktweise Gleichheit → alle Phasen“ sind bestätigt.
    - Nicht belegt sind die verschmierte Mischungsformel (Fubini über X × K) und die Majorante. Die Quelle gibt `mixture` nur punktweise und `characterContinuity`/`smooth` nur getrennt in i bzw. x. Eine gemeinsame Schranke sup_{i∈X, x∈K} |correlation (some i) a x| < ∞ folgt daraus nicht unmittelbar.
    - Der punktweise Weg scheitert daran, dass D17.2 die Clustering-Schranke nur für verschmierte Wörter gibt (Konstante C_F = S(θF·F), nicht gleichmäßig für f → δ_x).
    - Status: OFFENER TEILSCHRITT im Handbeweis der Brücke R20 (D19(i)). Keine neue Verpflichtung und kein neues Programm; festgehalten, nicht bearbeitet. Ob die Quelle eine gemeinsame Stetigkeit oder Schranke liefert, wurde nicht nachgesehen.
  - Folge für die Status: R19 bleibt CONDITIONAL(T1, X1), gestützt auf K1/K2. R20 bleibt nominell CONDITIONAL(T1, X1, R19), hat aber einen dokumentierten offenen Teilschritt (K3). Ob R20 und damit R7 bis zur Klärung von K3 anders ausgewiesen werden, entscheidet der Owner; ich habe die Status nicht geändert.
- 2026-12-18 **K3 gegen X1 und R17 geprüft** (Owner-Auftrag).
  - Ergebnis: Die verschmierte Mischungsidentität folgt aus X1, ohne gleichmäßige punktweise Schranke in Phase und Ort.
    - Benutzt: die Gram-Positivität je Phase (`Kernel.Gram`, `H.positive`, `nil_norm`, YM/OS/Schwinger.lean:68–88), die Brücke (B-ch), `mixture` punktweise und `characterContinuity`/`smooth`.
    - Rechenschritte: punktweises Cauchy–Schwarz je Phase, Tonelli auf der nichtnegativen Diagonale G_i(y,y), Carathéodory-Messbarkeit, Fubini, dominierte Konvergenz.
  - R17 wird dafür nicht gebraucht: Seine Momentschranken betreffen die Gittermomente der Mischung, nicht die Phasenkorrelationen.
  - Die Annahmen sind nicht verschärft. Herleitung: `protocol/second-checks/2026-12-18_K3_derivation.md`.
  - Status: K3 ist HERGELEITET, bleibt aber bis zur unabhängigen Nachprüfung UNVERIFIZIERT und ist so in R20 und R7 markiert. Keine neue eigenständige Verpflichtung.
- 2026-12-18 **Unabhängige Prüfung von K1′ und K3** (Codex, read-only; Auftrag `protocol/second-checks/2026-12-18_K1prime-K3_prompt.md`, Bericht `..._K1prime-K3_codex.md`).
  - **K3: prototype 0.86.** Codex bestätigt, dass keine gleichmäßige Schranke sup_{i,x} nötig ist. Die Schritte 1–6 tragen: PSD-Kern, Tonelli auf der Diagonale, Carathéodory-Messbarkeit, zweimal Cauchy–Schwarz, Fubini, Majorante aus der Kontraktivität. Zwei Bedingungen hat Codex genannt; beide habe ich an der Quelle geprüft:
    - (a) Jede Phasen-Tabelle ist eine `Hierarchy`: `states (i) : (C.ensemble i).Hierarchy` (YM/Phase/Mixture.lean:141). ERFÜLLT.
    - (b) `at_project` braucht `Symmetric` und `respects`. `retains i d : (C.ensemble i).null d = S.null d` (Mixture.lean:143) gibt `respects` (Lift.lean:20); `Symmetric` folgt aus `laws : Basic ⇒ Symmetric` (D19-Refuter-Korrektur 3, Words.lean:141). Die Identifikation der öffentlichen Korrelation mit der Phasenauswertung ist (B-ch), schon in D19 belegt (Refuter 0.80). ERFÜLLT.
    - Ergebnis: K3 VERIFIZIERT (Zweitprüfung plus Quellabgleich der Bedingungen). Die Markierung „unverifizierter Beweisschritt“ in R20 und R7 ist sichtbar durchgestrichen und aufgehoben.
  - **K1′: prototype 0.82.** Bestätigt sind die Faktorreihenfolge in A² (Abstände 2ε + t, ε′, 2ε + t und der Torusrest), dass t = 0 unkritisch ist, und dass ein großes L_p für festes (F, t, ε′) genügt. Die Trennung innerhalb eines Blocks kommt aus dem Träger von f.
    - Restpunkt laut Codex: Die Gittermomente müssen exakt durch `smear` mit Testfunktionen dargestellt werden, auch bei Gitterrundung.
    - Auflösung (definitorisch, von Hand): `smear N p v t = mesh^{4n} Σ_x t(place x)·finiteMoment N p v x` (PublicWilson.lean:79–81) ist multilinear. Das Gittermoment verschmierter Wörter, mit Zeitverschiebung t_N ∈ a_N ℤ und ε′_N ∈ a_N ℤ, ist daher exakt smear_N(g_N) mit g_N := Tensorprodukt der verschobenen Testfunktionen.
    - Gitterpunkte außerhalb des Trägers, auch koinzidente, haben Gewicht 0. Die Spur der Transfermatrix ist der Torus-Erwartungswert (R1).
    - Wegen g_N → g in D_K (Verschiebung δ_N → 0, gemeinsames kompaktes K ⊂ `separated`) gibt K2 (Banach–Steinhaus) lim_N smear_N(g_N) = row(p)(g). `suitable` gilt schließlich in p.
    - Ergebnis: K1′ zweitgeprüft. Der Restpunkt ist durch die Definition von `smear` und K2 geschlossen; dieser letzte Schritt ist von Hand, aber definitorisch.
  - **Statusfolge:** R19 CONDITIONAL(T1, X1), R20 CONDITIONAL(T1, X1, R19), R7 CONDITIONAL(T1, X1, R17, R20); alle unverändert. Die Brücken R19/R20 haben keinen offenen Teilschritt mehr. Theorem A bleibt bedingt bewiesen: T1 ⇒ Theorem A, auf der Grundlage X1. Keine neue Verpflichtung, keine Verschärfung.
- 2026-12-18 **Register nachgezogen** (Owner: in einer früheren Sitzung vergessen, alles bis auf T1 ist erledigt). In `ledger/registry.json` die 116 noch als OFFEN geführten Knoten geschlossen: TARGET → BEDINGT (T1 ⇒ Theorem A, R7, Grundlage X1), die übrigen 115 → UEBERHOLT (aufgegangen in T1 bzw. erledigt durch R3–R27; Einzelzuordnung nicht geprüft). Alter Status bleibt je Knoten in `status_prev` erhalten, Begründung in `closed`. Neu: Knoten `T1` (OFFEN), einziger offener Knoten. Graph mit `python3 -I graph/build.py` neu gebaut (1055 Knoten; `REGISTER.md` neu, Proofbook +117). Die alte DuckDB-Datei liegt unverändert unter `graph/research_graph.duckdb.bak-2026-12-18-0607`. Keine Statusänderung an Ergebnissen, keine neue Verpflichtung.
- 2026-12-18 **Perspektivwechsel gegen die offizielle Problemstellung** (Owner-Hinweis; ZITAT: Jaffe–Witten, claymath.org/wp-content/uploads/2022/06/yangmills.pdf, per `pdftotext` gelesen: §4 „The Problem“, §5 „Comments“, §6 Anfang, §6.5–6.6). Ergebnisse:
  - Lücke laut §4: H hat kein Spektrum in (0, Δ), zusätzlich m < ∞. Existenz umfasst OS/Wightman sowie lokale Operatoren zu eichinvarianten Polynomen in F, Kurzdistanz-Übereinstimmung mit asymptotischer Freiheit, Stresstensor und OPE (bei X1 laut `theory/YM-T130-…` abgedeckt; nicht erneut geprüft).
  - §5: „the existence of a uniform gap for finite-volume approximations may play a fundamental role“. §6: „no present ideas point the direction to establish the existence of a mass gap that is uniform in the volume“. Das bestätigt: T1 (Lücke auf endlicher Skala, gleichmäßig) ist der Kern, kein Artefakt unserer Darstellung.
  - Die vier in §6.6 genannten Perspektiven sind alle schon geprüft: (i) Dualität/Debye-Abschirmung (T013 §14: braucht Punktdefekte mit Coulomb-Ladung, fehlen in 4D-YM); (ii) quartisches Potential/flache Richtungen, Simon 1983 (T013 §25, Lüscher/van Baal: kontrolliert nur kleines Volumen, offen bei g = O(1) ⇒ B1); (iii) Krümmung des Orbitraums, Singer 1981 (T013, OBL-1b: Bakry–Émery-Konstante verschwindet in abelschen Richtungen ⇒ B2); (iv) 1/N (CNS 2505.16585: nur starke Kopplung ⇒ B1).
  - Keine neue Route, keine neue Verpflichtung, keine Statusänderung.
- 2026-12-18 **X1 gegen die Komitee-Bewertung abgeglichen** (Owner-Hinweis KITP „3rd Statement“ 9.11.2026; ZITAT `docs/assessment-1.pdf` aus yang-mills-group/YM @319ecd5, per `pdftotext` gelesen: Summary, §1, §2, §8). Ergebnis siehe Zeile X1. Für unsere Kette: Die vom Komitee offen genannte Nicht-Eindeutigkeit (Teilfolgen, Phasen) ist in R7 bereits berücksichtigt (T1 je Trajektorie C.beta N p entlang volumeOrder; Phasenkollaps R20). Keine Statusänderung, keine neue Verpflichtung.
- 2026-12-18 **Lokalisierung der Lücke** (Owner-Auftrag, alle drei Punkte; Notiz `research_notes/YM T1 Lokalisierung/lokalisierung_2026-12-18.md`). Punkt 2: Objekt = Stufe-0-Dichte (D303 Befund 2, Quelle bestätigt). Punkt 3: Bestandteilsvergleich mit Maxwell nicht haltbar, der Skalar v ist zwischen p und q extensiv verschieden (B4); die Lücke steckt im Integral über den Stufe-0-Torus, nicht in einem Bestandteil. Punkt 1: β̄ ≳ 10⁶ wird von `Fits.smallField` erzwungen (threshold ≤ 1 nur für β ∈ [1.82, 83.2] ∪ [9.12·10⁵, ∞)); die kontrollierte RG endet, wo große Felder nicht mehr selten sind. Keine neue Verpflichtung, T1 unverändert.
  - **Korrektur (2026-12-18, Owner-Rückfrage):** Die Stufe-0-Zerlegung mit dem Skalar v ist bekannt (D160-IDENT, D180-RECUR, D304-REFTRANSFER), ebenso, dass die Lücke eine Aussage über große Felder ist (T047, T086), und die physikalische Skala (D252-F, D263-CTRL, D294-FLUXNEC: L ≳ 1.1 fm). Neu ist nur die Herkunft von β̄ ≥ 9.12·10⁵ aus `Fits.smallField`. Abdeckungskarte in der Notiz: Die Lücke ist in mehreren Teilsystemen bewiesen (Starkkopplung R11/T165, anisotrop D162, Nullmodenmodell D49), keines deckt die isotrope Trajektorie im Übergangsfenster; kein übersehener T1-Beweis im Register (0.85).
- 2026-12-18 **2D × 2D und 2D-O(4) abgeschlossen** (Owner: „dann schließe das bitte“). Keine neue Route, keine neue Verpflichtung, keine Statusänderung; beide Fragen sind in T1 aufgegangen.
  - 2D × 2D (Owner-Frage „Gitter sind nur 2 mal 2D“): ℤ⁴ = ℤ² × ℤ² als Menge, die Eichtheorie aber nicht: 4 der 6 Ebenen-Orientierungen ((13),(14),(23),(24)) sind gemischt, jeder Link liegt in 2 Faktor- und 4 gemischten Plaketten. Der entkoppelte Fall ist D25/D162 (exakt, BEWIESEN, besteht die Maxwell-Gegenprobe nicht), das Hochdrehen der gemischten Kopplung D163 (nur b ≤ 0.005/L⁴, B4), Shen 2611.39042 (nur kleine gemischte Kopplung), X03 (anisotrop ⇔ T1). Die offene 4D-Physik sitzt vollständig in den gemischten Plaketten (vgl. D255-COMMON).
  - 2D-O(4) (OpenAI, „Sharp mass bounds …“, 2026-09-23, intern „N2“): bereits angegriffen in T196/T197 (Satz 211 Verdopplungskriterium, Satz 213 φ > d/(d+κ), 4D: φ > 2/3), D259 (Refuter research 0.8), D260 (bilinearer Spinkanal, Gauß-Niveau −11/(12π²); OFFEN (a) Bahnkanal-Auslöschung unter Ungleichungsverlust, (b) nichtgaußsche Kontrolle im O(1)-Fenster), R3-EXCLUSIONS Z. 66, YM-T005 §5 (O(4) = SU(2)-Chiralmodell, extremer anisotroper Limes). Der in der Recherche 2026-12-18 (`research_notes/YM T1 lohnende Angriffe und Nachweis/latest_results_and_lean.md`) als „Main finding“ geführte O(4)-Befund ist damit ~~neu~~ bekannt (Korrektur 2026-12-18, Owner-Rückfrage); sein Baustein (A) = D260 (a)+(b) = Crossover = T1.
- 2026-12-18 **D305 (Probe 1, Owner „jetzt angreifen“):** ~~D260-Obstruktion (a) abgeschwächt.~~ **Korrektur (Refuter, 2026-12-18, nachvollzogen): (a) bleibt; nur die triviale Amplitudenversion ist toleriert, Formfehler δ kostet δ·K². Kein Fortschritt, D305-Amplitudenroute DO-NOT-RE-ATTACK.** Ursprünglicher Text: Cauchy–Schwarz-Verlust = min_c Var(S′ − cO); bei unkorreliertem Bahn-/Spinkanal reicht ein Bahnanteil λ > 0.511 in der Testfunktion (Fremdrauschen < (11/12 − (1−1/λ)²)λ²/π² je ln), keine exakte Auslöschung. BEWIESEN auf Gauß-Niveau (elementar), numerisch bestätigt (`code/d305/cs.py`). Offen bleibt (b) = O-cross. Keine Statusänderung; Refuter ausstehend. Details `protocol/RESEARCH-LOG.md` D305.
- 2026-12-18 **Lean-Vollneubau** (Owner „kompiliere das“): alle 64 Dateien in `formal/YM001` frisch in Abhängigkeitsreihenfolge gebaut (Lean 4.35.0, Mathlib `/opt/lean-mathlib`, Ausgabe im Scratchpad, `formal/.build` unberührt). 64/64 OK, 803 s, kein `sorry`, 342 `#print axioms`-Zeilen alle ⊆ [propext, Classical.choice, Quot.sound]; nur Linter-Warnungen. Log `protocol/second-checks/2026-12-18_full_lean_rebuild.log`. Bestätigt R3–R7 als geprüfte Implikation; T1 bleibt Hypothese (`R3entry`), keine Statusänderung.
- 2026-12-18 **Externe Angriffsvorschläge (Google, vom Owner eingefügt) gegen den Bestand geprüft — beide bekannt, keine neue Route, keine Statusänderung.**
  - Weg 1 „CAP mit Peter–Weyl-Charakterentwicklung und Intervallarithmetik im Fenster β̄ ∈ [O(1), 9.12·10⁵]“: bereits angegriffen. D43 (zertifizierte Trunkierung, K = 15…69 auf der Einschleifen-Trajektorie, gruppenblind), D44 (exakte Haar-Linkprojektoren, C(K) bis 888 324; Schnittrang ≥ 2^{L³/4}, T201 Satz 221), D67 (44⁴-Zertifikat, 4–6 Größenordnungen zu kurz), D263-Erweiterung (binäres Akzeptanzzertifikat), D265/D267 (Residualzertifikate, Abbruch: Gauß-Ebene = dim G Maxwell-Felder, D264-NOGO), D268 (exakte Renormierungsbrücke, Preflight-Abbruch), Recherche 2026-12-18 Q2 (≈ 3.5·10⁶ Verdopplungen von 9·10⁵ bis 2.4). Fehler im Vorschlag: Faltung von Klassenfunktionen ist nur in 2D exakt (D25/D162); „Kopplung zwischen den 16 Teilboxen < 1/160“ widerspricht D168 (Kreuzplaketten N_L = 96(2L³ − L²), symmetrisierte KL ≈ 384βL³, Störungsansätze DO-NOT-RE-ATTACK) — D₄ klein entsteht durch Aufhebung, nicht durch schwache Kopplung.
  - Weg 2 „Tomboulis–Yaffe-Wirbel-Freie-Energie, 64 Twist-Sektoren“: = D172 (exakte Zerlegung D₄ = 16 log Z̄_L − log Z̄_{2L} − 16 log r_L + log r_{2L}, r = Tomboulis-Größe), R3-EXCLUSIONS Z. 32/36, T073. Tomboulis–Yaffe beweisen die Monotonie bzw. das Verschwinden der Wirbel-Freien-Energie nicht; G₂ hat kein Zentrum (Steckbrief Punkt 7); U(1)-Flüsse auf T⁴ sind quantisiert, nicht kontinuierlich.
- 2026-12-18 **Peter–Weyl für R⁽⁰⁾ (Owner: „finde ich gut“) — Machbarkeitsprobe, Ergebnis: in X1 keine endliche Rechnung.**
  - ZITAT OpenAI `YM/Extension/UV/CouplingScales.lean` Z. 28–45 (`sum_cap_target`), Z. 89 (`reaches: (f N p 0).beta = a.clock.bar`), `Build.lean` Z. 118 (bar ≥ `(sum_cap_target G g).choose`): Stufe 0 trägt die Kopplung bar, und bar muss Σ_{i≥M}(c·i)^{−41/40} ≤ 1/1000 erzwingen, c = advanceMin = 11C_A/(24π²)·ln 3.
  - Eigene Rechnung (Integralschranke, Konstante c aus dem Code): log₁₀ bar ≳ 223.7 (SU(2)), 216.7 (SU(3)), ≈ 211.7 (G₂, C_A = 4 angenommen). Konsistent mit der Präzisionsforderung ~10⁻²¹² aus D167. Das ist schärfer als die `smallField`-Schranke 9.12·10⁵ (Lokalisierungsnotiz).
  - Folge: R⁽⁰⁾ lebt bei ultraschwacher Kopplung auf einem Torus mit Korrelationslänge ~exp(10²²³) Stufe-0-Gitterabständen; Peter–Weyl bräuchte Spins bis j ~ √bar ~ 10¹¹² je Link. Die Entwicklung ist exakt, aber kein endliches Zertifikat; der gesamte Crossover steckt im Integral ∫R⁽⁰⁾.
  - Peter–Weyl wird erst dann eine endliche Rechnung, wenn eine UV-Konstruktion schon bei β̄ = O(1–10) auf kleiner Box endet (Recherche 2026-12-18, `certified_computation.md`: „analytische RG bis β* = O(10)“ = Schritt auf Clay-Niveau). Keine neue Route, keine Statusänderung; T1 OFFEN.
- 2026-12-18 **Externer Vorschlag „Step-Scaling bei schwacher Kopplung mit Lüscher-Toron-Potential“ (Google, vom Owner eingefügt) — bekannt, quantitativ widerlegt, keine Statusänderung.**
  - Bereits angegriffen: T013 §28 (SU(2)-Nullmodenlücke ℓΔ = 0.1096·g^{2/3}, schärfer 0.300·g^{2/3}, verifiziert), T036 (Blockmodell, Lücke nur für κg^{2/3} < λ₀), D106 (Simon/Lüscher, nur kleines Volumen), D49, Satz 231 S0′ (Kleinbox D₄ = (45/2) log β + O(1), BEDINGT), D81/D294 (nötig ℓΔ ≥ 8.19 bzw. ℓ₀E ≥ 9.1 für die 7 tiefsten Zustände), RESEARCH-LOG Z. 2233 (rein perturbatives Zertifikat erreicht A nicht).
  - Quantitativ: bei g² = 0.3 ist ℓΔ ≈ 0.300·0.669 = 0.20, also Faktor ~45 unter 9.1; ℓΔ ≥ 9.1 bräuchte g^{2/3} ≥ 30. Die Kleinbox-Toronschranke gibt bei β̄ = 9.12·10⁵ D₄ ≈ 22.5·ln β̄ ≈ 309 ≫ 1/160; D₄ wächst mit β̄ statt zu fallen.
  - Prämisse „X1 trägt bis β̄ ≈ 15–40“ falsch: X1 verlangt bar ≳ 10²¹²–10²²⁴ (`sum_cap_target`, Eintrag Peter–Weyl oben). Randbedingungen: periodisch (§2.4).
- 2026-12-18 **Externer Vorschlag „’t-Hooft-Twist statt periodisch / Lyapunov-Skalierung“ (Google, vom Owner eingefügt) — keine neue Route, keine Statusänderung.**
  - Bestätigung (EXTERN, unabhängig): Kleinbox-Toronformel D₄ ≈ 15·(3/4)(N²−N)·ln β̄ ergibt für SU(2) 22.5·ln β̄ = Satz 231 S0′ ((45/2) log β, BEDINGT). Gilt nur für physikalisch kleine Boxen, nicht für die T1-Box ℓ₀ ≳ 1.5 fm (nackte Kopplung ≠ Kopplung auf der Skala ℓ₀).
  - Option A (Twist) verworfen: (1) Verdopplung bildet den Twist n pro Ebene auf 4n mod N ab (2 × 2 Kopien je Ebene), für SU(2)/SU(4) wird die große Box periodisch, R3 vergleicht ungleiche Objekte (eigene Rechnung, ungeprüft); (2) Δ_twist ~ 2π/(Nℓ) gibt ℓΔ ≈ π < 8.19 (D81) bzw. 9.1 (D294); (3) G₂ ohne Zentrum (Steckbrief 7); Äquivalenz periodisch/getwistet im Unendlichvolumen setzt Clustering voraus (zirkulär). Vorarbeit D28, D165, D169/D170, D172.
  - Option B (Lyapunov von 10²¹² auf 10³) = analytische Bałaban-RG wie in X1; das Fenster [physikalisch, 10³] bleibt = Crossover.
  - Periodizität in R3–R7: zeitlich zwingend (Spur Z = Tr T̂ⁿ, Satz 211, Reflexionspositivität); räumlich nur in §2.4 (Text), Lean abstrakt.
- 2026-12-18 **Externe Antwort auf die Schwachkopplungs-Frage (Google, vom Owner eingefügt; ~20 Mechanismen in 5 Runden) — keine neue Route, keine Statusänderung.** Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4.
  - Gemeinsamer Fehler aller Vorschläge: Der nichtperturbative Schritt wird als Hypothese eingesetzt, z. B. „Dobrushin-Matrix < 1 bei g~O(1)“, „t₀ ≥ t_*“, „u(ℓ₀) ≥ u_* ⇒ Lücke“, „χ_top > 0 ⇒ Lücke“ oder „σ_R ≤ e^{−c g²C₂ℓ₀}“. Jede dieser Hypothesen ist T1 oder stärker (B3). Google räumt das in Runde 5 selbst ein („Schritt B ist das Millennium-Problem“).
  - Einzelurteile mit Vorarbeit:
    - Multiskalen-Dobrushin / Interpolation entlang der Schnittflächen: X01; Sandwich D168/D255 (§2.4). Interpolation ist exakt, Kleinheit nicht.
    - LSI (Polchinski–Bauerschmidt) und Herbst: T013 §6 (Bakry–Émery mit Ric_G widerspricht der perturbativen IR-Varianz). SZZ/T165 Satz 101 gelten nur für β < 1/9. Neu geprüft: Herbst liefert D₄ = log E_A e^{Φ} ≤ E_AΦ + Lip(Φ)²/(2γ) mit Lip² ∝ β²·#Kreuzplaketten ∝ L³. Der Fehler ist extensiv (B4). D₄ ist keine KL-Divergenz: E_BΦ − D₄ = KL(π_B‖π_A) und D₄ − E_AΦ = KL(π_A‖π_B), beide ~384βL³.
    - O'Neill-/Singer-Krümmung von A/G und Ric_G ∝ h^∨: RESEARCH-LOG l.35 (Singer, Karabali–Nair, EXTERN) und T013 §9.
    - Prékopa–Leindler / CD(κ,∞): CD(κ,∞) ist äquivalent zu Ric ≥ κ, also dieselbe Klasse wie Bakry–Émery.
    - Langevin mit synchroner Kopplung: SZZ / T013 §23 (nur starke Kopplung). Otto–Villani schätzt W₂ durch KL ab, gibt also keine Schranke an D₄.
    - Gradient-Flow-Monotonie: Neuer Name, gleiche Klasse wie die Einkopplungs-Monotonie im Eintrag „Step-Scaling“. Die Behauptung „t²E(t) = ∫dρ e^{−2tλ}, dρ ≥ 0 durch RP“ ist falsch: E(t) ist kein Zweipunktkorrelator mit RP-Spektraldarstellung. Die nichtperturbative Monotonie von ḡ²_GF ist unbewiesen.
    - Topologische Suszeptibilität: π₃(G) = ℤ für einfache G ist korrekt (Bott). Die Folgerung „χ_top > 0 ⇒ Lücke“ ist falsch, denn χ_top betrifft die θ-Abhängigkeit, nicht das Spektrum (Witten–Veneziano betrifft η′). Der Instantonen-Gas-IR ist unkontrolliert (Instantonen: T137 Satz 16).
    - 5D-Orbifold: 5D-YM ist nicht renormierbar, und die Gap-Annahme im Bulk ist zirkulär.
    - Stein-Methode / Makeenko–Migdal: Chatterjee (Literaturbericht), Mastergleichungen nur bei kleinem β.
    - Birkhoff-Kegel auf R⁽⁰⁾: RESEARCH-LOG l.49. Der Durchmesser ist ~β·#Plaketten bei bar ≳ 10²¹², also eine Starkkopplungsbedingung.
    - Weyl-/Kowurzel-Dualität: Debye-Dualität (LEDGER l.303, T013 §14). Die Vandermonde-Determinante verhindert keine Coulomb-Phase; das ist unbewiesen.
    - Lattice-Bootstrap/SOS: R3-EXCLUSIONS l.23 (D158), D67 eingefroren, Kazakov–Zheng nur numerisch.
    - Faktorisierungsalgebra / M_flat(T³,G): bei kleiner Box = Lüscher/van Baal, Satz 231 S0′.
    - Gribov–Zwanziger / FRG: eichfixiert und nicht rigoros. Gitterdaten zeigen D(0) ≠ 0 (Entkopplungslösung; EXTERN, Literatur nicht neu geprüft).
    - Tensornetz-SVD mit Casimir-Unterdrückung: Das ist ein Flächengesetz bei starker Kopplung, also T1 als Annahme.
    - Heat-Kernel-Zeit t_k mit t₀ ~ O(1): bedeutet β_eff ≲ O(1) und widerspricht D303 (β > 1/2 auf jeder Stufe, X14). Die exakte Faltung von Klassenfunktionen gilt nur in 2D (Migdal 1975, T171). Google zieht den Vorschlag in Runde 5 selbst zurück.
    - Auslöschung von v|Λ| in D₄: trivial und bekannt (§2.4).
  - Quellen: ~~arXiv 2610.35286 und 2506.00284 sind im alphaXiv-Index nicht auffindbar (Lookup 2026-12-18) und gelten als nicht verifiziert.~~ **Korrektur 2026-12-18:** 2610.35286 ist Piazza–Shen (2D-SU(N)-LSI für jedes β), bereits ZITAT in `research_notes/YM T1 lohnende Angriffe und Nachweis/cross_disciplinary.md` Q4. Der Lookup per Nummer schlug nur im Index fehl. Googles Alt. 1 ist damit die bekannte Hypothese H-RD (dort Rang 1); das Herbst-Urteil oben bleibt bestehen. 2506.00284 bleibt nicht verifiziert. viXra 2602.0020 wird nicht verwendet.
  - Brauchbarer Rest, nicht neu: Googles Runde-5-Diagnose stimmt mit der Ledger-Lage überein. Gesucht ist ein effektives Massenpotential für die flachen Richtungen auf Stufe 0, das nicht von β̄₀ abhängt; das ist der Crossover/O-cross (D253). Google bietet an, an D303/D305 konkret zu arbeiten. Sinnvoll wäre das nur mit dem Refuter-Befund von D305 (Formfehler δ kostet δK²) als Input.
- 2026-12-18 **Probe 3 (Piazza–Shen 2D, Blockgröße n(β)) und Probe 4 (X1 gegen den Clay-Text).** Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4.
  - **Probe 3.** Vorab festgelegt (cross_disciplinary.md Q4, Rang 1): Ist n(β) schon in 2D nicht polynomiell, wird H-RD für 4D verworfen. Rechnung `code/probe3/pw2d.py` (SU(2), Gewicht e^{Nβ ReTr U}, exakte Charakterkoeffizienten λ_j = I_{2j+1}(x)/I_1(x), x = 2Nβ; C²-Schranke Σ_j d_j²(1+j(j+1))λ_j^n ≤ 10⁻²; Selbsttest λ_j → e^{−2C₂/x}).
    - Ergebnis: n_exakt = 8, 16, 33, 86, 173, 348, 872, 1745 für β = 0.5 … 100, also n ≈ 17.4·β (linear). Die Doeblin-Schranke von Piazza–Shen, r = 1 − ½e^{−2N²β}, gibt n ≈ 2e^{8β}·ln 100, z. B. 8·10⁷ bei β = 2 und ~10¹⁸ bei β = 5.
    - Der Faktor √n in Lemma 4.1 kostet nur einen Logarithmus. Das exponentielle n(β) ist also ein Artefakt der Beweistechnik. **Verdikt: CONFIRMED (polynomiell), Konfidenz 0.85.** Restrisiko: Die C²-Schranke über die Charaktere ist meine eigene Abschätzung und nicht Lemma 2.2 des Papers wörtlich.
    - Konsequenz: H-RD fällt am 2D-Test nicht durch. Physikalisch ist n·a² ≈ 17β ≈ einige 1/σ_2D: Der Block muss etwa eine Korrelationsfläche groß sein. In 4D heißt das Ricci-Dominanz auf der Skala der Korrelationslänge, also das Crossover-Fenster. Das Gelingen in 2D beruht auf der exakten Faltung von Klassenfunktionen, die es nur in 2D gibt (Ausschluss 3; Piazza–Shen Remark 1.2: nichtlokale Wilson-Loops in d ≥ 3). **H-RD bleibt OFFEN, Erfolgsprior unverändert ~0.1–0.2. Kein neuer Weg, aber auch nicht widerlegt.**
  - **Probe 4.** ZITAT: Jaffe–Witten §4 (`scratchpad/clay/yangmills.txt` l.262–270) und Komitee-Bewertung `assessment-1.pdf` §1, §2, §7.4, §7.5, §8.
    - X1 liefert: Wightman/OS; Nichttrivialität; lokale Operatoren zu eichinvarianten Polynomen in F; konservierten Stresstensor; führendes asymptotisch freies Laufen (Thm 7.2: log(1/r)·g_W(r)² → 1/(2b₀)); freie Maxwell-Grenze bei kleinen Skalen entlang einer Folge; OPE mit Fehlerschranke r^{D+1−w−ε}.
    - **Nicht bewiesen in X1 (Komitee):**
      - ~~(i) Übereinstimmung mit der Störungstheorie in allen Ordnungen. Die OPE-Koeffizienten werden nicht mit den Störungsvorhersagen verglichen. Das ε in r^{D+1−w−ε} löst die von der asymptotischen Freiheit vorhergesagten log-Singularitäten nicht auf.~~ **Korrektur 2026-12-18 (Angriff X1/Störungstheorie, Eintrag unten):** Für die allgemeine OPE stimmt das. Die zentrale log-Singularität der Spurenanomalie ist aber bewiesen und stimmt mit der Störungstheorie überein. Offen bleibt nur, was über die führende Ordnung hinausgeht.
      - (ii) Unabhängigkeit von g_W und der OPE-Koeffizienten vom gewählten Teilfolgen-Limes.
      - (iii) Eindeutigkeit des Unendlichvolumen-Limes.
      - (iv) Wahrscheinlichkeitsmaß, Wilson-Loops und Flächengesetz, Teilchenzustände. Diese Punkte verlangt Clay nicht.
    - Bewertung gegen den Clay-Text („agree at short distances with the predictions of asymptotic freedom and perturbative renormalization theory … OPE having prescribed local singularities predicted by asymptotic freedom“): Der führende Teil ist erfüllt. Ob das Komitee „perturbative renormalization theory“ als alle Ordnungen bzw. log-genaue Singularitäten liest, ist **Auslegungssache (OFFEN, EXTERN)**. Das ist eine Restlücke im Existenzteil, unabhängig von T1. Punkt (iii) behandelt unsere Kette je Trajektorie bzw. Phase (R7, R20), wie schon im Abgleich oben festgehalten.
    - Konsequenz für die Statusformel: „Theorem A ist bedingt bewiesen: T1 ⇒ Theorem A, auf der Grundlage X1.“ Für „Clay vollständig“ kommt zu T1 die Bedingung X1-(i) hinzu, solange das Komitee sie nicht als erfüllt wertet. Das ist keine neue Verpflichtung unseres Programms, sondern eine Eigenschaft der externen Grundlage X1, und muss bei jeder Außendarstellung genannt werden.
- 2026-12-18 **Angriff „X1 gegen Störungstheorie“** (Owner-Auftrag). Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4.
  - Quelle: `yang-mills-group/OpenAI-YM-20261028` @3456e5e (= X1), `ChallengeSpec.lean`, gelesen.
    - l.13–14 `running`: β_N/log(1/a_N) → slope > 0, nur führende Ordnung.
    - l.173–174 `TraceTest.shortDistance`: r⁸·log²(1/r)·⟨Θ(r)Θ(0)⟩ → 3·dim g/π⁴.
    - l.175 `excludes`: Das Profil ist von keinem endlichen freien Wick-Profil darstellbar.
    - l.180 `ope`: OPE mit Restschranke.
  - **Hypothese:** Die Konstante 3·dim g/π⁴ ist genau die Vorhersage der Störungstheorie in führender Ordnung. Vorhersage vor der Rechnung: K := r⁸⟨(F·F)(x)(F·F)(0)⟩_frei = 48/π⁴ pro Farbe. Die Herleitung: Θ = β(g)/(2g)·FᵃFᵃ, β = −b₀g³, g²·log(1/r) → 1/(2b₀) (Thm 7.2), also ⟨ΘΘ⟩ → dim g·K/(16 log²). Falls K ≠ 48/π⁴, gilt X1 hier als nicht störungskonform oder mit anderer Normierung.
  - **Rechnung** `code/probe_x1pt/trace_anomaly.py` (Feynman-Eichung, Wick, |x| = 1): K·π⁴ = 48.000, Konstante 3.000. **CONFIRMED, Konfidenz 0.9.** Die Rechnung ist exakt und reproduzierbar. Restrisiko: Die Normierung von Θ in X1 (`centeredTrace`) habe ich nur über die Übereinstimmung erschlossen und nicht an der Definition gelesen.
  - **Konsequenz:**
    - X1 erfüllt die AF-Vorhersage nicht nur führend frei, sondern auch in der ersten nichttrivialen log-Singularität (Spurenanomalie mit Konstante).
    - Nicht bewiesen sind die zweite Ordnung (b₁-Term log log im Laufen der Kopplung), OPE-Koeffizienten jenseits der führenden Ordnung und „alle Ordnungen“.
    - Das Komitee führt diese Punkte in §8 („major aspects not addressed“) nicht auf, sondern nur in §7.5 als „remains unproved“.
    - Bewertung: Clay-Anforderung 3 ist nach vernünftiger Lesart erfüllt („as described in textbooks“, führende Vorhersagen mit Stresstensor und OPE). Die Restlücke über die führende Ordnung hinaus ist EXTERN und OFFEN. Sie liegt nicht auf dem Weg zu T1.
  - **Kosten einer Schließung (geschätzt, nicht gerechnet):** Zweischleifen-Kontrolle in der OpenAI-RG, also Ersatz von κ_G·log(1/a) + o(log) durch einen b₁-genauen Fluss mit Fehlerschranken. Das ist ein Eingriff in deren gesamte UV-Lean-Kette (9 477 Dateien). **Nicht empfohlen**, solange T1 offen ist (Hauptproblem im Blick, reuse-first §13c). Keine neue Verpflichtung.
- 2026-12-18 **Angriff H-RD in 4D** (Owner: „weiter angreifen“; Hypothese H-RD aus cross_disciplinary.md Q4, nach Probe 3). Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4.
  - **Frage:** Gibt es eine Skala ℓ ≤ L₀/2, auf der die effektive Blockwirkung gleichmäßig in a die Bedingung Hess H_eff ≤ (1−κ)·Ric_G erfüllt, und ist das mehr als das Crossover?
  - **Befund 1 (KILL für H-RD auf der X1-Stufe 0, Konfidenz 0.9):** Auf R⁽⁰⁾ gilt bar ≳ 10²¹²–10²²⁴ (`sum_cap_target`, Eintrag Peter–Weyl). Die Wilson-Hesse pro Link ist ~2(d−1)·bar = 6·bar, Ric_SU(N) = N/2. Das Verhältnis ist ≳ 10²¹²; Bakry–Émery verfehlt um 212 Größenordnungen. Die Bedingung braucht β_eff unter der SZZ/T165-Schwelle (SU(2), d = 4: β < 1/9).
  - **Befund 2 (Struktur, warum 2D gelingt und 4D nicht; Konfidenz 0.8):**
    - In 2D ist die Heat-Kernel-Zeit unter Faltung exakt additiv, t_n = n·t (Halbgruppe). Daher reichen ~log₄ β Verdopplungen bzw. n ≈ 17β Plaketten (Probe 3).
    - In 4D ist der Analogon-Fluss in 1/g² perturbativ additiv (−2b₀ ln 2 pro Verdopplung). Nötig sind also ~β/(2b₀ ln 2) Verdopplungen, die Blockgröße ist ~e^{β/(2b₀)} = ξ/a (Dimensionstransmutation).
    - H-RD in 4D verlangt, dass t durch das ganze Fenster nichtperturbativ wächst, ohne an einem stationären Punkt hängen zu bleiben. R25 zeigt, dass Übereinstimmung mit der Störungstheorie in allen Ordnungen das nicht liefert. Für U(1) bleibt t konstant (Coulomb).
    - Gruppenblinde Argumente (Datenverarbeitung, Konvexität) geben höchstens Nichtabnahme, kein striktes Wachstum.
    - **Damit ist H-RD in 4D ⇔ „kein stationärer Punkt des Block-Hesse-Flusses im Fenster“ = B1 (Crossover). Steckbrief Punkt 8 scheitert.** H-RD wird von Rang 1 auf „research, reduziert auf O-cross (D253)“ zurückgestuft.
  - **Befund 3 (eigene Formulierung korrigiert, Konfidenz 0.7):** Die H-RD-Klausel „bedingte Feinskalen-LSI gleichmäßig in a“ ist in Gittereinheiten falsch (C_LS ≳ (ℓ/πa)²; Kontrolle: massives GFF mit C_P = 1/(m²a²)). Korrigiert in cross_disciplinary.md. In physikalischen Einheiten kostet der Schritt LSI ⇒ Clustering (Rate ∝ gap/Reichweite) einen Faktor a/ℓ. Jede LSI-Route zu T1 braucht daher entweder eine √gap-Abklingschranke (Helffer–Sjöstrand-Typ, für kompakte nichtabelsche Ziele unbekannt) oder muss vollständig auf der groben Skala ℓ ~ ξ arbeiten.
  - **DO-NOT-RE-ATTACK:**
    - (a) Bakry–Émery/LSI auf der X1-Stufe-0-Dichte;
    - (b) LSI der Feinskalen-Konditionale gleichmäßig in Gittereinheiten;
    - (c) H-RD über perturbative Monotonie von t (R25).
  - **Lebender Rest (= O-cross, nicht neu):** ein nichtperturbatives, nichtabelsches Argument dafür, dass ein geeignetes Kopplungsfunktional unter exakter Blockung im Fenster strikt wächst, ohne Fixpunkt. Keine neue Verpflichtung, T1 unverändert. Unabhängige Refuter-Prüfung der Befunde 2/3 steht aus.
  - **Refuter (Haiku, 2026-12-18) zu den Befunden 2/3, von mir an der Sache nachgeprüft:**
    - Befund 2: **research 0.6** (Refuter), übernommen. Die 2D-Zahlen sind reproduziert (n/β = 16.0 → 17.45, leichte log-Drift; der Wert hängt vom gewählten ε und von der C²-Schranke ab). Die n_Doeblin-Spalte ist numerisch kaputt (r rundet auf 1, ab β ≥ 5); zitiert werden nur die analytischen Werte 2e^{8β}·ln 100.
      - Berechtigter Einwand: „H-RD 4D ⇔ kein stationärer Punkt“ ist eine Reduktion durch Plausibilität und in keiner Richtung bewiesen. Befund 2 ist daher als **Vermutung** markiert, nicht als Satz. R25 zeigt nur eine logische Lücke, keine YM-Eigenschaft. Die Konfidenz sinkt von 0.8 auf 0.6.
    - Befund 3: Der Refuter schlug **kill 0.7** vor. **Nicht übernommen, Begründung:** Der Einwand (Haar-LSI 2/Ric ist volumenunabhängig, Bakry–Émery unter Hess ≤ (1−κ)Ric) betrifft die grobe Wirkung H̄. Die Feinskalen-Konditionale stehen bei nacktem β(a) → ∞, wo die Hessebedingung nie gilt; der Refuter räumt diesen Bereich selbst ein. Meine Begründung war ungenau („Dirichlet-Lücke“). Korrigiert: C_P ≈ (ℓ/πa)²/β(a) → ∞ (niedrigste Mode der Gauß-Näherung). Ursache ist, dass die Hesse-Schranke auf der Feinskala versagt. Die Aussage „gleichmäßig in a falsch“ bleibt, **Konfidenz 0.75**. Die Notiz ist präzisiert.
    - Vom Refuter vorgeschlagene nächste Probe: ‖Hess H_eff^{(ℓ)}‖ gegen Ric für 4D-SU(2) messen. Zurückgestellt: Messbar ist nur typisches Verhalten, H-RD verlangt aber das Supremum, und die nötige Skala ℓ ~ ξ liegt im Crossover.
- 2026-12-18 **Suche „Monotonie-Vorzeichen einer nichtperturbativen Kopplung“** (Haiku-Agent; Notiz `research_notes/YM T1 Monotonie Vorzeichen/monotonie_vorzeichen.md`; Zeilenzitate stichprobenartig an der Quelle geprüft: LEDGER Z. 69, 161, 170 und RESEARCH-LOG Z. 7651 stimmen). Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4.
  - **Kein Kandidat ist zugleich rigoros, scheitert für U(1), kommt ohne Zentrum aus und gibt striktes Wachstum.** Das ist negative Evidenz einer Literatur- und Ledger-Suche, Konfidenz 0.8, kein Unmöglichkeitsbeweis.
    - Creutz-Verhältnisse: kein Skalen-Monotoniesatz.
    - GKS/Ginibre: nur abelsch, damit gruppenblind; nichtabelsch offen (RESEARCH-LOG Z. 7651).
    - Rayleigh/Thomson (Owner-Analogie Stromkreise): linear-abelsch, gilt für U(1), daher ungeeignet. Die Transistor-Analogie bleibt Heuristik ohne nichtkommutativen Satz.
    - Migdal–Kadanoff/Tomboulis: schon DO-NOT-RE-ATTACK.
    - SF- und Gradient-Flow-Kopplung: nur numerisch.
    - Monotonie der spektralen m_eff: gruppenblind.
    - Einzige U(1)-scheiternde Größe: b₀ ∝ C_A > 0, das ist rein perturbativ (R25).
  - **Selbstkorrektur:** Der heutige „Vorzeichen-Plan“ ist keine neue Route. Er ist der Vordersatz **E5/R26** (Ebene N: „monoton wachsende ḡ²(L), kein IR-Fixpunkt“, vermutet, LEDGER Z. 69/161). Der Plan von heute hat E5 nur unter neuem Namen wieder aufgerufen (Regel: Umbenennung ist kein Fund).
  - Quelle 2606.19362 (behauptet eine 4D-SU(N)-Massenlücke): im alphaXiv-Index nicht auffindbar. Nicht verwendet, außergewöhnliche Behauptung, Primärquelle ungelesen.
  - Offene Leseaufgaben (INCONCLUSIVE-Rest): Borgs–Seiler 1983, Bachas 1986, SF-Primärquelle (Lüscher–Weisz–Wolff). Erwartung: Sie ändern das Urteil nicht, da bekannte Resultate.
- 2026-12-18 **Korpus-Suche „Lean-Theta-Kette, Alpöge, OpenAI, Google“** (Owner-Auftrag; reuse-first §3). Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4.
  - Suche (2026-12-18, gh): `search/repositories?q=alpoge`; `search/code?q=org:{openai,google-deepmind,AxiomMath,math-inc}+theta+language:Lean`.
    - Theta-Dateien bei openai/math (`NumberTheory/Transcendence/…/Theta.lean`), google-deepmind/formal-papers (`QSeries/QuarticTheta.lean`, `DyadicTheta.lean`, Robertson–Seymour) und AxiomMath (CFSG, RiemannJensen) sind Zahlentheorie bzw. Kombinatorik. **Kein Bezug zu Gittereichtheorie, nicht wiederverwendbar.**
    - Alpöge-RH-Lean (mehrere Spiegel, z. B. leanprover-community/riemann-hypothesis): nicht gelesen und für YM nicht relevant.
  - **Fund X2 (EXTERN):** `ethanwsussman/Yang--Mills-LLM-experiment` @3932084 (Sussman–Alpöge–Claude; ohne Lizenz, also nur lesen, keine Übernahme von Code), lokal unter `scratchpad/sussman/repo`. **Korrektur zu T197 §7.2** („lokal nicht vorhanden, nicht auffindbar“): Jetzt gefunden. ZITAT `YM4 Lean/Challenge.lean` l.186–190, 235–262 und README.
    - Inhalt: SU(2) (SU(N) per Parameter), Lean 4.33.1, 12 591 Dateien.
    - Nackte Kopplung als kleinste Lösung einer festen Zweipunkt-Referenzbedingung auf einem Referenztorus bei kleiner physikalischer Kopplung g₀ < δ, also ein nichtperturbatives Renormierungsschema.
    - g²·K·log L → 24π²/(11 C_A) (asymptotische Freiheit, führend).
    - Nichttrivial: Kovarianz > 0, vierter Kumulant ≠ 0.
    - OS-Axiome; **Clustering nur je Komponente einer Zerlegung** (`HasOSDecomposition`, doc/Theorem.tex l.81–145), also Ergodizität und kein exponentielles Abklingen.
    - Keine Lücke. Die Referenzbox liegt bei schwacher physikalischer Kopplung, damit ebenfalls UV-Regime.
  - **Urteil:** X2 ist eine zweite, unabhängige Existenz-Grundlage gleichen Typs wie X1 (Phasen/Komponenten, Teilfolgen). **Für T1 liefert sie nichts Neues**; die Lücke im Crossover-Fenster ist auch dort offen. Nutzen: Gegenprüfung von X1 (z. B. die Θ-Konstante, README: 9g₀⁴/π⁴ für SU(2) im eigenen Schema) und eine mögliche Alternative, falls X1 fällt. Kein Lean-Bau, keine neue Verpflichtung.
  - „Theta-Kette“ für T1: Thetafunktionen treten in unserem Problem auf als (a) Heat-Kernel auf G (Poisson über das Kowurzelgitter; exakt nur in 2D, Probe 3), (b) θ-Vakua (heute geprüft: χ_top ⇏ Lücke), (c) Wicklungs- und Flusssektorsummen in D₄ (D29.4, D141). Für (c) ist die Poisson-Dualität über das Zentrum nötig, bei G₂ trivial. **Keine Theta-Route erfüllt den Steckbrief.**
- 2026-12-18 **Multi-Component Tunnel Amplification (Transfer von BSD F38/ALP-2/3)** (Owner-Auftrag; Notiz `research_notes/YM T1 Multi-Component Tunnel Amplification/mcta_2026-12-18.md`; Rechnung `code/mcta/rate_vs_entropy.py`; Refuter Haiku eingearbeitet). Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4.
  - In BSD ist der Mechanismus selbst gescheitert: Gewinn und Kosten wachsen beide wie p² (Parseval-Varianz, ALP-2). Das YM-Gegenstück steht im Bestand: T173 (Parseval Σd²λ²), T171(B) (exakte Faktorisierung unabhängiger Komponenten in P_t), T174 (1/d pro geteilter Kante; dim Inv = 2 bzw. 4 für G₂), D263 §2, D266, X06. D280 existiert im Projekt nicht.
  - Neu gerechnet: Die Rate pro Komponente ist c(β) = −log λ_fund ≈ 1.5/β (SU(2)) bzw. 0.5/β (U(1)), also dieselbe Form und gruppenblind. Sie schlägt die Entropie log 7 nur für β < 0.579 (SU(2), d-normiert), d. h. an der D303-Grenze und nicht auf der Trajektorie.
  - **Urteil: präzise Obstruktion, keine Route, Konfidenz 0.65.** Robust ist: Raten O(1/β) verlieren gegen jede konstante Entropie. Durch den Refuter abgeschwächt: Überproportionalität bei abhängigen Komponenten im Wilson-Maß ist nicht ausgeschlossen, aber kein Mechanismus bekannt; der Kommutatorbeitrag T172 ist O(1/β²). Die Aussage über G₂ ist unbelegt und zurückgenommen.
  - DO-NOT-RE-ATTACK (eng): Unterdrückung durch Zählen unabhängiger Tunnelkomponenten mit Raten O(1/β) auf der Wilson-Trajektorie. Kein Beitrag zu T1, keine neue Verpflichtung.

### 2026-12-18 — Spektralkompression abhängiger Komponenten (Alpöge abstrahiert)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Notiz: `research_notes/YM T1 Spektrale Kompression/spektrale_kompression_2026-12-18.md`. Kontrolle: `code/spektral/compression_check.py`.

- **Hypothese:** Ein quadratischer Exponent det G_m ≤ C^m e^{−cm(m+1)/2} (Schur-Pivots fallen geometrisch im Index) entsteht für natürliche Wilson-Komponenten und kontrolliert D₄.
- **S1 (Komposition aus T170 Satz 108, totaler Kovarianz und Löwner-Monotonie):**
  - Aussage: G ⪰ ⊕_k E[Cov(X_(k)|U_S)], also det G ≥ Π det B_k. Das gibt eine lineare Untergrenze für Komponenten im Zellinneren.
  - Status: confirmed 0.85.
  - Folgerung S1′, die Widerlegung des Index-Abfalls: BEDINGT unter U-δ (λ_min(B) ≥ δ_b > 0 gleichmäßig in L). prototype 0.55.
- **S2:**
  - Quadratischer Exponent nur bei redundanten Komponenten.
  - Verschachtelte Blockmittel: reine Normierung, gruppenblind. prototype 0.5.
  - Jets/Hankel: UV-Operatorturm, X1-Gebiet.
  - Räumlich, Toeplitz-Fall: linear. confirmed 0.9.
- **S3:**
  - D₄(β) = ∫₀^β(β−t)[16·1ᵀG_L1 − 1ᵀG_{2L}1]dt. Das ist D69 §10.4 (RESEARCH-LOG:1701), nicht neu.
  - D₄ sieht nur die Nullmode. Eine Determinantenschranke kontrolliert D₄ nicht (Gegenbeispiel diag(a, ε, …)).
  - confirmed 0.92.
- **Urteil:** Die Route „Spektralkompression → D₄“ ist FALSIFIED als T1-Mechanismus, 0.85. Hergeleitet aus S3: Das Funktional passt nicht, unabhängig von S1′.
- **Verbleibend (unverändert, nicht neu):** Endlichvolumenkorrektur der Nullmoden-Suszeptibilität 16Var_L − Var_{2L}. Gaußsch ist das D184/T146, nicht-Gaußsch D198 G-det(c) bzw. der Crossover.
- **DO-NOT-RE-ATTACK:** „D₄-Kontrolle über Determinanten- oder Eigenwert-Kompressionsschranken der Plaquette-Korrelationsmatrix.“
- **Offen:** U-δ. Probe: λ_min(B) für eine SU(2)-Zelle, β ∈ {1, 2, 4}, b ∈ {2, 3, 4}. Nicht ausgeführt.
- **Zusammenhang MCTA (gleicher Tag):**
  - S1 erklärt strukturell, warum die Unterdrückung pro Komponente nur linear addiert (r_eff ≤ Komponentenzahl, keine überproportionale Verstärkung).
  - MCTA-Bilanz Rate vs. Entropie bleibt: SU(2) β < 0.579.
- Refuter: Haiku, 2026-12-18. Befunde an T170:21–46 und RESEARCH-LOG:1701 nachgeprüft; Skript erneut ausgeführt.

### 2026-12-18 — Intrinsische Quotientenhöhe (BSD F37–F41) auf D₄″

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Notiz: `research_notes/YM T1 Intrinsische Quotientenhoehe/quotientenhoehe_2026-12-18.md`.

- **Wörterbuch:**
  - BSD-Klasse Q̄ ↔ physikalische Äquivalenzklasse, d. h. die Zustandssummen der vier Boxen.
  - Vertreter ↔ Darstellungen: Eichfixierung, T170, Referenzmaß D304.
  - QH-2 (nur Sat(W) zählt) ↔ D141 §1 (nur normierte Spektren zählen, BEWIESEN, bereits vorhanden).
- **Q1 (confirmed 0.9):** D₄ und D₄″ sind Klasseninvarianten. Eine äquivalente Darstellung kann sie nicht verkleinern, nur die Beweiskosten verschieben.
- **Q1b (confirmed 0.8):** exakte T170-Zerlegung 16Var_L − Var_{2L} = 16N_c[E_{ν_L}v − E_{ν_2L}v] + (gleiche Struktur auf dem Skelett). Sie gibt eine Einpunktdifferenz plus Rekursion ohne zweite Markov-Stufe, also keinen Exponentgewinn.
- **Q2a (confirmed 0.9):** −log P_k = 2log(1+A_k(L)) − log(1+A_k(2L)). Der Quotient leistet die extensive Aufhebung (B4) exakt; das steht schon in D141.
  - Restkosten: Endlichvolumen-Anregungsenergien aller Sektoren. Das ist O-1 selbst (D252/D264).
  - Vielfachheit geht nur logarithmisch ein: L·E > log(4800N) für 1/160. SU(2) mit N = 7 ergibt 10.4; bei der D141-Schwelle 1/450 sind es 11.5. Gegenstück zu QH-3.
- **Q2b („D₄″ intrinsisch teurer als D₄“):** nur research/Vermutung.
- **Urteil:** präzise Obstruktion, kein quantitativer Gewinn für T1. Konfidenz 0.7.
- **Refuter (Haiku):** prototype 0.6. Korrekturen sichtbar in der Notiz: §3-Abgleich, Ward-Formulierung, „bereits vollzogen“.
- ~~**DO-NOT-RE-ATTACK:** „Verkleinerung von D₄/D₄″ durch Wahl einer physikalisch äquivalenten Darstellung oder Quotientenkonstruktion.“~~ **Zurückgenommen 2026-12-18 (Owner):** Hier wurde die Invarianz der Größe mit der Invarianz der beweisbaren Schranke verwechselt. Siehe `neubewertung_kosten_2026-12-18.md`.
- **Offen und unverändert:** nichtabelsch-dynamische untere Schranke an die Endlichvolumen-Spektren (Zentrumssektoren plus Glueball) auf den vier Boxen, D304 hmatch/(M1′).

### 2026-12-18 — Neubewertung: Kosten des Nachweises (Satz M)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Notiz: `research_notes/YM T1 Intrinsische Quotientenhoehe/neubewertung_kosten_2026-12-18.md`.

- **Satz M (Refuter prototype 0.6):** exakte Multiskalen-Zerlegung von 16Var_L − Var_{2L}.
  - Konstruktion: Satz 108 bei allen Zellgrößen 2^j b direkt auf μ angewandt, dazu Turmfiltration und totale Varianz (Mathlib `integral_condVar_add_variance_condExp`, CondVar.lean:136).
  - Ergebnis: Σ_j N_j(2L)·[E_{μ_L}v_j − E_{μ_{2L}}v_j] + T_top. Bulk-Stufen sind Einpunkt-Differenzen derselben lokalen Funktion; T_top ist ein nichtlokaler IR-Term.
- **Korrektur:** „Keine weitere exakte Zerlegung“ war eine erfolglose Konstruktion, keine Unmöglichkeit. T170 bleibt richtig; seine Aussage betrifft nur ν auf S.
- **Gekoppelte Kontrolle (Lemma C, Standard):** ersetzt absolute extensive Genauigkeit (B4) durch Randeinfluss I_j. Mit roher TV-Schranke ist das nicht a-gleichmäßig (L⁴ log L · e^{−mℓ₀/2}). „Gewinn bewiesen“ hat der Refuter mit kill 0.8 verworfen; gestrichen.
- **Status:** quantitativer Gewinn OFFEN. Nicht konstruiert, nicht ausgeschlossen. Fehlend: renormierte, a-gleichmäßige Randeinflussschranke pro Stufe.
- **Korrektur Flusssektor-Anzahl ≠ Vielfachheit:**
  - 7 = nichttriviale Z₂³-Sektoren auf T³; jeder Sektor enthält ein ganzes Spektrum.
  - Die kubische Symmetrie entartet sie nur in der symmetrischen Box.
  - Die Schwellen 10.4/11.5 sind grob; maßgeblich bleibt das Rust-Modell von D141 §4.
- **Bewiesene Obstruktionen:** heute keine neue gegen Kostensenkung. S3 gilt weiter, aber nur gegen das Funktional det.
- **Nächste Probe P-M1 (Vorhersage in der Notiz, nicht ausgeführt):** Gaußsche Maxwell-/Massenkontrolle der Stufenverteilung in Satz M, L ∈ {8, 16, 32}.
- 2026-12-18 **P-M1 (Gauß-Kontrolle von Satz M)**, `code/pm1/`.
  - Vorhersage A (UV-Stufen O(1), Prior 0.55): FALSIFIED.
  - Vorhersage B (UV-Stufen fallen etwa wie (s/L)², der Defekt sitzt in den Stufen physikalischer Größe): gestützt, prototype 0.6.
  - Masselos: Defekt −5.575, L-stabil, Maxwell-Kontrolle bestanden.
  - Massiv: Abfall etwa e^{−0.73M}.
  - Refuter: Formel confirmed; „fast ganz im Top-Term“ kill → korrigiert. Den Konventions-Einwand habe ich verworfen: D₄ verwendet dieselbe Gitterkopplung für beide Boxen.
  - Folge: Der a⁻⁴-Verlust der rohen Kopplungsschranke ist in der Gauß-Kontrolle ein Verlust der Schranke, nicht der Struktur. T1 zerfällt in (UV) eine Stufenschranke ~(s/L)^p (Vermutung, über AF/Bałaban) und (IR) endlich viele Stufen physikalischer Größe (Crossover-Kern, unverändert).
  - Nächste Proben: P-M2 (L = 64), P-M3 (SU(2)-UV-Stufe per Monte Carlo).
- 2026-12-18 **P-M2** (`code/pm1/pm2_bloch.py`, Bloch-Zerlegung gegen die dichte Rechnung validiert, d = 2, L ≤ 128).
  - Vorhersage p = 2 CONFIRMED: Verhältnis 4.000 pro L-Verdopplung.
  - Im T1-Bereich M ≥ 8: c(s) ≈ κ(M)(s/L)². κ fällt mit dem IR-Defekt; der UV-Anteil liegt stabil bei 11–15 %.
  - Refuter-kill „κ monoton“ übernommen (Anstieg bei M < 4). Einwand „a nicht getestet“ verworfen, weil L = ℓ/a.
  - Gesamturteil prototype 0.65: In der Gauß-Kontrolle erben die UV-Stufen die IR-Kleinheit a-gleichmäßig. T1-Kosten = (UV-Regularität, Vermutung via AF) + (IR-Kern, unverändert).
  - Nächste Probe: P-M3 (SU(2)-Monte-Carlo der UV-Stufe).

### 2026-12-18 — (s/L)²-Stufenunterdrückung im Wilson-Maß und Gaußsche Referenzhebung (D256–D260)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Notiz: `research_notes/YM T1 Skalenunterdrueckung Wilson/skalen_und_referenzhebung_2026-12-18.md`. Keine neuen Experimente.

- **H1** (|Δ_s| ≲ C(s/L)² aus vorhandenen Schranken, ohne IR-Masse): INCONCLUSIVE.
  - Fehlende Prüfung: a-gleichmäßige Beschränktheit der IR-Endlichvolumenantwort des Randfeldgesetzes auf der Eintrittsstufe. Das ist Teil von R3, keine neue Verpflichtung.
  - Die UV-Anteile von D₄ sind in der RG-Zerlegung über D248 erfasst (BEDINGT). Die Stufen von Satz M bringen gegenüber D248 keinen Vorteil.
- **2D-Gauß ≠ 4D-Wilson:**
  - Masse in P-M2 von Hand gesetzt; im Wilson-Maß wäre sie die dynamische Lücke, also T1.
  - Keine AF-Laufzeit im Gauß-Modell.
  - Toron-Nullmoden (Satz 231, research 0.7) fehlen dort.
  - p = 2 in d = 4 ungeprüft.
  - Verwertbar ist nur der masselose UV-Anteil.
- **H2** (Gaußsche Referenz durch nichtabelsche Korrekturen heben):
  - β-Verschiebung: exakte Identität, Kompensatorkosten ≤ 192n⁴|δ|, also extensiv, 0.8.
  - Eichfixierte Massen-Hebung: Kompensatorsymbol m²/(k² + m²) hat Supremum 1, die Entwicklung ist nicht gleichmäßig konvergent (Gauß BEWIESEN, 0.7).
  - D257: inf spec = 0 (Lifshitz, BEWIESEN), also keine gleichmäßige Hebung.
  - D260: einzige rigoros hergeleitete Korrektur, Steifigkeitsreduktion −11/(12π²), also Senkung. Die Senkung ist in der RG schon enthalten.
  - Gemittelte nichtabelsche Hebung auf Skala ℓ₀: nicht konstruiert, nicht ausgeschlossen (Teil von R3/O-cross).
- **Refuter (Haiku):** sieben Befunde, sechs übernommen (A1/X1-`vanish` ist nur eine geforderte Eigenschaft; coverNumber-Schranke nur Vermutung; Satz-231-Status; Einzigkeit der Hebung; „verschiebt“ nur Heuristik; A3-Widerspruch zum Bahnkanal). Abgelehnt: „192n⁴ L-unabhängig“, weil n die Gitterseite ist.
- **T1 einziges Ziel, unverändert.** Keine neue Verpflichtung.

## T1-Abschluss-Konsolidierung (2026-12-18)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
- Notiz: `research_notes/YM T1 Abschluss Konsolidierung/t1_abschluss_2026-12-18.md`.
- D248: (P) BEWIESEN (D224); (S), (C′) schließlich erfüllt (D246–D248); r_enl BEDINGT — X1 `pays_enlargement` (Pinned.lean:156) ist generisch und `outside` des Kopftheorems, pinnt r_enl nicht. Für T1 nicht der Engpass.
- Interpolationsidentität (exakt): D₄(W) − D₄(Ref) = −∫N(2L)[⟨w_s⟩_L − ⟨w_s⟩_{2L}]ds. Extensive Kompensatoren heben sich exakt; Rest = gekoppelte Einpunktdifferenz, kein Zusatzgewinn.
- ELIMINATE: gleichmäßige Koerzivität (D₄ hängt nur an gemittelten Spektren).
- Urteil: Keine Schließung aus vorhandenen Schätzungen (0.8). Restungleichung (R): Stufe-0/Crossover-Spektralunterdrückung A_k(m) ≲ 2·10⁻⁴ auf den vier Boxen; notwendig (Lean D294, bedingt auf D91) ⇒ kein Konstruktionsartefakt; nicht widerlegt; Scheitern = erfolglose Konstruktion (kein Schätzer im Crossover-Fenster). Bewiesene Hindernisse nur für Methodenklassen (Absolutwert getrennt, masselose Gauß-Referenz [Maxwell], gleichmäßige Hebung).
- DO-NOT-RE-ATTACK: Gaußsche Hebung/Absenkung oder β-Verschiebung als Gewinnquelle für D₄ (Kompensator = Zielgröße selbst).
- ~~Offene Spur: D258-2 bei β̂₀~~ abgeschlossen: ZF_h ausgeschlossen (REGISTER.md:229, D258-R RESEARCH-LOG:8061).

## T1 rückwärts: Spektral-Eintritt (2026-12-18)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
- Lean `formal/YM001/YM_TONN_EntrySpectral.lean` (neu, nur Standardaxiome): log(1+A) ≤ d ≤ 2log(1+A); alle A_k ≤ 10⁻⁴ ∧ B_UV ≤ 1/320 ⇒ D₀+B_UV < 1/160; D₀ ≤ 1/160 ⇒ A₁ ≤ 1/1279.
- Folgerung: Am Wilson-Torus (RP bewiesen, D263-RP) gilt T1 ⟸ (R′): Σ_{n≥1}(λ_n/λ_0)^{L₀} ≤ 1/4800 für die vier Boxformen, gleichmäßig in a. hmatch/(M1′) nicht notwendig. Am Stufe-0-Torus nur bedingt auf RP des Blockmaßes (offen).
- Refuter (Haiku): neu confirmed 0.9; Einordnung research 0.7 — (R′) ist bis Faktor ≈ 7.8 notwendig, also schärfste Form der Restpflicht, kein Abschluss.
- Unbegründeter Schluss: Transport der Spektralunterdrückung vom Starkkopplungsbereich (Satz C, β ≤ 4.3·10⁻⁴) zu β(a).

## T1 Spektralspur + Momentenweg (2026-12-18)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
- Lean `formal/YM001/YM_TONN_T1SpectralTrace.lean` (Namensraum YM001.T1.SpectralTrace, 11 Sätze, nur Standardaxiome): Tr((T/λ₀)^ℓ) = 1 + A; Tr ≤ 4801/4800 ⟺ A ≤ 1/4800; entartetes Vakuum ⇒ Tr ≥ 2; (R′) ⇒ T1-Eintritt ⇒ gleichmäßige Lücke (Part IV); RG-Zeitdezimation transportiert die Spur exakt (keine Schranke); A(ms) ≤ A(s)^m; A(s+t) ≤ q^tA(s).
- Momentenweg: Einstiegsschranken bei kürzerer Zeit sind nie schwächer als (R′). Beste vorhandene Einstiegsschranke nur bei β ≤ 4.3·10⁻⁴ (D265-SC, BEDINGT); D248 liefert keine A(s)-Schranke; D303 keine stark gekoppelte RG-Stufe.
- Fehlende Implikation: A_k(s)^{L₀/s} ≤ 1/4800 für ein s ∣ L₀ bei β(a), gleichmäßig in a. OFFEN. Notiz: research_notes/YM T1 Abschluss Konsolidierung/schritt2_freie_energie_2026-12-18.md §5.
- Anomalie: D248-Faktor 16 (RESEARCH-LOG:7080) vs. 32 (Z. 7266) — Abgleich offen.

## T1: D_k(ℓ) direkt aus dem effektiven Maß (2026-12-18)
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
- Exakte Kürzung: extensive Terme, nicht windende Polymere, Normierungen (K1–K4). Überlebend: UV-Inkremente ΣΔ_m, Stufe-0-Nullmodenterm, windende Stufe-0-Cluster.
- Faktor 16 vs 32 (D248): 32 korrekt (16|Λ_p|+|Λ_q|, RESEARCH-LOG Z. 7120). Anomalie geschlossen.
- B_UV ≤ 10⁻⁴ bei Γ ≈ 125 (β̂₀ = 2^224), gleichmäßig in a und für alle vier Boxen: kein Engpass.
- Stufe-0-Nullmodenterm d_k^{(0)} = (3/2)ln β̂₀ + C (SU(2); BEDINGT auf Laplace-Asymptotik; zwei unabhängige Zählungen inkl. D178): bei 2^224 ≈ 232.9 je Box, D₄ ≈ 3493.5 gegen Ziel 1/160.
- Befund (0.85): Jede Historie mit schwach gekoppelter Stufe 0 gibt D₄ ≥ 1/160; Restdefizit ist kein Schätzverlust, sondern die Stufe-0-Kopplung (2^224 statt O(1), ≈ 10⁶⁸ RG-Schritte). Notiz: research_notes/YM T1 Abschluss Konsolidierung/schritt2_freie_energie_2026-12-18.md §6.
- Nachtrag (2026-12-18): §6.5 ist Dublette von Satz 231 (T205 §4) und D178. §7 (Satz 53) ist Dublette von §3/§3a. §8 Nullmodensektor: d_k = 2log(1+A(ℓ))−log(1+A(2ℓ)) exakt, (3/2)ln β = Zustandsturm der 3 räumlichen Holonomien, physikalisch, Vorzeichen +. Reduziertes Modell (T013 §28, Lücke ≥ 0.1096 g^{2/3}): T1 verlangt g^{2/3} ≥ 77/98/123/155 (A1–A4, rigoros) bzw. 28–57 (numerisch). Im Gültigkeitsbereich g ≲ 1 bleibt A_k = O(1). OFFEN.
- Rekonstruktion 2026-12-18 (Notiz §9): Klassen H1–H9 und Satz 53–58, T170/T171, Satz M, D178, D292 aus Originalen; T1 durch Kombination NICHT geschlossen. Fehlende Verbindung (M1′)(a)–(d) über das Kopplungsfenster zwischen D265 (β ≤ 4.3·10⁻⁴) und UV-Schwelle (log₂β̂ ≥ 710, D201; nicht 2^224). Refuter-Korrekturen: Satz-M-T_top-Zuordnung prototype 0.6; zustandsweise Erhaltung unter Kompression widerlegt; nur T150 Satz 56 in Lean.
- (M1′)-Angriff 2026-12-18 (Notiz §10): Defekt-Identität/Teleskop/Rekursion = T148 §1–2 (ADOPT, nicht neu). Neu: Satz 10.1 Gesamtleckage der Endklasse ≤ C·b_J·⟨H⟩ unter H-OBL (I−Π ≤ C b_J H), Stufenzahl geht nicht ein; Lemma 10.2 ⟨H⟩_ℓ ≤ (2/ℓ)d(ℓ/2) (BEWIESEN). (d1) exakt reduziert, (c) A_eff ⪰ 0 nur unter Verflechtung W P_K = P_G W (Refuter-Korrektur), RP räumlich offen; (a), (b), (d2), H-OBL wechselwirkend OFFEN; Zielkonflikt L′ zwischen (b) und (d1) quantifiziert. Scharfe/T171-Klassen bleiben DO-NOT-RE-ATTACK (T186).
- (M1′)-Angriff 2 (Notiz §11, 2026-12-18): Defekt-Identität = Adjungierte von T148:24 (ADOPT). Neu, Refuter confirmed: Verflechtung W P_K = P_G W für vakuumadaptierte Quaternionklasse (0.9), Vakuum exakt erhalten (0.85), H-OBL ⇒ QT_bQ ⪯ C(1+ln 1/C)Q via T109 §5 (0.9), exakte Zerlegung T = X+Y mit R_eff ≤ R⁰ ≤ R_eff + ‖Y‖ΣR_eff(rb) + Tr(QT^j) (0.95, endlichdim.). Research: Haar-Polymerform (a) via Hoeffding (ν_c ≪ Haar offen), zeitliche RP (Γ_b-Symmetrie offen). OFFEN: H-OBL wechselwirkend (Alias/Dispersion/Fock ohne SU(2)-Ersatz), (b), (d2) (Grob⊗Fein-Faktorisierung fehlt; Schwanz nur über d_k(L₀/2)). Nichtleerer Parameterdurchschnitt mit zertifizierten Konstanten NICHT beweisbar.
- (M1′)(d2) relativ (Notiz §12, 2026-12-18): (d) ⇒ einseitige Form (d⁺) 2Σw_kΔf_k(L₀) ≤ 1/320 − B_UV, 2L₀-Vergleich entfällt (BEWIESEN, Lean YM_TONN_one_sided_d4). Exakte Vakuumnormierung hebt extensive Anteile vor jeder Spurschätzung auf; B spurklasse (D265/RECON-D32). Relative Kette: D₄⁰ ≤ 2Σ_k w_k(Γ_k/(1−θ_k))R_eff,k(L₀) (BEWIESEN, Lean YM_TONN_chain, YM_TONN_relative_remainder). NICHT geschlossen: θ(L₀) (Feinanteil umlaufender Anregungen; unter H-OBL ≤ (C/L′)L₀⟨E⟩_exc, Regress bis θ→1 bei Zeiten ~b) und δ_s (relative Ein-Schritt-Defekte nahe Grob-Cutoff) ohne Satz; (b), ν_c ≪ Haar offen.
- Direkte Spektralrekonstruktion (Notiz §13, 2026-12-18): Satz 13.1 BEWIESEN unter H-OBL, Haiku-Refuter confirmed (0 Verletzungen): ν_i(B) ≥ e^{−bE_i}(1−CbE_i), R⁰(L₀) ≤ (1−CbΛ)^{−L′}R_eff + T_Λ; ersetzt θ, δ_s, dyadische Kette, B_UV, (d) (ELIMINATE). Satz 13.3a BEWIESEN: T_Λ unabhängig von (b) (Block-Gegenbeispiel E = 0). Satz 13.3b BEWIESEN, Refuter confirmed: 1/(Cb) ≤ κ*E₁. T_Λ verlangt f bei t₀ ≈ (0.18–0.36)L₀ (Gas-Kontrollmodell) = T151 §6/B4. T1 NICHT geschlossen. DO-NOT-RE-ATTACK: T_Λ über UV/Wärmeleitung/Mehrskalen; (b) auf feineren Skalen. Interagierendes H-OBL: OFFEN, kein Korpusbeweis.
- §14 (2026-12-18, reuse-first §23): Vergleichslast §10–§13 war Artefakt der Kompression B = W*TW. Satz 14.1 (Haiku-Refuter E1/E2 confirmed): exakter Pushforward ⇒ Λ_eff = Λ_orig, D265 §1–2 auf Original-Transfermatrix ⇒ T1 ⇐ (a)+(b)_exakt; ELIMINATE (c), (d), B_UV, H-OBL, θ, δ_s, T_Λ. Kein Fortschritt in der Schwierigkeit: (b) = Confinement-Kern (D289), jetzt inkl. UV-Gleichmäßigkeit; Lokalität der Aktivitäten und Produkt-Referenzmaß gehören zu (a)/(b). Externe Lean-Suche: nichts verwendbar.
- §15 (2026-12-18, Notiz §15): Normierung V_∅ nicht pro Block; ~~§14 ELIMINATE von H-OBL/θ/δ_s/T_Λ~~ zurückgenommen (Λ_orig = Λ(V_∅) + Λ_coarse). Dezimationsabbildung: Strukturpflichten exakt, KP nur bei β ≤ 4.3·10⁻⁴ (Gitterskala), Resummation zirkulär (T186). Mittelnde Abbildungen: (S1)–(S3) OFFEN. Refuter abgebrochen: UNVERIFIED.
- §16 (2026-12-19): Satz 16.1 Schwelle 1/160 → 1/47 (Zellüberdeckung, `code/m1prime/s16_entry_threshold_cover.rs`): Haiku-Refuter prototype 0.55, nicht in Lean. **Verbindlich bleibt 1/160**; keine weitere Schwellenoptimierung (Owner). ~~B_UV eliminiert~~ (Refuter research 0.70) und ~~O-1 ⇔ Confinement~~ (Refuter kill 0.80) sichtbar korrigiert: bewiesen ist nur O-1 ⇒ Flussgewichtsschranke (FluxNecessity), Umkehrung OFFEN.
- §17 (2026-12-19): Externe Zertifizierung abgeglichen. `combined_acceptance` (OpenAI-Einreichung 27.10.2026, Prüfpaket yang-mills-group/YM @319ecd5, Apache-2.0, EXTERN) hier gebaut (Lean 4.32). Brücke YM-001 (`formal/YM001/YM_TONN_OpenAIBridge.lean`, `YM_TONN_OpenAIComposed.lean`, `YM_TONN_ExtLink.lean`, `YM_TONN_AcceptanceLink.lean`): H5 (hconvN/hconvp) und die gleichmäßige Lemma-5.3-Konstante B durch `Converges` ersetzt, `theoremA_ext` ohne B_UV; nur Standardaxiome. Haiku-Refuter prototype 0.55 (Abstraktion treu; Nichttrivialität ν ≠ 0 nicht gesichert). Rest: O-1 OFFEN, herr (Banach–Steinhaus) und hL53fin (Gitter-Lemma 5.3) von Hand, hOS/hD/hP EXTERN.
- O-1-Angriff Zentrumsteil (2026-12-19, `scratchpad`-Ableitung, Notiz §17.5): r_S = ⟨∏ e^{−β trU_p}⟩, 1 − r_k = 2·w_odd BEWIESEN (mod. Transferdarstellung). DO-NOT-RE-ATTACK: untere Schranken für r_k über Jensen, Charakterpositivität/GKS, Satz 25, Positionsmittelung — falsche Richtung oder gruppenblind (gelten für U(1)). Offen: obere Schranke für w_odd(L) bei festem ℓ, gleichmäßig in a.
- Finale Komposition (2026-12-19, reuse-first; Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4): `formal/YM001/YM_TONN_WilsonBounded.lean`, `YM_TONN_TheoremA_WilsonBounded` = ADOPT `TheoremAChain.YM_TONN_theoremA_bounded` + COMPOSE `WilsonZ` (D20). Entlastet in Lean: TransferFamily, hfam, hL53, BUV (=0 echt, kein UV-Ersatz bei konkretem Z), j/Λ/hΛ/hΛinf/hhalf (konkrete Wahl j = clog₂⌈p/(a·L0)⌉, `hhalf_jSc`). Axiome [propext, Classical.choice, Quot.sound], kein sorry. Offen: R3entry (= O-1 = T1; R′ ⇒ T1 via `entry_of_spectral`, T1 ⇒ A₁ ≤ 1/1279 via `entry_forces_spectral`, gruppenblind ausgeschlossen via `maxwell_excludes`: KEIN mass-gap-freier Weg im Korpus), hT (D20 für Korrelatoren: nur Hand; Lean-Bausteine vorhanden: `exists_eigenbasis`, `hasSum_trace_pow`, `wilson_cyclic`; fehlt: Spur mit Einsetzung + Reindex-Abgleich mit `specMu`), hconvN/hconvp (Kontinuums-/Volumenlimes, extern), hint/hOS (Existenz des Spektralmaßes, extern; im Korpus nur `laplace_gap` als Verbraucher), hD/hP (Schnittstelle zum OS-Hilbertraum, extern). Kein unbedingter Theorem A.
- hT-Formalisierung (2026-12-19, reuse-first; Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4): **hT für den echten Wilson-Korrelator BEWIESEN (Lean)**. Neue Dateien in `formal/YM001/` (uncommitted): `YM_TONN_WilsonCorr` (Transport mit Einsetzungen, ADAPT `wilson_cyclic`/`integral_slices`), `YM_TONN_InsertSpec` (Spur mit Einsetzung Tr(T^{L−τ} O T^τ O) = Σ_{m,n} λ_m^{L−τ} λ_n^τ ⟨e_m,O e_n⟩², Parseval, COMPOSE `exists_eigenbasis`/`hasSum_trace_pow`), `YM_TONN_InsertCorr` (`one_point`, `two_point`), `YM_TONN_SpecIndex` (Reindex des Eigenwertspektrums auf ℕ mit Top-Eigenwert bei 0, `tsum_MU_AM`), `YM_TONN_BoundedHalf` (`theoremA_bounded_half`: Kopie von `theoremA_bounded`, hT nur für τ ≤ halbe Periode — die alte Form ist für den periodischen Korrelator jenseits der halben Periode falsch und wird im Originalbeweis nur unter hhalf benutzt), `YM_TONN_WilsonHT` (`wilson_spec`, `MU_eq_specMu`: Σ MU^ℓ = e^{ℓ·specC}·Σ specMu^ℓ; Endsatz `YM_TONN_TheoremA_WilsonHT` mit dem konkreten verbundenen Korrelator `Wcorr`, ohne freie T/am/dg/μ). Axiome [propext, Classical.choice, Quot.sound], kein sorry. `YM_TONN_TheoremA`, `theoremA_bounded`, `WilsonBounded` unverändert. Restprämissen von `YM_TONN_TheoremA_WilsonHT`: R3entry (= O-1 = T1, OFFEN), hconvN/hconvp (jetzt über den konkreten Wcorr), ν/hint/hOS, E/ψ/hD/P/hP.
- Konvergenz/OS-Einordnung (2026-12-19, Suchlog Notiz §17.20): hconvN/hconvp = Existenz des Kontinuums- und Volumenlimes des Wilson-Korrelators entlang der gegebenen Folge — OFFEN (Clay-Kern, keine interne Entlastung möglich; eine Teilfolge/limsup würde den Zielsatz umdefinieren). ~~hint/hOS = Bernstein–Widder/Helly für den Limes: etablierte Mathematik, in Mathlib nicht vorhanden (Formalisierungslücke);~~ (korrigiert 2026-12-19, §17.21: Bernstein–Widder unnötig, Helly = Mathlib-Prokhorov auf kompaktem Raum vorhanden) zusätzlich bei t = 0 Straffheit (keine Masse bei E → ∞) nötig — folgt nicht aus den vorhandenen Lean-Sätzen. Extern: yang-mills-group/YM @319ecd5 `TraceExtension/LaplaceLimit.laplace_compact` (Lean 4.32, nicht importierbar) setzt ν voraus (Stetigkeitssatz, kein Existenzsatz) → entlastet hOS nicht, auch mathematisch nicht. hD/hP = OS-Rekonstruktion (Osterwalder–Schrader 1973/75): EXTERN, in keiner verfügbaren Lean-Bibliothek; das externe `ChallengeSpec.Reconstructed` ist Zielspezifikation, kein Beweis. Kein unbedingter Theorem A.
- Kontinuumslimes/Straffheit/Rekonstruktion (2026-12-19, reuse-first, Notiz §17.21; Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4): **NEU BEWIESEN (Lean)** `formal/YM001/YM_TONN_LaplaceZero.lean`: `YM_TONN_laplace_rightCont` (hint ∧ hOS ⇒ S rechtsstetig in 0, d. h. kein Spektralmassenverlust ist notwendige Folge) und `YM_TONN_laplace_zero_of_pos` (hOS für t > 0 + Rechtsstetigkeit ⇒ hOS bei t = 0); Standardaxiome, kein sorry. **Momentenschranke** sup_N ∫E dν_N < ∞: folgt NICHT aus D17/D20 (diese begrenzen angeregte Gewichte r_k nach oben = Kontrolle niedriger Energien; das Moment kontrolliert hohe Energien) und ist für O, β beliebig in WilsonHT falsch (Gitterobservable fester Gittergröße: ∫E dν_N = a_N⁻¹·∫E^lat dν^lat → ∞; Hand-Skizze) → C/R-Schranke nicht ableitbar, nicht als Annahme eingeführt. **Restinhalt (irreduzibel):** (A) R3entry = T1 entlang der Folge a_N (T1 ⇒ R3entry mit L0 N p := L₀(a_N); Umkehrung nur entlang der Folge und für die gegebene β-Familie); O-1 nur bis auf Konstanten äquivalent (hinreichend A_k ≤ 1e-4, notwendig A₁ ≤ 1/1279, `EntrySpectral`). (B) Eindeutigkeit der Häufungspunkte von Wcorr im Kontinuumslimes N → ∞ bei festem Volumen (Kompaktheit gratis: |Wcorr| ≤ 2Mo²; Volumen-Teilfolge durch Umindizieren von p in WilsonHT absorbiert, bis auf Boxanpassung T188). Extern: volle N-Konvergenz nur für die OpenAI-Familie C (EXTERN, v4.32), Übertragung = T188 O1/O2. (C) Kein Massenverlust (S rechtsstetig in 0): notwendig (Lean); mit (B) und Lücke hinreichend für hint/hOS über Helly auf [0,∞] (etabliert; Lean-Aufbau nicht gemacht). (D) hD per Konstruktion (Vervollständigung), hP = Spektralsatz + Laplace-Eindeutigkeit, RP des Limes (Osterwalder–Seiler 1978): etabliert, EXTERN-formal, setzen (B) voraus. Kein unbedingter Theorem A.
- Kontinuumshindernisse entfernt (2026-12-19, Notiz §17.22; Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4): **NEU BEWIESEN (Lean)** `YM_TONN_SpectralLimit` (Schwanzungleichung (1 − e^{−tR}) ν([R,∞)) ≤ S(0) − S(t), kompaktifizierter Positivzeit-Limes, Masse bei E = ∞ unsichtbar für t > 0), `YM_TONN_PosTimeGap.YM_TONN_posTime_gap`, `YM_TONN_WilsonPosTime.YM_TONN_wilson_posTime_gap`: für den echten Wilson-Korrelator folgt **aus R3entry allein** die Existenz iterierter Teilfolgen-Limiten S mit S(t) = w̄∫u^t dP̄ ≤ e^{−mt} S(0) (t > 0), S(0) = w̄ — ohne hconvN/hconvp/ν/hint/hOS/hD/hP, ohne Bernstein–Widder, Momentenschranke oder Straffheit. Neubewertung: ~~(B) Eindeutigkeit irreduzibel~~ für das Existenzziel ELIMINIERT (Clay verlangt Existenz; Vollfolge = Architektur); ~~(C) Massenverlust irreduzibel~~ für die Rekonstruktion ELIMINIERT (nur Positivzeit-Daten; Kontaktmasse bei E = ∞ unsichtbar). Offen und echt: R3entry; **Nichttrivialität** (Masse von P̄ bei u > 0, sonst Lückenaussage leer); gemeinsame Konvergenz aller Schwinger-Funktionen (Diagonalargument, nicht in Lean), n-Punkt-RP und O(4) des Limes (EXTERN). Kein unbedingter Theorem A.

- 2026-12-19 cert4 (frischer Build aus Repo-Quellen, Lean 4.35.0/Mathlib /opt/lean-mathlib): 44 Module, rc 0, errors 0. `#print axioms` gegen cert4-Oleans: wilson_posTime_gap, posTime_gap, posTime_limit, tail_compact, tail_inv, discrete_rep, TheoremA_WilsonHT, laplace_zero_of_pos — nur [propext, Classical.choice, Quot.sound]. Audit-Datei: scratchpad/cert4audit/Audit.lean.
- Nichttrivialität/gemeinsame Konvergenz/Rekonstruktionsschnittstelle (2026-12-19, Notiz §17.23–§17.24; Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4): **NEU BEWIESEN (Lean, Standardaxiome, kein sorry)**
  - `YM_TONN_JointLimit`: gemeinsame Positivzeit-Limiten für abzählbare Familien (Tychonoff + Prokhorov, kein Diagonalargument von Hand); `YM_TONN_wilson_posTime_gap_joint` (echter `Wcorr`, alle F : Ob längs einer Teilfolgenwahl, aus R3entry allein); `YM_TONN_mass_of_lower`, `YM_TONN_pos_iff`, `YM_TONN_cs`, `YM_TONN_limit_RP` (RP in der Zeit); `YM_TONN_wilson_nontrivial_of_scale` (BEDINGT auf Skalensetzung der Trajektorie); `YM_TONN_R3entry_beta_zero` (rectDefect = 0 bei β = 0).
  - `YM_TONN_DenseExtension`: `YM_TONN_iter_extend`, `YM_TONN_Wcorr_lipschitz` (|ΔWcorr| ≤ 2(Mo+Mo')δ, gleichmäßig in β ≥ 0, L, τ), `YM_TONN_wilson_dense_extend` (Konvergenz für jede gleichmäßig approximierbare Observable längs derselben Teilfolgen).
  - **Befund (§23, Lean):** R3entry ist bei β ≡ 0 erfüllt; die Prämissen der Kette lassen einen trivialen Limes zu. Nichttrivialität ist daher eine Eigenschaft der Trajektorienwahl (Skalensetzung, RESEARCH-LOG Z. 2268), nicht eine Folge von R3entry. Abweichung T1-Zeile („β(a) → ∞“) vs. Lean-R3entry dokumentiert.
  - **Konsolidierte offene Pflicht:** eine Trajektorie mit (Scale) ∧ R3entry (ersetzt die getrennten Punkte R3entry und Nichttrivialität; keine neue Pflicht). Weiter OFFEN: mehrzeitige n-Punkt-Funktionen (Formalisierung), O(4) (EXTERN). Theorem A nicht unbedingt bewiesen.
- 2026-12-19 cert6 (frischer Build aus Repo-Quellen, Lean 4.35.0/Mathlib): 46 Module, rc 0, errors 0. `#print axioms` (cert6-Oleans) für alle 15 geprüften Sätze (JointLimit, DenseExtension, WilsonPosTime, TheoremA_WilsonHT, LaplaceZero): nur [propext, Classical.choice, Quot.sound].
- Gemeinsame Trajektorie / Einstiegsskala (2026-12-19, Notiz §17.25; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4): **NEU BEWIESEN (Lean, Standardaxiome, kein sorry)** `YM_TONN_EntryScale`: `YM_TONN_excited_of_lower` (δ ≤ rectDefect ⇒ angeregtes Spektralgewicht ≥ e^{δ/30}−1 in einer Richtung), `YM_TONN_excited_of_lower_family`, `YM_TONN_TheoremA_WilsonHT_entryScale` (Theorem-A-Lücke und gleichmäßige spektrale Nichttrivialität auf derselben Trajektorie aus δ ≤ rectDefect < 1/160). OFFEN: (E1) Existenz von β(L0) mit δ ≤ rectDefect < 1/160 gleichmäßig in L0; Übertrag auf Vakuumkorrelatoren; ungerader Zentrumssektor; n-Punkt; O(4) EXTERN. Theorem A nicht unbedingt bewiesen.
- Skalierungsfenster (2026-12-19, Notiz §17.26; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4): **NEU BEWIESEN (Lean, Standardaxiome)** `YM_TONN_ScalingWindow`: `corr_le_rpow` (Satz 1 Kern), `sq_sum_le`, `window_lower` (Satz 2 2⇒3, Jensen), `low_level_of_traces` (Brücke EntryScale+(Z) ⇒ tiefes Niveau). **KORREKTUR §17.25:** EntryScale-Schranke ist Spurgewicht in Gittereinheiten, allein keine physikalische Nichttrivialität. Verbleibende Pflicht präzisiert: (Z)+(E) entlang einer Trajektorie mit aL0 ∈ [ℓ₋,ℓ₊] (Lückenfenster) + Übertrag auf lokale Observablen. Theorem A nicht unbedingt bewiesen.
- 2026-12-19 cert7 (frischer Build aus Repo-Quellen inkl. EntryScale, T1SpectralTrace): 49 Module, rc 0, errors 0. ScalingWindow einzeln kompiliert; `#print axioms` EntryScale (4) + ScalingWindow (4): nur [propext, Classical.choice, Quot.sound].
- Gemeinsame Trajektorie über exakte RG-Komposition (2026-12-19, Notiz §17.27; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4): **NEU BEWIESEN (Lean, Standardaxiome)** `YM_TONN_entry_compat` (ScalingWindow): R3entry ⇒ A(L0) ≤ 1/1279 (Wiederverwendung `entry_forces_spectral`, schärfer als x_{1/160}≈1/319) und jede Vakuum-orthogonale Korrelation ≤ (1/1279)^{n/L0}; feste Schwelle erzwingt keine divergente Skala. **WIDERLEGT als Mechanismus / DO-NOT-RE-ATTACK:** exakter inverser RG-Orbit T^k = T_{ka,R_k(β)} für 4D Wilson (keine Abgeschlossenheit: nur 2D exakt, T119 §4; Einzelpfad-Wärmekern entartet, T171 S.115; Kompressionsrang ≥ 2^{L³/4}, T201 S.221). OFFEN: (E1)/(E2) Existenz der durch rectDefect ∈ [δ,1/160] definierten Trajektorie mit a = ℓ0/L0; (E) E₁ ≤ m₊ für lokale eichinvariante Observable; Flusssektor-Obergrenzen (Confinement-Typ, T147); n-Punkt; O(4) EXTERN. Theorem A nicht unbedingt bewiesen.
- Zwischenwert-Trajektorie (2026-12-19, Notiz §17.28; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4): **NEU BEWIESEN (Lean, Standardaxiome)** `YM_TONN_IVTTrajectory`: Stetigkeit von β ↦ logZ / WilsonZ / rectDefect (konkretes Wilson-Integral), ZWS-Schritt (`ivt_beta`, `ivt_trajectory`: β(L) mit rectDefect = δ exakt aus E1 pro L), `ivt_beta_unbounded` (E2 ⇒ β(L) → ∞), `wilson_ivt_joint` (Trajektorie a = ℓ0/(L+1) in `wilson_posTime_gap_joint` + EntryScale eingesetzt). OFFEN präzisiert: E1 = Laplace-Obergrenze bei festem L (Untergrenze T098 L.2.1 vorhanden; Twist-Eater H¹=0 nichtentartet, unverdrillte flache Menge singulär); E2 nur für β < β_sc (Starkkopplung); low_level_of_traces auf Trajektorie nicht einlösbar (Querschnittsvergleich fehlt). Theorem A nicht unbedingt bewiesen.
- E1 über Zentrums-Twist (2026-12-19, Notiz §17.29; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4): **Lean (Standardaxiome):** `YM_TONN_rectDefect_ge_of_excited`, `YM_TONN_eight_log_ge`, `YM_TONN_ivt_trajectory_of_excited` (angeregtes Gewicht ≥ 1/15 pro L ⇒ ZWS-Trajektorie für δ ≤ 1/2). **Handbeweis, UNVERIFIED:** E1 für SU(N), rt = Re tr_fund: Sektorzerlegung nach Zentrum C = Z(G)³ ⇒ 1+A ≥ 2|C|/(2|C|−1), sobald ein Twist-Verhältnis Z_c/Z ≤ 1/2; Z_c/Z ≤ C_L β^{−3/2} → 0 aus Laplace-Obergrenze um die nichtentartete verdrillt-flache Menge (Twist-Eater, H¹(T⁴;ad)=0, Morse–Bott) und Untergrenze auf dem regulären unverdrillten Stratum (singuläre Strata nicht gebraucht). EXTERN-Standard: Morse–Bott, Röhrenvolumen, Künneth lokaler Systeme. Offen: unabhängige Prüfung; G₂; E2; Querschnittsvergleich.
- E1 Prüfung + Sektorvergleich + E2-Rückwärtsprüfung (2026-12-19, Notiz §17.30; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4): **Zweitprüfung:** Haiku-Refuter (Owner-Freigabe) prototype 0.6, keine Widerlegung, Lücken a–c geschlossen. **Zertifizierte Rechnung:** `solver/ym_twist_hessian.rs`, exakte Ränge mod zwei Primzahlen ⇒ H¹(T⁴;ad) = 0 am Twist-Eater für L = 2, 3 (ker 48/243 = 3V; Kontrolle trivial 57/252). **NEU BEWIESEN (Lean, Standardaxiome):** `YM_TONN_CenterSector`: `sector_lower`, `sector_converse`, `largest_crossing`, `largest_crossing_unbounded`. **E1-Status:** BEDINGT (Lean-Kette) + geprüfter Handbeweis. Lean-Lücken: verdrillte WilsonZ/Zentrumswirkung, Laplace auf G^M, H¹ für allgemeines L. Singuläre Strata nicht nötig. **ELIMINIERT für E1:** Querschnittsvergleich (nur der kubische Term 8·d(0,A1) wird gebraucht). **E2:** Am Kreuzungspunkt folgt aus `sector_converse` ein Flusssektorgewicht < 1/640. E2 ist damit die Flussunterdrückung bei schwacher Kopplung, also O-1 (D252/D264) in Sektorform: keine neue Pflicht, keine Clay-Äquivalenz behauptet, OFFEN. G₂ ist nicht abgedeckt.
- 2026-12-19 cert10 (frischer Build aus Repo-Quellen inkl. CenterSector): 52 Module, alle rc 0, errors 0. `#print axioms` CenterSector (4): nur [propext, Classical.choice, Quot.sound].
- E1-Formalisierung + E2-Kreuzungslogik (2026-12-19, Notiz §17.31; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)
  - **NEU BEWIESEN (Lean, Standardaxiome):**
    - `YM_TONN_CrossingE2`: `crossing_iff` (exakte schwächste Bedingung für β⁺→∞), `crossing_iff_monotone`, `laplace_upper(_real)`, `shell_summable`, `laplace_lower`, `laplace_ratio`, `E1_of_laplace`.
    - `YM_TONN_TwistCohomology`: `twisted_H1_zero`, `twisted_H0_zero` für jedes L, über beliebigem Körper. Künneth/lokale Systeme sind damit ELIMINIERT.
  - **KORREKTUR:** `largest_crossing_unbounded` setzt festen-β-Abfall voraus; die schwache Form ist erst `crossing_iff`.
  - **E1:** BEDINGT nur noch auf (G) Haar-Unterniveauvolumen auf G^M, (S) Spurformel Tr(ΩT^L) im Wilson-Kern, (P) Ωφ₀ = φ₀.
  - **E2:** Das Gegenmodell (Haiku, nachgerechnet) zeigt, dass die vorhandenen Identitäten CP nicht erzwingen. Nötig ist eine Lückenschranke im endlichen Volumen bei schwacher Kopplung (= O-1). OFFEN, keine neue Pflicht.
- 2026-12-19 cert11 (frischer Build aus Repo-Quellen inkl. CrossingE2, TwistCohomology): 54 Module, alle rc 0, errors 0.
- E1 im Wilson-Rahmen (2026-12-19, Notiz §17.32; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)
  - **NEU BEWIESEN (Lean, Standardaxiome):**
    - `YM_TONN_TwistTrace`: `twisted_trace`, `top_rigid`, `sector_kernel`.
    - `YM_TONN_CenterTwist`: `twc`, `A'_twc`, `B'_twc`, `measurePreserving_twc`, `kern_twc`, `twisted_pos`, `sector_wilson`.
    - `YM_TONN_E1Wilson`: `exists_top`, `excited_unique`, `E1_kernel`, `E1_wilson`, `ivt_trajectory_of_G`, `E2_necessary`.
  - **(S) erledigt. (P) ELIMINIERT**, durch Fallunterscheidung statt Vakuum-Neutralität. E1 ist auf die einzige Hypothese (G): Z_c ≤ Z/2 reduziert.
  - Vakuität: Für z = 1, μ₀ = 0 und G₂ ist hG unerfüllbar.
  - Zweitprüfung Haiku-Refuter: prototype, 0.65.
- E1 (G), SU(2) (2026-12-19, Notiz §17.33; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)
  - **NEU BEWIESEN (Lean, Standardaxiome):** `YM_TONN_SU2`, die konkrete SU(2) = S³ ⊂ ℍ mit Haar-Wahrscheinlichkeitsmaß (toSphere), Linksinvarianz, `isRep_SU2`, `-1` zentral. Darauf `YM_TONN_ivt_trajectory_SU2`, nur noch mit hG.
  - **EVIDENZ (Rust, `solver/ym_zc_probe/`):** Z_c/Z < 1/2 für L = 0 ab β = 1 und für L = 1 ab β = 2.
  - **ANOMALIE OFFEN:** Steigung bei L = 0, β 32 → 64, beträgt −0.39 (erwartet ≤ −1.5).
  - **E1: NICHT unbedingt.** Offen sind G2–G5: verdrillte Wirkungsdarstellung, scharfe S³-Kugelvolumina, flaches Stratum, verdrillte Klassifikation, Hesse und Kompaktheit.
  - E2 nicht angegriffen.
- 2026-12-19 cert12 (frischer Build aus Repo-Quellen inkl. TwistTrace, CenterTwist, E1Wilson): 57 Module, alle rc 0, errors 0. Zusätzlich YM_TONN_SU2 frisch gegen die cert12-Oleans gebaut (0 Fehler). `#print axioms` aller neuen Hauptsätze: nur [propext, Classical.choice, Quot.sound].
- E1 (G), SU(2): G3 und L = 0 (2026-12-19, Notiz §17.34; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)
  - **NEU BEWIESEN (Lean, Standardaxiome):**
    - `YM_TONN_SU2Volume.YM_TONN_haar_ball_cube` (G3: c r³ ≤ μ(B(g, r)) ≤ C r³), dazu die Streifenschranken `toSphere_strip_le` und `toSphere_hstrip_ge`.
    - `YM_TONN_SU2Single`: `twisted_point`, `vol_tw` (≤ K t^{9/2}), `vol_un` (≥ c β⁻³), `YM_TONN_single_site_ratio`.
    - `YM_TONN_SU2SingleBridge`: G2 bei L = 0 (`YM_TONN_twisted_integral_L0`, `YM_TONN_untwisted_integral_L0`). **`YM_TONN_hG_L0`: hG(0) unbedingt.**
  - **OFFEN:** hG(L) für L ≥ 1. Es fehlen die Gitterkombinatorik der Zeit-Fubini-/Axial-Reduktion auf das Einplatzproblem und G2 für allgemeines L. E1 ∀L daher weiter BEDINGT; E2 nicht angegriffen.
  - **ANOMALIE:** Die Hypothese „Exponentenfehler bei L = 0“ ist WIDERLEGT, denn bewiesen ist R ≤ C β^{−3/2}. Die MC-Steigung −0.39 ist präasymptotisch oder ein Artefakt: INCONCLUSIVE.
- 2026-12-19 cert13 (frischer Build aus den Repo-Quellen inkl. SU2, SU2Volume, SU2Single, SU2SingleBridge): 61 Module, alle rc 0, errors 0.
  - Danach `SU2SingleBridge` mit `YM_TONN_ivt_trajectory_SU2_from1` erneut gegen die cert13-Oleans gebaut: 0 Fehler. Dieser Satz ist der SU(2)-Trajektoriensatz, in dem hG nur noch für L ≥ 1 vorausgesetzt wird.
  - Die Statement-Korrespondenz von hG(0) ist typgeprüft: `hGbody 0` wörtlich aus `YM_TONN_ivt_trajectory_SU2`, Prüfdatei esaudit/N.lean.
  - Axiome aller neuen Hauptsätze: nur [propext, Classical.choice, Quot.sound]. Kein sorry. Nichts committet.
- E1 (G), SU(2): hG(L) für alle L (2026-12-19, Notiz §17.35; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)
  - **NEU BEWIESEN (Lean, Standardaxiome, kein sorry):**
    - `YM_TONN_Axial`: vollständige axiale Eichung (`mp_Ψ`, `measure_axial`).
    - `YM_TONN_AxialSU2`: Fortpflanzung über axiale Ränge (`propagate'`), Ecken-Kommutatoren (`corner`), `flat_of_near`.
    - `YM_TONN_SU2Box`: Def_V (Eichinvarianz), `upper_contain`, `lower_contain`.
    - `YM_TONN_SU2BoxVol`: `vol_upper` (μ{Def σ < t} ≤ K t^{9/2+3m/2}) und `vol_lower` (μ{Def one4 < 1/β} ≥ b β^{-(3+3m/2)}), mit demselben m = mR n.
    - `YM_TONN_TwistBridge`: `wilson_transfer_tw`, `wilson_cyclic_tw` (verdrehtes zyklisches Kernintegral = ∫ exp(β·actTw)).
    - `YM_TONN_SU2BoxHG`: actTw = N₀ − Def σ, action = N₀ − Def one4, `box_ratio`, `twisted_box`, `untwisted_box`. **`YM_TONN_hG_all`: hG(L) für jedes L unbedingt.** **`YM_TONN_ivt_trajectory_SU2_uncond`: SU(2)-Trajektoriensatz ohne Hypothese.**
  - **E1 (SU(2)) BEWIESEN:** Für jedes δ ∈ [0, 1/2] gibt es β_L ≥ 0 mit rectDefect(WilsonZ, A1(L+1)) = δ auf jeder Box (L+1)⁴.
  - **Was der Satz NICHT liefert:**
    - keinen Massenlückensatz und kein Theorem A;
    - keine L-gleichmäßige Kontrolle von β_L (Existenz über IVT und „eventually“);
    - keinen Kontinuums- oder thermodynamischen Limes;
    - nichts für G₂ (dort ist hG nach §17.32 unerfüllbar).
  - **E2:** OFFEN, unverändert (Lückenschranke im endlichen Volumen bei schwacher Kopplung = O-1).
  - **Zweitprüfung:** Haiku-Refuter, Urteil confirmed (eng gefasster formaler Anspruch), Konfidenz 0.88. Das genannte Restrisiko, die Herkunft der oleans, ist durch cert14 behoben.
- 2026-12-19 cert14 (frischer Build aus den Repo-Quellen inklusive der 6 neuen Module): 67 Module, alle rc 0, errors 0.
  - Prüfdatei esaudit/S.lean gegen die cert14-oleans: `check_hG_all : ∀ L, hGbody L` (hG wörtlich übernommen) typgeprüft.
  - Axiome von hG_all, ivt_trajectory_SU2_uncond und wilson_cyclic_tw: nur [propext, Classical.choice, Quot.sound].
  - SHA-256-Präfixe der neuen Module: Axial 83552093, AxialSU2 b2d2ae11, SU2Box a891ef41, SU2BoxVol 8337aa2b, TwistBridge 5d473027, SU2BoxHG b3b06df6.
  - Nichts committet.
- E1 strikte Form + E2-Einordnung (2026-12-19, Notiz §17.36; Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4)
  - **NEU BEWIESEN (Lean, Standardaxiome):** `YM_TONN_SU2BoxHG.YM_TONN_hG_all_pos`: für jedes L ein β_L > 0 mit Z_c ≤ Z/2. Gebaut gegen die cert14-oleans: 0 Fehler. Prüfung esaudit/T.lean.
  - **E2:** Die exakte Form ist `hE2` (IVTTrajectory:121): ∀B, für alle großen L und alle b ∈ [0, B] gilt rectDefect(L, b) < δ.
    - Das ist feste Kopplung bei L → ∞, also die umgekehrte Limesreihenfolge zum E1-Mechanismus, der festes L bei β → ∞ betrachtet.
    - Die Konstanten in `vol_upper`/`vol_lower` hängen von L ab (3^{4M}, K^{mR}, mR ~ 3(L+1)⁴). Der E1-Beweis liefert deshalb keine Aussage, die gleichmäßig in L ist. Das ist am Lean-Text geprüft, Status: verified.
    - Über `crossing_iff` verlangt E2 bei beliebig großem β einen kleinen Defekt im großen Volumen. Das ist die Lückenschranke im endlichen Volumen bei schwacher Kopplung, also O-1 (D252/D264, `maxwell_excludes`).
    - **E2 bleibt OFFEN = O-1.** Kein neuer Angriff durch Rekombination, nach der Owner-Regel vom 2026-12-18. Nötig ist ein nichtabelscher Infrarot-Input, und der fehlt im Korpus.
