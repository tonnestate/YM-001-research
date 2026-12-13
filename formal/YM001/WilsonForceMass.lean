/-
YM-001 T108 — Wilson analogue of T029 Thm 1.1: test-state mass on large-force events.
Pointwise Young step and the closing algebra; the integration by parts identity
β E[F²(D_aA)²] = E[F² D_a²A] + 2E[F D_aF D_aA] with D_a²A = Σ_{p∋e} Re U_p ∈ [−6,6]
uses UVHolonomy.second_deriv_unit (D_a² Re(YU) = −Re(YU)). Standard axioms only.
-/
import Mathlib

namespace YM001.WilsonForceMass

/-- Pointwise Young: 2 f g a ≤ (β/2) f² a² + (2/β) g²  (β > 0). -/
theorem young_pt (β f g a : ℝ) (hβ : 0 < β) :
    2 * (f * g * a) ≤ β / 2 * (f ^ 2 * a ^ 2) + 2 / β * g ^ 2 := by
  have key : 0 ≤ (β * f * a - 2 * g) ^ 2 := sq_nonneg _
  have e : β / 2 * (f ^ 2 * a ^ 2) + 2 / β * g ^ 2 - 2 * (f * g * a)
      = (β * f * a - 2 * g) ^ 2 / (2 * β) := by field_simp; ring
  have : 0 ≤ (β * f * a - 2 * g) ^ 2 / (2 * β) := by positivity
  linarith

/-- Closing algebra: β X = S + T, S ≤ 6N, T ≤ (β/2)X + (2/β)W ⇒ X ≤ (12/β)N + (4/β²)W. -/
theorem force_mass (β X S T N W : ℝ) (hβ : 0 < β) (hid : β * X = S + T)
    (hS : S ≤ 6 * N) (hT : T ≤ β / 2 * X + 2 / β * W) :
    X ≤ 12 / β * N + 4 / β ^ 2 * W := by
  have h1 : β / 2 * X ≤ 6 * N + 2 / β * W := by linarith
  have h2 : X ≤ (6 * N + 2 / β * W) * (2 / β) := by
    have hm := mul_le_mul_of_nonneg_right h1 (by positivity : (0:ℝ) ≤ 2 / β)
    have e : β / 2 * X * (2 / β) = X := by field_simp
    linarith
  calc X ≤ (6 * N + 2 / β * W) * (2 / β) := h2
    _ = 12 / β * N + 4 / β ^ 2 * W := by field_simp; ring

/-- Relative size of the nonabelian single-link surplus: Ric = 2 against |β Hess A_e| ≤ 6β. -/
theorem surplus_ratio (β : ℝ) (hβ : 1 ≤ β) : 2 / (6 * β) ≤ 1 / 3 := by
  rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith

#print axioms young_pt
#print axioms force_mass
#print axioms surplus_ratio

/-- Recursive two-block certificate blow-up: per level factor 1/(1−ω) ≥ 1+ω, so k levels give ≥ 1 + kω. -/
theorem scheme_blowup (ω : ℝ) (hω0 : 0 ≤ ω) (hω1 : ω < 1) (k : ℕ) :
    1 + k * ω ≤ (1 / (1 - ω)) ^ k := by
  have h1 : 1 + ω ≤ 1 / (1 - ω) := by
    rw [le_div_iff₀ (by linarith)]; nlinarith
  calc 1 + k * ω ≤ (1 + ω) ^ k := one_add_mul_le_pow (by linarith) k
    _ ≤ (1 / (1 - ω)) ^ k := pow_le_pow_left₀ (by linarith) h1 k

/-- Separator count: crossing plaquettes with z₂ even on a face of side n give
    ⌊(n−1)/2⌋·n² disjoint endpoint pairs, and 2⌊(n−1)/2⌋ ≥ n − 2. -/
theorem pair_count (n : ℕ) : n - 2 ≤ 2 * ((n - 1) / 2) := by omega

/-- Two-block gap from R₄: σ₁⁴ ≤ R₄ − 1 ⇒ 1 − σ₁ ≥ 1 − t whenever t⁴ = R₄ − 1, t ≥ 0. -/
theorem gap_from_r4 (σ t : ℝ) (_hσ : 0 ≤ σ) (ht : 0 ≤ t) (h : σ ^ 4 ≤ t ^ 4) : 1 - t ≤ 1 - σ := by
  have : σ ≤ t := le_of_pow_le_pow_left₀ (by norm_num) ht h
  linarith

#print axioms scheme_blowup
#print axioms pair_count
#print axioms gap_from_r4

end YM001.WilsonForceMass
