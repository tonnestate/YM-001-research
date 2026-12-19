/-
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Positivzeit-Spektrallücke iterierter Teilfolgen-Limiten, ohne hconvN/hconvp und ohne Straffheit bei t = 0.

`YM_TONN_posTime_gap`: Unter den Gitterdaten der Theorem-A-Kette (TransferFamily, hfam, beschränkte
Einsetzungsdaten, hT in Halbperiodenform, hhalf) und R3entry gibt es eine Volumen-Teilfolge ψ, für jedes
Volumen eine Gitter-Teilfolge φ k, ein Wahrscheinlichkeitsmaß P̄ auf der kompaktifizierten Achse u = e^{−E} ∈ [0,1]
(u = 0 ↔ E = ∞) und eine Masse w̄ ≤ Mo² mit
  * ∫ u^t dP̄ ≤ e^{−m t} für t > 0 (m = log(32/15)/ℓ0, Lücke bleibt im Limes erhalten),
  * T(t, φ k n, ψ k) → w̄ ∫ u^t dP̄ iteriert (erst n, dann k), für jedes t > 0.
Masse bei E = ∞ (u = 0) trägt für t > 0 nicht bei (`YM_TONN_atom_zero_invisible`).
Kein Bernstein–Widder, keine Momentenschranke. No `sorry`.
-/
import Mathlib
import YM001.YM_TONN_TheoremAChain
import YM001.YM_TONN_SpectralLimit

open Real Filter Topology MeasureTheory Set unitInterval
open YM001.YM_TONN_SpectralLimit YM001.YM_TONN_TheoremAChain

namespace YM001.YM_TONN_PosTimeGap

/-- Gitterzeit a⌊t/a⌋ → t. -/
theorem floor_time (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0)) {t : ℝ}
    (ht : 0 ≤ t) : Tendsto (fun N => a N * ⌊t / a N⌋₊) atTop (𝓝 t) := by
  have hlo : ∀ N, t - a N ≤ a N * ⌊t / a N⌋₊ := fun N => by
    have h1 := Nat.lt_floor_add_one (t / a N)
    rw [div_lt_iff₀ (ha N)] at h1
    nlinarith
  have hhi : ∀ N, a N * ⌊t / a N⌋₊ ≤ t := fun N => by
    have h1 := Nat.floor_le (div_nonneg ht (ha N).le)
    rw [le_div_iff₀ (ha N)] at h1
    linarith
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le ?_ tendsto_const_nhds hlo hhi
  simpa using (tendsto_const_nhds (x := t)).sub ha0

