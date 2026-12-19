/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.Continuum).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib
import YM001.YM_TONN_TransferGap

/-!
# YM-001 D286 — O-4: from the uniform transfer gap to the OS spectrum

The YM_TONN_chain D285 (`YM_TONN_TransferGap.YM_TONN_uniform_gap_spectral`) gives, on every periodic cube of side
`2^j L₀` at a fixed bare coupling, `(μₖ/μ₀)^{L₀} ≤ 15/32` for `k ≠ 0`, i.e. `μₖ ≤ μ₀ e^{-a m_*}`
with `m_* = log(32/15)/ℓ₀` when `a L₀ ≤ ℓ₀`. This file carries that bound through the actual
(iterated) continuum limit of RECON-001 D17 and into the Osterwalder–Schrader spectrum.

* Part A — lattice:
  `YM_TONN_vacuum_correlation_bound` (0 ≤ C(aτ) ≤ e^{-m aτ} C(0) from the spectral form),
  `YM_TONN_zperp_le` + `YM_TONN_thermal_suppression` (Z_⊥ ≤ e^{d}-1 ≤ (15/32)^{2^j}, uniformly in the cutoff),
  `YM_TONN_torus_vacuum_compat` (positive and bounded diagonal observables).
* Part B — limit: `YM_TONN_floor_mesh_tendsto`, `YM_TONN_iterated_limit_le`, `YM_TONN_iterated_limit_nonneg`,
  `YM_TONN_lemma53_error_vanishes`, `YM_TONN_thermal_vanishes`.
* Part C — OS side: `YM_TONN_laplace_gap` (Laplace bound for all t ⇒ no spectral mass below m),
  `YM_TONN_proj_zero_of_dense_span` (a projection vanishing on a total set is zero).

What is NOT formalised (enters only through hypotheses of `YM_TONN_TheoremAChain.YM_TONN_theoremA_concrete`):
the spectral form of the lattice vacuum correlation (RECON D20, proved by hand), Lemma 5.3(b,c)
of the manuscript (torus vs vacuum, proved by hand, RECON D17), the iterated convergence
`Converges` of the OpenAI construction (EXTERN, 3456e5e), and OS reconstruction with the spectral
theorem for the limit Hamiltonian (EXTERN; T130/T188).
-/

open Real Filter Topology MeasureTheory Set

namespace YM001.YM_TONN_Continuum

/-! ## Part A — lattice statements -/

/-- **Connected vacuum correlation bound.** If the connected vacuum correlation has the spectral
form `C(τ) = Σ_{k≥1} c_k (μ_k/μ₀)^τ` with `c_k ≥ 0` (OS positivity: `c_k = |⟨k|ψ_F⟩|²`) and every
excited eigenvalue satisfies `μ_k ≤ μ₀ e^{-a m}`, then `0 ≤ C(aτ) ≤ e^{-m aτ} C(0)`. -/
theorem YM_TONN_vacuum_correlation_bound (μ c : ℕ → ℝ) (a m : ℝ) (ha : 0 ≤ a) (hm : 0 ≤ m)
    (hc : ∀ n, 0 ≤ c n) (hnn : ∀ n, 0 ≤ μ n) (h0 : 0 < μ 0)
    (hgap : ∀ k, k ≠ 0 → μ k ≤ μ 0 * exp (-(a * m)))
    (hsum : Summable (fun n => c (n + 1))) (τ : ℕ) :
    0 ≤ ∑' n, c (n + 1) * (μ (n + 1) / μ 0) ^ τ ∧
    ∑' n, c (n + 1) * (μ (n + 1) / μ 0) ^ τ ≤ exp (-(m * (a * τ))) * ∑' n, c (n + 1) := by
  have hr0 : ∀ n, 0 ≤ μ (n + 1) / μ 0 := fun n => div_nonneg (hnn _) h0.le
  have hr : ∀ n, μ (n + 1) / μ 0 ≤ exp (-(a * m)) := fun n => by
    rw [div_le_iff₀ h0]; linarith [hgap (n + 1) (Nat.succ_ne_zero n)]
  have he1 : exp (-(a * m)) ≤ 1 := exp_le_one_iff.mpr (by nlinarith)
  have hterm : ∀ n, c (n + 1) * (μ (n + 1) / μ 0) ^ τ ≤ exp (-(m * (a * τ))) * c (n + 1) := by
    intro n
    have hp : (μ (n + 1) / μ 0) ^ τ ≤ exp (-(a * m)) ^ τ := pow_le_pow_left₀ (hr0 n) (hr n) τ
    rw [← exp_nat_mul] at hp
    have : (τ : ℝ) * -(a * m) = -(m * (a * τ)) := by ring
    rw [this] at hp
    nlinarith [hc (n + 1)]
  have hnn' : ∀ n, 0 ≤ c (n + 1) * (μ (n + 1) / μ 0) ^ τ :=
    fun n => mul_nonneg (hc _) (pow_nonneg (hr0 n) τ)
  have hs' : Summable (fun n => c (n + 1) * (μ (n + 1) / μ 0) ^ τ) :=
    Summable.of_nonneg_of_le hnn' hterm (hsum.mul_left _)
  refine ⟨tsum_nonneg hnn', ?_⟩
  rw [← tsum_mul_left]
  exact hs'.tsum_le_tsum hterm (hsum.mul_left _)

/-- **Thermal weight, summed.** `Z_⊥ = Σ_{k≥1} (μ_k/μ₀)^ℓ ≤ e^{d} - 1` with
`d = 2 log Σμ^ℓ - log Σμ^{2ℓ}` (sum version of `YM_TONN_TransferGap.YM_TONN_purity_readout`). -/
theorem YM_TONN_zperp_le (lam : ℕ → ℝ) (ℓ : ℕ)
    (hnn : ∀ n, 0 ≤ lam n) (hmax : ∀ n, lam n ≤ lam 0) (h0 : 0 < lam 0)
    (hs1 : Summable (fun n => lam n ^ ℓ)) (hs2 : Summable (fun n => lam n ^ (2 * ℓ))) :
    ∑' n, (lam (n + 1) / lam 0) ^ ℓ ≤
      exp (2 * log (∑' n, lam n ^ ℓ) - log (∑' n, lam n ^ (2 * ℓ))) - 1 := by
  set S1 := ∑' n, lam n ^ ℓ with hS1
  set S2 := ∑' n, lam n ^ (2 * ℓ) with hS2
  have hl0 : 0 < lam 0 ^ ℓ := pow_pos h0 ℓ
  have hsplit : S1 = lam 0 ^ ℓ + ∑' n, lam (n + 1) ^ ℓ := hs1.tsum_eq_zero_add
  have hz : ∑' n, (lam (n + 1) / lam 0) ^ ℓ = (∑' n, lam (n + 1) ^ ℓ) / lam 0 ^ ℓ := by
    simp_rw [div_pow]; exact tsum_div_const
  have hS2le : S2 ≤ lam 0 ^ ℓ * S1 := by
    rw [hS1, ← tsum_mul_left]
    refine hs2.tsum_le_tsum (fun n => ?_) (hs1.mul_left _)
    rw [pow_mul']
    have a := pow_le_pow_left₀ (hnn n) (hmax n) ℓ
    have b := pow_nonneg (hnn n) ℓ
    nlinarith
  have hS2pos : 0 < S2 :=
    lt_of_lt_of_le (pow_pos h0 _) (hs2.le_tsum 0 (fun j _ => pow_nonneg (hnn j) _))
  have hrest : 0 ≤ ∑' n, lam (n + 1) ^ ℓ := tsum_nonneg (fun n => pow_nonneg (hnn _) ℓ)
  have hS1pos : 0 < S1 := by linarith
  have hexp : exp (2 * log S1 - log S2) = S1 ^ 2 / S2 := by
    rw [exp_sub, show 2 * log S1 = log S1 + log S1 by ring, exp_add, exp_log hS1pos,
      exp_log hS2pos]
    ring
  rw [hexp, hz]
  have hq : S1 / lam 0 ^ ℓ ≤ S1 ^ 2 / S2 := by
    rw [div_le_div_iff₀ hl0 hS2pos]; nlinarith
  have : (∑' n, lam (n + 1) ^ ℓ) / lam 0 ^ ℓ = S1 / lam 0 ^ ℓ - 1 := by
    rw [hsplit]; field_simp; ring
  rw [this]; linarith

open YM_TONN_WeightedGrover YM_TONN_TransferGap in
/-- **Thermal suppression, uniform in the cutoff.** Under the D285 hypotheses, on the periodic
cube of side `2^j L₀` the excited thermal weight in temporal extent `ℓ = 2^j L₀` is at most
`(15/32)^{2^j}`: this is the density-of-states half of T188 (O1a) and excludes the Prop 165
counterexample (gap without control of `Z_⊥`). -/
theorem YM_TONN_thermal_suppression (Z : Rect → ℝ) (L0 : ℕ) (hL0 : 0 < L0)
    (hTR : ∀ i R, PosNatRect R → TransferRep Z i R)
    (h0 : rectDefect Z (A1 (L0 : ℝ)) ≤ 1 / 160)
    (j : ℕ) (μ : ℕ → ℝ) (ℓ : ℕ) (c : ℝ)
    (hspec : IsTransferSpectrum Z 0 (A1 ((2 ^ j * L0 : ℕ) : ℝ)) μ ℓ c) :
    ∑' n, (μ (n + 1) / μ 0) ^ ℓ ≤ (15 / 32 : ℝ) ^ (2 ^ j) := by
  have hmj : 0 < 2 ^ j * L0 := by positivity
  obtain ⟨-, hdom, hit⟩ := YM_TONN_chain_seq Z L0 hL0 hTR h0 j
  obtain ⟨hℓ, hnn, hmax, h0μ, hs1, hs2, -, hZ1, hZ2, -⟩ := hspec
  have hℓ' : ℓ = 2 ^ j * L0 := by
    have : (ℓ : ℝ) = ((2 ^ j * L0 : ℕ) : ℝ) := by simpa [side, A1] using hℓ
    exact_mod_cast this
  subst hℓ'
  set n : ℝ := ((2 ^ j * L0 : ℕ) : ℝ)
  have hd : dirDefect Z 0 (A1 n) =
      2 * log (∑' i, μ i ^ (2 ^ j * L0)) - log (∑' i, μ i ^ (2 * (2 ^ j * L0))) := by
    rw [YM_TONN_dirDefect_eq, hZ1, hZ2]; ring
  have d0 := (YM_TONN_spectral_defect Z 0 _ (hTR 0 _ (YM_TONN_pnr_A1 _ hmj))).1
  have x2 := (YM_TONN_spectral_defect Z 1 _ (hTR 1 _ (YM_TONN_pnr_A2 _ hmj))).1
  have x3 := (YM_TONN_spectral_defect Z 2 _ (hTR 2 _ (YM_TONN_pnr_A3 _ hmj))).1
  have x4 := (YM_TONN_spectral_defect Z 3 _ (hTR 3 _ (YM_TONN_pnr_A4 _ hmj))).1
  have hs := (YM_TONN_s_geometry Z n).1
  have hdD : dirDefect Z 0 (A1 n) ≤ rectDefect Z (A1 n) := by
    rw [hs]
    change dirDefect Z 0 (A1 n) ≤ 8 * dirDefect Z 0 (A1 n) + 4 * dirDefect Z 1 (A2 n)
      + 2 * dirDefect Z 2 (A3 n) + dirDefect Z 3 (A4 n)
    linarith
  have hd1 : dirDefect Z 0 (A1 n) < 1 := by linarith
  have he := YM_TONN_WeightedGrover.YM_TONN_exp_sub_one_le _ d0 hd1
  have h75 : dirDefect Z 0 (A1 n) / (1 - dirDefect Z 0 (A1 n)) ≤ 75 * dirDefect Z 0 (A1 n) := by
    rw [div_le_iff₀ (by linarith)]; nlinarith
  have hE0 : 0 ≤ 75 * rectDefect Z (A1 (L0 : ℝ)) := by
    have := (YM_TONN_chain_seq Z L0 hL0 hTR h0 0).1; simp at this; linarith
  have hq : (75 * rectDefect Z (A1 (L0 : ℝ))) ^ (2 ^ j) ≤ (15 / 32 : ℝ) ^ (2 ^ j) :=
    pow_le_pow_left₀ hE0 (by linarith) _
  have hz := YM_TONN_zperp_le μ (2 ^ j * L0) hnn hmax h0μ hs1 hs2
  rw [← hd] at hz
  linarith

/-- **Torus ↔ vacuum for diagonal observables.** Thermal weights `w₀ = 1`, `w_{n+1} ≥ 0`,
`z = Σ_{n} w_{n+1}`. (i) For `A ≥ 0` on the diagonal: `A₀ ≤ Σ wₙ Aₙ = (1+z)·⟨A⟩_torus`.
(ii) For `|Aₙ| ≤ M`: `|⟨A⟩_torus − A₀| ≤ 2 M z`. A multiplicative renormalisation `Z_O` scales
both sides; an additive one shifts `⟨A⟩_torus` and `A₀` equally. -/
theorem YM_TONN_torus_vacuum_compat (w A : ℕ → ℝ) (M : ℝ) (hw0 : w 0 = 1) (hw : ∀ n, 0 ≤ w n)
    (hs : Summable w) (hM : ∀ n, |A n| ≤ M) :
    (∀ n, 0 ≤ A n) → A 0 ≤ ∑' n, w n * A n := by
  intro hA
  have hsA : Summable (fun n => w n * A n) :=
    Summable.of_norm_bounded (g := fun n => M * w n) (hs.mul_left M) (fun n => by
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw n)]; nlinarith [hM n, hw n, abs_nonneg (A n)])
  have := hsA.le_tsum 0 (fun j _ => mul_nonneg (hw j) (hA j))
  simpa [hw0] using this

