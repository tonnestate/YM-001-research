/-
YM_TONN_ formalization, YM-001 (2026-12-19).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Complete axial gauge on the periodic 4D box: tree `T = {(x,μ) : x_μ ≠ last, x_ν = 0 ∀ ν < μ}`,
path products `P` along the axes 3 → 2 → 1 → 0, gauge-fixed links `V` (= 1 on the tree), plaquette
conjugation, and measure preservation of `U ↦ (U on T, V off T)` for a bi-invariant probability measure.
Standard axioms only.
-/
import YM001.YM_TONN_WilsonLattice

open Function Finset MeasureTheory

namespace YM001.YM_TONN_Axial

open YM001.YM_TONN_WilsonLattice

variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)]

/-- `x_μ` is the last coordinate. -/
def lst (x : Site n) (μ : Fin 4) : Prop := (x μ).val + 1 = n μ

instance (x : Site n) (μ : Fin 4) : Decidable (lst x μ) := by unfold lst; infer_instance

/-- Tree links of the complete axial gauge. -/
def isTree (e : Site n × Fin 4) : Prop := ¬ lst e.1 e.2 ∧ ∀ ν, ν < e.2 → e.1 ν = 0

/-- Holonomy links `((last) μ̂, μ)`. -/
def isH (e : Site n × Fin 4) : Prop := lst e.1 e.2 ∧ ∀ ν, ν ≠ e.2 → e.1 ν = 0

instance (e : Site n × Fin 4) : Decidable (isTree e) := by unfold isTree; infer_instance
instance (e : Site n × Fin 4) : Decidable (isH e) := by unfold isH; infer_instance

lemma not_isTree_of_isH {e : Site n × Fin 4} (h : isH e) : ¬ isTree e := fun ht => ht.1 h.1

/-- Base point of the `μ`-line through `x`: coordinates below `μ` zero, above `μ` from `x`. -/
def base (x : Site n) (μ : Fin 4) : Site n := fun ν => if ν < μ then 0 else x ν

/-- Point `j` on the `μ`-line through `x`. -/
def pt (x : Site n) (μ : Fin 4) (j : Fin (n μ)) : Site n := update (base x μ) μ j

lemma pt_congr {x y : Site n} {μ : Fin 4} (h : ∀ κ, μ < κ → y κ = x κ) (j : Fin (n μ)) :
    pt y μ j = pt x μ j := by
  funext κ
  unfold pt base
  by_cases hκ : κ = μ
  · subst hκ; simp
  · rw [update_of_ne hκ, update_of_ne hκ]
    by_cases hl : κ < μ
    · simp [hl]
    · simp only [hl, if_false]
      exact h κ (lt_of_le_of_ne (not_lt.1 hl) (Ne.symm hκ))

lemma pt_self {x : Site n} {μ : Fin 4} (h : ∀ ν, ν < μ → x ν = 0) : pt x μ (x μ) = x := by
  funext κ
  unfold pt base
  by_cases hκ : κ = μ
  · subst hκ; simp
  · rw [update_of_ne hκ]
    by_cases hl : κ < μ
    · simp [hl, h κ hl]
    · simp [hl]

/-- `k mod n_μ` as an element of `Fin (n μ)`. -/
def fn (μ : Fin 4) (k : ℕ) : Fin (n μ) := ⟨k % n μ, Nat.mod_lt _ (Nat.pos_of_ne_zero (NeZero.ne _))⟩

lemma fn_val (μ : Fin 4) (a : Fin (n μ)) : fn μ a.val = a := Fin.ext (Nat.mod_eq_of_lt a.isLt)

lemma val_fn {μ : Fin 4} {k : ℕ} (h : k < n μ) : (fn (n := n) μ k).val = k := Nat.mod_eq_of_lt h

variable {G : Type*} [Group G]

/-- Ordered product of the first `k` links of the `μ`-line through `x`. -/
def lp (U : Site n × Fin 4 → G) (x : Site n) (μ : Fin 4) : ℕ → G
  | 0 => 1
  | k + 1 => lp U x μ k * U (pt x μ (fn μ k), μ)

