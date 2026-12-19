/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Core of `herr` (LEDGER K2 + K1′, hand proof; Banach–Steinhaus on the test-function space)

Hand proof (LEDGER 2026-12-18, K2 prototype 0.88, K1′ prototype 0.82, both second-checked):
* the lattice-exact correlator is `Tex F t N p = smear_N(g_N)` with `g_N` the test function shifted by
  `δ_N = t − a_N⌊t/a_N⌋ < a_N` (definitional, `smear` is multilinear);
* the smeared correlator is `m F t N p = smear_N(g)`;
* `smear_N` are continuous linear functionals on the test-function space `D_K` that converge for every
  test function, hence (Banach–Steinhaus) are equicontinuous; with `g_N → g` in `D_K` the difference
  tends to `0`.

`YM_TONN_tendsto_sub_of_barrelled` proves the last step in our Lean 4.35 environment from Mathlib's
Banach–Steinhaus for barrelled spaces (`WithSeminorms.banach_steinhaus`), for any barrelled space `E`.
`YM_TONN_herr_of_smear` gives `herr` in the exact form of `YM_TONN_TheoremA` from the two
definitional identifications. The one input not in Mathlib 4.35 is the instance
`BarrelledSpace ℝ 𝓓_K` (Mathlib has `𝓓^{n}_{K}` with its locally convex topology and
`BaireSpace.instBarrelledSpace`, but not completeness of `𝓓_K`). No `sorry`, no axioms.
-/
import Mathlib

open Filter Topology Set

namespace YM001.YM_TONN_HerrCore

variable {E : Type*} [AddCommGroup E] [Module ℝ E] [UniformSpace E] [IsUniformAddGroup E]
  [ContinuousSMul ℝ E] [BarrelledSpace ℝ E]

/-- **Banach–Steinhaus step of `herr`**: pointwise bounded continuous linear functionals on a
barrelled space are equicontinuous, so `φ_N(g_N) − φ_N(g) → 0` whenever `g_N → g`. -/
theorem YM_TONN_tendsto_sub_of_barrelled (φ : ℕ → E →L[ℝ] ℂ)
    (hb : ∀ x, BddAbove (range fun N => ‖φ N x‖)) {g : ℕ → E} {g0 : E}
    (hg : Tendsto g atTop (𝓝 g0)) :
    Tendsto (fun N => φ N (g N) - φ N g0) atTop (𝓝 0) := by
  have he : UniformEquicontinuous ((↑) ∘ φ : ℕ → E → ℂ) :=
    (norm_withSeminorms ℝ ℂ).banach_steinhaus (fun _ x => by simpa using hb x)
  have hE := he.equicontinuous 0
  rw [Metric.tendsto_nhds]
  intro ε hε
  have h0 := Metric.equicontinuousAt_iff_right.1 hE ε hε
  have hsub : Tendsto (fun N => g N - g0) atTop (𝓝 0) := by
    simpa using hg.sub_const g0
  filter_upwards [hsub.eventually h0] with N hN
  have := hN N
  simp only [Function.comp_apply, map_zero, dist_zero_left] at this
  rw [dist_zero_right, ← map_sub]
  exact this

/-- **`herr` in the form of `YM_TONN_TheoremA`** from the definitional identifications
`Tex = smear_N(g_N)`, `m = smear_N(g)` (K1′), pointwise convergence of `smear_N` (external
`Converges`, which gives boundedness) and `g_N → g` (shift `δ_N → 0`). -/
theorem YM_TONN_herr_of_smear {ι : Type*} (suit : ι → ℝ → ℕ → Prop)
    (Tex m : ι → ℝ → ℕ → ℕ → ℂ)
    (φ : ι → ℝ → ℕ → ℕ → E →L[ℝ] ℂ) (gN : ι → ℝ → ℕ → ℕ → E) (g : ι → ℝ → ℕ → E)
    (hTex : ∀ F t p, suit F t p → ∀ N, Tex F t N p = φ F t p N (gN F t p N))
    (hm : ∀ F t p, suit F t p → ∀ N, m F t N p = φ F t p N (g F t p))
    (hb : ∀ F t p, suit F t p → ∀ x, BddAbove (range fun N => ‖φ F t p N x‖))
    (hg : ∀ F t p, suit F t p → Tendsto (gN F t p) atTop (𝓝 (g F t p))) :
    ∀ F t p, suit F t p → Tendsto (fun N => Tex F t N p - m F t N p) atTop (𝓝 0) := by
  intro F t p hs
  have := YM_TONN_tendsto_sub_of_barrelled (φ F t p) (hb F t p hs) (hg F t p hs)
  refine this.congr fun N => ?_
  rw [hTex F t p hs N, hm F t p hs N]

end YM001.YM_TONN_HerrCore
