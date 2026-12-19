/-
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Spektrale Schwanzkontrolle und Positivzeit-Limes auf der kompaktifizierten Energieachse.

* `YM_TONN_tail`: (1 − e^{−tR}) ν([R,∞)) ≤ S(0) − S(t) für endliche Maße ν auf [0,∞), S(t) = ∫ e^{−tE} dν.
  Kein erstes Moment nötig.
* `YM_TONN_tail_inv`: ν([R,∞)) ≤ (S(0) − S(1/R)) / (1 − e^{−1}).
* Energieachse [0,∞] ↦ u = e^{−E} ∈ [0,1] (`unitInterval`, kompakt, metrisierbar); E = ∞ ↦ u = 0.
  `YM_TONN_posTime_limit`: beschränkte Massen, Träger in u ≤ q = e^{−m} ⇒ Teilfolge, Grenzwahrscheinlichkeitsmaß
  P̄ und Masse w̄ mit w_n ∫ u^{s_n} dP_n → w̄ ∫ u^t dP̄ für jede Folge s_n → t > 0, und ∫ u^t dP̄ ≤ q^t.
  Masse bei u = 0 (E = ∞) trägt für t > 0 nichts bei (0^t = 0): `YM_TONN_atom_zero_invisible`.
No `sorry`.
-/
import Mathlib

open Real Filter Topology MeasureTheory Set unitInterval

namespace YM001.YM_TONN_SpectralLimit

/-! ## 1. Direkte Schwanzungleichung -/

theorem YM_TONN_tail (ν : Measure ℝ) [IsFiniteMeasure ν] (hsupp : ν (Iio 0) = 0) {t R : ℝ}
    (ht : 0 ≤ t) (_hR : 0 ≤ R) :
    (1 - exp (-(t * R))) * ν.real (Ici R) ≤
      (∫ x, exp (-(0 * x)) ∂ν) - ∫ x, exp (-(t * x)) ∂ν := by
  have hae : ∀ᵐ x ∂ν, 0 ≤ x := by
    have hs : {x : ℝ | ¬ 0 ≤ x} = Iio 0 := by ext; simp
    rw [ae_iff, hs]; exact hsupp
  have hb : ∀ s, 0 ≤ s → Integrable (fun x => exp (-(s * x))) ν := fun s hs =>
    Integrable.of_bound (by fun_prop : Continuous fun x => exp (-(s * x))).aestronglyMeasurable 1
      (hae.mono fun x hx => by
        rw [Real.norm_eq_abs, abs_of_pos (exp_pos _)]; exact exp_le_one_iff.2 (by nlinarith))
  rw [← integral_sub (hb 0 le_rfl) (hb t ht)]
  have hind : (1 - exp (-(t * R))) * ν.real (Ici R) =
      ∫ x, (Ici R).indicator (fun _ => 1 - exp (-(t * R))) x ∂ν := by
    rw [integral_indicator_const _ measurableSet_Ici, smul_eq_mul, mul_comm]
  rw [hind]
  refine integral_mono_ae ((integrable_const _).indicator measurableSet_Ici)
    ((hb 0 le_rfl).sub (hb t ht)) (hae.mono fun x hx => ?_)
  by_cases hxR : x ∈ Ici R
  · rw [indicator_of_mem hxR]
    have : exp (-(t * x)) ≤ exp (-(t * R)) := exp_le_exp.2 (by nlinarith [mem_Ici.1 hxR])
    simp only [zero_mul, neg_zero, exp_zero]; linarith
  · rw [indicator_of_notMem hxR]
    simp only [zero_mul, neg_zero, exp_zero, sub_nonneg]
    exact exp_le_one_iff.2 (by nlinarith)

theorem YM_TONN_tail_inv (ν : Measure ℝ) [IsFiniteMeasure ν] (hsupp : ν (Iio 0) = 0) {R : ℝ}
    (hR : 0 < R) :
    ν.real (Ici R) ≤
      ((∫ x, exp (-(0 * x)) ∂ν) - ∫ x, exp (-((1 / R) * x)) ∂ν) / (1 - exp (-1)) := by
  have h := YM_TONN_tail ν hsupp (t := 1 / R) (by positivity) hR.le
  have he : 1 / R * R = 1 := by field_simp
  rw [he] at h
  have hpos : 0 < 1 - exp (-1) := by
    have : exp (-1) < 1 := exp_lt_one_iff.2 (by norm_num)
    linarith
  rw [le_div_iff₀ hpos, mul_comm]; exact h

/-! ## 2. Kompaktifizierte Energieachse -/

