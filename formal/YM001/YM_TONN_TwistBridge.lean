/-
YM_TONN_ formalization, YM-001 (2026-12-19).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Twisted transfer factorisation: the twisted cyclic kernel integral (closure `x_{last+1} = twc z μ₀ x₀`)
equals the Wilson integral of the twisted action, in which the slice pair (last, 0) sees the
spatial links of slice 0 in direction `μ₀` on the boundary multiplied by the central element `z`.
Copy of the proofs of `YM_TONN_wilson_transfer` / `YM_TONN_wilson_cyclic` with `u (t+1)` replaced
by the twisted successor. No `sorry`, no axioms.
-/
import YM001.YM_TONN_CenterTwist
import YM001.YM_TONN_WilsonKernel

open MeasureTheory Real Finset

namespace YM001.YM_TONN_TwistBridge

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice YM001.YM_TONN_WilsonGauge
  YM001.YM_TONN_SliceFubini YM001.YM_TONN_CenterTwist YM001.YM_TONN_WilsonKernel
  YM001.YM_TONN_CyclicKernel

/-- Slice Fubini with an arbitrary measurable successor rule `nx`. -/
theorem integral_slices_nx {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (ν : Measure X) (η : Measure Y) [IsProbabilityMeasure ν] [IsProbabilityMeasure η]
    (ℓ : ℕ) (nx : (Fin ℓ → X) → Fin ℓ → X) (hnx : ∀ t, Measurable fun u => nx u t)
    (f : X → Y → X → ℝ)
    (hf : Measurable fun p : X × Y × X => f p.1 p.2.1 p.2.2) (C : ℝ)
    (hC : ∀ a b c, |f a b c| ≤ C) :
    ∫ y, ∏ t : Fin ℓ, f (y t).1 (y t).2 (nx (fun s => (y s).1) t) ∂(Measure.pi fun _ => ν.prod η) =
      ∫ u, ∏ t : Fin ℓ, (∫ w, f (u t) w (nx u t) ∂η) ∂(Measure.pi fun _ => ν) := by
  have mp := measurePreserving_arrowProdEquivProdArrow X Y (Fin ℓ) (fun _ => ν) (fun _ => η)
  let G : (Fin ℓ → X) × (Fin ℓ → Y) → ℝ := fun p => ∏ t, f (p.1 t) (p.2 t) (nx p.1 t)
  have h1 : ∫ y, ∏ t : Fin ℓ, f (y t).1 (y t).2 (nx (fun s => (y s).1) t)
        ∂(Measure.pi fun _ => ν.prod η) =
      ∫ p, G p ∂((Measure.pi fun _ => ν).prod (Measure.pi fun _ => η)) :=
    mp.integral_comp' G
  have hGm : Measurable G := by
    refine Finset.measurable_prod _ fun t _ => ?_
    have hm : Measurable fun p : (Fin ℓ → X) × (Fin ℓ → Y) => (p.1 t, p.2 t, nx p.1 t) :=
      ((measurable_pi_apply t).comp measurable_fst).prodMk
        (((measurable_pi_apply t).comp measurable_snd).prodMk ((hnx t).comp measurable_fst))
    exact hf.comp hm
  have hGi : Integrable G ((Measure.pi fun _ => ν).prod (Measure.pi fun _ => η)) := by
    refine Integrable.of_bound hGm.aestronglyMeasurable (C ^ ℓ)
      (Filter.Eventually.of_forall fun p => ?_)
    simp only [G, norm_prod]
    calc ∏ t, ‖f (p.1 t) (p.2 t) (nx p.1 t)‖ ≤ ∏ _t : Fin ℓ, C :=
          Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun t _ => by
            rw [Real.norm_eq_abs]; exact hC _ _ _
      _ = C ^ ℓ := by simp
  rw [h1, integral_prod G hGi]
  refine integral_congr_ae (Filter.Eventually.of_forall fun u => ?_)
  exact integral_fintype_prod_eq_prod (f := fun t w => f (u t) w (nx u t))

variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)] {i : Fin 4}
variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

