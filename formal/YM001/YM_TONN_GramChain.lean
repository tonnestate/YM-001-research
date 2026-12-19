/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# D20: the Gram cyclic sum is the trace of `T^ℓ`

With `T = Σ_α ⟪v_α,·⟫ v_α` (`YM_TONN_GramTransfer`) and `|⟪v_α, v_β⟫| ≤ M_α M_β`, `Σ M_α² < ∞`:
`Σ_{a : Fin (k+1) → A} Π_t ⟪v_{a t}, v_{a (t+1)}⟫ = Σ_α ⟪v_α, T^k v_α⟫`. No `sorry`, no axioms.
-/
import YM001.YM_TONN_GramTransfer
import YM001.YM_TONN_CyclicKernel

open Filter Topology

namespace YM001.YM_TONN_GramChain

open YM001.YM_TONN_GramTransfer YM001.YM_TONN_CyclicKernel

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  {A : Type*} {v : A → E} {M : A → ℝ}

local notation "⟪" x ", " y "⟫" => @inner ℝ _ _ x y

/-- Open chain weight `G(α,b₀) G(b₀,b₁) ⋯ G(b_{k-1},β)`. -/
noncomputable def chain (G : A → A → ℝ) : (k : ℕ) → A → A → (Fin k → A) → ℝ
  | 0, α, β, _ => G α β
  | k + 1, α, β, b => G α (b 0) * chain G k (b 0) β (Fin.tail b)

lemma chain_bound (G : A → A → ℝ) (hM0 : ∀ α, 0 ≤ M α) (hG : ∀ α β, |G α β| ≤ M α * M β) :
    ∀ (k : ℕ) (α β : A) (b : Fin k → A), |chain G k α β b| ≤ M α * M β * ∏ t, M (b t) ^ 2
  | 0, α, β, b => by simpa [chain] using hG α β
  | k + 1, α, β, b => by
    simp only [chain, abs_mul, Fin.prod_univ_succ]
    have h1 := hG α (b 0)
    have h2 := chain_bound G hM0 hG k (b 0) β (Fin.tail b)
    have hp : 0 ≤ ∏ t : Fin k, M (Fin.tail b t) ^ 2 := Finset.prod_nonneg fun _ _ => sq_nonneg _
    calc |G α (b 0)| * |chain G k (b 0) β (Fin.tail b)|
        ≤ (M α * M (b 0)) * (M (b 0) * M β * ∏ t, M (Fin.tail b t) ^ 2) :=
          mul_le_mul h1 h2 (abs_nonneg _) (mul_nonneg (hM0 _) (hM0 _))
      _ = M α * M β * (M (b 0) ^ 2 * ∏ t : Fin k, M (b t.succ) ^ 2) := by
          simp only [Fin.tail]; ring

lemma summable_prodM (hMs : Summable fun α => M α ^ 2) (k : ℕ) :
    Summable fun b : Fin k → A => ∏ t, M (b t) ^ 2 := by
  have := (hasSum_prod_fin k (fun _ α => M α ^ 2) (fun _ => by simpa using hMs)).1
  exact this.congr fun b => by
    rw [Real.norm_eq_abs, abs_of_nonneg (Finset.prod_nonneg fun t _ => sq_nonneg _)]

lemma chain_eq_prod (G : A → A → ℝ) : ∀ (k : ℕ) (p : Fin (k + 1) → A) (β : A),
    chain G k (p 0) β (Fin.tail p) = (∏ t : Fin k, G (p t.castSucc) (p t.succ)) * G (p (Fin.last k)) β
  | 0, p, β => by simp [chain]
  | k + 1, p, β => by
    have ih := chain_eq_prod G k (Fin.tail p) β
    simp only [chain, Fin.tail] at ih ⊢
    rw [ih, Fin.prod_univ_succ]
    simp only [Fin.succ_zero_eq_one, Fin.castSucc_zero, Fin.succ_castSucc, Fin.succ_last]
    ring

lemma cyclic_eq_chain (G : A → A → ℝ) (k : ℕ) (a : Fin (k + 1) → A) :
    ∏ t, G (a t) (a (t + 1)) = chain G k (a 0) (a 0) (Fin.tail a) := by
  rw [chain_eq_prod, Fin.prod_univ_castSucc, Fin.last_add_one]
  congr 1
  exact Finset.prod_congr rfl fun t _ => by rw [Fin.coeSucc_eq_succ]

variable (hv : Summable fun α => ‖v α‖ ^ 2) (hM0 : ∀ α, 0 ≤ M α)
  (hG : ∀ α β, |⟪v α, v β⟫| ≤ M α * M β) (hMs : Summable fun α => M α ^ 2)
include hv hM0 hG hMs

