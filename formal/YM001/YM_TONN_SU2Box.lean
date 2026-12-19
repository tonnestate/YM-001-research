/-
YM_TONN_ formalization, YM-001 (2026-12-19).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Volume bounds for the SU(2) Wilson box of arbitrary size: twisted sublevel sets have measure
`O(t^{9/2 + 3m/2})`, untwisted sublevel sets have measure `≥ c β^{-(3 + 3m/2)}`, where `m` counts the
links that are neither tree nor holonomy links. Proof: axial gauge (measure preserving), propagation to
the single-site holonomy problem, G3 ball volumes and the certified single-site bounds.
Standard axioms only.
-/
import YM001.YM_TONN_AxialSU2
import YM001.YM_TONN_SU2Single

open Function Finset MeasureTheory Metric Quaternion
open scoped Quaternion Pointwise

noncomputable section

namespace YM001.YM_TONN_SU2Box

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_Axial YM001.YM_TONN_AxialSU2 YM001.YM_TONN_SU2
  YM001.YM_TONN_SU2Single

variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)]

/-! ### Right invariance of the SU(2) Haar measure -/

/-- Right multiplication by a unit quaternion, as a linear isometry of `ℍ`. -/
def rmul (g : SU2) : ℍ ≃ₗᵢ[ℝ] ℍ where
  toFun x := x * (g : ℍ)
  invFun x := x * (g : ℍ)⁻¹
  map_add' x y := add_mul x y _
  map_smul' r x := by simp
  left_inv x := by simp [mul_assoc, mul_inv_cancel₀ (ne_zero_su2 g)]
  right_inv x := by simp [mul_assoc, inv_mul_cancel₀ (ne_zero_su2 g)]
  norm_map' x := by simp [norm_mul]

