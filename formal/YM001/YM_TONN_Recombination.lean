/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.Recombination).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# D290 — summable renormalized scale YM_TONN_recombination (owner proposal)

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude ·
Formal Verification: Lean 4

Abstract part of the owner's O-4 route, certified without extra axioms:

* `YM_TONN_spectral_decay`     — spectral support in `[m, ∞)` ⇒ `C(τ+s) ≤ e^{-ms} C(τ)`;
* `YM_TONN_eps_sum_lt`         — `Σ_{j≥1} (exp((1/75)(15/32)^{2^{j-1}}) − 1) < 0.012` (D285 sequence);
* `YM_TONN_recombination`      — marked estimate `|C_{j+1} − C_j| ≤ K ε_j` with summable `ε` ⇒ the correlators
                          converge, the limit is nonnegative and keeps the decay bound;
* `YM_TONN_marked_not_from_gap` — NEGATIVE CONTROL: uniform spectral gap `≥ m` at every cutoff together with
                          summable thermal weights does NOT imply convergence of the correlators.

The marked estimate itself (between successive cutoffs, "actual Wilson block transformations") is a
HYPOTHESIS of `YM_TONN_recombination`; `YM_TONN_marked_not_from_gap` shows it does not follow from per-cutoff
spectral data, i.e. from the D285 outputs alone.
-/

open Real Filter Topology MeasureTheory Set

namespace YM001.YM_TONN_Recombination

/-- Spectral support in `[m, ∞)` gives the semigroup decay of the Laplace transform. -/
theorem YM_TONN_spectral_decay (μ : Measure ℝ) [IsFiniteMeasure μ] (m : ℝ) (hm : 0 ≤ m)
    (hsupp : μ (Iio m) = 0) (τ s : ℝ) (hτ : 0 ≤ τ) (hs : 0 ≤ s) :
    ∫ E, exp (-((τ + s) * E)) ∂μ ≤ exp (-(m * s)) * ∫ E, exp (-(τ * E)) ∂μ := by
  have hae : ∀ᵐ E ∂μ, m ≤ E := by
    have hset : {a : ℝ | ¬ m ≤ a} = Iio m := by ext; simp
    rw [ae_iff, hset]; exact hsupp
  have hb : ∀ t, 0 ≤ t → ∀ᵐ E ∂μ, ‖exp (-(t * E))‖ ≤ 1 := fun t ht => hae.mono fun E hE => by
    rw [Real.norm_eq_abs, abs_of_pos (exp_pos _), exp_le_one_iff]
    have : 0 ≤ E := hm.trans hE
    nlinarith
  have hint : ∀ t, 0 ≤ t → Integrable (fun E => exp (-(t * E))) μ := fun t ht =>
    Integrable.of_bound (by fun_prop) 1 (hb t ht)
  rw [← integral_const_mul]
  refine integral_mono_ae (hint _ (by linarith)) ((hint τ hτ).const_mul _) ?_
  filter_upwards [hae] with E hE
  rw [← exp_add]
  exact exp_le_exp.mpr (by nlinarith)

/-- The D285/D288 thermal sequence `ε_j = exp((1/75) q^{2^j}) − 1`, `q = 15/32`
(owner's `ε_{j+1}`; the owner's sum starts at `j = 1` with exponent `2^{j-1}`). -/
noncomputable def eps (j : ℕ) : ℝ := exp ((1 / 75) * (15 / 32 : ℝ) ^ (2 ^ j)) - 1

lemma YM_TONN_exp_sub_one_le (x : ℝ) (hx : 0 ≤ x) : exp x - 1 ≤ x * exp x := by
  have h := add_one_le_exp (-x)
  have he := exp_pos x
  have : exp (-x) * exp x = 1 := by rw [← exp_add]; simp
  nlinarith

lemma YM_TONN_eps_nonneg (j : ℕ) : 0 ≤ eps j := by
  unfold eps
  have := add_one_le_exp ((1 / 75) * (15 / 32 : ℝ) ^ (2 ^ j))
  have : 0 ≤ (1 / 75) * (15 / 32 : ℝ) ^ (2 ^ j) := by positivity
  linarith

