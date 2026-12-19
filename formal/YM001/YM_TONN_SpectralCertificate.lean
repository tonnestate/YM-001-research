/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.SpectralCertificate).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# Final consolidation (2026-12-12): elementary spectral-certificate layer

Finite / scalar cores of §1–§5 and §7 of `theory/YM-FINAL-CONSOLIDATION-2026-12-12.md`.

* `YM_TONN_spec_point_iff`        : for λ ≥ 0, m > 0:  (λ = 0 ∨ m ≤ λ) ↔ 0 ≤ λ² − mλ   (§2, spectral calculus core)
* `YM_TONN_diag_form_iff`         : diagonal model: Σ c_i²(λ_i² − mλ_i) ≥ 0 ∀c  ↔  every λ_i ∈ {0} ∪ [m,∞)   (§2)
* `YM_TONN_diag_gap_form`         : diagonal model with λ₀ = 0 the only zero: Σ c_i² λ_i ≥ m Σ_{i≠0} c_i²   (§2)
* `YM_TONN_purity_le_max`         : Σ p_i² ≤ max p for a probability vector   (§3)
* `YM_TONN_gap_of_purity`         : P ≤ p₀, p₁ ≤ 1 − P, p₁ = p₀ e^{−βΔ}, P > ½ ⇒ βΔ ≥ log(P/(1−P))   (§3)
* `YM_TONN_purity_certificate`    : A ≤ Z₂, 0 < Z₁ ≤ B ⇒ A/B² ≤ Z₂/Z₁²   (§3)
* `YM_TONN_log_odds_mono`         : P ↦ log(P/(1−P)) is monotone on (0,1)   (§3)
* `YM_TONN_product_purity_to_zero`: ((1+x²)/(1+x)²)^N → 0 for 0 < x   (§3, extensive-volume obstruction)
* `YM_TONN_sq_sum_le`             : Σx² ≤ (Σx)² for x ≥ 0   (§4, Z(2n) ≤ Z(n)²)
* `YM_TONN_moment_square_ineq`    : 2(s₂² − s₄) ≤ (s₁² − s₂)² for x ≥ 0   (§4, second transfer-moment inequality = squaring lemma)
* `YM_TONN_squaring_iterate`      : u_{j+1} ≤ K u_j², K u₀ ≤ ½ ⇒ K u_j ≤ (½)^(2^j)   (§5, common form of T200 and the bootstrap)
* `YM_TONN_gap_along_doubling`    : u ≤ (½)^(2^j)/2, β_j = 2^j β₀ ⇒ log((1−u)/u)/β_j ≥ log 2/β₀   (§4/§5 mass YM_TONN_readout)
* `YM_TONN_hankel_necessity`      : discrete ρ supported in [m,∞) ⇒ Σ_{ij} c_i c_j (s_{i+j+1} − m s_{i+j}) ≥ 0   (§7)
* `YM_TONN_variance_nonneg`       : (Σw)(Σw E²) ≥ (Σw E)², the content of m_eff' = −Var ≤ 0   (§1)
* `YM_TONN_d66_perturbation`      : adding ε e^{−ηt} changes C on t ≥ 0 by at most ε, for every η ≥ 0   (§1, D66)
-/

namespace YM001.YM_TONN_SpectralCertificate

open Real Finset

/-! ## §2 positive operator certificate, scalar and diagonal cores -/

theorem YM_TONN_spec_point_iff {lam m : ℝ} (hl : 0 ≤ lam) (hm : 0 < m) :
    (lam = 0 ∨ m ≤ lam) ↔ 0 ≤ lam ^ 2 - m * lam := by
  constructor
  · rintro (h | h)
    · subst h; simp
    · nlinarith
  · intro h
    by_cases h0 : lam = 0
    · exact Or.inl h0
    · right
      have hp : 0 < lam := lt_of_le_of_ne hl (Ne.symm h0)
      have : 0 ≤ lam * (lam - m) := by nlinarith
      by_contra hc
      push Not at hc
      nlinarith

