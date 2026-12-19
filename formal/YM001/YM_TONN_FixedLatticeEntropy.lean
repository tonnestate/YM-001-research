/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.FixedLatticeEntropy).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T097 — fixed-lattice entropy of the twisted sector: algebraic core.
Unit quaternions model SU(2); standard axioms only.
-/
import Mathlib

namespace YM001.YM_TONN_FixedLatticeEntropy

/-- HK − KH = 2 v_H × v_K (purely imaginary). -/
theorem YM_TONN_comm_sub (p q : Quaternion ℝ) :
    p * q - q * p = ⟨0, 2 * (p.imJ * q.imK - p.imK * q.imJ), 2 * (p.imK * q.imI - p.imI * q.imK),
      2 * (p.imI * q.imJ - p.imJ * q.imI)⟩ := by
  ext <;> simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul] <;> ring

/-- For units, ‖[H,K] − 1‖² = ‖HK − KH‖² (= 4‖v_H × v_K‖² by `YM_TONN_comm_sub`). -/
theorem YM_TONN_normSq_comm_sub_one (p q : Quaternion ℝ) (hp : Quaternion.normSq p = 1)
    (hq : Quaternion.normSq q = 1) :
    Quaternion.normSq (p * q * star p * star q - 1) = Quaternion.normSq (p * q - q * p) := by
  have sp : star p * p = 1 := by rw [Quaternion.star_mul_self, hp]; simp
  have sq : star q * q = 1 := by rw [Quaternion.star_mul_self, hq]; simp
  have key : (p * q * star p * star q - 1) * (q * p) = p * q - q * p := by
    have : p * q * star p * star q * (q * p) = p * q := by
      calc p * q * star p * star q * (q * p) = p * q * star p * (star q * q) * p := by
            simp only [mul_assoc]
        _ = p * q := by rw [sq, mul_one, mul_assoc, sp, mul_one]
    rw [sub_mul, this, one_mul]
  have hqp : Quaternion.normSq (q * p) = 1 := by rw [map_mul, hq, hp, one_mul]
  rw [← key, map_mul, hqp, mul_one]

/-- Twisted minimum set: unit H₁, H₂ with H₁H₂ = −H₂H₁ are imaginary and orthogonal. -/
theorem YM_TONN_anticomm_char (p q : Quaternion ℝ) (hp : Quaternion.normSq p = 1)
    (hq : Quaternion.normSq q = 1) (h : p * q = -(q * p)) :
    p.re = 0 ∧ q.re = 0 ∧ p.imI * q.imI + p.imJ * q.imJ + p.imK * q.imK = 0 := by
  rw [Quaternion.normSq_def'] at hp hq
  have h0 := congrArg (fun x : Quaternion ℝ => x.re) h
  have h1 := congrArg (fun x : Quaternion ℝ => x.imI) h
  have h2 := congrArg (fun x : Quaternion ℝ => x.imJ) h
  have h3 := congrArg (fun x : Quaternion ℝ => x.imK) h
  simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul] at h0 h1 h2 h3
  -- s₁s₂ = v·w and s₁w + s₂v = 0
  have e0 : p.re * q.re = p.imI * q.imI + p.imJ * q.imJ + p.imK * q.imK := by linarith
  have e1 : p.re * q.imI + q.re * p.imI = 0 := by linarith
  have e2 : p.re * q.imJ + q.re * p.imJ = 0 := by linarith
  have e3 : p.re * q.imK + q.re * p.imK = 0 := by linarith
  have hq0 : q.re = 0 := by
    have : q.re * (p.re ^ 2 + p.imI ^ 2 + p.imJ ^ 2 + p.imK ^ 2) = 0 := by
      linear_combination p.re * e0 + p.imI * e1 + p.imJ * e2 + p.imK * e3
    rw [hp, mul_one] at this; exact this
  have hp0 : p.re = 0 := by
    have : p.re * (q.re ^ 2 + q.imI ^ 2 + q.imJ ^ 2 + q.imK ^ 2) = 0 := by
      linear_combination q.re * e0 + q.imI * e1 + q.imJ * e2 + q.imK * e3
    rw [hq, mul_one] at this; exact this
  refine ⟨hp0, hq0, ?_⟩
  rw [← e0, hp0, zero_mul]

/-- Owner counterexample to the T096 Lemma 4.3 interpretation: a class of ν₀-mass ε/(1+ε) with
R = 1/ε, the complementary class with R = ε; then E[R] = 1 and the rare class carries 1/(1+ε). -/
theorem YM_TONN_rare_class_dominates (ε : ℝ) (hε : 0 < ε) :
    (1 / (1 + ε)) * ε + (ε / (1 + ε)) * (1 / ε) = 1 ∧ (ε / (1 + ε)) * (1 / ε) = 1 / (1 + ε) := by
  refine ⟨by field_simp; ring, by field_simp⟩

#print axioms YM_TONN_comm_sub
#print axioms YM_TONN_normSq_comm_sub_one
#print axioms YM_TONN_anticomm_char
#print axioms YM_TONN_rare_class_dominates

end YM001.YM_TONN_FixedLatticeEntropy
