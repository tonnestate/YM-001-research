/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.FinalChain).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib
/-! YM-FINAL YM_TONN_chain: Lean certificates for the elementary PROVED links of manuscript/YM-FINAL-PROOF.md (2026-12-10).
  Thm 3.1 (YM_TONN_two_scale_T046), §7 bound (YM_TONN_bound_simplify), Lemma 5.3(a,b,d) finite-spectrum forms,
  Thm 4.1 scalar core (YM_TONN_one_sub_pow_le), Correction (a) repair (YM_TONN_cover_pigeonhole),
  Thm 4.3 numerics (YM_TONN_dispersion_076, YM_TONN_kappa_0476, YM_TONN_kappa_route). Analytic inputs (spectral theorem,
  Gebelein, Witsenhausen, conditional variance, OS reconstruction) are NOT formalised here. -/
open Real Finset

namespace YM001.YM_TONN_Final

/-- Theorem 3.1 (T046 two-scale), abstract form. `T` plays D^{1/2}, `P` plays Q, `E` = ⟨ψ,Hψ⟩. -/
theorem YM_TONN_two_scale_T046 {V W : Type*} [NormedAddCommGroup V] [NormedAddCommGroup W]
    (T : V →+ W) (P : V → V) (ψ : V) (E K ℓ δ : ℝ)
    (hE : 0 ≤ E) (hK : 0 ≤ K) (hℓ : 0 ≤ ℓ) (hδ : 0 < δ)
    (pyth : ‖ψ‖ ^ 2 = ‖P ψ‖ ^ 2 + ‖ψ - P ψ‖ ^ 2)
    (hT1 : ∀ x, ‖T x‖ ≤ ‖x‖) (hT2 : ‖T ψ‖ ^ 2 ≤ ℓ * E)
    (UV : ‖ψ - P ψ‖ ^ 2 ≤ K * E) (IR : δ * ‖P ψ‖ ^ 2 ≤ ‖T (P ψ)‖ ^ 2) :
    δ * ‖ψ‖ ^ 2 ≤ (δ * K + (√ℓ + √K) ^ 2) * E := by
  have h1 : ‖T ψ‖ ≤ √(ℓ * E) := Real.le_sqrt_of_sq_le hT2
  have h2 : ‖ψ - P ψ‖ ≤ √(K * E) := Real.le_sqrt_of_sq_le UV
  have h3 : ‖T (P ψ)‖ ≤ √(ℓ * E) + √(K * E) := by
    have : T (P ψ) = T ψ - T (ψ - P ψ) := by simp [map_sub]
    rw [this]
    calc ‖T ψ - T (ψ - P ψ)‖ ≤ ‖T ψ‖ + ‖T (ψ - P ψ)‖ := norm_sub_le _ _
      _ ≤ _ := add_le_add h1 ((hT1 _).trans h2)
  have hs : √(ℓ * E) + √(K * E) = (√ℓ + √K) * √E := by
    rw [Real.sqrt_mul hℓ, Real.sqrt_mul hK]; ring
  have h4 : δ * ‖P ψ‖ ^ 2 ≤ (√ℓ + √K) ^ 2 * E := by
    have hn : 0 ≤ ‖T (P ψ)‖ := norm_nonneg _
    calc δ * ‖P ψ‖ ^ 2 ≤ ‖T (P ψ)‖ ^ 2 := IR
      _ ≤ ((√ℓ + √K) * √E) ^ 2 := by rw [← hs]; exact pow_le_pow_left₀ hn h3 2
      _ = (√ℓ + √K) ^ 2 * E := by rw [mul_pow, Real.sq_sqrt hE]
  rw [pyth]; nlinarith [mul_le_mul_of_nonneg_left UV hδ.le]

/-- Corrected explicit bound: δ/(δK+(√ℓ+√K)²) ≥ δ/((2+δ)K+2ℓ). -/
theorem YM_TONN_bound_simplify (δ K ℓ : ℝ) (hδ : 0 < δ) (hK : 0 ≤ K) (hℓ : 0 ≤ ℓ)
    (hpos : 0 < δ * K + (√ℓ + √K) ^ 2) :
    δ / ((2 + δ) * K + 2 * ℓ) ≤ δ / (δ * K + (√ℓ + √K) ^ 2) := by
  apply div_le_div_of_nonneg_left hδ.le hpos
  have := Real.sq_sqrt hK; have := Real.sq_sqrt hℓ
  nlinarith [sq_nonneg (√ℓ - √K)]

