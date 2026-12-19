/-
YM_TONN_ formalization, YM-001 — Scaling window: concentration vs. nontrivial scaling (2026-12-19).
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Source of the statements: owner-supplied analysis "Spektrale Konzentration vs. nichttriviale Skalierung" (2026-12-19),
Lemma 1, Satz 1, Satz 2 (2⇒3); checked by hand, formalized here. Normalized spectrum `r j = μ (j+1) / μ 0 ∈ [0,1]`,
excited weight `A(L) = Σ r_j^L`, spectral weights `w` of a vector `v ⊥ Ω` (Σ w = 1).

Content (namespace `YM001.YM_TONN_ScalingWindow`):
* `YM_TONN_corr_le_rpow` (Satz 1 core): Σ w_j r_j^n ≤ A(L)^{n/L}. Concentration (small A at L) caps every
  correlation at time n by A(L)^{n/L}.
* `YM_TONN_sq_sum_le` : Σ a_j² ≤ (Σ a_j)² (gives A(2L) ≤ A(L)², the g-bound of Lemma 1).
* `YM_TONN_window_lower` (Satz 2, 2⇒3, continuum form): for a probability measure P on [0,1],
  ∫(1 − u^h) dP ≤ M h, h M < 1, t ≥ h ⇒ exp(−tM/(1−hM)) ≤ ∫ u^t dP  (Jensen).
* `YM_TONN_low_level_of_traces` (new bridge): A(L) ≥ c > 0, A(N) < η, N ≤ L ⇒ ∃ j, c/η ≤ r_j^{L−N}.
  Lower trace bound at the entry scale + trace control at a shorter time give a low-lying level (E₁ ≤ m₊).
-/
import Mathlib
import YM001.YM_TONN_EntryScale

open Real MeasureTheory Set unitInterval

namespace YM001.YM_TONN_ScalingWindow

/-- **Satz 1 core.** Every correlation `Σ w_j r_j^n` of a unit vector orthogonal to the vacuum is bounded by
`A(L)^{n/L}`, `A(L) = Σ r_j^L`. -/
theorem YM_TONN_corr_le_rpow (r w : ℕ → ℝ) (L n : ℕ) (hL : 0 < L)
    (hr : ∀ j, 0 ≤ r j) (hw : ∀ j, 0 ≤ w j) (hws : Summable w) (hw1 : ∑' j, w j = 1)
    (hs : Summable (fun j => r j ^ L)) :
    ∑' j, w j * r j ^ n ≤ (∑' j, r j ^ L) ^ ((n : ℝ) / L) := by
  set A := ∑' j, r j ^ L
  have hA : ∀ j, r j ^ L ≤ A := fun j => hs.le_tsum j (fun k _ => pow_nonneg (hr k) L)
  have hL' : (0 : ℝ) < L := by exact_mod_cast hL
  have key : ∀ j, r j ^ n ≤ A ^ ((n : ℝ) / L) := fun j => by
    have e : r j ^ n = (r j ^ L) ^ ((n : ℝ) / L) := by
      rw [← Real.rpow_natCast (r j) L, ← Real.rpow_mul (hr j), mul_div_cancel₀ _ hL'.ne', Real.rpow_natCast]
    rw [e]; exact Real.rpow_le_rpow (pow_nonneg (hr j) L) (hA j) (by positivity)
  have hsum : Summable (fun j => w j * r j ^ n) :=
    Summable.of_nonneg_of_le (fun j => mul_nonneg (hw j) (pow_nonneg (hr j) n))
      (fun j => mul_le_mul_of_nonneg_left (key j) (hw j)) (hws.mul_right _)
  calc ∑' j, w j * r j ^ n ≤ ∑' j, w j * A ^ ((n : ℝ) / L) :=
        hsum.tsum_le_tsum (fun j => mul_le_mul_of_nonneg_left (key j) (hw j)) (hws.mul_right _)
    _ = A ^ ((n : ℝ) / L) := by rw [tsum_mul_right, hw1, one_mul]

