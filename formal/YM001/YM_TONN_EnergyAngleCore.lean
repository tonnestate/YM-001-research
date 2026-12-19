/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.EnergyAngleCore).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T159/T160/T162 — scalar cores of the energy-angle and block-Bochner arguments. Standard axioms only.
-/
import Mathlib

namespace YM001.YM_TONN_EnergyAngleCore

/-- T159 Satz 87, scalar core: pointwise Schur complement (a − βb)² + b² ≥ a²/(1+β²). -/
theorem YM_TONN_schur_scalar (a b β : ℝ) : a ^ 2 / (1 + β ^ 2) ≤ (a - β * b) ^ 2 + b ^ 2 := by
  have hpos : 0 < 1 + β ^ 2 := by positivity
  rw [div_le_iff₀ hpos]
  nlinarith [sq_nonneg (β * a - (1 + β ^ 2) * b), sq_nonneg β]

/-- Equality case of `YM_TONN_schur_scalar` at the minimiser b = βa/(1+β²). -/
theorem YM_TONN_schur_scalar_eq (a β : ℝ) :
    (a - β * (β * a / (1 + β ^ 2))) ^ 2 + (β * a / (1 + β ^ 2)) ^ 2 = a ^ 2 / (1 + β ^ 2) := by
  have hpos : (1 + β ^ 2) ≠ 0 := by positivity
  field_simp
  ring

/-- T159 Satz 89/91, T160 Satz 93: (x + s·y)² ≤ (1+s²)(x² + y²). -/
theorem YM_TONN_cs_split (x y s : ℝ) : (x + s * y) ^ 2 ≤ (1 + s ^ 2) * (x ^ 2 + y ^ 2) := by
  nlinarith [sq_nonneg (s * x - y)]

/-- T162 Satz 97 combination step (two blocks): if E ≥ ρ₁a² + ρ₂b² − 2κab, ρ₁,ρ₂ ≥ c + κ, κ ≥ 0,
then E ≥ c(a² + b²). -/
theorem YM_TONN_block_two (E a b ρ₁ ρ₂ κ c : ℝ) (hk : 0 ≤ κ) (h1 : c + κ ≤ ρ₁) (h2 : c + κ ≤ ρ₂)
    (hE : ρ₁ * a ^ 2 + ρ₂ * b ^ 2 - 2 * κ * |a| * |b| ≤ E) : c * (a ^ 2 + b ^ 2) ≤ E := by
  have hab : 2 * |a| * |b| ≤ a ^ 2 + b ^ 2 := by
    nlinarith [sq_nonneg (|a| - |b|), sq_abs a, sq_abs b]
  nlinarith [sq_nonneg a, sq_nonneg b, mul_le_mul_of_nonneg_left hab hk]

end YM001.YM_TONN_EnergyAngleCore
