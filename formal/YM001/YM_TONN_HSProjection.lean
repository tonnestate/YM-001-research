/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.HSProjection).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# D88: Hilbert–Schmidt certificate, exact optimality, projected trial vacua

Diagonal (spectral) form. `lam i` are the eigenvalues of the positive transfer
operator T (index 0 = top), `c i = |⟨u|e_i⟩|²` the spectral weights of a trial
state u. With ψ_m = T^{m/2} u / ‖T^{m/2} u‖:
  ⟨ψ_m|Tⁿ|ψ_m⟩ = A(m+n)/A(m),   A(m) = Σ c_i lam_i^m,
  HS right-hand side  = Tr Tⁿ / ⟨ψ|Tⁿ|ψ⟩ − 1.
The passage operator ↔ diagonal form is the spectral theorem (hand step).
-/

open Finset

namespace YM001.YM_TONN_HSProjection

variable {N : ℕ}

/-- spectral moment A(m) = Σ c_i λ_i^m (= ⟨u|T^m|u⟩) -/
noncomputable def A (c lam : Fin (N+1) → ℝ) (m : ℕ) : ℝ := ∑ i, c i * lam i ^ m

/-- trace Tr Tⁿ -/
noncomputable def S (lam : Fin (N+1) → ℝ) (n : ℕ) : ℝ := ∑ i, lam i ^ n

/-- excited trace R_T(n) = Tr Tⁿ/λ₀ⁿ − 1 -/
noncomputable def RT (lam : Fin (N+1) → ℝ) (n : ℕ) : ℝ := S lam n / lam 0 ^ n - 1

/-- HS right-hand side for the normalised state with weights c:
    ‖B Q_ψ‖²_HS/‖Bψ‖² = Tr Tⁿ/⟨ψ|Tⁿ|ψ⟩ − 1 -/
noncomputable def hsRHS (c lam : Fin (N+1) → ℝ) (n : ℕ) : ℝ := S lam n / A c lam n - 1

/-- projected certificate with ψ_m = T^{m/2}u: Tr Tⁿ · A(m)/A(m+n) − 1 -/
noncomputable def proj (c lam : Fin (N+1) → ℝ) (n m : ℕ) : ℝ :=
  S lam n * A c lam m / A c lam (m + n) - 1

lemma YM_TONN_S_nonneg (lam : Fin (N+1) → ℝ) (hl : ∀ i, 0 ≤ lam i) (n : ℕ) : 0 ≤ S lam n :=
  Finset.sum_nonneg (fun i _ => pow_nonneg (hl i) n)

/-- A(m+n) ≤ λ₀ⁿ A(m) -/
lemma YM_TONN_A_shift_le (c lam : Fin (N+1) → ℝ) (hc : ∀ i, 0 ≤ c i)
    (hl : ∀ i, 0 ≤ lam i ∧ lam i ≤ lam 0) (m n : ℕ) :
    A c lam (m + n) ≤ lam 0 ^ n * A c lam m := by
  unfold A
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum (fun i _ => ?_)
  have h1 : lam i ^ n ≤ lam 0 ^ n := pow_le_pow_left₀ (hl i).1 (hl i).2 n
  have h2 : 0 ≤ c i * lam i ^ m := mul_nonneg (hc i) (pow_nonneg (hl i).1 m)
  rw [pow_add]
  nlinarith [mul_le_mul_of_nonneg_left h1 h2]

/-- (i) validity: every normalised trial state gives an upper bound on R_T. -/
theorem YM_TONN_hs_valid (c lam : Fin (N+1) → ℝ) (hc : ∀ i, 0 ≤ c i) (hsum : ∑ i, c i = 1)
    (hl : ∀ i, 0 ≤ lam i ∧ lam i ≤ lam 0) (n : ℕ) (hA : 0 < A c lam n) :
    RT lam n ≤ hsRHS c lam n := by
  have hle : A c lam n ≤ lam 0 ^ n := by
    have := YM_TONN_A_shift_le c lam hc hl 0 n
    simp only [zero_add] at this
    have h0 : A c lam 0 = 1 := by simp [A, hsum]
    rw [h0, mul_one] at this; exact this
  unfold RT hsRHS
  have := div_le_div_of_nonneg_left (YM_TONN_S_nonneg lam (fun i => (hl i).1) n) hA hle
  linarith