/-- Path product from the origin to `x` (axes 3, 2, 1, 0). -/
def P (U : Site n × Fin 4 → G) (x : Site n) : G :=
  lp U x 3 (x 3).val * lp U x 2 (x 2).val * lp U x 1 (x 1).val * lp U x 0 (x 0).val

lemma lp_congr {x y : Site n} {μ : Fin 4} (h : ∀ κ, μ < κ → y κ = x κ) (U : Site n × Fin 4 → G)
    (k : ℕ) : lp U y μ k = lp U x μ k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [lp, ih, pt_congr h]

lemma val_succ {m : ℕ} [NeZero m] (a : Fin m) (h : a.val + 1 ≠ m) : (a + 1).val = a.val + 1 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (NeZero.ne m)
  have hlt : a < Fin.last k := by
    rw [Fin.lt_def, Fin.val_last]; have := a.isLt; omega
  exact Fin.val_add_one_of_lt hlt

lemma shift_self (x : Site n) (μ : Fin 4) : shift x μ μ = x μ + 1 := by
  unfold shift; simp

lemma shift_ne (x : Site n) {μ ν : Fin 4} (h : ν ≠ μ) : shift x μ ν = x ν := by
  unfold shift; rw [update_of_ne h]

lemma shift_comm (x : Site n) (μ ν : Fin 4) : shift (shift x μ) ν = shift (shift x ν) μ := by
  by_cases h : μ = ν
  · subst h; rfl
  · funext κ
    by_cases h1 : κ = μ
    · subst h1
      rw [shift_ne _ h, shift_self, shift_self, shift_ne _ h]
    · by_cases h2 : κ = ν
      · subst h2
        rw [shift_self, shift_ne _ (Ne.symm h), shift_ne _ h1, shift_self]
      · rw [shift_ne _ h2, shift_ne _ h1, shift_ne _ h1, shift_ne _ h2]

/-- **Path product along a tree link.** -/
theorem P_shift (U : Site n × Fin 4 → G) {x : Site n} {μ : Fin 4} (h : isTree (x, μ)) :
    P U (shift x μ) = P U x * U (x, μ) := by
  obtain ⟨hl, hz⟩ := h
  simp only at hl hz
  have hgt : ∀ ν, μ < ν → lp U (shift x μ) ν (shift x μ ν).val = lp U x ν (x ν).val := by
    intro ν hν
    rw [shift_ne _ (ne_of_gt hν)]
    exact lp_congr (fun κ hκ => shift_ne _ (ne_of_gt (hν.trans hκ))) U _
  have hlt : ∀ ν, ν < μ → lp U (shift x μ) ν (shift x μ ν).val = 1 ∧ lp U x ν (x ν).val = 1 := by
    intro ν hν
    rw [shift_ne _ (ne_of_lt hν), hz ν hν]
    exact ⟨rfl, rfl⟩
  have heq : lp U (shift x μ) μ (shift x μ μ).val = lp U x μ (x μ).val * U (x, μ) := by
    rw [shift_self, val_succ _ hl]
    simp only [lp]
    rw [lp_congr (fun κ hκ => shift_ne _ (ne_of_gt hκ)) U,
      pt_congr (fun κ hκ => shift_ne _ (ne_of_gt hκ)), fn_val, pt_self hz]
  unfold P
  rcases (by decide : ∀ μ : Fin 4, μ = 0 ∨ μ = 1 ∨ μ = 2 ∨ μ = 3) μ with rfl | rfl | rfl | rfl
  · rw [heq, hgt 1 (by decide), hgt 2 (by decide), hgt 3 (by decide)]; group
  · rw [heq, hgt 2 (by decide), hgt 3 (by decide), (hlt 0 (by decide)).1, (hlt 0 (by decide)).2]
    group
  · rw [heq, hgt 3 (by decide), (hlt 0 (by decide)).1, (hlt 0 (by decide)).2,
      (hlt 1 (by decide)).1, (hlt 1 (by decide)).2]
    group
  · rw [heq, (hlt 0 (by decide)).1, (hlt 0 (by decide)).2,
      (hlt 1 (by decide)).1, (hlt 1 (by decide)).2, (hlt 2 (by decide)).1, (hlt 2 (by decide)).2]
    group

