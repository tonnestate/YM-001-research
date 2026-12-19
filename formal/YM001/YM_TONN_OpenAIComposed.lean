/-
YM_TONN_ formalization, YM-001 — Theorem A (`YM_TONN_TheoremA`, the final composed main theorem) (all periods, unbounded token words) with (H5) and the uniform
Lemma-5.3 moment bound B(F,t) supplied by the external convergence clause of the OpenAI construction.
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

External input (not authored by YM-001): `YangMills.WilsonFamily.Converges` of the OpenAI submission of
27 October 2026 (yang-mills-group/YM @319ecd5, `submissions/openai-20261028/submission/PublicWilson.lean`,
Apache-2.0), entering in the abstract form `ExtConverges` of `YM_TONN_OpenAIBridge` (see provenance there).
Original YM-001 parts: the chain `YM_TONN_theoremA_allperiods` and the glue below.

What is removed compared with `YM_TONN_theoremA_allperiods`:
* `hconvN`, `hconvp` (H5) — replaced by `ExtConverges` for the smeared correlator words (re-indexed by the extraction
  order) plus `herr`: the lattice-exact correlator `Tex` (time shift a⌊t/a⌋) differs from the fixed-test-function
  smear by an error vanishing in N at each volume;
* the cutoff- and volume-uniform constant `B F t` of `hL53` — replaced by `ExtConverges` for the moment words
  and the finite-lattice Lemma 5.3 inequality `hL53fin` with the actual lattice moments.
-/
import Mathlib
import YM001.YM_TONN_TheoremAChain
import YM001.YM_TONN_OpenAIBridge

open Real Filter Topology MeasureTheory Set
open YM001.YM_TONN_OpenAIBridge

namespace YM001.YM_TONN_OpenAIComposed

