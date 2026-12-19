/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Correlator kernel integrals in the transfer eigenbasis

For a bounded measurable observable `O` on the slice space and the transfer operator `T = Top v`
with eigenbasis `T b_n = μ_n b_n` (`b` any Hilbert basis of eigenvectors of `L²(ν)`):

* `two_point`: for `τ ≤ k`,
  `∫ Π_t G2_t(x_t) Π_t K(x_t, x_{t+1}) = Σ_n μ_n^{k+1-τ} Σ_m μ_m^τ ⟪b_m, O b_n⟫²`,
  where `G2_t = O` at `t = 0` and `t = τ` (squared if `τ = 0`), `1` otherwise;
* `one_point`: `∫ G1 Π K = Σ_n μ_n^{k+1} ⟪b_n, O b_n⟫`, `G1_t = O` at `t = 0`, `1` otherwise.

Composition of `YM_TONN_InsertKernel.hasSum_inserted_trace` (kernel ↔ inserted trace),
`YM_TONN_InsertTrace.opChain_two/opChain_last` and `YM_TONN_InsertSpec.trace_two/trace_last/
trace_one` (inserted trace ↔ spectrum). No `sorry`, no axioms.
-/
import YM001.YM_TONN_InsertKernel
import YM001.YM_TONN_InsertSpec

open Filter Topology MeasureTheory

namespace YM001.YM_TONN_InsertCorr

open YM001.YM_TONN_GramTransfer YM001.YM_TONN_CyclicKernel YM001.YM_TONN_GramChain
  YM001.YM_TONN_D20Kernel YM001.YM_TONN_InsertTrace YM001.YM_TONN_InsertKernel
  YM001.YM_TONN_InsertSpec

local notation "⟪" x ", " y "⟫" => @inner ℝ _ _ x y

lemma val_succ (k s : ℕ) (hs : s ≤ k) :
    ((Fin.ofNat (k + 1) s + 1 : Fin (k + 1)) : ℕ) = if s = k then 0 else s + 1 := by
  have e : Fin.ofNat (k + 1) s = ⟨s, by omega⟩ := Fin.ext (by simp [Nat.mod_eq_of_lt (by omega : s < k + 1)])
  rw [e, Fin.val_add_one]
  simp [Fin.ext_iff]

variable {X : Type*} [MeasurableSpace X]

/-- Two-point insertion weights: `O` at times `0` and `τ mod a`. -/
def G2 (a τ : ℕ) (O : X → ℝ) (t : Fin a) : X → ℝ := fun x =>
  (if (t : ℕ) = 0 then O x else 1) * (if (t : ℕ) = τ % a then O x else 1)

/-- One-point insertion weights: `O` at time `0`. -/
def G1 (a : ℕ) (O : X → ℝ) (t : Fin a) : X → ℝ := fun x => if (t : ℕ) = 0 then O x else 1

/-- The two-point weights are the product of the two observables. -/
lemma prod_G2 (a τ : ℕ) (hτ : τ < a) (O : X → ℝ) (y : Fin a → X) :
    ∏ t, G2 a τ O t (y t) = O (y ⟨0, by omega⟩) * O (y ⟨τ, hτ⟩) := by
  simp only [G2, Finset.prod_mul_distrib, Nat.mod_eq_of_lt hτ]
  congr 1
  · rw [Finset.prod_eq_single ⟨0, by omega⟩ (fun t _ ht => if_neg (fun h => ht (Fin.ext h)))
      (by simp)]
    simp
  · rw [Finset.prod_eq_single ⟨τ, hτ⟩ (fun t _ ht => if_neg (fun h => ht (Fin.ext h)))
      (by simp)]
    simp

lemma prod_G1 (a : ℕ) (ha : 0 < a) (O : X → ℝ) (y : Fin a → X) :
    ∏ t, G1 a O t (y t) = O (y ⟨0, ha⟩) := by
  simp only [G1]
  rw [Finset.prod_eq_single ⟨0, ha⟩ (fun t _ ht => if_neg (fun h => ht (Fin.ext h))) (by simp)]
  simp

variable {ν : Measure X} [IsProbabilityMeasure ν] (O : X → ℝ)

