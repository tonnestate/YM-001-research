/-
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Gemeinsame Konvergenz und Nichttrivialitäts-Reduktion (YM-001, 2026-12-19).

* `YM_TONN_joint_posTime_limit`: für eine abzählbare Familie von Spektraldaten (P n i, w n i) eine
  gemeinsame Teilfolge, längs derer alle Positivzeit-Laplace-Transformierten konvergieren. Statt eines
  Diagonalarguments von Hand: Kompaktheit und Metrisierbarkeit des abzählbaren Produkts
  (ι → ProbabilityMeasure [0,1]) × Π [0, C i] (Tychonoff + Prokhorov).
* `YM_TONN_posTime_gap_joint`: die Positivzeit-Lücke von `YM_TONN_posTime_gap` mit EINER Volumen- und
  EINER Gitter-Teilfolge für alle Observablen F : ι gleichzeitig.
* `YM_TONN_wilson_posTime_gap_joint`: dasselbe für den echten Wilson-Korrelator `Wcorr`, Ob abzählbar.
* Nichttrivialität: `YM_TONN_mass_of_lower` (c ≤ w̄∫u^t dP̄, w̄ ≤ M ⇒ P̄{u > 0} ≥ c/M),
  `YM_TONN_cs` ((∫u^t)² ≤ ∫u^{2t}), `YM_TONN_pos_iff` (P̄{u>0} > 0 ⇔ ∫u^t dP̄ > 0 für ein/alle t > 0).
  Das ist eine Reduktion, keine Herleitung der Untergrenze. No `sorry`.
-/
import Mathlib
import YM001.YM_TONN_WilsonPosTime

open MeasureTheory Real Filter Topology Set unitInterval

namespace YM001.YM_TONN_JointLimit

open YM001.YM_TONN_SpectralLimit

/-- Integral-Konvergenz von u^t (t > 0) aus schwacher Konvergenz. -/
theorem int_tendsto {P : ℕ → ProbabilityMeasure I} {Pb : ProbabilityMeasure I}
    (hP : Tendsto P atTop (𝓝 Pb)) {t : ℝ} (ht : 0 < t) :
    Tendsto (fun n => ∫ u, (u : ℝ) ^ t ∂(P n : Measure I)) atTop
      (𝓝 (∫ u, (u : ℝ) ^ t ∂(Pb : Measure I))) := by
  have := (ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.1 hP)
    (BoundedContinuousFunction.mkOfCompact ⟨fun u : I => (u : ℝ) ^ t, cont_pow ht⟩)
  simpa using this

/-- Positivzeit-Konvergenz mit beweglicher Zeit s n → t aus schwacher Konvergenz der Maße. -/
theorem posTime_of_tendsto (P : ℕ → ProbabilityMeasure I) (Pb : ProbabilityMeasure I) (w : ℕ → ℝ) (wb : ℝ)
    (hPlim : Tendsto P atTop (𝓝 Pb)) (hw' : Tendsto w atTop (𝓝 wb)) {t : ℝ} (ht : 0 < t)
    (s : ℕ → ℝ) (hs : Tendsto s atTop (𝓝 t)) :
    Tendsto (fun n => w n * ∫ u, (u : ℝ) ^ (s n) ∂(P n : Measure I)) atTop
      (𝓝 (wb * ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I))) := by
  have hint := int_tendsto hPlim ht
  refine hw'.mul ?_
  -- uniform closeness of u^{s n} and u^t
  rw [Metric.tendsto_atTop] at hint ⊢
  intro ε hε
  obtain ⟨N1, hN1⟩ := hint (ε / 2) (by positivity)
  have hU := Metric.tendstoUniformly_iff.1 (unif_time ht) (ε / 4) (by positivity)
  obtain ⟨N2, hN2⟩ := eventually_atTop.1 (hs.eventually hU)
  refine ⟨max N1 N2, fun n hn => ?_⟩
  have h1 := hN1 n (le_of_max_le_left hn)
  have h2 := hN2 n (le_of_max_le_right hn)
  have hdiff : |∫ u, (u : ℝ) ^ (s n) ∂(P (n) : Measure I) -
      ∫ u, (u : ℝ) ^ t ∂(P (n) : Measure I)| ≤ ε / 4 := by
    have hmeas : AEStronglyMeasurable (fun u : I => (u : ℝ) ^ (s n)) (P (n) : Measure I) :=
      (Measurable.pow_const measurable_subtype_coe _).aestronglyMeasurable
    have hi1 : Integrable (fun u : I => (u : ℝ) ^ (s n)) (P (n) : Measure I) := by
      refine Integrable.of_bound hmeas (|(1 : ℝ) ^ t| + ε / 4) (Eventually.of_forall fun u => ?_)
      have := h2 u
      rw [dist_comm, Real.dist_eq] at this
      have hut : |(u : ℝ) ^ t| ≤ |(1 : ℝ) ^ t| := by
        rw [one_rpow, abs_one, abs_of_nonneg (Real.rpow_nonneg u.2.1 _)]
        exact Real.rpow_le_one u.2.1 u.2.2 ht.le
      rw [Real.norm_eq_abs]
      calc |(u : ℝ) ^ s n| ≤ |(u : ℝ) ^ t| + |(u : ℝ) ^ s n - (u : ℝ) ^ t| := by
            have := abs_sub_abs_le_abs_sub ((u : ℝ) ^ s n) ((u : ℝ) ^ t); linarith
        _ ≤ _ := by linarith
    have hi2 : Integrable (fun u : I => (u : ℝ) ^ t) (P (n) : Measure I) :=
      (BoundedContinuousFunction.mkOfCompact ⟨fun u : I => (u : ℝ) ^ t, cont_pow ht⟩).integrable _
    rw [← integral_sub hi1 hi2]
    rw [← Real.norm_eq_abs]
    calc _ ≤ ∫ _u, ε / 4 ∂(P (n) : Measure I) := by
          refine norm_integral_le_of_norm_le (integrable_const (ε / 4)) (Eventually.of_forall fun u => ?_)
          have := h2 u
          rw [dist_comm, Real.dist_eq] at this
          rw [Real.norm_eq_abs]; exact this.le
      _ = ε / 4 := by simp
  rw [Real.dist_eq] at h1 ⊢
  calc _ ≤ |∫ u, (u : ℝ) ^ (s n) ∂(P (n) : Measure I) -
          ∫ u, (u : ℝ) ^ t ∂(P (n) : Measure I)| +
        |∫ u, (u : ℝ) ^ t ∂(P (n) : Measure I) - ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)| :=
        abs_sub_le _ _ _
    _ < ε := by linarith


