/-
YM_TONN_ formalization, YM-001 (2026-12-19).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Hypothesis (G) of the SU(2) trajectory theorem for every box `(L+1)^4`:
* the twisted / untwisted Wilson actions equal `N₀ - Def σ` / `N₀ - Def one4`;
* Laplace bounds from `vol_upper` / `vol_lower` give `Ztw ≤ Zun / 2` for large `β`;
* the twisted / untwisted cyclic kernel integrals are `e^{βN₀}·Ztw` / `e^{βN₀}·Zun`.
Standard axioms only.
-/
import YM001.YM_TONN_SU2BoxVol
import YM001.YM_TONN_TwistBridge
import YM001.YM_TONN_SU2SingleBridge

open Function Finset MeasureTheory Metric Quaternion
open scoped Quaternion

noncomputable section

namespace YM001.YM_TONN_SU2BoxHG

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice YM001.YM_TONN_Axial YM001.YM_TONN_AxialSU2
  YM001.YM_TONN_SU2 YM001.YM_TONN_SU2Single YM001.YM_TONN_SU2Box YM001.YM_TONN_SU2BoxVol
  YM001.YM_TONN_TwistBridge YM001.YM_TONN_CenterTwist YM001.YM_TONN_CyclicKernel
  YM001.YM_TONN_WilsonKernel YM001.YM_TONN_TwistTrace

/-! ### Pointwise action terms -/

lemma rt_sign (s P : SU2) (hs : s = 1 ∨ s = -1) : rtSU2 (s * P) / 2 = 1 / 2 - dist P s ^ 2 / 4 := by
  rcases hs with rfl | rfl
  · have := one_sub_re (P : ℍ) (norm_su2 P)
    rw [one_mul, dist_su2]
    unfold rtSU2
    rw [show (((1 : SU2)) : ℍ) = 1 from rfl]
    linarith
  · have := one_sub_re (-(P : ℍ)) (by rw [norm_neg]; exact norm_su2 P)
    rw [dist_su2]
    unfold rtSU2
    rw [show (((-1 : SU2) * P : SU2) : ℍ) = -(P : ℍ) by
      rw [Metric.unitSphere.coe_mul, coe_neg_sphere]; simp]
    rw [coe_neg_sphere, show (((1 : SU2)) : ℍ) = 1 from rfl, sub_neg_eq_add,
      show -(P : ℍ) - 1 = -((P : ℍ) + 1) from (neg_add' _ _).symm, norm_neg] at *
    simp only [Quaternion.re_neg] at this ⊢
    linarith

variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)]

/-- Constant part of the action. -/
def N0 (n : Fin 4 → ℕ) [∀ μ, NeZero (n μ)] : ℝ :=
  ∑ _x : Site n, ∑ μ : Fin 4, ∑ ν : Fin 4, if μ = ν then (0:ℝ) else 1 / 2

lemma act_sign (s : Site n → Fin 4 → Fin 4 → SU2) (hs : ∀ x μ ν, s x μ ν = 1 ∨ s x μ ν = -1)
    (U : Site n × Fin 4 → SU2) :
    (∑ x, ∑ μ, ∑ ν, if μ = ν then (0:ℝ) else rtSU2 (s x μ ν * plaq U x μ ν) / 2) = N0 n - Def s U := by
  unfold N0 Def
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun μ _ => ?_
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun ν _ => ?_
  split_ifs
  · ring
  · rw [rt_sign _ _ (hs x μ ν)]

lemma action_eq (U : Site n × Fin 4 → SU2) : action rtSU2 U = N0 n - Def one4 U := by
  rw [← act_sign one4 (fun _ _ _ => Or.inl rfl) U]
  unfold action one4
  simp only [one_mul]

/-! ### Twisted action at `i = 0`, `μ₀ = 1` -/

lemma neg_one_inv : ((-1 : SU2))⁻¹ = -1 := by
  apply Subtype.ext
  rw [coe_inv_su2, coe_neg_sphere]
  simp

lemma tA (a b c d : SU2) : a * (-1 * b) * c⁻¹ * d⁻¹ = -1 * (a * b * c⁻¹ * d⁻¹) := by
  have h : a * (-1 : SU2) = -1 * a := neg_one_central a
  calc a * (-1 * b) * c⁻¹ * d⁻¹ = (a * -1) * b * c⁻¹ * d⁻¹ := by group
    _ = -1 * (a * b * c⁻¹ * d⁻¹) := by rw [h]; group

