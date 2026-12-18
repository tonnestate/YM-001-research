# YM-FINAL-PROOF — Reconstructed proof of Yang–Mills existence and mass gap: consolidated manuscript

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4
- Copyright: © 2026 Björn Tonn

Date: 2026-12-10. Programme YM-001. Supersedes FINAL-PROOF-01 as the consolidated document. FINAL-PROOF-01 remains valid for the archived routes.
Labels: PROVED (complete proof here or in the cited note, independently refereed), CONDITIONAL (proved under named hypotheses), OPEN, EXTERNAL (claimed elsewhere, not re-verified), REFUTED.

> **FINAL STATUS: NOT ESTABLISHED.** This manuscript proves a *conditional* theorem (Theorem B). For G = SU(2), the main theorem (Theorem A) follows from it together with four irreducible statements, (IR_Q), (ρ_fib), (O1) (possibly with the F-bound clause (O1a-F)) and (E1′), stated exactly in §7. General G additionally needs (AVG_G). None of the four is proved. Nothing here may be cited as a proof of the Clay problem.

---

## 1. Main theorem (target)
**Theorem A (target, not proved).** For every compact simple Lie group G there exists a nontrivial quantum Yang–Mills theory on ℝ⁴ satisfying the Osterwalder–Schrader axioms, hence Wightman's axioms, whose Hamiltonian satisfies spec(H) ⊆ {0} ∪ [m, ∞) for some m > 0.

## 2. Setting
### 2.1 Lattice theory and transfer operator
- Λ_{a,L} is the periodic 4D lattice with spacing a and spatial side L. The Wilson action has coupling β(a) along the family C of the external construction (§6).
- The gauge-invariant Hilbert space is ℋ_{a,L} = L²_inv(G^{E_s}).
- The transfer operator T̂ is normalised by ‖T̂‖ = 1. It satisfies 0 < T̂ ≤ 1 by reflection positivity (T033 §1; factorisation EXTERNAL: Lüscher 1977, Osterwalder–Seiler 1978).
- H = H_W := −a⁻¹ log T̂, with vacuum Ω (Perron–Frobenius). The ground-state representation is L²(ν), with ν the vacuum slice measure.
- **Exact factorisation** (T190 Satz 171): T̂ ∝ e^{−aV/2} K_β e^{−aV/2}, with K_β = ⊗_e r_{j_e}(β) and r_j = I_{2j+1}(β)/I_1(β).

### 2.2 Energy forms
- q_W(F) := a⁻¹⟨F,(I−T̂)F⟩ = (2a)⁻¹∫|F(U)−F(V)|² dπ_a(U,V), where π_τ is the two-time law (T191 Lemma 183; ‖Ω‖ = 1).
- q_W ≤ ⟨·,H·⟩ pointwise.
- If H ≥ dP for a projection P, then q_W ≥ ((1−e^{−ad})/(2a))P (T192 Satz 185).

### 2.3 Covariant averaging variables
- **SU(2)** (T193 Lemma 189): identify SU(2) ≅ S³ ⊂ ℍ.
  - For a coarse link b = (x̄,ȳ) between block centres and a family Γ_b of fine paths x̄ → ȳ in the tube of b, set q_b = |Γ_b|⁻¹Σ_γU(γ) and A_b = q_b/|q_b|.
  - Then A_b ↦ g_{x̄}A_bg_{ȳ}⁻¹. A_b is invariant under fine gauge transformations away from the centres, and {q_b = 0} is null.
- **General G ⊂ U(N)** (CONDITIONAL):
  - A_b := the nearest point of G to q_b in the Frobenius norm.
  - Covariance follows from the bi-invariance of the Frobenius norm under U(N)×U(N) and the invariance of G.
  - Uniqueness a.e. requires the law of q_b to be absolutely continuous on span_ℝG. The non-uniqueness set of the metric projection is Lebesgue-null (Rademacher), but this absolute continuity is not proved here.
  - For SU(2) this coincides with q/|q|.
- **Maxwell limit:** A_b = average of the line integrals, up to O(|Φ_γ|³). This is the linear block average of T046/T084.
- 𝔅_avg := σ(A_b : b), Q := E[·|𝔅_avg].
- **Holonomy blocking (single sharp paths) is excluded:** for it, (UV_Q) is equivalent to the gap (T192 Satz 186) and false in the Maxwell control (T192 Satz 187).

## 3. Composition theorem (two-scale) — PROVED (T046 §1, owner; re-derived by the final refuter. Lean: `YM001.Final.two_scale_T046` in formal/YM001/FinalChain.lean, abstract form with T = D^{1/2}; the spectral steps D ≤ ℓH, D ≤ I enter as hypotheses)
**Theorem 3.1.** Let H ≥ 0 be self-adjoint with HΩ = 0, and Q an orthogonal projection with QΩ = Ω and QΩ^⊥ ⊆ Ω^⊥. Suppose for all ψ ⊥ Ω in the form domain:
- (UV) ‖(I−Q)ψ‖² ≤ K⟨ψ,Hψ⟩;
- (IR) ⟨Qψ,(I−e^{−ℓH})Qψ⟩ ≥ δ‖Qψ‖².

Then H ≥ m on Ω^⊥ with m = δ/(δK + (√ℓ+√K)²).

*Proof.*
- Put D = I−e^{−ℓH}. Then D ≤ ℓH and D ≤ I.
- So √δ‖Qψ‖ ≤ ‖D^{1/2}Qψ‖ ≤ ‖D^{1/2}ψ‖ + ‖D^{1/2}(I−Q)ψ‖ ≤ √(ℓE) + √(KE), where E = ⟨ψ,Hψ⟩.
- Hence ‖ψ‖² = ‖Qψ‖² + ‖(I−Q)ψ‖² ≤ [(√ℓ+√K)²/δ + K]E. ∎

**Remark (T046 §2).** Conversely, H ≥ m implies (UV) with K = 1/m and (IR) with δ = 1−e^{−ℓm}. So (IR) is equivalent to the gap up to constants for ℓ ≍ 1/m. It carries the entire mass. The theorem relocates the problem to coarse observables at a fixed physical scale; it does not shrink it.

## 4. The UV hypothesis via the data-augmentation fibre operator
**Theorem 4.1 (T195 Satz 199) — PROVED.** Let τ = na, C = C(X) the averaging variables of X, and μ_c = ν(·|C=c). Define R_cF(x) := E[E[F(X)|Y,C]|X=x] under μ_c(dx)P_τ(x,dy). Then:
- R_c is self-adjoint, positive and μ_c-reversible;
- ⟨F,(I−R_c)F⟩_{μ_c} = E[Var(F(X)|Y,C) | C=c];
- gap(R_c) = 1−ρ_c², with ρ_c the maximal correlation of (X, X_τ) given C=c;
- q_W(F) ≥ (1/2τ)E Var(F(X)|Y,C).

*Proof.*
- R_c = A*A with A = E[·|Y,C], which gives the first three items. The gap identity is the data-augmentation identity (Liu–Wong–Kong 1994, EXTERNAL).
- For the inequality:
  - 1−xⁿ ≤ n(1−x) on spec T̂ ⊂ [0,1] gives q_W ≥ τ⁻¹⟨F,(I−T̂ⁿ)F⟩ = (2τ)⁻¹E|F(X)−F(Y)|².
  - E|F(X)−F(Y)|² ≥ E Var(F(X)|Y), since the conditional expectation is the L²-optimal Y-measurable approximant.
  - E Var(F(X)|Y) ≥ E Var(F(X)|Y,C), since more conditioning lowers the expected conditional variance. ∎

**Corollary 4.2 — PROVED.** If inf_c gap(R_c) ≥ κ > 0 uniformly in a, L and c — this is (ρ_fib) — then (UV) holds with K = 2τ/κ:
‖(I−Q)F‖² = E Var(F|C) ≤ (2τ/κ)q_W(F) ≤ (2τ/κ)⟨F,HF⟩.

**Theorem 4.3 (Maxwell positive control) — PROVED, resting on T084 §2(a): ω ⪰ (√c/ℓ)P_F, transported to the whitened one-particle inner product by Cauchy–Schwarz, ⟨h,ωg⟩² ≤ (ℓ/√c)⟨h,ωh⟩⟨g,ω²g⟩, so d ≥ 2/ℓ; lattice dispersion ω̃ = (2/a)arsinh(aω/2) ≥ 0.760ω over the 3D Brillouin zone (the earlier 0.88 is withdrawn, see below). Prior art: T084 §2(c)/(d), of which Theorems 4.1–4.3 are an operator form.**
- For non-compact lattice Maxwell with linear averaging, by Gebelein and the one-particle reduction:
  1−ρ_c² = inf_{u⊥R, ‖u‖=1} inf_{r∈R}⟨u−r,(1−e^{−2τω})(u−r)⟩ ≥ (1−e^{−2τd_*})/2.
- Valid constant: κ ≥ 0.476 via the d ≥ 2/ℓ route below (the d_*-route alone gives only 0.318). (ρ_fib) holds in the Maxwell control uniformly in a, volume and c. Lean: `dispersion_076`, `kappa_0476`, `kappa_route` certify the numerics; the whitening of T084 §2(a) with ω̃ in place of ω (the ω² term) is not re-derived — OPEN check.

**Theorem 4.3, correct derivation route (final refuter).** Use d ≥ 2/ℓ, obtained from T084(a) by whitening via Cauchy–Schwarz. Include the full lattice dispersion: ω̃/ω ≥ arsinh(√3)/√3 = 0.760 over the whole 3D Brillouin zone. This gives κ ≥ (1−e^{−3.04})/2 = 0.476 ≥ 0.368.
- The earlier factor 0.88 needs aω ≤ 2 and is withdrawn.
- The route via d_* ≥ 2/(ℓ+2a) together with dispersion gives only 0.318.
- So κ ≥ 0.368 holds through the first route only.

**Theorem 4.4 (tensorisation) — PROVED (T195 Kor 204).**
- Let Z be the configuration on the space-time separator layers (full link layers at the block hyperplanes, all times), and C block-local. Given (Z,C), the block columns are exactly conditionally independent.
- With ρ* := sup_{B,Z,c}ρ(X_B,Y_B|Z,C):
  q_W(F) ≥ ((1−ρ*²)/2τ)·E Var(F|C,Z).
- Hence (ρ_fib) ⇐ (ρ* < 1) ∧ (BF), where (BF) is: Var(F|C) ≤ K_BF·Σ_{i=0}^{d}E Var(F|C,Z^{(i)}) for d+1 shifted covers, with C block-local for **every** cover (see corrections (a)–(c)). Witsenhausen's tensorisation is EXTERNAL (Witsenhausen 1975).

**Corrections to Theorem 4.4 found during reconstruction (Phase 3), 2026-12-10.**
- **(a) Covers: (BF) with two covers is false — PROVED.**
  - Separators made of full hyperplane layers in the d = 3 spatial directions always intersect for two covers: a direction-1 layer of cover 1 meets a direction-2 layer of cover 2.
  - Take F = a non-constant gauge-invariant function measurable with respect to the links in such an intersection — a winding Wilson line along the intersection line, or a plaquette when layers have thickness ≥ 1 — not determined by C. Then Var(F|C,Z^{(1)}) = Var(F|C,Z^{(2)}) = 0 while Var(F|C) > 0. So (BF) fails for every K.
  - **Repair:** use d+1 = 4 covers with diagonal shifts s_i = i·ℓ/(d+1)·(1,1,1), i = 0..d, and layer thickness < ℓ/(d+1). Each coordinate excludes at most one shift, so every link is interior in at least one cover.
  - (BF) must therefore be stated with d+1 covers.
- **(b) Block-locality of C — PROVED.**
  - The centre-to-centre averaging variables A_b of §2.3 cross the separator layer between neighbouring blocks. So Theorem 4.4's hypothesis "C block-local" is **not** satisfied by them, even for cover 1.
  - **Repair (split averaging):** let f_b be the midpoint of the face crossed by b. Let H_b be the averaged transport x̄ → f_b inside B and H′_b the averaged transport f_b → ȳ inside B′. Set A′_b := H_bH′_b.
    - A′_b is covariant: the gauge at f_b cancels. Its Maxwell limit is again a linear average.
    - Given (Z, {H_b, H′_b}), the columns are independent, since H_b and H′_b are block-local.
    - For gauge-invariant F, E[F|H,H′] = E[F|HH′], because the only invariant of the orbit (Hg, g⁻¹H′) is HH′.
    - Theorem 4.4 then holds with C′ = {H_b, H′_b} and right-hand side E Var(F|Z,C′). (BF) has to recover the additional gauge-invariant separator information in (Z,C′).
  - **OPEN:** whether split averaging retains the low states (T192 Satz 186(a)). Its paths funnel through f_b, which adds lattice-scale noise. That noise is plausibly O(g), not O(g√(ℓ/a)) as for holonomy, but this is heuristic.
  - This affects only the cover-wise tensorisation. Q in (IR_Q)/(UV) may be taken with respect to the split variables throughout.

- **(c) Final refuter: (b) is not enough for d+1 covers.** With 4 diagonally shifted covers, the paths x̄→f_b also cross the separator layers of the other covers. C must be block-local for all covers simultaneously.
  - That needs splitting at every cover's hyperplane, which means more funnel points and feeds into the OPEN retention question.
  - The averaging choice must be fixed **once** and used identically in (IR_Q) and (UV).

## 5. From the lattice gap to torus clustering — PROVED as implications (T188)
- (M_W): there is m > 0 with gap(H_{a,L}) ≥ m on Ω^⊥, uniformly in a and L, for the family C.
- **Lemma 5.1 (T188 L163).** (M_W) gives vacuum clustering |⟨θ(τ_tF)F⟩_Ω − ⟨θτ_tF⟩⟨F⟩| ≤ e^{ma}‖ψ_F‖²e^{−mt}.
- **Lemma 5.2 (T188 L164).** Torus expectation = Tr(e^{−L_tH}·)/Tr e^{−L_tH}. The torus truncation is the vacuum truncation plus O(e^{−m(L_t−t)}) plus a remainder controlled by Z_⊥ = Tr_{Ω^⊥}e^{−L_tH}.
- Hence (M_W) ∧ (O1) ⇒ (UC_m^T) (torus clustering for t ≤ L_p/2, uniformly).

**Lemma 5.3 (thermal-to-vacuum transfer without operator norms; owner derivation 2026-12-10, checked here) — ~~PROVED.~~ PROVED on each fixed lattice; cutoff-uniform use CONDITIONAL on X1 (scope correction 2026-12-18, see "Scope of Lemma 5.3" below).**
Setting and notation:
- Torus with time extent L, Z_L = Tr e^{−LH} = 1 + z_L, z_L = Tr_{Ω^⊥}e^{−LH}.
- C_L(t) = Z_L⁻¹Tr(e^{−(L−t)H}F*e^{−tH}F), V(t) = ⟨Ω,F*e^{−tH}FΩ⟩, and Z_LC_L = V + R_L.

Let ε > 0 with L > 2(t+ε), and A := e^{−εH/2}F*e^{−tH}Fe^{−εH/2} ≥ 0. Then:
- (a) R_L(t)² ≤ z_L·Tr(e^{−(L−2t−2ε)H}A²) = z_L·Z_L·M_{4,L}. Here M_{4,L} is the torus moment of F*, F, F*, F at the separated times 0, t, t+ε, 2t+ε.
- (b) |C_L(t) − V(t)| ≤ z_L C_L(t) + √(z_L Z_L M_{4,L}).
- (c) One-point analogue: |Z_L⟨F⟩_L − ⟨Ω,FΩ⟩| ≤ √(z_L·Z_L·M_{2,L}(ε)), where M_{2,L}(ε) is the torus two-point moment at separation ε.
- (d) If H ≥ m on Ω^⊥, then V_conn(t) ≤ e^{−m(t−t₀)}V_conn(t₀) for t ≥ t₀ > 0.

*Proof.*
- (a) R_L = Σ_{n≠0}e^{−(L−t−ε)E_n}A_nn. Apply Cauchy–Schwarz with the weights e^{−LE_n/2}·e^{−(L−2t−2ε)E_n/2}, and use A_nn² ≤ (A²)_nn.
- Cyclicity of the trace turns Tr(e^{−(L−2t−2ε)H}A²) into the torus four-point trace, whose total time is L.
- (b) C_L − V = R_L − z_LC_L, and C_L ≥ 0.
- (c) Same argument with G = e^{−εH/2}Fe^{−εH/2}.
- (d) Spectral measure of ψ = (F−⟨F⟩)Ω on [m,∞). ∎

**Lean status of Lemma 5.3.** `lemma53a/b/d` (FinalChain.lean) certify the finite-spectrum Cauchy–Schwarz, the algebra of (b) and the decay of (d); the trace identity R_L = Σ_{n≠0}e^{−(L−t−ε)E_n}A_nn, A_nn² ≤ (A²)_nn and the trace-class passage to countable spectrum are hand-checked (refuter 2026-12-10), not formalised.

**Scope of Lemma 5.3 (correction 2026-12-18; the statement and proof above are unchanged).**
The label PROVED was stated without the hypotheses the proof uses. An independent read-only second check (Codex, 2026-12-18, `protocol/second-checks/2026-12-18_R17_lemma53_codex.md`) confirmed the steps (a)–(d) (0.94) but showed that they fail for general unbounded F with only H ≥ 0 and e^{−LH} trace class. Counterexample: H|n⟩ = n|n⟩, F|n⟩ = e^{n²}|n⟩; the moments diverge. The two levels are therefore separated:

- **(i) Fixed lattice: PROVED.**
  - Hypotheses: on a fixed lattice (mesh a, torus period L) the Hilbert space is L² over a product of compact groups, and the transfer matrix is ≥ 0 and trace class at every period (RECON-D20).
  - Every token, including the curvature tokens, is there a bounded function of the link variables (‖F‖ ~ a^{−k}). A word smeared in a time slab [ε, s] has a bounded transfer-matrix representative G.
  - Then every trace in (a)–(d) is finite, cyclicity holds (bounded operators times a trace-class factor), and A_nn² ≤ (A²)_nn holds in the eigenbasis of the compact operator e^{−H}.
  - "Unbounded" in this manuscript means *not bounded uniformly in a*, not an unbounded operator at fixed a.
- **(ii) Cutoff-uniform moment control (M-sep): CONDITIONAL on X1.**
  - What it means: in the form used downstream (Lean hypothesis `hL53`; `Continuum.continuum_core` consumes it as ∀ᶠ p ∀ᶠ N), (b) needs one bound B(F,t), independent of N and p, with C_L(t) ≤ B and Z_L·M_{4,L} ≤ B.
  - Where it is supplied: by RECON D17.1–D17.2 (refuter 0.80). For slab-smeared words F, the words C, M₄ and M₂ are token words at pairwise distinct points (every pair of insertions is separated by at least 2ε, for every t ≥ 0). `Converges` (X1, PublicWilson.lean @3456e5e) therefore gives their iterated limits, hence bounded values for all large p (along `volumeOrder`) and, for each such p, all large N. The supremum of the convergent rows gives B.
  - Further inputs, none new: (E1-tok) (BEWIESEN, D22) for θ-closure, and boundedness of Z_L = 1 + z_L, which follows from the entry condition through the gap chain (z_L → 0).
  - Not supplied, and not consumed: the joint form sup_{a,L} (D17.3), and sharp-time (unsmeared) insertions.
  - Statement-form remark: `theoremA_allperiods` states `hL53` for all p, which is stronger than the ∀ᶠ p form X1 supplies. Its consumer `continuum_core` needs only ∀ᶠ p. A single reindexing p ↦ p + p₁ does not close this gap, because Lemma 5.3 needs L_p > 2(t+ε), so p₁ depends on t (and on F). The correct form is the one already used by `continuum_core` and by `theoremA_bounded`, namely ∀ F t, ∀ᶠ p, ∀ᶠ N. `theoremA_allperiods` passes `Eventually.of_forall` to `continuum_core` (TheoremAChain.lean:225/303). Weakening its hypothesis to the ∀ᶠ p form only changes how the wrapper is stated; the mathematics is unchanged and no new obligation arises. **Done 2026-12-18 (owner approval):** `theoremA_concrete` and `theoremA_allperiods` now take `hL53 : ∀ F t, 0 ≤ t → ∀ᶠ p, ∀ᶠ N, …` and pass it to `continuum_core` directly. Rebuild: exit 0, no `sorry`, all nine `#print axioms` = [propext, Classical.choice, Quot.sound] (log `protocol/second-checks/2026-12-18_TheoremAChain_build.log`).
