/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.D123ProperTime).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-- D123: c_n > 0 for n ≥ 2, i.e. 4^n > 11n/3 + 1/(2n+1); sufficient: 11n + 3 < 3·4^n. -/
theorem YM_TONN_d123_coeff_pos (n : ℕ) (hn : 2 ≤ n) : 11 * n + 3 < 3 * 4 ^ n := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ k hk ih => rw [pow_succ]; omega

/-- D123: geometric majorant (2/3)/(1 − 2/15) = 10/13 and the error constant (10/13)/16 = 5/104. -/
theorem YM_TONN_d123_consts : (2/3 : ℚ) / (1 - 2/15) = 10/13 ∧ (10/13 : ℚ) / 16 = 5/104 := by norm_num

/-- D122: Taylor coefficients of x·cosh(2x)/sinh(x) − 1: 2 − 1/6 = 11/6, 2/3 − 1/3 + 7/360 = 127/360. -/
theorem YM_TONN_d122_coeffs : (2:ℚ) - 1/6 = 11/6 ∧ (2/3:ℚ) - 2/6 + 7/360 = 127/360 := by norm_num

#print axioms YM_TONN_d123_coeff_pos
#print axioms YM_TONN_d123_consts
