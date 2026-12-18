# YM-001 — Vollständiger Beweisstand zu Theorem A

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4
- Stand: 2026-12-17 (D283–D291). Lean: `formal/YM001/TheoremAChain.lean`, `formal/YM001/TransferGap.lean`, `formal/YM001/Continuum.lean`.

> **STATUS: THEOREM A IST NICHT BEWIESEN.**
> Dieses Dokument enthält (1) alles, was in YM-001 tatsächlich bewiesen ist, mit Beweis,
> (2) eine in Lean geprüfte Bedingungskette zu Theorem A und (3) die offenen Aussagen im Wortlaut.
> **D284/D285:** Die früheren offenen Aussagen (O-3) und (O-2) sind jetzt Lean-Sätze (`uniform_physical_gap`).
> ~~Offen bleiben nur (O-1) und (O-4).~~ [D297-R: zu stark. Offen sind außerdem die Beziehung O-1 ↔ H_start^it der RP-Route, die Brückenschritte von Hand (RECON-D17/D19/D22) und (Tok-YM); siehe `YM-001-GESAMTFASSUNG-2026-12-18.md` §5.] Dazu kommt eine **angenommene physikalische Eingabe**: die Transferdarstellung der
> Wilson-Zustandssumme (T143 Satz 24; ~~EXTERN Lüscher 1977, Osterwalder–Seiler 1978~~ [D297-R: von Hand bewiesen für jede kompakte G, RECON-D20, Refuter 0.82; Lüscher/OS sind die Herkunft]). Sie ist in Lean Hypothese, nicht Satz.
>
> **D286:** Die undurchsichtige Aussage `Continuum` (O-4) ist ersetzt durch den Lean-Satz `theoremA_concrete`.
> - Aus der Lücke folgen die Gitterschranke 0 ≤ C(t) ≤ e^{−m_* t}C(0), die thermische Unterdrückung, der iterierte Kontinuumslimes und die OS-Spektralaussage E_H([0,m_*))P_⊥ = 0.
> - OS-Rekonstruktion, Spektralsatz, die Konvergenz der externen Konstruktion, Lemma 5.3 und die Gitter-Spektralform gehen als **benannte Hypothesen** ein. Sie sind EXTERN oder von Hand bewiesen, nicht in Lean.
> - (O-4) ist damit nicht geschlossen, sondern auf benannte, nicht-dynamische Verträglichkeitseingaben reduziert (siehe 3.8 und §4).
> - **D287:** (DYADIC) ist eliminiert (`theoremA_allperiods`, 3.9). Jede ganzzahlige Torusseite n ≥ L₀ ist zulässig; die Rate ist dann m_*/2.
> - **D288:** Für beschränkte Observable ist Lemma 5.3 ein Lean-Satz (`theoremA_bounded`, 3.10): Thermik bei halber Periode ≤ exp[(1/75)(15/32)^{2^j}] − 1, |C_per − C_vac| ≤ 6M²ε, ohne Clusterannahme. Die Transfermatrix-Form `hT` des Korrelators bleibt angenommen.
> - **D288:** Für beschränkte Observable ist Lemma 5.3 ein Lean-Satz (`theoremA_bounded`, 3.10): |C_per − C_vac| ≤ 6‖A‖²ε_j bis zur halben Periode, ohne Clusterannahme.
>
> Lean prüft, dass diese genügen. Lean prüft nicht, dass sie wahr sind.

Status-Labels (Projektstandard): **BEWIESEN** (Lean ohne `sorry`/Zusatzaxiome oder nachvollzogene Herleitung),
**BEDINGT** (bewiesen unter benannten Annahmen), **OFFEN**, **EXTERN** (fremde Aussage, nicht selbst geprüft),
**ZITAT** (Primärquelle gelesen), **WIDERLEGT**.

---

## 1. Ziel

**Theorem A (Ziel, nicht bewiesen).** Für jede kompakte einfache Lie-Gruppe G existiert eine nichttriviale
Quanten-Yang–Mills-Theorie auf ℝ⁴, die die Osterwalder–Schrader-Axiome und damit die Wightman-Axiome erfüllt
und deren Hamiltonoperator spec(H) ⊆ {0} ∪ [m, ∞) für ein m > 0 hat.

## 2. Gesamtstruktur

```
Theorem A
  ⇐ Wightman/Lorentz-Schritt und Phasenidentifikation (T130 Schritte 2, 4; von Hand/EXTERN); für G ≠ SU(2) (AVG_G)
  ⇐ theoremA_concrete: E_H([0,m_*))P_⊥ = 0 und 0 ≤ S_F(t) ≤ e^{−m_* t}S_F(0)      [BEWIESEN, Lean, D286]
       unter: (E1′)/OS-Rekonstruktion + Spektralsatz, Converges (EXTERN); D20-Spektralform, Lemma 5.3 (von Hand);
              ~~(DYADIC) Gitterzahl 2^j·L₀ (OFFEN)~~ [D287-R: theoremA_allperiods, jede Periode n ≥ L₀, Rate m_*/2]
       ⇐ gleichmäßige Gitterlücke (in Gitterabstand a und Volumen L)
            Route II (D-Serie, in Lean formalisiert):
              ⇐ uniform_physical_gap: E_k − E_0 ≥ log(32/15)/ℓ₀ für alle a, alle L_j = 2^j L₀   [BEWIESEN, Lean, D284]
                   ⇐ Transferdarstellung Z = ℓc + log Σλ^ℓ (positives T)  [EXTERN Standard; T143 Satz 24]
                   ⇐ chain_seq: 75 D_j ≤ (75 D₀)^{2^j}, D_j ≤ 1/160     [BEWIESEN, Lean, D285]
                        ⇐ rect_step_seq: alle vier Richtungsschritte, Kleinheit sequentiell  [BEWIESEN, Lean, D285]
                             ⇐ one_direction_step d′ ≤ F(d) ⇐ Satz 25 (satz25_tsum)  [BEWIESEN, Lean, D285]
                             ⇐ Transferdarstellung (dieselbe Annahme wie oben)
                        ⇐ (O-1) R3entry: D₀ + B_UV < 1/160 auf Boxen der physikalischen Größe a·L₀ ≤ ℓ₀
                               ⇐ entry_M1   unter (M1′)(a)–(d)              [Implikation BEWIESEN, Lean]
                               ⇐ entry_D271 unter dem D271-Matching          [Implikation BEWIESEN, Lean]
            Route I (Manuskript §7, Theorem B): (IR_Q) ∧ (ρ_fib) ⇒ (M_W)     [Implikation BEWIESEN, T046/T188]
```

Route I und Route II sind zwei unabhängige Wege zur gleichmäßigen Gitterlücke. Beide enden an offenen Aussagen:
Route I an (IR_Q) und (ρ_fib), Route II nur noch an (O-1) (plus Transferdarstellung). Die Kontinuumsstufe (O-4) brauchen beide.
Dieses Dokument formalisiert Route II, weil sie die zuletzt bearbeitete und quantitativ schärfste ist.

## 3. Was bewiesen ist

### 3.1 Satz C — Massenlücke im Gitter bei starker Kopplung (BEDINGT auf Kotecký–Preiss, Jensen, Hoeffding; alle EXTERN)

**Aussage.** Für die Wilson-Gittertheorie mit G = SU(2), SU(3) oder G₂ in d = 4, 0 ≤ β ≤ 4.3·10⁻⁴ und
räumliche Torusseite L ≥ 8 gilt:
- Λ_k ≤ 216·L⁴·ρ^{4L} mit ρ = 424e(e^β − 1) ≤ 1/2;
- der gewichtete Doppeldefekt erfüllt 2Σ_k m_k Λ_k ≤ 1728·L⁴·ρ^{4L} < 1/320 (m = (8,4,2,1));
- die Transferlücke erfüllt m_lat ≥ 4 log(1/ρ) − (log 1728 + 4 log L)/L, insbesondere m_lat ≥ 4/5 bei L = 8.

**Beweis.** (D265, `protocol/RESEARCH-LOG.md`.)
1. *Gram-Zertifikat (BEWIESEN, Lean `ResidualCert`).* A = P_G T^L ist positiv und spurklasse.
   Für B = |Aψ⟩⟨Aψ|/⟨ψ,Aψ⟩ gilt 0 ⪯ B ⪯ A (`cs_dominance`), q = ⟨ψ,A²ψ⟩/⟨ψ,Aψ⟩ ≤ λ₀ (`q_le_max`, `q_le_max_tsum`)
   und Z_exc ≤ Tr A/q − 1 (`zexc_le_cert`). Das Sandwich log(1+Z) ≤ D ≤ 2 log(1+Z) gilt auch für abzählbares
   Spektrum (`sandwich_tsum`).
