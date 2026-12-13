# YM-FINAL-PROOF-01 — Final constructive mass-gap attempt: consolidated proof document

Date: 2026-12-10. Programme YM-001. Language: English. Labels: PROVED (complete proof in the cited note, independently refereed), CONDITIONAL (proved under named hypotheses), REFUTED, OPEN, EXTERNAL (claimed elsewhere, not re-verified by us).

**Final status: UNRESOLVED.** No step below is reported as a completed proof of the final theorem. Section 4.4 states the first unproved inequality exactly.

---

## 1. Final theorem (target, not proved)

For every compact simple Lie group G, there is a nontrivial quantum Yang–Mills theory on ℝ⁴ that satisfies the Osterwalder–Schrader / Wightman axioms, and its Hamiltonian satisfies spec(H_G) ⊆ {0} ∪ [m_G, ∞) with m_G > 0.

## 2. Definitions and conventions

- **Lattice and transfer matrix.** Λ_{a,L} is a periodic 4D lattice with spacing a and spatial side L. The Wilson action has coupling β(a) along the asymptotic-freedom trajectory. T_{a,L} is the transfer matrix on the gauge-invariant space ℋ_{a,L} = L²_inv(G^{E_spatial}). H_{a,L} = −a⁻¹ log(T_{a,L}/‖T_{a,L}‖), and Ω_{a,L} is the vacuum.
  - Positivity 0 < T̂ ≤ 1 holds for all temporal couplings > 0. This is T033 §1, resting on the factorisation of Lüscher 1977 / Osterwalder–Seiler 1978.
- **Observable states.** F ranges over the external construction's *smeared* gauge-invariant words. Sharp loops have no continuum ψ_F because of the perimeter divergence. ψ_{F,a,L} := (F − ⟨F⟩)Ω_{a,L}, and ψ_F is taken in the mixture OS space.
- **Physical limit.** lim_phys is the limit order of the external construction (T033 §4, T130 §1):
  - first the UV limit a → 0 along β(a) at fixed physical volume;
  - then the infinite-volume limit along a compactness subsequence;
  - vacuum selection inside the resulting mixture (phase decomposition).
- **Heat-kernel conventions.** E R(U) = e^{−s c_R}, with c_R the quadratic Casimir (T180).

## 3. Established prerequisites (each with its original artifact)

| # | Statement | Label | Artifact |
|---|---|---|---|
| P1 | ‖T̂^k(1−Π₀)‖ = r^k (PROVED, identity); a uniform q < 1 at k = ⌈ℓ/a⌉ gives gap > −log q/(ℓ+a), so liminf_{a→0} gap ≥ −log q/ℓ | PROVED / CONDITIONAL on uniform q, ℓ | theory/YM-T033 §1 |
| P2 | Decay of C_F ⇔ gap on the cyclic subspace; at finite volume the loop algebra is total | PROVED | T033 §2 |
| P3 | Mixture identity; clustering ⇔ unique vacuum; uniform q in L ⇒ unique vacuum per limit point | PROVED | T033 §3 |
| P4 | Spectral passage (portmanteau): moment convergence + vanishing low-energy weight ⇒ continuum gap on the closed span; whole space needs a total family + unique vacuum | PROVED (reduction) | T044 §3 |
| P5 | Column Doeblin contraction at fixed a, volume-independent; the bound degenerates super-exponentially as a → 0 | PROVED | T044 §1 |
| P6 | Sharp column factorisation is excluded by the gap itself (free field); collared repair | PROVED / REFUTED | T045 |
| P7 | Two-scale theorem: UV reconstruction + IR contraction ⇒ gap; converse | PROVED (implication) | T046, T084, T088 |
| P8 | Ward no-go: no local Cartan mass; flat Cartan valley is pure gauge; local commutator-energy lower bounds refuted | PROVED / REFUTED | T038 |
| P9 | Witten-Laplacian route: weighted resolvent decay; gauge obstruction on vertical forms | PROVED / OPEN | T043 |
| P10 | Merge lemma M1 (Bochner–Kato on the coarse marginal ν★) | PROVED | T158 §4 |
| P11 | Theorem A: (UC_m) ⇒ one phase, spec(H) ⊂ {0} ∪ [m, ∞), Wightman mass gap ≥ m | PROVED given the external construction | T130 §3 |
| P12 | Global commutator contraction for independent heat-kernel U, V: Γ_R ≥ (1−1/d²)(1−e^{−sc_*})² | PROVED (referee 0.95) | T180 Satz 141 |
| P13 | Comparison with a commutator reference operator is equivalent to the gap (comparison principle EXTERNAL); bare commutator convolution excluded (spatial dim ≥ 2) | PROVED / CONDITIONAL | T181 |
| P14 | Strong-coupling uniform gap (explicit constants; g⁴ > 163400) | PROVED modulo cited Kotecký–Preiss theorem [U04] (T141 appended refuter: confirmed 0.8; the first referee overlooked that appended section); T140 additionally rests on Yarotsky [Y05] (cited); strong coupling, SU(2) Kogut–Susskind only | T080, T140, T141 |