theorem YM_TONN_diag_form_iff {n : ℕ} (lam : Fin n → ℝ) (hl : ∀ i, 0 ≤ lam i) {m : ℝ} (hm : 0 < m) :
    (∀ c : Fin n → ℝ, 0 ≤ ∑ i, c i ^ 2 * (lam i ^ 2 - m * lam i)) ↔
      ∀ i, lam i = 0 ∨ m ≤ lam i := by
  constructor
  · intro h i
    have := h (fun j => if j = i then 1 else 0)
    simp [Finset.sum_ite_eq'] at this
    exact (YM_TONN_spec_point_iff (hl i) hm).2 (by linarith)
  · intro h c
    apply Finset.sum_nonneg
    intro i _
    exact mul_nonneg (sq_nonneg _) ((YM_TONN_spec_point_iff (hl i) hm).1 (h i))

/-- With a unique zero eigenvalue at index `0` and all others ≥ m: H ≥ m(1 − P_Ω) in the
  diagonal model. -/
theorem YM_TONN_diag_gap_form {n : ℕ} (lam : Fin (n + 1) → ℝ) {m : ℝ}
    (h0 : lam 0 = 0) (hrest : ∀ i, i ≠ 0 → m ≤ lam i) (c : Fin (n + 1) → ℝ) :
    m * ∑ i ∈ univ.erase 0, c i ^ 2 ≤ ∑ i, c i ^ 2 * lam i := by
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (0 : Fin (n + 1))), h0, mul_zero, zero_add,
    Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  have := hrest i (Finset.ne_of_mem_erase hi)
  nlinarith [sq_nonneg (c i)]

/-! ## §3 thermal purity -/

theorem YM_TONN_purity_le_max {n : ℕ} (p : Fin n → ℝ) (hp : ∀ i, 0 ≤ p i) (hs : ∑ i, p i = 1)
    {M : ℝ} (hM : ∀ i, p i ≤ M) : ∑ i, p i ^ 2 ≤ M := by
  calc ∑ i, p i ^ 2 ≤ ∑ i, M * p i :=
        Finset.sum_le_sum (fun i _ => by nlinarith [hp i, hM i])
    _ = M := by rw [← Finset.mul_sum, hs, mul_one]

theorem YM_TONN_gap_of_purity {P p0 p1 β Δ : ℝ} (hβ : 0 < β) (hP : 1 / 2 < P) (hP1 : P < 1)
    (hp0 : P ≤ p0) (hp1 : p1 ≤ 1 - P) (hrel : p1 = p0 * exp (-(β * Δ))) :
    log (P / (1 - P)) ≤ β * Δ := by
  have hp0pos : 0 < p0 := by linarith
  have h1P : 0 < 1 - P := by linarith
  have hexp : exp (-(β * Δ)) ≤ (1 - P) / P := by
    have : p0 * exp (-(β * Δ)) ≤ 1 - P := hrel ▸ hp1
    rw [le_div_iff₀ (by linarith)]
    nlinarith [exp_pos (-(β * Δ))]
  have hpos : 0 < (1 - P) / P := div_pos h1P (by linarith)
  have := (Real.le_log_iff_exp_le hpos).2 hexp
  have hinv : log ((1 - P) / P) = - log (P / (1 - P)) := by
    rw [← Real.log_inv, inv_div]
  linarith

theorem YM_TONN_purity_certificate {A B Z1 Z2 : ℝ} (hA : 0 ≤ A) (hZ1 : 0 < Z1) (hAZ : A ≤ Z2)
    (hZB : Z1 ≤ B) : A / B ^ 2 ≤ Z2 / Z1 ^ 2 := by
  have hB : 0 < B := lt_of_lt_of_le hZ1 hZB
  have h1 : A / B ^ 2 ≤ A / Z1 ^ 2 :=
    div_le_div_of_nonneg_left hA (by positivity) (pow_le_pow_left₀ hZ1.le hZB 2)
  exact h1.trans (div_le_div_of_nonneg_right hAZ (by positivity))

theorem YM_TONN_log_odds_mono {P Q : ℝ} (hP : 0 < P) (hPQ : P ≤ Q) (hQ : Q < 1) :
    log (P / (1 - P)) ≤ log (Q / (1 - Q)) := by
  apply Real.log_le_log (div_pos hP (by linarith))
  rw [div_le_div_iff₀ (by linarith) (by linarith)]
  nlinarith

theorem YM_TONN_product_purity_to_zero {x : ℝ} (hx : 0 < x) :
    Filter.Tendsto (fun N : ℕ => ((1 + x ^ 2) / (1 + x) ^ 2) ^ N) Filter.atTop (nhds 0) := by
  apply tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity)
  rw [div_lt_one (by positivity)]
  nlinarith

