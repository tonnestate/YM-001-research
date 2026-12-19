/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.CasimirSplit).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# D23: the start excess splits into pressure plus a nonnegative Casimir term

Finite core of D23 (YM-RECON-001). `μ` are the eigenvalues of the (positive, trace-class)
transfer matrix of the spatial torus, `i₀` the vacuum, `n` the time extent, `F = n³ f_∞`.

* `YM_TONN_pow_sum_le`      : `Σ aᵢ^k ≤ (Σ aᵢ)^k` for `aᵢ ≥ 0` (the per-axis trace step `Tr A^{km} ≤ (Tr A^m)^k`).
* `YM_TONN_excess_ge_pressure` : if `log μ₀ ≥ F` then `log Σ μᵢⁿ − n F ≥ log (1 + Σ_{i∈S} (μᵢ/μ₀)ⁿ)`
  for every set `S` of non-vacuum levels (D23.1 with D23.2: `S` = flux-sector tops).
* `YM_TONN_start_forces_flux` : an excess `≤ η` forces `Σ_{i∈S} (μᵢ/μ₀)ⁿ ≤ e^η − 1`.
-/

namespace YM001.YM_TONN_CasimirSplit

open Finset

theorem YM_TONN_pow_sum_le {ι : Type*} (s : Finset ι) (a : ι → ℝ) (ha : ∀ i ∈ s, 0 ≤ a i) (k : ℕ) (hk : 1 ≤ k) :
    ∑ i ∈ s, a i ^ k ≤ (∑ i ∈ s, a i) ^ k := by
  obtain ⟨k, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  have hS : 0 ≤ ∑ i ∈ s, a i := sum_nonneg ha
  calc ∑ i ∈ s, a i ^ (k + 1) = ∑ i ∈ s, a i * a i ^ k := by
        refine sum_congr rfl fun i _ => by ring
    _ ≤ ∑ i ∈ s, a i * (∑ j ∈ s, a j) ^ k := by
        refine sum_le_sum fun i hi => mul_le_mul_of_nonneg_left ?_ (ha i hi)
        exact pow_le_pow_left₀ (ha i hi) (single_le_sum ha hi) k
    _ = (∑ i ∈ s, a i) ^ (k + 1) := by rw [← sum_mul]; ring

theorem YM_TONN_excess_ge_pressure {ι : Type*} [Fintype ι] [DecidableEq ι] (μ : ι → ℝ) (i₀ : ι)
    (hμ : ∀ i, 0 ≤ μ i) (h0 : 0 < μ i₀) (n : ℕ) (F : ℝ) (hF : F ≤ Real.log (μ i₀))
    (S : Finset ι) (hS : i₀ ∉ S) :
    Real.log (1 + ∑ i ∈ S, (μ i / μ i₀) ^ n) ≤ Real.log (∑ i, μ i ^ n) - n * F := by
  have hp : 0 < μ i₀ ^ n := pow_pos h0 n
  have hsum : μ i₀ ^ n + ∑ i ∈ S, μ i ^ n ≤ ∑ i, μ i ^ n := by
    rw [← sum_insert (f := fun i => μ i ^ n) hS]
    exact sum_le_sum_of_subset_of_nonneg (subset_univ _) fun i _ _ => pow_nonneg (hμ i) n
  have hR : 1 + ∑ i ∈ S, (μ i / μ i₀) ^ n = (μ i₀ ^ n + ∑ i ∈ S, μ i ^ n) / μ i₀ ^ n := by
    rw [add_div, div_self hp.ne', sum_div]; congr 1
    exact sum_congr rfl fun i _ => div_pow _ _ _
  have hpos : 0 < 1 + ∑ i ∈ S, (μ i / μ i₀) ^ n :=
    add_pos_of_pos_of_nonneg one_pos (sum_nonneg fun i _ => pow_nonneg (div_nonneg (hμ i) h0.le) n)
  have hA : 0 < μ i₀ ^ n + ∑ i ∈ S, μ i ^ n := by
    rw [hR] at hpos; exact (div_pos_iff_of_pos_right hp).mp hpos
  rw [hR, Real.log_div hA.ne' hp.ne', Real.log_pow]
  have h1 : Real.log (μ i₀ ^ n + ∑ i ∈ S, μ i ^ n) ≤ Real.log (∑ i, μ i ^ n) :=
    Real.log_le_log hA hsum
  have h2 : (n : ℝ) * F ≤ n * Real.log (μ i₀) := mul_le_mul_of_nonneg_left hF (Nat.cast_nonneg n)
  linarith

theorem YM_TONN_start_forces_flux {ι : Type*} [Fintype ι] [DecidableEq ι] (μ : ι → ℝ) (i₀ : ι)
    (hμ : ∀ i, 0 ≤ μ i) (h0 : 0 < μ i₀) (n : ℕ) (F η : ℝ) (hF : F ≤ Real.log (μ i₀))
    (S : Finset ι) (hS : i₀ ∉ S) (hE : Real.log (∑ i, μ i ^ n) - n * F ≤ η) :
    ∑ i ∈ S, (μ i / μ i₀) ^ n ≤ Real.exp η - 1 := by
  have h := le_trans (YM_TONN_excess_ge_pressure μ i₀ hμ h0 n F hF S hS) hE
  have hpos : 0 < 1 + ∑ i ∈ S, (μ i / μ i₀) ^ n :=
    add_pos_of_pos_of_nonneg one_pos (sum_nonneg fun i _ => pow_nonneg (div_nonneg (hμ i) h0.le) n)
  have := (Real.log_le_iff_le_exp hpos).mp h
  linarith

end YM001.YM_TONN_CasimirSplit

#print axioms YM001.YM_TONN_CasimirSplit.YM_TONN_pow_sum_le
#print axioms YM001.YM_TONN_CasimirSplit.YM_TONN_excess_ge_pressure
#print axioms YM001.YM_TONN_CasimirSplit.YM_TONN_start_forces_flux