Continuum existence (Section 5) is EXTERNAL.

## 4. The physical spectral inequality

### 4.1 Statement required by the mission
Fix τ > 0. Let P_{a,L} = 1_{[0,m_G)}(H_{a,L}) and f_k = e^{−kτH_{a,L}}ψ_{F,a,L}. The mission requires:

(OBSQ) ‖P_{a,L}f_k‖² ≤ (1−δ_G)‖f_k‖² + ε_{a,L,F,k}, with lim_phys ε_{a,L,F,k} = 0 for every fixed F, k.

### 4.2 Lemma A (OBSQ is equivalent to the gap on the cyclic span, up to the endpoint) — PROVED (second fresh referee 2026-12-10: confirmed 0.88)
Hypothesis (MC): the transfer moments ⟨ψ_{F,a,L}, e^{−tH_{a,L}}ψ_{F,a,L}⟩ converge under lim_phys to ⟨ψ_F, e^{−tH}ψ_F⟩ for every t ∈ τℕ₀ (0 included), and sup‖ψ_{F,a,L}‖ < ∞; (MC) holds at each stage of the iterated limit lim_phys (in particular at fixed L). Thresholds m ≥ 0; conventions inf ∅ = +∞, 1_{[0,0)} = 0. Write (i)_m for (OBSQ) with threshold m and all k ∈ ℕ, for a fixed δ ∈ (0,1). Then:
- (a) (i)_m ⇒ μ_F([0,m)) = 0. In particular, if m > 0, ψ_F ⊥ ker H, so the vacuum is unique on the cyclic span.
- (b) μ_F([0,m]) = 0 ⇒ (i)_m, with ‖Pf_k‖² → 0.
- (c) μ_F([0,m)) = 0 ⇒ (i)_{m′} for every m′ < m.
- (d) Hence sup{m ≥ 0 : (i)_m} = inf supp μ_F (= +∞ if ψ_F = 0). The supremum is attained if μ_F({inf supp μ_F}) = 0. Otherwise attainment depends on how the lattice approaches: δ_{m−1/n} → δ_m makes (i)_m fail, δ_{m+1/n} → δ_m makes it hold. So the converse of (a) fails at the endpoint.

*Proof.*
- **Notation.** Write μ^{a,L} for the lattice spectral measure of ψ_{F,a,L}. Then ‖Pf_k‖² = ∫_{[0,m)}e^{−2kτλ}dμ^{a,L} and ‖f_k‖² = ∫e^{−2kτλ}dμ^{a,L}.
- **Convergence.** By (MC) the Laplace transforms converge on τℕ. The measures live on [0,∞) with bounded mass. Under the substitution x = e^{−τλ} ∈ [0,1], convergence of all moments gives weak convergence of the pushed-forward measures on [0,1] (Hausdorff moment problem, determinate on [0,1]).
- **(i) ⇒ (ii).** The set {λ < m} corresponds to the relatively open set (e^{−τm}, 1]. Portmanteau gives
  ∫_{[0,m)}e^{−2kτλ}dμ_F ≤ liminf ∫_{[0,m)}e^{−2kτλ}dμ^{a,L} ≤ (1−δ)∫e^{−2kτλ}dμ_F,
  since the right-hand side converges by (MC) and ε → 0. Subtracting gives
  δ·A_k ≤ (1−δ)·B_k, where A_k = ∫_{[0,m)}e^{−2kτλ}dμ_F and B_k = ∫_{[m,∞)}e^{−2kτλ}dμ_F ≤ e^{−2kτm}μ_F([m,∞)).
  Suppose μ_F([0,m′]) = c > 0 for some m′ < m. Then A_k ≥ c·e^{−2kτm′}, and δc ≤ (1−δ)‖ψ_F‖²e^{−2kτ(m−m′)} → 0, a contradiction. Hence μ_F([0,m)) = 0. This includes the atom at 0.
