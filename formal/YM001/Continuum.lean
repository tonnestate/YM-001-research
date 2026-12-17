import Mathlib
import YM001.TransferGap

/-!
# YM-001 D286 — O-4: from the uniform transfer gap to the OS spectrum

The chain D285 (`TransferGap.uniform_gap_spectral`) gives, on every periodic cube of side
`2^j L₀` at a fixed bare coupling, `(μₖ/μ₀)^{L₀} ≤ 15/32` for `k ≠ 0`, i.e. `μₖ ≤ μ₀ e^{-a m_*}`
with `m_* = log(32/15)/ℓ₀` when `a L₀ ≤ ℓ₀`. This file carries that bound through the actual
(iterated) continuum limit of RECON-001 D17 and into the Osterwalder–Schrader spectrum.

* Part A — lattice:
  `vacuum_correlation_bound` (0 ≤ C(aτ) ≤ e^{-m aτ} C(0) from the spectral form),
  `zperp_le` + `thermal_suppression` (Z_⊥ ≤ e^{d}-1 ≤ (15/32)^{2^j}, uniformly in the cutoff),
  `torus_vacuum_compat` (positive and bounded diagonal observables).
* Part B — limit: `floor_mesh_tendsto`, `iterated_limit_le`, `iterated_limit_nonneg`,
  `lemma53_error_vanishes`, `thermal_vanishes`.
* Part C — OS side: `laplace_gap` (Laplace bound for all t ⇒ no spectral mass below m),
  `proj_zero_of_dense_span` (a projection vanishing on a total set is zero).

What is NOT formalised (enters only through hypotheses of `TheoremAChain.theoremA_concrete`):
the spectral form of the lattice vacuum correlation (RECON D20, proved by hand), Lemma 5.3(b,c)
of the manuscript (torus vs vacuum, proved by hand, RECON D17), the iterated convergence
`Converges` of the OpenAI construction (EXTERN, 3456e5e), and OS reconstruction with the spectral
theorem for the limit Hamiltonian (EXTERN; T130/T188).
-/

open Real Filter Topology MeasureTheory Set

namespace YM001.Continuum

/-! ## Part A — lattice statements -/

/-- **Connected vacuum correlation bound.** If the connected vacuum correlation has the spectral
form `C(τ) = Σ_{k≥1} c_k (μ_k/μ₀)^τ` with `c_k ≥ 0` (OS positivity: `c_k = |⟨k|ψ_F⟩|²`) and every
excited eigenvalue satisfies `μ_k ≤ μ₀ e^{-a m}`, then `0 ≤ C(aτ) ≤ e^{-m aτ} C(0)`. -/
theorem vacuum_correlation_bound (μ c : ℕ → ℝ) (a m : ℝ) (ha : 0 ≤ a) (hm : 0 ≤ m)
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
`d = 2 log Σμ^ℓ - log Σμ^{2ℓ}` (sum version of `TransferGap.purity_readout`). -/
theorem zperp_le (lam : ℕ → ℝ) (ℓ : ℕ)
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

