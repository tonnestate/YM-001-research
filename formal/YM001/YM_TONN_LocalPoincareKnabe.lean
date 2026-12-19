/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.LocalPoincareKnabe).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T111 — scalar cores: Knabe patch counting with deficit, mixture preserves density-ratio bounds,
Holley–Stroock YM_TONN_chain, Gaussian patch-gap ratio, composition local gap × tensorization. Standard axioms only.
-/
import Mathlib

namespace YM001.YM_TONN_LocalPoincareKnabe

/-- m⁴ − (m−R)⁴ ≤ 4Rm³ for 0 ≤ R ≤ m. -/
theorem YM_TONN_patch_deficit (m R : ℝ) (hR : 0 ≤ R) (hRm : R ≤ m) : m ^ 4 - (m - R) ^ 4 ≤ 4 * R * m ^ 3 := by
  have hm : 0 ≤ m := le_trans hR hRm
  have h1 : 0 ≤ m - R := by linarith
  nlinarith [mul_nonneg hR (mul_nonneg h1 h1), mul_nonneg (mul_nonneg hR hR) hm,
    mul_nonneg (mul_nonneg hR hR) h1, mul_nonneg (mul_nonneg hR hm) hm, pow_nonneg h1 3,
    mul_nonneg hR (pow_nonneg h1 2), mul_nonneg (mul_nonneg hR hR) (mul_nonneg hR hR)]

/-- Knabe with deficit: m⁴s² ≥ δm⁴s − d − 4Rm³Ds ⇒ s² ≥ (δ − 4RD/m)s − d/m⁴. -/
theorem YM_TONN_knabe_deficit (m R D δ s s2 d : ℝ) (hm : 0 < m)
    (h : δ * m ^ 4 * s - d - 4 * R * m ^ 3 * D * s ≤ m ^ 4 * s2) :
    (δ - 4 * R * D / m) * s - d / m ^ 4 ≤ s2 := by
  have hm4 : 0 < m ^ 4 := by positivity
  have e : ((δ - 4 * R * D / m) * s - d / m ^ 4) * m ^ 4 = δ * m ^ 4 * s - d - 4 * R * m ^ 3 * D * s := by
    field_simp; ring
  have : ((δ - 4 * R * D / m) * s - d / m ^ 4) * m ^ 4 ≤ s2 * m ^ 4 := by rw [e]; linarith
  exact le_of_mul_le_mul_right this hm4

/-- Deficit function: (δs − s²)₊ ≤ δ s for s ≥ 0, and (δs − s²)₊ ≤ ε s iff s ≥ δ − ε (on s > 0). -/
theorem YM_TONN_deficit_le (δ s : ℝ) (hs : 0 ≤ s) : max (δ * s - s ^ 2) 0 ≤ max δ 0 * s := by
  rcases le_total (δ * s - s ^ 2) 0 with h | h
  · rw [max_eq_right h]; exact mul_nonneg (le_max_right _ _) hs
  · rw [max_eq_left h]; nlinarith [le_max_left δ 0, sq_nonneg s]

/-- Mixtures keep pointwise ratio bounds: if f_y(x) ≤ Γ f_y(x') for all y then Σ w_y f_y(x) ≤ Γ Σ w_y f_y(x'). -/
theorem YM_TONN_mixture_ratio {ι : Type*} (s : Finset ι) (w fx fx' : ι → ℝ) (Γ : ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hf : ∀ i ∈ s, fx i ≤ Γ * fx' i) :
    ∑ i ∈ s, w i * fx i ≤ Γ * ∑ i ∈ s, w i * fx' i := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun i hi => by nlinarith [hw i hi, hf i hi]

/-- Holley–Stroock YM_TONN_chain: Var_ρ ≤ supρ·Var_H, Var_H ≤ c·E_H|∇|², supρ·E_H ≤ (supρ/infρ)·E_ρ. -/
theorem YM_TONN_holley_stroock (Vρ VH EH Eρ sup inf c : ℝ) (hc : 0 ≤ c) (hinf : 0 < inf) (hsup : 0 ≤ sup)
    (h1 : Vρ ≤ sup * VH) (h2 : VH ≤ c * EH) (h3 : inf * EH ≤ Eρ) (_hEH : 0 ≤ EH) :
    Vρ ≤ (sup / inf) * c * Eρ := by
  have hE : EH ≤ Eρ / inf := by rw [le_div_iff₀ hinf]; linarith
  calc Vρ ≤ sup * (c * EH) := le_trans h1 (mul_le_mul_of_nonneg_left h2 hsup)
    _ ≤ sup * (c * (Eρ / inf)) := by gcongr
    _ = (sup / inf) * c * Eρ := by ring

/-- Gaussian patch test: with c = Qd, Qd = λ₀d, ‖Q_BB⁻¹‖ ≤ 1/λ_B and overlap K,
    Σ_B c_BᵀQ_BB⁻¹c_B / cᵀQ⁻¹c ≤ K λ₀ / λ_B (here: K λ₀²|d|²/λ_B divided by λ₀|d|²). -/
