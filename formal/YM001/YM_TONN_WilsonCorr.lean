/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Observable insertions in the Wilson transfer factorisation (D20 for correlators, lattice layer)

For bounded measurable slice functions `q_t` (observables of the spatial links of time slice `t`):

  `∫ Π_t q_t(U|_t) e^{βS(U)} dU = ∫ Π_t q_t(u_t) Π_t K(u_t, u_{t+1}) du`

(`YM_TONN_wilson_cyclic_ins`), and the same with the slices transported to a reference lattice
`n₀` (`YM_TONN_wilson_cyclic_transport_ins`). Generalises `YM_TONN_SliceFubini.YM_TONN_integral_slices`,
`YM_TONN_WilsonSlice.YM_TONN_wilson_transfer`, `YM_TONN_WilsonKernel.YM_TONN_wilson_cyclic` and
`YM_TONN_WilsonTransport.YM_TONN_wilson_cyclic_transport` (all `q_t = 1`). No gauge invariance of
`q_t` is needed: the kernel identity is pointwise. No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonTransport

open MeasureTheory Real Finset

namespace YM001.YM_TONN_WilsonCorr

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice YM001.YM_TONN_WilsonGauge
  YM001.YM_TONN_CyclicKernel YM001.YM_TONN_WilsonKernel YM001.YM_TONN_WilsonTransport
  YM001.YM_TONN_SliceFubini

theorem integral_slices_ins {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (ν : Measure X) (η : Measure Y) [IsProbabilityMeasure ν] [IsProbabilityMeasure η]
    (ℓ : ℕ) [NeZero ℓ] (f : X → Y → X → ℝ)
    (hf : Measurable fun p : X × Y × X => f p.1 p.2.1 p.2.2) (C : ℝ)
    (hC : ∀ a b c, |f a b c| ≤ C) (q : Fin ℓ → X → ℝ) (hq : ∀ t, Measurable (q t)) (D : ℝ)
    (hD : ∀ t x, |q t x| ≤ D) :
    ∫ y, (∏ t, q t (y t).1) * ∏ t : Fin ℓ, f (y t).1 (y t).2 (y (t + 1)).1
        ∂(Measure.pi fun _ => ν.prod η) =
      ∫ u, (∏ t, q t (u t)) * ∏ t : Fin ℓ, (∫ w, f (u t) w (u (t + 1)) ∂η)
        ∂(Measure.pi fun _ => ν) := by
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have hY : Nonempty Y := nonempty_of_isProbabilityMeasure η
  have hC0 : 0 ≤ C := (abs_nonneg _).trans (hC (Classical.arbitrary X) (Classical.arbitrary Y)
      (Classical.arbitrary X))
  have hD0 : 0 ≤ D := (abs_nonneg _).trans (hD 0 (Classical.arbitrary X))
  have mp := measurePreserving_arrowProdEquivProdArrow X Y (Fin ℓ) (fun _ => ν) (fun _ => η)
  let G : (Fin ℓ → X) × (Fin ℓ → Y) → ℝ := fun p =>
    (∏ t, q t (p.1 t)) * ∏ t, f (p.1 t) (p.2 t) (p.1 (t + 1))
  have h1 : ∫ y, (∏ t, q t (y t).1) * ∏ t : Fin ℓ, f (y t).1 (y t).2 (y (t + 1)).1
      ∂(Measure.pi fun _ => ν.prod η) =
      ∫ p, G p ∂((Measure.pi fun _ => ν).prod (Measure.pi fun _ => η)) :=
    mp.integral_comp' G
  have hGm : Measurable G := by
    refine (Finset.measurable_prod _ fun t _ =>
      (hq t).comp ((measurable_pi_apply t).comp measurable_fst)).mul
      (Finset.measurable_prod _ fun t _ => ?_)
    have hm : Measurable fun p : (Fin ℓ → X) × (Fin ℓ → Y) => (p.1 t, p.2 t, p.1 (t + 1)) :=
      ((measurable_pi_apply t).comp measurable_fst).prodMk
        (((measurable_pi_apply t).comp measurable_snd).prodMk
          ((measurable_pi_apply (t + 1)).comp measurable_fst))
    exact hf.comp hm
  have hGi : Integrable G ((Measure.pi fun _ => ν).prod (Measure.pi fun _ => η)) := by
    refine Integrable.of_bound hGm.aestronglyMeasurable (D ^ ℓ * C ^ ℓ)
      (Filter.Eventually.of_forall fun p => ?_)
    simp only [G, norm_mul, norm_prod]
    refine mul_le_mul ?_ ?_ (Finset.prod_nonneg fun _ _ => norm_nonneg _) (pow_nonneg hD0 _)
    · calc ∏ t, ‖q t (p.1 t)‖ ≤ ∏ _t : Fin ℓ, D :=
            Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun t _ => by
              rw [Real.norm_eq_abs]; exact hD _ _
        _ = D ^ ℓ := by simp
    · calc ∏ t, ‖f (p.1 t) (p.2 t) (p.1 (t + 1))‖ ≤ ∏ _t : Fin ℓ, C :=
            Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun t _ => by
              rw [Real.norm_eq_abs]; exact hC _ _ _
        _ = C ^ ℓ := by simp
  rw [h1, integral_prod G hGi]
  refine integral_congr_ae (Filter.Eventually.of_forall fun u => ?_)
  simp only [G]
  rw [integral_const_mul]
  congr 1
  exact integral_fintype_prod_eq_prod (f := fun t w => f (u t) w (u (t + 1)))

variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)] {i : Fin 4}
variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

