/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.HaarPoissonCertificate).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T116 — Haar–Poisson loop certificate: truncated-exponential derivative defect, gradient identity
for B = g(βA)∇u, Taylor-YM_TONN_tail decay, Lagrange SOS identity (instance), Cauchy–Schwarz for functionals.
Standard axioms only.
-/
import Mathlib

namespace YM001.YM_TONN_HaarPoissonCertificate

open Finset

/-- Derivative defect of the truncated exponential: T_M′ − T_M = −x^M/M!, where
    T_M = Σ_{k≤M} x^k/k! and T_M′ = Σ_{k<M} x^k/k!. -/
theorem YM_TONN_trunc_exp_defect (x : ℝ) (M : ℕ) :
    (∑ k ∈ range M, x ^ k / k.factorial) - ∑ k ∈ range (M + 1), x ^ k / k.factorial
      = -(x ^ M / M.factorial) := by
  rw [sum_range_succ]; ring

/-- Gradient identity (one link, one direction, scalar shadow): with D(g) = β g′ DA,
    D(g·Du) − β g DA Du = g D²u + β (g′ − g) DA Du. -/
theorem YM_TONN_gradient_identity (g g' β DA Du D2u : ℝ) :
    (β * g' * DA * Du + g * D2u) - β * g * DA * Du = g * D2u + β * (g' - g) * DA * Du := by ring

/-- Taylor YM_TONN_tail: if e·X ≤ e^{−2}(N+1) then (eX/(N+1))^{N+1} ≤ e^{−2(N+1)}. -/
theorem YM_TONN_tail_decay (X : ℝ) (N : ℕ) (hX : 0 ≤ X)
    (h : Real.exp 1 * X ≤ Real.exp (-2) * (N + 1)) :
    (Real.exp 1 * X / (N + 1)) ^ (N + 1) ≤ Real.exp (-(2 * (N + 1))) := by
  have hN : (0 : ℝ) < N + 1 := by positivity
  have h1 : Real.exp 1 * X / (N + 1) ≤ Real.exp (-2) := by rw [div_le_iff₀ hN]; linarith
  have h0 : 0 ≤ Real.exp 1 * X / (N + 1) := by positivity
  calc (Real.exp 1 * X / (N + 1)) ^ (N + 1) ≤ Real.exp (-2) ^ (N + 1) := pow_le_pow_left₀ h0 h1 _
    _ = Real.exp (-(2 * (N + 1))) := by rw [← Real.exp_nat_mul]; push_cast; ring_nf

/-- Lagrange SOS identity (three terms): (Σp²)(Σφ²) − (Σpφ)² = Σ_{i<j} (p_iφ_j − p_jφ_i)². -/
theorem YM_TONN_lagrange3 (p1 p2 p3 f1 f2 f3 : ℝ) :
    (p1 ^ 2 + p2 ^ 2 + p3 ^ 2) * (f1 ^ 2 + f2 ^ 2 + f3 ^ 2) - (p1 * f1 + p2 * f2 + p3 * f3) ^ 2
      = (p1 * f2 - p2 * f1) ^ 2 + (p1 * f3 - p3 * f1) ^ 2 + (p2 * f3 - p3 * f2) ^ 2 := by ring

/-- Cauchy–Schwarz for a positive functional (scalar shadow): ℓ(t²h² ...) form:
    if ℓ((th − g)²) ≥ 0 for all t then ℓ(hg)² ≤ ℓ(h²)ℓ(g²) (discriminant). -/
theorem YM_TONN_functional_cs (a b c : ℝ) (h : ∀ t : ℝ, 0 ≤ t ^ 2 * a - 2 * t * b + c) (ha : 0 < a) :
    b ^ 2 ≤ a * c := by
  have := h (b / a)
  have e : (b / a) ^ 2 * a - 2 * (b / a) * b + c = c - b ^ 2 / a := by field_simp; ring
  rw [e] at this
  have : b ^ 2 / a ≤ c := by linarith
  rwa [div_le_iff₀ ha, mul_comm] at this

#print axioms YM_TONN_trunc_exp_defect
#print axioms YM_TONN_gradient_identity
#print axioms YM_TONN_tail_decay
#print axioms YM_TONN_lagrange3
#print axioms YM_TONN_functional_cs

end YM001.YM_TONN_HaarPoissonCertificate
