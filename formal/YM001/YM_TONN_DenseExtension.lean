/-
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Fortsetzung der gemeinsamen Konvergenz von einer abzählbaren dichten Familie auf ihren gleichmäßigen
Abschluss (YM-001, 2026-12-19).

* `YM_TONN_iter_extend`: Konvergiert jeder Approximant T_j iteriert (∀ᶠk ∀ᶠn) gegen L_j und gilt
  |T − T_j| ≤ δ_j gleichmäßig mit δ_j → 0, so konvergiert T iteriert (L_j ist Cauchy).
* `YM_TONN_Wcorr_lipschitz`: |Wcorr(O) − Wcorr(O')| ≤ 2(Mo + Mo')·δ für |O| ≤ Mo, |O'| ≤ Mo',
  |O − O'| ≤ δ, gleichmäßig in β ≥ 0, L, τ (positives normiertes Wilson-Gewicht).
* `YM_TONN_wilson_dense_extend`: Folgerung für den echten Wilson-Korrelator.
No `sorry`.
-/
import Mathlib
import YM001.YM_TONN_JointLimit

open MeasureTheory Real Filter Topology Set

namespace YM001.YM_TONN_DenseExtension

/-- **Iterierte Fortsetzung durch gleichmäßige Approximation.** -/
theorem YM_TONN_iter_extend (T : ℕ → ℕ → ℝ) (Tj : ℕ → ℕ → ℕ → ℝ) (δ L : ℕ → ℝ)
    (hδ : Tendsto δ atTop (𝓝 0)) (hcl : ∀ j k n, |T k n - Tj j k n| ≤ δ j)
    (hconv : ∀ j, ∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop, |Tj j k n - L j| < ε) :
    ∃ Lb, Tendsto L atTop (𝓝 Lb) ∧ ∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop, |T k n - Lb| < ε := by
  have hLL : ∀ i j, |L i - L j| ≤ δ i + δ j := by
    intro i j
    refine le_of_forall_pos_lt_add fun ε hε => ?_
    obtain ⟨k, hk⟩ := ((hconv i (ε / 2) (by positivity)).and (hconv j (ε / 2) (by positivity))).exists
    obtain ⟨n, hn1, hn2⟩ := (hk.1.and hk.2).exists
    have h1 := hcl i k n
    have h2 := hcl j k n
    have e1 := abs_sub_abs_le_abs_sub (Tj i k n - Tj j k n) 0
    calc |L i - L j| ≤ |L i - Tj i k n| + |Tj i k n - T k n| + |T k n - Tj j k n| + |Tj j k n - L j| := by
          have := abs_sub_le (L i) (Tj i k n) (L j)
          have := abs_sub_le (Tj i k n) (T k n) (L j)
          have := abs_sub_le (T k n) (Tj j k n) (L j)
          linarith
      _ < δ i + δ j + ε := by
          rw [abs_sub_comm (L i) (Tj i k n), abs_sub_comm (Tj i k n) (T k n)]
          linarith
  have hδ0 : ∀ j, 0 ≤ δ j := fun j => (abs_nonneg _).trans (hcl j 0 0)
  have hC : CauchySeq L := by
    rw [Metric.cauchySeq_iff']
    intro ε hε
    obtain ⟨N, hN⟩ := eventually_atTop.1 ((Metric.tendsto_nhds.1 hδ) (ε / 2) (by positivity))
    refine ⟨N, fun n hn => ?_⟩
    have h1 := hN n hn
    have h2 := hN N le_rfl
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (hδ0 _)] at h1 h2
    rw [Real.dist_eq]
    linarith [hLL n N]
  obtain ⟨Lb, hLb⟩ := cauchySeq_tendsto_of_complete hC
  refine ⟨Lb, hLb, fun ε hε => ?_⟩
  obtain ⟨j, hj1, hj2⟩ := (((Metric.tendsto_nhds.1 hδ) (ε / 3) (by positivity)).and
    ((Metric.tendsto_nhds.1 hLb) (ε / 3) (by positivity))).exists
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (hδ0 _)] at hj1
  rw [Real.dist_eq] at hj2
  filter_upwards [hconv j (ε / 3) (by positivity)] with k hk
  filter_upwards [hk] with n hn
  have := hcl j k n
  have := abs_sub_le (T k n) (Tj j k n) Lb
  have := abs_sub_le (Tj j k n) (L j) Lb
  linarith

