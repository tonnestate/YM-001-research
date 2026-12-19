/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Gauge averaging symmetrises the transfer kernel (D20, gauge projection `P`)

A group `W` (gauge transformations on one time slice) acts on configurations `U`; `η` is a
left-invariant probability measure on `W` (Haar). If `k₀(u,v) = Σ_α χ_α(u) χ_α(v)` is invariant,
`k₀(g•u, g•v) = k₀(u,v)`, then the integrated temporal kernel
`K(u,u') = ∫ k₀(u, w•u') dη(w)` equals `Σ_α ψ_α(u) ψ_α(u')` with the gauge-averaged features
`ψ_α(u) = ∫ χ_α(g•u) dη(g)`, `|ψ_α| ≤ M_α`, measurable. This is D20's `T = P T₀ P`.
No `sorry`, no axioms.
-/
import YM001.YM_TONN_CyclicKernel

open Filter Topology MeasureTheory

namespace YM001.YM_TONN_GaugeAverage

open YM001.YM_TONN_CyclicKernel

variable {A : Type*} [Countable A] {W : Type*} [Group W] [MeasurableSpace W] [MeasurableMul W]
  {η : Measure W} [IsProbabilityMeasure η] [η.IsMulLeftInvariant]
  {U : Type*} [MeasurableSpace U] [MulAction W U] [MeasurableSMul₂ W U]
  {χ : A → U → ℝ} {M : A → ℝ}

/-- Gauge-averaged feature. -/
noncomputable def avg (η : Measure W) (χ : A → U → ℝ) (α : A) (u : U) : ℝ := ∫ g, χ α (g • u) ∂η

lemma measurable_avg (hχ : ∀ α, Measurable (χ α)) (α : A) : Measurable (avg η χ α) := by
  have : StronglyMeasurable (Function.uncurry fun (g : W) (u : U) => χ α (g • u)) :=
    ((hχ α).comp measurable_smul).stronglyMeasurable
  exact (this.integral_prod_left (μ := η)).measurable

lemma abs_avg_le (hM : ∀ α u, |χ α u| ≤ M α) (α : A) (u : U) : |avg η χ α u| ≤ M α := by
  have := norm_integral_le_of_norm_le_const (μ := η) (f := fun g => χ α (g • u)) (C := M α)
    (Eventually.of_forall fun g => by rw [Real.norm_eq_abs]; exact hM α _)
  simpa [avg] using this

/-- `∫ Σ_α a_α f_α = Σ_α a_α ∫ f_α` for bounded measurable features (probability measure). -/
lemma hasSum_integral_feat {Y : Type*} [MeasurableSpace Y] (μ : Measure Y) [IsProbabilityMeasure μ]
    (f : A → Y → ℝ) (c : A → ℝ) (hf : ∀ α, Measurable (f α)) (hb : ∀ α y, |f α y| ≤ M α)
    (hc : ∀ α, |c α| ≤ M α) (hMs : Summable fun α => M α ^ 2) :
    HasSum (fun α => c α * ∫ y, f α y ∂μ) (∫ y, ∑' α, c α * f α y ∂μ) := by
  have hX : Nonempty Y := nonempty_of_isProbabilityMeasure μ
  have hM0 : ∀ α, 0 ≤ M α := fun α => (abs_nonneg _).trans (hb α (Classical.arbitrary Y))
  have hbd : ∀ α y, ‖c α * f α y‖ ≤ M α ^ 2 := fun α y => by
    rw [Real.norm_eq_abs, abs_mul, sq]; exact mul_le_mul (hc α) (hb α y) (abs_nonneg _) (hM0 α)
  have hint : ∀ α, Integrable (fun y => c α * f α y) μ := fun α =>
    Integrable.of_bound ((hf α).const_mul (c α)).aestronglyMeasurable _
      (Eventually.of_forall (hbd α))
  have hs : Summable fun α => ∫ y, ‖c α * f α y‖ ∂μ := by
    refine Summable.of_nonneg_of_le (fun α => integral_nonneg fun _ => norm_nonneg _)
      (fun α => ?_) hMs
    have := norm_integral_le_of_norm_le_const (μ := μ) (f := fun y => ‖c α * f α y‖)
      (Eventually.of_forall fun y => by rw [norm_norm]; exact hbd α y)
    simp only [probReal_univ, mul_one, Real.norm_eq_abs] at this
    exact (le_abs_self _).trans this
  have := hasSum_integral_of_summable_integral_norm hint hs
  exact this.congr_fun fun α => by rw [integral_const_mul]

/-- **Gauge-averaged feature expansion of the temporal kernel.** -/
theorem hasSum_avg (hχ : ∀ α, Measurable (χ α)) (hM : ∀ α u, |χ α u| ≤ M α)
    (hMs : Summable fun α => M α ^ 2)
    (hinv : ∀ (g : W) u v, kern χ (g • u) (g • v) = kern χ u v) (u u' : U) :
    HasSum (fun α => avg η χ α u * avg η χ α u') (∫ w, kern χ u (w • u') ∂η) := by
  -- invariance + left-invariance of `η`
  have hshift : ∀ g : W, ∫ w, kern χ u (w • u') ∂η = ∫ w, kern χ (g • u) (w • u') ∂η := fun g => by
    rw [← integral_mul_left_eq_self (fun w => kern χ (g • u) (w • u')) g]
    refine integral_congr_ae (Eventually.of_forall fun w => ?_)
    simp only [mul_smul, hinv]
  have hconst : ∫ w, kern χ u (w • u') ∂η = ∫ g, ∫ w, kern χ (g • u) (w • u') ∂η ∂η := by
    have h1 : ∫ _g, (∫ w, kern χ u (w • u') ∂η) ∂η = ∫ w, kern χ u (w • u') ∂η := by simp
    rw [← h1]
    exact integral_congr_ae (Eventually.of_forall fun g => hshift g)
  -- inner integral
  have hinner : ∀ g : W, ∫ w, kern χ (g • u) (w • u') ∂η = ∑' α, avg η χ α u' * χ α (g • u) :=
    fun g => by
    have := hasSum_integral_feat η (fun α w => χ α (w • u')) (fun α => χ α (g • u))
      (fun α => (hχ α).comp (measurable_smul_const u')) (fun α w => hM α _) (fun α => hM α _) hMs
    simp only [kern]
    rw [← this.tsum_eq]
    simp only [avg]
    exact tsum_congr fun α => mul_comm _ _
  rw [hconst]
  simp_rw [hinner]
  have := hasSum_integral_feat η (fun α g => χ α (g • u)) (fun α => avg η χ α u')
    (fun α => (hχ α).comp (measurable_smul_const u)) (fun α g => hM α _)
    (fun α => abs_avg_le hM α u') hMs
  exact this.congr_fun fun α => by simp only [avg]; ring

end YM001.YM_TONN_GaugeAverage