/-- (ii) exact optimality: the infimum over normalised states equals R_T(n)
    and is attained at the top eigenvector. -/
theorem YM_TONN_hs_attained (lam : Fin (N+1) → ℝ) (n : ℕ) :
    hsRHS (Pi.single 0 1) lam n = RT lam n := by
  simp [hsRHS, RT, A, Pi.single_apply]

theorem YM_TONN_hs_isLeast (lam : Fin (N+1) → ℝ) (hl : ∀ i, 0 ≤ lam i ∧ lam i ≤ lam 0)
    (n : ℕ) (h0 : 0 < lam 0) :
    IsLeast {r | ∃ c : Fin (N+1) → ℝ, (∀ i, 0 ≤ c i) ∧ ∑ i, c i = 1 ∧
        0 < A c lam n ∧ r = hsRHS c lam n} (RT lam n) := by
  refine ⟨⟨Pi.single 0 1, ?_, ?_, ?_, (YM_TONN_hs_attained lam n).symm⟩, ?_⟩
  · intro i; by_cases h : i = 0 <;> simp [Pi.single_apply, h]
  · simp
  · simp [A, Pi.single_apply]; exact pow_pos h0 n
  · rintro r ⟨c, hc, hs, hA, rfl⟩
    exact YM_TONN_hs_valid c lam hc hs hl n hA

/-- log-convexity cross inequality: A(p+n)·A(p+d) ≤ A(p)·A(p+d+n). -/
theorem YM_TONN_A_cross (c lam : Fin (N+1) → ℝ) (hc : ∀ i, 0 ≤ c i) (hl : ∀ i, 0 ≤ lam i)
    (p d n : ℕ) :
    A c lam (p + n) * A c lam (p + d) ≤ A c lam p * A c lam (p + d + n) := by
  set g : Fin (N+1) → Fin (N+1) → ℝ := fun i j =>
    c i * c j * (lam i ^ p * lam j ^ (p + d + n) - lam i ^ (p + n) * lam j ^ (p + d)) with hg
  have key : A c lam p * A c lam (p + d + n) - A c lam (p + n) * A c lam (p + d)
      = ∑ i, ∑ j, g i j := by
    simp only [A, Finset.sum_mul_sum, ← Finset.sum_sub_distrib, hg]
    refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => ?_))
    ring
  have pair : ∀ i j, 0 ≤ g i j + g j i := by
    intro i j
    have e : g i j + g j i = c i * c j * (lam i ^ p * lam j ^ p) *
        ((lam j ^ d - lam i ^ d) * (lam j ^ n - lam i ^ n)) := by
      simp only [hg]; ring
    rw [e]
    have hcc : 0 ≤ c i * c j * (lam i ^ p * lam j ^ p) :=
      mul_nonneg (mul_nonneg (hc i) (hc j))
        (mul_nonneg (pow_nonneg (hl i) p) (pow_nonneg (hl j) p))
    refine mul_nonneg hcc ?_
    rcases le_total (lam i) (lam j) with h | h
    · exact mul_nonneg (sub_nonneg.2 (pow_le_pow_left₀ (hl i) h d))
        (sub_nonneg.2 (pow_le_pow_left₀ (hl i) h n))
    · exact mul_nonneg_of_nonpos_of_nonpos
        (sub_nonpos.2 (pow_le_pow_left₀ (hl j) h d))
        (sub_nonpos.2 (pow_le_pow_left₀ (hl j) h n))
  have hsym : ∑ i, ∑ j, g i j = ∑ i, ∑ j, g j i := Finset.sum_comm
  have h2 : 0 ≤ 2 * ∑ i, ∑ j, g i j := by
    have : 2 * ∑ i, ∑ j, g i j = ∑ i, ∑ j, (g i j + g j i) := by
      rw [two_mul]; nth_rewrite 2 [hsym]
      simp only [← Finset.sum_add_distrib]
    rw [this]
    exact Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => pair i j))
  linarith

