/-
YM_TONN_ formalization, YM-001 — Intermediate-value trajectory construction (2026-12-19).
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Content (namespace `YM001.YM_TONN_IVTTrajectory`):
* `YM_TONN_logZ_continuous` : β ↦ logZ η rt β n is continuous (concrete Wilson partition integral, dominated
  convergence; |action| ≤ B from `IsRep.abs_le`).
* `YM_TONN_rectDefect_continuous` : β ↦ rectDefect (WilsonZ η rt β) R is continuous for every box R.
* `YM_TONN_ivt_beta` : rectDefect = 0 at β = 0 (`YM_TONN_R3entry_beta_zero`) and ≥ δ at some βt ≥ 0
  ⇒ some β ∈ [0, βt] with rectDefect = δ exactly.
* `YM_TONN_ivt_trajectory` : per-L top endpoint (E1, for each L separately — no uniformity in L needed)
  ⇒ a trajectory β(L) with rectDefect(β(L), A1 L) = δ for all L ≥ 1.
* `YM_TONN_ivt_beta_unbounded` : if, for each bound B, sup_{β∈[0,B]} rectDefect(β, A1 L) < δ eventually in L
  (fixed-β large-volume decay, uniform on compacts), then β(L) → ∞.
* `YM_TONN_wilson_ivt_joint` : the trajectory with a = ℓ0/(L+1), L0 = L+1 inserted into
  `YM_TONN_wilson_posTime_gap_joint` (unconditional subsequence limits, gap) and EntryScale (excited weight).
-/
import Mathlib
import YM001.YM_TONN_ScalingWindow

open MeasureTheory Real Filter Topology Set

namespace YM001.YM_TONN_IVTTrajectory

open YM001.YM_TONN_WilsonHT YM001.YM_TONN_WilsonBounded YM001.YM_TONN_WilsonZ
  YM001.YM_TONN_WeightedGrover YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice
  YM001.YM_TONN_WilsonGauge YM001.YM_TONN_Continuum YM001.YM_TONN_TransferGap

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

theorem YM_TONN_logZ_continuous {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] (H : IsRep rt ιr) (n : Fin 4 → ℕ) [∀ μ, NeZero (n μ)] :
    Continuous fun β => logZ η rt β n := by
  set μP := Measure.pi fun _ : Site n × Fin 4 => η
  have hrt := H.meas_rt
  have hact : Measurable (action rt : (Site n × Fin 4 → G) → ℝ) := by
    unfold action plaq
    refine Finset.measurable_sum _ fun x _ => Finset.measurable_sum _ fun μ _ =>
      Finset.measurable_sum _ fun ν _ => ?_
    split_ifs
    · exact measurable_const
    · exact (hrt.comp (by fun_prop)).div_const _
  set B : ℝ := ∑ _x : Site n, ∑ _μ : Fin 4, ∑ _ν : Fin 4, (m : ℝ)
  have hB : ∀ U, |action rt U| ≤ B := fun U => by
    unfold action
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun x _ => ?_)
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun μ _ => ?_)
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun ν _ => ?_)
    split_ifs
    · simp
    · have := H.abs_le (plaq U x μ ν)
      have hm : (0 : ℝ) ≤ m := by positivity
      rw [abs_div, abs_two]
      have h2 : |rt (plaq U x μ ν)| / 2 ≤ (m : ℝ) / 2 := div_le_div_of_nonneg_right this (by norm_num)
      exact h2.trans (half_le_self hm)
  have hB0 : 0 ≤ B := (abs_nonneg _).trans (hB fun _ => 1)
  have hint : ∀ β : ℝ, Integrable (fun U => exp (β * action rt U)) μP := fun β =>
    Integrable.of_bound ((measurable_const.mul hact).exp).aestronglyMeasurable (exp (|β| * B))
      (Eventually.of_forall fun U => by
        rw [Real.norm_eq_abs, abs_of_nonneg (exp_pos _).le]
        refine exp_le_exp.2 ((le_abs_self _).trans ?_)
        rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hB U) (abs_nonneg _))
  have hcont : Continuous fun β : ℝ => ∫ U, exp (β * action rt U) ∂μP := by
    rw [continuous_iff_continuousAt]; intro β0
    refine continuousAt_of_dominated (bound := fun _ => exp ((|β0| + 1) * B))
      (Eventually.of_forall fun β => (hint β).aestronglyMeasurable) ?_ (integrable_const _)
      (Eventually.of_forall fun U => by fun_prop)
    filter_upwards [Metric.ball_mem_nhds β0 one_pos] with β hβ
    refine Eventually.of_forall fun U => ?_
    rw [Real.norm_eq_abs, abs_of_nonneg (exp_pos _).le]
    refine exp_le_exp.2 ((le_abs_self _).trans ?_)
    rw [abs_mul]
    have h1 : |β| ≤ |β0| + 1 := by
      have := Metric.mem_ball.1 hβ; rw [Real.dist_eq] at this
      have := abs_sub_abs_le_abs_sub β β0; linarith
    exact mul_le_mul h1 (hB U) (abs_nonneg _) (by positivity)
  unfold logZ
  exact hcont.log fun β => (integral_exp_pos (hint β)).ne'

