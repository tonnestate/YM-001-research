/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.FriedrichsAngle).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T112 — Friedrichs angles of block projections: plaquette lower bound on adjacent maximal correlation
(trial-ball free-energy bound, convexity slope), Doeblin/Hilbert–Schmidt pair bounds, strong-coupling YM_TONN_anchor.
Standard axioms only.
-/
import Mathlib

namespace YM001.YM_TONN_FriedrichsAngle

/-- Telescoping for unit quaternions: ‖ab − 1‖ ≤ ‖a − 1‖ + ‖b − 1‖ when ‖a‖ = 1. -/
theorem YM_TONN_unit_mul_sub_one (a b : Quaternion ℝ) (ha : ‖a‖ = 1) : ‖a * b - 1‖ ≤ ‖a - 1‖ + ‖b - 1‖ := by
  have e : a * b - 1 = a * (b - 1) + (a - 1) := by noncomm_ring
  rw [e]
  calc ‖a * (b - 1) + (a - 1)‖ ≤ ‖a * (b - 1)‖ + ‖a - 1‖ := norm_add_le _ _
    _ = ‖b - 1‖ + ‖a - 1‖ := by rw [norm_mul, ha, one_mul]
    _ = ‖a - 1‖ + ‖b - 1‖ := add_comm _ _

/-- Plaquette in the trial ball: four links within r of 1 give ‖U_p − 1‖ ≤ 4r. -/
theorem YM_TONN_plaquette_ball (a b c d : Quaternion ℝ) (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hc : ‖c‖ = 1) (r : ℝ)
    (h1 : ‖a - 1‖ ≤ r) (h2 : ‖b - 1‖ ≤ r) (h3 : ‖c - 1‖ ≤ r) (h4 : ‖d - 1‖ ≤ r) :
    ‖a * b * c * d - 1‖ ≤ 4 * r := by
  have hab : ‖a * b‖ = 1 := by rw [norm_mul, ha, hb, one_mul]
  have habc : ‖a * b * c‖ = 1 := by rw [norm_mul, hab, hc, one_mul]
  have s1 := YM_TONN_unit_mul_sub_one (a * b * c) d habc
  have s2 := YM_TONN_unit_mul_sub_one (a * b) c hab
  have s3 := YM_TONN_unit_mul_sub_one a b ha
  linarith

/-- Trial-ball energy: with 1 − Re U = ‖U − 1‖²/2 ≤ (4r)²/2 and r² = 1/β, β(1 − Re U_p) ≤ 8. -/
theorem YM_TONN_trial_energy (β r x : ℝ) (hβ : 0 < β) (hr : r ^ 2 = 1 / β) (hx : x ≤ (4 * r) ^ 2 / 2) :
    β * x ≤ 8 := by
  have : (4 * r) ^ 2 / 2 = 8 / β := by rw [mul_pow, hr]; field_simp; norm_num
  rw [this] at hx
  calc β * x ≤ β * (8 / β) := mul_le_mul_of_nonneg_left hx hβ.le
    _ = 8 := by field_simp

/-- Convexity slope: (log Z)′(β) ≥ (log Z(β) − log Z(β/2))/(β/2), log Z(β/2) ≤ 0, log Z(β) ≥ −K
    ⇒ ⟨A⟩ = −(log Z)′(β) ≤ 2K/β. -/
theorem YM_TONN_slope_bound (β K L1 Lh d : ℝ) (hβ : 0 < β) (hconv : (L1 - Lh) / (β / 2) ≤ d)
    (hLh : Lh ≤ 0) (hL1 : -K ≤ L1) : -d ≤ 2 * K / β := by
  have h2 : 0 < β / 2 := by linarith
  have : -K / (β / 2) ≤ (L1 - Lh) / (β / 2) := div_le_div_of_nonneg_right (by linarith) h2.le
  have e : -K / (β / 2) = -(2 * K / β) := by field_simp
  linarith

/-- Doeblin: k ≥ Γ⁻³ (normalised kernel) ⇒ contraction 1 − Γ⁻³; and |k − 1| ≤ Γ³ − 1 ⇒ HS bound.
    Scalar core: min of the two is < 1/D iff βN small; here e^{6βN} − 1 ≤ 12βN for 6βN ≤ 1. -/
theorem YM_TONN_exp_small (x : ℝ) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) : Real.exp x - 1 ≤ 2 * x := by
  have := Real.exp_bound' (x := x) hx0 hx1 (n := 1) (by norm_num)
  have h2 : Real.exp x ≤ 1 + x + x ^ 2 := by
    have := Real.abs_exp_sub_one_sub_id_le (x := x) (by rw [abs_of_nonneg hx0]; exact hx1)
    have := (abs_le.mp this).2; linarith
  nlinarith

/-- Strong-coupling YM_TONN_anchor: c ≤ (12βN₁)(12βN₂) and D·c < 1 if 144 β² N₁N₂ D < 1. -/
theorem YM_TONN_anchor (β N1 N2 D c : ℝ) (hc : c ≤ (12 * β * N1) * (12 * β * N2)) (hD : 0 ≤ D)
    (hsmall : 144 * β ^ 2 * N1 * N2 * D < 1) : D * c < 1 := by
  have : D * c ≤ D * ((12 * β * N1) * (12 * β * N2)) := mul_le_mul_of_nonneg_left hc hD
  nlinarith

#print axioms YM_TONN_unit_mul_sub_one
#print axioms YM_TONN_plaquette_ball
#print axioms YM_TONN_trial_energy
#print axioms YM_TONN_slope_bound
#print axioms YM_TONN_exp_small
#print axioms YM_TONN_anchor

end YM001.YM_TONN_FriedrichsAngle