/-- (iii) every projection length m gives a valid certificate. -/
theorem YM_TONN_proj_valid (c lam : Fin (N+1) → ℝ) (hc : ∀ i, 0 ≤ c i)
    (hl : ∀ i, 0 ≤ lam i ∧ lam i ≤ lam 0) (h0 : 0 < lam 0) (n m : ℕ)
    (hAmn : 0 < A c lam (m + n)) :
    RT lam n ≤ proj c lam n m := by
  have hle := YM_TONN_A_shift_le c lam hc hl m n
  have hS := YM_TONN_S_nonneg lam (fun i => (hl i).1) n
  have hpow : 0 < lam 0 ^ n := pow_pos h0 n
  unfold RT proj
  have : S lam n / lam 0 ^ n ≤ S lam n * A c lam m / A c lam (m + n) := by
    rw [div_le_div_iff₀ hpow hAmn]
    calc S lam n * A c lam (m + n) ≤ S lam n * (lam 0 ^ n * A c lam m) :=
          mul_le_mul_of_nonneg_left hle hS
      _ = S lam n * A c lam m * lam 0 ^ n := by ring
  linarith

/-- (iv) the projected certificate is non-increasing in m (longer projection
    never hurts): no fidelity requirement on u beyond c₀ > 0. -/
theorem YM_TONN_proj_antitone (c lam : Fin (N+1) → ℝ) (hc : ∀ i, 0 ≤ c i)
    (hl : ∀ i, 0 ≤ lam i) (n m : ℕ)
    (hA1 : 0 < A c lam (m + n)) (hA2 : 0 < A c lam (m + 1 + n)) :
    proj c lam n (m + 1) ≤ proj c lam n m := by
  have hx := YM_TONN_A_cross c lam hc hl m 1 n
  have hS := YM_TONN_S_nonneg lam hl n
  unfold proj
  have : S lam n * A c lam (m + 1) / A c lam (m + 1 + n)
      ≤ S lam n * A c lam m / A c lam (m + n) := by
    rw [div_le_div_iff₀ hA2 hA1]
    calc S lam n * A c lam (m + 1) * A c lam (m + n)
        = S lam n * (A c lam (m + n) * A c lam (m + 1)) := by ring
      _ ≤ S lam n * (A c lam m * A c lam (m + 1 + n)) :=
          mul_le_mul_of_nonneg_left hx hS
      _ = S lam n * A c lam m * A c lam (m + 1 + n) := by ring
  linarith

/-- (v) explicit rate: proj ≤ (Tr Tⁿ/λ₀ⁿ)·A(m)/(c₀λ₀^m) − 1, and
    A(m)/(c₀λ₀^m) − 1 = Σ_{i≠0} (c_i/c₀)(λ_i/λ₀)^m → 0. -/
theorem YM_TONN_proj_rate (c lam : Fin (N+1) → ℝ) (hc : ∀ i, 0 ≤ c i)
    (hl : ∀ i, 0 ≤ lam i) (h0 : 0 < lam 0) (hc0 : 0 < c 0) (n m : ℕ) :
    proj c lam n m ≤ S lam n / lam 0 ^ n * (A c lam m / (c 0 * lam 0 ^ m)) - 1 := by
  have hlow : c 0 * lam 0 ^ (m + n) ≤ A c lam (m + n) :=
    Finset.single_le_sum (f := fun i => c i * lam i ^ (m + n))
      (fun i _ => mul_nonneg (hc i) (pow_nonneg (hl i) _)) (Finset.mem_univ 0)
  have hpos : 0 < c 0 * lam 0 ^ (m + n) := mul_pos hc0 (pow_pos h0 _)
  have hAm : 0 ≤ A c lam m :=
    Finset.sum_nonneg (fun i _ => mul_nonneg (hc i) (pow_nonneg (hl i) _))
  have hnum : 0 ≤ S lam n * A c lam m := mul_nonneg (YM_TONN_S_nonneg lam hl n) hAm
  unfold proj
  have h1 := div_le_div_of_nonneg_left hnum hpos hlow
  have e : S lam n * A c lam m / (c 0 * lam 0 ^ (m + n))
      = S lam n / lam 0 ^ n * (A c lam m / (c 0 * lam 0 ^ m)) := by
    rw [pow_add]; field_simp
  linarith [e ▸ h1]

end YM001.YM_TONN_HSProjection