theorem YM_TONN_torus_vacuum_close (w A : ℕ → ℝ) (M : ℝ) (hw0 : w 0 = 1) (hw : ∀ n, 0 ≤ w n)
    (hs : Summable w) (hM : ∀ n, |A n| ≤ M) :
    |(∑' n, w n * A n) / (∑' n, w n) - A 0| ≤ 2 * M * ∑' n, w (n + 1) := by
  have hsA : Summable (fun n => w n * A n) :=
    Summable.of_norm_bounded (g := fun n => M * w n) (hs.mul_left M) (fun n => by
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw n)]; nlinarith [hM n, hw n, abs_nonneg (A n)])
  set z := ∑' n, w (n + 1)
  have hz0 : 0 ≤ z := tsum_nonneg (fun n => hw _)
  have hsplit : ∑' n, w n = 1 + z := by rw [hs.tsum_eq_zero_add, hw0]
  have hsplitA : ∑' n, w n * A n = A 0 + ∑' n, w (n + 1) * A (n + 1) := by
    rw [hsA.tsum_eq_zero_add, hw0, one_mul]
  have hs1 : Summable (fun n => w (n + 1)) := (summable_nat_add_iff 1).mpr hs
  have hrest : |∑' n, w (n + 1) * A (n + 1)| ≤ M * z := by
    have hsa : Summable (fun n => w (n + 1) * A (n + 1)) := (summable_nat_add_iff 1).mpr hsA
    calc |∑' n, w (n + 1) * A (n + 1)| = ‖∑' n, w (n + 1) * A (n + 1)‖ := rfl
      _ ≤ ∑' n, ‖w (n + 1) * A (n + 1)‖ := norm_tsum_le_tsum_norm hsa.norm
      _ ≤ ∑' n, M * w (n + 1) := by
          refine hsa.norm.tsum_le_tsum (fun n => ?_) (hs1.mul_left M)
          rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw _)]
          nlinarith [hM (n + 1), hw (n + 1), abs_nonneg (A (n + 1))]
      _ = M * z := tsum_mul_left
  have hA0 : |A 0| ≤ M := hM 0
  have hpos : 0 < 1 + z := by linarith
  rw [hsplit, hsplitA]
  have : (A 0 + ∑' n, w (n + 1) * A (n + 1)) / (1 + z) - A 0 =
      (∑' n, w (n + 1) * A (n + 1) - A 0 * z) / (1 + z) := by field_simp; ring
  rw [this, abs_div, abs_of_pos hpos, div_le_iff₀ hpos]
  have h1 : |∑' n, w (n + 1) * A (n + 1) - A 0 * z| ≤ M * z + M * z := by
    calc _ ≤ |∑' n, w (n + 1) * A (n + 1)| + |A 0 * z| := abs_sub _ _
      _ ≤ M * z + M * z := by
          rw [abs_mul, abs_of_nonneg hz0]; nlinarith
  have hM0 : 0 ≤ M := le_trans (abs_nonneg _) hA0
  have hmz : 0 ≤ M * z * z := mul_nonneg (mul_nonneg hM0 hz0) hz0
  nlinarith

/-! ## Part B — the limit -/

/-- Lattice time `a⌊t/a⌋` approximates continuum time: `a⌊t/a⌋ → t` as `a → 0⁺`. -/
theorem YM_TONN_floor_mesh_tendsto (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (t : ℝ) (ht : 0 ≤ t) :
    Tendsto (fun N => a N * (⌊t / a N⌋₊ : ℝ)) atTop (𝓝 t) := by
  have hup : ∀ N, a N * (⌊t / a N⌋₊ : ℝ) ≤ t := fun N => by
    have := Nat.floor_le (div_nonneg ht (ha N).le)
    calc a N * (⌊t / a N⌋₊ : ℝ) ≤ a N * (t / a N) := mul_le_mul_of_nonneg_left this (ha N).le
      _ = t := by rw [mul_comm]; exact div_mul_cancel₀ t (ha N).ne'
  have hlo : ∀ N, t - a N ≤ a N * (⌊t / a N⌋₊ : ℝ) := fun N => by
    have := Nat.lt_floor_add_one (t / a N)
    have h2 : t / a N - 1 ≤ (⌊t / a N⌋₊ : ℝ) := by linarith
    have h3 := mul_le_mul_of_nonneg_left h2 (ha N).le
    have : a N * (t / a N - 1) = t - a N := by
      rw [mul_sub, mul_comm (a N) (t / a N), div_mul_cancel₀ t (ha N).ne', mul_one]
    linarith
  have hl : Tendsto (fun N => t - a N) atTop (𝓝 t) := by
    simpa using (tendsto_const_nhds (x := t)).sub ha0
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le hl tendsto_const_nhds hlo hup

/-- **Closed inequalities pass through the iterated limit** (`lim_p lim_N`, the order of
`Converges` in the OpenAI construction, RECON D17). If eventually in `N`
`T_t(N,p) ≤ c(N,p)·T₀(N,p) + η(p)` with `c(·,p) → κ` and `η → 0`, then `S_t ≤ κ S₀`. -/
theorem YM_TONN_iterated_limit_le (T0 Tt c : ℕ → ℕ → ℝ) (row0 rowt η : ℕ → ℝ) (S0 St κ : ℝ)
    (h0 : ∀ p, Tendsto (fun N => T0 N p) atTop (𝓝 (row0 p)))
    (ht : ∀ p, Tendsto (fun N => Tt N p) atTop (𝓝 (rowt p)))
    (hr0 : Tendsto row0 atTop (𝓝 S0)) (hrt : Tendsto rowt atTop (𝓝 St))
    (hc : ∀ p, Tendsto (fun N => c N p) atTop (𝓝 κ))
    (hle : ∀ᶠ p in atTop, ∀ᶠ N in atTop, Tt N p ≤ c N p * T0 N p + η p)
    (hη : Tendsto η atTop (𝓝 0)) : St ≤ κ * S0 := by
  have hrow : ∀ᶠ p in atTop, rowt p ≤ κ * row0 p + η p := hle.mono fun p hp =>
    le_of_tendsto_of_tendsto (ht p) (((hc p).mul (h0 p)).add_const (η p)) hp
  have hlim : Tendsto (fun p => κ * row0 p + η p) atTop (𝓝 (κ * S0 + 0)) :=
    (hr0.const_mul κ).add hη
  rw [add_zero] at hlim
  exact le_of_tendsto_of_tendsto hrt hlim hrow

/-- Lower bound through the iterated limit: `T_t(N,p) ≥ −η(p)` eventually, `η → 0` ⇒ `S_t ≥ 0`. -/
theorem YM_TONN_iterated_limit_nonneg (Tt : ℕ → ℕ → ℝ) (rowt η : ℕ → ℝ) (St : ℝ)
    (ht : ∀ p, Tendsto (fun N => Tt N p) atTop (𝓝 (rowt p)))
    (hrt : Tendsto rowt atTop (𝓝 St))
    (hge : ∀ᶠ p in atTop, ∀ᶠ N in atTop, -η p ≤ Tt N p) (hη : Tendsto η atTop (𝓝 0)) :
    0 ≤ St := by
  have hrow : ∀ᶠ p in atTop, -η p ≤ rowt p := hge.mono fun p hp => ge_of_tendsto (ht p) hp
  have hlim : Tendsto (fun p => -η p) atTop (𝓝 0) := by simpa using hη.neg
  exact le_of_tendsto_of_tendsto hlim hrt hrow

/-- **Lemma 5.3(b,c) errors vanish in the iterated limit** (RECON D17.2): if
`err ≤ z·B + √(z·B)` eventually in `N` with a moment bound `B` (finite iterated limsup of the
moments, which `Converges` gives; this is not the joint bound OBL-JOINT-O1) and `z(N,p) ≤ ζ(p) → 0`,
then `err ≤ η(p) := ζ(p)·B + √(ζ(p)·B) → 0`. -/
theorem YM_TONN_lemma53_error_vanishes (err z : ℕ → ℕ → ℝ) (ζ : ℕ → ℝ) (B : ℝ) (hB : 0 ≤ B)
    (hzζ : ∀ p, ∀ᶠ N in atTop, z N p ≤ ζ p)
    (herr : ∀ᶠ p in atTop, ∀ᶠ N in atTop, err N p ≤ z N p * B + √(z N p * B))
    (hζ : Tendsto ζ atTop (𝓝 0)) :
    (∀ᶠ p in atTop, ∀ᶠ N in atTop, err N p ≤ ζ p * B + √(ζ p * B)) ∧
    Tendsto (fun p => ζ p * B + √(ζ p * B)) atTop (𝓝 0) := by
  refine ⟨herr.mono fun p hp => ((hzζ p).and hp).mono fun N ⟨h1, h2⟩ => ?_, ?_⟩
  · have hm : z N p * B ≤ ζ p * B := mul_le_mul_of_nonneg_right h1 hB
    have hs : √(z N p * B) ≤ √(ζ p * B) := Real.sqrt_le_sqrt hm
    linarith
  · have h1 : Tendsto (fun p => ζ p * B) atTop (𝓝 0) := by simpa using hζ.mul_const B
    have h2 : Tendsto (fun p => √(ζ p * B)) atTop (𝓝 0) := by
      have := (Real.continuous_sqrt.tendsto 0).comp h1
      rw [Real.sqrt_zero] at this; exact this
    simpa using h1.add h2

/-- **Thermal term vanishes along the volume order.** If `z(N,p) ≤ (15/32)^{2^{j(N,p)}}` and the
dyadic depth satisfies `Λ(p) ≤ 2^{j(N,p)}` with `Λ → ∞` (from `a·L₀ ≤ ℓ₀` and physical torus
length `L_p = 2^j a L₀ → ∞`: `Λ = L_p/ℓ₀`), then `z(N,p) ≤ ζ(p) := (15/32)^{Λ(p)} → 0`. -/
theorem YM_TONN_thermal_vanishes (z : ℕ → ℕ → ℝ) (j : ℕ → ℕ → ℕ) (Λ : ℕ → ℝ)
    (hz : ∀ p, ∀ᶠ N in atTop, z N p ≤ (15 / 32 : ℝ) ^ (2 ^ j N p))
    (hΛ : ∀ p, ∀ᶠ N in atTop, Λ p ≤ (2 : ℝ) ^ j N p)
    (hΛinf : Tendsto Λ atTop atTop) :
    (∀ p, ∀ᶠ N in atTop, z N p ≤ (15 / 32 : ℝ) ^ Λ p) ∧
    Tendsto (fun p => (15 / 32 : ℝ) ^ Λ p) atTop (𝓝 0) := by
  refine ⟨fun p => ((hΛ p).and (hz p)).mono fun N ⟨hN, hzN⟩ => ?_, ?_⟩
  · refine hzN.trans ?_
    rw [← Real.rpow_natCast]
    refine Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num) ?_
    exact_mod_cast hN
  · exact (tendsto_rpow_atTop_of_base_lt_one _ (by norm_num) (by norm_num)).comp hΛinf

/-! ## Part C — Osterwalder–Schrader side -/

/-- **Laplace bound ⇒ no spectral mass below `m`.** For a finite measure `ν` on `ℝ` (the spectral
measure of `H` in the state `P_⊥ψ_F`), if `∫ e^{-tλ} dν ≤ e^{-mt} ν(ℝ)` for every `t ≥ 0`, then
`ν((-∞, m)) = 0`. -/
theorem YM_TONN_laplace_gap (ν : Measure ℝ) [IsFiniteMeasure ν] (m : ℝ)
    (hint : ∀ t : ℝ, 0 ≤ t → Integrable (fun x => exp (-(t * x))) ν)
    (h : ∀ t : ℝ, 0 ≤ t → ∫ x, exp (-(t * x)) ∂ν ≤ exp (-(m * t)) * (ν univ).toReal) :
    ν (Iio m) = 0 := by
  have hsmall : ∀ ε : ℝ, 0 < ε → ν (Iic (m - ε)) = 0 := by
    intro ε hε
    have hb : ∀ n : ℕ, (ν (Iic (m - ε))).toReal ≤ exp (-(ε * n)) * (ν univ).toReal := by
      intro n
      have ht : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      have hlow : exp (-((n : ℝ) * (m - ε))) * (ν (Iic (m - ε))).toReal ≤
          ∫ x in Iic (m - ε), exp (-((n : ℝ) * x)) ∂ν := by
        rw [mul_comm]
        have := setIntegral_ge_of_const_le (μ := ν) measurableSet_Iic (measure_ne_top _ _)
          (c := exp (-((n : ℝ) * (m - ε)))) (f := fun x => exp (-((n : ℝ) * x)))
          (fun x hx => exp_le_exp.mpr (by
            have : x ≤ m - ε := hx
            nlinarith)) (hint n ht).integrableOn
        rw [smul_eq_mul, measureReal_def] at this
        linarith
      have hsub : ∫ x in Iic (m - ε), exp (-((n : ℝ) * x)) ∂ν ≤ ∫ x, exp (-((n : ℝ) * x)) ∂ν :=
        setIntegral_le_integral (hint n ht) (Eventually.of_forall fun x => (exp_pos _).le)
      have hh := h n ht
      have hpos : 0 < exp (-((n : ℝ) * (m - ε))) := exp_pos _
      have key : (ν (Iic (m - ε))).toReal ≤
          exp (-(m * n)) * (ν univ).toReal / exp (-((n : ℝ) * (m - ε))) := by
        rw [le_div_iff₀ hpos]; linarith
      have : exp (-(m * n)) * (ν univ).toReal / exp (-((n : ℝ) * (m - ε))) =
          exp (-(ε * n)) * (ν univ).toReal := by
        rw [mul_div_right_comm, ← exp_sub]; congr 2; ring
      linarith
    have hlim : Tendsto (fun n : ℕ => exp (-(ε * n)) * (ν univ).toReal) atTop (𝓝 0) := by
      have : Tendsto (fun n : ℕ => exp (-(ε * n))) atTop (𝓝 0) := by
        refine Real.tendsto_exp_atBot.comp ?_
        exact tendsto_neg_atTop_atBot.comp
          (Tendsto.const_mul_atTop hε tendsto_natCast_atTop_atTop)
      simpa using this.mul_const _
    have h0 : (ν (Iic (m - ε))).toReal ≤ 0 := le_of_tendsto_of_tendsto' tendsto_const_nhds hlim hb
    have := ENNReal.toReal_eq_zero_iff _ |>.mp (le_antisymm h0 ENNReal.toReal_nonneg)
    exact this.resolve_right (measure_ne_top _ _)
  have hU : Iio m = ⋃ n : ℕ, Iic (m - 1 / ((n : ℝ) + 1)) := by
    ext x; simp only [mem_Iio, mem_iUnion, mem_Iic]
    constructor
    · intro hx
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr hx)
      exact ⟨n, by linarith⟩
    · rintro ⟨n, hn⟩
      have : 0 < 1 / ((n : ℝ) + 1) := by positivity
      linarith
  rw [hU]
  exact measure_iUnion_null fun n => hsmall _ (by positivity)

/-- **Density.** A continuous linear map that vanishes on a set with dense span is zero. Applied
to the spectral projection `E_H([0,m)) P_⊥`, with `D = {ψ_F}` the OS vectors of the token family
(total by OS reconstruction). -/
theorem YM_TONN_proj_zero_of_dense_span {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    (P : E →L[ℂ] E) (D : Set E) (hD : Dense (Submodule.span ℂ D : Set E))
    (h : ∀ ψ ∈ D, P ψ = 0) : P = 0 :=
  ContinuousLinearMap.ext_on hD (fun ψ hψ => by simpa using h ψ hψ)


/-! ## Part D — every period (D287): RECON D16 interpolation with the D285 YM_TONN_chain

`TransferFamily`: in each direction the transfer matrix depends only on the cross-section, so one
spectrum `(μ, c)` serves **every** length `ℓ` (T143 Satz 24 / RECON D20 in full; the three-length
`TransferRep` follows). Then the free-energy density `f = Z/vol` is nonincreasing in each side
(D16.1), and for `2^k L₀ ≤ n ≤ 2^{k+1} L₀` the direction-0 defect of the cube `n` is at most
`2 D_k + D_{k+1}/8`. With the D285 YM_TONN_chain this gives a gap `≥ log(32/15)/(2L₀)` and
`Z_⊥ ≤ (15/32)^{2^k}` on **every** integer cube `n ≥ L₀`: no dyadic site count is needed. -/

section AllPeriods
open YM_TONN_WeightedGrover YM_TONN_TransferGap

/-- Replace the side in direction `i` by `ℓ`. -/
def setSide (i : Fin 4) (R : Rect) (ℓ : ℝ) : Rect :=
  match i.val with
  | 0 => ⟨ℓ, R.b, R.c, R.d⟩ | 1 => ⟨R.a, ℓ, R.c, R.d⟩
  | 2 => ⟨R.a, R.b, ℓ, R.d⟩ | _ => ⟨R.a, R.b, R.c, ℓ⟩

/-- Volume of a box. -/
def vol (R : Rect) : ℝ := R.a * R.b * R.c * R.d

/-- Cross-section of `R` orthogonal to direction `i`. -/
def cross (i : Fin 4) (R : Rect) : ℝ :=
  match i.val with
  | 0 => R.b * R.c * R.d | 1 => R.a * R.c * R.d | 2 => R.a * R.b * R.d | _ => R.a * R.b * R.c

lemma YM_TONN_vol_setSide (i : Fin 4) (R : Rect) (ℓ : ℝ) : vol (setSide i R ℓ) = ℓ * cross i R := by
  fin_cases i <;> simp [vol, setSide, cross] <;> ring

/-- One direction, one cross-section, all lengths. -/
def IsTransferFamily (Z : Rect → ℝ) (i : Fin 4) (R : Rect) (μ : ℕ → ℝ) (c : ℝ) : Prop :=
  (∀ n, 0 ≤ μ n) ∧ (∀ n, μ n ≤ μ 0) ∧ 0 < μ 0 ∧
  ∀ ℓ : ℕ, 0 < ℓ → Summable (fun n => μ n ^ ℓ) ∧
    Z (setSide i R ℓ) = ℓ * c + log (∑' n, μ n ^ ℓ)

/-- **Assumed physical input, full form** (T143 Satz 24; RECON D20; EXTERN Lüscher, OS). -/
def TransferFamily (Z : Rect → ℝ) : Prop :=
  ∀ (i : Fin 4) (R : Rect), PosNatRect R → ∃ μ c, IsTransferFamily Z i R μ c

/-- `log Σ μ^ℓ / ℓ` is nonincreasing (the `ℓ^s` norm decreases in `s`): one step. -/
lemma YM_TONN_lognorm_step (μ : ℕ → ℝ) (hnn : ∀ n, 0 ≤ μ n) (h0 : 0 < μ 0) (ℓ : ℕ) (hℓ : 0 < ℓ)
    (hs : Summable (fun n => μ n ^ ℓ)) (hs' : Summable (fun n => μ n ^ (ℓ + 1))) :
    log (∑' n, μ n ^ (ℓ + 1)) / (ℓ + 1 : ℕ) ≤ log (∑' n, μ n ^ ℓ) / ℓ := by
  set S := ∑' n, μ n ^ ℓ
  have hS : 0 < S := lt_of_lt_of_le (pow_pos h0 ℓ) (hs.le_tsum 0 (fun j _ => pow_nonneg (hnn j) _))
  set s := log S / ℓ
  have hℓr : (0 : ℝ) < ℓ := by exact_mod_cast hℓ
  have hes : exp s ^ ℓ = S := by
    rw [← exp_nat_mul, show (ℓ : ℝ) * s = log S by simp only [s]; field_simp, exp_log hS]
  have hμ : ∀ n, μ n ≤ exp s := fun n => by
    have : μ n ^ ℓ ≤ exp s ^ ℓ := by rw [hes]; exact hs.le_tsum n (fun j _ => pow_nonneg (hnn j) _)
    exact (pow_le_pow_iff_left₀ (hnn n) (exp_pos s).le hℓ.ne').1 this
  have hsum : ∑' n, μ n ^ (ℓ + 1) ≤ exp s * S := by
    rw [← tsum_mul_left]
    refine hs'.tsum_le_tsum (fun n => ?_) (hs.mul_left _)
    rw [pow_succ, mul_comm]
    exact mul_le_mul_of_nonneg_right (hμ n) (pow_nonneg (hnn n) ℓ)
  have hpos : 0 < ∑' n, μ n ^ (ℓ + 1) :=
    lt_of_lt_of_le (pow_pos h0 _) (hs'.le_tsum 0 (fun j _ => pow_nonneg (hnn j) _))
  have hlog : log (∑' n, μ n ^ (ℓ + 1)) ≤ s + log S := by
    rw [← log_exp s, ← log_mul (exp_pos s).ne' hS.ne']
    exact log_le_log hpos hsum
  have hsS : s + log S = s * ((ℓ : ℝ) + 1) := by simp only [s]; field_simp; ring
  rw [div_le_iff₀ (by positivity), Nat.cast_succ]
  calc log (∑' n, μ n ^ (ℓ + 1)) ≤ s * ((ℓ : ℝ) + 1) := by linarith
    _ = log S / ℓ * ((ℓ : ℝ) + 1) := rfl

lemma YM_TONN_lognorm_mono (μ : ℕ → ℝ) (hnn : ∀ n, 0 ≤ μ n) (h0 : 0 < μ 0)
    (hs : ∀ ℓ : ℕ, 0 < ℓ → Summable (fun n => μ n ^ ℓ)) (ℓ : ℕ) (hℓ : 0 < ℓ) :
    ∀ d : ℕ, log (∑' n, μ n ^ (ℓ + d)) / (ℓ + d : ℕ) ≤ log (∑' n, μ n ^ ℓ) / ℓ := by
  intro d
  induction d with
  | zero => simp
  | succ d ih =>
    have := YM_TONN_lognorm_step μ hnn h0 (ℓ + d) (by omega) (hs _ (by omega)) (hs _ (by omega))
    rw [show ℓ + (d + 1) = ℓ + d + 1 by omega]
    exact this.trans ih

/-- **D16.1 in one direction.** `Z(setSide i R ℓ)/vol` is nonincreasing in `ℓ`. -/
lemma YM_TONN_density_mono_side (Z : Rect → ℝ) (i : Fin 4) (R : Rect) (μ : ℕ → ℝ) (c : ℝ)
    (hF : IsTransferFamily Z i R μ c) (hcr : 0 < cross i R) (ℓ ℓ' : ℕ) (hℓ : 0 < ℓ) (hle : ℓ ≤ ℓ') :
    Z (setSide i R ℓ') / vol (setSide i R ℓ') ≤ Z (setSide i R ℓ) / vol (setSide i R ℓ) := by
  obtain ⟨hnn, -, h0, hrep⟩ := hF
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hle
  have hm := YM_TONN_lognorm_mono μ hnn h0 (fun l hl => (hrep l hl).1) ℓ hℓ d
  rw [YM_TONN_vol_setSide, YM_TONN_vol_setSide, (hrep ℓ hℓ).2, (hrep (ℓ + d) (by omega)).2]
  have hℓr : (0 : ℝ) < ℓ := by exact_mod_cast hℓ
  have hℓd : (0 : ℝ) < ((ℓ + d : ℕ) : ℝ) := by exact_mod_cast (show 0 < ℓ + d by omega)
  rw [div_le_div_iff₀ (mul_pos hℓd hcr) (mul_pos hℓr hcr)]
  rw [div_le_div_iff₀ hℓd hℓr] at hm
  nlinarith

/-- Density of a box with natural sides. -/
noncomputable def dens (Z : Rect → ℝ) (a b c d : ℕ) : ℝ :=
  Z ⟨a, b, c, d⟩ / vol ⟨a, b, c, d⟩

/-- **D16.1, boxes.** Enlarging sides side by side does not increase the density. -/
lemma YM_TONN_box_mono (Z : Rect → ℝ) (hTF : TransferFamily Z) (a b c d a' b' c' d' : ℕ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (h1 : a ≤ a') (h2 : b ≤ b') (h3 : c ≤ c') (h4 : d ≤ d') :
    dens Z a' b' c' d' ≤ dens Z a b c d := by
  have step : ∀ (i : Fin 4) (R : Rect), PosNatRect R → 0 < cross i R → ∀ ℓ ℓ' : ℕ, 0 < ℓ →
      ℓ ≤ ℓ' → Z (setSide i R ℓ') / vol (setSide i R ℓ') ≤ Z (setSide i R ℓ) / vol (setSide i R ℓ) :=
    fun i R hR hcr ℓ ℓ' hℓ hle => by
      obtain ⟨μ, c0, hF⟩ := hTF i R hR
      exact YM_TONN_density_mono_side Z i R μ c0 hF hcr ℓ ℓ' hℓ hle
  have pnr : ∀ p q r s : ℕ, 0 < p → 0 < q → 0 < r → 0 < s →
      PosNatRect ⟨(p : ℝ), (q : ℝ), (r : ℝ), (s : ℝ)⟩ := fun p q r s hp hq hr hs =>
    ⟨p, q, r, s, hp, hq, hr, hs, rfl⟩
  have ca : (0 : ℝ) < a := by exact_mod_cast ha
  have cb : (0 : ℝ) < b := by exact_mod_cast hb
  have cc : (0 : ℝ) < c := by exact_mod_cast hc
  have cd : (0 : ℝ) < d := by exact_mod_cast hd
  have ca' : (0 : ℝ) < a' := by exact_mod_cast (show 0 < a' by omega)
  have cb' : (0 : ℝ) < b' := by exact_mod_cast (show 0 < b' by omega)
  have cc' : (0 : ℝ) < c' := by exact_mod_cast (show 0 < c' by omega)
  have e0 : Z ⟨(a' : ℝ), b, c, d⟩ / vol ⟨(a' : ℝ), b, c, d⟩ ≤
      Z ⟨(a : ℝ), b, c, d⟩ / vol ⟨(a : ℝ), b, c, d⟩ :=
    step 0 ⟨(a : ℝ), b, c, d⟩ (pnr a b c d ha hb hc hd)
      (show (0 : ℝ) < (b : ℝ) * c * d by positivity) a a' ha h1
  have e1 : Z ⟨(a' : ℝ), b', c, d⟩ / vol ⟨(a' : ℝ), b', c, d⟩ ≤
      Z ⟨(a' : ℝ), b, c, d⟩ / vol ⟨(a' : ℝ), b, c, d⟩ :=
    step 1 ⟨(a' : ℝ), b, c, d⟩ (pnr a' b c d (by omega) hb hc hd)
      (show (0 : ℝ) < (a' : ℝ) * c * d by positivity) b b' hb h2
  have e2 : Z ⟨(a' : ℝ), b', c', d⟩ / vol ⟨(a' : ℝ), b', c', d⟩ ≤
      Z ⟨(a' : ℝ), b', c, d⟩ / vol ⟨(a' : ℝ), b', c, d⟩ :=
    step 2 ⟨(a' : ℝ), b', c, d⟩ (pnr a' b' c d (by omega) (by omega) hc hd)
      (show (0 : ℝ) < (a' : ℝ) * b' * d by positivity) c c' hc h3
  have e3 : Z ⟨(a' : ℝ), b', c', d'⟩ / vol ⟨(a' : ℝ), b', c', d'⟩ ≤
      Z ⟨(a' : ℝ), b', c', d⟩ / vol ⟨(a' : ℝ), b', c', d⟩ :=
    step 3 ⟨(a' : ℝ), b', c', d⟩ (pnr a' b' c' d (by omega) (by omega) (by omega) hd)
      (show (0 : ℝ) < (a' : ℝ) * b' * c' by positivity) d d' hd h4
  unfold dens
  linarith

/-- `TransferFamily` implies the three-length `TransferRep` used by the D285 YM_TONN_chain. -/
lemma YM_TONN_transferRep_of_family (Z : Rect → ℝ) (hTF : TransferFamily Z) :
    ∀ i R, PosNatRect R → TransferRep Z i R := by
  intro i R hR
  obtain ⟨μ, c, hnn, hmax, h0, hrep⟩ := hTF i R hR
  obtain ⟨a, b, cc, d, ha, hb, hc, hd, rfl⟩ := hR
  have key : ∀ ℓ : ℕ, 0 < ℓ → (ℓ : ℝ) = side i ⟨a, b, cc, d⟩ →
      TransferRep Z i ⟨a, b, cc, d⟩ := by
    intro ℓ hℓ hs
    have r1 := hrep ℓ hℓ
    have r2 := hrep (2 * ℓ) (by omega)
    have r4 := hrep (4 * ℓ) (by omega)
    have q1 : setSide i ⟨a, b, cc, d⟩ ℓ = ⟨a, b, cc, d⟩ := by
      fin_cases i <;> simp_all [setSide, side]
    have q2 : setSide i ⟨a, b, cc, d⟩ ((2 * ℓ : ℕ) : ℝ) = dbl i ⟨a, b, cc, d⟩ := by
      fin_cases i <;> simp_all [setSide, side, dbl, doubleA, doubleB, doubleC, doubleD]
    have q4 : setSide i ⟨a, b, cc, d⟩ ((4 * ℓ : ℕ) : ℝ) = dbl i (dbl i ⟨a, b, cc, d⟩) := by
      fin_cases i <;> simp_all [setSide, side, dbl, doubleA, doubleB, doubleC, doubleD] <;> ring
    refine ⟨μ, ℓ, c, hs, hnn, hmax, h0, r1.1, r2.1, r4.1, ?_, ?_, ?_⟩
    · rw [← q1]; exact r1.2
    · rw [← q2, r2.2]; push_cast; ring
    · rw [← q4, r4.2]; push_cast; ring
  fin_cases i
  exacts [key a ha (by simp [side]), key b hb (by simp [side]), key cc hc (by simp [side]),
    key d hd (by simp [side])]

/-- `f(m) − f(2m) = D(m)/(16 m⁴)` for cubes. -/
lemma YM_TONN_dens_double (Z : Rect → ℝ) (m : ℕ) (hm : 0 < m) :
    dens Z m m m m - dens Z (2 * m) (2 * m) (2 * m) (2 * m) =
      rectDefect Z (A1 (m : ℝ)) / (16 * (m : ℝ) ^ 4) := by
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm
  have hA : doubleAll (A1 (m : ℝ)) = ⟨((2 * m : ℕ) : ℝ), ((2 * m : ℕ) : ℝ), ((2 * m : ℕ) : ℝ),
      ((2 * m : ℕ) : ℝ)⟩ := by simp [doubleAll, A1]
  unfold dens rectDefect vol
  rw [hA]
  simp only [A1]
  push_cast
  field_simp
  ring

/-- **Every period (D287).** Under `TransferFamily` and the entry `D(L₀) ≤ 1/160`, on every
integer cube `n ≥ L₀` and for every all-length spectrum `μ` of its direction-0 transfer matrix:
`(μ_i/μ₀)^{2L₀} ≤ 15/32` for `i ≠ 0`, and `Z_⊥ = Σ_{i≥1}(μ_i/μ₀)^n ≤ (15/32)^{2^k}` with
`n ≤ 2^{k+1} L₀`. -/
theorem YM_TONN_every_period (Z : Rect → ℝ) (hTF : TransferFamily Z) (L0 : ℕ) (hL0 : 0 < L0)
    (h0 : rectDefect Z (A1 (L0 : ℝ)) ≤ 1 / 160) (n : ℕ) (hn : L0 ≤ n)
    (μ : ℕ → ℝ) (c : ℝ) (hF : IsTransferFamily Z 0 (A1 (n : ℝ)) μ c) :
    ∃ k : ℕ, 2 ^ k * L0 ≤ n ∧ n ≤ 2 ^ (k + 1) * L0 ∧
      (∀ i, i ≠ 0 → (μ i / μ 0) ^ (2 * L0) ≤ 15 / 32) ∧
      ∑' i, (μ (i + 1) / μ 0) ^ n ≤ (15 / 32 : ℝ) ^ (2 ^ k) := by
  have hTR := YM_TONN_transferRep_of_family Z hTF
  -- dyadic bracket
  set m := n / L0 with hmdef
  have hm1 : 1 ≤ m := (Nat.one_le_div_iff hL0).2 hn
  set k := Nat.log 2 m
  have hk1 : 2 ^ k ≤ m := Nat.pow_log_le_self 2 (by omega)
  have hk2 : m < 2 ^ (k + 1) := Nat.lt_pow_succ_log_self (by norm_num) m
  have hlo : 2 ^ k * L0 ≤ n :=
    le_trans (Nat.mul_le_mul_right L0 hk1) (Nat.div_mul_le_self n L0)
  have hhi : n ≤ 2 ^ (k + 1) * L0 := by
    have : n < (m + 1) * L0 := by
      have := Nat.lt_div_mul_add (a := n) hL0; rw [hmdef]; nlinarith
    nlinarith
  refine ⟨k, hlo, hhi, ?_⟩
  -- spectrum at the cube n
  obtain ⟨hnn, hmax, h0μ, hrep⟩ := hF
  have hnpos : 0 < n := lt_of_lt_of_le hL0 hn
  have r1 := hrep n hnpos
  have r2 := hrep (2 * n) (by omega)
  have q1 : setSide 0 (A1 (n : ℝ)) (n : ℝ) = A1 (n : ℝ) := by simp [setSide, A1]
  have q2 : setSide 0 (A1 (n : ℝ)) ((2 * n : ℕ) : ℝ) = doubleA (A1 (n : ℝ)) := by
    simp [setSide, A1, doubleA]
  have hdn : dirDefect Z 0 (A1 (n : ℝ)) =
      2 * log (∑' i, μ i ^ n) - log (∑' i, μ i ^ (2 * n)) := by
    show 2 * Z (A1 (n : ℝ)) - Z (doubleA (A1 (n : ℝ))) = _
    have e1 : Z (A1 (n : ℝ)) = n * c + log (∑' i, μ i ^ n) := by rw [← q1]; exact r1.2
    have e2 : Z (doubleA (A1 (n : ℝ))) = ((2 * n : ℕ) : ℝ) * c + log (∑' i, μ i ^ (2 * n)) := by
      rw [← q2]; exact r2.2
    rw [e1, e2]; push_cast; ring
  -- density comparison
  set nk := 2 ^ k * L0
  have hnk : 0 < nk := by positivity
  have hA : dens Z n n n n ≤ dens Z nk nk nk nk := YM_TONN_box_mono Z hTF _ _ _ _ _ _ _ _
    hnk hnk hnk hnk hlo hlo hlo hlo
  have h2n : 2 * n ≤ 2 * (2 * nk) := by
    have : n ≤ 2 * nk := by simpa [pow_succ, nk, mul_comm, mul_assoc, mul_left_comm] using hhi
    omega
  have hB : dens Z (2 * (2 * nk)) (2 * (2 * nk)) (2 * (2 * nk)) (2 * (2 * nk)) ≤
      dens Z (2 * n) n n n := YM_TONN_box_mono Z hTF _ _ _ _ _ _ _ _ (by omega) hnpos hnpos hnpos h2n
    (by omega) (by omega) (by omega)
  have t1 := YM_TONN_dens_double Z nk hnk
  have t2 := YM_TONN_dens_double Z (2 * nk) (by omega)
  -- YM_TONN_chain values
  obtain ⟨hDk0, -, hDk⟩ := YM_TONN_chain_seq Z L0 hL0 hTR h0 k
  obtain ⟨hDk10, -, hDk1⟩ := YM_TONN_chain_seq Z L0 hL0 hTR h0 (k + 1)
  have hcast1 : ((2 ^ (k + 1) * L0 : ℕ) : ℝ) = ((2 * nk : ℕ) : ℝ) := by
    simp only [nk]; push_cast; ring
  rw [hcast1] at hDk10 hDk1
  have hE0 : 0 ≤ 75 * rectDefect Z (A1 (L0 : ℝ)) := by
    have := (YM_TONN_chain_seq Z L0 hL0 hTR h0 0).1; simp at this; linarith
  set q : ℝ := 15 / 32
  have hq1 : (75 * rectDefect Z (A1 (L0 : ℝ))) ^ (2 ^ k) ≤ q ^ (2 ^ k) :=
    pow_le_pow_left₀ hE0 (by rw [show q = 15 / 32 from rfl]; linarith) _
  have hq2 : (75 * rectDefect Z (A1 (L0 : ℝ))) ^ (2 ^ (k + 1)) ≤ q ^ (2 ^ k) := by
    refine le_trans (pow_le_pow_left₀ hE0
      (show 75 * rectDefect Z (A1 (L0 : ℝ)) ≤ q by rw [show q = 15 / 32 from rfl]; linarith) _) ?_
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.pow_le_pow_right (by norm_num)
      (Nat.le_succ k))
  -- the defect bound d_n ≤ 2 D_k + D_{k+1}/8
  set Dk := rectDefect Z (A1 ((nk : ℕ) : ℝ))
  set Dk1 := rectDefect Z (A1 (((2 * nk : ℕ)) : ℝ))
  have hnkr : (0 : ℝ) < nk := by exact_mod_cast hnk
  have hnr : (0 : ℝ) < n := by exact_mod_cast hnpos
  have hnle : (n : ℝ) ≤ 2 * nk := by
    have : n ≤ 2 * nk := by simpa [pow_succ, nk, mul_comm, mul_assoc, mul_left_comm] using hhi
    exact_mod_cast this
  have hdn2 : dirDefect Z 0 (A1 (n : ℝ)) =
      2 * (n : ℝ) ^ 4 * (dens Z n n n n - dens Z (2 * n) n n n) := by
    show 2 * Z (A1 (n : ℝ)) - Z (doubleA (A1 (n : ℝ))) = _
    unfold dens vol
    simp only [A1, doubleA]
    push_cast
    field_simp
  have hgap4 : dens Z n n n n - dens Z (2 * n) n n n ≤
      Dk / (16 * (nk : ℝ) ^ 4) + Dk1 / (16 * ((2 * nk : ℕ) : ℝ) ^ 4) := by
    linarith
  have hX0 : 0 ≤ Dk / (16 * (nk : ℝ) ^ 4) + Dk1 / (16 * ((2 * nk : ℕ) : ℝ) ^ 4) := by
    have : (0 : ℝ) < ((2 * nk : ℕ) : ℝ) := by exact_mod_cast (show 0 < 2 * nk by omega)
    positivity
  have hn4 : (n : ℝ) ^ 4 ≤ 16 * (nk : ℝ) ^ 4 := by
    have := pow_le_pow_left₀ hnr.le hnle 4; nlinarith
  have hdbound : dirDefect Z 0 (A1 (n : ℝ)) ≤ 2 * Dk + Dk1 / 8 := by
    rw [hdn2]
    have hc2 : ((2 * nk : ℕ) : ℝ) = 2 * (nk : ℝ) := by push_cast; ring
    rw [hc2] at hgap4 hX0
    calc 2 * (n : ℝ) ^ 4 * (dens Z n n n n - dens Z (2 * n) n n n)
        ≤ 2 * (n : ℝ) ^ 4 * (Dk / (16 * (nk : ℝ) ^ 4) + Dk1 / (16 * (2 * (nk : ℝ)) ^ 4)) := by
          gcongr
      _ ≤ 2 * (16 * (nk : ℝ) ^ 4) * (Dk / (16 * (nk : ℝ) ^ 4) + Dk1 / (16 * (2 * (nk : ℝ)) ^ 4)) := by
          gcongr
      _ = 2 * Dk + Dk1 / 8 := by field_simp; ring
  have hd17 : dirDefect Z 0 (A1 (n : ℝ)) ≤ 17 / 600 * q ^ (2 ^ k) := by
    have : nk = 2 ^ k * L0 := rfl
    have e1 : 75 * Dk ≤ q ^ (2 ^ k) := by simp only [Dk]; linarith
    have e2 : 75 * Dk1 ≤ q ^ (2 ^ k) := by simp only [Dk1]; linarith
    linarith
  have hqk : q ^ (2 ^ k) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hqk0 : 0 ≤ q ^ (2 ^ k) := by positivity
  have hd0 := (YM_TONN_spectral_defect Z 0 _ (hTR 0 _ (YM_TONN_pnr_A1 _ hnpos))).1
  have hd1 : dirDefect Z 0 (A1 (n : ℝ)) < 1 := by linarith
  have he := YM_TONN_WeightedGrover.YM_TONN_exp_sub_one_le _ hd0 hd1
  have hed : exp (dirDefect Z 0 (A1 (n : ℝ))) - 1 ≤ q ^ (2 ^ k) := by
    have : dirDefect Z 0 (A1 (n : ℝ)) / (1 - dirDefect Z 0 (A1 (n : ℝ))) ≤ q ^ (2 ^ k) := by
      rw [div_le_iff₀ (by linarith)]; nlinarith
    linarith
  refine ⟨fun i hi => ?_, ?_⟩
  · have hread := YM_TONN_purity_readout μ n i hi hnn hmax h0μ r1.1 r2.1
    rw [← hdn] at hread
    have hr0 : 0 ≤ μ i / μ 0 := div_nonneg (hnn i) h0μ.le
    have hr1 : μ i / μ 0 ≤ 1 := (div_le_one h0μ).2 (hmax i)
    have hmono : (μ i / μ 0) ^ (2 ^ k * (2 * L0)) ≤ (μ i / μ 0) ^ n := by
      refine pow_le_pow_of_le_one hr0 hr1 ?_
      have : 2 ^ k * (2 * L0) = 2 ^ (k + 1) * L0 := by ring
      omega
    exact YM_TONN_root_le _ _ (2 * L0) (2 ^ k) hr0 (by norm_num) (pow_ne_zero _ two_ne_zero)
      (by linarith)
  · have hz := YM_TONN_zperp_le μ n hnn hmax h0μ r1.1 r2.1
    rw [← hdn] at hz
    linarith

end AllPeriods



/-! ## Part F — half-period thermal weight and bounded observables (D288, owner proposal)

The comparison box `S₁(n) = (n,2n,2n,2n)` has the cross-section of the cube `A₁(2n)`, hence the
same transfer matrix at half the temporal period. The D285 geometry `dirDefect₀(S₁ n) ≤ D(n)`
then controls `Σ_{k≥1}(μ_k/μ₀)^{n}` on the torus of side `2n`, and with it the periodic-vs-vacuum
difference of connected correlators of bounded operators up to half the period:
`|C_per(t) − C_vac(t)| ≤ 6 M² Σ_{k≥1}(μ_k/μ₀)^{L/2}`. -/

section HalfPeriod
open YM_TONN_WeightedGrover YM_TONN_TransferGap

/-- An all-length family on the cube gives the three-length spectrum used by the D285 YM_TONN_chain. -/
lemma YM_TONN_spectrum_of_family (Z : Rect → ℝ) (m : ℕ) (hm : 0 < m) (μ : ℕ → ℝ) (c : ℝ)
    (hF : IsTransferFamily Z 0 (A1 (m : ℝ)) μ c) : IsTransferSpectrum Z 0 (A1 (m : ℝ)) μ m c := by
  obtain ⟨hnn, hmax, h0, hrep⟩ := hF
  have r1 := hrep m hm
  have r2 := hrep (2 * m) (by omega)
  have r4 := hrep (4 * m) (by omega)
  have q1 : setSide 0 (A1 (m : ℝ)) (m : ℝ) = A1 (m : ℝ) := by ext <;> simp [setSide, A1]
  have q2 : setSide 0 (A1 (m : ℝ)) ((2 * m : ℕ) : ℝ) = dbl 0 (A1 (m : ℝ)) := by
    ext <;> simp [setSide, A1, dbl, doubleA]
  have q4 : setSide 0 (A1 (m : ℝ)) ((4 * m : ℕ) : ℝ) = dbl 0 (dbl 0 (A1 (m : ℝ))) := by
    ext <;> simp [setSide, A1, dbl, doubleA] <;> ring
  refine ⟨by simp [side, A1], hnn, hmax, h0, r1.1, r2.1, r4.1, ?_, ?_, ?_⟩
  · have := r1.2; rw [q1] at this; exact this
  · have := r2.2; rw [q2] at this; rw [this]; push_cast; ring
  · have := r4.2; rw [q4] at this; rw [this]; push_cast; ring

/-- **Half-period thermal weight (D288).** On the cube of side `2^{j+1} L₀`, at half the temporal
period `2^j L₀`: `Σ_{k≥1}(μ_k/μ₀)^{2^j L₀} ≤ exp((1/75)(15/32)^{2^j}) − 1` (owner's `ε_{j+1}`). -/
theorem YM_TONN_half_period_thermal (Z : Rect → ℝ) (hTF : TransferFamily Z) (L0 : ℕ) (hL0 : 0 < L0)
    (h0 : rectDefect Z (A1 (L0 : ℝ)) ≤ 1 / 160) (j : ℕ) (μ : ℕ → ℝ) (c : ℝ)
    (hF : IsTransferFamily Z 0 (A1 ((2 ^ (j + 1) * L0 : ℕ) : ℝ)) μ c) :
    ∑' k, (μ (k + 1) / μ 0) ^ (2 ^ j * L0) ≤ exp ((1 / 75) * (15 / 32 : ℝ) ^ (2 ^ j)) - 1 := by
  have hTR := YM_TONN_transferRep_of_family Z hTF
  set n := 2 ^ j * L0 with hndef
  have hn : 0 < n := by positivity
  have h2n : 2 ^ (j + 1) * L0 = 2 * n := by rw [hndef]; ring
  rw [h2n] at hF
  obtain ⟨hnn, hmax, h0μ, hrep⟩ := hF
  have r1 := hrep n hn
  have r2 := hrep (2 * n) (by omega)
  have q1 : setSide 0 (A1 ((2 * n : ℕ) : ℝ)) (n : ℝ) = S1 (n : ℝ) := by
    ext <;> simp [setSide, A1, S1]
  have q2 : setSide 0 (A1 ((2 * n : ℕ) : ℝ)) ((2 * n : ℕ) : ℝ) = doubleA (S1 (n : ℝ)) := by
    ext <;> simp [setSide, A1, S1, doubleA]
  have hd : dirDefect Z 0 (S1 (n : ℝ)) =
      2 * log (∑' i, μ i ^ n) - log (∑' i, μ i ^ (2 * n)) := by
    show 2 * Z (S1 (n : ℝ)) - Z (doubleA (S1 (n : ℝ))) = _
    have e1 := r1.2; rw [q1] at e1
    have e2 := r2.2; rw [q2] at e2
    rw [e1, e2]; push_cast; ring
  have nn : ∀ i R, PosNatRect R → 0 ≤ dirDefect Z i R :=
    fun i R h => (YM_TONN_spectral_defect Z i R (hTR i R h)).1
  have p1 := YM_TONN_pnr_A1 n hn
  have hS1 : S1 (n : ℝ) = doubleD (doubleC (doubleB (A1 (n : ℝ)))) := by
    ext <;> simp [S1, A1, doubleB, doubleC, doubleD]
  have g1 : dirDefect Z 0 (S1 (n : ℝ)) ≤ rectDefect Z (A1 (n : ℝ)) := by
    have h := YM_TONN_rectDefect_path2341 Z (A1 (n : ℝ))
    have := nn 1 _ p1; have := nn 2 _ p1.YM_TONN_dB; have := nn 3 _ p1.YM_TONN_dB.YM_TONN_dC
    rw [hS1, h]; linarith
  obtain ⟨-, -, hD⟩ := YM_TONN_chain_seq Z L0 hL0 hTR h0 j
  have hE0 : 0 ≤ 75 * rectDefect Z (A1 (L0 : ℝ)) := by
    have := (YM_TONN_chain_seq Z L0 hL0 hTR h0 0).1; simp at this; linarith
  have hq : (75 * rectDefect Z (A1 (L0 : ℝ))) ^ (2 ^ j) ≤ (15 / 32 : ℝ) ^ (2 ^ j) :=
    pow_le_pow_left₀ hE0 (by linarith) _
  have hz := YM_TONN_zperp_le μ n hnn hmax h0μ r1.1 r2.1
  rw [← hd] at hz
  refine hz.trans ?_
  have : dirDefect Z 0 (S1 (n : ℝ)) ≤ (1 / 75) * (15 / 32 : ℝ) ^ (2 ^ j) := by
    have : rectDefect Z (A1 (n : ℝ)) = rectDefect Z (A1 ((2 ^ j * L0 : ℕ) : ℝ)) := rfl
    linarith
  linarith [exp_le_exp.mpr this]

set_option maxHeartbeats 2000000 in
/-- **Periodic vs vacuum connected correlator, bounded operator (D288).** Transfer eigenbasis,
`r_k = μ_k/μ₀ ∈ [0,1]`, `r₀ = 1`; temporal period `2h`, time `t ≤ h`; `a k l = |A_{kl}|²` with row
sums `≤ M² ≥ ‖A e_k‖²`, diagonal `d k = A_{kk}`, `|d k| ≤ M`. Periodic connected correlator
`G_per − ⟨A⟩²_per`, vacuum `G_vac − A₀₀²`. Then the difference is at most `6 M² Σ_{k≥1} r_k^h`. -/
theorem YM_TONN_bounded_connected_close (r : ℕ → ℝ) (a : ℕ → ℕ → ℝ) (d : ℕ → ℝ) (M : ℝ) (h t : ℕ)
    (hr0 : r 0 = 1) (hr : ∀ k, 0 ≤ r k) (hr1 : ∀ k, r k ≤ 1)
    (hz : Summable (fun k => r k ^ h)) (hht : t ≤ h)
    (ha : ∀ k l, 0 ≤ a k l) (has : ∀ k, Summable (a k)) (haM : ∀ k, ∑' l, a k l ≤ M ^ 2)
    (hd : ∀ k, |d k| ≤ M) :
    |((∑' k, r k ^ (2 * h - t) * ∑' l, r l ^ t * a k l) / (∑' k, r k ^ (2 * h)) -
        ((∑' k, r k ^ (2 * h) * d k) / (∑' k, r k ^ (2 * h))) ^ 2) -
      ((∑' l, r l ^ t * a 0 l) - d 0 ^ 2)| ≤ 6 * M ^ 2 * ∑' k, r (k + 1) ^ h := by
  have hM : 0 ≤ M := le_trans (abs_nonneg _) (hd 0)
  set g : ℕ → ℝ := fun k => ∑' l, r l ^ t * a k l with hgdef
  have hrt : ∀ l, r l ^ t ≤ 1 := fun l => pow_le_one₀ (hr l) (hr1 l)
  have hgs : ∀ k, Summable (fun l => r l ^ t * a k l) := fun k =>
    Summable.of_nonneg_of_le (fun l => mul_nonneg (pow_nonneg (hr l) t) (ha k l))
      (fun l => by nlinarith [hrt l, ha k l]) (has k)
  have hg0 : ∀ k, 0 ≤ g k := fun k => tsum_nonneg fun l => mul_nonneg (pow_nonneg (hr l) t) (ha k l)
  have hgM : ∀ k, g k ≤ M ^ 2 := fun k =>
    ((hgs k).tsum_le_tsum (fun l => by nlinarith [hrt l, ha k l]) (has k)).trans (haM k)
  have hpow : ∀ k e, h ≤ e → r k ^ e ≤ r k ^ h := fun k e he =>
    pow_le_pow_of_le_one (hr k) (hr1 k) he
  -- normalisation
  have hws : Summable (fun k => r k ^ (2 * h)) :=
    Summable.of_nonneg_of_le (fun k => pow_nonneg (hr k) _) (fun k => hpow k _ (by omega)) hz
  set z := ∑' k, r (k + 1) ^ h
  have hz1 : Summable (fun k => r (k + 1) ^ h) := (summable_nat_add_iff 1).mpr hz
  have hz0 : 0 ≤ z := tsum_nonneg fun k => pow_nonneg (hr _) _
  set w := ∑' k, r (k + 1) ^ (2 * h)
  have hws1 : Summable (fun k => r (k + 1) ^ (2 * h)) := (summable_nat_add_iff 1).mpr hws
  have hw0 : 0 ≤ w := tsum_nonneg fun k => pow_nonneg (hr _) _
  have hwz : w ≤ z := hws1.tsum_le_tsum (fun k => hpow _ _ (by omega)) hz1
  have hW : ∑' k, r k ^ (2 * h) = 1 + w := by rw [hws.tsum_eq_zero_add, hr0, one_pow]
  -- numerator
  have hns : Summable (fun k => r k ^ (2 * h - t) * g k) :=
    Summable.of_nonneg_of_le (fun k => mul_nonneg (pow_nonneg (hr k) _) (hg0 k))
      (fun k => (mul_le_mul (hpow k (2 * h - t) (by omega)) (hgM k) (hg0 k) (pow_nonneg (hr k) _)).trans_eq
        (mul_comm _ _)) (hz.mul_left (M ^ 2))
  set R := ∑' k, r (k + 1) ^ (2 * h - t) * g (k + 1)
  have hns1 : Summable (fun k => r (k + 1) ^ (2 * h - t) * g (k + 1)) :=
    (summable_nat_add_iff 1).mpr hns
  have hR0 : 0 ≤ R := tsum_nonneg fun k => mul_nonneg (pow_nonneg (hr _) _) (hg0 _)
  have hRz : R ≤ M ^ 2 * z := by
    rw [← tsum_mul_left]
    refine hns1.tsum_le_tsum (fun k => ?_) (hz1.mul_left _)
    have := mul_le_mul (hpow (k + 1) (2 * h - t) (by omega)) (hgM (k + 1)) (hg0 _)
      (pow_nonneg (hr _) _)
    linarith
  have hN : ∑' k, r k ^ (2 * h - t) * g k = g 0 + R := by
    rw [hns.tsum_eq_zero_add, hr0, one_pow, one_mul]
  -- one-point function
  have havg := YM_TONN_torus_vacuum_close (fun k => r k ^ (2 * h)) d M (by simp [hr0])
    (fun k => pow_nonneg (hr k) _) hws hd
  set avg := (∑' k, r k ^ (2 * h) * d k) / ∑' k, r k ^ (2 * h)
  have havg1 : |avg - d 0| ≤ 2 * M * z := havg.trans (by nlinarith)
  have hsd : Summable (fun k => r k ^ (2 * h) * d k) :=
    Summable.of_norm_bounded (g := fun k => M * r k ^ (2 * h)) (hws.mul_left M) (fun k => by
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (pow_nonneg (hr k) _)]
      nlinarith [hd k, pow_nonneg (hr k) (2 * h), abs_nonneg (d k)])
  have hWpos : 0 < ∑' k, r k ^ (2 * h) := by rw [hW]; linarith
  have havgM : |avg| ≤ M := by
    have hnum : |∑' k, r k ^ (2 * h) * d k| ≤ M * ∑' k, r k ^ (2 * h) := by
      calc |∑' k, r k ^ (2 * h) * d k| = ‖∑' k, r k ^ (2 * h) * d k‖ := rfl
        _ ≤ ∑' k, ‖r k ^ (2 * h) * d k‖ := norm_tsum_le_tsum_norm hsd.norm
        _ ≤ ∑' k, M * r k ^ (2 * h) := by
            refine hsd.norm.tsum_le_tsum (fun k => ?_) (hws.mul_left M)
            rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (pow_nonneg (hr k) _)]
            nlinarith [hd k, pow_nonneg (hr k) (2 * h), abs_nonneg (d k)]
        _ = M * ∑' k, r k ^ (2 * h) := tsum_mul_left
    simp only [avg]
    rw [abs_div, abs_of_pos hWpos, div_le_iff₀ hWpos]; exact hnum
  have hsq : |avg ^ 2 - d 0 ^ 2| ≤ 4 * M ^ 2 * z := by
    have e : avg ^ 2 - d 0 ^ 2 = (avg - d 0) * (avg + d 0) := by ring
    rw [e, abs_mul]
    have h2 : |avg + d 0| ≤ 2 * M := (abs_add_le _ _).trans (by linarith [hd 0])
    calc |avg - d 0| * |avg + d 0| ≤ (2 * M * z) * (2 * M) :=
          mul_le_mul havg1 h2 (abs_nonneg _) (by positivity)
      _ = 4 * M ^ 2 * z := by ring
  -- two-point function
  have hG : |(g 0 + R) / (1 + w) - g 0| ≤ 2 * M ^ 2 * z := by
    have hp : 0 < 1 + w := by linarith
    have e : (g 0 + R) / (1 + w) - g 0 = (R - w * g 0) / (1 + w) := by field_simp; ring
    rw [e, abs_div, abs_of_pos hp, div_le_iff₀ hp]
    have : |R - w * g 0| ≤ M ^ 2 * z + M ^ 2 * z := by
      rw [abs_le]; constructor
      · nlinarith [hg0 0, hgM 0]
      · nlinarith [hg0 0, hgM 0]
    nlinarith [mul_nonneg (mul_nonneg (sq_nonneg M) hz0) hw0]
  rw [hN, hW]
  change |((g 0 + R) / (1 + w) - avg ^ 2) - (g 0 - d 0 ^ 2)| ≤ _
  have e : ((g 0 + R) / (1 + w) - avg ^ 2) - (g 0 - d 0 ^ 2) =
      ((g 0 + R) / (1 + w) - g 0) - (avg ^ 2 - d 0 ^ 2) := by ring
  rw [e]
  calc _ ≤ |(g 0 + R) / (1 + w) - g 0| + |avg ^ 2 - d 0 ^ 2| := abs_sub _ _
    _ ≤ 2 * M ^ 2 * z + 4 * M ^ 2 * z := add_le_add hG hsq
    _ = 6 * M ^ 2 * z := by ring

end HalfPeriod

/-! ## Part E — the continuum kernel shared by the dyadic (D286) and all-period (D287) chains -/

/-- **Continuum kernel.** Input: an eventual (in `N`, for each `p`) transfer gap of rate `m` and an
eventual thermal bound `Z_⊥ ≤ ζ(p) → 0`; the D20 spectral form, Lemma 5.3(b,c), `Converges`, and
OS/spectral theorem as named hypotheses. Output: `0 ≤ S_F(t) ≤ e^{-mt}S_F(0)`, `ν_F([0,m)) = 0`
for all token words, and `P = 0` for the spectral projection `P = E_H([0,m))P_⊥`. -/
theorem YM_TONN_continuum_core
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0)) (m : ℝ) (hm : 0 ≤ m)
    (μ : ℕ → ℕ → ℕ → ℝ) (ell : ℕ → ℕ → ℕ)
    (hμnn : ∀ N p n, 0 ≤ μ N p n) (hμ0 : ∀ N p, 0 < μ N p 0)
    (hgap : ∀ p, ∀ᶠ N in atTop, ∀ k, k ≠ 0 → μ N p k ≤ μ N p 0 * exp (-(a N * m)))
    (ζ : ℕ → ℝ) (hζ0 : ∀ p, 0 ≤ ζ p)
    (hzζ : ∀ p, ∀ᶠ N in atTop, ∑' n, (μ N p (n + 1) / μ N p 0) ^ ell N p ≤ ζ p)
    (hζ : Tendsto ζ atTop (𝓝 0))
    {ι : Type*} (c : ι → ℕ → ℕ → ℕ → ℝ) (hc : ∀ F N p n, 0 ≤ c F N p n)
    (hcs : ∀ F N p, Summable (fun n => c F N p (n + 1)))
    (V : ι → ℕ → ℕ → ℕ → ℝ)
    (hV : ∀ F N p τ, V F N p τ = ∑' n, c F N p (n + 1) * (μ N p (n + 1) / μ N p 0) ^ τ)
    (T : ι → ℝ → ℕ → ℕ → ℝ) (B : ι → ℝ → ℝ) (hB : ∀ F t, 0 ≤ B F t)
    (hL53 : ∀ F t, 0 ≤ t → ∀ᶠ p in atTop, ∀ᶠ N in atTop,
      |T F t N p - V F N p ⌊t / a N⌋₊| ≤
        (∑' n, (μ N p (n + 1) / μ N p 0) ^ ell N p) * B F t +
          √((∑' n, (μ N p (n + 1) / μ N p 0) ^ ell N p) * B F t))
    (row : ι → ℝ → ℕ → ℝ) (S : ι → ℝ → ℝ)
    (hconvN : ∀ F t p, Tendsto (fun N => T F t N p) atTop (𝓝 (row F t p)))
    (hconvp : ∀ F t, Tendsto (row F t) atTop (𝓝 (S F t)))
    (ν : ι → Measure ℝ) [∀ F, IsFiniteMeasure (ν F)]
    (hint : ∀ F t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) (ν F))
    (hOS : ∀ F t, 0 ≤ t → S F t = ∫ x, exp (-(t * x)) ∂(ν F))
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (ψ : ι → E)
    (hD : Dense (Submodule.span ℂ (range ψ) : Set E)) (P : E →L[ℂ] E)
    (hP : ∀ F, ‖P (ψ F)‖ ^ 2 = (ν F (Iio m)).toReal) :
    P = 0 ∧ ∀ F, ν F (Iio m) = 0 ∧
      ∀ t, 0 ≤ t → 0 ≤ S F t ∧ S F t ≤ exp (-(m * t)) * S F 0 := by
  set z : ℕ → ℕ → ℝ := fun N p => ∑' n, (μ N p (n + 1) / μ N p 0) ^ ell N p with hz
  have herr : ∀ F t, 0 ≤ t → (∀ᶠ p in atTop, ∀ᶠ N in atTop,
      |T F t N p - V F N p ⌊t / a N⌋₊| ≤ ζ p * B F t + √(ζ p * B F t)) ∧
      Tendsto (fun p => ζ p * B F t + √(ζ p * B F t)) atTop (𝓝 0) := fun F t ht =>
    YM_TONN_lemma53_error_vanishes (fun N p => |T F t N p - V F N p ⌊t / a N⌋₊|) z ζ (B F t)
      (hB F t) hzζ (hL53 F t ht) hζ
  have hbound : ∀ F t, 0 ≤ t → 0 ≤ S F t ∧ S F t ≤ exp (-(m * t)) * S F 0 := by
    intro F t ht
    obtain ⟨het, hηt⟩ := herr F t ht
    obtain ⟨he0, hη0⟩ := herr F 0 le_rfl
    set η : ℕ → ℝ := fun p => ζ p * B F t + √(ζ p * B F t)
    set η0 : ℕ → ℝ := fun p => ζ p * B F 0 + √(ζ p * B F 0)
    have hvac : ∀ N p, (∀ k, k ≠ 0 → μ N p k ≤ μ N p 0 * exp (-(a N * m))) → ∀ τ : ℕ,
        0 ≤ V F N p τ ∧ V F N p τ ≤ exp (-(m * (a N * τ))) * V F N p 0 := by
      intro N p hg τ
      have hb := YM_TONN_vacuum_correlation_bound (μ N p) (c F N p) (a N) m (ha N).le hm
        (hc F N p) (hμnn N p) (hμ0 N p) hg (hcs F N p) τ
      rw [hV, hV]
      simpa using hb
    have hup : ∀ᶠ p in atTop, ∀ᶠ N in atTop,
        T F t N p ≤ exp (-(m * (a N * ⌊t / a N⌋₊))) * T F 0 N p + (η0 p + η p) := by
      filter_upwards [het, he0] with p hp1 hp2
      filter_upwards [hgap p, hp1, hp2] with N hg h1 h2
      simp only [zero_div, Nat.floor_zero] at h2
      obtain ⟨-, hv⟩ := hvac N p hg ⌊t / a N⌋₊
      have hc1 : exp (-(m * (a N * ⌊t / a N⌋₊))) ≤ 1 :=
        exp_le_one_iff.mpr (by
          have := mul_nonneg (ha N).le (Nat.cast_nonneg (α := ℝ) ⌊t / a N⌋₊); nlinarith)
      have hc0 : 0 ≤ exp (-(m * (a N * ⌊t / a N⌋₊))) := (exp_pos _).le
      have hηp : 0 ≤ η0 p := add_nonneg (mul_nonneg (hζ0 p) (hB F 0)) (Real.sqrt_nonneg _)
      have a1 := (abs_le.mp h1).2
      have a2 := (abs_le.mp h2).1
      nlinarith
    have hlo : ∀ᶠ p in atTop, ∀ᶠ N in atTop, -η p ≤ T F t N p := by
      filter_upwards [het] with p hp1
      filter_upwards [hgap p, hp1] with N hg h1
      obtain ⟨hv, -⟩ := hvac N p hg ⌊t / a N⌋₊
      have a1 := (abs_le.mp h1).1
      linarith
    have hcl : ∀ p : ℕ, Tendsto (fun N : ℕ => exp (-(m * (a N * ⌊t / a N⌋₊)))) atTop
        (𝓝 (exp (-(m * t)))) := fun _ =>
      (Real.continuous_exp.tendsto _).comp
        ((YM_TONN_floor_mesh_tendsto a ha ha0 t ht).const_mul m).neg
    refine ⟨YM_TONN_iterated_limit_nonneg (T F t) (row F t) η (S F t) (hconvN F t)
      (hconvp F t) hlo hηt, ?_⟩
    have h2η : Tendsto (fun p => η0 p + η p) atTop (𝓝 0) := by simpa using hη0.add hηt
    exact YM_TONN_iterated_limit_le (T F 0) (T F t)
      (fun N _ => exp (-(m * (a N * ⌊t / a N⌋₊)))) (row F 0) (row F t) (fun p => η0 p + η p)
      (S F 0) (S F t) _ (hconvN F 0) (hconvN F t) (hconvp F 0) (hconvp F t) hcl hup h2η
  have hnull : ∀ F, ν F (Iio m) = 0 := by
    intro F
    refine YM_TONN_laplace_gap (ν F) m (hint F) (fun t ht => ?_)
    have h := (hbound F t ht).2
    rw [hOS F t ht, hOS F 0 le_rfl] at h
    simp only [zero_mul, neg_zero, exp_zero, integral_const, smul_eq_mul, mul_one,
      measureReal_def] at h
    exact h
  have hPz : P = 0 := YM_TONN_proj_zero_of_dense_span P (range ψ) hD (by
    rintro _ ⟨F, rfl⟩
    have := hP F
    rw [hnull F, ENNReal.toReal_zero] at this
    exact norm_eq_zero.mp (pow_eq_zero_iff (two_ne_zero) |>.mp this))
  exact ⟨hPz, fun F => ⟨hnull F, hbound F⟩⟩

end YM001.YM_TONN_Continuum

#print axioms YM001.YM_TONN_Continuum.YM_TONN_vacuum_correlation_bound
#print axioms YM001.YM_TONN_Continuum.YM_TONN_zperp_le
#print axioms YM001.YM_TONN_Continuum.YM_TONN_thermal_suppression
#print axioms YM001.YM_TONN_Continuum.YM_TONN_torus_vacuum_compat
#print axioms YM001.YM_TONN_Continuum.YM_TONN_torus_vacuum_close
#print axioms YM001.YM_TONN_Continuum.YM_TONN_floor_mesh_tendsto
#print axioms YM001.YM_TONN_Continuum.YM_TONN_iterated_limit_le
#print axioms YM001.YM_TONN_Continuum.YM_TONN_iterated_limit_nonneg
#print axioms YM001.YM_TONN_Continuum.YM_TONN_lemma53_error_vanishes
#print axioms YM001.YM_TONN_Continuum.YM_TONN_thermal_vanishes
#print axioms YM001.YM_TONN_Continuum.YM_TONN_laplace_gap
#print axioms YM001.YM_TONN_Continuum.YM_TONN_proj_zero_of_dense_span
#print axioms YM001.YM_TONN_Continuum.YM_TONN_lognorm_step
#print axioms YM001.YM_TONN_Continuum.YM_TONN_density_mono_side
#print axioms YM001.YM_TONN_Continuum.YM_TONN_box_mono
#print axioms YM001.YM_TONN_Continuum.YM_TONN_transferRep_of_family
#print axioms YM001.YM_TONN_Continuum.YM_TONN_dens_double
#print axioms YM001.YM_TONN_Continuum.YM_TONN_every_period
#print axioms YM001.YM_TONN_Continuum.YM_TONN_continuum_core
#print axioms YM001.YM_TONN_Continuum.YM_TONN_spectrum_of_family
#print axioms YM001.YM_TONN_Continuum.YM_TONN_half_period_thermal
#print axioms YM001.YM_TONN_Continuum.YM_TONN_bounded_connected_close
