/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.WeightedGrover).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# YM-001 D263 Part 0 — weighted Grover doubling YM_TONN_recursion (d = 3 space + Euclidean time)

Grover (arXiv 2611.07400, eqs. (3), (13), (A3)–(A7)): the four log purity defects
x_i = −log P_i ≥ 0 of the staggered purities satisfy D₄ = 8x₁+4x₂+2x₃+x₄ and, under the
transfer-matrix hypotheses, x'_k ≤ f(s_k) with f(s) = −log(1 − (e^s−1)²/2) and
s₁ = 8x₁+4x₂+2x₃+x₄, s₂ = 8x₂+4x₃+2x₄+x'₁, s₃ = 8x₃+4x₄+2x'₁+x'₂, s₄ = 8x₄+4x'₁+2x'₂+x'₃.
Here we certify
* `YM_TONN_f_le`      : f(s) ≤ (3/5)s² for 0 ≤ s ≤ 3/50 (actually for the argument range used),
* `YM_TONN_recursion` : the purely algebraic step D' ≤ 75 D² for D ≤ 1/160, given x'_k ≤ (3/5)s_k².
The transfer-matrix inputs (Grover's hypotheses for Yang–Mills, i.e. reflection positivity
in all four directions) are NOT formalised here.
-/

namespace YM001.YM_TONN_WeightedGrover

open Real

/-- e^s − 1 ≤ s/(1−s) for 0 ≤ s < 1, via e^{−s} ≥ 1 − s. -/
lemma YM_TONN_exp_sub_one_le (s : ℝ) (_h0 : 0 ≤ s) (h1 : s < 1) : exp s - 1 ≤ s / (1 - s) := by
  have hpos : 0 < 1 - s := by linarith
  have h := Real.add_one_le_exp (-s)
  have he : exp s * exp (-s) = 1 := by rw [← Real.exp_add]; simp
  have hes : 0 < exp s := Real.exp_pos s
  rw [le_div_iff₀ hpos]
  nlinarith [he, h, hes]

/-- −log(1−y) ≤ y/(1−y) for 0 ≤ y < 1. -/
lemma YM_TONN_neg_log_le (y : ℝ) (_h0 : 0 ≤ y) (h1 : y < 1) : -log (1 - y) ≤ y / (1 - y) := by
  have hpos : 0 < 1 - y := by linarith
  have h := Real.log_le_sub_one_of_pos (inv_pos.mpr hpos)
  rw [Real.log_inv] at h
  have : (1 - y)⁻¹ - 1 = y / (1 - y) := by field_simp; ring
  linarith

/-- f(s) ≤ (3/5) s² on [0, 3/50]. -/
theorem YM_TONN_f_le (s : ℝ) (h0 : 0 ≤ s) (h1 : s ≤ 3 / 50) :
    -log (1 - (exp s - 1) ^ 2 / 2) ≤ 3 / 5 * s ^ 2 := by
  have hs1 : s < 1 := by linarith
  have hq : 0 ≤ exp s - 1 := by linarith [Real.add_one_le_exp s]
  have hb := YM_TONN_exp_sub_one_le s h0 hs1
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
  have hl := YM_TONN_neg_log_le y hy0 hy1
  have : y / (1 - y) ≤ 3 / 5 * s ^ 2 := by
    rw [div_le_iff₀ (by linarith)]; nlinarith
  linarith

/-- The algebraic weighted step: D' = 8a+4b+2c+d ≤ 75 D² for D ≤ 1/160. -/
theorem YM_TONN_recursion (x1 x2 x3 x4 a b c d : ℝ)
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
theorem YM_TONN_iterate (D : ℕ → ℝ) (h0 : ∀ j, 0 ≤ D j) (hstep : ∀ j, D (j + 1) ≤ 75 * D j ^ 2) :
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

