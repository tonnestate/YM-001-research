/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.ReferenceTransfer).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# YM-001 D304: transferring D265 through a reference comparison (D271 matching) — what it must contain

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4

Set-up (D271, recovered): actual densities `F_r`, reference `G_r = exp(c r⁴) W_r` with one common
scalar `c`, on the boxes `r ∈ {L, 2L}`, at one bare Wilson coupling. Write
`A_r = log ∫F_r − log ∫W_r` and `a_r = A_r − c|r|` (`|2L| = 16|L|`) for the normalisation part
of the matching; `∫|F_r − G_r| ≤ ε ∫G_r` forces `|∫F_r/∫G_r − 1| ≤ ε`, i.e. a bound on `|a_r|`.

* `YM_TONN_defect_difference`: `16 a_L − a_{2L} = (16 A_L − A_{2L}) = D₄^F − D₄^W`, for every `c`.
* `YM_TONN_transfer_of_matching`: `|a_L|, |a_{2L}| ≤ e ⇒ |D₄^F − D₄^W| ≤ 17 e` (the valid direction).
* `YM_TONN_matching_forces_target`: for every `c`, `|D₄^F − D₄^W| ≤ 17 max(|a_L|, |a_{2L}|)`.
* `YM_TONN_scalar_realises`: conversely some `c` gives `a_L = 0`, `a_{2L} = −(D₄^F − D₄^W)`.
  Together: the normalisation part of any common-scalar matching *is* the target transfer.
* `YM_TONN_maxwell_matching_fails`: if `D₄^F ≥ 0.02192` (free Maxwell, D263-CTRL) and the reference
  satisfies the D265 bound `D₄^W ≤ 27/16384`, then every matching tolerance obeys
  `e > 1/12000`: the D271 matching is false in a model where all group-blind UV comparisons hold.
-/

namespace YM001.YM_TONN_ReferenceTransfer

theorem YM_TONN_defect_difference (AL A2L c V : ℝ) :
    16 * (AL - c * V) - (A2L - c * (16 * V)) = 16 * AL - A2L := by ring

theorem YM_TONN_transfer_of_matching (aL a2L e : ℝ) (hL : |aL| ≤ e) (h2L : |a2L| ≤ e) :
    |16 * aL - a2L| ≤ 17 * e := by
  have h1 := abs_sub (16 * aL) a2L
  rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 16)] at h1
  linarith

theorem YM_TONN_matching_forces_target (AL A2L c V : ℝ) :
    |16 * AL - A2L| ≤ 17 * max |AL - c * V| |A2L - c * (16 * V)| := by
  rw [← YM_TONN_defect_difference AL A2L c V]
  exact YM_TONN_transfer_of_matching _ _ _ (le_max_left _ _) (le_max_right _ _)

theorem YM_TONN_scalar_realises (AL A2L V : ℝ) (hV : V ≠ 0) :
    AL - (AL / V) * V = 0 ∧ A2L - (AL / V) * (16 * V) = -(16 * AL - A2L) := by
  constructor
  · field_simp; ring
  · field_simp; ring

theorem YM_TONN_maxwell_matching_fails (D4F D4W aL a2L e : ℝ)
    (hgap : D4F - D4W = 16 * aL - a2L)
    (hMax : 2192 / 100000 ≤ D4F) (hRef : D4W ≤ 27 / 16384)
    (hL : |aL| ≤ e) (h2L : |a2L| ≤ e) : 1 / 12000 < e := by
  have h := YM_TONN_transfer_of_matching aL a2L e hL h2L
  rw [← hgap] at h
  have := le_abs_self (D4F - D4W)
  linarith

end YM001.YM_TONN_ReferenceTransfer

#print axioms YM001.YM_TONN_ReferenceTransfer.YM_TONN_matching_forces_target
#print axioms YM001.YM_TONN_ReferenceTransfer.YM_TONN_scalar_realises
#print axioms YM001.YM_TONN_ReferenceTransfer.YM_TONN_maxwell_matching_fails
