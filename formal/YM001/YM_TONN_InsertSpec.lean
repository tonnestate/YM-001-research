/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Spectral form of the observable-inserted traces

For the transfer operator `T = Top v` with eigenbasis `T b_n = μ_n b_n` and a bounded symmetric
operator `O`:

* `trace_two`:  `Σ_n ⟪b_n, T^p O T^{r+1} O T b_n⟫ = Σ_n μ_n^{r+1} Σ_m μ_m^{p+1} ⟪b_m, O b_n⟫²`
  (i.e. `Tr(T^{L-τ} O T^τ O) = Σ_{n,m} μ_n^{L-τ} μ_m^τ |⟪b_m, O b_n⟫|²`, sums interchanged
  by absolute summability);
* `trace_last`: the coincident insertion `τ = 0`;
* `trace_one`:  `Σ_n ⟪b_n, T^k O T b_n⟫ = Σ_n μ_n^{k+1} ⟪b_n, O b_n⟫` (one-point function and,
  for `O = 1`, the partition function).

No `sorry`, no axioms.
-/
import YM001.YM_TONN_InsertTrace

open Filter Topology

namespace YM001.YM_TONN_InsertSpec

open YM001.YM_TONN_GramTransfer YM001.YM_TONN_InsertTrace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  {A : Type*} {v : A → E}

local notation "⟪" x ", " y "⟫" => @inner ℝ _ _ x y

/-- Parseval: `Σ_m ⟪b_m, x⟫² = ‖x‖²`. -/
lemma hasSum_sq {ι : Type*} (b : HilbertBasis ι ℝ E) (x : E) :
    HasSum (fun m => ⟪b m, x⟫ ^ 2) (‖x‖ ^ 2) := by
  have h := b.hasSum_inner_mul_inner x x
  convert h using 1
  · funext m; rw [real_inner_comm x (b m), sq]
  · rw [real_inner_self_eq_norm_sq]

/-- The inner spectral sum `Σ_m μ_m^τ ⟪b_m, O b_n⟫²`. -/
noncomputable def ins {ι : Type*} (b : HilbertBasis ι ℝ E) (μ : ι → ℝ) (O : E →L[ℝ] E) (τ : ℕ)
    (n : ι) : ℝ :=
  ∑' m, μ m ^ τ * ⟪b m, O (b n)⟫ ^ 2

section Bound

variable {ι : Type*} (b : HilbertBasis ι ℝ E) (μ : ι → ℝ) (hμ : ∀ n, 0 ≤ μ n) {B : ℝ}
  (hB : ∀ n, μ n ≤ B)
include hμ hB

lemma ins_hasSum (O : E →L[ℝ] E) (τ : ℕ) (n : ι) :
    HasSum (fun m => μ m ^ τ * ⟪b m, O (b n)⟫ ^ 2) (ins b μ O τ n) :=
  (Summable.of_nonneg_of_le (fun m => mul_nonneg (pow_nonneg (hμ m) _) (sq_nonneg _))
    (fun m => mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (hμ m) (hB m) τ) (sq_nonneg _))
    ((hasSum_sq b (O (b n))).summable.mul_left (B ^ τ))).hasSum

lemma ins_le (O : E →L[ℝ] E) (τ : ℕ) (n : ι) : ins b μ O τ n ≤ B ^ τ * ‖O (b n)‖ ^ 2 :=
  hasSum_le (fun m => mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (hμ m) (hB m) τ) (sq_nonneg _))
    (ins_hasSum b μ hμ hB O τ n) ((hasSum_sq b (O (b n))).mul_left _)

end Bound

variable (hv : Summable fun α => ‖v α‖ ^ 2) {ι : Type*} (b : HilbertBasis ι ℝ E) (μ : ι → ℝ)
  (hK : ∀ n, Top v (b n) = μ n • b n)
include hv hK

/-- One insertion: `⟪b_n, T^k O T b_n⟫ = μ_n^{k+1} ⟪b_n, O b_n⟫`. -/
lemma diag_one (O : E →L[ℝ] E) (k : ℕ) (n : ι) :
    ⟪b n, ((Top v ^ k * O) * Top v) (b n)⟫ = μ n ^ (k + 1) * ⟪b n, O (b n)⟫ := by
  simp only [ContinuousLinearMap.mul_apply, hK, map_smul, inner_smul_right]
  rw [← pow_symm hv k (b n), pow_eigen b μ hK, real_inner_smul_left]; ring

