/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# D20, kernel layer: cyclic kernel integrals are traces of the Gram transfer operator

For a feature expansion `K(x,y) = Σ_α ψ_α(x) ψ_α(y)` with `|ψ_α| ≤ M_α`, `Σ M_α² < ∞` on a
probability space, the cyclic integral `∫ Π_{t : Fin ℓ} K(x_t, x_{t+1}) d ν^ℓ` (periodic chain of
`ℓ` time slices, exactly the transfer factorisation of the Wilson integral) equals
`Σ_a Π_t G(a t, a (t+1))`, `G(α,β) = ∫ ψ_α ψ_β`. No `sorry`, no axioms.
-/
import Mathlib

open Filter Topology MeasureTheory

namespace YM001.YM_TONN_CyclicKernel

variable {A : Type*}

lemma mul_aux {B : Type*} (u : A → ℝ) (w : B → ℝ) (s : ℝ) (h1 : Summable fun α => ‖u α‖)
    (h2 : Summable fun b => ‖w b‖) (h3 : HasSum w s) :
    Summable (fun p : A × B => ‖u p.1 * w p.2‖) ∧
      HasSum (fun p : A × B => u p.1 * w p.2) ((∑' α, u α) * s) := by
  have hn : Summable fun p : A × B => ‖u p.1‖ * ‖w p.2‖ :=
    summable_mul_of_summable_norm (f := fun α => ‖u α‖) (g := fun b => ‖w b‖)
      (by simpa using h1) (by simpa using h2)
  exact ⟨by simpa [norm_mul] using hn, h1.of_norm.hasSum.mul h3 (summable_mul_of_summable_norm h1 h2)⟩

/-- A finite product of absolutely convergent real series is the sum over multi-indices. -/
theorem hasSum_prod_fin (n : ℕ) : ∀ (f : Fin n → A → ℝ), (∀ t, Summable fun α => ‖f t α‖) →
    Summable (fun a : Fin n → A => ‖∏ t, f t (a t)‖) ∧
      HasSum (fun a : Fin n → A => ∏ t, f t (a t)) (∏ t, ∑' α, f t α) := by
  induction n with
  | zero =>
    intro f _
    have h0 : ∀ g : (Fin 0 → A) → ℝ, HasSum g (g Fin.elim0) := fun g =>
      hasSum_single _ fun b hb => (hb (Subsingleton.elim _ _)).elim
    refine ⟨(h0 _).summable, ?_⟩
    have := h0 (fun a : Fin 0 → A => ∏ t, f t (a t))
    simpa using this
  | succ n ih =>
    intro f hf
    obtain ⟨ih1, ih2⟩ := ih (fun t => f t.succ) (fun t => hf t.succ)
    obtain ⟨k1, k2⟩ := mul_aux (f 0) _ _ (hf 0) ih1 ih2
    let e := Fin.consEquiv (fun _ : Fin (n + 1) => A)
    have hc : ∀ p : A × (Fin n → A), (∏ t, f t (e p t)) = f 0 p.1 * ∏ t, f t.succ (p.2 t) :=
      fun p => by
        simp only [e, Fin.consEquiv, Equiv.coe_fn_mk, Fin.prod_univ_succ, Fin.cons_zero,
          Fin.cons_succ]
    refine ⟨e.summable_iff.1 ?_, ?_⟩
    · exact k1.congr fun p => by simp only [Function.comp_apply, hc]
    · rw [Fin.prod_univ_succ]
      exact e.hasSum_iff.1 (k2.congr_fun fun p => by simp only [Function.comp_apply, hc])

section Cyclic

variable {X : Type*} [MeasurableSpace X] (ν : Measure X) [IsProbabilityMeasure ν]
  [Countable A] (ψ : A → X → ℝ) (M : A → ℝ)

/-- Feature kernel `K(x,y) = Σ_α ψ_α(x) ψ_α(y)`. -/
noncomputable def kern (x y : X) : ℝ := ∑' α, ψ α x * ψ α y

/-- Gram matrix `G(α,β) = ∫ ψ_α ψ_β`. -/
noncomputable def gram (α β : A) : ℝ := ∫ x, ψ α x * ψ β x ∂ν

variable {ψ M}

lemma summable_feat (hM : ∀ α x, |ψ α x| ≤ M α) (hMs : Summable fun α => M α ^ 2) (x y : X) :
    Summable fun α => ‖ψ α x * ψ α y‖ :=
  Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun α => by
    rw [Real.norm_eq_abs, abs_mul, sq]
    exact mul_le_mul (hM α x) (hM α y) (abs_nonneg _) ((abs_nonneg _).trans (hM α x))) hMs

/-- **Cyclic kernel integral = Gram cyclic sum** (transfer factorisation, D20). -/
theorem hasSum_cyclic (hψ : ∀ α, Measurable (ψ α)) (hM : ∀ α x, |ψ α x| ≤ M α)
    (hMs : Summable fun α => M α ^ 2) (ℓ : ℕ) [NeZero ℓ] :
    HasSum (fun a : Fin ℓ → A => ∏ t, gram ν ψ (a t) (a (t + 1)))
      (∫ x, ∏ t, kern ψ (x t) (x (t + 1)) ∂(Measure.pi fun _ : Fin ℓ => ν)) := by
  set μ := Measure.pi fun _ : Fin ℓ => ν
  let F : (Fin ℓ → A) → (Fin ℓ → X) → ℝ := fun a x =>
    ∏ t, ψ (a t) (x t) * ψ (a t) (x (t + 1))
  have hX : Nonempty X := nonempty_of_isProbabilityMeasure ν
  have hM0 : ∀ α, 0 ≤ M α := fun α => (abs_nonneg _).trans (hM α (Classical.arbitrary X))
  -- pointwise expansion
  have hpt : ∀ x : Fin ℓ → X, HasSum (fun a => F a x) (∏ t, kern ψ (x t) (x (t + 1))) := fun x =>
    (hasSum_prod_fin ℓ (fun t α => ψ α (x t) * ψ α (x (t + 1)))
      (fun t => summable_feat hM hMs _ _)).2
  have hFm : ∀ a, Measurable (F a) := fun a =>
    Finset.measurable_prod _ fun t _ =>
      ((hψ _).comp (measurable_pi_apply _)).mul ((hψ _).comp (measurable_pi_apply _))
  have hFb : ∀ a x, ‖F a x‖ ≤ ∏ t, M (a t) ^ 2 := fun a x => by
    simp only [F, norm_prod]
    refine Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun t _ => ?_
    rw [Real.norm_eq_abs, abs_mul, sq]
    exact mul_le_mul (hM _ _) (hM _ _) (abs_nonneg _) (hM0 _)
  have hFi : ∀ a, Integrable (F a) μ := fun a =>
    Integrable.of_bound (hFm a).aestronglyMeasurable _ (Eventually.of_forall (hFb a))
  have hMsum : Summable fun a : Fin ℓ → A => ∏ t, M (a t) ^ 2 := by
    have := (hasSum_prod_fin ℓ (fun _ α => M α ^ 2) (fun _ => by simpa using hMs)).1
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
  have hsum : (fun x => ∑' a, F a x) = fun x => ∏ t, kern ψ (x t) (x (t + 1)) :=
    funext fun x => (hpt x).tsum_eq
  rw [hsum] at h1
  refine h1.congr_fun fun a => ?_
  -- evaluate one term
  have hre : ∀ x : Fin ℓ → X, F a x = ∏ s, (ψ (a s) (x s) * ψ (a (s - 1)) (x s)) := fun x => by
    simp only [F, Finset.prod_mul_distrib]
    congr 1
    exact (Fintype.prod_equiv (Equiv.addRight (1 : Fin ℓ)) _ _ fun t => by simp).trans rfl
  simp_rw [hre]
  rw [integral_fintype_prod_eq_prod (f := fun s y => ψ (a s) y * ψ (a (s - 1)) y)]
  exact Fintype.prod_equiv (Equiv.addRight (1 : Fin ℓ)) _ _ fun t => by
    simp only [gram, Equiv.coe_addRight, add_sub_cancel_right]
    exact integral_congr_ae (Eventually.of_forall fun x => mul_comm _ _)

end Cyclic

end YM001.YM_TONN_CyclicKernel