/-- Monotonicity of the one-direction majorant on the domain used by the bootstrap. -/
lemma YM_TONN_F_mono_small {u v : ℝ} (hu : 0 ≤ u) (huv : u ≤ v) (hv : v ≤ 3 / 50) :
    F u ≤ F v := by
  have hv0 : 0 ≤ v := le_trans hu huv
  have huq : 0 ≤ exp u - 1 := by linarith [Real.add_one_le_exp u]
  have hvq : 0 ≤ exp v - 1 := by linarith [Real.add_one_le_exp v]
  have hq : exp u - 1 ≤ exp v - 1 := by
    exact sub_le_sub_right (Real.exp_le_exp.mpr huv) 1
  have hy : (exp u - 1) ^ 2 / 2 ≤ (exp v - 1) ^ 2 / 2 := by
    apply div_le_div_of_nonneg_right _ (by norm_num)
    nlinarith [mul_nonneg (sub_nonneg.mpr hq) (add_nonneg huq hvq)]
  have hv1 : v < 1 := by linarith
  have hb := YM_TONN_exp_sub_one_le v hv0 hv1
  have hden : (47 : ℝ) / 50 ≤ 1 - v := by linarith
  have hb' : exp v - 1 ≤ 50 / 47 * v := by
    calc
      exp v - 1 ≤ v / (1 - v) := hb
      _ ≤ 50 / 47 * v := by
        rw [div_le_iff₀ (by linarith)]
        nlinarith
  have hsq : (exp v - 1) ^ 2 ≤ (50 / 47 * v) ^ 2 :=
    pow_le_pow_left₀ hvq hb' 2
  have hsmall : (exp v - 1) ^ 2 / 2 ≤ 1 / 400 := by nlinarith [hsq]
  have hpos : 0 < 1 - (exp v - 1) ^ 2 / 2 := by linarith
  have hlog := Real.log_le_log hpos (show
      1 - (exp v - 1) ^ 2 / 2 ≤ 1 - (exp u - 1) ^ 2 / 2 by linarith)
  unfold F
  linarith

/-- One exact weighted doubling step, with all intermediate-domain conditions discharged:
from x'_k ≤ F(s_k) (Grover's squaring inequality) and D ≤ 1/160 one gets D' ≤ 75 D² and D' ≤ 1/160. -/
theorem YM_TONN_step_exact (x1 x2 x3 x4 a b c d : ℝ)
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
  have ha' : a ≤ 3 / 5 * D ^ 2 := le_trans ha (YM_TONN_f_le D hD0 (by linarith))
  have haD : a ≤ D / 200 := by nlinarith
  have hs2 : 8 * x2 + 4 * x3 + 2 * x4 + a ≤ 3 / 50 := by nlinarith
  have hb' : b ≤ 3 / 5 * (8 * x2 + 4 * x3 + 2 * x4 + a) ^ 2 :=
    le_trans hb (YM_TONN_f_le _ (by positivity) hs2)
  have hs2D : 8 * x2 + 4 * x3 + 2 * x4 + a ≤ 201 / 100 * D := by nlinarith
  have hbD : b ≤ D / 50 := by
    have : (8 * x2 + 4 * x3 + 2 * x4 + a) ^ 2 ≤ (201 / 100 * D) ^ 2 :=
      pow_le_pow_left₀ (by positivity) hs2D 2
    nlinarith
  have hs3 : 8 * x3 + 4 * x4 + 2 * a + b ≤ 3 / 50 := by nlinarith
  have hc' : c ≤ 3 / 5 * (8 * x3 + 4 * x4 + 2 * a + b) ^ 2 :=
    le_trans hc (YM_TONN_f_le _ (by positivity) hs3)
  have hs3D : 8 * x3 + 4 * x4 + 2 * a + b ≤ 403 / 100 * D := by nlinarith
  have hcD : c ≤ D / 10 := by
    have : (8 * x3 + 4 * x4 + 2 * a + b) ^ 2 ≤ (403 / 100 * D) ^ 2 :=
      pow_le_pow_left₀ (by positivity) hs3D 2
    nlinarith
  have hs4 : 8 * x4 + 4 * a + 2 * b + c ≤ 3 / 50 := by nlinarith
  have hd' : d ≤ 3 / 5 * (8 * x4 + 4 * a + 2 * b + c) ^ 2 :=
    le_trans hd (YM_TONN_f_le _ (by positivity) hs4)
  have key := YM_TONN_recursion x1 x2 x3 x4 a b c d h1 h2 h3 h4 hD ha0 hb0 hc0 ha' hb' hc' hd'
  refine ⟨key, ?_⟩
  nlinarith

