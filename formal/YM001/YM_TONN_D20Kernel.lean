/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# RECON D20 for a feature kernel: `TransferFamily` from the cyclic transfer factorisation

If, for every positive integer length `ℓ`, the free energy is
`Z(setSide i R ℓ) = ℓ c + log ∫ Π_{t : Fin ℓ} K(x_t, x_{t+1}) dν^ℓ` with a feature kernel
`K(x,y) = Σ_α ψ_α(x) ψ_α(y)` (`|ψ_α| ≤ M_α`, `Σ M_α² < ∞`, `ν` a probability measure), then
`IsTransferFamily Z i R μ c` for some `μ` (all `ℓ`, odd lengths included). The transfer operator is
`T = Σ_α ⟪ψ_α, ·⟫ ψ_α` on `L²(ν)`. No `sorry`, no axioms.
-/
import YM001.YM_TONN_GramChain
import YM001.YM_TONN_TransferTrace

open Filter Topology MeasureTheory Real

namespace YM001.YM_TONN_D20Kernel

open YM001.YM_TONN_GramTransfer YM001.YM_TONN_CyclicKernel YM001.YM_TONN_GramChain

variable {A : Type*} [Countable A] {X : Type*} [MeasurableSpace X] {ν : Measure X}
  [IsProbabilityMeasure ν] {ψ : A → X → ℝ} {M : A → ℝ}

lemma memLp_feat (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α) (α : A) :
    MemLp (ψ α) 2 ν :=
  MemLp.of_bound (hψ α).aestronglyMeasurable (M α) (Eventually.of_forall fun x => by
    rw [Real.norm_eq_abs]; exact hM α x)

/-- The feature vectors in `L²(ν)`. -/
noncomputable def vec (ν : Measure X) [IsProbabilityMeasure ν] (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α) (α : A) :
    Lp ℝ 2 ν := (memLp_feat (ν := ν) hψ hM α).toLp (ψ α)

lemma inner_vec (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α) (α β : A) :
    @inner ℝ _ _ (vec ν hψ hM α) (vec ν hψ hM β) = gram ν ψ α β := by
  rw [L2.inner_def, gram]
  refine integral_congr_ae ?_
  filter_upwards [(memLp_feat (ν := ν) hψ hM α).coeFn_toLp, (memLp_feat (ν := ν) hψ hM β).coeFn_toLp] with x h1 h2
  simp only [vec] at *
  rw [h1, h2, real_inner_eq_re_inner, RCLike.inner_apply]
  simp [mul_comm]

lemma abs_gram_le (hM : ∀ α x, |ψ α x| ≤ M α) (α β : A) : |gram ν ψ α β| ≤ M α * M β := by
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have := norm_integral_le_of_norm_le_const (μ := ν) (f := fun x => ψ α x * ψ β x)
    (C := M α * M β) (Eventually.of_forall fun x => by
      rw [Real.norm_eq_abs, abs_mul]
      exact mul_le_mul (hM α x) (hM β x) (abs_nonneg _)
        ((abs_nonneg _).trans (hM α (Classical.arbitrary X))))
  simpa [gram] using this

/-- **RECON D20, kernel form.** -/
theorem YM_TONN_isTransferFamily_of_kernel (Z : YM001.YM_TONN_WeightedGrover.Rect → ℝ) (i : Fin 4)
    (R : YM001.YM_TONN_WeightedGrover.Rect) (c : ℝ)
    (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α) (hMs : Summable fun α => M α ^ 2)
    (hpos : 0 < ∑' α, gram ν ψ α α)
    (hZ : ∀ (ℓ : ℕ) [NeZero ℓ], Z (YM001.YM_TONN_Continuum.setSide i R ℓ) =
      ℓ * c + log (∫ x, ∏ t : Fin ℓ, kern ψ (x t) (x (t + 1)) ∂(Measure.pi fun _ => ν))) :
    ∃ μ, YM001.YM_TONN_Continuum.IsTransferFamily Z i R μ c := by
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have hM0 : ∀ α, 0 ≤ M α := fun α => (abs_nonneg _).trans (hM α (Classical.arbitrary X))
  set v := vec ν hψ hM
  have hG : ∀ α β, |@inner ℝ _ _ (v α) (v β)| ≤ M α * M β := fun α β => by
    rw [inner_vec]; exact abs_gram_le hM α β
  have hv : Summable fun α => ‖v α‖ ^ 2 := by
    refine Summable.of_nonneg_of_le (fun _ => sq_nonneg _) (fun α => ?_) hMs
    rw [← real_inner_self_eq_norm_sq]
    have := hG α α
    nlinarith [le_abs_self (@inner ℝ _ _ (v α) (v α))]
  obtain ⟨w, e, -⟩ := exists_hilbertBasis ℝ (Lp ℝ 2 ν)
  have htrace : ∀ k : ℕ, HasSum (fun j => @inner ℝ _ _ (e j) ((Top v ^ (k + 1)) (e j)))
      (∫ x, ∏ t : Fin (k + 1), kern ψ (x t) (x (t + 1)) ∂(Measure.pi fun _ => ν)) := fun k => by
    have h1 := hasSum_trace_pow e hv k
    have h2 := hasSum_cyclic_gram hv hM0 hG hMs k
    have h3 := hasSum_cyclic ν hψ hM hMs (k + 1)
    have h4 : (∫ x, ∏ t : Fin (k + 1), kern ψ (x t) (x (t + 1)) ∂(Measure.pi fun _ => ν)) =
        ∑' α, @inner ℝ _ _ (v α) ((Top v ^ k) (v α)) := by
      rw [← h3.tsum_eq, ← h2.tsum_eq]
      exact tsum_congr fun a => Finset.prod_congr rfl fun t _ => (inner_vec hψ hM _ _).symm
    rw [h4]; exact h1
  refine YM001.YM_TONN_TransferTrace.YM_TONN_isTransferFamily_of_D20 Z i R c (Top v) e
    (isCompactOperator_Top hv) (Top_isSymmetric hv) (fun x => by simpa using Top_nonneg hv x)
    ?_ ?_ ?_
  · simpa using (htrace 0).summable
  · have := (htrace 0).tsum_eq
    have h1 := hasSum_trace e hv
    simp only [RCLike.re_to_real]
    rw [h1.tsum_eq]
    have : (∑' α, ‖v α‖ ^ 2) = ∑' α, gram ν ψ α α := tsum_congr fun α => by
      rw [← real_inner_self_eq_norm_sq, inner_vec]
    rw [this]; exact hpos
  · intro ℓ hℓ
    obtain ⟨k, rfl⟩ : ∃ k, ℓ = k + 1 := ⟨ℓ - 1, by omega⟩
    rw [hZ (k + 1)]
    simp only [RCLike.re_to_real]
    rw [(htrace k).tsum_eq]

end YM001.YM_TONN_D20Kernel