theorem YM_TONN_wilsonZ_continuous {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] (H : IsRep rt ιr) (R : Rect) :
    Continuous fun β => WilsonZ η rt β R := by
  unfold WilsonZ
  split_ifs with h
  · haveI : ∀ μ, NeZero (nR R μ) := fun μ => ⟨(h μ).ne'⟩
    exact YM_TONN_logZ_continuous η H (nR R)
  · exact continuous_const

theorem YM_TONN_rectDefect_continuous {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] (H : IsRep rt ιr) (R : Rect) :
    Continuous fun β => rectDefect (WilsonZ η rt β) R := by
  unfold rectDefect
  exact (continuous_const.mul (YM_TONN_wilsonZ_continuous η H R)).sub
    (YM_TONN_wilsonZ_continuous η H _)

/-- **Intermediate value step.** -/
theorem YM_TONN_ivt_beta {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] (H : IsRep rt ιr) (R : Rect) (δ βt : ℝ)
    (hδ : 0 ≤ δ) (hβt : 0 ≤ βt) (htop : δ ≤ rectDefect (WilsonZ η rt βt) R) :
    ∃ β ∈ Icc 0 βt, rectDefect (WilsonZ η rt β) R = δ := by
  have h0 := YM001.YM_TONN_JointLimit.YM_TONN_R3entry_beta_zero η rt R
  have := intermediate_value_Icc hβt (YM_TONN_rectDefect_continuous η H R).continuousOn
    (show δ ∈ Icc (rectDefect (WilsonZ η rt 0) R) (rectDefect (WilsonZ η rt βt) R) from
      ⟨by rw [h0]; exact hδ, htop⟩)
  obtain ⟨β, hβ, e⟩ := this
  exact ⟨β, hβ, e⟩

/-- **Trajectory.** A top endpoint for each `L` separately gives `β(L)` with defect exactly `δ`. -/
theorem YM_TONN_ivt_trajectory {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] (H : IsRep rt ιr) (δ : ℝ) (hδ : 0 ≤ δ)
    (hE1 : ∀ L : ℕ, ∃ βt, 0 ≤ βt ∧ δ ≤ rectDefect (WilsonZ η rt βt) (A1 ((L + 1 : ℕ) : ℝ))) :
    ∃ β : ℕ → ℝ, ∀ L, 0 ≤ β L ∧ rectDefect (WilsonZ η rt (β L)) (A1 ((L + 1 : ℕ) : ℝ)) = δ := by
  choose βt hβt htop using hE1
  have := fun L => YM_TONN_ivt_beta η H _ δ (βt L) hδ (hβt L) (htop L)
  choose β hβ e using this
  exact ⟨β, fun L => ⟨(hβ L).1, e L⟩⟩