2. *Testvektor ψ = 1 (BEWIESEN).* Eichinvariant, ‖ψ‖ = 1, ⟨Ω,1⟩ > 0 nach Perron–Frobenius.
   ⟨1,Tⁿ1⟩ = Z_open(n), Tr A = Z_tor(L), also Λ := log(1 + Tr R/q) = log Z_tor(L) − log Z_open(2L) + log Z_open(L).
   Die Volumenkonstanten heben sich exakt weg; es wird keine freie-Energie-Dichte gebraucht.
3. *Aktivität (BEWIESEN, Lean `eps_sup`).* e^{(β/N)Re tr U} = c₀(1 + f(U)) mit sup|f| ≤ e^β − 1 (benutzt Jensen 1 ≤ c₀
   und Hoeffding c₀ ≤ e^{β²/2}, EXTERN). E_Haar f = 0, also verschwindet jedes Polymer mit einem Link in genau einer Plakette.
4. *Kotecký–Preiss (EXTERN).* Höchstens 400^{n−1} zusammenhängende Plakettenmengen der Größe n enthalten eine feste Plakette;
   KP mit y = εe^{1+b} ≤ 1/424 gibt Σ_{C∋p,|C|≥m}|Φ(C)| ≤ ρ^m, ρ := 424eε.
5. *Matching-Lemma (BEWIESEN, kombinatorisch).* Im Ausdruck für Λ heben sich alle Cluster mit Zeitspanne ≤ L−1 zwischen
   Torus und den zwei Platten weg; übrig bleiben nur Cluster, die ≥ L Transferschritte überdecken.
6. *Kosten pro Schritt (BEWIESEN).* Ein nicht verschwindendes Polymer enthält pro überdecktem Schritt einen Zyklus aus
   ≥ κ = min(4,L) Zeitplaketten, also |C| ≥ κL. Damit |Λ_k| ≤ 27·V_k·ρ^{4L}, V_k = 2^{k−1}L⁴, also Λ_k ≤ 216 L⁴ρ^{4L}.
7. *Zahlen (BEWIESEN, Lean).* `rho_half`: β ≤ 43/100000 ⇒ ρ ≤ 1/2. `multiplicities` + `cert_small`:
   2Σ m_kΛ_k ≤ 1728·L⁴ρ^{4L} < 1/320 für L ≥ 8. `gap_from_cert`: aus e^{−mL} ≤ e^Y − 1, 0 < Y ≤ 1/2 folgt
   m ≥ −log(8Y)/L; mit Y = Λ ≤ 216 L⁴ρ^{4L} ist 8Y ≤ 1728 L⁴ρ^{4L}. `gap_value`: bei ρ = 1/2, L = 8 ist das ≥ 4/5.
   **Neu geprüft (D283):** `TheoremAChain.theoremC_gap` setzt Schritt 7 in Lean zusammen; die Konstanten 216·8 = 1728
   passen zwischen `gap_from_cert` und `gap_value`. ∎

**Tragweite.** Satz C ist **gruppenblind**: Er nutzt nur Kompaktheit und Haar-Mittelwert 0. Kompaktes U(1) besteht
dieselbe Prüfung, korrekt, weil es bei starker Kopplung konfiniert (Osterwalder–Seiler, EXTERN). Maxwell (nicht kompakt)
scheitert korrekt (`maxwell_excludes`: D ≥ 0.0222 > 1/160). Satz C gilt nur bei β ≤ 4.3·10⁻⁴. Der physikalische
Kontinuumslimes braucht β → ∞. Absolute Polymerkriterien versagen ab β ≈ 6.24 grundsätzlich (D40).
**Satz C ist deshalb kein Beleg für Theorem A.**

### 3.2 Gewichtete Grover-Kette (BEWIESEN unter den Schritthypothesen; Lean `WeightedGrover`)

Sei F(s) = −log(1 − (e^s − 1)²/2) und wD_j = 8x₁(j) + 4x₂(j) + 2x₃(j) + x₄(j) mit x_i ≥ 0.
Unter den vier Schrittungleichungen (O-2) und wD₀ ≤ 1/160 gilt für alle j
wD_j ≤ 1/160 und 75·wD_j ≤ (75·wD₀)^{2^j} (`chain`, mit `f_le`, `recursion`, `step_exact`, `iterate`).
Nach zwei Schritten ist wD₂ ≤ 75³·wD₀⁴ ≤ 75·(75·(1/160)²)² < log(450/449) (`two_steps`).
**Lean (D283):** `TheoremAChain.below_threshold`.

### 3.3 Einstieg R3 — die beiden hinreichenden Routen (Implikationen BEWIESEN, Lean)

- `entry_M1`: Liefert die effektive Theorie die D265-Ausgaben (Clusterschranken Λ_k ≤ 27·2^k·L′⁴ρ^{4L′} mit
  L′ ≥ 8, ρ ≤ 1/2, und D_eff ≤ 2Σ m_kΛ_k) und gilt |D₀ − D_eff| ≤ 1/320 − B_UV, dann ist D₀ + B_UV < 1/160.
- `entry_D271`: Sind D265-Anteil ≤ 27/16384, B_UV ≤ 1/320 (D248) und Matching-Transfer D₀ − D_IR ≤ 16/12000 + 1/11999,
  dann ist D₀ + B_UV < 1/160 (Arithmetik `D271_strict_entry_budget`, Rand 4451117/73721856000).

### 3.4 Kontrollen

- **Negativkontrolle `entry_is_needed` (Lean):** Mit wD₀ = 1/100 liegt 75³·wD₀⁴ nicht unter log(450/449).
  Die Zweischrittschranke schließt also nicht ohne einen Einstieg dieser Größenordnung; die Schwelle 1/160 trägt Last. (Kein Notwendigkeitsbeweis, siehe Abschnitt 6.)
- **Maxwell** (`maxwell_excludes`) scheitert korrekt; **U(1) bei starker Kopplung** besteht korrekt (siehe 3.1).

### 3.5 Die Bedingungskette (BEWIESEN, Lean `theoremA_conditional`, Fassung D285) — [D286-R: `theoremA_conditional` ersetzt durch `theoremA_concrete`, siehe 3.8]

Θ indiziert den Cutoff: Gitterabstand a(θ), Einstiegsbox L₀(θ) mit a(θ)·L₀(θ) ≤ ℓ₀, Wilson-Funktion Z_θ
(feste Kopplung, dieselbe Funktion auf allen Boxen und in allen Richtungen).
Gilt **für alle θ** (O-1) und die Transferdarstellung auf allen periodischen Boxen mit positiven ganzzahligen Seiten,
und gilt (O-4), dann gilt Theorem A. Es gibt keine Hypothese `GroverStep` und keine Hypothese `GapCriterion` mehr.
*Fassung D284 (überholt):* ~~Gelten für alle θ (O-1), (O-2) und die Transferdarstellung …~~ [D285-R: (O-2) hergeleitet, 3.7.]
(O-4) erhält als Prämisse die **konkrete** Spektralaussage aus 3.6, keine undurchsichtige Aussage.
~~Nur `TheoremA` selbst ist in Lean undurchsichtig, weil Mathlib weder Wilson-Maß noch OS-Rekonstruktion kennt
(`formal/OBLIGATIONS.md` F1–F3).~~ [D286-R: Es gibt keine undurchsichtige Aussage mehr. Die Schlussfolgerung ist die konkrete
OS-Spektralaussage aus 3.8. Wilson-Maß und OS-Rekonstruktion gehen weiterhin nur über die Zahlen und Maße ein, die sie liefern.]

*Fassung D283 (überholt):* ~~(O-3) `GapCriterion` als undurchsichtige Aussage „Defekt < log(450/449) ⇒ UniformLatticeGap“~~
[D284-R: durch den Satz `uniform_physical_gap` ersetzt.]

### 3.6 O-3 aus der Kette: gleichmäßige Transferlücke (BEWIESEN unter Transferdarstellung; Lean `TransferGap`, D284)

**Satz.** Es gelte für einen Cutoff a: (O-1) wD₀ ≤ 1/160 auf der Box L₀, (O-2) die Schrittungleichungen für alle j
(seit D285 selbst hergeleitet, 3.7),
und die Transferdarstellung auf den Würfeln L_j⁴, L_j = 2^j L₀. Dann gilt für jede Skala j und jedes angeregte
Niveau k ≠ 0 des eichinvarianten Transferoperators T_j auf dem räumlichen Torus L_j³:

  (λ_k/λ₀)^{L₀} ≤ 15/32,  also  E_k − E_0 = a⁻¹ log(λ₀/λ_k) ≥ log(32/15)/(a·L₀) ≥ log(32/15)/ℓ₀.