/-- Lemma 5.3(a), spectral Cauchy–Schwarz on a finite excited spectrum. -/
theorem YM_TONN_lemma53a {ι : Type*} (S : Finset ι) (En a b : ι → ℝ) (L t ε : ℝ)
    (hab : ∀ n ∈ S, a n ^ 2 ≤ b n) :
    (∑ n ∈ S, exp (-(L - t - ε) * En n) * a n) ^ 2
      ≤ (∑ n ∈ S, exp (-L * En n)) * ∑ n ∈ S, exp (-(L - 2 * t - 2 * ε) * En n) * b n := by
  apply sum_sq_le_sum_mul_sum_of_sq_le_mul S (fun n _ => (exp_pos _).le)
    (fun n hn => mul_nonneg (exp_pos _).le ((sq_nonneg _).trans (hab n hn)))
  intro n hn
  have hw : exp (-(L - t - ε) * En n) ^ 2 = exp (-L * En n) * exp (-(L - 2 * t - 2 * ε) * En n) := by
    rw [← Real.exp_add, sq, ← Real.exp_add]; ring_nf
  rw [mul_pow, hw, mul_assoc]
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (hab n hn) (exp_pos _).le) (exp_pos _).le

/-- Lemma 5.3(b): from Z·C = V + R, Z = 1+z, C ≥ 0, R² ≤ z Z M. -/
theorem YM_TONN_lemma53b (C V R z Z M : ℝ) (hZ : Z = 1 + z) (hdec : Z * C = V + R)
    (hR : R ^ 2 ≤ z * Z * M) (hzZM : 0 ≤ z * Z * M) (hz : 0 ≤ z) (hC : 0 ≤ C) :
    |C - V| ≤ z * C + √(z * Z * M) := by
  have hRle : |R| ≤ √(z * Z * M) := Real.abs_le_sqrt hR
  have : C - V = R - z * C := by subst hZ; linarith
  rw [this]
  calc |R - z * C| ≤ |R| + |z * C| := abs_sub _ _
    _ = |R| + z * C := by rw [abs_of_nonneg (mul_nonneg hz hC)]
    _ ≤ _ := by linarith

/-- Lemma 5.3(d), finite spectral form: spectrum of the connected part ⊆ [m,∞). -/
theorem YM_TONN_lemma53d {ι : Type*} (S : Finset ι) (En c : ι → ℝ) (m t t₀ : ℝ)
    (hc : ∀ n ∈ S, 0 ≤ c n) (hE : ∀ n ∈ S, m ≤ En n) (ht : t₀ ≤ t) :
    ∑ n ∈ S, c n * exp (-t * En n) ≤ exp (-m * (t - t₀)) * ∑ n ∈ S, c n * exp (-t₀ * En n) := by
  rw [mul_sum]; apply sum_le_sum; intro n hn
  rw [mul_left_comm, ← Real.exp_add]
  apply mul_le_mul_of_nonneg_left _ (hc n hn)
  apply Real.exp_le_exp.mpr; nlinarith [hE n hn]

/-- Scalar core of Theorem 4.1: 1 − xⁿ ≤ n(1 − x) on [0,1]. -/
theorem YM_TONN_one_sub_pow_le (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1) (n : ℕ) :
    1 - x ^ n ≤ n * (1 - x) := by
  induction n with
  | zero => simp
  | succ k ih =>
    push_cast
    have : x ^ k ≤ 1 := pow_le_one₀ h0 h1
    rw [pow_succ]
    nlinarith [mul_le_mul_of_nonneg_right this (sub_nonneg.mpr h1)]

/-- Correction (a) repair: d coordinates, each excluding ≤ 1 of d+1 shifts ⇒ some shift is good. -/
theorem YM_TONN_cover_pigeonhole (d : ℕ) (bad : Fin d → Fin (d + 1)) :
    ∃ s : Fin (d + 1), ∀ i, bad i ≠ s := by
  by_contra h; push Not at h
  have hs : Function.Surjective bad := fun s => (h s)
  have := Fintype.card_le_of_surjective bad hs
  simp at this

end YM001.YM_TONN_Final

open Real
namespace YM001.YM_TONN_Final

theorem YM_TONN_sinh_convex : ConvexOn ℝ (Set.Ici 0) sinh := by
  apply MonotoneOn.convexOn_of_deriv (convex_Ici 0) continuous_sinh.continuousOn
    differentiable_sinh.differentiableOn
  rw [Real.deriv_sinh, interior_Ici]
  intro x hx y hy hxy
  exact Real.cosh_le_cosh.mpr (by rw [abs_of_nonneg (le_of_lt hx), abs_of_nonneg (le_of_lt hy)]; exact hxy)

