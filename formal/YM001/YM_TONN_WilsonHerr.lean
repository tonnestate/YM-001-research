/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# `YM_TONN_TheoremA` for Wilson lattice gauge theory with the lattice-shift smear

`YM_TONN_TheoremA` (unchanged) instantiated with
* `Z := WilsonZ` (concrete Wilson log-partition function): `TransferFamily`, `hfam` discharged
  (`YM_TONN_WilsonZ`);
* the lattice-exact correlator `Tex` = smear of the test function shifted by the lattice time
  remainder `t − a_N⌊t/a_N⌋`, the smeared correlator `m` = smear of the unshifted test function:
  `herr` is REPLACED (not proved) by the premise `hconv` (pointwise convergence of the smearing
  functionals on all of `𝓓_K`) via `YM_TONN_HerrShift`.

**Correction (2026-12-19):** `hconv` is satisfiable for the actual theory only if the compact `K`
lies in the separated region (no coincident points); for a general `K` the lattice correlators
diverge at coincident points and `hconv` fails, so this theorem would be vacuous. The corrected
form with `K` in the separated region and one external clause `hsmear` (replacing `hconv` and `hm0`)
is `YM_TONN_WilsonSep.YM_TONN_TheoremA_WilsonSep`, which uses this file only as a step.
Remaining premises here: `R3entry`, `hconv`, `hm0`, `hmom`, `hL53fin`, `hint`, `hOS`, `hD`, `hP`.
Conditional theorem, not an unconditional proof of Theorem A. No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonZ
import YM001.YM_TONN_HerrShift

open MeasureTheory Real Filter Topology Set TopologicalSpace
open scoped Distributions

namespace YM001.YM_TONN_WilsonHerr

open YM001.YM_TONN_WilsonZ YM001.YM_TONN_WeightedGrover YM001.YM_TONN_OpenAIBridge
  YM001.YM_TONN_DKShift YM001.YM_TONN_HerrShift

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

/-- **Theorem A, Wilson instance, `TransferFamily`, `hfam` and `herr` discharged.** -/
theorem YM_TONN_TheoremA_WilsonHerr {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (H : IsRep rt ιr)
    (β : ℕ → ℕ → ℝ) (hβ : ∀ N k, 0 ≤ β N k)
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N k, 0 < L0 N k) (ℓ0 : ℝ)
    (hphys : ∀ N k, a N * L0 N k ≤ ℓ0)
    (R3entry : ∀ k, ∀ᶠ N in atTop,
      rectDefect (WilsonZ η rt (β N k)) (A1 (L0 N k : ℝ)) < 1 / 160)
    (n : ℕ → ℕ → ℕ) (hnpos : ∀ N k, 0 < n N k) (hn : ∀ k, ∀ᶠ N in atTop, L0 N k ≤ n N k)
    (Λ : ℕ → ℝ) (hΛ : ∀ k, ∀ᶠ N in atTop, Λ k ≤ (n N k : ℝ) / (2 * L0 N k))
    (hΛinf : Tendsto Λ atTop atTop)
    {ι : Type*} (c : ι → ℕ → ℕ → ℕ → ℝ) (hc : ∀ F N k i, 0 ≤ c F N k i)
    (hcs : ∀ F N k, Summable (fun i => c F N k (i + 1)))
    (V : ι → ℕ → ℕ → ℕ → ℝ)
    (hV : ∀ F N k τ, V F N k τ = ∑' i, c F N k (i + 1) *
      (specMu η rt (β N k) (n N k) (i + 1) / specMu η rt (β N k) (n N k) 0) ^ τ)
    -- test-function space and smearing functionals
    {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] {K K' : Compacts X} {r : ℝ} (hr : 0 < r)
    (hKK : ∀ x ∈ (K' : Set X), ∀ δ : X, ‖δ‖ ≤ r → x + δ ∈ K) (v₀ : X)
    (vo : ℕ → ℕ) (suit : ι → ℝ → ℕ → Prop)
    (φ : ι → ℝ → ℕ → ℕ → 𝓓_{K}(X, ℝ) →L[ℝ] ℂ) (g : ι → ℝ → ℕ → 𝓓_{K'}(X, ℝ))
    (hconv : ∀ F t p, suit F t p → ∀ x, ∃ L, Tendsto (fun N => φ F t p N x) atTop (𝓝 L))
    (s : ι → ℝ → ℂ)
    (hm0 : ∀ F t, ExtConverges vo (suit F t)
      (fun N p => φ F t p N (shiftD hKK (g F t p) 0)) (s F t))
    (msuit : ι → ℝ → ℕ → Prop) (mom : ι → ℝ → ℕ → ℕ → ℂ) (smom : ι → ℝ → ℂ)
    (hmom : ∀ F t, ExtConverges vo (msuit F t) (mom F t) (smom F t))
    (hL53fin : ∀ F t, 0 ≤ t → ∀ᶠ k in atTop, ∀ᶠ N in atTop,
      |(φ F t (vo k) N (shiftD hKK (g F t (vo k)) (rem a t N • v₀))).re - V F N k ⌊t / a N⌋₊| ≤
        (∑' i, (specMu η rt (β N k) (n N k) (i + 1) / specMu η rt (β N k) (n N k) 0) ^ n N k) *
          |(mom F t N (vo k)).re| +
        √((∑' i, (specMu η rt (β N k) (n N k) (i + 1) / specMu η rt (β N k) (n N k) 0) ^ n N k) *
          |(mom F t N (vo k)).re|))
    (ν : ι → Measure ℝ) [∀ F, IsFiniteMeasure (ν F)]
    (hint : ∀ F t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) (ν F))
    (hOS : ∀ F t, 0 ≤ t → (s F t).re = ∫ x, exp (-(t * x)) ∂(ν F))
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (ψ : ι → E)
    (hD : Dense (Submodule.span ℂ (range ψ) : Set E)) (P : E →L[ℂ] E)
    (hP : ∀ F, ‖P (ψ F)‖ ^ 2 = (ν F (Iio (log (32 / 15) / (2 * ℓ0)))).toReal) :
    P = 0 ∧ ∀ F, ν F (Iio (log (32 / 15) / (2 * ℓ0))) = 0 ∧
      ∀ t, 0 ≤ t → 0 ≤ (s F t).re ∧
        (s F t).re ≤ exp (-(log (32 / 15) / (2 * ℓ0) * t)) * (s F 0).re :=
  YM_TONN_TheoremA_Wilson η H β hβ a ha ha0 L0 hL0 ℓ0 hphys R3entry n hnpos hn Λ hΛ hΛinf c hc hcs
    V hV vo suit (fun F t N p => φ F t p N (shiftD hKK (g F t p) 0)) s hm0
    (fun F t N p => φ F t p N (shiftD hKK (g F t p) (rem a t N • v₀)))
    (YM_TONN_herr_shift hr hKK v₀ a ha ha0 suit φ g hconv) msuit mom smom hmom hL53fin
    ν hint hOS ψ hD P hP

end YM001.YM_TONN_WilsonHerr