lemma tB (a b c d : SU2) : a * b * (-1 * c)⁻¹ * d⁻¹ = -1 * (a * b * c⁻¹ * d⁻¹) := by
  have h : ∀ g : SU2, g * (-1 : SU2) = -1 * g := neg_one_central
  calc a * b * (-1 * c)⁻¹ * d⁻¹ = a * b * c⁻¹ * (-1 : SU2)⁻¹ * d⁻¹ := by group
    _ = a * b * c⁻¹ * -1 * d⁻¹ := by rw [neg_one_inv]
    _ = -1 * (a * b * c⁻¹ * d⁻¹) := by rw [h (a * b * c⁻¹)]; group

variable (L : ℕ)

lemma plaqS_twy (y y' : Sp (n := fun _ => L + 1) 0 × Fin 4 → SU2) (x : Sp (n := fun _ => L + 1) 0)
    (μ ν : Fin 4) :
    plaqS y (twy (-1 : SU2) 1 y') x μ ν =
      (if ((μ = 0 ∧ ν = 1) ∨ (μ = 1 ∧ ν = 0)) ∧ bd 1 x then -1 else 1) * plaqS y y' x μ ν := by
  unfold plaqS twy
  by_cases hμ : μ = 0
  · subst hμ
    by_cases hν : ν = 1
    · subst hν
      by_cases hb : bd 1 x
      · simp only [hb, and_self, if_true, true_and, or_false, dif_pos, dif_neg (by decide : (1:Fin 4) ≠ 0)]
        exact tA _ _ _ _
      · simp [hb]
    · have h1 : ¬ ((0:Fin 4) = 0 ∧ ν = 1 ∨ (0:Fin 4) = 1 ∧ ν = 0) := by
        rintro (⟨-, h⟩ | ⟨h, -⟩)
        · exact hν h
        · exact absurd h (by decide)
      simp [hν, h1]
  · by_cases hμ1 : μ = 1
    · subst hμ1
      by_cases hν : ν = 0
      · subst hν
        by_cases hb : bd 1 x
        · simp only [hb, and_self, if_true, or_true, true_and, dif_neg (by decide : (1:Fin 4) ≠ 0),
            dif_pos]
          exact tB _ _ _ _
        · simp [hb]
      · have h1 : ¬ ((1:Fin 4) = 0 ∧ ν = 1 ∨ (1:Fin 4) = 1 ∧ ν = 0) := by
          rintro (⟨h, -⟩ | ⟨-, h⟩)
          · exact absurd h (by decide)
          · exact hν h
        simp [hν, h1]
    · have h1 : ¬ (μ = 0 ∧ ν = 1 ∨ μ = 1 ∧ ν = 0) := by
        rintro (⟨h, -⟩ | ⟨h, -⟩)
        · exact hμ h
        · exact hμ1 h
      by_cases hν : ν = 0
      · subst hν
        have : ¬ (μ = 1 ∧ bd 1 x) := fun h => hμ1 h.1
        simp [hμ, h1, this]
      · simp [hμ, hν, h1]

lemma lst_at0 (t : Fin (L + 1)) (x : Sp (n := fun _ => L + 1) 0) :
    lst (at_ (n := fun _ => L + 1) (i := 0) t x) 0 ↔ (t : ℕ) + 1 = L + 1 := by
  simp [lst, at_]

lemma lst_at1 (t : Fin (L + 1)) (x : Sp (n := fun _ => L + 1) 0) :
    lst (at_ (n := fun _ => L + 1) (i := 0) t x) 1 ↔ bd 1 x := by
  simp [lst, at_, bd, update_of_ne (by decide : (1:Fin 4) ≠ 0)]

lemma actTw_eq (U : Site (fun _ => L + 1) × Fin 4 → SU2) :
    actTw (i := 0) rtSU2 (-1 : SU2) 1 U =
      ∑ x, ∑ μ, ∑ ν, if μ = ν then (0:ℝ) else rtSU2 (σ x μ ν * plaq U x μ ν) / 2 := by
  unfold actTw F
  symm
  rw [← (siteEquiv (n := fun _ => L + 1) (i := 0)).symm.sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun t _ => Finset.sum_congr rfl fun x _ => ?_
  change ∑ μ, ∑ ν, (if μ = ν then (0:ℝ) else rtSU2 (σ (at_ t x) μ ν * plaq U (at_ t x) μ ν) / 2) = _
  refine Finset.sum_congr rfl fun μ _ => Finset.sum_congr rfl fun ν _ => ?_
  congr 3
  by_cases hw : (t : ℕ) + 1 = L + 1
  · have hs : σ (at_ t x) μ ν = if ((μ = 0 ∧ ν = 1) ∨ (μ = 1 ∧ ν = 0)) ∧ bd 1 x then -1 else 1 := by
      unfold σ tw; simp only [lst_at0, lst_at1, hw, true_and]
    simp only [nxi, hw, if_true]
    rw [plaqS_twy, ← plaq_at, hs]
  · have hs : σ (at_ t x) μ ν = 1 := by
      unfold σ tw; rw [if_neg]; rintro ⟨-, h, -⟩; exact hw ((lst_at0 L t x).1 h)
    simp only [nxi, hw, if_false]
    rw [← plaq_at, hs, one_mul]

lemma actTw_eq' (U : Site (fun _ => L + 1) × Fin 4 → SU2) :
    actTw (i := 0) rtSU2 (-1 : SU2) 1 U = N0 (fun _ => L + 1) - Def σ U := by
  rw [actTw_eq, act_sign σ σ_sign]

/-! ### Laplace step on the full box -/

lemma integrable_expDef (s : Site n → Fin 4 → Fin 4 → SU2) (β : ℝ) (hβ : 0 ≤ β) :
    Integrable (fun U => Real.exp (-β * Def s U)) (Measure.pi fun _ : Site n × Fin 4 => haarSU2) := by
  have hm : Measurable fun U => Real.exp (-β * Def (n := n) s U) :=
    Real.measurable_exp.comp (measurable_const.mul (continuous_Def s).measurable)
  refine Integrable.mono' (integrable_const (1:ℝ)) hm.aestronglyMeasurable
    (Filter.Eventually.of_forall fun U => ?_)
  rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
  exact Real.exp_le_one_iff.2 (by nlinarith [Def_nonneg s U])

lemma ofReal_ZD (s : Site n → Fin 4 → Fin 4 → SU2) (β : ℝ) (hβ : 0 ≤ β) :
    ENNReal.ofReal (∫ U, Real.exp (-β * Def s U) ∂(Measure.pi fun _ : Site n × Fin 4 => haarSU2)) =
      ∫⁻ U, ENNReal.ofReal (Real.exp (β * (-Def s U))) ∂(Measure.pi fun _ : Site n × Fin 4 => haarSU2) := by
  rw [ofReal_integral_eq_lintegral_ofReal (integrable_expDef s β hβ)
    (Filter.Eventually.of_forall fun p => (Real.exp_pos _).le)]
  congr 1; ext p; congr 2; ring

/-- Twisted / untwisted box partition functions (constant `e^{βN₀}` removed). -/
def ZT (n : Fin 4 → ℕ) [∀ μ, NeZero (n μ)] (β : ℝ) : ℝ :=
  ∫ U, Real.exp (-β * Def σ U) ∂(Measure.pi fun _ : Site n × Fin 4 => haarSU2)
def ZU (n : Fin 4 → ℕ) [∀ μ, NeZero (n μ)] (β : ℝ) : ℝ :=
  ∫ U, Real.exp (-β * Def one4 U) ∂(Measure.pi fun _ : Site n × Fin 4 => haarSU2)

theorem ZT_upper : ∃ A : ℝ, 0 ≤ A ∧ ∀ β : ℝ, 0 < β →
    ZT n β ≤ A * β ^ (-((9:ℝ) / 2 + 3 * (mR n : ℝ) / 2)) := by
  obtain ⟨K, hK, hv⟩ := vol_upper (n := n)
  set p : ℝ := (9:ℝ) / 2 + 3 * (mR n : ℝ) / 2
  set Cp := ∑' j : ℕ, Real.exp (-(j : ℝ)) * ((j : ℝ) + 1) ^ p
  have hCp : 0 ≤ Cp := tsum_nonneg fun j => by positivity
  refine ⟨Cp * K, mul_nonneg hCp hK, fun β hβ => ?_⟩
  have h := YM001.YM_TONN_CrossingE2.YM_TONN_laplace_upper_real
    (Measure.pi fun _ : Site n × Fin 4 => haarSU2) (fun U => -Def σ U)
    (continuous_Def σ).measurable.neg (fun U => by linarith [Def_nonneg σ U]) K p β hβ hK
    (by positivity)
    (fun t ht => by
      have e : {U : Site n × Fin 4 → SU2 | -t < -Def σ U} = {U | Def σ U < t} := by ext U; simp
      rw [e]; exact hv t ht)
  rw [← ofReal_ZD σ β hβ.le] at h
  have h2 := (ENNReal.ofReal_le_ofReal_iff (by positivity)).1 h
  unfold ZT; linarith

theorem ZU_lower : ∃ b : ℝ, 0 < b ∧ ∀ β : ℝ, 1 ≤ β →
    b * β ^ (-((3:ℝ) + 3 * (mR n : ℝ) / 2)) ≤ ZU n β := by
  obtain ⟨c, hc, hv⟩ := vol_lower (n := n)
  refine ⟨Real.exp (-1) * c, by positivity, fun β hβ => ?_⟩
  have hβ0 : 0 < β := by linarith
  have h := YM001.YM_TONN_CrossingE2.YM_TONN_laplace_lower
    (Measure.pi fun _ : Site n × Fin 4 => haarSU2) (fun U => -Def one4 U)
    (continuous_Def one4).measurable.neg β hβ0
  have e : {U : Site n × Fin 4 → SU2 | -1 / β < -Def one4 U} = {U | Def one4 U < 1 / β} := by
    ext U; simp only [Set.mem_setOf_eq, neg_div, neg_lt_neg_iff]
  rw [e, ← ofReal_ZD one4 β hβ0.le] at h
  have h3 := (mul_le_mul_right (hv β hβ) (ENNReal.ofReal (Real.exp (-1)))).trans h
  rw [← ENNReal.ofReal_mul (Real.exp_pos _).le] at h3
  have h4 := (ENNReal.ofReal_le_ofReal_iff (by
    exact integral_nonneg fun p => (Real.exp_pos _).le)).1 h3
  unfold ZU; linarith [h4]

/-- **G4/G5 for every box.** -/
theorem box_ratio : ∀ᶠ β in Filter.atTop, ZT n β ≤ ZU n β / 2 := by
  obtain ⟨A, hA, hup⟩ := ZT_upper (n := n)
  obtain ⟨b, hb, hlo⟩ := ZU_lower (n := n)
  set q : ℝ := (3:ℝ) + 3 * (mR n : ℝ) / 2
  let Zf : ℝ → ℝ := fun β => if 1 ≤ β then ZU n β else b * β ^ (-q)
  have hlo' : ∀ β, 0 < β → b * β ^ (-q) ≤ Zf β := fun β _ => by
    simp only [Zf]; split_ifs with h
    · exact hlo β h
    · exact le_rfl
  have := YM001.YM_TONN_CrossingE2.YM_TONN_laplace_ratio (ZT n) Zf A b
    ((9:ℝ) / 2 + 3 * (mR n : ℝ) / 2) q hb hA (by simp only [q]; linarith) hup hlo'
  filter_upwards [this, Filter.eventually_ge_atTop 1] with β h1 h2
  simpa [Zf, h2] using h1

/-! ### Kernel integrals -/

lemma nxi_eq_nxt {X : Type*} (Ω : X → X) (x : Fin (L + 1) → X) (s : Fin (L + 1)) :
    nxi (n := fun _ => L + 1) (i := 0) Ω x s = nxt Ω x s := by
  induction s using Fin.lastCases with
  | last =>
    simp only [nxi, nxt, Fin.lastCases_last, Fin.val_last, if_true, Fin.last_add_one]
  | cast t =>
    have h : ¬ ((t.castSucc : Fin (L + 1)) : ℕ) + 1 = L + 1 := by
      simp only [Fin.coe_castSucc]; omega
    simp only [nxi, nxt, Fin.lastCases_castSucc, h, if_false, Fin.coeSucc_eq_succ]

theorem twisted_box (β : ℝ) (hβ : 0 ≤ β) :
    (∫ x, ∏ s, kern (psi (n := fun _ => L + 1) (i := 0) haarSU2 rtSU2 ιSU2 β) (x s)
        (nxt (twc (-1 : SU2) 1) x s)
      ∂(Measure.pi fun _ : Fin (L + 1) => Measure.pi fun _ : Spa (n := fun _ => L + 1) 0 => haarSU2)) =
      Real.exp (β * N0 (fun _ => L + 1)) * ZT (fun _ => L + 1) β := by
  have H := isRep_SU2
  have h := wilson_cyclic_tw (n := fun _ => L + 1) (i := 0) rtSU2 ιSU2 haarSU2 hβ H.cl H.rep H.meas_rt
    H.meas_ι H.bdd H.abs_le neg_one_central (μ₀ := 1) (by decide)
  simp_rw [nxi_eq_nxt] at h
  rw [← h, ZT, ← integral_const_mul]
  congr 1; funext U
  rw [actTw_eq', ← Real.exp_add]; congr 1; ring

theorem untwisted_box (β : ℝ) (hβ : 0 ≤ β) :
    (∫ x, ∏ s, kern (psi (n := fun _ => L + 1) (i := 0) haarSU2 rtSU2 ιSU2 β) (x s) (x (s + 1))
      ∂(Measure.pi fun _ : Fin (L + 1) => Measure.pi fun _ : Spa (n := fun _ => L + 1) 0 => haarSU2)) =
      Real.exp (β * N0 (fun _ => L + 1)) * ZU (fun _ => L + 1) β := by
  have H := isRep_SU2
  have h := YM_TONN_wilson_cyclic (n := fun _ => L + 1) (i := 0) (rt := rtSU2) (ι := ιSU2) haarSU2 hβ
    H.cl H.rep H.meas_rt H.meas_ι H.bdd H.abs_le
  rw [← h, ZU, ← integral_const_mul]
  congr 1; funext U
  rw [action_eq, ← Real.exp_add]; congr 1; ring

/-- **Hypothesis (G) of the SU(2) trajectory theorem, every box `(L+1)^4`**, unconditionally. -/
theorem YM_TONN_hG_all (L : ℕ) : ∃ βt : ℝ, 0 ≤ βt ∧
    (∫ x, ∏ s, kern (psi (n := fun _ => L + 1) (i := 0) haarSU2 rtSU2 ιSU2 βt) (x s)
        (nxt (twc (-1 : SU2) 1) x s)
      ∂(Measure.pi fun _ : Fin (L + 1) => Measure.pi fun _ : Spa (n := fun _ => L + 1) 0 => haarSU2)) ≤
    (∫ x, ∏ s, kern (psi (n := fun _ => L + 1) (i := 0) haarSU2 rtSU2 ιSU2 βt) (x s) (x (s + 1))
      ∂(Measure.pi fun _ : Fin (L + 1) => Measure.pi fun _ : Spa (n := fun _ => L + 1) 0 => haarSU2)) / 2 := by
  obtain ⟨β, hβ, h0⟩ := ((box_ratio (n := fun _ => L + 1)).and (Filter.eventually_ge_atTop 0)).exists
  refine ⟨β, h0, ?_⟩
  rw [twisted_box L β h0, untwisted_box L β h0, mul_div_assoc]
  exact mul_le_mul_of_nonneg_left hβ (Real.exp_pos _).le

/-- **SU(2) trajectory theorem without hypothesis (G).** For every `δ ∈ [0, 1/2]` there are couplings
`β L ≥ 0` with rectangle defect exactly `δ` on every box `(L+1)^4`. Standard axioms only. -/
theorem YM_TONN_ivt_trajectory_SU2_uncond (δ : ℝ) (hδ : 0 ≤ δ) (hδ2 : δ ≤ 1 / 2) :
    ∃ β : ℕ → ℝ, ∀ L, 0 ≤ β L ∧
      YM001.YM_TONN_WeightedGrover.rectDefect
        (YM001.YM_TONN_WilsonZ.WilsonZ haarSU2 rtSU2 (β L))
        (YM001.YM_TONN_WeightedGrover.A1 ((L + 1 : ℕ) : ℝ)) = δ :=
  YM_TONN_ivt_trajectory_SU2 δ hδ hδ2 YM_TONN_hG_all

/-- **E1 in the requested strict form:** for every `L` some `β_L > 0` with `Z_c ≤ Z/2`
(cyclic kernel integrals, twisted vs. untwisted). -/
theorem YM_TONN_hG_all_pos (L : ℕ) : ∃ βt : ℝ, 0 < βt ∧
    (∫ x, ∏ s, kern (psi (n := fun _ => L + 1) (i := 0) haarSU2 rtSU2 ιSU2 βt) (x s)
        (nxt (twc (-1 : SU2) 1) x s)
      ∂(Measure.pi fun _ : Fin (L + 1) => Measure.pi fun _ : Spa (n := fun _ => L + 1) 0 => haarSU2)) ≤
    (∫ x, ∏ s, kern (psi (n := fun _ => L + 1) (i := 0) haarSU2 rtSU2 ιSU2 βt) (x s) (x (s + 1))
      ∂(Measure.pi fun _ : Fin (L + 1) => Measure.pi fun _ : Spa (n := fun _ => L + 1) 0 => haarSU2)) / 2 := by
  obtain ⟨β, hβ, h0⟩ := ((box_ratio (n := fun _ => L + 1)).and (Filter.eventually_gt_atTop 0)).exists
  refine ⟨β, h0, ?_⟩
  rw [twisted_box L β h0.le, untwisted_box L β h0.le, mul_div_assoc]
  exact mul_le_mul_of_nonneg_left hβ (Real.exp_pos _).le

end YM001.YM_TONN_SU2BoxHG