lemma YM_TONN_eps_le (j : ℕ) : eps j ≤ exp (1 / 75) / 75 * (15 / 32 : ℝ) ^ (j + 1) := by
  unfold eps
  set x := (1 / 75) * (15 / 32 : ℝ) ^ (2 ^ j)
  have hq : (15 / 32 : ℝ) ^ (2 ^ j) ≤ (15 / 32 : ℝ) ^ (j + 1) :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.lt_two_pow_self)
  have hq1 : (15 / 32 : ℝ) ^ (2 ^ j) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hx0 : 0 ≤ x := by positivity
  have hx1 : x ≤ 1 / 75 := by simp only [x]; nlinarith
  have h1 := YM_TONN_exp_sub_one_le x hx0
  have h2 : exp x ≤ exp (1 / 75) := exp_le_exp.mpr hx1
  have h3 : x * exp x ≤ x * exp (1 / 75) := mul_le_mul_of_nonneg_left h2 hx0
  have h4 : x * exp (1 / 75) ≤ exp (1 / 75) / 75 * (15 / 32 : ℝ) ^ (j + 1) := by
    simp only [x]
    have := exp_pos (1 / 75 : ℝ)
    nlinarith
  linarith

lemma YM_TONN_eps_summable : Summable eps := by
  refine Summable.of_nonneg_of_le YM_TONN_eps_nonneg YM_TONN_eps_le ?_
  have := (summable_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 15 / 32) (by norm_num)).mul_left
    (exp (1 / 75) / 75 * (15 / 32))
  exact this.congr fun j => by ring