- **(b), (c).** Portmanteau on the closed set [0, m′] (respectively [0, m]) gives limsup ∫_{[0,m′]}e^{−2kτλ}dμ^{a,L} ≤ μ_F([0,m′]) = 0. Take ε := max(0, ‖Pf_k‖² − (1−δ)‖f_k‖²) → 0.
- **Mass at λ = ∞.** With t = 0 in (MC) the limit measure gives ν({0}) = 0, so no mass escapes. Without t = 0, escape to x = 0 is harmless, because x^{2k} (k ≥ 1) vanishes there. ∎

**Consequences.**
- (OBSQ) contains no information beyond the continuum gap on the cyclic span. The constant δ_G is immaterial, since any δ > 0 gives the same conclusion.
- Proving (OBSQ) non-circularly therefore needs an independent mechanism that produces vanishing low-energy weight. The mission forbids assuming clustering or a uniform transfer gap, so such a mechanism must come from a physical correlation bound proved by other means. This is the same logical position as T181 Satz 143 (comparison form) and T033 §1 (transfer form).

### 4.3 Reduction of (OBSQ) to a lattice clustering statement — CONDITIONAL, from P2, P3, P11 and Lemma A
- **(UC_m)** (T130 §3). Exponential clustering in physical units, C_F e^{−mt} for t ≥ t₀(F), uniform in the lattice parameters along the construction.
- (UC_m) ⇒ (MC)-limit decay ⇒ (ii) for a dense family ⇒ spec(H) ⊂ {0} ∪ [m, ∞) (P11).
- Inside the external construction, (UC_m) reduces to (IR-0) below (T130 §4).

### 4.4 First unproved inequality (exact)
**(IR-0) — OPEN.**
- *Setting.* The external construction controls the UV half and outputs, at physical scale ℓ★ ≥ 1, level-0 effective gauge measures ν̄_{β̄,L} on a unit lattice at coupling β̄ ≫ 1 with controlled activities.
- *Required.* There are m > 0 and C_F < ∞ such that, uniformly in the volume L, for all local gauge-invariant F, G with distance d:
  |ν̄(F·τ_d G) − ν̄(F)ν̄(G)| ≤ C_F C_G e^{−m d}.
- **Caveat.** T130 does not prove (IR-0) ⇒ (UC_m). Transferring level-0 clustering back to fine-scale F is OPEN/EXTERNAL.
- *Alternative sufficient route in our own framework R1-H (T158 §3, §5), not equivalent to (IR-0):* (K1) ∧ (K1′) ∧ (K2) ⇒ a lattice-uniform m_phys via P7; together with (K5) ⇒ continuum gap. The inputs are:
  - **(K1).** inf spec(−Δ_{ν★} + ρ_hor★ + ρ_geo★) ≥ κ > 0 on invariant functions, for ν★ = Q_*μ_Ω at ℓ★, uniformly in L.
  - **(K1′).** The energy angle θ < 1 between coarse and fine fluctuations, uniformly in a and L.
  - **(K2).** The conditional fine Poincaré constant satisfies d* ≥ c/ℓ★, uniformly in a.
  - Then P7 gives m_phys ≥ [1/m_IR + 1/d*]⁻¹. This route bypasses the external construction for the UV part, but K2 is itself open in the interacting case.