/-- Spatial links of the time slice `t` of a lattice configuration. -/
def spat (U : Site n × Fin 4 → G) (t : Fin (n i)) : Spa (n := n) i → G :=
  fun a => slice (i := i) U t a.1

variable (rt : G → ℝ)

/-- **Transfer factorisation with slice insertions.** -/
theorem YM_TONN_wilson_transfer_ins (η : Measure G) [IsProbabilityMeasure η]
    (hrt : ∀ g, rt g⁻¹ = rt g) (hrtm : Measurable rt) {C₀ : ℝ} (hC : ∀ g, |rt g| ≤ C₀) (β : ℝ)
    (q : Fin (n i) → (Spa (n := n) i → G) → ℝ) (hq : ∀ t, Measurable (q t)) (D : ℝ)
    (hD : ∀ t x, |q t x| ≤ D) :
    ∫ U, (∏ t, q t (spat U t)) * exp (β * action rt U)
        ∂(Measure.pi fun _ : Site n × Fin 4 => η) =
      ∫ u, (∏ t, q t (u t)) * ∏ t : Fin (n i), (exp (β * A' rt (u t)) *
        ∫ w, exp (β * B' rt (u t) w (u (t + 1))) ∂(Measure.pi fun _ : Tim (n := n) i => η))
        ∂(Measure.pi fun _ : Fin (n i) => Measure.pi fun _ : Spa (n := n) i => η) := by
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
  let g : (Fin (n i) → Sp (n := n) i × Fin 4 → G) → ℝ := fun y =>
    (∏ t, q t (fun a : Spa (n := n) i => y t a.1)) *
      ∏ t, exp (β * (Aact rt (y t) + Bact rt (y t) (y (t + 1))))
  have h1 : ∀ U, (∏ t, q t (spat U t)) * exp (β * action rt U) = g (E U) := fun U => by
    simp only [g, hE]
    refine congrArg₂ (· * ·) rfl ?_
    simp only [YM_TONN_action_slices i rt U, F_eq rt hrt, mul_sum, Real.exp_sum]
  rw [show (fun U => (∏ t, q t (spat U t)) * exp (β * action rt U)) = fun U => g (E U) from
    funext h1, mpE.integral_comp' (f := E) g]
  let P := MeasurableEquiv.piCongrRight fun _ : Fin (n i) => pEq n i G
  have mpP : MeasurePreserving P
      (Measure.pi fun _ : Fin (n i) => Measure.pi fun _ : Sp (n := n) i × Fin 4 => η)
      (Measure.pi fun _ : Fin (n i) => (Measure.pi fun _ : Spa (n := n) i => η).prod
        (Measure.pi fun _ : Tim (n := n) i => η)) :=
    measurePreserving_pi _ _ fun _ =>
      measurePreserving_piEquivPiSubtypeProd (fun _ => η) (fun a : Sp (n := n) i × Fin 4 => a.2 ≠ i)
  let h : (Fin (n i) → (Spa (n := n) i → G) × (Tim (n := n) i → G)) → ℝ := fun z =>
    (∏ t, q t (z t).1) *
      ∏ t, (exp (β * A' rt (z t).1) * exp (β * B' rt (z t).1 (z t).2 (z (t + 1)).1))
  have h2 : ∀ y, g y = h (P y) := fun y => by
    simp only [g, h]
    congr 1
    refine Finset.prod_congr rfl fun t _ => ?_
    have hy : ∀ s, y s = (pEq n i G).symm (P y s) := fun s => by
      simp [P, MeasurableEquiv.piCongrRight]
    rw [hy t, hy (t + 1), Aact_pEq, Bact_pEq, ← Real.exp_add, mul_add]
  rw [show g = fun y => h (P y) from funext h2, mpP.integral_comp' (f := P) h]
  have := integral_slices_ins (Measure.pi fun _ : Spa (n := n) i => η)
    (Measure.pi fun _ : Tim (n := n) i => η) (n i)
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
    q hq D hD
  rw [this]
  refine integral_congr_ae (Filter.Eventually.of_forall fun u => ?_)
  simp only [integral_const_mul]

variable {m : ℕ} {ι : G → Fin m → ℝ} {β : ℝ} {rt}

/-- **Wilson integral with slice insertions = inserted cyclic kernel integral.** -/
theorem YM_TONN_wilson_cyclic_ins (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant]
    (hβ : 0 ≤ β) (hcl : ∀ g h, rt (h * g * h⁻¹) = rt g)
    (hrep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j) (hrtm : Measurable rt)
    (hιm : ∀ j, Measurable fun a => ι a j) (hι : ∀ a j, |ι a j| ≤ 1) {C₀ : ℝ}
    (hC : ∀ g, |rt g| ≤ C₀)
    (q : Fin (n i) → (Spa (n := n) i → G) → ℝ) (hq : ∀ t, Measurable (q t)) (D : ℝ)
    (hD : ∀ t x, |q t x| ≤ D) :
    ∫ U, (∏ t, q t (spat U t)) * exp (β * action rt U)
        ∂(Measure.pi fun _ : Site n × Fin 4 => η) =
      ∫ u, (∏ t, q t (u t)) * ∏ t : Fin (n i), kern (psi η rt ι β) (u t) (u (t + 1))
        ∂(Measure.pi fun _ : Fin (n i) => Measure.pi fun _ : Spa (n := n) i => η) := by
  have hrt : ∀ g, rt g⁻¹ = rt g := fun g => by
    have h1 := hrep 1 g
    have h2 := hrep g 1
    rw [one_mul] at h1
    rw [inv_one, mul_one] at h2
    rw [h1, h2]
    exact Finset.sum_congr rfl fun j _ => mul_comm _ _
  rw [YM_TONN_wilson_transfer_ins (i := i) rt η hrt hrtm hC β q hq D hD]
  congr 1
  funext u
  congr 1
  have hk : ∀ t : Fin (n i), kern (psi η rt ι β) (u t) (u (t + 1)) =
      ehalf rt β (u t) * K0 rt β η (u t) (u (t + 1)) * ehalf rt β (u (t + 1)) := fun t =>
    (hasSum_wilson_kernel η hβ hcl hrep hrtm hιm hι hC (u t) (u (t + 1))).tsum_eq
  simp_rw [hk]
  have hsh : ∏ t : Fin (n i), ehalf rt β (u (t + 1)) = ∏ t : Fin (n i), ehalf rt β (u t) :=
    Fintype.prod_equiv (Equiv.addRight 1) _ _ fun t => rfl
  rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, hsh]
  have he : ∀ t : Fin (n i), exp (β * A' rt (u t)) = ehalf rt β (u t) * ehalf rt β (u t) :=
    fun t => by unfold ehalf; rw [← exp_add]; ring_nf
  simp_rw [he, Finset.prod_mul_distrib]
  unfold K0
  ring

variable {n₀ : Fin 4 → ℕ} [∀ μ, NeZero (n₀ μ)]

/-- **Wilson integral with slice insertions, transported to the reference slices `n₀`.** -/
theorem YM_TONN_wilson_cyclic_transport_ins (h : ∀ μ, μ ≠ i → n μ = n₀ μ) (η : Measure G)
    [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (hβ : 0 ≤ β)
    (hcl : ∀ g h, rt (h * g * h⁻¹) = rt g)
    (hrep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j) (hrtm : Measurable rt)
    (hιm : ∀ j, Measurable fun a => ι a j) (hι : ∀ a j, |ι a j| ≤ 1) {C₀ : ℝ}
    (hC : ∀ g, |rt g| ≤ C₀)
    (q : Fin (n i) → (Spa (n := n₀) i → G) → ℝ) (hq : ∀ t, Measurable (q t)) (D : ℝ)
    (hD : ∀ t x, |q t x| ≤ D) :
    ∫ U, (∏ t, q t (Φ h (spat U t))) * exp (β * action rt U)
        ∂(Measure.pi fun _ : Site n × Fin 4 => η) =
      ∫ x, (∏ t, q t (x t)) *
        ∏ t : Fin (n i), kern (psi (n := n₀) (i := i) η rt ι β) (x t) (x (t + 1))
        ∂(Measure.pi fun _ : Fin (n i) => Measure.pi fun _ : Spa (n := n₀) i => η) := by
  rw [YM_TONN_wilson_cyclic_ins (i := i) η hβ hcl hrep hrtm hιm hι hC
    (fun t u => q t (Φ h u)) (fun t => (hq t).comp (Φ h).measurable) D (fun t x => hD t _)]
  have mpΦ : MeasurePreserving (Φ h (G := G)) (Measure.pi fun _ : Spa (n := n) i => η)
      (Measure.pi fun _ : Spa (n := n₀) i => η) :=
    measurePreserving_arrowCongr' _ _ _ _ fun _ => MeasurePreserving.id η
  have mp := measurePreserving_pi (fun _ : Fin (n i) => Measure.pi fun _ : Spa (n := n) i => η)
    (fun _ => Measure.pi fun _ : Spa (n := n₀) i => η) (fun _ => mpΦ)
  let E : (Fin (n i) → Spa (n := n) i → G) ≃ᵐ (Fin (n i) → Spa (n := n₀) i → G) :=
    MeasurableEquiv.piCongrRight fun _ => Φ h
  have mpE : MeasurePreserving E _ _ := mp
  rw [← mpE.integral_comp' (fun x : Fin (n i) → Spa (n := n₀) i → G =>
    (∏ t, q t (x t)) * ∏ t : Fin (n i), kern (psi (n := n₀) (i := i) η rt ι β) (x t) (x (t + 1)))]
  congr 1; funext u
  congr 1
  exact Finset.prod_congr rfl fun t _ => (kern_Φ h η hβ hcl hrep hrtm hιm hι hC _ _).symm

end YM001.YM_TONN_WilsonCorr
