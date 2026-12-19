/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.RelEntropy).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib
/-! D264: endpoint relative-entropy identity reduced to transfer-matrix purities.
All statements are algebraic consequences; the open input is a bound on Z_exc. -/
open Real Finset
namespace YM001.YM_TONN_RelEntropy

/-- Spectral YM_TONN_sandwich: for positive transfer weights v_i (v_j maximal), with
P = Σ v²/(Σ v)² and Z = (Σ v)/v_j − 1, one has log(1+Z) ≤ −log P ≤ 2 log(1+Z). -/
theorem YM_TONN_sandwich {ι : Type*} (s : Finset ι) (v : ι → ℝ) (hv : ∀ i ∈ s, 0 < v i)
    (j : ι) (hj : j ∈ s) (hmax : ∀ i ∈ s, v i ≤ v j) :
    log ((∑ i ∈ s, v i) / v j) ≤ -log ((∑ i ∈ s, v i ^ 2) / (∑ i ∈ s, v i) ^ 2) ∧
    -log ((∑ i ∈ s, v i ^ 2) / (∑ i ∈ s, v i) ^ 2) ≤ 2 * log ((∑ i ∈ s, v i) / v j) := by
  set T := ∑ i ∈ s, v i
  set Q := ∑ i ∈ s, v i ^ 2
  have hvj : 0 < v j := hv j hj
  have hT : 0 < T := sum_pos hv ⟨j, hj⟩
  have hQlo : v j ^ 2 ≤ Q :=
    single_le_sum (f := fun i => v i ^ 2) (fun i _ => sq_nonneg (v i)) hj
  have hQhi : Q ≤ v j * T := by
    rw [mul_sum]; apply sum_le_sum; intro i hi; nlinarith [hv i hi, hmax i hi]
  have hQ : 0 < Q := lt_of_lt_of_le (by positivity) hQlo
  constructor
  · -- −log(Q/T²) = log(T²/Q) ≥ log(T/v_j) since T²/Q ≥ T/v_j
    rw [← log_inv, inv_div]
    apply log_le_log (by positivity)
    rw [div_le_div_iff₀ hvj hQ]; nlinarith
  · rw [← log_inv, inv_div, ← log_rpow (by positivity)]
    apply log_le_log (by positivity)
    rw [show ((T / v j) ^ (2:ℝ)) = T ^ 2 / v j ^ 2 by
      rw [show (2:ℝ) = ((2:ℕ):ℝ) by norm_num, rpow_natCast, div_pow]]
    rw [div_le_div_iff₀ hQ (by positivity)]; nlinarith

/-- Endpoint identity bookkeeping: KL = E₀J − D, so the D264 target KL > E₀J − ε is D < ε. -/
theorem YM_TONN_target_iff (KL E0J D ε : ℝ) (hid : KL = E0J - D) : (E0J - ε < KL) ↔ D < ε := by
  constructor <;> intro h <;> linarith

/-- Directional YM_TONN_multiplicities (8,4,2,1): sufficient and necessary forms of R3. -/
theorem YM_TONN_r3_window (D Z : Fin 4 → ℝ) (ε : ℝ)
    (hlo : ∀ k, log (1 + Z k) ≤ D k) (hhi : ∀ k, D k ≤ 2 * log (1 + Z k)) :
    (8 * (2 * log (1 + Z 0)) + 4 * (2 * log (1 + Z 1)) + 2 * (2 * log (1 + Z 2))
        + 2 * log (1 + Z 3) < ε → 8 * D 0 + 4 * D 1 + 2 * D 2 + D 3 < ε) ∧
    (8 * D 0 + 4 * D 1 + 2 * D 2 + D 3 < ε →
        8 * log (1 + Z 0) + 4 * log (1 + Z 1) + 2 * log (1 + Z 2) + log (1 + Z 3) < ε) := by
  constructor <;> intro h <;>
    nlinarith [hlo 0, hlo 1, hlo 2, hlo 3, hhi 0, hhi 1, hhi 2, hhi 3]

/-- Control (no-go for group-agnostic arguments): rejection r ≥ 0.02192 in one direction
(free Maxwell, D263-CTRL), i.e. P ≤ 1 − r, forces D ≥ −log(1 − r) > 1/160. -/
theorem YM_TONN_maxwell_excludes (P r : ℝ) (hP : 0 < P) (hr : 2192 / 100000 ≤ r) (hPr : P ≤ 1 - r) :
    1 / 160 < -log P := by
  have h1 : log P ≤ P - 1 := log_le_sub_one_of_pos hP
  linarith

end YM001.YM_TONN_RelEntropy

#print axioms YM001.YM_TONN_RelEntropy.YM_TONN_sandwich
#print axioms YM001.YM_TONN_RelEntropy.YM_TONN_target_iff
#print axioms YM001.YM_TONN_RelEntropy.YM_TONN_r3_window
#print axioms YM001.YM_TONN_RelEntropy.YM_TONN_maxwell_excludes