lemma image_rmul (g : SU2) (s : Set SU2) :
    Set.Ioo (0 : ℝ) 1 • ((↑) '' ((fun x : SU2 => x * g) ⁻¹' s) : Set ℍ) =
      (rmul g) ⁻¹' (Set.Ioo (0 : ℝ) 1 • ((↑) '' s)) := by
  ext x
  simp only [Set.mem_smul, Set.mem_image, Set.mem_preimage]
  constructor
  · rintro ⟨r, hr, _, ⟨y, hy, rfl⟩, rfl⟩
    refine ⟨r, hr, _, ⟨y * g, hy, rfl⟩, ?_⟩
    change r • ((y : ℍ) * g) = (r • (y : ℍ)) * g
    simp
  · rintro ⟨r, hr, _, ⟨w, hw, rfl⟩, hx⟩
    refine ⟨r, hr, _, ⟨w * g⁻¹, by simpa using hw, rfl⟩, ?_⟩
    change r • (w : ℍ) = x * g at hx
    change r • ((w : ℍ) * (g : ℍ)⁻¹) = x
    rw [← smul_mul_assoc, hx]
    simp [mul_assoc, mul_inv_cancel₀ (ne_zero_su2 g)]

lemma toSphere_map_mul_right (g : SU2) :
    ((volume : Measure ℍ).toSphere).map (fun x : SU2 => x * g) = (volume : Measure ℍ).toSphere := by
  have hm : Measurable fun x : SU2 => x * g := measurable_mul_const g
  ext s hs
  rw [Measure.map_apply hm hs, Measure.toSphere_apply' _ (hm hs), Measure.toSphere_apply' _ hs,
    image_rmul]
  congr 1
  exact (LinearIsometryEquiv.measurePreserving (rmul g)).measure_preimage_emb
    (rmul g).toHomeomorph.measurableEmbedding _

instance : haarSU2.IsMulRightInvariant := by
  refine ⟨fun g => ?_⟩
  unfold haarSU2
  rw [Measure.map_smul, toSphere_map_mul_right]
  all_goals exact (measurable_mul_const g).aemeasurable

/-! ### Deficits -/

/-- Deficit with plaquette signs `s`. -/
def Def (s : Site n → Fin 4 → Fin 4 → SU2) (U : Site n × Fin 4 → SU2) : ℝ :=
  ∑ x, ∑ μ, ∑ ν, if μ = ν then 0 else dist (plaq U x μ ν) (s x μ ν) ^ 2 / 4

/-- Trivial signs. -/
def one4 : Site n → Fin 4 → Fin 4 → SU2 := fun _ _ _ => 1

lemma neg_one_central (g : SU2) : g * (-1) = (-1) * g := by
  apply Subtype.ext; simp [Metric.unitSphere.coe_mul]

lemma central_of {s : SU2} (hs : s = 1 ∨ s = -1) (g : SU2) : g * s = s * g := by
  rcases hs with rfl | rfl
  · simp
  · exact neg_one_central g

lemma σ_sign (x : Site n) (μ ν : Fin 4) : σ x μ ν = 1 ∨ σ x μ ν = -1 := by
  unfold σ; split_ifs <;> simp

lemma dist_conj (g P s : SU2) (hs : s = 1 ∨ s = -1) : dist (g * P * g⁻¹) s = dist P s := by
  have : s = g * s * g⁻¹ := by rw [central_of hs g, mul_assoc, mul_inv_cancel, mul_one]
  rw [this, dist_mul_right_su2, dist_mul_left_su2, ← this]

lemma Def_V (s : Site n → Fin 4 → Fin 4 → SU2) (hs : ∀ x μ ν, s x μ ν = 1 ∨ s x μ ν = -1)
    (U : Site n × Fin 4 → SU2) : Def s (V U) = Def s U := by
  unfold Def
  refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun μ _ =>
    Finset.sum_congr rfl fun ν _ => ?_
  rw [plaq_V, dist_conj _ _ _ (hs x μ ν)]

lemma Def_nonneg (s : Site n → Fin 4 → Fin 4 → SU2) (U : Site n × Fin 4 → SU2) : 0 ≤ Def s U := by
  unfold Def
  refine Finset.sum_nonneg fun x _ => Finset.sum_nonneg fun μ _ => Finset.sum_nonneg fun ν _ => ?_
  split_ifs <;> positivity

lemma term_le_Def (s : Site n → Fin 4 → Fin 4 → SU2) (U : Site n × Fin 4 → SU2) (x : Site n)
    {μ ν : Fin 4} (h : μ ≠ ν) : dist (plaq U x μ ν) (s x μ ν) ^ 2 / 4 ≤ Def s U := by
  unfold Def
  have hnn : ∀ x' μ' ν', 0 ≤ (if μ' = ν' then (0 : ℝ) else dist (plaq U x' μ' ν') (s x' μ' ν') ^ 2 / 4) :=
    fun _ _ _ => by split_ifs <;> positivity
  calc dist (plaq U x μ ν) (s x μ ν) ^ 2 / 4
      = (if μ = ν then 0 else dist (plaq U x μ ν) (s x μ ν) ^ 2 / 4) := by simp [h]
    _ ≤ ∑ ν', (if μ = ν' then 0 else dist (plaq U x μ ν') (s x μ ν') ^ 2 / 4) :=
        Finset.single_le_sum (fun ν' _ => hnn x μ ν') (mem_univ ν)
    _ ≤ ∑ μ', ∑ ν', (if μ' = ν' then 0 else dist (plaq U x μ' ν') (s x μ' ν') ^ 2 / 4) :=
        Finset.single_le_sum (fun μ' _ => Finset.sum_nonneg fun ν' _ => hnn x μ' ν') (mem_univ μ)
    _ ≤ _ := Finset.single_le_sum (fun x' _ => Finset.sum_nonneg fun μ' _ =>
        Finset.sum_nonneg fun ν' _ => hnn x' μ' ν') (mem_univ x)

lemma plaq_diag (U : Site n × Fin 4 → SU2) (x : Site n) (μ : Fin 4) : plaq U x μ μ = 1 := by
  unfold plaq; group

lemma σ_diag (x : Site n) (μ : Fin 4) : σ x μ μ = 1 := by
  unfold σ tw; rw [if_neg]; rintro ⟨⟨h1, h2⟩ | ⟨h1, h2⟩, -, -⟩ <;> (subst h1; exact absurd h2 (by decide))

/-- Every plaquette is `2√t`-close to its sign when the twisted deficit is below `t`. -/
lemma plaq_close (U : Site n × Fin 4 → SU2) (t : ℝ) (ht : Def σ U < t) (x : Site n) (μ ν : Fin 4) :
    dist (plaq U x μ ν) (σ x μ ν) ≤ 2 * Real.sqrt t := by
  by_cases h : μ = ν
  · subst h; rw [plaq_diag, σ_diag, dist_self]; positivity
  have h1 := (term_le_Def σ U x h).trans ht.le
  have h2 : dist (plaq U x μ ν) (σ x μ ν) ^ 2 ≤ (2 * Real.sqrt t) ^ 2 := by
    rw [mul_pow, Real.sq_sqrt (by have := Def_nonneg σ U; linarith)]; linarith
  nlinarith [dist_nonneg (x := plaq U x μ ν) (y := σ x μ ν), Real.sqrt_nonneg t]

/-! ### Single-site deficits as commutator distances -/

/-- Group commutator in SU(2). -/
def cm (a b : SU2) : SU2 := a * b * a⁻¹ * b⁻¹

lemma dm_eq (a b : SU2) : dm a b = dist (cm a b) 1 ^ 2 / 2 := by
  unfold dm cm
  rw [dist_su2, ← comm_plaq _ _ (norm_su2 a) (norm_su2 b)]
  simp [Metric.unitSphere.coe_mul, coe_inv_su2]

lemma dp_eq (a b : SU2) : dp a b = dist (cm a b) (-1) ^ 2 / 2 := by
  unfold dp cm
  rw [dist_su2, ← twist_plaq _ _ (norm_su2 a) (norm_su2 b)]
  congr 2
  simp only [Metric.unitSphere.coe_mul, coe_inv_su2, coe_neg_sphere]
  rw [show (((1 : SU2)) : ℍ) = 1 from rfl, sub_neg_eq_add, neg_sub_left, norm_neg, add_comm]

lemma cm_self (a : SU2) : cm a a = 1 := by unfold cm; group

lemma dist_cm_swap (a b : SU2) : dist (cm b a) 1 = dist (cm a b) 1 := by
  have : cm b a = (cm a b)⁻¹ := by unfold cm; group
  rw [this, dist_inv_one_su2]

/-- Holonomy vector of a configuration. -/
def hv (W : Site n × Fin 4 → SU2) : Ω4 :=
  (W (Hs 0, 0), (W (Hs 1, 1), (W (Hs 2, 2), W (Hs 3, 3))))

lemma measurable_hv : Measurable (hv (n := n)) := by
  unfold hv
  exact (measurable_pi_apply _).prodMk ((measurable_pi_apply _).prodMk
    ((measurable_pi_apply _).prodMk (measurable_pi_apply _)))

lemma isH_Hs (μ : Fin 4) : isH (Hs (n := n) μ, μ) := by
  refine ⟨?_, fun ν hν => ?_⟩
  · unfold lst Hs; simp only [update_self]; exact lst_lastF μ
  · unfold Hs; simp only; rw [update_of_ne hν]

lemma hol_κ (W : Site n × Fin 4 → SU2) (μ : Fin 4) : hol (κ W) μ = W (Hs μ, μ) := by
  unfold hol κ; rw [if_neg (not_isTree_of_isH (isH_Hs μ))]

lemma κ_tree (W : Site n × Fin 4 → SU2) : ∀ e, isTree e → κ W e = 1 := fun e h => by
  unfold κ; rw [if_pos h]

lemma lst_Cs_01 : lst (Cs (n := n) 0 1) 0 ∧ lst (Cs (n := n) 0 1) 1 :=
  ⟨lst_Cs_μ (by decide), lst_Cs_ν 0 1⟩

/-- **Upper containment.** -/
theorem upper_contain (W : Site n × Fin 4 → SU2) (t : ℝ) (ht0 : 0 < t) (ht : Def σ (κ W) < t) :
    Dtw (hv W) < (12 * (4 * 3 ^ (4 * Msz n) + 1) ^ 2 + 1) * t ∧
    ∀ e, ¬ isTree e → dist (W e) (tgt (hol (κ W)) e) ≤ 3 ^ (4 * Msz n) * (2 * Real.sqrt t) := by
  set C : ℝ := 4 * 3 ^ (4 * Msz n) + 1
  have hpl := plaq_close (κ W) t ht
  refine ⟨?_, fun e he => ?_⟩
  · have hc : ∀ μ ν, μ ≠ ν → dist (cm (W (Hs μ, μ)) (W (Hs ν, ν))) (σ (Cs (n := n) μ ν) μ ν) ≤
        C * (2 * Real.sqrt t) := fun μ ν h => by
      have := corner (κ W) (κ_tree W) _ hpl h
      simpa only [hol_κ, cm] using this
    have s01 : σ (Cs (n := n) 0 1) 0 1 = -1 := by
      unfold σ tw; rw [if_pos ⟨Or.inl ⟨rfl, rfl⟩, lst_Cs_01⟩]
    have s1 : ∀ μ ν : Fin 4, μ ≠ 0 ∨ ν ≠ 1 → μ ≠ 1 ∨ ν ≠ 0 → σ (Cs (n := n) μ ν) μ ν = 1 :=
      fun μ ν h1 h2 => by
        unfold σ tw; rw [if_neg]
        rintro ⟨⟨a, b⟩ | ⟨a, b⟩, -, -⟩
        · rcases h1 with h | h <;> contradiction
        · rcases h2 with h | h <;> contradiction
    have hq : ∀ a b : SU2, dist a b ≤ C * (2 * Real.sqrt t) → dist a b ^ 2 / 2 ≤ 2 * C ^ 2 * t :=
      fun a b h => by
        have h0 : 0 ≤ dist a b := dist_nonneg
        have : dist a b ^ 2 ≤ (C * (2 * Real.sqrt t)) ^ 2 := pow_le_pow_left₀ h0 h 2
        rw [mul_pow, mul_pow, Real.sq_sqrt ht0.le] at this
        linarith
    have e01 := hq _ _ (s01 ▸ hc 0 1 (by decide))
    have e02 := hq _ _ (s1 0 2 (by decide) (by decide) ▸ hc 0 2 (by decide))
    have e03 := hq _ _ (s1 0 3 (by decide) (by decide) ▸ hc 0 3 (by decide))
    have e12 := hq _ _ (s1 1 2 (by decide) (by decide) ▸ hc 1 2 (by decide))
    have e13 := hq _ _ (s1 1 3 (by decide) (by decide) ▸ hc 1 3 (by decide))
    have e23 := hq _ _ (s1 2 3 (by decide) (by decide) ▸ hc 2 3 (by decide))
    unfold Dtw hv
    simp only
    rw [dp_eq, dm_eq, dm_eq, dm_eq, dm_eq, dm_eq]
    nlinarith
  · have := propagate' (κ W) (κ_tree W) _ hpl e
    unfold κ at this ⊢
    rwa [if_neg he] at this

/-- Holonomy commutators from the untwisted single-site deficit. -/
lemma cm_of_Dun (p : Ω4) (s : ℝ) (hs : Dun p < s) :
    ∀ μ ν : Fin 4, dist (cm (![p.1, p.2.1, p.2.2.1, p.2.2.2] μ) (![p.1, p.2.1, p.2.2.1, p.2.2.2] ν)) 1 ≤
      Real.sqrt (2 * s) := by
  have hd : ∀ a b : SU2, dm a b ≤ Dun p → dist (cm a b) 1 ≤ Real.sqrt (2 * s) := fun a b h => by
    rw [dm_eq] at h
    apply Real.le_sqrt_of_sq_le
    linarith
  have n1 := dm_nonneg p.1 p.2.1
  have n2 := dm_nonneg p.1 p.2.2.1
  have n3 := dm_nonneg p.1 p.2.2.2
  have n4 := dm_nonneg p.2.1 p.2.2.1
  have n5 := dm_nonneg p.2.1 p.2.2.2
  have n6 := dm_nonneg p.2.2.1 p.2.2.2
  have d01 := hd _ _ (show dm p.1 p.2.1 ≤ Dun p by unfold Dun; linarith)
  have d02 := hd _ _ (show dm p.1 p.2.2.1 ≤ Dun p by unfold Dun; linarith)
  have d03 := hd _ _ (show dm p.1 p.2.2.2 ≤ Dun p by unfold Dun; linarith)
  have d12 := hd _ _ (show dm p.2.1 p.2.2.1 ≤ Dun p by unfold Dun; linarith)
  have d13 := hd _ _ (show dm p.2.1 p.2.2.2 ≤ Dun p by unfold Dun; linarith)
  have d23 := hd _ _ (show dm p.2.2.1 p.2.2.2 ≤ Dun p by unfold Dun; linarith)
  have z : 0 ≤ Real.sqrt (2 * s) := Real.sqrt_nonneg _
  intro μ ν
  fin_cases μ <;> fin_cases ν <;>
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, cm_self, dist_self,
      dist_cm_swap] <;> first | exact z | assumption | (rw [dist_cm_swap]; assumption)

