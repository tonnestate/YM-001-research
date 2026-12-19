/-
YM-001 — G2 for the single-site box: the twisted and untwisted kernel integrals of the Wilson framework
at `L = 0` equal `e^{6β}` times the single-site model integrals.
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4
-/
import YM001.YM_TONN_SU2Single

open MeasureTheory Metric Quaternion Set
open scoped Quaternion

noncomputable section

namespace YM001.YM_TONN_SU2SingleBridge
open YM001.YM_TONN_SU2 YM001.YM_TONN_SU2Volume YM001.YM_TONN_SU2Single
open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice YM001.YM_TONN_CenterTwist

abbrev N1 : Fin 4 → ℕ := fun _ => 0 + 1

instance : Subsingleton (Sp (n := N1) 0) := ⟨fun x y => Subtype.ext (funext fun μ => Fin.ext (by
  have h1 := (x.1 μ).isLt; have h2 := (y.1 μ).isLt; simp only [N1] at h1 h2; omega))⟩

def x0 : Sp (n := N1) 0 := ⟨fun _ => 0, rfl⟩

lemma sh_eq (x : Sp (n := N1) 0) (μ : Fin 4) (h : μ ≠ 0) : sh x μ h = x := Subsingleton.elim _ _

/-- Spatial directions `{1,2,3}`. -/
def dirE : Fin 3 ≃ {μ : Fin 4 // μ ≠ 0} where
  toFun k := ⟨k.succ, Fin.succ_ne_zero k⟩
  invFun μ := μ.1.pred μ.2
  left_inv k := Fin.pred_succ k
  right_inv μ := Subtype.ext (Fin.succ_pred μ.1 μ.2)

lemma sum_dir (f : {μ : Fin 4 // μ ≠ 0} → ℝ) :
    ∑ μ, f μ = f (dirE 0) + f (dirE 1) + f (dirE 2) := by
  rw [← Fintype.sum_equiv dirE (fun k => f (dirE k)) f (fun _ => rfl), Fin.sum_univ_three]

lemma sum_sp (f : Sp (n := N1) 0 → ℝ) : ∑ x, f x = f x0 := by
  rw [Fintype.sum_subsingleton _ x0]

/-- The spatial link in direction `k.succ`. -/
def lk (k : Fin 3) : Spa (n := N1) 0 := ⟨(x0, k.succ), Fin.succ_ne_zero k⟩

lemma us_eq (u : Spa (n := N1) 0 → SU2) (x : Sp (n := N1) 0) (k : Fin 3) : us u x (dirE k) = u (lk k) := by
  rw [Subsingleton.elim x x0]; simp [us, lk, dirE]


lemma rt_comm (x y : SU2) : rtSU2 (x * y * x⁻¹ * y⁻¹) = 1 - dm x y := by
  have hu : ‖(x : ℍ) * y * (x : ℍ)⁻¹ * (y : ℍ)⁻¹‖ = 1 := by
    simp [norm_mul, norm_inv]
  have := one_sub_re _ hu
  rw [comm_plaq _ _ (norm_su2 x) (norm_su2 y)] at this
  unfold rtSU2 dm
  rw [show ((x * y * x⁻¹ * y⁻¹ : SU2) : ℍ) = (x : ℍ) * y * (x : ℍ)⁻¹ * (y : ℍ)⁻¹ from rfl]
  linarith

lemma rt_twist (x y : SU2) : rtSU2 (x * ((-1 : SU2) * y) * x⁻¹ * y⁻¹) = 1 - dp x y := by
  have hu : ‖-((x : ℍ) * y * (x : ℍ)⁻¹ * (y : ℍ)⁻¹)‖ = 1 := by
    simp [norm_mul, norm_inv]
  have := one_sub_re _ hu
  rw [twist_plaq _ _ (norm_su2 x) (norm_su2 y)] at this
  unfold rtSU2 dp
  rw [show ((x * ((-1 : SU2) * y) * x⁻¹ * y⁻¹ : SU2) : ℍ) = -((x : ℍ) * y * (x : ℍ)⁻¹ * (y : ℍ)⁻¹) by
    show (x : ℍ) * ((-1 : ℍ) * y) * (x : ℍ)⁻¹ * (y : ℍ)⁻¹ = _; noncomm_ring]
  linarith

lemma dm_comm (x y : SU2) : dm y x = dm x y := by
  unfold dm; rw [← norm_neg]; congr 2; abel

/-- Link variables of the single-site box. -/
def ub (u : Spa (n := N1) 0 → SU2) : SU2 := u (lk 0)
def uc (u : Spa (n := N1) 0 → SU2) : SU2 := u (lk 1)
def ud (u : Spa (n := N1) 0 → SU2) : SU2 := u (lk 2)
def wa (w : Tim (n := N1) 0 → SU2) : SU2 := wt w x0

lemma A'_eq (u : Spa (n := N1) 0 → SU2) :
    A' rtSU2 u = 3 - (dm (ub u) (uc u) + dm (ub u) (ud u) + dm (uc u) (ud u)) := by
  unfold A'
  rw [sum_sp]
  simp only [sum_dir, sh_eq, us_eq]
  simp (config := { decide := true }) only [dirE, Equiv.coe_fn_mk, Subtype.mk.injEq, Fin.succ_inj,
    ite_true, ite_false, Fin.reduceEq, Fin.isValue]
  rw [rt_comm, rt_comm, rt_comm, rt_comm, rt_comm, rt_comm, dm_comm (u (lk 0)) (u (lk 1)),
    dm_comm (u (lk 0)) (u (lk 2)), dm_comm (u (lk 1)) (u (lk 2))]
  unfold ub uc ud; ring

lemma bd_all (x : Sp (n := N1) 0) : bd 1 x := by
  unfold bd; have := (x.1 1).isLt; simp only [N1] at this ⊢; omega

lemma wt_eq (w : Tim (n := N1) 0 → SU2) (x : Sp (n := N1) 0) : wt w x = wa w := by
  rw [Subsingleton.elim x x0]; rfl

lemma B'_tw (u : Spa (n := N1) 0 → SU2) (w : Tim (n := N1) 0 → SU2) :
    B' rtSU2 u w (twc (-1 : SU2) 1 u) = 3 - (dp (wa w) (ub u) + dm (wa w) (uc u) + dm (wa w) (ud u)) := by
  unfold B'
  rw [sum_sp]
  simp only [sum_dir, sh_eq, us_twc, us_eq, wt_eq, bd_all, and_true]
  simp (config := { decide := true }) only [dirE, Equiv.coe_fn_mk, Fin.reduceEq, Fin.isValue, ite_true,
    ite_false, Fin.succ_zero_eq_one]
  rw [rt_twist, rt_comm, rt_comm]
  unfold ub uc ud; ring

lemma B'_un (u : Spa (n := N1) 0 → SU2) (w : Tim (n := N1) 0 → SU2) :
    B' rtSU2 u w u = 3 - (dm (wa w) (ub u) + dm (wa w) (uc u) + dm (wa w) (ud u)) := by
  unfold B'
  rw [sum_sp]
  simp only [sum_dir, sh_eq, us_eq, wt_eq]
  rw [rt_comm, rt_comm, rt_comm]
  unfold ub uc ud; ring


/-! ### Change of variables -/

/-- Spatial links ≃ `Fin 3`. -/
def lkE : Fin 3 ≃ Spa (n := N1) 0 where
  toFun := lk
  invFun l := l.1.2.pred l.2
  left_inv k := Fin.pred_succ k
  right_inv l := by
    apply Subtype.ext; apply Prod.ext
    · exact Subsingleton.elim _ _
    · exact Fin.succ_pred l.1.2 l.2

instance : Unique (Tim (n := N1) 0) where
  default := ⟨(x0, 0), by simp⟩
  uniq l := by
    apply Subtype.ext; apply Prod.ext
    · exact Subsingleton.elim _ _
    · have := l.2; exact not_not.1 this

def e3 : (Spa (n := N1) 0 → SU2) ≃ᵐ SU2 × (SU2 × SU2) :=
  (MeasurableEquiv.piCongrLeft (fun _ => SU2) lkE).symm.trans
    ((MeasurableEquiv.piFinSuccAbove (fun _ => SU2) 0).trans
      (MeasurableEquiv.prodCongr (MeasurableEquiv.refl SU2) MeasurableEquiv.finTwoArrow))

lemma e3_apply (u : Spa (n := N1) 0 → SU2) : e3 u = (ub u, (uc u, ud u)) := by
  simp [e3, ub, uc, ud, MeasurableEquiv.piCongrLeft, Equiv.piCongrLeft_symm_apply, lkE,
    MeasurableEquiv.piFinSuccAbove, MeasurableEquiv.finTwoArrow]
  rfl

lemma mp_e3 : MeasurePreserving e3 (Measure.pi fun _ : Spa (n := N1) 0 => haarSU2)
    (haarSU2.prod (haarSU2.prod haarSU2)) := by
  unfold e3
  refine (measurePreserving_piCongrLeft (fun _ => haarSU2) lkE).symm _ |>.trans ?_
  refine (measurePreserving_piFinSuccAbove (fun _ : Fin 3 => haarSU2) 0).trans ?_
  exact (MeasurePreserving.id haarSU2).prod (measurePreserving_finTwoArrow haarSU2)


/-! ### The kernel integrals -/

open YM001.YM_TONN_CyclicKernel YM001.YM_TONN_WilsonKernel YM001.YM_TONN_TwistTrace

/-- Gibbs factor of the single-site model. -/
def gtw (β : ℝ) (p : Ω4) : ℝ := Real.exp (6 * β) * Real.exp (-β * Dtw p)
def gun (β : ℝ) (p : Ω4) : ℝ := Real.exp (6 * β) * Real.exp (-β * Dun p)

lemma wa_eq (w : Tim (n := N1) 0 → SU2) : wa w = w default := rfl

lemma kern_tw (β : ℝ) (hβ : 0 ≤ β) (u : Spa (n := N1) 0 → SU2) :
    kern (psi (n := N1) (i := 0) haarSU2 rtSU2 ιSU2 β) u (twc (-1 : SU2) 1 u) =
      ∫ a, gtw β (a, e3 u) ∂haarSU2 := by
  rw [kern_eq haarSU2 hβ isRep_SU2]
  unfold ehalf K0
  rw [A'_twc neg_one_central]
  rw [← (measurePreserving_funUnique haarSU2 (Tim (n := N1) 0)).integral_comp'
    (fun a => gtw β (a, e3 u))]
  rw [← integral_const_mul, ← integral_mul_const]
  congr 1
  · congr; exact Subsingleton.elim _ _
  ext w
  rw [B'_tw, A'_eq, e3_apply, gtw, Dtw]
  simp only [MeasurableEquiv.funUnique_apply, wa_eq]
  rw [← Real.exp_add, ← Real.exp_add, ← Real.exp_add]
  congr 1; ring

lemma kern_un (β : ℝ) (hβ : 0 ≤ β) (u : Spa (n := N1) 0 → SU2) :
    kern (psi (n := N1) (i := 0) haarSU2 rtSU2 ιSU2 β) u u = ∫ a, gun β (a, e3 u) ∂haarSU2 := by
  rw [kern_eq haarSU2 hβ isRep_SU2]
  unfold ehalf K0
  rw [← (measurePreserving_funUnique haarSU2 (Tim (n := N1) 0)).integral_comp'
    (fun a => gun β (a, e3 u))]
  rw [← integral_const_mul, ← integral_mul_const]
  congr 1
  · congr; exact Subsingleton.elim _ _
  ext w
  rw [B'_un, A'_eq, e3_apply, gun, Dun]
  simp only [MeasurableEquiv.funUnique_apply, wa_eq]
  rw [← Real.exp_add, ← Real.exp_add, ← Real.exp_add]
  congr 1; ring


lemma integral_e3 (g : Ω4 → ℝ) (hg : Measurable g) (C : ℝ) (hC : ∀ p, |g p| ≤ C) :
    ∫ u, (∫ a, g (a, e3 u) ∂haarSU2) ∂(Measure.pi fun _ : Spa (n := N1) 0 => haarSU2) = ∫ p, g p ∂μ4 := by
  have hint : Integrable g μ4 :=
    Integrable.mono' (integrable_const C) hg.aestronglyMeasurable
      (Filter.Eventually.of_forall fun p => by rw [Real.norm_eq_abs]; exact hC p)
  have hm2 : Measurable fun q : SU2 × (Spa (n := N1) 0 → SU2) => g (q.1, e3 q.2) :=
    hg.comp (measurable_fst.prodMk (e3.measurable.comp measurable_snd))
  have hint2 : Integrable (fun q : SU2 × (Spa (n := N1) 0 → SU2) => g (q.1, e3 q.2))
      (haarSU2.prod (Measure.pi fun _ : Spa (n := N1) 0 => haarSU2)) :=
    Integrable.mono' (integrable_const C) hm2.aestronglyMeasurable
      (Filter.Eventually.of_forall fun q => by rw [Real.norm_eq_abs]; exact hC _)
  rw [μ4, integral_prod g hint]
  rw [← integral_integral_swap hint2]
  refine congrArg (fun f : SU2 → ℝ => ∫ a, f a ∂haarSU2) (funext fun a => ?_)
  exact mp_e3.integral_comp' (fun q => g (a, q))

lemma abs_g_le (β : ℝ) (hβ : 0 ≤ β) (D : Ω4 → ℝ) (hD : ∀ p, 0 ≤ D p) (p : Ω4) :
    |Real.exp (6 * β) * Real.exp (-β * D p)| ≤ Real.exp (6 * β) := by
  rw [abs_of_pos (by positivity)]
  have : Real.exp (-β * D p) ≤ 1 := Real.exp_le_one_iff.2 (by nlinarith [hD p])
  nlinarith [Real.exp_pos (6 * β)]

/-- **G2, twisted, single-site box.** -/
theorem YM_TONN_twisted_integral_L0 (β : ℝ) (hβ : 0 ≤ β) :
    (∫ x, ∏ s, kern (psi (n := fun _ => 0 + 1) (i := 0) haarSU2 rtSU2 ιSU2 β) (x s)
        (nxt (twc (-1 : SU2) 1) x s)
      ∂(Measure.pi fun _ : Fin (0 + 1) => Measure.pi fun _ : Spa (n := fun _ => 0 + 1) 0 => haarSU2)) =
      Real.exp (6 * β) * Ztw β := by
  have h1 : ∀ x : Fin (0 + 1) → (Spa (n := N1) 0 → SU2),
      ∏ s, kern (psi (n := N1) (i := 0) haarSU2 rtSU2 ιSU2 β) (x s) (nxt (twc (-1 : SU2) 1) x s) =
        ∫ a, gtw β (a, e3 (x 0)) ∂haarSU2 := fun x => by
    have : Subsingleton (Fin (0 + 1)) := (inferInstance : Subsingleton (Fin 1))
    rw [Fintype.prod_subsingleton _ 0, ← kern_tw β hβ]; rfl
  simp_rw [h1]
  have h2 := (measurePreserving_funUnique (Measure.pi fun _ : Spa (n := N1) 0 => haarSU2) (Fin 1)).integral_comp'
    (fun u => ∫ a, gtw β (a, e3 u) ∂haarSU2)
  rw [integral_e3 (gtw β) (by unfold gtw; exact measurable_const.mul (Real.measurable_exp.comp (measurable_const.mul continuous_Dtw.measurable))) _ (abs_g_le β hβ Dtw Dtw_nonneg)] at h2
  convert h2 using 1
  · rfl
  · rw [Ztw, ← integral_const_mul]; rfl

/-- **G2, untwisted, single-site box.** -/
theorem YM_TONN_untwisted_integral_L0 (β : ℝ) (hβ : 0 ≤ β) :
    (∫ x, ∏ s, kern (psi (n := fun _ => 0 + 1) (i := 0) haarSU2 rtSU2 ιSU2 β) (x s) (x (s + 1))
      ∂(Measure.pi fun _ : Fin (0 + 1) => Measure.pi fun _ : Spa (n := fun _ => 0 + 1) 0 => haarSU2)) =
      Real.exp (6 * β) * Zun β := by
  have h1 : ∀ x : Fin (0 + 1) → (Spa (n := N1) 0 → SU2),
      ∏ s, kern (psi (n := N1) (i := 0) haarSU2 rtSU2 ιSU2 β) (x s) (x (s + 1)) =
        ∫ a, gun β (a, e3 (x 0)) ∂haarSU2 := fun x => by
    have : Subsingleton (Fin (0 + 1)) := (inferInstance : Subsingleton (Fin 1))
    rw [Fintype.prod_subsingleton _ 0, ← kern_un β hβ]; rfl
  simp_rw [h1]
  have h2 := (measurePreserving_funUnique (Measure.pi fun _ : Spa (n := N1) 0 => haarSU2) (Fin 1)).integral_comp'
    (fun u => ∫ a, gun β (a, e3 u) ∂haarSU2)
  rw [integral_e3 (gun β) (by unfold gun; exact measurable_const.mul (Real.measurable_exp.comp (measurable_const.mul continuous_Dun.measurable))) _ (abs_g_le β hβ Dun Dun_nonneg)] at h2
  convert h2 using 1
  · rfl
  · rw [Zun, ← integral_const_mul]; rfl


/-- **Hypothesis (G) of the SU(2) trajectory theorem holds at `L = 0`** (single-site box), unconditionally. -/
theorem YM_TONN_hG_L0 : ∃ βt : ℝ, 0 ≤ βt ∧
    (∫ x, ∏ s, kern (psi (n := fun _ => 0 + 1) (i := 0) haarSU2 rtSU2 ιSU2 βt) (x s)
        (nxt (twc (-1 : SU2) 1) x s)
      ∂(Measure.pi fun _ : Fin (0 + 1) => Measure.pi fun _ : Spa (n := fun _ => 0 + 1) 0 => haarSU2)) ≤
    (∫ x, ∏ s, kern (psi (n := fun _ => 0 + 1) (i := 0) haarSU2 rtSU2 ιSU2 βt) (x s) (x (s + 1))
      ∂(Measure.pi fun _ : Fin (0 + 1) => Measure.pi fun _ : Spa (n := fun _ => 0 + 1) 0 => haarSU2)) / 2 := by
  obtain ⟨β, hβ, h0⟩ := (YM_TONN_single_site_ratio.and (Filter.eventually_ge_atTop 0)).exists
  refine ⟨β, h0, ?_⟩
  rw [YM_TONN_twisted_integral_L0 β h0, YM_TONN_untwisted_integral_L0 β h0]
  have := Real.exp_pos (6 * β)
  rw [mul_div_assoc]
  exact mul_le_mul_of_nonneg_left hβ this.le


/-- **SU(2) trajectory theorem with the `L = 0` case of (G) discharged.** Remaining hypothesis: (G) for boxes
of side `L + 2`, i.e. `L ≥ 1` in the original indexing. -/
theorem YM_TONN_ivt_trajectory_SU2_from1 (δ : ℝ) (hδ : 0 ≤ δ) (hδ2 : δ ≤ 1 / 2)
    (hG1 : ∀ L : ℕ, ∃ βt : ℝ, 0 ≤ βt ∧
      (∫ x, ∏ s, kern (psi (n := fun _ => L + 1 + 1) (i := 0) haarSU2 rtSU2 ιSU2 βt) (x s)
          (nxt (twc (-1 : SU2) 1) x s)
        ∂(Measure.pi fun _ : Fin (L + 1 + 1) =>
          Measure.pi fun _ : Spa (n := fun _ => L + 1 + 1) 0 => haarSU2)) ≤
      (∫ x, ∏ s, kern (psi (n := fun _ => L + 1 + 1) (i := 0) haarSU2 rtSU2 ιSU2 βt) (x s) (x (s + 1))
        ∂(Measure.pi fun _ : Fin (L + 1 + 1) =>
          Measure.pi fun _ : Spa (n := fun _ => L + 1 + 1) 0 => haarSU2)) / 2) :
    ∃ β : ℕ → ℝ, ∀ L, 0 ≤ β L ∧
      YM001.YM_TONN_WeightedGrover.rectDefect (YM001.YM_TONN_WilsonZ.WilsonZ haarSU2 rtSU2 (β L))
        (YM001.YM_TONN_WeightedGrover.A1 ((L + 1 : ℕ) : ℝ)) = δ :=
  YM_TONN_ivt_trajectory_SU2 δ hδ hδ2 fun L => by
    cases L with
    | zero => exact YM_TONN_hG_L0
    | succ L => exact hG1 L

end YM001.YM_TONN_SU2SingleBridge
