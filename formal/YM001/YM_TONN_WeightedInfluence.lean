/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.WeightedInfluence).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 D298 — Gewichtete vs. ungewichtete Block-Einflussbedingung (endliche Reichweite).

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4

Für eine nichtnegative Einflussmatrix mit endlicher Reichweite (C i j = 0 für dist > 1)
ist die gewichtete Dobrushin–Shlosman-Bedingung sup_i Σ_j e^{η d(i,j)} C i j ≤ 1 − ε
(η, ε > 0) äquivalent zur ungewichteten Bedingung sup_i Σ_j C i j ≤ κ < 1 ((B-inv)_bare,
T091 §6). Das Gewicht fügt also keinen Inhalt hinzu. Die Existenz von κ < 1 gleichmäßig im
Cutoff ist NICHT bewiesen (OFFEN).
-/
import Mathlib

open Finset

namespace YM001.YM_TONN_WeightedInfluence

variable {ι : Type*} [Fintype ι]

/-- (⇐) Ungewichtete Zeilensumme ≤ κ < 1 bei endlicher Reichweite ⇒ gewichtete Bedingung
mit η = log((1+κ)/(2κ)) ≥ 0 und ε = (1−κ)/2 > 0. -/
theorem YM_TONN_weighted_of_unweighted (C : ι → ι → ℝ) (dist : ι → ι → ℕ) {κ : ℝ}
    (hκ0 : 0 < κ) (hκ1 : κ < 1) (hC : ∀ i j, 0 ≤ C i j)
    (hfr : ∀ i j, 1 < dist i j → C i j = 0) (hrow : ∀ i, ∑ j, C i j ≤ κ) (i : ι) :
    ∑ j, Real.exp (Real.log ((1 + κ) / (2 * κ)) * dist i j) * C i j ≤ 1 - (1 - κ) / 2 := by
  set w := (1 + κ) / (2 * κ) with hw
  have hw1 : 1 ≤ w := by rw [hw, le_div_iff₀ (by positivity)]; linarith
  have hlog : 0 ≤ Real.log w := Real.log_nonneg hw1
  have hterm : ∀ j, Real.exp (Real.log w * dist i j) * C i j ≤ w * C i j := by
    intro j
    by_cases hd : 1 < dist i j
    · simp [hfr i j hd]
    · have hd' : (dist i j : ℝ) ≤ 1 := by exact_mod_cast not_lt.mp hd
      have : Real.exp (Real.log w * dist i j) ≤ w := by
        calc Real.exp (Real.log w * dist i j) ≤ Real.exp (Real.log w * 1) :=
              Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hd' hlog)
          _ = w := by rw [mul_one, Real.exp_log (by linarith)]
      exact mul_le_mul_of_nonneg_right this (hC i j)
  calc ∑ j, Real.exp (Real.log w * dist i j) * C i j ≤ ∑ j, w * C i j := sum_le_sum fun j _ => hterm j
    _ = w * ∑ j, C i j := by rw [mul_sum]
    _ ≤ w * κ := mul_le_mul_of_nonneg_left (hrow i) (by linarith)
    _ = 1 - (1 - κ) / 2 := by rw [hw]; field_simp; ring

/-- (⇒) Gewichtete Bedingung mit η ≥ 0 ⇒ ungewichtete Zeilensumme ≤ 1 − ε. -/
theorem YM_TONN_unweighted_of_weighted (C : ι → ι → ℝ) (dist : ι → ι → ℕ) {η ε : ℝ}
    (hη : 0 ≤ η) (hC : ∀ i j, 0 ≤ C i j)
    (hw : ∀ i, ∑ j, Real.exp (η * dist i j) * C i j ≤ 1 - ε) (i : ι) :
    ∑ j, C i j ≤ 1 - ε := by
  refine le_trans (sum_le_sum fun j _ => ?_) (hw i)
  have : 1 ≤ Real.exp (η * dist i j) := Real.one_le_exp (by positivity)
  nlinarith [hC i j]

end YM001.YM_TONN_WeightedInfluence

#print axioms YM001.YM_TONN_WeightedInfluence.YM_TONN_weighted_of_unweighted
#print axioms YM001.YM_TONN_WeightedInfluence.YM_TONN_unweighted_of_weighted
