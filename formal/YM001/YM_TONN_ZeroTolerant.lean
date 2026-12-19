/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.ZeroTolerant).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# D30.2 (final real step): zero-tolerant amplification

At the real point β_*: Δ = M^D log Z_n − log Z_{Mn} = log (Y_n^{M^D} / Y_{Mn}) with Y_{Mn} ≥ 1 (D23.1: E ≥ 0)
and H = Y_n^{M^D} − Y_{Mn}. If |H| ≤ 1/2 then |Δ| ≤ 2|H|. (The Schwarz/Green-function bound on |H| is the
analytic part, not formalised here.)
-/

namespace YM001.YM_TONN_ZeroTolerant

/-- |log(1 + x)| ≤ 2|x| for |x| ≤ 1/2. -/
theorem YM_TONN_abs_log_one_add_le {x : ℝ} (hx : |x| ≤ 1 / 2) : |Real.log (1 + x)| ≤ 2 * |x| := by
  have hx1 : -(1/2 : ℝ) ≤ x := by linarith [neg_abs_le x]
  have hx2 : x ≤ 1/2 := by linarith [le_abs_self x]
  have hpos : 0 < 1 + x := by linarith
  rw [abs_le]
  constructor
  · -- lower: log(1+x) ≥ 1 - 1/(1+x) = x/(1+x) ≥ -2|x|
    have h := Real.one_sub_inv_le_log_of_pos hpos
    have : 1 - (1 + x)⁻¹ = x / (1 + x) := by field_simp; ring
    rw [this] at h
    have hb : -(2 * |x|) ≤ x / (1 + x) := by
      rw [le_div_iff₀ hpos]
      rcases le_or_gt 0 x with h0 | h0
      · rw [abs_of_nonneg h0]; nlinarith
      · rw [abs_of_neg h0]; nlinarith
    linarith
  · -- upper: log(1+x) ≤ x ≤ 2|x|
    have h := Real.log_le_sub_one_of_pos hpos
    linarith [le_abs_self x, abs_nonneg x]

/-- Zero-tolerant final step: with A = Y_n^{M^D} > 0, B = Y_{Mn} ≥ 1 and |A − B| ≤ 1/2,
    the defect log(A/B) is bounded by 2|A − B|. -/
theorem YM_TONN_defect_le_two_H {A B : ℝ} (_hA : 0 < A) (hB : 1 ≤ B) (hH : |A - B| ≤ 1 / 2) :
    |Real.log (A / B)| ≤ 2 * |A - B| := by
  have hBpos : 0 < B := by linarith
  have hx : |(A - B) / B| ≤ 1 / 2 := by
    rw [abs_div, abs_of_pos hBpos, div_le_iff₀ hBpos]; nlinarith [abs_nonneg (A - B)]
  have heq : A / B = 1 + (A - B) / B := by field_simp; ring
  rw [heq]
  calc |Real.log (1 + (A - B) / B)| ≤ 2 * |(A - B) / B| := YM_TONN_abs_log_one_add_le hx
    _ ≤ 2 * |A - B| := by
      rw [abs_div, abs_of_pos hBpos]
      have : |A - B| / B ≤ |A - B| := div_le_self (abs_nonneg _) hB
      linarith

/-- D29.1 prefactor: D · C(D−1, 2) = 12 for D = 4 and 3 for D = 3. -/
theorem YM_TONN_tube_count_4 : 4 * Nat.choose 3 2 = 12 := by decide
theorem YM_TONN_tube_count_3 : 3 * Nat.choose 2 2 = 3 := by decide

end YM001.YM_TONN_ZeroTolerant