/-- `Σ_j ε_j ≤ e^{1/75}/75 · 15/17 < 0.012` (owner's bound). -/
theorem YM_TONN_eps_sum_lt : ∑' j, eps j ≤ exp (1 / 75) / 75 * (15 / 17) ∧
    exp (1 / 75) / 75 * (15 / 17 : ℝ) < 0.012 := by
  have hg : HasSum (fun j : ℕ => exp (1 / 75) / 75 * ((15 / 32 : ℝ) * (15 / 32 : ℝ) ^ j))
      (exp (1 / 75) / 75 * ((15 / 32) * (1 - 15 / 32)⁻¹)) :=
    ((hasSum_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left (15 / 32)).mul_left _
  have hs : ∑' j, eps j ≤ exp (1 / 75) / 75 * ((15 / 32) * (1 - 15 / 32)⁻¹) :=
    hasSum_le (fun j => by have h := YM_TONN_eps_le j; rw [pow_succ'] at h; exact h) YM_TONN_eps_summable.hasSum hg
  refine ⟨by convert hs using 2; norm_num, ?_⟩
  -- exp(1/75) ≤ 75/74 from exp(-x) ≥ 1 - x
  have h := add_one_le_exp (-(1 / 75 : ℝ))
  have he : exp (-(1 / 75 : ℝ)) * exp (1 / 75) = 1 := by rw [← exp_add]; simp
  have hp := exp_pos (1 / 75 : ℝ)
  have : exp (1 / 75 : ℝ) ≤ 75 / 74 := by nlinarith
  nlinarith

/-- **Recombination.** If the marked estimate holds with a summable sequence, the correlators
converge; the limit is nonnegative and keeps the spectral decay bound `C(τ+s) ≤ e^{-ms} C(τ)`.
The marked estimate `hrec` is a HYPOTHESIS (not derived here). -/
theorem YM_TONN_recombination (C : ℕ → ℝ → ℝ) (ε : ℕ → ℝ) (K : ℝ → ℝ) (m : ℝ)
    (hε : Summable ε) (hrec : ∀ τ, 0 ≤ τ → ∀ j, |C (j + 1) τ - C j τ| ≤ K τ * ε j)
    (hpos : ∀ j τ, 0 ≤ τ → 0 ≤ C j τ)
    (hdec : ∀ j τ s, 0 ≤ τ → 0 ≤ s → C j (τ + s) ≤ exp (-(m * s)) * C j τ) :
    ∃ Cl : ℝ → ℝ, (∀ τ, 0 ≤ τ → Tendsto (fun j => C j τ) atTop (𝓝 (Cl τ))) ∧
      (∀ τ, 0 ≤ τ → 0 ≤ Cl τ) ∧
      ∀ τ s, 0 ≤ τ → 0 ≤ s → Cl (τ + s) ≤ exp (-(m * s)) * Cl τ := by
  have hconv : ∀ τ, 0 ≤ τ → ∃ L, Tendsto (fun j => C j τ) atTop (𝓝 L) := fun τ hτ =>
    cauchySeq_tendsto_of_complete (cauchySeq_of_dist_le_of_summable (fun j => K τ * ε j)
      (fun j => by rw [Real.dist_eq, abs_sub_comm]; exact hrec τ hτ j) (hε.mul_left _))
  classical
  refine ⟨fun τ => if h : 0 ≤ τ then (hconv τ h).choose else 0, fun τ hτ => ?_, fun τ hτ => ?_,
    fun τ s hτ hs => ?_⟩
  · simpa [hτ] using (hconv τ hτ).choose_spec
  · simp only [hτ, dite_true]
    exact ge_of_tendsto (hconv τ hτ).choose_spec (Eventually.of_forall fun j => hpos j τ hτ)
  · have hτs : 0 ≤ τ + s := by linarith
    simp only [hτ, hτs, dite_true]
    exact le_of_tendsto_of_tendsto (hconv _ hτs).choose_spec
      ((hconv τ hτ).choose_spec.const_mul _) (Eventually.of_forall fun j => hdec j τ s hτ hs)

/-- **Negative control (H3 falsified).** Per-cutoff data of the D285 type — spectral support in
`[m, ∞)` at every cutoff `j` and summable thermal weights `e^{-E_j 2^j}` — do not force the
correlators to converge: `E_j` alternates between `m` and `2m`, `C_j(1) = e^{-E_j}`.
So the marked estimate needs input relating successive cutoffs (renormalization along the
Wilson trajectory); it is not a consequence of the per-lattice gap and thermal bounds. -/
theorem YM_TONN_marked_not_from_gap (m : ℝ) (hm : 0 < m) :
    let E : ℕ → ℝ := fun j => if Even j then m else 2 * m
    (∀ j, m ≤ E j) ∧ Summable (fun j : ℕ => exp (-(E j * 2 ^ j))) ∧
      ¬ ∃ L, Tendsto (fun j => exp (-(E j * 1))) atTop (𝓝 L) := by
  intro E
  have hE : ∀ j, m ≤ E j := fun j => by
    simp only [E]; split_ifs <;> linarith
  refine ⟨hE, ?_, ?_⟩
  · refine Summable.of_nonneg_of_le (fun j => (exp_pos _).le) (fun j => ?_)
      (summable_geometric_of_lt_one (exp_pos (-m)).le (Real.exp_lt_one_iff.mpr (by linarith)))
    rw [← exp_nat_mul]
    apply exp_le_exp.mpr
    have h2 : (j : ℝ) ≤ 2 ^ j := by exact_mod_cast (Nat.lt_two_pow_self).le
    have := hE j
    nlinarith [mul_le_mul this h2 (by positivity) (by linarith)]
  · rintro ⟨L, hL⟩
    have hev : Tendsto (fun k => exp (-(E (2 * k) * 1))) atTop (𝓝 L) :=
      hL.comp (tendsto_atTop_atTop.mpr fun b => ⟨b, fun k hk => by omega⟩)
    have hod : Tendsto (fun k => exp (-(E (2 * k + 1) * 1))) atTop (𝓝 L) :=
      hL.comp (tendsto_atTop_atTop.mpr fun b => ⟨b, fun k hk => by omega⟩)
    have h1 : ∀ k, exp (-(E (2 * k) * 1)) = exp (-m) := fun k => by
      simp [E]
    have h2 : ∀ k, exp (-(E (2 * k + 1) * 1)) = exp (-(2 * m)) := fun k => by
      simp [E]
    simp only [h1] at hev
    simp only [h2] at hod
    have := tendsto_nhds_unique (tendsto_const_nhds) hev
    have := tendsto_nhds_unique (tendsto_const_nhds) hod
    have heq : exp (-m) = exp (-(2 * m)) := by linarith
    have := exp_injective heq
    linarith

end YM001.YM_TONN_Recombination

#print axioms YM001.YM_TONN_Recombination.YM_TONN_spectral_decay
#print axioms YM001.YM_TONN_Recombination.YM_TONN_eps_sum_lt
#print axioms YM001.YM_TONN_Recombination.YM_TONN_recombination
#print axioms YM001.YM_TONN_Recombination.YM_TONN_marked_not_from_gap