/-- Chord bound: sinh u ≤ (u/U)·sinh U on [0,U]. -/
theorem YM_TONN_sinh_chord (u U : ℝ) (hu : 0 ≤ u) (huU : u ≤ U) (hU : 0 < U) :
    sinh u ≤ u / U * sinh U := by
  have ha : (0:ℝ) ≤ 1 - u / U := by rw [sub_nonneg, div_le_one hU]; exact huU
  have h := YM_TONN_sinh_convex.2 (Set.mem_Ici.mpr (le_refl (0:ℝ))) (Set.mem_Ici.mpr hU.le)
    ha (div_nonneg hu hU.le) (by ring)
  simp only [smul_eq_mul, mul_zero, zero_add, sinh_zero] at h
  have : u / U * U = u := by field_simp
  rwa [this] at h

theorem YM_TONN_exp_frac_upper : exp (0.31636 : ℝ) ≤ 1.37214 := by
  have h := Real.exp_bound (x := (0.31636:ℝ)) (by norm_num [abs_of_pos]) (n := 6) (by norm_num)
  simp [Finset.sum_range_succ, Nat.factorial] at h
  have := (abs_le.mp h).2
  norm_num [abs_of_pos] at this ⊢
  linarith

theorem YM_TONN_exp_U_upper : exp (1.31636 : ℝ) ≤ 3.7300 := by
  have : (1.31636:ℝ) = 1 + 0.31636 := by norm_num
  rw [this, Real.exp_add]
  have h1 := Real.exp_one_lt_d9
  have h2 := YM_TONN_exp_frac_upper
  have := mul_le_mul h1.le h2 (Real.exp_pos _).le (by norm_num)
  linarith

theorem YM_TONN_sqrt3_bounds : (1.7320508 : ℝ) ≤ √3 ∧ √3 ≤ 1.7320509 := by
  constructor
  · rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  · rw [Real.sqrt_le_left (by norm_num)]; norm_num

/-- Lattice dispersion YM_TONN_factor: 0.76·y ≤ arsinh y on [0,√3] (3D Brillouin zone, aω/2 ≤ √3). -/
theorem YM_TONN_dispersion_076 (y : ℝ) (hy0 : 0 ≤ y) (hy : y ≤ √3) : 0.76 * y ≤ arsinh y := by
  obtain ⟨s1, s2⟩ := YM_TONN_sqrt3_bounds
  rw [← Real.sinh_le_sinh, Real.sinh_arsinh]
  set U := 0.76 * √3 with hUdef
  have hU : 0 < U := by positivity
  have hch := YM_TONN_sinh_chord (0.76 * y) U (by positivity) (by rw [hUdef]; nlinarith) hU
  have hUle : U ≤ 1.31636 := by rw [hUdef]; nlinarith
  have hsU : sinh U ≤ √3 := by
    have he : exp U ≤ 3.7300 := (Real.exp_le_exp.mpr hUle).trans YM_TONN_exp_U_upper
    have hge : 1 ≤ exp U := Real.one_le_exp hU.le
    rw [Real.sinh_eq, Real.exp_neg]
    have hinv : (exp U)⁻¹ ≥ 1 / 3.7300 := by
      rw [ge_iff_le, one_div]; exact inv_anti₀ (Real.exp_pos U) he
    have : exp U - (exp U)⁻¹ ≤ 3.7300 - 1/3.7300 := by linarith
    linarith [show (3.7300:ℝ) - 1/3.7300 ≤ 2 * 1.7320508 by norm_num]
  calc sinh (0.76 * y) ≤ 0.76 * y / U * sinh U := hch
    _ ≤ 0.76 * y / U * √3 := mul_le_mul_of_nonneg_left hsU (by positivity)
    _ = y := by rw [hUdef]; field_simp

/-- κ numerics of Theorem 4.3: exponent ≥ 3.04 ⇒ (1 − e^{−x})/2 ≥ 0.476. -/
theorem YM_TONN_kappa_0476 (x : ℝ) (hx : 3.04 ≤ x) : 0.476 ≤ (1 - exp (-x)) / 2 := by
  have h1 := Real.exp_one_gt_d9
  have h3 : exp 3.04 ≥ exp 1 ^ 3 * (1 + 0.04) := by
    have : (3.04:ℝ) = 1 + 1 + 1 + 0.04 := by norm_num
    rw [this, Real.exp_add, Real.exp_add, Real.exp_add]
    have := Real.add_one_le_exp (0.04:ℝ)
    have hp := Real.exp_pos 1
    nlinarith [mul_pos (mul_pos hp hp) hp]
  have hc : exp 1 ^ 3 ≥ (2.7182818283:ℝ) ^ 3 := pow_le_pow_left₀ (by norm_num) h1.le 3
  have h4 : exp 3.04 ≥ 20.84 := by nlinarith
  have h5 : exp (-x) ≤ exp (-3.04) := Real.exp_le_exp.mpr (by linarith)
  have h6 : exp (-3.04) ≤ 1 / 20.84 := by
    rw [Real.exp_neg, one_div]; exact inv_anti₀ (by norm_num) h4
  linarith [show (1:ℝ)/20.84 ≤ 0.048 by norm_num]

