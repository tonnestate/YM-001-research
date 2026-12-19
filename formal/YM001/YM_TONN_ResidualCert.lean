/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.ResidualCert).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib
/-! D265: Gram residual certificate, trace-class (ℕ-indexed) extension of the D264 YM_TONN_sandwich,
sup-bound of the polymer activity, and the strong-coupling threshold arithmetic. -/
open Real Finset
namespace YM001.YM_TONN_ResidualCert

/-- B ⪯ A in spectral coordinates: (Σ λ c φ)² ≤ (Σ λ φ²)(Σ λ c²). -/
theorem YM_TONN_cs_dominance {ι : Type*} (s : Finset ι) (l c φ : ι → ℝ) (hl : ∀ i ∈ s, 0 ≤ l i) :
    (∑ i ∈ s, l i * c i * φ i) ^ 2 ≤ (∑ i ∈ s, l i * φ i ^ 2) * (∑ i ∈ s, l i * c i ^ 2) := by
  have h := sum_mul_sq_le_sq_mul_sq s (fun i => √(l i) * φ i) (fun i => √(l i) * c i)
  have e1 : ∀ i ∈ s, √(l i) * φ i * (√(l i) * c i) = l i * c i * φ i := by
    intro i hi
    rw [show √(l i) * φ i * (√(l i) * c i) = √(l i) ^ 2 * c i * φ i by ring, sq_sqrt (hl i hi)]
  have e2 : ∀ i ∈ s, (√(l i) * φ i) ^ 2 = l i * φ i ^ 2 := by
    intro i hi; rw [mul_pow, sq_sqrt (hl i hi)]
  have e3 : ∀ i ∈ s, (√(l i) * c i) ^ 2 = l i * c i ^ 2 := by
    intro i hi; rw [mul_pow, sq_sqrt (hl i hi)]
  rw [sum_congr rfl e1, sum_congr rfl e2, sum_congr rfl e3] at h
  exact h

/-- q = Σλ²c²/Σλc² ≤ λ_max. -/
theorem YM_TONN_q_le_max {ι : Type*} (s : Finset ι) (l c : ι → ℝ) (lm : ℝ)
    (hl : ∀ i ∈ s, 0 ≤ l i) (hm : ∀ i ∈ s, l i ≤ lm) :
    ∑ i ∈ s, l i ^ 2 * c i ^ 2 ≤ lm * ∑ i ∈ s, l i * c i ^ 2 := by
  rw [mul_sum]; apply sum_le_sum; intro i hi
  have := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (hm i hi) (hl i hi)) (sq_nonneg (c i))
  nlinarith [this]

/-- Boxed certificate: Z_exc = (TrA − λ₀)/λ₀ ≤ (TrA − q)/q = Tr R / q. -/
theorem YM_TONN_zexc_le_cert (TrA l0 q : ℝ) (hq : 0 < q) (hql : q ≤ l0) (hT : 0 ≤ TrA) :
    (TrA - l0) / l0 ≤ (TrA - q) / q := by
  have hl0 : 0 < l0 := lt_of_lt_of_le hq hql
  rw [div_le_div_iff₀ hl0 hq]; nlinarith

