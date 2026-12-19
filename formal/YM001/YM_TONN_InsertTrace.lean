/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Observable-inserted transfer traces (RECON D20 for correlators, abstract layer)

Generalises `YM_TONN_GramChain` (`hasSum_chain`, `hasSum_cyclic_gram`) and
`YM_TONN_GramTransfer.hasSum_trace_pow` from the pure transfer operator `T = Σ_α ⟪v_α,·⟫v_α`
to chains `S₀ T S₁ T ⋯ T S_k` with arbitrary bounded insertions `S_t`, and evaluates the
inserted trace in an eigenbasis of `T` (from `YM_TONN_TransferTrace.YM_TONN_exists_eigenbasis`):

  `Tr(T^τ O T^(L-τ) O) = Σ_n μ_n^τ Σ_m μ_m^(L-τ) ⟪b_m, O b_n⟫²`.

No `sorry`, no axioms.
-/
import YM001.YM_TONN_GramChain
import YM001.YM_TONN_TransferTrace

open Filter Topology

namespace YM001.YM_TONN_InsertTrace

open YM001.YM_TONN_GramTransfer YM001.YM_TONN_CyclicKernel YM001.YM_TONN_GramChain

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  {A : Type*} {v : A → E} {M : A → ℝ}

local notation "⟪" x ", " y "⟫" => @inner ℝ _ _ x y

/-- Operator chain `S₀ T S₁ T ⋯ T S_k`. -/
noncomputable def opChain (v : A → E) : (k : ℕ) → (ℕ → E →L[ℝ] E) → E →L[ℝ] E
  | 0, S => S 0
  | k + 1, S => S 0 * Top v * opChain v k (fun t => S (t + 1))

/-- Open inserted chain weight `⟪v_α,S₀v_{b₀}⟫⟪v_{b₀},S₁v_{b₁}⟫⋯⟪v_{b_{k-1}},S_k v_β⟫`. -/
noncomputable def chainS (v : A → E) :
    (k : ℕ) → (ℕ → E →L[ℝ] E) → A → A → (Fin k → A) → ℝ
  | 0, S, α, β, _ => ⟪v α, S 0 (v β)⟫
  | k + 1, S, α, β, b => ⟪v α, S 0 (v (b 0))⟫ * chainS v k (fun t => S (t + 1)) (b 0) β (Fin.tail b)

lemma chainS_bound (hM0 : ∀ α, 0 ≤ M α) : ∀ (k : ℕ) (S : ℕ → E →L[ℝ] E),
    (∀ t α β, |⟪v α, S t (v β)⟫| ≤ M α * M β) →
    ∀ (α β : A) (b : Fin k → A), |chainS v k S α β b| ≤ M α * M β * ∏ t, M (b t) ^ 2
  | 0, S, hS, α, β, b => by simpa [chainS] using hS 0 α β
  | k + 1, S, hS, α, β, b => by
    simp only [chainS, abs_mul, Fin.prod_univ_succ]
    have h1 := hS 0 α (b 0)
    have h2 := chainS_bound hM0 k (fun t => S (t + 1)) (fun t => hS (t + 1)) (b 0) β (Fin.tail b)
    calc |⟪v α, S 0 (v (b 0))⟫| * |chainS v k (fun t => S (t + 1)) (b 0) β (Fin.tail b)|
        ≤ (M α * M (b 0)) * (M (b 0) * M β * ∏ t, M (Fin.tail b t) ^ 2) :=
          mul_le_mul h1 h2 (abs_nonneg _) (mul_nonneg (hM0 _) (hM0 _))
      _ = M α * M β * (M (b 0) ^ 2 * ∏ t : Fin k, M (b t.succ) ^ 2) := by
          simp only [Fin.tail]; ring