**Beweis.**
1. *Transferdarstellung (EXTERN, Standard; T143 Satz 24, Lüscher 1977, Osterwalder–Seiler 1978).* Der Wilson-Transferoperator
   T ≥ 0 vertauscht mit dem Gauß-Projektor; auf dem eichinvarianten Raum gilt log Z(ℓ) = ℓ·c + log Σₙ λₙ^ℓ mit
   λ₀ ≥ λₙ ≥ 0. Alle elektrischen Fluss- und Zentrumssektoren sind enthalten; die Schranke gilt also für das ganze
   eichinvariante Spektrum. (`defect_of_transfer`: c und jede volumenextensive Normierung heben sich in
   x₁(j) = dirDefect Z 0 (A1 L_j) = 2 log Σλ^{L_j} − log Σλ^{2L_j} exakt weg.)
2. *Reinheit (`purity_readout`).* Mit wₙ = λₙ^ℓ/Σλ^ℓ ist p = Σwₙ² = e^{−d}. Es gilt p ≤ w₀, also
   (λ_k/λ₀)^ℓ ≤ (1−w₀)/w₀ ≤ (1−p)/p = e^d − 1 für jedes k ≠ 0.
   *Präzisierung des Auftrags:* Die Ungleichung gilt für die ℓ-te Potenz (Eigenwerte von T^ℓ), nicht für λ₁/λ₀ selbst.
3. *Identifikation dⱼ ≤ Dⱼ.* dⱼ = x₁(j) ≥ 0 und Dⱼ = 8x₁ + 4x₂ + 2x₃ + x₄, also dⱼ ≤ Dⱼ/8 ≤ Dⱼ.
   Die Indexierung stimmt mit der Buchhaltung überein: `x1next Z n = x1at Z (2n)`, weil doubleAll(A1 n) = A1(2n).
4. *Kette (`WeightedGrover.chain`).* 75 Dⱼ ≤ (75 D₀)^{2^j} ≤ (15/32)^{2^j} und Dⱼ ≤ 1/160.
5. *Zusammensetzen (`dyadic_transfer_gap`).* e^{dⱼ} − 1 ≤ dⱼ/(1−dⱼ) ≤ 75 dⱼ ≤ (15/32)^{2^j}. Mit ℓ = L_j = 2^j L₀:
   ((λ_k/λ₀)^{L₀})^{2^j} ≤ (15/32)^{2^j}, also (λ_k/λ₀)^{L₀} ≤ 15/32 (`root_le`).
6. *Physikalische Einheiten (`ratio_exp`, `physical_gap`).* λ_k/λ₀ ≤ exp(−log(32/15)/L₀) ≤ exp(−a·log(32/15)/ℓ₀),
   weil a·L₀ ≤ ℓ₀. ∎

**Quantoren, genau.**
- *Cutoff:* Die Schranke log(32/15)/ℓ₀ ist unabhängig von a, **sofern** der Einstieg (O-1) auf einer Box fester
  physikalischer Größe a·L₀(a) ≤ ℓ₀ für jedes a gilt. Die Gleichmäßigkeit in a steckt vollständig in (O-1), nicht in (O-3).
- *Volumen:* nur die dyadischen räumlichen Tori L_j³, L_j = 2^j L₀ (j ≥ 0), jeweils bei festem a. Nicht-dyadische
  Volumina und der Limes L → ∞ sind nicht abgedeckt; der Übergang zur Theorie in unendlichem Volumen gehört zu (O-4)
  (B-COMPAT(ii)).
- *Richtung:* Lean nutzt nur die Richtung 0 (Zeit) auf Würfeln. Wegen der hyperkubischen Symmetrie ist das keine
  Einschränkung. Die übrigen Richtungen gehen über die Schritte (3.7) in die Kette ein.
- *Kein Dimensionskriterium:* Weder die Schwelle log(450/449) noch ein 4D-Volumenkriterium (§12 (R3)) wird gebraucht.
  Die Volumenextensivität (D67.1, Produkt-Gegenbeispiel) wird durch die doppelt-exponentielle Abnahme von Dⱼ bei
  nur linearem Wachstum von L_j aufgefangen.

**Kontrollen.**
- *Negativkontrolle:* Für Maxwell und für kompaktes U(1) im Coulomb-Bereich (masselos) würde der Satz eine positive Lücke
  erzwingen. Also muss dort (O-1) oder (O-2) scheitern. Das passt zu `maxwell_excludes` (D ≥ 0.0222 > 1/160).
  Es ist eine Konsistenzprüfung, kein Beweis.
- *Grenze der Positivität:* Bei verdrillten Randbedingungen ist A = T^nΩ nicht ≥ 0 (D-Log, Zentrumsoperator).
  Dann gilt `purity_readout` nicht. Der Satz gilt nur für periodische Ränder.
- *Prior art im Programm:* D67.1/D68 (`SpectralCertificate.gap_of_purity`, endlich-dimensional, einzelne Box) enthalten
  den Ablese-Schritt bereits. D67.1 nennt auch die gekoppelte Skalierung. Neu in D284 ist nur die Lean-Zusammensetzung mit
  `chain` auf allen Skalen (abzählbares Spektrum, Normierungskonstante, physikalischer Quantor).
  Damit war (O-3) in D283 als eigene offene Aussage **überzeichnet**.

### 3.7 O-2 aus der Transferdarstellung: T143 Satz 25, Ein-Richtungs-Schritt, sequentielle Kleinheit (BEWIESEN unter Transferdarstellung; Lean `TransferGap`, D285)

**Getrennt nach Status.**
- *Angenommene physikalische Eingabe (Hypothese in Lean, EXTERN):* `TransferRep Z i R` für jede periodische Box R mit
  positiven ganzzahligen Seiten und jede Richtung i. Es gibt ein Spektrum μ ≥ 0 (größter Wert zuerst, μ₀ > 0), die Seite
  ℓ = R_i und eine Konstante c pro Zeitscheibe mit
  Z(R) = ℓc + log Σμ^ℓ, Z(2_iR) = 2ℓc + log Σμ^{2ℓ}, Z(4_iR) = 4ℓc + log Σμ^{4ℓ} (dieselbe Funktion Z, dasselbe μ, weil
  sich der Querschnitt beim Verdoppeln in Richtung i nicht ändert). Das ist der Inhalt von T143 Satz 24 (Transferpositivität
  für jede kompakte Gruppe und jede Richtung; Lüscher 1977, Osterwalder–Seiler 1978).
- *Zertifizierte spektrale Implikation (Lean, Standardaxiome):* alles Folgende.

**Satz 25, abzählbar (`satz25_finset`, `satz25_tsum`).** Für a ≥ 0 mit summierbaren a, a², a⁴:
2((Σa²)² − Σa⁴) ≤ ((Σa)² − Σa²)². Mit wₙ = aₙ/Σa, p = Σw², p′ = Σw⁴/p² ist das genau
1 − p′ = 2Σ_{k<l}(w_kw_l)²/p² ≤ (1−p)²/(2p²).
*Beweis.* Endlich per Induktion über die Indexmenge, mit der mitgeführten Hilfsaussage Σa² ≤ (Σa)².
Beim Hinzufügen von x ≥ 0 wächst die linke Seite um 4x²B, die rechte um 4xA(A²−B) + 4x²A² ≥ 4x²B,
wobei A = Σa und B = Σa² ≤ A². Abzählbar folgt es als Grenzwert der Partialsummen, weil die Ungleichung abgeschlossen ist.
Diese homogene Form vermeidet Paarsummen und gilt für unnormierte Gewichte.

**Ein-Richtungs-Schritt (`one_direction_step`, `F_dom`, `spectral_defect`).** Mit d = 2 log S₁ − log S₂ und
d′ = 2 log S₂ − log S₄ (S_k = Σμ^{kℓ}) gilt e^{−d′} = S₄/S₂² ≥ 1 − (e^d − 1)²/2. Ist dieser Ausdruck positiv, was für
0 ≤ d ≤ 3/50 zutrifft, so folgt d′ ≤ F(d). Außerdem ist d ≥ 0 (S₂ ≤ S₁²). Die Konstante c hebt sich exakt weg.

**Sequentielle Kleinheit (`rect_step_seq`), ersetzt `hsmall`.** Auf einer Skala n genügt D = rectDefect(A1 n) ≤ 1/160:
- s₁ = D ≤ 3/50, also x′₁ ≤ F(s₁) ≤ (3/5)D² ≤ D/200;
- s₂ ≤ 2D + D/200 ≤ 3/50, also x′₂ ≤ (3/5)(2.01D)² ≤ D/50;
- s₃ ≤ 4D + D/100 + D/50 ≤ 3/50, also x′₃ ≤ (3/5)(4.03D)² ≤ D/10;
- s₄ ≤ 8.17D ≤ 3/50.

