/-
YM-001 — Twisted transfer trace (obligation S of E1) and the vacuum-free sector step (replaces P).
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Reuse: `Top`, `hasSum_Top_apply`, `hasSum_inner_Top`, `summable_prod_abs`, `pow_symm` (GramTransfer);
`summable_prodM` (GramChain); `YM_TONN_pow_apply_eigen` (TransferTrace); the proof pattern of
`hasSum_chain` / `hasSum_cyclic_gram` / `hasSum_trace_pow`, with the last bond twisted by a bounded `W`.

Hilbert part: for `T = Top v` and any bounded `W`,
`Σ_a Π_{t<k} ⟪v_{a t}, v_{a (t+1)}⟫ · ⟪v_{a k}, W v_{a 0}⟫ = Σ_α ⟪v_α, T^k W v_α⟫ = Σ_n μ_n^{k+1} ⟪φ_n, W φ_n⟫`
in any eigenbasis `φ` of `T`.
-/
import YM001.YM_TONN_D20Kernel
import YM001.YM_TONN_TwistCohomology

open Filter Topology MeasureTheory Real

namespace YM001.YM_TONN_TwistTrace

open YM001.YM_TONN_GramTransfer YM001.YM_TONN_CyclicKernel YM001.YM_TONN_GramChain

section Hilbert

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  {A : Type*} {v : A → E} {M : A → ℝ}

local notation "⟪" x ", " y "⟫" => @inner ℝ _ _ x y

/-- Open chain ending in a linear functional `u`: `G(α,b₀) ⋯ G(b_{k-2},b_{k-1}) u(b_{k-1})`. -/
noncomputable def chainV (G : A → A → ℝ) (u : A → ℝ) : (k : ℕ) → A → (Fin k → A) → ℝ
  | 0, α, _ => u α
  | k + 1, α, b => G α (b 0) * chainV G u k (b 0) (Fin.tail b)

lemma chainV_bound (G : A → A → ℝ) (u : A → ℝ) (hM0 : ∀ α, 0 ≤ M α)
    (hG : ∀ α β, |G α β| ≤ M α * M β) (C : ℝ) (hu : ∀ β, |u β| ≤ C * M β) :
    ∀ (k : ℕ) (α : A) (b : Fin k → A), |chainV G u k α b| ≤ C * M α * ∏ t, M (b t) ^ 2
  | 0, α, b => by simpa [chainV] using hu α
  | k + 1, α, b => by
    simp only [chainV, abs_mul, Fin.prod_univ_succ]
    have h1 := hG α (b 0)
    have h2 := chainV_bound G u hM0 hG C hu k (b 0) (Fin.tail b)
    have hC : 0 ≤ C * M (b 0) := (abs_nonneg _).trans (hu (b 0))
    have hp : 0 ≤ ∏ t : Fin k, M (Fin.tail b t) ^ 2 := Finset.prod_nonneg fun _ _ => sq_nonneg _
    calc |G α (b 0)| * |chainV G u k (b 0) (Fin.tail b)|
        ≤ (M α * M (b 0)) * (C * M (b 0) * ∏ t, M (Fin.tail b t) ^ 2) :=
          mul_le_mul h1 h2 (abs_nonneg _) (mul_nonneg (hM0 _) (hM0 _))
      _ = C * M α * (M (b 0) ^ 2 * ∏ t : Fin k, M (b t.succ) ^ 2) := by
          simp only [Fin.tail]; ring

lemma chainV_eq_prod (G : A → A → ℝ) (u : A → ℝ) : ∀ (k : ℕ) (p : Fin (k + 1) → A),
    chainV G u k (p 0) (Fin.tail p) = (∏ t : Fin k, G (p t.castSucc) (p t.succ)) * u (p (Fin.last k))
  | 0, p => by simp [chainV]
  | k + 1, p => by
    have ih := chainV_eq_prod G u k (Fin.tail p)
    simp only [chainV, Fin.tail] at ih ⊢
    rw [ih, Fin.prod_univ_succ]
    simp only [Fin.succ_zero_eq_one, Fin.castSucc_zero, Fin.succ_castSucc, Fin.succ_last]
    ring

lemma norm_le_M (hM0 : ∀ α, 0 ≤ M α) (hG : ∀ α β, |⟪v α, v β⟫| ≤ M α * M β) (α : A) :
    ‖v α‖ ≤ M α := by
  have h := hG α α
  rw [real_inner_self_eq_norm_sq, abs_of_nonneg (sq_nonneg _)] at h
  exact (pow_le_pow_iff_left₀ (norm_nonneg _) (hM0 α) two_ne_zero).1 (by nlinarith)

variable (hv : Summable fun α => ‖v α‖ ^ 2) (hM0 : ∀ α, 0 ≤ M α)
  (hG : ∀ α β, |⟪v α, v β⟫| ≤ M α * M β) (hMs : Summable fun α => M α ^ 2)
include hv hM0 hG hMs