/-- Twisted successor: `x (t+1)`, and `Ω (x 0)` after the last slice. -/
def nxi {X : Type*} (Ω : X → X) (x : Fin (n i) → X) (t : Fin (n i)) : X :=
  if (t : ℕ) + 1 = n i then Ω (x (t + 1)) else x (t + 1)

lemma measurable_nxi {X : Type*} [MeasurableSpace X] (Ω : X → X) (hΩ : Measurable Ω)
    (t : Fin (n i)) : Measurable fun x : Fin (n i) → X => nxi Ω x t := by
  unfold nxi
  by_cases h : (t : ℕ) + 1 = n i
  · simp only [h, if_true]; exact hΩ.comp (measurable_pi_apply _)
  · simp only [h, if_false]; exact measurable_pi_apply _

/-- Twist of a full slice configuration (temporal links untouched when `μ₀ ≠ i`). -/
def twy (z : G) (μ₀ : Fin 4) (y : Sp (n := n) i × Fin 4 → G) : Sp (n := n) i × Fin 4 → G :=
  fun p => if p.2 = μ₀ ∧ bd μ₀ p.1 then z * y p else y p

lemma twy_pEq (z : G) {μ₀ : Fin 4} (hμ₀ : μ₀ ≠ i) (u : Spa (n := n) i → G)
    (w : Tim (n := n) i → G) :
    twy z μ₀ ((pEq n i G).symm (u, w)) = (pEq n i G).symm (twc z μ₀ u, w) := by
  funext p
  obtain ⟨x, μ⟩ := p
  by_cases hμ : μ = i
  · subst hμ
    have : ¬ (μ = μ₀ ∧ bd μ₀ x) := fun h => hμ₀ h.1.symm
    simp only [twy, this, if_false, pEq_symm_tm]
  · have h1 := pEq_symm_sp (G := G) u w x ⟨μ, hμ⟩
    have h2 := pEq_symm_sp (G := G) (twc z μ₀ u) w x ⟨μ, hμ⟩
    simp only at h1 h2
    simp only [twy, h1, h2, us_twc]

variable (rt : G → ℝ)

/-- **Twisted Wilson action** (slice form). -/
noncomputable def actTw (z : G) (μ₀ : Fin 4) (U : Site n × Fin 4 → G) : ℝ :=
  ∑ t : Fin (n i), F (i := i) rt (slice (i := i) U t) (nxi (twy z μ₀) (fun s => slice (i := i) U s) t)

