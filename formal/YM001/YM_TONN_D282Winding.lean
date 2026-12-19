/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.D282Winding).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

namespace YM001.YM_TONN_D282

/-- A weighted YM_TONN_tail bound turns a cluster expansion supported on sizes at least `n`
    into an exponentially small unweighted YM_TONN_tail. -/
theorem YM_TONN_finite_cluster_tail {ι : Type*} [DecidableEq ι] (C : Finset ι)
    (size : ι → ℝ) (weight : ι → ℝ) (n κ V : ℝ)
    (hn : 0 ≤ n) (hκ : 0 ≤ κ)
    (hs : ∀ i ∈ C, n ≤ size i)
    (hweighted : ∑ i ∈ C, |weight i| * Real.exp (κ * size i) ≤ V) :
    ∑ i ∈ C, |weight i| ≤ V * Real.exp (-κ * n) := by
  have hterm : ∀ i ∈ C,
      |weight i| ≤ (|weight i| * Real.exp (κ * size i)) * Real.exp (-κ * n) := by
    intro i hi
    have hexp : Real.exp (-κ * size i) ≤ Real.exp (-κ * n) :=
      (Real.exp_le_exp).2 (by nlinarith [hs i hi])
    have hpos : 0 ≤ |weight i| * Real.exp (κ * size i) := by positivity
    calc
      |weight i| = (|weight i| * Real.exp (κ * size i)) * Real.exp (-κ * size i) := by
        calc
          |weight i| = |weight i| * Real.exp 0 := by simp
          _ = |weight i| * Real.exp (κ * size i + -κ * size i) := by
            congr 2
            ring
          _ = |weight i| * (Real.exp (κ * size i) * Real.exp (-κ * size i)) := by
            rw [Real.exp_add]
          _ = _ := by ring
      _ ≤ (|weight i| * Real.exp (κ * size i)) * Real.exp (-κ * n) :=
        mul_le_mul_of_nonneg_left hexp hpos
  calc
    ∑ i ∈ C, |weight i| ≤ ∑ i ∈ C,
        (|weight i| * Real.exp (κ * size i)) * Real.exp (-κ * n) := by
          apply Finset.sum_le_sum
          intro i hi
          exact hterm i hi
    _ = (∑ i ∈ C, |weight i| * Real.exp (κ * size i)) * Real.exp (-κ * n) := by
          rw [Finset.sum_mul]
    _ ≤ V * Real.exp (-κ * n) := by
          exact mul_le_mul_of_nonneg_right hweighted (Real.exp_pos _).le

/-- Conditional D282 winding estimate: the small-cluster contribution cancels exactly;
    the two remaining tails have the stated volume-normalized weighted bounds. -/
theorem YM_TONN_winding_defect_bound (n κ R₁ R₂ D : ℝ)
    (hcancel : D = 16 * R₁ - R₂)
    (htail₁ : |R₁| ≤ n ^ 4 * Real.exp (-κ * n))
    (htail₂ : |R₂| ≤ 16 * n ^ 4 * Real.exp (-κ * n)) :
    |D| ≤ 32 * n ^ 4 * Real.exp (-κ * n) := by
  rw [hcancel]
  have hfactor : 0 ≤ n ^ 4 * Real.exp (-κ * n) := by positivity
  calc
    |16 * R₁ - R₂| ≤ |16 * R₁| + |R₂| := abs_sub _ _
    _ = 16 * |R₁| + |R₂| := by rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 16)]
    _ ≤ 16 * (n ^ 4 * Real.exp (-κ * n)) +
        16 * n ^ 4 * Real.exp (-κ * n) := by
          exact add_le_add (mul_le_mul_of_nonneg_left htail₁ (by norm_num)) htail₂
    _ = 32 * n ^ 4 * Real.exp (-κ * n) := by ring

private theorem YM_TONN_base_budget :
    32 * (24 : ℝ) ^ 4 * Real.exp (-(24 : ℝ)) < (121 : ℝ) / 163840 := by
  have he : (27 / 10 : ℝ) < Real.exp 1 := by
    exact lt_trans (by norm_num) Real.exp_one_gt_d9
  have he24 :
      (27 / 10 : ℝ) ^ 24 < Real.exp 24 := by
    calc
      (27 / 10 : ℝ) ^ 24 < Real.exp 1 ^ 24 :=
        (pow_lt_pow_left₀ he (by norm_num) (by norm_num))
      _ = Real.exp 24 := by
        have h := Real.exp_nat_mul (1 : ℝ) 24
        norm_num at h ⊢
  have hr :
      (32 : ℝ) * 24 ^ 4 / (27 / 10 : ℝ) ^ 24
        < (121 : ℝ) / 163840 := by norm_num
  rw [Real.exp_neg]
  have hepos : 0 < Real.exp 24 := Real.exp_pos _
  have hden : 0 < (27 / 10 : ℝ) ^ 24 := by positivity
  have hrecip : (Real.exp 24)⁻¹ <
      ((27 / 10 : ℝ) ^ 24)⁻¹ := by
    exact (inv_lt_inv₀ hepos hden).2 he24
  calc
    32 * 24 ^ 4 * (Real.exp 24)⁻¹ ≤
        32 * 24 ^ 4 * ((27 / 10 : ℝ) ^ 24)⁻¹ := by
          exact mul_le_mul_of_nonneg_left hrecip.le (by positivity)
    _ < 121 / 163840 := by
          simpa [div_eq_mul_inv] using hr

