/-
YM_TONN_ formalization, YM-001 (2026-12-19).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Measure of "holonomies in Q, all other non-tree links in balls around their targets" in the axial
coordinates: product of the single-site measure `μ4 Q` and `m` ball volumes. Standard axioms only.
-/
import YM001.YM_TONN_SU2Box

open Function Finset MeasureTheory Metric Quaternion
open scoped Quaternion

noncomputable section

namespace YM001.YM_TONN_SU2BoxVol

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_Axial YM001.YM_TONN_AxialSU2 YM001.YM_TONN_SU2
  YM001.YM_TONN_SU2Single YM001.YM_TONN_SU2Box

variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)]

/-- `Fin 4 → SU2` as nested products. -/
def e4 : (Fin 4 → SU2) ≃ᵐ Ω4 :=
  (MeasurableEquiv.piFinSuccAbove (fun _ => SU2) 0).trans
    (MeasurableEquiv.prodCongr (MeasurableEquiv.refl SU2)
      ((MeasurableEquiv.piFinSuccAbove (fun _ => SU2) 0).trans
        (MeasurableEquiv.prodCongr (MeasurableEquiv.refl SU2) MeasurableEquiv.finTwoArrow)))

lemma e4_apply (c : Fin 4 → SU2) : e4 c = (c 0, (c 1, (c 2, c 3))) := by
  simp [e4, MeasurableEquiv.piFinSuccAbove, MeasurableEquiv.finTwoArrow]
  rfl

lemma mp_e4 : MeasurePreserving e4 (Measure.pi fun _ : Fin 4 => haarSU2) μ4 := by
  unfold e4 μ4
  refine (measurePreserving_piFinSuccAbove (fun _ : Fin 4 => haarSU2) 0).trans ?_
  refine (MeasurePreserving.id haarSU2).prod ?_
  refine (measurePreserving_piFinSuccAbove (fun _ : Fin 3 => haarSU2) 0).trans ?_
  exact (MeasurePreserving.id haarSU2).prod (measurePreserving_finTwoArrow haarSU2)