/-- Gauge-fixed links. -/
def V (U : Site n × Fin 4 → G) (e : Site n × Fin 4) : G :=
  P U e.1 * U e * (P U (shift e.1 e.2))⁻¹

theorem V_tree (U : Site n × Fin 4 → G) {e : Site n × Fin 4} (h : isTree e) : V U e = 1 := by
  obtain ⟨x, μ⟩ := e
  unfold V
  rw [P_shift U h]; group

/-- **Plaquettes are conjugated by the gauge fixing.** -/
theorem plaq_V (U : Site n × Fin 4 → G) (x : Site n) (μ ν : Fin 4) :
    plaq (V U) x μ ν = P U x * plaq U x μ ν * (P U x)⁻¹ := by
  unfold plaq V
  simp only
  rw [shift_comm x ν μ]
  group

/-- `P` only depends on tree links. -/
theorem P_congr {U U' : Site n × Fin 4 → G} (h : ∀ e, isTree e → U e = U' e) (x : Site n) :
    P U x = P U' x := by
  have key : ∀ μ k, k ≤ (x μ).val → lp U x μ k = lp U' x μ k := by
    intro μ k
    induction k with
    | zero => intro _; rfl
    | succ k ih =>
      intro hk
      simp only [lp]
      rw [ih (by omega)]
      congr 1
      apply h
      refine ⟨?_, fun ν hν => ?_⟩
      · unfold lst pt; simp only [update_self]
        have : (fn (n := n) μ k).val = k := val_fn (by have := (x μ).isLt; omega)
        rw [this]; have := (x μ).isLt; omega
      · show pt x μ (fn μ k) ν = 0
        unfold pt base; rw [update_of_ne (ne_of_lt hν)]; simp [hν]
  unfold P
  rw [key 3 _ le_rfl, key 2 _ le_rfl, key 1 _ le_rfl, key 0 _ le_rfl]

section Measure

