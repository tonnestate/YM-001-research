/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.FiniteSize).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 S3a: finite-size (Dobrushin-type block influence) criterion, algebraic and
spectral parts. Sorry-free. The measure-theoretic Dobrushin/Rebeschini–van Handel
comparison step (influence ⇒ covariance bound) is NOT formalised here (EXTERN).
-/
import Mathlib

open scoped RealInnerProductSpace
open Finset

namespace YM001

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- (1) Nonnegative influence matrix with row sums ≤ κ: powers are nonnegative and
have row sums ≤ κⁿ, i.e. `‖Cⁿ‖_∞ ≤ κⁿ`. -/
theorem YM_TONN_influence_pow (C : Matrix ι ι ℝ) {κ : ℝ} (hκ : 0 ≤ κ) (hC : ∀ i j, 0 ≤ C i j)
    (hrow : ∀ i, ∑ j, C i j ≤ κ) :
    ∀ n, (∀ i j, 0 ≤ (C ^ n) i j) ∧ ∀ i, ∑ j, (C ^ n) i j ≤ κ ^ n := by
  intro n
  induction n with
  | zero =>
    refine ⟨fun i j => ?_, fun i => ?_⟩
    · simp only [pow_zero, Matrix.one_apply]; split_ifs <;> norm_num
    · simp [pow_zero, Matrix.one_apply]
  | succ n ih =>
    obtain ⟨hnn, hsum⟩ := ih
    refine ⟨fun i j => ?_, fun i => ?_⟩
    · rw [pow_succ', Matrix.mul_apply]
      exact sum_nonneg fun k _ => mul_nonneg (hC i k) (hnn k j)
    · simp_rw [pow_succ', Matrix.mul_apply]
      rw [sum_comm]
      calc ∑ k, ∑ j, C i k * (C ^ n) k j = ∑ k, C i k * ∑ j, (C ^ n) k j := by
            simp_rw [mul_sum]
        _ ≤ ∑ k, C i k * κ ^ n := sum_le_sum fun k _ =>
            mul_le_mul_of_nonneg_left (hsum k) (hC i k)
        _ = (∑ k, C i k) * κ ^ n := by rw [sum_mul]
        _ ≤ κ * κ ^ n := mul_le_mul_of_nonneg_right (hrow i) (pow_nonneg hκ n)

/-- Finite range: if `C i j = 0` whenever `dist i j > 1` (triangle inequality,
`dist i i = 0`), then `(Cⁿ) i j = 0` whenever `dist i j > n`. -/
theorem YM_TONN_influence_pow_range (C : Matrix ι ι ℝ) (dist : ι → ι → ℕ)
    (hself : ∀ i, dist i i = 0) (htri : ∀ i j k, dist i j ≤ dist i k + dist k j)
    (hfr : ∀ i j, 1 < dist i j → C i j = 0) :
    ∀ n i j, n < dist i j → (C ^ n) i j = 0 := by
  intro n
  induction n with
  | zero =>
    intro i j h
    have hij : i ≠ j := by rintro rfl; simp [hself] at h
    simp [hij]
  | succ n ih =>
    intro i j h
    rw [pow_succ, Matrix.mul_apply]
    refine sum_eq_zero fun k _ => ?_
    by_cases hk : n < dist i k
    · rw [ih i k hk, zero_mul]
    · have : 1 < dist k j := by have := htri i j k; omega
      rw [hfr k j this, mul_zero]

/-- (2) Total influence at distance ≥ d (summed over all orders n < d + M) is
at most `κ^d/(1-κ)`, uniformly in M and in the size of ι. -/
theorem YM_TONN_influence_tail (C : Matrix ι ι ℝ) (dist : ι → ι → ℕ) {κ : ℝ}
    (hC : ∀ i j, 0 ≤ C i j) (hrow : ∀ i, ∑ j, C i j ≤ κ) (hκ0 : 0 ≤ κ) (hκ1 : κ < 1)
    (hself : ∀ i, dist i i = 0) (htri : ∀ i j k, dist i j ≤ dist i k + dist k j)
    (hfr : ∀ i j, 1 < dist i j → C i j = 0) (i : ι) (d M : ℕ) :
    ∑ n ∈ range (d + M), ∑ j ∈ univ.filter (fun j => d ≤ dist i j), (C ^ n) i j
      ≤ κ ^ d / (1 - κ) := by
  have hpow := YM_TONN_influence_pow C hκ0 hC hrow
  rw [sum_range_add]
  have hfirst : ∑ n ∈ range d, ∑ j ∈ univ.filter (fun j => d ≤ dist i j), (C ^ n) i j = 0 := by
    refine sum_eq_zero fun n hn => sum_eq_zero fun j hj => ?_
    rw [mem_range] at hn; rw [mem_filter] at hj
    exact YM_TONN_influence_pow_range C dist hself htri hfr n i j (by omega)
  rw [hfirst, zero_add]
  have hterm : ∀ m, ∑ j ∈ univ.filter (fun j => d ≤ dist i j), (C ^ (d + m)) i j ≤ κ ^ d * κ ^ m := by
    intro m
    calc ∑ j ∈ univ.filter (fun j => d ≤ dist i j), (C ^ (d + m)) i j
        ≤ ∑ j, (C ^ (d + m)) i j :=
          sum_le_sum_of_subset_of_nonneg (filter_subset _ _) fun j _ _ => (hpow _).1 i j
      _ ≤ κ ^ (d + m) := (hpow _).2 i
      _ = κ ^ d * κ ^ m := pow_add _ _ _
  calc ∑ m ∈ range M, ∑ j ∈ univ.filter (fun j => d ≤ dist i j), (C ^ (d + m)) i j
      ≤ ∑ m ∈ range M, κ ^ d * κ ^ m := sum_le_sum fun m _ => hterm m
    _ = κ ^ d * ∑ m ∈ range M, κ ^ m := by rw [mul_sum]
    _ ≤ κ ^ d * (1 / (1 - κ)) := by
        gcongr
        rw [geom_sum_eq hκ1.ne, le_div_iff₀ (by linarith)]
        have : 0 ≤ κ ^ M := pow_nonneg hκ0 M
        rw [div_mul_eq_mul_div, div_le_iff_of_neg (by linarith)]; nlinarith
    _ = κ ^ d / (1 - κ) := by ring

/-- Real core: `a xⁿ ≤ b yⁿ` for all n with `a > 0`, `x ≥ 0`, `y > 0` forces `x ≤ y`. -/
theorem YM_TONN_le_of_pow_bound {a b x y : ℝ} (ha : 0 < a) (hy : 0 < y)
    (h : ∀ n : ℕ, a * x ^ n ≤ b * y ^ n) : x ≤ y := by
  by_contra hxy; push Not at hxy
  have hr : 1 < x / y := by rw [lt_div_iff₀ hy]; linarith
  obtain ⟨n, hn⟩ := (tendsto_pow_atTop_atTop_of_one_lt hr).eventually_gt_atTop (b / a)
    |>.exists
  have h1 := h n
  have hyn : 0 < y ^ n := pow_pos hy n
  rw [div_pow, lt_div_iff₀ hyn, div_mul_eq_mul_div, div_lt_iff₀ ha] at hn
  nlinarith

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- (3) Spectral step: `T` symmetric, `T v = λ v`, a test vector `ψ` with
`⟪v,ψ⟫ ≠ 0` and uniform decay `‖Tⁿψ‖ ≤ K κⁿ` (κ > 0) give `|λ| ≤ κ`.
Applied to the physical transfer operator with ψ ranging over a dense family of
local gauge-invariant time-slice observables (so every eigenvector v ⊥ Ω meets
some ψ). -/
theorem YM_TONN_eigen_le_of_decay (T : E →ₗ[ℝ] E) (hsym : ∀ x y, ⟪T x, y⟫ = ⟪x, T y⟫)
    {v ψ : E} {lam κ K : ℝ} (hv : T v = lam • v) (hψ : ⟪v, ψ⟫ ≠ 0) (hκ : 0 < κ)
    (hdec : ∀ n : ℕ, ‖(T ^ n) ψ‖ ≤ K * κ ^ n) : |lam| ≤ κ := by
  have hiter : ∀ n : ℕ, ⟪v, (T ^ n) ψ⟫ = lam ^ n * ⟪v, ψ⟫ := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', Module.End.mul_apply, ← hsym, hv, real_inner_smul_left, ih]; ring
  refine YM_TONN_le_of_pow_bound (a := |⟪v, ψ⟫|) (b := ‖v‖ * K) (abs_pos.mpr hψ) hκ ?_
  intro n
  have hcs := abs_real_inner_le_norm v ((T ^ n) ψ)
  rw [hiter n, abs_mul, abs_pow] at hcs
  calc |⟪v, ψ⟫| * |lam| ^ n = |lam| ^ n * |⟪v, ψ⟫| := by ring
    _ ≤ ‖v‖ * ‖(T ^ n) ψ‖ := hcs
    _ ≤ ‖v‖ * (K * κ ^ n) := mul_le_mul_of_nonneg_left (hdec n) (norm_nonneg v)
    _ = ‖v‖ * K * κ ^ n := by ring

/-- (3') Mass from eigenvalue bound: `0 < λ ≤ κ < 1`, `τ₀ > 0` ⇒
`-log κ / τ₀ ≤ -log λ / τ₀ =: m`. -/
theorem YM_TONN_mass_ge_of_eigen {lam κ τ₀ : ℝ} (hlam : 0 < lam) (hle : lam ≤ κ) (hτ : 0 < τ₀) :
    -Real.log κ / τ₀ ≤ -Real.log lam / τ₀ := by
  have := Real.log_le_log hlam hle
  exact div_le_div_of_nonneg_right (by linarith) hτ.le

/-- Weighted-metric obstruction: for a symmetric pair with influences `a, b ≥ 0`,
`a b ≥ c²`, any weights give `max (a w) (b / w) ≥ c`. Weights cannot push both
rows of a strongly coupled pair below c. -/
theorem YM_TONN_weight_obstruction {a b c w : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hw : 0 < w) (hab : c ^ 2 ≤ a * b) : c ≤ max (a * w) (b / w) := by
  by_contra h; push Not at h
  have h1 : a * w < c := lt_of_le_of_lt (le_max_left _ _) h
  have h2 : b / w < c := lt_of_le_of_lt (le_max_right _ _) h
  have hprod : (a * w) * (b / w) = a * b := by field_simp
  have : (a * w) * (b / w) < c * c :=
    mul_lt_mul'' h1 h2 (by positivity) (by positivity)
  nlinarith

end YM001

#print axioms YM001.YM_TONN_influence_pow
#print axioms YM001.YM_TONN_influence_pow_range
#print axioms YM001.YM_TONN_influence_tail
#print axioms YM001.YM_TONN_eigen_le_of_decay
#print axioms YM001.YM_TONN_mass_ge_of_eigen
#print axioms YM001.YM_TONN_weight_obstruction
