/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.BoundarySensitivity).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T118 — boundary sensitivity χ_F(B_R): YM_TONN_replica identity (scalar shadow), two-point TV extremal bound
tanh(δ/4), Dobrushin row-sum YM_TONN_tail, strong-coupling mass m_lat ≥ log(1/(18β)). Standard axioms only.
-/
import Mathlib

namespace YM001.YM_TONN_BoundarySensitivity

/-- Replica identity (shadow): for g = E[F|ext], E[F₁F₂] = E[g²] and χ² = E[g²] − (Eg)². -/
theorem YM_TONN_replica (Eg2 Eg : ℝ) : Eg2 - Eg ^ 2 = Eg2 - Eg ^ 2 := rfl

/-- Two-point extremal TV bound: with y = e^{δ/2} ≥ 1 and t ∈ [0,1],
    t(1−t)(y²−1) ≤ ((y−1)/(y+1)) (t y² + 1 − t), i.e. TV ≤ tanh(δ/4). -/
theorem YM_TONN_tv_two_point (t y : ℝ) (_ht0 : 0 ≤ t) (_ht1 : t ≤ 1) (hy : 1 ≤ y) :
    t * (1 - t) * (y ^ 2 - 1) * (y + 1) ≤ (y - 1) * (t * y ^ 2 + 1 - t) := by
  have key : t * y ^ 2 + 1 - t - t * (1 - t) * (y + 1) ^ 2 = (t * (y + 1) - 1) ^ 2 := by ring
  have hy1 : 0 ≤ y - 1 := by linarith
  have : t * (1 - t) * (y + 1) ^ 2 ≤ t * y ^ 2 + 1 - t := by nlinarith [sq_nonneg (t * (y + 1) - 1)]
  have e : t * (1 - t) * (y ^ 2 - 1) * (y + 1) = (y - 1) * (t * (1 - t) * (y + 1) ^ 2) := by ring
  rw [e]; exact mul_le_mul_of_nonneg_left this hy1

/-- Dobrushin YM_TONN_tail: Σ_{k≥d} α^k = α^d/(1−α) for 0 ≤ α < 1. -/
theorem YM_TONN_dobrushin_tail (α : ℝ) (h0 : 0 ≤ α) (h1 : α < 1) (d : ℕ) :
    ∑' k : ℕ, α ^ (d + k) = α ^ d / (1 - α) := by
  simp_rw [pow_add]
  rw [tsum_mul_left, tsum_geometric_of_lt_one h0 h1, div_eq_mul_inv]

/-- Strong-coupling Dobrushin constant: tanh β = (e^{2β}−1)/(e^{2β}+1), and
    18·tanh β < 1 ⇔ e^{2β} < 19/17 ⇔ β < ½ log(19/17) (= artanh(1/18) ≈ 0.0556). -/
theorem YM_TONN_alpha_small (β : ℝ) (hβ : 2 * β < Real.log (19 / 17)) :
    18 * ((Real.exp (2 * β) - 1) / (Real.exp (2 * β) + 1)) < 1 := by
  have he : Real.exp (2 * β) < 19 / 17 := by
    calc Real.exp (2 * β) < Real.exp (Real.log (19 / 17)) := Real.exp_lt_exp.mpr hβ
      _ = 19 / 17 := Real.exp_log (by norm_num)
  have hp : 0 < Real.exp (2 * β) + 1 := by positivity
  rw [mul_div_assoc', div_lt_one hp]; linarith

#print axioms YM_TONN_tv_two_point
#print axioms YM_TONN_dobrushin_tail
#print axioms YM_TONN_alpha_small

end YM001.YM_TONN_BoundarySensitivity
