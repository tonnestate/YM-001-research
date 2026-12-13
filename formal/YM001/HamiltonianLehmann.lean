/-
YM-001 T110 — Hamiltonian G₂ (Temple–Lehmann) certificate cores: scalar Schur step and the Rayleigh bound for
translated local trial functions with disjoint gradient supports. Standard axioms only.
-/
import Mathlib

namespace YM001.HamiltonianLehmann

/-- Scalar Schur step (rank-one V): with d ≥ c > m, the 2×2 form [[g₁−m, −b],[−b, d−m]] is ≥ 0 if
    b² ≤ (c−m)(g₁−m); here b² = ĝ₂ − ĝ₁². -/
theorem schur_scalar (g1 b d c m x y : ℝ) (hcm : m < c) (hd : c ≤ d)
    (hS : b ^ 2 ≤ (c - m) * (g1 - m)) :
    0 ≤ (g1 - m) * x ^ 2 - 2 * b * x * y + (d - m) * y ^ 2 := by
  have hcm' : 0 < c - m := by linarith
  have hg : 0 ≤ g1 - m := by
    have := sq_nonneg b
    by_contra h; push Not at h; nlinarith
  have key : 0 ≤ (c - m) * ((g1 - m) * x ^ 2 - 2 * b * x * y + (c - m) * y ^ 2) := by
    nlinarith [sq_nonneg ((c - m) * y - b * x), mul_nonneg hg (sq_nonneg x)]
  have h2 : 0 ≤ (g1 - m) * x ^ 2 - 2 * b * x * y + (c - m) * y ^ 2 := by
    by_contra h; push Not at h; nlinarith
  nlinarith [sq_nonneg y]

/-- Rayleigh bound: Σc²e / Σc²v ≤ e/v when the numerator splits (disjoint gradient supports) and the
    Gram is bounded below by v|c|² (conditional independence given the outside paths). -/
theorem rayleigh_bound (N D e v : ℝ) (hv : 0 < v) (hD : 0 < D) (hN : N ≤ e * (D / v)) :
    N / D ≤ e / v := by
  rw [div_le_div_iff₀ hD hv]
  have h1 : N * v ≤ e * (D / v) * v := mul_le_mul_of_nonneg_right hN hv.le
  have h2 : e * (D / v) * v = e * D := by field_simp
  linarith

#print axioms schur_scalar
#print axioms rayleigh_bound

end YM001.HamiltonianLehmann
