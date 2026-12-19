/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# The test-function space `𝓓_K` is complete, Baire and barrelled

Input of `herr` (LEDGER K2): Banach–Steinhaus on `𝓓_K`. Mathlib 4.35 has `𝓓^{n}_{K}(E, F)` with its
locally convex topology (`Mathlib/Analysis/Distribution/ContDiffMapSupportedIn.lean`) and
`BaireSpace.instBarrelledSpace`, but not completeness of `𝓓_K`. This file supplies it:

* `YM_TONN_isClosed_range`: the range of the structure-map embedding
  `f ↦ (iteratedFDeriv ℝ i f)_i` into `Π i, E →ᵇ (E [×i]→L[ℝ] F)` is closed (uniform limits of
  iterated derivatives are iterated derivatives of the limit, `hasFDerivAt_of_tendstoUniformly`);
* `YM_TONN_completeSpace`, countably generated uniformity, hence completely pseudometrizable,
  Baire (first Baire theorem) and barrelled (`YM_TONN_barrelledSpace`).

No `sorry`, no axioms.
-/
import Mathlib

open scoped Distributions Topology Uniformity BoundedContinuousFunction
open Filter Set TopologicalSpace ContDiffMapSupportedIn

namespace YM001.YM_TONN_DKBarrelled

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {K : Compacts E}

/-- The structure-map embedding of `𝓓_K`. -/
noncomputable abbrev YM_TONN_emb : 𝓓_{K}(E, F) →L[ℝ] Π i : ℕ, E →ᵇ (E [×i]→L[ℝ] F) :=
  ContinuousLinearMap.pi (structureMapCLM ℝ ⊤)

lemma YM_TONN_emb_apply (f : 𝓓_{K}(E, F)) (i : ℕ) :
    ⇑(YM_TONN_emb f i) = iteratedFDeriv ℝ i (f : E → F) := by
  simp [YM_TONN_emb, structureMapCLM_top_apply]

theorem YM_TONN_isClosed_range : IsClosed (range (YM_TONN_emb : 𝓓_{K}(E, F) → _)) := by
  refine IsSeqClosed.isClosed ?_
  intro u h hu hlim
  choose f hf using hu
  have hconv : ∀ i, TendstoUniformly (fun k => iteratedFDeriv ℝ i (f k : E → F)) (h i) atTop := by
    intro i
    have h1 : Tendsto (fun k => u k i) atTop (𝓝 (h i)) :=
      ((continuous_apply i).tendsto h).comp hlim
    have he : (fun k => iteratedFDeriv ℝ i (f k : E → F)) = fun k => ⇑(u k i) :=
      funext fun k => by rw [← hf k, YM_TONN_emb_apply]
    rw [he]
    exact BoundedContinuousFunction.tendsto_iff_tendstoUniformly.1 h1
  have hpt : ∀ i x, Tendsto (fun k => iteratedFDeriv ℝ i (f k : E → F) x) atTop (𝓝 (h i x)) :=
    fun i x => (hconv i).tendsto_at x
  let cu := fun m : ℕ => continuousMultilinearCurryLeftEquiv ℝ (fun _ : Fin (m + 1) => E) F
  have hder : ∀ (m : ℕ) (x : E), HasFDerivAt (fun y => h m y) (cu m (h (m + 1) x)) x := by
    intro m x
    refine hasFDerivAt_of_tendstoUniformly
      (f := fun k => iteratedFDeriv ℝ m (f k : E → F))
      (f' := fun k y => cu m (iteratedFDeriv ℝ (m + 1) (f k : E → F) y))
      (g' := fun y => cu m (h (m + 1) y)) ?_ ?_ (hpt m) x
    · exact (cu m).isometry.uniformContinuous.comp_tendstoUniformly (hconv (m + 1))
    · intro k y
      have hd : Differentiable ℝ (iteratedFDeriv ℝ m (f k : E → F)) :=
        (f k).contDiff.differentiable_iteratedFDeriv (by exact_mod_cast WithTop.coe_lt_top _)
      have := (hd y).hasFDerivAt
      rwa [fderiv_iteratedFDeriv] at this
  let g : E → F := fun x => h 0 x 0
  have hind : ∀ m : ℕ, iteratedFDeriv ℝ m g = ⇑(h m) := by
    intro m
    induction m with
    | zero =>
      funext x; ext v
      rw [iteratedFDeriv_zero_apply]
      simp only [g]
      congr 1
      exact Subsingleton.elim _ _
    | succ m ih =>
      funext y
      rw [iteratedFDeriv_succ_eq_comp_left, Function.comp_apply, ih, (hder m y).fderiv]
      simp [cu]
  have hcd : ContDiff ℝ (⊤ : ℕ∞) g :=
    contDiff_of_differentiable_iteratedFDeriv fun m _ => by
      rw [hind m]; exact fun y => (hder m y).differentiableAt
  have hzero : EqOn g 0 (K : Set E)ᶜ := by
    intro x hx
    have h1 : Tendsto (fun k => iteratedFDeriv ℝ 0 (f k : E → F) x 0) atTop (𝓝 (g x)) :=
      ((continuous_eval_const (0 : Fin 0 → E)).tendsto _).comp (hpt 0 x)
    have h2 : (fun k => iteratedFDeriv ℝ 0 (f k : E → F) x 0) = fun _ => (0 : F) := by
      funext k
      rw [iteratedFDeriv_zero_apply]
      exact (f k).zero_on_compl hx
    rw [h2] at h1
    exact tendsto_nhds_unique h1 tendsto_const_nhds
  let F0 : 𝓓_{K}(E, F) := ContDiffMapSupportedIn.of_support_subset hcd (by
    intro x hx
    by_contra hK
    exact hx (hzero hK))
  refine ⟨F0, funext fun i => ?_⟩
  ext1 y
  rw [YM_TONN_emb_apply]
  have : (F0 : E → F) = g := rfl
  rw [this, hind i]

instance YM_TONN_completeSpace : CompleteSpace 𝓓_{K}(E, F) := by
  have hu := isUniformEmbedding_pi_structureMapCLM ℝ (n := ⊤) (K := K) (E := E) (F := F)
  rw [completeSpace_iff_isComplete_range hu.isUniformInducing]
  exact YM_TONN_isClosed_range.isComplete

instance YM_TONN_countablyGenerated : (𝓤 𝓓_{K}(E, F)).IsCountablyGenerated := by
  have hu := isUniformEmbedding_pi_structureMapCLM ℝ (n := ⊤) (K := K) (E := E) (F := F)
  rw [← hu.isUniformInducing.comap_uniformity]
  infer_instance

/-- **`𝓓_K` is barrelled** (complete + countably generated ⇒ completely pseudometrizable ⇒ Baire
⇒ barrelled). -/
instance YM_TONN_barrelledSpace : BarrelledSpace ℝ 𝓓_{K}(E, F) := inferInstance

end YM001.YM_TONN_DKBarrelled
