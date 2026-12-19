/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.D4Bootstrap).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib
/-! YM-001 D69: elementary certificates for the 4D partition-function bootstrap start.
    Physics inputs (Hoeffding bound on log Z, transfer-matrix representation) are hypotheses here. -/

/-- Grover threshold: ln(450/449) ≥ 1/450, so D₄ ≤ 1/450 implies Q₄ ≥ 449/450. -/
theorem YM_TONN_log_threshold : (1:ℝ)/450 ≤ Real.log (450/449) := by
  have h := Real.log_le_sub_one_of_pos (show (0:ℝ) < 449/450 by norm_num)
  have e : Real.log (450/449) = - Real.log (449/450) := by
    rw [← Real.log_inv]; norm_num
  linarith

/-- From 0 ≤ log Z_{2n} and log Z_n ≤ 72 n⁴ β² (Hoeffding, hypothesis): D₄ ≤ 1152 n⁴ β². -/
theorem YM_TONN_d4_hoeffding (Ln L2n n β : ℝ) (h1 : Ln ≤ 72 * n^4 * β^2) (h2 : 0 ≤ L2n) :
    16 * Ln - L2n ≤ 1152 * n^4 * β^2 := by nlinarith

/-- Owner's reference point n = 4, β = 1/12000: 1152·4⁴·β² = 0.002048 ≤ 1/450 … -/
theorem YM_TONN_ref_point_grover : (1152:ℝ) * 4^4 * (1/12000)^2 ≤ 1/450 := by norm_num

/-- … but it is NOT within the Lean-YM_TONN_chain start D ≤ 1/512 of `YM_TONN_rect_iterate`. -/
theorem YM_TONN_ref_point_not_lean_start : ¬ ((1152:ℝ) * 4^4 * (1/12000)^2 ≤ 1/512) := by norm_num

