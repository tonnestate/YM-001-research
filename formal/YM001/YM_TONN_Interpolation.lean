/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.Interpolation).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# YM-RECON-001 D14/D16 — volume interpolation, finite-spectrum core

Formalises the elementary steps of D14/D16 (RECON-001, 2026-12-11):
* `YM_TONN_lp_mono`      — (L1) ℓ^p monotonicity of a nonnegative finite spectrum (natural exponents r ≤ s),
* `YM_TONN_trace_bound`  — (L4) z ≤ e^{2E} − 1 from the doubling defect, using 0 ≤ x_i ≤ 1,
* `YM_TONN_interp`       — (L3) E(n) ≤ (n/n_k)^4 E(n_k) from monotone free-energy density,
* `YM_TONN_iterate`      — D16.3 u_{k+1} ≤ u_k^M ⇒ u_k ≤ u_0^{M^k},
* `YM_TONN_tail`         — D16.4 geometric YM_TONN_tail Σ_j Δ_{k+j}/M^{4(j+1)} ≤ c q^{M^k}/(M^4−1),
* `YM_TONN_gap_readout`  — D16.5 x₁ ≤ z ≤ Q ⇒ the excited ratio is bounded by Q.
The operator-level inputs (D20: T ≥ 0 trace class; Tr T^n = Σ λ_i^n) are not formalised here.
-/

open Finset

namespace YM001.YM_TONN_Interpolation

/-- (L1) For a nonnegative finite spectrum and natural exponents `0 < r ≤ s`:
`Σ λ_i^s ≤ ((Σ λ_i^r)^(1/r))^s`, i.e. ‖λ‖_s ≤ ‖λ‖_r. -/
theorem YM_TONN_lp_mono {ι : Type*} (S : Finset ι) (lam : ι → ℝ) (hl : ∀ i ∈ S, 0 ≤ lam i)
    {r s : ℕ} (hr : 0 < r) (hrs : r ≤ s) :
    ∑ i ∈ S, lam i ^ s ≤ ((∑ i ∈ S, lam i ^ r) ^ ((1 : ℝ) / r)) ^ s := by
  set A := ∑ i ∈ S, lam i ^ r with hA
  have hA0 : 0 ≤ A := sum_nonneg fun i hi => pow_nonneg (hl i hi) r
  set N := A ^ ((1 : ℝ) / r) with hN
  have hN0 : 0 ≤ N := Real.rpow_nonneg hA0 _
  have hNr : N ^ r = A := by
    rw [hN, ← Real.rpow_natCast, ← Real.rpow_mul hA0]
    have : (1 : ℝ) / r * (r : ℝ) = 1 := by
      have : (r : ℝ) ≠ 0 := by exact_mod_cast hr.ne'
      field_simp
    rw [this, Real.rpow_one]
  have hle : ∀ i ∈ S, lam i ≤ N := by
    intro i hi
    have h1 : lam i ^ r ≤ N ^ r := by
      rw [hNr]; exact single_le_sum (fun j hj => pow_nonneg (hl j hj) r) hi
    exact le_of_pow_le_pow_left₀ hr.ne' hN0 h1
  calc ∑ i ∈ S, lam i ^ s
      = ∑ i ∈ S, lam i ^ r * lam i ^ (s - r) := by
        refine sum_congr rfl fun i _ => ?_
        rw [← pow_add, Nat.add_sub_cancel' hrs]
    _ ≤ ∑ i ∈ S, lam i ^ r * N ^ (s - r) := by
        refine sum_le_sum fun i hi => ?_
        exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hl i hi) (hle i hi) _)
          (pow_nonneg (hl i hi) r)
    _ = A * N ^ (s - r) := by rw [← sum_mul]
    _ = N ^ s := by rw [← hNr, ← pow_add, Nat.add_sub_cancel' hrs]

/-- (L4) If `0 ≤ x_i ≤ 1`, `z = Σ x_i` and the doubling defect
`log((1+z)²/(1+Σ x_i²)) ≤ 2E`, then `z ≤ e^{2E} − 1`. -/
theorem YM_TONN_trace_bound {ι : Type*} (S : Finset ι) (x : ι → ℝ)
    (h0 : ∀ i ∈ S, 0 ≤ x i) (h1 : ∀ i ∈ S, x i ≤ 1) (E : ℝ)
    (hE : Real.log ((1 + ∑ i ∈ S, x i) ^ 2 / (1 + ∑ i ∈ S, x i ^ 2)) ≤ 2 * E) :
    ∑ i ∈ S, x i ≤ Real.exp (2 * E) - 1 := by
  set z := ∑ i ∈ S, x i with hz
  set w := ∑ i ∈ S, x i ^ 2 with hw
  have hz0 : 0 ≤ z := sum_nonneg h0
  have hw0 : 0 ≤ w := sum_nonneg fun i _ => sq_nonneg (x i)
  have hwz : w ≤ z := sum_le_sum fun i hi => by nlinarith [h0 i hi, h1 i hi]
  have key : 1 + z ≤ (1 + z) ^ 2 / (1 + w) := by
    rw [le_div_iff₀ (by linarith)]; nlinarith
  have hlog : Real.log (1 + z) ≤ 2 * E :=
    le_trans (Real.log_le_log (by linarith) key) hE
  have hexp := Real.exp_le_exp.mpr hlog
  rw [Real.exp_log (by linarith)] at hexp
  linarith

/-- (L3) Monotone density ⇒ `E(n) ≤ (n/n_k)^4 E(n_k)` with `E(m) = m^4 (f(m) − f_∞)`. -/
theorem YM_TONN_interp (n nk fn fnk finf : ℝ) (hk : 0 < nk) (hmono : fn ≤ fnk) :
    n ^ 4 * (fn - finf) ≤ (n / nk) ^ 4 * (nk ^ 4 * (fnk - finf)) := by
  have h : (n / nk) ^ 4 * (nk ^ 4 * (fnk - finf)) = n ^ 4 * (fnk - finf) := by
    field_simp
  rw [h]
  exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)

