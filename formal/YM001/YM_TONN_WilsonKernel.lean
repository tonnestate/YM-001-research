/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# The Wilson integral as a cyclic feature-kernel integral (D20, concrete)

For the 4D Wilson lattice gauge theory with a class function `rt` of inner-product form
`rt (a b⁻¹) = Σ_j ι(a)_j ι(b)_j`, `|ι| ≤ 1`, Haar probability `η`, and `β ≥ 0`:
`∫ exp(β S(U)) dη^{links} = ∫ Π_t K(u_t, u_{t+1}) dη^{spatial}` with
`K(u,u') = Σ_α ψ_α(u) ψ_α(u')`, `ψ_α` the gauge average of `exp(β A'/2) · feat_α(Ι u)`,
`|ψ_α| ≤ M_α`, `Σ M_α² < ∞`. This is exactly the hypothesis form of
`YM_TONN_isTransferFamily_of_kernel`. No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonGauge
import YM001.YM_TONN_GaugeAverage
import YM001.YM_TONN_ExpFeature

open MeasureTheory Real Finset

namespace YM001.YM_TONN_WilsonKernel

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice YM001.YM_TONN_WilsonGauge
  YM001.YM_TONN_CyclicKernel YM001.YM_TONN_GaugeAverage YM001.YM_TONN_ExpFeature

variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)] {i : Fin 4}
variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

instance : MeasurableSMul₂ (Tim (n := n) i → G) (Cfg n i G) where
  measurable_smul := by
    show Measurable fun p : (Tim (n := n) i → G) × (Spa (n := n) i → G) => gact p.1 p.2
    unfold gact wt
    fun_prop

variable (rt : G → ℝ) {m : ℕ} (ι : G → Fin m → ℝ) (β : ℝ)

/-- Number of real coordinates. -/
abbrev Mc (n : Fin 4 → ℕ) [∀ μ, NeZero (n μ)] (i : Fin 4) (m : ℕ) :=
  Fintype.card (Spa (n := n) i × Fin m)

