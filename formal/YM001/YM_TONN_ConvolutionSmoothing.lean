/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.ConvolutionSmoothing).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T105 — conditional variance bounds without fibre convexity for path-product blocking:
interior path links are conditionally independent; von Mises–Fisher Fourier bounds on SU(2);
geometric-to-exponential decay; density-ratio and variance arithmetic for the blocked Hessian.
Standard axioms only.
-/
import Mathlib

open Real

namespace YM001.YM_TONN_ConvolutionSmoothing

/-- Interior links of straight block paths never share a plaquette:
    a transverse shift by ±1 leaves the block grid (ℓ ≥ 2)… -/
theorem YM_TONN_shift_off_grid (ℓ y : ℤ) (hℓ : 2 ≤ ℓ) (hy : ℓ ∣ y) : ¬ ℓ ∣ (y + 1) ∧ ¬ ℓ ∣ (y - 1) := by
  obtain ⟨c, rfl⟩ := hy
  constructor
  · rintro ⟨d, hd⟩
    have h1 : ℓ * (d - c) = 1 := by linarith
    have := Int.eq_one_of_mul_eq_one_right (by omega) h1
    omega
  · rintro ⟨d, hd⟩
    have h1 : ℓ * (c - d) = 1 := by linarith
    have := Int.eq_one_of_mul_eq_one_right (by omega) h1
    omega

/-- … and both endpoints of an interior link (1 ≤ k ≤ ℓ−2) lie off the grid along the path. -/
theorem YM_TONN_interior_off_grid (ℓ x k : ℤ) (hk1 : 1 ≤ k) (hk2 : k ≤ ℓ - 2) :
    ¬ ℓ ∣ (x * ℓ + k) ∧ ¬ ℓ ∣ (x * ℓ + k + 1) := by
  constructor
  · rintro ⟨d, hd⟩
    have : k = ℓ * (d - x) := by linarith
    rcases lt_trichotomy (d - x) 0 with h | h | h
    · nlinarith
    · rw [h] at this; omega
    · nlinarith
  · rintro ⟨d, hd⟩
    have : k + 1 = ℓ * (d - x) := by linarith
    rcases lt_trichotomy (d - x) 0 with h | h | h
    · nlinarith
    · rw [h] at this; omega
    · nlinarith

/-- Fundamental character of the vMF law on S³: from E x₀ = (s/3) E(1 − x₀²) and
    1 − x₀² ≤ 2(1 − x₀): ρ_{1/2}(s) ≤ 2s/(2s+3). -/
theorem YM_TONN_rho_half (s r w : ℝ) (hs : 0 ≤ s) (hid : r = s / 3 * w) (hw : w ≤ 2 * (1 - r)) :
    r ≤ 2 * s / (2 * s + 3) := by
  rw [le_div_iff₀ (by linarith)]
  have : r * 3 = s * w := by rw [hid]; ring
  nlinarith

/-- High spins: λ_j ρ_j = −E[f_j(s²(1−x₀²) − 3s x₀)] with |f_j| ≤ 1 gives |ρ_j| ≤ 6s/λ_j. -/
theorem YM_TONN_rho_high (s r lam ρ : ℝ) (hs : 0 ≤ s) (hlam : 0 < lam) (hr : r ≤ 1)
    (h : |lam * ρ| ≤ 3 * s * r + 3 * s) : |ρ| ≤ 6 * s / lam := by
  rw [le_div_iff₀ hlam]
  rw [abs_mul, abs_of_pos hlam] at h
  nlinarith

/-- (4β/(4β+1))^m ≤ exp(−m/(4β+1)). -/
theorem YM_TONN_geom_exp (β : ℝ) (hβ : 0 ≤ β) (m : ℕ) :
    (4 * β / (4 * β + 1)) ^ m ≤ Real.exp (-(m / (4 * β + 1))) := by
  have hpos : 0 < 4 * β + 1 := by linarith
  have e : 4 * β / (4 * β + 1) = 1 - 1 / (4 * β + 1) := by field_simp; ring
  have h1 : 1 - 1 / (4 * β + 1) ≤ Real.exp (-(1 / (4 * β + 1))) := by
    linarith [Real.add_one_le_exp (-(1 / (4 * β + 1)))]
  have h0 : 0 ≤ 1 - 1 / (4 * β + 1) := by
    rw [sub_nonneg, div_le_one hpos]; linarith
  rw [e]
  calc (1 - 1 / (4 * β + 1)) ^ m ≤ Real.exp (-(1 / (4 * β + 1))) ^ m := pow_le_pow_left₀ h0 h1 m
    _ = Real.exp (-(m / (4 * β + 1))) := by rw [← Real.exp_nat_mul]; ring_nf

/-- Density ratio of a product of n conditionally independent factors 1 + η_i, |η_i| ≤ ε < 1. -/
theorem YM_TONN_prod_ratio {ι : Type*} (s : Finset ι) (η : ι → ℝ) (ε : ℝ) (hε : ε < 1)
    (h : ∀ i ∈ s, |η i| ≤ ε) :
    (1 - ε) ^ s.card ≤ ∏ i ∈ s, (1 + η i) ∧ ∏ i ∈ s, (1 + η i) ≤ (1 + ε) ^ s.card := by
  constructor
  · rw [← Finset.prod_const]
    exact Finset.prod_le_prod₀ (fun i _ => by linarith)
      (fun i hi => by have := h i hi; rw [abs_le] at this; linarith)
  · rw [← Finset.prod_const]
    exact Finset.prod_le_prod₀ (fun i hi => by have := h i hi; rw [abs_le] at this; linarith)
      (fun i hi => by have := h i hi; rw [abs_le] at this; linarith)

/-- Variance of a sum of n terms with |h_b| ≤ δ|Y_b|: (Σ δ|Y_b|)² ≤ n δ² Σ |Y_b|². -/
theorem YM_TONN_sum_sq_bound (n : ℕ) (y : Fin n → ℝ) (δ : ℝ) :
    (∑ i, δ * y i) ^ 2 ≤ n * (δ ^ 2 * ∑ i, y i ^ 2) := by
  have h := sq_sum_le_card_mul_sum_sq (s := (Finset.univ : Finset (Fin n))) (f := fun i => δ * y i)
  rw [Finset.card_univ, Fintype.card_fin] at h
  calc (∑ i, δ * y i) ^ 2 ≤ n * ∑ i, (δ * y i) ^ 2 := h
    _ = n * (δ ^ 2 * ∑ i, y i ^ 2) := by
        rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
        apply Finset.sum_congr rfl; intro i _; ring

/-- Final constant: Ric = 2, Hess S★ ≥ −(δ₂ + n δ₁²) gives κ = 2 − δ₂ − n δ₁². -/
theorem YM_TONN_kappa_bound (H δ₁ δ₂ n : ℝ) (hH : -(δ₂ + n * δ₁ ^ 2) ≤ H) :
    2 - δ₂ - n * δ₁ ^ 2 ≤ 2 + H := by linarith

#print axioms YM_TONN_shift_off_grid
#print axioms YM_TONN_interior_off_grid
#print axioms YM_TONN_rho_half
#print axioms YM_TONN_rho_high
#print axioms YM_TONN_geom_exp
#print axioms YM_TONN_prod_ratio
#print axioms YM_TONN_sum_sq_bound
#print axioms YM_TONN_kappa_bound

end YM001.YM_TONN_ConvolutionSmoothing
