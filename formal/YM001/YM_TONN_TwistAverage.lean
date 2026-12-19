/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.TwistAverage).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# D24: H_start forces every temporal-twist ratio close to one

`r k = Z_k / Z` (temporal 't Hooft twist k ∈ Z(G)³, Re r k ≤ 1 since |Tr(Ω T^n)| ≤ Tr T^n),
`N3 = |Z(G)|³`. Fourier: Z_{e=0} = (1/N3) Σ_k Z_k, and X ≥ log (Z / Z_{e=0}) = −log(avg r).
If X ≤ η then avg r ≥ e^{−η}, and every single defect 1 − r k is at most N3 (1 − e^{−η}).
-/

namespace YM001.YM_TONN_TwistAverage

open Finset

theorem YM_TONN_each_defect_small {κ : Type*} [Fintype κ] (r : κ → ℝ) (hr : ∀ k, r k ≤ 1) (η : ℝ)
    (havg : Real.exp (-η) ≤ (∑ k, r k) / Fintype.card κ) (hne : 0 < Fintype.card κ) (k₀ : κ) :
    1 - r k₀ ≤ Fintype.card κ * (1 - Real.exp (-η)) := by
  have hc : (0 : ℝ) < Fintype.card κ := by exact_mod_cast hne
  have h1 : Fintype.card κ * Real.exp (-η) ≤ ∑ k, r k := by
    rw [le_div_iff₀ hc] at havg; linarith
  have h2 : ∑ k, (1 - r k) = Fintype.card κ - ∑ k, r k := by
    rw [sum_sub_distrib]; simp
  have h3 : 1 - r k₀ ≤ ∑ k, (1 - r k) :=
    single_le_sum (f := fun k => 1 - r k) (fun k _ => by linarith [hr k]) (mem_univ k₀)
  nlinarith

theorem YM_TONN_avg_of_pressure (Z Z0 η : ℝ) (hZ0 : 0 < Z0) (hZ : Z0 ≤ Z)
    (hX : Real.log (Z / Z0) ≤ η) : Real.exp (-η) ≤ Z0 / Z := by
  have hZp : 0 < Z := lt_of_lt_of_le hZ0 hZ
  have h := Real.exp_le_exp.mpr hX
  rw [Real.exp_log (div_pos hZp hZ0)] at h
  rw [Real.exp_neg, inv_le_comm₀ (Real.exp_pos η) (div_pos hZ0 hZp), inv_div]
  exact h

end YM001.YM_TONN_TwistAverage

#print axioms YM001.YM_TONN_TwistAverage.YM_TONN_each_defect_small
#print axioms YM001.YM_TONN_TwistAverage.YM_TONN_avg_of_pressure
