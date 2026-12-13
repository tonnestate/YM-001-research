# YM-T109 — Variational route: IMS localization obstructions, the force–curvature Dirichlet bound, and the G₂ link

Date: 2026-12-04. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, EXTERN.
Input:
- owner order: Q(H−E₀)Q ⪰ c★Q via small-/large-field localization Σχ_j² = I, a localization error ε, local bounds above ε,
  and then QTQ ⪯ e^{−τc★}Q;
- owner addendum (force–curvature bound, spectral overlap η).
T079–T108 are not reopened.
Lean: `formal/YM001/LocalizationObstruction.lean` (omega_average, one_dim_transition, jensen_strict, no_uniform_gamma,
force_curvature, overlap_gamma). It compiles with standard axioms only.

Setting: Kogut–Susskind H = κΣ_e(−Δ_e) + V(U) (T014), with κ = g²/(2a) in T014 normalization. χ_j are smooth
multiplication operators with Σχ_j² = 1.

## 1. IMS identity and the size of the localization error (BEWIESEN)

- IMS identity: Σ_jχ_j(H−E₀)χ_j = (H−E₀) + W, where W = κΣ_eΣ_j|∇_eχ_j|².
- The owner's error bound holds for all ψ iff ε ≥ ess sup W.

**Prop 1.1.**
- Take a product localization over M regions with disjoint link sets. In region r it separates a small-field set S_r from a
  large-field set G_r at field-space distance d_r.
- Then W = Σ_r W_r, and the suprema add. Along a geodesic from S_r to G_r, (cos θ, sin θ) turns by π/2 over length d_r
  (Lean `one_dim_transition`). Hence

      ε ≥ ess sup W ≥ κ Σ_r π²/(4d_r²).

- For a lattice-local (per plaquette or per block) small-/large-field split, M ∝ volume. So ε is **extensive** and not
  volume-uniform.
- A single global two-piece split ("all small" versus "some large") has O(1) error. But the Euclidean probability of "all
  small" is ≤ (1−η(β))^{M′} (conditional independence on a sparse link set, as in T106). So Ω, and with it every low-energy
  state, lies in the "some large" piece.

## 2. Local bounds cannot exceed the localization error (BEWIESEN)

**Prop 2.1.**
- Suppose state-independent local bounds χ_j(H−E₀)χ_j ⪰ b_jχ_j² hold on all of ℋ with Σ_jb_jχ_j² ≥ c + ε, where
  ε ≥ ess sup W.
- Then c ≤ 0.
- Proof: by IMS, ⟨Ω,WΩ⟩ = Σ_j⟨χ_jΩ,(H−E₀)χ_jΩ⟩ ≥ c + ε ≥ c + ⟨Ω,WΩ⟩ (Lean `omega_average`).

**Consequences.**
- Local bounds that beat ε must use ψ ∈ Ran Q. But χ_j(Ran Q) is only a codimension-(r+1) subspace of χ_jℋ, and a lower
  bound there is spectral (min–max) information about the localized operator, not a local estimate.
- So the owner's scheme ("local energy bounds exceeding the localization error") cannot be carried out with local inputs.

## 3. Q(H−E₀)Q ⪰ cQ does not give QTQ ⪯ e^{−τc}Q (BEWIESEN)

**Prop 3.1.**
- Take Ω, φ₁, φ₂ with energies 0 < E₁ < E₂, V = (φ₁+φ₂)/√2, and Ran Q = span{(φ₁−φ₂)/√2}.
- Then Q(H−E₀)Q = ((E₁+E₂)/2)Q, but QTQ = ((e^{−τE₁} + e^{−τE₂})/2)Q > e^{−τ(E₁+E₂)/2}Q (Jensen, Lean
  `jensen_strict`).
- More strongly, no γ < 1 follows at all. A spectral measure with mass 1−η near 0 and mass η at c/η has mean c but
  ⟨T⟩ ≥ 1−η (Lean `no_uniform_gamma`).

**What does follow.**
- Min–max gives λ_{r+1}(T|Ω⊥) ≤ e^{−τc}.
- With that hypothesis in place of QTQ ⪯ γQ, the G₂ condition no longer certifies anything. Counterexample: V = φ₂ with
  eigenvalue ≤ γ. The G₂ condition holds while λ₁ is arbitrary.
- The G₂ route needs QTQ ⪯ γQ itself.

## 4. Owner force–curvature bound (correct; Lean `force_curvature`)

**Thm 4.1 (BEWIESEN, Euclidean, one link conditional).**
- Fix all links except e. Let s = β|h_e| and x = cos ϑ_e.
- Ground-state transform of the conditional Dirichlet form of e^{βRe(U_eh_e)}:

      V_eff = (s²/4)(1−x²) − (3s/2)x.

- Exact factorization: V_eff − 3s/2 = (1+x)[(s²/4)(1−x) − 3s/2]. Hence V_eff ≥ 3s/2 on {x ≤ 1−ε} whenever s ≥ 6/ε.
- Consequence. If F vanishes whenever U_e lies in the small-field cap {x > 1−ε}, then for any fixed other links:

      E[|∇_eF|² | rest] ≥ (3s_e/2)E[F² | rest]   on {s_e ≥ 6/ε}.

- This is **not extensive**. The Dirichlet form is Σ_eE|∇_eF|² with nonnegative terms, so for such F:

      E|∇F|² ≥ (9/ε)E[F²·1{s_e ≥ 6/ε}].

- It covers the force-free state ϑ = π, which T108 §1 misses.

**Scope.**
- (a) This is the Langevin Dirichlet form of the Euclidean Wilson measure. For the KS Hamiltonian the reference measure is
  Ω², which is not explicit, so the transfer is OFFEN.
- (b) It applies only to F that vanish on the small-field cap (Dirichlet). Using it for general ψ ∈ Ran Q needs
  localization, and then §1–§2 apply.
- (c) Small staple sums s_e < 6/ε are not covered.

## 5. Owner spectral-overlap bound (correct; Lean `overlap_gamma`) — equivalent to the gap

- If ‖E_{[0,M)}Q‖² ≤ η, then QTQ ⪯ [η + (1−η)e^{−(τ+a)M}]Q. Correct.
- But η < 1 forces dim Ran E_{(0,M)} ≤ r: otherwise the space meets Ran Q (codimension r+1), and then η = 1. Conversely, a
  gap gives η = 0 for M below the gap.
- So η < 1 uniformly is the gap up to r states. Maxwell: dim E_{(0,M)} ≍ (LM)³, so η = 1. Correct negative control.

## 6. Status

| item | status |
|---|---|
| IMS error ε ≥ κΣ_rπ²/(4d_r²), extensive for local splits | BEWIESEN |
| state-independent local bounds cannot exceed ε (c ≤ 0) | BEWIESEN |
| Q(H−E₀)Q ⪰ cQ ⇒ QTQ ⪯ e^{−τc}Q, or any γ < 1 | WIDERLEGT |
| force–curvature: V_eff ≥ 3s/2 on {cos ϑ ≤ 1−ε}, s ≥ 6/ε; Dirichlet bound (9/ε) | BEWIESEN (Euclidean) |
| spectral-overlap γ = η + (1−η)e^{−(τ+a)M} | BEWIESEN; η < 1 ≡ gap up to r states |
| Q(H−E₀)Q ⪰ c★Q, QTQ ⪯ γQ uniformly | OFFEN |
| OBL-BRIDGE | OFFEN |