variable [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

lemma measurable_lp (x : Site n) (μ : Fin 4) (k : ℕ) :
    Measurable fun U : Site n × Fin 4 → G => lp U x μ k := by
  induction k with
  | zero => exact measurable_const
  | succ k ih => exact ih.mul (measurable_pi_apply _)

lemma measurable_P (x : Site n) : Measurable fun U : Site n × Fin 4 → G => P U x := by
  unfold P
  exact (((measurable_lp x 3 _).mul (measurable_lp x 2 _)).mul (measurable_lp x 1 _)).mul
    (measurable_lp x 0 _)

/-- Tree links kept, other links gauge-fixed. -/
def Ψ (U : Site n × Fin 4 → G) : Site n × Fin 4 → G := fun e => if isTree e then U e else V U e

/-- Tree links set to `1`. -/
def κ (W : Site n × Fin 4 → G) : Site n × Fin 4 → G := fun e => if isTree e then 1 else W e

lemma V_eq_κΨ (U : Site n × Fin 4 → G) : V U = κ (Ψ U) := by
  funext e
  unfold κ Ψ
  by_cases h : isTree e
  · simp [h, V_tree U h]
  · simp [h]

/-- **Axial gauge fixing is measure preserving.** -/
theorem mp_Ψ (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant]
    [η.IsMulRightInvariant] :
    MeasurePreserving (Ψ (n := n) (G := G)) (Measure.pi fun _ => η) (Measure.pi fun _ => η) := by
  let e := MeasurableEquiv.piEquivPiSubtypeProd (fun _ : Site n × Fin 4 => G) isTree
  have mpe : MeasurePreserving e (Measure.pi fun _ => η)
      ((Measure.pi fun _ : {a // isTree a} => η).prod (Measure.pi fun _ : {a // ¬ isTree a} => η)) :=
    measurePreserving_piEquivPiSubtypeProd (fun _ => η) isTree
  let U0 : ({a // isTree a} → G) → Site n × Fin 4 → G := fun a => e.symm (a, fun _ => 1)
  have hU0 : Measurable U0 := e.symm.measurable.comp (measurable_id.prodMk measurable_const)
  let φ : ({a // isTree a} → G) → ({a // ¬ isTree a} → G) → ({a // ¬ isTree a} → G) :=
    fun a b s => P (U0 a) s.1.1 * b s * (P (U0 a) (shift s.1.1 s.1.2))⁻¹
  have hφm : Measurable (uncurry φ) := by
    refine measurable_pi_iff.mpr fun s => ?_
    exact (((measurable_P _).comp (hU0.comp measurable_fst)).mul
      ((measurable_pi_apply s).comp measurable_snd)).mul
      ((measurable_P _).comp (hU0.comp measurable_fst)).inv
  have hφ : ∀ a, Measure.map (φ a) (Measure.pi fun _ : {a // ¬ isTree a} => η) =
      Measure.pi fun _ => η := fun a =>
    (measurePreserving_pi (fun _ => η) (fun _ => η) fun s =>
      (measurePreserving_mul_right η _).comp (measurePreserving_mul_left η _)).map_eq
  have mpF : MeasurePreserving (fun p : ({a // isTree a} → G) × ({a // ¬ isTree a} → G) =>
      (p.1, φ p.1 p.2)) ((Measure.pi fun _ => η).prod (Measure.pi fun _ => η))
      ((Measure.pi fun _ => η).prod (Measure.pi fun _ => η)) :=
    (MeasurePreserving.id _).skew_product hφm (Filter.Eventually.of_forall hφ)
  have hΨ : Ψ (n := n) (G := G) = e.symm ∘ (fun p => (p.1, φ p.1 p.2)) ∘ e := by
    funext U t
    have hsym : ∀ (a : {a // isTree a} → G) (b : {a // ¬ isTree a} → G) (t : Site n × Fin 4),
        e.symm (a, b) t = if h : isTree t then a ⟨t, h⟩ else b ⟨t, h⟩ := fun a b t => by
      simp [e, MeasurableEquiv.piEquivPiSubtypeProd, Equiv.piEquivPiSubtypeProd]
    have hP : ∀ x, P (U0 (fun t : {a // isTree a} => U t.1)) x = P U x := fun x =>
      P_congr (fun s hs => by simp [U0, hsym, hs]) x
    simp only [comp_apply]
    rw [hsym]
    unfold Ψ
    by_cases ht : isTree t
    · simp [ht, e, MeasurableEquiv.piEquivPiSubtypeProd, Equiv.piEquivPiSubtypeProd]
    · simp only [ht, dite_false, ite_false, not_false_eq_true]
      simp only [φ, e, MeasurableEquiv.piEquivPiSubtypeProd, Equiv.piEquivPiSubtypeProd,
        MeasurableEquiv.coe_mk, Equiv.coe_fn_mk]
      rw [hP, hP]
      rfl
  rw [hΨ]
  exact (mpe.symm _).comp (mpF.comp mpe)

/-- **Measure of a gauge-invariant event in the axial gauge.** -/
theorem measure_axial (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant]
    [η.IsMulRightInvariant] (F : (Site n × Fin 4 → G) → Prop)
    (hF : ∀ U, F U ↔ F (V U)) (hm : MeasurableSet {W : Site n × Fin 4 → G | F (κ W)}) :
    (Measure.pi fun _ => η) {U | F U} = (Measure.pi fun _ => η) {W | F (κ W)} := by
  have : {U : Site n × Fin 4 → G | F U} = Ψ ⁻¹' {W | F (κ W)} := by
    ext U; simp only [Set.mem_setOf_eq, Set.mem_preimage, hF U, V_eq_κΨ]
  rw [this, (mp_Ψ η).measure_preimage hm.nullMeasurableSet]

end Measure

end YM001.YM_TONN_Axial
