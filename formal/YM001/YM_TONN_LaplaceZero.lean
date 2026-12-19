/-
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Behandlung von t = 0 in (hint, hOS) von `YM_TONN_TheoremA_WilsonHT`.

* `YM_TONN_laplace_rightCont`: hint ∧ hOS ⇒ S ist in 0 rechtsstetig. Kein Spektralmassenverlust nach E → ∞
  ist also eine *notwendige* Folge der Prämissen, keine zusätzlich auferlegte Bedingung.
* `YM_TONN_laplace_zero_of_pos`: hint, hOS für t > 0 und Rechtsstetigkeit von S in 0 ⇒ hOS bei t = 0.

Damit ist der Inhalt von hOS bei t = 0 genau die Rechtsstetigkeit des Grenzkorrelators in 0. No `sorry`.
-/
import Mathlib

open Real Filter Topology MeasureTheory Set

namespace YM001.YM_TONN_LaplaceZero

variable {ν : Measure ℝ} [IsFiniteMeasure ν]

/-- Dominierte Konvergenz: ∫ e^{−tx} dν → ν(ℝ) für t ↓ 0, falls e^{−x} integrierbar ist. -/
theorem tendsto_laplace_zero (h1 : Integrable (fun x => exp (-(1 * x))) ν) :
    Tendsto (fun t => ∫ x, exp (-(t * x)) ∂ν) (𝓝[>] 0) (𝓝 (∫ x, exp (-(0 * x)) ∂ν)) := by
  have hb : Integrable (fun x => (1 : ℝ) + exp (-(1 * x))) ν := (integrable_const 1).add h1
  refine tendsto_integral_filter_of_dominated_convergence (fun x => 1 + exp (-(1 * x))) ?_ ?_ hb ?_
  · exact Eventually.of_forall fun t => (by fun_prop : Continuous fun x => exp (-(t * x))).aestronglyMeasurable
  · filter_upwards [Ioo_mem_nhdsGT (show (0 : ℝ) < 1 by norm_num)] with t ht
    refine Eventually.of_forall fun x => ?_
    rw [Real.norm_eq_abs, abs_of_pos (exp_pos _)]
    rcases le_total 0 x with hx | hx
    · have : exp (-(t * x)) ≤ 1 := exp_le_one_iff.2 (by nlinarith [ht.1])
      linarith [exp_pos (-(1 * x))]
    · have : exp (-(t * x)) ≤ exp (-(1 * x)) := exp_le_exp.2 (by nlinarith [ht.2])
      linarith
  · refine Eventually.of_forall fun x => ?_
    exact ((by fun_prop : Continuous fun t : ℝ => exp (-(t * x))).tendsto 0).mono_left nhdsWithin_le_nhds

/-- **hint ∧ hOS ⇒ S rechtsstetig in 0** (kein Massenverlust). -/
theorem YM_TONN_laplace_rightCont (S : ℝ → ℝ)
    (hint : ∀ t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) ν)
    (hOS : ∀ t, 0 ≤ t → S t = ∫ x, exp (-(t * x)) ∂ν) :
    Tendsto S (𝓝[>] 0) (𝓝 (S 0)) := by
  rw [hOS 0 le_rfl]
  refine (tendsto_laplace_zero (hint 1 zero_le_one)).congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t ht using (hOS t (le_of_lt ht)).symm

/-- **hOS bei t = 0 aus t > 0 und Rechtsstetigkeit.** -/
theorem YM_TONN_laplace_zero_of_pos (S : ℝ → ℝ)
    (h1 : Integrable (fun x => exp (-(1 * x))) ν)
    (hpos : ∀ t, 0 < t → S t = ∫ x, exp (-(t * x)) ∂ν)
    (hrc : Tendsto S (𝓝[>] 0) (𝓝 (S 0))) :
    S 0 = ∫ x, exp (-(0 * x)) ∂ν := by
  refine tendsto_nhds_unique hrc ((tendsto_laplace_zero h1).congr' ?_)
  filter_upwards [self_mem_nhdsWithin] with t ht using (hpos t ht).symm

end YM001.YM_TONN_LaplaceZero
