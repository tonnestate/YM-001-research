/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.D271Budget).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

namespace YM001.YM_TONN_D271

theorem YM_TONN_D271_residual_budget :
    (1728 : ℚ) * 8^4 / 2^32 = 27 / 16384 := by
  norm_num

theorem YM_TONN_D271_total_budget :
    (27 : ℚ) / 16384
      + 1 / 320
      + 16 / 12000
      + 1 / 11999
      = 456310483 / 73721856000 := by
  norm_num

theorem YM_TONN_D271_positive_margin :
    (1 : ℚ) / 160
      - 456310483 / 73721856000
      = 4451117 / 73721856000 := by
  norm_num

theorem YM_TONN_D271_strict_entry_budget :
    (27 : ℚ) / 16384
      + 1 / 320
      + 16 / 12000
      + 1 / 11999
      < 1 / 160 := by
  norm_num

#print axioms YM_TONN_D271_residual_budget
#print axioms YM_TONN_D271_total_budget
#print axioms YM_TONN_D271_positive_margin
#print axioms YM_TONN_D271_strict_entry_budget

end YM001.YM_TONN_D271
