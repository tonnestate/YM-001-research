/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Observable-inserted cyclic kernel integrals = inserted transfer traces (D20 for correlators)

For a feature kernel `K(x,y) = Σ_α ψ_α(x) ψ_α(y)` (as in `YM_TONN_D20Kernel`) and bounded
measurable insertions `g_t`:

  `∫ Π_t g_t(x_t) Π_t K(x_t, x_{t+1}) dν^ℓ = Σ_n ⟪b_n, (S₀ T S₁ T ⋯ T S_{ℓ-1}) T b_n⟫`

with `S_t` the multiplication operator by `g_{t+1}` on `L²(ν)` (Mathlib `holderL`) and `b` an
eigenbasis of `T`. Generalises `YM_TONN_CyclicKernel.hasSum_cyclic` (all `g_t = 1`).
No `sorry`, no axioms.
-/
import YM001.YM_TONN_D20Kernel
import YM001.YM_TONN_InsertTrace

open Filter Topology MeasureTheory ENNReal

namespace YM001.YM_TONN_InsertKernel

open YM001.YM_TONN_GramTransfer YM001.YM_TONN_CyclicKernel YM001.YM_TONN_GramChain
  YM001.YM_TONN_D20Kernel YM001.YM_TONN_InsertTrace

local notation "⟪" x ", " y "⟫" => @inner ℝ _ _ x y

section MulOp

variable {X : Type*} [MeasurableSpace X] (ν : Measure X) [IsProbabilityMeasure ν]

/-- Multiplication operator by `w` on `L²(ν)` (`0` if `w ∉ L^∞`). -/
noncomputable def mulOp (w : X → ℝ) : Lp ℝ 2 ν →L[ℝ] Lp ℝ 2 ν := by
  classical
  exact if h : MemLp w ∞ ν then (ContinuousLinearMap.mul ℝ ℝ).holderL ν ∞ 2 2 (h.toLp w) else 0

variable {ν}

lemma memLp_top_of_bdd {w : X → ℝ} (hw : Measurable w) {C : ℝ} (hC : ∀ x, |w x| ≤ C) :
    MemLp w ∞ ν :=
  memLp_top_of_bound hw.aestronglyMeasurable C (Eventually.of_forall fun x => by
    rw [Real.norm_eq_abs]; exact hC x)

lemma coeFn_mulOp {w : X → ℝ} (h : MemLp w ∞ ν) (f : Lp ℝ 2 ν) :
    mulOp ν w f =ᵐ[ν] fun x => w x * f x := by
  unfold mulOp
  rw [dif_pos h]
  simp only [ContinuousLinearMap.holderL_apply_apply]
  filter_upwards [(ContinuousLinearMap.mul ℝ ℝ).coeFn_holder (r := 2) (h.toLp w) f, h.coeFn_toLp]
    with x h1 h2
  rw [h1, h2]; rfl

lemma inner_mulOp {w : X → ℝ} (h : MemLp w ∞ ν) (f g : Lp ℝ 2 ν) :
    ⟪f, mulOp ν w g⟫ = ∫ x, f x * (w x * g x) ∂ν := by
  rw [L2.inner_def]
  refine integral_congr_ae ?_
  filter_upwards [coeFn_mulOp h g] with x hx
  rw [hx, real_inner_eq_re_inner, RCLike.inner_apply]
  simp [mul_comm]

lemma mulOp_symm {w : X → ℝ} (h : MemLp w ∞ ν) (f g : Lp ℝ 2 ν) :
    ⟪mulOp ν w f, g⟫ = ⟪f, mulOp ν w g⟫ := by
  rw [real_inner_comm, inner_mulOp h, inner_mulOp h]
  exact integral_congr_ae (Eventually.of_forall fun x => by ring)

lemma mulOp_mul {w₁ w₂ : X → ℝ} (h₁ : MemLp w₁ ∞ ν) (h₂ : MemLp w₂ ∞ ν)
    (h₁₂ : MemLp (fun x => w₁ x * w₂ x) ∞ ν) :
    mulOp ν (fun x => w₁ x * w₂ x) = mulOp ν w₁ * mulOp ν w₂ := by
  ext1 f
  refine Lp.ext ?_
  filter_upwards [coeFn_mulOp h₁₂ f, coeFn_mulOp h₁ (mulOp ν w₂ f), coeFn_mulOp h₂ f]
    with x a b c
  rw [ContinuousLinearMap.mul_apply, a, b, c]; ring