/-- **Twisted transfer factorisation.** -/
theorem wilson_transfer_tw (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant]
    (hrt : ∀ g, rt g⁻¹ = rt g) (hrtm : Measurable rt) {C₀ : ℝ} (hC : ∀ g, |rt g| ≤ C₀) (β : ℝ)
    (z : G) {μ₀ : Fin 4} (hμ₀ : μ₀ ≠ i) :
    ∫ U, exp (β * actTw (i := i) rt z μ₀ U) ∂(Measure.pi fun _ : Site n × Fin 4 => η) =
      ∫ u, ∏ t : Fin (n i), (exp (β * A' rt (u t)) *
        ∫ w, exp (β * B' rt (u t) w (nxi (twc z μ₀) u t)) ∂(Measure.pi fun _ : Tim (n := n) i => η))
        ∂(Measure.pi fun _ : Fin (n i) => Measure.pi fun _ : Spa (n := n) i => η) := by
  -- (a) regroup the links into time slices
  let eL : Site n × Fin 4 ≃ Fin (n i) × (Sp (n := n) i × Fin 4) :=
    ((siteEquiv (n := n) (i := i)).prodCongr (Equiv.refl _)).trans (Equiv.prodAssoc _ _ _)
  let E := (MeasurableEquiv.piCongrLeft (fun _ => G) eL).trans
    (MeasurableEquiv.curry (Fin (n i)) (Sp (n := n) i × Fin 4) G)
  have mpE : MeasurePreserving E (Measure.pi fun _ : Site n × Fin 4 => η)
      (Measure.pi fun _ : Fin (n i) => Measure.pi fun _ : Sp (n := n) i × Fin 4 => η) :=
    (YM_TONN_mp_curry _ _ η).comp (measurePreserving_piCongrLeft (fun _ => η) eL)
  have hE : ∀ U t, E U t = slice (i := i) U t := fun U t => by
    funext p
    obtain ⟨x, μ⟩ := p
    change (MeasurableEquiv.piCongrLeft (fun _ => G) eL) U (t, (x, μ)) = U (at_ t x, μ)
    have : (t, (x, μ)) = eL (at_ t x, μ) := by
      simp only [eL, Equiv.trans_apply, Equiv.prodCongr_apply, Equiv.refl_apply, Prod.map,
        Equiv.prodAssoc_apply]
      have h : siteEquiv (n := n) (i := i) (at_ t x) = (t, x) :=
        (siteEquiv (n := n) (i := i)).apply_symm_apply (t, x)
      rw [h]
    rw [this, MeasurableEquiv.coe_piCongrLeft, Equiv.piCongrLeft_apply_apply]
  have hE' : ∀ U, (fun s => slice (i := i) U s) = E U := fun U => funext fun s => (hE U s).symm
  let g : (Fin (n i) → Sp (n := n) i × Fin 4 → G) → ℝ := fun y =>
    ∏ t, exp (β * (Aact rt (y t) + Bact rt (y t) (nxi (twy z μ₀) y t)))
  have h1 : ∀ U, exp (β * actTw (i := i) rt z μ₀ U) = g (E U) := fun U => by
    simp only [g, actTw, hE', F_eq rt hrt, mul_sum, Real.exp_sum]
  rw [show (fun U => exp (β * actTw (i := i) rt z μ₀ U)) = fun U => g (E U) from funext h1,
    mpE.integral_comp' (f := E) g]
  -- (b) split every slice into spatial and temporal links
  let P := MeasurableEquiv.piCongrRight fun _ : Fin (n i) => pEq n i G
  have mpP : MeasurePreserving P
      (Measure.pi fun _ : Fin (n i) => Measure.pi fun _ : Sp (n := n) i × Fin 4 => η)
      (Measure.pi fun _ : Fin (n i) => (Measure.pi fun _ : Spa (n := n) i => η).prod
        (Measure.pi fun _ : Tim (n := n) i => η)) :=
    measurePreserving_pi _ _ fun _ =>
      measurePreserving_piEquivPiSubtypeProd (fun _ => η) (fun a : Sp (n := n) i × Fin 4 => a.2 ≠ i)
  let h : (Fin (n i) → (Spa (n := n) i → G) × (Tim (n := n) i → G)) → ℝ := fun q =>
    ∏ t, (exp (β * A' rt (q t).1) *
      exp (β * B' rt (q t).1 (q t).2 (nxi (twc z μ₀) (fun s => (q s).1) t)))
  have h2 : ∀ y, g y = h (P y) := fun y => by
    simp only [g, h]
    refine Finset.prod_congr rfl fun t _ => ?_
    have hy : ∀ s, y s = (pEq n i G).symm (P y s) := fun s => by
      simp [P, MeasurableEquiv.piCongrRight]
    have hn : nxi (twy z μ₀) y t = (pEq n i G).symm (nxi (twc z μ₀) (fun s => (P y s).1) t,
        (P y (t + 1)).2) := by
      unfold nxi
      split_ifs
      · rw [hy (t + 1), twy_pEq z hμ₀]
      · exact hy (t + 1)
    rw [hn, hy t, Aact_pEq, Bact_pEq, ← Real.exp_add, mul_add]
  rw [show g = fun y => h (P y) from funext h2, mpP.integral_comp' (f := P) h]
  -- (c) integrate the temporal links
  have := integral_slices_nx (Measure.pi fun _ : Spa (n := n) i => η)
    (Measure.pi fun _ : Tim (n := n) i => η) (n i) (nxi (twc z μ₀))
    (measurable_nxi _ (measurePreserving_twc η z μ₀).measurable)
    (fun u w u' => exp (β * A' rt u) * exp (β * B' rt u w u'))
    (by
      have hA := measurable_A' (n := n) (i := i) rt hrtm
      have hB := measurable_B' (n := n) (i := i) rt hrtm
      exact ((hA.comp measurable_fst).const_mul β).exp.mul ((hB.const_mul β).exp))
    (exp (|β| * ∑ _x : Sp (n := n) i, ∑ _μ : {μ // μ ≠ i}, ∑ _ν : {ν // ν ≠ i}, C₀) *
      exp (|β| * ∑ _x : Sp (n := n) i, ∑ _ν : {ν // ν ≠ i}, C₀))
    (fun u w u' => by
      rw [abs_mul, abs_of_pos (exp_pos _), abs_of_pos (exp_pos _)]
      refine mul_le_mul (exp_le_exp.2 ?_) (exp_le_exp.2 ?_) (exp_pos _).le (exp_pos _).le
      · calc β * A' rt u ≤ |β * A' rt u| := le_abs_self _
          _ = |β| * |A' rt u| := abs_mul _ _
          _ ≤ _ := mul_le_mul_of_nonneg_left (abs_A'_le rt hC u) (abs_nonneg _)
      · calc β * B' rt u w u' ≤ |β * B' rt u w u'| := le_abs_self _
          _ = |β| * |B' rt u w u'| := abs_mul _ _
          _ ≤ _ := mul_le_mul_of_nonneg_left (abs_B'_le rt hC u u' w) (abs_nonneg _))
  rw [this]
  refine integral_congr_ae (Filter.Eventually.of_forall fun u => ?_)
  exact Finset.prod_congr rfl fun t _ => integral_const_mul _ _

/-- **Twisted Wilson integral = twisted cyclic kernel integral** (fixed lattice). -/
theorem wilson_cyclic_tw {m : ℕ} (ι : G → Fin m → ℝ) {β : ℝ} (η : Measure G) [IsProbabilityMeasure η]
    [η.IsMulLeftInvariant]
    (hβ : 0 ≤ β) (hcl : ∀ g h, rt (h * g * h⁻¹) = rt g)
    (hrep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j) (hrtm : Measurable rt)
    (hιm : ∀ j, Measurable fun a => ι a j) (hι : ∀ a j, |ι a j| ≤ 1) {C₀ : ℝ}
    (hC : ∀ g, |rt g| ≤ C₀) {z : G} (hz : ∀ g, z * g = g * z) {μ₀ : Fin 4} (hμ₀ : μ₀ ≠ i) :
    ∫ U, exp (β * actTw (i := i) rt z μ₀ U) ∂(Measure.pi fun _ : Site n × Fin 4 => η) =
      ∫ u, ∏ t : Fin (n i), kern (psi η rt ι β) (u t) (nxi (twc z μ₀) u t)
        ∂(Measure.pi fun _ : Fin (n i) => Measure.pi fun _ : Spa (n := n) i => η) := by
  have hrt : ∀ g, rt g⁻¹ = rt g := fun g => by
    have h1 := hrep 1 g
    have h2 := hrep g 1
    rw [one_mul] at h1
    rw [inv_one, mul_one] at h2
    rw [h1, h2]
    exact Finset.sum_congr rfl fun j _ => mul_comm _ _
  rw [wilson_transfer_tw (i := i) rt η hrt hrtm hC β z hμ₀]
  congr 1
  funext u
  have hk : ∀ t : Fin (n i), kern (psi η rt ι β) (u t) (nxi (twc z μ₀) u t) =
      ehalf rt β (u t) * K0 rt β η (u t) (nxi (twc z μ₀) u t) * ehalf rt β (u (t + 1)) := fun t => by
    refine (hasSum_wilson_kernel η hβ hcl hrep hrtm hιm hι hC (u t) (nxi (twc z μ₀) u t)).tsum_eq.trans ?_
    congr 1
    unfold nxi ehalf
    split_ifs
    · rw [A'_twc hz]
    · rfl
  simp_rw [hk]
  have hsh : ∏ t : Fin (n i), ehalf rt β (u (t + 1)) = ∏ t : Fin (n i), ehalf rt β (u t) :=
    Fintype.prod_equiv (Equiv.addRight 1) _ _ fun t => rfl
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, hsh]
  have he : ∀ t : Fin (n i), exp (β * A' rt (u t)) = ehalf rt β (u t) * ehalf rt β (u t) :=
    fun t => by unfold ehalf; rw [← exp_add]; ring_nf
  simp_rw [he, Finset.prod_mul_distrib]
  unfold K0
  ring

end YM001.YM_TONN_TwistBridge