/-- Complete YM_TONN_chain: the four defect sequences of the dyadic bootstrap, D₀ ≤ 1/160 ⇒
D_j ≤ 1/160 for all j and 75 D_j ≤ (75 D₀)^{2^j}. -/
theorem YM_TONN_chain (x1 x2 x3 x4 : ℕ → ℝ)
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
    exact YM_TONN_step_exact (x1 j) (x2 j) (x3 j) (x4 j) (x1 (j+1)) (x2 (j+1)) (x3 (j+1)) (x4 (j+1))
      (h1 j) (h2 j) (h3 j) (h4 j) (h1 (j+1)) (h2 (j+1)) (h3 (j+1)) (h4 (j+1)) hj
      (s1 j) (s2 j) (s3 j) (s4 j)
  have hdom : ∀ j, D j ≤ 1 / 160 := by
    intro j; induction j with
    | zero => exact h0
    | succ k ih => exact (hstep k ih).2
  have hpos : ∀ j, 0 ≤ D j := fun j => by
    simp only [hDdef]; nlinarith [h1 j, h2 j, h3 j, h4 j]
  have hit := YM_TONN_iterate D hpos (fun j => (hstep j (hdom j)).1)
  exact fun j => ⟨hdom j, hit j⟩

/-! ## Rectangular Wilson bookkeeping

The following finite-dimensional lemma records the geometric part of the four-direction
input. It is deliberately separated from the one-direction spectral estimate: that estimate
must be supplied for the same fixed-coupling partition function on every rectangle below.
-/

structure Rect where
  a : ℝ
  b : ℝ
  c : ℝ
  d : ℝ

@[ext]
theorem Rect.ext {R S : Rect} (ha : R.a = S.a) (hb : R.b = S.b)
    (hc : R.c = S.c) (hd : R.d = S.d) : R = S := by
  cases R
  cases S
  simp_all

def doubleA (R : Rect) : Rect := ⟨2 * R.a, R.b, R.c, R.d⟩
def doubleB (R : Rect) : Rect := ⟨R.a, 2 * R.b, R.c, R.d⟩
def doubleC (R : Rect) : Rect := ⟨R.a, R.b, 2 * R.c, R.d⟩
def doubleD (R : Rect) : Rect := ⟨R.a, R.b, R.c, 2 * R.d⟩
def doubleAll (R : Rect) : Rect := ⟨2 * R.a, 2 * R.b, 2 * R.c, 2 * R.d⟩

def rectDefect (Z : Rect → ℝ) (R : Rect) : ℝ := 16 * Z R - Z (doubleAll R)
def dirDefect (Z : Rect → ℝ) (i : Fin 4) (R : Rect) : ℝ :=
  2 * Z R - Z (match i.val with
    | 0 => doubleA R
    | 1 => doubleB R
    | 2 => doubleC R
    | _ => doubleD R)

def A1 (n : ℝ) : Rect := ⟨n, n, n, n⟩
def A2 (n : ℝ) : Rect := ⟨2 * n, n, n, n⟩
def A3 (n : ℝ) : Rect := ⟨2 * n, 2 * n, n, n⟩
def A4 (n : ℝ) : Rect := ⟨2 * n, 2 * n, 2 * n, n⟩

def S1 (n : ℝ) : Rect := ⟨n, 2 * n, 2 * n, 2 * n⟩
def S2 (n : ℝ) : Rect := ⟨4 * n, n, 2 * n, 2 * n⟩
def S3 (n : ℝ) : Rect := ⟨4 * n, 4 * n, n, 2 * n⟩
def S4 (n : ℝ) : Rect := ⟨4 * n, 4 * n, 4 * n, n⟩

def x1at (Z : Rect → ℝ) (n : ℝ) := dirDefect Z 0 (A1 n)
def x2at (Z : Rect → ℝ) (n : ℝ) := dirDefect Z 1 (A2 n)
def x3at (Z : Rect → ℝ) (n : ℝ) := dirDefect Z 2 (A3 n)
def x4at (Z : Rect → ℝ) (n : ℝ) := dirDefect Z 3 (A4 n)
def x1next (Z : Rect → ℝ) (n : ℝ) := dirDefect Z 0 (doubleAll (A1 n))
def x2next (Z : Rect → ℝ) (n : ℝ) := dirDefect Z 1 (doubleAll (A2 n))
def x3next (Z : Rect → ℝ) (n : ℝ) := dirDefect Z 2 (doubleAll (A3 n))
def x4next (Z : Rect → ℝ) (n : ℝ) := dirDefect Z 3 (doubleAll (A4 n))