lemma trace_one (O : E →L[ℝ] E) (k : ℕ) :
    ∑' n, ⟪b n, ((Top v ^ k * O) * Top v) (b n)⟫ = ∑' n, μ n ^ (k + 1) * ⟪b n, O (b n)⟫ :=
  tsum_congr fun n => diag_one hv b μ hK O k n

lemma trace_last (O : E →L[ℝ] E) (hO : ∀ x y, ⟪O x, y⟫ = ⟪x, O y⟫) (k : ℕ) :
    ∑' n, ⟪b n, ((Top v ^ k * (O * O)) * Top v) (b n)⟫ = ∑' n, μ n ^ (k + 1) * ins b μ O 0 n :=
  tsum_congr fun n => by
    rw [← (diag_last hv b μ hK O hO k n).tsum_eq, tsum_mul_left]; rfl

/-- **Two separated insertions**, sums interchanged. -/
lemma trace_two (hμ : ∀ n, 0 ≤ μ n) (hs : Summable μ) {B : ℝ} (hB : ∀ n, μ n ≤ B)
    (O : E →L[ℝ] E) (hO : ∀ x y, ⟪O x, y⟫ = ⟪x, O y⟫) {Mo : ℝ} (hOb : ∀ x, ‖O x‖ ≤ Mo * ‖x‖)
    (p r : ℕ) :
    ∑' n, ⟪b n, ((Top v ^ p * (O * Top v * (Top v ^ r * O))) * Top v) (b n)⟫ =
      ∑' n, μ n ^ (r + 1) * ins b μ O (p + 1) n := by
  let f : ι → ι → ℝ := fun n m => μ n ^ (p + 1) * (μ m ^ (r + 1) * ⟪b m, O (b n)⟫ ^ 2)
  have hrow : ∀ n, HasSum (f n)
      ⟪b n, ((Top v ^ p * (O * Top v * (Top v ^ r * O))) * Top v) (b n)⟫ :=
    fun n => diag_two hv b μ hK O hO p r n
  have hf0 : ∀ n m, 0 ≤ f n m := fun n m =>
    mul_nonneg (pow_nonneg (hμ n) _) (mul_nonneg (pow_nonneg (hμ m) _) (sq_nonneg _))
  have hpow := YM001.YM_TONN_TransferTrace.YM_TONN_summable_pow μ hμ B hB hs (p + 1) (by omega)
  have hrowsum : Summable fun n => ∑' m, f n m := by
    refine Summable.of_nonneg_of_le (fun n => tsum_nonneg fun m => hf0 n m) (fun n => ?_)
      (hpow.mul_right (B ^ (r + 1) * Mo ^ 2))
    have e : ∑' m, f n m = μ n ^ (p + 1) * ins b μ O (r + 1) n := tsum_mul_left
    rw [e]
    refine mul_le_mul_of_nonneg_left ((ins_le b μ hμ hB O (r + 1) n).trans ?_) (pow_nonneg (hμ n) _)
    have hB0 : 0 ≤ B := (hμ n).trans (hB n)
    have hOn : ‖O (b n)‖ ≤ Mo := by simpa [b.orthonormal.1 n] using hOb (b n)
    gcongr
  have hsum : Summable (Function.uncurry f) :=
    (summable_prod_of_nonneg (fun x => hf0 _ _)).2 ⟨fun n => (hrow n).summable, hrowsum⟩
  have hcol : ∀ m, Summable fun n => f n m := fun m => hsum.prod_symm.prod_factor m
  calc ∑' n, ⟪b n, ((Top v ^ p * (O * Top v * (Top v ^ r * O))) * Top v) (b n)⟫
      = ∑' n, ∑' m, f n m := tsum_congr fun n => (hrow n).tsum_eq.symm
    _ = ∑' m, ∑' n, f n m := (hsum.tsum_comm' (fun n => (hrow n).summable) hcol).symm
    _ = ∑' m, μ m ^ (r + 1) * ins b μ O (p + 1) m := tsum_congr fun m => by
        unfold ins
        rw [← tsum_mul_left]
        refine tsum_congr fun n => ?_
        simp only [f]
        rw [show ⟪b m, O (b n)⟫ = ⟪b n, O (b m)⟫ by rw [← hO, real_inner_comm (b n) (O (b m))]]
        ring

end YM001.YM_TONN_InsertSpec