lemma mulOp_one : mulOp ν (fun _ : X => (1 : ℝ)) = 1 := by
  ext1 f
  refine Lp.ext ?_
  filter_upwards [coeFn_mulOp (memLp_top_const (μ := ν) (1 : ℝ)) f] with x a
  rw [a, one_mul]; rfl

lemma norm_mulOp_le {w : X → ℝ} (hw : Measurable w) {C : ℝ} (hC : ∀ x, |w x| ≤ C)
    (f : Lp ℝ 2 ν) : ‖mulOp ν w f‖ ≤ C * ‖f‖ := by
  have h := memLp_top_of_bdd (ν := ν) hw hC
  unfold mulOp
  rw [dif_pos h]
  simp only [ContinuousLinearMap.holderL_apply_apply]
  refine ((ContinuousLinearMap.mul ℝ ℝ).norm_holder_apply_apply_le _ _).trans ?_
  have hB : ‖ContinuousLinearMap.mul ℝ ℝ‖ ≤ 1 := ContinuousLinearMap.opNorm_mul_le ℝ ℝ
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have hC0 : 0 ≤ C := (abs_nonneg _).trans (hC (Classical.arbitrary X))
  have hw' : ‖h.toLp w‖ ≤ C := by
    have := Lp.norm_le_of_ae_bound (p := ∞) (μ := ν) (f := h.toLp w) (C := C) hC0
      (by filter_upwards [h.coeFn_toLp] with x hx; rw [hx, Real.norm_eq_abs]; exact hC x)
    simpa using this
  calc ‖ContinuousLinearMap.mul ℝ ℝ‖ * ‖h.toLp w‖ * ‖f‖ ≤ 1 * C * ‖f‖ := by
        gcongr
    _ = C * ‖f‖ := by ring

end MulOp

section Cyclic

variable {A : Type*} [Countable A] {X : Type*} [MeasurableSpace X] (ν : Measure X)
  [IsProbabilityMeasure ν] (ψ : A → X → ℝ) {M : A → ℝ}

/-- Weighted Gram matrix `∫ ψ_α ψ_β w`. -/
noncomputable def wgram (w : X → ℝ) (α β : A) : ℝ := ∫ x, ψ α x * ψ β x * w x ∂ν

variable {ψ}