theorem YM_TONN_TheoremA
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N k, 0 < L0 N k) (ℓ0 : ℝ)
    (hphys : ∀ N k, a N * L0 N k ≤ ℓ0)
    (Z : ℕ → ℕ → YM_TONN_WeightedGrover.Rect → ℝ)
    (TransferFamily : ∀ N k, YM_TONN_Continuum.TransferFamily (Z N k))
    (R3entry : ∀ k, ∀ᶠ N in atTop,
      YM_TONN_WeightedGrover.rectDefect (Z N k) (YM_TONN_WeightedGrover.A1 (L0 N k : ℝ)) < 1 / 160)
    (n : ℕ → ℕ → ℕ) (hn : ∀ k, ∀ᶠ N in atTop, L0 N k ≤ n N k)
    (μ : ℕ → ℕ → ℕ → ℝ) (cc : ℕ → ℕ → ℝ)
    (hfam : ∀ N k, YM_TONN_Continuum.IsTransferFamily (Z N k) 0 (YM_TONN_WeightedGrover.A1 (n N k : ℝ))
      (μ N k) (cc N k))
    (Λ : ℕ → ℝ) (hΛ : ∀ k, ∀ᶠ N in atTop, Λ k ≤ (n N k : ℝ) / (2 * L0 N k))
    (hΛinf : Tendsto Λ atTop atTop)
    {ι : Type*} (c : ι → ℕ → ℕ → ℕ → ℝ) (hc : ∀ F N k i, 0 ≤ c F N k i)
    (hcs : ∀ F N k, Summable (fun i => c F N k (i + 1)))
    (V : ι → ℕ → ℕ → ℕ → ℝ)
    (hV : ∀ F N k τ, V F N k τ = ∑' i, c F N k (i + 1) * (μ N k (i + 1) / μ N k 0) ^ τ)
    -- external convergence (volume index p, extraction order vo) for correlator and moment words
    (vo : ℕ → ℕ) (suit : ι → ℝ → ℕ → Prop)
    (m : ι → ℝ → ℕ → ℕ → ℂ) (s : ι → ℝ → ℂ)
    (hm0 : ∀ F t, ExtConverges vo (suit F t) (m F t) (s F t))
    -- lattice-exact correlator (time shift a⌊t/a⌋) and its distance to the fixed-test-function smear
    (Tex : ι → ℝ → ℕ → ℕ → ℂ)
    (herr : ∀ F t p, suit F t p → Tendsto (fun N => Tex F t N p - m F t N p) atTop (𝓝 0))
    (msuit : ι → ℝ → ℕ → Prop) (mom : ι → ℝ → ℕ → ℕ → ℂ) (smom : ι → ℝ → ℂ)
    (hmom : ∀ F t, ExtConverges vo (msuit F t) (mom F t) (smom F t))
    -- finite-lattice Lemma 5.3 with the actual lattice moment (by hand, RECON D17 / manuscript 5.3(b,c))
    (hL53fin : ∀ F t, 0 ≤ t → ∀ᶠ k in atTop, ∀ᶠ N in atTop,
      |(Tex F t N (vo k)).re - V F N k ⌊t / a N⌋₊| ≤
        (∑' i, (μ N k (i + 1) / μ N k 0) ^ n N k) * |(mom F t N (vo k)).re| +
          √((∑' i, (μ N k (i + 1) / μ N k 0) ^ n N k) * |(mom F t N (vo k)).re|))
    (ν : ι → Measure ℝ) [∀ F, IsFiniteMeasure (ν F)]
    (hint : ∀ F t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) (ν F))
    (hOS : ∀ F t, 0 ≤ t → (s F t).re = ∫ x, exp (-(t * x)) ∂(ν F))
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (ψ : ι → E)
    (hD : Dense (Submodule.span ℂ (range ψ) : Set E)) (P : E →L[ℂ] E)
    (hP : ∀ F, ‖P (ψ F)‖ ^ 2 = (ν F (Iio (log (32 / 15) / (2 * ℓ0)))).toReal) :
    P = 0 ∧ ∀ F, ν F (Iio (log (32 / 15) / (2 * ℓ0))) = 0 ∧
      ∀ t, 0 ≤ t → 0 ≤ (s F t).re ∧
        (s F t).re ≤ exp (-(log (32 / 15) / (2 * ℓ0) * t)) * (s F 0).re := by
  classical
  have hm : ∀ F t, ExtConverges vo (suit F t) (Tex F t) (s F t) := fun F t =>
    YM_TONN_H5_of_ext_shift (hm0 F t) (herr F t)
  -- (H5) from the external clause, made total in k by switching off unsuitable volumes
  choose row hrowN hrowp using fun F t => (hm F t).2
  let T : ι → ℝ → ℕ → ℕ → ℝ := fun F t N k =>
    if suit F t (vo k) then (Tex F t N (vo k)).re else 0
  let row' : ι → ℝ → ℕ → ℝ := fun F t k =>
    if suit F t (vo k) then (row F t (vo k)).re else 0
  have hconvN : ∀ F t k, Tendsto (fun N => T F t N k) atTop (𝓝 (row' F t k)) := by
    intro F t k
    by_cases h : suit F t (vo k)
    · simp only [T, row', h, ite_true]
      exact (Complex.continuous_re.tendsto _).comp (hrowN F t _ h)
    · simp only [T, row', h, ite_false]; exact tendsto_const_nhds
  have hconvp : ∀ F t, Tendsto (row' F t) atTop (𝓝 (s F t).re) := by
    intro F t
    have hre : Tendsto (fun k => (row F t (vo k)).re) atTop (𝓝 (s F t).re) :=
      (Complex.continuous_re.tendsto _).comp (hrowp F t)
    refine hre.congr' ?_
    filter_upwards [(hm F t).1] with k hk
    simp [row', hk]
  -- uniform moment bound from the external clause for the moment words
  choose B hB hBev using fun F t => YM_TONN_iterated_bound_re (hmom F t)
  have hL53 : ∀ F t, 0 ≤ t → ∀ᶠ k in atTop, ∀ᶠ N in atTop,
      |T F t N k - V F N k ⌊t / a N⌋₊| ≤
        (∑' i, (μ N k (i + 1) / μ N k 0) ^ n N k) * B F t +
          √((∑' i, (μ N k (i + 1) / μ N k 0) ^ n N k) * B F t) := by
    intro F t ht
    filter_upwards [hL53fin F t ht, hBev F t, (hm F t).1] with k hk hkB hks
    filter_upwards [hk, hkB] with N h1 h2
    have hz : 0 ≤ ∑' i, (μ N k (i + 1) / μ N k 0) ^ n N k :=
      tsum_nonneg fun i => pow_nonneg (div_nonneg ((hfam N k).1 _) (hfam N k).2.2.1.le) _
    have hmono : (∑' i, (μ N k (i + 1) / μ N k 0) ^ n N k) * |(mom F t N (vo k)).re| ≤
        (∑' i, (μ N k (i + 1) / μ N k 0) ^ n N k) * B F t := mul_le_mul_of_nonneg_left h2 hz
    simp only [T, hks, ite_true]
    exact h1.trans (add_le_add hmono (Real.sqrt_le_sqrt hmono))
  exact YM_TONN_TheoremAChain.YM_TONN_theoremA_allperiods a ha ha0 L0 hL0 ℓ0 hphys Z TransferFamily
    (fun _ _ => 0) (fun _ _ => le_rfl) (fun k => (R3entry k).mono fun N h => by simpa using h)
    n hn μ cc hfam Λ hΛ hΛinf c hc hcs V hV T B hB hL53 row' (fun F t => (s F t).re)
    hconvN hconvp ν hint hOS ψ hD P hP

end YM001.YM_TONN_OpenAIComposed
