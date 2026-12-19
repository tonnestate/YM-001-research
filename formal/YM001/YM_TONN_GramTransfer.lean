/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# D20, operator layer: the transfer operator as a sum of rank-one projections

RECON D20 writes the (gauge-projected) Wilson transfer kernel as a positive kernel. Here the kernel
is given by a feature expansion `K(x,y) = Σ_α ψ_α(x) ψ_α(y)` (for the Wilson weight this is the
exponential series of the real inner product of the link matrices, see `YM_TONN_WilsonFeature`),
so the transfer operator is `T = Σ_α ⟪v_α, ·⟫ v_α` on a real Hilbert space, with
`Σ_α ‖v_α‖² < ∞`. This route needs neither Mercer's theorem nor Peter–Weyl.

Proved here (no `sorry`, no axioms):
* `T` is compact, symmetric and positive;
* for every Hilbert basis `e` and `ℓ ≥ 1`:
  `Σ_j ⟪e_j, T^ℓ e_j⟫ = Σ_α ⟪v_α, T^(ℓ-1) v_α⟫` (`YM_TONN_trace_pow_eq_sum`), and the diagonal of
  `T` is summable with sum `Σ_α ‖v_α‖²`;
* the Gram recursion `⟪v_α, T^(k+1) v_β⟫ = Σ_γ ⟪v_α, T^k v_γ⟫ ⟪v_γ, v_β⟫`.
-/
import Mathlib

open Filter Topology

namespace YM001.YM_TONN_GramTransfer

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  {A : Type*} (v : A → E)

local notation "⟪" x ", " y "⟫" => @inner ℝ _ _ x y

/-- Rank-one operator `x ↦ ⟪w, x⟫ w`. -/
noncomputable def r1 (w : E) : E →L[ℝ] E := (innerSL ℝ w).smulRight w

lemma r1_apply (w x : E) : r1 w x = ⟪w, x⟫ • w := rfl

lemma norm_r1 (w : E) : ‖r1 w‖ = ‖w‖ ^ 2 := by
  rw [r1, ContinuousLinearMap.norm_smulRight_apply, innerSL_apply_norm, sq]

lemma isCompactOperator_r1 (w : E) : IsCompactOperator (r1 w) := by
  have : (r1 w : E → E) = (ContinuousLinearMap.toSpanSingleton ℝ w) ∘ (innerSL ℝ w) := by
    funext x; simp [r1, ContinuousLinearMap.toSpanSingleton_apply]
  rw [this]
  exact (isCompactOperator_of_locallyCompactSpace_rng
    (ContinuousLinearMap.toSpanSingleton ℝ w)).comp_clm (innerSL ℝ w)

variable {v}

lemma summable_r1 (hv : Summable fun α => ‖v α‖ ^ 2) : Summable fun α => r1 (v α) :=
  Summable.of_norm (by simpa [norm_r1] using hv)

/-- The transfer operator `T = Σ_α ⟪v_α, ·⟫ v_α`. -/
noncomputable def Top (v : A → E) : E →L[ℝ] E := ∑' α, r1 (v α)

lemma hasSum_Top_apply (hv : Summable fun α => ‖v α‖ ^ 2) (x : E) :
    HasSum (fun α => ⟪v α, x⟫ • v α) (Top v x) :=
  ((summable_r1 hv).hasSum.mapL (ContinuousLinearMap.apply ℝ E x))

lemma hasSum_inner_Top (hv : Summable fun α => ‖v α‖ ^ 2) (x y : E) :
    HasSum (fun α => ⟪v α, x⟫ * ⟪y, v α⟫) ⟪y, Top v x⟫ := by
  have := (hasSum_Top_apply hv x).mapL (innerSL ℝ y)
  simpa [inner_smul_right, mul_comm] using this

lemma isCompactOperator_Top (hv : Summable fun α => ‖v α‖ ^ 2) : IsCompactOperator (Top v) := by
  refine isCompactOperator_of_tendsto (summable_r1 hv).hasSum (Eventually.of_forall fun s => ?_)
  change (∑ α ∈ s, r1 (v α)) ∈ compactOperator (RingHom.id ℝ) E E
  exact Submodule.sum_mem _ fun α _ => isCompactOperator_r1 (v α)