/-- `Σ_b chain_k(α,β,b) = ⟪v_α, T^k v_β⟫`. -/
theorem hasSum_chain : ∀ (k : ℕ) (α β : A),
    HasSum (fun b => chain (fun a c => ⟪v a, v c⟫) k α β b) ⟪v α, (Top v ^ k) (v β)⟫
  | 0, α, β => by
    have h0 : ∀ g : (Fin 0 → A) → ℝ, HasSum g (g Fin.elim0) := fun g =>
      hasSum_single _ fun b hb => (hb (Subsingleton.elim _ _)).elim
    simpa [chain] using h0 (fun b => chain (fun a c => ⟪v a, v c⟫) 0 α β b)
  | k + 1, α, β => by
    set G : A → A → ℝ := fun a c => ⟪v a, v c⟫
    -- recursion ⟪v α, T (T^k v β)⟫ = Σ_γ G α γ ⟪v γ, T^k v β⟫
    have hrec : HasSum (fun γ => G α γ * ⟪v γ, (Top v ^ k) (v β)⟫)
        ⟪v α, (Top v ^ (k + 1)) (v β)⟫ := by
      have := hasSum_inner_Top hv ((Top v ^ k) (v β)) (v α)
      rw [pow_succ']
      exact this.congr_fun fun γ => by simp only [G]; ring
    let e := Fin.consEquiv (fun _ : Fin (k + 1) => A)
    let f : A × (Fin k → A) → ℝ := fun p => G α p.1 * chain G k p.1 β p.2
    have hfs : Summable fun p => |f p| := by
      refine Summable.of_nonneg_of_le (fun _ => abs_nonneg _) (fun p => ?_)
        ((summable_mul_of_summable_norm (f := fun γ => M γ ^ 2)
          (g := fun b : Fin k → A => ∏ t, M (b t) ^ 2) (by simpa using hMs)
          (by simpa [abs_of_nonneg (Finset.prod_nonneg fun t _ => sq_nonneg (M _))] using
            summable_prodM hMs k)).mul_left (M α * M β))
      simp only [f, abs_mul]
      have h1 := hG α p.1
      have h2 := chain_bound G hM0 hG k p.1 β p.2
      calc |G α p.1| * |chain G k p.1 β p.2|
          ≤ (M α * M p.1) * (M p.1 * M β * ∏ t, M (p.2 t) ^ 2) :=
            mul_le_mul h1 h2 (abs_nonneg _) (mul_nonneg (hM0 _) (hM0 _))
        _ = M α * M β * (M p.1 ^ 2 * ∏ t, M (p.2 t) ^ 2) := by ring
    have hf : HasSum f ⟪v α, (Top v ^ (k + 1)) (v β)⟫ := by
      have hsf : Summable f := hfs.of_abs
      have hfib : ∀ γ, HasSum (fun b => f (γ, b)) (G α γ * ⟪v γ, (Top v ^ k) (v β)⟫) :=
        fun γ => (hasSum_chain k γ β).mul_left (G α γ)
      have := hsf.hasSum
      rw [hsf.tsum_prod' (fun γ => (hfib γ).summable)] at this
      have h2 : (∑' γ, ∑' b, f (γ, b)) = ⟪v α, (Top v ^ (k + 1)) (v β)⟫ := by
        rw [← hrec.tsum_eq]; exact tsum_congr fun γ => (hfib γ).tsum_eq
      rwa [h2] at this
    refine e.hasSum_iff.1 (hf.congr_fun fun p => ?_)
    simp only [f, Function.comp_apply, e, Fin.consEquiv, Equiv.coe_fn_mk, chain, Fin.cons_zero,
      Fin.tail_cons, G]

/-- **Gram cyclic sum = `Σ_α ⟪v_α, T^k v_α⟫`** (hence, by `hasSum_trace_pow`, the trace of
`T^(k+1)`). -/
theorem hasSum_cyclic_gram (k : ℕ) :
    HasSum (fun a : Fin (k + 1) → A => ∏ t, ⟪v (a t), v (a (t + 1))⟫)
      (∑' α, ⟪v α, (Top v ^ k) (v α)⟫) := by
  set G : A → A → ℝ := fun a c => ⟪v a, v c⟫
  let e := Fin.consEquiv (fun _ : Fin (k + 1) => A)
  let f : A × (Fin k → A) → ℝ := fun p => chain G k p.1 p.1 p.2
  have hfs : Summable fun p => |f p| := by
    refine Summable.of_nonneg_of_le (fun _ => abs_nonneg _) (fun p => ?_)
      (summable_mul_of_summable_norm (f := fun γ => M γ ^ 2)
        (g := fun b : Fin k → A => ∏ t, M (b t) ^ 2) (by simpa using hMs)
        (by simpa [abs_of_nonneg (Finset.prod_nonneg fun t _ => sq_nonneg (M _))] using
          summable_prodM hMs k))
    have := chain_bound G hM0 hG k p.1 p.1 p.2
    simp only [f]
    calc _ ≤ _ := this
      _ = M p.1 ^ 2 * ∏ t, M (p.2 t) ^ 2 := by ring
  have hsf : Summable f := hfs.of_abs
  have hfib : ∀ γ, HasSum (fun b => f (γ, b)) ⟪v γ, (Top v ^ k) (v γ)⟫ :=
    fun γ => hasSum_chain hv hM0 hG hMs k γ γ
  have hf : HasSum f (∑' α, ⟪v α, (Top v ^ k) (v α)⟫) := by
    have := hsf.hasSum
    rw [hsf.tsum_prod' (fun γ => (hfib γ).summable)] at this
    rwa [tsum_congr fun γ => (hfib γ).tsum_eq] at this
  refine e.hasSum_iff.1 (hf.congr_fun fun p => ?_)
  simp only [f, Function.comp_apply]
  rw [cyclic_eq_chain G k (e p)]
  simp only [e, Fin.consEquiv, Equiv.coe_fn_mk, Fin.cons_zero, Fin.tail_cons, G]

end YM001.YM_TONN_GramChain