/-- Half spatial weight. -/
noncomputable def ehalf (u : Spa (n := n) i → G) : ℝ := exp (β * A' rt u / 2)

/-- Ungauged features `χ_α(u) = exp(β A'(u)/2) feat_α(Ι u)`. -/
noncomputable def chi (α : Idx (Mc n i m)) (u : Cfg n i G) : ℝ :=
  ehalf rt β u * feat β α (coord ι u)

/-- Integrated temporal weight. -/
noncomputable def K0 (η : Measure G) (u u' : Spa (n := n) i → G) : ℝ :=
  ∫ w, exp (β * B' rt u w u') ∂(Measure.pi fun _ : Tim (n := n) i => η)

/-- Spatial-action bound. -/
noncomputable def CA (n : Fin 4 → ℕ) [∀ μ, NeZero (n μ)] (i : Fin 4) (C₀ : ℝ) : ℝ :=
  ∑ _x : Sp (n := n) i, ∑ _μ : {μ // μ ≠ i}, ∑ _ν : {ν // ν ≠ i}, C₀

/-- Feature bound. -/
noncomputable def Mb (C₀ : ℝ) (α : Idx (Mc n i m)) : ℝ :=
  exp (|β| * CA n i C₀ / 2) * featB β 1 α

variable {rt ι β}

lemma ehalf_le {C₀ : ℝ} (hC : ∀ g, |rt g| ≤ C₀) (u : Spa (n := n) i → G) :
    ehalf rt β u ≤ exp (|β| * CA n i C₀ / 2) := by
  unfold ehalf
  apply exp_le_exp.2
  have h1 := abs_A'_le rt hC u
  have h2 : β * A' rt u ≤ |β| * CA n i C₀ := by
    calc β * A' rt u ≤ |β * A' rt u| := le_abs_self _
      _ = |β| * |A' rt u| := abs_mul _ _
      _ ≤ |β| * CA n i C₀ := mul_le_mul_of_nonneg_left h1 (abs_nonneg _)
  linarith

lemma abs_chi_le {C₀ : ℝ} (hC : ∀ g, |rt g| ≤ C₀) (hι : ∀ a j, |ι a j| ≤ 1)
    (α : Idx (Mc n i m)) (u : Cfg n i G) : |chi rt ι β α u| ≤ Mb β C₀ α := by
  unfold chi Mb
  rw [abs_mul, abs_of_pos (show 0 < ehalf rt β u from exp_pos _)]
  exact mul_le_mul (ehalf_le hC u) (abs_feat_le zero_le_one α fun k => hι _ _)
    (abs_nonneg _) (exp_pos _).le

lemma summable_Mb_sq (hβ : 0 ≤ β) (C₀ : ℝ) :
    Summable fun α : Idx (Mc n i m) => Mb β C₀ α ^ 2 := by
  have := ((hasSum_featB_sq (m := Mc n i m) (β := β) (R := 1) hβ).summable).mul_left
    (exp (|β| * CA n i C₀ / 2) ^ 2)
  refine this.congr fun α => ?_
  unfold Mb; ring

lemma measurable_chi (hrtm : Measurable rt) (hιm : ∀ j, Measurable fun a => ι a j)
    (α : Idx (Mc n i m)) : Measurable (chi rt ι β α) := by
  unfold chi ehalf feat coord
  have hA := measurable_A' (n := n) (i := i) rt hrtm
  refine ((hA.const_mul β).div_const 2).exp.mul (measurable_const.mul ?_)
  refine Finset.measurable_prod _ fun k _ => ?_
  exact (hιm _).comp (measurable_pi_apply _)

/-- The ungauged feature kernel. -/
lemma kern_chi (hβ : 0 ≤ β) (u v : Cfg n i G) :
    kern (chi rt ι β) u v =
      ehalf rt β u * ehalf rt β v * exp (β * ∑ k, coord ι u k * coord ι v k) := by
  unfold kern chi
  rw [← ((hasSum_feat β hβ (coord ι u) (coord ι v)).mul_left
    (ehalf rt β u * ehalf rt β v)).tsum_eq]
  congr 1; funext α; ring

lemma kern_chi_inv (hβ : 0 ≤ β) (hcl : ∀ g h, rt (h * g * h⁻¹) = rt g)
    (hrep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j) (g : Tim (n := n) i → G) (u v : Cfg n i G) :
    kern (chi rt ι β) (g • u) (g • v) = kern (chi rt ι β) u v := by
  rw [kern_chi hβ, kern_chi hβ, YM_TONN_WilsonGauge.smul_def, YM_TONN_WilsonGauge.smul_def]
  unfold ehalf
  rw [A'_gact rt hcl, A'_gact rt hcl, inner_coord_gact rt ι hcl hrep]

/-- **Concrete D20 kernel identity.** -/
theorem hasSum_wilson_kernel (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant]
    (hβ : 0 ≤ β) (hcl : ∀ g h, rt (h * g * h⁻¹) = rt g)
    (hrep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j) (hrtm : Measurable rt)
    (hιm : ∀ j, Measurable fun a => ι a j) (hι : ∀ a j, |ι a j| ≤ 1) {C₀ : ℝ}
    (hC : ∀ g, |rt g| ≤ C₀) (u u' : Cfg n i G) :
    HasSum (fun α => avg (Measure.pi fun _ : Tim (n := n) i => η) (chi rt ι β) α u *
        avg (Measure.pi fun _ : Tim (n := n) i => η) (chi rt ι β) α u')
      (ehalf rt β u * K0 rt β η u u' * ehalf rt β u') := by
  have h := hasSum_avg (η := Measure.pi fun _ : Tim (n := n) i => η) (χ := chi rt ι β)
    (M := Mb β C₀) (measurable_chi hrtm hιm) (abs_chi_le hC hι) (summable_Mb_sq hβ C₀)
    (kern_chi_inv hβ hcl hrep) u u'
  convert h using 1
  have : ∀ w : Tim (n := n) i → G, kern (chi rt ι β) u (w • u') =
      ehalf rt β u * ehalf rt β u' * exp (β * B' rt u w u') := fun w => by
    rw [kern_chi hβ, YM_TONN_WilsonGauge.smul_def, B'_eq rt ι hrep]
    unfold ehalf
    rw [A'_gact rt hcl]
    congr 3
    exact Finset.sum_congr rfl fun k _ => mul_comm _ _
  simp_rw [this]
  unfold K0
  rw [integral_const_mul]
  ring

/-- Gauge-averaged features. -/
noncomputable def psi (η : Measure G) (rt : G → ℝ) (ι : G → Fin m → ℝ) (β : ℝ) :
    Idx (Mc n i m) → Cfg n i G → ℝ :=
  avg (Measure.pi fun _ : Tim (n := n) i => η) (chi rt ι β)

/-- **Wilson integral = cyclic kernel integral** (fixed lattice). -/
theorem YM_TONN_wilson_cyclic (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant]
    (hβ : 0 ≤ β) (hcl : ∀ g h, rt (h * g * h⁻¹) = rt g)
    (hrep : ∀ a b, rt (a * b⁻¹) = ∑ j, ι a j * ι b j) (hrtm : Measurable rt)
    (hιm : ∀ j, Measurable fun a => ι a j) (hι : ∀ a j, |ι a j| ≤ 1) {C₀ : ℝ}
    (hC : ∀ g, |rt g| ≤ C₀) :
    ∫ U, exp (β * action rt U) ∂(Measure.pi fun _ : Site n × Fin 4 => η) =
      ∫ u, ∏ t : Fin (n i), kern (psi η rt ι β) (u t) (u (t + 1))
        ∂(Measure.pi fun _ : Fin (n i) => Measure.pi fun _ : Spa (n := n) i => η) := by
  have hrt : ∀ g, rt g⁻¹ = rt g := fun g => by
    have h1 := hrep 1 g
    have h2 := hrep g 1
    rw [one_mul] at h1
    rw [inv_one, mul_one] at h2
    rw [h1, h2]
    exact Finset.sum_congr rfl fun j _ => mul_comm _ _
  rw [YM_TONN_wilson_transfer (i := i) rt η hrt hrtm hC β]
  congr 1
  funext u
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

end YM001.YM_TONN_WilsonKernel