/-- `Σ_b chainV_k(α,b) = ⟪v_α, T^k y⟫` for the functional `u β = ⟪v_β, y⟫`. -/
theorem hasSum_chainV (y : E) (C : ℝ) (hu : ∀ β, |⟪v β, y⟫| ≤ C * M β) :
    ∀ (k : ℕ) (α : A),
    HasSum (fun b => chainV (fun a c => ⟪v a, v c⟫) (fun β => ⟪v β, y⟫) k α b) ⟪v α, (Top v ^ k) y⟫
  | 0, α => by
    have h0 : ∀ g : (Fin 0 → A) → ℝ, HasSum g (g Fin.elim0) := fun g =>
      hasSum_single _ fun b hb => (hb (Subsingleton.elim _ _)).elim
    simpa [chainV] using h0 (fun b => chainV (fun a c => ⟪v a, v c⟫) (fun β => ⟪v β, y⟫) 0 α b)
  | k + 1, α => by
    set G : A → A → ℝ := fun a c => ⟪v a, v c⟫
    set u : A → ℝ := fun β => ⟪v β, y⟫
    have hrec : HasSum (fun γ => G α γ * ⟪v γ, (Top v ^ k) y⟫) ⟪v α, (Top v ^ (k + 1)) y⟫ := by
      have := hasSum_inner_Top hv ((Top v ^ k) y) (v α)
      rw [pow_succ']
      exact this.congr_fun fun γ => by simp only [G]; ring
    let e := Fin.consEquiv (fun _ : Fin (k + 1) => A)
    let f : A × (Fin k → A) → ℝ := fun p => G α p.1 * chainV G u k p.1 p.2
    have hfs : Summable fun p => |f p| := by
      refine Summable.of_nonneg_of_le (fun _ => abs_nonneg _) (fun p => ?_)
        ((summable_mul_of_summable_norm (f := fun γ => M γ ^ 2)
          (g := fun b : Fin k → A => ∏ t, M (b t) ^ 2) (by simpa using hMs)
          (by simpa [abs_of_nonneg (Finset.prod_nonneg fun t _ => sq_nonneg (M _))] using
            summable_prodM hMs k)).mul_left (M α * C))
      simp only [f, abs_mul]
      have h1 := hG α p.1
      have h2 := chainV_bound G u hM0 hG C hu k p.1 p.2
      have hC : 0 ≤ C * M p.1 := (abs_nonneg _).trans (hu p.1)
      calc |G α p.1| * |chainV G u k p.1 p.2|
          ≤ (M α * M p.1) * (C * M p.1 * ∏ t, M (p.2 t) ^ 2) :=
            mul_le_mul h1 h2 (abs_nonneg _) (mul_nonneg (hM0 _) (hM0 _))
        _ = M α * C * (M p.1 ^ 2 * ∏ t, M (p.2 t) ^ 2) := by ring
    have hf : HasSum f ⟪v α, (Top v ^ (k + 1)) y⟫ := by
      have hsf : Summable f := hfs.of_abs
      have hfib : ∀ γ, HasSum (fun b => f (γ, b)) (G α γ * ⟪v γ, (Top v ^ k) y⟫) :=
        fun γ => (hasSum_chainV y C hu k γ).mul_left (G α γ)
      have := hsf.hasSum
      rw [hsf.tsum_prod' (fun γ => (hfib γ).summable)] at this
      have h2 : (∑' γ, ∑' b, f (γ, b)) = ⟪v α, (Top v ^ (k + 1)) y⟫ := by
        rw [← hrec.tsum_eq]; exact tsum_congr fun γ => (hfib γ).tsum_eq
      rwa [h2] at this
    refine e.hasSum_iff.1 (hf.congr_fun fun p => ?_)
    simp only [f, Function.comp_apply, e, Fin.consEquiv, Equiv.coe_fn_mk, chainV, Fin.cons_zero,
      Fin.tail_cons, G, u]

/-- **Twisted Gram cyclic sum.** -/
theorem hasSum_twisted_gram (W : E →L[ℝ] E) (k : ℕ) :
    HasSum (fun a : Fin (k + 1) → A =>
        (∏ t : Fin k, ⟪v (a t.castSucc), v (a t.succ)⟫) * ⟪v (a (Fin.last k)), W (v (a 0))⟫)
      (∑' α, ⟪v α, (Top v ^ k) (W (v α))⟫) := by
  set G : A → A → ℝ := fun a c => ⟪v a, v c⟫
  have hnv := norm_le_M hM0 hG
  have hu : ∀ γ β, |⟪v β, W (v γ)⟫| ≤ (‖W‖ * M γ) * M β := fun γ β => by
    calc |⟪v β, W (v γ)⟫| ≤ ‖v β‖ * ‖W (v γ)‖ := abs_real_inner_le_norm _ _
      _ ≤ M β * (‖W‖ * M γ) := mul_le_mul (hnv β)
          ((W.le_opNorm _).trans (mul_le_mul_of_nonneg_left (hnv γ) (norm_nonneg _)))
          (norm_nonneg _) (hM0 β)
      _ = (‖W‖ * M γ) * M β := by ring
  let e := Fin.consEquiv (fun _ : Fin (k + 1) => A)
  let f : A × (Fin k → A) → ℝ := fun p => chainV G (fun β => ⟪v β, W (v p.1)⟫) k p.1 p.2
  have hfs : Summable fun p => |f p| := by
    refine Summable.of_nonneg_of_le (fun _ => abs_nonneg _) (fun p => ?_)
      ((summable_mul_of_summable_norm (f := fun γ => M γ ^ 2)
        (g := fun b : Fin k → A => ∏ t, M (b t) ^ 2) (by simpa using hMs)
        (by simpa [abs_of_nonneg (Finset.prod_nonneg fun t _ => sq_nonneg (M _))] using
          summable_prodM hMs k)).mul_left ‖W‖)
    have := chainV_bound G _ hM0 hG _ (hu p.1) k p.1 p.2
    simp only [f]
    calc _ ≤ _ := this
      _ = ‖W‖ * (M p.1 ^ 2 * ∏ t, M (p.2 t) ^ 2) := by ring
  have hsf : Summable f := hfs.of_abs
  have hfib : ∀ γ, HasSum (fun b => f (γ, b)) ⟪v γ, (Top v ^ k) (W (v γ))⟫ :=
    fun γ => hasSum_chainV hv hM0 hG hMs (W (v γ)) _ (hu γ) k γ
  have hf : HasSum f (∑' α, ⟪v α, (Top v ^ k) (W (v α))⟫) := by
    have := hsf.hasSum
    rw [hsf.tsum_prod' (fun γ => (hfib γ).summable)] at this
    rwa [tsum_congr fun γ => (hfib γ).tsum_eq] at this
  refine e.hasSum_iff.1 (hf.congr_fun fun p => ?_)
  have h := chainV_eq_prod G (fun β => ⟪v β, W (v p.1)⟫) k (e p)
  simp only [e, Fin.consEquiv, Equiv.coe_fn_mk, Fin.cons_zero, Fin.tail_cons] at h ⊢
  simp only [f, Function.comp_apply]
  rw [h]; simp only [Fin.cons_zero, G]

end Hilbert

section Trace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  {A : Type*} {v : A → E}

local notation "⟪" x ", " y "⟫" => @inner ℝ _ _ x y

/-- **Trace with a bounded factor.** `Σ_j ⟪e_j, S (T e_j)⟫ = Σ_α ⟪v_α, S v_α⟫` in any Hilbert basis. -/
theorem hasSum_trace_S {κ : Type*} (e : HilbertBasis κ ℝ E) (hv : Summable fun α => ‖v α‖ ^ 2)
    (S : E →L[ℝ] E) :
    HasSum (fun j => ⟪e j, S (Top v (e j))⟫) (∑' α, ⟪v α, S (v α)⟫) := by
  let f : A × κ → ℝ := fun p => ⟪v p.1, e p.2⟫ * ⟪S (v p.1), e p.2⟫
  have hf : Summable f := (summable_prod_abs e S hv).of_abs
  have hterm : ∀ j, HasSum (fun α => f (α, j)) ⟪e j, S (Top v (e j))⟫ := fun j => by
    have h := ((hasSum_Top_apply hv (e j)).mapL S).mapL (innerSL ℝ (e j))
    refine h.congr_fun fun α => ?_
    simp only [f, ContinuousLinearMap.map_smul, innerSL_apply_apply, inner_smul_right]
    rw [real_inner_comm (e j) (S (v α)), smul_eq_mul]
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

/-- **Twisted trace in the eigenbasis.** `Σ_α ⟪v_α, T^k W v_α⟫ = Σ_n μ_n^{k+1} ⟪φ_n, W φ_n⟫`. -/
theorem hasSum_twisted_eigen {ι : Type*} (b : HilbertBasis ι ℝ E) (μ : ι → ℝ)
    (hb : ∀ n, Top v (b n) = μ n • b n) (hv : Summable fun α => ‖v α‖ ^ 2) (W : E →L[ℝ] E) (k : ℕ) :
    HasSum (fun n => μ n ^ (k + 1) * ⟪b n, W (b n)⟫) (∑' α, ⟪v α, (Top v ^ k) (W (v α))⟫) := by
  refine (hasSum_trace_S b hv ((Top v ^ k).comp W)).congr_fun fun n => ?_
  have hb' : ∀ n, Top v (b n) = ((μ n : ℝ) : ℝ) • b n := hb
  have hk := YM001.YM_TONN_TransferTrace.YM_TONN_pow_apply_eigen (Top v) (fun n => b n) μ hb' k n
  simp only [ContinuousLinearMap.comp_apply]
  rw [hb n, map_smul, ← pow_symm hv k, hk, inner_smul_right, inner_smul_left]
  simp only [RCLike.conj_to_real]
  simp only [RCLike.ofReal_real_eq_id, id]; ring

end Trace

/-! ### Integral level: cyclic kernel integral with twisted boundary identification -/

section Integral

variable {A : Type*} [Countable A] {X : Type*} [MeasurableSpace X] (ν : Measure X)
  [IsProbabilityMeasure ν] {ψ : A → X → ℝ} {M : A → ℝ}

/-- Successor slice with twisted closure: `x_{s+1}` for `s < k`, and `Ω x₀` after the last slice. -/
def nxt (Ω : X → X) {k : ℕ} (x : Fin (k + 1) → X) (s : Fin (k + 1)) : X :=
  Fin.lastCases (Ω (x 0)) (fun t : Fin k => x t.succ) s

lemma measurable_nxt (Ω : X → X) (hΩ : Measurable Ω) {k : ℕ} (s : Fin (k + 1)) :
    Measurable fun x : Fin (k + 1) → X => nxt Ω x s := by
  induction s using Fin.lastCases with
  | last => simp only [nxt, Fin.lastCases_last]; exact hΩ.comp (measurable_pi_apply 0)
  | cast t => simp only [nxt, Fin.lastCases_castSucc]; exact measurable_pi_apply _

/-- **Twisted cyclic kernel integral = twisted Gram sum.** -/
theorem hasSum_cyclic_tw (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α)
    (hMs : Summable fun α => M α ^ 2) (Ω : X → X) (hΩ : Measurable Ω) (k : ℕ) :
    HasSum (fun a : Fin (k + 1) → A =>
        (∫ y, ψ (a 0) y * ψ (a (Fin.last k)) (Ω y) ∂ν) * ∏ t : Fin k, gram ν ψ (a t.succ) (a t.castSucc))
      (∫ x, ∏ s, kern ψ (x s) (nxt Ω x s) ∂(Measure.pi fun _ : Fin (k + 1) => ν)) := by
  set μ := Measure.pi fun _ : Fin (k + 1) => ν
  let F : (Fin (k + 1) → A) → (Fin (k + 1) → X) → ℝ := fun a x =>
    ∏ s, ψ (a s) (x s) * ψ (a s) (nxt Ω x s)
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have hM0 : ∀ α, 0 ≤ M α := fun α => (abs_nonneg _).trans (hM α (Classical.arbitrary X))
  have hpt : ∀ x : Fin (k + 1) → X, HasSum (fun a => F a x) (∏ s, kern ψ (x s) (nxt Ω x s)) :=
    fun x => (hasSum_prod_fin (k + 1) (fun s α => ψ α (x s) * ψ α (nxt Ω x s))
      (fun s => summable_feat hM hMs _ _)).2
  have hFm : ∀ a, Measurable (F a) := fun a =>
    Finset.measurable_prod _ fun s _ =>
      ((hψ _).comp (measurable_pi_apply _)).mul ((hψ _).comp (measurable_nxt Ω hΩ s))
  have hFb : ∀ a x, ‖F a x‖ ≤ ∏ s, M (a s) ^ 2 := fun a x => by
    simp only [F, norm_prod]
    refine Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun s _ => ?_
    rw [Real.norm_eq_abs, abs_mul, sq]
    exact mul_le_mul (hM _ _) (hM _ _) (abs_nonneg _) (hM0 _)
  have hFi : ∀ a, Integrable (F a) μ := fun a =>
    Integrable.of_bound (hFm a).aestronglyMeasurable _ (Eventually.of_forall (hFb a))
  have hMsum : Summable fun a : Fin (k + 1) → A => ∏ s, M (a s) ^ 2 := by
    have := (hasSum_prod_fin (k + 1) (fun _ α => M α ^ 2) (fun _ => by simpa using hMs)).1
    refine this.congr fun a => ?_
    rw [Real.norm_eq_abs, abs_of_nonneg (Finset.prod_nonneg fun t _ => sq_nonneg _)]
  have hint : Summable fun a => ∫ x, ‖F a x‖ ∂μ := by
    refine Summable.of_nonneg_of_le (fun a => integral_nonneg fun _ => norm_nonneg _)
      (fun a => ?_) hMsum
    have := norm_integral_le_of_norm_le_const (μ := μ) (f := fun x => ‖F a x‖)
      (Eventually.of_forall fun x => by rw [norm_norm]; exact hFb a x)
    simp only [probReal_univ, mul_one, Real.norm_eq_abs] at this
    exact (le_abs_self _).trans this
  have h1 := hasSum_integral_of_summable_integral_norm hFi hint
  have hsum : (fun x => ∑' a, F a x) = fun x => ∏ s, kern ψ (x s) (nxt Ω x s) :=
    funext fun x => (hpt x).tsum_eq
  rw [hsum] at h1
  refine h1.congr_fun fun a => ?_
  let g : Fin (k + 1) → X → ℝ := Fin.cons (fun y => ψ (a 0) y * ψ (a (Fin.last k)) (Ω y))
    (fun t y => ψ (a t.succ) y * ψ (a t.castSucc) y)
  have hre : ∀ x : Fin (k + 1) → X, F a x = ∏ s, g s (x s) := fun x => by
    simp only [F]
    rw [Finset.prod_mul_distrib, Fin.prod_univ_castSucc (f := fun s => ψ (a s) (nxt Ω x s)),
      Fin.prod_univ_succ (f := fun s => ψ (a s) (x s)), Fin.prod_univ_succ (f := fun s => g s (x s))]
    simp only [nxt, Fin.lastCases_castSucc, Fin.lastCases_last, g, Fin.cons_zero, Fin.cons_succ,
      Finset.prod_mul_distrib]
    ring
  simp_rw [hre]
  rw [integral_fintype_prod_eq_prod (f := fun s y => g s y), Fin.prod_univ_succ]
  simp only [g, Fin.cons_zero, Fin.cons_succ, gram]

end Integral

/-! ### Kernel level: `Z_c = Tr(Ω T^ℓ)` in the eigenbasis -/

section KernelTrace

open YM001.YM_TONN_D20Kernel

variable {A : Type*} [Countable A] {X : Type*} [MeasurableSpace X] {ν : Measure X}
  [IsProbabilityMeasure ν] {ψ : A → X → ℝ} {M : A → ℝ}

/-- The centre operator `V f = f ∘ Ω` on `L²(ν)` for measure-preserving `Ω`. -/
noncomputable def Vop (Ω : X → X) (hΩ : MeasurePreserving Ω ν ν) : Lp ℝ 2 ν →L[ℝ] Lp ℝ 2 ν :=
  (Lp.compMeasurePreservingₗᵢ ℝ Ω hΩ).toContinuousLinearMap

lemma inner_Vop_vec (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α) (Ω : X → X)
    (hΩ : MeasurePreserving Ω ν ν) (α β : A) :
    @inner ℝ _ _ (Vop Ω hΩ (vec ν hψ hM β)) (vec ν hψ hM α) = ∫ y, ψ α y * ψ β (Ω y) ∂ν := by
  rw [L2.inner_def]
  refine integral_congr_ae ?_
  have hV : (Vop Ω hΩ (vec ν hψ hM β) : X → ℝ) =ᵐ[ν] (vec ν hψ hM β : X → ℝ) ∘ Ω :=
    Lp.coeFn_compMeasurePreserving _ hΩ
  have hβ := (memLp_feat (ν := ν) hψ hM β).coeFn_toLp
  have hβΩ : (fun y => (vec ν hψ hM β : X → ℝ) (Ω y)) =ᵐ[ν] fun y => ψ β (Ω y) :=
    hΩ.quasiMeasurePreserving.ae_eq_comp hβ
  filter_upwards [hV, hβΩ, (memLp_feat (ν := ν) hψ hM α).coeFn_toLp] with y h1 h2 h3
  simp only [vec] at *
  rw [real_inner_eq_re_inner, RCLike.inner_apply, h1, Function.comp_apply, h2, h3]
  simp [mul_comm]

/-- **Twisted transfer trace identity (obligation S).** For the feature-kernel transfer operator
`T = Top (vec ψ)` with eigenbasis `φ`, and any measure-preserving `Ω`, the twisted cyclic kernel integral
equals `Σ_n μ_n^{k+1} ⟪V φ_n, φ_n⟫`, i.e. `Tr(V† T^{k+1})`. -/
theorem YM_TONN_twisted_trace (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α)
    (hMs : Summable fun α => M α ^ 2) (Ω : X → X) (hΩ : MeasurePreserving Ω ν ν) (k : ℕ)
    {ι : Type*} (b : HilbertBasis ι ℝ (Lp ℝ 2 ν)) (μ : ι → ℝ)
    (hb : ∀ n, YM001.YM_TONN_GramTransfer.Top (vec ν hψ hM) (b n) = μ n • b n) :
    HasSum (fun n => μ n ^ (k + 1) * @inner ℝ _ _ (Vop Ω hΩ (b n)) (b n))
      (∫ x, ∏ s, kern ψ (x s) (nxt Ω x s) ∂(Measure.pi fun _ : Fin (k + 1) => ν)) := by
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
  set W := ContinuousLinearMap.adjoint (Vop Ω hΩ)
  have hgram := hasSum_twisted_gram hv hM0 hG hMs W k
  have hint := hasSum_cyclic_tw ν hψ hM hMs Ω hΩ.measurable k
  have heq : (∫ x, ∏ s, kern ψ (x s) (nxt Ω x s) ∂(Measure.pi fun _ : Fin (k + 1) => ν)) =
      ∑' α, @inner ℝ _ _ (v α) ((YM001.YM_TONN_GramTransfer.Top v ^ k) (W (v α))) := by
    rw [← hint.tsum_eq, ← hgram.tsum_eq]
    refine tsum_congr fun a => ?_
    rw [mul_comm]
    congr 1
    · exact Finset.prod_congr rfl fun t _ => by
        rw [inner_vec]; simp only [gram]
        exact integral_congr_ae (Eventually.of_forall fun y => mul_comm _ _)
    · rw [ContinuousLinearMap.adjoint_inner_right, inner_Vop_vec]
  rw [heq]
  have hb' : ∀ n, YM001.YM_TONN_GramTransfer.Top v (b n) = μ n • b n := hb
  refine (hasSum_twisted_eigen b μ hb' hv W k).congr_fun fun n => ?_
  rw [ContinuousLinearMap.adjoint_inner_right, real_inner_comm]

end KernelTrace

/-! ### Weak kernel form and centre invariance of the quadratic form -/

section KernelForm

open YM001.YM_TONN_D20Kernel

variable {A : Type*} [Countable A] {X : Type*} [MeasurableSpace X] {ν : Measure X}
  [IsProbabilityMeasure ν] {ψ : A → X → ℝ} {M : A → ℝ}

lemma inner_vec_left (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α) (α : A)
    (g : Lp ℝ 2 ν) : @inner ℝ _ _ (vec ν hψ hM α) g = ∫ y, ψ α y * g y ∂ν := by
  rw [L2.inner_def]
  refine integral_congr_ae ?_
  filter_upwards [(memLp_feat (ν := ν) hψ hM α).coeFn_toLp] with y h
  simp only [vec] at *
  rw [real_inner_eq_re_inner, RCLike.inner_apply, h]
  simp [mul_comm]

/-- **Weak kernel form** `⟪f, T g⟫ = ∫∫ f(x) K(x,y) g(y)`. -/
theorem YM_TONN_inner_Top_kernel (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α)
    (hMs : Summable fun α => M α ^ 2) (f g : Lp ℝ 2 ν) :
    @inner ℝ _ _ f (YM001.YM_TONN_GramTransfer.Top (vec ν hψ hM) g) =
      ∫ p, f p.1 * kern ψ p.1 p.2 * g p.2 ∂(ν.prod ν) := by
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
  have hfi : Integrable (fun x => f x) ν := (Lp.memLp f).integrable (by norm_num)
  have hgi : Integrable (fun y => g y) ν := (Lp.memLp g).integrable (by norm_num)
  let F : A → X × X → ℝ := fun α p => f p.1 * ψ α p.1 * (ψ α p.2 * g p.2)
  have hFb : ∀ α p, ‖F α p‖ ≤ M α ^ 2 * (|f p.1| * |g p.2|) := fun α p => by
    simp only [F, Real.norm_eq_abs, abs_mul, sq]
    have h1 := hM α p.1
    have h2 := hM α p.2
    have := mul_le_mul h1 h2 (abs_nonneg _) (hM0 α)
    nlinarith [abs_nonneg (f p.1), abs_nonneg (g p.2), mul_nonneg (abs_nonneg (f p.1)) (abs_nonneg (g p.2))]
  have hprod : Integrable (fun p : X × X => |f p.1| * |g p.2|) (ν.prod ν) :=
    hfi.abs.mul_prod hgi.abs
  have hFm : ∀ α, AEStronglyMeasurable (F α) (ν.prod ν) := fun α => by
    have h1 : AEStronglyMeasurable (fun p : X × X => f p.1 * ψ α p.1) (ν.prod ν) :=
      ((Lp.aestronglyMeasurable f).mul (hψ α).aestronglyMeasurable).comp_fst
    have h2 : AEStronglyMeasurable (fun p : X × X => ψ α p.2 * g p.2) (ν.prod ν) :=
      ((hψ α).aestronglyMeasurable.mul (Lp.aestronglyMeasurable g)).comp_snd
    exact h1.mul h2
  have hFi : ∀ α, Integrable (F α) (ν.prod ν) := fun α =>
    (hprod.const_mul (M α ^ 2)).mono' (hFm α) (Eventually.of_forall (hFb α))
  have hint : Summable fun α => ∫ p, ‖F α p‖ ∂(ν.prod ν) := by
    refine Summable.of_nonneg_of_le (fun α => integral_nonneg fun _ => norm_nonneg _)
      (fun α => ?_) (hMs.mul_right (∫ p, |f p.1| * |g p.2| ∂(ν.prod ν)))
    rw [← integral_const_mul]
    exact integral_mono (hFi α).norm (hprod.const_mul _) (hFb α)
  have h1 := hasSum_integral_of_summable_integral_norm hFi hint
  have hsum : (fun p => ∑' α, F α p) = fun p => f p.1 * kern ψ p.1 p.2 * g p.2 := funext fun p => by
    simp only [F, kern]
    rw [← tsum_mul_left, ← tsum_mul_right]
    exact tsum_congr fun α => by ring
  rw [hsum] at h1
  have h2 := hasSum_inner_Top hv g f
  refine h2.unique (h1.congr_fun fun α => ?_)
  rw [show (∫ p, F α p ∂(ν.prod ν)) = (∫ x, f x * ψ α x ∂ν) * ∫ y, ψ α y * g y ∂ν from
    integral_prod_mul (f := fun x => f x * ψ α x) (g := fun y => ψ α y * g y)]
  rw [inner_vec_left hψ hM α g, real_inner_comm (v α) f, inner_vec_left hψ hM α f]
  rw [show (∫ x, ψ α x * f x ∂ν) = ∫ x, f x * ψ α x ∂ν from
    integral_congr_ae (Eventually.of_forall fun x => mul_comm _ _)]
  ring

/-- **Centre invariance of the quadratic form.** If `K(Ωx, Ωy) = K(x, y)`, then `⟪Vf, T Vf⟫ = ⟪f, T f⟫`. -/
theorem YM_TONN_quad_V (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α)
    (hMs : Summable fun α => M α ^ 2) (Ω : X → X) (hΩ : MeasurePreserving Ω ν ν)
    (hinv : ∀ x y, kern ψ (Ω x) (Ω y) = kern ψ x y) (f : Lp ℝ 2 ν) :
    @inner ℝ _ _ (Vop Ω hΩ f) (YM001.YM_TONN_GramTransfer.Top (vec ν hψ hM) (Vop Ω hΩ f)) =
      @inner ℝ _ _ f (YM001.YM_TONN_GramTransfer.Top (vec ν hψ hM) f) := by
  rw [YM_TONN_inner_Top_kernel hψ hM hMs, YM_TONN_inner_Top_kernel hψ hM hMs]
  have hV : (Vop Ω hΩ f : X → ℝ) =ᵐ[ν] (f : X → ℝ) ∘ Ω := Lp.coeFn_compMeasurePreserving _ hΩ
  have hV1 : ∀ᵐ p ∂(ν.prod ν), (Vop Ω hΩ f : X → ℝ) p.1 = f (Ω p.1) :=
    Measure.QuasiMeasurePreserving.ae_eq_comp (Measure.quasiMeasurePreserving_fst) hV
  have hV2 : ∀ᵐ p ∂(ν.prod ν), (Vop Ω hΩ f : X → ℝ) p.2 = f (Ω p.2) :=
    Measure.QuasiMeasurePreserving.ae_eq_comp (Measure.quasiMeasurePreserving_snd) hV
  have hmp : MeasurePreserving (Prod.map Ω Ω) (ν.prod ν) (ν.prod ν) := hΩ.prod hΩ
  calc ∫ p, (Vop Ω hΩ f : X → ℝ) p.1 * kern ψ p.1 p.2 * (Vop Ω hΩ f : X → ℝ) p.2 ∂(ν.prod ν)
      = ∫ p, (fun q : X × X => f q.1 * kern ψ q.1 q.2 * f q.2) (Prod.map Ω Ω p) ∂(ν.prod ν) := by
        refine integral_congr_ae ?_
        filter_upwards [hV1, hV2] with p h1 h2
        simp only [Prod.map_fst, Prod.map_snd, h1, h2, hinv]
    _ = ∫ q, f q.1 * kern ψ q.1 q.2 * f q.2 ∂(ν.prod ν) := by
        have hk : Measurable fun q : X × X => kern ψ q.1 q.2 := by
          unfold kern
          exact Measurable.tsum fun α => ((hψ α).comp measurable_fst).mul ((hψ α).comp measurable_snd)
        have hg : AEStronglyMeasurable (fun q : X × X => f q.1 * kern ψ q.1 q.2 * f q.2)
            ((ν.prod ν).map (Prod.map Ω Ω)) := by
          rw [hmp.map_eq]
          exact (((Lp.aestronglyMeasurable f).comp_fst).mul hk.aestronglyMeasurable).mul
            (Lp.aestronglyMeasurable f).comp_snd
        conv_rhs => rw [← hmp.map_eq]
        rw [integral_map hmp.measurable.aemeasurable hg]

end KernelForm

/-! ### Top-eigenvector rigidity (replaces vacuum neutrality P) -/

section Rigidity

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

local notation "⟪" x ", " y "⟫" => @inner ℝ _ _ x y

/-- A unit vector attaining a **simple** top eigenvalue in the quadratic form is `±` the top eigenvector. -/
theorem YM_TONN_top_rigid (T : E →L[ℝ] E) {ι : Type*} (b : HilbertBasis ι ℝ E) (μ : ι → ℝ)
    (hb : ∀ n, T (b n) = μ n • b n) (n0 : ι) (hsimple : ∀ n, n ≠ n0 → μ n < μ n0)
    (x : E) (hx : ‖x‖ = 1) (hq : ⟪x, T x⟫ = μ n0) : ⟪b n0, x⟫ = 1 ∨ ⟪b n0, x⟫ = -1 := by
  have hb' : ∀ n, T (b n) = ((μ n : ℝ) : ℝ) • b n := hb
  have hd := YM001.YM_TONN_TransferTrace.YM_TONN_hasSum_diag T b μ hb' 1 x
  have hn := YM001.YM_TONN_TransferTrace.YM_TONN_hasSum_norm_sq b x hx
  simp only [pow_one, RCLike.re_to_real, Real.norm_eq_abs, sq_abs] at hd hn
  rw [hq] at hd
  -- Σ (μ n0 - μ n) c_n² = 0 with nonnegative terms
  have hz : HasSum (fun n => (μ n0 - μ n) * ⟪b n, x⟫ ^ 2) 0 := by
    have h1 := hn.mul_left (μ n0)
    have h2 := h1.sub hd
    simp only [mul_one, sub_self] at h2
    refine h2.congr_fun fun n => ?_
    rw [real_inner_comm x (b n)]; ring
  have hnn : ∀ n, 0 ≤ (μ n0 - μ n) * ⟪b n, x⟫ ^ 2 := fun n => by
    rcases eq_or_ne n n0 with rfl | h
    · simp
    · exact mul_nonneg (by linarith [hsimple n h]) (sq_nonneg _)
  have hzero : ∀ n, n ≠ n0 → ⟪b n, x⟫ = 0 := fun n h => by
    have := (hasSum_zero_iff_of_nonneg hnn).1 hz
    have h0 := congrFun this n
    simp only [Pi.zero_apply, mul_eq_zero, pow_eq_zero_iff, ne_eq, OfNat.ofNat_ne_zero,
      not_false_eq_true] at h0
    rcases h0 with h0 | h0
    · linarith [hsimple n h]
    · exact h0
  have hone : ⟪b n0, x⟫ ^ 2 = 1 := by
    have : HasSum (fun n => ⟪x, b n⟫ ^ 2) (⟪x, b n0⟫ ^ 2) :=
      hasSum_single n0 fun n h => by rw [real_inner_comm, hzero n h]; ring
    rw [hn.unique this, real_inner_comm]
  have hf : (⟪b n0, x⟫ - 1) * (⟪b n0, x⟫ + 1) = 0 := by nlinarith
  rcases mul_eq_zero.1 hf with h | h
  · exact Or.inl (by linarith)
  · exact Or.inr (by linarith)

end Rigidity

/-! ### The vacuum-free sector step (replaces obligation P) -/

/-- If `Zc = w₀ m + Rc`, `|Rc| ≤ R`, `0 < Zc ≤ (m + R)/2`, and either `w₀ = ±1` (simple top eigenvalue)
or `m ≤ R` (degenerate top eigenvalue), then `m ≤ 3 R`, i.e. the excited weight is at least `1/3`. -/
theorem YM_TONN_sector_step_noP (m R Rc w₀ Zc : ℝ) (hR : |Rc| ≤ R)
    (hZc : Zc = w₀ * m + Rc) (hpos : 0 < Zc) (hhalf : Zc ≤ (m + R) / 2)
    (hcase : w₀ = 1 ∨ w₀ = -1 ∨ m ≤ R) : m ≤ 3 * R := by
  have h1 := (abs_le.1 hR).1
  have h2 := (abs_le.1 hR).2
  rcases hcase with h | h | h
  · subst h; linarith
  · subst h; linarith
  · linarith [abs_nonneg Rc]

/-! ### E1 sector step at kernel level, without vacuum neutrality -/

section SectorKernel

open YM001.YM_TONN_D20Kernel

variable {A : Type*} [Countable A] {X : Type*} [MeasurableSpace X] {ν : Measure X}
  [IsProbabilityMeasure ν] {ψ : A → X → ℝ} {M : A → ℝ}

lemma nxt_id {k : ℕ} (x : Fin (k + 1) → X) (s : Fin (k + 1)) : nxt id x s = x (s + 1) := by
  induction s using Fin.lastCases with
  | last => simp [nxt, Fin.last_add_one]
  | cast t => simp [nxt, Fin.coeSucc_eq_succ]

/-- **E1 sector step (kernel level, no vacuum neutrality).** Let `T` be the feature-kernel transfer operator
with eigenbasis `φ`, eigenvalues `μ`, top index `n0`, and let `Ω` be measure preserving with
`K(Ωx,Ωy) = K(x,y)`. If the twisted cyclic integral is positive and at most half the untwisted one, then the
excited weight satisfies `μ_{n0}^ℓ ≤ 3 Σ_{n ≠ n0} μ_n^ℓ`. -/
theorem YM_TONN_sector_kernel (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α)
    (hMs : Summable fun α => M α ^ 2) (Ω : X → X) (hΩ : MeasurePreserving Ω ν ν)
    (hinv : ∀ x y, kern ψ (Ω x) (Ω y) = kern ψ x y) (k : ℕ)
    {ι : Type*} [DecidableEq ι] (b : HilbertBasis ι ℝ (Lp ℝ 2 ν)) (μ : ι → ℝ)
    (hb : ∀ n, YM001.YM_TONN_GramTransfer.Top (vec ν hψ hM) (b n) = μ n • b n)
    (hμ : ∀ n, 0 ≤ μ n) (n0 : ι) (hmax : ∀ n, μ n ≤ μ n0)
    (hpos : 0 < ∫ x, ∏ s, kern ψ (x s) (nxt Ω x s) ∂(Measure.pi fun _ : Fin (k + 1) => ν))
    (hhalf : (∫ x, ∏ s, kern ψ (x s) (nxt Ω x s) ∂(Measure.pi fun _ : Fin (k + 1) => ν)) ≤
      (∫ x, ∏ s, kern ψ (x s) (x (s + 1)) ∂(Measure.pi fun _ : Fin (k + 1) => ν)) / 2) :
    μ n0 ^ (k + 1) ≤ 3 * ∑' n, if n = n0 then 0 else μ n ^ (k + 1) := by
  set T := YM001.YM_TONN_GramTransfer.Top (vec ν hψ hM)
  set V := Vop Ω hΩ
  have hVn : ∀ x, ‖V x‖ = ‖x‖ := fun x => Lp.norm_compMeasurePreserving x hΩ
  have hw : ∀ n, |@inner ℝ _ _ (V (b n)) (b n)| ≤ 1 := fun n => by
    refine (abs_real_inner_le_norm _ _).trans ?_
    rw [hVn, b.orthonormal.1 n]; norm_num
  -- untwisted trace via Ω = id
  have hid : MeasurePreserving (id : X → X) ν ν := MeasurePreserving.id ν
  have hZ := YM_TONN_twisted_trace hψ hM hMs id hid k b μ hb
  have hVid : ∀ n, @inner ℝ _ _ (Vop id hid (b n)) (b n) = 1 := fun n => by
    have h1 : (Vop id hid (b n)) = b n := by
      apply Lp.ext
      exact (Lp.coeFn_compMeasurePreserving (b n) hid).trans (Filter.EventuallyEq.refl _ _)
    rw [h1, real_inner_self_eq_norm_sq, b.orthonormal.1 n]; norm_num
  simp only [hVid, mul_one] at hZ
  simp_rw [nxt_id] at hZ
  have hZc := YM_TONN_twisted_trace hψ hM hMs Ω hΩ k b μ hb
  set ℓ := k + 1
  set w : ι → ℝ := fun n => @inner ℝ _ _ (V (b n)) (b n)
  have hsμ : Summable fun n => μ n ^ ℓ := hZ.summable
  have hsw : Summable fun n => μ n ^ ℓ * w n := hZc.summable
  set R := ∑' n, if n = n0 then 0 else μ n ^ ℓ
  set Rc := ∑' n, if n = n0 then 0 else μ n ^ ℓ * w n
  have hZsplit : (∑' n, μ n ^ ℓ) = μ n0 ^ ℓ + R := hsμ.tsum_eq_add_tsum_ite n0
  have hZcsplit : (∑' n, μ n ^ ℓ * w n) = μ n0 ^ ℓ * w n0 + Rc := hsw.tsum_eq_add_tsum_ite n0
  have hRs : Summable fun n => if n = n0 then (0 : ℝ) else μ n ^ ℓ :=
    hsμ.of_nonneg_of_le (fun n => by split_ifs; exacts [le_rfl, pow_nonneg (hμ n) _]) (fun n => by
      split_ifs <;> simp [pow_nonneg (hμ n)])
  have hRcR : |Rc| ≤ R := by
    have hb' : ∀ n, ‖(if n = n0 then (0 : ℝ) else μ n ^ ℓ * w n)‖ ≤
        if n = n0 then 0 else μ n ^ ℓ := fun n => by
      split_ifs
      · simp
      · rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (pow_nonneg (hμ n) _)]
        exact mul_le_of_le_one_right (pow_nonneg (hμ n) _) (hw n)
    have := tsum_of_norm_bounded hRs.hasSum hb'
    simpa [Real.norm_eq_abs] using this
  rw [← hZc.tsum_eq, hZcsplit] at hpos hhalf
  rw [← hZ.tsum_eq, hZsplit] at hhalf
  have hcase : w n0 = 1 ∨ w n0 = -1 ∨ μ n0 ^ ℓ ≤ R := by
    by_cases hs : ∀ n, n ≠ n0 → μ n < μ n0
    · have hq : @inner ℝ _ _ (V (b n0)) (T (V (b n0))) = μ n0 := by
        rw [YM_TONN_quad_V hψ hM hMs Ω hΩ hinv, hb n0, inner_smul_right,
          real_inner_self_eq_norm_sq, b.orthonormal.1 n0]; ring
      have hr := YM_TONN_top_rigid T b μ hb n0 hs (V (b n0)) (by rw [hVn, b.orthonormal.1 n0]) hq
      simp only [w]; rw [real_inner_comm]
      rcases hr with h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
    · push Not at hs
      obtain ⟨n, hn, hge⟩ := hs
      right; right
      have heq : μ n = μ n0 := le_antisymm (hmax n) hge
      have : (if n = n0 then (0 : ℝ) else μ n ^ ℓ) ≤ R :=
        hRs.le_tsum n (fun j _ => by split_ifs; exacts [le_rfl, pow_nonneg (hμ j) _])
      rw [if_neg hn, heq] at this
      exact this
  exact YM_TONN_sector_step_noP (μ n0 ^ ℓ) R Rc (w n0) _ hRcR (by ring) hpos hhalf hcase

end SectorKernel

end YM001.YM_TONN_TwistTrace