open WeightedGrover TransferGap in
/-- **Thermal suppression, uniform in the cutoff.** Under the D285 hypotheses, on the periodic
cube of side `2^j L₀` the excited thermal weight in temporal extent `ℓ = 2^j L₀` is at most
`(15/32)^{2^j}`: this is the density-of-states half of T188 (O1a) and excludes the Prop 165
counterexample (gap without control of `Z_⊥`). -/
theorem thermal_suppression (Z : Rect → ℝ) (L0 : ℕ) (hL0 : 0 < L0)
    (hTR : ∀ i R, PosNatRect R → TransferRep Z i R)
    (h0 : rectDefect Z (A1 (L0 : ℝ)) ≤ 1 / 160)
    (j : ℕ) (μ : ℕ → ℝ) (ℓ : ℕ) (c : ℝ)
    (hspec : IsTransferSpectrum Z 0 (A1 ((2 ^ j * L0 : ℕ) : ℝ)) μ ℓ c) :
    ∑' n, (μ (n + 1) / μ 0) ^ ℓ ≤ (15 / 32 : ℝ) ^ (2 ^ j) := by
  have hmj : 0 < 2 ^ j * L0 := by positivity
  obtain ⟨-, hdom, hit⟩ := chain_seq Z L0 hL0 hTR h0 j
  obtain ⟨hℓ, hnn, hmax, h0μ, hs1, hs2, -, hZ1, hZ2, -⟩ := hspec
  have hℓ' : ℓ = 2 ^ j * L0 := by
    have : (ℓ : ℝ) = ((2 ^ j * L0 : ℕ) : ℝ) := by simpa [side, A1] using hℓ
    exact_mod_cast this
  subst hℓ'
  set n : ℝ := ((2 ^ j * L0 : ℕ) : ℝ)
  have hd : dirDefect Z 0 (A1 n) =
      2 * log (∑' i, μ i ^ (2 ^ j * L0)) - log (∑' i, μ i ^ (2 * (2 ^ j * L0))) := by
    rw [dirDefect_eq, hZ1, hZ2]; ring
  have d0 := (spectral_defect Z 0 _ (hTR 0 _ (pnr_A1 _ hmj))).1
  have x2 := (spectral_defect Z 1 _ (hTR 1 _ (pnr_A2 _ hmj))).1
  have x3 := (spectral_defect Z 2 _ (hTR 2 _ (pnr_A3 _ hmj))).1
  have x4 := (spectral_defect Z 3 _ (hTR 3 _ (pnr_A4 _ hmj))).1
  have hs := (s_geometry Z n).1
  have hdD : dirDefect Z 0 (A1 n) ≤ rectDefect Z (A1 n) := by
    rw [hs]
    change dirDefect Z 0 (A1 n) ≤ 8 * dirDefect Z 0 (A1 n) + 4 * dirDefect Z 1 (A2 n)
      + 2 * dirDefect Z 2 (A3 n) + dirDefect Z 3 (A4 n)
    linarith
  have hd1 : dirDefect Z 0 (A1 n) < 1 := by linarith
  have he := WeightedGrover.exp_sub_one_le _ d0 hd1
  have h75 : dirDefect Z 0 (A1 n) / (1 - dirDefect Z 0 (A1 n)) ≤ 75 * dirDefect Z 0 (A1 n) := by
    rw [div_le_iff₀ (by linarith)]; nlinarith
  have hE0 : 0 ≤ 75 * rectDefect Z (A1 (L0 : ℝ)) := by
    have := (chain_seq Z L0 hL0 hTR h0 0).1; simp at this; linarith
  have hq : (75 * rectDefect Z (A1 (L0 : ℝ))) ^ (2 ^ j) ≤ (15 / 32 : ℝ) ^ (2 ^ j) :=
    pow_le_pow_left₀ hE0 (by linarith) _
  have hz := zperp_le μ (2 ^ j * L0) hnn hmax h0μ hs1 hs2
  rw [← hd] at hz
  linarith

/-- **Torus ↔ vacuum for diagonal observables.** Thermal weights `w₀ = 1`, `w_{n+1} ≥ 0`,
`z = Σ_{n} w_{n+1}`. (i) For `A ≥ 0` on the diagonal: `A₀ ≤ Σ wₙ Aₙ = (1+z)·⟨A⟩_torus`.
(ii) For `|Aₙ| ≤ M`: `|⟨A⟩_torus − A₀| ≤ 2 M z`. A multiplicative renormalisation `Z_O` scales
both sides; an additive one shifts `⟨A⟩_torus` and `A₀` equally. -/
theorem torus_vacuum_compat (w A : ℕ → ℝ) (M : ℝ) (hw0 : w 0 = 1) (hw : ∀ n, 0 ≤ w n)
    (hs : Summable w) (hM : ∀ n, |A n| ≤ M) :
    (∀ n, 0 ≤ A n) → A 0 ≤ ∑' n, w n * A n := by
  intro hA
  have hsA : Summable (fun n => w n * A n) :=
    Summable.of_norm_bounded (g := fun n => M * w n) (hs.mul_left M) (fun n => by
      rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw n)]; nlinarith [hM n, hw n, abs_nonneg (A n)])
  have := hsA.le_tsum 0 (fun j _ => mul_nonneg (hw j) (hA j))
  simpa [hw0] using this