/-- Finite Jarzynski/Jensen: −log E[e^{−W}] ≤ E[W]. -/
theorem YM_TONN_jarzynski_upper {ι : Type*} (s : Finset ι) (p W : ι → ℝ)
    (hp : ∀ i ∈ s, 0 ≤ p i) (h1 : ∑ i ∈ s, p i = 1) :
    -Real.log (∑ i ∈ s, p i * Real.exp (-W i)) ≤ ∑ i ∈ s, p i * W i := by
  have hc := convexOn_exp.map_sum_le hp h1 (fun i _ => Set.mem_univ (-W i))
  simp only [smul_eq_mul] at hc
  have hl := Real.log_le_log (Real.exp_pos _) hc
  rw [Real.log_exp] at hl
  have e : ∑ i ∈ s, p i * -W i = -∑ i ∈ s, p i * W i := by
    rw [← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl (fun i _ => by ring)
  linarith

/-- D74 reconciliation: u = 1 − e^{−Δ} ≤ Δ (Δ = Lean/T200 defect, u = Grover defect 1 − Q). -/
theorem YM_TONN_u_le_delta (Δ : ℝ) : 1 - Real.exp (-Δ) ≤ Δ := by
  have := Real.add_one_le_exp (-Δ); linarith

/-- Lean start Δ ≤ 1/512 implies Grover start u ≤ 1/450. -/
theorem YM_TONN_lean_start_implies_grover_start (Δ : ℝ) (h : Δ ≤ 1/512) :
    1 - Real.exp (-Δ) ≤ 1/450 := by
  have := YM_TONN_u_le_delta Δ; linarith

/-- Converse fails: Δ = 1/460 has u ≤ 1/450 but Δ > 1/512. -/
theorem YM_TONN_grover_start_not_lean_start :
    1 - Real.exp (-(1/460:ℝ)) ≤ 1/450 ∧ ¬ ((1/460:ℝ) ≤ 1/512) := by
  refine ⟨?_, by norm_num⟩
  have := YM_TONN_u_le_delta (1/460); linarith

/-- T200 YM_TONN_recursion transported: Δ' ≤ 256Δ² gives u' ≤ 256Δ² (no identification of Δ with u). -/
theorem YM_TONN_t200_to_u (Δ Δ' : ℝ) (h : Δ' ≤ 256 * Δ^2) : 1 - Real.exp (-Δ') ≤ 256 * Δ^2 := by
  have := YM_TONN_u_le_delta Δ'; linarith

#print axioms YM_TONN_log_threshold
#print axioms YM_TONN_d4_hoeffding
#print axioms YM_TONN_ref_point_grover
#print axioms YM_TONN_ref_point_not_lean_start
#print axioms YM_TONN_jarzynski_upper
#print axioms YM_TONN_lean_start_implies_grover_start
#print axioms YM_TONN_grover_start_not_lean_start
#print axioms YM_TONN_t200_to_u

/-- D90 (owner): resolution induction. D_{j+1} ≤ D_j + ε_j, ε ≥ 0 summable,
    d₀ + Σε ≤ B ⇒ D_j ≤ B for all j. (Exact telescoping; the content is the bound on ε_j.) -/
theorem YM_TONN_scale_induction (D ε : ℕ → ℝ) (d0 B : ℝ) (h0 : D 0 ≤ d0)
    (hstep : ∀ j, D (j + 1) ≤ D j + ε j) (hε : ∀ j, 0 ≤ ε j) (hs : Summable ε)
    (hB : d0 + ∑' j, ε j ≤ B) : ∀ j, D j ≤ B := by
  have tel : ∀ j, D j ≤ d0 + ∑ i ∈ Finset.range j, ε i := by
    intro j
    induction j with
    | zero => simpa using h0
    | succ k ih => rw [Finset.sum_range_succ]; linarith [hstep k]
  intro j
  have := hs.sum_le_tsum (Finset.range j) (fun i _ => hε i)
  linarith [tel j]
#print axioms YM_TONN_scale_induction

/-- D91: exact doubling factorisation. Z k = torus partition function with k of the 4
    directions doubled; P_{k+1} = Z(k+1)/Z(k)² is the purity Tr T^{2n}/(Tr T^n)².
    Then Q₄ = Z 4 / (Z 0)^16 = P₁⁸ P₂⁴ P₃² P₄ exactly. -/
theorem YM_TONN_doubling_purity_factorisation (Z : ℕ → ℝ) (h : ∀ k, 0 < Z k) :
    Z 4 / Z 0 ^ 16 = (Z 1 / Z 0 ^ 2) ^ 8 * (Z 2 / Z 1 ^ 2) ^ 4 *
      (Z 3 / Z 2 ^ 2) ^ 2 * (Z 4 / Z 3 ^ 2) := by
  have h0 := (h 0).ne'; have h1 := (h 1).ne'; have h2 := (h 2).ne'; have h3 := (h 3).ne'
  field_simp
#print axioms YM_TONN_doubling_purity_factorisation

/-- D93: dissipativity with rate κ is the gap, in diagonal form. μ i ≥ 0 are the
    eigenvalues of H − E₀. Every state of the form c ≥ 0 satisfies the dissipation
    inequality Σ c μ² ≥ κ Σ c μ iff every nonzero eigenvalue is ≥ κ. -/
theorem YM_TONN_dissipation_iff_gap {N : ℕ} (μ : Fin N → ℝ) (hμ : ∀ i, 0 ≤ μ i) (κ : ℝ) :
    (∀ c : Fin N → ℝ, (∀ i, 0 ≤ c i) →
        κ * ∑ i, c i * μ i ≤ ∑ i, c i * μ i ^ 2) ↔
      (∀ i, μ i ≠ 0 → κ ≤ μ i) := by
  constructor
  · intro h i hi
    have := h (Pi.single i 1) (fun j => by by_cases hj : j = i <;> simp [Pi.single_apply, hj])
    simp [Pi.single_apply] at this
    have hpos : 0 < μ i := lt_of_le_of_ne (hμ i) (Ne.symm hi)
    nlinarith
  · intro h c hc
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum (fun i _ => ?_)
    by_cases hi : μ i = 0
    · simp [hi]
    · have := h i hi
      have := mul_le_mul_of_nonneg_left this (mul_nonneg (hc i) (hμ i))
      nlinarith
#print axioms YM_TONN_dissipation_iff_gap

/-- D94: square-root law for kinetic (hypocoercive) coupling, linear mode.
    The drift matrix [[0,1],[−ω²,−γ]] has eigenvalues with λ₁λ₂ = ω². If both satisfy
    Re λᵢ ≤ −r with r ≥ 0, then r ≤ ω. Skew coupling cannot create a rate when ω = 0,
    and it gives at most ω, the square root of the position coercivity ω². -/
theorem YM_TONN_kinetic_rate_le_sqrt (l1 l2 : ℂ) (ω r : ℝ) (hω : 0 ≤ ω) (hr : 0 ≤ r)
    (hprod : l1 * l2 = (ω : ℂ) ^ 2) (h1 : r ≤ -l1.re) (h2 : r ≤ -l2.re) : r ≤ ω := by
  have a1 : r ≤ ‖l1‖ := le_trans h1 (by
    have := Complex.abs_re_le_norm l1; linarith [neg_le_abs l1.re])
  have a2 : r ≤ ‖l2‖ := le_trans h2 (by
    have := Complex.abs_re_le_norm l2; linarith [neg_le_abs l2.re])
  have hn : ‖l1‖ * ‖l2‖ = ω ^ 2 := by
    rw [← norm_mul, hprod, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hω]
  have : r * r ≤ ω ^ 2 := by rw [← hn]; exact mul_le_mul a1 a2 hr (norm_nonneg _)
  nlinarith [sq_nonneg (r - ω), sq_nonneg (r + ω)]
#print axioms YM_TONN_kinetic_rate_le_sqrt

/-- D95: commutator degeneration at weak coupling. In any normed ring,
    ‖UV − VU‖ ≤ 2‖U − 1‖‖V − 1‖. The non-commutativity effect of two near-identity
    holonomies is second order in their deviations. -/
theorem YM_TONN_comm_le_dev {R : Type*} [NormedRing R] (U V : R) :
    ‖U * V - V * U‖ ≤ 2 * ‖U - 1‖ * ‖V - 1‖ := by
  have e : U * V - V * U = (U - 1) * (V - 1) - (V - 1) * (U - 1) := by noncomm_ring
  rw [e]
  calc ‖(U - 1) * (V - 1) - (V - 1) * (U - 1)‖
      ≤ ‖(U - 1) * (V - 1)‖ + ‖(V - 1) * (U - 1)‖ := norm_sub_le _ _
    _ ≤ ‖U - 1‖ * ‖V - 1‖ + ‖V - 1‖ * ‖U - 1‖ := add_le_add (norm_mul_le _ _) (norm_mul_le _ _)
    _ = 2 * ‖U - 1‖ * ‖V - 1‖ := by ring
#print axioms YM_TONN_comm_le_dev

/-- D96 (owner): order-averaging attenuation. If ‖a‖ = ‖b‖ = ‖ψ‖ (a = UVψ, b = VUψ for
    unitaries), then ‖(a+b)/2‖² = ‖ψ‖² − ¼‖a − b‖². -/
theorem YM_TONN_order_average_identity {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (a b ψ : E) (ha : ‖a‖ = ‖ψ‖) (hb : ‖b‖ = ‖ψ‖) :
    ‖(1/2 : ℝ) • (a + b)‖ ^ 2 = ‖ψ‖ ^ 2 - (1/4) * ‖a - b‖ ^ 2 := by
  have p := norm_add_sq_real a b
  have m := norm_sub_sq_real a b
  rw [ha, hb] at p m
  rw [norm_smul, mul_pow, Real.norm_eq_abs, abs_of_pos (by norm_num : (0:ℝ) < 1/2), p]
  linarith [m]
#print axioms YM_TONN_order_average_identity

/-- D99: SU(2) order average is a scaled unit quaternion.
For quaternions U=(a,u), V=(b,v), the symmetric part M=(UV+VU)/2 = (ab−u·v, a v + b u) satisfies
|M|² + |u×v|² = |U|²|V|²  (Euler four-square, split into symmetric + antisymmetric parts). -/
theorem YM_TONN_order_average_norm (a u1 u2 u3 b v1 v2 v3 : ℝ) :
    (a*b - (u1*v1+u2*v2+u3*v3))^2 + ((a*v1+b*u1)^2 + (a*v2+b*u2)^2 + (a*v3+b*u3)^2)
    + ((u2*v3-u3*v2)^2 + (u3*v1-u1*v3)^2 + (u1*v2-u2*v1)^2)
    = (a^2+u1^2+u2^2+u3^2) * (b^2+v1^2+v2^2+v3^2) := by ring
#print axioms YM_TONN_order_average_norm

/-- D103: adjoint SU(2) character t = 1 - (4/3)|u|^2 ∈ [-1/3,1]; quadratic contraction step. -/
theorem YM_TONN_adj_char_sq_le (t : ℝ) (h1 : -1/3 ≤ t) (h2 : t ≤ 1) :
    (2/3) * (1 - t) ≤ 1 - t ^ 2 := by nlinarith
#print axioms YM_TONN_adj_char_sq_le

/-- D109: loop Cauchy–Schwarz used in the transported-holonomy → covariant Laplacian bound:
‖∑_{k<L} a_k‖² ≤ L · ∑ ‖a_k‖². (The telescoping step writes (I-Ad_{U_C})X_v as such a sum of
isometric images of the edge differences (DX)_e.) -/
theorem YM_TONN_loop_cs {E : Type*} [SeminormedAddCommGroup E] (L : ℕ) (a : ℕ → E) :
    ‖∑ k ∈ Finset.range L, a k‖ ^ 2 ≤ L * ∑ k ∈ Finset.range L, ‖a k‖ ^ 2 := by
  have h1 : ‖∑ k ∈ Finset.range L, a k‖ ≤ ∑ k ∈ Finset.range L, ‖a k‖ := norm_sum_le _ _
  have h2 := sq_sum_le_card_mul_sum_sq (s := Finset.range L) (f := fun k => ‖a k‖)
  simp only [Finset.card_range] at h2
  calc ‖∑ k ∈ Finset.range L, a k‖ ^ 2 ≤ (∑ k ∈ Finset.range L, ‖a k‖) ^ 2 := by
        gcongr
    _ ≤ L * ∑ k ∈ Finset.range L, ‖a k‖ ^ 2 := h2
#print axioms YM_TONN_loop_cs

/-- D114: helicity residual. Ω − Λ²/Ω = 4Ω₊Ω₋/Ω with Ω = Ω₊+Ω₋, Λ = Ω₊−Ω₋. -/
theorem YM_TONN_helicity_residual (P M : ℝ) (h : 0 < P + M) :
    (P + M) - (P - M) ^ 2 / (P + M) = 4 * P * M / (P + M) := by
  field_simp; ring

/-- D114: 0 ≤ 1 − r² ≤ 1, i.e. 0 ≤ 4Ω₊Ω₋ ≤ (Ω₊+Ω₋)² for Ω± ≥ 0. -/
theorem YM_TONN_helicity_residual_bounds (P M : ℝ) (hP : 0 ≤ P) (hM : 0 ≤ M) :
    0 ≤ 4 * P * M ∧ 4 * P * M ≤ (P + M) ^ 2 := by
  constructor
  · positivity
  · nlinarith [sq_nonneg (P - M)]

#print axioms YM_TONN_helicity_residual
#print axioms YM_TONN_helicity_residual_bounds
/-- D115: per-ordered-pair 2D oscillator constant, 2·√(⅛·¼) = 1/(2√2). -/
theorem YM_TONN_pair_osc_const : 2 * Real.sqrt ((1/8:ℝ) * (1/4)) = 1 / (2 * Real.sqrt 2) := by
  have hs : (0:ℝ) < Real.sqrt 2 := by positivity
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h : (1/8:ℝ) * (1/4) = (1 / (4 * Real.sqrt 2)) ^ 2 := by
    rw [div_pow, mul_pow, h2]; norm_num
  rw [h, Real.sqrt_sq (by positivity)]
  field_simp; ring

/-- D115: Airy prefactor (¼·½)^{1/3} = ½, hence 3|a₁|·½ = (3/2)|a₁|. -/
theorem YM_TONN_airy_prefactor : ((1/4:ℝ) * (1/2)) ^ ((1:ℝ)/3) = 1/2 := by
  rw [show (1/4:ℝ) * (1/2) = (1/2) ^ (3:ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
  norm_num

#print axioms YM_TONN_pair_osc_const
#print axioms YM_TONN_airy_prefactor