/-- **β(L) → ∞** from fixed-β large-volume decay, uniform on compact β-intervals. -/
theorem YM_TONN_ivt_beta_unbounded {rt : G → ℝ} (η : Measure G) (δ : ℝ) (β : ℕ → ℝ)
    (hβ : ∀ L, rectDefect (WilsonZ η rt (β L)) (A1 ((L + 1 : ℕ) : ℝ)) = δ)
    (hE2 : ∀ B : ℝ, ∀ᶠ L in atTop, ∀ b ∈ Icc 0 B, rectDefect (WilsonZ η rt b) (A1 ((L + 1 : ℕ) : ℝ)) < δ)
    (hpos : ∀ L, 0 ≤ β L) : Tendsto β atTop atTop := by
  rw [tendsto_atTop]; intro B
  filter_upwards [hE2 (max B 0)] with L hL
  by_contra hc; push Not at hc
  have := hL (β L) ⟨hpos L, hc.le.trans (le_max_left _ _)⟩
  rw [hβ L] at this; exact lt_irrefl _ this

/-- **Joint construction on the IVT trajectory.** With `a = ℓ0/(L+1)` and `L0 = L+1` (so `a·L0 = ℓ0`):
subsequential continuum limits of all correlators with the gap, R3entry, and the uniform excited weight. -/
theorem YM_TONN_wilson_ivt_joint {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (H : IsRep rt ιr)
    (δ : ℝ) (hδ0 : 0 < δ) (hδ : δ < 1 / 160) (ℓ0 : ℝ) (hℓ0 : 0 < ℓ0)
    (hE1 : ∀ L : ℕ, ∃ βt, 0 ≤ βt ∧ δ ≤ rectDefect (WilsonZ η rt βt) (A1 ((L + 1 : ℕ) : ℝ)))
    {Ob : Type*} [Countable Ob]
    (O : (β : ℕ → ℝ) → (F : Ob) → (N p : ℕ) →
      (Spa (n := nS (2 ^ (jSc (fun N => ℓ0 / ((N + 1 : ℕ) : ℝ)) (fun N _ => N + 1) N p + 1) * (N + 1))) 0 → G) → ℝ)
    (hOm : ∀ β F N p, Measurable (O β F N p)) (Mo : Ob → ℝ) (hOb : ∀ β F N p x, |O β F N p x| ≤ Mo F) :
    ∃ β : ℕ → ℝ, (∀ L, 0 ≤ β L ∧ rectDefect (WilsonZ η rt (β L)) (A1 ((L + 1 : ℕ) : ℝ)) = δ) ∧
      (∀ L, ∃ (i : Fin 4) (R : Rect) (μ : ℕ → ℝ) (c : ℝ), PosNatRect R ∧ side i R = (L + 1 : ℕ) ∧
        IsTransferFamily (WilsonZ η rt (β L)) i R μ c ∧
        exp (δ / 30) - 1 ≤ YM001.YM_TONN_EntryScale.YM_TONN_excited μ (L + 1)) ∧
      ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ ∃ φ : ℕ → ℕ → ℕ, (∀ k, StrictMono (φ k)) ∧
      ∃ (Pb : Ob → ProbabilityMeasure unitInterval) (wb : Ob → ℝ), ∀ F, 0 ≤ wb F ∧ wb F ≤ Mo F ^ 2 ∧
        (∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop,
          |Wcorr η rt (β (φ k n)) (2 ^ (jSc (fun N => ℓ0 / ((N + 1 : ℕ) : ℝ)) (fun N _ => N + 1) (φ k n) (ψ k) + 1)
              * (φ k n + 1)) (O β F (φ k n) (ψ k)) ⌊(0 : ℝ) / (ℓ0 / ((φ k n + 1 : ℕ) : ℝ))⌋₊ - wb F| < ε) ∧
        ∀ t, 0 < t → (∫ u, (u : ℝ) ^ t ∂(Pb F : Measure unitInterval)) ≤ exp (-(log (32 / 15) / ℓ0 * t)) ∧
          ∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop,
            |Wcorr η rt (β (φ k n)) (2 ^ (jSc (fun N => ℓ0 / ((N + 1 : ℕ) : ℝ)) (fun N _ => N + 1) (φ k n) (ψ k) + 1)
                * (φ k n + 1)) (O β F (φ k n) (ψ k)) ⌊t / (ℓ0 / ((φ k n + 1 : ℕ) : ℝ))⌋₊ -
              wb F * ∫ u, (u : ℝ) ^ t ∂(Pb F : Measure unitInterval)| < ε := by
  obtain ⟨β, hβ⟩ := YM_TONN_ivt_trajectory η H δ hδ0.le hE1
  refine ⟨β, hβ, fun L => ?_, ?_⟩
  · exact YM001.YM_TONN_EntryScale.YM_TONN_excited_of_lower_family _
      (YM_TONN_transferFamily_wilson η (hβ L).1 H) (L + 1) (Nat.succ_pos L) δ (hβ L).2.ge
  · have ha : ∀ N, 0 < ℓ0 / ((N + 1 : ℕ) : ℝ) := fun N => div_pos hℓ0 (by positivity)
    have ha0 : Tendsto (fun N => ℓ0 / ((N + 1 : ℕ) : ℝ)) atTop (𝓝 0) := by
      have : Tendsto (fun N : ℕ => ((N + 1 : ℕ) : ℝ)) atTop atTop :=
        tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat 1)
      exact this.const_div_atTop ℓ0
    haveI : ∀ N p : ℕ, NeZero ((fun N (_ : ℕ) => N + 1) N p) := fun N _ => ⟨Nat.succ_ne_zero N⟩
    exact YM001.YM_TONN_JointLimit.YM_TONN_wilson_posTime_gap_joint η H (fun N _ => β N)
      (fun N _ => (hβ N).1) _ ha ha0 (fun N _ => N + 1) ℓ0
      (fun N _ => by
        show ℓ0 / ((N + 1 : ℕ) : ℝ) * ((N + 1 : ℕ) : ℝ) ≤ ℓ0
        rw [div_mul_cancel₀ _ (by positivity)])
      (fun _ => Eventually.of_forall fun N => by rw [(hβ N).2]; exact hδ)
      (O β) (hOm β) Mo (hOb β)

