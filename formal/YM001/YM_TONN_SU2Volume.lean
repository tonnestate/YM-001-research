/-
YM-001 — G3: local Haar volume estimates on SU(2) = S³ ⊂ ℍ, by elementary coordinate boxes.
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4
-/
import YM001.YM_TONN_SU2

open MeasureTheory Metric Quaternion Set
open scoped Quaternion Pointwise

noncomputable section

namespace YM001.YM_TONN_SU2Volume
open YM001.YM_TONN_SU2

/-- Coordinates of a quaternion as a tuple. -/
def Φ : ℍ → (Fin 4 → ℝ) := fun a => WithLp.ofLp (Quaternion.linearIsometryEquivTuple a)

lemma Φ_apply (a : ℍ) : Φ a = ![a.re, a.imI, a.imJ, a.imK] := by
  ext j; fin_cases j <;> rfl

lemma measurePreserving_Φ : MeasurePreserving Φ volume volume :=
  (PiLp.volume_preserving_ofLp (Fin 4)).comp
    (Quaternion.linearIsometryEquivTuple.measurePreserving)


lemma norm_sq_Φ (y : ℍ) : ‖y‖ ^ 2 = ∑ i, Φ y i ^ 2 := by
  have h1 : ‖y‖ = ‖Quaternion.linearIsometryEquivTuple y‖ := (LinearIsometryEquiv.norm_map _ y).symm
  rw [h1, EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)]
  simp [Φ, Real.norm_eq_abs, sq_abs]