- For bounded observables (Wilson loops, characters, smeared loops), level (ii) is not needed: Lemma 5.3 is replaced there by the Lean theorem `theoremA_bounded` (D288).

**Consequence for (O1).**
- The operator-norm clause (O1a-F) is **not needed**. It is replaced by:
  - **(M-sep)** uniform bounds, along the construction, on torus moments with **time-separated** insertions;
  - plus z_L → 0 in the iterated limit (O1a).
- The vacuum norm at t = 0 is not needed either. V_conn(t₀) is controlled by (b) through torus quantities.
- ~~(M-sep) follows from (E1), **conditional on** the token family being closed under time-separated products (words). That closure is EXTERNAL and not checked.~~ **Correction (RECON D17, 2026-12-11):** `Converges` (PublicWilson.lean @3456e5e) covers every token word at pairwise distinct points, so product closure holds by definition. Still needed: lattice-level closure under conjugation/θ, (E1-tok), which is absent from the public spec: OPEN.
- **Scope:** (b) gives compatibility for each fixed t, with no decay in t of the error term. It does not give the uniform torus clustering (UC_m^T) for all t ≤ L_p/2.
  - The connection to T188 Satz 166 therefore goes via a **pointwise-in-t** variant: continuum Schwinger two-point function = lim C_L(t) = lim V(t) ≤ e^{−m(t−t₀)}·lim V(t₀).
  - Combined with Lemma A/P4 (FINAL-PROOF-01), this gives the gap on the cyclic span.
  - ~~That this variant suffices for Satz 166's conclusions on the full OS space (totality, phases) has **not been re-derived**: OPEN.~~ **RECON D17 (refuter confirmed 0.80):** with the uniform gap from D16, clustering holds in the iterated limit (along volumeOrder) for all t ≥ t₀, with one t-uniform constant S^mix(θF·F)e^{μt₀}. This is all Satz 166 consumes. BEDINGT on H_start^it ∧ (E1-tok).

## 6. Continuum and phase reconstruction — PROVED as implication modulo (E1′) (T188 Satz 166)
- **(E1) EXTERNAL.** Lean statement `YangMills.jointExistence` (yang-mills-group/OpenAI-YM-20261028 @3456e5e): for every simple G there is a Wilson family with regularity, and for all volume sequences there is a refinement and a hierarchy with the stated properties. It ties the lattice only to the **mixture** (T188 §3a, with a counterexample showing that (E1) alone is insufficient).
- **(E1′)** = (E1) + closure of the token family under time reflection and conjugation + OS positivity of every phase + the phase structure (T130 §1).
  - **Audit against 3456e5e (RECON D19; EXTERN kernel logs).** BEWIESEN in the source: phase decomposition, unique vacuum in **every** phase (`every`), OS→Wightman W0–W3 for the selected phase, totality, conjugation (continuum), internal RP.
  - **Absent:** mass gap, continuum measure, uniqueness of the infinite-volume limit.
  - Mixed = selected follows (D19, BEDINGT, refuter 0.60) given H_start^it ∧ (E1-tok) ∧ the bridge (B-ch).
  - ~~OPEN: (E1-tok), (B-ch), and (Tok-YM): tokens = renormalised curvature fields, abstract in the public spec.~~ [D296-R: superseded by Addendum RECON D20–D22: (E1-tok) BEWIESEN, (B-ch) in the source (0.80), (Tok-YM-labels) BEWIESEN, (Tok-YM) BEDINGT/EXTERN.]
- **Theorem 6.1.** (UC_m^T) ∧ (E1′) ⇒ for every limit point:
  - one phase, with a unique vacuum;
  - spec(H) ⊆ {0} ∪ [m, ∞) on the whole OS space;
  - Wightman mass gap ≥ m;
  - nontriviality (TraceTest);
  - every compact G with simple 𝔤.
- **Gauge-group coverage.**
  - Theorem 3.1 and Theorem 4.1 are G-independent.
  - The averaging of §2.3 is PROVED for SU(2) and CONDITIONAL for general G.
  - P12 (T180) gives the G-dependent rate c_*, and for G₂ it is c(7).

## 7. The irreducible missing statements
**Theorem B (conditional main theorem) — PROVED as a composition.** Assume:
- **(IR_Q)** There are ℓ, δ > 0 such that ⟨QF,(I−T̂^{ℓ/a})QF⟩ ≥ δ‖QF‖² for all centred F, uniformly in a and L, for the family C and Q = E[·|𝔅_avg].
- **(ρ_fib)** inf_{a,L,c} gap(R_c) ≥ κ > 0 for some τ ≍ ℓ★, or any other proof of (UV) with Q = E[·|𝔅_avg].
- **(O1)** Either (O1a) sup_a Tr_{Ω^⊥}e^{−sH_{a,L}} ≤ D(s,L) with D(L,L) → 0, together with sup_{a,L}‖ψ_F‖_Ω < ∞; or (O1b) the external construction holds for infinite-time states.
- **(E1′)** As in §6.

Then Theorem A holds, with m ≥ δ/(δK + (√ℓ+√K)²) and K = 2τ/κ.

*Proof.* Corollary 4.2 gives (UV). Theorem 3.1 gives (M_W). §5 gives (UC_m^T). Theorem 6.1 gives Theorem A. ∎