Jede Vergleichsbox-Ungleichung u_i ≤ s_i stammt aus den vorhandenen Pfadidentitäten von `WeightedGrover`
(`rectDefect_path*`, `s_geometry`, `next_is_doubled_comparison_box`), mit Nichtnegativität aus der Transferdarstellung.

**Alle Skalen (`chain_seq`).** Der Einstieg auf Skala j kommt erst aus der Kette. Deshalb sind die Schritte bedingt:
D_j ≤ 1/160 ⇒ (Schritte auf Skala j) ⇒ `step_exact` ⇒ D_{j+1} ≤ 75D_j² und D_{j+1} ≤ 1/160. Per Induktion gilt das für
alle j, und `iterate` liefert 75D_j ≤ (75D₀)^{2^j}. Die Indexierung stimmt: x_i^{next}(n) = x_i(2n).

**Lücke (`uniform_gap_spectral`).** Mit 3.6 folgt (μ_k/μ₀)^{L₀} ≤ 15/32 für jede Spektraldarstellung μ der
Richtung-0-Transfermatrix am Würfel A1(2^j L₀).

**Kontrolle gegen Leerheit (`hypotheses_satisfiable`, Lean).** Die triviale Theorie Z ≡ 0 mit μ = (1,0,0,…) erfüllt die
Transferdarstellung auf allen positiven ganzzahligen Boxen in allen Richtungen und den Einstieg. Die Annahmen sind also
gemeinsam erfüllbar, der Satz ist nicht leer. Zur Physik sagt diese Kontrolle nichts.
Der Quantor über *positive ganzzahlige* Seiten ist nötig: Bei Seite 0 wäre Σμ⁰ nicht summierbar und die Hypothese unerfüllbar.

### 3.8 O-4 konkret: von der gleichmäßigen Transferlücke zum OS-Spektrum (BEWIESEN unter benannten Eingaben; Lean `Continuum`, `theoremA_concrete`, D286)

**Rahmen (wiederhergestellt, EXTERN).** Die Konstruktion OpenAI-YM @3456e5e (T130, RECON D17/D19) ist wie folgt aufgebaut:
- Wilson-Familie auf kubischen 4-Tori mit l = period(p)·denominator(N) Plätzen, Gitterabstand a_N = 1/denominator(N) und Kopplung β = C.beta N p.
- `Converges`: Geglättete Tokenwörter an paarweise verschiedenen Punkten konvergieren **iteriert**, zuerst N → ∞ bei festem p, dann p → ∞ entlang `volumeOrder`, gegen S^mix.
- Es wird keine Massenlücke behauptet. OS-Positivität, Phasenstruktur und θ-Abschluss sind (E1′); E1-tok ist nach Reparatur BEWIESEN (D22).

**Getrennt zu halten.**
- *Angenommene physikalische Transferdarstellung:* `TransferRep` (T143 Satz 24, RECON D20; EXTERN Lüscher, OS).
- *Zertifizierte spektrale Implikation:* alles, was in Lean aus ihr folgt (`uniform_physical_gap`, `thermal_suppression`, unten 1–5).

Sei F ein Tokenwort mit Zeitträger in [ε, s] (OS-Halbraum), ψ_F = GΩ sein Transferrepräsentant und m_* = log(32/15)/ℓ₀.

1. **Gitterschranke (Lean `vacuum_correlation_bound`).**
   - Die zusammenhängende Vakuumkorrelation hat die Spektralform C(τ) = Σ_{k≥1} c_k (μ_k/μ₀)^τ mit c_k = |⟨k|ψ_F⟩|² ≥ 0 (RECON D20; von Hand BEWIESEN).
   - Mit μ_k ≤ μ₀e^{−a m_*} (`uniform_physical_gap`) gilt **0 ≤ C_{a,j}(aτ) ≤ e^{−m_* aτ} C_{a,j}(0)**, gleichmäßig in a, j und F.
   - *Renormierte Observable:* Ein Faktor Z_O kürzt sich im Quotienten C(t)/C(0). Additive Konstanten fallen im zusammenhängenden Teil weg. Mischung ist eine Linearkombination von Wörtern, und c_k ≥ 0 bleibt für das gemischte ψ gültig. Die Schranke braucht keine Operatornorm, gilt also auch für Krümmungstoken mit ‖A‖ ~ a^{−k}.
2. **Thermische Unterdrückung (Lean `zperp_le`, `thermal_suppression`).**
   - Auf dem Würfel der Seite L_j = 2^j L₀ gilt Z_⊥ = Σ_{k≥1}(μ_k/μ₀)^{L_j} ≤ e^{d_j} − 1 ≤ (15/32)^{2^j}, gleichmäßig in a.
   - Das ist die Zustandsdichte-Hälfte von T188 (O1a). Prop 165 (Lücke ohne Kontrolle von Z_⊥) ist damit für diese Familie ausgeschlossen.
3. **Periodische Korrelationen ↔ Vakuum (Lean `torus_vacuum_compat`, `torus_vacuum_close`).**
   - Für diagonale Observable mit A_kk ≥ 0 gilt A₀₀ ≤ (1+Z_⊥)⟨A⟩_Torus. Für |A_kk| ≤ M gilt |⟨A⟩_Torus − A₀₀| ≤ 2M·Z_⊥.
   - Für die Zweipunktfunktion der Tokenwörter wird Lemma 5.3(b,c) des Hauptmanuskripts benutzt (RECON D17; von Hand BEWIESEN): |T_t − V_t| ≤ Z_⊥·B(F,t) + √(Z_⊥·B(F,t)).
   - Die Momentschranke B(F,t) ist die endliche iterierte limsup der Momente bei festem F und t, die `Converges` liefert. Gleichmäßigkeit in t wird nicht angenommen. Das ist **nicht** die gemeinsame Schranke OBL-JOINT-O1, die weiterhin nicht verbraucht wird.
4. **Erhalt im tatsächlichen Limes (Lean `floor_mesh_tendsto`, `iterated_limit_le`, `iterated_limit_nonneg`, `lemma53_error_vanishes`, `thermal_vanishes`).**
   - Kontinuumszeit t wird auf dem Gitter als τ = ⌊t/a⌋ gelesen; a⌊t/a⌋ → t.
   - Eventuell in N gilt T_t ≤ e^{−m_* a⌊t/a⌋}T_0 + η_0(p) + η_t(p) und T_t ≥ −η_t(p), mit η_t(p) = ζ(p)B(F,t) + √(ζ(p)B(F,t)) und ζ(p) = (15/32)^{Λ(p)} → 0. Dabei ist Λ(p) = L_p/ℓ₀ ≤ 2^j wegen a·L₀ ≤ ℓ₀.
   - Abgeschlossene Ungleichungen überleben lim_p lim_N. Also gilt **0 ≤ S_F(t) ≤ e^{−m_* t}S_F(0) für alle t ≥ 0**, in der Limesordnung der externen Konstruktion.
5. **OS-Hilbertraum (Lean `laplace_gap`, `proj_zero_of_dense_span`).**
   - Nach OS-Rekonstruktion und Spektralsatz (EXTERN) gilt S_F(t) = ⟨ψ_F, e^{−tH}P_⊥ψ_F⟩ = ∫e^{−tλ}dν_F.
   - Aus 4 folgt ν_F([0,m_*)) = 0, also E_H([0,m_*))P_⊥ψ_F = 0.
   - {ψ_F} ist total, daher **E_H([0,m_*))P_⊥ = 0, d. h. spec(H) ∩ (0, m_*) = ∅ auf Ω^⊥.**

**Lean-Satz `theoremA_concrete`.**
- *Hypothesen:*
  - (O-1) in iterierter Form `R3entry`: für jedes p eventuell in N, bei der Kopplung der Familie;
  - `TransferRep`;
  - (DYADIC) `hspec`, `hΛ`;
  - D20-Spektralform `hV`;
  - Lemma 5.3 `hL53`;
  - `Converges` `hconvN`/`hconvp`;
  - OS/Spektralsatz `hOS`, `hint`, `hP`, `hD`.
- *Schluss:* P = 0 sowie ν_F([0,m_*)) = 0 und 0 ≤ S_F(t) ≤ e^{−m_* t}S_F(0) für alle F und alle t ≥ 0.
- *Was Theorem A darüber hinaus braucht:*
  - Einphasigkeit bzw. Eindeutigkeit des Vakuums der ausgewählten Phase: T130 Schritt 2 und T188 Satz 166, BEDINGT auf (E1′).
  - Wightman-Rekonstruktion und Lorentz-Lücke: T130 Schritt 4, Standard, EXTERN.
  - Nichttrivialität und alle G: (AVG_G) für G ≠ SU(2).
  - Diese Schritte sind nicht formalisiert.