lemma YM_TONN_rectDefect_path1234 (Z : Rect → ℝ) (R : Rect) :
    rectDefect Z R =
      8 * dirDefect Z 0 R +
      4 * dirDefect Z 1 (doubleA R) +
      2 * dirDefect Z 2 (doubleB (doubleA R)) +
      dirDefect Z 3 (doubleC (doubleB (doubleA R))) := by
  simp [rectDefect, dirDefect, doubleAll, doubleA, doubleB, doubleC, doubleD]
  ring

lemma YM_TONN_rectDefect_path2341 (Z : Rect → ℝ) (R : Rect) :
    rectDefect Z R =
      8 * dirDefect Z 1 R +
      4 * dirDefect Z 2 (doubleB R) +
      2 * dirDefect Z 3 (doubleC (doubleB R)) +
      dirDefect Z 0 (doubleD (doubleC (doubleB R))) := by
  simp [rectDefect, dirDefect, doubleAll, doubleA, doubleB, doubleC, doubleD]
  ring

lemma YM_TONN_rectDefect_path3412 (Z : Rect → ℝ) (R : Rect) :
    rectDefect Z R =
      8 * dirDefect Z 2 R +
      4 * dirDefect Z 3 (doubleC R) +
      2 * dirDefect Z 0 (doubleD (doubleC R)) +
      dirDefect Z 1 (doubleA (doubleD (doubleC R))) := by
  simp [rectDefect, dirDefect, doubleAll, doubleA, doubleB, doubleC, doubleD]
  ring

lemma YM_TONN_rectDefect_path4123 (Z : Rect → ℝ) (R : Rect) :
    rectDefect Z R =
      8 * dirDefect Z 3 R +
      4 * dirDefect Z 0 (doubleD R) +
      2 * dirDefect Z 1 (doubleA (doubleD R)) +
      dirDefect Z 2 (doubleB (doubleA (doubleD R))) := by
  simp [rectDefect, dirDefect, doubleAll, doubleA, doubleB, doubleC, doubleD]
  ring

lemma YM_TONN_rectDefect_path1342 (Z : Rect → ℝ) (R : Rect) :
    rectDefect Z R =
      8 * dirDefect Z 0 R +
      4 * dirDefect Z 2 (doubleA R) +
      2 * dirDefect Z 3 (doubleC (doubleA R)) +
      dirDefect Z 1 (doubleD (doubleC (doubleA R))) := by
  simp [rectDefect, dirDefect, doubleAll, doubleA, doubleB, doubleC, doubleD]
  ring

lemma YM_TONN_rectDefect_path1243 (Z : Rect → ℝ) (R : Rect) :
    rectDefect Z R =
      8 * dirDefect Z 0 R +
      4 * dirDefect Z 1 (doubleA R) +
      2 * dirDefect Z 3 (doubleB (doubleA R)) +
      dirDefect Z 2 (doubleD (doubleB (doubleA R))) := by
  simp [rectDefect, dirDefect, doubleAll, doubleA, doubleB, doubleC, doubleD]
  ring

lemma YM_TONN_s_geometry (Z : Rect → ℝ) (n : ℝ) :
    rectDefect Z (A1 n) = 8 * x1at Z n + 4 * x2at Z n + 2 * x3at Z n + x4at Z n ∧
    rectDefect Z (A2 n) = 8 * x2at Z n + 4 * x3at Z n + 2 * x4at Z n + x1next Z n ∧
    rectDefect Z (A3 n) = 8 * x3at Z n + 4 * x4at Z n + 2 * x1next Z n + x2next Z n ∧
    rectDefect Z (A4 n) = 8 * x4at Z n + 4 * x1next Z n + 2 * x2next Z n + x3next Z n := by
  constructor
  · simpa [x1at, x2at, x3at, x4at, A1, A2, A3, A4, x1next, x2next, x3next, x4next,
      doubleAll, doubleA, doubleB, doubleC, doubleD] using YM_TONN_rectDefect_path1234 Z (A1 n)
  constructor
  · simpa [x1at, x2at, x3at, x4at, A1, A2, A3, A4, x1next, x2next, x3next, x4next,
      doubleAll, doubleA, doubleB, doubleC, doubleD] using YM_TONN_rectDefect_path2341 Z (A2 n)
  constructor
  · simpa [x1at, x2at, x3at, x4at, A1, A2, A3, A4, x1next, x2next, x3next, x4next,
      doubleAll, doubleA, doubleB, doubleC, doubleD] using YM_TONN_rectDefect_path3412 Z (A3 n)
  · simpa [x1at, x2at, x3at, x4at, A1, A2, A3, A4, x1next, x2next, x3next, x4next,
      doubleAll, doubleA, doubleB, doubleC, doubleD] using YM_TONN_rectDefect_path4123 Z (A4 n)