theorem YM_TONN_gauss_ratio (K l0 lB nd : ℝ) (hl0 : 0 < l0) (hlB : 0 < lB) (hnd : 0 < nd) :
    K * l0 ^ 2 * nd / lB / (l0 * nd) = K * l0 / lB := by
  field_simp

/-- Composition: Var ≤ C·ΣE Var(·|out R), E Var(·|out R) ≤ (Γ/3)E|∇_R|², Σ_R E|∇_R|² ≤ mD
    ⇒ Var ≤ C m Γ/3 · D, i.e. gap ≥ 3κ/(C m Γ). -/
theorem YM_TONN_compose (V T G D C m Γ : ℝ) (hC : 0 ≤ C) (hΓ : 0 ≤ Γ)
    (h1 : V ≤ C * T) (h2 : T ≤ Γ / 3 * G) (h3 : G ≤ m * D) : V ≤ C * m * Γ / 3 * D := by
  have : T ≤ Γ / 3 * (m * D) := le_trans h2 (mul_le_mul_of_nonneg_left h3 (by positivity))
  nlinarith [mul_le_mul_of_nonneg_left this hC]

#print axioms YM_TONN_patch_deficit
#print axioms YM_TONN_knabe_deficit
#print axioms YM_TONN_deficit_le
#print axioms YM_TONN_mixture_ratio
#print axioms YM_TONN_holley_stroock
#print axioms YM_TONN_gauss_ratio
#print axioms YM_TONN_compose

/-- Schur test: for symmetric nonnegative weights a with row sums ≤ ε,
    Σ_{B,C} a_BC |x_B||x_C| ≤ ε Σ_B x_B² (gives −εS ⪯ E ⪯ εS). -/
theorem YM_TONN_schur_test {ι : Type*} (s : Finset ι) (a : ι → ι → ℝ) (x : ι → ℝ) (ε : ℝ)
    (ha : ∀ i ∈ s, ∀ j ∈ s, 0 ≤ a i j) (hsym : ∀ i j, a i j = a j i)
    (hrow : ∀ i ∈ s, ∑ j ∈ s, a i j ≤ ε) :
    ∑ i ∈ s, ∑ j ∈ s, a i j * |x i| * |x j| ≤ ε * ∑ i ∈ s, x i ^ 2 := by
  have h1 : ∀ i ∈ s, ∀ j ∈ s, a i j * |x i| * |x j| ≤ a i j * (x i ^ 2 + x j ^ 2) / 2 := by
    intro i hi j hj
    have := ha i hi j hj
    nlinarith [sq_nonneg (|x i| - |x j|), sq_abs (x i), sq_abs (x j)]
  have h2 : ∑ i ∈ s, ∑ j ∈ s, a i j * (x i ^ 2 + x j ^ 2) / 2 = ∑ i ∈ s, (∑ j ∈ s, a i j) * x i ^ 2 := by
    have e : ∑ i ∈ s, ∑ j ∈ s, a i j * x j ^ 2 = ∑ i ∈ s, ∑ j ∈ s, a i j * x i ^ 2 := by
      rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by rw [hsym]
    simp only [Finset.sum_mul, ← Finset.sum_div, mul_add, Finset.sum_add_distrib, e]; ring_nf
  calc _ ≤ ∑ i ∈ s, ∑ j ∈ s, a i j * (x i ^ 2 + x j ^ 2) / 2 :=
        Finset.sum_le_sum fun i hi => Finset.sum_le_sum fun j hj => h1 i hi j hj
    _ = ∑ i ∈ s, (∑ j ∈ s, a i j) * x i ^ 2 := h2
    _ ≤ ∑ i ∈ s, ε * x i ^ 2 :=
        Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (hrow i hi) (sq_nonneg _)
    _ = ε * ∑ i ∈ s, x i ^ 2 := by rw [Finset.mul_sum]

/-- Two projections with Friedrichs cosine cos θ ≤ c: every eigenvalue s ∈ {0,1,2,1±cos θ} of P+Q
    satisfies s(s − 1 + c) ≥ 0, i.e. (P+Q)² ⪰ (1−c)(P+Q). -/
theorem YM_TONN_two_proj (c t : ℝ) (ht0 : 0 ≤ t) (htc : t ≤ c) (hc : c ≤ 1) :
    0 ≤ (1 - t) * ((1 - t) - 1 + c) ∧ 0 ≤ (1 + t) * ((1 + t) - 1 + c) := by
  constructor <;> nlinarith

/-- Free-projection obstruction: for two projections at angle θ the gap of P+Q is 1 − cos θ → 0. -/
theorem YM_TONN_free_gap_vanishes (δ : ℝ) (hδ : 0 < δ) : ∃ t : ℝ, 0 ≤ t ∧ t < 1 ∧ 1 - t < δ :=
  ⟨max 0 (1 - δ / 2), le_max_left _ _, max_lt (by norm_num) (by linarith),
   by have := le_max_right 0 (1 - δ / 2); linarith⟩

#print axioms YM_TONN_schur_test
#print axioms YM_TONN_two_proj
#print axioms YM_TONN_free_gap_vanishes

end YM001.YM_TONN_LocalPoincareKnabe
