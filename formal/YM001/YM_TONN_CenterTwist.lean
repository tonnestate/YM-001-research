/-
YM-001 — The concrete Wilson centre transformation Ω (obligation S of E1, Wilson level).
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

`Ω = twc z μ₀` multiplies every spatial link `(x, μ₀)` that crosses the periodic boundary
`x_{μ₀} = n_{μ₀} - 1` by a central element `z`. It preserves the spatial action `A'` and the temporal
action `B'` (z central cancels in every plaquette), it preserves the Haar product measure (left
invariance of `η`), hence it preserves the certified Wilson kernel `K = ehalf · K0 · ehalf`
(`hasSum_wilson_kernel`). The twisted cyclic integral `∫ Π K(u_s, nxt Ω u s)` is the 't Hooft twisted
partition function in the `(i, μ₀)` plane; it is positive. Feeding this into `YM_TONN_sector_kernel`
leaves exactly one hypothesis: the volume comparison `Z_c ≤ Z/2` (obligation G).

Reuse: `hasSum_wilson_kernel`, `psi`, `ehalf`, `K0`, `measurable_A'`, `measurable_B'`, `abs_A'_le`,
`abs_B'_le` (WilsonKernel/WilsonSlice); `measurePreserving_pi`, `measurePreserving_mul_left`,
`integral_exp_pos`, `StronglyMeasurable.integral_prod_right` (Mathlib). No sorry, no axioms.
-/
import YM001.YM_TONN_TwistTrace
import YM001.YM_TONN_WilsonZ

open MeasureTheory Real Finset

namespace YM001.YM_TONN_CenterTwist

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice YM001.YM_TONN_WilsonGauge
  YM001.YM_TONN_CyclicKernel YM001.YM_TONN_WilsonKernel

variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)] {i : Fin 4}
variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

/-- Boundary flag: `x_{μ₀}` is the last coordinate, so `x + μ̂₀` wraps around. -/
def bd (μ₀ : Fin 4) (x : Sp (n := n) i) : Prop := (x.1 μ₀).val + 1 = n μ₀

instance (μ₀ : Fin 4) (x : Sp (n := n) i) : Decidable (bd μ₀ x) := by unfold bd; infer_instance

/-- **Centre transformation** `Ω`: boundary-crossing links in direction `μ₀` get multiplied by `z`. -/
def twc (z : G) (μ₀ : Fin 4) (u : Spa (n := n) i → G) : Spa (n := n) i → G :=
  fun a => if a.1.2 = μ₀ ∧ bd μ₀ a.1.1 then z * u a else u a