**Failed derivations (archived, with the mathematical reason):**
- **Pointwise disagreement marking (Shen-type).** Needs q ≥ 1 − e^{−2 osc V} < 1/D. This fails at weak coupling in every orientation with Re w ≈ 1 (T033 §5).
- **Column Doeblin.** ε = e^{−2J_a}, J_a ≈ 6β(b/a)³ → ∞ (T044 §1; Aurora YM-COMBINE-01, see T182 A3).
- **Sharp column factorisation.** Refuted by the massive free field (T045 §1).
- **Local Cartan mass / energetic blow-up.** Ward no-go (T038).
- **Witten-Laplacian coercivity α/J ≳ a².** Gauge obstruction on vertical forms (T043 §3); Maxwell ratio O(a²/L²) (Aurora YM-MULTI-D).
- **Single-link Dobrushin in TV, W1 or curvature.** Every site is bad at weak coupling (T178, T179).
- **Good blocks + rare defects ⇒ DGE.** φ⁴ counterexample (T176).
- **Fusion and junction switching.** Mixing, not contraction (T174, T175).
- **Character-expansion sector suppression.** Coefficients grow like √β at j ≍ √β (Aurora YM-MULTI-A).
- **Commutator observability as a weaker hypothesis.** Equivalent to the gap (T181 Satz 143). The bare commutator convolution is excluded (T181 Prop 144).
- **Oscillation-Doeblin at physical scale (owner Frage 4).** Equals the K2 crossover. Doeblin alone suffices only for ε₀ > 1 − p_c (T181 Lemma 142, corrected).
- Full list of closed routes: T158 §2 and RESEARCH-LOG DO-NOT-RE-ATTACK entries.

**Why (IR-0)/(K1) could not be established (heuristic survey of the corpus, not a theorem).** Every proved contraction mechanism is one of two kinds:
- (a) local at lattice scale: Doeblin, Dobrushin, Bakry–Émery, Kato. All of these degenerate as β(a) → ∞ (P5, T178, T179).
- (b) exact algebraic or commutator identities for *independent* holonomies: P12, Lemma 118–120. These do not use the actual correlated law ν★.

(IR-0) needs a mechanism at the crossover scale ℓ★, where g(ℓ★) = O(1), acting on the actual correlated coarse marginal. No tool in the corpus or the cited literature controls ν★ there: Bałaban's control stops in the small-field region at small g_k (T088, T130 §4). The missing step connecting (b) to ν★ is a minorisation of the joint conditional law of neighbouring coarse holonomies by an independent heat-kernel component, uniformly in a and L (T172 Frage 4). It is OPEN.

## 5. Continuum reconstruction and spectral passage
- **External construction.** github.com/yang-mills-group/OpenAI-YM-20261028, Lean 4 v4.32.0, 9477 files. The comparator allows only propext, Quot.sound and Classical.choice; the only `sorry` is in the statement template Challenge.lean (T130 §0).
  - **Status: EXTERNAL.** It was not rebuilt: the toolchain is not installed and the build would take hours. Its claimed output is OS/Wightman axioms, nontriviality, phase decomposition and a full G class including G₂.
  - It does **not** contain a mass-gap predicate. MassLimit is not a spectral quantity (T033 §4).
- **Required for this document and not established:**
  - (E1) the external construction, as an unverified existence assumption;
  - (IR-0) / (UC_m) for its level-0 measures;
  - uniqueness across limit points, or the per-phase statement of P3;
  - totality of the observable family in the infinite-volume OS space (T033 §2, OPEN).
- **Spectral passage.** Lemma A + P4 + P11. Proved as a reduction, conditional on (UC_m), totality (OPEN) and uniqueness across limit points or per-phase statement (OPEN).

## 6. Maxwell negative control
- Free Maxwell and compact U(1) in the Coulomb phase: smeared F_{μν} correlations decay polynomially. So (UC_m) fails for every m > 0, and condition (ii) of Lemma A fails: μ_F has mass near 0.
- The mass-producing inputs (IR-0), (K1) and the weighted column factorisation all fail there, as required:
  - T044 §2: (A_cyl) must fail for U(1);
  - T158 G4: ρ̃★ ≤ 0 for Maxwell;
  - T180: Γ ≡ 0 for U(1).