lemma chainS_eq_prod : ∀ (k : ℕ) (S : ℕ → E →L[ℝ] E) (p : Fin (k + 1) → A) (β : A),
    chainS v k S (p 0) β (Fin.tail p) =
      (∏ t : Fin k, ⟪v (p t.castSucc), S t (v (p t.succ))⟫) * ⟪v (p (Fin.last k)), S k (v β)⟫
  | 0, S, p, β => by simp [chainS]
  | k + 1, S, p, β => by
    have ih := chainS_eq_prod k (fun t => S (t + 1)) (Fin.tail p) β
    simp only [chainS, Fin.tail] at ih ⊢
    rw [ih, Fin.prod_univ_succ]
    simp only [Fin.succ_zero_eq_one, Fin.castSucc_zero, Fin.succ_castSucc, Fin.succ_last,
      Fin.val_zero, Fin.val_succ, Fin.val_last, Fin.val_castSucc]
    ring

lemma cyclic_eq_chainS (k : ℕ) (S : ℕ → E →L[ℝ] E) (a : Fin (k + 1) → A) :
    ∏ t : Fin (k + 1), ⟪v (a t), S t (v (a (t + 1)))⟫ = chainS v k S (a 0) (a 0) (Fin.tail a) := by
  rw [chainS_eq_prod, Fin.prod_univ_castSucc, Fin.last_add_one]
  congr 1
  exact Finset.prod_congr rfl fun t _ => by rw [Fin.coeSucc_eq_succ, Fin.val_castSucc]

lemma opChain_one (k : ℕ) (S : ℕ → E →L[ℝ] E) (h0 : S 0 = 1) :
    opChain v (k + 1) S = Top v * opChain v k (fun t => S (t + 1)) := by
  simp [opChain, h0]