/-- Composition: τ = ℓ, d ≥ 2/ℓ, dispersion ≥ 0.76 ⇒ exponent 2τ·(0.76 d) ≥ 3.04 ⇒ κ ≥ 0.476. -/
theorem YM_TONN_kappa_route (ℓ d r : ℝ) (hℓ : 0 < ℓ) (hd : 2 / ℓ ≤ d) (hr : 0.76 ≤ r) :
    0.476 ≤ (1 - exp (-(2 * ℓ * (r * d)))) / 2 := by
  apply YM_TONN_kappa_0476
  have hd' : 2 ≤ ℓ * d := by rwa [div_le_iff₀ hℓ, mul_comm] at hd
  nlinarith

end YM001.YM_TONN_Final


namespace YM001.YM_TONN_Final
open Finset

/-- Diagonal Cauchy–Schwarz for a real symmetric matrix: A_nn² ≤ (A²)_nn. -/
theorem YM_TONN_diag_sq_le {N : ℕ} (A : Matrix (Fin N) (Fin N) ℝ) (hA : A.IsSymm) (n : Fin N) :
    A n n ^ 2 ≤ (A * A) n n := by
  rw [Matrix.mul_apply]
  have hsym : ∀ k, A k n = A n k := fun k => by
    simpa [Matrix.transpose_apply] using congrFun (congrFun hA n) k
  simp_rw [hsym, ← sq]
  exact Finset.single_le_sum (f := fun k => A n k ^ 2) (fun k _ => sq_nonneg _) (Finset.mem_univ n)

/-- Lemma 5.3(a) in matrix form, eigenbasis of H (energies En), excited set S, A real symmetric. -/
theorem YM_TONN_lemma53a_matrix {N : ℕ} (S : Finset (Fin N)) (En : Fin N → ℝ)
    (A : Matrix (Fin N) (Fin N) ℝ) (hA : A.IsSymm) (L t ε : ℝ) :
    (∑ n ∈ S, Real.exp (-(L - t - ε) * En n) * A n n) ^ 2
      ≤ (∑ n ∈ S, Real.exp (-L * En n)) *
        ∑ n ∈ S, Real.exp (-(L - 2 * t - 2 * ε) * En n) * (A * A) n n :=
  YM_TONN_lemma53a S En (fun n => A n n) (fun n => (A * A) n n) L t ε (fun n _ => YM_TONN_diag_sq_le A hA n)

end YM001.YM_TONN_Final

open Real

namespace YM001.YM_TONN_Final

/-- Scalar core of the TV–tanh lemma: with x = e^{c/2} ≥ 1, p ∈ [0,1]:
  p x²/(p x² + 1 − p) − p ≤ (x − 1)/(x + 1)  (= tanh(c/4)). -/
theorem YM_TONN_tv_tanh_core (p x : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hx : 1 ≤ x) :
    p * x ^ 2 / (p * x ^ 2 + 1 - p) - p ≤ (x - 1) / (x + 1) := by
  have hx2 : 1 ≤ x ^ 2 := by nlinarith
  have hden : 0 < p * x ^ 2 + 1 - p := by nlinarith [mul_le_mul_of_nonneg_left hx2 hp0]
  rw [div_sub' (ne_of_gt hden), div_le_div_iff₀ hden (by linarith)]
  nlinarith [sq_nonneg (p * x - (1 - p)), mul_nonneg hp0 (sub_nonneg.mpr hp1),
    mul_nonneg (mul_nonneg hp0 (sub_nonneg.mpr hp1)) (sub_nonneg.mpr hx)]

/-- tanh(c/4) = (e^{c/2} − 1)/(e^{c/2} + 1). -/
theorem YM_TONN_tanh_quarter (c : ℝ) : tanh (c / 4) = (exp (c / 2) - 1) / (exp (c / 2) + 1) := by
  rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_eq, Real.cosh_eq]
  have h : exp (c / 2) = exp (c / 4) ^ 2 := by rw [← Real.exp_nat_mul]; ring_nf
  rw [h, Real.exp_neg]
  have := Real.exp_pos (c / 4)
  field_simp