- The identities P1–P4 and Lemma A are algebraic and need not fail. Maxwell is only a negative control. Outside strong coupling there is no positive control.

## 7. Extension to every compact simple G (as far as proved)
- P1–P4, Lemma A, P11 and P12 hold for every compact simple G, including G₂, F₄, E₈ with trivial centre. P12's rate is c_* = the minimal nontrivial Casimir in R⊗R̄. For G₂ this is c(7), not c(adj); the adjoint-rate variant is refuted by a counterexample (T180).
- Observation (not checked as a theorem): no step of the remaining open core uses the centre. Centre-based (vortex) mechanisms alone would not cover G₂.
- Since (IR-0) is open for every G, nothing in this section establishes m_G > 0.

## 8. Complete proof dependency ledger
- **Final theorem** ⇐ (E1) EXTERNAL ∧ (UC_m) OPEN [P11].
- **(UC_m)** ⇐ (IR-0) [OPEN; the implication itself is OPEN/EXTERNAL, T130 §4]; or alternatively the gap ⇐ (K1) ∧ (K1′) ∧ (K2) ∧ (K5) [P7, T158 S3–S8], all OPEN.
- **(OBSQ)** ⇔ the gap on the cyclic span up to the endpoint [Lemma A], given (MC). (MC) ⇐ (E1), EXTERNAL, along the chosen subsequence, for smeared words.
- **Inputs to K1:**
  - M1 PROVED (P10);
  - Satz 98/103 PROVED (T163, T165);
  - P12 PROVED;
  - the correlated-holonomy minorisation OPEN.
- No circular dependency: Lemma A is used only in the direction (UC_m) ⇒ (OBSQ) ⇒ gap. (OBSQ) is not used to derive (UC_m).
- **Rejected as evidence:**
  - Aurora mission f97c693f marks "spec(H_G) ⊆ {0} ∪ [m_G,∞), m_G > 0" as SUPPORTED. That label comes from a host program check, not a proof (T182). It is excluded.
  - All other Aurora SUPPORTED/REFUTED labels are host program checks and are treated likewise.
  - All numerical results in compute/ are EMPIRICAL only.

## 9. Independent referee report (fresh-context refuter, 2026-12-10)
- **Status UNRESOLVED:** confirmed, confidence 0.95. Nothing in the document claims the theorem. EXPLICIT_ROUTE_OBSTRUCTION would require a proved no-go for the remaining route, and none exists.
- **Document:** prototype, confidence 0.70 before corrections. All corrections are incorporated above:
  - Lemma A was false at the endpoint and is restated as (a)–(d), with 0 ∈ ℕ in (MC).
  - "(IR-0) equivalent to K1∧K1′∧K2" was an overclaim; it now reads "alternative sufficient route", plus K5, and the implication (IR-0) ⇒ (UC_m) is marked OPEN/EXTERNAL.
  - P14 was relabelled CONDITIONAL; this was corrected back after checking T141 (its appended refuter section: confirmed 0.8, modulo [U04]).
  - P1 states the liminf form.
  - P13 marks the comparison principle as EXTERNAL.
  - (MC) is restricted to smeared words.
  - Totality and uniqueness are added to §5.
  - The no-positive-control remark is added.
  - The §4.4 survey is labelled heuristic.
- **Ledger spot-check (11 rows):** P1, P3–P6 and P8–P12 match their artifacts.
- **Circularity:** none.
- **Second fresh referee (Lemma A only):** confirmed, 0.88. Minimal textual corrections are incorporated: iterated-limit form of (MC), m > 0 for the kernel statement, the conventions, attainment in (d), and the no-escape remark. Verdict: correct but purely reformulating, and no progress toward the gap. Residual risk: not formalised in Lean.

---
**FINAL STATUS: UNRESOLVED.** First unproved inequality: (IR-0) of §4.4 (with the transfer (IR-0) ⇒ (UC_m) itself OPEN/EXTERNAL); alternatively, in our own route R1-H, (K1) ∧ (K1′) ∧ (K2) ∧ (K5).