**Additional irreducible / flagged statements (final refuter, 2026-12-10).**
- **(AVG_G)** For G ≠ SU(2): the law of q_b gives zero mass to the non-uniqueness set of the metric projection onto G, or a covariant measurable selection exists. ~~OPEN.~~ **Measure clause BEWIESEN (T202 Satz 222, refuter 0.85)** for finite-volume Wilson measures and tube families with ≥ D private-edge paths (D = 4, 18, 32, 50). Sufficient, not necessary: the tangent spaces T_{h_j}G must span (≥ ⌈2N²/(N²−1)⌉ paths; 2 suffice for SU(2)). Measures ≪ ν (soft fibre measures, DLR states) inherit it. **Still OPEN:** the dynamical estimates (IR_Q), (UV_Q), (ρ_fib) for general G with these A_b. Until they hold, Theorem B covers **SU(2) only**.
- **(O1a-F)** ~~operator-norm clause~~ **resolved by Lemma 5.3**: replaced by (M-sep), bounded time-separated torus moments, which is CONDITIONAL on closure of the token family under time-separated products (EXTERNAL). The pointwise-in-t connection to Satz 166 is OPEN (see §5).
- **(β-C)** (Update RECON D18: the source's C has slope 2b₀ (HierarchyBridge.lean:17–22), with the o(log) remainder free; H_start must hold in the iterated form at β = C.beta N p.) (M_W) must hold for the existential family C. The Lean spec fixes only some slope of β/log(1/a). If the slope is not the asymptotic-freedom value, (IR_Q) may fail for C even if Yang–Mills is gapped. This is an unexamined risk, not a separate premise.
- **Limit order (T188):** N → ∞ at fixed p, then p → ∞. Uniqueness across limit points is not needed. Totality follows from (E1) by construction.


**Explicit bound in terms of the dynamical constants (corrected 2026-12-10).** Combining Theorem 4.4 over d+1 = 4 covers with (BF):
‖(I−Q)F‖² ≤ K·q_W(F), with K = 2τ(d+1)K_BF/(1−ρ*²) = 8τK_BF/(1−ρ*²).
Theorem 3.1 then gives
  **Δ ≥ δ/(δK + (√ℓ+√K)²) ≥ δ/((2+δ)K + 2ℓ).**
The owner's form δ(1−ρ*²)/(ℓ(1−ρ*²) + 8τK_BF) = δ/(ℓ+K) is **stronger** than what Theorem 3.1 gives, because (√ℓ+√K)² ≥ ℓ+K, and it is not proved. Use the form above.

**Status of the four main statements** (plus (AVG_G) for general G).
| statement | status | what is known |
|---|---|---|
| (IR_Q) | OPEN, carries the mass | Equivalent to the gap up to constants. Fails for Maxwell, as it must. No small parameter at ℓ★. |
| (ρ_fib) | OPEN | Gaussian (Maxwell control): κ ≥ 0.476 (Thm 4.3, d ≥ 2/ℓ route with lattice dispersion ω̃/ω ≥ 0.760; Lean `kappa_0476`; the whitening with ω̃ is an OPEN check, see §4). ~~0.368~~ is only the weaker bound of the first route. Interacting: ⇐ ρ* < 1 ∧ (BF), both OPEN. |
| (O1) | OPEN (joint form); **BEDINGT in iterated form** on H_start^it ∧ (E1-tok) (RECON D16/D17; trace part + vacuum norm + clustering, all t ≥ t₀) | Necessity not proved. Vacuum-norm clause for the (O1) family (curvature tokens): CONDITIONAL on the trace part of (O1a) ∧ (E1′) ∧ uniform 2-point bounds for supp F ⊂ [ε,s], ε>0 (T207 Satz 240, repaired). (Normalised Wilson loops, which are not the (O1) family: trivially bounded.) Trace part of (O1a): OPEN. |
| (E1′) | EXTERNAL | Lean repository not rebuilt. The extensions are not in the Lean statement. |


## 11. YM-FINAL-COMPUTATION (2026-12-10): certified results, transferred sigma-model mechanism, exact remaining obstruction
Full text: theory/YM-T196 (strong coupling, refuter-corrected) and theory/YM-T197 (sigma-model transfer, audit, visualisation). Lean: formal/YM001/FinalChain.lean (22 theorems, standard axioms only).

- **Theorem 11.1 (T196 Satz 206–208) — PROVED modulo classical EXTERNAL inputs (Dobrushin uniqueness/covariance, RP transfer matrix).**
  - For every compact G ⊂ U(N), d = 4, β < atanh(1/18) = 0.05561: the Dobrushin coefficient is α ≤ 18 tanh β.
  - Consequence: a·gap(H_{a,L}) ≥ ln(1/(18 tanh β)), uniformly in L ≤ ∞.
  - Lean: tv_tanh_core, dobrushin_threshold. Rust: solver/ym_strong_gap_cert.
  - Not uniform in a. Provenance: classical (Osterwalder–Seiler 1978, Seiler 1982).
- **Theorem 11.2 (T197 Satz 211, doubling criterion) — CONDITIONAL on 0 ≤ T̂ trace class (EXTERNAL T190/Lüscher), n ∈ aℕ; otherwise PROVED (Lean core trace_concentration).**
  - With p_a(n,w) = 2 log Tr T̂^{n/a} − log Tr T̂^{2n/a} ≤ ¼: Δ_a(w) ≥ −ln(2p_a)/n, in physical units.
- **Theorem 11.3 (T197 Satz 212) — PROVED as implication.**
  - Partition-function comparison (E-cmp) at a fixed physical box, with error ε_K uniform in a ≤ a_K, plus p_{a_K} + 3ε_K ≤ ¼, gives a gap uniform in a at fixed physical w.
  - This replaces (IR_Q) by (E-cmp) in the transfer step. Exact blocking preserves partition functions exactly. The T196 Satz 210 gap is not closed; it now sits in the unproven (E-cmp).
- **Theorem 11.4 (T197 Satz 213, dimensional balance) — prototype (refuter 0.7): arithmetic of this architecture's sufficient route, κ = 2−υ in [O3]; φ for 4D OPEN.**
  - The sigma-model architecture transfers iff φ > d/(d+κ), where φ is the proven fraction of the one-loop rate and κ the irrelevant contraction.
  - O(3), d = 2: needs φ > ½; it has ½ + η.
  - YM, d = 4: needs φ > ⅔ at κ = 2, or κ = 4 by tracking all dimension-6 operators.
- **Audit (T197 §7).**
  - OpenAI-YM: a valid proof of a weaker statement, if its Lean core is correct. It gives existence along subsequences, phases, own-form Wightman in one selected phase, no public OS clause, and **no mass gap**. It was not rebuilt locally.
  - No standalone Anthropic construction is available locally; it was not audited.
- **Physics (T197 §8, EMPIRICAL).**
  - Maxwell control: the compact-U(1) photon follows the free lattice dispersion 2 asinh(sin(π/L)) → 0.
  - SU(2) scalar channel shows no 1/L collapse (a·E ≈ 1.7 at L = 8–12). The operators differ; for the same-operator control see T197 Nachtrag.
  - Same-operator rerun: the U(1) scalar channel is also heavy (a·E ≈ 3.5), so the MC does **not** discriminate a non-Abelian mechanism. The certified threshold mechanism is group compactness. The non-Abelian Ward term is a structural candidate from [O3], neither proved nor empirically supported here.
- **Status: Theorem A NOT ESTABLISHED.** Exact remaining obstruction:
  - (A)/(B) of Theorem 11.4, i.e. a 4D YM stiffness iteration with φ > ⅔, or κ = 4 together with a strict saving;
  - (E-cmp) for 4D YM;
  - volume uniformity via the rectangular criterion;
  - plus (O1), (E1′), (AVG_G) as in §7 for the continuum identification.

## 12. Theorem A: the exact remaining inequality and the derivation reaching it (2026-12-10)
Theorem A is **not proved**. Below is the shortest derivation from proved statements to the point where it stops. It uses only results of §3, §11, T196 and T197 that have been refuted-and-corrected.

**Setting.**
- G = SU(2), d = 4, Wilson action, β = 4/g².
- T̂_a = e^{−aH_a} ≥ 0 is the trace-class transfer matrix on the spatial torus of physical side w (T190, EXTERNAL Lüscher).
- Z_a(n,w) = Tr T̂_a^{n/a} with n ∈ aℕ.
- p_a(n,w) = 2 log Z_a(n,w) − log Z_a(2n,w).

**Step 1 (Satz 211, Lean core).** If p_a(n,w) ≤ ¼, then gap(H_a; w) ≥ n⁻¹ ln(1/(2p_a(n,w))).

**Step 2 (Satz 212).** For any reference spacing a_K ≥ a:
- p_a(n,w) ≤ p_{a_K}(n,w) + 3ε_K(n,w);
- here ε_K(n,w) := sup_{a ≤ a_K} inf_f max_{B ∈ {(n,w),(2n,w)}} |log Z_a(B) − log Z_{a_K}(B) − f·vol B|, the infimum taken over volume scalars f.

**Step 3 (Satz 213 arithmetic).**
- Suppose a_K-mixing holds: p_{a_K}(n,w) ≤ C e^{−c·min(n,w)/(a_K X_K)}, where X_K is the a priori mixing length in lattice units at β_K.
- Then p_{a_K} → 0 as soon as min(n,w) ≫ a_K X_K.
- With X_K = ξ_K^γ, ξ_K = a_K⁻¹ (physical unit 1) and ε_K ≤ C(nw³)L^{−κK}, both terms vanish for one fixed physical box (n,w) = (m_K, m_K), m_K = L^{(1−χ)K}, iff γ < 1 + κ/4.

**Remaining inequality (R).** There are L ≥ 2, C < ∞, κ > 0 and γ < 1 + κ/4 such that for all K ≥ K₀, all a = a_K L^{−j} (j ≥ 0) and all boxes with n, w ≥ C a_K ξ_K^γ:

  (R1)  p_{a_K}(n,w) ≤ C(1+n+w)^C exp(−min(n,w)/(C a_K ξ_K^γ)),
  (R2)  ε_K(n,w) ≤ C·n w³·L^{−κK}.

Here ξ_K = exp(3π²β_K/11) is the one-loop length.

**(R) ⇒ uniform gap: WITHDRAWN for the volume (owner counterexample, 2026-12-10, checked).**
- ~~"p_a(m_K, w) ≤ 2⁻¹⁰ for all w ≥ m_K … uniform in a, and uniform in w ≥ m_K."~~ This is **false**. At fixed K, (R2) bounds the comparison error by C·n·w³·L^{−κK}, and that bound grows with w. So it gives no control as w → ∞.
- **Counterexample (owner; verified; Lean: `cex_R1`, `cex_R2`).**
  - Take L = 2, κ = 2, γ = 5/4 < 3/2, a_K = 2^{−K}, ξ_K = 2^K, s_K = 2^{K/4}.
  - Take a two-level H_{K,w} with spectrum {0, m_{K,w}}, where m_{K,w} = max{w^{−1/4}, 2^{−K/4}}.
  - (R1) holds: p ≤ 2e^{−nm} ≤ 2e^{−n/s_K}.
  - (R2) holds:
    - for w ≤ 2^K the error is exactly 0, because both levels have m = w^{−1/4};
    - for w > 2^K the error is at most log 2 ≤ n·w³·2^{−2K}, since n ≥ s_K makes the right side ≥ 2^{5K/4}.
  - But m_{K,2^K} = 2^{−K/4} → 0. Hence (R1) ∧ (R2) ⇏ inf m > 0.
- **What survives.** For a fixed physical box (n, w), Steps 1–3 give a gap at spatial size w that is uniform in a ≤ a_{K₀}. The bound is the owner's sharper form of Step 1, m_{a,w} ≥ −n⁻¹ log(e^{p_a(n,w)} − 1). This is `trace_concentration` with e^{−nm} ≤ s ≤ e^p − 1. Nothing uniform in w follows.
- **Corrected missing piece for the volume (R3).**
  - Volume uniformity cannot come from the comparison at growing w. It needs an intrinsic finite-size criterion **at fixed cutoff**.
  - (R3): For the 4D Wilson measure (reflection positive in all four directions) there are δ_* > 0 and c > 0 with the following property. If the rectangular doubling defect Δ_a(n,w) := 16 log Z_a(n,w) − log Z_a(2n,2w), where w stands for three spatial sides, satisfies 0 ≤ Δ_a ≤ δ_*, then gap(H_a; w′) ≥ c/n for **all** w′ ≥ w, including w′ = ∞.
  - This is the 4D analogue of [O3]/[R] prop:criterion, EXTERNAL in d = 2 and unproved in d = 4.
  - With (R3), (R2) is needed only at the two fixed boxes (n,w) and (2n,2w). There the error C·n·w³·L^{−κK} → 0 does not grow.
  - (R3) must use the spatial structure (RP, chessboard). The two-level counterexample has none, so it does not refute (R3).
- **Corrected remaining inequalities:** (R1), (R2) at the fixed boxes only, and (R3). Theorem A NOT ESTABLISHED.

**Why (R) is the exact obstruction, and what is known about each part.**
- **(R1)** is the 4D stiffness/mixing statement.
  - In d = 2 its O(3) analogue is proved with γ = 2 − η/2π and κ = 2 − υ ([O3] Prop. preliminary, EXTERNAL).
  - In d = 4, γ < 1 + κ/4 requires:
    - (κ ≈ 2) a stiffness decrease per e-fold of length ≥ φ·11/(3π²) with φ > 2/3, i.e. strictly more than the 1/2 that the [O3] variance scheme yields; or
    - (κ ≈ 4) φ = 1/2 plus a strict saving, with all gauge-invariant dimension-6 operators carried as running couplings in (R2).
  - No such 4D stiffness iteration exists in YM-001, PNP-001 or the cited literature. I did not prove it.
  - ~~The concrete missing estimate is a 4D replacement of [O3] eq. (prelim-long-gain): Var J(A) ≥ φ·(11/(3π²))·ln ℓ − C ln B …~~ (retracted 2026-12-10, T204/T205: Var J alone is not the stiffness; the expectation part ⟨S″⟩ carries its own ln ℓ at one loop.)
  - **Corrected (R1), complete stiffness (T205 §4).** Let H_ℓ(β) := F_ℓ″(0)/c_ℓ = (⟨S″⟩ − Var S′)/c_ℓ, with F_ℓ(ε) = −log Z_ℓ(β;ε) the free energy of the pinned block with field-strength twist ε, and c_ℓ the tree normalisation (H_ℓ = β + O(1)). Required, for every dyadic ℓ ≥ ℓ_0 along the trajectory, with constants uniform over pinned boundary links: H_ℓ − H_{2ℓ} ≥ φ·(11/(3π²))·ln 2 with (κ ≈ 2) φ > 2/3 strictly, i.e. step > 0.1716745, or (κ ≈ 4) φ = 1/2 plus a strict saving, i.e. step > 0.1287559, with all gauge-invariant dimension-6 operators carried as running couplings in (R2). Since the one-loop step is (11/(3π²)) ln 2 = 0.257511, the admissible total correction per dyadic step (two-loop, higher order, nonperturbative, lattice artefacts) is strictly below 0.0858373 (κ = 2) or 0.1287559 (κ = 4). Status: at one loop with the exact lattice Hessian (charged + neutral sectors) EMPIRISCH (T205 §2 and Nachtrag); at each fixed scale for β ≥ β_1(ℓ) BEDINGT on Laplace asymptotics (T205 Satz 230′); uniformly along the flow OFFEN. **Definition gap (T206 Nachtrag 2, OFFEN):** the twist family (symmetric θ0 ∓ ε/2 vs asymmetric θ0, θ0+ε) must be fixed in (R1); both have the same continuum ln coefficient but different lattice steps (asymmetric one-loop step 4→8 = 0.1676 fails κ = 2; symmetric MC steps 4→8 at β = 3, 4, 8 and 8→16 at β = 8 exceed 0.1717, EMPIRISCH). Until fixed, (R1) is required for every family used by the scale transfer. **Family fixed (T208 §4):** the primary R1 construction is the **symmetric** family (boundary angles θ0 ∓ ε/2, θ0 = π/ℓ), with SF-adapted blocking (coarse boundary links = in-plane line integrals of fine boundary links). Under this blocking the family is RG-covariant and F_L^{fine}(ε) = F_{L/2}^{eff}(2ε) + const exactly (T208 Satz 246, BEWIESEN). So (R1) for this family is a statement about the effective actions of the actual RG flow. The strict requirements above are unchanged. One-loop symmetric steps (exact lattice determinant, charged + neutral): 0.2886 (4→8), 0.2842, 0.2800, 0.2737, 0.2701 (16→32), all > 0.1716745 (EMPIRISCH). F″_asym − F″_sym = ½∂_b∂_{θ0}F (T208 Lemma 247). The asymmetric family is retained for comparison only; its one-loop 4→8 step 0.1676 fails the κ = 2 threshold. Nonperturbative uniformity: OFFEN.
- **(R2)** is a Bałaban-type partition-function comparison at a fixed physical box with an explicit power rate.
  - Bałaban's programme (EXTERNAL) gives UV stability only while the running coupling is small. (R2) is needed up to the reference depth K, where β_K is large but finite, and uniformly below it.
  - The irrelevant-operator rate κ is 2 for the bare action. Reaching κ = 4 requires tracking all dimension-6 terms.
  - I did not prove (R2).
- The certified strong-coupling result (T196 Satz 208) does **not** feed (R1): (R1) is needed at β_K → ∞, where single-link Dobrushin is certified to fail (T120, T179).

**Status.** (R1), (R2) (fixed boxes) and (R3) are open mathematical statements. They are not equivalent reformulations of Theorem A: (R) implies the uniform lattice gap, but the converse is not claimed. Steps 1–3 are proved, modulo the EXTERNAL positivity/trace-class of T̂. Theorem A remains NOT ESTABLISHED.

## 8. Excluded routes (with reason; do not re-attack)
- Global KS form comparison: refuted (T190/T191).
- K2 with holonomy blocking: equivalent to the gap; Maxwell counterexample (T192).
- One-shot small-field Lyapunov split: kernel-independent measure obstruction (T193).
- Link-scale sup-influence Dobrushin: fails already in the vacuum (T194).
- Earlier list: FINAL-PROOF-01 §4.4 (Shen marking, column Doeblin, sharp column factorisation, Cartan mass, Witten Laplacian, single-link Dobrushin, good blocks + rare defects, fusion, character-sector suppression, commutator observability).

## 9. Negative and positive controls
- **Maxwell (gapless):**
  - Theorem 3.1, Theorem 4.1 and §5–6 are implications and remain valid.
  - (IR_Q) fails, since coarse massless modes give δ = 0, as it must.
  - (ρ_fib) holds (Thm 4.3). The construction therefore puts the mass where Maxwell lacks it.
- **Holonomy Q:** (UV) fails in Maxwell (T192 Satz 187). Confirms that Q must average.
- **Strong coupling (positive control, KS only):** P14 (T080/T140/T141), g⁴ > 163400. It is not a link, because KS ≠ Wilson (O2 is not needed in the chain).

## 10. References inside the corpus
T033, T041, T044, T046, T084, T130, T158, T180, T184, T186, T188, T190–T195; FINAL-PROOF-01; formal/YM001 (Lean); verification in YM-FINAL-VERIFICATION.md.

### §12 addendum (2026-12-10, T198) — scale transfer L → 2L
Exact RP doubling recursion S_{2L}(2n) ≤ exp(8 S_L(n)² + 2nV(L)) − 1 (Satz 214) and closure (Satz 215, Lean
`scale_transfer_closure`): (S0) at L_0 ∧ (V) V(L_k) ≤ e^{−2μ n_k}/(256 n_k) ⇒ E_1(L_k) > μ in every volume.
R3 ⟸ (S0) ∧ (V); R1 ∧ R2 ⇒ (S0) uniformly in a. Remaining inputs: (S0) at L_0 ≳ ξ uniformly in a (R1 ∧ R2),
and (V) for L ≥ L_0 uniformly in a. ~~(V) is of mass-gap strength (refuter).~~ Superseded: T200 §7 WIDERLEGT; V follows from (S0′) (Satz 220). THEOREM A: NOT ESTABLISHED.
**T199–T203 / (S0′) (integrated 2026-12-11; statuses as given in those notes after refuter review).**
- **(S0′)** (T200 §6): Δ(b₀) ≤ 1/512 for the cubic box b₀ = (L₀)⁴, uniformly sup_{a≤a₀} Δ_a(n₀) ≤ 1/512 along the AF trajectory. Status: OPEN. It contains R1, R2, UV_Q and BF.
- **Satz 219** (T200): Δ(2b) ≤ 256Δ² for Δ ≤ 1/512. BEWIESEN (refuter 0.88; Lean `rect_doubling_4d`, `rect_iterate`). Consequence: R3 at all dyadic sizes for fixed a, given (S0′). Non-dyadic interpolation OPEN.
- **Satz 220** (T200): V(L) ≤ (9/8)e^{−(ln2)L/L₀}/(512L) along L = L_k. BEWIESEN given (S0′). It replaces the (V) input of Satz 215.
- **Satz 216** (T199) plus T202 §4: O1a thermal clause S_{L_k}(L_k) ≤ e^{−2μL_k}/1024. BEDINGT on (S0′).
- **Satz 217**: winding decomposition of V. BEWIESEN modulo limit interchange.
- **Satz 218**: narrowed; its implication is WIDERLEGT (T200 §7).
- **Satz 221** (T201): rank T_k = 2^{L³/4}, so time-cut exact compression cannot certify (S0′).
- **Satz 222/223** (T202): AVG_G measure clause (see §7) and the exact Haar projector.
- **Satz 225/226** (T203): deterministic certificate = projection (formula BEWIESEN, curl-curl KILLED); Var J = E S″ − F″ (identity BEWIESEN; φ=1 OPEN).
- **Satz 231** (T205): (S0′) fails at every fixed lattice size at weak coupling, Δ = (45/2) log β + O_b(1). BEDINGT on (L′), research 0.7.
- All of Satz 219/220 are group-independent; (S0′) per G is OPEN.
- **Satz 219_M/220_M** (YM-RECON-001 D7; refuter 0.90–0.93; existence BEWIESEN given RP/TM, constants EMPIRISCH f64): the scheme holds for every blocking factor M ≥ 2, with Δ_M(Mb) ≤ K_M Δ^M for Δ ≤ δ_M. For M = 13: δ = 2.161·10⁻³. This removes the dyadic restriction on the RP side; R1 must be stated per M.
- **D9–D11′** (YM-RECON-001, refuter 0.80–0.93): (S0′_M) ⟺ single-scale thermal trace bound (T*_M) up to constants (thresholds τ₂ = 6.7·10⁻⁵, τ₁₃ = 6.98·10⁻⁸; two scales L₀ and ML₀). (T*_M) ⇒ (M_W) and O1a along L_k = M^kL₀, and (UC^T) for bounded slab observables, explicitly. The remaining RP-route obstruction is (T*_M) uniformly in a. Also open: (E1) along an M-adic sequence, O1 for curvature tokens, (β-C), (E1′).
- **Satz D2-T** (YM-RECON-001; refuter 0.88; needs (H-stab)): the tree-level SF twist curvature 3βℓ³/T is invariant under exact blocking, so there is no tree-level residual in D2.

Consolidated reconstruction and complete list of missing steps: theory/YM-RECON-001-consolidated-proof-reconstruction-2026-12-11.md (§5).

## Addendum RECON D16–D19 (2026-12-11)
- **D16 (refuter confirmed 0.87):** the interpolation theorem.
  - Given RP/TM (T > 0 at all periods, Lüscher EXTERN) and H_start (Δ_M(⌈L₀/a⌉) ≤ δ_M uniformly), it gives E(n) ≤ C′_M q^{n/(Mn₀)} for **every** integer n ≥ n₀ and z_n ≤ q^{n/(Mn₀)}.
  - On every cubic torus L ≥ L₀ it gives gap(H_{a,L}) ≥ μ = log(1/q)/(ML₀) ≥ ln 2/(M(M−1)L₀); rectangular tori lose an aspect factor.
  - No volume-gap monotonicity and no M-adic restriction. The Lean lattice is cubic.
- **D17 (0.80):** (O1) in the iterated limit order. The vacuum norm satisfies ‖ψ_F‖² ≤ Z_L⟨θF·F⟩_L, and clustering holds for all t ≥ t₀. BEDINGT on H_start^it ∧ (E1-tok). The joint sup_{a,L} form stays OPEN and is not consumed.
- **D18 (0.88):** Δ_M(n;β) = 6(Mn)⁴∫₀^β(e_{Mn} − e_n)dβ′ (exact). The strong-coupling segment is EXTERN-classical; the segment from crossover to weak coupling is OPEN.
- **D19 (0.60):** E1′ audit and phase collapse. Given H_start^it ∧ (E1-tok) ∧ (B-ch), the selected theory has spectrum ⊆ {0} ∪ [μ,∞) and Wightman mass gap ≥ μ. The source itself contains **no** gap.
- **Remaining obligations (none removed):**
  - H_start^it (the nonperturbative core) and (β-C);
  - (E1-tok), (B-ch), (Tok-YM);
  - the joint (O1) clause;
  - R1/R2, BF, ρ_fib, IR_Q, UV_Q and AVG_G dynamics (Q route), V(L).
- **THEOREM A: NOT ESTABLISHED.**

## Addendum RECON D20–D22 and final state (2026-12-11)
- **D20 (refuter 0.82):** the Wilson transfer matrix is ≥ 0 and trace class at **every** period, for every compact G and β ≥ 0. The proof uses positive character expansion and Peter–Weyl. RP/TM in D7/D14/D16/D17 is therefore no longer EXTERN.
- **(B-ch)** holds in the source (0.80): correlation(some i) = `useAt (ensemble i)` = the Gram/semigroup of chamber i (HierarchyBridge.lean:37, Views.lean:26, Lift.lean `at_project`, Mixture.lean:143, Schwinger.lean:80, Words.lean:119, Dynamics.lean `atBirth`). With it, D19 no longer depends on (B-ch).
- **(E1-tok):** BEWIESEN after repair: source lemmas `reality`/`oriented`/`real_eval`/`token_adjoint`, plus the site-plane transfer-matrix derivation G_{θ̄F} = G*.
- **(Tok-YM-labels):** BEWIESEN. The label space is exactly the gauge-invariant local polynomials in D^kF, by the Fock–Schwinger identity with bijection and residual gauge. **(Tok-YM)** (tokens = renormalised fields) is BEDINGT/EXTERN on `Sound.projects`/`Makes.calibrated`.
- **D21:** joint (O1) is bounded at fixed mesh N ≥ ref, uniformly in volume. It is not implied by `Ordered`/`Converges` (counterexample double sequence). It is sufficiently localised at (J) ∧ (J₀) and is not consumed.
- **Final state (RECON §8):**
  - Every link of the RP route is now BEWIESEN, located in the source, or EXTERN source correctness, **except H_start^it**: uniform start along β = C.beta N p, which contains β-C.
  - The route is group-independent.
  - Q route, R1/R2, joint O1: OPEN, unchanged, not removed.
- **THEOREM A: NOT ESTABLISHED.** The obstruction is exactly H_start^it, a uniform finite-volume gap of 4D YM at physical size L₀ along the continuum trajectory.

## Addendum RECON D23 (2026-12-11): Casimir split and necessity of flux confinement

- **D23.1 (BEWIESEN; Lean finite core `formal/YM001/CasimirSplit.lean`).** E(n) = X(n) + C(n).
  - X(n) = log Σ_i(λ_i/λ₀)ⁿ ≥ 0 is the transfer-matrix pressure.
  - C(n) = n(log λ₀(n) − n³f_∞) ≥ 0 is the periodic Casimir term. It is nonnegative by the per-axis inequality Tr A^{km} ≤ (Tr A^m)^k together with D14 and D20.
- **D23.2 (BEWIESEN).** For Z(G) ≠ 1: E(n) ≤ η implies Σ_{e≠0} e^{−nε_e} ≤ e^η − 1, where ε_e is the energy of the electric-flux sector e. The ingredients are 't Hooft centre transformations, which commute with T_n, and a Perron–Frobenius vacuum in e = 0.
- **D23.3 (BEDINGT on D15/D7, constants EMPIRISCH; sharpening of D14 (L4)/D16.5 from e^{2η} to e^{η}).** H_start^it implies two bounds at physical size L₀(a) = a⌈L₀/a⌉, uniformly in a:
  - a finite-volume gap, L₀Δ ≥ log 1/(e^{η_M} − 1);
  - electric-flux confinement, L₀E_e ≥ log 1/(e^{η_M} − 1).
  - The necessity itself was already in D14 (L4)/D16.5.
- **Controls.**
  - Free scalar: C ≥ 0 (`solver/ym_casimir_check`, ALL_OK).
  - Maxwell is excluded through the flux Θ-sum.
  - G₂: the condition is vacuous.
- **Imported obstructions (EXTERN, 4Y-M; Lean statements read).** Each of the following is excluded as a route to H_start^it:
  - a fixed lattice start;
  - a same-physics comparison;
  - centre-blind telescoping (Z₂);
  - free-field-valid arguments.
- **H_start^it stays OFFEN. THEOREM A: NOT ESTABLISHED.**
- **D24.** Twist form: H_start^it ⟹ 1 − Re(Z_k/Z) ≤ |Z(G)|³(1 − e^{−η}) for every temporal twist k (Lean `TwistAverage.lean`). Necessity only.
- Refuter D23: confirmed 0.82 (D23.1/2). D23.3 downgraded to a sharpening; corrections applied.

## Addendum RECON D25–D26 (2026-12-11): anisotropic route, residual compensation in t

- **D25 (anchor; refuter: confirmed with corrections).** The decoupled model (only (01)/(23) plaquettes) satisfies 0 ≤ Δ_M^dec ≤ 2M⁴n² log 1/(1−q_β^{n²}). Interpolation: ∂_tΔ_M = 4M⁴n⁴(e_n − e_{Mn}). Shen's window is t ≤ 2.87·10⁻¹¹. H-MONO is false for U(1) (BEDINGT).
- **D26.1–D26.4 (n ≥ 3; refuter confirmed 0.78–0.90).**
  - κ₁ = 0, κ₂ = n⁴, κ₃ = 0. Hence Δ′(0) = Δ″(0) = Δ‴(0) = 0 (owner identities confirmed and extended).
  - κ₄ = n⁴(−¼ + (3/2)r₁(n²)²) (tubes).
  - First surviving order: (t⁴/16)M⁴n⁴[r₁(n²)² − r₁(M²n²)²] ≥ 0, ~ q_β^{n²} once n² ≫ β.
  - At n = 2, additional double strips appear.
- **D26.5.** Higher orders: contractible surfaces ~ q^{n²}; winding surfaces from order t^{2n}. H-ANISO-CE (uniform small-t expansion) is OFFEN.
- **D26.6–D26.8 (EMPIRISCH).**
  - The β = ∞ limit model (4D SU(2) plaquette-spin model) shows hysteresis at L = 8, t ≈ 0.93–0.97.
  - Under two-phase coexistence, Δ_M ≈ (M⁴−1)log 2 ≫ δ₂ (D26.7, BEDINGT): H-MONO is then false for SU(2) too.
  - With dynamical layers at β = 4 and 8 (L = 6) the path is smooth up to t = 1.5, so the line, if it exists, ends at β_e > 8.
- **State.** OBL-MIXED-FS (finite-size mixed-energy control on [t₀, β]) is OFFEN. H_start^it is OFFEN. Theorem A is NOT ESTABLISHED.

## Addendum RECON D27 (2026-12-11): Shen's layer elimination, torus transfer, Barvinok continuation, exhaustion of the anisotropic route

- **D27.1 (ZITAT).** Shen's exterior integration along a dual spanning tree in each layer is independent of β_layer. Surviving faces lie in boxes B(A). The only β_layer-dependent step is δ = e^{−4N²β} in Thm 6.1.
- **D27.2 (prototype, refuter 0.60).** Replacing that step by the exact 2D gluing formula gives, for t ≤ b*, the torus defect |e_n − e_{Mn}| ≤ C[2^{−n/16}/q* + L⁴q_β^{c·min|D|}]. So H_start^aniso holds for n ≥ max(2.6·10³, C√(β log n)). This is not uniform in β.
- **D27.3 (research, refuter 0.65).** Barvinok continuation (PNP-001 T6) carries the exact compensation of D26 to t = β if the partition functions have no zeros on a δ-strip around [0, β]. Then n_B = e^{O(β/δ)}, which needs δ ≥ C_*/2.69 uniformly.
- **D27.4 (EMPIRISCH).**
  - The maximum mixed slope grows with β (0.45 → 1.4–1.9).
  - At β = 64, L = 8, hot and cold coexist. At β = 32, L = 10, they relax to one state.
  - So the β = ∞ jump is rounded beyond the layer scale √β (H-ROUND ≈ 0.65).
- **D27.5.** In both scenarios (line or rounding) δ(β) → 0. The anisotropic route therefore reduces back to the isotropic large-β obligation; it does not provide an independent closure.
- **State.** OBL-HSTART is OFFEN, as are OBL-MIXED-FS, H-ANISO-CE and D26.5. Theorem A is NOT ESTABLISHED.

## Addendum RECON D28 (2026-12-11): isotropic β-continuation, Schwarz amplification, flux-sector zeros, e = 0 projection

- **D28.1 (BEWIESEN).** For any compact G, the Taylor coefficients of Δ_M(n; β) at β = 0 vanish below order n (Haar cumulants; non-wrapping supports lift bijectively).
- **D28.5 (BEWIESEN, Schwarz; refuter 0.93).** Take D simply connected with 0 ∈ D, Z_n and Z_{Mn} zero-free on D, and |Δ_M| ≤ C₀ on D. Then |Δ_M(n; β)| ≤ C₀e^{−n g_D(0,β)}. So H_start^it ⟸ OBL-ZF-B (OFFEN).
- **D28.6 (EMPIRISCH, exact 2D U(1); refuter 0.85).**
  - The Fisher zeros are sector exchanges (edge zeros: 1 + 2ρ₁^A = 0).
  - There are no zeros at arg β < π/4 (m ≤ 16, 0.5 ≤ |β| ≤ 20).
  - The limit domain D_∞ = {|ρ_r| < 1} is zero-free; there G = O(q^A) (BEWIESEN, elementary).
- **D28.7 (Vermutung H-FLUX; refuter research 0.6).**
  - The periodic torus sums the electric flux sectors (T040 §4).
  - With σa² ∝ e^{−2cβ}, Z_n has a comb of zeros with |Im β| < π/(4c) = δ*/2.
  - The harmonic measure of β-strips is then ≍ (aΛ)², so n₀ε → 0. The isotropic Schwarz route on the periodic torus does not meet OBL-ZF-B uniformly in β, and H-WICK-B is contradicted.
  - This is not an obstruction to H_start.
- **D28.8 (route R-ETWIST; refuter prototype 0.7).**
  - Use the e = 0 projection Z^{(0)} = 2^{−3}Σ_k Z(k). The vanishing order ≥ n is BEWIESEN (cover lift plus centre substitution).
  - The transfer back to the periodic torus is two-sided and needs OBL-FLUX at n and Mn. OBL-FLUX is necessary for H_start^it anyway (D23.3).
- **D28.9 (EMPIRISCH, 2D control).** The ℤ₂ projection removes all zeros at arg < 0.6·π/2 (m ≤ 16), and at arg < 0.7·π/2 for m ≥ 4. The prediction is confirmed.
- **State.** OBL-HSTART, OBL-ZF-B, OBL-ZF-B^{(0)} and OBL-FLUX are OFFEN. Theorem A is NOT ESTABLISHED.

## Addendum RECON D29–D30 (2026-12-11): wrapping structure of the defect, zero compensation, zero-tolerant amplification

- **D29.1 (BEWIESEN as a formal series; refuter 0.85).**
  - Statement: for every compact G, D ≥ 3 and n ≥ 5, the lowest-order part of Δ_M(n) is D·C(D−1,2)·M^D n^{D−1}·Σ_{j≠0}u_j^{4n}. It comes from straight wrapping tubes with Euler characteristic 0. For D = 4 the prefactor is 12M⁴n³.
  - Proof: slab lemma D29.0 (transverse sides ≥ 4).
  - Corollary D29.2: for SU(N) the β-vanishing order is 4n, not n. For SU(2), Δ = 12M⁴n³(β/4)^{4n}(1 + O_n(β²)).
  - Corollary D29.4: the leading defect lies in the e = 0 sector, as glueball winding with m_sc = −4 log u.
- **D29.5 (EMPIRISCH-exact).** In 3D ℤ₂ (exact rational series), all six predicted coefficients hit: (3,3,5) gives 12 / 18 / −90 and (3,4,7) gives 8 / 30 / −168, with zero below the leading order. The refuter added extra predictions and a brute-force check. The isotropic check is OFFEN.
- **D30.0 (BEWIESEN, conditional on D29.1).** There is no global zero compensation in R_M = Z_n^{M^D}/Z_{Mn} (Hadamard; Δ is not affine). The same holds for Z^{(0)} and Z^{(00)}.
- **D30.1.** The extensive single-plaquette factors cancel exactly. 2D U(1) with complete zero-charge projection gives I₀^A, so Δ ≡ 0 and all zeros are compensated. The ℤ₂ projection keeps non-extensive sector zeros.
- **D30.4 (EMPIRISCH-exact, one-directional doubling, n ≤ 4).** In 3D ℤ₂, gcd(W_n, W_{2n}) = 1 over ℚ for 2×2×{2,3,4} and 2×3×2, so no sector zero is compensated. The frustration factor (1+t²) (β = ±iπ/4) is uncompensated. In 2D U(1) there are no common zeros.
- **D30.2 (BEWIESEN, conditional on D23.1 and D29.1; refuter 0.82).** Zero-tolerant amplification: H = Y_n^{M^D} − Y_{Mn}, with Y_m = Z_m e^{−m^D f_∞}, is holomorphic despite zeros and vanishes to order 4n. Then |Δ| ≤ 2C₁e^{−4n g_D}. Hence H_start^it ⟸ OBL-AN ∧ OBL-UB: only an *upper* bound is needed, and OBL-ZF-B is kept as the alternative.
- **D30.3 (prototype 0.75).** The temporal projection removes only 3 of 6 flux planes. The correct object is Z^{(00)} = 2^{−6}Σ_{k,m}Z(k,m). The transfer back needs OBL-FLUX-E and OBL-FLUX-M; the full form with mixed twists is OFFEN.
- **H-WICK-UB^{(00)} (Vermutung).** The thermal bound for Z^{(00)} on the Wick domain makes OBL-UB^{(00)} satisfiable. Assumptions: OBL-AN, a non-normal complex transfer matrix, and the Casimir term.
- **State.** OBL-HSTART, OBL-ZF-B(^{(0)}), OBL-UB, OBL-AN, OBL-FLUX(-E), OBL-FLUX-M and OBL-MIXED-FS are OFFEN. Theorem A is NOT ESTABLISHED.

## Addendum RECON D31–D32 (2026-12-11, refuter-corrected): flux-sheet laws and holomorphic versus Hermitian bounds

- **D31 (EMPIRISCH-exact, n = 4…9).** In 3D ℤ₂ with a 3×3 slice, the coefficients of t^{3n+k} in Δ_z follow exact polynomial laws:
  - c₀ = 12, c₄ = 72n, c₆ = 12n(n+5), c₈ = 360n², c₉ = 4n(n−1)(n+4).
  - A held-out test at n = 9, with predictions fixed before the run, hits all 5 coefficients exactly. The laws fail at n = 3.
  - The derivation of c₄ and c₆ is BEDINGT: the enumeration is done by hand and its completeness is not machine-checked.
  - Reading: this is the strong-coupling surface-tension expansion of the electric-flux free energy (OBL-FLUX-E side).
- **Negative control.** 3D ℤ₂ has a real phase transition, so no proof route to OBL-AN may avoid using non-abelian structure.
- **D32.1 (EMPIRISCH).** For symmetric T = V^{1/2}KV^{1/2} (the first VK version was withdrawn after a refuter kill), log(Z_{n,n}/|Z_{2n}|) = ab·κ(t).
  - κ is extensive in the spatial volume, independent of n and convergent in the slice size.
  - κ ≈ 1.1 (Im t)² for small arg t, and it is not monotone in arg t.
  - Consequence: the Hermitian (RP/Cauchy–Schwarz) comparison loses a factor exponential in the spatial volume. OBL-UB needs the bilinear (holomorphic) structure.
- **D32.2.** Gaussian identity ∫|ψ_β|² = (cos arg β)^{−1/2}: BEWIESEN. The 4D consequence is a Vermutung.
- **D32.3.** Lidskii identity Z_n = Σλ_kⁿ for complex β: BEWIESEN, trace class, no normality needed. OBL-UB ⟸ OBL-UB-spec, consisting of a complex Casimir bound and a complex mass gap with counting at n₀ and Mn₀. This implication is BEDINGT on holomorphy hypotheses.
- **OBL-UB, OBL-AN, OBL-FLUX-E, OBL-FLUX-M remain OFFEN.** Theorem A is not proved.

## Addendum RECON D33–D35 (2026-12-11): non-normality, structure theorem of the flux sheets, flux sectors as transfer blocks (3D ℤ₂ control)

- **D33.** The Hermitian/RP loss of D32.1 is exactly the squared condition number of the vacuum eigenvalue (Petermann factor). Numerically ln((K₀+K₁)/2) = ab·κ to 4–5 digits, so non-normality is exponential in the spatial volume.
  - The Weyl majorant Tr|T|ⁿ even loses e^{η·vol₄}.
  - The Lidskii sum Σ|λ_k|ⁿ is the only loss-free route. OBL-UB-spec (ii) is a statement about eigenvalue moduli (complex mass gap with counting).
- **D34 (BEDINGT on one spectral lemma; enumeration certified).** For k < n, the coefficients c_k(n) of t^{3n+k} in Δ_z (slice 3×3) equal 2Σ_{orient,p∈ℤ₃}[t^k]ρ_p(t)ⁿ.
  - Here ρ_p are analytic eigenvalue branches of the twisted transfer block, so c_k is a polynomial in n of degree ≤ k/3.
  - Exact overflow-checked data at n = k+1…17 determine c₀ … c₁₂. New: c₁₀ = 72n(n+15)(n−2), c₁₁ = 72n²(n+1), c₁₂ = 3n⁴ + 1362n³ + 225n² − 5934n.
  - Effective ℤ₃ interface band: B_p = 2c t³ + 6t⁴ + 12c t⁵ + (5+c)t⁶ + 12c t⁷ + …, c = cos(2πp/3). It reproduces 5 overdetermined coefficients and the twisted eigenvalues to O(t^{11–12}).
- **D35.** The electric fluxes e_x, e_y are the twisted blocks, e_z is the flip insertion and m_z is the flip-odd block.
  - BKW in the slab (fixed slice, n → ∞): no zero accumulation for |t| ≤ 0.55 on slices up to 3×3. The vacuum is strictly isolated, max ratio ≤ 0.84.
  - The complex interface tension σ(t) has Re σ = 0 first at |t| ≈ 0.59–0.62 (slices 3×3 to 4×4), near the real transition t_c = 0.642. H-SIGMA (uniform disc) is OFFEN.
  - The magnetic flux free energy is complex, with sign ~ cos(ab·arg t), but of size 2|t|^{ab}: harmless.
  - The content of OBL-FLUX therefore sits in OBL-FLUX-E (Re σ > 0).
- **D30.5 (BEWIESEN, exact).** gcd(W(2,2,2), W(4,4,4)) = 1 over ℚ, and both are squarefree (orbit-reduced exact F_p trace, lifted by Gauss; control W(±1) = 2⁶⁶). R₂ = Z₂⁸/Z₄ has 24 zeros of order 8 and 192 poles. For **exactly this computed pair** (3D ℤ₂, n = 2 → 4) there is no compensation. This is not a universal impossibility across scales or groups (scope correction 2026-12-11); compensation in general and for SU(2)/SU(3) remains OFFEN.
- **Refuter corrections D33–D35.** D34.1 is proved (Courant–Fischer), so the laws c₀ … c₁₂ are theorems for n > k. β₁₀–β₁₂ of the band are undetermined. The momentum-0 σ was withdrawn; the all-momenta rescan is below. D35.4 (EMPIRISCH, finite grid, 3 slices, no certified enclosure): |λ₁/λ₀| ≤ 0.29 on |t| ≤ 0.55. No transfer to 4D without proof.
- **Transfer to the 4D target: OFFEN.** OBL-UB, OBL-AN, OBL-FLUX-E, OBL-FLUX-M, OBL-ZF-B and H_start^it remain open. At weak coupling, OBL-UB-spec (ii) is a complex mass gap with counting, equivalent in difficulty to the mass gap itself. This is the genuine obstruction. Theorem A is not proved.

## Addendum RECON D36–D38 (2026-12-11): 4D SU(2), non-spectral route to OBL-UB, flux sectors at strong coupling

- **D36 (route classification).**
  - OBL-UB requires log C₁ ≤ 4n₀g_D − O(1).
  - Bounds through |Z| ≤ Z(Re β) or other real majorants are extensive, so they fail.
  - A cluster/RG representation that converges uniformly in the volume, with |R_n| ≤ Cn⁴e^{−bn}, gives OBL-UB and OBL-AN with no spectral-gap estimate.
- **D37/D37.1 (certified).** For 4D SU(2) Wilson theory, interval arithmetic gives ε(β) ≤ ε* on |β| ≤ 0.00591. With closed polymers (Haar vanishing) the disc grows to |β| ≤ 0.01087. On this disc, OBL-UB and OBL-AN hold, with |log Y_n| ≤ 12a·n⁴e^{−bn}. Status: BEDINGT on the EXTERN Kotecký–Preiss theorem.
- **D38.** Centre twists are cohomologically local over 𝔽₂: only clusters containing a 2-cycle that pairs with the twist feel it, and such clusters have ≥ n² plaquettes. On D_KP this gives |log Z(k,m)/Z(0,0)| ≤ 12a·n²e^{−bn²}. Hence OBL-FLUX-E and OBL-FLUX-M (full mixed form) hold there.
- **D39 (group-general).** Finner's inequality gives |w(X)| ≤ ‖f‖₆^{|X|}, and f has mean zero, so Haar vanishing holds for every G.
  - Exact moments: SU(2) gives 5; SU(3) gives 130/64.
  - Certified KP discs: SU(2) |β| < 0.016285; SU(3) |β| < 0.027087.
  - D38 carries over to the centre ℤ₃.
- **Scope.**
  - Strong coupling only (classical analogue: Osterwalder–Seiler, EXTERN).
  - OBL-UB, OBL-AN, OBL-FLUX-E, OBL-FLUX-M and H_start^it at the physical β* remain **OFFEN**.
  - No 3D ℤ₂ result is used.

## Addendum RECON D40–D42 (2026-12-11): exact cube activity, intrinsic obstruction, blocking

- **D40.** Exact Haar contraction gives w(cube) = ζ_β = Σ_{λ≠0} d_λ² r_λ(β)⁶. For SU(2): Σ_{j>0}(2j+1)²[I_{2j+1}/I_1]⁶.
  - ζ_β → ∞ as β → ∞ for every compact G with infinitely many irreducible representations (BEWIESEN).
  - For ζ_β ≥ 1 the Fernández–Procacci majorant diverges, so no absolute convergence criterion applies to the unresummed polymer gas. This holds independently of polymer entropy.
  - Thresholds: β₁ = 6.237 (SU(2)), 4.367 (U(1)). KP already fails from ζ > 1/e (β = 4.117 for SU(2)). SU(3): β₁ ∈ (8, 10). The obstruction is group-blind.
- **D41.** Overlapping cubes: w(A∪B) = Σ N_{λμν} d_λ d_μ d_ν r_λ⁵ r_μ⁵ r_ν. These junction terms carry the representation multiplicities and exceed ζ from β ≈ 7, but not the Ursell competitor ζ². Whether they are leading, and whether Migdal–Kadanoff discards exactly them, are Vermutungen.
- **D40.4/D40.5, D41.2 (owner derivation, numerically confirmed).**
  - A single cube resums exactly to log(1+ζ); the divergence is not a singularity.
  - ζ_β ∼ (√π/4)(β/3)^{3/2}.
  - w(A∪B)/ζ² → 216/35^{3/2} ≈ 1.0432, so the resummed pair interaction tends to log 1.0432 ≈ 0.042: bounded but non-zero.
  - The pair interaction does not vanish and must be carried along. Convergence around the resummed single-cube measure is OFFEN. This gives no global bound at β*.
- **D42.**
  - Ito–Seiler: plain Migdal–Kadanoff (r = 1) flows to strong coupling for SU(N) and U(1). MKT with r < 1 has a transition.
  - Methodological rule, not a theorem: a U(1) negative control is mandatory for every route to OBL-FLUX-E or OBL-AN at β*.
  - Large-field/small-field compensation (the PNP template) as the constructive connection (Vermutung): H_start^it ⟸ L1 ∧ L2 ∧ L3 ∧ L4, all OFFEN except the single-plaquette large-field bound.
- **Status.** OBL-UB, OBL-AN, OBL-FLUX-E, OBL-FLUX-M and H_start^it at β* remain **OFFEN**.

## Addendum RECON D43–D45 (2026-12-11): certified truncation, exact Haar link projectors, compression gap

- **D43 (BEWIESEN, real β).** ε_K ≤ (2/β)e^{β(1+cosh s)}Σ_{k>K}k²e^{−ks}.
  - Consequences: |Δ_M − Δ_{M,K}| ≤ 6(Mn)⁴log((1+ε)/(1−ε)), and the same bound per twist-sector ratio under joint contraction. K = O(log n) along β(n) = O(log n); K = 15…69 for n = 2…10⁹ on the one-loop trajectory.
  - Complex β: only additive error relative to Z(Re β). Relative control needs a zero-freeness quantity (D43.3). U(1) gives the same K (group-blind).
- **D44.** Exact link Haar projectors onto Inv(⊗⁶V_j), C(K) = 51, 977, 9145, 55031, 245963, 888324 (K = 2…7). Centre parity is channel-diagonal.
  - Local cutoff (polylog n) is kept separate from the time-cut interface rank (≥ 2^{L³/4}, T201 Satz 221). The claim "no subexponential bond dimension" was withdrawn after the refuter check.
  - Blocked junction terms: the structure is exact. The bound for the higher junctions at β* is OFFEN.
- **D45 (BEDINGT on Finner).** Absolute-value certification of label-space (channel) compression needs ε ≤ δe^{−g(β)·6n⁴} (a sufficient condition; the true cost is OFFEN), where g = β − f_up > 0. For SU(2), g(2.5) ≥ 0.719; for U(1), 0.377.
  - Only pointwise truncation or lossless contraction is certifiable.
- Prove2Me sketch (local): `theory/prove2me/H_start_it-sketch-2026-12-11.md`. OBL-UB, OBL-AN, OBL-FLUX-E, OBL-FLUX-M and H_start^it remain OFFEN.

## Addendum RECON D46–D47 (2026-12-11): sign structure closed; doubling residual R as start criterion

- **D46.** Exact spin-½ sign formula, verified 11/11 against exact 2I quadrature. Negative weights arise only through odd crosscaps (Frobenius–Schur ν = −1); for U(1), A ≥ 0. The Z_abs line is closed as representation-dependent (owner).
- **D47.** Owner identity Z(n)² − Z(2n) = 2‖∧²A‖² checked.
  - Bounds: 2ρ/(1+ρ)² ≤ R ≤ 2ρ, with ρ = Tr Pⁿ − 1 (χ²-mixing of the Doob slice chain).
  - The criterion ρ_i < 6.51e−5 is equivalent to the threshold, not weaker.
  - Flux decomposition: ρ = ρ₀ + (1+ρ₀)Σ_{e≠0}Z_e/Z₀.
  - Maxwell is rejected: R ≥ 4.29e−2.
  - SU(2) requires a box of about n₀√σ ≳ 3.4 (EXTERN spectroscopy).
  - New obligation OBL-RHO (OFFEN). All five obligations remain OFFEN.

## Addendum RECON D47.7–D48 (2026-12-11): error budget, BW/rotor candidate

- **D47.7.** ρ = x + y + xy. x, y ≤ e^{1/30720} − 1 suffices, via d ≤ 2 log(1+ρ).
  - y ⇔ Σ_{k≠0}(1 − Z[k]/Z[0]) ≤ 2.604e−4, which is OBL-FLUX-M with a number.
  - OBL-RHO is a reformulation, not a new obligation.
- **D48.** The BW commutator bound ‖DF‖² ≥ 2|E|³ is verified, but only on the BW family; it is not a bound in terms of F.
  - The zero-mode commutator QM gives discreteness, but its gap is too small where the reduction is controlled.
  - The holonomy rotor is group-blind (U(1) has the same rotor). Maxwell: y → 7.
  - Open: (i) operator lower bound instead of a reduced model, (ii) uniform I_eff, (iii) local-to-global.
  - All five obligations remain OFFEN.

<!-- RECON-TABLE:BEGIN (generated by graph/recon_table.py from ledger/registry.json; do not edit) -->
## RECON status table (single source: ledger/registry.json)

| id | status | statement | deps |
|---|---|---|---|
| RECON-D1 | BEWIESEN | Cumulative running-coupling bounds do not imply strict stepwise bounds; precise relation | — |
| RECON-D1p | BEDINGT | Per-step coupling bound from Liu convergence, conditional on EXTERN Cor 7.19 and (H2) | RECON-D1 |
| RECON-D2 | OFFEN | First-order decomposition only (identity claim retracted by refuter); research | RECON-D1 |
| RECON-D2T | BEWIESEN | Tree-level SF blocking residual vanishes identically | — |
| RECON-D3 | BEWIESEN | Structural: where Prop 212 bites | — |
| RECON-D4 | BEWIESEN | Centre sectors in reconstructed chain (marked parts) | — |
| RECON-D5 | BEDINGT | Start condition location, BEDINGT on Satz 231/(L'); g(L0) bullet is Vermutung | OBL-HSTART |
| RECON-D6 | BEDINGT | Transfer of PNP identities, per-item status | — |
| RECON-D7 | BEWIESEN | Delta_M(Mb) <= K_M Delta^M for Delta <= delta_M; delta_M,K_M EMPIRISCH f64 | RECON-D20 |
| RECON-D8 | BEDINGT | phi0^(k) difference not an independent unknown; refuter prototype 0.65 | RECON-D2T |
| RECON-D9 | BEWIESEN | start condition equivalent to single-scale thermal trace bound up to constants | RECON-D20, RECON-D7 |
| RECON-D10 | BEDINGT | On the M-adic family, conditional on (T*_M) | RECON-D7, RECON-D9, OBL-HSTART |
| RECON-D11 | BEDINGT | Explicit remainder; (UC^T) for operator-bounded observables given (T*_M)+RP/TM | RECON-D20, OBL-HSTART |
| RECON-D11p | BEDINGT | Slab version given (T*_M)+RP/TM, M>=3; refuter 0.80 | RECON-D11 |
| RECON-D12 | WIDERLEGT | killed: E1 periods existential via .choose | RECON-SRC-OAI |
| RECON-D13 | UEBERHOLT | superseded by D16; numerical control consistent after f64 fix | RECON-D7 |
| RECON-D14 | BEDINGT | f=B/n^4 monotone; E>=0; telescoping; z_n<=e^{2E}-1; given (T*_M)+RP/TM; refuter 0.85 | RECON-D7, RECON-D20, OBL-HSTART |
| RECON-D15 | BEWIESEN | (S0'_M) <=> E(n0)<=delta_M/M^4 up to C_M; reformulation, no traction | RECON-D16 |
| RECON-D16 | BEDINGT | H_start => E(n)<=C'_M q^{n/(Mn0)}, z_n<=q^{n/(Mn0)}, gap>=log(1/q)/(M L0) on every cubic torus; rectangular with aspect loss | RECON-D7, RECON-D20, RECON-LEAN-INTERP, OBL-HSTART |
| RECON-D17 | BEDINGT | vacuum norm + clustering for all t>=t0 in iterated limit order; all Satz 166 consumes | RECON-D16, RECON-D22-E1TOK, RECON-LEAN-TP, RECON-SRC-OAI |
| RECON-D18 | BEWIESEN | Delta_M(n;beta)=6(Mn)^4 int_0^beta (e_Mn - e_n) dbeta'; strong-coupling segment EXTERN-classical; crossover OPEN | OBL-HSTART |
| RECON-D19 | BEDINGT | mixture clustering + characterContinuity + fullSupport + CompactSpace => selected=mixture, spec in {0} u [mu,inf), Wightman gap >= mu | RECON-D17, RECON-BCH, RECON-SRC-OAI |
| RECON-D20 | BEWIESEN | Wilson transfer matrix >=0 trace class at every period, every compact G, beta>=0 (positive character expansion, Peter-Weyl) | RECON-LEAN-TP |
| RECON-D21 | BEWIESEN | fixed-mesh bound uniform in volume; iterated limits do not imply joint sup (Lean iterated_not_joint) | RECON-LEAN-TP, RECON-D17 |
| RECON-D22-E1TOK | BEWIESEN | source lemmas reality/oriented/real_eval/token_adjoint + site-plane transfer derivation: G_{theta F}=G* | RECON-SRC-OAI, RECON-D20 |
| RECON-D22-LABELS | BEWIESEN | Ad-invariant radial-gauge jet polynomials = gauge-invariant local polynomials in D^kF (Fock-Schwinger) | RECON-SRC-OAI |
| RECON-D23-CTRL | EMPIRISCH | Free scalar C>=0 ALL_OK (m=1,.5,.2; n<=40), C/X~3; Maxwell excluded via flux theta-sum; G2 vacuous | RECON-D23-SPLIT |
| RECON-D23-FLUX | BEWIESEN | E(n)<=eta => sum_{e!=0} exp(-n eps_e)<=e^eta-1 (centre flux sectors, PF vacuum in e=0) | RECON-D23-SPLIT, RECON-D20 |
| RECON-D23-NEC | BEDINGT | Sharpening of D14(L4)/D16.5 (e^{2eta}->e^{eta}): H_start^it => X(n0)<=eta_M, flux bound at L0(a); constants EMPIRISCH; refuter 0.82 | RECON-D23-SPLIT, RECON-D23-FLUX, RECON-D15, OBL-HSTART |
| RECON-D23-OBS | EXTERN | Excluded for H_start^it: fixed-lattice start, same-physics comparison, centre-blind telescoping (Z2), free-field-valid arguments | RECON-SRC-4YM, RECON-D23-NEC |
| RECON-D23-SPLIT | BEWIESEN | E(n)=X(n)+C(n), X=log sum(l_i/l_0)^n>=0, C=n(log l_0 - n^3 f_inf)>=0 | RECON-D14, RECON-D20, RECON-LEAN-CS |
| RECON-D24 | BEWIESEN | H_start^it => 1-Re(Z_k/Z) <= /Z(G)/^3(1-e^-eta) for all temporal twists k at L0 (vortex free energy small) / identity ZITAT hep-lat/0107018 eq.(10),(16) (orig. tHooft 1979); only coupling to E is ours | RECON-D23-SPLIT, RECON-D20, RECON-LEAN-TA, OBL-HSTART, RECON-SRC-DFVS |
| RECON-D25-ANCHOR | BEWIESEN | Z=c0^{2n^4}S(n^2)^{2n^2}; 0<=Delta_M^dec<=2M^4n^2 log 1/(1-q^{n^2}); modulo EXTERN Bessel/genus-1 | RECON-SRC-AMOS, RECON-LEAN-AB |
| RECON-D25-INTERP | BEWIESEN | d_t Delta_M = 4M^4n^4(e_n - e_Mn); Delta(b,b)=Delta^dec+integral | RECON-D25-ANCHOR |
| RECON-D25-SHENWIN | EXTERN | H_start^aniso only for t<=2.87e-11; q_S=1-e^{-4beta}->1 at isotropy | RECON-SRC-SHEN, RECON-D25-ANCHOR |
| RECON-D25-U1NOGO | BEDINGT | group-blind t-monotonicity fails (U(1) Coulomb, X>=0.011>eta2); BEDINGT on U(1) finite-volume spectrum; D7 group-independent (probe) | RECON-D25-INTERP, RECON-D7, OBL-HSTART |
| RECON-D26-K12 | BEWIESEN | kappa1=0, kappa2=n^4 (n>=2), Delta'(0)=Delta''(0)=0 via layer gauge symmetry + Haar | RECON-D25-ANCHOR |
| RECON-D26-K3 | BEWIESEN | Delta'''(0)=0; enumeration k=3 empty | RECON-D26-K12 |
| RECON-D26-K4 | BEWIESEN | kappa4=n^4(-1/4+3/2 r1(n^2)^2); Delta^(4)=(t^4/16)M^4n^4[r1(n^2)^2-r1(M^2n^2)^2], 0<=.<=(t^4/8)M^4n^4 q^{n^2-1}C; tube MC z<=1.1 | RECON-D26-K3 |
| RECON-D26-LAYER | EMPIRISCH | 4D SU(2) plaquette-spin model S=t sum 1/2tr(VV+VV+): L=8 hot/cold hysteresis t=0.93-0.97, dw~0.15; t_pc 0.75/0.89/0.94 (L=4/6/8) | RECON-D26-K4 |
| RECON-D26-NOGO | BEDINGT | two-phase coexistence => Delta_M(n;beta,t_c)=(M^4-1)log2+o(1) >> delta_2; t-route needs O(1) cancellation; path must go around line endpoint | HYP-LAYER-BETA, RECON-D25-INTERP, OBL-MIXED-FS |
| RECON-D27-BARVINOK | BEDINGT | ZF_delta on [0,beta] for Z_n,Z_Mn uniform in n + D26.5 => H_start^it for n>=e^{O(beta/delta)}; sufficient within method iff delta>=C*/2.69; source PNP-001 T6 Z3 | HYP-ANISO-CE, RECON-D26-K4 |
| RECON-D27-EXHAUST | BEDINGT | delta(beta)->0 as beta->inf (line or rounding) => Barvinok n_B>>e^{2.69beta}; paths around a line endpoint run in all-strong-coupling region = OBL-HSTART; no independent closure / 2026-12-11 narrowed: not universal; isotropic path D28 and detours open | RECON-D27-BARVINOK, HYP-ROUND, HYP-LAYER-BETA, OBL-HSTART |
| RECON-D27-TRANSFER | BEDINGT | t<=b*: /e_n-e_Mn/<=2[4/q* sum_{l>=L/4}2^-l + C L^4 q_beta^{c min/D/}], L=(n-3)/4; H_start^aniso for n>=max(n_S~2.6e3, C sqrt(beta log n)); NOT uniform in beta; area event OFFEN | RECON-SRC-SHEN-LAYER, RECON-D25-INTERP, RECON-D26-K4 |
| RECON-D28-AMPLIFY | BEWIESEN | /G/<=C0 on simply connected D containing [0,beta], analytic, order-n zero at 0 (D28.1) => /Delta_M(n;beta)/<=C0 r^n<=C0 e^{-n eps}, eps=1-/psi^{-1}(beta)/ | RECON-D28-COMP |
| RECON-D28-COMP | BEWIESEN | d^k/dbeta^k [M^4 log Z_n - log Z_Mn](0)=0 for k<n, any compact G: Haar product measure, link-connected tuples of size k<m do not wrap, lift bijectively | — |
| RECON-D28-ETWIST | OFFEN | Z^(0)=2^{-3} sum_k Z(k temporal twists) (T040 projector); expected zero-free width delta* (glueball), H-WICK-B scenario for Z^(0); needs OBL-ZF-B^(0), OBL-FLUX, vanishing order n for Z^(0) BEWIESEN (D28.8, cover-lift + centre substitution); transfer two-sided, OBL-FLUX at n and Mn; OBL-FLUX necessary anyway (D23.3) / refuter: prototype 0.7 / 2026-12-11 D30.3: temporal-only projection insufficient in 4D (3 spatial planes keep sheets); superseded by RECON-D30-FULLPROJ | HYP-FLUX, OBL-FLUX, OBL-ZF-B |
| RECON-D28-ETWIST-2D | EMPIRISCH | exact 2D U(1), argument principle: Z^(0)=sum_{r even} I_r^A has 0 zeros at arg<0.6*pi/2 (/beta/ in [0.5,6]) for m<=16 and at arg<0.7*pi/2 for m>=4, while S has 1-5 resp. 2-26; weak band arg<0.8: 0 vs 2,1,1. Prediction confirmed; supports D28.7 mechanism and R-ETWIST premise in 2D only | RECON-D28-U1ZEROS, RECON-D28-ETWIST |
| RECON-D28-SHARP | BEWIESEN | extremal G0=K(z/r')^n: n eps >~ log(K/delta) necessary from information (i)-(iii) | RECON-D28-TRANSFER |
| RECON-D28-TRANSFER | BEWIESEN | Z_n,Z_Mn zero-free on simply connected D containing [0,beta], eps=1-/psi^-1(beta)/: /Delta_M(n;beta)/<=192 M^4 n^4 R_D eps^-2 e^{-n eps/2} (Borel-Caratheodory, Faa di Bruno) | RECON-D28-COMP, RECON-SRC-PNP-T6 |
| RECON-D28-U1ZEROS | EMPIRISCH | argument principle, m<=16, /beta/<=20: no zeros at arg<pi/4; strong-coupling edge zeros to 0.58*pi/2 (prediction partly falsified); edge zeros = sector exchange 1+2rho1^A=0; edge = /I1/I0/=1 curve; on compacts of D_inf G=O(sup/rho/^A) (elementary, BEWIESEN) | RECON-D28-AMPLIFY |
| RECON-D29-ORDER4N | BEWIESEN | SU(N): beta-Taylor coefficients of Delta vanish below 4n; SU(2): Delta=12M^4n^3(beta/4)^{4n}(1+O_n(beta^2)); Schwarz amplification with 4n (D29.3) | RECON-D29-WRAP, RECON-D28-AMPLIFY |
| RECON-D29-SECTOR | BEWIESEN | tubes homologically trivial => twist invariant; tube weight e^{-n m_sc}, m_sc=-4 log u, prefactor = 4 axes x 3 polarisations x n^3; sheet cancellation in projected log beyond linear order OFFEN | RECON-D29-WRAP |
| RECON-D29-SLAB | BEWIESEN | polymer crossing a mu-slab has >=4 (mu,.)-plaquettes there (min-degree-2 transverse graph has a cycle; transverse sides >=4), non-wrapping ones need end caps; refuter 0.85 | RECON-D28-COMP |
| RECON-D29-WRAP | BEWIESEN | all compact G, D>=3, n>=5: Delta_M(n) = D*C(D-1,2)*M^D n^{D-1} sum_{j!=0} u_j^{4n} + deg>=4n+1 (formal series); straight tubes, d_j^chi=1; D=4: 12 M^4 n^3; refuter 0.85; isotropic exact check OFFEN | RECON-D29-SLAB, RECON-D28-COMP |
| RECON-D29-Z2EXACT | EMPIRISCH | exact u128/rational: (3,3,5) zero below t^15, t^15=12, t^20=18, t^22=-90 as predicted; refuter: brute-force check 2x2x2, 3x3x6 and 3x3x4 predictions hit; one-directional mechanism only | RECON-D29-WRAP |
| RECON-D30-ABSORB | BEWIESEN | c0^{P} cancels exactly: R_M=W_n^{M^D}/W_Mn; extensive zeros of Z (only where W∘u has no compensating pole; not for Z2 cosh zeros) compensated; 2D U(1) full zero-charge projection I0^A gives Delta=0 identically; Z2 projection keeps non-extensive sector zeros / refuter prototype 0.85 | RECON-D30-NOGLOBAL |
| RECON-D30-FULLPROJ | BEWIESEN | temporal twist sees only (0,i)-sheets (intersection number); Z^(0) keeps 3 spatial-plane flux sheets; correct object Z^(00)=2^-6 sum_{k,m} Z(k,m)=2^-3 sum_m Z(e=0,m); transfer needs OBL-FLUX-E and OBL-FLUX-M at n and Mn, FLUX-E necessary (BEDINGT, D23.3); FLUX-M necessary only for pure-m components; full form with mixed (k,m) OFFEN / refuter prototype 0.75 | RECON-D28-ETWIST, OBL-FLUX |
| RECON-D30-GCD | EMPIRISCH | 3D Z2, one-directional doubling, tori 2x2x{2,3,4},2x3x2: gcd(W_n,W_2n)=1 and squarefree (no compensation of sector zeros); 3x3x{1,2},2x3x1: (1+t) (never a zero of Z) and (1+t^2) (beta=+-i pi/4, uncompensated); 2D U(1): no common zeros (Z2-projected or not) / refuter 0.92 numbers (brute force + exact Q gcd); isotropic test OFFEN | RECON-D30-ABSORB |
| RECON-D30-ISOCOMP | BEWIESEN | exact orbit-reduced F_p computation (2108/2068 orbits, 73 min); gcd(W222,W444)=1 and both squarefree mod p, lifted to Q (monic integer); W(+-1)=2^66 control; R_2 has 24 zeros of order 8 and 192 simple poles: no compensation isotropically (3D Z2 control) / SCOPE: coprimality for this computed pair only (3D Z2, n=2->4, M=2); not a universal impossibility across scales/groups | RECON-D30-GCD, OBL-ZF-B |
| RECON-D30-NOGLOBAL | BEWIESEN | R_M=Z_n^{M^D}/Z_Mn cannot be zero- and pole-free on C (Hadamard, order<=1, Delta non-affine by D29); holds for Z^(0), Z^(00); compensation only local / conditional on D29.1; G with nonzero linear u_j; refuter 0.80 | RECON-D29-ORDER4N |
| RECON-D30-ZTAMP | BEWIESEN | H=Y_n^{M^D}-Y_Mn, Y_m=Z_m e^{-m^D phi}, phi=f_inf continued; H holomorphic despite zeros, order>=4n; /Delta/<=2 C1 e^{-4n g_D} if <=1/2 (Y_Mn(beta*)>=1 by D23.1); H_start <= OBL-AN and OBL-UB / needs hyperbolic D, C1<inf; refuter 0.82 / Lean: final real step + prefactors in formal/YM001/ZeroTolerant.lean (no sorry) | RECON-D29-ORDER4N, RECON-D28-AMPLIFY |
| RECON-D31-SHEETLAWS | EMPIRISCH | 3D Z2 slice 3x3, coefficient of t^{3n+k} in Delta_z: c0=12, c4=72n, c6=12n(n+5), c8=360n^2, c9=4n(n-1)(n+4); fitted on 2 n, exact hits on held-out n; c4,c6 derived (bumps, steps, cube Ursell), c8 18 of 30 n^2 explained, c9 helical part explained; surface-tension expansion of electric flux free energy / refuter: held-out n=9 5/5 exact; laws valid n>=4 (n=3 deviates; n=5 c9 collision with 4n+4 term, residual 540); c4,c6 derivation BEDINGT (hand enumeration, completeness not machine-checked) | RECON-D29-Z2EXACT, OBL-FLUX |
| RECON-D32-GAUSS | BEDINGT | per mode int/psi_beta/^2 = (cos arg beta)^{-1/2} (BEWIESEN, Gaussian); 4D consequence (Cauchy-Schwarz comparison only usable for /arg beta/ <~ L^{-3/2}) is Vermutung: ignores compactness, torons, gauge projection, interactions | RECON-D32-RPGAP |
| RECON-D32-LIDSKII | BEWIESEN | Wilson T(beta) trace class for complex beta; Z_n = sum lambda_k^n without normality (BEWIESEN); split Y_n = e^{C} sum (lambda_k/lambda_0)^n BEDINGT on: f holomorphic on D, D simply connected, lambda_0 simple nonzero; OBL-UB <= OBL-UB-spec at n0 AND Mn0; BKW link heuristic only; periodic Z_n = all e-sectors, m=0 | OBL-UB, RECON-D30-ZTAMP |
| RECON-D32-RPGAP | EMPIRISCH | 3D Z2 complex t, symmetric T=V^{1/2}KV^{1/2} (first VK version KILLED by refuter, withdrawn): log(Z_nn//Z_2n/)/(ab) = kappa(t), n-independent, slice-convergent 3x3->3x4 (<0.4%); /t/=0.4: kappa=1.78e-3,1.13e-2,1.49e-2,1.10e-3 at arg .1,.3,.6,1.0; kappa ~ 1.1 (Im t)^2, non-monotone | OBL-UB |
| RECON-D33-PETERMANN | BEWIESEN | Z_nn = sum (l_j conj l_k)^n /psi_k^dag psi_j/^2; numerically ln((K0+K1)/2) = ab*kappa (3x3, 4 args, 4-5 digits): Hermitian loss = cond(lambda0)^2 = e^{ab kappa}, non-normality exponential in spatial volume / refuter: D33.2 is a consistency check (identity given D33.1); finite-n kappa = ln((K0+K1)/2)/ab | RECON-D32-RPGAP, OBL-UB-SPEC |
| RECON-D33-WEYL | EMPIRISCH | /Z_n/ <= Tr/T/^n (BEWIESEN); loss ln(sigma0//l0/) per slice extensive in ab -> e^{eta vol4}; ranking Weyl (vol4) < Cauchy-Schwarz (vol3) < Lidskii (none): OBL-UB-spec (ii) is the only loss-free route | RECON-D32-LIDSKII, OBL-UB |
| RECON-D34-BAND | EMPIRISCH | B_p = 2c t^3 + 6t^4 + 12c t^5 + (5+c)t^6 + 12c t^7 + (-4/3-66c)t^9 - 180 t^10 + ..., c=cos(2pi p/3); 5 overdetermined law coefficients hit; spectral check residual O(t^11-12); new laws c10=72n(n+15)(n-2), c11=72n^2(n+1), c12=3n^4+1362n^3+225n^2-5934n (n=17 held-out 7/7) / refuter: beta10..beta12 undetermined; spectral residual O(t^10) (2beta10~-24 at p=0); 5 hits test D34.1 structure, not separate band physics | RECON-D34-STRUCT |
| RECON-D34-STRUCT | BEWIESEN | for k<n: c_k(n) = 2 sum_{orient,p in Z3} [t^k] rho_p(t)^n (Kato, Z3 momentum, intra counting); ord B=3 from c2,c4 + reality; c_k polynomial deg<=k/3, determined by exact data n=k+1..17 -> c0..c12 theorems for n>k (cond. on lemma + overflow-checked enumeration) / refuter: lemma proved via Courant-Fischer (0<=T<=(1+t)^{ab}V); enumeration certified (overflow-checked, 109 coeffs identical, 72/72 laws k<n) | RECON-D31-SHEETLAWS, OBL-FLUX |
| RECON-D35-BKW | EMPIRISCH | fixed slice, n->inf: zeros on equimodular curves; untwisted dominance for all arg at /t/<=0.55 (2x2,2x3,3x3); first takeover 0.575-0.60 | RECON-D35-SECTORS, OBL-AN |
| RECON-D35-GAP | EMPIRISCH | untwisted even block, all momenta: max_arg /l1/l0/ = 0.009/0.035/0.110 at /t/=0.3/0.4/0.5 for 3x3,3x4,4x4 (slice-independent), <=0.29 at 0.55 (decreasing with slice): m>=1.24 on /t/<=0.55 grid; Z2 analogue of OBL-UB-spec (ii) / SCOPE: empirical on tested grid/slices; no certified uniform enclosure; no 4D transfer | OBL-UB-SPEC, RECON-D35-SECTORS |
| RECON-D35-MAG | EMPIRISCH | f_m ~ 2 t^{ab}; Re f_m sign ~ cos(ab arg t) (not positive); /Z(m)/Z(0)-1/ <~ 2n/t/^{ab} -> 0; pure-m_z OBL-FLUX-M benign in 3D Z2 control, content in OBL-FLUX-E / large-L bound /f_m/<=C e^{-tau ab} is Hypothese; /f_m/ exceeds 2/t/^{ab} by 1.7-2.4x | RECON-D35-SECTORS, OBL-FLUX-M |
| RECON-D35-SECTORS | BEWIESEN | W = sum_{hx,hy} Tr(T_h^n P_even); e_x,e_y = twisted blocks, F insertion = c_xy sheet class (conjugate to m_z; no e_z with z as time), m_z = flip-odd block; tubes (D29.1) = glueball branches | OBL-FLUX, OBL-FLUX-M, RECON-D29-WRAP |
| RECON-D36-ROUTES | BEDINGT | log C1 must be <= 4 n0 g_D - O(1); modulus/real-majorant routes lose e^{Theta(n^4)} (Delta = y^2 phi''/2 > 0, BEDINGT on OBL-AN, phi''>0); polymer route: /R_n/ <= C n^4 e^{-bn} uniformly implies OBL-UB and OBL-AN, no spectral gap needed (BEWIESEN given hypothesis); physical beta* OFFEN | OBL-UB, OBL-AN, OBL-HSTART |
| RECON-D37-KPDISC | BEDINGT | eps(beta)=sum (k+1)^2/I_{k+1}/I_1/ certified (interval arithmetic, 64 sector boxes); KP disc /beta/<=0.00591 (open polymers), /beta/<=0.01087 (closed polymers, Haar vanishing, /X/>=6); /log Y_n/ <= 12 a n^4 e^{-bn}: OBL-UB and OBL-AN hold on D_KP only / SCOPE: strong coupling, classical analogue EXTERN (Osterwalder-Seiler); BEDINGT on EXTERN KP theorem; not physical beta* | RECON-D36-ROUTES, OBL-UB, OBL-AN |
| RECON-D38-FLUXKP | BEDINGT | cohomological locality: clusters sensitive to twist contain F2 2-cycle pairing with tau, >= n^2 plaquettes; /log Z(k,m)/Z(0,0)/ <= 12 a n^2 e^{-b n^2}: OBL-FLUX-E (F_e >= b n^2 - log(24 a n^2)) and full mixed OBL-FLUX-M hold on D_KP only / SCOPE: strong coupling; physical beta* OFFEN; one mechanism for UB/AN/FLUX | RECON-D37-KPDISC, OBL-FLUX-M, RECON-D23-FLUX |
| RECON-D39-FINNER | BEDINGT | /w(X)/ <= //f//_6^{/X/} (Finner, EXTERN); f mean-zero => Haar vanishing for all G; //f//_6 <= (r//s//_6 + r^2 e^r)/(1 - r^2 e^r/2); E[(Re tr U)^6] = 5 (SU2), 130/64 (SU3); certified discs SU(2) /beta/<0.016285 (cross-checked by quadrature 0.01628), SU(3) /beta/<0.027087; OBL-UB/AN/FLUX-E/FLUX-M on these discs only / SCOPE: strong coupling; physical beta* OFFEN | RECON-D37-KPDISC, RECON-D38-FLUXKP |
| RECON-D40-ASYM | BEDINGT | Ursell /phi^T/ n copies = (n-1)!; single cube resums to log(1+zeta), finite for all zeta>=0; zeta_beta ~ (sqrt(pi)/4)(beta/3)^{3/2} (Debye limit + Amos majorant, EXTERN; numerics 0.085338 at beta=3000 vs 0.085277) | RECON-D40-CUBEZETA |
| RECON-D40-CUBEZETA | BEWIESEN | w(cube)=zeta_beta=sum_{lambda!=0} d^2 r^6 (disc convolution, exact Haar); zeta->inf as beta->inf for every compact connected G with infinitely many irreps (Laplace concentration); /phi^T(C..C)/=n! => FP majorant diverges for zeta>=1 => no absolute criterion (KP/Dobrushin/FP/GK) for unresummed gas at beta>=beta_1=6.2368 (SU2), 4.3665 (U1); independent of entropy; group-blind / numbers EMPIRISCH (double precision); MC check beta=1,1.5,2 /z/<2 / KP threshold zeta<=1/e: beta 4.117 (SU2), 2.389 (U1); SU(3): beta_1 in (8,10), zeta 0.08-0.16 in window 5.7-6.5 (EMPIRISCH) | RECON-D37-KPDISC, RECON-D39-FINNER, OBL-UB |
| RECON-D41-ASYM | BEDINGT | w(AuB)/beta^3 -> pi/(2*35^{3/2}); w(AuB)/zeta^2 -> 216/35^{3/2}=1.043162 (numerics 1.04309 at 3000); resummed pair interaction -> log(1.0432)=0.04225: bounded, non-vanishing; cubes cannot be eliminated independently; no global bound | RECON-D41-OVERLAP, RECON-D40-ASYM |
| RECON-D41-OVERLAP | BEWIESEN | w(box)=sum d^2 r^10; w(A u B)=sum N_{lmn} d d d r^5 r^5 r; Z_loc=1+2zeta+box+shared; w(AuB)>zeta for beta>~7 but < zeta^2 (Ursell competitor) at 7: dominance NOT established; MK-discard = Vermutung / numbers EMPIRISCH | RECON-D40-CUBEZETA |
| RECON-D42-BLOCKING | BEDINGT | Ito-Seiler (corrected): plain MK (r=1) flows to strong coupling for SU(N) and U(1); MKT r<1 has transition; U(1) negative control = methodological rule (research); exact 4D blocking retains junction/nonlocal terms, bounds OFFEN; large-field single-plaquette suppression BEWIESEN; H_start^it <= L1..L4 Vermutung, all OFFEN | RECON-D40-CUBEZETA, RECON-D41-OVERLAP, RECON-D38-FLUXKP, OBL-FLUX-M, OBL-HSTART |
| RECON-D43-TRUNC | BEWIESEN | eps_K<=(2/b)e^{b(1+cosh s)}sum_{k>K}k^2e^{-ks}; /Delta_M-Delta_MK/<=6(Mn)^4 log((1+e)/(1-e)); twist ratios jointly; K=O(log n) along beta(n)=O(log n); complex beta only relative to Z(Re beta) (Delta(beta) is a zero-freeness/OBL-ZF-B quantity; OBL-UB sees only additive error); U(1) group-blind | RECON-D40-CUBEZETA, OBL-FLUX, OBL-FLUX-M |
| RECON-D44-HAARBLOCK | BEDINGT | channel counts C(K)=51,977,9145,55031,245963,888324 for K=2..7 exact (projector after index transposition of inverse factors); centre parity channel-diagonal; local C(K)<=K^11 polylog in n; time-cut interface rank >=2^{L^3/4} (T201 Satz 221, PROTOTYPE, transfers to character truncation); 'no subexponential bond dimension' WITHDRAWN; higher junction bounds at beta* OFFEN | RECON-D41-OVERLAP, RECON-D43-TRUNC, OBL-HSTART |
| RECON-D45-COMPGAP | BEDINGT | g=beta-f_up>0 (Finner); SU(2) g(2.5)>=0.719, U(1) 0.377; group-blind; only pointwise truncation or lossless contraction certifiable; sufficient condition only, not a cost lower bound (Z_abs/Z OFFEN); BEDINGT on Finner | RECON-D39-FINNER, RECON-D43-TRUNC, RECON-D44-HAARBLOCK, OBL-UB, OBL-AN |
| RECON-D46-SIGN | BEWIESEN | A(alpha)=sum_pi prod W_n prod_C nu^k 2^{chi-F}; 11/11 vs exact 2I quadrature; negative only via odd crosscaps; U(1) A>=0; Z_abs representation-dependent, closed by owner; triple-junction 6j formula Vermutung | RECON-D45-COMPGAP |
| RECON-D47-WEDGE | BEWIESEN | owner identities verified; R in [2rho/(1+rho)^2, 2rho], rho=Tr P^n-1=E chi^2 mixing of Doob slice chain; criterion rho_i<6.51e-5 equivalent (not weaker); rho=rho_0+(1+rho_0)sum_{e!=0}Z_e/Z_0 (quantitative OBL-FLUX-E); Maxwell R>=4.29e-2 rejected; SU(2) needs n0 sqrt(sigma)>~3.4 (EXTERN spectroscopy); mechanisms M1-M3 OFFEN | RECON-D43-TRUNC, OBL-HSTART, OBL-FLUX, OBL-UB |
| RECON-D48-BW | BEDINGT | BW commutator bound verified on BW family; abelian embedding A_z=+tE T2 same F with DF=0 (bound not in terms of F); Schwinger protection opposes y; zero-mode commutator QM (Simon/Luscher, EXTERN) discrete, gap ~kappa g^{2/3}/L insufficient where controlled; U(1) rejected by magnitude (compact zero modes); holonomy rotor (D48.5) group-blind classically, SU(2) flux = tunnelling; Maxwell y->7 (D48.6); gaps (i) lower bound (ii) uniform I_eff (iii) local-to-global OFFEN | RECON-D47-WEDGE, OBL-FLUX-M, OBL-HSTART |
| RECON-D49-ZEROMODE | BEDINGT | owner bound H0>=-1/4 Delta+2^{-1/2}sum/x_i/ verified; E0 in [3.5072,4.2522]; lambda2(K/inv)=4.3821 -> gap>=0.1298 (eps_11>=3.361167 by Temple, D50.1; BEDINGT only on fp quadrature); Golden-Thompson trace bound valid but useless for x; x<=3.26e-5 needs g^{2/3}*gap>=10.33 -> g>~830 (tau>~88 incl. ln3; tail certified) with rigorous gap; reduced model controlled only at small g; extension to full field Hamiltonian OFFEN | RECON-D48-BW, RECON-D47-WEDGE, OBL-HSTART, OBL-VALLEY, OBL-WINDOW |
| RECON-D50-ACCEL | BEDINGT | Temple: eps_11 in [3.361167,3.361259] (fp quadrature, stable 1e-12); host Broadwell AVX2/FMA, no AVX-512, no GPU; solvers mostly <1s, none limiting an obligation; obligations are uniformity statements, not compute-bound; asm/GPU not implemented (no hot path); external CUDA repos REFERENCE/PATTERN only | RECON-D49-ZEROMODE |
| OBL-HSEED | OFFEN | Polynomial-filter certificate at fixed beta on M0^4 torus (Haldane-preprint method, EXTERN); needs H-W cutoff comparison | OBL-HSTART |
| OBL-HSTART | OFFEN | sup over iterated (N,p) of Delta_M(ceil(L0/a)) <= delta_M at beta=C.beta N p; contains beta-C; the single remaining nonperturbative obligation of the RP route / D14/D16.5+D23/D24: implies FV gap, flux bound, twist ratios ~1 at L0(a) (OPEN) | RECON-SRC-OAI |
| OBL-JOINT-O1 | OFFEN | sup_{a,L}//psi_F// < inf; sufficient (J) and (J0); not consumed | RECON-D21 |
| OBL-TOKYM | EXTERN | tokens are renormalised curvature fields: rests on Sound.projects, Makes.calibrated (source hypotheses, xanadu) | RECON-D22-LABELS, RECON-SRC-OAI |
| RECON-BCH | BEWIESEN | correlation(some i) = useAt(ensemble i) = chamber-i Gram/semigroup | RECON-SRC-OAI |
| RECON-LEAN-AB | BEWIESEN | tail_le, log_le, delta_nonneg; standard axioms only | — |
| RECON-LEAN-CS | BEWIESEN | pow_sum_le, excess_ge_pressure, start_forces_flux; std axioms only | — |
| RECON-LEAN-INTERP | LEAN | Lean 4.35/Mathlib, axioms propext/choice/Quot.sound only: finite-spectrum cores of D14/D16 | — |
| RECON-LEAN-PC | BEWIESEN | collapse: continuous A with int A^2=(int A)^2 on compact full-support prob. space is constant; std axioms only | — |
| RECON-LEAN-TA | BEWIESEN | avg_of_pressure, each_defect_small; std axioms | — |
| RECON-LEAN-TP | LEAN | Lean: D20 composition (P M K M P psd), D17.1 vacuum domination, D21.2 counterexample | — |
| RECON-SRC-4YM | EXTERN | Finite-box bound (P)/(A)/Conj R.3 => gap (paper); comparison_insufficient, bounded_orbit, z2_no_closure, FreePressure read | — |
| RECON-SRC-AMOS | EXTERN | I_{nu+1}/I_nu <= x/(nu+1/2+sqrt(x^2+(nu+1/2)^2)); Segura 2011 Thm 1 | — |
| RECON-SRC-DFVS | ZITAT | Z_e = Fourier of temporal-twist Z_k; Z_e=<P P^dag> twist-averaged; MC: Z_k->1 below T_c | — |
| RECON-SRC-OAI | EXTERN | Lean source: Wilson scaling limit + Wightman QFT for one selected phase; no mass gap; kernel logs EXTERN | — |
| RECON-SRC-PNP-T6 | ZITAT | zero-free delta-neighbourhood of [0,1] -> polynomial map, K=e^{O(1/delta)} log m Taylor terms; Barvinok Lemma 2.2.3 EXTERN | — |
| RECON-SRC-SHEN | EXTERN | Replica switching + Haar elimination; mixed window beta<=2.87e-11 (Wilson units); Remark 4: fails when all beta large | — |
| RECON-SRC-SHEN-LAYER | ZITAT | dual spanning-tree exterior integration per paired layer, beta_layer-independent constants (3.2); surviving faces in box B(A); replica exchange; only beta_layer-dependent step: delta=e^{-4N^2 beta} in Thm 6.1 | RECON-SRC-SHEN |
| RECON-THMA-RED | BEDINGT | RP route: D20,D7,D16,D17,D22,D19,Satz166 give Theorem A for every compact simple G given H_start^it and EXTERN source correctness, Tok-YM | RECON-D19, RECON-D16, OBL-HSTART, OBL-TOKYM |
<!-- RECON-TABLE:END -->

## 13. Recovery-Konsolidierung D143–D271 (2026-12-17)

Diese Ergänzung konsolidiert den vorhandenen Ledger, insbesondere D143, D150, D248, D263–D265, D268 und D270. D271 ist in der Chat-Forschung vom 2026-12-16, 20:47 Uhr belegt; ein entsprechender lokaler Eintrag/Quelldatensatz liegt im Repository nicht vor. Die dort wiederhergestellte Matching-Definition und der berichtete Fehlerhaushalt werden daher als Chat-Provenienz ausgewiesen, nicht als lokal reproduzierter Beweis.

### 13.1 R3 matching claim (D271) — chat source recovered; proof OPEN

Die wiedergefundene Chat-Diskussion definiert den Referenzansatz

\[
 G_r(V)=e^{cr^4}W_r(V),\qquad
 \varepsilon_r=\frac{\int |F_r-G_r|}{\int G_r},
\]

mit demselben Volumenkoeffizienten \(c\) für \(L\) und \(2L\); gefordert ist \(\sup_N\max_{r\in\{L,2L\}}\varepsilon_{N,r}\leq1/12000\).

Im lokalen D150/D248-Quellmaterial fehlen weiterhin die konkreten Blockabbildungen/Kerne, die Funktion \(W_r\), die gemeinsame Referenzmaß-Normierung und die Identifikation der Parameter mit der physikalischen Trajektorie. D150 liefert eine Exponentialschwanz-Schranke für die Periodisierung freier Kerne, \(|k_n-k_{2n}|\leq2Me^{-3cn/4}\) bei \(|x|\leq n/4\), und korrigiert die Stabilitätsabschätzung zu \(U\leq\max\{4E/3,E+34F/75\}\). D248 liefert ein bedingtes absolutes UV-Zertifikat \(B_{UV}\) (D248/D251) unter den benannten Manuskript- und Enlargeability-Hypothesen; weder Aussage kontrolliert die relative \(L^1\)-Distanz der interagierenden, exakt geblockten Dichte zu \(W_r\) oder beweist eine Schranke entlang der physikalischen Kontinuumstrajektorie.

Die wiederhergestellte ursprüngliche Budgetaufteilung lautet exakt: D265 \(27/16384\), D248 \(1/320\), D271 \(16/12000+1/11999\). Ihre Summe ist \(456310483/73721856000=0.0061896228\), mit positivem Abstand \(4451117/73721856000=0.0000603772\) zu \(1/160\). Der Matching-Transferterm ist bereits in der D271-Zuteilung enthalten; der gröbere \(1/700\)-Vergleich ist keine zusätzliche Budgetkomponente und darf nicht erneut addiert werden. Diese rationale Buchhaltung wird in `formal/YM001/D271Budget.lean` zertifiziert. Sie beweist nicht, dass die D265-, D248- und D271-Schranken auf derselben physikalischen Wilsontrajektorie gelten; die uniforme Matching-Schranke blieb offen.

Der ältere D263/D264-R3-Test ist ein anderer, exakt identifizierter Test: mit \(D_4=8x_1+4x_2+2x_3+x_4\), \(D=-\log P\), \(P=\sum_iw_i^2\), fordert er \(D_4+B_{UV}<1/160\). D264 zeigt die exakte Identität \(D=-\log P\) und den Spektralsandwich \(\log(1+Z_{exc})\leq D\leq2\log(1+Z_{exc})\), nicht die behauptete Äquivalenz zu \(\varepsilon_r\). Der bestehende D263-Engpass bleibt die schwach/mittel gekoppelte Varianzuntergrenze

\[
\int_0^1(1-t)\operatorname{Var}_t(J)\,dt
\geq E_0[-J]-(1/160-B_{UV}),
\]

also genau die Kontrolle der Spektralmasse auf der Startskala. D263 folgert daraus bedingt auf Grover-Schrittannahmen \(D_{j+1}\leq75D_j^2\); diese Konditionalkette beweist die Startschranke nicht. Damit sind weder \(D_4+B_{UV}<1/160\) noch das stärkere/neue D271-Matching auf der physikalischen Trajektorie bewiesen.

### 13.2 M1′ exact RG and normalization — algebraic identity; trajectory control OPEN

Für exakte Pushforward-Blockabbildungen \(\mu_{j+1}=(B_j)_*\mu_j\) ist die verlangte Defekt-Teleskopie eine bedingte Algebra: Setze die absolute, nicht nur bis zu einem volumenabhängigen Faktor definierte Partitionfunktion als

\[
Z_j(L)=C_j(L)Z_{j+1}(L/M),\qquad
D_{4,j}(L):=16\log Z_j(L)-\log Z_j(2L).
\]

Dann folgt direkt

\[
D_{4,j}(L)=D_{4,j+1}(L/M)+\varepsilon_j(L),\quad
\varepsilon_j(L)=16\log C_j(L)-\log C_j(2L),
\]

und Iteration ergibt \(D_{4,0}(L)=D_{4,J}(L/M^J)+\sum_{j=0}^{J-1}\varepsilon_j(L/M^j)\) (bei der jeweiligen Stufengeometrie). Die Identität setzt voraus, dass beide Partitionfunktionen dieselbe absolute Maß- und Hamiltonnormalisierung verwenden; ein additiver Hamiltonshift verändert die einzelnen Logpartitionen und darf nicht stillschweigend entfernt werden.

D268 M1′ fordert zusätzlich für eine konkrete endliche RG-Folge (a) gaugeinvariante Polymerdarstellung mit Haar-Auslöschung pro einfach vorkommendem Link, (b) KP-Schranke, (c) Reflexionspositivität in jeder Richtung, (d) absoluten Defektfehler höchstens \(1/320-B_{UV}\), (e) Scheitern mindestens einer Eigenschaft für den schwach gekoppelten kompakten U(1)-Kontrollfall. Unter (a)–(c) gibt D265 bedingt \(2\sum m_k\Lambda_k^{eff}\leq1728L'^4 2^{-4L'}<1/320\) für \(L'\geq8\); zusammen mit (d) ergäbe sich \(D_{4,0}+B_{UV}<1/160\). Das Ledger belegt weder diese Eigenschaften der erzeugten Wirkung noch eine uniforme Schranke für \(\sum_j\varepsilon_j\) auf einer einzigen exakten UV–IR-Trajektorie. Die bekannte UV-Kontrolle D248 liegt bei \(\hat\beta_0\geq2^{224}\), während D265s Zertifikat nackte Wilson-Kopplung \(\beta\leq4.3\cdot10^{-4}\) voraussetzt. Exakte RG-Konstruktion, Normalisierungserhalt, RP und uniforme Restfehlerkontrolle schließen diese Lücke nicht automatisch.

### 13.3 D263/D264 contraction audit

Aus \(D=-\log\sum_iw_i^2\) folgt exakt \(\sum_iw_i^2=e^{-D}\). Daher \(P_{inv}\geq e^{-D}\) ist ein zusätzliches Statement, dessen Inhalt von der Definition von \(P_{inv}\) abhängt; keine entsprechende neue Definition oder Lemma ist im D263/D264-Ledger dokumentiert. Die skalare Abschätzung

\[
2(e^D-1)^2\leq3D^2\quad(0\leq D\leq1/160)
\]

ist eine elementare numerische Ungleichung. Für sich genommen impliziert sie jedoch nicht die D263 gewichtete Rekursion: jene verwendet pro Richtung \(x'_k\leq f(s_k)\), \(f(s)=-\log(1-(e^s-1)^2/2)\), mit den konkreten gewichteten Zwischenvariablen \(s_k\) und daraus \(D'\leq75D^2\). Eine Schranke für ein aggregiertes \(D_{neu}\) liefert ohne Brücke zu jedem \(x'_k,s_k\) keine zulässige Ersetzung des 75-Koeffizienten. D263-LEAN-CHAIN bleibt zudem bedingt auf die Grover-Quadrierungsungleichung je Richtung (zitierte externe Eingabe), nicht auf eine durch den neuen aggregierten Satz ersetzte Hypothese. Der Koeffizient wird daher nicht geändert.

### 13.4 Recovered side results and continuum dependencies

- **D143:** Die Windungsfehler-Schranke (und daraus die ledgerseitige O2-Aussage) ist bedingt auf die zitierten Manuskriptlemmata; sie ist keine O1- oder R3-Trajektorienschranke. Die D143-O1-Endpunktkopplung benötigt die dort formulierte Cross-Volume-Locality, die nicht bewiesen ist. Dies ist terminologisch von O1 (Tracekontrolle) aus §§5–7 zu unterscheiden.
- **D248:** \(B_{UV}\) ist eine bedingte UV-Buchhaltungsschranke unter (P), \(r_{enl}\), (S), (C′), D216 und Manuskriptinputs. Sie kontrolliert weder das nichtperturbative Spektralgewicht bei \(\hat\beta_0\) noch den RG-Übergang zu D265.
- **D265:** Das endliche Gitter-Residualzertifikat und Lean-Kette sind unter KP/RP/Trace-Klassen-Eingaben gültig und liefern die beschriebene Starkkopplungsschranke; sie gelten nicht automatisch für das D248-UV-Maß oder eine erzeugte effektive Wirkung.
- **D270:** Die Mission sah laut D270-R die übermittelten Claims ohne Objective; ihre „unknown“/gap-Meldungen sind kein mathematischer Refuter und kein Beweis.
- **O1 (Kontinuums-Tracekontrolle):** Der benötigte uniforme thermische Spurrest bzw. die alternativ hinreichenden iterierten Zeitmomentbedingungen sind im Manuskript nicht hergeleitet. D17/D19 liefern nur bedingte Aussagen unter Start-/Token-/Phasenhypothesen.
- **E1′:** Die externe JointExistence-Konstruktion ist kein Massengap-Nachweis. Closure der Tokenfamilie unter Zeitreflexion/Konjugation, OS-Positivität jeder Phase und die erforderliche Phasenstruktur sind nicht durch deren vorhandene Theoremtypen zertifiziert.
- **AVG_G:** Das Manuskript (§7; T202 Satz 222) führt inzwischen die Maß-Nullmengenbedingung für die metrische Projektion unter den genannten privaten Kanten-/Tangentialspannungsbedingungen als bewiesen. Offen bleiben für allgemeine \(G\) die dynamischen \((IR_Q),(UV_Q),(\rho_{fib})\)-Schranken; daher deckt dieser Fortschritt Theorem B weiterhin nur für SU(2) ab.
- **B-COMPAT/T1-α:** Kein Beleg, dass die RG/Residualmaße dieselben Kopplungsfamilie, Volumenfolge, Observable-Normierung, Hierarchie und ausgewählte Phase der externen Witnesses haben. Insbesondere fehlt ein cutoff- und volumenuniformes physikalisches \(m_*>0\) mit \(\widehat T_{a,L}\leq P_{a,L}+e^{-am_*}(I-P_{a,L})\), samt Transfer in genau diese Kontinuumshierarchie.

**Abhängigkeitsbilanz.** Die vorhandene Folge ist: D248 liefert bedingte UV-Buchhaltung; D268 verlangt die nicht konstruierte normalisierungstreue exakte RG-Folge samt uniformer \(\sum\varepsilon_j\)-Schranke; D265 liefert erst nach erfolgreichem Erreichen seiner Starkkopplungshypothesen ein bedingtes endliches Gitterzertifikat; D263/D264 übersetzen den Startdefekt in Spektralgewicht und kontrahieren ihn nur bedingt. D271s Chat-Definition ist wiederhergestellt, aber die behauptete \(1/12000\)-Matching-Schranke ist lokal nicht belegt und analytisch offen. Danach bleiben B-COMPAT/T1-α und die Kontinuumsbedingungen O1/E1′; für allgemeine Gruppen zusätzlich die dynamischen AVG_G-Schritte. Es liegt kein Beweis der unbedingten Theorem-A-Aussage und kein Lean-kernel-verifizierter Hauptsatz vor.

### 13.5 Consequences of the specified matching criterion — proved implications; premise OPEN

Die folgenden Folgerungen sind mathematisch gültig, sofern die im Auftrag verlangte gemeinsame Referenzmaß-Normierung und die Matching-Schranke tatsächlich gelten. Sie beweisen diese Schranke nicht.

**Absolute partition functions.** Bei \(Z_r=\int F_r\), \(Z_r^{ref}=\int G_r>0\) folgt aus der Definition von \(\varepsilon_r\) und der Dreiecksungleichung

\[
|Z_r-Z_r^{ref}|=\left|\int(F_r-G_r)\right|
\leq\int|F_r-G_r|=\varepsilon_r Z_r^{ref}.
\]

Damit gelten \((1-\varepsilon_r)Z_r^{ref}\leq Z_r\leq(1+\varepsilon_r)Z_r^{ref}\); für \(0\leq\varepsilon_r<1\) Monotonie von \(\log\) ergibt die angegebene logarithmische Schranke.

**Gemeinsame Volumennormierung.** Für \(G_r=e^{cr^4}W_r\) mit demselben \(c\) bei \(L\) und \(2L\),

\[
16\log Z_L^{ref}-\log Z_{2L}^{ref}
=16(cL^4+\log\!\int W_L)-((2L)^4c+\log\!\int W_{2L}),
\]

also hebt sich der \(c\)-Anteil exakt auf. Werden unterschiedliche \(c_L,c_{2L}\) benutzt, bleibt stattdessen \(16(c_L-c_{2L})L^4\); die behauptete Auslöschung wäre dann falsch.

Schreibe \(\delta_r=\log Z_r-\log Z_r^{ref}\). Die obige Schranke liefert \(\delta_L\leq\log(1+\varepsilon_L)\) und \(\delta_{2L}\geq\log(1-\varepsilon_{2L})\), daher

\[
D_4^{UV}(L)\leq D_4^{IR}(L)+16\log(1+\varepsilon_L)-\log(1-\varepsilon_{2L}).
\]

Für \(\varepsilon_L,\varepsilon_{2L}\leq1/12000\) gilt durch Monotonie der beiden Funktionen und die elementaren Logschranken

\[
16\log(1+\varepsilon_L)-\log(1-\varepsilon_{2L})
\leq\frac{16}{12000}+\frac1{11999}
=\frac1{750}+\frac1{11999}<\frac1{700}.
\]

Der letzte Vergleich ist exakt: \(1/700-1/750=1/10500>1/11999\). Daher ist der Logarithmus-Transferterm höchstens \(16/12000+1/11999<1/700\). In der wiederhergestellten Budgetzuordnung ist genau der schärfere Ausdruck \(16/12000+1/11999\) bereits als D271-Komponente angesetzt; \(1/700\) ist nur dessen gröbere obere Schranke, kein weiterer Summand. Die Identifikation von \(D_4^{IR}\) mit D265s Defekt sowie die Gültigkeit aller Komponenten auf derselben tatsächlichen Wilsontrajektorie sind weiterhin nachzuweisen. D265s Starkkopplungszertifikat und D248s bedingtes UV-Zertifikat liefern diese Identifikation nicht automatisch.

**L¹-Kontraktion und Fehlerfortpflanzung.** Sei \(K\) ein positiver linearer Operator auf Dichten, der Masse erhält: \(\int Kf=\int f\) für \(f\geq0\). Dann \(|Kf-Kg|=|K(f-g)|\leq K|f-g|\), also \(\|Kf-Kg\|_1\leq\|f-g\|_1\). Mit \(F_{j+1}=K_jF_j\) und der wiederhergestellten Vorzeichenkonvention \(r_j:=\widehat F_{j+1}-K_j\widehat F_j\) gilt \(F_{j+1}-\widehat F_{j+1}=K_j(F_j-\widehat F_j)-r_j\), also

\[
\|F_{j+1}-\widehat F_{j+1}\|_1
\leq\|F_j-\widehat F_j\|_1+\|r_j\|_1,
\quad
\|F_J-\widehat F_J\|_1
\leq\|F_0-\widehat F_0\|_1+\sum_{j<J}\|r_j\|_1.
\]

Dies ist eine bedingte Operatoraussage. Der Chat vom 16. Dezember, 20:49 Uhr, legt als Fehlerverteilung \(\|F_0-\widehat F_0\|_1/Z_{ref}\leq1/24000\) und \(\|r_j\|_1/Z_{ref}\leq2^{-(j+1)}/24000\) fest. Weil \(\sum_{j=0}^{J-1}2^{-(j+1)}=1-2^{-J}\), folgt dann \(\|F_J-\widehat F_J\|_1/Z_{ref}\leq(2-2^{-J})/24000<1/12000\) für jedes endliche \(J\), und damit höchstens \(1/12000\) im Supremum über \(J\). Dies ist kein Nachweis der beiden analytischen Eingaben auf der physikalischen Wilsontrajektorie.

Der wiedergefundene Polymeranschluss müsste für jedes tatsächliche Residuum beweisen

\[
\frac{\|r_j\|_1}{Z_{ref}}
\leq\sum_{P\in\mathcal P_j}C_*B_P\sqrt{s_P}\,e^{-3cn_P/4},
\qquad
\sum_{P\in\mathcal P_j}C_*B_P\sqrt{s_P}\,e^{-3cn_P/4}
\leq\frac{2^{-(j+1)}}{24000}.
\]

Die wiedergefundenen Chatpassagen vom 13. Dezember geben zusätzlich die Hellinger–Fisher-Formel und einen Ausdruck für \(C_*\) an; vollständige Parameterdefinitionen und Herleitung sind im lokalen Repository jedoch nicht hinterlegt. Die Formel allein beweist weder H-loc/R1-a noch die Summierbarkeit oder die Übertragung von Aktivitätsdefekten auf L¹-Blockresiduen (siehe §13.6). D150 (freie Kernperiodisierung) und D248 (bedingte UV-Buchhaltung) liefern diese Übertragung nicht.

**Präziser verbleibender R3/D271-Satz.** Für dieselben physikalischen Wilsontrajektorien und ein und dasselbe positive Referenzmaß muss noch bewiesen werden

\[
\sup_N\max_{r\in\{L,2L\}}
\frac{\|F_{N,r}-e^{c r^4}W_{N,r}\|_1}
{e^{c r^4}\|W_{N,r}\|_1}\leq\frac1{12000},
\]

mit konkreten Definitionen von \(F_{N,r},W_{N,r}\), exakten mass-preserving Wilson-Blockkernen und gemeinsamer absoluter Normierung. Das lokale Ledger enthält weder diese vollständige Trajektorienrealisierung noch die Start- und Residualschranken, die nach L¹-Kontraktion hinreichend wären. Die Chat-Rekonstruktion bestätigt ausdrücklich, dass der analytische Nachweis der Matching-Schranke fehlt. Folglich bleiben D271, der D263-Eintritt \(D_4^{(0)}+B_{UV}<1/160\), M1′ und danach B-COMPAT/T1-α offen. Die oben bewiesenen allgemeinen Ungleichungen können in Lean formalisiert werden, beweisen aber die offene Prämisse nicht; dafür wurde kein separates Lean-artefakt erzeugt und kein Build wiederholt.

### 13.6 D258/D271 recovery: Hellinger–Fisher and polymer majorant (2026-12-17)

**Recovered chat statements (not independently reproduced from a primary transcript).** Passages from the research conversation on 2026-12-13 at 03:16:18 and 03:20:07 UTC state the Hellinger–Fisher estimate

\[
|\Delta z_P|\leq B_P\sqrt{\frac{\|\Delta m\|^2}{\lambda}
+\frac{\|\Delta\Gamma\|_F^2}{2\lambda^2}}.
\]

Assuming \(\|\Delta\Gamma_P\|_{op}\leq C_\Gamma e^{-3cn/4}\), \(d_P\leq Ks_P\), and \(\Delta m=0\), the finite-dimensional inequality \(\|A\|_F\leq\sqrt{d_P}\|A\|_{op}\) gives

\[
|\Delta z_P|\leq\frac{B_PC_\Gamma\sqrt{Ks_P}}{\sqrt2\lambda}e^{-3cn/4}.
\]

The extended local estimate was reported as

\[
|\Delta z_P|\leq C_*B_P\sqrt{s_P}e^{-3cn/4},\qquad
C_*=2M\sqrt{K\left[\frac{W(LM_f+\nu^{-1})^2}{\lambda}
+\frac{L^2}{2\lambda^2}\right]},\qquad
L=\frac{2WrH}{\nu^2}.
\]

The complete definitions and admissible ranges for \(M,K,W,M_f,\nu,\lambda,r,H,c,n\), the dimension \(d_P\), the hypotheses of the Hellinger–Fisher estimate, and the derivation identifying this explicit \(C_*\) with the preceding \(C_\Gamma\)-bound are not included in the recovered excerpts. Those details are **unverified**.

**Recovered weighted summability condition.**

\[
S_\tau:=\sup_x\sum_{P\ni x}e^{\tau s_P}B_P\sqrt{s_P}<\infty.
\]

For \(\tau\geq0\), \(s_P\geq0\), and a common lower bound \(n_P\geq n\) for all polymers in the sum, the pointwise estimate formally implies

\[
\sup_x\sum_{P\ni x}|\Delta z_P|\leq C_*S_\tau e^{-3cn/4}.
\]

This implication is conditional: finiteness and uniformity of \(S_\tau\) along the Wilson trajectory, and a scale \(n\) giving the required decay, have not been established.

**Missing D271 link.** The recovered formulas bound individual activity differences and a local weighted sum. The target still requires deriving, for the actual Wilson block kernel \(\mathcal K_j\), reference density, and absolute normalization,

\[
\frac{\|\widehat F_{j+1}-\mathcal K_j\widehat F_j\|_1}{Z_{ref}}
\leq\sum_{P\in\mathcal P_j}|\Delta z_P|
\leq\frac{2^{-(j+1)}}{24000}
\]

uniformly in both volumes and every ultraviolet index. Missing ingredients include the exact block kernels and densities, the activity-to-density L¹ estimate including volume factors, the complete polymer family and summation domain, and a uniform weighted bound with the required geometric rate. The initial bound \(\|F_0-\widehat F_0\|_1/Z_{ref}\leq1/24000\) is also unproved. Status: local polymer estimate **CHAT-RECOVERED**; its hypotheses and uniformity **OPEN**; residual transfer **OPEN**; D271 matching and R3 entry **OPEN**.

**Refuter: local rooted control does not by itself imply global relative L¹ matching.** This is a logical counterexample to that inference, not a counterexample to the Wilson trajectory. Let \(\Omega=\{-1,1\}^{\mathbb N}\) with product fair-coin probability \(\nu\), fix \(0<\delta<1\), set \(G_M=1\), and
\[
F_M(x)=\prod_{i=1}^M(1+\delta x_i).
\]
Then \(F_M>0\), \(\int F_M\,d\nu=1\), and the perturbation consists of singleton local factors of size \(\delta\), uniformly in \(M\). Yet the strong law gives
\[
M^{-1}\log F_M\longrightarrow\tfrac12\log(1-\delta^2)<0
\quad\nu\text{-a.s.},
\]
so \(F_M\to0\) almost surely. Since \(|F_M-1|=F_M+1-2\min(F_M,1)\) and \(0\leq\min(F_M,1)\leq1\), dominated convergence yields
\[
\int|F_M-G_M|\,d\nu=2\left(1-\int\min(F_M,1)\,d\nu\right)\longrightarrow2.
\]
Thus a uniform per-site/rooted activity bound—even with exact mass preservation and positive densities—cannot alone give a volume-uniform global density bound. For polymers each counted through at least one site, the direct rooted-sum estimate gives at best a volume factor \(|\Lambda_j| C_*S_\tau e^{-3cn_j/4}\); canceling or controlling that factor requires an additional global cluster/norm estimate. The recovered material contains no such estimate identifying this global quantity with \(\|r_j\|_1/Z_{ref}\). The counterexample does not rule out a Wilson-specific proof; it identifies why the local estimate is insufficient without that missing bridge.

### 13.7 D178 scope and closure result

Das Ledger definiert für die reine periodische Wilson-Wirkung mit sechs Plaquetten je Platz

\[
u_L(\beta)=\frac{1}{6}\,\mathbb E_L\!\left[r\frac{I_2(\beta r)}{I_1(\beta r)}\right],\qquad
\partial_\beta D_4(\beta)=96L^4\bigl(u_L(\beta)-u_{2L}(\beta)\bigr),
\]

und wegen \(Z(0)=1\) die Integration von \(0\) bis \(\beta\). Diese Identität gilt für das gemeinsame nackte \(\beta\) in der ursprünglichen feinen Wilson-Wirkung. Sie gilt laut D178 nicht unmittelbar für die Stufe-0-Wirkung mit \(\beta\)-abhängigen effektiven Aktivitäten; D180 korrigiert außerdem die skalare RG-Zerlegung zum Term \(16\log J_L-\log J_{2L}\). D178 kontrolliert somit einen volumenabhängigen Logpartitionfunktionsdefekt, nicht die Dichtefluktuation \(\int(F/G-1)^2d\nu\).

Der in diesem Auftrag benötigte, aus dem tatsächlichen blockierten Wilsonmaß herzuleitende Satz bleibt genau

\[
\sup_N\max_{r\in\{L,2L\}}
\left[\frac{\int F_{N,r}^2/G_r}{\int G_r}
-2\frac{\int F_{N,r}}{\int G_r}+1\right]
\leq \frac{1}{144000000}.
\]

Im vorhandenen Forschungskorpus ist weder eine Majorante des Dichteverhältnisses \(h_{N,r}=F_{N,r}/G_r\) noch eine uniforme Schranke für \(K_{N,r}(2)-2K_{N,r}(1)\) entlang der physikalischen Trajektorie gegeben. Ohne die exakten Blockkerne und die betreffende nichtperturbative Fluktuationskontrolle kann dieser Satz nicht bewiesen oder mit einer Lean-Theorie des tatsächlichen Wilsonmaßes formalisiert werden. Die abstrakten Ableitungsidentitäten für \(K\) wären unter zusätzlichen Positivitäts- und Integrabilitätsbedingungen formal, schließen diese Lücke aber nicht.

Die wiederhergestellten Komponenten ergeben exakt

\[
\frac{27}{16384}+\frac1{320}+\frac{16}{12000}+\frac1{11999}=\frac{456310483}{73721856000}<\frac1{160},
\]

mit Marge \(4451117/73721856000\). Der D271-Transferterm \(16/12000+1/11999\) ist bereits einmal enthalten; \(1/700\) ist nur eine gröbere Schranke und wird nicht zusätzlich addiert. Die vier rationalen Aussagen sind zertifiziert in `formal/YM001/D271Budget.lean`. Dies ist keine Zertifizierung der analytischen Anwendbarkeit der drei Komponenten auf dieselbe physikalische Wilsontrajektorie.

**Abschlussstatus:** Die Budgetarithmetik ist in Lean zertifiziert; D271 als analytisches Matchingresultat bleibt **OFFEN**. Die vier rationalen Theoreme verwenden nur Lean-Standardaxiome. Die konkrete analytische Blockade ist die obige uniforme zweite Momentenschranke (hinreichend für \(1/12000\)-Matching); D178 liefert dafür keine Kontrolle. Die überlieferten D271-Definitionen nennen zudem die exakten Wilson-Blockabbildungen, Integrationsräume und Referenzdichten nicht vollständig.

### 13.8 Astra/D237 gruppierte Kontraktion — UV-lokale Kontrolle, keine D271-Globalkontrolle

Die lokale Astra-Quelle (Abschn. 9, 10 und 18; im Ledger D240/D242) liefert für einen gruppierten Operator mit Kontraktion \(\theta^{m_0}\), Trägerkosten \(S(m_0,B)\), höchstens \(N(m_0,B)\) Endblöcken und Ableitungsfaktor \(C_q(m_0)\) die hinreichende Bedingung

\[
m_0|\log\theta|>vS(m_0,B)+\log N(m_0,B)+\log C_q(m_0),
\]

äquivalent zu \(NC_qe^{vS}\theta^{m_0}<1\). Für einen perturbativen Rest verlangt Astra zusätzlich eine quantitative Schranke \(NC_qe^{vS}\theta^{m_0}\le Ct\). Diese gruppierte Entwicklung rekonstruiert unter ihren Hypothesen gewichtete Operator-/Determinantenentwicklungen. Sie ist kein unbedingter Satz über die konkrete Wilson-Blocktrajektorie: Kontraktion, vollständige Abhängigkeitsträger, Gewichte und Ableitungsmajoranten müssen dort einzeln erfüllt sein.

D237 lokalisiert unter den externen Lemma-11.13-Schranken Kovarianzrest \(R\), den quadratischen Gaußrest und den Anteil \(\tfrac12\operatorname{Tr}\log(I+R)\); für den Hauptterm \(-\tfrac12\log\det A_Y\) bleibt laut Ledger die exakte lokale Zerlegung in allgemeinen Sektoren offen. Selbst eine solche lokale Aktivitätskontrolle wäre noch nicht die D271-Aussage: Astra §1 warnt ausdrücklich, dass die unrestricted exponentielle Dichte aus getrennten Clustern volumenabhängig akkumuliert. Es fehlt weiterhin der konkrete, normierungserhaltende Cluster-/Dichtebeweis, der die Aktivitätsdifferenzen der tatsächlichen Blöcke in \(\|r_j\|_1/Z_{ref}\) überführt und die Volumenbeiträge kontrolliert.

Die Chatwerte \(K_{BF}(4)=4.836\), \(K_{BF}(8)=2.890\), \(K_{BF}(16)\ge2.468\) sind Gauß-/Maxwell-Kontrollwerte (Ledger T208), keine Schranke für die wechselwirkende Wilson-Verteilung. D237, Astra-Gruppierung, D248–D251 und D263–D265 schließen daher weder uniforme D271-Residuen noch R3/M1′/B-COMPAT/T1-α. Die R3-IR-Crossover-Schranke und die übrigen Theorem-A-Abhängigkeiten bleiben offen.

### 13.9 Ältere R3-Route: Entropieidentitäten, direkte Defektformel und D143-Tail

**Relative Entropie (D168, lokal im Ledger).** Für die dort definierten Wilson-Maße \(P,Q\) auf derselben Linkmenge und den Kreuzplaketten-Observable \(\Phi\) gilt exakt

\[
D_4=D_{KL}(P\Vert Q)+\mathbb E_P[\Phi]
=\mathbb E_Q[\Phi]-D_{KL}(Q\Vert P).
\]

Im SU(2)-Ledger ist dies zugleich

\[
D_4=\beta N_Lw_L-D_{KL}(Q\Vert P)
=D_{KL}(P\Vert Q)-\beta N_Lw_{2L}.
\]

Diese Gleichungen sind exakte endliche-Volumen-Identitäten (D168); sie liefern allein keine obere Schranke \(D_4<\log(450/449)\). Eine solche Folgerung verlangt eine unabhängige quantitative Abschätzung eines KL-Terms beziehungsweise der äquivalenten Grenzflächen-Freienergie. D168 vermerkt zudem \(D_{KL}(P\Vert Q)+D_{KL}(Q\Vert P)=\beta N_L(w_L+w_{2L})\), sodass eine Klein-Störungs- oder Pinsker-Begründung zwischen \(P,Q\) nicht zur schwach gekoppelten Großvolumenlage passt. Der Entropieansatz kann einen separaten \(L^1\)-D271-Beweis umgehen, aber nur, wenn diese eigenständige Defektabschätzung bewiesen wird.

**Direkter R3-Ausdruck (chat-recovered, Definitionen unvollständig).** Wiedergefunden wurde als Ziel

\[
\limsup_{a\downarrow0}\left[16\log I_0^{(p)}(a)-\log I_0^{(q)}(a)+\sum_m\Delta_m(a)\right]
<\log\frac{450}{449},
\]

mit dem berichteten verbleibenden IR-Ausdruck

\[
16L_p^4(v_{sc}^{(p)}-v_{sc}^{(q)})+16\log J_{L_p}-\log J_{2L_p}
<\log\frac{450}{449}-B_{UV}.
\]

Die lokale R1/R3-Buchhaltung D149 bestätigt die allgemeine Struktur „UV-Skalardefekte plus Stufe-0-Integraldefekt“ und weist den Inhalt von R3 dem Stufe-0-Verhältnis zu. Die konkreten Definitionen/Normierungen von \(I_0^{(p,q)}\), \(J\), \(v_{sc}\), die genaue Identifikation von \(B_{UV}\) und der Beweis der obigen strikten limsup-Abschätzung sind in den geprüften lokalen Quellen nicht vollständig vorhanden. Deshalb wird diese Formel als wiedergefundene Zielgleichung, nicht als zusätzlicher Beweis oder geschlossene Alternative zu D271 eingestuft.

**D143-Wrapping-Tail.** Lokal belegt ist bedingt auf die zitierten Manuskriptlemmata die cutoff-uniforme Reihe

\[
\text{D143-Wickel-Fehlerreihe}\leq \frac{e^{\sigma+3}}{64}\,
\frac{e^{-K L_p}}{1-e^{-K L_p(\sqrt3-1)}}.
\]

Sie kontrolliert die dort isolierte Wickel-Fehlklasse; direkte wickelnde Beiträge verschwinden gemäß der Textstelle \(q_f=0\). D143 lässt die gleichmäßige untere Schranke des Exponenten zusätzlich ungeprüft und lokalisiert O1-Endpunktkopplung als bedingt auf Cross-Volume-Locality. Wie der Nutzerhinweis festhält, ist diese Tail-Schranke keine Kontrolle der vollständigen Abweichung zweier RG-Trajektorien oder des Stufe-0-IR-Terms. Sie kann daher den offenen R3-Nachweis nicht allein schließen.

**Status:** D168-Identitäten und D143-Tail sind lokal dokumentierte, aber bezüglich des R3-Zielwerts nicht hinreichende Resultate. Die direkte \(I_0,J\)-Ungleichung ist chat-recovered, mit fehlenden Definitionen und offenem analytischem Nachweis. R3 bleibt offen; Theorem A bleibt unbewiesen.

### 13.10 Schur-/KS-Route gegenüber direkter Wilson-Route (T060/T063/T065, D265)

Diese Routen haben verschiedene Operatoren und dürfen nicht zu einer vermeintlichen gemeinsamen Transferlücke vermischt werden.

**T060 — Kogut–Susskind-Hamiltonoperator.** Für SU(2) auf einem endlichen räumlichen Gitter wird die Hochdarstellungsprojektion eines Links durch die elektrische Casimirenergie kontrolliert. In der dortigen Konvention gilt für den Sektor \(j_e\ge s\)

\[
Q_s(H_{KS}-E_0-z)Q_s\succeq
\left(\frac{g^2}{2a}s(s+1)-J_S-z\right)Q_s.
\]

Dies macht die Feshbach-Elimination zulässig, sofern die rechte Seite positiv ist, und liefert die dokumentierte Ein-Link-Tail-Abschätzung. Der Satz ist eine lokale Hochdarstellungskontrolle bei festem \(a\); die simultane Trunkierungsfehlerkontrolle wächst mit der Linkzahl und das Retentionsfenster mit \(g\to0\). Er beweist keine uniforme Koerzivität des gesamten eliminierten Raums entlang des Kontinuumslimes. Quelle: `theory/YM-T060-representation-space-elimination-threshold-casimir-diagonal-tail-bound-2026-12-03.md`, Commit `e0b84fb92113d756a8ecaa508a4e1b990fadd932`.

**T063 — Schur-Kriterium im KS/Feshbach-Rahmen.** Für die orthogonale Blockzerlegung
\(K=\begin{pmatrix}A&B^*\\B&D\end{pmatrix}\), mit \(D\succeq dI\), definiere
\(S_K=A-B^*D^{-1}B\) und \(N=I+B^*D^{-2}B\). Unter den Definitionsbereichs- und Formannahmen des Quellbeweises folgt aus \(S_K\succeq\mu N\), \(\mu,d>0\), die untere Schranke

\[
\inf\operatorname{spec}(K)\geq\frac{\mu d}{\mu+d}.
\]

Umgekehrt impliziert eine Lücke \(K\succeq mI\) die Bedingung \(S_K\succeq mN\). Das Schur-Kriterium ist daher eine exakte, normkontrollierte Gap-Charakterisierung bis auf Faktoren; es erzeugt die benötigte uniforme \(\mu\)-Schranke nicht selbst. In der YM-Anwendung bleibt insbesondere ein volumen- und cutoff-uniformes \(d\) für den vollständigen eliminierten Raum offen; der lokale T060-Hochdarstellungsboden ist dafür kein Ersatz. Quelle: `theory/YM-T063-norm-controlled-relaxed-interface-bound-schur-two-sided-criterion-2026-12-03.md`, Commit `fb3aa446a0d64b552aba9eb9dc6e5b0b937ee173`.

**T065 — effektive Kopplung und Kalibrierung.** Die Identität
\(J^{eff}_{XY}=\mathbb E[J_{XY}\mid x,y]-\operatorname{Cov}(\nabla_XF,\nabla_YF\mid x,y)\)
folgt für die endliche glatte Dichte aus Eliminierung durch Integration. Die Gaußsche Schur-Formel und die Riccati-Identität sind ebenfalls exakte Hilfsidentitäten. Die angegebene Maxwell-Slab-Korrelation widerlegt die summierbare Korrelationsroute für die dortige freie, nichtkompakte Maxwell-Geometrie. Keiner dieser Sätze liefert eine uniforme nichtabelsche Wilson-Koerzivität; die Anwendung des Block-Hessian-Kriteriums an Wilson-Maßen bleibt bedingt. Quelle: `theory/YM-T065-log-vacuum-density-effective-coupling-maxwell-slab-correlation-riccati-block-hessian-2026-12-03.md`, Commit `c3db126` (mit Korrekturen `e15a206`).

**D265 — direkte Wilson-Transferoperatorroute.** D265 formuliert sein endliches Gitter-Residual-/Spektralzertifikat unmittelbar für den Wilson-Transferoperator \(A=P_GT^L\) und dessen Spur; ein zusätzlicher Vergleich \(H_{KS}\to H_W\) gehört nicht zu dieser Route. Die Identität \(H_W=-a^{-1}\log(T_W/\lambda_0)\) ist eine Spektraldefinition und stellt keinen solchen Vergleich zu \(H_{KS}\) her. D265 gilt unter seinen KP-, Reflexionspositivitäts- und Spurklassenvoraussetzungen im Starkkopplungsbereich. Offen ist die quantitative Anwendbarkeit dieser Voraussetzungen beziehungsweise des Residualzertifikats auf die tatsächliche schwach gekoppelte physikalische Kontinuumstrajektorie samt absoluter Defektbuchhaltung. Der bekannte UV-Bereich von D248 und der nackte Starkkopplungsbereich von D265 sind nicht durch eine belegte, normierungserhaltende RG-Abschätzung verbunden; eine erzeugte effektive Wirkung darf nicht ohne Prüfung mit der reinen Wilson-Wirkung identifiziert werden. Quellen: `formal/YM001/ResidualCert.lean`, `protocol/RESEARCH-LOG.md` D265/D268-Einträge.

**Präzise Disposition.** Es ist keine zusätzliche KS-zu-Wilson-Transferoperator-Ungleichung als Voraussetzung der direkten D265-Route zu verlangen. Für die KS/Schur-Route wären dagegen uniforme \(d,\mu\)-Kontrollen nötig; wegen der Gap-Äquivalenz von \(\mu\) ist dies keine unabhängige Schließung. Für die direkte Wilson-Route bleibt R3 beziehungsweise die physikalische RG-Verbindung zu D265 offen. M1′, B-COMPAT, T1-α und die übrigen in §§7, 13.4 benannten Voraussetzungen sind damit ebenfalls nicht erledigt. Theorem A bleibt **NOT ESTABLISHED**.
