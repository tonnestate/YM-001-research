/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Transfer factorisation of the Wilson integral (direction `i`)

`∫ exp(β S(U)) dη^{links} = ∫ Π_t [exp(β A(u_t)) ∫ exp(β B(u_t, w, u_{t+1})) dη^{Sp}(w)] dη^{spatial}`:
the links are regrouped into time slices (`YM_TONN_action_slices`), each slice into spatial links
`u_t` and temporal links `w_t`, and the temporal links of every slice are integrated
(`YM_TONN_integral_slices`). No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonLattice
import YM001.YM_TONN_SliceFubini

open MeasureTheory Real Finset

namespace YM001.YM_TONN_WilsonSlice

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_SliceFubini

variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)] {i : Fin 4}
variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

/-- Spatial links of a slice. -/
abbrev Spa (i : Fin 4) := {a : Sp (n := n) i × Fin 4 // a.2 ≠ i}
/-- Temporal links of a slice. -/
abbrev Tim (i : Fin 4) := {a : Sp (n := n) i × Fin 4 // ¬ a.2 ≠ i}

/-- Temporal link at `x`. -/
def wt (w : Tim (n := n) i → G) (x : Sp (n := n) i) : G := w ⟨(x, i), by simp⟩
/-- Spatial link `(x, μ)`. -/
def us (u : Spa (n := n) i → G) (x : Sp (n := n) i) (μ : {μ // μ ≠ i}) : G := u ⟨(x, μ.1), μ.2⟩

/-- Spatial action of a slice. -/
noncomputable def A' (rt : G → ℝ) (u : Spa (n := n) i → G) : ℝ :=
  ∑ x, ∑ μ : {μ // μ ≠ i}, ∑ ν : {ν // ν ≠ i}, if μ.1 = ν.1 then 0 else
    rt (us u x μ * us u (sh x μ μ.2) ν * (us u (sh x ν ν.2) μ)⁻¹ * (us u x ν)⁻¹) / 2

/-- Temporal action between consecutive slices. -/
noncomputable def B' (rt : G → ℝ) (u : Spa (n := n) i → G) (w : Tim (n := n) i → G)
    (u' : Spa (n := n) i → G) : ℝ :=
  ∑ x, ∑ ν : {ν // ν ≠ i}, rt (wt w x * us u' x ν * (wt w (sh x ν ν.2))⁻¹ * (us u x ν)⁻¹)

/-- Splitting a slice into spatial and temporal links. -/
noncomputable abbrev pEq (n : Fin 4 → ℕ) [∀ μ, NeZero (n μ)] (i : Fin 4) (G : Type*)
    [MeasurableSpace G] :=
  MeasurableEquiv.piEquivPiSubtypeProd (fun _ : Sp (n := n) i × Fin 4 => G) (fun a => a.2 ≠ i)

lemma pEq_symm_sp (u : Spa (n := n) i → G) (w : Tim (n := n) i → G) (x : Sp (n := n) i)
    (μ : {μ // μ ≠ i}) : (pEq n i G).symm (u, w) (x, μ.1) = us u x μ := by
  simp [pEq, MeasurableEquiv.piEquivPiSubtypeProd, Equiv.piEquivPiSubtypeProd, us, μ.2]

lemma pEq_symm_tm (u : Spa (n := n) i → G) (w : Tim (n := n) i → G) (x : Sp (n := n) i) :
    (pEq n i G).symm (u, w) (x, i) = wt w x := by
  simp [pEq, MeasurableEquiv.piEquivPiSubtypeProd, Equiv.piEquivPiSubtypeProd, wt]

lemma Aact_pEq (rt : G → ℝ) (u : Spa (n := n) i → G) (w : Tim (n := n) i → G) :
    Aact rt ((pEq n i G).symm (u, w)) = A' rt u := by
  unfold Aact A'
  simp only [pEq_symm_sp]

lemma Bact_pEq (rt : G → ℝ) (u u' : Spa (n := n) i → G) (w w' : Tim (n := n) i → G) :
    Bact rt ((pEq n i G).symm (u, w)) ((pEq n i G).symm (u', w')) = B' rt u w u' := by
  unfold Bact B'
  simp only [pEq_symm_sp, pEq_symm_tm]

variable (rt : G → ℝ)

lemma measurable_A' (hrtm : Measurable rt) : Measurable (A' (n := n) (i := i) rt) := by
  unfold A' us
  fun_prop

lemma measurable_B' (hrtm : Measurable rt) :
    Measurable fun p : (Spa (n := n) i → G) × (Tim (n := n) i → G) × (Spa (n := n) i → G) =>
      B' rt p.1 p.2.1 p.2.2 := by
  unfold B' us wt
  fun_prop

lemma abs_A'_le {C₀ : ℝ} (hC : ∀ g, |rt g| ≤ C₀) (u : Spa (n := n) i → G) :
    |A' rt u| ≤ ∑ _x : Sp (n := n) i, ∑ _μ : {μ // μ ≠ i}, ∑ _ν : {ν // ν ≠ i}, C₀ := by
  unfold A'
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun x _ => ?_)
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun μ _ => ?_)
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun ν _ => ?_)
  have h0 : 0 ≤ C₀ := (abs_nonneg _).trans (hC 1)
  split_ifs
  · simpa using h0
  · rw [abs_div, abs_two]; linarith [hC (us u x μ * us u (sh x μ μ.2) ν *
      (us u (sh x ν ν.2) μ)⁻¹ * (us u x ν)⁻¹)]

lemma abs_B'_le {C₀ : ℝ} (hC : ∀ g, |rt g| ≤ C₀) (u u' : Spa (n := n) i → G)
    (w : Tim (n := n) i → G) :
    |B' rt u w u'| ≤ ∑ _x : Sp (n := n) i, ∑ _ν : {ν // ν ≠ i}, C₀ := by
  unfold B'
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun x _ => ?_)
  exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun ν _ => hC _)

/-- **Transfer factorisation of the Wilson integral in direction `i`.** -/
theorem YM_TONN_wilson_transfer (η : Measure G) [IsProbabilityMeasure η]
    (hrt : ∀ g, rt g⁻¹ = rt g) (hrtm : Measurable rt) {C₀ : ℝ} (hC : ∀ g, |rt g| ≤ C₀) (β : ℝ) :
    ∫ U, exp (β * action rt U) ∂(Measure.pi fun _ : Site n × Fin 4 => η) =
      ∫ u, ∏ t : Fin (n i), (exp (β * A' rt (u t)) *
        ∫ w, exp (β * B' rt (u t) w (u (t + 1))) ∂(Measure.pi fun _ : Tim (n := n) i => η))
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
  let g : (Fin (n i) → Sp (n := n) i × Fin 4 → G) → ℝ := fun y =>
    ∏ t, exp (β * (Aact rt (y t) + Bact rt (y t) (y (t + 1))))
  have h1 : ∀ U, exp (β * action rt U) = g (E U) := fun U => by
    simp only [g, hE, YM_TONN_action_slices i rt U, F_eq rt hrt, mul_sum, Real.exp_sum]
  rw [show (fun U => exp (β * action rt U)) = fun U => g (E U) from funext h1,
    mpE.integral_comp' (f := E) g]
  -- (b) split every slice into spatial and temporal links
  let P := MeasurableEquiv.piCongrRight fun _ : Fin (n i) => pEq n i G
  have mpP : MeasurePreserving P
      (Measure.pi fun _ : Fin (n i) => Measure.pi fun _ : Sp (n := n) i × Fin 4 => η)
      (Measure.pi fun _ : Fin (n i) => (Measure.pi fun _ : Spa (n := n) i => η).prod
        (Measure.pi fun _ : Tim (n := n) i => η)) :=
    measurePreserving_pi _ _ fun _ =>
      measurePreserving_piEquivPiSubtypeProd (fun _ => η) (fun a : Sp (n := n) i × Fin 4 => a.2 ≠ i)
  let h : (Fin (n i) → (Spa (n := n) i → G) × (Tim (n := n) i → G)) → ℝ := fun z =>
    ∏ t, (exp (β * A' rt (z t).1) * exp (β * B' rt (z t).1 (z t).2 (z (t + 1)).1))
  have h2 : ∀ y, g y = h (P y) := fun y => by
    simp only [g, h]
    refine Finset.prod_congr rfl fun t _ => ?_
    have hy : ∀ s, y s = (pEq n i G).symm (P y s) := fun s => by
      simp [P, MeasurableEquiv.piCongrRight]
    rw [hy t, hy (t + 1), Aact_pEq, Bact_pEq, ← Real.exp_add, mul_add]
  rw [show g = fun y => h (P y) from funext h2, mpP.integral_comp' (f := P) h]
  -- (c) integrate the temporal links
  have := YM_TONN_integral_slices (Measure.pi fun _ : Spa (n := n) i => η)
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
  rw [this]
  refine integral_congr_ae (Filter.Eventually.of_forall fun u => ?_)
  exact Finset.prod_congr rfl fun t _ => integral_const_mul _ _

end YM001.YM_TONN_WilsonSlice
