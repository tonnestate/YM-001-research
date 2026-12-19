/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Slice Fubini for product Haar measures (transfer factorisation, measure-theoretic part)

* `YM_TONN_mp_curry`: the product measure on `ι × κ → α` is the iterated product measure
  (currying is measure preserving); not in Mathlib 4.35.
* `YM_TONN_integral_slices`: integrating the temporal links of every slice,
  `∫ Π_t f_t(u_t, w_t, u_{t+1}) d(ν⊗η)^ℓ = ∫ Π_t (∫ f_t(u_t, w, u_{t+1}) dη(w)) dν^ℓ`.
No `sorry`, no axioms.
-/
import Mathlib

open MeasureTheory Set

namespace YM001.YM_TONN_SliceFubini

theorem YM_TONN_mp_curry (ι κ : Type*) [Fintype ι] [Fintype κ] {α : Type*} [MeasurableSpace α]
    (μ : Measure α) [SigmaFinite μ] :
    MeasurePreserving (MeasurableEquiv.curry ι κ α) (Measure.pi fun _ : ι × κ => μ)
      (Measure.pi fun _ : ι => Measure.pi fun _ : κ => μ) := by
  refine ⟨(MeasurableEquiv.curry ι κ α).measurable, ?_⟩
  have h : Measure.pi (fun _ : ι × κ => μ) =
      (Measure.pi fun _ : ι => Measure.pi fun _ : κ => μ).map (MeasurableEquiv.curry ι κ α).symm := by
    refine Measure.pi_eq fun s hs => ?_
    rw [MeasurableEquiv.map_apply]
    have hpre : (MeasurableEquiv.curry ι κ α).symm ⁻¹' univ.pi s =
        univ.pi fun i => univ.pi fun k => s (i, k) := by
      ext x; simp [MeasurableEquiv.curry, Equiv.curry]
    rw [hpre, Measure.pi_pi]
    simp_rw [Measure.pi_pi]
    rw [← Finset.prod_product', Finset.univ_product_univ]
  rw [h, Measure.map_map (MeasurableEquiv.curry ι κ α).measurable
    (MeasurableEquiv.curry ι κ α).symm.measurable]
  simp

theorem YM_TONN_integral_slices {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (ν : Measure X) (η : Measure Y) [IsProbabilityMeasure ν] [IsProbabilityMeasure η]
    (ℓ : ℕ) [NeZero ℓ] (f : X → Y → X → ℝ)
    (hf : Measurable fun p : X × Y × X => f p.1 p.2.1 p.2.2) (C : ℝ)
    (hC : ∀ a b c, |f a b c| ≤ C) :
    ∫ y, ∏ t : Fin ℓ, f (y t).1 (y t).2 (y (t + 1)).1 ∂(Measure.pi fun _ => ν.prod η) =
      ∫ u, ∏ t : Fin ℓ, (∫ w, f (u t) w (u (t + 1)) ∂η) ∂(Measure.pi fun _ => ν) := by
  have hC0 : 0 ≤ C := by
    have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
    have hY : Nonempty Y := nonempty_of_isProbabilityMeasure η
    exact (abs_nonneg _).trans (hC (Classical.arbitrary X) (Classical.arbitrary Y)
      (Classical.arbitrary X))
  have mp := measurePreserving_arrowProdEquivProdArrow X Y (Fin ℓ) (fun _ => ν) (fun _ => η)
  let G : (Fin ℓ → X) × (Fin ℓ → Y) → ℝ := fun p => ∏ t, f (p.1 t) (p.2 t) (p.1 (t + 1))
  have h1 : ∫ y, ∏ t : Fin ℓ, f (y t).1 (y t).2 (y (t + 1)).1 ∂(Measure.pi fun _ => ν.prod η) =
      ∫ p, G p ∂((Measure.pi fun _ => ν).prod (Measure.pi fun _ => η)) :=
    mp.integral_comp' G
  have hGm : Measurable G := by
    refine Finset.measurable_prod _ fun t _ => ?_
    have hm : Measurable fun p : (Fin ℓ → X) × (Fin ℓ → Y) => (p.1 t, p.2 t, p.1 (t + 1)) :=
      ((measurable_pi_apply t).comp measurable_fst).prodMk
        (((measurable_pi_apply t).comp measurable_snd).prodMk
          ((measurable_pi_apply (t + 1)).comp measurable_fst))
    exact hf.comp hm
  have hGi : Integrable G ((Measure.pi fun _ => ν).prod (Measure.pi fun _ => η)) := by
    refine Integrable.of_bound hGm.aestronglyMeasurable (C ^ ℓ)
      (Filter.Eventually.of_forall fun p => ?_)
    simp only [G, norm_prod]
    calc ∏ t, ‖f (p.1 t) (p.2 t) (p.1 (t + 1))‖ ≤ ∏ _t : Fin ℓ, C :=
          Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun t _ => by
            rw [Real.norm_eq_abs]; exact hC _ _ _
      _ = C ^ ℓ := by simp
  rw [h1, integral_prod G hGi]
  refine integral_congr_ae (Filter.Eventually.of_forall fun u => ?_)
  exact integral_fintype_prod_eq_prod (f := fun t w => f (u t) w (u (t + 1)))

end YM001.YM_TONN_SliceFubini
