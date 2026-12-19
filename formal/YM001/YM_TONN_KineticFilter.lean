/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.KineticFilter).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T121 — Chebyshev filter growth (discarded spectral complement of a degree-d minimax filter),
and the exact Doeblin exponent arithmetic. Standard axioms only.
-/
import Mathlib

namespace YM001.YM_TONN_KineticFilter

/-- Chebyshev polynomials by the three-term recurrence. -/
noncomputable def cheb : ℕ → ℝ → ℝ
  | 0, _ => 1
  | 1, x => x
  | (n + 2), x => 2 * x * cheb (n + 1) x - cheb n x

/-- Closed form for x ≥ 1: T_n(x) = (aⁿ + bⁿ)/2 with a = x + √(x²−1), b = x − √(x²−1). -/
theorem YM_TONN_cheb_closed (x : ℝ) (hx : 1 ≤ x) (n : ℕ) :
    cheb n x = ((x + Real.sqrt (x ^ 2 - 1)) ^ n + (x - Real.sqrt (x ^ 2 - 1)) ^ n) / 2 := by
  set s := Real.sqrt (x ^ 2 - 1)
  have hs : s ^ 2 = x ^ 2 - 1 := Real.sq_sqrt (by nlinarith)
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [cheb]
    | 1, _ => simp [cheb]
    | (k + 2), ih =>
      rw [cheb, ih (k + 1) (by omega), ih k (by omega)]
      have ea : (x + s) ^ 2 = 2 * x * (x + s) - 1 := by nlinarith
      have eb : (x - s) ^ 2 = 2 * x * (x - s) - 1 := by nlinarith
      have h1 : (x + s) ^ (k + 2) = (x + s) ^ k * (x + s) ^ 2 := by ring
      have h2 : (x - s) ^ (k + 2) = (x - s) ^ k * (x - s) ^ 2 := by ring
      rw [h1, h2, ea, eb]; ring

/-- Growth outside [−1,1]: T_n(x) ≥ (x + √(x²−1))ⁿ / 2 for x ≥ 1. Hence a degree-d filter
    p = T_d(ℓ)/T_d(ℓ(1)) has |p| ≤ 2 (x+√(x²−1))^{−d} on the discarded window. -/
theorem YM_TONN_cheb_growth (x : ℝ) (hx : 1 ≤ x) (n : ℕ) :
    (x + Real.sqrt (x ^ 2 - 1)) ^ n / 2 ≤ cheb n x := by
  rw [YM_TONN_cheb_closed x hx n]
  have hs : Real.sqrt (x ^ 2 - 1) ≤ x := by
    rw [Real.sqrt_le_left (by linarith)]; nlinarith
  have : 0 ≤ (x - Real.sqrt (x ^ 2 - 1)) ^ n := pow_nonneg (by linarith) n
  linarith

/-- With x = 1 + u, u ≥ 0: x + √(x²−1) ≥ 1 + √(2u). -/
theorem YM_TONN_base_lower (u : ℝ) (hu : 0 ≤ u) :
    1 + Real.sqrt (2 * u) ≤ (1 + u) + Real.sqrt ((1 + u) ^ 2 - 1) := by
  have : Real.sqrt (2 * u) ≤ Real.sqrt ((1 + u) ^ 2 - 1) :=
    Real.sqrt_le_sqrt (by nlinarith)
  linarith

/-- Doeblin exponent for the temporal-gauge Wilson kernel in 3 spatial dimensions:
    2β(N_l + N_p) with N_l = N_p = 3L³ equals 12βL³. -/
theorem YM_TONN_doeblin_exponent (β L : ℝ) : 2 * β * (3 * L ^ 3 + 3 * L ^ 3) = 12 * β * L ^ 3 := by ring

#print axioms YM_TONN_cheb_closed
#print axioms YM_TONN_cheb_growth
#print axioms YM_TONN_base_lower
#print axioms YM_TONN_doeblin_exponent

end YM001.YM_TONN_KineticFilter
