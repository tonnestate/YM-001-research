import Mathlib

namespace YM001.D271

theorem D271_residual_budget :
    (1728 : ℚ) * 8^4 / 2^32 = 27 / 16384 := by
  norm_num

theorem D271_total_budget :
    (27 : ℚ) / 16384
      + 1 / 320
      + 16 / 12000
      + 1 / 11999
      = 456310483 / 73721856000 := by
  norm_num

theorem D271_positive_margin :
    (1 : ℚ) / 160
      - 456310483 / 73721856000
      = 4451117 / 73721856000 := by
  norm_num

theorem D271_strict_entry_budget :
    (27 : ℚ) / 16384
      + 1 / 320
      + 16 / 12000
      + 1 / 11999
      < 1 / 160 := by
  norm_num

#print axioms D271_residual_budget
#print axioms D271_total_budget
#print axioms D271_positive_margin
#print axioms D271_strict_entry_budget

end YM001.D271