/-- **Gemeinsame Positivzeit-Limiten** für eine abzählbare Familie (kein Diagonalargument von Hand:
Kompaktheit + Metrisierbarkeit des abzählbaren Produkts). -/
theorem YM_TONN_joint_posTime_limit {ι : Type*} [Countable ι] {q : ℝ} (C : ι → ℝ)
    (P : ℕ → ι → ProbabilityMeasure I) (w : ℕ → ι → ℝ)
    (hw0 : ∀ n i, 0 ≤ w n i) (hwC : ∀ n i, w n i ≤ C i)
    (hbd : ∀ (n : ℕ) (i : ι) (t : ℝ), 0 < t → ∫ u, (u : ℝ) ^ t ∂(P n i : Measure I) ≤ q ^ t) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ (Pb : ι → ProbabilityMeasure I) (wb : ι → ℝ), ∀ i,
      0 ≤ wb i ∧ wb i ≤ C i ∧ Tendsto (fun n => w (φ n) i) atTop (𝓝 (wb i)) ∧
      ∀ t, 0 < t → (∫ u, (u : ℝ) ^ t ∂(Pb i : Measure I)) ≤ q ^ t ∧
        ∀ s : ℕ → ℝ, Tendsto s atTop (𝓝 t) →
          Tendsto (fun n => w (φ n) i * ∫ u, (u : ℝ) ^ (s n) ∂(P (φ n) i : Measure I)) atTop
            (𝓝 (wb i * ∫ u, (u : ℝ) ^ t ∂(Pb i : Measure I))) := by
  have hK : IsCompact ((univ : Set (ι → ProbabilityMeasure I)) ×ˢ (Set.pi univ fun i => Icc 0 (C i))) :=
    isCompact_univ.prod (isCompact_univ_pi fun i => isCompact_Icc)
  obtain ⟨x, hx, φ, hφ, hl⟩ := hK.tendsto_subseq (x := fun n => (P n, w n))
    fun n => ⟨trivial, fun i _ => ⟨hw0 n i, hwC n i⟩⟩
  refine ⟨φ, hφ, x.1, x.2, fun i => ?_⟩
  have hP : Tendsto (fun n => P (φ n) i) atTop (𝓝 (x.1 i)) :=
    ((continuous_apply i).tendsto _).comp ((continuous_fst.tendsto _).comp hl)
  have hw : Tendsto (fun n => w (φ n) i) atTop (𝓝 (x.2 i)) :=
    ((continuous_apply i).tendsto _).comp ((continuous_snd.tendsto _).comp hl)
  have hxi := hx.2 i (mem_univ i)
  refine ⟨hxi.1, hxi.2, hw, fun t ht => ⟨le_of_tendsto' (int_tendsto hP ht) fun n => hbd _ i t ht,
    fun s hs => posTime_of_tendsto _ _ _ _ hP hw ht s hs⟩⟩