/-- Strong-coupling Dobrushin threshold: 18·tanh β < 1 for 0 ≤ β ≤ 0.0555. -/
theorem YM_TONN_dobrushin_threshold (β : ℝ) (h0 : 0 ≤ β) (h1 : β ≤ 0.0555) : 18 * tanh β < 1 := by
  have ht : tanh β ≤ β := by
    rw [Real.tanh_eq_sinh_div_cosh]
    have hc : 1 ≤ cosh β := Real.one_le_cosh β
    rw [div_le_iff₀ (by linarith)]
    -- sinh β ≤ β cosh β  for β ≥ 0
    have : sinh β ≤ β * cosh β := by
      have hm : MonotoneOn (fun y => y * cosh y - sinh y) (Set.Ici 0) := by
        apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
        · fun_prop
        · fun_prop
        · intro y hy; rw [interior_Ici] at hy
          have : deriv (fun y => y * cosh y - sinh y) y = y * sinh y := by
            have h1 : HasDerivAt (fun y => y * cosh y - sinh y) (1 * cosh y + y * sinh y - cosh y) y :=
              ((hasDerivAt_id y).mul (Real.hasDerivAt_cosh y)).sub (Real.hasDerivAt_sinh y)
            rw [h1.deriv]; ring
          rw [this]; exact mul_nonneg (le_of_lt hy) (Real.sinh_nonneg_iff.mpr (le_of_lt hy))
      have := hm (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr h0) h0
      simpa using this
    linarith
  linarith

end YM001.YM_TONN_Final

open Real Finset

namespace YM001.YM_TONN_Final

/-- Transfer-trace concentration (O(3) preprint Lemma, transferred verbatim to any positive
  transfer matrix, e.g. Wilson T̂ = e^{-aH}): with x_i = λ_iⁿ ≥ 0, x₀ = max > 0,
  Z₁ = Σ x_i, Z₂ = Σ x_i² (= Tr T̂^{2n}), the excited ratio s = Σ_{i≠0} x_i/x₀ satisfies
  1 + s ≤ Z₁²/Z₂ = e^{p}, p = 2 log Z₁ − log Z₂. -/
theorem YM_TONN_trace_concentration {N : ℕ} (x : Fin (N + 1) → ℝ) (hx : ∀ i, 0 ≤ x i)
    (hmax : ∀ i, x i ≤ x 0) (h0 : 0 < x 0) :
    (∑ i, x i) / x 0 ≤ (∑ i, x i) ^ 2 / ∑ i, x i ^ 2 := by
  have hZ2pos : 0 < ∑ i, x i ^ 2 :=
    lt_of_lt_of_le (by positivity) (Finset.single_le_sum (f := fun i => x i ^ 2)
      (fun i _ => sq_nonneg _) (Finset.mem_univ 0))
  have hZ2 : ∑ i, x i ^ 2 ≤ x 0 * ∑ i, x i := by
    rw [Finset.mul_sum]; apply Finset.sum_le_sum; intro i _
    rw [sq]; exact mul_le_mul_of_nonneg_right (hmax i) (hx i)
  rw [div_le_div_iff₀ h0 hZ2pos]
  have hZ1 : 0 ≤ ∑ i, x i := Finset.sum_nonneg fun i _ => hx i
  nlinarith [mul_le_mul_of_nonneg_left hZ2 hZ1]

/-- Gap YM_TONN_readout: if 1 + s ≤ e^p with p ≤ 1/4, then (λ₂/λ₁)ⁿ ≤ s ≤ e^p − 1 ≤ 2p. -/
theorem YM_TONN_exp_sub_one_le_two (p : ℝ) (h0 : 0 ≤ p) (h1 : p ≤ 1 / 4) : exp p - 1 ≤ 2 * p := by
  have := Real.exp_bound' (x := p) h0 (by linarith) (n := 2) (by norm_num)
  simp [Finset.sum_range_succ, Nat.factorial] at this
  nlinarith

end YM001.YM_TONN_Final

open Real
namespace YM001.YM_TONN_Final

/-- Owner counterexample to §12 volume uniformity, R1 step: two-level spectrum {0, m},
  y = e^{-nm} ∈ [0,1]:  p = 2 log(1+y) − log(1+y²) ≤ 2y. -/
theorem YM_TONN_cex_R1 (y : ℝ) (h0 : 0 ≤ y) : 2 * log (1 + y) - log (1 + y ^ 2) ≤ 2 * y := by
  have h1 : log (1 + y) ≤ y := by
    have := Real.add_one_le_exp y
    rw [Real.log_le_iff_le_exp (by linarith)]; linarith
  have h2 : 0 ≤ log (1 + y ^ 2) := Real.log_nonneg (by nlinarith)
  linarith

