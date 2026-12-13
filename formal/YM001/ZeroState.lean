import Mathlib

/-!
# YM-001 D263 extension — zero-state / purity readout lemmas (finite spectra)

* `purity_le_max`, `purity_ge_sq` : w_max² ≤ Σ w² ≤ w_max for a probability vector
  (gives E ≤ D₄ ≤ 2E with E the weighted vacuum deficit),
* `readout` : Σ w² ≥ 1 − u ⇒ every non-maximal weight ≤ u (necessary attenuation at entry),
* `union_bound` : 1 − ∏(1 − xᵢ) ≤ Σ xᵢ on [0,1] (rejected register weight ≤ weighted linear defect),
* `bits` : D_{j+1} ≤ 75 D_j², 75 D₀ ≤ 2^{-1} ⇒ 75 D_j ≤ (1/2)^{2^j} (one bit per doubling of β).
-/

namespace YM001.ZeroState

open Finset

theorem purity_le_max {ι : Type*} (s : Finset ι) (w : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hsum : ∑ i ∈ s, w i = 1) (j : ι) (hmax : ∀ i ∈ s, w i ≤ w j) :
    ∑ i ∈ s, w i ^ 2 ≤ w j := by
  calc ∑ i ∈ s, w i ^ 2 ≤ ∑ i ∈ s, w j * w i := by
        apply sum_le_sum; intro i hi; nlinarith [hw i hi, hmax i hi]
    _ = w j := by rw [← mul_sum, hsum, mul_one]

theorem purity_ge_sq {ι : Type*} (s : Finset ι) (w : ι → ℝ) (j : ι) (hj : j ∈ s) :
    w j ^ 2 ≤ ∑ i ∈ s, w i ^ 2 :=
  single_le_sum (f := fun i => w i ^ 2) (fun i _ => sq_nonneg (w i)) hj

theorem readout {ι : Type*} [DecidableEq ι] (s : Finset ι) (w : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hsum : ∑ i ∈ s, w i = 1) (j : ι) (hj : j ∈ s) (hmax : ∀ i ∈ s, w i ≤ w j)
    (u : ℝ) (hP : 1 - u ≤ ∑ i ∈ s, w i ^ 2) (i : ι) (hi : i ∈ s) (hij : i ≠ j) : w i ≤ u := by
  have h1 := purity_le_max s w hw hsum j hmax
  have hsplit : ∑ k ∈ s, w k = w j + ∑ k ∈ s.erase j, w k := (add_sum_erase s w hj).symm
  have hle : w i ≤ ∑ k ∈ s.erase j, w k :=
    single_le_sum (f := w) (fun k hk => hw k (mem_of_mem_erase hk)) (mem_erase.mpr ⟨hij, hi⟩)
  linarith

theorem union_bound {ι : Type*} [DecidableEq ι] (s : Finset ι) (x : ι → ℝ)
    (h0 : ∀ i ∈ s, 0 ≤ x i) (h1 : ∀ i ∈ s, x i ≤ 1) :
    1 - ∏ i ∈ s, (1 - x i) ≤ ∑ i ∈ s, x i := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a t ha ih =>
    rw [prod_insert ha, sum_insert ha]
    have iht := ih (fun i hi => h0 i (mem_insert_of_mem hi)) (fun i hi => h1 i (mem_insert_of_mem hi))
    have hp0 : 0 ≤ ∏ i ∈ t, (1 - x i) :=
      prod_nonneg (fun i hi => by linarith [h1 i (mem_insert_of_mem hi)])
    have hp1 : ∏ i ∈ t, (1 - x i) ≤ 1 :=
      prod_le_one₀ (fun i hi => by linarith [h1 i (mem_insert_of_mem hi)])
        (fun i hi => by linarith [h0 i (mem_insert_of_mem hi)])
    have ha0 := h0 a (mem_insert_self a t)
    nlinarith

theorem bits (D : ℕ → ℝ) (h0 : ∀ j, 0 ≤ D j) (hstep : ∀ j, D (j + 1) ≤ 75 * D j ^ 2)
    (hD0 : 75 * D 0 ≤ 1 / 2) : ∀ j, 75 * D j ≤ (1 / 2 : ℝ) ^ (2 ^ j) := by
  intro j
  induction j with
  | zero => simpa using hD0
  | succ k ih =>
    have h75 : 75 * D (k + 1) ≤ (75 * D k) ^ 2 := by nlinarith [hstep k]
    calc 75 * D (k + 1) ≤ (75 * D k) ^ 2 := h75
      _ ≤ ((1 / 2 : ℝ) ^ (2 ^ k)) ^ 2 := pow_le_pow_left₀ (by nlinarith [h0 k]) ih 2
      _ = (1 / 2 : ℝ) ^ (2 ^ (k + 1)) := by rw [← pow_mul, pow_succ]

end YM001.ZeroState

#print axioms YM001.ZeroState.purity_le_max
#print axioms YM001.ZeroState.purity_ge_sq
#print axioms YM001.ZeroState.readout
#print axioms YM001.ZeroState.union_bound
#print axioms YM001.ZeroState.bits