open YM001.YM_TONN_EntryScale in
/-- **Excited weight ⇒ defect.** For any `Z` with a transfer family: an excited weight `≥ κ` in direction 0
on the entry box forces `rectDefect ≥ 8 log(1+κ)` (other directions contribute `≥ 0`). -/
theorem YM_TONN_rectDefect_ge_of_excited (Z : Rect → ℝ) (hT : TransferFamily Z) (L0 : ℕ) (hL : 0 < L0)
    (κ : ℝ) (hκ : 0 ≤ κ) (μ : ℕ → ℝ) (c : ℝ) (f : IsTransferFamily Z 0 (A1 (L0 : ℝ)) μ c)
    (hA : κ ≤ YM_TONN_excited μ L0) : 8 * log (1 + κ) ≤ rectDefect Z (A1 (L0 : ℝ)) := by
  have sp := YM_TONN_spec_of_family Z 0 _ μ c L0 f rfl hL
  obtain ⟨-, hnn, hmax, h0, hs1, hs2, -, hZ1, hZ2, -⟩ := sp
  have hd1 : log (1 + YM_TONN_excited μ L0) ≤ dirDefect Z 0 (A1 (L0 : ℝ)) := by
    have := (YM001.YM_TONN_EntrySpectral.YM_TONN_purity_two_sided μ L0 hnn hmax h0 hs1 hs2).1
    rw [YM_TONN_dirDefect_eq, hZ1, hZ2]; unfold YM_TONN_excited; linarith
  have nn : ∀ (i : Fin 4) (R : Rect), PosNatRect R → 0 ≤ dirDefect Z i R := fun i R hR => by
    obtain ⟨μ', c', f'⟩ := hT i R hR
    obtain ⟨a, b, cc, d, ha, hb, hc, hd, rfl⟩ := hR
    have hside : side i (⟨a, b, cc, d⟩ : Rect) =
        ((match i.val with | 0 => a | 1 => b | 2 => cc | _ => d : ℕ) : ℝ) := by fin_cases i <;> rfl
    have hpos : 0 < (match i.val with | 0 => a | 1 => b | 2 => cc | _ => d : ℕ) := by
      fin_cases i <;> assumption
    exact (YM_TONN_spectral_defect Z i _ ⟨μ', _, c', YM_TONN_spec_of_family Z i _ μ' c' _ f' hside hpos⟩).1
  have hpath := YM_TONN_rectDefect_path1234 Z (A1 (L0 : ℝ))
  have e2 : doubleA (A1 (L0 : ℝ)) = A2 L0 := by simp [doubleA, A1, A2]
  have e3 : doubleB (A2 (L0 : ℝ)) = A3 L0 := by simp [doubleB, A2, A3]
  have e4 : doubleC (A3 (L0 : ℝ)) = A4 L0 := by simp [doubleC, A3, A4]
  rw [e2, e3, e4] at hpath
  have hlog : log (1 + κ) ≤ log (1 + YM_TONN_excited μ L0) := log_le_log (by linarith) (by linarith)
  have := nn 1 _ (YM001.YM_TONN_TransferGap.YM_TONN_pnr_A2 L0 hL)
  have := nn 2 _ (YM001.YM_TONN_TransferGap.YM_TONN_pnr_A3 L0 hL)
  have := nn 3 _ (YM001.YM_TONN_TransferGap.YM_TONN_pnr_A4 L0 hL)
  rw [hpath]; linarith

/-- `8 log(16/15) ≥ 1/2`: an excited weight `1/15` (one centre twist ratio `≤ 1/2`, SU(2)) crosses every `δ ≤ 1/2`. -/
lemma YM_TONN_eight_log_ge : (1 : ℝ) / 2 ≤ 8 * log (1 + 1 / 15) := by
  have := Real.one_sub_inv_le_log_of_pos (show (0 : ℝ) < 1 + 1 / 15 by norm_num)
  norm_num at this ⊢; linarith

/-- **E1 from a per-L excited-weight bound.** If for every `L` some `βt ≥ 0` has excited weight `≥ 1/15` in
direction 0 on the entry box, the IVT trajectory exists for every `δ ∈ (0, 1/2]` (in particular `δ < 1/160`). -/
theorem YM_TONN_ivt_trajectory_of_excited {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (H : IsRep rt ιr)
    (δ : ℝ) (hδ : 0 ≤ δ) (hδ2 : δ ≤ 1 / 2)
    (hsec : ∀ L : ℕ, ∃ βt, 0 ≤ βt ∧ ∃ (μ : ℕ → ℝ) (c : ℝ),
      IsTransferFamily (WilsonZ η rt βt) 0 (A1 ((L + 1 : ℕ) : ℝ)) μ c ∧
      1 / 15 ≤ YM001.YM_TONN_EntryScale.YM_TONN_excited μ (L + 1)) :
    ∃ β : ℕ → ℝ, ∀ L, 0 ≤ β L ∧ rectDefect (WilsonZ η rt (β L)) (A1 ((L + 1 : ℕ) : ℝ)) = δ := by
  refine YM_TONN_ivt_trajectory η H δ hδ fun L => ?_
  obtain ⟨βt, hβt, μ, c, f, hA⟩ := hsec L
  refine ⟨βt, hβt, ?_⟩
  have := YM_TONN_rectDefect_ge_of_excited _ (YM_TONN_transferFamily_wilson η hβt H) (L + 1)
    (Nat.succ_pos L) (1 / 15) (by norm_num) μ c f hA
  linarith [YM_TONN_eight_log_ge]

end YM001.YM_TONN_IVTTrajectory