/-- **Lower containment.** -/
theorem lower_contain (W : Site n × Fin 4 → SU2) (ρ s : ℝ) (hρ : 0 ≤ ρ) (hs : Dun (hv W) < s)
    (hW : ∀ e, ¬ isTree e → ¬ isH e → dist (W e) (tgt (hol (κ W)) e) ≤ ρ) :
    Def one4 (κ W) ≤ 4 * Fintype.card (Site n) * (4 * ρ + Real.sqrt (2 * s)) ^ 2 := by
  have hv' : ∀ e, dist (κ W e) (tgt (hol (κ W)) e) ≤ ρ := by
    intro e
    by_cases ht : isTree e
    · rw [κ_tree W e ht]
      have : tgt (hol (κ W)) e = 1 := by unfold tgt; rw [if_neg ht.1]
      rw [this, dist_self]; exact hρ
    by_cases hH : isH e
    · obtain ⟨x, μ⟩ := e
      have hx := isH_site hH
      have : tgt (hol (κ W)) (x, μ) = κ W (x, μ) := by
        unfold tgt hol; rw [if_pos hH.1, hx]
      rw [this, dist_self]; exact hρ
    · have := hW e ht hH
      unfold κ; rwa [if_neg ht]
  have hh : ∀ μ, hol (κ W) μ = ![(hv W).1, (hv W).2.1, (hv W).2.2.1, (hv W).2.2.2] μ := by
    intro μ; rw [hol_κ]; fin_cases μ <;> rfl
  have hδ : ∀ μ ν, dist (hol (κ W) μ * hol (κ W) ν * (hol (κ W) μ)⁻¹ * (hol (κ W) ν)⁻¹) 1 ≤
      Real.sqrt (2 * s) := by
    intro μ ν
    have := cm_of_Dun (hv W) s hs μ ν
    rw [← hh, ← hh] at this
    exact this
  have hp := flat_of_near (κ W) (hol (κ W)) ρ (Real.sqrt (2 * s)) hv' hδ
  set a := 4 * ρ + Real.sqrt (2 * s)
  have ha : 0 ≤ a := by positivity
  unfold Def one4
  calc ∑ x, ∑ μ, ∑ ν, (if μ = ν then (0:ℝ) else dist (plaq (κ W) x μ ν) 1 ^ 2 / 4)
      ≤ ∑ _x : Site n, ∑ _μ : Fin 4, ∑ _ν : Fin 4, a ^ 2 / 4 := by
        refine Finset.sum_le_sum fun x _ => Finset.sum_le_sum fun μ _ =>
          Finset.sum_le_sum fun ν _ => ?_
        split_ifs
        · positivity
        · have := hp x μ ν
          have : dist (plaq (κ W) x μ ν) 1 ^ 2 ≤ a ^ 2 := pow_le_pow_left₀ dist_nonneg this 2
          linarith
    _ = 4 * Fintype.card (Site n) * a ^ 2 := by
        simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; ring

end YM001.YM_TONN_SU2Box