lemma opChain_ones : ∀ (m k : ℕ) (S : ℕ → E →L[ℝ] E), (∀ t, t < m → S t = 1) →
    opChain v (k + m) S = Top v ^ m * opChain v k (fun t => S (t + m))
  | 0, k, S, _ => by simp
  | m + 1, k, S, h => by
    rw [show k + (m + 1) = (k + m) + 1 by ring, opChain_one _ _ (h 0 (by omega)),
      opChain_ones m k _ (fun t ht => h (t + 1) (by omega)), pow_succ', mul_assoc]
    congr 3

/-- Two insertions at chain positions `p` and `p+1+r` (all other `S_t = 1`). -/
lemma opChain_two (O : E →L[ℝ] E) (p r : ℕ) (S : ℕ → E →L[ℝ] E)
    (hS : ∀ t, S t = if t = p ∨ t = p + 1 + r then O else 1) :
    opChain v (r + 1 + p) S = Top v ^ p * (O * Top v * (Top v ^ r * O)) := by
  rw [opChain_ones p (r + 1) S (fun t ht => by rw [hS]; rw [if_neg (by omega)])]
  congr 1
  rw [opChain, hS, if_pos (Or.inl (by ring))]
  congr 1
  have := opChain_ones (v := v) r 0 (fun t => S (t + 1 + p)) (fun t ht => by
    rw [hS]; rw [if_neg (by omega)])
  rw [zero_add] at this
  simp only [add_assoc] at this ⊢
  rw [this]
  congr 1
  simp only [opChain]
  rw [hS, if_pos (Or.inr (by ring))]

/-- One double insertion at chain position `k`. -/
lemma opChain_last (O : E →L[ℝ] E) (k : ℕ) (S : ℕ → E →L[ℝ] E)
    (hS : ∀ t, S t = if t = k then O else 1) :
    opChain v k S = Top v ^ k * O := by
  have := opChain_ones (v := v) k 0 S (fun t ht => by rw [hS, if_neg (by omega)])
  rw [zero_add] at this
  rw [this]
  simp [opChain, hS]


variable (hv : Summable fun α => ‖v α‖ ^ 2) (hM0 : ∀ α, 0 ≤ M α)
  (hMs : Summable fun α => M α ^ 2)
include hv hM0 hMs

/-- `Σ_b chainS_k(α,β,b) = ⟪v_α, (S₀ T ⋯ T S_k) v_β⟫`. -/
theorem hasSum_chainS : ∀ (k : ℕ) (S : ℕ → E →L[ℝ] E),
    (∀ t α β, |⟪v α, S t (v β)⟫| ≤ M α * M β) → ∀ α β : A,
    HasSum (fun b => chainS v k S α β b) ⟪v α, opChain v k S (v β)⟫
  | 0, S, _, α, β => by
    have h0 : ∀ g : (Fin 0 → A) → ℝ, HasSum g (g Fin.elim0) := fun g =>
      hasSum_single _ fun b hb => (hb (Subsingleton.elim _ _)).elim
    simpa [chainS, opChain] using h0 (fun b => chainS v 0 S α β b)
  | k + 1, S, hS, α, β => by
    set S' : ℕ → E →L[ℝ] E := fun t => S (t + 1)
    set X := opChain v k S'
    have hrec : HasSum (fun γ => ⟪v α, S 0 (v γ)⟫ * ⟪v γ, X (v β)⟫)
        ⟪v α, opChain v (k + 1) S (v β)⟫ := by
      have h := hasSum_inner_Top hv (X (v β)) (ContinuousLinearMap.adjoint (S 0) (v α))
      have e1 : ⟪v α, opChain v (k + 1) S (v β)⟫ =
          ⟪ContinuousLinearMap.adjoint (S 0) (v α), Top v (X (v β))⟫ := by
        rw [ContinuousLinearMap.adjoint_inner_left]; rfl
      rw [e1]
      refine h.congr_fun fun γ => ?_
      rw [ContinuousLinearMap.adjoint_inner_left]; ring
    let e := Fin.consEquiv (fun _ : Fin (k + 1) => A)
    let f : A × (Fin k → A) → ℝ := fun p => ⟪v α, S 0 (v p.1)⟫ * chainS v k S' p.1 β p.2
    have hfs : Summable fun p => |f p| := by
      refine Summable.of_nonneg_of_le (fun _ => abs_nonneg _) (fun p => ?_)
        ((summable_mul_of_summable_norm (f := fun γ => M γ ^ 2)
          (g := fun b : Fin k → A => ∏ t, M (b t) ^ 2) (by simpa using hMs)
          (by simpa [abs_of_nonneg (Finset.prod_nonneg fun t _ => sq_nonneg (M _))] using
            summable_prodM hMs k)).mul_left (M α * M β))
      simp only [f, abs_mul]
      have h1 := hS 0 α p.1
      have h2 := chainS_bound hM0 k S' (fun t => hS (t + 1)) p.1 β p.2
      calc |⟪v α, S 0 (v p.1)⟫| * |chainS v k S' p.1 β p.2|
          ≤ (M α * M p.1) * (M p.1 * M β * ∏ t, M (p.2 t) ^ 2) :=
            mul_le_mul h1 h2 (abs_nonneg _) (mul_nonneg (hM0 _) (hM0 _))
        _ = M α * M β * (M p.1 ^ 2 * ∏ t, M (p.2 t) ^ 2) := by ring
    have hf : HasSum f ⟪v α, opChain v (k + 1) S (v β)⟫ := by
      have hsf : Summable f := hfs.of_abs
      have hfib : ∀ γ, HasSum (fun b => f (γ, b)) (⟪v α, S 0 (v γ)⟫ * ⟪v γ, X (v β)⟫) :=
        fun γ => (hasSum_chainS k S' (fun t => hS (t + 1)) γ β).mul_left _
      have := hsf.hasSum
      rw [hsf.tsum_prod' (fun γ => (hfib γ).summable)] at this
      have h2 : (∑' γ, ∑' b, f (γ, b)) = ⟪v α, opChain v (k + 1) S (v β)⟫ := by
        rw [← hrec.tsum_eq]; exact tsum_congr fun γ => (hfib γ).tsum_eq
      rwa [h2] at this
    refine e.hasSum_iff.1 (hf.congr_fun fun p => ?_)
    simp only [f, Function.comp_apply, e, Fin.consEquiv, Equiv.coe_fn_mk, chainS, Fin.cons_zero,
      Fin.tail_cons, S']

/-- **Inserted cyclic Gram sum** `= Σ_α ⟪v_α, (S₀ T ⋯ T S_k) v_α⟫`. -/
theorem hasSum_cyclic_chainS (k : ℕ) (S : ℕ → E →L[ℝ] E)
    (hS : ∀ t α β, |⟪v α, S t (v β)⟫| ≤ M α * M β) :
    HasSum (fun a : Fin (k + 1) → A => ∏ t : Fin (k + 1), ⟪v (a t), S t (v (a (t + 1)))⟫)
      (∑' α, ⟪v α, opChain v k S (v α)⟫) := by
  let e := Fin.consEquiv (fun _ : Fin (k + 1) => A)
  let f : A × (Fin k → A) → ℝ := fun p => chainS v k S p.1 p.1 p.2
  have hfs : Summable fun p => |f p| := by
    refine Summable.of_nonneg_of_le (fun _ => abs_nonneg _) (fun p => ?_)
      (summable_mul_of_summable_norm (f := fun γ => M γ ^ 2)
        (g := fun b : Fin k → A => ∏ t, M (b t) ^ 2) (by simpa using hMs)
        (by simpa [abs_of_nonneg (Finset.prod_nonneg fun t _ => sq_nonneg (M _))] using
          summable_prodM hMs k))
    have := chainS_bound hM0 k S hS p.1 p.1 p.2
    simp only [f]
    calc _ ≤ _ := this
      _ = M p.1 ^ 2 * ∏ t, M (p.2 t) ^ 2 := by ring
  have hsf : Summable f := hfs.of_abs
  have hfib : ∀ γ, HasSum (fun b => f (γ, b)) ⟪v γ, opChain v k S (v γ)⟫ :=
    fun γ => hasSum_chainS hv hM0 hMs k S hS γ γ
  have hf : HasSum f (∑' α, ⟪v α, opChain v k S (v α)⟫) := by
    have := hsf.hasSum
    rw [hsf.tsum_prod' (fun γ => (hfib γ).summable)] at this
    rwa [tsum_congr fun γ => (hfib γ).tsum_eq] at this
  refine e.hasSum_iff.1 (hf.congr_fun fun p => ?_)
  simp only [f, Function.comp_apply]
  rw [cyclic_eq_chainS k S (e p)]
  simp only [e, Fin.consEquiv, Equiv.coe_fn_mk, Fin.cons_zero, Fin.tail_cons]

omit hM0 hMs in
/-- **Trace with insertion**: `Σ_j ⟪e_j, (Y T) e_j⟫ = Σ_α ⟪v_α, Y v_α⟫` in any Hilbert basis. -/
theorem hasSum_trace_ins {κ : Type*} (e : HilbertBasis κ ℝ E) (Y : E →L[ℝ] E) :
    HasSum (fun j => ⟪e j, (Y * Top v) (e j)⟫) (∑' α, ⟪v α, Y (v α)⟫) := by
  let f : A × κ → ℝ := fun p => ⟪v p.1, e p.2⟫ * ⟪Y (v p.1), e p.2⟫
  have hf : Summable f := (summable_prod_abs e Y hv).of_abs
  have hterm : ∀ j, HasSum (fun α => f (α, j)) ⟪e j, (Y * Top v) (e j)⟫ := fun j => by
    have h := ((hasSum_Top_apply hv (e j)).mapL Y).mapL (innerSL ℝ (e j))
    simp only [map_smul, innerSL_apply_apply, inner_smul_right] at h
    refine h.congr_fun fun α => ?_
    simp only [f, smul_eq_mul, real_inner_comm (e j) (Y (v α))]
  have hrow : ∀ α, HasSum (fun j => f (α, j)) ⟪v α, Y (v α)⟫ := fun α => by
    have := e.hasSum_inner_mul_inner (v α) (Y (v α))
    refine this.congr_fun fun j => ?_
    simp only [f]; rw [real_inner_comm (e j) (Y (v α))]
  have h1 : HasSum f (∑' α, ⟪v α, Y (v α)⟫) := by
    have := hf.hasSum
    rw [hf.tsum_prod' (fun α => (hrow α).summable)] at this
    simpa [(hrow _).tsum_eq] using this
  have h2 : HasSum (f ∘ Equiv.prodComm κ A) (∑' α, ⟪v α, Y (v α)⟫) :=
    (Equiv.prodComm κ A).hasSum_iff.2 h1
  exact h2.prod_fiberwise fun j => hterm j

section Eigen

variable {ι : Type*} (b : HilbertBasis ι ℝ E) (μ : ι → ℝ)
  (hK : ∀ n, Top v (b n) = μ n • b n)
include hK

omit hv hM0 hMs in
lemma pow_eigen (c : ℕ) (n : ι) : (Top v ^ c) (b n) = μ n ^ c • b n := by
  have := YM001.YM_TONN_TransferTrace.YM_TONN_pow_apply_eigen (𝕜 := ℝ) (Top v) (fun n => b n) μ
    (fun n => by simpa using hK n) c n
  simpa using this

omit hM0 hMs in
/-- `⟪x, T^c x⟫ = Σ_m μ_m^c ⟪b_m, x⟫²`. -/
lemma eigen_quad (c : ℕ) (x : E) :
    HasSum (fun m => μ m ^ c * ⟪b m, x⟫ ^ 2) ⟪x, (Top v ^ c) x⟫ := by
  have h := b.hasSum_inner_mul_inner x ((Top v ^ c) x)
  refine h.congr_fun fun m => ?_
  rw [← pow_symm hv c (b m) x, pow_eigen b μ hK, inner_smul_left, real_inner_comm x (b m)]
  simp; ring

omit hM0 hMs in
/-- Diagonal term of the inserted trace, two separated insertions. -/
lemma diag_two (O : E →L[ℝ] E) (hO : ∀ x y, ⟪O x, y⟫ = ⟪x, O y⟫) (p r : ℕ) (n : ι) :
    HasSum (fun m => μ n ^ (p + 1) * (μ m ^ (r + 1) * ⟪b m, O (b n)⟫ ^ 2))
      ⟪b n, ((Top v ^ p * (O * Top v * (Top v ^ r * O))) * Top v) (b n)⟫ := by
  have e : ⟪b n, ((Top v ^ p * (O * Top v * (Top v ^ r * O))) * Top v) (b n)⟫ =
      μ n ^ (p + 1) * ⟪O (b n), (Top v ^ (r + 1)) (O (b n))⟫ := by
    simp only [ContinuousLinearMap.mul_apply, hK, map_smul, inner_smul_right]
    rw [← pow_symm hv p (b n), pow_eigen b μ hK, real_inner_smul_left, ← hO,
      show Top v ((Top v ^ r) (O (b n))) = (Top v ^ (r + 1)) (O (b n)) by rw [pow_succ']; rfl]
    ring
  rw [e]
  exact (eigen_quad hv b μ hK (r + 1) (O (b n))).mul_left _

omit hM0 hMs in
/-- Diagonal term of the inserted trace, double insertion. -/
lemma diag_last (O : E →L[ℝ] E) (hO : ∀ x y, ⟪O x, y⟫ = ⟪x, O y⟫) (k : ℕ) (n : ι) :
    HasSum (fun m => μ n ^ (k + 1) * (μ m ^ 0 * ⟪b m, O (b n)⟫ ^ 2))
      ⟪b n, ((Top v ^ k * (O * O)) * Top v) (b n)⟫ := by
  have e : ⟪b n, ((Top v ^ k * (O * O)) * Top v) (b n)⟫ =
      μ n ^ (k + 1) * ⟪O (b n), (Top v ^ 0) (O (b n))⟫ := by
    simp only [ContinuousLinearMap.mul_apply, hK, map_smul, inner_smul_right]
    rw [← pow_symm hv k (b n), pow_eigen b μ hK, real_inner_smul_left, ← hO]
    simp only [pow_zero, ContinuousLinearMap.one_apply]
    ring
  rw [e]
  exact (eigen_quad hv b μ hK 0 (O (b n))).mul_left _

end Eigen

end YM001.YM_TONN_InsertTrace