/-- u ↦ u^t ist für t > 0 stetig auf [0,1] (einschließlich u = 0, d. h. E = ∞). -/
theorem cont_pow {t : ℝ} (ht : 0 < t) : Continuous fun u : I => (u : ℝ) ^ t :=
  (continuous_subtype_val.rpow_const fun _ => Or.inr ht.le)

/-- Masse bei E = ∞ ist für t > 0 unsichtbar. -/
theorem YM_TONN_atom_zero_invisible {t : ℝ} (ht : 0 < t) : ((0 : I) : ℝ) ^ t = 0 := by
  simp [Real.zero_rpow ht.ne']

/-- Gleichmäßige Stetigkeit in der Zeit auf der kompakten Achse: s_n → t > 0 ⇒ sup_u |u^{s_n} − u^t| → 0. -/
theorem unif_time {t : ℝ} (ht : 0 < t) :
    TendstoUniformly (fun (s : ℝ) (u : I) => (u : ℝ) ^ s) (fun u => (u : ℝ) ^ t) (𝓝 t) := by
  have hU : Ioi (0 : ℝ) ∈ 𝓝 t := Ioi_mem_nhds ht
  refine ContinuousOn.tendstoUniformly hU ?_
  intro x hx
  have hx1 : 0 < x.1 := hx.1
  refine ContinuousAt.continuousWithinAt ?_
  exact (continuous_subtype_val.comp continuous_snd).continuousAt.rpow continuousAt_fst (Or.inr hx1)

/-- **Positivzeit-Limes mit Erhalt der Lücke.** -/
theorem YM_TONN_posTime_limit {C q : ℝ} (P : ℕ → ProbabilityMeasure I) (w : ℕ → ℝ)
    (hw0 : ∀ n, 0 ≤ w n) (hwC : ∀ n, w n ≤ C)
    (hbd : ∀ (n : ℕ) (t : ℝ), 0 < t → ∫ u, (u : ℝ) ^ t ∂(P n : Measure I) ≤ q ^ t) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ (Pb : ProbabilityMeasure I) (wb : ℝ), 0 ≤ wb ∧ wb ≤ C ∧
      Tendsto (fun n => w (φ n)) atTop (𝓝 wb) ∧ ∀ t, 0 < t → (∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)) ≤ q ^ t ∧
        ∀ s : ℕ → ℝ, Tendsto s atTop (𝓝 t) →
          Tendsto (fun n => w (φ n) * ∫ u, (u : ℝ) ^ (s n) ∂(P (φ n) : Measure I)) atTop
            (𝓝 (wb * ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I))) := by
  obtain ⟨wb, hwb, ψ, hψ, hwlim⟩ :=
    (isCompact_Icc : IsCompact (Icc 0 C)).tendsto_subseq (x := w) fun n => ⟨hw0 n, hwC n⟩
  obtain ⟨Pb, -, χ, hχ, hPlim⟩ :=
    (isCompact_univ : IsCompact (univ : Set (ProbabilityMeasure I))).tendsto_subseq
      (x := P ∘ ψ) fun _ => trivial
  refine ⟨ψ ∘ χ, hψ.comp hχ, Pb, wb, hwb.1, hwb.2, hwlim.comp hχ.tendsto_atTop, fun t ht => ?_⟩
  set f : BoundedContinuousFunction I ℝ :=
    BoundedContinuousFunction.mkOfCompact ⟨fun u : I => (u : ℝ) ^ t, cont_pow ht⟩ with hf
  have hint : Tendsto (fun n => ∫ u, (u : ℝ) ^ t ∂(P (ψ (χ n)) : Measure I)) atTop
      (𝓝 (∫ u, (u : ℝ) ^ t ∂(Pb : Measure I))) := by
    have := (ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.1 hPlim) f
    simpa [f] using this
  have hw' : Tendsto (fun n => w (ψ (χ n))) atTop (𝓝 wb) := hwlim.comp hχ.tendsto_atTop
  have hle : ∀ n, ∫ u, (u : ℝ) ^ t ∂(P (ψ (χ n)) : Measure I) ≤ q ^ t := fun n => hbd _ t ht
  refine ⟨le_of_tendsto' hint hle, fun s hs => ?_⟩
  refine hw'.mul ?_
  -- uniform closeness of u^{s n} and u^t
  rw [Metric.tendsto_atTop] at hint ⊢
  intro ε hε
  obtain ⟨N1, hN1⟩ := hint (ε / 2) (by positivity)
  have hU := Metric.tendstoUniformly_iff.1 (unif_time ht) (ε / 4) (by positivity)
  obtain ⟨N2, hN2⟩ := eventually_atTop.1 (hs.eventually hU)
  refine ⟨max N1 N2, fun n hn => ?_⟩
  have h1 := hN1 n (le_of_max_le_left hn)
  have h2 := hN2 n (le_of_max_le_right hn)
  have hdiff : |∫ u, (u : ℝ) ^ (s n) ∂(P (ψ (χ n)) : Measure I) -
      ∫ u, (u : ℝ) ^ t ∂(P (ψ (χ n)) : Measure I)| ≤ ε / 4 := by
    have hmeas : AEStronglyMeasurable (fun u : I => (u : ℝ) ^ (s n)) (P (ψ (χ n)) : Measure I) :=
      (Measurable.pow_const measurable_subtype_coe _).aestronglyMeasurable
    have hi1 : Integrable (fun u : I => (u : ℝ) ^ (s n)) (P (ψ (χ n)) : Measure I) := by
      refine Integrable.of_bound hmeas (|(1 : ℝ) ^ t| + ε / 4) (Eventually.of_forall fun u => ?_)
      have := h2 u
      rw [dist_comm, Real.dist_eq] at this
      have hut : |(u : ℝ) ^ t| ≤ |(1 : ℝ) ^ t| := by
        rw [one_rpow, abs_one, abs_of_nonneg (Real.rpow_nonneg u.2.1 _)]
        exact Real.rpow_le_one u.2.1 u.2.2 ht.le
      rw [Real.norm_eq_abs]
      calc |(u : ℝ) ^ s n| ≤ |(u : ℝ) ^ t| + |(u : ℝ) ^ s n - (u : ℝ) ^ t| := by
            have := abs_sub_abs_le_abs_sub ((u : ℝ) ^ s n) ((u : ℝ) ^ t); linarith
        _ ≤ _ := by linarith
    have hi2 : Integrable (fun u : I => (u : ℝ) ^ t) (P (ψ (χ n)) : Measure I) := f.integrable _
    rw [← integral_sub hi1 hi2]
    rw [← Real.norm_eq_abs]
    calc _ ≤ ∫ _u, ε / 4 ∂(P (ψ (χ n)) : Measure I) := by
          refine norm_integral_le_of_norm_le (integrable_const (ε / 4)) (Eventually.of_forall fun u => ?_)
          have := h2 u
          rw [dist_comm, Real.dist_eq] at this
          rw [Real.norm_eq_abs]; exact this.le
      _ = ε / 4 := by simp
  rw [Real.dist_eq] at h1 ⊢
  calc _ ≤ |∫ u, (u : ℝ) ^ (s n) ∂(P (ψ (χ n)) : Measure I) -
          ∫ u, (u : ℝ) ^ t ∂(P (ψ (χ n)) : Measure I)| +
        |∫ u, (u : ℝ) ^ t ∂(P (ψ (χ n)) : Measure I) - ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)| :=
        abs_sub_le _ _ _
    _ < ε := by linarith