lemma abs_Φ_le (y : ℍ) (i : Fin 4) : |Φ y i| ≤ ‖y‖ := by
  have h := norm_sq_Φ y
  have : Φ y i ^ 2 ≤ ‖y‖ ^ 2 := by
    rw [h]; exact Finset.single_le_sum (f := fun i => Φ y i ^ 2) (fun i _ => sq_nonneg _) (Finset.mem_univ i)
  exact abs_le_of_sq_le_sq' this (norm_nonneg _) |>.2 |> fun h2 => by
    rw [abs_le]; exact ⟨(abs_le_of_sq_le_sq' this (norm_nonneg _)).1, h2⟩

lemma Φ_smul (c : ℝ) (y : ℍ) : Φ (c • y) = c • Φ y := by
  simp [Φ]

lemma measurable_Φ : Measurable Φ := measurePreserving_Φ.measurable

/-- Coordinate strip on SU(2): coordinates in `J` are smaller than `r` in absolute value. -/
def strip (J : Finset (Fin 4)) (r : ℝ) : Set SU2 := {x | ∀ j ∈ J, |Φ (x : ℍ) j| < r}

lemma measurableSet_strip (J : Finset (Fin 4)) (r : ℝ) : MeasurableSet (strip J r) := by
  have : strip J r = ⋂ j ∈ J, {x : SU2 | |Φ (x : ℍ) j| < r} := by ext x; simp [strip]
  rw [this]
  refine Finset.measurableSet_biInter J fun j _ => ?_
  exact measurableSet_lt ((measurable_pi_apply j).comp (measurable_Φ.comp measurable_subtype_coe)).abs
    measurable_const

/-- Upper box for the strip. -/
def ubox (J : Finset (Fin 4)) (r : ℝ) : Set (Fin 4 → ℝ) :=
  pi univ fun i => if i ∈ J then Ioo (-r) r else Icc (-1) 1

lemma cone_sub (J : Finset (Fin 4)) (r : ℝ) (s : Set SU2) (hs : s ⊆ strip J r) :
    Ioo (0:ℝ) 1 • ((↑) '' s : Set ℍ) ⊆ Φ ⁻¹' ubox J r := by
  rintro _ ⟨c, hc, _, ⟨x, hx, rfl⟩, rfl⟩
  simp only [ubox, mem_preimage, mem_pi, mem_univ, true_implies]
  intro i
  rw [Φ_smul, Pi.smul_apply, smul_eq_mul]
  have hn : ‖(x : ℍ)‖ = 1 := norm_su2 x
  have hb := abs_Φ_le (x : ℍ) i
  rw [hn] at hb
  split_ifs with hi
  · have h1 := hs hx i hi
    have : |c * Φ (↑x) i| < r := by
      rw [abs_mul, abs_of_pos hc.1]
      calc c * |Φ (↑x) i| ≤ 1 * |Φ (↑x) i| := by gcongr; exact hc.2.le
        _ < r := by simpa using h1
    exact ⟨by linarith [neg_abs_le (c * Φ (↑x) i)], lt_of_le_of_lt (le_abs_self _) this⟩
  · have : |c * Φ (↑x) i| ≤ 1 := by
      rw [abs_mul, abs_of_pos hc.1]; nlinarith [hc.2, abs_nonneg (Φ (↑x) i)]
    exact ⟨by linarith [neg_abs_le (c * Φ (↑x) i)], le_trans (le_abs_self _) this⟩

theorem toSphere_strip_le (J : Finset (Fin 4)) (r : ℝ) :
    (volume : Measure ℍ).toSphere (strip J r) ≤
      4 * ∏ i : Fin 4, ENNReal.ofReal (if i ∈ J then 2 * r else 2) := by
  rw [Measure.toSphere_apply' _ (measurableSet_strip J r), Quaternion.finrank_eq_four]
  push_cast
  gcongr
  calc volume (Ioo (0:ℝ) 1 • ((↑) '' strip J r : Set ℍ)) ≤ volume (Φ ⁻¹' ubox J r) :=
        measure_mono (cone_sub J r _ subset_rfl)
    _ = volume (ubox J r) := measurePreserving_Φ.measure_preimage
          (MeasurableSet.univ_pi fun i => by split_ifs <;> measurability).nullMeasurableSet
    _ = ∏ i : Fin 4, ENNReal.ofReal (if i ∈ J then 2 * r else 2) := by
          rw [ubox, volume_pi_pi]
          refine Finset.prod_congr rfl fun i _ => ?_
          split_ifs
          · rw [Real.volume_Ioo]; congr 1; ring
          · rw [Real.volume_Icc]; congr 1; ring


/-- Half-strip: coordinates in `J` small, coordinate `j0` positive. -/
def hstrip (J : Finset (Fin 4)) (j0 : Fin 4) (r : ℝ) : Set SU2 :=
  {x | (∀ j ∈ J, |Φ (x : ℍ) j| < r) ∧ 0 < Φ (x : ℍ) j0}

lemma measurableSet_hstrip (J : Finset (Fin 4)) (j0 : Fin 4) (r : ℝ) :
    MeasurableSet (hstrip J j0 r) := by
  have : hstrip J j0 r = strip J r ∩ {x : SU2 | 0 < Φ (x : ℍ) j0} := by ext x; simp [hstrip, strip]
  rw [this]
  exact (measurableSet_strip J r).inter (measurableSet_lt measurable_const
    ((measurable_pi_apply j0).comp (measurable_Φ.comp measurable_subtype_coe)))

lemma hstrip_sub (J : Finset (Fin 4)) (j0 : Fin 4) (r : ℝ) : hstrip J j0 r ⊆ strip J r :=
  fun _ hx => hx.1

/-- Lower box. -/
def lbox (J : Finset (Fin 4)) (j0 : Fin 4) (r : ℝ) : Set (Fin 4 → ℝ) :=
  pi univ fun i => if i ∈ J then Ioo (-(r/4)) (r/4) else if i = j0 then Ioo (1/2) (5/8) else Ioo 0 (1/16)

lemma lbox_sub_cone (J : Finset (Fin 4)) (j0 : Fin 4) (hj0 : j0 ∉ J) (r : ℝ) (hr0 : 0 < r) (hr1 : r ≤ 1) :
    Φ ⁻¹' lbox J j0 r ⊆ Ioo (0:ℝ) 1 • ((↑) '' hstrip J j0 r : Set ℍ) := by
  intro y hy
  simp only [lbox, mem_preimage, mem_pi, mem_univ, true_implies] at hy
  have hyj0 : 1/2 < Φ y j0 ∧ Φ y j0 < 5/8 := by have := hy j0; rw [if_neg hj0, if_pos rfl] at this; exact this
  have hterm : ∀ i, Φ y i ^ 2 ≤ 1/16 + (if i = j0 then 21/64 else 0) := by
    intro i
    have := hy i
    by_cases h1 : i ∈ J
    · have hij : i ≠ j0 := fun h => hj0 (h ▸ h1)
      rw [if_pos h1] at this; rw [if_neg hij]
      have hb : |Φ y i| ≤ 1/4 := by rw [abs_le]; constructor <;> nlinarith [this.1, this.2]
      nlinarith [sq_abs (Φ y i), abs_nonneg (Φ y i)]
    · rw [if_neg h1] at this
      by_cases h2 : i = j0
      · rw [if_pos h2] at this ⊢; nlinarith [this.1, this.2]
      · rw [if_neg h2] at this ⊢; nlinarith [this.1, this.2]
  have hsum : ‖y‖ ^ 2 < 1 := by
    rw [norm_sq_Φ]
    calc ∑ i, Φ y i ^ 2 ≤ ∑ i : Fin 4, (1/16 + (if i = j0 then (21/64:ℝ) else 0)) :=
          Finset.sum_le_sum fun i _ => hterm i
      _ = 37/64 := by rw [Finset.sum_add_distrib, Finset.sum_ite_eq']; simp; norm_num
      _ < 1 := by norm_num
  have hnlo : 1/2 < ‖y‖ := lt_of_lt_of_le hyj0.1 (le_trans (le_abs_self _) (abs_Φ_le y j0))
  have hn1 : ‖y‖ < 1 := by nlinarith [norm_nonneg y]
  have hnpos : 0 < ‖y‖ := by linarith
  let x : SU2 := ⟨‖y‖⁻¹ • y, by
    rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hnpos.ne']⟩
  refine ⟨‖y‖, ⟨hnpos, hn1⟩, (x : ℍ), ⟨x, ?_, rfl⟩, ?_⟩
  · have hx : ∀ i, Φ (x : ℍ) i = ‖y‖⁻¹ * Φ y i := fun i => by
      show Φ (‖y‖⁻¹ • y) i = _; rw [Φ_smul]; rfl
    refine ⟨fun j hj => ?_, ?_⟩
    · rw [hx, abs_mul, abs_inv, abs_of_pos hnpos]
      have := hy j; rw [if_pos hj] at this
      have hb : |Φ y j| < r/4 := abs_lt.2 this
      rw [inv_mul_lt_iff₀ hnpos]; nlinarith
    · rw [hx]; exact mul_pos (inv_pos.2 hnpos) (by linarith [hyj0.1])
  · show ‖y‖ • (‖y‖⁻¹ • y) = y
    rw [smul_smul, mul_inv_cancel₀ hnpos.ne', one_smul]

theorem toSphere_hstrip_ge (J : Finset (Fin 4)) (j0 : Fin 4) (hj0 : j0 ∉ J) (r : ℝ) (hr0 : 0 < r)
    (hr1 : r ≤ 1) :
    4 * ∏ i : Fin 4, ENNReal.ofReal (if i ∈ J then r/2 else if i = j0 then 1/8 else 1/16) ≤
      (volume : Measure ℍ).toSphere (hstrip J j0 r) := by
  rw [Measure.toSphere_apply' _ (measurableSet_hstrip J j0 r), Quaternion.finrank_eq_four]
  push_cast
  gcongr
  calc ∏ i : Fin 4, ENNReal.ofReal (if i ∈ J then r/2 else if i = j0 then 1/8 else 1/16)
        = volume (lbox J j0 r) := by
          rw [lbox, volume_pi_pi]
          refine Finset.prod_congr rfl fun i _ => ?_
          split_ifs <;> rw [Real.volume_Ioo] <;> congr 1 <;> ring
    _ = volume (Φ ⁻¹' lbox J j0 r) := (measurePreserving_Φ.measure_preimage
          (MeasurableSet.univ_pi fun i => by split_ifs <;> measurability).nullMeasurableSet).symm
    _ ≤ _ := measure_mono (lbox_sub_cone J j0 hj0 r hr0 hr1)


/-! ### Balls -/

/-- Quaternionic ball in SU(2) (equals the metric ball of the subtype metric). -/
def qball (g : SU2) (r : ℝ) : Set SU2 := {x | ‖(x : ℍ) - g‖ < r}

lemma qball_eq_ball (g : SU2) (r : ℝ) : qball g r = Metric.ball g r := by
  ext x; simp [qball, Metric.mem_ball, Subtype.dist_eq, dist_eq_norm]

lemma qball_eq_preimage (g : SU2) (r : ℝ) : qball g r = (fun h => g⁻¹ * h) ⁻¹' qball 1 r := by
  ext x
  simp only [qball, mem_setOf_eq, mem_preimage, Submonoid.coe_mul, coe_inv_su2]
  have hg := ne_zero_su2 g
  have : (g : ℍ)⁻¹ * x - ((1 : SU2) : ℍ) = (g : ℍ)⁻¹ * (x - g) := by
    rw [mul_sub, inv_mul_cancel₀ hg]; rfl
  rw [show (((g⁻¹ * x : SU2)) : ℍ) = (g : ℍ)⁻¹ * x from rfl, this, norm_mul, norm_inv, norm_su2, inv_one,
    one_mul]

lemma Φ_sub (a b : ℍ) : Φ (a - b) = Φ a - Φ b := by simp [Φ]

lemma Φ_one : Φ (1 : ℍ) = ![1, 0, 0, 0] := by rw [Φ_apply]; simp

lemma qball_sub_strip (r : ℝ) : qball 1 r ⊆ strip {1, 2, 3} r := by
  intro x hx j hj
  have h1 : Φ ((x : ℍ) - 1) j = Φ (x : ℍ) j := by
    rw [Φ_sub, Pi.sub_apply, Φ_one]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hj
    rcases hj with rfl | rfl | rfl <;> simp
  rw [← h1]
  exact lt_of_le_of_lt (abs_Φ_le _ j) hx

lemma hstrip_sub_qball (r : ℝ) (hr : 0 < r) : hstrip {1, 2, 3} 0 (r / 3) ⊆ qball 1 r := by
  rintro x ⟨hJ, h0⟩
  have hn := norm_sq_Φ (x : ℍ)
  rw [norm_su2, Fin.sum_univ_four] at hn
  have hm := norm_sq_Φ ((x : ℍ) - 1)
  rw [Fin.sum_univ_four] at hm
  simp only [Φ_sub, Pi.sub_apply, Φ_one] at hm
  have hb := hJ 1 (by decide); have hc := hJ 2 (by decide); have hd := hJ 3 (by decide)
  set a := Φ (x : ℍ) 0; set b := Φ (x : ℍ) 1; set c := Φ (x : ℍ) 2; set d := Φ (x : ℍ) 3
  have hb2 : b ^ 2 < (r/3) ^ 2 := by rw [← sq_abs]; exact pow_lt_pow_left₀ hb (abs_nonneg _) two_ne_zero
  have hc2 : c ^ 2 < (r/3) ^ 2 := by rw [← sq_abs]; exact pow_lt_pow_left₀ hc (abs_nonneg _) two_ne_zero
  have hd2 : d ^ 2 < (r/3) ^ 2 := by rw [← sq_abs]; exact pow_lt_pow_left₀ hd (abs_nonneg _) two_ne_zero
  have ha1 : a ≤ 1 := by nlinarith [sq_nonneg b, sq_nonneg c, sq_nonneg d]
  have key : ‖(x : ℍ) - 1‖ ^ 2 < r ^ 2 := by
    simp at hm; rw [hm]; nlinarith [mul_nonneg h0.le (sub_nonneg.2 ha1)]
  show ‖(x : ℍ) - ((1 : SU2) : ℍ)‖ < r
  exact lt_of_pow_lt_pow_left₀ 2 hr.le key


/-- The sphere measure on SU(2). -/
abbrev σ : Measure SU2 := (volume : Measure ℍ).toSphere

lemma measurableSet_qball (g : SU2) (r : ℝ) : MeasurableSet (qball g r) :=
  measurableSet_lt ((measurable_subtype_coe.sub_const _).norm) measurable_const

lemma toSphere_qball (g : SU2) (r : ℝ) : σ (qball g r) = σ (qball 1 r) := by
  rw [qball_eq_preimage g r, ← Measure.map_apply (measurable_const_mul g⁻¹) (measurableSet_qball 1 r),
    toSphere_map_mul]

theorem toSphere_qball_le (g : SU2) (r : ℝ) :
    σ (qball g r) ≤ 4 * (ENNReal.ofReal (2 * r) ^ 3 * ENNReal.ofReal 2) := by
  rw [toSphere_qball]
  refine (measure_mono (qball_sub_strip r)).trans ((toSphere_strip_le _ r).trans (le_of_eq ?_))
  rw [Fin.prod_univ_four]; simp; ring

theorem toSphere_qball_ge (g : SU2) (r : ℝ) (hr0 : 0 < r) (hr1 : r ≤ 3) :
    4 * (ENNReal.ofReal (r / 6) ^ 3 * ENNReal.ofReal (1 / 8)) ≤ σ (qball g r) := by
  rw [toSphere_qball]
  refine le_trans (le_of_eq ?_) ((toSphere_hstrip_ge {1, 2, 3} 0 (by decide) (r / 3) (by positivity)
    (by linarith)).trans (measure_mono (hstrip_sub_qball r hr0)))
  rw [Fin.prod_univ_four]; simp; ring_nf

/-- **G3 (Haar volume of balls in SU(2) ≅ S³).** There are constants `0 < c ≤ C` with
`c r³ ≤ μ(B(g,r)) ≤ C r³` for all `g` and `0 < r ≤ 1`, `μ` the Haar probability measure. -/
theorem YM_TONN_haar_ball_cube : ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ g : SU2, ∀ r : ℝ, 0 < r → r ≤ 1 →
    ENNReal.ofReal (c * r ^ 3) ≤ haarSU2 (Metric.ball g r) ∧
      haarSU2 (Metric.ball g r) ≤ ENNReal.ofReal (C * r ^ 3) := by
  set K : ENNReal := (σ univ)⁻¹
  have hK0 : K ≠ 0 := ENNReal.inv_ne_zero.2 (measure_ne_top _ _)
  have hKt : K ≠ ⊤ := ENNReal.inv_ne_top.2 (Measure.toSphere_ne_zero _ |> fun h => by
    intro h'; exact h (Measure.measure_univ_eq_zero.1 h'))
  have hk : 0 < K.toReal := ENNReal.toReal_pos hK0 hKt
  set k := K.toReal with hkdef
  have hKk : K = ENNReal.ofReal k := (ENNReal.ofReal_toReal hKt).symm
  refine ⟨k * (4 * ((1/6) ^ 3 * (1/8))), k * (4 * (2 ^ 3 * 2)), by positivity, by positivity,
    fun g r hr0 hr1 => ⟨?_, ?_⟩⟩
  · rw [← qball_eq_ball, haarSU2, Measure.smul_apply, smul_eq_mul]
    refine le_trans (le_of_eq ?_) (mul_le_mul_right (toSphere_qball_ge g r hr0 (by linarith)) K)
    rw [hKk, ← ENNReal.ofReal_pow (by positivity), ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_ofNat 4, ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    congr 1; ring
  · rw [← qball_eq_ball, haarSU2, Measure.smul_apply, smul_eq_mul]
    refine le_trans (mul_le_mul_right (toSphere_qball_le g r) K) (le_of_eq ?_)
    rw [hKk, ← ENNReal.ofReal_pow (by positivity), ← ENNReal.ofReal_mul (by positivity),
      ← ENNReal.ofReal_ofNat 4, ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    congr 1; ring

end YM001.YM_TONN_SU2Volume