lemma insS_G2_pos (k τ : ℕ) (h1 : 1 ≤ τ) (h2 : τ ≤ k) (s : ℕ) :
    insS ν (k + 1) (G2 (k + 1) τ O) s =
      if s = τ - 1 ∨ s = τ - 1 + 1 + (k - τ) then mulOp ν O else 1 := by
  unfold insS
  by_cases hs : s < k + 1
  · rw [if_pos hs]
    have hv := val_succ k s (by omega)
    have hτm : τ % (k + 1) = τ := Nat.mod_eq_of_lt (by omega)
    have c1 : ((if s = k then 0 else s + 1) = 0) ↔ s = k := by
      rcases eq_or_ne s k with h | h <;> simp [h]
    have c2 : ((if s = k then 0 else s + 1) = τ) ↔ s = τ - 1 := by
      rcases eq_or_ne s k with h | h <;> simp [h] <;> omega
    have c3 : (s = τ - 1 ∨ s = τ - 1 + 1 + (k - τ)) ↔ (s = k ∨ s = τ - 1) := by omega
    unfold G2
    simp only [hv, hτm, c1, c2, c3]
    by_cases A : s = k
    · have B : ¬ s = τ - 1 := by omega
      simp only [if_pos A, if_neg B, mul_one]
      rw [if_pos (Or.inl A)]
    · by_cases B : s = τ - 1
      · simp only [if_neg A, if_pos B, one_mul]
        rw [if_pos (Or.inr B)]
      · simp only [if_neg A, if_neg B, mul_one]
        rw [if_neg (by tauto)]
        exact mulOp_one
  · rw [if_neg hs, if_neg (by omega)]

lemma insS_G2_zero (k : ℕ) (s : ℕ) :
    insS ν (k + 1) (G2 (k + 1) 0 O) s = if s = k then mulOp ν (fun x => O x * O x) else 1 := by
  unfold insS
  by_cases hs : s < k + 1
  · rw [if_pos hs]
    have hv := val_succ k s (by omega)
    have c1 : ((if s = k then 0 else s + 1) = 0) ↔ s = k := by
      rcases eq_or_ne s k with h | h <;> simp [h]
    unfold G2
    simp only [hv, Nat.zero_mod, c1]
    by_cases A : s = k
    · simp only [if_pos A]
    · simp only [if_neg A, mul_one]
      exact mulOp_one
  · rw [if_neg hs, if_neg (by omega)]

lemma insS_G1 (k : ℕ) (s : ℕ) :
    insS ν (k + 1) (G1 (k + 1) O) s = if s = k then mulOp ν O else 1 := by
  unfold insS
  by_cases hs : s < k + 1
  · rw [if_pos hs]
    have hv := val_succ k s (by omega)
    have c1 : ((if s = k then 0 else s + 1) = 0) ↔ s = k := by
      rcases eq_or_ne s k with h | h <;> simp [h]
    unfold G1
    simp only [hv, c1]
    by_cases A : s = k
    · simp only [if_pos A]
    · simp only [if_neg A]
      exact mulOp_one
  · rw [if_neg hs, if_neg (by omega)]

variable {A : Type*} [Countable A] {ψ : A → X → ℝ} {M : A → ℝ}
  (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α) (hMs : Summable fun α => M α ^ 2)
  (hOm : Measurable O) {Mo : ℝ} (hOb : ∀ x, |O x| ≤ Mo)
  {ι : Type*} (b : HilbertBasis ι ℝ (Lp ℝ 2 ν)) (μ : ι → ℝ)
  (hK : ∀ n, Top (vec ν hψ hM) (b n) = μ n • b n) (hμ : ∀ n, 0 ≤ μ n) (hs : Summable μ)
  {B : ℝ} (hB : ∀ n, μ n ≤ B)

include hMs hOm hOb hK

/-- **One-point function in the eigenbasis.** -/
theorem one_point (k : ℕ) :
    ∫ x, (∏ t, G1 (k + 1) O t (x t)) * ∏ t, kern ψ (x t) (x (t + 1))
        ∂(Measure.pi fun _ : Fin (k + 1) => ν) =
      ∑' n, μ n ^ (k + 1) * ⟪b n, mulOp ν O (b n)⟫ := by
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have hM0 : ∀ α, 0 ≤ M α := fun α => (abs_nonneg _).trans (hM α (Classical.arbitrary X))
  have hv : Summable fun α => ‖vec ν hψ hM α‖ ^ 2 := by
    refine Summable.of_nonneg_of_le (fun _ => sq_nonneg _) (fun α => ?_) hMs
    rw [← real_inner_self_eq_norm_sq, inner_vec]
    have := abs_gram_le (ν := ν) hM α α
    nlinarith [le_abs_self (gram ν ψ α α)]
  have hMo : ∀ x, |O x| ≤ max Mo 1 := fun x => (hOb x).trans (le_max_left _ _)
  have hg : ∀ t, Measurable (G1 (k + 1) O t) := fun t => by
    unfold G1; split_ifs; exacts [hOm, measurable_const]
  have hgC : ∀ t x, |G1 (k + 1) O t x| ≤ max Mo 1 := fun t x => by
    unfold G1; split_ifs; exacts [hMo x, by simp]
  have H := hasSum_inserted_trace ν hψ hM hMs k (G1 (k + 1) O) hg hgC b
  rw [← H.tsum_eq, opChain_last (mulOp ν O) k _ (insS_G1 O k)]
  exact trace_one hv b μ hK (mulOp ν O) k

