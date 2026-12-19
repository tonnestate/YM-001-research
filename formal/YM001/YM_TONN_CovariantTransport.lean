/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.CovariantTransport).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T099 — covariant transports: single-link covariance forces centre multiplication;
perturbation lemmas for frame-coherent insertions. Standard axioms only.
-/
import Mathlib

namespace YM001.YM_TONN_CovariantTransport

/-- A single-link map covariant under U ↦ k U k'⁻¹ is right multiplication by a central element. -/
theorem YM_TONN_covariant_central {G : Type*} [Group G] (f : G → G)
    (hf : ∀ k k' u : G, f (k * u * k'⁻¹) = k * f u * k'⁻¹) :
    (∀ u, f u = u * f 1) ∧ ∀ k, k * f 1 = f 1 * k := by
  refine ⟨fun u => by simpa using hf u 1 1, fun k => ?_⟩
  have h := hf k k 1
  simp only [mul_one, mul_inv_cancel] at h
  rw [eq_comm, mul_inv_eq_iff_eq_mul] at h
  exact h

/-- Frame error of a covariant insertion: ‖Λ A Λ⋆ − A‖ ≤ 2‖Λ − 1‖ for units. -/
theorem YM_TONN_conj_close (L A : Quaternion ℝ) (hL : ‖L‖ = 1) (hA : ‖A‖ = 1) :
    ‖L * A * star L - A‖ ≤ 2 * ‖L - 1‖ := by
  have e : L * A * star L - A = (L - 1) * A * star L + A * star (L - 1) := by
    rw [star_sub, star_one]; noncomm_ring
  rw [e]
  calc ‖(L - 1) * A * star L + A * star (L - 1)‖
      ≤ ‖(L - 1) * A * star L‖ + ‖A * star (L - 1)‖ := norm_add_le _ _
    _ = 2 * ‖L - 1‖ := by
      rw [norm_mul, norm_mul, norm_mul, norm_star, norm_star, hA, hL]; ring

/-- Product perturbation for units: ‖ab − cd‖ ≤ ‖a − c‖ + ‖b − d‖. -/
theorem YM_TONN_mul_close (a b c d : Quaternion ℝ) (hb : ‖b‖ = 1) (hc : ‖c‖ = 1) :
    ‖a * b - c * d‖ ≤ ‖a - c‖ + ‖b - d‖ := by
  have e : a * b - c * d = (a - c) * b + c * (b - d) := by noncomm_ring
  rw [e]
  calc ‖(a - c) * b + c * (b - d)‖ ≤ ‖(a - c) * b‖ + ‖c * (b - d)‖ := norm_add_le _ _
    _ = ‖a - c‖ + ‖b - d‖ := by rw [norm_mul, norm_mul, hb, hc, mul_one, one_mul]

/-- ½Tr is 1-Lipschitz: |Re x − Re y| ≤ ‖x − y‖. -/
theorem YM_TONN_re_lipschitz (x y : Quaternion ℝ) : |x.re - y.re| ≤ ‖x - y‖ := by
  have h1 : (x - y).re = x.re - y.re := by simp
  have h2 : (x - y).re ^ 2 ≤ ‖x - y‖ * ‖x - y‖ := by
    rw [← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
    nlinarith [sq_nonneg (x - y).imI, sq_nonneg (x - y).imJ, sq_nonneg (x - y).imK]
  rw [← h1]
  exact abs_le.mpr ⟨by nlinarith [norm_nonneg (x - y)], by nlinarith [norm_nonneg (x - y)]⟩

#print axioms YM_TONN_covariant_central
#print axioms YM_TONN_conj_close
#print axioms YM_TONN_mul_close
#print axioms YM_TONN_re_lipschitz

end YM001.YM_TONN_CovariantTransport