### 3.9 Jede Periode: (DYADIC) eliminiert (BEWIESEN unter der vollen Transferdarstellung; Lean `every_period`, `theoremA_allperiods`, D287)

**Eingabe.** `TransferFamily` ist T143 Satz 24 / RECON D20 im vollen Wortlaut. Je Richtung und Querschnitt gibt es *ein* Spektrum (μ, c) mit Z = ℓc + log Σμ^ℓ für **alle** Längen ℓ: Die Transfermatrix hängt nur vom Querschnitt ab. RECON D20 deckt alle Perioden ab, ungerade eingeschlossen. Das bisherige `TransferRep` (drei Längen) folgt daraus (`transferRep_of_family`). Das ist keine neue physikalische Annahme, sondern derselbe Satz ohne die Abschwächung auf drei Längen.

**Beweis.** Das ist RECON D16.1–D16.2, angetrieben von der D285-Kette statt von D7:
1. **Monotonie** (`lognorm_step`, `density_mono_side`, `box_mono`): log Σμ^ℓ / ℓ fällt in ℓ (ℓ^s-Normen fallen; Beweis über μ_n ≤ e^{s} mit s = log S/ℓ). Daher fällt die Dichte f(b) = Z(b)/|b| in jeder Seite.
2. **Zwei-Term-Teleskop** (`dens_double`): f(m) − f(2m) = D(m)/(16m⁴).
3. **Seien** n_k = 2^k L₀ ≤ n ≤ 2n_k. Dann gilt:
   - d_n = 2n⁴[f(n⁴) − f(2n,n,n,n)] ≤ 2n⁴[f(n_k⁴) − f((4n_k)⁴)] ≤ 2D_k + D_{k+1}/8 ≤ (17/600)(15/32)^{2^k};
   - es braucht weder f_∞ noch eine untere Schranke für log Z.
4. **Auslesen** (`purity_readout`, `zperp_le`):
   - (μ_i/μ₀)^n ≤ e^{d_n} − 1 ≤ (15/32)^{2^k}; wegen n ≤ 2^{k+1}L₀ folgt (μ_i/μ₀)^{2L₀} ≤ 15/32;
   - **Lücke ≥ log(32/15)/(2aL₀) ≥ m_*/2 an jeder Periode n ≥ L₀**;
   - Z_⊥(n) ≤ (15/32)^{2^k} ≤ (15/32)^{n/(2L₀)}.

**Kette.** `theoremA_allperiods` ist `theoremA_concrete` ohne `hspec`/(DYADIC). Die Eingaben sind:
- die Torusseite n_{N,p} mit eventuell L₀ ≤ n;
- Λ(p) ≤ n/(2L₀), was aus a·L₀ ≤ ℓ₀ und L_p = n·a folgt: Λ = L_p/(2ℓ₀);
- dieselben benannten Eingaben wie in 3.8.

Der Schluss gilt mit Rate m_*/2. Beide Sätze nutzen denselben Lean-Kern `continuum_core`.

**Preis.** Der Faktor 2 entsteht, weil n nur zwischen zwei dyadischen Skalen eingeklammert ist. Auf dyadischen Tori gilt weiter m_* (3.8).

### 3.10 Beschränkte Observable: Lemma 5.3 als Lean-Satz (BEWIESEN unter der vollen Transferdarstellung; Lean `half_period_thermal`, `bounded_connected_close`, `theoremA_bounded`, D288)

**Herkunft.** Owner-Vorschlag D288: aus der bereits geprüften D285-Kette, ohne sie zu rekonstruieren.

**Halbperioden-Thermik** (`half_period_thermal`). Sei L = 2^{j+1}L₀ die Torusseite. Die Vergleichsbox S₁(n) = (n,2n,2n,2n), n = L/2, hat denselben Querschnitt wie der Torus A₁(L) und damit dieselbe Transfermatrix (`TransferFamily`). Mit der Pfadidentität 2341 gilt dirDefect₀(S₁ n) ≤ rectDefect(A₁ n) = D_j ≤ (15/32)^{2^j}/75 (`chain_seq`), und `zperp_le` liefert

  Σ_{k≥1} (μ_k/μ₀)^{L/2} ≤ ε_j := exp[(1/75)(15/32)^{2^j}] − 1.

(Owner-Notation: L_j = 2^jL₀, ε_j mit Exponent 2^{j−1}; hier um eins verschoben indiziert.)

**Torus ↔ Vakuum** (`bounded_connected_close`). In der Transfer-Eigenbasis mit r_k = μ_k/μ₀, a_{kl} = |⟨k|A|l⟩|², d_k = ⟨k|A|k⟩, Σ_l a_{kl} ≤ M², |d_k| ≤ M gilt für τ ≤ h = L/2:

  |C_per(τ) − C_vac(τ)| ≤ 6M² Σ_{k≥1} r_k^h.

Der Zweipunktteil trägt ≤ 2M²z bei, der Einpunktteil ≤ 4M²z. C_vac(τ) = Σ_{l≥1} a_{0l} r_l^τ ist die D20-Spektralform des Vakuumkorrelators.

**Kette** (`theoremA_bounded`). Wie `theoremA_concrete`, aber die Hypothese `hL53` entfällt: Sie wird mit B(F,t) = 6M_F² und ζ(p) = exp[(1/75)(15/32)^{Λ(p)}] − 1 → 0 hergeleitet. Dafür wurde `continuum_core` auf „für große p, für große N“ abgeschwächt, weil τ ≤ L/2 erst für große p gilt (`hhalf`). D286/D287 bleiben unverändert gültig.

**Was dieser Satz annimmt** (die angenommene physikalische Transferdarstellung ist hier von der zertifizierten Spektralimplikation getrennt):
- *Angenommene physikalische Eingabe:*
  - `TransferFamily` (T143 Satz 24, EXTERN);
  - `hT`, die Transfermatrix-Form des periodischen verbundenen Korrelators mit Matrixelementen a_{kl}, d_k (RECON D20, von Hand);
  - ‖A‖ ≤ M gleichmäßig im Cutoff (wahr für Wilson-Schleifen und Charaktere: |χ| ≤ dim).
- *Zertifizierte Implikation (Lean):* Lücke, Thermik, Torus↔Vakuum, iterierter Limes und OS-Spektralaussage.
- *Weiter EXTERN:* `Converges` (dass die beschränkten Observablen renormiert konvergieren), OS und der Spektralsatz.

**Grenze.** Unverschmierte Wilson-Schleifen sind auf dem Gitter beschränkt, konvergieren aber im Kontinuum nur nach Renormierung (Perimeterdivergenz). Gemeint sind daher Observable, die gleichmäßig im Cutoff beschränkt bleiben *und* konvergieren, etwa verschmierte oder gradientengeflossene Schleifen. Genau diese Konvergenz ist `Converges` (EXTERN). Für unbeschränkte Token (Krümmung, ‖A‖ ~ a^{−k}) bleibt es bei Lemma 5.3 / D17 (`theoremA_concrete`). `theoremA_bounded` ist dyadisch (Seite 2^{j+1}L₀). Für beliebige Perioden fehlt die Halbperioden-Thermik.

### 3.11 Summierbare Skalenrekombination (BEWIESEN als Implikation; Lean `Recombination.lean`, D290)

- `spectral_decay`: Hat das Spektralmaß Träger in [m,∞), dann gilt C(τ+s) ≤ e^{−ms}C(τ).
- `eps_sum_lt`: Σ_j ε_j ≤ e^{1/75}/75·15/17 < 0,012 für die D285-Folge ε_j.
- `recombination`: Aus der markierten Abschätzung |C_{j+1}(τ) − C_j(τ)| ≤ K_τ ε_j mit summierbarem ε folgt, dass die Korrelatoren konvergieren. Der Limes ist ≥ 0 und erbt die Abklingschranke. **Die markierte Abschätzung ist Hypothese.**
- **Negativkontrolle `marked_not_from_gap`:** Gleichmäßige Lücke ≥ m bei jedem Cutoff und summierbare Thermik erzwingen keine Konvergenz. Die markierte Abschätzung in UV-Richtung folgt also nicht aus den D285-Daten je Gitter. ε_j misst die Boxverdopplung bei festem β (IR), die Abschätzung verlangt den Vergleich zwischen Cutoffs (UV).
- In IR-Richtung (Zeitperiode, festes a, beschränkte Observable) gilt die markierte Form nach D288 mit K = 6M²(1 + ε_{j+1}/ε_j).
- **Stand:** O-4 ist reduziert auf genau diese UV-Abschätzung, aber nicht geschlossen.

## 4. Die offenen Aussagen (ursprünglich vier; seit D285 nur noch O-1 und O-4)

### (O-1) R3entry — Einstieg auf der physikalischen Trajektorie — OFFEN (trägt seit D284 die Gleichmäßigkeit in a)

