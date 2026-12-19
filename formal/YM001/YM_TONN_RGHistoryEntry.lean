/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.RGHistoryEntry).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# YM-001 D303: the OpenAI RG history against the entry YM_TONN_chain D248 → D252 → D265 → D271 → D285

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4

The source facts are quoted by hand from the OpenAI repository (`YM/RG/History.lean`), not imported:
- `Conv.band`: `β N p m ∈ [hatBeta m / 2, 2 hatBeta m]` at every level `m ≤ N` of a `Selected` history;
- `Fits.delayed`: `1 < hatBeta m` for every `m`;
- `partition_eq`: `∫ eval(N,p,m) d prior = partition (side N p) (β N p N)` under `Selected`.
The Wilson normalisation is the same as in D265: the bare weight is `exp(-β Σ (1 - Re tr U/N))`.

1. `YM_TONN_level_coupling_gt_half` / `YM_TONN_no_strong_coupling_level`: every level of every `Selected` history has
   `β > 1/2`. D265-SC (`β ≤ 43/100000`) therefore applies at no level.
2. `YM_TONN_exact_entry_of_histories`: if the two volumes carry histories whose level-0 integrals equal the
   Wilson partition functions at a common bare coupling (as `partition_eq` gives), the entry
   condition for Wilson holds with `B_UV = 0` exactly when the level-0 full-density defect is
   below `1/160`. No volume comparison of the four density components is needed for this identity.
-/

namespace YM001.YM_TONN_RGHistoryEntry

theorem YM_TONN_level_coupling_gt_half (β hatβ : ℝ) (hband : hatβ / 2 ≤ β) (hdel : 1 < hatβ) :
    1 / 2 < β := by linarith

theorem YM_TONN_no_strong_coupling_level (β hatβ βsc : ℝ) (hband : hatβ / 2 ≤ β) (hdel : 1 < hatβ)
    (hsc : βsc ≤ 1 / 2) : ¬ β ≤ βsc := by
  have := YM_TONN_level_coupling_gt_half β hatβ hband hdel
  intro h; linarith

/-- D265-SC threshold `43/100000` is excluded at every level. -/
theorem YM_TONN_D265_inapplicable (β hatβ : ℝ) (hband : hatβ / 2 ≤ β) (hdel : 1 < hatβ) :
    ¬ β ≤ 43 / 100000 :=
  YM_TONN_no_strong_coupling_level β hatβ _ hband hdel (by norm_num)

/-- Exact identification with the full effective densities: `ZL, Z2L` Wilson partition
functions at one bare coupling, `IL, I2L` the level-0 integrals of the complete densities
`exp(v|Λ| - P - A)·G` of the two histories. -/
theorem YM_TONN_exact_entry_of_histories (ZL Z2L IL I2L : ℝ)
    (hL : IL = ZL) (h2L : I2L = Z2L) :
    (16 * Real.log ZL - Real.log Z2L + 0 < 1 / 160) ↔
      (16 * Real.log IL - Real.log I2L < 1 / 160) := by
  subst hL; subst h2L; constructor <;> intro h <;> linarith

end YM001.YM_TONN_RGHistoryEntry

#print axioms YM001.YM_TONN_RGHistoryEntry.YM_TONN_D265_inapplicable
#print axioms YM001.YM_TONN_RGHistoryEntry.YM_TONN_exact_entry_of_histories
