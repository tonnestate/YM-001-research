/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.PhysicalOperator).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T129 — instantiation layer for the physical operators (F1–F3, constructive core).
Peter–Weyl enters only as the existence of an orthonormal spin-network basis (classical theorem,
outside Mathlib); everything below is stated for an arbitrary Hilbert basis and is sorry-free.
-/
import Mathlib

open scoped InnerProductSpace

namespace YM001.YM_TONN_PhysicalOperator

set_option linter.unusedSectionVars false

variable {ι : Type*} {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]

/-- F1/F2 core: the electric quadratic form in a spin-network basis is a sum of nonnegative terms
`e i * ⟪b i, x⟫²` with Casimir eigenvalues `e i ≥ 0`. -/
theorem YM_TONN_electric_form_nonneg (b : HilbertBasis ι ℝ E) (e : ι → ℝ) (he : ∀ i, 0 ≤ e i) (x : E) :
    0 ≤ ∑' i, e i * (b.repr x i) ^ 2 :=
  tsum_nonneg fun i => mul_nonneg (he i) (sq_nonneg _)

/-- Electric floor (T080 §2 on the actual physical space): if every non-vacuum basis vector has
Casimir energy ≥ μ and the vacuum has energy 0, then the electric form dominates μ times the
squared distance to the vacuum direction, provided the coefficient series is summable. -/
theorem YM_TONN_electric_floor [DecidableEq ι] (b : HilbertBasis ι ℝ E) (e : ι → ℝ) (i₀ : ι) (μ : ℝ) (_hμ : 0 ≤ μ)
    (he0 : e i₀ = 0) (he : ∀ i, i ≠ i₀ → μ ≤ e i) (x : E)
    (hs : Summable fun i => e i * (b.repr x i) ^ 2)
    (h2 : Summable fun i => (b.repr x i) ^ 2) :
    μ * ∑' i, (if i = i₀ then 0 else (b.repr x i) ^ 2) ≤ ∑' i, e i * (b.repr x i) ^ 2 := by
  have h3 : Summable fun i => (if i = i₀ then (0:ℝ) else (b.repr x i) ^ 2) :=
    h2.of_nonneg_of_le (fun i => by split_ifs <;> positivity) (fun i => by split_ifs <;> simp [sq_nonneg])
  rw [← tsum_mul_left]
  refine h3.mul_left μ |>.tsum_le_tsum (fun i => ?_) hs
  by_cases hi : i = i₀
  · subst hi; simp [he0]
  · simp only [hi, ite_false]; exact mul_le_mul_of_nonneg_right (he i hi) (sq_nonneg _)

/-- F3 core: the Wilson transfer operator `T = D K D` with `D` self-adjoint and `K` positive is
positive. (`K` = electric heat kernel / character convolution with coefficients `c_j ≥ 0`,
`D = e^{-V/2}` multiplication.) -/
theorem YM_TONN_sandwich_pos (K D : E →L[ℝ] E) (hK : ∀ y, 0 ≤ ⟪K y, y⟫_ℝ)
    (hD : ∀ x y, ⟪D x, y⟫_ℝ = ⟪x, D y⟫_ℝ) (x : E) :
    0 ≤ ⟪D (K (D x)), x⟫_ℝ := by
  rw [hD]; exact hK (D x)

/-- Transfer-operator gap ⇒ mass: if `⟪T f, f⟫ ≤ λ ‖f‖²` on the vacuum complement with
`0 < λ < 1` (normalised `λ₀ = 1`) and time step `τ > 0`, then `m := -log λ / τ > 0`. -/
theorem YM_TONN_mass_pos (lam τ : ℝ) (h0 : 0 < lam) (h1 : lam < 1) (hτ : 0 < τ) :
    0 < -Real.log lam / τ := by
  have : Real.log lam < 0 := Real.log_neg h0 h1
  exact div_pos (by linarith) hτ

#print axioms YM_TONN_electric_form_nonneg
#print axioms YM_TONN_electric_floor
#print axioms YM_TONN_sandwich_pos
#print axioms YM_TONN_mass_pos

end YM001.YM_TONN_PhysicalOperator