/-- Trace-class extension of the D264 YM_TONN_sandwich (countable spectrum, λ₀ maximal). -/
theorem YM_TONN_sandwich_tsum (l : ℕ → ℝ) (h0 : ∀ i, 0 ≤ l i) (hs : Summable l)
    (hmax : ∀ i, l i ≤ l 0) (hpos : 0 < l 0) :
    log ((∑' i, l i) / l 0) ≤ -log ((∑' i, l i ^ 2) / (∑' i, l i) ^ 2) ∧
    -log ((∑' i, l i ^ 2) / (∑' i, l i) ^ 2) ≤ 2 * log ((∑' i, l i) / l 0) := by
  have hb : ∀ i, l i ^ 2 ≤ l 0 * l i := fun i => by nlinarith [h0 i, hmax i]
  have hs2 : Summable (fun i => l i ^ 2) :=
    Summable.of_nonneg_of_le (fun i => sq_nonneg _) hb (hs.mul_left (l 0))
  set T := ∑' i, l i
  set Q := ∑' i, l i ^ 2
  have hT0 : l 0 ≤ T := hs.le_tsum 0 (fun j _ => h0 j)
  have hT : 0 < T := lt_of_lt_of_le hpos hT0
  have hQlo : l 0 ^ 2 ≤ Q := hs2.le_tsum 0 (fun j _ => sq_nonneg _)
  have hQhi : Q ≤ l 0 * T := by
    rw [← tsum_mul_left]; exact hs2.tsum_le_tsum hb (hs.mul_left _)
  have hQ : 0 < Q := lt_of_lt_of_le (by positivity) hQlo
  constructor
  · rw [← log_inv, inv_div]
    apply log_le_log (by positivity)
    rw [div_le_div_iff₀ hpos hQ]; nlinarith
  · rw [← log_inv, inv_div, ← log_rpow (by positivity)]
    apply log_le_log (by positivity)
    rw [show ((T / l 0) ^ (2:ℝ)) = T ^ 2 / l 0 ^ 2 by
      rw [show (2:ℝ) = ((2:ℕ):ℝ) by norm_num, rpow_natCast, div_pow]]
    rw [div_le_div_iff₀ hQ (by positivity)]; nlinarith

/-- Trace-class certificate: q ≤ λ₀ for a normalized trial vector (countable spectrum). -/
theorem YM_TONN_q_le_max_tsum (l c : ℕ → ℝ) (h0 : ∀ i, 0 ≤ l i) (hmax : ∀ i, l i ≤ l 0)
    (hc : Summable (fun i => c i ^ 2)) :
    ∑' i, l i ^ 2 * c i ^ 2 ≤ l 0 * ∑' i, l i * c i ^ 2 := by
  have h1 : ∀ i, l i * c i ^ 2 ≤ l 0 * c i ^ 2 := fun i =>
    mul_le_mul_of_nonneg_right (hmax i) (sq_nonneg _)
  have hs1 : Summable (fun i => l i * c i ^ 2) :=
    Summable.of_nonneg_of_le (fun i => mul_nonneg (h0 i) (sq_nonneg _)) h1 (hc.mul_left _)
  have h2 : ∀ i, l i ^ 2 * c i ^ 2 ≤ l 0 * (l i * c i ^ 2) := fun i => by
    have := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (hmax i) (h0 i)) (sq_nonneg (c i))
    nlinarith [this]
  have hs2 : Summable (fun i => l i ^ 2 * c i ^ 2) :=
    Summable.of_nonneg_of_le (fun i => mul_nonneg (sq_nonneg _) (sq_nonneg _)) h2 (hs1.mul_left _)
  rw [← tsum_mul_left]; exact hs2.tsum_le_tsum h2 (hs1.mul_left _)

/-- Polymer activity sup-bound: f = e^x/c₀ − 1 with |x| ≤ β, 1 ≤ c₀ ≤ e^{β²/2}
(Jensen, Hoeffding; range of (1/N)Re tr U ⊂ [−1,1] for SU(2), SU(3), G₂). -/
theorem YM_TONN_eps_sup (β x c : ℝ) (hβ : 0 ≤ β) (hx1 : -β ≤ x) (hx2 : x ≤ β)
    (hc1 : 1 ≤ c) (hc2 : c ≤ exp (β ^ 2 / 2)) : |exp x / c - 1| ≤ exp β - 1 := by
  have hc0 : 0 < c := by linarith
  rw [abs_le]; constructor
  · -- lower branch: 1 − e^x/c ≤ 1 − e^{−β−β²/2} ≤ β + β²/2 ≤ e^β − 1
    have h1 : exp (-β - β ^ 2 / 2) ≤ exp x / c := by
      rw [le_div_iff₀ hc0]
      calc exp (-β - β ^ 2 / 2) * c ≤ exp (-β - β ^ 2 / 2) * exp (β ^ 2 / 2) :=
            mul_le_mul_of_nonneg_left hc2 (exp_pos _).le
        _ = exp (-β) := by rw [← exp_add]; ring_nf
        _ ≤ exp x := exp_le_exp.mpr hx1
    have h2 : 1 - (β + β ^ 2 / 2) ≤ exp (-β - β ^ 2 / 2) := by
      have := add_one_le_exp (-β - β ^ 2 / 2); linarith
    have h3 : 1 + β + β ^ 2 / 2 ≤ exp β := quadratic_le_exp_of_nonneg hβ
    linarith
  · have h1 : exp x / c ≤ exp x := div_le_self (exp_pos _).le hc1
    have h2 : exp x ≤ exp β := exp_le_exp.mpr hx2
    linarith

/-- ρ = 424·e·(e^β − 1) ≤ 1/2 for 0 ≤ β ≤ 4.3·10⁻⁴. -/
theorem YM_TONN_rho_half (β : ℝ) (h0 : 0 ≤ β) (h1 : β ≤ 43 / 100000) :
    424 * exp 1 * (exp β - 1) ≤ 1 / 2 := by
  have he : exp 1 < 2.7182818286 := exp_one_lt_d9
  have hb : exp β * (1 - β) ≤ 1 := by
    have := add_one_le_exp (-β)
    calc exp β * (1 - β) ≤ exp β * exp (-β) :=
          mul_le_mul_of_nonneg_left (by linarith) (exp_pos _).le
      _ = 1 := by rw [← exp_add]; simp
  have hb2 : exp β - 1 ≤ 43 / 100000 / (1 - 43 / 100000) := by
    rw [le_div_iff₀ (by norm_num)]; nlinarith [exp_pos β]
  have hpos : 0 ≤ exp β - 1 := by linarith [add_one_le_exp β]
  have : 424 * exp 1 * (exp β - 1) ≤ 424 * 2.7182818286 * (43 / 100000 / (1 - 43 / 100000)) := by
    apply mul_le_mul (by linarith) hb2 hpos (by norm_num)
  linarith [show (424 : ℝ) * 2.7182818286 * (43 / 100000 / (1 - 43 / 100000)) ≤ 1 / 2 by norm_num]

/-- L⁴·16^{−L} is nonincreasing for L ≥ 1 (since (L+1)⁴ ≤ 16 L⁴). -/
theorem YM_TONN_decay_step (L : ℕ) (hL : 1 ≤ L) :
    ((L + 1 : ℕ) : ℝ) ^ 4 * (1 / 2 : ℝ) ^ (4 * (L + 1)) ≤ (L : ℝ) ^ 4 * (1 / 2 : ℝ) ^ (4 * L) := by
  have hL' : (1 : ℝ) ≤ L := by exact_mod_cast hL
  have h16 : ((L + 1 : ℕ) : ℝ) ^ 4 ≤ 16 * (L : ℝ) ^ 4 := by
    push_cast
    have : (L : ℝ) + 1 ≤ 2 * L := by linarith
    calc ((L : ℝ) + 1) ^ 4 ≤ (2 * L) ^ 4 := pow_le_pow_left₀ (by positivity) this 4
      _ = 16 * (L : ℝ) ^ 4 := by ring
  rw [show 4 * (L + 1) = 4 * L + 4 by ring, pow_add]
  have hp : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ (4 * L) := by positivity
  calc ((L + 1 : ℕ) : ℝ) ^ 4 * ((1 / 2 : ℝ) ^ (4 * L) * (1 / 2) ^ 4)
      = ((L + 1 : ℕ) : ℝ) ^ 4 / 16 * (1 / 2 : ℝ) ^ (4 * L) := by ring
    _ ≤ (L : ℝ) ^ 4 * (1 / 2 : ℝ) ^ (4 * L) := by
        apply mul_le_mul_of_nonneg_right _ hp; linarith

/-- Threshold: for ρ ≤ 1/2 and L ≥ 8, 1728·L⁴·ρ^{4L} ≤ 1728·8⁴·2⁻³² < 1/320. -/
theorem YM_TONN_cert_small (ρ : ℝ) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1 / 2) (L : ℕ) (hL : 8 ≤ L) :
    1728 * (L : ℝ) ^ 4 * ρ ^ (4 * L) < 1 / 320 := by
  have hmono : ∀ n : ℕ, 8 ≤ n → (n : ℝ) ^ 4 * (1 / 2 : ℝ) ^ (4 * n) ≤ (8 : ℝ) ^ 4 * (1 / 2 : ℝ) ^ 32 := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => norm_num
    | succ k hk ih => exact le_trans (YM_TONN_decay_step k (by omega)) ih
  have hρ : ρ ^ (4 * L) ≤ (1 / 2 : ℝ) ^ (4 * L) := pow_le_pow_left₀ h0 h1 _
  have := hmono L hL
  have hL4 : (0 : ℝ) ≤ (L : ℝ) ^ 4 := by positivity
  calc 1728 * (L : ℝ) ^ 4 * ρ ^ (4 * L) ≤ 1728 * ((L : ℝ) ^ 4 * (1 / 2 : ℝ) ^ (4 * L)) := by
        rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hρ hL4) (by norm_num)
    _ ≤ 1728 * ((8 : ℝ) ^ 4 * (1 / 2 : ℝ) ^ 32) := by linarith
    _ < 1 / 320 := by norm_num

/-- Multiplicities: Λ_k ≤ 27·2^{k−1}·W (W = L⁴ρ^{κL}) ⇒ 2Σ m_k Λ_k ≤ 1728·W. -/
theorem YM_TONN_multiplicities (Λ0 Λ1 Λ2 Λ3 W : ℝ)
    (h0 : Λ0 ≤ 27 * W) (h1 : Λ1 ≤ 54 * W) (h2 : Λ2 ≤ 108 * W) (h3 : Λ3 ≤ 216 * W) :
    2 * (8 * Λ0 + 4 * Λ1 + 2 * Λ2 + Λ3) ≤ 1728 * W := by linarith

/-- Consolidation: finite-volume transfer gap from the certificate. If e^{−mL} ≤ Z_exc ≤ e^{Y} − 1
(Λ_k ≤ Y) and 0 < Y ≤ 1/2, then m ≥ −log(8Y)/L. With Y = 216·L⁴ρ^{4L} (Λ_k ≤ 27·V_k·ρ^{4L},
V_k ≤ 8L⁴) this is m ≥ 4 log(1/ρ) − (log 1728 + 4 log L)/L. -/
theorem YM_TONN_gap_from_cert (m Lr Y : ℝ) (hL : 0 < Lr) (hY0 : 0 < Y) (hY : Y ≤ 1 / 2)
    (h : exp (-m * Lr) ≤ exp Y - 1) : -log (8 * Y) / Lr ≤ m := by
  have hb : exp Y * (1 - Y) ≤ 1 := by
    calc exp Y * (1 - Y) ≤ exp Y * exp (-Y) :=
          mul_le_mul_of_nonneg_left (by linarith [add_one_le_exp (-Y)]) (exp_pos _).le
      _ = 1 := by rw [← exp_add]; simp
  have h2 : exp Y - 1 ≤ 8 * Y := by nlinarith [exp_pos Y]
  have h3 : -m * Lr ≤ log (8 * Y) := by
    rw [← exp_le_exp, exp_log (by positivity)]; linarith
  rw [div_le_iff₀ hL]; linarith

/-- Value at ρ = 1/2, L = 8: −log(1728·8⁴·2⁻³²)/8 = (7/4)log 2 − (3/8)log 3 ≥ 0.80. -/
theorem YM_TONN_gap_value : (4 : ℝ) / 5 ≤ -log (1728 * 8 ^ 4 * (1 / 2) ^ 32) / 8 := by
  have hnum : (1728 : ℝ) * 8 ^ 4 * (1 / 2) ^ 32 = 3 ^ 3 / 2 ^ 14 := by norm_num
  rw [hnum, log_div (by norm_num) (by norm_num), log_pow, log_pow]
  have h2 : 0.6931471803 < log 2 := log_two_gt_d9
  have h3 : log 3 < 1.1 := by
    rw [log_lt_iff_lt_exp (by norm_num)]
    have he : 2.7182818283 < exp 1 := exp_one_gt_d9
    have hq : 1 + 0.1 + (0.1 : ℝ) ^ 2 / 2 ≤ exp 0.1 := quadratic_le_exp_of_nonneg (by norm_num)
    have : exp 1.1 = exp 1 * exp 0.1 := by rw [← exp_add]; norm_num
    rw [this]; nlinarith [exp_pos 0.1]
  push_cast; linarith

/-- Two weighted doubling steps from the entry threshold land below the original acceptance level. -/
theorem YM_TONN_two_steps : (75 : ℝ) * (75 * (1 / 160) ^ 2) ^ 2 < log (450 / 449) := by
  have := one_sub_inv_le_log_of_pos (show (0 : ℝ) < 450 / 449 by norm_num)
  have h : (75 : ℝ) * (75 * (1 / 160) ^ 2) ^ 2 < 1 - (450 / 449 : ℝ)⁻¹ := by norm_num
  linarith

end YM001.YM_TONN_ResidualCert

#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_cs_dominance
#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_q_le_max
#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_zexc_le_cert
#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_sandwich_tsum
#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_q_le_max_tsum
#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_eps_sup
#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_rho_half
#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_cert_small
#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_multiplicities
#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_gap_from_cert
#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_gap_value
#print axioms YM001.YM_TONN_ResidualCert.YM_TONN_two_steps