/-- Holonomy links indexed by direction. -/
def hE : Fin 4 ≃ {e : Site n × Fin 4 // isH e} where
  toFun μ := ⟨(Hs μ, μ), isH_Hs μ⟩
  invFun e := e.1.2
  left_inv μ := rfl
  right_inv e := by
    obtain ⟨⟨x, μ⟩, h⟩ := e
    apply Subtype.ext
    simp only
    rw [isH_site h]

/-- Holonomy vector from the holonomy coordinates. -/
def hA (a : {e : Site n × Fin 4 // isH e} → SU2) : Ω4 := e4 (fun μ => a (hE μ))

lemma mp_hA : MeasurePreserving (hA (n := n)) (Measure.pi fun _ => haarSU2) μ4 := by
  have h1 : MeasurePreserving (fun a : {e : Site n × Fin 4 // isH e} → SU2 => fun μ => a (hE μ))
      (Measure.pi fun _ => haarSU2) (Measure.pi fun _ => haarSU2) := by
    have := (measurePreserving_piCongrLeft (fun _ => haarSU2) (hE (n := n))).symm
    convert this using 1
    funext a μ
    simp [MeasurableEquiv.piCongrLeft, Equiv.piCongrLeft_symm_apply]
  exact mp_e4.comp h1

/-- Targets from the holonomy coordinates. -/
def tA (a : {e : Site n × Fin 4 // isH e} → SU2) (e : Site n × Fin 4) : SU2 :=
  tgt (fun μ => a (hE μ)) e

/-- The event: holonomies in `Q`, other non-tree links within `ρ` of their targets. -/
def Ev (Q : Set Ω4) (ρ : ℝ) : Set (Site n × Fin 4 → SU2) :=
  {W | hv W ∈ Q ∧ ∀ e, ¬ isTree e → ¬ isH e → dist (W e) (tgt (hol (κ W)) e) < ρ}

/-- Number of links that are neither tree nor holonomy links. -/
def mR (n : Fin 4 → ℕ) [∀ μ, NeZero (n μ)] : ℕ :=
  (univ.filter fun e : {e : Site n × Fin 4 // ¬ isH e} => ¬ isTree e.1).card

lemma measurable_tgt_hol (e : Site n × Fin 4) :
    Measurable fun W : Site n × Fin 4 → SU2 => tgt (hol (κ W)) e := by
  unfold tgt
  split_ifs
  · simp only [hol_κ]; exact measurable_pi_apply _
  · exact measurable_const

lemma measurableSet_Ev {Q : Set Ω4} (hQ : MeasurableSet Q) (ρ : ℝ) :
    MeasurableSet (Ev (n := n) Q ρ) := by
  have : Ev (n := n) Q ρ = hv ⁻¹' Q ∩ ⋂ e : Site n × Fin 4,
      {W | ¬ isTree e → ¬ isH e → dist (W e) (tgt (hol (κ W)) e) < ρ} := by
    ext W; simp [Ev]
  rw [this]
  refine (measurable_hv hQ).inter (MeasurableSet.iInter fun e => ?_)
  by_cases h : ¬ isTree e ∧ ¬ isH e
  · have : {W : Site n × Fin 4 → SU2 | ¬ isTree e → ¬ isH e → dist (W e) (tgt (hol (κ W)) e) < ρ} =
        {W | dist (W e) (tgt (hol (κ W)) e) < ρ} := by ext W; simp [h.1, h.2]
    rw [this]
    exact measurableSet_lt ((measurable_pi_apply e).dist (measurable_tgt_hol e)) measurable_const
  · have : {W : Site n × Fin 4 → SU2 | ¬ isTree e → ¬ isH e → dist (W e) (tgt (hol (κ W)) e) < ρ} =
        Set.univ := by
      ext W; simp only [Set.mem_setOf_eq, Set.mem_univ, iff_true]
      intro h1 h2; exact absurd ⟨h1, h2⟩ h
    rw [this]; exact MeasurableSet.univ

/-- **Measure of the event** as an integral over the holonomy coordinates. -/
theorem measure_Ev {Q : Set Ω4} (hQ : MeasurableSet Q) (ρ : ℝ) :
    (Measure.pi fun _ : Site n × Fin 4 => haarSU2) (Ev Q ρ) =
      ∫⁻ a, (hA ⁻¹' Q).indicator (fun a => ∏ e : {e : Site n × Fin 4 // ¬ isH e},
        if isTree e.1 then 1 else haarSU2 (ball (tA a e.1) ρ)) a ∂(Measure.pi fun _ => haarSU2) := by
  let eH := MeasurableEquiv.piEquivPiSubtypeProd (fun _ : Site n × Fin 4 => SU2) isH
  have mpe : MeasurePreserving eH (Measure.pi fun _ => haarSU2)
      ((Measure.pi fun _ : {a // isH a} => haarSU2).prod
        (Measure.pi fun _ : {a // ¬ isH a} => haarSU2)) :=
    measurePreserving_piEquivPiSubtypeProd (fun _ => haarSU2) isH
  have hsym : ∀ (a : {e // isH e} → SU2) (b : {e // ¬ isH e} → SU2) (t : Site n × Fin 4),
      eH.symm (a, b) t = if h : isH t then a ⟨t, h⟩ else b ⟨t, h⟩ := fun a b t => by
    simp [eH, MeasurableEquiv.piEquivPiSubtypeProd, Equiv.piEquivPiSubtypeProd]
  have hmeas := measurableSet_Ev (n := n) hQ ρ
  rw [← (mpe.symm _).measure_preimage hmeas.nullMeasurableSet]
  rw [Measure.prod_apply (eH.symm.measurable hmeas)]
  refine lintegral_congr fun a => ?_
  have hHa : ∀ μ, eH.symm (a, fun _ => 1) (Hs μ, μ) = a (hE μ) := fun μ => by
    rw [hsym, dif_pos (isH_Hs μ)]; rfl
  by_cases hq : hA a ∈ Q
  · rw [Set.indicator_of_mem (show a ∈ hA ⁻¹' Q from hq)]
    have : Prod.mk a ⁻¹' (eH.symm ⁻¹' Ev Q ρ) =
        Set.univ.pi fun e : {e // ¬ isH e} =>
          if isTree e.1 then Set.univ else ball (tA a e.1) ρ := by
      ext b
      simp only [Set.mem_preimage, Ev, Set.mem_setOf_eq, Set.mem_pi, Set.mem_univ, true_implies]
      have hv1 : hv (eH.symm (a, b)) = hA a := by
        unfold hv hA; rw [e4_apply]
        simp only [hsym, dif_pos (isH_Hs _)]; rfl
      have ht1 : ∀ e, tgt (hol (κ (eH.symm (a, b)))) e = tA a e := fun e => by
        unfold tA tgt; congr 1
        rw [hol_κ, hsym, dif_pos (isH_Hs _)]; rfl
      rw [hv1]
      simp only [hq, true_and, ht1]
      constructor
      · intro h e
        split_ifs with ht
        · exact Set.mem_univ _
        · have := h e.1 ht e.2
          rw [hsym, dif_neg e.2] at this
          exact this
      · intro h e ht hH
        have := h ⟨e, hH⟩
        rw [if_neg ht] at this
        rw [hsym, dif_neg hH]
        exact this
    rw [this, Measure.pi_pi]
    refine Finset.prod_congr rfl fun e _ => ?_
    split_ifs <;> simp
  · rw [Set.indicator_of_notMem (show a ∉ hA ⁻¹' Q from hq)]
    have : Prod.mk a ⁻¹' (eH.symm ⁻¹' Ev Q ρ) = ∅ := by
      ext b
      simp only [Set.mem_preimage, Ev, Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false]
      rintro ⟨h1, -⟩
      apply hq
      have hv1 : hv (eH.symm (a, b)) = hA a := by
        unfold hv hA; rw [e4_apply]
        simp only [hsym, dif_pos (isH_Hs _)]; rfl
      rwa [hv1] at h1
    rw [this, measure_empty]

lemma prod_ite_le (f : {e : Site n × Fin 4 // ¬ isH e} → ENNReal) (K : ENNReal)
    (hf : ∀ e, ¬ isTree e.1 → f e ≤ K) :
    ∏ e, (if isTree e.1 then 1 else f e) ≤ K ^ mR n := by
  calc ∏ e, (if isTree e.1 then 1 else f e) ≤ ∏ e : {e : Site n × Fin 4 // ¬ isH e},
        (if isTree e.1 then 1 else K) := Finset.prod_le_prod' fun e _ => by
          split_ifs with h
          · exact le_rfl
          · exact hf e h
    _ = K ^ mR n := by
        rw [Finset.prod_ite, prod_const_one, one_mul, prod_const]; rfl

lemma le_prod_ite (f : {e : Site n × Fin 4 // ¬ isH e} → ENNReal) (k : ENNReal)
    (hf : ∀ e, ¬ isTree e.1 → k ≤ f e) :
    k ^ mR n ≤ ∏ e, (if isTree e.1 then 1 else f e) := by
  calc k ^ mR n = ∏ e : {e : Site n × Fin 4 // ¬ isH e}, (if isTree e.1 then 1 else k) := by
        rw [Finset.prod_ite, prod_const_one, one_mul, prod_const]; rfl
    _ ≤ _ := Finset.prod_le_prod' fun e _ => by
          split_ifs with h
          · exact le_rfl
          · exact hf e h

/-- **Upper bound for the event.** -/
theorem Ev_le {Q : Set Ω4} (hQ : MeasurableSet Q) (ρ : ℝ) (K : ENNReal)
    (hK : ∀ g : SU2, haarSU2 (ball g ρ) ≤ K) :
    (Measure.pi fun _ : Site n × Fin 4 => haarSU2) (Ev (n := n) Q ρ) ≤ μ4 Q * K ^ mR n := by
  rw [measure_Ev hQ]
  calc ∫⁻ a, (hA ⁻¹' Q).indicator (fun a => ∏ e : {e : Site n × Fin 4 // ¬ isH e},
        if isTree e.1 then 1 else haarSU2 (ball (tA a e.1) ρ)) a ∂(Measure.pi fun _ => haarSU2)
      ≤ ∫⁻ a, (hA ⁻¹' Q).indicator (fun _ => K ^ mR n) a ∂(Measure.pi fun _ => haarSU2) := by
        refine lintegral_mono fun a => ?_
        by_cases h : a ∈ hA ⁻¹' Q
        · rw [Set.indicator_of_mem h, Set.indicator_of_mem h]
          exact prod_ite_le _ _ fun e _ => hK _
        · rw [Set.indicator_of_notMem h, Set.indicator_of_notMem h]
    _ = K ^ mR n * (Measure.pi fun _ => haarSU2) (hA ⁻¹' Q) :=
        lintegral_indicator_const ((mp_hA (n := n)).measurable hQ) _
    _ = μ4 Q * K ^ mR n := by rw [(mp_hA (n := n)).measure_preimage hQ.nullMeasurableSet, mul_comm]

/-- **Lower bound for the event.** -/
theorem le_Ev {Q : Set Ω4} (hQ : MeasurableSet Q) (ρ : ℝ) (k : ENNReal)
    (hk : ∀ g : SU2, k ≤ haarSU2 (ball g ρ)) :
    μ4 Q * k ^ mR n ≤ (Measure.pi fun _ : Site n × Fin 4 => haarSU2) (Ev (n := n) Q ρ) := by
  rw [measure_Ev hQ]
  calc μ4 Q * k ^ mR n = k ^ mR n * (Measure.pi fun _ => haarSU2) (hA ⁻¹' Q) := by
        rw [(mp_hA (n := n)).measure_preimage hQ.nullMeasurableSet, mul_comm]
    _ = ∫⁻ a, (hA ⁻¹' Q).indicator (fun _ => k ^ mR n) a ∂(Measure.pi fun _ => haarSU2) :=
        (lintegral_indicator_const ((mp_hA (n := n)).measurable hQ) _).symm
    _ ≤ _ := by
        refine lintegral_mono fun a => ?_
        by_cases h : a ∈ hA ⁻¹' Q
        · rw [Set.indicator_of_mem h, Set.indicator_of_mem h]
          exact le_prod_ite _ _ fun e _ => hk _
        · rw [Set.indicator_of_notMem h, Set.indicator_of_notMem h]

lemma continuous_Def (s : Site n → Fin 4 → Fin 4 → SU2) : Continuous (Def s) := by
  unfold Def plaq
  refine continuous_finset_sum _ fun x _ => continuous_finset_sum _ fun μ _ =>
    continuous_finset_sum _ fun ν _ => ?_
  split_ifs
  · exact continuous_const
  · fun_prop

lemma continuous_κ : Continuous (fun W : Site n × Fin 4 → SU2 => κ W) := by
  refine continuous_pi fun e => ?_
  unfold κ
  by_cases h : isTree e
  · simp only [h, if_true]; exact continuous_const
  · simp only [h, if_false]; exact continuous_apply e

lemma measurableSet_Defκ (s : Site n → Fin 4 → Fin 4 → SU2) (t : ℝ) :
    MeasurableSet {W : Site n × Fin 4 → SU2 | Def s (κ W) < t} :=
  measurableSet_lt ((continuous_Def s).comp continuous_κ).measurable measurable_const

/-- Ball volume, all radii. -/
lemma ball_upper : ∃ C : ℝ, 0 < C ∧ ∀ g : SU2, ∀ r : ℝ, 0 < r →
    haarSU2 (ball g r) ≤ ENNReal.ofReal (C * r ^ 3) := by
  obtain ⟨c, C, hc, hC, hb⟩ := YM_TONN_SU2Volume.YM_TONN_haar_ball_cube
  refine ⟨max C 1, by positivity, fun g r hr => ?_⟩
  by_cases h1 : r ≤ 1
  · exact (hb g r hr h1).2.trans (ENNReal.ofReal_le_ofReal
      (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity)))
  · push_neg at h1
    calc haarSU2 (ball g r) ≤ 1 := prob_le_one
      _ = ENNReal.ofReal 1 := ENNReal.ofReal_one.symm
      _ ≤ _ := ENNReal.ofReal_le_ofReal (by
          have : (1:ℝ) ≤ r ^ 3 := one_le_pow₀ h1.le
          nlinarith [le_max_right C 1])

lemma sqrt_cube (t : ℝ) (ht : 0 ≤ t) : Real.sqrt t ^ 3 = t ^ ((3:ℝ) / 2) := by
  rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul ht]; norm_num

/-- **Twisted volume, all `L`.** -/
theorem vol_upper : ∃ K : ℝ, 0 ≤ K ∧ ∀ t : ℝ, 0 < t →
    (Measure.pi fun _ : Site n × Fin 4 => haarSU2) {U | Def σ U < t} ≤
      ENNReal.ofReal (K * t ^ ((9:ℝ) / 2 + 3 * (mR n : ℝ) / 2)) := by
  obtain ⟨C, hC, hball⟩ := ball_upper
  set M : ℝ := 3 ^ (4 * Msz n)
  set K1 : ℝ := 12 * (4 * M + 1) ^ 2 + 1
  set Kt : ℝ := kH ^ 4 * 4 ^ 4 * 2 ^ 9 * 8 ^ 9 * 2 ^ ((9:ℝ)/2) + 200 ^ ((9:ℝ)/2)
  have hM : 0 < M := by positivity
  have hK1 : 0 < K1 := by positivity
  have hKt : 0 ≤ Kt := by have := kH_nonneg; positivity
  refine ⟨Kt * K1 ^ ((9:ℝ)/2) * (C * (4 * M) ^ 3) ^ mR n, by positivity, fun t ht => ?_⟩
  set ρ : ℝ := 2 * M * (2 * Real.sqrt t)
  have hs : 0 < Real.sqrt t := Real.sqrt_pos.2 ht
  have hρ : 0 < ρ := by positivity
  rw [measure_axial haarSU2 (fun U => Def σ U < t) (fun U => by simp only [Def_V σ σ_sign])
    (measurableSet_Defκ σ t)]
  have hsub : {W : Site n × Fin 4 → SU2 | Def σ (κ W) < t} ⊆
      Ev (n := n) {p | Dtw p < K1 * t} ρ := by
    intro W hW
    obtain ⟨h1, h2⟩ := upper_contain W t ht hW
    refine ⟨h1, fun e he _ => (h2 e he).trans_lt ?_⟩
    have : 0 < M * (2 * Real.sqrt t) := by positivity
    linarith
  refine (measure_mono hsub).trans ((Ev_le (measurableSet_lt continuous_Dtw.measurable
    measurable_const) ρ _ fun g => hball g ρ hρ).trans ?_)
  refine (mul_le_mul_left (vol_tw (K1 * t) (by positivity)) _).trans (le_of_eq ?_)
  have hρ3 : ρ ^ 3 = (4 * M) ^ 3 * t ^ ((3:ℝ) / 2) := by
    rw [← sqrt_cube t ht.le]; simp only [ρ]; ring
  rw [← ENNReal.ofReal_pow (by positivity), ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  rw [hρ3, Real.mul_rpow hK1.le ht.le, mul_pow C, mul_pow ((4 * M) ^ 3),
    ← Real.rpow_natCast (t ^ ((3:ℝ)/2)), ← Real.rpow_mul ht.le, Real.rpow_add ht,
    show (3:ℝ) / 2 * (mR n : ℝ) = 3 * (mR n : ℝ) / 2 by ring]
  simp only [Kt, mul_pow]
  ring

/-- Ball volume from below, radius `≤ 1`. -/
theorem vol_lower : ∃ b : ℝ, 0 < b ∧ ∀ β : ℝ, 1 ≤ β →
    ENNReal.ofReal (b * β ^ (-((3:ℝ) + 3 * (mR n : ℝ) / 2))) ≤
      (Measure.pi fun _ : Site n × Fin 4 => haarSU2) {U | Def one4 U < 1 / β} := by
  obtain ⟨c, C, hc, -, hball⟩ := YM_TONN_SU2Volume.YM_TONN_haar_ball_cube
  obtain ⟨c', hc', hun⟩ := vol_un
  set N : ℝ := (Fintype.card (Site n) : ℝ)
  have hN : 1 ≤ N := by
    simp only [N]; exact_mod_cast Fintype.card_pos
  have hN0 : 0 < N := by linarith
  refine ⟨c' * (128 * N) ^ (-(3:ℝ)) * (c * (32:ℝ) ^ (-(3:ℝ)) * N ^ (-((3:ℝ)/2))) ^ mR n,
    by positivity, fun β hβ => ?_⟩
  have hβ0 : 0 < β := by linarith
  set u : ℝ := Real.sqrt (N * β)
  have hu2 : u ^ 2 = N * β := Real.sq_sqrt (by positivity)
  have hu1 : 1 ≤ u := Real.one_le_sqrt.2 (by nlinarith)
  have hu0 : 0 < u := by linarith
  set ρ : ℝ := 1 / (32 * u)
  set s : ℝ := 1 / (128 * N * β)
  have hρ0 : 0 < ρ := by positivity
  have hρ1 : ρ ≤ 1 := by
    simp only [ρ]; rw [div_le_one (by positivity)]; linarith
  rw [measure_axial haarSU2 (fun U => Def one4 U < 1 / β)
    (fun U => by simp only [Def_V one4 (fun _ _ _ => Or.inl rfl)]) (measurableSet_Defκ one4 _)]
  have hsq : Real.sqrt (2 * s) = 1 / (8 * u) := by
    rw [show 2 * s = (1 / (8 * u)) ^ 2 by
      simp only [s]; field_simp; rw [hu2]; ring]
    exact Real.sqrt_sq (by positivity)
  have hsub : Ev (n := n) {p | Dun p < s} ρ ⊆
      {W : Site n × Fin 4 → SU2 | Def one4 (κ W) < 1 / β} := by
    intro W ⟨h1, h2⟩
    have := lower_contain W ρ s hρ0.le h1 fun e he hH => (h2 e he hH).le
    simp only [Set.mem_setOf_eq]
    refine this.trans_lt ?_
    rw [hsq]
    have : 4 * N * (4 * ρ + 1 / (8 * u)) ^ 2 = 1 / (4 * β) := by
      simp only [ρ]; field_simp; rw [hu2]; ring
    rw [this]
    exact one_div_lt_one_div_of_lt hβ0 (by linarith)
  refine le_trans ?_ (measure_mono hsub)
  refine le_trans ?_ (le_Ev (measurableSet_lt continuous_Dun.measurable measurable_const) ρ _
    fun g => (hball g ρ hρ0 hρ1).1)
  have h128 : 1 ≤ 128 * N * β := by nlinarith
  have hs' : s = 1 / (128 * N * β) := rfl
  refine le_trans ?_ (mul_le_mul_left (hs' ▸ hun (128 * N * β) h128) _)
  rw [← ENNReal.ofReal_pow (by positivity), ← ENNReal.ofReal_mul (by positivity)]
  refine ENNReal.ofReal_le_ofReal (le_of_eq ?_)
  have hρ3 : ρ ^ 3 = (32:ℝ) ^ (-(3:ℝ)) * N ^ (-((3:ℝ)/2)) * β ^ (-((3:ℝ)/2)) := by
    have hu3 : u ^ 3 = N ^ ((3:ℝ)/2) * β ^ ((3:ℝ)/2) := by
      simp only [u]; rw [sqrt_cube _ (by positivity), Real.mul_rpow hN0.le hβ0.le]
    simp only [ρ]
    rw [div_pow, mul_pow, hu3, Real.rpow_neg (by norm_num), Real.rpow_neg hN0.le,
      Real.rpow_neg hβ0.le]
    norm_num
    field_simp
  rw [hρ3, Real.mul_rpow (by positivity) hβ0.le, neg_add, Real.rpow_add hβ0]
  rw [show -(3 * (mR n : ℝ) / 2) = (-((3:ℝ)/2)) * (mR n : ℝ) by ring, Real.rpow_mul hβ0.le,
    Real.rpow_natCast]
  ring

end YM001.YM_TONN_SU2BoxVol
