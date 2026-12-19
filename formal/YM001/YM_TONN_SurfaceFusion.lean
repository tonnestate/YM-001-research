/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.SurfaceFusion).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T093: real-analytic core of exact SU(2) surface fusion screening, the fused
positive decomposition (Shen §6 replacement), the diagonal-weighting obstruction and the
SU(2) fusion-grading theorem (conserved surface charges = Z₂). Sorry-free, no custom axioms.

Analytic inputs NOT formalised here (checked in the theory file, Mathlib has no Bessel I_n):
Z_β = 2I₁(β)/β, r_j = I_{2j+1}/I₁, 1 - r_{1/2} > 1/(32β), the Peter–Weyl expansion of
k^{*A}, and sup k ≤ e^β/Z_β ≤ C_H β^{3/2}.
-/
import Mathlib

open Finset

namespace YM001

/-- `(1-x)^n ≤ exp(-n x)` for `x ≤ 1`. -/
theorem YM_TONN_one_sub_pow_le_exp {x : ℝ} (hx1 : x ≤ 1) (n : ℕ) :
    (1 - x) ^ n ≤ Real.exp (-(n * x)) := by
  have h : 1 - x ≤ Real.exp (-x) := by linarith [Real.add_one_le_exp (-x)]
  calc (1 - x) ^ n ≤ (Real.exp (-x)) ^ n := pow_le_pow_left₀ (by linarith) h n
    _ = Real.exp (-(n * x)) := by rw [← Real.exp_nat_mul]; ring_nf

/-- Screening composition: `‖k^{*A}-1‖_∞ ≤ r^{A-2} K` with `r ≤ 1 - x` gives the
exponential bound `K e^{-(A-2)x}` (apply with `x = 1/(32β)`, `K = C_H β^{3/2}`). -/
theorem YM_TONN_screen_compose {x K r : ℝ} (hr0 : 0 ≤ r) (hr : r ≤ 1 - x)
    (hx1 : x ≤ 1) (hK : 0 ≤ K) (n : ℕ) :
    r ^ n * K ≤ K * Real.exp (-(n * x)) := by
  have h := (pow_le_pow_left₀ hr0 hr n).trans (YM_TONN_one_sub_pow_le_exp hx1 n)
  calc r ^ n * K ≤ Real.exp (-(n * x)) * K := mul_le_mul_of_nonneg_right h hK
    _ = K * Real.exp (-(n * x)) := mul_comm _ _

/-- Fused positive decomposition: for `a, b ∈ [1-ε, 1+ε]` the product splits as
`(1-ε)² + R` with `R ≥ 0`, and the non-constant probability is ≤ `4ε/(1+ε)² ≤ 4ε`. -/
theorem YM_TONN_pos_decomp {ε a b : ℝ} (hε0 : 0 ≤ ε) (hε1 : ε < 1)
    (ha : 1 - ε ≤ a) (ha' : a ≤ 1 + ε) (hb : 1 - ε ≤ b) (hb' : b ≤ 1 + ε) :
    0 ≤ a * b - (1 - ε) ^ 2 ∧
    1 - (1 - ε) ^ 2 / (a * b) ≤ 4 * ε / (1 + ε) ^ 2 ∧
    4 * ε / (1 + ε) ^ 2 ≤ 4 * ε := by
  have hab : 0 < a * b := mul_pos (by linarith) (by linarith)
  have hab' : a * b ≤ (1 + ε) ^ 2 := by nlinarith
  refine ⟨by nlinarith, ?_, ?_⟩
  · have h1 : (1 - ε) ^ 2 / (1 + ε) ^ 2 ≤ (1 - ε) ^ 2 / (a * b) :=
      div_le_div_of_nonneg_left (sq_nonneg _) hab hab'
    have h2 : 1 - (1 - ε) ^ 2 / (1 + ε) ^ 2 = 4 * ε / (1 + ε) ^ 2 := by
      field_simp; ring
    linarith
  · exact div_le_self (by positivity) (by nlinarith)

/-- Area threshold: `log(M/ε) ≤ s` implies `M e^{-s} ≤ ε`. With `M = C_H β^{3/2}`,
`s = (A-2)/(32β)` this is `A ≥ 2 + 32β log(C_H β^{3/2}/ε) ⇒ ε_A ≤ ε`. -/
theorem YM_TONN_area_threshold {M ε s : ℝ} (hM : 0 < M) (hε : 0 < ε)
    (hs : Real.log (M / ε) ≤ s) : M * Real.exp (-s) ≤ ε := by
  have h : Real.exp (-s) ≤ Real.exp (-Real.log (M / ε)) := Real.exp_le_exp.mpr (by linarith)
  rw [Real.exp_neg (Real.log _), Real.exp_log (div_pos hM hε), inv_div] at h
  calc M * Real.exp (-s) ≤ M * (ε / M) := mul_le_mul_of_nonneg_left h hM.le
    _ = ε := by field_simp

