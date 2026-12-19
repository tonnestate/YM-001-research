/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.AnchorBound).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# D25: the owner's decoupled YM_TONN_anchor, finite core

`r k = I_{k+1}(β)/I_1(β)` (k ≥ 1) with `0 ≤ r k ≤ q^k` (Amos at ν = 1 plus monotonicity in ν, EXTERN).
* `YM_TONN_tail_le`  : Σ_{k=1}^{K} (r k)^A ≤ q^A/(1 − q^A).
* `YM_TONN_log_le`   : log(1 + s) ≤ −log(1 − x) whenever 0 ≤ s ≤ x/(1 − x), 0 ≤ x < 1.
* `YM_TONN_delta_nonneg` : with L ≥ 0 antitone, M² L(A) − L(M² A) ≥ 0 (so Δ_M ≥ 0).
-/

namespace YM001.YM_TONN_AnchorBound

open Finset

theorem YM_TONN_tail_le (r : ℕ → ℝ) (q : ℝ) (hq0 : 0 ≤ q) (hq1 : q < 1) (A K : ℕ) (hA : 1 ≤ A)
    (hr : ∀ k, 1 ≤ k → 0 ≤ r k ∧ r k ≤ q ^ k) :
    ∑ k ∈ Ico 1 (K + 1), r k ^ A ≤ q ^ A / (1 - q ^ A) := by
  have hx0 : 0 ≤ q ^ A := pow_nonneg hq0 A
  have hx1 : q ^ A < 1 := pow_lt_one₀ hq0 hq1 (by omega)
  calc ∑ k ∈ Ico 1 (K + 1), r k ^ A ≤ ∑ k ∈ Ico 1 (K + 1), (q ^ A) ^ k := by
        refine sum_le_sum fun k hk => ?_
        have hk1 : 1 ≤ k := (mem_Ico.mp hk).1
        obtain ⟨h0, h1⟩ := hr k hk1
        calc r k ^ A ≤ (q ^ k) ^ A := pow_le_pow_left₀ h0 h1 A
          _ = (q ^ A) ^ k := by rw [← pow_mul, ← pow_mul, mul_comm]
    _ ≤ (q ^ A) ^ 1 / (1 - q ^ A) := geom_sum_Ico_le_of_lt_one hx0 hx1
    _ = q ^ A / (1 - q ^ A) := by rw [pow_one]

theorem YM_TONN_log_le (s x : ℝ) (hs : 0 ≤ s) (hx0 : 0 ≤ x) (hx1 : x < 1) (h : s ≤ x / (1 - x)) :
    Real.log (1 + s) ≤ -Real.log (1 - x) := by
  have hpos : 0 < 1 - x := by linarith
  rw [← Real.log_inv]
  apply Real.log_le_log (by linarith)
  have : 1 + x / (1 - x) = (1 - x)⁻¹ := by field_simp; ring
  linarith

theorem YM_TONN_delta_nonneg (L : ℕ → ℝ) (hL : ∀ A, 0 ≤ L A) (hanti : Antitone L) (M A : ℕ) (hM : 1 ≤ M) :
    0 ≤ (M : ℝ) ^ 2 * L A - L (M ^ 2 * A) := by
  have h1 : L (M ^ 2 * A) ≤ L A := hanti (Nat.le_mul_of_pos_left A (by positivity))
  have h2 : (1 : ℝ) ≤ (M : ℝ) ^ 2 := by exact_mod_cast Nat.one_le_pow _ _ hM
  nlinarith [hL A]

end YM001.YM_TONN_AnchorBound

#print axioms YM001.YM_TONN_AnchorBound.YM_TONN_tail_le
#print axioms YM001.YM_TONN_AnchorBound.YM_TONN_log_le
#print axioms YM001.YM_TONN_AnchorBound.YM_TONN_delta_nonneg
