/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.PhaseCollapse).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# YM-RECON-001 D19(i) — phase YM_TONN_collapse core

If the mixture clusters, then for every word F the one-point values A_i = ⟨F⟩_i of the phases satisfy
∫ |A|² dμ = |∫ A dμ|² (D19 proof). With μ a probability measure of full support on a compact
character space and A continuous (source fields `fullSupport`, `CompactSpace`, `characterContinuity`),
A is constant everywhere — in particular at the selected character.
-/

open MeasureTheory

namespace YM001.YM_TONN_PhaseCollapse

theorem YM_TONN_collapse {X : Type*} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [OpensMeasurableSpace X] (μ : Measure X) [IsProbabilityMeasure μ] [μ.IsOpenPosMeasure]
    (A : X → ℝ) (hA : Continuous A)
    (hv : ∫ x, A x ^ 2 ∂μ = (∫ x, A x ∂μ) ^ 2) :
    ∀ x, A x = ∫ y, A y ∂μ := by
  set m := ∫ y, A y ∂μ with hm
  have hcont : Continuous fun x => (A x - m) ^ 2 := (hA.sub continuous_const).pow 2
  have hint : ∀ {g : X → ℝ}, Continuous g → Integrable g μ := fun hg =>
    hg.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hA2 : Integrable (fun x => A x ^ 2) μ := hint (hA.pow 2)
  have hA1 : Integrable A μ := hint hA
  -- variance identity
  have hvar : ∫ x, (A x - m) ^ 2 ∂μ = 0 := by
    have e : (fun x => (A x - m) ^ 2) = fun x => A x ^ 2 - (2 * m) * A x + m ^ 2 := by
      funext x; ring
    rw [e, integral_add (f := fun x => A x ^ 2 - 2 * m * A x) (g := fun _ => m ^ 2)
        (hA2.sub (hA1.const_mul _)) (integrable_const _),
      integral_sub (f := fun x => A x ^ 2) (g := fun x => 2 * m * A x) hA2 (hA1.const_mul _),
      integral_const_mul, integral_const, hv]
    simp [hm]; ring
  have hae : (fun x => (A x - m) ^ 2) =ᵐ[μ] 0 :=
    (integral_eq_zero_iff_of_nonneg (fun x => sq_nonneg _) (hint hcont)).mp hvar
  have hzero : (fun x => (A x - m) ^ 2) = 0 :=
    Continuous.ae_eq_iff_eq μ hcont continuous_const |>.mp hae
  intro x
  have := congrFun hzero x
  simp only [Pi.zero_apply, pow_eq_zero_iff (two_ne_zero), sub_eq_zero] at this
  exact this

end YM001.YM_TONN_PhaseCollapse