/-- D16.3: `u_{k+1} ≤ u_k^M` and `u ≥ 0` ⇒ `u_k ≤ u_0^{M^k}`. -/
theorem YM_TONN_iterate (M : ℕ) (u : ℕ → ℝ) (h0 : ∀ k, 0 ≤ u k)
    (hstep : ∀ k, u (k + 1) ≤ u k ^ M) : ∀ k, u k ≤ u 0 ^ (M ^ k) := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    calc u (k + 1) ≤ u k ^ M := hstep k
      _ ≤ (u 0 ^ (M ^ k)) ^ M := pow_le_pow_left₀ (h0 k) ih M
      _ = u 0 ^ (M ^ (k + 1)) := by rw [← pow_mul, pow_succ]

/-- D16.4: geometric YM_TONN_tail. If `Δ_{k+j} ≤ c q^{M^{k+j}}` with `0 ≤ q ≤ 1`, `c ≥ 0`, `M ≥ 2`, then every
partial sum `Σ_{j<J} Δ_{k+j}/M^{4(j+1)} ≤ c q^{M^k}/(M^4 − 1)`. -/
theorem YM_TONN_tail (M : ℕ) (hM : 2 ≤ M) (q c : ℝ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (hc : 0 ≤ c)
    (k J : ℕ) (Δ : ℕ → ℝ) (hΔ : ∀ j, Δ (k + j) ≤ c * q ^ (M ^ (k + j))) :
    ∑ j ∈ range J, Δ (k + j) / (M : ℝ) ^ (4 * (j + 1)) ≤ c * q ^ (M ^ k) / ((M : ℝ) ^ 4 - 1) := by
  have hM1 : (1 : ℝ) < (M : ℝ) := by exact_mod_cast (show 1 < M by omega)
  have hM4 : (1 : ℝ) < (M : ℝ) ^ 4 := one_lt_pow₀ hM1 (by norm_num)
  set r : ℝ := 1 / (M : ℝ) ^ 4 with hr
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by rw [hr, div_lt_one (by linarith)]; exact hM4
  set C := c * q ^ (M ^ k) with hC
  have hC0 : 0 ≤ C := mul_nonneg hc (pow_nonneg hq0 _)
  have hterm : ∀ j ∈ range J, Δ (k + j) / (M : ℝ) ^ (4 * (j + 1)) ≤ C * r ^ (j + 1) := by
    intro j _
    have hpow : (M : ℝ) ^ (4 * (j + 1)) = ((M : ℝ) ^ 4) ^ (j + 1) := by rw [pow_mul]
    have hpos : 0 < (M : ℝ) ^ (4 * (j + 1)) := by positivity
    have hq : q ^ (M ^ (k + j)) ≤ q ^ (M ^ k) :=
      pow_le_pow_of_le_one hq0 hq1 (Nat.pow_le_pow_right (by omega) (by omega))
    rw [div_le_iff₀ hpos, hpow, hr, div_pow, one_pow, mul_one_div, div_mul_cancel₀]
    · calc Δ (k + j) ≤ c * q ^ (M ^ (k + j)) := hΔ j
        _ ≤ C := mul_le_mul_of_nonneg_left hq hc
    · positivity
  have hgeom : ∑ j ∈ range J, r ^ (j + 1) ≤ r / (1 - r) := by
    have : ∑ j ∈ range J, r ^ (j + 1) = r * ∑ j ∈ range J, r ^ j := by
      rw [mul_sum]; exact sum_congr rfl fun j _ => by ring
    rw [this, geom_sum_eq hr1.ne, le_div_iff₀ (by linarith)]
    have hrJ : 0 ≤ r ^ J := pow_nonneg hr0 J
    have h1r : (r - 1) ≠ 0 := by linarith
    have : r * ((r ^ J - 1) / (r - 1)) * (1 - r) = r * (1 - r ^ J) := by
      rw [show (1 - r) = -(r - 1) by ring, mul_neg, mul_assoc, div_mul_cancel₀ _ h1r]
      ring
    rw [this]; nlinarith
  have hrr : r / (1 - r) = 1 / ((M : ℝ) ^ 4 - 1) := by
    rw [hr]; field_simp
  calc ∑ j ∈ range J, Δ (k + j) / (M : ℝ) ^ (4 * (j + 1))
      ≤ ∑ j ∈ range J, C * r ^ (j + 1) := sum_le_sum hterm
    _ = C * ∑ j ∈ range J, r ^ (j + 1) := by rw [mul_sum]
    _ ≤ C * (r / (1 - r)) := mul_le_mul_of_nonneg_left hgeom hC0
    _ = C / ((M : ℝ) ^ 4 - 1) := by rw [hrr, mul_one_div]

/-- D16.5 YM_TONN_readout: one excited ratio is bounded by the excited trace, hence by any bound on it. -/
theorem YM_TONN_gap_readout {ι : Type*} (S : Finset ι) (x : ι → ℝ) (h0 : ∀ i ∈ S, 0 ≤ x i)
    (i₀ : ι) (hi : i₀ ∈ S) (Q : ℝ) (hQ : ∑ i ∈ S, x i ≤ Q) : x i₀ ≤ Q :=
  le_trans (single_le_sum h0 hi) hQ

end YM001.YM_TONN_Interpolation
