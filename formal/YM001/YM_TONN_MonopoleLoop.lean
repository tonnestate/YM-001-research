/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.MonopoleLoop).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T098 — local two-link monopole-loop construction: algebraic core and probability tools.
Unit quaternions model SU(2) (½Tr = re). Standard axioms only.
-/
import Mathlib

open Real Finset

namespace YM001.YM_TONN_MonopoleLoop

/-- Cyclicity of ½Tr. -/
theorem YM_TONN_re_mul_comm (x y : Quaternion ℝ) : (x * y).re = (y * x).re := by
  simp [Quaternion.re_mul]; ring

/-- Cauchy–Schwarz for ½Tr: (Re xy)² ≤ ‖x‖²‖y‖². -/
theorem YM_TONN_re_mul_sq_le (x y : Quaternion ℝ) :
    ((x * y).re) ^ 2 ≤ Quaternion.normSq x * Quaternion.normSq y := by
  rw [Quaternion.re_mul, Quaternion.normSq_def', Quaternion.normSq_def']
  nlinarith [sq_nonneg (x.re * y.imI + x.imI * y.re), sq_nonneg (x.re * y.imJ + x.imJ * y.re),
    sq_nonneg (x.re * y.imK + x.imK * y.re), sq_nonneg (x.imI * y.imJ - x.imJ * y.imI),
    sq_nonneg (x.imI * y.imK - x.imK * y.imI), sq_nonneg (x.imJ * y.imK - x.imK * y.imJ)]

/-- ‖U − 1‖² = 2 v(U) for units, v = 1 − ½Tr. -/
theorem YM_TONN_normSq_sub_one (P : Quaternion ℝ) (h : Quaternion.normSq P = 1) :
    Quaternion.normSq (P - 1) = 2 - 2 * P.re := by
  rw [Quaternion.normSq_def'] at h ⊢
  simp
  nlinarith

/-- Perturbation: for a unit X and ‖Q − 1‖² ≤ 1/64, |Re(XQ) − Re X| ≤ 1/8. -/
theorem YM_TONN_re_perturb (X Q : Quaternion ℝ) (hX : Quaternion.normSq X = 1)
    (hQ : Quaternion.normSq (Q - 1) ≤ 1 / 64) :
    X.re - 1 / 8 ≤ (X * Q).re ∧ (X * Q).re ≤ X.re + 1 / 8 := by
  have hsplit : (X * Q).re = X.re + (X * (Q - 1)).re := by
    rw [mul_sub, mul_one, Quaternion.re_sub]; ring
  have hb := YM_TONN_re_mul_sq_le X (Q - 1)
  rw [hX, one_mul] at hb
  have hsq : ((X * (Q - 1)).re) ^ 2 ≤ 1 / 64 := hb.trans hQ
  constructor <;> nlinarith [sq_nonneg ((X * (Q - 1)).re - 1 / 8), sq_nonneg ((X * (Q - 1)).re + 1 / 8)]

/-- Shared plaquette, θ = π/3: P' = APA with Re A = 1/2 has ½Tr P' ≤ −3/8 whenever v_P ≤ 1/128. -/
theorem YM_TONN_shared_plaquette (A P : Quaternion ℝ) (hA : Quaternion.normSq A = 1) (hre : A.re = 1 / 2)
    (hP : Quaternion.normSq (P - 1) ≤ 1 / 64) : (A * P * A).re ≤ -3 / 8 := by
  have hcyc : (A * P * A).re = (A * A * P).re := by
    rw [YM_TONN_re_mul_comm (A * P) A, mul_assoc]
  have hAA : Quaternion.normSq (A * A) = 1 := by rw [map_mul, hA, one_mul]
  have hAAre : (A * A).re = -1 / 2 := by
    rw [Quaternion.normSq_def'] at hA
    rw [Quaternion.re_mul]; nlinarith
  rw [hcyc]
  have := (YM_TONN_re_perturb (A * A) P hAA hP).2
  linarith

/-- The ten other modified plaquettes: ½Tr(A^{±1} Q) ≥ 3/8 (Q is a conjugate of the original plaquette). -/
theorem YM_TONN_other_plaquette (A Q : Quaternion ℝ) (hA : Quaternion.normSq A = 1) (hre : A.re = 1 / 2)
    (hQ : Quaternion.normSq (Q - 1) ≤ 1 / 64) :
    3 / 8 ≤ (A * Q).re ∧ 3 / 8 ≤ (star A * Q).re := by
  have hs : Quaternion.normSq (star A) = 1 := by rw [Quaternion.normSq_star, hA]
  have h1 := (YM_TONN_re_perturb A Q hA hQ).1
  have h2 := (YM_TONN_re_perturb (star A) Q hs hQ).1
  rw [Quaternion.re_star] at h2
  constructor <;> linarith

/-- Flat-background cost C(θ) = 11 − cos 2θ − 10 cos θ: 13/2 at θ = π/3, 11 − 5√2 at θ = π/4. -/
theorem YM_TONN_cost_values :
    11 - cos (2 * (π / 3)) - 10 * cos (π / 3) = 13 / 2 ∧
    11 - cos (2 * (π / 4)) - 10 * cos (π / 4) = 11 - 5 * √2 := by
  constructor
  · rw [cos_two_mul, cos_pi_div_three]; norm_num
  · rw [show 2 * (π / 4) = π / 2 by ring, cos_pi_div_two, cos_pi_div_four]; ring

/-- Continuum exponent: with b = 11/(3π²), both b·63/8 < 4 and b·(11 − 5√2) < 4. -/
theorem YM_TONN_exponent_ok :
    11 / (3 * π ^ 2) * (63 / 8) < 4 ∧ 11 / (3 * π ^ 2) * (11 - 5 * √2) < 4 := by
  have hpi : (3 : ℝ) < π := pi_gt_three
  have hp2 : (0 : ℝ) < 3 * π ^ 2 := by positivity
  have h9 : (27 : ℝ) < 3 * π ^ 2 := by nlinarith
  have hs : (1 : ℝ) ≤ √2 := by
    rw [show (1 : ℝ) = √1 by simp]; exact Real.sqrt_le_sqrt (by norm_num)
  constructor
  · rw [div_mul_eq_mul_div, div_lt_iff₀ hp2]; nlinarith
  · rw [div_mul_eq_mul_div, div_lt_iff₀ hp2]; nlinarith

/-- Conditional independence step: Π(1 − pᵢ) ≤ exp(−Σ pᵢ). -/
theorem YM_TONN_prod_one_sub_le_exp {ι : Type*} (s : Finset ι) (p : ι → ℝ) (h0 : ∀ i ∈ s, 0 ≤ p i)
    (h1 : ∀ i ∈ s, p i ≤ 1) : ∏ i ∈ s, (1 - p i) ≤ exp (-∑ i ∈ s, p i) := by
  rw [← Finset.sum_neg_distrib, Real.exp_sum]
  apply Finset.prod_le_prod₀
  · intro i hi; linarith [h1 i hi]
  · intro i _; linarith [Real.add_one_le_exp (-p i)]

#print axioms YM_TONN_shared_plaquette
#print axioms YM_TONN_other_plaquette
#print axioms YM_TONN_cost_values
#print axioms YM_TONN_exponent_ok
#print axioms YM_TONN_prod_one_sub_le_exp
#print axioms YM_TONN_normSq_sub_one

end YM001.YM_TONN_MonopoleLoop