theorem torus_vacuum_close (w A : ℕ → ℝ) (M : ℝ) (hw0 : w 0 = 1) (hw : ∀ n, 0 ≤ w n)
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
theorem floor_mesh_tendsto (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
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
theorem iterated_limit_le (T0 Tt c : ℕ → ℕ → ℝ) (row0 rowt η : ℕ → ℝ) (S0 St κ : ℝ)
    (h0 : ∀ p, Tendsto (fun N => T0 N p) atTop (𝓝 (row0 p)))
    (ht : ∀ p, Tendsto (fun N => Tt N p) atTop (𝓝 (rowt p)))
    (hr0 : Tendsto row0 atTop (𝓝 S0)) (hrt : Tendsto rowt atTop (𝓝 St))
    (hc : ∀ p, Tendsto (fun N => c N p) atTop (𝓝 κ))
    (hle : ∀ p, ∀ᶠ N in atTop, Tt N p ≤ c N p * T0 N p + η p)
    (hη : Tendsto η atTop (𝓝 0)) : St ≤ κ * S0 := by
  have hrow : ∀ p, rowt p ≤ κ * row0 p + η p := fun p =>
    le_of_tendsto_of_tendsto (ht p) (((hc p).mul (h0 p)).add_const (η p)) (hle p)
  have hlim : Tendsto (fun p => κ * row0 p + η p) atTop (𝓝 (κ * S0 + 0)) :=
    (hr0.const_mul κ).add hη
  rw [add_zero] at hlim
  exact le_of_tendsto_of_tendsto hrt hlim (Eventually.of_forall hrow)

/-- Lower bound through the iterated limit: `T_t(N,p) ≥ −η(p)` eventually, `η → 0` ⇒ `S_t ≥ 0`. -/
theorem iterated_limit_nonneg (Tt : ℕ → ℕ → ℝ) (rowt η : ℕ → ℝ) (St : ℝ)
    (ht : ∀ p, Tendsto (fun N => Tt N p) atTop (𝓝 (rowt p)))
    (hrt : Tendsto rowt atTop (𝓝 St))
    (hge : ∀ p, ∀ᶠ N in atTop, -η p ≤ Tt N p) (hη : Tendsto η atTop (𝓝 0)) : 0 ≤ St := by
  have hrow : ∀ p, -η p ≤ rowt p := fun p => ge_of_tendsto (ht p) (hge p)
  have hlim : Tendsto (fun p => -η p) atTop (𝓝 0) := by simpa using hη.neg
  exact le_of_tendsto_of_tendsto hlim hrt (Eventually.of_forall hrow)

/-- **Lemma 5.3(b,c) errors vanish in the iterated limit** (RECON D17.2): if
`err ≤ z·B + √(z·B)` eventually in `N` with a moment bound `B` (finite iterated limsup of the
moments, which `Converges` gives; this is not the joint bound OBL-JOINT-O1) and `z(N,p) ≤ ζ(p) → 0`,
then `err ≤ η(p) := ζ(p)·B + √(ζ(p)·B) → 0`. -/
theorem lemma53_error_vanishes (err z : ℕ → ℕ → ℝ) (ζ : ℕ → ℝ) (B : ℝ) (hB : 0 ≤ B)
    (hzζ : ∀ p, ∀ᶠ N in atTop, z N p ≤ ζ p)
    (herr : ∀ p, ∀ᶠ N in atTop, err N p ≤ z N p * B + √(z N p * B))
    (hζ : Tendsto ζ atTop (𝓝 0)) :
    (∀ p, ∀ᶠ N in atTop, err N p ≤ ζ p * B + √(ζ p * B)) ∧
    Tendsto (fun p => ζ p * B + √(ζ p * B)) atTop (𝓝 0) := by
  refine ⟨fun p => ((hzζ p).and (herr p)).mono fun N ⟨h1, h2⟩ => ?_, ?_⟩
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
theorem thermal_vanishes (z : ℕ → ℕ → ℝ) (j : ℕ → ℕ → ℕ) (Λ : ℕ → ℝ)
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
theorem laplace_gap (ν : Measure ℝ) [IsFiniteMeasure ν] (m : ℝ)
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
theorem proj_zero_of_dense_span {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    (P : E →L[ℂ] E) (D : Set E) (hD : Dense (Submodule.span ℂ D : Set E))
    (h : ∀ ψ ∈ D, P ψ = 0) : P = 0 :=
  ContinuousLinearMap.ext_on hD (fun ψ hψ => by simpa using h ψ hψ)

end YM001.Continuum

#print axioms YM001.Continuum.vacuum_correlation_bound
#print axioms YM001.Continuum.zperp_le
#print axioms YM001.Continuum.thermal_suppression
#print axioms YM001.Continuum.torus_vacuum_compat
#print axioms YM001.Continuum.torus_vacuum_close
#print axioms YM001.Continuum.floor_mesh_tendsto
#print axioms YM001.Continuum.iterated_limit_le
#print axioms YM001.Continuum.iterated_limit_nonneg
#print axioms YM001.Continuum.lemma53_error_vanishes
#print axioms YM001.Continuum.thermal_vanishes
#print axioms YM001.Continuum.laplace_gap
#print axioms YM001.Continuum.proj_zero_of_dense_span
