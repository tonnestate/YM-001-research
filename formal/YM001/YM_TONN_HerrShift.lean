/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# `herr` from the lattice time shift (K1′ + K2, formal)

With the lattice-exact correlator *defined* as the smear of the test function shifted by the
lattice time remainder `δ_N = t − a_N⌊t/a_N⌋ ∈ [0, a_N)` (direction `v₀`), and the smeared
correlator as the smear of the unshifted test function, `herr` holds as soon as the smearing
functionals converge pointwise on `𝓓_K`:
* `δ_N → 0` (proved here from `a_N → 0`);
* translates converge in `𝓓_K` (`YM_TONN_DKShift`);
* Banach–Steinhaus on the barrelled space `𝓓_K` (`YM_TONN_HerrDK`).
The only remaining input is the pointwise convergence `hconv` of the smearing functionals on all of
`𝓓_K` (the external convergence clause extended from separated to all test functions).
No `sorry`, no axioms.
-/
import YM001.YM_TONN_HerrDK
import YM001.YM_TONN_DKShift

open Filter Topology Set TopologicalSpace
open scoped Distributions

namespace YM001.YM_TONN_HerrShift

open YM001.YM_TONN_DKShift

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Lattice time remainder `t − a⌊t/a⌋` (`0` for `t < 0`, where no shift is used). -/
noncomputable def rem (a : ℕ → ℝ) (t : ℝ) (N : ℕ) : ℝ :=
  if 0 ≤ t then t - a N * ⌊t / a N⌋₊ else 0

lemma rem_bounds {a : ℕ → ℝ} (ha : ∀ N, 0 < a N) (t : ℝ) (N : ℕ) :
    0 ≤ rem a t N ∧ rem a t N ≤ a N := by
  unfold rem
  split_ifs with ht
  · have hq : 0 ≤ t / a N := div_nonneg ht (ha N).le
    have h1 : (⌊t / a N⌋₊ : ℝ) ≤ t / a N := Nat.floor_le hq
    have h2 : t / a N < ⌊t / a N⌋₊ + 1 := Nat.lt_floor_add_one _
    have e : a N * (t / a N) = t := mul_div_cancel₀ t (ha N).ne'
    constructor
    · nlinarith [ha N]
    · nlinarith [ha N]
  · exact ⟨le_rfl, (ha N).le⟩

lemma tendsto_rem {a : ℕ → ℝ} (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0)) (t : ℝ) :
    Tendsto (rem a t) atTop (𝓝 0) :=
  squeeze_zero (fun N => (rem_bounds ha t N).1) (fun N => (rem_bounds ha t N).2) ha0

/-- **`herr` for the shifted smear.** -/
theorem YM_TONN_herr_shift {K K' : Compacts V} {r : ℝ} (hr : 0 < r)
    (hKK : ∀ x ∈ (K' : Set V), ∀ δ : V, ‖δ‖ ≤ r → x + δ ∈ K) (v₀ : V)
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    {ι : Type*} (suit : ι → ℝ → ℕ → Prop) (φ : ι → ℝ → ℕ → ℕ → 𝓓_{K}(V, ℝ) →L[ℝ] ℂ)
    (g : ι → ℝ → ℕ → 𝓓_{K'}(V, ℝ))
    (hconv : ∀ F t p, suit F t p → ∀ x, ∃ L, Tendsto (fun N => φ F t p N x) atTop (𝓝 L)) :
    ∀ F t p, suit F t p → Tendsto (fun N =>
      φ F t p N (shiftD hKK (g F t p) (rem a t N • v₀)) - φ F t p N (shiftD hKK (g F t p) 0))
      atTop (𝓝 0) := by
  refine YM001.YM_TONN_HerrDK.YM_TONN_herr_DK suit
    (fun F t N p => φ F t p N (shiftD hKK (g F t p) (rem a t N • v₀)))
    (fun F t N p => φ F t p N (shiftD hKK (g F t p) 0)) φ
    (fun F t p N => shiftD hKK (g F t p) (rem a t N • v₀)) (fun F t p => shiftD hKK (g F t p) 0)
    (fun _ _ _ _ _ => rfl) (fun _ _ _ _ _ => rfl) ?_ ?_
  · intro F t p hs x
    obtain ⟨L, hL⟩ := hconv F t p hs x
    exact hL.norm.bddAbove_range
  · intro F t p _
    refine YM_TONN_tendsto_shiftD hKK hr (g F t p) ?_
    simpa using (tendsto_rem ha ha0 t).smul_const v₀

end YM001.YM_TONN_HerrShift
