/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Transport of the Wilson transfer kernel between time extents

For boxes `n`, `n₀` with the same spatial extents (`n μ = n₀ μ` for `μ ≠ i`), the slices are
identified (`e : Sp n i ≃ Sp n₀ i`, commuting with spatial shifts), and the cyclic kernel
integral of `n` equals the one with the kernel of `n₀`: the transfer kernel does not depend on
the time extent. This lets one fixed kernel serve every `ℓ` in `YM_TONN_isTransferFamily_of_kernel`.
No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonKernel

open MeasureTheory Real Finset

namespace YM001.YM_TONN_WilsonTransport

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice YM001.YM_TONN_WilsonGauge
  YM001.YM_TONN_CyclicKernel YM001.YM_TONN_WilsonKernel

variable {n n₀ : Fin 4 → ℕ} [∀ μ, NeZero (n μ)] [∀ μ, NeZero (n₀ μ)] {i : Fin 4}

lemma cast_add_one {a b : ℕ} (h : a = b) [NeZero a] [NeZero b] (x : Fin a) :
    Fin.cast h (x + 1) = Fin.cast h x + 1 := by
  subst h; rfl

/-- Slice identification. -/
def eSp (h : ∀ μ, μ ≠ i → n μ = n₀ μ) : Sp (n := n) i ≃ Sp (n := n₀) i where
  toFun x := ⟨fun μ => if hμ : μ = i then ⟨0, Nat.pos_of_ne_zero (NeZero.ne _)⟩
      else Fin.cast (h μ hμ) (x.1 μ), by simp⟩
  invFun y := ⟨fun μ => if hμ : μ = i then ⟨0, Nat.pos_of_ne_zero (NeZero.ne _)⟩
      else Fin.cast (h μ hμ).symm (y.1 μ), by simp⟩
  left_inv x := by
    apply Subtype.ext; funext μ
    by_cases hμ : μ = i
    · subst hμ; simp; rw [x.2]
    · simp [hμ]
  right_inv y := by
    apply Subtype.ext; funext μ
    by_cases hμ : μ = i
    · subst hμ; simp; rw [y.2]
    · simp [hμ]

variable (h : ∀ μ, μ ≠ i → n μ = n₀ μ)

lemma eSp_sh (x : Sp (n := n) i) (μ : Fin 4) (hμ : μ ≠ i) :
    eSp h (sh x μ hμ) = sh (eSp h x) μ hμ := by
  apply Subtype.ext; funext k
  simp only [eSp, Equiv.coe_fn_mk, sh, shift, Function.update_apply]
  by_cases hk : k = i
  · subst hk; simp [hμ.symm]
  · by_cases hkμ : k = μ
    · subst hkμ; simp [hk, cast_add_one]
    · simp [hk, hkμ]

/-- Spatial links. -/
def eSpa : Spa (n := n) i ≃ Spa (n := n₀) i where
  toFun a := ⟨(eSp h a.1.1, a.1.2), a.2⟩
  invFun b := ⟨((eSp h).symm b.1.1, b.1.2), b.2⟩
  left_inv a := by simp
  right_inv b := by simp

/-- Temporal links. -/
def eTim : Tim (n := n) i ≃ Tim (n := n₀) i where
  toFun a := ⟨(eSp h a.1.1, a.1.2), a.2⟩
  invFun b := ⟨((eSp h).symm b.1.1, b.1.2), b.2⟩
  left_inv a := by simp
  right_inv b := by simp

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

/-- Configuration transport. -/
def Φ : (Spa (n := n) i → G) ≃ᵐ (Spa (n := n₀) i → G) :=
  MeasurableEquiv.arrowCongr' (eSpa h) (MeasurableEquiv.refl G)

/-- Temporal-link transport. -/
def ΦT : (Tim (n := n) i → G) ≃ᵐ (Tim (n := n₀) i → G) :=
  MeasurableEquiv.arrowCongr' (eTim h) (MeasurableEquiv.refl G)

lemma us_Φ (u : Spa (n := n) i → G) (x : Sp (n := n) i) (μ : {μ // μ ≠ i}) :
    us (Φ h u) (eSp h x) μ = us u x μ := by
  simp [us, Φ, MeasurableEquiv.arrowCongr', Equiv.arrowCongr', Equiv.arrowCongr, eSpa]

lemma wt_ΦT (w : Tim (n := n) i → G) (x : Sp (n := n) i) :
    wt (ΦT h w) (eSp h x) = wt w x := by
  simp [wt, ΦT, MeasurableEquiv.arrowCongr', Equiv.arrowCongr', Equiv.arrowCongr, eTim]

variable (rt : G → ℝ)

lemma A'_Φ (u : Spa (n := n) i → G) : A' rt (Φ h u) = A' rt u := by
  unfold A'
  rw [← Equiv.sum_comp (eSp h)]
  refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun μ _ =>
    Finset.sum_congr rfl fun ν _ => ?_
  rw [← eSp_sh, ← eSp_sh, us_Φ, us_Φ, us_Φ, us_Φ]

lemma B'_Φ (u : Spa (n := n) i → G) (w : Tim (n := n) i → G) (u' : Spa (n := n) i → G) :
    B' rt (Φ h u) (ΦT h w) (Φ h u') = B' rt u w u' := by
  unfold B'
  rw [← Equiv.sum_comp (eSp h)]
  refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun ν _ => ?_
  rw [← eSp_sh, wt_ΦT, wt_ΦT, us_Φ, us_Φ]