lemma YM_TONN_last_direction_le_rectDefect (Z : Rect → ℝ)
    (hdir : ∀ i R, 0 ≤ dirDefect Z i R)
    (n : ℝ) :
    0 ≤ dirDefect Z 0 (S1 n) ∧ dirDefect Z 0 (S1 n) ≤ rectDefect Z (A1 n) ∧
    0 ≤ dirDefect Z 1 (S2 n) ∧ dirDefect Z 1 (S2 n) ≤ rectDefect Z (A2 n) ∧
    0 ≤ dirDefect Z 2 (S3 n) ∧ dirDefect Z 2 (S3 n) ≤ rectDefect Z (A3 n) ∧
    0 ≤ dirDefect Z 3 (S4 n) ∧ dirDefect Z 3 (S4 n) ≤ rectDefect Z (A4 n) := by
  have h1 := YM_TONN_rectDefect_path2341 Z (A1 n)
  have h2 := YM_TONN_rectDefect_path1342 Z (A2 n)
  have h3 := YM_TONN_rectDefect_path1243 Z (A3 n)
  have h4 := YM_TONN_rectDefect_path1234 Z (A4 n)
  have h10 := hdir 1 (A1 n)
  have h11 := hdir 2 (doubleB (A1 n))
  have h12 := hdir 3 (doubleC (doubleB (A1 n)))
  have h20 := hdir 0 (A2 n)
  have h21 := hdir 2 (doubleA (A2 n))
  have h22 := hdir 3 (doubleC (doubleA (A2 n)))
  have h30 := hdir 0 (A3 n)
  have h31 := hdir 1 (doubleA (A3 n))
  have h32 := hdir 3 (doubleB (doubleA (A3 n)))
  have h40 := hdir 0 (A4 n)
  have h41 := hdir 1 (doubleA (A4 n))
  have h42 := hdir 2 (doubleB (doubleA (A4 n)))
  have hS1 : S1 n = doubleD (doubleC (doubleB (A1 n))) := by
    ext <;> simp [S1, A1, doubleB, doubleC, doubleD] <;> ring
  have hS2 : S2 n = doubleD (doubleC (doubleA (A2 n))) := by
    ext <;> simp [S2, A2, doubleA, doubleC, doubleD] <;> ring
  have hS3 : S3 n = doubleD (doubleB (doubleA (A3 n))) := by
    ext <;> simp [S3, A3, doubleA, doubleB, doubleD] <;> ring
  have hS4 : S4 n = doubleC (doubleB (doubleA (A4 n))) := by
    ext <;> simp [S4, A4, doubleA, doubleB, doubleC] <;> ring
  refine ⟨hdir 0 (S1 n), ?_, hdir 1 (S2 n), ?_, hdir 2 (S3 n), ?_, hdir 3 (S4 n), ?_⟩
  · rw [hS1, h1]
    nlinarith
  · rw [hS2, h2]
    nlinarith
  · rw [hS3, h3]
    nlinarith
  · rw [hS4, h4]
    nlinarith

lemma YM_TONN_next_is_doubled_comparison_box (Z : Rect → ℝ) (n : ℝ) :
    x1next Z n = dirDefect Z 0 (doubleA (S1 n)) ∧
    x2next Z n = dirDefect Z 1 (doubleB (S2 n)) ∧
    x3next Z n = dirDefect Z 2 (doubleC (S3 n)) ∧
    x4next Z n = dirDefect Z 3 (doubleD (S4 n)) := by
  have h1 : doubleAll (A1 n) = doubleA (S1 n) := by
    ext <;> simp [doubleAll, doubleA, A1, S1] <;> ring
  have h2 : doubleAll (A2 n) = doubleB (S2 n) := by
    ext <;> simp [doubleAll, doubleB, A2, S2] <;> ring
  have h3 : doubleAll (A3 n) = doubleC (S3 n) := by
    ext <;> simp [doubleAll, doubleC, A3, S3] <;> ring
  have h4 : doubleAll (A4 n) = doubleD (S4 n) := by
    ext <;> simp [doubleAll, doubleD, A4, S4] <;> ring
  constructor
  · change dirDefect Z 0 (doubleAll (A1 n)) = dirDefect Z 0 (doubleA (S1 n))
    rw [h1]
  constructor
  · change dirDefect Z 1 (doubleAll (A2 n)) = dirDefect Z 1 (doubleB (S2 n))
    rw [h2]
  constructor
  · change dirDefect Z 2 (doubleAll (A3 n)) = dirDefect Z 2 (doubleC (S3 n))
    rw [h3]
  · change dirDefect Z 3 (doubleAll (A4 n)) = dirDefect Z 3 (doubleD (S4 n))
    rw [h4]