/-- Owner counterexample, R2 step: n ≥ 2^{K/4}, w ≥ 2^K ⇒ n w³ 2^{-2K} ≥ 1. -/
theorem YM_TONN_cex_R2 (K n w : ℝ) (hn : (2:ℝ) ^ (K / 4) ≤ n) (hw : (2:ℝ) ^ K ≤ w) (hK : 0 ≤ K) :
    1 ≤ n * w ^ 3 * (2:ℝ) ^ (-2 * K) := by
  have a := Real.rpow_pos_of_pos (by norm_num : (0:ℝ) < 2) (K / 4)
  have b := Real.rpow_pos_of_pos (by norm_num : (0:ℝ) < 2) K
  have hw3 : ((2:ℝ) ^ K) ^ 3 ≤ w ^ 3 := pow_le_pow_left₀ b.le hw 3
  have e : (2:ℝ) ^ (K / 4) * ((2:ℝ) ^ K) ^ 3 * (2:ℝ) ^ (-2 * K) = (2:ℝ) ^ (5 * K / 4) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), ← Real.rpow_add (by norm_num),
      ← Real.rpow_add (by norm_num)]; congr 1; push_cast; ring
  have one : (1:ℝ) ≤ (2:ℝ) ^ (5 * K / 4) := Real.one_le_rpow (by norm_num) (by positivity)
  have c := Real.rpow_pos_of_pos (by norm_num : (0:ℝ) < 2) (-2 * K)
  calc (1:ℝ) ≤ (2:ℝ) ^ (K / 4) * ((2:ℝ) ^ K) ^ 3 * (2:ℝ) ^ (-2 * K) := by rw [e]; exact one
    _ ≤ n * w ^ 3 * (2:ℝ) ^ (-2 * K) := by
        apply mul_le_mul_of_nonneg_right _ c.le
        exact mul_le_mul hn hw3 (by positivity) (by linarith)

end YM001.YM_TONN_Final

namespace YM001.YM_TONN_Final

/-- T198 Satz 215 (closure of the RP-doubling scale transfer): from
  s_{k+1} ≤ exp(8 s_k² + v_k) − 1, s_0 ≤ e^{−μ n0}/32, v_k ≤ e^{−2μ n_k}/128 (n_k = 2^k n0)
  follows s_k ≤ e^{−μ n_k}/32 for all k. -/
theorem YM_TONN_scale_transfer_closure (s v : ℕ → ℝ) (μ n0 : ℝ) (hμ : 0 ≤ μ) (hn : 0 ≤ n0)
    (hs : ∀ k, 0 ≤ s k) (hv : ∀ k, 0 ≤ v k)
    (hrec : ∀ k, s (k + 1) ≤ exp (8 * s k ^ 2 + v k) - 1)
    (h0 : s 0 ≤ exp (-(μ * n0)) / 32)
    (hV : ∀ k, v k ≤ exp (-(2 * (μ * ((2:ℝ) ^ k * n0)))) / 128) :
    ∀ k, s k ≤ exp (-(μ * ((2:ℝ) ^ k * n0))) / 32 := by
  intro k
  induction k with
  | zero => simpa using h0
  | succ k ih =>
    set E := exp (-(μ * ((2:ℝ) ^ k * n0))) with hE
    have hE0 : 0 < E := exp_pos _
    have hE1 : E ≤ 1 := by
      rw [hE]; apply exp_le_one_iff.mpr
      have : 0 ≤ μ * ((2:ℝ) ^ k * n0) := by positivity
      linarith
    have hE2 : exp (-(2 * (μ * ((2:ℝ) ^ k * n0)))) = E ^ 2 := by
      rw [hE, ← Real.exp_nat_mul]; congr 1; push_cast; ring
    have hnext : exp (-(μ * ((2:ℝ) ^ (k + 1) * n0))) = E ^ 2 := by
      rw [← hE2]; congr 1; rw [pow_succ]; ring
    rw [hnext]
    have hvk := hV k; rw [hE2] at hvk
    have hsk := hs k
    have hs2 : s k ^ 2 ≤ E ^ 2 / 1024 := by
      have : s k ^ 2 ≤ (E / 32) ^ 2 := pow_le_pow_left₀ hsk ih 2
      nlinarith
    have hx0 : 0 ≤ 8 * s k ^ 2 + v k := by have := hv k; positivity
    have hx1 : 8 * s k ^ 2 + v k ≤ 1 / 4 := by nlinarith [sq_nonneg E]
    have := YM_TONN_exp_sub_one_le_two _ hx0 hx1
    have := hrec k
    nlinarith

end YM001.YM_TONN_Final

namespace YM001.YM_TONN_Final