/-- `Σ a_j² ≤ (Σ a_j)²` for nonnegative summable `a` (Lemma 1: `A(2L) ≤ A(L)²`). -/
theorem YM_TONN_sq_sum_le (a : ℕ → ℝ) (ha : ∀ j, 0 ≤ a j) (hs : Summable a) :
    ∑' j, a j ^ 2 ≤ (∑' j, a j) ^ 2 := by
  have hle : ∀ j, a j ≤ ∑' k, a k := fun j => hs.le_tsum j (fun k _ => ha k)
  have hs2 : Summable (fun j => a j * ∑' k, a k) := hs.mul_right _
  calc ∑' j, a j ^ 2 ≤ ∑' j, a j * ∑' k, a k :=
        Summable.tsum_le_tsum (fun j => by rw [sq]; exact mul_le_mul_of_nonneg_left (hle j) (ha j))
          (Summable.of_nonneg_of_le (fun j => sq_nonneg _)
            (fun j => by rw [sq]; exact mul_le_mul_of_nonneg_left (hle j) (ha j)) hs2) hs2
    _ = (∑' j, a j) ^ 2 := by rw [tsum_mul_right, sq]

/-- **Satz 2 (2⇒3), continuum form.** A bounded Dirichlet energy `∫(1 − u^h) ≤ M h` forces the uniform
lower bound `exp(−tM/(1−hM)) ≤ ∫ u^t` at every physical time `t ≥ h` (Jensen for `x ↦ x^{t/h}`). -/
theorem YM_TONN_window_lower (P : ProbabilityMeasure I) (h M t : ℝ) (hh : 0 < h) (hM : 0 ≤ M)
    (hhM : h * M < 1) (ht : h ≤ t)
    (hE : ∫ u, (1 - (u : ℝ) ^ h) ∂(P : Measure I) ≤ M * h) :
    exp (-(t * M / (1 - h * M))) ≤ ∫ u, (u : ℝ) ^ t ∂(P : Measure I) := by
  have hbd : ∀ (s : ℝ), 0 ≤ s → ∀ u : I, 0 ≤ (u : ℝ) ^ s ∧ (u : ℝ) ^ s ≤ 1 := fun s hs u =>
    ⟨Real.rpow_nonneg u.2.1 s, Real.rpow_le_one u.2.1 u.2.2 hs⟩
  have hmeas : ∀ s : ℝ, Measurable (fun u : I => (u : ℝ) ^ s) := fun s =>
    (measurable_subtype_coe).pow_const s
  have hint : ∀ s : ℝ, 0 ≤ s → Integrable (fun u : I => (u : ℝ) ^ s) (P : Measure I) := fun s hs =>
    Integrable.of_bound (hmeas s).aestronglyMeasurable 1
      (Filter.Eventually.of_forall fun u => by
        rw [Real.norm_eq_abs, abs_of_nonneg (hbd s hs u).1]; exact (hbd s hs u).2)
  set p := t / h
  have hp : 1 ≤ p := by rw [le_div_iff₀ hh]; linarith
  -- Jensen: (∫ u^h)^p ≤ ∫ (u^h)^p = ∫ u^t
  have hJ : (∫ u, (u : ℝ) ^ h ∂(P : Measure I)) ^ p ≤ ∫ u, (u : ℝ) ^ t ∂(P : Measure I) := by
    have hc := (convexOn_rpow hp)
    have := hc.map_integral_le (μ := (P : Measure I)) (f := fun u : I => (u : ℝ) ^ h)
      ((continuous_id.rpow_const fun _ => Or.inr (by linarith)).continuousOn)
      isClosed_Ici (Filter.Eventually.of_forall fun u => (hbd h hh.le u).1) (hint h hh.le) ?_
    · have e : (fun u : I => ((u : ℝ) ^ h) ^ p) = fun u : I => (u : ℝ) ^ t := funext fun u => by
        rw [← Real.rpow_mul u.2.1, show h * p = t by simp only [p]; field_simp]
      simpa [Function.comp_def, e] using this
    · have e : (fun u : I => ((u : ℝ) ^ h) ^ p) = fun u : I => (u : ℝ) ^ t := funext fun u => by
        rw [← Real.rpow_mul u.2.1, show h * p = t by simp only [p]; field_simp]
      simpa [Function.comp_def, e] using hint t (by linarith)
  have hm : 1 - M * h ≤ ∫ u, (u : ℝ) ^ h ∂(P : Measure I) := by
    have : ∫ u, (1 - (u : ℝ) ^ h) ∂(P : Measure I) = 1 - ∫ u, (u : ℝ) ^ h ∂(P : Measure I) := by
      rw [integral_sub (integrable_const 1) (hint h hh.le)]; simp
    linarith
  have hx : 0 < 1 - h * M := by linarith
  -- (1 - hM)^p ≥ exp(-p hM/(1-hM)) = exp(-tM/(1-hM))
  have hlog : -(h * M / (1 - h * M)) ≤ log (1 - h * M) := by
    have := Real.log_le_sub_one_of_pos (show 0 < 1 / (1 - h * M) by positivity)
    rw [one_div, Real.log_inv] at this
    have e : (1 - h * M)⁻¹ - 1 = h * M / (1 - h * M) := by field_simp; ring
    linarith
  have hpow : exp (-(t * M / (1 - h * M))) ≤ (1 - h * M) ^ p := by
    rw [Real.rpow_def_of_pos hx]
    apply Real.exp_le_exp.2
    have e : t * M / (1 - h * M) = p * (h * M / (1 - h * M)) := by simp only [p]; field_simp
    rw [e]; nlinarith [hlog, show (0:ℝ) ≤ p by linarith]
  calc exp (-(t * M / (1 - h * M))) ≤ (1 - h * M) ^ p := hpow
    _ ≤ (∫ u, (u : ℝ) ^ h ∂(P : Measure I)) ^ p :=
        Real.rpow_le_rpow hx.le (by linarith) (by linarith)
    _ ≤ _ := hJ

/-- **Bridge (new).** A lower trace bound at length `L` and a strict upper trace bound at a shorter length
`N` force a low-lying level: some `r_j^{L−N} ≥ c/η`. -/
theorem YM_TONN_low_level_of_traces (r : ℕ → ℝ) (L N : ℕ) (hNL : N ≤ L) (c η : ℝ) (hc : 0 < c)
    (hr : ∀ j, 0 ≤ r j) (hsN : Summable (fun j => r j ^ N)) (hsL : Summable (fun j => r j ^ L))
    (hlow : c ≤ ∑' j, r j ^ L) (hup : ∑' j, r j ^ N < η) :
    ∃ j, c / η ≤ r j ^ (L - N) := by
  by_contra hcon
  push Not at hcon
  have hη : 0 < η := lt_of_le_of_lt (tsum_nonneg fun j => pow_nonneg (hr j) N) hup
  have hq : 0 < c / η := div_pos hc hη
  have hpt : ∀ j, r j ^ L ≤ r j ^ N * (c / η) := fun j => by
    rw [show L = N + (L - N) by omega, pow_add]
    exact mul_le_mul_of_nonneg_left (hcon j).le (pow_nonneg (hr j) N)
  have h1 : ∑' j, r j ^ L ≤ (∑' j, r j ^ N) * (c / η) := by
    rw [← tsum_mul_right]; exact hsL.tsum_le_tsum hpt (hsN.mul_right _)
  have h2 : (∑' j, r j ^ N) * (c / η) < η * (c / η) := mul_lt_mul_of_pos_right hup hq
  rw [mul_div_cancel₀ _ hη.ne'] at h2
  linarith

open YM001.YM_TONN_WeightedGrover YM001.YM_TONN_TransferGap YM001.YM_TONN_Continuum
  YM001.YM_TONN_EntryScale in
/-- **Sharp compatibility at the entry scale (any `Z` with a transfer family).** R3entry
`rectDefect Z (A1 L0) ≤ 1/160` gives, for the direction-0 transfer spectrum on the entry box,
excited weight `A(L0) ≤ 1/1279` (reuse: `YM_TONN_entry_forces_spectral`) and therefore every correlation of a
vector orthogonal to the vacuum at time `n` is at most `(1/1279)^{n/L0}`. -/
theorem YM_TONN_entry_compat (Z : Rect → ℝ) (hT : TransferFamily Z) (L0 : ℕ) (hL : 0 < L0)
    (hR3 : rectDefect Z (A1 (L0 : ℝ)) ≤ 1 / 160) :
    ∃ (μ : ℕ → ℝ) (c : ℝ), IsTransferFamily Z 0 (A1 (L0 : ℝ)) μ c ∧
      YM_TONN_excited μ L0 ≤ 1 / 1279 ∧
      ∀ (w : ℕ → ℝ), (∀ j, 0 ≤ w j) → Summable w → ∑' j, w j = 1 → ∀ n : ℕ,
        ∑' j, w j * (μ (j + 1) / μ 0) ^ n ≤ (1 / 1279 : ℝ) ^ ((n : ℝ) / L0) := by
  obtain ⟨μ, c, f⟩ := hT 0 _ (YM_TONN_pnr_A1 L0 hL)
  have sp := YM_TONN_spec_of_family Z 0 _ μ c L0 f rfl hL
  obtain ⟨-, hnn, hmax, h0, hs1, hs2, -, hZ1, hZ2, -⟩ := sp
  have hd1 : log (1 + YM_TONN_excited μ L0) ≤ dirDefect Z 0 (A1 (L0 : ℝ)) := by
    have := (YM001.YM_TONN_EntrySpectral.YM_TONN_purity_two_sided μ L0 hnn hmax h0 hs1 hs2).1
    rw [YM_TONN_dirDefect_eq, hZ1, hZ2]; unfold YM_TONN_excited; linarith
  have nn : ∀ (i : Fin 4) (R : Rect), PosNatRect R → 0 ≤ dirDefect Z i R := fun i R hR => by
    obtain ⟨μ', c', f'⟩ := hT i R hR
    obtain ⟨a, b, cc, d, ha, hb, hc, hd, rfl⟩ := hR
    have hside : side i (⟨a, b, cc, d⟩ : Rect) = ((match i.val with | 0 => a | 1 => b | 2 => cc | _ => d : ℕ) : ℝ) := by
      fin_cases i <;> rfl
    have hpos : 0 < (match i.val with | 0 => a | 1 => b | 2 => cc | _ => d : ℕ) := by
      fin_cases i <;> assumption
    exact (YM_TONN_spectral_defect Z i _ ⟨μ', _, c', YM_TONN_spec_of_family Z i _ μ' c' _ f' hside hpos⟩).1
  have hpath := YM_TONN_rectDefect_path1234 Z (A1 (L0 : ℝ))
  have e2 : doubleA (A1 (L0 : ℝ)) = A2 L0 := by simp [doubleA, A1, A2]
  have e3 : doubleB (A2 (L0 : ℝ)) = A3 L0 := by simp [doubleB, A2, A3]
  have e4 : doubleC (A3 (L0 : ℝ)) = A4 L0 := by simp [doubleC, A3, A4]
  rw [e2, e3, e4] at hpath
  have hA := YM001.YM_TONN_EntrySpectral.YM_TONN_entry_forces_spectral _ _ _ _ _
    (excited_nonneg μ L0 hnn h0) hd1 (nn 1 _ (YM_TONN_pnr_A2 L0 hL)) (nn 2 _ (YM_TONN_pnr_A3 L0 hL))
    (nn 3 _ (YM_TONN_pnr_A4 L0 hL)) (by rw [← hpath]; exact hR3)
  refine ⟨μ, c, f, hA, fun w hw hws hw1 n => ?_⟩
  have hr : ∀ j, 0 ≤ μ (j + 1) / μ 0 := fun j => div_nonneg (hnn _) h0.le
  have hsr : Summable (fun j => (μ (j + 1) / μ 0) ^ L0) := by
    have := ((summable_nat_add_iff 1).mpr hs1).div_const (μ 0 ^ L0)
    simpa [div_pow] using this
  calc ∑' j, w j * (μ (j + 1) / μ 0) ^ n ≤ (∑' j, (μ (j + 1) / μ 0) ^ L0) ^ ((n : ℝ) / L0) :=
        YM_TONN_corr_le_rpow _ w L0 n hL hr hw hws hw1 hsr
    _ ≤ (1 / 1279 : ℝ) ^ ((n : ℝ) / L0) :=
        Real.rpow_le_rpow (tsum_nonneg fun j => pow_nonneg (hr j) _) hA (by positivity)

end YM001.YM_TONN_ScalingWindow
