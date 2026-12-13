import Mathlib

/-!
# YM-001 D263 Part 0 — weighted Grover doubling recursion (d = 3 space + Euclidean time)

Grover (arXiv 2611.07400, eqs. (3), (13), (A3)–(A7)): the four log purity defects
x_i = −log P_i ≥ 0 of the staggered purities satisfy D₄ = 8x₁+4x₂+2x₃+x₄ and, under the
transfer-matrix hypotheses, x'_k ≤ f(s_k) with f(s) = −log(1 − (e^s−1)²/2) and
s₁ = 8x₁+4x₂+2x₃+x₄, s₂ = 8x₂+4x₃+2x₄+x'₁, s₃ = 8x₃+4x₄+2x'₁+x'₂, s₄ = 8x₄+4x'₁+2x'₂+x'₃.
Here we certify
* `f_le`      : f(s) ≤ (3/5)s² for 0 ≤ s ≤ 3/50 (actually for the argument range used),
* `recursion` : the purely algebraic step D' ≤ 75 D² for D ≤ 1/160, given x'_k ≤ (3/5)s_k².
The transfer-matrix inputs (Grover's hypotheses for Yang–Mills, i.e. reflection positivity
in all four directions) are NOT formalised here.
-/

namespace YM001.WeightedGrover

open Real

/-- e^s − 1 ≤ s/(1−s) for 0 ≤ s < 1, via e^{−s} ≥ 1 − s. -/
lemma exp_sub_one_le (s : ℝ) (_h0 : 0 ≤ s) (h1 : s < 1) : exp s - 1 ≤ s / (1 - s) := by
  have hpos : 0 < 1 - s := by linarith
  have h := Real.add_one_le_exp (-s)
  have he : exp s * exp (-s) = 1 := by rw [← Real.exp_add]; simp
  have hes : 0 < exp s := Real.exp_pos s
  rw [le_div_iff₀ hpos]
  nlinarith [he, h, hes]

/-- −log(1−y) ≤ y/(1−y) for 0 ≤ y < 1. -/
lemma neg_log_le (y : ℝ) (_h0 : 0 ≤ y) (h1 : y < 1) : -log (1 - y) ≤ y / (1 - y) := by
  have hpos : 0 < 1 - y := by linarith
  have h := Real.log_le_sub_one_of_pos (inv_pos.mpr hpos)
  rw [Real.log_inv] at h
  have : (1 - y)⁻¹ - 1 = y / (1 - y) := by field_simp; ring
  linarith

/-- f(s) ≤ (3/5) s² on [0, 3/50]. -/
theorem f_le (s : ℝ) (h0 : 0 ≤ s) (h1 : s ≤ 3 / 50) :
    -log (1 - (exp s - 1) ^ 2 / 2) ≤ 3 / 5 * s ^ 2 := by
  have hs1 : s < 1 := by linarith
  have hq : 0 ≤ exp s - 1 := by linarith [Real.add_one_le_exp s]
  have hb := exp_sub_one_le s h0 hs1
  have hden : (47 : ℝ) / 50 ≤ 1 - s := by linarith
  -- e^s − 1 ≤ s/(1−s) ≤ (50/47) s
  have hb2 : exp s - 1 ≤ 50 / 47 * s := by
    calc exp s - 1 ≤ s / (1 - s) := hb
      _ ≤ 50 / 47 * s := by
        rw [div_le_iff₀ (by linarith)]; nlinarith
  set y := (exp s - 1) ^ 2 / 2 with hy
  have hy0 : 0 ≤ y := by positivity
  have hyb : y ≤ (50 / 47) ^ 2 * s ^ 2 / 2 := by
    have : (exp s - 1) ^ 2 ≤ (50 / 47 * s) ^ 2 := pow_le_pow_left₀ hq hb2 2
    rw [hy]; nlinarith
  have hys : y ≤ 1 / 400 := by nlinarith
  have hy1 : y < 1 := by linarith
  have hl := neg_log_le y hy0 hy1
  have : y / (1 - y) ≤ 3 / 5 * s ^ 2 := by
    rw [div_le_iff₀ (by linarith)]; nlinarith
  linarith