/-- **Inserted cyclic kernel integral = weighted Gram cyclic sum.** -/
theorem hasSum_cyclic_w (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α)
    (hMs : Summable fun α => M α ^ 2) (ℓ : ℕ) [NeZero ℓ] (g : Fin ℓ → X → ℝ)
    (hg : ∀ t, Measurable (g t)) {C : ℝ} (hgC : ∀ t x, |g t x| ≤ C) :
    HasSum (fun a : Fin ℓ → A => ∏ t, wgram ν ψ (g (t + 1)) (a t) (a (t + 1)))
      (∫ x, (∏ t, g t (x t)) * ∏ t, kern ψ (x t) (x (t + 1)) ∂(Measure.pi fun _ : Fin ℓ => ν)) := by
  set μ := Measure.pi fun _ : Fin ℓ => ν
  let F : (Fin ℓ → A) → (Fin ℓ → X) → ℝ := fun a x =>
    (∏ t, g t (x t)) * ∏ t, ψ (a t) (x t) * ψ (a t) (x (t + 1))
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have hM0 : ∀ α, 0 ≤ M α := fun α => (abs_nonneg _).trans (hM α (Classical.arbitrary X))
  have hC0 : 0 ≤ C := (abs_nonneg _).trans (hgC 0 (Classical.arbitrary X))
  have hpt : ∀ x : Fin ℓ → X, HasSum (fun a => F a x)
      ((∏ t, g t (x t)) * ∏ t, kern ψ (x t) (x (t + 1))) := fun x =>
    ((hasSum_prod_fin ℓ (fun t α => ψ α (x t) * ψ α (x (t + 1)))
      (fun t => summable_feat hM hMs _ _)).2).mul_left _
  have hFm : ∀ a, Measurable (F a) := fun a =>
    (Finset.measurable_prod _ fun t _ => (hg t).comp (measurable_pi_apply _)).mul
      (Finset.measurable_prod _ fun t _ =>
        ((hψ _).comp (measurable_pi_apply _)).mul ((hψ _).comp (measurable_pi_apply _)))
  have hFb : ∀ a x, ‖F a x‖ ≤ C ^ ℓ * ∏ t, M (a t) ^ 2 := fun a x => by
    simp only [F, norm_mul, norm_prod]
    refine mul_le_mul ?_ ?_ (Finset.prod_nonneg fun _ _ => by positivity) (pow_nonneg hC0 _)
    · calc ∏ t, ‖g t (x t)‖ ≤ ∏ _t : Fin ℓ, C :=
            Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun t _ => by
              rw [Real.norm_eq_abs]; exact hgC t _
        _ = C ^ ℓ := by simp
    · refine Finset.prod_le_prod₀ (fun _ _ => by positivity) fun t _ => ?_
      rw [Real.norm_eq_abs, Real.norm_eq_abs, sq]
      exact mul_le_mul (hM _ _) (hM _ _) (abs_nonneg _) (hM0 _)
  have hFi : ∀ a, Integrable (F a) μ := fun a =>
    Integrable.of_bound (hFm a).aestronglyMeasurable _ (Eventually.of_forall (hFb a))
  have hMsum : Summable fun a : Fin ℓ → A => C ^ ℓ * ∏ t, M (a t) ^ 2 := by
    have := (hasSum_prod_fin ℓ (fun _ α => M α ^ 2) (fun _ => by simpa using hMs)).1
    refine (this.congr fun a => ?_).mul_left _
    rw [Real.norm_eq_abs, abs_of_nonneg (Finset.prod_nonneg fun t _ => sq_nonneg _)]
  have hint : Summable fun a => ∫ x, ‖F a x‖ ∂μ := by
    refine Summable.of_nonneg_of_le (fun a => integral_nonneg fun _ => norm_nonneg _)
      (fun a => ?_) hMsum
    have := norm_integral_le_of_norm_le_const (μ := μ) (f := fun x => ‖F a x‖)
      (Eventually.of_forall fun x => by rw [norm_norm]; exact hFb a x)
    simp only [probReal_univ, mul_one, Real.norm_eq_abs] at this
    exact (le_abs_self _).trans this
  have h1 := hasSum_integral_of_summable_integral_norm hFi hint
  have hsum : (fun x => ∑' a, F a x) =
      fun x => (∏ t, g t (x t)) * ∏ t, kern ψ (x t) (x (t + 1)) :=
    funext fun x => (hpt x).tsum_eq
  rw [hsum] at h1
  refine h1.congr_fun fun a => ?_
  have hre : ∀ x : Fin ℓ → X,
      F a x = ∏ s, (ψ (a s) (x s) * ψ (a (s - 1)) (x s) * g s (x s)) := fun x => by
    simp only [F, Finset.prod_mul_distrib]
    rw [mul_comm]
    congr 1
    congr 1
    exact (Fintype.prod_equiv (Equiv.addRight (1 : Fin ℓ)) _ _ fun t => by simp).trans rfl
  simp_rw [hre]
  rw [integral_fintype_prod_eq_prod (f := fun s y => ψ (a s) y * ψ (a (s - 1)) y * g s y)]
  exact Fintype.prod_equiv (Equiv.addRight (1 : Fin ℓ)) _ _ fun t => by
    simp only [wgram, Equiv.coe_addRight, add_sub_cancel_right]
    exact integral_congr_ae (Eventually.of_forall fun x => by ring)

lemma wgram_eq (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α) {w : X → ℝ}
    (h : MemLp w ∞ ν) (α β : A) :
    wgram ν ψ w α β = ⟪vec ν hψ hM α, mulOp ν w (vec ν hψ hM β)⟫ := by
  rw [inner_mulOp h, wgram]
  refine integral_congr_ae ?_
  filter_upwards [(memLp_feat (ν := ν) hψ hM α).coeFn_toLp,
    (memLp_feat (ν := ν) hψ hM β).coeFn_toLp] with x h1 h2
  simp only [vec] at *
  rw [h1, h2]; ring

lemma abs_wgram_le (hM : ∀ α x, |ψ α x| ≤ M α) {w : X → ℝ} {C : ℝ} (hC : ∀ x, |w x| ≤ C)
    (α β : A) : |wgram ν ψ w α β| ≤ C * (M α * M β) := by
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have hM0 : ∀ α, 0 ≤ M α := fun α => (abs_nonneg _).trans (hM α (Classical.arbitrary X))
  have := norm_integral_le_of_norm_le_const (μ := ν) (f := fun x => ψ α x * ψ β x * w x)
    (C := C * (M α * M β)) (Eventually.of_forall fun x => by
      rw [Real.norm_eq_abs, abs_mul, abs_mul, mul_comm C]
      exact mul_le_mul (mul_le_mul (hM α x) (hM β x) (abs_nonneg _) (hM0 _)) (hC x)
        (abs_nonneg _) (mul_nonneg (hM0 _) (hM0 _)))
  simpa [wgram] using this

/-- The insertion family `S_t = mulOp (g_{t+1})` for `t < ℓ`, `1` beyond. -/
noncomputable def insS (ℓ : ℕ) [NeZero ℓ] (g : Fin ℓ → X → ℝ) (t : ℕ) :
    Lp ℝ 2 ν →L[ℝ] Lp ℝ 2 ν :=
  if t < ℓ then mulOp ν (g (Fin.ofNat ℓ t + 1)) else 1

/-- **D20 for correlators, kernel form**: the inserted cyclic kernel integral is the inserted
trace `Σ_n ⟪b_n, (S₀ T ⋯ T S_k) T b_n⟫` in any Hilbert basis `b`. -/
theorem hasSum_inserted_trace (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α)
    (hMs : Summable fun α => M α ^ 2) (k : ℕ) (g : Fin (k + 1) → X → ℝ)
    (hg : ∀ t, Measurable (g t)) {C : ℝ} (hgC : ∀ t x, |g t x| ≤ C)
    {ι : Type*} (b : HilbertBasis ι ℝ (Lp ℝ 2 ν)) :
    HasSum (fun n => ⟪b n, (opChain (vec ν hψ hM) k (insS ν (k + 1) g) *
        Top (vec ν hψ hM)) (b n)⟫)
      (∫ x, (∏ t, g t (x t)) * ∏ t, kern ψ (x t) (x (t + 1))
        ∂(Measure.pi fun _ : Fin (k + 1) => ν)) := by
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have hM0 : ∀ α, 0 ≤ M α := fun α => (abs_nonneg _).trans (hM α (Classical.arbitrary X))
  have hC0 : 0 ≤ C := (abs_nonneg _).trans (hgC 0 (Classical.arbitrary X))
  set v := vec ν hψ hM
  set C' := max C 1
  set M' : A → ℝ := fun α => √C' * M α
  have hC'1 : 1 ≤ C' := le_max_right _ _
  have hsq : √C' * √C' = C' := Real.mul_self_sqrt (by linarith)
  have hM'0 : ∀ α, 0 ≤ M' α := fun α => mul_nonneg (Real.sqrt_nonneg _) (hM0 α)
  have hM's : Summable fun α => M' α ^ 2 :=
    (hMs.mul_left C').congr fun α => by simp only [M', mul_pow, Real.sq_sqrt (by linarith : (0:ℝ) ≤ C')]
  have hv : Summable fun α => ‖v α‖ ^ 2 := by
    refine Summable.of_nonneg_of_le (fun _ => sq_nonneg _) (fun α => ?_) hMs
    rw [← real_inner_self_eq_norm_sq, inner_vec]
    exact (le_abs_self _).trans ((abs_gram_le hM α α).trans (by rw [sq]))
  have hS : ∀ t α β, |⟪v α, insS ν (k + 1) g t (v β)⟫| ≤ M' α * M' β := fun t α β => by
    have hMM : M' α * M' β = C' * (M α * M β) := by
      have e : M' α * M' β = (√C' * √C') * (M α * M β) := by simp only [M']; ring
      rw [e, hsq]
    rw [hMM]
    unfold insS
    split_ifs
    · rw [← wgram_eq ν hψ hM (memLp_top_of_bdd (hg _) (hgC _))]
      exact (abs_wgram_le ν hM (hgC _) α β).trans
        (mul_le_mul_of_nonneg_right (le_max_left _ _) (mul_nonneg (hM0 _) (hM0 _)))
    · rw [ContinuousLinearMap.one_apply, inner_vec]
      exact (abs_gram_le hM α β).trans (le_mul_of_one_le_left (mul_nonneg (hM0 _) (hM0 _)) hC'1)
  have h1 := hasSum_cyclic_w ν hψ hM hMs (k + 1) g hg hgC
  have h2 := hasSum_cyclic_chainS hv hM'0 hM's k (insS ν (k + 1) g) hS
  have h3 := hasSum_trace_ins hv b (opChain v k (insS ν (k + 1) g))
  have heq : (fun a : Fin (k + 1) → A => ∏ t, wgram ν ψ (g (t + 1)) (a t) (a (t + 1))) =
      fun a => ∏ t : Fin (k + 1), ⟪v (a t), insS ν (k + 1) g t (v (a (t + 1)))⟫ := by
    funext a
    refine Finset.prod_congr rfl fun t _ => ?_
    unfold insS
    rw [if_pos t.isLt, Fin.ofNat_val_eq_self]
    exact wgram_eq ν hψ hM (memLp_top_of_bdd (hg _) (hgC _)) _ _
  rw [heq] at h1
  rw [h1.unique h2]
  exact h3

end Cyclic

end YM001.YM_TONN_InsertKernel