**Aussage.** Für alle Gitterabstände a gilt auf der Einstiegsbox L₀(a) mit a·L₀(a) ≤ ℓ₀ (feste physikalische Größe)
wD₀ + B_UV < 1/160, wobei wD₀ der gewichtete Doppeldefekt der Stufe-0-Wilson-Theorie und B_UV das D248-UV-Budget ist.

**Hinreichend (eine von zwei):**
- **(M1′)** (D268): Eine endliche Folge exakter Blockabbildungen 𝓡₁,…,𝓡_J von der Stufe-0-Theorie (β̂₀ ≥ 2^224, mit
  D248-UV-Kontrolle) auf ein effektives Maß μ_eff auf Tori L′ ≥ 8 mit
  (a) Eichinvarianz und Haar-Verschwinden der effektiven Aktivitäten, (b) KP-Kleinheit ρ_eff ≤ 1/2 für die tatsächlichen
  Polymerformen, (c) Reflexionspositivität von μ_eff in jeder Richtung, (d) |D₄^{Stufe 0}(L_p) − D₄^{eff}(L′)| ≤ 1/320 − B_UV,
  (e) Negativkontrolle: für kompaktes U(1) bei schwacher Kopplung scheitert eine von (a)–(d).
- **D271-Matching** (§13.5 des Hauptmanuskripts): Für dieselben physikalischen Wilson-Trajektorien und ein gemeinsames
  positives Referenzmaß sup_N max_{r∈{L,2L}} ‖F_{N,r} − e^{cr⁴}W_{N,r}‖₁ / (e^{cr⁴}‖W_{N,r}‖₁) ≤ 1/12000, mit exakten
  massenerhaltenden Blockkernen und gemeinsamer absoluter Normierung.

**Stand.** Keine der Bedingungen (M1′)(a)–(d) ist für die erzeugte Wirkung etabliert (D268). **D291:** Die vermutete Reduktion auf ein festes endliches Wilson-Modell bei mittlerer Kopplung ist an der Primärquelle (OpenAI-Konstruktion 3456e5e) WIDERLEGT. Deren Ebene 0 ist schwach gekoppelt (β̄ ≳ 10⁶), kein Wilson-Modell und hat unbeschränktes Volumen. Oberhalb der Einheitsskala gibt es keinen RG-Schritt. Ein endliches Eintrittszertifikat hat damit keinen Gegenstand. Für das D271-Matching fehlen
die exakten Blockkerne und Referenzdichten im lokalen Korpus, und lokale Aktivitätskontrolle liefert nachweislich keine
globale Dichteschranke (Refuter-Gegenbeispiel D271, Produktmaß). D266 (Röhrenaktivität, Entropiebarriere) und
D267 (kein kleiner Parameter bei ḡ² = O(1)) schließen die naheliegenden Wege aus.

### ~~(O-2) GroverStep — Schrittungleichungen je Skala — BEDINGT/ZITAT~~ [D285-R: ELIMINIERT, siehe 3.7]

**Aussage.** Für jedes θ und jedes j gelten x_i(j+1) ≤ F(…) in der gewichteten Reihenfolge von §3.2.
~~**Stand.** D263 leitet sie aus der Grover-Quadrierung ab (ZITAT arXiv 2611.07400). Ihre Anwendbarkeit auf die
physikalische Trajektorie gleichmäßig in a und L ist nicht separat bewiesen.~~ [D285-R: Die Schritte folgen auf jeder Skala
und für jeden Cutoff aus der Transferdarstellung und dem Einstieg (O-1), siehe 3.7. Grover wird nicht mehr zitiert,
sondern ist durch T143 Satz 25 in Lean ersetzt.]

### ~~(O-3) GapCriterion — vom kleinen Defekt zur gleichmäßigen Lücke — OFFEN in d = 4~~ [D284-R: ELIMINIERT, siehe 3.6]

~~**Aussage.** Ist der gewichtete Defekt für alle (a,L) unter log(450/449), dann hat der Transfer-Hamiltonian eine
Lücke ≥ c/n, gleichmäßig in a und im Volumen.~~ [D284-R: Die Verbindung zu §12 (R3) war falsch. Route II braucht
kein Volumenkriterium; die gleichmäßige Lücke folgt aus `chain` + Reinheit (3.6). Der Rest dieses Abschnitts bleibt
nur als Protokoll von D283 stehen.]
**Stand.** Über D₄ ≤ log(450/449) ⇒ Q₄ ≥ 449/450 (`log_threshold`) und die Grover-Quadrierung (ZITAT).
Das Volumen-Kriterium ist das 4D-Gegenstück von [O3] prop:criterion (Manuskript §12, (R3)); in d = 2 EXTERN bewiesen,
in d = 4 unbewiesen. Es muss Reflexionspositivität und Schachbrettstruktur nutzen: Das Zwei-Niveau-Gegenbeispiel
`cex_R1`/`cex_R2` zeigt, dass Vergleichsschranken allein bei wachsendem Volumen nicht genügen.

### (O-4) Continuum — von der gleichmäßigen Gitterlücke zu Theorem A — OFFEN, seit D286 auf benannte Verträglichkeitseingaben reduziert

**Aussage (D286, konkret).** `theoremA_concrete` (3.8) ersetzt `Continuum`. Was davon erledigt ist und was bleibt:
- **Erledigt durch D285/D286:**
  - **T188 O2** (Lücke für die isotrope Wilson-Transfermatrix der Familie): `uniform_physical_gap` gilt bei der Kopplung der Familie selbst.
  - **T1-α** (D155): Die Kette läuft je (N,p) bei *einer* festen Kopplung β_{N,p} auf allen Hilfsboxen bis zum Torus. Der verschobene Ast anderer Volumina tritt nicht auf. Die Forderung wandert in den Quantor von (O-1): Einstieg bei β_{N,p}, für jedes p eventuell in N.
  - **O1a, Zustandsdichte-Teil** (Prop 165): `thermal_suppression`.
  - **B-COMPAT(ii)/(T)**:
    - T1 (gleichmäßige Gitterlücke entlang der Teilfolge) folgt aus (O-1).
    - T2 (Clustering ⇒ Spektrallücke via OS) ist in Lean bis auf OS-Rekonstruktion und Spektralsatz (EXTERN) bewiesen.
    - T3 (gleiche Kopplung) ist durch die (N,p)-Form erfüllt.
  - **(O1)-Vakuumnormklausel:** In iterierter Form genügt sie (D17). OBL-JOINT-O1 (gemeinsame sup_{a,L}) wird weiterhin **nicht** verbraucht.
- **Bleibt (Bestandteile, keine neuen Pflichten):**
  - ~~**(DYADIC) → B-COMPAT(i′):** Die Gitterzahl des (N,p)-Torus muss 2^j·L₀ mit a·L₀ ≤ ℓ₀ sein. OFFEN.~~ [D287-R: ELIMINIERT durch `theoremA_allperiods` (3.9): jede Periode n ≥ L₀, Rate m_*/2. Die existenziellen Perioden von 3456e5e spielen keine Rolle mehr.]
  - **(E1′)** inklusive OS-Positivität jeder Phase und Phasenstruktur: EXTERN, Repository nicht neu gebaut.
  - **Phase ξ / B-COMPAT(iii):** Einphasigkeit (T130 Schritt 2) BEDINGT auf (E1′).
  - ~~**Lemma 5.3(b,c)** und **D20-Spektralform:** von Hand BEWIESEN, nicht in Lean.~~ [D288-R: Für beschränkte Observable ist Lemma 5.3 ein Lean-Satz (`theoremA_bounded`, 3.10). Von Hand bleiben die D20-Spektralform (`hT`) und Lemma 5.3 für unbeschränkte Token. Ob die beschränkten Observablen renormiert konvergieren (`Converges`), bleibt EXTERN.]
  - **(AVG_G)** nur für G ≠ SU(2); Maßklausel BEWIESEN (T202), Rest OFFEN.
- ~~**Dynamisch offen ist nur (O-1).**~~ [D297-R: O-1 ist die zentrale dynamische Obligation; nicht dynamisch, aber offen bleiben (H5) für Torus-Korrelatoren, O-1 ↔ H_start^it und die Brückenschritte von Hand.] O-4 enthält keine dynamische Abschätzung und seit D287 keine offene Verträglichkeitsbedingung mehr. Es bleiben die externe Konstruktion (E1′) mit Einphasigkeit, die von Hand bewiesenen Bausteine (D20, Lemma 5.3) und Standardsätze (OS, Spektralsatz, Wightman), die in Mathlib fehlen.

*Fassung vor D286 (überholt):* ~~Aus der in a und L gleichmäßigen Gitterlücke folgt Theorem A; Bestandteile B-COMPAT(ii), T1-α, (O1), (E1′), (AVG_G), alle OFFEN/EXTERN.~~ [D286-R: siehe oben.]

