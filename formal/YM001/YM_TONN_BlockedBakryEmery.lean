/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.BlockedBakryEmery).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T104 — Bakry–Émery for exact blocked variables: oscillation bound along closed geodesics,
antipodal bias bound, lattice non-abelian Stokes (norm form), the Cauchy–Schwarz cost of a block
plaquette, and the arithmetic of the horizontal obstruction. Standard axioms only.
-/
import Mathlib

open Real

namespace YM001.YM_TONN_BlockedBakryEmery

/-- Oscillation along a closed geodesic: if f − q is convex on [a,b] with q(x) = (c/2)(x−a)(b−x)
    (i.e. f'' ≥ −c), then f(x) ≤ max(f a, f b) + (c/2)(x−a)(b−x) ≤ max(f a, f b) + c(b−a)²/8. -/
theorem YM_TONN_osc_bound (f : ℝ → ℝ) (a b c : ℝ) (hab : a ≤ b) (hc : 0 ≤ c)
    (hconv : ConvexOn ℝ (Set.Icc a b) (fun x => f x - c / 2 * (x - a) * (b - x)))
    (x : ℝ) (hx : x ∈ Set.Icc a b) :
    f x ≤ max (f a) (f b) + c * (b - a) ^ 2 / 8 := by
  have hseg : x ∈ segment ℝ a b := by rw [segment_eq_Icc hab]; exact hx
  have h := hconv.le_max_of_mem_segment (Set.left_mem_Icc.mpr hab) (Set.right_mem_Icc.mpr hab) hseg
  simp only [sub_self, mul_zero, zero_mul, sub_zero] at h
  have hq : c / 2 * (x - a) * (b - x) ≤ c * (b - a) ^ 2 / 8 := by
    nlinarith [sq_nonneg (2 * x - a - b), mul_nonneg hc (sq_nonneg (2 * x - a - b))]
  linarith

/-- Antipodal bias: densities u = p(V), v = p(−V) in [m, R m] give (u − v) ≤ (R−1)/(R+1)(u + v).
    Hence |E[Re(VW) | rest]| ≤ tanh(osc/2) and E[1 − Re V_p] ≥ 2/(1 + e^{osc}). -/
theorem YM_TONN_antipodal_bias (u v m R : ℝ) (hm : 0 < m) (hu : m ≤ u) (hv : m ≤ v)
    (huR : u ≤ R * m) (_hvR : v ≤ R * m) :
    (u - v) * (R + 1) ≤ (R - 1) * (u + v) := by
  have hR : 1 ≤ R := by nlinarith
  nlinarith

/-- Lattice non-abelian Stokes, norm form: for unit quaternions, ‖1 − ∏ g_i‖ ≤ Σ ‖1 − g_i‖. -/
theorem YM_TONN_stokes_norm (l : List (Quaternion ℝ)) (h : ∀ g ∈ l, ‖g‖ = 1) :
    ‖1 - l.prod‖ ≤ (l.map fun g => ‖1 - g‖).sum := by
  induction l with
  | nil => simp
  | cons g t ih =>
    have hg : ‖g‖ = 1 := h g (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.prod_cons, List.map_cons, List.sum_cons]
    have e : 1 - g * t.prod = (1 - g) + g * (1 - t.prod) := by noncomm_ring
    rw [e]
    calc ‖(1 - g) + g * (1 - t.prod)‖ ≤ ‖1 - g‖ + ‖g * (1 - t.prod)‖ := norm_add_le _ _
      _ = ‖1 - g‖ + ‖1 - t.prod‖ := by rw [norm_mul, hg, one_mul]
      _ ≤ _ := by linarith

/-- Lasso conjugation does not change the plaquette deficit norm. -/
theorem YM_TONN_conj_norm (g u : Quaternion ℝ) (hg : ‖g‖ = 1) : ‖1 - g * u * g⁻¹‖ = ‖1 - u‖ := by
  have hg0 : g ≠ 0 := by intro h; rw [h, norm_zero] at hg; exact zero_ne_one hg
  have e : 1 - g * u * g⁻¹ = g * (1 - u) * g⁻¹ := by
    rw [mul_sub, sub_mul, mul_one, mul_inv_cancel₀ hg0]
  rw [e, norm_mul, norm_mul, norm_inv, hg]; simp

/-- Cauchy–Schwarz cost of one block plaquette: if ‖1 − P‖ ≤ Σ_{i<n} d_i then Σ d_i² ≥ ‖1−P‖²/n. -/
theorem YM_TONN_block_cost (n : ℕ) (hn : 0 < n) (d : Fin n → ℝ) (D : ℝ) (hD0 : 0 ≤ D)
    (hD : D ≤ ∑ i, d i) : D ^ 2 / n ≤ ∑ i, d i ^ 2 := by
  have hcs : (∑ i, d i) ^ 2 ≤ (Finset.univ : Finset (Fin n)).card * ∑ i, d i ^ 2 :=
    sq_sum_le_card_mul_sum_sq
  rw [Finset.card_univ, Fintype.card_fin] at hcs
  have hnr : (0 : ℝ) < n := by exact_mod_cast hn
  rw [div_le_iff₀ hnr]
  nlinarith [pow_le_pow_left₀ hD0 hD 2]

/-- Horizontal obstruction, arithmetic form: horizontal BE (κ) bounds the oscillation per block site
    by (2−κ)π²; the exact action/entropy comparison gives at least β/(2ℓ²) − ℓ⁴ E. Contradiction
    whenever β/(2ℓ²) > (2−κ)π² + ℓ⁴E. -/
theorem YM_TONN_horizontal_obstruction (β ℓ κ E Δ : ℝ) (hosc : Δ ≤ (2 - κ) * π ^ 2)
    (hcost : β / (2 * ℓ ^ 2) - ℓ ^ 4 * E ≤ Δ) :
    β / (2 * ℓ ^ 2) ≤ (2 - κ) * π ^ 2 + ℓ ^ 4 * E := by linarith

#print axioms YM_TONN_osc_bound
#print axioms YM_TONN_antipodal_bias
#print axioms YM_TONN_stokes_norm
#print axioms YM_TONN_conj_norm
#print axioms YM_TONN_block_cost
#print axioms YM_TONN_horizontal_obstruction

end YM001.YM_TONN_BlockedBakryEmery