/-- The algebraic weighted step: D' = 8a+4b+2c+d ≤ 75 D² for D ≤ 1/160. -/
theorem recursion (x1 x2 x3 x4 a b c d : ℝ)
    (h1 : 0 ≤ x1) (h2 : 0 ≤ x2) (h3 : 0 ≤ x3) (h4 : 0 ≤ x4)
    (hD : 8 * x1 + 4 * x2 + 2 * x3 + x4 ≤ 1 / 160)
    (ha0 : 0 ≤ a) (hb0 : 0 ≤ b) (hc0 : 0 ≤ c)
    (ha : a ≤ 3 / 5 * (8 * x1 + 4 * x2 + 2 * x3 + x4) ^ 2)
    (hb : b ≤ 3 / 5 * (8 * x2 + 4 * x3 + 2 * x4 + a) ^ 2)
    (hc : c ≤ 3 / 5 * (8 * x3 + 4 * x4 + 2 * a + b) ^ 2)
    (hd : d ≤ 3 / 5 * (8 * x4 + 4 * a + 2 * b + c) ^ 2) :
    8 * a + 4 * b + 2 * c + d ≤ 75 * (8 * x1 + 4 * x2 + 2 * x3 + x4) ^ 2 := by
  set D := 8 * x1 + 4 * x2 + 2 * x3 + x4 with hDdef
  have hD0 : 0 ≤ D := by positivity
  -- a ≤ (3/5)D·D ≤ D/200
  have ha' : a ≤ D / 200 := by nlinarith
  have hs2 : 8 * x2 + 4 * x3 + 2 * x4 + a ≤ 201 / 100 * D := by nlinarith
  have hb' : b ≤ 3 / 5 * (201 / 100 * D) ^ 2 :=
    le_trans hb (by gcongr)
  have hb'' : b ≤ D / 50 := by nlinarith
  have hs3 : 8 * x3 + 4 * x4 + 2 * a + b ≤ 403 / 100 * D := by nlinarith
  have hc' : c ≤ 3 / 5 * (403 / 100 * D) ^ 2 :=
    le_trans hc (by gcongr)
  have hc'' : c ≤ D / 10 := by nlinarith
  have hs4 : 8 * x4 + 4 * a + 2 * b + c ≤ 817 / 100 * D := by nlinarith
  have hd' : d ≤ 3 / 5 * (817 / 100 * D) ^ 2 :=
    le_trans hd (by gcongr)
  nlinarith

/-- Consequence (D263-P0): D_j ≤ 75^{-1} (75 D_0)^{2^j}. -/
theorem iterate (D : ℕ → ℝ) (h0 : ∀ j, 0 ≤ D j) (hstep : ∀ j, D (j + 1) ≤ 75 * D j ^ 2) :
    ∀ j, 75 * D j ≤ (75 * D 0) ^ (2 ^ j) := by
  intro j
  induction j with
  | zero => simp
  | succ k ih =>
    have h75 : 75 * D (k + 1) ≤ (75 * D k) ^ 2 := by nlinarith [hstep k]
    calc 75 * D (k + 1) ≤ (75 * D k) ^ 2 := h75
      _ ≤ ((75 * D 0) ^ (2 ^ k)) ^ 2 := by
          exact pow_le_pow_left₀ (by nlinarith [h0 k]) ih 2
      _ = (75 * D 0) ^ (2 ^ (k + 1)) := by rw [← pow_mul, pow_succ]

end YM001.WeightedGrover

#print axioms YM001.WeightedGrover.f_le
#print axioms YM001.WeightedGrover.recursion
#print axioms YM001.WeightedGrover.iterate
