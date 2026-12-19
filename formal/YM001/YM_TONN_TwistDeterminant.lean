/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.TwistDeterminant).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T102 — exact twisted determinant reconstruction (Chebyshev product), coth identity and
exponential YM_TONN_tail, walk-expansion comparison, exact second-order structure of the SU(2) Wilson
plaquette (covariant-Laplacian part + curvature part). Standard axioms only.
-/
import Mathlib

open Real Finset

namespace YM001.YM_TONN_TwistDeterminant

/-- One YM_TONN_factor: 2 cosh γ − 2 cos φ = e^{−γ} |e^γ − e^{iφ}|². -/
lemma YM_TONN_factor (γ φ : ℝ) :
    2 * Real.cosh γ - 2 * Real.cos φ =
      Real.exp (-γ) * Complex.normSq ((Real.exp γ : ℂ) - Complex.exp (φ * Complex.I)) := by
  rw [Complex.normSq_apply]
  simp only [Complex.sub_re, Complex.sub_im, Complex.ofReal_re, Complex.ofReal_im,
    Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
  rw [Real.cosh_eq]
  have h1 : Real.exp (-γ) * Real.exp γ = 1 := by rw [← Real.exp_add]; simp
  have h2 := Real.sin_sq_add_cos_sq φ
  linear_combination (2 * Real.cos φ - Real.exp γ) * h1 - Real.exp (-γ) * h2

/-- Exact Chebyshev product over one lattice direction (any twist angle θ). -/
theorem YM_TONN_cheb_prod (L : ℕ) (hL : 0 < L) (γ θ : ℝ) :
    ∏ k ∈ range L, (2 * Real.cosh γ - 2 * Real.cos (θ + 2 * π * k / L)) =
      2 * Real.cosh (L * γ) - 2 * Real.cos (L * θ) := by
  set ζ : ℂ := Complex.exp (2 * π * Complex.I / L)
  set α : ℂ := Complex.exp (θ * Complex.I)
  have hζ : IsPrimitiveRoot ζ L := Complex.isPrimitiveRoot_exp L (by omega)
  have hpoly := X_pow_sub_C_eq_prod hζ hL (rfl : α ^ L = α ^ L)
  have heval := congrArg (Polynomial.eval ((Real.exp γ : ℝ) : ℂ)) hpoly
  simp only [Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_C,
    Polynomial.eval_prod] at heval
  have hk : ∀ k : ℕ, ζ ^ k * α = Complex.exp (((θ + 2 * π * k / L : ℝ)) * Complex.I) := by
    intro k
    rw [← Complex.exp_nat_mul, ← Complex.exp_add]
    congr 1
    push_cast
    field_simp
    ring
  simp_rw [YM_TONN_factor, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range]
  rw [← map_prod Complex.normSq]
  have hprod : ∏ k ∈ range L, ((Real.exp γ : ℂ) - Complex.exp ((θ + 2 * π * k / L : ℝ) * Complex.I))
      = (Real.exp γ : ℂ) ^ L - α ^ L := by
    rw [heval]; exact Finset.prod_congr rfl (fun k _ => by rw [hk])
  rw [hprod]
  have e1 : Real.exp (-γ) ^ L = Real.exp (-(L * γ)) := by
    rw [← Real.exp_nat_mul]; ring_nf
  have e2 : ((Real.exp γ : ℝ) : ℂ) ^ L = ((Real.exp (L * γ) : ℝ) : ℂ) := by
    rw [← Complex.ofReal_pow, ← Real.exp_nat_mul]
  have e3 : α ^ L = Complex.exp (((L * θ : ℝ)) * Complex.I) := by
    simp only [α]; rw [← Complex.exp_nat_mul]; push_cast; ring_nf
  rw [e1, e2, e3]

/-- Periodic vs antiperiodic quotient: (cosh x + 1)/(cosh x − 1) = coth²(x/2). -/
theorem YM_TONN_anti_per_ratio (x : ℝ) (hx : x ≠ 0) :
    (Real.cosh x + 1) / (Real.cosh x - 1) =
      (Real.cosh (x / 2) / Real.sinh (x / 2)) ^ 2 := by
  have hs : Real.sinh (x / 2) ≠ 0 := by
    rw [Ne, Real.sinh_eq_zero]; intro h; exact hx (by linarith)
  have hc : Real.cosh x = Real.cosh (x / 2) ^ 2 + Real.sinh (x / 2) ^ 2 := by
    rw [← Real.cosh_two_mul]; ring_nf
  have hcs := Real.cosh_sq_sub_sinh_sq (x / 2)
  rw [hc, div_pow]
  have hden : Real.cosh (x / 2) ^ 2 + Real.sinh (x / 2) ^ 2 - 1 = 2 * Real.sinh (x / 2) ^ 2 := by
    linarith
  have hnum : Real.cosh (x / 2) ^ 2 + Real.sinh (x / 2) ^ 2 + 1 = 2 * Real.cosh (x / 2) ^ 2 := by
    linarith
  rw [hden, hnum]
  field_simp

/-- Exponential YM_TONN_tail: for x ≥ log 4, log((cosh x + 1)/(cosh x − 1)) ≤ 8 e^{−x}. -/
theorem YM_TONN_log_ratio_tail (x : ℝ) (hx : Real.log 4 ≤ x) :
    Real.log ((Real.cosh x + 1) / (Real.cosh x - 1)) ≤ 8 * Real.exp (-x) := by
  have he : 4 ≤ Real.exp x := by
    calc (4 : ℝ) = Real.exp (Real.log 4) := (Real.exp_log (by norm_num)).symm
      _ ≤ Real.exp x := Real.exp_le_exp.mpr hx
  have hpos : 0 < Real.exp x := Real.exp_pos x
  have hm : Real.exp (-x) * Real.exp x = 1 := by rw [← Real.exp_add]; simp
  have hc : Real.cosh x = (Real.exp x + Real.exp (-x)) / 2 := Real.cosh_eq x
  have hden : Real.exp x / 4 ≤ Real.cosh x - 1 := by
    rw [hc]; nlinarith [Real.exp_pos (-x)]
  have hdpos : 0 < Real.cosh x - 1 := by linarith
  have e : (Real.cosh x + 1) / (Real.cosh x - 1) = 1 + 2 / (Real.cosh x - 1) := by
    field_simp; ring
  rw [e]
  calc Real.log (1 + 2 / (Real.cosh x - 1)) ≤ 2 / (Real.cosh x - 1) := by
        have := Real.add_one_le_exp (2 / (Real.cosh x - 1))
        have hp : 0 < 1 + 2 / (Real.cosh x - 1) := by positivity
        rw [Real.log_le_iff_le_exp hp]; linarith
    _ ≤ 2 / (Real.exp x / 4) := by
        apply div_le_div_of_nonneg_left (by norm_num) (by positivity) hden
    _ = 8 * Real.exp (-x) := by
        field_simp; linear_combination (-8) * hm

/-- Walk-expansion comparison: if |t_γ| ≤ r and z_γ ∈ {±1}, c ≥ 0, then
    |Σ c (1 − z) t| ≤ r Σ c (1 − z). (Background-independent twist bound.) -/
theorem YM_TONN_walk_compare {ι : Type*} (s : Finset ι) (c t z : ι → ℝ) (r : ℝ)
    (hc : ∀ i ∈ s, 0 ≤ c i) (ht : ∀ i ∈ s, |t i| ≤ r) (hz : ∀ i ∈ s, z i = 1 ∨ z i = -1) :
    |∑ i ∈ s, c i * (1 - z i) * t i| ≤ r * ∑ i ∈ s, c i * (1 - z i) := by
  rw [Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i hi => ?_)
  have h1z : 0 ≤ 1 - z i := by rcases hz i hi with h | h <;> rw [h] <;> norm_num
  rw [abs_mul, abs_of_nonneg (mul_nonneg (hc i hi) h1z)]
  nlinarith [ht i hi, mul_nonneg (hc i hi) h1z]

/-- Second-order coefficient of a product of four exponentials (doubled):
    2 Σ_{i<j} Z_i Z_j + Σ Z_i² = S² + Σ_{i<j} [Z_i, Z_j]. -/
theorem YM_TONN_second_order {R : Type*} [Ring R] (Z₁ Z₂ Z₃ Z₄ : R) :
    2 * (Z₁ * Z₂ + Z₁ * Z₃ + Z₁ * Z₄ + Z₂ * Z₃ + Z₂ * Z₄ + Z₃ * Z₄)
      + (Z₁ * Z₁ + Z₂ * Z₂ + Z₃ * Z₃ + Z₄ * Z₄) =
    (Z₁ + Z₂ + Z₃ + Z₄) * (Z₁ + Z₂ + Z₃ + Z₄)
      + ((Z₁ * Z₂ - Z₂ * Z₁) + (Z₁ * Z₃ - Z₃ * Z₁) + (Z₁ * Z₄ - Z₄ * Z₁)
        + (Z₂ * Z₃ - Z₃ * Z₂) + (Z₂ * Z₄ - Z₄ * Z₂) + (Z₃ * Z₄ - Z₄ * Z₃)) := by
  noncomm_ring

/-- Curvature weight bound: Σ_{i<j} |Z_i||Z_j| ≤ (3/2) Σ |Z_i|² for four terms. -/
theorem YM_TONN_pair_sum_le (a b c d : ℝ) :
    a * b + a * c + a * d + b * c + b * d + c * d ≤ (3 / 2) * (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) := by
  nlinarith [sq_nonneg (a - b), sq_nonneg (a - c), sq_nonneg (a - d), sq_nonneg (b - c),
    sq_nonneg (b - d), sq_nonneg (c - d)]

#print axioms YM_TONN_cheb_prod
#print axioms YM_TONN_anti_per_ratio
#print axioms YM_TONN_log_ratio_tail
#print axioms YM_TONN_walk_compare
#print axioms YM_TONN_second_order
#print axioms YM_TONN_pair_sum_le

end YM001.YM_TONN_TwistDeterminant
