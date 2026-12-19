/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.MultiPathRandomization).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T106 — UV randomization of one-step multi-path blockings: total-variation arithmetic for
M conditionally independent near-Haar transports, and Haar anti-concentration of a small ball on
S³ (curvature–retention bound). Standard axioms only.
-/
import Mathlib

open Real

namespace YM001.YM_TONN_MultiPathRandomization

/-- (1+ε)^M ≤ exp(Mε). -/
theorem YM_TONN_pow_le_exp (ε : ℝ) (hε : 0 ≤ ε) (M : ℕ) : (1 + ε) ^ M ≤ Real.exp (M * ε) := by
  calc (1 + ε) ^ M ≤ Real.exp ε ^ M := pow_le_pow_left₀ (by linarith) (by linarith [Real.add_one_le_exp ε]) M
    _ = Real.exp (M * ε) := by rw [← Real.exp_nat_mul]

/-- e^x − 1 ≤ 2x on [0,1] (convexity of exp and e < 3). -/
theorem YM_TONN_exp_sub_one_le (x : ℝ) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) : Real.exp x - 1 ≤ 2 * x := by
  have hc := convexOn_exp.2 (Set.mem_univ 0) (Set.mem_univ 1) (by linarith : (0:ℝ) ≤ 1 - x) hx0
    (by ring : (1 - x) + x = 1)
  simp only [smul_eq_mul, mul_zero, zero_add, mul_one, Real.exp_zero] at hc
  have he : Real.exp 1 ≤ 3 := by linarith [Real.exp_one_lt_d9]
  nlinarith

/-- Total variation of M near-Haar factors: if Mε ≤ 1 then (1+ε)^M − 1 ≤ 2Mε. -/
theorem YM_TONN_tv_bound (ε : ℝ) (hε : 0 ≤ ε) (M : ℕ) (hM : M * ε ≤ 1) : (1 + ε) ^ M - 1 ≤ 2 * (M * ε) := by
  have h1 := YM_TONN_pow_le_exp ε hε M
  have h2 := YM_TONN_exp_sub_one_le (M * ε) (by positivity) hM
  linarith

/-- Haar small ball on SU(2) = S³: ∫₀^θ sin²ψ dψ ≤ θ³/3 (angle density (2/π) sin²ψ). -/
theorem YM_TONN_small_ball (θ : ℝ) (hθ : 0 ≤ θ) (hθπ : θ ≤ π) :
    ∫ ψ in (0:ℝ)..θ, Real.sin ψ ^ 2 ≤ θ ^ 3 / 3 := by
  have hmono : ∫ ψ in (0:ℝ)..θ, Real.sin ψ ^ 2 ≤ ∫ ψ in (0:ℝ)..θ, ψ ^ 2 := by
    apply intervalIntegral.integral_mono_on hθ
    · exact (continuous_sin.pow 2).intervalIntegrable _ _
    · exact (continuous_pow 2).intervalIntegrable _ _
    · intro ψ hψ
      have h0 : 0 ≤ Real.sin ψ := Real.sin_nonneg_of_nonneg_of_le_pi hψ.1 (hψ.2.trans hθπ)
      have h1 : Real.sin ψ ≤ ψ := Real.sin_le hψ.1
      nlinarith
  have hint : ∫ ψ in (0:ℝ)..θ, ψ ^ 2 = θ ^ 3 / 3 := by
    rw [integral_pow]; ring
  linarith

/-- Curvature–retention bound: conditional density ≤ e^{c} × Haar and Haar(θ_p ≤ θ₀) ≤ (2/π)θ₀³/3
    give P(θ_p ≤ θ₀ | rest) ≤ e^{c}(2/(3π))θ₀³; with c ≤ π² the median angle is ≥ (3π/(4e^{π²}))^{1/3}. -/
theorem YM_TONN_median_bound (P H c θ : ℝ) (hP : P ≤ Real.exp c * H) (hH : H ≤ 2 / π * (θ ^ 3 / 3))
    (hhalf : 1 / 2 ≤ P) : 3 * π / (4 * Real.exp c) ≤ θ ^ 3 := by
  have hec : 0 < Real.exp c := Real.exp_pos c
  have hpi : 0 < π := Real.pi_pos
  rw [div_le_iff₀ (by positivity)]
  have h1 : 1 / 2 ≤ Real.exp c * (2 / π * (θ ^ 3 / 3)) :=
    hhalf.trans (hP.trans (mul_le_mul_of_nonneg_left hH hec.le))
  have h2 : Real.exp c * (2 / π * (θ ^ 3 / 3)) = (2 / (3 * π)) * (Real.exp c * θ ^ 3) := by
    field_simp
  rw [h2] at h1
  have h3 : 3 * π / 4 ≤ Real.exp c * θ ^ 3 := by
    have := mul_le_mul_of_nonneg_left h1 (by positivity : (0:ℝ) ≤ 3 * π / 2)
    field_simp at this ⊢; nlinarith
  nlinarith

#print axioms YM_TONN_pow_le_exp
#print axioms YM_TONN_exp_sub_one_le
#print axioms YM_TONN_tv_bound
#print axioms YM_TONN_small_ball
#print axioms YM_TONN_median_bound

/-- Mod-8 sparse set I₈ = {(z,μ) : Σz ≡ 2μ (mod 8)}, μ ∈ {0,1,2,3}. A plaquette (z; μ, ν), μ ≠ ν, has
    links (z,μ), (z+ν,μ), (z,ν), (z+μ,ν) with coordinate sums σ, σ+1, σ, σ+1. No two lie in I₈. -/
def inI (σ μ : ℤ) : Prop := (σ - 2 * μ) % 8 = 0

theorem YM_TONN_I8_sparse (σ μ ν : ℤ) (hμ : 0 ≤ μ ∧ μ ≤ 3) (hν : 0 ≤ ν ∧ ν ≤ 3) (hne : μ ≠ ν) :
    ¬ (inI σ μ ∧ inI (σ + 1) μ) ∧ ¬ (inI σ ν ∧ inI (σ + 1) ν) ∧ ¬ (inI σ μ ∧ inI σ ν) ∧
    ¬ (inI σ μ ∧ inI (σ + 1) ν) ∧ ¬ (inI (σ + 1) μ ∧ inI σ ν) ∧
    ¬ (inI (σ + 1) μ ∧ inI (σ + 1) ν) := by
  unfold inI; omega

/-- Every straight run of 8 consecutive forward links in direction μ contains a link of I₈. -/
theorem YM_TONN_I8_run (σ μ : ℤ) : ∃ k : ℤ, 0 ≤ k ∧ k < 8 ∧ inI (σ + k) μ :=
  ⟨(2 * μ - σ) % 8, Int.emod_nonneg _ (by norm_num), Int.emod_lt_of_pos _ (by norm_num), by
    unfold inI; omega⟩

#print axioms YM_TONN_I8_sparse
#print axioms YM_TONN_I8_run

end YM001.YM_TONN_MultiPathRandomization