/-- Normierte positive Gewichte sind 1-Lipschitz in der Supremumsnorm. -/
theorem int_lip {α : Type*} [MeasurableSpace α] (μ : Measure α) [IsFiniteMeasure μ]
    {f g w : α → ℝ} {A A' W δ : ℝ} (hf : Measurable f) (hg : Measurable g) (hw : Measurable w)
    (hfA : ∀ x, |f x| ≤ A) (hgA : ∀ x, |g x| ≤ A') (hw0 : ∀ x, 0 ≤ w x) (hwW : ∀ x, w x ≤ W)
    (hfg : ∀ x, |f x - g x| ≤ δ) :
    |∫ x, f x * w x ∂μ - ∫ x, g x * w x ∂μ| ≤ δ * ∫ x, w x ∂μ := by
  have hwi : Integrable w μ := Integrable.of_bound hw.aestronglyMeasurable W
    (Eventually.of_forall fun x => by rw [Real.norm_eq_abs, abs_of_nonneg (hw0 x)]; exact hwW x)
  have bnd : ∀ (h : α → ℝ) (B : ℝ), Measurable h → (∀ x, |h x| ≤ B) → Integrable (fun x => h x * w x) μ :=
    fun h B hh hB => Integrable.of_bound (hh.mul hw).aestronglyMeasurable (B * W)
      (Eventually.of_forall fun x => by
        rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (hw0 x)]
        exact mul_le_mul (hB x) (hwW x) (hw0 x) ((abs_nonneg _).trans (hB x)))
  rw [← integral_sub (bnd f A hf hfA) (bnd g A' hg hgA), ← integral_const_mul, ← Real.norm_eq_abs]
  refine norm_integral_le_of_norm_le (hwi.const_mul δ) (Eventually.of_forall fun x => ?_)
  rw [Real.norm_eq_abs, ← sub_mul, abs_mul, abs_of_nonneg (hw0 x)]
  exact mul_le_mul_of_nonneg_right (hfg x) (hw0 x)

section Wilson
open unitInterval YM001.YM_TONN_WeightedGrover YM001.YM_TONN_WilsonBounded YM001.YM_TONN_Continuum
open YM001.YM_TONN_WilsonHT YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice
  YM001.YM_TONN_WilsonGauge YM001.YM_TONN_WilsonTransport YM001.YM_TONN_WilsonZ
  YM001.YM_TONN_WilsonCorr YM001.YM_TONN_InsertCorr

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

lemma prodG2 {X : Type*} [MeasurableSpace X] (a τ : ℕ) (ha : 0 < a) (O : X → ℝ) (z : Fin a → X) :
    ∏ t, G2 a τ O t (z t) = O (z ⟨0, ha⟩) * O (z ⟨τ % a, Nat.mod_lt _ ha⟩) := by
  have e : G2 a τ O = G2 a (τ % a) O := by
    funext t x; simp [G2]
  rw [e, prod_G2 a (τ % a) (Nat.mod_lt _ ha)]

/-- **Lipschitz-Schranke des Wilson-Korrelators** in der Observablen (gleichmäßig in β ≥ 0, L, τ). -/
theorem YM_TONN_Wcorr_lipschitz {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] (H : IsRep rt ιr) {β : ℝ} (hβ : 0 ≤ β) (L : ℕ) [NeZero L]
    {O O' : (Spa (n := nS L) 0 → G) → ℝ} (hO : Measurable O) (hO' : Measurable O') {Mo Mo' δ : ℝ}
    (hb : ∀ x, |O x| ≤ Mo) (hb' : ∀ x, |O' x| ≤ Mo') (hd : ∀ x, |O x - O' x| ≤ δ) (τ : ℕ) :
    |Wcorr η rt β L O τ - Wcorr η rt β L O' τ| ≤ 2 * (Mo + Mo') * δ := by
  set μP := Measure.pi fun _ : Site (nB L) × Fin 4 => η
  set a := nB L 0
  have ha : 0 < a := Nat.pos_of_ne_zero (NeZero.ne _)
  have hMo : 0 ≤ Mo := (abs_nonneg _).trans (hb fun _ => 1)
  have hMo' : 0 ≤ Mo' := (abs_nonneg _).trans (hb' fun _ => 1)
  have hδ : 0 ≤ δ := (abs_nonneg _).trans (hd fun _ => 1)
  set y : (Site (nB L) × Fin 4 → G) → Fin a → Spa (n := nS L) 0 → G :=
    fun U t => Φ (hoffB L) (spat U t)
  have hy : ∀ t, Measurable fun U => y U t := fun t =>
    (Φ (hoffB L)).measurable.comp (by unfold spat slice; fun_prop)
  have hrt := H.meas_rt
  have hact : Measurable (action rt : (Site (nB L) × Fin 4 → G) → ℝ) := by
    unfold action plaq
    refine Finset.measurable_sum _ fun x _ => Finset.measurable_sum _ fun μ _ =>
      Finset.measurable_sum _ fun ν _ => ?_
    split_ifs
    · exact measurable_const
    · exact (hrt.comp (by fun_prop)).div_const _
  set w : (Site (nB L) × Fin 4 → G) → ℝ := fun U => exp (β * action rt U)
  have hwm : Measurable w := (measurable_const.mul hact).exp
  set B : ℝ := ∑ _x : Site (nB L), ∑ _μ : Fin 4, ∑ _ν : Fin 4, (m : ℝ)
  have hB : ∀ U, action rt U ≤ B := fun U => by
    unfold action
    refine Finset.sum_le_sum fun x _ => Finset.sum_le_sum fun μ _ => Finset.sum_le_sum fun ν _ => ?_
    split_ifs
    · positivity
    · have := (abs_le.1 (H.abs_le (plaq U x μ ν))).2
      have hm : (0 : ℝ) ≤ m := by positivity
      have h2 : rt (plaq U x μ ν) / 2 ≤ (m : ℝ) / 2 := div_le_div_of_nonneg_right this (by norm_num)
      exact h2.trans (half_le_self hm)
  have hw0 : ∀ U, 0 ≤ w U := fun U => (exp_pos _).le
  have hwW : ∀ U, w U ≤ exp (β * B) := fun U => exp_le_exp.2 (mul_le_mul_of_nonneg_left (hB U) hβ)
  have hwi : Integrable w μP := Integrable.of_bound hwm.aestronglyMeasurable (exp (β * B))
    (Eventually.of_forall fun U => by rw [Real.norm_eq_abs, abs_of_nonneg (hw0 U)]; exact hwW U)
  have hZ : 0 < Zbox η rt β L := integral_exp_pos hwi
  have hZe : Zbox η rt β L = ∫ U, w U ∂μP := rfl
  -- Messbarkeit und Schranken der Einsetzungen
  have m2 : ∀ {Q : (Spa (n := nS L) 0 → G) → ℝ}, Measurable Q →
      Measurable fun U => ∏ t, G2 a τ Q t (y U t) := fun hQ =>
    Finset.measurable_prod _ fun t _ => (G2_meas a τ hQ t).comp (hy t)
  have m1 : ∀ {Q : (Spa (n := nS L) 0 → G) → ℝ}, Measurable Q →
      Measurable fun U => ∏ t, G1 a Q t (y U t) := fun hQ =>
    Finset.measurable_prod _ fun t _ => (G1_meas a hQ t).comp (hy t)
  have p1 : ∀ (Q : (Spa (n := nS L) 0 → G) → ℝ) U, ∏ t, G1 a Q t (y U t) = Q (y U ⟨0, ha⟩) :=
    fun Q U => prod_G1 a ha Q (y U)
  have p2 : ∀ (Q : (Spa (n := nS L) 0 → G) → ℝ) U,
      ∏ t, G2 a τ Q t (y U t) = Q (y U ⟨0, ha⟩) * Q (y U ⟨τ % a, Nat.mod_lt _ ha⟩) :=
    fun Q U => prodG2 a τ ha Q (y U)
  have pair : ∀ p q, |O p * O q - O' p * O' q| ≤ (Mo + Mo') * δ := fun p q => by
    have e : O p * O q - O' p * O' q = (O p - O' p) * O q + O' p * (O q - O' q) := by ring
    rw [e]
    calc _ ≤ |O p - O' p| * |O q| + |O' p| * |O q - O' q| := by
          rw [← abs_mul, ← abs_mul]; exact abs_add_le _ _
      _ ≤ δ * Mo + Mo' * δ := add_le_add (mul_le_mul (hd p) (hb q) (abs_nonneg _) hδ)
          (mul_le_mul (hb' p) (hd q) (abs_nonneg _) hMo')
      _ = _ := by ring
  have I2 := int_lip μP (m2 hO) (m2 hO') hwm (A := Mo * Mo) (A' := Mo' * Mo') (W := exp (β * B))
    (fun U => by rw [p2, abs_mul]; exact mul_le_mul (hb _) (hb _) (abs_nonneg _) hMo)
    (fun U => by rw [p2, abs_mul]; exact mul_le_mul (hb' _) (hb' _) (abs_nonneg _) hMo')
    hw0 hwW (fun U => by rw [p2, p2]; exact pair _ _)
  have I1 := int_lip μP (m1 hO) (m1 hO') hwm (A := Mo) (A' := Mo') (W := exp (β * B))
    (fun U => by rw [p1]; exact hb _) (fun U => by rw [p1]; exact hb' _) hw0 hwW
    (fun U => by rw [p1, p1]; exact hd _)
  have B1 := int_lip μP (m1 hO) (measurable_const (a := (0 : ℝ))) hwm (A := Mo) (A' := 0) (W := exp (β * B))
    (fun U => by rw [p1]; exact hb _) (fun U => by simp) hw0 hwW (fun U => by rw [p1]; simpa using hb _)
  have B1' := int_lip μP (m1 hO') (measurable_const (a := (0 : ℝ))) hwm (A := Mo') (A' := 0) (W := exp (β * B))
    (fun U => by rw [p1]; exact hb' _) (fun U => by simp) hw0 hwW (fun U => by rw [p1]; simpa using hb' _)
  simp only [zero_mul, integral_zero, sub_zero] at B1 B1'
  unfold Wcorr
  rw [hZe] at hZ ⊢
  set Z := ∫ U, w U ∂μP
  set A2 := ∫ U, (∏ t, G2 a τ O t (y U t)) * w U ∂μP
  set A2' := ∫ U, (∏ t, G2 a τ O' t (y U t)) * w U ∂μP
  set A1 := ∫ U, (∏ t, G1 a O t (y U t)) * w U ∂μP
  set A1' := ∫ U, (∏ t, G1 a O' t (y U t)) * w U ∂μP
  have e2 : |A2 / Z - A2' / Z| ≤ (Mo + Mo') * δ := by
    rw [← sub_div, abs_div, abs_of_pos hZ, div_le_iff₀ hZ]; exact I2
  have e1 : |A1 / Z - A1' / Z| ≤ δ := by
    rw [← sub_div, abs_div, abs_of_pos hZ, div_le_iff₀ hZ]; exact I1
  have f1 : |A1 / Z| ≤ Mo := by rw [abs_div, abs_of_pos hZ, div_le_iff₀ hZ]; exact B1
  have f1' : |A1' / Z| ≤ Mo' := by rw [abs_div, abs_of_pos hZ, div_le_iff₀ hZ]; exact B1'
  have sq : |(A1 / Z) ^ 2 - (A1' / Z) ^ 2| ≤ δ * (Mo + Mo') := by
    rw [sq_sub_sq, abs_mul, mul_comm δ]
    exact mul_le_mul ((abs_add_le _ _).trans (add_le_add f1 f1')) e1 (abs_nonneg _) (by linarith)
  calc |A2 / Z - (A1 / Z) ^ 2 - (A2' / Z - (A1' / Z) ^ 2)|
      ≤ |A2 / Z - A2' / Z| + |(A1 / Z) ^ 2 - (A1' / Z) ^ 2| := by
        have e : A2 / Z - (A1 / Z) ^ 2 - (A2' / Z - (A1' / Z) ^ 2) =
            (A2 / Z - A2' / Z) - ((A1 / Z) ^ 2 - (A1' / Z) ^ 2) := by ring
        rw [e]; exact abs_sub _ _
    _ ≤ (Mo + Mo') * δ + δ * (Mo + Mo') := add_le_add e2 sq
    _ = 2 * (Mo + Mo') * δ := by ring

/-- **Fortsetzung der gemeinsamen Konvergenz** auf jede Observable, die gleichmäßig (in N, p und der
Konfiguration) durch Observablen der abzählbaren Familie approximiert wird: dieselben Teilfolgen. -/
theorem YM_TONN_wilson_dense_extend {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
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
    (Os : (N p : ℕ) → (Spa (n := nS (2 ^ (jSc a L0 N p + 1) * L0 N p)) 0 → G) → ℝ)
    (hOsm : ∀ N p, Measurable (Os N p)) {Ms M : ℝ} (hOs : ∀ N p x, |Os N p x| ≤ Ms)
    (Fj : ℕ → Ob) (hMj : ∀ j, Mo (Fj j) ≤ M) (δ : ℕ → ℝ) (hδ : Tendsto δ atTop (𝓝 0))
    (happ : ∀ j N p x, |Os N p x - O (Fj j) N p x| ≤ δ j) :
    ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ ∃ φ : ℕ → ℕ → ℕ, (∀ k, StrictMono (φ k)) ∧ ∀ t : ℝ, 0 ≤ t → ∃ Lt : ℝ,
      ∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop,
        |Wcorr η rt (β (φ k n) (ψ k)) (2 ^ (jSc a L0 (φ k n) (ψ k) + 1) * L0 (φ k n) (ψ k))
            (Os (φ k n) (ψ k)) ⌊t / a (φ k n)⌋₊ - Lt| < ε := by
  obtain ⟨ψ, hψ, φ, hφ, Pb, wb, hall⟩ := YM_TONN_JointLimit.YM_TONN_wilson_posTime_gap_joint η H β hβ a ha ha0 L0 ℓ0 hphys R3entry O hOm Mo hOb
  refine ⟨ψ, hψ, φ, hφ, fun t ht => ?_⟩
  have hcl : ∀ j k n, |Wcorr η rt (β (φ k n) (ψ k)) (2 ^ (jSc a L0 (φ k n) (ψ k) + 1) * L0 (φ k n) (ψ k))
        (Os (φ k n) (ψ k)) ⌊t / a (φ k n)⌋₊ -
      Wcorr η rt (β (φ k n) (ψ k)) (2 ^ (jSc a L0 (φ k n) (ψ k) + 1) * L0 (φ k n) (ψ k))
        (O (Fj j) (φ k n) (ψ k)) ⌊t / a (φ k n)⌋₊| ≤ 2 * (Ms + M) * δ j := by
    intro j k n
    refine (YM_TONN_Wcorr_lipschitz η H (hβ _ _) _ (hOsm _ _) (hOm _ _ _) (hOs _ _) (hOb _ _ _)
      (happ j _ _) _).trans ?_
    have hδj : 0 ≤ δ j := (abs_nonneg _).trans (happ j 0 0 fun _ => 1)
    exact mul_le_mul_of_nonneg_right (by linarith [hMj j]) hδj
  have hδ' : Tendsto (fun j => 2 * (Ms + M) * δ j) atTop (𝓝 0) := by
    simpa using hδ.const_mul (2 * (Ms + M))
  rcases ht.lt_or_eq with htp | ht0
  · obtain ⟨Lb, -, hLb⟩ := YM_TONN_iter_extend _ _ _ (fun j => wb (Fj j) * ∫ u, (u : ℝ) ^ t ∂(Pb (Fj j) : Measure I))
      hδ' hcl (fun j => ((hall (Fj j)).2.2.2 t htp).2)
    exact ⟨Lb, hLb⟩
  · subst ht0
    obtain ⟨Lb, -, hLb⟩ := YM_TONN_iter_extend _ _ _ (fun j => wb (Fj j)) hδ' hcl
      (fun j => (hall (Fj j)).2.2.1)
    exact ⟨Lb, hLb⟩

end Wilson

end YM001.YM_TONN_DenseExtension
