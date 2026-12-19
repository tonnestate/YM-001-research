/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.QuotientInfluence).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T107 — arithmetic cores: Wilson-Hessian rank count and dimension gap for isometric-quotient blockings,
the Eckmann degree equation r·k = 1, and the trapped-pair obstruction to exponential decay of averaged
influence-matrix powers. Standard axioms only.
-/
import Mathlib

namespace YM001.YM_TONN_QuotientInfluence

/-- rank Hess A at U = 1 on a 4-torus with n sites: 12n − (3(n−1) + 12) = 9(n−1)
    (kernel = exact 1-cochains ⊕ harmonic 1-cochains, su(2)-valued). -/
theorem YM_TONN_rank_count (n : ℕ) (hn : 1 ≤ n) : 12 * n - (3 * (n - 1) + 12) = 9 * (n - 1) := by omega

/-- Blocked dimension 12n/b⁴ is below the rank 9(n−1) for n ≥ 2, b ≥ 2. -/
theorem YM_TONN_dim_gap (n b : ℕ) (hn : 2 ≤ n) (hb : 2 ≤ b) : 12 * n < 9 * (n - 1) * b ^ 4 := by
  have hb4 : 16 ≤ b ^ 4 := by
    calc 16 = 2 ^ 4 := by norm_num
      _ ≤ b ^ 4 := Nat.pow_le_pow_left hb 4
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
  have e : m + 2 - 1 = m + 1 := by omega
  rw [e]; nlinarith

/-- Fibre dimension 12n − 12n/b⁴ exceeds the Hessian kernel 3n + 9 (b ≥ 2, n ≥ 2), stated as
    16·(3n+9) < 15·12n, i.e. with b⁴ ≥ 16 the fibre is not contained in ker Hess. -/
theorem YM_TONN_fibre_exceeds_kernel (n : ℕ) (hn : 2 ≤ n) : 16 * (3 * n + 9) < 15 * (12 * n) := by omega

/-- Eckmann: symmetric diagonal-preserving mean S³ʳ → S³ would need r·k = 1 in ℤ. -/
theorem YM_TONN_no_symmetric_mean (r k : ℤ) (hr : 2 ≤ r) : r * k ≠ 1 := by
  intro h
  rcases le_or_gt k 0 with hk | hk
  · nlinarith
  · nlinarith

/-- Trapped-pair obstruction: if P(x ≥ a) ≥ p > 0, then E x^m ≥ p a^m; this cannot be ≤ K q^m for all m
    when q < a. -/
theorem YM_TONN_trap (p a q K : ℝ) (hp : 0 < p) (hq : 0 < q) (hqa : q < a)
    (h : ∀ m : ℕ, p * a ^ m ≤ K * q ^ m) : False := by
  set t := a / q - 1 with ht
  have htpos : 0 < t := by rw [ht, sub_pos, one_lt_div hq]; exact hqa
  obtain ⟨m, hm⟩ := exists_nat_gt (K / (p * t))
  have hbern : 1 + (m : ℝ) * t ≤ (1 + t) ^ m := one_add_mul_le_pow (by linarith) m
  have hratio : (1 + t) ^ m = a ^ m / q ^ m := by rw [ht, ← div_pow]; ring_nf
  have hqm : 0 < q ^ m := pow_pos hq m
  have h1 : p * (a ^ m / q ^ m) ≤ K := by
    rw [mul_div_assoc', div_le_iff₀ hqm]; exact h m
  have h2 : p * (1 + m * t) ≤ K := by
    calc p * (1 + m * t) ≤ p * (1 + t) ^ m := mul_le_mul_of_nonneg_left hbern hp.le
      _ = p * (a ^ m / q ^ m) := by rw [hratio]
      _ ≤ K := h1
  have h3 : K < m * (p * t) := by rwa [div_lt_iff₀ (mul_pos hp htpos)] at hm
  nlinarith

#print axioms YM_TONN_rank_count
#print axioms YM_TONN_dim_gap
#print axioms YM_TONN_fibre_exceeds_kernel
#print axioms YM_TONN_no_symmetric_mean
#print axioms YM_TONN_trap

end YM001.YM_TONN_QuotientInfluence