/-- **Schwanzungleichung auf der kompakten Achse** (u = e^{−E}, E ≥ R ⇔ u ≤ e^{−R}):
(1 − e^{−tR}) · P{u ≤ e^{−R}} ≤ 1 − ∫ u^t dP, also mit Masse w: Schwanz ≤ S(0) − S(t). -/
theorem YM_TONN_tail_compact (P : ProbabilityMeasure I) {t R : ℝ} (ht : 0 < t) (hR : 0 ≤ R) :
    (1 - exp (-(t * R))) * (P : Measure I).real {u | (u : ℝ) ≤ exp (-R)} ≤
      1 - ∫ u, (u : ℝ) ^ t ∂(P : Measure I) := by
  have hms : MeasurableSet {u : I | (u : ℝ) ≤ exp (-R)} :=
    measurableSet_le measurable_subtype_coe measurable_const
  have hi : Integrable (fun u : I => (u : ℝ) ^ t) (P : Measure I) :=
    (BoundedContinuousFunction.mkOfCompact ⟨fun u : I => (u : ℝ) ^ t, cont_pow ht⟩).integrable _
  have h1 : (1 : ℝ) - ∫ u, (u : ℝ) ^ t ∂(P : Measure I) = ∫ u, (1 - (u : ℝ) ^ t) ∂(P : Measure I) := by
    rw [integral_sub (integrable_const 1) hi]; simp
  have hind : (1 - exp (-(t * R))) * (P : Measure I).real {u | (u : ℝ) ≤ exp (-R)} =
      ∫ u, {u : I | (u : ℝ) ≤ exp (-R)}.indicator (fun _ => 1 - exp (-(t * R))) u ∂(P : Measure I) := by
    rw [integral_indicator_const _ hms, smul_eq_mul, mul_comm]
  rw [h1, hind]
  refine integral_mono ((integrable_const _).indicator hms) ((integrable_const 1).sub hi) fun u => ?_
  have hu1 : (u : ℝ) ^ t ≤ 1 := Real.rpow_le_one u.2.1 u.2.2 ht.le
  by_cases hu : u ∈ {u : I | (u : ℝ) ≤ exp (-R)}
  · rw [indicator_of_mem hu]
    have : (u : ℝ) ^ t ≤ exp (-R) ^ t := Real.rpow_le_rpow u.2.1 hu ht.le
    rw [← Real.exp_mul] at this
    have he : -R * t = -(t * R) := by ring
    rw [he] at this; linarith
  · rw [indicator_of_notMem hu]; linarith