/-- Per-area rate of fused discs: if `(A-4)/(64t) ≥ log(4M)` then
`4 M e^{-(A-2)/(32t)} ≤ e^{-A/(64t)}`, i.e. `4ε_A ≤ e^{-A/(64t)}`. -/
theorem YM_TONN_fused_rate {M t A : ℝ} (hM : 0 < M) (ht : 0 < t)
    (hA : Real.log (4 * M) ≤ (A - 4) / (64 * t)) :
    4 * (M * Real.exp (-((A - 2) / (32 * t)))) ≤ Real.exp (-(A / (64 * t))) := by
  have h4 : 4 * M ≤ Real.exp ((A - 4) / (64 * t)) := by
    rw [← Real.exp_log (by positivity : (0:ℝ) < 4 * M)]
    exact Real.exp_le_exp.mpr hA
  have he : (A - 4) / (64 * t) + -((A - 2) / (32 * t)) = -(A / (64 * t)) := by
    field_simp; ring
  calc 4 * (M * Real.exp (-((A - 2) / (32 * t))))
      = (4 * M) * Real.exp (-((A - 2) / (32 * t))) := by ring
    _ ≤ Real.exp ((A - 4) / (64 * t)) * Real.exp (-((A - 2) / (32 * t))) :=
        mul_le_mul_of_nonneg_right h4 (Real.exp_pos _).le
    _ = Real.exp (-(A / (64 * t))) := by rw [← Real.exp_add, he]

/-- Diagonal-weighting obstruction: for a nonnegative influence matrix and any positive
weights, some weighted row sum is at least the corresponding unweighted row sum. -/
theorem YM_TONN_diag_weight {ι : Type*} [Fintype ι] [Nonempty ι] (c : ι → ι → ℝ)
    (hc : ∀ i j, 0 ≤ c i j) (w : ι → ℝ) (hw : ∀ i, 0 < w i) :
    ∃ i, ∑ j, c i j ≤ ∑ j, c i j * w j / w i := by
  obtain ⟨i, -, hi⟩ := Finset.exists_min_image Finset.univ w Finset.univ_nonempty
  refine ⟨i, Finset.sum_le_sum fun j _ => ?_⟩
  rw [le_div_iff₀ (hw i)]
  exact mul_le_mul_of_nonneg_left (hi j (Finset.mem_univ _)) (hc i j)

/-- Translation-invariant (torus) form: if every row sum equals `s`, no diagonal weighting
brings the maximal weighted row sum below `s`, and the trivial weight attains `s`. -/
theorem YM_TONN_diag_weight_inf {ι : Type*} [Fintype ι] [Nonempty ι] (c : ι → ι → ℝ)
    (hc : ∀ i j, 0 ≤ c i j) (s : ℝ) (hs : ∀ i, ∑ j, c i j = s) :
    (∀ w : ι → ℝ, (∀ i, 0 < w i) → ∃ i, s ≤ ∑ j, c i j * w j / w i) ∧
    (∀ i, ∑ j, c i j * (1 : ℝ) / 1 = s) := by
  refine ⟨fun w hw => ?_, fun i => by simpa using hs i⟩
  obtain ⟨i, hi⟩ := YM_TONN_diag_weight c hc w hw
  exact ⟨i, hs i ▸ hi⟩

/-- SU(2) fusion grading (index `n = 2j`): any additive charge `φ` on irreps with
`φ 0 = 0` that is conserved under fusion (`V_c ⊂ V_a ⊗ V_b` iff triangle and even sum)
is `φ n = n • φ 1` with `2 • φ 1 = 0`. Conserved surface charges of SU(2) are Z₂-valued;
for U(1) (`n ⊗ m = n+m`) every homomorphism from ℤ is allowed. -/
theorem YM_TONN_su2_grading {A : Type*} [AddCommGroup A] (φ : ℕ → A) (h0 : φ 0 = 0)
    (hf : ∀ a b c : ℕ, c ≤ a + b → a ≤ b + c → b ≤ a + c → Even (a + b + c) →
      φ c = φ a + φ b) :
    2 • φ 1 = 0 ∧ ∀ n, φ n = n • φ 1 := by
  refine ⟨?_, fun n => ?_⟩
  · have := hf 1 1 0 (by omega) (by omega) (by omega) ⟨1, rfl⟩
    rw [h0] at this; rw [two_nsmul]; exact this.symm
  · induction n with
    | zero => simp [h0]
    | succ n ih =>
      have := hf n 1 (n + 1) (by omega) (by omega) (by omega) ⟨n + 1, by ring⟩
      rw [this, ih, succ_nsmul]

end YM001

#print axioms YM001.YM_TONN_one_sub_pow_le_exp
#print axioms YM001.YM_TONN_screen_compose
#print axioms YM001.YM_TONN_pos_decomp
#print axioms YM001.YM_TONN_area_threshold
#print axioms YM001.YM_TONN_fused_rate
#print axioms YM001.YM_TONN_diag_weight
#print axioms YM001.YM_TONN_diag_weight_inf
#print axioms YM001.YM_TONN_su2_grading
