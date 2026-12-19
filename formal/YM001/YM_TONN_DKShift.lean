/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Translations are continuous in the test-function space `𝓓_K` (input `hg` of `herr`)

For a test function `f ∈ 𝓓_{K'}` and a compact `K` containing the `r`-neighbourhood of `K'`,
the translates `f(· − δ)` (`‖δ‖ ≤ r`) lie in `𝓓_K`, and `f(· − δ_N) → f` in `𝓓_K` whenever
`δ_N → 0`: every derivative moves by at most `‖δ_N‖ · sup ‖D^{i+1} f‖` (mean value theorem).
This is the convergence `g_N → g` of the shifted test functions in `herr` (lattice time shift
`δ_N = t − a_N⌊t/a_N⌋ ∈ [0, a_N)`). No `sorry`, no axioms.
-/
import Mathlib

open Filter Topology Set TopologicalSpace
open scoped Distributions

namespace YM001.YM_TONN_DKShift

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {K K' : Compacts V} {r : ℝ}

/-- Translate of a test function, as an element of `𝓓_K` (`0` if the shift is too large). -/
noncomputable def shiftD (hKK : ∀ x ∈ (K' : Set V), ∀ δ : V, ‖δ‖ ≤ r → x + δ ∈ K)
    (f : 𝓓_{K'}(V, ℝ)) (δ : V) : 𝓓_{K}(V, ℝ) :=
  if hδ : ‖δ‖ ≤ r then
    ContDiffMapSupportedIn.of_support_subset (f.contDiff.comp (contDiff_id.sub contDiff_const))
      (by
        intro x hx
        have h1 : x - δ ∈ (K' : Set V) := f.support_subset (show x - δ ∈ Function.support f from hx)
        simpa using hKK _ h1 δ hδ)
  else 0

variable (hKK : ∀ x ∈ (K' : Set V), ∀ δ : V, ‖δ‖ ≤ r → x + δ ∈ K)

lemma coe_shiftD (f : 𝓓_{K'}(V, ℝ)) {δ : V} (hδ : ‖δ‖ ≤ r) :
    (shiftD hKK f δ : V → ℝ) = fun x => f (x - δ) := by
  rw [shiftD, dif_pos hδ]
  rfl

/-- **Translation continuity in `𝓓_K`.** -/
theorem YM_TONN_tendsto_shiftD (hr : 0 < r) (f : 𝓓_{K'}(V, ℝ)) {δ : ℕ → V}
    (hδ : Tendsto δ atTop (𝓝 0)) :
    Tendsto (fun N => shiftD hKK f (δ N)) atTop (𝓝 (shiftD hKK f 0)) := by
  rw [(ContDiffMapSupportedIn.withSeminorms ℝ V ℝ ⊤ K).tendsto_nhds]
  intro i ε hε
  obtain ⟨C, hC⟩ := f.bounded_iteratedFDeriv (i := i + 1) le_top
  set C' := max C 1
  have hC'pos : 0 < C' := lt_of_lt_of_le one_pos (le_max_right _ _)
  have h0 : ‖(0 : V)‖ ≤ r := by simpa using hr.le
  have hn : Tendsto (fun N => ‖δ N‖) atTop (𝓝 0) := by simpa using hδ.norm
  have hev : ∀ᶠ N in atTop, ‖δ N‖ < ε / (2 * C') := hn.eventually (gt_mem_nhds (by positivity))
  have hδr : ∀ᶠ N in atTop, ‖δ N‖ ≤ r := hn.eventually (ge_mem_nhds hr)
  filter_upwards [hev, hδr] with N hN hNr
  have hpos : 0 ≤ C' * ‖δ N‖ := by positivity
  refine lt_of_le_of_lt ((ContDiffMapSupportedIn.seminorm_top_le_iff ℝ hpos i _).2 fun x _ => ?_) ?_
  · have hsub : ((shiftD hKK f (δ N) - shiftD hKK f 0 : 𝓓_{K}(V, ℝ)) : V → ℝ) =
        fun y => f (y - δ N) - f (y - 0) := by
      funext y
      rw [FunLike.coe_sub, Pi.sub_apply, coe_shiftD hKK f hNr, coe_shiftD hKK f h0]
    rw [hsub]
    have hcd : ∀ a : V, ContDiff ℝ (⊤ : ℕ∞) fun z => f (z - a) := fun a =>
      f.contDiff.comp (contDiff_id.sub contDiff_const)
    rw [show (fun y => f (y - δ N) - f (y - 0)) = (fun y => f (y - δ N)) - (fun y => f (y - 0))
      from rfl, iteratedFDeriv_sub_apply ((hcd _).contDiffAt.of_le (by exact_mod_cast le_top))
      ((hcd _).contDiffAt.of_le (by exact_mod_cast le_top)),
      iteratedFDeriv_comp_sub, iteratedFDeriv_comp_sub, sub_zero]
    have hdiff : Differentiable ℝ fun y => iteratedFDeriv ℝ i f y :=
      f.contDiff.differentiable_iteratedFDeriv (by exact_mod_cast WithTop.coe_lt_top _)
    have := convex_univ.norm_image_sub_le_of_norm_fderiv_le (fun y _ => hdiff y)
      (fun y _ => (norm_fderiv_iteratedFDeriv (n := i)).le.trans ((hC y).trans (le_max_left C 1)))
      (mem_univ x) (mem_univ (x - δ N))
    simpa [norm_neg] using this
  · calc C' * ‖δ N‖ ≤ C' * (ε / (2 * C')) := mul_le_mul_of_nonneg_left hN.le hC'pos.le
      _ = ε / 2 := by field_simp
      _ < ε := half_lt_self hε

end YM001.YM_TONN_DKShift