theorem YM_TONN_posTime_gap
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N p, 0 < L0 N p) (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (Z : ℕ → ℕ → YM_TONN_WeightedGrover.Rect → ℝ)
    (TransferFamily : ∀ N p, YM_TONN_Continuum.TransferFamily (Z N p))
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      YM_TONN_WeightedGrover.rectDefect (Z N p) (YM_TONN_WeightedGrover.A1 (L0 N p : ℝ)) < 1 / 160)
    (j : ℕ → ℕ → ℕ) (μ : ℕ → ℕ → ℕ → ℝ) (cc : ℕ → ℕ → ℝ)
    (hfam : ∀ N p, YM_TONN_Continuum.IsTransferFamily (Z N p) 0
      (YM_TONN_WeightedGrover.A1 ((2 ^ (j N p + 1) * L0 N p : ℕ) : ℝ)) (μ N p) (cc N p))
    (Λ : ℕ → ℝ) (hΛ : ∀ p, ∀ᶠ N in atTop, Λ p ≤ (2 : ℝ) ^ j N p) (hΛinf : Tendsto Λ atTop atTop)
    (am : ℕ → ℕ → ℕ → ℕ → ℝ) (dg : ℕ → ℕ → ℕ → ℝ) (Mo : ℝ)
    (ham : ∀ N p k l, 0 ≤ am N p k l) (hams : ∀ N p k, Summable (am N p k))
    (hamM : ∀ N p k, ∑' l, am N p k l ≤ Mo ^ 2) (hdg : ∀ N p k, |dg N p k| ≤ Mo)
    (hdiag : ∀ N p, am N p 0 0 = dg N p 0 ^ 2)
    (T : ℝ → ℕ → ℕ → ℝ)
    (hT : ∀ t N p, ⌊t / a N⌋₊ ≤ 2 ^ j N p * L0 N p → T t N p =
      (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p) - ⌊t / a N⌋₊) *
          ∑' l, (μ N p l / μ N p 0) ^ ⌊t / a N⌋₊ * am N p k l) /
        (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p))) -
      ((∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p)) * dg N p k) /
        (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p)))) ^ 2)
    (hhalf : ∀ t, 0 ≤ t → ∀ᶠ p in atTop, ∀ᶠ N in atTop, ⌊t / a N⌋₊ ≤ 2 ^ j N p * L0 N p) :
    ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ ∃ φ : ℕ → ℕ → ℕ, (∀ k, StrictMono (φ k)) ∧
      ∃ (Pb : ProbabilityMeasure I) (wb : ℝ), 0 ≤ wb ∧ wb ≤ Mo ^ 2 ∧
        (∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop, |T 0 (φ k n) (ψ k) - wb| < ε) ∧
        ∀ t, 0 < t → (∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)) ≤ exp (-(log (32 / 15) / ℓ0 * t)) ∧
          ∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop,
            |T t (φ k n) (ψ k) - wb * ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)| < ε := by
  classical
  set m := log (32 / 15) / ℓ0 with hm_def
  have hpos : ∀ N p, 0 < 2 ^ (j N p + 1) * L0 N p := fun N p => by have := hL0 N p; positivity
  -- uniforme physikalische Lücke aus R3entry (D20 + TransferGap)
  have hgap : ∀ p, ∀ᶠ N in atTop, ∀ k, k ≠ 0 → μ N p k ≤ μ N p 0 * exp (-(a N * m)) := fun p =>
    (R3entry p).mono fun N hE =>
      YM_TONN_uniform_physical_gap (Θ := Unit) (fun _ => a N) (fun _ => L0 N p) ℓ0 (fun _ => ha N)
        (fun _ => hL0 N p) (fun _ => hphys N p) (fun _ => Z N p)
        (fun _ => YM_TONN_Continuum.YM_TONN_transferRep_of_family (Z N p) (TransferFamily N p))
        (fun _ => 0) (fun _ => le_refl 0) (fun _ => by simpa using hE) () (j N p + 1) (μ N p) _ (cc N p)
        (YM_TONN_Continuum.YM_TONN_spectrum_of_family (Z N p) _ (hpos N p) (μ N p) (cc N p) (hfam N p))
  set q0 : ℝ := 15 / 32
  have hzζ : ∀ p, ∀ᶠ N in atTop, ∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p) ≤
      exp ((1 / 75) * q0 ^ Λ p) - 1 := fun p =>
    ((R3entry p).and (hΛ p)).mono fun N ⟨hE, hΛN⟩ => by
      refine (YM_TONN_Continuum.YM_TONN_half_period_thermal (Z N p) (TransferFamily N p) (L0 N p) (hL0 N p)
        hE.le (j N p) (μ N p) (cc N p) (hfam N p)).trans ?_
      have : q0 ^ (2 ^ j N p) ≤ q0 ^ Λ p := by
        rw [← Real.rpow_natCast]
        refine Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num) ?_
        exact_mod_cast hΛN
      have := exp_le_exp.mpr (show (1 / 75) * q0 ^ (2 ^ j N p) ≤ (1 / 75) * q0 ^ Λ p by linarith)
      linarith
  have hζ : Tendsto (fun p => exp ((1 / 75) * q0 ^ Λ p) - 1) atTop (𝓝 0) := by
    have h1 : Tendsto (fun p => q0 ^ Λ p) atTop (𝓝 0) :=
      (tendsto_rpow_atTop_of_base_lt_one _ (by norm_num) (by norm_num)).comp hΛinf
    have h2 := ((Real.continuous_exp.tendsto _).comp (h1.const_mul (1 / 75))).sub_const 1
    simpa using h2
  -- Gitterkorrelator ≈ verbundene Spektralsumme (Halbperiode)
  have hclose : ∀ t N p, ⌊t / a N⌋₊ ≤ 2 ^ j N p * L0 N p →
      |T t N p - ∑' l, am N p 0 (l + 1) * (μ N p (l + 1) / μ N p 0) ^ ⌊t / a N⌋₊| ≤
        6 * Mo ^ 2 * ∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p) := by
    intro t N p hτ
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
    have hb := YM_TONN_Continuum.YM_TONN_bounded_connected_close r (am N p) (dg N p) Mo h τ hr0 hr hr1 hz
      hτ (ham N p) (hams N p) (hamM N p) (hdg N p)
    have hgs : Summable (fun l => r l ^ τ * am N p 0 l) :=
      Summable.of_nonneg_of_le (fun l => mul_nonneg (pow_nonneg (hr l) τ) (ham N p 0 l))
        (fun l => by nlinarith [pow_le_one₀ (hr l) (hr1 l) (n := τ), ham N p 0 l])
        (hams N p 0)
    have hvac : (∑' l, r l ^ τ * am N p 0 l) - dg N p 0 ^ 2 =
        ∑' l, am N p 0 (l + 1) * r (l + 1) ^ τ := by
      rw [hgs.tsum_eq_zero_add, hr0, one_pow, one_mul, hdiag]
      simp only [mul_comm]; ring
    rw [hvac] at hb
    rw [hT t N p hτ]
    exact hb
  -- konkrete positive Gitter-Spektralmaße auf u = r^{1/a} ∈ [0,1]
  have hr01 : ∀ N p k, 0 ≤ μ N p k / μ N p 0 ∧ μ N p k / μ N p 0 ≤ 1 := fun N p k => by
    obtain ⟨hnn, hmax, h0μ, -⟩ := hfam N p
    exact ⟨div_nonneg (hnn k) h0μ.le, (div_le_one h0μ).2 (hmax k)⟩
  let u : ℕ → ℕ → ℕ → I := fun N p l => ⟨(μ N p (l + 1) / μ N p 0) ^ (1 / a N),
    Real.rpow_nonneg (hr01 N p (l + 1)).1 _,
    Real.rpow_le_one (hr01 N p (l + 1)).1 (hr01 N p (l + 1)).2 (by have := ha N; positivity)⟩
  have hrepr := fun N p => YM_TONN_discrete_rep (fun l => am N p 0 (l + 1)) (fun l => ham N p 0 (l + 1))
      ((summable_nat_add_iff 1).mpr (hams N p 0)) (u N p)
  choose P hPid hPbd using hrepr
  have hW : ∀ N p, ∑' l, am N p 0 (l + 1) ≤ Mo ^ 2 := fun N p => by
    have := (hams N p 0).tsum_eq_zero_add
    have h0 := ham N p 0 0
    linarith [hamM N p 0]
  have hVid : ∀ N p (τ : ℕ), 0 < a N * τ →
      ∑' l, am N p 0 (l + 1) * (μ N p (l + 1) / μ N p 0) ^ τ =
        (∑' l, am N p 0 (l + 1)) * ∫ x, (x : ℝ) ^ (a N * τ) ∂(P N p : Measure I) := by
    intro N p τ hs
    rw [hPid N p _ hs]
    refine tsum_congr fun l => ?_
    congr 1
    show _ = ((μ N p (l + 1) / μ N p 0) ^ (1 / a N)) ^ (a N * τ)
    rw [← Real.rpow_mul (hr01 N p (l + 1)).1,
      show 1 / a N * (a N * τ) = (τ : ℝ) by field_simp [(ha N).ne'], Real.rpow_natCast]
  choose N0 hN0 using fun p => eventually_atTop.1 (hgap p)
  have hub : ∀ p n l, (u (N0 p + n) p l : ℝ) ≤ exp (-m) := by
    intro p n l
    have hg := hN0 p (N0 p + n) (Nat.le_add_right _ _) (l + 1) (Nat.succ_ne_zero l)
    obtain ⟨-, -, h0μ, -⟩ := hfam (N0 p + n) p
    have hr : μ (N0 p + n) p (l + 1) / μ (N0 p + n) p 0 ≤ exp (-(a (N0 p + n) * m)) := by
      rw [div_le_iff₀ h0μ]; linarith
    show (μ (N0 p + n) p (l + 1) / μ (N0 p + n) p 0) ^ (1 / a (N0 p + n)) ≤ exp (-m)
    calc _ ≤ (exp (-(a (N0 p + n) * m))) ^ (1 / a (N0 p + n)) :=
          Real.rpow_le_rpow (hr01 _ p (l + 1)).1 hr (by have := ha (N0 p + n); positivity)
      _ = exp (-m) := by
          rw [← Real.exp_mul]; congr 1; field_simp [(ha (N0 p + n)).ne']
  -- innerer Limes je Volumen
  have inner := fun p => YM_TONN_posTime_limit (C := Mo ^ 2) (q := exp (-m))
      (fun n => P (N0 p + n) p) (fun n => ∑' l, am (N0 p + n) p 0 (l + 1))
      (fun n => tsum_nonneg fun l => ham _ _ 0 _) (fun n => hW _ _)
      (fun n t ht => hPbd _ _ (exp (-m)) (exp_pos _).le (hub p n) t ht)
  choose φ0 hφ0 Pp wp hwp0 hwpC hwpl hpl using inner
  -- äußerer Limes über Volumina
  obtain ⟨ψ, hψ, Pb, wb, hwb0, hwbC, hwbl, hout⟩ :=
    YM_TONN_posTime_limit (C := Mo ^ 2) (q := exp (-m)) Pp wp hwp0 hwpC (fun p t ht => (hpl p t ht).1)
  refine ⟨ψ, hψ, fun k n => N0 (ψ k) + φ0 (ψ k) n,
    fun k x y hxy => Nat.add_lt_add_left (hφ0 (ψ k) hxy) _, Pb, wb, hwb0, hwbC, ?_, fun t ht => ⟨?_, ?_⟩⟩
  · -- t = 0: Wcorr(0) → w̄ (Gesamtmasse, einschließlich Masse bei E = ∞)
    intro ε hε
    have hζk : Tendsto (fun k => 6 * Mo ^ 2 * (exp ((1 / 75) * q0 ^ Λ (ψ k)) - 1)) atTop (𝓝 0) := by
      simpa using (hζ.comp hψ.tendsto_atTop).const_mul (6 * Mo ^ 2)
    have hev1 := (Metric.tendsto_nhds.1 hwbl) (ε / 3) (by positivity)
    have hev2 := (Metric.tendsto_nhds.1 hζk) (ε / 3) (by positivity)
    have hev3 := hψ.tendsto_atTop.eventually (hhalf 0 le_rfl)
    filter_upwards [hev1, hev2, hev3] with k h1 h2 h3
    set p := ψ k
    have htend : Tendsto (fun n => N0 p + φ0 p n) atTop atTop :=
      tendsto_atTop_mono (fun n => ((hφ0 p).id_le n).trans (Nat.le_add_left _ _)) tendsto_id
    have hev4 := (Metric.tendsto_nhds.1 (hwpl p)) (ε / 3) (by positivity)
    have hev5 := htend.eventually h3
    have hev6 := htend.eventually (hzζ p)
    filter_upwards [hev4, hev5, hev6] with n h4 h5 h6
    set N := N0 p + φ0 p n with hN
    have hc := hclose 0 N p h5
    simp only [zero_div, Nat.floor_zero, pow_zero, mul_one] at hc
    rw [Real.dist_eq] at h1 h4
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (by
      have : 0 ≤ exp ((1 / 75) * q0 ^ Λ p) - 1 := by
        have : 0 ≤ (1 / 75) * q0 ^ Λ p := by positivity
        linarith [add_one_le_exp ((1 / 75) * q0 ^ Λ p)]
      positivity)] at h2
    have hc' : 6 * Mo ^ 2 * ∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p) ≤
        6 * Mo ^ 2 * (exp ((1 / 75) * q0 ^ Λ p) - 1) :=
      mul_le_mul_of_nonneg_left h6 (by positivity)
    have := abs_sub_le (T 0 N p) (∑' l, am N p 0 (l + 1)) wb
    have := abs_sub_le (∑' l, am N p 0 (l + 1)) (wp p) wb
    simp only [zero_div, Nat.floor_zero] at h5 ⊢
    linarith
  · calc _ ≤ exp (-m) ^ t := (hout t ht).1
      _ = exp (-(m * t)) := by rw [← Real.exp_mul]; ring_nf
  · intro ε hε
    have hrow : Tendsto (fun k => wp (ψ k) * ∫ u, (u : ℝ) ^ t ∂(Pp (ψ k) : Measure I)) atTop
        (𝓝 (wb * ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I))) :=
      (hout t ht).2 (fun _ => t) tendsto_const_nhds
    have hs := floor_time a ha ha0 ht.le
    have hζk : Tendsto (fun k => 6 * Mo ^ 2 * (exp ((1 / 75) * q0 ^ Λ (ψ k)) - 1)) atTop (𝓝 0) := by
      simpa using (hζ.comp hψ.tendsto_atTop).const_mul (6 * Mo ^ 2)
    have hev1 := (Metric.tendsto_nhds.1 hrow) (ε / 3) (by positivity)
    have hev2 := (Metric.tendsto_nhds.1 hζk) (ε / 3) (by positivity)
    have hev3 := hψ.tendsto_atTop.eventually (hhalf t ht.le)
    filter_upwards [hev1, hev2, hev3] with k h1 h2 h3
    set p := ψ k
    have htend : Tendsto (fun n => N0 p + φ0 p n) atTop atTop :=
      tendsto_atTop_mono (fun n => ((hφ0 p).id_le n).trans (Nat.le_add_left _ _)) tendsto_id
    have hin := (hpl p t ht).2 (fun n => a (N0 p + φ0 p n) * ⌊t / a (N0 p + φ0 p n)⌋₊) (hs.comp htend)
    have hev4 := (Metric.tendsto_nhds.1 hin) (ε / 3) (by positivity)
    have hev5 := htend.eventually h3
    have hev6 := htend.eventually (hzζ p)
    have hev7 := htend.eventually (ha0.eventually (gt_mem_nhds ht))
    filter_upwards [hev4, hev5, hev6, hev7] with n h4 h5 h6 h7
    set N := N0 p + φ0 p n with hN
    have hτ1 : 1 ≤ ⌊t / a N⌋₊ := Nat.one_le_floor_iff _ |>.2 ((one_le_div (ha N)).2 h7.le)
    have hspos : 0 < a N * ⌊t / a N⌋₊ := mul_pos (ha N) (by exact_mod_cast hτ1)
    have hc := hclose t N p h5
    rw [hVid N p _ hspos] at hc
    rw [Real.dist_eq] at h1 h4
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (by
      have : 0 ≤ exp ((1 / 75) * q0 ^ Λ p) - 1 := by
        have : 0 ≤ (1 / 75) * q0 ^ Λ p := by positivity
        linarith [add_one_le_exp ((1 / 75) * q0 ^ Λ p)]
      positivity)] at h2
    have hc' : 6 * Mo ^ 2 * ∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p) ≤
        6 * Mo ^ 2 * (exp ((1 / 75) * q0 ^ Λ p) - 1) :=
      mul_le_mul_of_nonneg_left h6 (by positivity)
    calc |T t N p - wb * ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)|
        ≤ |T t N p - (∑' l, am N p 0 (l + 1)) * ∫ x, (x : ℝ) ^ (a N * ⌊t / a N⌋₊) ∂(P N p : Measure I)| +
          |(∑' l, am N p 0 (l + 1)) * ∫ x, (x : ℝ) ^ (a N * ⌊t / a N⌋₊) ∂(P N p : Measure I) -
              wp p * ∫ u, (u : ℝ) ^ t ∂(Pp p : Measure I)| +
          |wp p * ∫ u, (u : ℝ) ^ t ∂(Pp p : Measure I) - wb * ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)| := by
          have := abs_sub_le (T t N p)
            ((∑' l, am N p 0 (l + 1)) * ∫ x, (x : ℝ) ^ (a N * ⌊t / a N⌋₊) ∂(P N p : Measure I))
            (wb * ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I))
          have := abs_sub_le
            ((∑' l, am N p 0 (l + 1)) * ∫ x, (x : ℝ) ^ (a N * ⌊t / a N⌋₊) ∂(P N p : Measure I))
            (wp p * ∫ u, (u : ℝ) ^ t ∂(Pp p : Measure I)) (wb * ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I))
          linarith
      _ < ε := by linarith

end YM001.YM_TONN_PosTimeGap
