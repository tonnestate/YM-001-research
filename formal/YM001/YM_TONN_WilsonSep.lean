/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Theorem A, Wilson instance: `hconv` and `hm0` from one convergence clause

Correction of `hconv`: on test functions touching coincident points the lattice correlators need
not converge (composite-operator singularities), so pointwise convergence on an arbitrary `𝓓_K`
is not a valid input. The test-function compact `K` is taken inside the separated region; then
every element of `𝓓_K` is a separated test function and the convergence clause
(`ExtConverges`, OpenAI `Converges`) applies to each of them, with limit `S F t x`
(the continuum smeared Schwinger function). From this single clause `hsmear`:
* `hconv` follows (row convergence for each suitable volume),
* `hm0` is the instance `x = g` (fixed, volume-independent test function), `s F t = S F t g`.
Remaining premises: `R3entry`, `hsmear`, `hmom`, `hL53fin`, `hint`, `hOS`, `hD`, `hP`.
Conditional theorem; not an unconditional proof of Theorem A. No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonHerr

open MeasureTheory Real Filter Topology Set TopologicalSpace
open scoped Distributions

namespace YM001.YM_TONN_WilsonSep

open YM001.YM_TONN_WilsonZ YM001.YM_TONN_WeightedGrover YM001.YM_TONN_OpenAIBridge
  YM001.YM_TONN_DKShift YM001.YM_TONN_HerrShift

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

theorem YM_TONN_TheoremA_WilsonSep {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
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
    {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] {K K' : Compacts X} {r : ℝ} (hr : 0 < r)
    (hKK : ∀ x ∈ (K' : Set X), ∀ δ : X, ‖δ‖ ≤ r → x + δ ∈ K) (v₀ : X)
    (vo : ℕ → ℕ) (suit : ι → ℝ → ℕ → Prop)
    (φ : ι → ℝ → ℕ → ℕ → 𝓓_{K}(X, ℝ) →L[ℝ] ℂ) (g : ι → ℝ → 𝓓_{K'}(X, ℝ))
    (S : ι → ℝ → 𝓓_{K}(X, ℝ) → ℂ)
    (hsmear : ∀ F t x, ExtConverges vo (suit F t) (fun N p => φ F t p N x) (S F t x))
    (msuit : ι → ℝ → ℕ → Prop) (mom : ι → ℝ → ℕ → ℕ → ℂ) (smom : ι → ℝ → ℂ)
    (hmom : ∀ F t, ExtConverges vo (msuit F t) (mom F t) (smom F t))
    (hL53fin : ∀ F t, 0 ≤ t → ∀ᶠ k in atTop, ∀ᶠ N in atTop,
      |(φ F t (vo k) N (shiftD hKK (g F t) (rem a t N • v₀))).re - V F N k ⌊t / a N⌋₊| ≤
        (∑' i, (specMu η rt (β N k) (n N k) (i + 1) / specMu η rt (β N k) (n N k) 0) ^ n N k) *
          |(mom F t N (vo k)).re| +
        √((∑' i, (specMu η rt (β N k) (n N k) (i + 1) / specMu η rt (β N k) (n N k) 0) ^ n N k) *
          |(mom F t N (vo k)).re|))
    (ν : ι → Measure ℝ) [∀ F, IsFiniteMeasure (ν F)]
    (hint : ∀ F t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) (ν F))
    (hOS : ∀ F t, 0 ≤ t → (S F t (shiftD hKK (g F t) 0)).re = ∫ x, exp (-(t * x)) ∂(ν F))
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (ψ : ι → E)
    (hD : Dense (Submodule.span ℂ (range ψ) : Set E)) (P : E →L[ℂ] E)
    (hP : ∀ F, ‖P (ψ F)‖ ^ 2 = (ν F (Iio (log (32 / 15) / (2 * ℓ0)))).toReal) :
    P = 0 ∧ ∀ F, ν F (Iio (log (32 / 15) / (2 * ℓ0))) = 0 ∧
      ∀ t, 0 ≤ t → 0 ≤ (S F t (shiftD hKK (g F t) 0)).re ∧
        (S F t (shiftD hKK (g F t) 0)).re ≤
          exp (-(log (32 / 15) / (2 * ℓ0) * t)) * (S F 0 (shiftD hKK (g F 0) 0)).re := by
  have hconv : ∀ F t p, suit F t p → ∀ x, ∃ L, Tendsto (fun N => φ F t p N x) atTop (𝓝 L) := by
    intro F t p hs x
    obtain ⟨_, row, hrow, _⟩ := hsmear F t x
    exact ⟨row p, hrow p hs⟩
  exact YM001.YM_TONN_WilsonHerr.YM_TONN_TheoremA_WilsonHerr η H β hβ a ha ha0 L0 hL0 ℓ0 hphys
    R3entry n hnpos hn Λ hΛ hΛinf c hc hcs V hV hr hKK v₀ vo suit φ (fun F t _ => g F t) hconv
    (fun F t => S F t (shiftD hKK (g F t) 0)) (fun F t => hsmear F t _) msuit mom smom hmom hL53fin
    ν hint hOS ψ hD P hP

end YM001.YM_TONN_WilsonSep
