/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# `herr` on the test-function space `𝓓_K` (K2 with the barrelled instance)

`YM_TONN_HerrCore.YM_TONN_herr_of_smear` specialised to `E := 𝓓_{K}(V, ℝ)`; the instance
`BarrelledSpace ℝ 𝓓_{K}(V, ℝ)` comes from `YM_TONN_DKBarrelled`. No `sorry`, no axioms.
-/
import YM001.YM_TONN_HerrCore
import YM001.YM_TONN_DKBarrelled

open Filter Topology Set TopologicalSpace
open scoped Distributions

namespace YM001.YM_TONN_HerrDK

open YM001.YM_TONN_DKBarrelled in
/-- **`herr` on `𝓓_K`**: from `Tex = smear_N(g_N)`, `m = smear_N(g)`, pointwise boundedness of the
smearing functionals on `𝓓_K` and `g_N → g` in `𝓓_K`. -/
theorem YM_TONN_herr_DK {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {K : Compacts V}
    {ι : Type*} (suit : ι → ℝ → ℕ → Prop) (Tex m : ι → ℝ → ℕ → ℕ → ℂ)
    (φ : ι → ℝ → ℕ → ℕ → 𝓓_{K}(V, ℝ) →L[ℝ] ℂ) (gN : ι → ℝ → ℕ → ℕ → 𝓓_{K}(V, ℝ))
    (g : ι → ℝ → ℕ → 𝓓_{K}(V, ℝ))
    (hTex : ∀ F t p, suit F t p → ∀ N, Tex F t N p = φ F t p N (gN F t p N))
    (hm : ∀ F t p, suit F t p → ∀ N, m F t N p = φ F t p N (g F t p))
    (hb : ∀ F t p, suit F t p → ∀ x, BddAbove (range fun N => ‖φ F t p N x‖))
    (hg : ∀ F t p, suit F t p → Tendsto (gN F t p) atTop (𝓝 (g F t p))) :
    ∀ F t p, suit F t p → Tendsto (fun N => Tex F t N p - m F t N p) atTop (𝓝 0) :=
  YM001.YM_TONN_HerrCore.YM_TONN_herr_of_smear suit Tex m φ gN g hTex hm hb hg

end YM001.YM_TONN_HerrDK

#print axioms YM001.YM_TONN_DKBarrelled.YM_TONN_barrelledSpace
#print axioms YM001.YM_TONN_DKBarrelled.YM_TONN_completeSpace
#print axioms YM001.YM_TONN_HerrDK.YM_TONN_herr_DK