lemma K0_Φ (β : ℝ) (η : Measure G) [IsProbabilityMeasure η] (u u' : Spa (n := n) i → G) :
    K0 rt β η (Φ h u) (Φ h u') = K0 rt β η u u' := by
  unfold K0
  have mp : MeasurePreserving (ΦT h (G := G)) (Measure.pi fun _ : Tim (n := n) i => η)
      (Measure.pi fun _ : Tim (n := n₀) i => η) :=
    measurePreserving_arrowCongr' _ _ _ _ fun _ => MeasurePreserving.id η
  rw [← mp.integral_comp' (fun w => exp (β * B' rt (Φ h u) w (Φ h u')))]
  simp_rw [B'_Φ]

variable {m : ℕ} {ι : G → Fin m → ℝ} {β : ℝ} {rt}

/-- **The transfer kernel does not depend on the time extent.** -/
theorem kern_Φ (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant]
    (hβ : 0 ≤ β) (hcl : ∀ g h, rt (h * g * h⁻¹) = rt g)
    (hrep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j) (hrtm : Measurable rt)
    (hιm : ∀ j, Measurable fun a => ι a j) (hι : ∀ a j, |ι a j| ≤ 1) {C₀ : ℝ}
    (hC : ∀ g, |rt g| ≤ C₀) (u v : Spa (n := n) i → G) :
    kern (psi (n := n₀) (i := i) η rt ι β) (Φ h u) (Φ h v) = kern (psi η rt ι β) u v := by
  unfold kern psi
  rw [(hasSum_wilson_kernel (n := n₀) η hβ hcl hrep hrtm hιm hι hC (Φ h u) (Φ h v)).tsum_eq,
    (hasSum_wilson_kernel (n := n) η hβ hcl hrep hrtm hιm hι hC u v).tsum_eq]
  unfold ehalf
  rw [A'_Φ, A'_Φ, K0_Φ]

/-- **Wilson integral as a cyclic integral of the `n₀` kernel.** -/
theorem YM_TONN_wilson_cyclic_transport (h : ∀ μ, μ ≠ i → n μ = n₀ μ) (η : Measure G)
    [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (hβ : 0 ≤ β) (hcl : ∀ g h, rt (h * g * h⁻¹) = rt g)
    (hrep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j) (hrtm : Measurable rt)
    (hιm : ∀ j, Measurable fun a => ι a j) (hι : ∀ a j, |ι a j| ≤ 1) {C₀ : ℝ}
    (hC : ∀ g, |rt g| ≤ C₀) :
    ∫ U, exp (β * action rt U) ∂(Measure.pi fun _ : Site n × Fin 4 => η) =
      ∫ x, ∏ t : Fin (n i), kern (psi (n := n₀) (i := i) η rt ι β) (x t) (x (t + 1))
        ∂(Measure.pi fun _ : Fin (n i) => Measure.pi fun _ : Spa (n := n₀) i => η) := by
  rw [YM_TONN_wilson_cyclic (i := i) η hβ hcl hrep hrtm hιm hι hC]
  have mpΦ : MeasurePreserving (Φ h (G := G)) (Measure.pi fun _ : Spa (n := n) i => η)
      (Measure.pi fun _ : Spa (n := n₀) i => η) :=
    measurePreserving_arrowCongr' _ _ _ _ fun _ => MeasurePreserving.id η
  have mp := measurePreserving_pi (fun _ : Fin (n i) => Measure.pi fun _ : Spa (n := n) i => η)
    (fun _ => Measure.pi fun _ : Spa (n := n₀) i => η) (fun _ => mpΦ)
  let E : (Fin (n i) → Spa (n := n) i → G) ≃ᵐ (Fin (n i) → Spa (n := n₀) i → G) :=
    MeasurableEquiv.piCongrRight fun _ => Φ h
  have mpE : MeasurePreserving E _ _ := mp
  rw [← mpE.integral_comp' (fun x : Fin (n i) → Spa (n := n₀) i → G =>
    ∏ t : Fin (n i), kern (psi (n := n₀) (i := i) η rt ι β) (x t) (x (t + 1)))]
  congr 1; funext u
  exact Finset.prod_congr rfl fun t _ => (kern_Φ h η hβ hcl hrep hrtm hιm hι hC _ _).symm

end YM001.YM_TONN_WilsonTransport