/-! ## §4 transfer-moment inequalities (x_a = λ_a^n ≥ 0) -/

theorem YM_TONN_sq_sum_le {ι : Type*} (s : Finset ι) (x : ι → ℝ) (hx : ∀ i, 0 ≤ x i) :
    ∑ i ∈ s, x i ^ 2 ≤ (∑ i ∈ s, x i) ^ 2 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha]
    have : 0 ≤ ∑ i ∈ s, x i := Finset.sum_nonneg (fun i _ => hx i)
    nlinarith [hx a]

theorem YM_TONN_moment_square_ineq {ι : Type*} (s : Finset ι) (x : ι → ℝ) (hx : ∀ i, 0 ≤ x i) :
    2 * ((∑ i ∈ s, x i ^ 2) ^ 2 - ∑ i ∈ s, x i ^ 4) ≤
      ((∑ i ∈ s, x i) ^ 2 - ∑ i ∈ s, x i ^ 2) ^ 2 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    simp only [Finset.sum_insert ha]
    have h1 : 0 ≤ ∑ i ∈ s, x i := Finset.sum_nonneg (fun i _ => hx i)
    have h2 : ∑ i ∈ s, x i ^ 2 ≤ (∑ i ∈ s, x i) ^ 2 := YM_TONN_sq_sum_le s x hx
    have h3 : 0 ≤ (∑ i ∈ s, x i) * ((∑ i ∈ s, x i) ^ 2 - ∑ i ∈ s, x i ^ 2) :=
      mul_nonneg h1 (by linarith)
    nlinarith [hx a, mul_nonneg (hx a) h3, mul_nonneg (sq_nonneg (x a)) (sub_nonneg.2 h2)]

/-! ## §5 common squaring YM_TONN_recursion (T200: K = 256; bootstrap: K = a²) -/

theorem YM_TONN_squaring_iterate (u : ℕ → ℝ) {K : ℝ} (hK : 0 < K) (hn : ∀ j, 0 ≤ u j)
    (h0 : K * u 0 ≤ 1 / 2) (hr : ∀ j, u (j + 1) ≤ K * u j ^ 2) :
    ∀ j, K * u j ≤ (1 / 2 : ℝ) ^ (2 ^ j) := by
  intro j
  induction j with
  | zero => simpa using h0
  | succ j ih =>
    have h0' : 0 ≤ K * u j := mul_nonneg hK.le (hn j)
    have hsq : (K * u j) ^ 2 ≤ ((1 / 2 : ℝ) ^ (2 ^ j)) ^ 2 := pow_le_pow_left₀ h0' ih 2
    have heq : ((1 / 2 : ℝ) ^ (2 ^ j)) ^ 2 = (1 / 2 : ℝ) ^ (2 ^ (j + 1)) := by
      rw [← pow_mul, pow_succ]
    calc K * u (j + 1) ≤ K * (K * u j ^ 2) := mul_le_mul_of_nonneg_left (hr j) hK.le
      _ = (K * u j) ^ 2 := by ring
      _ ≤ _ := hsq.trans heq.le

theorem YM_TONN_gap_along_doubling {u β0 : ℝ} (j : ℕ) (hβ : 0 < β0) (hu : 0 < u)
    (hub : u ≤ (1 / 2 : ℝ) ^ (2 ^ j) / 2) :
    log 2 / β0 ≤ log ((1 - u) / u) / (2 ^ j * β0) := by
  have hq : 0 < (1 / 2 : ℝ) ^ (2 ^ j) := by positivity
  have hq1 : (1 / 2 : ℝ) ^ (2 ^ j) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hpow : (2 : ℝ) ^ (2 ^ j) * (1 / 2 : ℝ) ^ (2 ^ j) = 1 := by
    rw [← mul_pow]; norm_num
  have hkey : (2 : ℝ) ^ (2 ^ j) ≤ (1 - u) / u := by
    rw [le_div_iff₀ hu]
    have h2 : 0 < (2 : ℝ) ^ (2 ^ j) := by positivity
    nlinarith
  have hlog : (2 ^ j : ℝ) * log 2 ≤ log ((1 - u) / u) := by
    have := Real.log_le_log (by positivity) hkey
    rwa [Real.log_pow, Nat.cast_pow, Nat.cast_ofNat] at this
  rw [div_le_div_iff₀ hβ (by positivity)]
  nlinarith [Real.log_pos (by norm_num : (1 : ℝ) < 2)]