lemma inner_Top_self (hv : Summable fun α => ‖v α‖ ^ 2) (x : E) :
    ⟪x, Top v x⟫ = ∑' α, ⟪v α, x⟫ ^ 2 := by
  rw [← (hasSum_inner_Top hv x x).tsum_eq]
  congr 1; funext α; rw [real_inner_comm, sq]

lemma Top_nonneg (hv : Summable fun α => ‖v α‖ ^ 2) (x : E) : 0 ≤ ⟪x, Top v x⟫ := by
  rw [inner_Top_self hv]; exact tsum_nonneg fun α => sq_nonneg _

lemma Top_symm (hv : Summable fun α => ‖v α‖ ^ 2) (x y : E) :
    ⟪Top v x, y⟫ = ⟪x, Top v y⟫ := by
  rw [real_inner_comm, ← (hasSum_inner_Top hv x y).tsum_eq, ← (hasSum_inner_Top hv y x).tsum_eq]
  congr 1; funext α; rw [real_inner_comm y, real_inner_comm x]; ring

lemma Top_isSymmetric (hv : Summable fun α => ‖v α‖ ^ 2) :
    (Top v : E →ₗ[ℝ] E).IsSymmetric := fun x y => Top_symm hv x y

lemma pow_symm (hv : Summable fun α => ‖v α‖ ^ 2) (k : ℕ) (x y : E) :
    ⟪(Top v ^ k) x, y⟫ = ⟪x, (Top v ^ k) y⟫ := by
  induction k generalizing x y with
  | zero => rfl
  | succ k ih =>
    conv_lhs => rw [pow_succ]
    conv_rhs => rw [pow_succ']
    change ⟪(Top v ^ k) (Top v x), y⟫ = ⟪x, Top v ((Top v ^ k) y)⟫
    rw [ih, Top_symm hv]

/-- Absolute summability on `A × κ` used for the trace exchange. -/
lemma summable_prod_abs {κ : Type*} (e : HilbertBasis κ ℝ E) (S : E →L[ℝ] E)
    (hv : Summable fun α => ‖v α‖ ^ 2) :
    Summable fun p : A × κ => |⟪v p.1, e p.2⟫ * ⟪S (v p.1), e p.2⟫| := by
  have hb : ∀ p : A × κ, |⟪v p.1, e p.2⟫ * ⟪S (v p.1), e p.2⟫| ≤
      (⟪v p.1, e p.2⟫ ^ 2 + ⟪S (v p.1), e p.2⟫ ^ 2) / 2 := fun p => by
    rw [abs_mul, ← sq_abs ⟪v p.1, e p.2⟫, ← sq_abs ⟪S (v p.1), e p.2⟫]
    linarith [two_mul_le_add_sq |⟪v p.1, e p.2⟫| |⟪S (v p.1), e p.2⟫|]
  have hsq : ∀ w : E, HasSum (fun j => ⟪w, e j⟫ ^ 2) (‖w‖ ^ 2) := fun w => by
    have := e.hasSum_inner_mul_inner w w
    rw [real_inner_self_eq_norm_sq] at this
    simpa [sq, real_inner_comm (e _) w] using this
  refine Summable.of_nonneg_of_le (fun _ => abs_nonneg _) hb ?_
  have hnn : 0 ≤ fun p : A × κ => (⟪v p.1, e p.2⟫ ^ 2 + ⟪S (v p.1), e p.2⟫ ^ 2) / 2 :=
    fun p => by positivity
  refine (summable_prod_of_nonneg hnn).2 ⟨fun α => ?_, ?_⟩
  · exact (((hsq (v α)).add (hsq (S (v α)))).div_const 2).summable
  · have : (fun α => ∑' j, (⟪v α, e j⟫ ^ 2 + ⟪S (v α), e j⟫ ^ 2) / 2) =
        fun α => (‖v α‖ ^ 2 + ‖S (v α)‖ ^ 2) / 2 :=
      funext fun α => (((hsq (v α)).add (hsq (S (v α)))).div_const 2).tsum_eq
    rw [this]
    refine Summable.of_nonneg_of_le (fun _ => by positivity) (fun α => ?_)
      ((hv.mul_left ((1 + ‖S‖ ^ 2) / 2)))
    have h1 : ‖S (v α)‖ ≤ ‖S‖ * ‖v α‖ := S.le_opNorm _
    have h2 : ‖S (v α)‖ ^ 2 ≤ ‖S‖ ^ 2 * ‖v α‖ ^ 2 := by
      rw [← mul_pow]; exact pow_le_pow_left₀ (norm_nonneg _) h1 2
    have h3 : (‖v α‖ ^ 2 + ‖S (v α)‖ ^ 2) / 2 ≤ (‖v α‖ ^ 2 + ‖S‖ ^ 2 * ‖v α‖ ^ 2) / 2 := by
      linarith
    calc (‖v α‖ ^ 2 + ‖S (v α)‖ ^ 2) / 2 ≤ _ := h3
      _ = (1 + ‖S‖ ^ 2) / 2 * ‖v α‖ ^ 2 := by ring

/-- **Trace of `T^ℓ`** in any Hilbert basis: `Σ_j ⟪e_j, T^(k+1) e_j⟫ = Σ_α ⟪v_α, T^k v_α⟫`,
both sums converging. -/
theorem hasSum_trace_pow {κ : Type*} (e : HilbertBasis κ ℝ E) (hv : Summable fun α => ‖v α‖ ^ 2)
    (k : ℕ) :
    HasSum (fun j => ⟪e j, (Top v ^ (k + 1)) (e j)⟫) (∑' α, ⟪v α, (Top v ^ k) (v α)⟫) := by
  set S := Top v ^ k
  have hS := pow_symm hv k
  let f : A × κ → ℝ := fun p => ⟪v p.1, e p.2⟫ * ⟪S (v p.1), e p.2⟫
  have hf : Summable f := (summable_prod_abs e S hv).of_abs
  have hterm : ∀ j, HasSum (fun α => f (α, j)) ⟪e j, (Top v ^ (k + 1)) (e j)⟫ := fun j => by
    have h := hasSum_inner_Top hv (e j) (S (e j))
    have heq : ⟪e j, (Top v ^ (k + 1)) (e j)⟫ = ⟪S (e j), Top v (e j)⟫ := by
      rw [pow_succ]
      exact (hS (e j) (Top v (e j))).symm
    rw [heq]
    refine h.congr_fun fun α => ?_
    simp only [f]
    rw [show ⟪S (e j), v α⟫ = ⟪S (v α), e j⟫ by rw [hS (e j), real_inner_comm]]
  have hrow : ∀ α, HasSum (fun j => f (α, j)) ⟪v α, S (v α)⟫ := fun α => by
    have := e.hasSum_inner_mul_inner (v α) (S (v α))
    refine this.congr_fun fun j => ?_
    simp only [f]; rw [real_inner_comm (e j) (S (v α))]
  have h1 : HasSum f (∑' α, ⟪v α, S (v α)⟫) := by
    have := hf.hasSum
    rw [hf.tsum_prod' (fun α => (hrow α).summable)] at this
    simpa [(hrow _).tsum_eq] using this
  have h2 : HasSum (f ∘ Equiv.prodComm κ A) (∑' α, ⟪v α, S (v α)⟫) :=
    (Equiv.prodComm κ A).hasSum_iff.2 h1
  exact h2.prod_fiberwise fun j => hterm j

/-- Diagonal of `T` is summable with sum `Σ_α ‖v_α‖²`. -/
theorem hasSum_trace {κ : Type*} (e : HilbertBasis κ ℝ E) (hv : Summable fun α => ‖v α‖ ^ 2) :
    HasSum (fun j => ⟪e j, Top v (e j)⟫) (∑' α, ‖v α‖ ^ 2) := by
  have := hasSum_trace_pow e hv 0
  simp only [zero_add, pow_one, pow_zero] at this
  simpa [real_inner_self_eq_norm_sq] using this

/-- **Gram recursion**: `⟪v_α, T^(k+1) v_β⟫ = Σ_γ ⟪v_α, T^k v_γ⟫ ⟪v_γ, v_β⟫`. -/
theorem hasSum_gram_succ (hv : Summable fun α => ‖v α‖ ^ 2) (k : ℕ) (a b : A) :
    HasSum (fun c => ⟪v a, (Top v ^ k) (v c)⟫ * ⟪v c, v b⟫) ⟪v a, (Top v ^ (k + 1)) (v b)⟫ := by
  have h := ((hasSum_Top_apply hv (v b)).mapL (Top v ^ k)).mapL (innerSL ℝ (v a))
  rw [pow_succ]
  simpa [map_smul, inner_smul_right, mul_comm] using h
end YM001.YM_TONN_GramTransfer