lemma us_twc (z : G) (μ₀ : Fin 4) (u : Spa (n := n) i → G) (x : Sp (n := n) i)
    (ν : {ν // ν ≠ i}) :
    us (twc z μ₀ u) x ν = if ν.1 = μ₀ ∧ bd μ₀ x then z * us u x ν else us u x ν := rfl

lemma bd_sh (μ₀ : Fin 4) (x : Sp (n := n) i) (ν : Fin 4) (h : ν ≠ i) (hν : ν ≠ μ₀) :
    bd μ₀ (sh x ν h) ↔ bd μ₀ x := by
  have : (sh x ν h).1 μ₀ = x.1 μ₀ := by
    show shift x.1 ν μ₀ = x.1 μ₀
    unfold shift
    exact Function.update_of_ne (Ne.symm hν) _ _
  unfold bd
  rw [this]

section Central

variable {z : G} (hz : ∀ g, z * g = g * z)
include hz

lemma cancel1 (p : Prop) [Decidable p] (a b c d : G) :
    (if p then z * a else a) * b * (if p then z * c else c)⁻¹ * d = a * b * c⁻¹ * d := by
  split_ifs
  · have h : z * (a * b * c⁻¹) = a * b * c⁻¹ * z := hz _
    calc z * a * b * (z * c)⁻¹ * d = z * (a * b * c⁻¹) * z⁻¹ * d := by group
      _ = a * b * c⁻¹ * d := by rw [h]; group
  · rfl

lemma cancel2 (p : Prop) [Decidable p] (a b c d : G) :
    a * (if p then z * b else b) * c⁻¹ * (if p then z * d else d)⁻¹ = a * b * c⁻¹ * d⁻¹ := by
  split_ifs
  · have h : a * z = z * a := (hz a).symm
    calc a * (z * b) * c⁻¹ * (z * d)⁻¹ = (a * z) * (b * c⁻¹ * d⁻¹) * z⁻¹ := by group
      _ = z * (a * b * c⁻¹ * d⁻¹) * z⁻¹ := by rw [h]; group
      _ = a * b * c⁻¹ * d⁻¹ := by rw [hz]; group
  · rfl

/-- Plaquette elements are invariant. -/
lemma plaq_twc (μ₀ : Fin 4) (u : Spa (n := n) i → G) (x : Sp (n := n) i)
    (μ ν : {μ // μ ≠ i}) (hne : μ.1 ≠ ν.1) :
    us (twc z μ₀ u) x μ * us (twc z μ₀ u) (sh x μ μ.2) ν * (us (twc z μ₀ u) (sh x ν ν.2) μ)⁻¹ *
        (us (twc z μ₀ u) x ν)⁻¹ =
      us u x μ * us u (sh x μ μ.2) ν * (us u (sh x ν ν.2) μ)⁻¹ * (us u x ν)⁻¹ := by
  simp only [us_twc]
  by_cases hμ : μ.1 = μ₀
  · have hν : ν.1 ≠ μ₀ := fun h => hne (hμ.trans h.symm)
    have hb := bd_sh μ₀ x ν.1 ν.2 hν
    simp only [hμ, hν, true_and, false_and, if_false, hb]
    exact cancel1 hz _ _ _ _ _
  · by_cases hν : ν.1 = μ₀
    · have hb := bd_sh μ₀ x μ.1 μ.2 hμ
      simp only [hμ, hν, true_and, false_and, if_false, hb]
      exact cancel2 hz _ _ _ _ _
    · simp only [hμ, hν, false_and, if_false]

lemma A'_twc (rt : G → ℝ) (μ₀ : Fin 4) (u : Spa (n := n) i → G) :
    A' rt (twc z μ₀ u) = A' rt u := by
  unfold A'
  refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun μ _ =>
    Finset.sum_congr rfl fun ν _ => ?_
  split_ifs with h
  · rfl
  · rw [plaq_twc hz μ₀ u x μ ν h]

lemma B'_twc (rt : G → ℝ) (μ₀ : Fin 4) (u u' : Spa (n := n) i → G) (w : Tim (n := n) i → G) :
    B' rt (twc z μ₀ u) w (twc z μ₀ u') = B' rt u w u' := by
  unfold B'
  refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun ν _ => ?_
  simp only [us_twc]
  rw [cancel2 hz]

end Central

lemma measurePreserving_twc (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant]
    (z : G) (μ₀ : Fin 4) :
    MeasurePreserving (twc (n := n) (i := i) z μ₀) (Measure.pi fun _ : Spa (n := n) i => η)
      (Measure.pi fun _ : Spa (n := n) i => η) := by
  have h := measurePreserving_pi (fun _ : Spa (n := n) i => η) (fun _ => η)
    (f := fun a (g : G) => if a.1.2 = μ₀ ∧ bd μ₀ a.1.1 then z * g else g) (fun a => by
      by_cases hp : a.1.2 = μ₀ ∧ bd μ₀ a.1.1
      · simp only [hp, and_self, if_true]; exact measurePreserving_mul_left η z
      · simp only [hp, if_false]; exact MeasurePreserving.id η)
  exact h

/-- Positivity of a twisted cyclic integral for a positive bounded measurable kernel. -/
lemma twisted_pos_aux {X : Type*} [MeasurableSpace X] (ν : Measure X) [IsProbabilityMeasure ν]
    (K : X → X → ℝ) (hm : Measurable fun p : X × X => K p.1 p.2) (hp : ∀ x y, 0 < K x y) {C : ℝ}
    (hC : ∀ x y, |K x y| ≤ C) (Ω : X → X) (hΩ : Measurable Ω) (k : ℕ) :
    0 < ∫ x, ∏ s, K (x s) (YM001.YM_TONN_TwistTrace.nxt Ω x s) ∂(Measure.pi fun _ : Fin (k + 1) => ν) := by
  have hFm : Measurable fun x : Fin (k + 1) → X => ∏ s, K (x s) (YM001.YM_TONN_TwistTrace.nxt Ω x s) :=
    Finset.measurable_prod _ fun s _ =>
      hm.comp ((measurable_pi_apply s).prodMk (YM001.YM_TONN_TwistTrace.measurable_nxt Ω hΩ s))
  have hFi : Integrable (fun x : Fin (k + 1) → X => ∏ s, K (x s) (YM001.YM_TONN_TwistTrace.nxt Ω x s))
      (Measure.pi fun _ : Fin (k + 1) => ν) :=
    Integrable.of_bound hFm.aestronglyMeasurable (C ^ (k + 1)) (Filter.Eventually.of_forall fun x => by
      rw [norm_prod]
      have hc : C ^ (k + 1) = ∏ _s : Fin (k + 1), C := by simp
      rw [hc]
      exact Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun s _ => by
        rw [Real.norm_eq_abs]; exact hC _ _)
  have hpos : ∀ x : Fin (k + 1) → X, 0 < ∏ s, K (x s) (YM001.YM_TONN_TwistTrace.nxt Ω x s) :=
    fun x => Finset.prod_pos fun s _ => hp _ _
  rw [integral_pos_iff_support_of_nonneg (fun x => (hpos x).le) hFi]
  have : Function.support (fun x : Fin (k + 1) → X => ∏ s, K (x s) (YM001.YM_TONN_TwistTrace.nxt Ω x s)) =
      Set.univ := Set.eq_univ_of_forall fun x => (hpos x).ne'
  rw [this, measure_univ]
  exact one_pos

section Kernel

open YM001.YM_TONN_WilsonZ YM001.YM_TONN_GaugeAverage YM001.YM_TONN_TwistTrace YM001.YM_TONN_ExpFeature

variable {m : ℕ} {rt : G → ℝ} {ι : G → Fin m → ℝ} {β : ℝ} (η : Measure G) [IsProbabilityMeasure η]
  [η.IsMulLeftInvariant]

lemma kern_eq (hβ : 0 ≤ β) (H : IsRep rt ι) (u u' : Cfg n i G) :
    kern (psi η rt ι β) u u' = ehalf rt β u * K0 rt β η u u' * ehalf rt β u' :=
  (hasSum_wilson_kernel η hβ H.cl H.rep H.meas_rt H.meas_ι H.bdd H.abs_le u u').tsum_eq

/-- **Kernel invariance** `K(Ωu, Ωu') = K(u, u')`. -/
theorem YM_TONN_kern_twc (hβ : 0 ≤ β) (H : IsRep rt ι) {z : G} (hz : ∀ g, z * g = g * z)
    (μ₀ : Fin 4) (u u' : Cfg n i G) :
    kern (psi η rt ι β) (twc z μ₀ u) (twc z μ₀ u') = kern (psi η rt ι β) u u' := by
  rw [kern_eq η hβ H, kern_eq η hβ H]
  unfold ehalf K0
  rw [A'_twc hz, A'_twc hz]
  simp_rw [B'_twc hz]

lemma integrable_expB (H : IsRep rt ι) (u u' : Cfg n i G) :
    Integrable (fun w => exp (β * B' rt u w u')) (Measure.pi fun _ : Tim (n := n) i => η) := by
  have hm : Measurable fun w : Tim (n := n) i → G => exp (β * B' rt u w u') :=
    (((measurable_B' (n := n) (i := i) rt H.meas_rt).comp
      ((measurable_const.prodMk (measurable_id.prodMk measurable_const)))).const_mul β).exp
  refine Integrable.of_bound hm.aestronglyMeasurable
    (exp (|β| * ∑ _x : Sp (n := n) i, ∑ _ν : {ν // ν ≠ i}, (m : ℝ))) (Filter.Eventually.of_forall fun w => ?_)
  rw [Real.norm_eq_abs, abs_of_pos (exp_pos _)]
  refine exp_le_exp.2 ((le_abs_self _).trans ?_)
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (abs_B'_le rt H.abs_le u u' w) (abs_nonneg _)

lemma kern_pos (hβ : 0 ≤ β) (H : IsRep rt ι) (u u' : Cfg n i G) :
    0 < kern (psi η rt ι β) u u' := by
  rw [kern_eq η hβ H]
  have hK : 0 < K0 rt β η u u' := integral_exp_pos (integrable_expB η H u u')
  unfold ehalf
  positivity

lemma measurable_kern (hβ : 0 ≤ β) (H : IsRep rt ι) :
    Measurable fun p : Cfg n i G × Cfg n i G => kern (psi η rt ι β) p.1 p.2 := by
  have he : Measurable fun u : Cfg n i G => ehalf rt β u :=
    (((measurable_A' (n := n) (i := i) rt H.meas_rt).const_mul β).div_const 2).exp
  have hB : Measurable fun q : (Cfg n i G × Cfg n i G) × (Tim (n := n) i → G) =>
      exp (β * B' rt q.1.1 q.2 q.1.2) :=
    (((measurable_B' (n := n) (i := i) rt H.meas_rt).comp
      ((measurable_fst.comp measurable_fst).prodMk
        (measurable_snd.prodMk (measurable_snd.comp measurable_fst)))).const_mul β).exp
  have hK : Measurable fun p : Cfg n i G × Cfg n i G => K0 rt β η p.1 p.2 :=
    (StronglyMeasurable.integral_prod_right (ν := Measure.pi fun _ : Tim (n := n) i => η)
      (f := fun (p : Cfg n i G × Cfg n i G) (w : Tim (n := n) i → G) =>
        exp (β * B' rt p.1 w p.2)) hB.stronglyMeasurable).measurable
  have : (fun p : Cfg n i G × Cfg n i G => kern (psi η rt ι β) p.1 p.2) =
      fun p => ehalf rt β p.1 * K0 rt β η p.1 p.2 * ehalf rt β p.2 :=
    funext fun p => kern_eq η hβ H p.1 p.2
  rw [this]
  exact ((he.comp measurable_fst).mul hK).mul (he.comp measurable_snd)

lemma abs_kern_le (hβ : 0 ≤ β) (H : IsRep rt ι) (u u' : Cfg n i G) :
    |kern (psi η rt ι β) u u'| ≤ ∑' α : Idx (Mc n i m), Mb β (m : ℝ) α ^ 2 := by
  have hM : ∀ α (x : Cfg n i G), |psi η rt ι β α x| ≤ Mb β (m : ℝ) α :=
    fun α x => abs_avg_le (abs_chi_le H.abs_le H.bdd) α x
  have hs := summable_feat hM (summable_Mb_sq hβ _) u u'
  unfold kern
  rw [← Real.norm_eq_abs]
  refine (norm_tsum_le_tsum_norm hs).trans (hs.tsum_le_tsum (fun α => ?_) (summable_Mb_sq hβ _))
  rw [Real.norm_eq_abs, abs_mul, sq]
  exact mul_le_mul (hM α u) (hM α u') (abs_nonneg _) ((abs_nonneg _).trans (hM α u))

/-- **The twisted partition function is positive.** -/
theorem YM_TONN_twisted_pos (hβ : 0 ≤ β) (H : IsRep rt ι) (Ω : Cfg n i G → Cfg n i G)
    (hΩ : Measurable Ω) (k : ℕ) :
    0 < ∫ x, ∏ s, kern (psi η rt ι β) (x s) (nxt Ω x s)
      ∂(Measure.pi fun _ : Fin (k + 1) => Measure.pi fun _ : Spa (n := n) i => η) :=
  twisted_pos_aux _ _ (measurable_kern η hβ H) (kern_pos η hβ H) (abs_kern_le η hβ H) Ω hΩ k

/-- **E1 sector step for the Wilson transfer operator.** For the concrete Wilson kernel, the centre
transformation `Ω = twc z μ₀` (z central) and any eigenbasis of the Wilson transfer operator, the only
remaining hypothesis is the volume comparison `Z_c ≤ Z/2` (obligation G); measure preservation,
kernel invariance and `Z_c > 0` are proved. Conclusion: `μ_top^{k+1} ≤ 3 Σ_{n ≠ top} μ_n^{k+1}`. -/
theorem YM_TONN_sector_wilson (hβ : 0 ≤ β) (H : IsRep rt ι) {z : G} (hz : ∀ g, z * g = g * z)
    (μ₀ : Fin 4) (k : ℕ) {κ : Type*} [DecidableEq κ]
    (b : HilbertBasis κ ℝ (Lp ℝ 2 (Measure.pi fun _ : Spa (n := n) i => η))) (μ : κ → ℝ)
    (hb : ∀ j, YM001.YM_TONN_GramTransfer.Top
      (YM001.YM_TONN_D20Kernel.vec (Measure.pi fun _ : Spa (n := n) i => η)
        (ψ := psi (n := n) (i := i) η rt ι β) (M := Mb β (m : ℝ)) (fun α => measurable_avg (measurable_chi H.meas_rt H.meas_ι) α)
        (fun α u => abs_avg_le (abs_chi_le H.abs_le H.bdd) α u)) (b j) = μ j • b j)
    (hμ : ∀ j, 0 ≤ μ j) (n0 : κ) (hmax : ∀ j, μ j ≤ μ n0)
    (hhalf : (∫ x, ∏ s, kern (psi η rt ι β) (x s) (nxt (twc z μ₀) x s)
        ∂(Measure.pi fun _ : Fin (k + 1) => Measure.pi fun _ : Spa (n := n) i => η)) ≤
      (∫ x, ∏ s, kern (psi η rt ι β) (x s) (x (s + 1))
        ∂(Measure.pi fun _ : Fin (k + 1) => Measure.pi fun _ : Spa (n := n) i => η)) / 2) :
    μ n0 ^ (k + 1) ≤ 3 * ∑' j, if j = n0 then 0 else μ j ^ (k + 1) :=
  YM_TONN_sector_kernel (ψ := psi (n := n) (i := i) η rt ι β) (M := Mb β (m : ℝ)) (fun α => measurable_avg (measurable_chi H.meas_rt H.meas_ι) α)
    (fun α u => abs_avg_le (abs_chi_le H.abs_le H.bdd) α u) (summable_Mb_sq hβ _) (twc z μ₀)
    (measurePreserving_twc η z μ₀) (YM_TONN_kern_twc η hβ H hz μ₀) k b μ hb hμ n0 hmax
    (YM_TONN_twisted_pos η hβ H _ (measurePreserving_twc η z μ₀).measurable k) hhalf

end Kernel

end YM001.YM_TONN_CenterTwist
