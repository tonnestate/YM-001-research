/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# `YM_TONN_theoremA_bounded` with `hT` required only on the half period

Identical to `YM_TONN_TheoremAChain.YM_TONN_theoremA_bounded` (proof copied verbatim) except that
the spectral correlator formula `hT` is assumed only for `⌊t/a⌋ ≤ 2^j L0` (half the period). The
original proof uses `hT` only there (under `hhalf`), and for the real periodic correlator the
truncated formula is false beyond the period, so this is the faithful form of the premise.
No `sorry`, no axioms.
-/
import YM001.YM_TONN_TheoremAChain

open Real

namespace YM001.YM_TONN_BoundedHalf

open YM001.YM_TONN_TheoremAChain

open Filter Topology MeasureTheory Set in
theorem YM_TONN_theoremA_bounded_half
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N p, 0 < L0 N p) (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (Z : ℕ → ℕ → YM_TONN_WeightedGrover.Rect → ℝ)
    (TransferFamily : ∀ N p, YM_TONN_Continuum.TransferFamily (Z N p))
    (BUV : ℕ → ℕ → ℝ) (hBUV : ∀ N p, 0 ≤ BUV N p)
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      YM_TONN_WeightedGrover.rectDefect (Z N p) (YM_TONN_WeightedGrover.A1 (L0 N p : ℝ)) + BUV N p < 1 / 160)
    (j : ℕ → ℕ → ℕ) (μ : ℕ → ℕ → ℕ → ℝ) (cc : ℕ → ℕ → ℝ)
    (hfam : ∀ N p, YM_TONN_Continuum.IsTransferFamily (Z N p) 0
      (YM_TONN_WeightedGrover.A1 ((2 ^ (j N p + 1) * L0 N p : ℕ) : ℝ)) (μ N p) (cc N p))
    (Λ : ℕ → ℝ) (hΛ : ∀ p, ∀ᶠ N in atTop, Λ p ≤ (2 : ℝ) ^ j N p) (hΛinf : Tendsto Λ atTop atTop)
    {ι : Type*} (am : ι → ℕ → ℕ → ℕ → ℕ → ℝ) (dg : ι → ℕ → ℕ → ℕ → ℝ) (Mo : ι → ℝ)
    (ham : ∀ F N p k l, 0 ≤ am F N p k l) (hams : ∀ F N p k, Summable (am F N p k))
    (hamM : ∀ F N p k, ∑' l, am F N p k l ≤ Mo F ^ 2) (hdg : ∀ F N p k, |dg F N p k| ≤ Mo F)
    (hdiag : ∀ F N p, am F N p 0 0 = dg F N p 0 ^ 2)
    (T : ι → ℝ → ℕ → ℕ → ℝ)
    (hT : ∀ F t N p, ⌊t / a N⌋₊ ≤ 2 ^ j N p * L0 N p → T F t N p =
      (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p) - ⌊t / a N⌋₊) *
          ∑' l, (μ N p l / μ N p 0) ^ ⌊t / a N⌋₊ * am F N p k l) /
        (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p))) -
      ((∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p)) * dg F N p k) /
        (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p)))) ^ 2)
    (hhalf : ∀ t, 0 ≤ t → ∀ᶠ p in atTop, ∀ᶠ N in atTop, ⌊t / a N⌋₊ ≤ 2 ^ j N p * L0 N p)
    (row : ι → ℝ → ℕ → ℝ) (S : ι → ℝ → ℝ)
    (hconvN : ∀ F t p, Tendsto (fun N => T F t N p) atTop (𝓝 (row F t p)))
    (hconvp : ∀ F t, Tendsto (row F t) atTop (𝓝 (S F t)))
    (ν : ι → Measure ℝ) [∀ F, IsFiniteMeasure (ν F)]
    (hint : ∀ F t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) (ν F))
    (hOS : ∀ F t, 0 ≤ t → S F t = ∫ x, exp (-(t * x)) ∂(ν F))
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (ψ : ι → E)
    (hD : Dense (Submodule.span ℂ (range ψ) : Set E)) (P : E →L[ℂ] E)
    (hP : ∀ F, ‖P (ψ F)‖ ^ 2 = (ν F (Iio (log (32 / 15) / ℓ0))).toReal) :
    P = 0 ∧ ∀ F, ν F (Iio (log (32 / 15) / ℓ0)) = 0 ∧
      ∀ t, 0 ≤ t → 0 ≤ S F t ∧ S F t ≤ exp (-(log (32 / 15) / ℓ0 * t)) * S F 0 := by
  have hℓ0 : 0 < ℓ0 := lt_of_lt_of_le (mul_pos (ha 0) (by exact_mod_cast hL0 0 0)) (hphys 0 0)
  have hm : 0 ≤ log (32 / 15) / ℓ0 := div_nonneg (log_nonneg (by norm_num)) hℓ0.le
  have hpos : ∀ N p, 0 < 2 ^ (j N p + 1) * L0 N p := fun N p => by have := hL0 N p; positivity
  have hgap : ∀ p, ∀ᶠ N in atTop, ∀ k, k ≠ 0 →
      μ N p k ≤ μ N p 0 * exp (-(a N * (log (32 / 15) / ℓ0))) := fun p =>
    (R3entry p).mono fun N hE =>
      YM_TONN_uniform_physical_gap (Θ := Unit) (fun _ => a N) (fun _ => L0 N p) ℓ0 (fun _ => ha N)
        (fun _ => hL0 N p) (fun _ => hphys N p) (fun _ => Z N p)
        (fun _ => YM_TONN_Continuum.YM_TONN_transferRep_of_family (Z N p) (TransferFamily N p))
        (fun _ => BUV N p) (fun _ => hBUV N p) (fun _ => hE) () (j N p + 1) (μ N p) _ (cc N p)
        (YM_TONN_Continuum.YM_TONN_spectrum_of_family (Z N p) _ (hpos N p) (μ N p) (cc N p) (hfam N p))
  set q : ℝ := 15 / 32
  have hzζ : ∀ p, ∀ᶠ N in atTop, ∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p) ≤
      exp ((1 / 75) * q ^ Λ p) - 1 := fun p =>
    ((R3entry p).and (hΛ p)).mono fun N ⟨hE, hΛN⟩ => by
      refine (YM_TONN_Continuum.YM_TONN_half_period_thermal (Z N p) (TransferFamily N p) (L0 N p) (hL0 N p)
        (by linarith [hBUV N p]) (j N p) (μ N p) (cc N p) (hfam N p)).trans ?_
      have : q ^ (2 ^ j N p) ≤ q ^ Λ p := by
        rw [← Real.rpow_natCast]
        refine Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num) ?_
        exact_mod_cast hΛN
      have := exp_le_exp.mpr (show (1 / 75) * q ^ (2 ^ j N p) ≤ (1 / 75) * q ^ Λ p by linarith)
      linarith
  have hζ0 : ∀ p, 0 ≤ exp ((1 / 75) * q ^ Λ p) - 1 := fun p => by
    have : 0 ≤ (1 / 75) * q ^ Λ p := by positivity
    linarith [add_one_le_exp ((1 / 75) * q ^ Λ p)]
  have hζ : Tendsto (fun p => exp ((1 / 75) * q ^ Λ p) - 1) atTop (𝓝 0) := by
    have h1 : Tendsto (fun p => q ^ Λ p) atTop (𝓝 0) :=
      (tendsto_rpow_atTop_of_base_lt_one _ (by norm_num) (by norm_num)).comp hΛinf
    have h2 := ((Real.continuous_exp.tendsto _).comp (h1.const_mul (1 / 75))).sub_const 1
    simpa using h2
  have hL53 : ∀ F t, 0 ≤ t → ∀ᶠ p in atTop, ∀ᶠ N in atTop,
      |T F t N p - (fun F N p τ => ∑' l, am F N p 0 (l + 1) * (μ N p (l + 1) / μ N p 0) ^ τ)
          F N p ⌊t / a N⌋₊| ≤
        (∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p)) * (6 * Mo F ^ 2) +
          √((∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p)) * (6 * Mo F ^ 2)) := by
    intro F t ht
    filter_upwards [hhalf t ht] with p hp
    filter_upwards [hp] with N hτ
    obtain ⟨hnn, hmax, h0μ, hrep⟩ := hfam N p
    set r : ℕ → ℝ := fun k => μ N p k / μ N p 0
    set h := 2 ^ j N p * L0 N p
    set τ := ⌊t / a N⌋₊
    have hr0 : r 0 = 1 := div_self h0μ.ne'
    have hr : ∀ k, 0 ≤ r k := fun k => div_nonneg (hnn k) h0μ.le
    have hr1 : ∀ k, r k ≤ 1 := fun k => (div_le_one h0μ).2 (hmax k)
    have hhpos : 0 < h := by have := hL0 N p; positivity
    have hz : Summable (fun k => r k ^ h) := by
      have := ((hrep h hhpos).1).div_const (μ N p 0 ^ h)
      simpa [r, div_pow] using this
    have hb := YM_TONN_Continuum.YM_TONN_bounded_connected_close r (am F N p) (dg F N p) (Mo F) h τ hr0 hr hr1 hz
      hτ (ham F N p) (hams F N p) (hamM F N p) (hdg F N p)
    have hgs : Summable (fun l => r l ^ τ * am F N p 0 l) :=
      Summable.of_nonneg_of_le (fun l => mul_nonneg (pow_nonneg (hr l) τ) (ham F N p 0 l))
        (fun l => by nlinarith [pow_le_one₀ (hr l) (hr1 l) (n := τ), ham F N p 0 l])
        (hams F N p 0)
    have hvac : (∑' l, r l ^ τ * am F N p 0 l) - dg F N p 0 ^ 2 =
        ∑' l, am F N p 0 (l + 1) * r (l + 1) ^ τ := by
      rw [hgs.tsum_eq_zero_add, hr0, one_pow, one_mul, hdiag]
      simp only [mul_comm]; ring
    rw [hvac] at hb
    rw [hT F t N p hτ]
    have hM : 0 ≤ Mo F := le_trans (abs_nonneg _) (hdg F N p 0)
    have hsq := Real.sqrt_nonneg ((∑' k, r (k + 1) ^ h) * (6 * Mo F ^ 2))
    calc _ ≤ 6 * Mo F ^ 2 * ∑' k, r (k + 1) ^ h := hb
      _ ≤ (∑' k, r (k + 1) ^ h) * (6 * Mo F ^ 2) +
            √((∑' k, r (k + 1) ^ h) * (6 * Mo F ^ 2)) := by linarith
  exact YM_TONN_Continuum.YM_TONN_continuum_core a ha ha0 _ hm μ (fun N p => 2 ^ j N p * L0 N p)
    (fun N p => (hfam N p).1) (fun N p => (hfam N p).2.2.1) hgap _ hζ0 hzζ hζ
    (fun F N p l => am F N p 0 l) (fun F N p l => ham F N p 0 l)
    (fun F N p => (summable_nat_add_iff 1).mpr (hams F N p 0))
    (fun F N p τ => ∑' l, am F N p 0 (l + 1) * (μ N p (l + 1) / μ N p 0) ^ τ)
    (fun _ _ _ _ => rfl) T (fun F _ => 6 * Mo F ^ 2)
    (fun F _ => by have := le_trans (abs_nonneg _) (hdg F 0 0 0); positivity) hL53 row S
    hconvN hconvp ν hint hOS ψ hD P hP

end YM001.YM_TONN_BoundedHalf