private theorem YM_TONN_decay_step (n : ℕ) (hn : 24 ≤ n) :
    32 * ((n + 1 : ℕ) : ℝ) ^ 4 * Real.exp (-((n + 1 : ℕ) : ℝ)) ≤
      32 * (n : ℝ) ^ 4 * Real.exp (-(n : ℝ)) := by
  have hnR : 24 ≤ (n : ℝ) := by exact_mod_cast hn
  have hn0 : 0 ≤ (n : ℝ) := by positivity
  have hratio : (n : ℝ) + 1 ≤ (25 / 24 : ℝ) * (n : ℝ) := by nlinarith
  have hpow : ((n : ℝ) + 1) ^ 4 ≤ 2 * (n : ℝ) ^ 4 := by
    calc
      ((n : ℝ) + 1) ^ 4 ≤ ((25 / 24 : ℝ) * (n : ℝ)) ^ 4 := by
        gcongr
      _ ≤ 2 * (n : ℝ) ^ 4 := by
        have hconst : (25 / 24 : ℝ) ^ 4 ≤ 2 := by norm_num
        nlinarith [sq_nonneg ((n : ℝ) ^ 2)]
  have hexp : Real.exp (-((n + 1 : ℕ) : ℝ)) =
      Real.exp (-(n : ℝ)) * Real.exp (-1) := by
    rw [show -((n + 1 : ℕ) : ℝ) = -(n : ℝ) + -1 by push_cast; ring]
    exact Real.exp_add _ _
  have hdecay : 2 * Real.exp (-1) ≤ 1 := by
    rw [Real.exp_neg]
    have he : 2 ≤ Real.exp 1 := Real.exp_one_gt_two.le
    exact (div_le_one (Real.exp_pos 1)).2 he
  rw [hexp]
  have hpow' : ((n + 1 : ℕ) : ℝ) ^ 4 ≤ 2 * (n : ℝ) ^ 4 := by
    exact_mod_cast hpow
  have hE : 0 ≤ Real.exp (-(n : ℝ)) := (Real.exp_pos _).le
  calc
    32 * ((n + 1 : ℕ) : ℝ) ^ 4 * (Real.exp (-(n : ℝ)) * Real.exp (-1))
        ≤ 32 * (2 * (n : ℝ) ^ 4) *
          (Real.exp (-(n : ℝ)) * Real.exp (-1)) := by
            gcongr
    _ = (32 * (n : ℝ) ^ 4 * Real.exp (-(n : ℝ))) *
          (2 * Real.exp (-1)) := by ring
    _ ≤ 32 * (n : ℝ) ^ 4 * Real.exp (-(n : ℝ)) := by
          have hbase : 0 ≤ 32 * (n : ℝ) ^ 4 * Real.exp (-(n : ℝ)) := by positivity
          nlinarith [mul_le_mul_of_nonneg_left hdecay hbase]

/-- The D282 numerical YM_TONN_tail is strictly below the allocated per-endpoint budget
    for every integer block count n ≥ 24. -/
theorem YM_TONN_winding_budget (n : ℕ) (hn : 24 ≤ n) :
    32 * (n : ℝ) ^ 4 * Real.exp (-(n : ℝ)) < (121 : ℝ) / 163840 := by
  have hmono : ∀ k : ℕ, 24 ≤ k →
      32 * ((k + 1 : ℕ) : ℝ) ^ 4 * Real.exp (-((k + 1 : ℕ) : ℝ)) ≤
        32 * (k : ℝ) ^ 4 * Real.exp (-(k : ℝ)) := by
    intro k hk
    exact YM_TONN_decay_step k hk
  have hle : 32 * (n : ℝ) ^ 4 * Real.exp (-(n : ℝ)) ≤
      32 * 24 ^ 4 * Real.exp (-(24 : ℝ)) := by
    induction n, hn using Nat.le_induction with
    | base => norm_num
    | @succ k hk ih =>
        simpa using le_trans (hmono k hk) ih
  exact lt_of_le_of_lt hle YM_TONN_base_budget

end YM001.YM_TONN_D282