/-! ## 3. Diskrete Gitter-Spektralgewichte als Wahrscheinlichkeitsmaß auf [0,1] -/

theorem YM_TONN_discrete_rep (c : ℕ → ℝ) (hc : ∀ l, 0 ≤ c l) (hcs : Summable c) (u : ℕ → I) :
    ∃ P : ProbabilityMeasure I,
      (∀ s : ℝ, 0 < s → (∑' l, c l) * ∫ x, (x : ℝ) ^ s ∂(P : Measure I) = ∑' l, c l * (u l : ℝ) ^ s) ∧
      ∀ q : ℝ, 0 ≤ q → (∀ l, (u l : ℝ) ≤ q) → ∀ s : ℝ, 0 < s → ∫ x, (x : ℝ) ^ s ∂(P : Measure I) ≤ q ^ s := by
  set W := ∑' l, c l with hW
  have hW0 : 0 ≤ W := tsum_nonneg hc
  rcases hW0.eq_or_lt with h0 | hpos
  · -- W = 0: alle Gewichte verschwinden
    have hcz : ∀ l, c l = 0 := fun l => by
      have := hcs.le_tsum l (fun j _ => hc j)
      linarith [hc l]
    refine ⟨⟨Measure.dirac 0, inferInstance⟩, fun s hs => ?_, fun q hq _ s hs => ?_⟩
    · simp [hcz, ← h0]
    · rw [ProbabilityMeasure.coe_mk, integral_dirac]
      simp [Real.zero_rpow hs.ne', Real.rpow_nonneg hq]
  · set μ : Measure I := Measure.sum fun l => ENNReal.ofReal (c l / W) • Measure.dirac (u l)
    have huniv : μ univ = 1 := by
      rw [Measure.sum_apply _ MeasurableSet.univ]
      simp only [Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
      rw [← ENNReal.ofReal_tsum_of_nonneg (fun l => div_nonneg (hc l) hpos.le) (hcs.div_const W),
        tsum_div_const, div_self hpos.ne', ENNReal.ofReal_one]
    have : IsProbabilityMeasure μ := ⟨huniv⟩
    have hval : ∀ s : ℝ, 0 < s → ∫ x, (x : ℝ) ^ s ∂μ = ∑' l, c l / W * (u l : ℝ) ^ s := by
      intro s hs
      have hi : Integrable (fun x : I => (x : ℝ) ^ s) μ :=
        Integrable.of_bound ((Measurable.pow_const measurable_subtype_coe _).aestronglyMeasurable) 1
          (Eventually.of_forall fun x => by
            rw [Real.norm_eq_abs, abs_of_nonneg (Real.rpow_nonneg x.2.1 _)]
            exact Real.rpow_le_one x.2.1 x.2.2 hs.le)
      rw [integral_sum_measure hi]
      congr 1; ext l
      rw [integral_smul_measure, integral_dirac, ENNReal.toReal_ofReal (div_nonneg (hc l) hpos.le),
        smul_eq_mul]
    refine ⟨⟨μ, inferInstance⟩, fun s hs => ?_, fun q hq hu s hs => ?_⟩
    · rw [ProbabilityMeasure.coe_mk, hval s hs, ← tsum_mul_left]
      congr 1; ext l; field_simp
    · rw [ProbabilityMeasure.coe_mk, hval s hs]
      have hs1 : Summable fun l => c l / W := hcs.div_const W
      calc ∑' l, c l / W * (u l : ℝ) ^ s ≤ ∑' l, c l / W * q ^ s := by
            refine Summable.tsum_le_tsum (fun l => ?_) ?_ (hs1.mul_right _)
            · exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (u l).2.1 (hu l) hs.le)
                (div_nonneg (hc l) hpos.le)
            · refine Summable.of_nonneg_of_le (fun l => mul_nonneg (div_nonneg (hc l) hpos.le)
                (Real.rpow_nonneg (u l).2.1 _)) (fun l => ?_) hs1
              exact mul_le_of_le_one_right (div_nonneg (hc l) hpos.le)
                (Real.rpow_le_one (u l).2.1 (u l).2.2 hs.le)
        _ = q ^ s := by rw [tsum_mul_right, tsum_div_const, ← hW, div_self hpos.ne', one_mul]

end YM001.YM_TONN_SpectralLimit