include hμ hs hB in
/-- **Two-point function in the eigenbasis** (`τ ≤ k`). -/
theorem two_point (k τ : ℕ) (hτ : τ ≤ k) :
    ∫ x, (∏ t, G2 (k + 1) τ O t (x t)) * ∏ t, kern ψ (x t) (x (t + 1))
        ∂(Measure.pi fun _ : Fin (k + 1) => ν) =
      ∑' n, μ n ^ (k + 1 - τ) * ins b μ (mulOp ν O) τ n := by
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have hM0 : ∀ α, 0 ≤ M α := fun α => (abs_nonneg _).trans (hM α (Classical.arbitrary X))
  have hv : Summable fun α => ‖vec ν hψ hM α‖ ^ 2 := by
    refine Summable.of_nonneg_of_le (fun _ => sq_nonneg _) (fun α => ?_) hMs
    rw [← real_inner_self_eq_norm_sq, inner_vec]
    have := abs_gram_le (ν := ν) hM α α
    nlinarith [le_abs_self (gram ν ψ α α)]
  have hMo : ∀ x, |O x| ≤ max Mo 1 := fun x => (hOb x).trans (le_max_left _ _)
  have hM1 : (0 : ℝ) ≤ max Mo 1 := le_trans zero_le_one (le_max_right _ _)
  have hg : ∀ t, Measurable (G2 (k + 1) τ O t) := fun t => by
    unfold G2; split_ifs <;> first | exact hOm.mul hOm | exact hOm.mul measurable_const |
      exact measurable_const.mul hOm | exact measurable_const
  have hgC : ∀ t x, |G2 (k + 1) τ O t x| ≤ max Mo 1 * max Mo 1 := fun t x => by
    unfold G2
    rw [abs_mul]
    have h1 : |(if (t : ℕ) = 0 then O x else 1)| ≤ max Mo 1 := by
      split_ifs; exacts [hMo x, by simp]
    have h2 : |(if (t : ℕ) = τ % (k + 1) then O x else 1)| ≤ max Mo 1 := by
      split_ifs; exacts [hMo x, by simp]
    exact mul_le_mul h1 h2 (abs_nonneg _) hM1
  have hOL : MemLp O ⊤ ν := memLp_top_of_bdd hOm hOb
  have hO : ∀ x y, ⟪mulOp ν O x, y⟫ = ⟪x, mulOp ν O y⟫ := mulOp_symm hOL
  have hObd : ∀ x, ‖mulOp ν O x‖ ≤ Mo * ‖x‖ := norm_mulOp_le hOm hOb
  have H := hasSum_inserted_trace ν hψ hM hMs k (G2 (k + 1) τ O) hg hgC b
  rw [← H.tsum_eq]
  rcases Nat.eq_zero_or_pos τ with rfl | hτ1
  · have hOO : mulOp ν (fun x => O x * O x) = mulOp ν O * mulOp ν O :=
      mulOp_mul hOL hOL (memLp_top_of_bdd (hOm.mul hOm) (C := Mo * Mo) fun x => by
        rw [abs_mul]; exact mul_le_mul (hOb x) (hOb x) (abs_nonneg _)
          ((abs_nonneg _).trans (hOb x)))
    rw [Nat.sub_zero, opChain_last (mulOp ν O * mulOp ν O) k _ (fun s => by rw [insS_G2_zero O k s, hOO]),
      trace_last hv b μ hK (mulOp ν O) hO k]
  · have e := opChain_two (v := vec ν hψ hM) (mulOp ν O) (τ - 1) (k - τ) _
      (insS_G2_pos O k τ hτ1 hτ)
    rw [show k - τ + 1 + (τ - 1) = k by omega] at e
    rw [e, trace_two hv b μ hK hμ hs hB (mulOp ν O) hO hObd (τ - 1) (k - τ),
      show k - τ + 1 = k + 1 - τ by omega, show τ - 1 + 1 = τ by omega]

end YM001.YM_TONN_InsertCorr
