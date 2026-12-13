/-
YM-001 T114 — Gram certificates G_{2k+1} ⪯ q G_{2k}: spectral sufficiency (finite spectral sums),
power-ratio detection of light states, loop-count growth along the trajectory. Standard axioms only.
-/
import Mathlib

namespace YM001.LoopGramCertificate

open Finset

/-- Sufficiency: spectral weights w ≥ 0, eigenvalues 0 ≤ λ ≤ q ⇒ Σ w λ^{2k+1} ≤ q Σ w λ^{2k}. -/
theorem spectral_suff {ι : Type*} (s : Finset ι) (w l : ι → ℝ) (q : ℝ) (k : ℕ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hl0 : ∀ i ∈ s, 0 ≤ l i) (hlq : ∀ i ∈ s, l i ≤ q) :
    ∑ i ∈ s, w i * l i ^ (2 * k + 1) ≤ q * ∑ i ∈ s, w i * l i ^ (2 * k) := by
  rw [mul_sum]
  refine sum_le_sum fun i hi => ?_
  have h1 : 0 ≤ w i * l i ^ (2 * k) := mul_nonneg (hw i hi) (pow_nonneg (hl0 i hi) _)
  have : w i * l i ^ (2 * k + 1) = (w i * l i ^ (2 * k)) * l i := by ring
  rw [this]; nlinarith [hlq i hi]

/-- Detection: a light component (weight a > 0 at eigenvalue λ₁ > q) forces the ratio above q once
    its relative weight a/(a+b) exceeds q/λ₁:  (aλ₁ + bλ₂)/(a+b) ≥ λ₁ · a/(a+b). -/
theorem ratio_detect (a b l1 l2 : ℝ) (ha : 0 < a) (hb : 0 ≤ b) (hl2 : 0 ≤ l2) :
    l1 * (a / (a + b)) ≤ (a * l1 + b * l2) / (a + b) := by
  have hab : 0 < a + b := by linarith
  rw [← mul_div_assoc]
  exact div_le_div_of_nonneg_right (by nlinarith [mul_nonneg hb hl2]) hab.le

/-- Relative weight of the light component tends to 1: with λ₂/λ₁ = r < 1,
    b λ₂^{2k}/(a λ₁^{2k}) = (b/a) r^{2k}, and r^{2k} ≤ e^{−2k(1−r)}. -/
theorem light_dominates (r : ℝ) (hr0 : 0 ≤ r) (_hr1 : r ≤ 1) (k : ℕ) :
    r ^ (2 * k) ≤ Real.exp (-(2 * k * (1 - r))) := by
  have h : r ≤ Real.exp (-(1 - r)) := by linarith [Real.add_one_le_exp (-(1 - r))]
  calc r ^ (2 * k) ≤ Real.exp (-(1 - r)) ^ (2 * k) := pow_le_pow_left₀ hr0 h _
    _ = Real.exp (-(2 * k * (1 - r))) := by rw [← Real.exp_nat_mul]; push_cast; ring_nf

/-- Loop-count growth: staircase loops of half-length n number C(2n,n) ≥ 4ⁿ/(2n+1). -/
theorem staircase_growth (n : ℕ) : 4 ^ n ≤ (2 * n + 1) * n.centralBinom :=
  Nat.four_pow_le_two_mul_add_one_mul_centralBinom n

#print axioms spectral_suff
#print axioms ratio_detect
#print axioms light_dominates
#print axioms staircase_growth

end YM001.LoopGramCertificate