## 5. Ausgeschlossene Wege (DO-NOT-RE-ATTACK)

Vollständige Liste: Hauptmanuskript `manuscript/YM-FINAL-PROOF.md` §8 und Ledger. Für die offenen Aussagen hier zentral:
- (R1) ∧ (R2) ⇒ gleichmäßige Lücke: WIDERLEGT (Zwei-Niveau-Gegenbeispiel, Lean `cex_R1`, `cex_R2`).
- Absolute Polymerkriterien jenseits β ≈ 6.24: ausgeschlossen (D40).
- Nichtabelsche Resummation der Röhrencluster: kein konstruktiver Weg (D266).
- Direkte Schwachkopplungs-Residualschranke: kein kleiner Parameter (D267).
- „R3-X ≡ O-cross ≡ OBL-1ab": WIDERLEGT als Äquivalenz; R3-X und OBL-1ab sind unvergleichbar (D268).
- FruitStack-Missionen D270: kein Beleg in beide Richtungen (Pipeline-Defekt, behoben in Aurora b5bd884).

## 6. Blinde Rücklesung der Lean-Kette

Nach Prove2Me-Auditorregel: Ein frischer Agent hat nur den kommentarfreien Lean-Code gelesen und wörtlich zurückübersetzt.
Volltext der Rücklesung: `formal/READBACK-TheoremAChain.md`. Abgleich mit der Absicht:

| Satz | Rücklesung (wörtlich) | Abgleich |
|---|---|---|
| `theoremC_gap` | reine Implikation über reelle Zahlen; m ist an keinen Operator gebunden; die Annahmen erzwingen sogar m ≳ 1.06 | stimmt; 4/5 ist absichtlich die schwächere Folgerung über `gap_from_cert` (Faktor 8 aus log(1+Z)). Die Bindung von m an die Transferlücke liegt in den Lean-Sätzen von `ResidualCert` und den EXTERN-Schritten 3.1(3)–(4), nicht hier. |
| `entry_M1`, `entry_D271` | nur einseitige obere Schranken, keine Vorzeichenannahmen | stimmt; mehr wird für „D₀ + B_UV < 1/160“ nicht gebraucht. |
| `below_threshold` | Aussage nur bei Index j = 2; F nutzt Mathlibs totales log (Unsinnswerte für s ≥ ln(1+√2)); mit x ≡ 0 erfüllbar, also nicht leer | stimmt; im benutzten Bereich wD ≤ 1/160 ist F wohldefiniert (`f_le`). |
| `entry_is_needed` | geschlossene Zahlenaussage log(450/449) ≤ 75³/10⁸; „needed“ steht nur im Namen | **Korrektur der Formulierung in 3.4:** Der Satz zeigt nur, dass die *Zweischrittschranke* ab wD₀ = 1/100 nicht unter die Schwelle kommt. Er beweist keine Notwendigkeit von (O-1) im mathematischen Sinn. |
| `theoremA_conditional` | TheoremA, UniformLatticeGap beliebige Aussagen; mit x ≡ 0 ist (O-3) gleichwertig mit „UniformLatticeGap gilt“; bei leerem Θ folgen TheoremA schon aus (O-3) und (O-4) allein | stimmt mit 3.5 überein. **Folge:** Der gesamte physikalische Inhalt von Theorem A steckt in (O-1)–(O-4) und in der korrekten Wahl der Folgen x^θ als echte Defekte der Wilson-Theorie. Die Lean-Kette leistet die Buchhaltung, nicht die Physik. |

Ergebnis: keine Abweichung zwischen Absicht und Code; zwei Formulierungen dieses Dokuments wurden geschärft (3.4 und diese Tabelle).

### 6.2 Rücklesung D284 (`TransferGap`, `uniform_physical_gap`)

Volltext: `formal/READBACK-TransferGap.md`. Der Auditor sah nur den kommentarfreien Code.
- Die Schlussfolgerung ist eine konkrete reelle Ungleichung λ_k ≤ λ₀·exp(−a·log(32/15)/ℓ₀). Sie gilt für alle θ, j und k ≠ 0
  und enthält keine undurchsichtige Aussage. Das stimmt mit der Absicht überein.
- Abgedeckt sind nur dyadische Würfel n = 2^j L₀ und das Verdoppeln in Richtung 0. Ein Limes in unendlichem Volumen kommt
  nicht vor. Das stimmt mit 3.6 überein.
- Der Wert λ ist nur über `Transfer` an zwei Werte von Z je Skala gebunden. Dass λ das Spektrum des Wilson-Transferoperators
  ist, wird angenommen und nicht hergeleitet (Mathlib kennt das Wilson-Maß nicht). Das ist die EXTERN-Annahme aus 3.6,
  Schritt 1, und wird hier ausdrücklich bestätigt.
- „Gleichmäßig in a“ heißt im Lean-Satz: Für jeden Cutoff in Θ gilt derselbe Einstieg und dasselbe ℓ₀. Ob es eine Folge
  a → 0 mit diesen Eigenschaften gibt, ist genau (O-1).
- Entartete Fälle: Für leeres Θ ist der Satz leer. Für x ≡ 0 und λ = (1,0,0,…) ist er trivial erfüllbar, also nicht
  widersprüchlich. Ein entarteter oberster Eigenwert ist ausgeschlossen, weil er x₁ ≥ log 2 erzwingen würde.
- `theoremA_conditional` ist Modus ponens. Der gesamte Inhalt zu Kontinuum und unendlichem Volumen liegt in (O-4).

Ergebnis: keine Abweichung von der Absicht.

### 6.3 Rücklesung D285 (Satz 25, `rect_step_seq`, `chain_seq`, D285-Fassung der Kette)

Volltext: `formal/READBACK-D285.md` (blind, nur kommentarfreier Code).
- In `uniform_physical_gap` steht keine Hypothese mit Grover-Schritt x′ ≤ F(…), keine Kleinheit ≤ 3/50 außerhalb des
  Einstiegs und kein Lückenkriterium; alle drei sind hergeleitet. Es bleiben die Hypothesen a > 0, L₀ > 0, a·L₀ ≤ ℓ₀,
  `TransferRep` und der Einstieg.
- Es ist dieselbe Funktion Z je θ für alle Boxen und Richtungen (feste Kopplung). Der Bezug von Z zur Wilson-Wirkung ist
  **nicht** formalisiert; er ist genau die angenommene Transferdarstellung.
- Das Spektrum μ darf je Box verschieden gewählt werden. Das ist eine *schwächere* Annahme als „ein Transferoperator je
  Querschnitt“, der Satz ist damit eher stärker. Verlangt wird die Darstellung auf allen positiven ganzzahligen Boxen,
  mehr als je Skala gebraucht wird; physikalisch deckt T143 Satz 24 das ab.
- Die Schlussfolgerung gilt für jede Darstellung μ und ist nicht leer, weil `TransferRep` mindestens eine liefert.
- `hypotheses_satisfiable` ist nur das entartete Beispiel Z ≡ 0. Ein nichttriviales Beispiel mit echter Lücke hat der
  Auditor von Hand angegeben, ich habe es nachgeprüft: Z(R) = log(1 + q^{abcd}), 0 < q < 1, also ein Zwei-Niveau-System
  mit μ = (1, q^{Querschnitt}). Es erfüllt die Darstellung, für kleines q auch den Einstieg. Dieses Beispiel ist nicht in Lean.
- `satz25_tsum` (Grenzwert) und die Arithmetik in `rect_step_seq` sind nach Auditor korrekt.
- `theoremA_conditional` bleibt Modus ponens; der gesamte Inhalt von Theorem A über das Gitter hinaus liegt in (O-4).

### 6.4 Rücklesung D286 (`Continuum`, `theoremA_concrete`; `formal/READBACK-D286.md`)