/-- Squaring constant: 2 e^{2x} ≤ 207/100 for 0 ≤ x ≤ 1/60. -/
theorem YM_TONN_sq_const (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 1/60) : 2 * exp (2 * x) ≤ 207/100 := by
  have := Real.exp_bound' (x := 2*x) (by linarith) (by linarith) (n := 3) (by norm_num)
  simp [Finset.sum_range_succ, Nat.factorial] at this
  nlinarith

/-- T200: 4D rectangular doubling, abstract arithmetic. D = Δ(b); a_k the four terms of Δ(2b);
  x_k the pre-squaring defects bounded through the exchange identities; c = 207/100 squaring constant. -/
theorem YM_TONN_rect_doubling_4d (D a1 a2 a3 a4 x2 x3 x4 : ℝ)
    (hD0 : 0 ≤ D) (hD : D ≤ 1/512)
    (h1 : 0 ≤ a1) (h2 : 0 ≤ a2) (h3 : 0 ≤ a3) (h4 : 0 ≤ a4)
    (hx2n : 0 ≤ x2) (hx3n : 0 ≤ x3) (hx4n : 0 ≤ x4)
    (ha1 : a1 ≤ 207/100 * D ^ 2)
    (hx2 : x2 ≤ 2 * D + a1) (ha2 : a2 ≤ 207/100 * x2 ^ 2)
    (hx3 : x3 ≤ 4 * D + 2 * a1 + a2) (ha3 : a3 ≤ 207/100 * x3 ^ 2)
    (hx4 : x4 ≤ 8 * D + 4 * a1 + 2 * a2 + a3) (ha4 : a4 ≤ 207/100 * x4 ^ 2) :
    8 * a1 + 4 * a2 + 2 * a3 + a4 ≤ 256 * D ^ 2 ∧ x4 ≤ 1/60 := by
  have e1 : a1 ≤ 41/10000 * D := by nlinarith
  have e2 : x2 ≤ 20041/10000 * D := by linarith
  have e2' : x2 ^ 2 ≤ (20041/10000 * D) ^ 2 := pow_le_pow_left₀ hx2n e2 2
  have f2 : a2 ≤ 8315/1000 * D ^ 2 := by nlinarith
  have f2' : a2 ≤ 163/10000 * D := by nlinarith
  have e3 : x3 ≤ 40245/10000 * D := by linarith
  have e3' : x3 ^ 2 ≤ (40245/10000 * D) ^ 2 := pow_le_pow_left₀ hx3n e3 2
  have f3 : a3 ≤ 3353/100 * D ^ 2 := by nlinarith
  have f3' : a3 ≤ 655/10000 * D := by nlinarith
  have e4 : x4 ≤ 81143/10000 * D := by nlinarith
  have e4' : x4 ^ 2 ≤ (81143/10000 * D) ^ 2 := pow_le_pow_left₀ hx4n e4 2
  have f4 : a4 ≤ 13630/100 * D ^ 2 := by nlinarith
  constructor
  · nlinarith
  · nlinarith

/-- O3 squaring lemma, dimension-free form: p(2n) ≤ 2 p(n)² e^{2p(n)}. -/
theorem YM_TONN_defect_squaring (p s1 s2 s4 : ℝ) (hp : 0 ≤ p) (h1 : 0 ≤ s1) (h2 : 0 ≤ s2) (h4 : 0 ≤ s4)
    (hs2 : s2 ≤ s1 ^ 2) (hs1 : s1 ≤ exp p - 1) :
    2 * log (1 + s2) - log (1 + s4) ≤ 2 * p ^ 2 * exp (2 * p) := by
  have l1 : log (1 + s2) ≤ s2 := by
    have := Real.add_one_le_exp s2
    rw [Real.log_le_iff_le_exp (by linarith)]; linarith
  have l2 : 0 ≤ log (1 + s4) := Real.log_nonneg (by linarith)
  have l3 : exp p - 1 ≤ p * exp p := by
    have := Real.add_one_le_exp (-p)
    have hx : exp (-p) * exp p = 1 := by rw [← Real.exp_add]; simp
    nlinarith [exp_pos p]
  have l4 : s1 ^ 2 ≤ (p * exp p) ^ 2 := pow_le_pow_left₀ h1 (le_trans hs1 l3) 2
  have l5 : (p * exp p) ^ 2 = p ^ 2 * exp (2 * p) := by
    rw [mul_pow, ← Real.exp_nat_mul]; push_cast; ring_nf
  nlinarith

end YM001.YM_TONN_Final

namespace YM001.YM_TONN_Final

