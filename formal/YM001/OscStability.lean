/-
YM-001 T120 — exact oscillation stability of one renormalization step (finite form) and the
summability of the quartic forcing along the one-loop trajectory. Standard axioms only.
-/
import Mathlib

open Real Finset

namespace YM001.OscStability

/-- One RG step on a finite fibre: R'(V) = −log(Σ w e^{−r} / Σ w) lies in [m, M] whenever r does.
    Hence osc R' ≤ osc r for every positive kernel/retained weight w (no contraction assumed). -/
theorem step_bounds {ι : Type*} (s : Finset ι) (hs : s.Nonempty) (w r : ι → ℝ) (m M : ℝ)
    (hw : ∀ i ∈ s, 0 < w i) (hm : ∀ i ∈ s, m ≤ r i) (hM : ∀ i ∈ s, r i ≤ M) :
    m ≤ -Real.log ((∑ i ∈ s, w i * Real.exp (-r i)) / ∑ i ∈ s, w i) ∧
      -Real.log ((∑ i ∈ s, w i * Real.exp (-r i)) / ∑ i ∈ s, w i) ≤ M := by
  have hW : 0 < ∑ i ∈ s, w i := Finset.sum_pos hw hs
  have hup : ∑ i ∈ s, w i * Real.exp (-r i) ≤ (∑ i ∈ s, w i) * Real.exp (-m) := by
    rw [Finset.sum_mul]
    exact Finset.sum_le_sum fun i hi =>
      mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by linarith [hm i hi])) (hw i hi).le
  have hlo : (∑ i ∈ s, w i) * Real.exp (-M) ≤ ∑ i ∈ s, w i * Real.exp (-r i) := by
    rw [Finset.sum_mul]
    exact Finset.sum_le_sum fun i hi =>
      mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by linarith [hM i hi])) (hw i hi).le
  have hq0 : 0 < (∑ i ∈ s, w i * Real.exp (-r i)) / ∑ i ∈ s, w i :=
    div_pos (lt_of_lt_of_le (mul_pos hW (Real.exp_pos _)) hlo) hW
  constructor
  · have : (∑ i ∈ s, w i * Real.exp (-r i)) / ∑ i ∈ s, w i ≤ Real.exp (-m) := by
      rw [div_le_iff₀ hW]; linarith
    have := Real.log_le_log hq0 this
    rw [Real.log_exp] at this; linarith
  · have : Real.exp (-M) ≤ (∑ i ∈ s, w i * Real.exp (-r i)) / ∑ i ∈ s, w i := by
      rw [le_div_iff₀ hW]; linarith
    have := Real.log_le_log (Real.exp_pos _) this
    rw [Real.log_exp] at this; linarith

/-- Telescoping invariant: Σ_{j ≤ K} 1/(b + j d)² ≤ 1/b² + (1/d)(1/b − 1/(b + K d)). -/
theorem inv_sq_partial (b d : ℝ) (hb : 0 < b) (hd : 0 < d) (K : ℕ) :
    ∑ j ∈ range (K + 1), 1 / (b + j * d) ^ 2 ≤ 1 / b ^ 2 + (1 / d) * (1 / b - 1 / (b + K * d)) := by
  induction K with
  | zero => simp
  | succ K ih =>
    rw [Finset.sum_range_succ]
    have h1 : 0 < b + K * d := by positivity
    have h2 : 0 < b + (K + 1 : ℕ) * d := by positivity
    have key : 1 / (b + ((K + 1 : ℕ) : ℝ) * d) ^ 2 ≤
        (1 / d) * (1 / (b + K * d) - 1 / (b + ((K + 1 : ℕ) : ℝ) * d)) := by
      push_cast at h2 ⊢
      rw [div_le_iff₀ (by positivity)]
      field_simp
      nlinarith [mul_pos h1 hd, mul_pos h2 hd]
    push_cast at key ih ⊢
    linarith

/-- Uniform bound: Σ_{j ≤ K} 1/(b + j d)² ≤ 1/b² + 1/(b d), independent of K. -/
theorem inv_sq_uniform (b d : ℝ) (hb : 0 < b) (hd : 0 < d) (K : ℕ) :
    ∑ j ∈ range (K + 1), 1 / (b + j * d) ^ 2 ≤ 1 / b ^ 2 + 1 / (b * d) := by
  have h := inv_sq_partial b d hb hd K
  have : 0 ≤ (1 / d) * (1 / (b + K * d)) := by positivity
  have e : (1 / d) * (1 / b - 1 / (b + K * d)) = 1 / (b * d) - (1 / d) * (1 / (b + K * d)) := by
    field_simp
  linarith

#print axioms step_bounds
#print axioms inv_sq_partial
#print axioms inv_sq_uniform

end YM001.OscStability
