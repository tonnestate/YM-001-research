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

/-- The squaring defect function f(s) = −log(1 − (e^s − 1)²/2). -/
noncomputable def F (s : ℝ) : ℝ := -log (1 - (exp s - 1) ^ 2 / 2)

/-- One exact weighted doubling step, with all intermediate-domain conditions discharged:
from x'_k ≤ F(s_k) (Grover's squaring inequality) and D ≤ 1/160 one gets D' ≤ 75 D² and D' ≤ 1/160. -/
theorem step_exact (x1 x2 x3 x4 a b c d : ℝ)
    (h1 : 0 ≤ x1) (h2 : 0 ≤ x2) (h3 : 0 ≤ x3) (h4 : 0 ≤ x4)
    (ha0 : 0 ≤ a) (hb0 : 0 ≤ b) (hc0 : 0 ≤ c) (_hd0 : 0 ≤ d)
    (hD : 8 * x1 + 4 * x2 + 2 * x3 + x4 ≤ 1 / 160)
    (ha : a ≤ F (8 * x1 + 4 * x2 + 2 * x3 + x4))
    (hb : b ≤ F (8 * x2 + 4 * x3 + 2 * x4 + a))
    (hc : c ≤ F (8 * x3 + 4 * x4 + 2 * a + b))
    (hd : d ≤ F (8 * x4 + 4 * a + 2 * b + c)) :
    8 * a + 4 * b + 2 * c + d ≤ 75 * (8 * x1 + 4 * x2 + 2 * x3 + x4) ^ 2 ∧
    8 * a + 4 * b + 2 * c + d ≤ 1 / 160 := by
  set D := 8 * x1 + 4 * x2 + 2 * x3 + x4 with hDdef
  have hD0 : 0 ≤ D := by positivity
  have ha' : a ≤ 3 / 5 * D ^ 2 := le_trans ha (f_le D hD0 (by linarith))
  have haD : a ≤ D / 200 := by nlinarith
  have hs2 : 8 * x2 + 4 * x3 + 2 * x4 + a ≤ 3 / 50 := by nlinarith
  have hb' : b ≤ 3 / 5 * (8 * x2 + 4 * x3 + 2 * x4 + a) ^ 2 :=
    le_trans hb (f_le _ (by positivity) hs2)
  have hs2D : 8 * x2 + 4 * x3 + 2 * x4 + a ≤ 201 / 100 * D := by nlinarith
  have hbD : b ≤ D / 50 := by
    have : (8 * x2 + 4 * x3 + 2 * x4 + a) ^ 2 ≤ (201 / 100 * D) ^ 2 :=
      pow_le_pow_left₀ (by positivity) hs2D 2
    nlinarith
  have hs3 : 8 * x3 + 4 * x4 + 2 * a + b ≤ 3 / 50 := by nlinarith
  have hc' : c ≤ 3 / 5 * (8 * x3 + 4 * x4 + 2 * a + b) ^ 2 :=
    le_trans hc (f_le _ (by positivity) hs3)
  have hs3D : 8 * x3 + 4 * x4 + 2 * a + b ≤ 403 / 100 * D := by nlinarith
  have hcD : c ≤ D / 10 := by
    have : (8 * x3 + 4 * x4 + 2 * a + b) ^ 2 ≤ (403 / 100 * D) ^ 2 :=
      pow_le_pow_left₀ (by positivity) hs3D 2
    nlinarith
  have hs4 : 8 * x4 + 4 * a + 2 * b + c ≤ 3 / 50 := by nlinarith
  have hd' : d ≤ 3 / 5 * (8 * x4 + 4 * a + 2 * b + c) ^ 2 :=
    le_trans hd (f_le _ (by positivity) hs4)
  have key := recursion x1 x2 x3 x4 a b c d h1 h2 h3 h4 hD ha0 hb0 hc0 ha' hb' hc' hd'
  refine ⟨key, ?_⟩
  nlinarith

/-- Complete chain: the four defect sequences of the dyadic bootstrap, D₀ ≤ 1/160 ⇒
D_j ≤ 1/160 for all j and 75 D_j ≤ (75 D₀)^{2^j}. -/
theorem chain (x1 x2 x3 x4 : ℕ → ℝ)
    (h1 : ∀ j, 0 ≤ x1 j) (h2 : ∀ j, 0 ≤ x2 j) (h3 : ∀ j, 0 ≤ x3 j) (h4 : ∀ j, 0 ≤ x4 j)
    (s1 : ∀ j, x1 (j+1) ≤ F (8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j))
    (s2 : ∀ j, x2 (j+1) ≤ F (8 * x2 j + 4 * x3 j + 2 * x4 j + x1 (j+1)))
    (s3 : ∀ j, x3 (j+1) ≤ F (8 * x3 j + 4 * x4 j + 2 * x1 (j+1) + x2 (j+1)))
    (s4 : ∀ j, x4 (j+1) ≤ F (8 * x4 j + 4 * x1 (j+1) + 2 * x2 (j+1) + x3 (j+1)))
    (h0 : 8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0 ≤ 1 / 160) :
    ∀ j, (8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j ≤ 1 / 160) ∧
      75 * (8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j) ≤
        (75 * (8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0)) ^ (2 ^ j) := by
  set D : ℕ → ℝ := fun j => 8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j with hDdef
  have hstep : ∀ j, D j ≤ 1 / 160 → D (j+1) ≤ 75 * D j ^ 2 ∧ D (j+1) ≤ 1 / 160 := by
    intro j hj
    exact step_exact (x1 j) (x2 j) (x3 j) (x4 j) (x1 (j+1)) (x2 (j+1)) (x3 (j+1)) (x4 (j+1))
      (h1 j) (h2 j) (h3 j) (h4 j) (h1 (j+1)) (h2 (j+1)) (h3 (j+1)) (h4 (j+1)) hj
      (s1 j) (s2 j) (s3 j) (s4 j)
  have hdom : ∀ j, D j ≤ 1 / 160 := by
    intro j; induction j with
    | zero => exact h0
    | succ k ih => exact (hstep k ih).2
  have hpos : ∀ j, 0 ≤ D j := fun j => by
    simp only [hDdef]; nlinarith [h1 j, h2 j, h3 j, h4 j]
  have hit := iterate D hpos (fun j => (hstep j (hdom j)).1)
  exact fun j => ⟨hdom j, hit j⟩

/-- R3 in conditional form (the open input is `hV`): the exact interpolation identity
D = E₀J − V, together with V ≥ E₀J − (1/160 − B), gives D + B ≤ 1/160. -/
theorem r3_conditional (D E0J V B : ℝ) (hid : D = E0J - V) (hV : E0J - (1 / 160 - B) ≤ V) :
    D + B ≤ 1 / 160 := by linarith

end YM001.WeightedGrover

#print axioms YM001.WeightedGrover.f_le
#print axioms YM001.WeightedGrover.recursion
#print axioms YM001.WeightedGrover.iterate
#print axioms YM001.WeightedGrover.step_exact
#print axioms YM001.WeightedGrover.chain
#print axioms YM001.WeightedGrover.r3_conditional