/-- T200: iteration of Δ_{k+1} ≤ 256 Δ_k² from Δ_0 ≤ 1/512 gives Δ_k ≤ (1/2)^(2^k)/256. -/
theorem YM_TONN_rect_iterate (Δ : ℕ → ℝ) (h0 : Δ 0 ≤ 1/512) (hn : ∀ k, 0 ≤ Δ k)
    (hr : ∀ k, Δ k ≤ 1/512 → Δ (k+1) ≤ 256 * Δ k ^ 2) :
    ∀ k, Δ k ≤ (1/2:ℝ) ^ (2 ^ k) / 256 := by
  intro k
  induction k with
  | zero => norm_num; linarith
  | succ k ih =>
    have hp : (1/2:ℝ) ^ (2 ^ k) ≤ 1/2 := by
      calc (1/2:ℝ) ^ (2 ^ k) ≤ (1/2:ℝ) ^ 1 :=
            pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.one_le_two_pow)
        _ = 1/2 := by norm_num
    have hk : Δ k ≤ 1/512 := by linarith
    have h2 : Δ k ^ 2 ≤ ((1/2:ℝ) ^ (2 ^ k) / 256) ^ 2 := pow_le_pow_left₀ (hn k) ih 2
    have : ((1/2:ℝ) ^ (2 ^ k) / 256) ^ 2 * 256 = (1/2:ℝ) ^ (2 ^ (k+1)) / 256 := by
      rw [show 2 ^ (k+1) = 2 ^ k * 2 by ring, pow_mul]; ring
    nlinarith [hr k hk]

/-- T200 V-bound: from the exact identity 2L·V ≤ Δ_k + (e^{p}-1), p ≤ Δ_{k+1}/8, and the iteration:
  2L·V(L_k) ≤ (1/2)^(2^k)/256 + (1/2)^(2^(k+1))/1024. -/
theorem YM_TONN_vacuum_defect_bound (twoLV Dk Dk1 p : ℝ) (k : ℕ)
    (hid : twoLV ≤ Dk + (exp p - 1)) (hp0 : 0 ≤ p) (hp : p ≤ Dk1 / 8)
    (hk : Dk ≤ (1/2:ℝ) ^ (2 ^ k) / 256) (hk1 : Dk1 ≤ (1/2:ℝ) ^ (2 ^ (k+1)) / 256) :
    twoLV ≤ (1/2:ℝ) ^ (2 ^ k) / 256 + (1/2:ℝ) ^ (2 ^ (k+1)) / 1024 := by
  have hq : (1/2:ℝ) ^ (2 ^ (k+1)) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have := YM_TONN_exp_sub_one_le_two p hp0 (by linarith)
  linarith

end YM001.YM_TONN_Final

#print axioms YM001.YM_TONN_Final.YM_TONN_two_scale_T046
#print axioms YM001.YM_TONN_Final.YM_TONN_bound_simplify
#print axioms YM001.YM_TONN_Final.YM_TONN_lemma53a
#print axioms YM001.YM_TONN_Final.YM_TONN_lemma53b
#print axioms YM001.YM_TONN_Final.YM_TONN_lemma53d
#print axioms YM001.YM_TONN_Final.YM_TONN_one_sub_pow_le
#print axioms YM001.YM_TONN_Final.YM_TONN_cover_pigeonhole
#print axioms YM001.YM_TONN_Final.YM_TONN_dispersion_076
#print axioms YM001.YM_TONN_Final.YM_TONN_kappa_0476
#print axioms YM001.YM_TONN_Final.YM_TONN_kappa_route
#print axioms YM001.YM_TONN_Final.YM_TONN_lemma53a_matrix
#print axioms YM001.YM_TONN_Final.YM_TONN_tv_tanh_core
#print axioms YM001.YM_TONN_Final.YM_TONN_tanh_quarter
#print axioms YM001.YM_TONN_Final.YM_TONN_dobrushin_threshold
#print axioms YM001.YM_TONN_Final.YM_TONN_trace_concentration
#print axioms YM001.YM_TONN_Final.YM_TONN_exp_sub_one_le_two
#print axioms YM001.YM_TONN_Final.YM_TONN_cex_R1
#print axioms YM001.YM_TONN_Final.YM_TONN_cex_R2
#print axioms YM001.YM_TONN_Final.YM_TONN_scale_transfer_closure
#print axioms YM001.YM_TONN_Final.YM_TONN_sq_const
#print axioms YM001.YM_TONN_Final.YM_TONN_rect_doubling_4d
#print axioms YM001.YM_TONN_Final.YM_TONN_defect_squaring
#print axioms YM001.YM_TONN_Final.YM_TONN_rect_iterate
#print axioms YM001.YM_TONN_Final.YM_TONN_vacuum_defect_bound