/-! ## §7 Hankel (Stieltjes) necessity for a discrete spectral measure -/

theorem YM_TONN_hankel_necessity {ι : Type*} (S : Finset ι) (w E : ι → ℝ) (hw : ∀ a, 0 ≤ w a)
    {m : ℝ} (hE : ∀ a, m ≤ E a) {n : ℕ} (c : Fin n → ℝ) :
    0 ≤ ∑ i, ∑ j, c i * c j *
      ((∑ a ∈ S, w a * E a ^ (i.1 + j.1 + 1)) - m * ∑ a ∈ S, w a * E a ^ (i.1 + j.1)) := by
  have key : ∑ i, ∑ j, c i * c j *
      ((∑ a ∈ S, w a * E a ^ (i.1 + j.1 + 1)) - m * ∑ a ∈ S, w a * E a ^ (i.1 + j.1)) =
      ∑ a ∈ S, w a * (E a - m) * (∑ i, c i * E a ^ i.1) ^ 2 := by
    have rhs : ∀ a, w a * (E a - m) * (∑ i, c i * E a ^ i.1) ^ 2 =
        ∑ i, ∑ j, w a * (E a - m) * ((c i * E a ^ i.1) * (c j * E a ^ j.1)) := by
      intro a
      rw [sq, Finset.sum_mul_sum, Finset.mul_sum]
      apply Finset.sum_congr rfl; intro i _
      rw [Finset.mul_sum]
    simp_rw [rhs]
    symm
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro i _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro j _
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib, Finset.mul_sum]
    apply Finset.sum_congr rfl; intro a _
    ring
  rw [key]
  exact Finset.sum_nonneg (fun a _ =>
    mul_nonneg (mul_nonneg (hw a) (by linarith [hE a])) (sq_nonneg _))

/-! ## §1 effective mass and D66 -/

theorem YM_TONN_variance_nonneg {ι : Type*} (S : Finset ι) (w E : ι → ℝ) (hw : ∀ a, 0 ≤ w a) :
    (∑ a ∈ S, w a * E a) ^ 2 ≤ (∑ a ∈ S, w a) * ∑ a ∈ S, w a * E a ^ 2 := by
  have := Finset.sum_mul_sq_le_sq_mul_sq S (fun a => √(w a)) (fun a => √(w a) * E a)
  have hl : ∀ a, √(w a) * (√(w a) * E a) = w a * E a := fun a => by
    rw [← mul_assoc, Real.mul_self_sqrt (hw a)]
  have hs1 : ∀ a, √(w a) ^ 2 = w a := fun a => Real.sq_sqrt (hw a)
  have hs2 : ∀ a, (√(w a) * E a) ^ 2 = w a * E a ^ 2 := fun a => by
    rw [mul_pow, Real.sq_sqrt (hw a)]
  simpa only [hl, hs1, hs2] using this

theorem YM_TONN_d66_perturbation {ε η t : ℝ} (hε : 0 ≤ ε) (hη : 0 ≤ η) (ht : 0 ≤ t) :
    ε * exp (-(η * t)) ≤ ε := by
  have : exp (-(η * t)) ≤ 1 := Real.exp_le_one_iff.2 (by nlinarith)
  nlinarith [exp_pos (-(η * t))]

end YM001.YM_TONN_SpectralCertificate

#print axioms YM001.YM_TONN_SpectralCertificate.YM_TONN_diag_form_iff
#print axioms YM001.YM_TONN_SpectralCertificate.YM_TONN_diag_gap_form
#print axioms YM001.YM_TONN_SpectralCertificate.YM_TONN_gap_of_purity
#print axioms YM001.YM_TONN_SpectralCertificate.YM_TONN_purity_certificate
#print axioms YM001.YM_TONN_SpectralCertificate.YM_TONN_product_purity_to_zero
#print axioms YM001.YM_TONN_SpectralCertificate.YM_TONN_moment_square_ineq
#print axioms YM001.YM_TONN_SpectralCertificate.YM_TONN_squaring_iterate
#print axioms YM001.YM_TONN_SpectralCertificate.YM_TONN_gap_along_doubling
#print axioms YM001.YM_TONN_SpectralCertificate.YM_TONN_hankel_necessity
#print axioms YM001.YM_TONN_SpectralCertificate.YM_TONN_variance_nonneg
