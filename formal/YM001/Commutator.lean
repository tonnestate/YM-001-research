/-
YM-001 formal layer: T089 small-field commutator bound, abelian control,
T086 small/large-field reconstruction constant (real core). Sorry-free.
-/
import Mathlib

namespace YM001

/-- Exact identity behind T089: `uv - vu = (u-1)(v-1) - (v-1)(u-1)` in any ring. -/
theorem comm_identity {R : Type*} [Ring R] (u v : R) :
    u * v - v * u = (u - 1) * (v - 1) - (v - 1) * (u - 1) := by
  noncomm_ring

/-- `‖uv - vu‖ ≤ 2‖u-1‖‖v-1‖` in any normed ring. -/
theorem norm_comm_le {R : Type*} [NormedRing R] (u v : R) :
    ‖u * v - v * u‖ ≤ 2 * ‖u - 1‖ * ‖v - 1‖ := by
  rw [comm_identity]
  calc ‖(u - 1) * (v - 1) - (v - 1) * (u - 1)‖
      ≤ ‖(u - 1) * (v - 1)‖ + ‖(v - 1) * (u - 1)‖ := norm_sub_le _ _
    _ ≤ ‖u - 1‖ * ‖v - 1‖ + ‖v - 1‖ * ‖u - 1‖ :=
        add_le_add (norm_mul_le _ _) (norm_mul_le _ _)
    _ = 2 * ‖u - 1‖ * ‖v - 1‖ := by ring

/-- T089 small-field obstruction: for `u u' = 1`, `v v' = 1`, `‖u'‖,‖v'‖ ≤ 1`
(unitaries in operator norm) and `‖u-1‖,‖v-1‖ ≤ ε`, the group commutator
`C = u v u' v'` satisfies `‖C - 1‖ ≤ 2ε²`. -/
theorem commutator_small_field {R : Type*} [NormedRing R] {u v u' v' : R} {ε : ℝ}
    (hu : u * u' = 1) (hv : v * v' = 1) (hu' : ‖u'‖ ≤ 1) (hv' : ‖v'‖ ≤ 1)
    (hue : ‖u - 1‖ ≤ ε) (hve : ‖v - 1‖ ≤ ε) :
    ‖u * v * u' * v' - 1‖ ≤ 2 * ε ^ 2 := by
  have hid : u * v * u' * v' - 1 = (u * v - v * u) * u' * v' := by
    have : v * u * u' * v' = 1 := by
      rw [mul_assoc v u u', hu, mul_one, hv]
    rw [sub_mul, sub_mul, this]
  have hε : 0 ≤ ε := le_trans (norm_nonneg _) hue
  rw [hid]
  calc ‖(u * v - v * u) * u' * v'‖ ≤ ‖(u * v - v * u) * u'‖ * ‖v'‖ := norm_mul_le _ _
    _ ≤ ‖u * v - v * u‖ * ‖u'‖ * ‖v'‖ := by gcongr; exact norm_mul_le _ _
    _ ≤ ‖u * v - v * u‖ * 1 * 1 := by gcongr
    _ ≤ 2 * ‖u - 1‖ * ‖v - 1‖ := by simpa using norm_comm_le u v
    _ ≤ 2 * ε * ε := by gcongr
    _ = 2 * ε ^ 2 := by ring

/-- Abelian (Maxwell / U(1)) control: every group commutator is trivial. -/
theorem abelian_commutator_trivial {G : Type*} [CommGroup G] (u v : G) :
    u * v * u⁻¹ * v⁻¹ = 1 := by
  rw [mul_right_comm u v u⁻¹, mul_inv_cancel, one_mul, mul_inv_cancel]

/-- T086 §1 real core: `‖u‖² ≤ D/η`, `√D_w ≤ √D + ‖u‖`, `ε‖w‖² ≤ D_w`,
`Var ≤ ‖u‖² + ‖w‖²` imply `Var ≤ (1/η + (1+η^{-1/2})²/ε) D`. -/
theorem small_large_core {D Dw u w Var η ε : ℝ} (hη : 0 < η) (hε : 0 < ε)
    (hD : 0 ≤ D) (hDw : 0 ≤ Dw)
    (hu : u ^ 2 ≤ D / η) (htri : Real.sqrt Dw ≤ Real.sqrt D + u)
    (hKL : ε * w ^ 2 ≤ Dw) (hV : Var ≤ u ^ 2 + w ^ 2) :
    Var ≤ (1 / η + (1 + 1 / Real.sqrt η) ^ 2 / ε) * D := by
  have hsη : 0 < Real.sqrt η := Real.sqrt_pos.mpr hη
  have husq : u ≤ Real.sqrt D / Real.sqrt η := by
    rw [← Real.sqrt_div' D hη.le] -- sqrt(D/η)
    exact Real.le_sqrt_of_sq_le hu
  have hsD : 0 ≤ Real.sqrt D := Real.sqrt_nonneg D
  have h1 : Real.sqrt Dw ≤ (1 + 1 / Real.sqrt η) * Real.sqrt D := by
    have : Real.sqrt D / Real.sqrt η = 1 / Real.sqrt η * Real.sqrt D := by ring
    nlinarith
  have h2 : Dw ≤ (1 + 1 / Real.sqrt η) ^ 2 * D := by
    have hsDw := Real.sq_sqrt hDw
    have hsDD := Real.sq_sqrt hD
    have hpos : 0 ≤ Real.sqrt Dw := Real.sqrt_nonneg _
    calc Dw = Real.sqrt Dw ^ 2 := hsDw.symm
      _ ≤ ((1 + 1 / Real.sqrt η) * Real.sqrt D) ^ 2 := by gcongr
      _ = (1 + 1 / Real.sqrt η) ^ 2 * D := by rw [mul_pow, hsDD]
  have hw : w ^ 2 ≤ (1 + 1 / Real.sqrt η) ^ 2 * D / ε := by
    rw [le_div_iff₀ hε]; nlinarith
  calc Var ≤ u ^ 2 + w ^ 2 := hV
    _ ≤ D / η + (1 + 1 / Real.sqrt η) ^ 2 * D / ε := add_le_add hu hw
    _ = (1 / η + (1 + 1 / Real.sqrt η) ^ 2 / ε) * D := by ring

end YM001

#print axioms YM001.norm_comm_le
#print axioms YM001.commutator_small_field
#print axioms YM001.abelian_commutator_trivial
#print axioms YM001.small_large_core