/-- Positive Masse aus einer Untergrenze: c ≤ w ∫u^t dP, 0 ≤ w ≤ M ⇒ c/M ≤ P{u > 0}. -/
theorem YM_TONN_mass_of_lower (P : ProbabilityMeasure I) {w M c t : ℝ} (hw : 0 ≤ w) (hwM : w ≤ M)
    (hM : 0 < M) (ht : 0 < t) (hc : c ≤ w * ∫ u, (u : ℝ) ^ t ∂(P : Measure I)) :
    c / M ≤ (P : Measure I).real {u | 0 < (u : ℝ)} := by
  have hms : MeasurableSet {u : I | 0 < (u : ℝ)} := measurableSet_lt measurable_const measurable_subtype_coe
  have hi : Integrable (fun u : I => (u : ℝ) ^ t) (P : Measure I) :=
    (BoundedContinuousFunction.mkOfCompact ⟨fun u : I => (u : ℝ) ^ t, cont_pow ht⟩).integrable _
  have hle : ∫ u, (u : ℝ) ^ t ∂(P : Measure I) ≤ (P : Measure I).real {u | 0 < (u : ℝ)} := by
    have he : (P : Measure I).real {u | 0 < (u : ℝ)} =
        ∫ u, {u : I | 0 < (u : ℝ)}.indicator (fun _ => (1 : ℝ)) u ∂(P : Measure I) := by
      rw [integral_indicator_const _ hms]; simp
    rw [he]
    refine integral_mono hi ((integrable_const _).indicator hms) fun u => ?_
    by_cases h : 0 < (u : ℝ)
    · rw [indicator_of_mem (show u ∈ {u : I | 0 < (u : ℝ)} from h)]
      exact Real.rpow_le_one u.2.1 u.2.2 ht.le
    · rw [indicator_of_notMem (show u ∉ {u : I | 0 < (u : ℝ)} from h)]
      have h0 : (u : ℝ) = 0 := le_antisymm (not_lt.1 h) u.2.1
      simp [h0, Real.zero_rpow ht.ne']
  have hm0 : 0 ≤ (P : Measure I).real {u | 0 < (u : ℝ)} := measureReal_nonneg
  rw [div_le_iff₀ hM]
  calc c ≤ w * (P : Measure I).real {u | 0 < (u : ℝ)} := hc.trans (mul_le_mul_of_nonneg_left hle hw)
    _ ≤ _ := by nlinarith

/-- Nichttrivialität des Grenzmaßes ist zeitunabhängig: P{u > 0} > 0 ⇔ ∫ u^t dP > 0 für alle t > 0. -/
theorem YM_TONN_pos_iff (P : ProbabilityMeasure I) :
    0 < (P : Measure I) {u : I | 0 < (u : ℝ)} ↔ ∀ t : ℝ, 0 < t → 0 < ∫ u, (u : ℝ) ^ t ∂(P : Measure I) := by
  have hsupp : ∀ t : ℝ, 0 < t → Function.support (fun u : I => (u : ℝ) ^ t) = {u : I | 0 < (u : ℝ)} := by
    intro t ht; ext u
    simp only [Function.mem_support, mem_setOf_eq]
    constructor
    · intro h; rcases u.2.1.lt_or_eq with h1 | h1
      · exact h1
      · exact absurd (by rw [← h1, Real.zero_rpow ht.ne']) h
    · intro h; exact (Real.rpow_pos_of_pos h t).ne'
  have hpos : ∀ t : ℝ, 0 < t → (0 < ∫ u, (u : ℝ) ^ t ∂(P : Measure I) ↔ 0 < (P : Measure I) {u : I | 0 < (u : ℝ)}) := by
    intro t ht
    rw [integral_pos_iff_support_of_nonneg (fun u : I => Real.rpow_nonneg u.2.1 t)
      ((BoundedContinuousFunction.mkOfCompact ⟨fun u : I => (u : ℝ) ^ t, cont_pow ht⟩).integrable _), hsupp t ht]
  exact ⟨fun h t ht => (hpos t ht).2 h, fun h => (hpos 1 one_pos).1 (h 1 one_pos)⟩

/-- Cauchy–Schwarz für die Positivzeit-Daten: (∫u^t)² ≤ ∫u^{2t}; damit S(2t) ≥ S(t)²/S(0). -/
theorem YM_TONN_cs (P : ProbabilityMeasure I) {t : ℝ} (ht : 0 < t) :
    (∫ u, (u : ℝ) ^ t ∂(P : Measure I)) ^ 2 ≤ ∫ u, (u : ℝ) ^ (2 * t) ∂(P : Measure I) := by
  set m := ∫ u, (u : ℝ) ^ t ∂(P : Measure I)
  have hi1 : Integrable (fun u : I => (u : ℝ) ^ t) (P : Measure I) :=
    (BoundedContinuousFunction.mkOfCompact ⟨fun u : I => (u : ℝ) ^ t, cont_pow ht⟩).integrable _
  have hi2 : Integrable (fun u : I => (u : ℝ) ^ (2 * t)) (P : Measure I) :=
    (BoundedContinuousFunction.mkOfCompact ⟨fun u : I => (u : ℝ) ^ (2 * t), cont_pow (by positivity)⟩).integrable _
  have hsq : ∀ u : I, (u : ℝ) ^ (2 * t) = ((u : ℝ) ^ t) ^ 2 := fun u => by
    rw [mul_comm, Real.rpow_mul u.2.1, Real.rpow_two]
  have h0 : 0 ≤ ∫ u, ((u : ℝ) ^ t - m) ^ 2 ∂(P : Measure I) := integral_nonneg fun u => sq_nonneg _
  have hexp : ∫ u, ((u : ℝ) ^ t - m) ^ 2 ∂(P : Measure I) =
      ∫ u, (u : ℝ) ^ (2 * t) ∂(P : Measure I) - 2 * m * m + m ^ 2 := by
    have : (fun u : I => ((u : ℝ) ^ t - m) ^ 2) =
        fun u : I => ((u : ℝ) ^ (2 * t) - (2 * m) * (u : ℝ) ^ t) + m ^ 2 := by
      funext u; rw [hsq]; ring
    have e1 := integral_add (μ := (P : Measure I)) (f := fun u : I => (u : ℝ) ^ (2 * t) - 2 * m * (u : ℝ) ^ t)
      (g := fun _ => m ^ 2) (hi2.sub (hi1.const_mul _)) (integrable_const _)
    have e2 := integral_sub (μ := (P : Measure I)) (f := fun u : I => (u : ℝ) ^ (2 * t))
      (g := fun u : I => 2 * m * (u : ℝ) ^ t) hi2 (hi1.const_mul _)
    rw [this, e1, e2, integral_const_mul]
    simp [m]
  nlinarith

/-- **Reflexionspositivität des Grenzwerts in der Zeit**: Σ c_i c_j S(t_i + t_j) ≥ 0 für
S(t) = w̄ ∫u^t dP̄, w̄ ≥ 0, alle t_i > 0. -/
theorem YM_TONN_limit_RP (P : ProbabilityMeasure I) {wb : ℝ} (hw : 0 ≤ wb) {k : ℕ} (c t : Fin k → ℝ)
    (ht : ∀ i, 0 < t i) :
    0 ≤ ∑ i, ∑ j, c i * c j * (wb * ∫ u, (u : ℝ) ^ (t i + t j) ∂(P : Measure I)) := by
  have hint : ∀ s : ℝ, 0 < s → Integrable (fun u : I => (u : ℝ) ^ s) (P : Measure I) := fun s hs =>
    (BoundedContinuousFunction.mkOfCompact ⟨fun u : I => (u : ℝ) ^ s, cont_pow hs⟩).integrable _
  have hsplit : ∀ i j (u : I), (u : ℝ) ^ (t i + t j) = (u : ℝ) ^ t i * (u : ℝ) ^ t j := fun i j u =>
    Real.rpow_add' u.2.1 (by linarith [ht i, ht j])
  have hfi : ∀ i, Integrable (fun u : I => c i * (u : ℝ) ^ t i) (P : Measure I) := fun i =>
    (hint _ (ht i)).const_mul _
  have key : ∑ i, ∑ j, c i * c j * (wb * ∫ u, (u : ℝ) ^ (t i + t j) ∂(P : Measure I)) =
      wb * ∫ u, (∑ i, c i * (u : ℝ) ^ t i) ^ 2 ∂(P : Measure I) := by
    have hsq : ∀ u : I, (∑ i, c i * (u : ℝ) ^ t i) ^ 2 =
        ∑ i, ∑ j, c i * c j * (u : ℝ) ^ (t i + t j) := fun u => by
      rw [sq, Finset.sum_mul_sum]
      refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
      rw [hsplit]; ring
    simp_rw [hsq]
    rw [integral_finsetSum _ fun i _ => integrable_finsetSum _ fun j _ =>
      (hint _ (by linarith [ht i, ht j])).const_mul _]
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [integral_finsetSum _ fun j _ => (hint _ (by linarith [ht i, ht j])).const_mul _, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [integral_const_mul]; ring
  rw [key]
  exact mul_nonneg hw (integral_nonneg fun u => sq_nonneg _)

open YM001.YM_TONN_TheoremAChain YM001.YM_TONN_PosTimeGap in
/-- **Gemeinsame Positivzeit-Lücke**: wie `YM_TONN_posTime_gap`, aber mit EINER Volumen-Teilfolge ψ und
EINER Gitter-Teilfolge φ k für alle Observablen F einer abzählbaren Familie ι. -/
theorem YM_TONN_posTime_gap_joint {ι : Type*} [Countable ι]
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N p, 0 < L0 N p) (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (Z : ℕ → ℕ → YM_TONN_WeightedGrover.Rect → ℝ)
    (TransferFamily : ∀ N p, YM_TONN_Continuum.TransferFamily (Z N p))
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      YM_TONN_WeightedGrover.rectDefect (Z N p) (YM_TONN_WeightedGrover.A1 (L0 N p : ℝ)) < 1 / 160)
    (j : ℕ → ℕ → ℕ) (μ : ℕ → ℕ → ℕ → ℝ) (cc : ℕ → ℕ → ℝ)
    (hfam : ∀ N p, YM_TONN_Continuum.IsTransferFamily (Z N p) 0
      (YM_TONN_WeightedGrover.A1 ((2 ^ (j N p + 1) * L0 N p : ℕ) : ℝ)) (μ N p) (cc N p))
    (Λ : ℕ → ℝ) (hΛ : ∀ p, ∀ᶠ N in atTop, Λ p ≤ (2 : ℝ) ^ j N p) (hΛinf : Tendsto Λ atTop atTop)
    (am : ι → ℕ → ℕ → ℕ → ℕ → ℝ) (dg : ι → ℕ → ℕ → ℕ → ℝ) (Mo : ι → ℝ)
    (ham : ∀ F N p k l, 0 ≤ am F N p k l) (hams : ∀ F N p k, Summable (am F N p k))
    (hamM : ∀ F N p k, ∑' l, am F N p k l ≤ Mo F ^ 2) (hdg : ∀ F N p k, |dg F N p k| ≤ Mo F)
    (hdiag : ∀ F N p, am F N p 0 0 = dg F N p 0 ^ 2)
    (T : ι → ℝ → ℕ → ℕ → ℝ)
    (hT : ∀ F t N p, ⌊t / a N⌋₊ ≤ 2 ^ j N p * L0 N p → T F t N p =
      (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p) - ⌊t / a N⌋₊) *
          ∑' l, (μ N p l / μ N p 0) ^ ⌊t / a N⌋₊ * am F N p k l) /
        (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p))) -
      ((∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p)) * dg F N p k) /
        (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p)))) ^ 2)
    (hhalf : ∀ t, 0 ≤ t → ∀ᶠ p in atTop, ∀ᶠ N in atTop, ⌊t / a N⌋₊ ≤ 2 ^ j N p * L0 N p) :
    ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ ∃ φ : ℕ → ℕ → ℕ, (∀ k, StrictMono (φ k)) ∧
      ∃ (Pb : ι → ProbabilityMeasure I) (wb : ι → ℝ), ∀ F, 0 ≤ wb F ∧ wb F ≤ Mo F ^ 2 ∧
        (∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop, |T F 0 (φ k n) (ψ k) - wb F| < ε) ∧
        ∀ t, 0 < t → (∫ u, (u : ℝ) ^ t ∂(Pb F : Measure I)) ≤ exp (-(log (32 / 15) / ℓ0 * t)) ∧
          ∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop,
            |T F t (φ k n) (ψ k) - wb F * ∫ u, (u : ℝ) ^ t ∂(Pb F : Measure I)| < ε := by
  classical
  set m := log (32 / 15) / ℓ0 with hm_def
  have hpos : ∀ N p, 0 < 2 ^ (j N p + 1) * L0 N p := fun N p => by have := hL0 N p; positivity
  -- uniforme physikalische Lücke aus R3entry (D20 + TransferGap)
  have hgap : ∀ p, ∀ᶠ N in atTop, ∀ k, k ≠ 0 → μ N p k ≤ μ N p 0 * exp (-(a N * m)) := fun p =>
    (R3entry p).mono fun N hE =>
      YM_TONN_uniform_physical_gap (Θ := Unit) (fun _ => a N) (fun _ => L0 N p) ℓ0 (fun _ => ha N)
        (fun _ => hL0 N p) (fun _ => hphys N p) (fun _ => Z N p)
        (fun _ => YM_TONN_Continuum.YM_TONN_transferRep_of_family (Z N p) (TransferFamily N p))
        (fun _ => 0) (fun _ => le_refl 0) (fun _ => by simpa using hE) () (j N p + 1) (μ N p) _ (cc N p)
        (YM_TONN_Continuum.YM_TONN_spectrum_of_family (Z N p) _ (hpos N p) (μ N p) (cc N p) (hfam N p))
  set q0 : ℝ := 15 / 32
  have hzζ : ∀ p, ∀ᶠ N in atTop, ∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p) ≤
      exp ((1 / 75) * q0 ^ Λ p) - 1 := fun p =>
    ((R3entry p).and (hΛ p)).mono fun N ⟨hE, hΛN⟩ => by
      refine (YM_TONN_Continuum.YM_TONN_half_period_thermal (Z N p) (TransferFamily N p) (L0 N p) (hL0 N p)
        hE.le (j N p) (μ N p) (cc N p) (hfam N p)).trans ?_
      have : q0 ^ (2 ^ j N p) ≤ q0 ^ Λ p := by
        rw [← Real.rpow_natCast]
        refine Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num) ?_
        exact_mod_cast hΛN
      have := exp_le_exp.mpr (show (1 / 75) * q0 ^ (2 ^ j N p) ≤ (1 / 75) * q0 ^ Λ p by linarith)
      linarith
  have hζ : Tendsto (fun p => exp ((1 / 75) * q0 ^ Λ p) - 1) atTop (𝓝 0) := by
    have h1 : Tendsto (fun p => q0 ^ Λ p) atTop (𝓝 0) :=
      (tendsto_rpow_atTop_of_base_lt_one _ (by norm_num) (by norm_num)).comp hΛinf
    have h2 := ((Real.continuous_exp.tendsto _).comp (h1.const_mul (1 / 75))).sub_const 1
    simpa using h2
  -- Gitterkorrelator ≈ verbundene Spektralsumme (Halbperiode)
  have hclose : ∀ F t N p, ⌊t / a N⌋₊ ≤ 2 ^ j N p * L0 N p →
      |T F t N p - ∑' l, am F N p 0 (l + 1) * (μ N p (l + 1) / μ N p 0) ^ ⌊t / a N⌋₊| ≤
        6 * Mo F ^ 2 * ∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p) := by
    intro F t N p hτ
    obtain ⟨hnn, hmax, h0μ, hrep⟩ := hfam N p
    set r : ℕ → ℝ := fun k => μ N p k / μ N p 0
    set h := 2 ^ j N p * L0 N p
    set τ := ⌊t / a N⌋₊
    have hr0 : r 0 = 1 := div_self h0μ.ne'
    have hr : ∀ k, 0 ≤ r k := fun k => div_nonneg (hnn k) h0μ.le
    have hr1 : ∀ k, r k ≤ 1 := fun k => (div_le_one h0μ).2 (hmax k)
    have hhpos : 0 < h := by have := hL0 N p; positivity
    have hz : Summable (fun k => r k ^ h) := by
      have := ((hrep h hhpos).1).div_const (μ N p 0 ^ h)
      simpa [r, div_pow] using this
    have hb := YM_TONN_Continuum.YM_TONN_bounded_connected_close r (am F N p) (dg F N p) (Mo F) h τ hr0 hr hr1 hz
      hτ (ham F N p) (hams F N p) (hamM F N p) (hdg F N p)
    have hgs : Summable (fun l => r l ^ τ * am F N p 0 l) :=
      Summable.of_nonneg_of_le (fun l => mul_nonneg (pow_nonneg (hr l) τ) (ham F N p 0 l))
        (fun l => by nlinarith [pow_le_one₀ (hr l) (hr1 l) (n := τ), ham F N p 0 l])
        (hams F N p 0)
    have hvac : (∑' l, r l ^ τ * am F N p 0 l) - dg F N p 0 ^ 2 =
        ∑' l, am F N p 0 (l + 1) * r (l + 1) ^ τ := by
      rw [hgs.tsum_eq_zero_add, hr0, one_pow, one_mul, hdiag F N p]
      simp only [mul_comm]; ring
    rw [hvac] at hb
    rw [hT F t N p hτ]
    exact hb
  -- konkrete positive Gitter-Spektralmaße auf u = r^{1/a} ∈ [0,1]
  have hr01 : ∀ N p k, 0 ≤ μ N p k / μ N p 0 ∧ μ N p k / μ N p 0 ≤ 1 := fun N p k => by
    obtain ⟨hnn, hmax, h0μ, -⟩ := hfam N p
    exact ⟨div_nonneg (hnn k) h0μ.le, (div_le_one h0μ).2 (hmax k)⟩
  let u : ℕ → ℕ → ℕ → I := fun N p l => ⟨(μ N p (l + 1) / μ N p 0) ^ (1 / a N),
    Real.rpow_nonneg (hr01 N p (l + 1)).1 _,
    Real.rpow_le_one (hr01 N p (l + 1)).1 (hr01 N p (l + 1)).2 (by have := ha N; positivity)⟩
  have hrepr := fun F N p => YM_TONN_discrete_rep (fun l => am F N p 0 (l + 1)) (fun l => ham F N p 0 (l + 1))
      ((summable_nat_add_iff 1).mpr (hams F N p 0)) (u N p)
  choose P hPid hPbd using hrepr
  have hW : ∀ F N p, ∑' l, am F N p 0 (l + 1) ≤ Mo F ^ 2 := fun F N p => by
    have := (hams F N p 0).tsum_eq_zero_add
    have h0 := ham F N p 0 0
    linarith [hamM F N p 0]
  have hVid : ∀ F N p (τ : ℕ), 0 < a N * τ →
      ∑' l, am F N p 0 (l + 1) * (μ N p (l + 1) / μ N p 0) ^ τ =
        (∑' l, am F N p 0 (l + 1)) * ∫ x, (x : ℝ) ^ (a N * τ) ∂(P F N p : Measure I) := by
    intro F N p τ hs
    rw [hPid F N p _ hs]
    refine tsum_congr fun l => ?_
    congr 1
    show _ = ((μ N p (l + 1) / μ N p 0) ^ (1 / a N)) ^ (a N * τ)
    rw [← Real.rpow_mul (hr01 N p (l + 1)).1,
      show 1 / a N * (a N * τ) = (τ : ℝ) by field_simp [(ha N).ne'], Real.rpow_natCast]
  choose N0 hN0 using fun p => eventually_atTop.1 (hgap p)
  have hub : ∀ p n l, (u (N0 p + n) p l : ℝ) ≤ exp (-m) := by
    intro p n l
    have hg := hN0 p (N0 p + n) (Nat.le_add_right _ _) (l + 1) (Nat.succ_ne_zero l)
    obtain ⟨-, -, h0μ, -⟩ := hfam (N0 p + n) p
    have hr : μ (N0 p + n) p (l + 1) / μ (N0 p + n) p 0 ≤ exp (-(a (N0 p + n) * m)) := by
      rw [div_le_iff₀ h0μ]; linarith
    show (μ (N0 p + n) p (l + 1) / μ (N0 p + n) p 0) ^ (1 / a (N0 p + n)) ≤ exp (-m)
    calc _ ≤ (exp (-(a (N0 p + n) * m))) ^ (1 / a (N0 p + n)) :=
          Real.rpow_le_rpow (hr01 _ p (l + 1)).1 hr (by have := ha (N0 p + n); positivity)
      _ = exp (-m) := by
          rw [← Real.exp_mul]; congr 1; field_simp [(ha (N0 p + n)).ne']
  -- innerer Limes je Volumen, gemeinsam für alle Observablen
  have inner := fun p => YM_TONN_JointLimit.YM_TONN_joint_posTime_limit (q := exp (-m)) (fun F => Mo F ^ 2)
      (fun n F => P F (N0 p + n) p) (fun n F => ∑' l, am F (N0 p + n) p 0 (l + 1))
      (fun n F => tsum_nonneg fun l => ham F _ _ 0 _) (fun n F => hW F _ _)
      (fun n F t ht => hPbd F _ _ (exp (-m)) (exp_pos _).le (hub p n) t ht)
  choose φ0 hφ0 Pp wp hin using inner
  -- äußerer Limes über Volumina, gemeinsam
  obtain ⟨ψ, hψ, Pb, wb, hout⟩ :=
    YM_TONN_JointLimit.YM_TONN_joint_posTime_limit (q := exp (-m)) (fun F => Mo F ^ 2) Pp wp
      (fun p F => (hin p F).1) (fun p F => (hin p F).2.1) (fun p F t ht => ((hin p F).2.2.2 t ht).1)
  refine ⟨ψ, hψ, fun k n => N0 (ψ k) + φ0 (ψ k) n,
    fun k x y hxy => Nat.add_lt_add_left (hφ0 (ψ k) hxy) _, Pb, wb, fun F => ?_⟩
  obtain ⟨hwb0, hwbC, hwbl, hout⟩ := hout F
  have hwpl := fun p => (hin p F).2.2.1
  have hpl := fun p => (hin p F).2.2.2
  refine ⟨hwb0, hwbC, ?_, fun t ht => ⟨?_, ?_⟩⟩
  · -- t = 0: Wcorr(0) → w̄ (Gesamtmasse, einschließlich Masse bei E = ∞)
    intro ε hε
    have hζk : Tendsto (fun k => 6 * Mo F ^ 2 * (exp ((1 / 75) * q0 ^ Λ (ψ k)) - 1)) atTop (𝓝 0) := by
      simpa using (hζ.comp hψ.tendsto_atTop).const_mul (6 * Mo F ^ 2)
    have hev1 := (Metric.tendsto_nhds.1 hwbl) (ε / 3) (by positivity)
    have hev2 := (Metric.tendsto_nhds.1 hζk) (ε / 3) (by positivity)
    have hev3 := hψ.tendsto_atTop.eventually (hhalf 0 le_rfl)
    filter_upwards [hev1, hev2, hev3] with k h1 h2 h3
    set p := ψ k
    have htend : Tendsto (fun n => N0 p + φ0 p n) atTop atTop :=
      tendsto_atTop_mono (fun n => ((hφ0 p).id_le n).trans (Nat.le_add_left _ _)) tendsto_id
    have hev4 := (Metric.tendsto_nhds.1 (hwpl p)) (ε / 3) (by positivity)
    have hev5 := htend.eventually h3
    have hev6 := htend.eventually (hzζ p)
    filter_upwards [hev4, hev5, hev6] with n h4 h5 h6
    set N := N0 p + φ0 p n with hN
    have hc := hclose F 0 N p h5
    simp only [zero_div, Nat.floor_zero, pow_zero, mul_one] at hc
    rw [Real.dist_eq] at h1 h4
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (by
      have : 0 ≤ exp ((1 / 75) * q0 ^ Λ p) - 1 := by
        have : 0 ≤ (1 / 75) * q0 ^ Λ p := by positivity
        linarith [add_one_le_exp ((1 / 75) * q0 ^ Λ p)]
      positivity)] at h2
    have hc' : 6 * Mo F ^ 2 * ∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p) ≤
        6 * Mo F ^ 2 * (exp ((1 / 75) * q0 ^ Λ p) - 1) :=
      mul_le_mul_of_nonneg_left h6 (by positivity)
    have := abs_sub_le (T F 0 N p) (∑' l, am F N p 0 (l + 1)) (wb F)
    have := abs_sub_le (∑' l, am F N p 0 (l + 1)) (wp p F) (wb F)
    simp only [zero_div, Nat.floor_zero] at h5 ⊢
    linarith
  · calc _ ≤ exp (-m) ^ t := (hout t ht).1
      _ = exp (-(m * t)) := by rw [← Real.exp_mul]; ring_nf
  · intro ε hε
    have hrow : Tendsto (fun k => wp (ψ k) F * ∫ u, (u : ℝ) ^ t ∂(Pp (ψ k) F : Measure I)) atTop
        (𝓝 (wb F * ∫ u, (u : ℝ) ^ t ∂(Pb F : Measure I))) :=
      (hout t ht).2 (fun _ => t) tendsto_const_nhds
    have hs := floor_time a ha ha0 ht.le
    have hζk : Tendsto (fun k => 6 * Mo F ^ 2 * (exp ((1 / 75) * q0 ^ Λ (ψ k)) - 1)) atTop (𝓝 0) := by
      simpa using (hζ.comp hψ.tendsto_atTop).const_mul (6 * Mo F ^ 2)
    have hev1 := (Metric.tendsto_nhds.1 hrow) (ε / 3) (by positivity)
    have hev2 := (Metric.tendsto_nhds.1 hζk) (ε / 3) (by positivity)
    have hev3 := hψ.tendsto_atTop.eventually (hhalf t ht.le)
    filter_upwards [hev1, hev2, hev3] with k h1 h2 h3
    set p := ψ k
    have htend : Tendsto (fun n => N0 p + φ0 p n) atTop atTop :=
      tendsto_atTop_mono (fun n => ((hφ0 p).id_le n).trans (Nat.le_add_left _ _)) tendsto_id
    have hin := (hpl p t ht).2 (fun n => a (N0 p + φ0 p n) * ⌊t / a (N0 p + φ0 p n)⌋₊) (hs.comp htend)
    have hev4 := (Metric.tendsto_nhds.1 hin) (ε / 3) (by positivity)
    have hev5 := htend.eventually h3
    have hev6 := htend.eventually (hzζ p)
    have hev7 := htend.eventually (ha0.eventually (gt_mem_nhds ht))
    filter_upwards [hev4, hev5, hev6, hev7] with n h4 h5 h6 h7
    set N := N0 p + φ0 p n with hN
    have hτ1 : 1 ≤ ⌊t / a N⌋₊ := Nat.one_le_floor_iff _ |>.2 ((one_le_div (ha N)).2 h7.le)
    have hspos : 0 < a N * ⌊t / a N⌋₊ := mul_pos (ha N) (by exact_mod_cast hτ1)
    have hc := hclose F t N p h5
    rw [hVid F N p _ hspos] at hc
    rw [Real.dist_eq] at h1 h4
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (by
      have : 0 ≤ exp ((1 / 75) * q0 ^ Λ p) - 1 := by
        have : 0 ≤ (1 / 75) * q0 ^ Λ p := by positivity
        linarith [add_one_le_exp ((1 / 75) * q0 ^ Λ p)]
      positivity)] at h2
    have hc' : 6 * Mo F ^ 2 * ∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p) ≤
        6 * Mo F ^ 2 * (exp ((1 / 75) * q0 ^ Λ p) - 1) :=
      mul_le_mul_of_nonneg_left h6 (by positivity)
    calc |T F t N p - wb F * ∫ u, (u : ℝ) ^ t ∂(Pb F : Measure I)|
        ≤ |T F t N p - (∑' l, am F N p 0 (l + 1)) * ∫ x, (x : ℝ) ^ (a N * ⌊t / a N⌋₊) ∂(P F N p : Measure I)| +
          |(∑' l, am F N p 0 (l + 1)) * ∫ x, (x : ℝ) ^ (a N * ⌊t / a N⌋₊) ∂(P F N p : Measure I) -
              wp p F * ∫ u, (u : ℝ) ^ t ∂(Pp p F : Measure I)| +
          |wp p F * ∫ u, (u : ℝ) ^ t ∂(Pp p F : Measure I) - wb F * ∫ u, (u : ℝ) ^ t ∂(Pb F : Measure I)| := by
          have := abs_sub_le (T F t N p)
            ((∑' l, am F N p 0 (l + 1)) * ∫ x, (x : ℝ) ^ (a N * ⌊t / a N⌋₊) ∂(P F N p : Measure I))
            (wb F * ∫ u, (u : ℝ) ^ t ∂(Pb F : Measure I))
          have := abs_sub_le
            ((∑' l, am F N p 0 (l + 1)) * ∫ x, (x : ℝ) ^ (a N * ⌊t / a N⌋₊) ∂(P F N p : Measure I))
            (wp p F * ∫ u, (u : ℝ) ^ t ∂(Pp p F : Measure I)) (wb F * ∫ u, (u : ℝ) ^ t ∂(Pb F : Measure I))
          linarith
      _ < ε := by linarith



section Wilson
open YM001.YM_TONN_WilsonHT YM001.YM_TONN_WilsonBounded YM001.YM_TONN_WilsonZ
  YM001.YM_TONN_WeightedGrover YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice
  YM001.YM_TONN_WilsonGauge YM001.YM_TONN_Continuum

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

/-- **Gemeinsame Positivzeit-Lücke für den echten Wilson-Korrelator**, alle F : Ob (abzählbar) längs
EINER Teilfolgenwahl. -/
theorem YM_TONN_wilson_posTime_gap_joint {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (H : IsRep rt ιr)
    (β : ℕ → ℕ → ℝ) (hβ : ∀ N p, 0 ≤ β N p)
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) [hL0 : ∀ N p, NeZero (L0 N p)] (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      rectDefect (WilsonZ η rt (β N p)) (A1 (L0 N p : ℝ)) < 1 / 160)
    {Ob : Type*} [Countable Ob]
    (O : (F : Ob) → (N p : ℕ) → (Spa (n := nS (2 ^ (jSc a L0 N p + 1) * L0 N p)) 0 → G) → ℝ)
    (hOm : ∀ F N p, Measurable (O F N p)) (Mo : Ob → ℝ) (hOb : ∀ F N p x, |O F N p x| ≤ Mo F) :
    ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ ∃ φ : ℕ → ℕ → ℕ, (∀ k, StrictMono (φ k)) ∧
      ∃ (Pb : Ob → ProbabilityMeasure I) (wb : Ob → ℝ), ∀ F, 0 ≤ wb F ∧ wb F ≤ Mo F ^ 2 ∧
        (∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop,
          |Wcorr η rt (β (φ k n) (ψ k)) (2 ^ (jSc a L0 (φ k n) (ψ k) + 1) * L0 (φ k n) (ψ k))
              (O F (φ k n) (ψ k)) ⌊(0 : ℝ) / a (φ k n)⌋₊ - wb F| < ε) ∧
        ∀ t, 0 < t → (∫ u, (u : ℝ) ^ t ∂(Pb F : Measure I)) ≤ exp (-(log (32 / 15) / ℓ0 * t)) ∧
          ∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop,
            |Wcorr η rt (β (φ k n) (ψ k)) (2 ^ (jSc a L0 (φ k n) (ψ k) + 1) * L0 (φ k n) (ψ k))
                (O F (φ k n) (ψ k)) ⌊t / a (φ k n)⌋₊ -
              wb F * ∫ u, (u : ℝ) ^ t ∂(Pb F : Measure I)| < ε := by
  have hL0p : ∀ N p, 0 < L0 N p := fun N p => Nat.pos_of_ne_zero (NeZero.ne _)
  have hℓ0 : 0 < ℓ0 := lt_of_lt_of_le (mul_pos (ha 0) (by exact_mod_cast hL0p 0 0)) (hphys 0 0)
  have hspec := fun N p => wilson_spec η (hβ N p) H (2 ^ (jSc a L0 N p + 1) * L0 N p)
  choose MUf hTF hrest using hspec
  have h2 := fun F N p => hrest N p (O F N p) (hOm F N p) (Mo F) (hOb F N p)
  choose AMf DGf hAMf using h2
  refine YM_TONN_posTime_gap_joint a ha ha0 L0 hL0p ℓ0 hphys
    (fun N p => WilsonZ η rt (β N p)) (fun N p => YM_TONN_transferFamily_wilson η (hβ N p) H)
    R3entry (jSc a L0) MUf (fun _ _ => 0) hTF
    (fun p => (p : ℝ) / ℓ0) (hΛ_jSc a ha L0 hL0p ℓ0 hphys)
    (tendsto_natCast_atTop_atTop.atTop_div_const hℓ0)
    AMf DGf Mo (fun F N p => (hAMf F N p).1) (fun F N p => (hAMf F N p).2.1)
    (fun F N p => (hAMf F N p).2.2.1) (fun F N p => (hAMf F N p).2.2.2.1)
    (fun F N p => (hAMf F N p).2.2.2.2.1)
    (fun F t N p => Wcorr η rt (β N p) (2 ^ (jSc a L0 N p + 1) * L0 N p) (O F N p) ⌊t / a N⌋₊)
    (fun F t N p hτ => ?_) (fun t ht => hhalf_jSc a ha L0 hL0p t ht)
  have e : 2 * (2 ^ jSc a L0 N p * L0 N p) = 2 ^ (jSc a L0 N p + 1) * L0 N p := by ring
  have hh : 0 < 2 ^ jSc a L0 N p * L0 N p := by have := hL0p N p; positivity
  rw [e]
  refine (hAMf F N p).2.2.2.2.2 _ ?_
  rw [← e]
  generalize 2 ^ jSc a L0 N p * L0 N p = h at hτ hh ⊢
  omega


/-- **Vakuitätsprüfung (§23)**: bei β = 0 ist die Wilson-Zustandssumme 1, also `WilsonZ = 0` und
`rectDefect = 0 < 1/160` auf jeder Box. R3entry allein erzwingt daher weder β → ∞ noch Nichttrivialität;
die Prämissen der Theorem-A-Kette sind längs β ≡ 0 erfüllt (triviale Grenztheorie). -/
theorem YM_TONN_R3entry_beta_zero (η : Measure G) [IsProbabilityMeasure η] (rt : G → ℝ) (R : Rect) :
    rectDefect (WilsonZ η rt 0) R = 0 := by
  have h0 : ∀ R', WilsonZ η rt 0 R' = 0 := by
    intro R'
    unfold WilsonZ
    split_ifs with h
    · simp [logZ]
    · rfl
  simp [rectDefect, h0]

/-- **Nichttrivialität aus Skalensetzung** (BEDINGT auf `hScale`, eine Eigenschaft der Wahl der
Trajektorie β(N,p), keine Aussage über den Limes): positive Spektralmasse bei u > 0. -/
theorem YM_TONN_wilson_nontrivial_of_scale {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (H : IsRep rt ιr)
    (β : ℕ → ℕ → ℝ) (hβ : ∀ N p, 0 ≤ β N p)
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) [hL0 : ∀ N p, NeZero (L0 N p)] (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      rectDefect (WilsonZ η rt (β N p)) (A1 (L0 N p : ℝ)) < 1 / 160)
    {Ob : Type*} [Countable Ob]
    (O : (F : Ob) → (N p : ℕ) → (Spa (n := nS (2 ^ (jSc a L0 N p + 1) * L0 N p)) 0 → G) → ℝ)
    (hOm : ∀ F N p, Measurable (O F N p)) (Mo : Ob → ℝ) (hOb : ∀ F N p x, |O F N p x| ≤ Mo F)
    (F0 : Ob) {ts c : ℝ} (hts : 0 < ts) (hc : 0 < c)
    (hScale : ∀ᶠ p in atTop, ∀ᶠ N in atTop,
      c ≤ Wcorr η rt (β N p) (2 ^ (jSc a L0 N p + 1) * L0 N p) (O F0 N p) ⌊ts / a N⌋₊) :
    ∃ (Pb : ProbabilityMeasure I) (wb : ℝ), c ≤ wb * ∫ u, (u : ℝ) ^ ts ∂(Pb : Measure I) ∧
      c / Mo F0 ^ 2 ≤ (Pb : Measure I).real {u : I | 0 < (u : ℝ)} ∧
      (∀ t : ℝ, 0 < t → 0 < ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)) ∧
      (∀ t : ℝ, 0 < t → (∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)) ≤ exp (-(log (32 / 15) / ℓ0 * t))) ∧
      ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ ∃ φ : ℕ → ℕ → ℕ, (∀ k, StrictMono (φ k)) ∧ ∀ t : ℝ, 0 < t →
        ∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop,
          |Wcorr η rt (β (φ k n) (ψ k)) (2 ^ (jSc a L0 (φ k n) (ψ k) + 1) * L0 (φ k n) (ψ k))
              (O F0 (φ k n) (ψ k)) ⌊t / a (φ k n)⌋₊ - wb * ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)| < ε := by
  obtain ⟨ψ, hψ, φ, hφ, Pb, wb, hall⟩ := YM_TONN_wilson_posTime_gap_joint η H β hβ a ha ha0 L0 ℓ0 hphys R3entry O hOm Mo hOb
  obtain ⟨hwb0, hwbC, -, hpos⟩ := hall F0
  set L := wb F0 * ∫ u, (u : ℝ) ^ ts ∂(Pb F0 : Measure I)
  have hcL : c ≤ L := by
    refine le_of_forall_pos_lt_add fun ε hε => ?_
    have h1 := (hpos ts hts).2 ε hε
    have h2 := hψ.tendsto_atTop.eventually hScale
    obtain ⟨k, hk1, hk2⟩ := (h1.and h2).exists
    have h3 := (hφ k).tendsto_atTop.eventually hk2
    obtain ⟨n, hn1, hn2⟩ := (hk1.and h3).exists
    have := (abs_lt.1 hn1).2
    linarith
  have hM : 0 < Mo F0 ^ 2 := by
    rcases (sq_nonneg (Mo F0)).lt_or_eq with h | h
    · exact h
    · have hw : wb F0 = 0 := le_antisymm (h ▸ hwbC) hwb0
      have : L = 0 := by simp [L, hw]
      linarith
  have hint : 0 < ∫ u, (u : ℝ) ^ ts ∂(Pb F0 : Measure I) := by
    by_contra hneg
    have : L ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hwb0 (not_lt.1 hneg)
    linarith
  have hmass := YM_TONN_mass_of_lower (Pb F0) hwb0 hwbC hM hts hcL
  have hmpos : 0 < (Pb F0 : Measure I) {u : I | 0 < (u : ℝ)} :=
    (ENNReal.toReal_pos_iff.1 (lt_of_lt_of_le (div_pos hc hM) hmass)).1
  exact ⟨Pb F0, wb F0, hcL, hmass, (YM_TONN_pos_iff (Pb F0)).1 hmpos, fun t ht => (hpos t ht).1,
    ψ, hψ, φ, hφ, fun t ht => (hpos t ht).2⟩

end Wilson

end YM001.YM_TONN_JointLimit