/-- The rectangular geometry supplies the four mixed arguments required by `YM_TONN_chain`.
The one-direction spectral estimate and its applicability to a common Wilson coupling remain
explicit inputs; this lemma does not claim either analytic fact. -/
theorem YM_TONN_rectangular_chain_inputs (Z : Rect → ℝ) (n : ℝ)
    (hdir : ∀ i R, 0 ≤ dirDefect Z i R)
    (hstep : ∀ i R, dirDefect Z i (match i.val with
      | 0 => doubleA R | 1 => doubleB R | 2 => doubleC R | _ => doubleD R)
        ≤ F (dirDefect Z i R))
    (hsmall : rectDefect Z (A1 n) ≤ 3 / 50 ∧ rectDefect Z (A2 n) ≤ 3 / 50 ∧
      rectDefect Z (A3 n) ≤ 3 / 50 ∧ rectDefect Z (A4 n) ≤ 3 / 50) :
    x1next Z n ≤ F (8 * x1at Z n + 4 * x2at Z n + 2 * x3at Z n + x4at Z n) ∧
    x2next Z n ≤ F (8 * x2at Z n + 4 * x3at Z n + 2 * x4at Z n + x1next Z n) ∧
    x3next Z n ≤ F (8 * x3at Z n + 4 * x4at Z n + 2 * x1next Z n + x2next Z n) ∧
    x4next Z n ≤ F (8 * x4at Z n + 4 * x1next Z n + 2 * x2next Z n + x3next Z n) := by
  have hg := YM_TONN_last_direction_le_rectDefect Z hdir n
  have hs := YM_TONN_s_geometry Z n
  have heq := YM_TONN_next_is_doubled_comparison_box Z n
  rcases hsmall with ⟨hsml1, hsml2, hsml3, hsml4⟩
  rcases hs with ⟨hs1, hs2, hs3, hs4⟩
  rcases heq with ⟨he1, he2, he3, he4⟩
  rcases hg with ⟨h01, h11, h02, h21, h03, h31, h04, h41⟩
  constructor
  · rw [he1, ← hs1]
    exact le_trans (hstep 0 (S1 n)) (YM_TONN_F_mono_small h01 h11 hsml1)
  constructor
  · rw [he2, ← hs2]
    exact le_trans (hstep 1 (S2 n)) (YM_TONN_F_mono_small h02 h21 hsml2)
  constructor
  · rw [he3, ← hs3]
    exact le_trans (hstep 2 (S3 n)) (YM_TONN_F_mono_small h03 h31 hsml3)
  · rw [he4, ← hs4]
    exact le_trans (hstep 3 (S4 n)) (YM_TONN_F_mono_small h04 h41 hsml4)

/-- R3 in conditional form (the open input is `hV`): the exact interpolation identity
D = E₀J − V, together with V ≥ E₀J − (1/160 − B), gives D + B ≤ 1/160. -/
theorem YM_TONN_r3_conditional (D E0J V B : ℝ) (hid : D = E0J - V) (hV : E0J - (1 / 160 - B) ≤ V) :
    D + B ≤ 1 / 160 := by linarith

end YM001.YM_TONN_WeightedGrover

#print axioms YM001.YM_TONN_WeightedGrover.YM_TONN_f_le
#print axioms YM001.YM_TONN_WeightedGrover.YM_TONN_recursion
#print axioms YM001.YM_TONN_WeightedGrover.YM_TONN_iterate
#print axioms YM001.YM_TONN_WeightedGrover.YM_TONN_step_exact
#print axioms YM001.YM_TONN_WeightedGrover.YM_TONN_chain
#print axioms YM001.YM_TONN_WeightedGrover.YM_TONN_r3_conditional