Die Rücklesung wurde blind gemacht: auf Lean ohne Kommentare, ohne Kernel-Lauf. Sie lag vor der Änderung B(F) → B(F,t). Diese Änderung schwächt die Hypothese nur ab.
- **Rate hergeleitet, nicht angenommen:** 15/32 = 75·(1/160), über chain_seq → purity_readout → root_le → ratio_exp. ℓ₀ geht nur über a·L₀ ≤ ℓ₀ ein.
- **Limesordnung:** zuerst N bei festem p, dann p. Es wird keine gemeinsame Schranke in (N,p) angenommen. OBL-JOINT-O1 bleibt unverbraucht.
- **Keine Hypothese behauptet Lücke, Clustering oder ν_F([0,m)) = 0 direkt.**
- **Teil-Zirkularität (offen ausgewiesen):** (O-1) `R3entry` ist selbst schon eine Lückenaussage in endlichem Volumen auf der Skala L₀. Nach purity_readout gilt (λ₁/λ₀)^{L₀} ≤ e^{1/160} − 1. Die Kette überträgt diese Lücke auf alle größeren Volumina und durch den Limes; sie erzeugt sie nicht. Das bestätigt den D285-Befund: (O-1) trägt die gesamte dynamische Last.
- **Nicht-Leerheit nur trivial:** Z = 0, μ = δ₀, c = 0, ν = 0, P = 0. Ein nichttriviales Modell, das alle Hypothesen erfüllt, liefert der Text nicht.
- **Lesart von P = 0:** Iio(m_*) enthält 0. P = 0 ist eine Lückenaussage nur, weil ν_F nach hP das Spektralmaß von P_⊥ψ_F ist, also des Sektors orthogonal zum Vakuum; V lässt den Term n = 0 aus. Die Bindung von P an H steckt allein in hP (EXTERN: OS-Rekonstruktion und Spektralsatz). Aus hP und Dichte folgt P = 0 rein linear-algebraisch.
- **Urteil der Rücklesung:** BEDINGT („research“: tragfähige bedingte Reduktion, kein Beweis einer Massenlücke), Konfidenz 0.85.

### 6.5 Rücklesung D287 (`every_period`, `continuum_core`, `theoremA_allperiods`; `formal/READBACK-D287.md`)

- **`TransferFamily`:** impliziert `TransferRep` und ist stärker (alle Längen statt drei). Es setzt keine Lücke und keine Kleinheit voraus (μ₁ = μ₀ ist zulässig). Die Kleinheit kommt allein aus (O-1).
- **(DYADIC):** `theoremA_allperiods` hat keine dyadische Bedingung mehr. Es bleiben L₀ ≤ n und Λ(p) ≤ n/(2L₀) → ∞, jeweils eventuell in N. Die Tori sind Würfel n⁴.
- **Rate:** m_*/2. Der Faktor 2 stammt aus der Einklammerung 2^kL₀ ≤ n ≤ 2^{k+1}L₀.
- **`continuum_core`:** Beide Hauptsätze nutzen ihn. Seine Gittereingaben (Lücke, thermische Schranke) werden in beiden Hauptsätzen **hergeleitet**, nicht angenommen. Weder Lücke noch Clustering des Limes ist Hypothese.
- **Arithmetik:** `every_period` (d ≤ 2D_k + D_{k+1}/8 ≤ (17/600)q^{2^k}) wurde von Hand nachgerechnet.
- **Ausgewiesen:**
  - Nicht-Leerheit nur trivial.
  - Λ zählt Volumen in Einheiten von L₀, nicht physikalisch. Die physikalische Deutung Λ = L_p/(2ℓ₀) braucht L_p = n·a → ∞, was die Konstruktion liefert, Lean aber nicht erzwingt.
  - Die Momentschranke B(F,t) in Lemma 5.3 ist gleichmäßig in (N,p) eventuell in N (aus der Konvergenz der Momente, RECON D17).
- **Urteil:** Konfidenz in die Treue der Rücklesung 0.80. Dass die Hauptsätze nichts von ihrem Schluss voraussetzen: 0.85.

### 6.6 Rücklesung D288 (`half_period_thermal`, `bounded_connected_close`, `theoremA_bounded`; `formal/READBACK-D288.md`)

- **Hergeleitet, nicht angenommen:** Lücke, thermische Schranke und Torus↔Vakuum-Fehler werden im Beweis erzeugt. Keine Hypothese enthält den Schluss, Clustering oder die Kleinheit der Thermik (Konfidenz 0.85).
- **Ausgewiesen:** `R3entry` ist eine Gitterlücken-Bedingung auf endlicher Skala, nämlich Defekt < 1/160 bei physikalischer Größe ℓ₀ für alle hinreichend feinen a. Genau das ist (O-1). Die Kette verstärkt sie, sie ersetzt sie nicht (0.8).
- **Konstante 6M²:**
  - Von Hand nachgeprüft am Zwei-Niveau-Beispiel A = diag(1,−1): |ΔC| = 4z²/(1+z²)² ≤ 6z.
  - Eine Zufallssuche über 2·10⁵ Fälle (2×2) ergab ein maximales Verhältnis von 1,87; die Konstante 6 hat also etwa dreifachen Spielraum (0.92).
- **`hT`:** treu zu Tr(T^{2h−τ}AT^τA)/Tr T^{2h} − (Tr T^{2h}A/Tr T^{2h})² ohne Index- oder Exponentenfehler (0.88). Dass der YM-Korrelator diese Form hat, ist *Annahme* (D20), keine Lean-Aussage. Für τ > 2h wäre die natürliche Subtraktion Müll; `hhalf` schließt das eventuell aus.
- **Abschwächung „eventuell in p“:** korrekt (0.9). D286 und D287 rufen `continuum_core` weiter richtig auf.
- **Nicht-Leerheit:** nur triviale bzw. degenerierte Instanzen geprüft. Eine nicht-triviale Instanz ist plausibel, aber nicht konstruiert (INCONCLUSIVE, Tendenz 0.7).
- **Urteil:** als bedingter Satz *prototype* (0.8); keine unbedingte Massenlücke (0.95).

## 7. Reproduzieren

```bash
F=/root/fruits/research/YM-001/formal; B=$F/.build; mkdir -p $B/YM001
cd /opt/lean-mathlib; export PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH
export LEAN_PATH=$B:$(lake env printenv LEAN_PATH)
for m in WeightedGrover ResidualCert D271Budget TransferGap Continuum; do
  lean --root=$F -o $B/YM001/$m.olean $F/YM001/$m.lean
done
lean --root=$F $F/YM001/TheoremAChain.lean
# erwartet (bis D286; seit D288 neun): sieben Zeilen "depends on axioms: [propext, Classical.choice, Quot.sound]", keine Fehler
# (D286, Neubau aus leerem Verzeichnis, alle sechs Dateien: 54 solche Zeilen, 0 Fehler)
# (D287: TheoremAChain acht Zeilen; Neubau aller sechs Dateien 62 Zeilen, 0 Fehler)
# (D288: TheoremAChain neun Zeilen; Neubau aller sechs Dateien aus leerem Verzeichnis 66 Zeilen, alle Standardaxiome, 0 Fehler)
```
Toolchain: Lean 4.35.0, Mathlib v4.35.0 (`/opt/lean-mathlib`). Datum: 2026-12-17.

## 8. Zusammenfassung

- **Bewiesen:** Satz C (Gitter, starke Kopplung, BEDINGT auf KP/Jensen/Hoeffding), die gewichtete Grover-Kette, beide
  Einstiegsimplikationen, die Grover-Schritte aus Satz 25 (3.7) und die gleichmäßige Transferlücke (3.6).
  Die beiden letzten sind BEDINGT auf die Standard-Transferdarstellung. Dazu kommt die Bedingungskette in Lean.
- **Angenommene physikalische Eingabe:** Transferdarstellung der Wilson-Zustandssumme (T143 Satz 24, EXTERN).
- **D286:** Für O-4 sind in Lean bewiesen: die Gitterschranke 0 ≤ C(t) ≤ e^{−m_* t}C(0), die thermische Unterdrückung, der Erhalt im iterierten Limes und die OS-Spektralaussage E_H([0,m_*))P_⊥ = 0 (`theoremA_concrete`). Benannte Eingaben: OS/Spektralsatz/Converges (EXTERN), D20 und Lemma 5.3 (von Hand), (DYADIC) (OFFEN).
- **D287:** (DYADIC) eliminiert (`theoremA_allperiods`, jede Periode n ≥ L₀, Rate m_*/2).
- **D288:** Für beschränkte Observable ist Lemma 5.3 durch einen Lean-Satz ersetzt (`theoremA_bounded`): Thermik bei halber Periode ≤ exp[(1/75)(15/32)^{2^j}] − 1 aus S₁, und |C_per − C_vac| ≤ 6M²ε. Es gibt keine Clusterannahme. Angenommen bleiben die Transferdarstellung und die D20-Form.
- **Offen:** (O-1) Einstieg auf Boxen fester physikalischer Größe; das ist die einzige dynamische Aussage. (O-4) ist reduziert auf (E1′) mit Einphasigkeit, den Wightman/Lorentz-Schritt und (AVG_G). Von Hand bewiesen, nicht in Lean, sind D20 und Lemma 5.3; für beschränkte Observable ist Lemma 5.3 seit D288 in Lean (siehe §4).
  ~~(O-3) 4D-Volumenkriterium~~ [D284-R: eliminiert]. ~~(O-2) Schrittungleichungen (ZITAT)~~ [D285-R: eliminiert].
- **Theorem A: NICHT BEWIESEN.**
