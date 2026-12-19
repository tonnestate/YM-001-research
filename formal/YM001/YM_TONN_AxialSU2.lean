/-
YM_TONN_ formalization, YM-001 (2026-12-19).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4

Propagation in the complete axial gauge for SU(2): if every plaquette of an axial configuration is
`ε`-close to its sign `σ` (σ = −1 exactly on the twisted (0,1)-plaquettes at `x₀ = x₁ = last`), then
every link is `3^rank ε`-close to its target `c_e(h)` (`h_μ` on last-coordinate links, `1` otherwise),
and the four holonomies `h_μ` satisfy the single-site (twisted) commutator relations up to `O(ε)`.
Conversely, links close to their targets give plaquettes close to `1` or to `[h_μ, h_ν]`.
Standard axioms only.
-/
import YM001.YM_TONN_Axial
import YM001.YM_TONN_SU2

open Function Finset MeasureTheory Metric Quaternion
open scoped Quaternion

noncomputable section

namespace YM001.YM_TONN_AxialSU2

open YM001.YM_TONN_WilsonLattice YM001.YM_TONN_Axial YM001.YM_TONN_SU2

variable {n : Fin 4 → ℕ} [∀ μ, NeZero (n μ)]

/-! ### Metric facts on SU(2) -/

lemma dist_su2 (a b : SU2) : dist a b = ‖(a : ℍ) - (b : ℍ)‖ := by
  rw [Subtype.dist_eq, dist_eq_norm]

lemma dist_mul_left_su2 (a b c : SU2) : dist (a * b) (a * c) = dist b c := by
  rw [dist_su2, dist_su2]
  simp only [Metric.unitSphere.coe_mul]
  rw [← mul_sub, norm_mul, norm_su2, one_mul]

lemma dist_mul_right_su2 (a b c : SU2) : dist (b * a) (c * a) = dist b c := by
  rw [dist_su2, dist_su2]
  simp only [Metric.unitSphere.coe_mul]
  rw [← sub_mul, norm_mul, norm_su2, mul_one]

lemma dist_inv_su2 (a b : SU2) : dist a⁻¹ b⁻¹ = dist a b := by
  have : dist a⁻¹ b⁻¹ = dist (a * a⁻¹ * b) (a * b⁻¹ * b) := by
    rw [mul_assoc a, mul_assoc a, dist_mul_left_su2, dist_mul_right_su2]
  rw [this, mul_inv_cancel, one_mul, inv_mul_cancel_right, dist_comm]

lemma dist_mul_mul_su2 (a b c d : SU2) : dist (a * b) (c * d) ≤ dist a c + dist b d := by
  calc dist (a * b) (c * d) ≤ dist (a * b) (a * d) + dist (a * d) (c * d) := dist_triangle _ _ _
    _ = dist b d + dist a c := by rw [dist_mul_left_su2, dist_mul_right_su2]
    _ = dist a c + dist b d := add_comm _ _

lemma dist_inv_one_su2 (a : SU2) : dist a⁻¹ 1 = dist a 1 := by
  rw [← dist_inv_su2 a 1, inv_one]

lemma dist4_su2 (a b c d a' b' c' d' : SU2) :
    dist (a * b * c⁻¹ * d⁻¹) (a' * b' * c'⁻¹ * d'⁻¹) ≤
      dist a a' + dist b b' + dist c c' + dist d d' := by
  have h1 := dist_mul_mul_su2 (a * b * c⁻¹) d⁻¹ (a' * b' * c'⁻¹) d'⁻¹
  have h2 := dist_mul_mul_su2 (a * b) c⁻¹ (a' * b') c'⁻¹
  have h3 := dist_mul_mul_su2 a b a' b'
  rw [dist_inv_su2] at h1 h2
  linarith

/-! ### Signs, targets, ranks -/

/-- Twisted plaquette: plane (0,1) at `x₀ = x₁ = last`. -/
def tw (x : Site n) (μ ν : Fin 4) : Prop :=
  ((μ = 0 ∧ ν = 1) ∨ (μ = 1 ∧ ν = 0)) ∧ lst x 0 ∧ lst x 1

instance (x : Site n) (μ ν : Fin 4) : Decidable (tw x μ ν) := by unfold tw; infer_instance

/-- Plaquette sign. -/
def σ (x : Site n) (μ ν : Fin 4) : SU2 := if tw x μ ν then -1 else 1

/-- Last value of coordinate `μ`. -/
def lastF (μ : Fin 4) : Fin (n μ) := ⟨n μ - 1, Nat.sub_lt (Nat.pos_of_ne_zero (NeZero.ne _)) one_pos⟩

/-- Site of the holonomy link in direction `μ`. -/
def Hs (μ : Fin 4) : Site n := update (fun _ => 0) μ (lastF μ)

/-- Holonomies of an axial configuration. -/
def hol (v : Site n × Fin 4 → SU2) (μ : Fin 4) : SU2 := v (Hs μ, μ)

/-- Link targets. -/
def tgt (h : Fin 4 → SU2) (e : Site n × Fin 4) : SU2 := if lst e.1 e.2 then h e.2 else 1

/-- Total size `M = Σ n_μ`. -/
def Msz (n : Fin 4 → ℕ) : ℕ := ∑ μ, n μ

/-- Propagation rank. -/
def rank (e : Site n × Fin 4) : ℕ := (3 - e.2.val) * Msz n + ∑ ν, (e.1 ν).val

lemma sum_lt_M (x : Site n) : ∑ ν, (x ν).val < Msz n := by
  unfold Msz
  exact Finset.sum_lt_sum_of_nonempty univ_nonempty fun ν _ => (x ν).isLt

lemma isH_site {x : Site n} {μ : Fin 4} (h : isH (x, μ)) : x = Hs μ := by
  obtain ⟨hl, hz⟩ := h
  simp only at hl hz
  funext κ
  unfold Hs
  by_cases hκ : κ = μ
  · subst hκ
    simp only [update_self]
    exact Fin.ext (by unfold lastF; simp only; unfold lst at hl; omega)
  · rw [update_of_ne hκ]; exact hz κ hκ

/-- Predecessor in direction `ν`. -/
def pre (x : Site n) (ν : Fin 4) : Site n := update x ν (x ν - 1)

lemma shift_pre (x : Site n) (ν : Fin 4) : shift (pre x ν) ν = x := by
  unfold shift pre
  funext κ
  by_cases hκ : κ = ν
  · subst hκ; simp
  · simp [update_of_ne hκ]

lemma pre_ne (x : Site n) {ν κ : Fin 4} (h : κ ≠ ν) : pre x ν κ = x κ := by
  unfold pre; rw [update_of_ne h]

lemma val_pre {x : Site n} {ν : Fin 4} (h : x ν ≠ 0) : (pre x ν ν).val + 1 = (x ν).val := by
  unfold pre
  simp only [update_self]
  obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero (NeZero.ne (n ν))
  have hx : (x ν).val ≠ 0 := fun h0 => h (Fin.ext h0)
  have e : ((x ν - 1 : Fin (n ν))).val = (x ν).val - 1 := by
    rw [Fin.sub_def]
    simp only [Fin.val_one', Fin.val_mk]
    have := (x ν).isLt
    rcases Nat.lt_or_ge 1 (n ν) with h1 | h1
    · rw [Nat.mod_eq_of_lt h1]
      rw [show (n ν - 1 + (x ν).val) = (x ν).val - 1 + n ν by omega, Nat.add_mod_right,
        Nat.mod_eq_of_lt (by omega)]
    · omega
  rw [e]; omega

lemma not_lst_pre {x : Site n} {ν : Fin 4} (h : x ν ≠ 0) : ¬ lst (pre x ν) ν := by
  unfold lst
  have := val_pre h
  have := (x ν).isLt
  omega

lemma sum_pre {x : Site n} {ν : Fin 4} (h : x ν ≠ 0) :
    ∑ κ, (pre x ν κ).val + 1 = ∑ κ, (x κ).val := by
  rw [← Finset.add_sum_erase _ _ (mem_univ ν), ← Finset.add_sum_erase _ _ (mem_univ ν)]
  have : ∑ κ ∈ univ.erase ν, (pre x ν κ).val = ∑ κ ∈ univ.erase ν, (x κ).val :=
    Finset.sum_congr rfl fun κ hκ => by rw [pre_ne x (Finset.ne_of_mem_erase hκ)]
  rw [this]
  have := val_pre h
  omega

lemma mod_key (a m : ℕ) (h : a + 1 = m) : (a + 1 % m) % m = 0 := by
  rcases Nat.lt_or_ge 1 m with h1 | h1
  · rw [Nat.mod_eq_of_lt h1, h, Nat.mod_self]
  · have : m = 1 := by omega
    subst this; simp [Nat.mod_one]

lemma shift_last {x : Site n} {μ : Fin 4} (h : lst x μ) : shift x μ μ = 0 := by
  rw [shift_self]
  apply Fin.ext
  rw [Fin.val_add, Fin.val_zero, Fin.val_one']
  exact mod_key _ _ h

/-! ### Propagation -/

lemma tgt_eq_of {h : Fin 4 → SU2} {x y : Site n} {μ : Fin 4} (hxy : y μ = x μ) :
    tgt h (y, μ) = tgt h (x, μ) := by
  unfold tgt lst; simp only [hxy]

/-- **Propagation in the axial gauge.** -/
theorem propagate (v : Site n × Fin 4 → SU2) (hT : ∀ e, isTree e → v e = 1) (ε : ℝ)
    (hε : ∀ x μ ν, dist (plaq v x μ ν) (σ x μ ν) ≤ ε) :
    ∀ e, dist (v e) (tgt (hol v) e) ≤ 3 ^ rank e * ε := by
  have hε0 : 0 ≤ ε := le_trans dist_nonneg (hε (fun _ => 0) 0 0)
  intro e
  induction hr : rank e using Nat.strong_induction_on generalizing e with
  | _ r ih =>
  obtain ⟨x, μ⟩ := e
  by_cases ht : isTree (x, μ)
  · rw [hT _ ht]
    have : tgt (hol v) (x, μ) = 1 := by unfold tgt; simp [ht.1]
    rw [this, dist_self]; positivity
  by_cases hH : isH (x, μ)
  · have hx := isH_site hH
    have : tgt (hol v) (x, μ) = v (x, μ) := by
      unfold tgt hol; simp only [hH.1, if_true]; rw [hx]
    rw [this, dist_self]; positivity
  by_cases hA : ∃ ν, ν < μ ∧ x ν ≠ 0
  · -- case A: smallest ν < μ with x_ν ≠ 0
    classical
    let S := univ.filter fun ν : Fin 4 => ν < μ ∧ x ν ≠ 0
    have hS : S.Nonempty := by obtain ⟨ν, h1, h2⟩ := hA; exact ⟨ν, by simp [S, h1, h2]⟩
    set ν := S.min' hS with hνdef
    have hνS : ν ∈ S := S.min'_mem hS
    simp only [S, mem_filter, mem_univ, true_and] at hνS
    obtain ⟨hνμ, hxν⟩ := hνS
    have hlow : ∀ κ, κ < ν → x κ = 0 := by
      intro κ hκ
      by_contra hne
      have : ν ≤ κ := S.min'_le κ (by simp [S, hκ.trans hνμ, hne])
      exact absurd hκ (not_lt.2 this)
    set y := pre x ν
    have hyk : ∀ κ, κ ≠ ν → y κ = x κ := fun κ h => pre_ne x h
    have hyl : ¬ lst y ν := not_lst_pre hxν
    have hys : ∑ κ, (y κ).val + 1 = ∑ κ, (x κ).val := sum_pre hxν
    have hsp : shift y ν = x := shift_pre x ν
    have hyμ : y μ = x μ := hyk μ (ne_of_gt hνμ)
    have htree1 : isTree (y, ν) := ⟨hyl, fun κ hκ => by
      simp only; rw [hyk κ (ne_of_lt hκ)]; exact hlow κ hκ⟩
    have htree2 : isTree (shift y μ, ν) := ⟨by
      simp only; unfold lst; rw [shift_ne _ (ne_of_lt hνμ)]; exact hyl, fun κ hκ => by
      simp only; rw [shift_ne _ (ne_of_lt (hκ.trans hνμ)), hyk κ (ne_of_lt hκ)]; exact hlow κ hκ⟩
    have hσ : σ y ν μ = 1 := by
      unfold σ tw
      rw [if_neg]
      rintro ⟨⟨h1, h1'⟩ | ⟨h1, h1'⟩, h2, h3⟩
      · rw [← h1] at h2; exact hyl h2
      · rw [h1, h1'] at hνμ; exact absurd hνμ (by decide)
    have hp := hε y ν μ
    rw [hσ] at hp
    unfold plaq at hp
    rw [hsp, hT _ htree1, hT _ htree2] at hp
    simp only [one_mul, inv_one, mul_one] at hp
    have hd : dist (v (x, μ)) (v (y, μ)) ≤ ε := by
      rw [← dist_mul_right_su2 (v (y, μ))⁻¹, mul_inv_cancel]; exact hp
    have hry : rank (y, μ) < r := by
      rw [← hr]; unfold rank; simp only; omega
    have ih1 := ih _ hry (y, μ) rfl
    rw [tgt_eq_of hyμ] at ih1
    have hpow : (3 : ℝ) ^ rank (y, μ) * 3 ≤ 3 ^ r := by
      rw [← pow_succ]; exact pow_le_pow_right₀ (by norm_num) hry
    have h3 : (1 : ℝ) ≤ 3 ^ rank (y, μ) := one_le_pow₀ (by norm_num)
    calc dist (v (x, μ)) (tgt (hol v) (x, μ))
        ≤ dist (v (x, μ)) (v (y, μ)) + dist (v (y, μ)) (tgt (hol v) (x, μ)) := dist_triangle _ _ _
      _ ≤ ε + 3 ^ rank (y, μ) * ε := add_le_add hd ih1
      _ ≤ 3 ^ r * ε := by nlinarith
  · -- case B
    push_neg at hA
    have hl : lst x μ := by
      by_contra hl; exact ht ⟨hl, fun κ hκ => hA κ hκ⟩
    have hB : ∃ ν, μ < ν ∧ x ν ≠ 0 := by
      by_contra hno
      push_neg at hno
      refine hH ⟨hl, fun κ hκ => ?_⟩
      rcases lt_or_gt_of_ne hκ with h1 | h1
      · exact hA κ h1
      · exact hno κ h1
    classical
    let S := univ.filter fun ν : Fin 4 => μ < ν ∧ x ν ≠ 0
    have hS : S.Nonempty := by obtain ⟨ν, h1, h2⟩ := hB; exact ⟨ν, by simp [S, h1, h2]⟩
    set ν := S.min' hS with hνdef
    have hνS : ν ∈ S := S.min'_mem hS
    simp only [S, mem_filter, mem_univ, true_and] at hνS
    obtain ⟨hμν, hxν⟩ := hνS
    have hmid : ∀ κ, μ < κ → κ < ν → x κ = 0 := by
      intro κ h1 h2
      by_contra hne
      have : ν ≤ κ := S.min'_le κ (by simp [S, h1, hne])
      exact absurd h2 (not_lt.2 this)
    set y := pre x ν
    have hyk : ∀ κ, κ ≠ ν → y κ = x κ := fun κ h => pre_ne x h
    have hyl : ¬ lst y ν := not_lst_pre hxν
    have hys : ∑ κ, (y κ).val + 1 = ∑ κ, (x κ).val := sum_pre hxν
    have hsp : shift y ν = x := shift_pre x ν
    have hyμ : y μ = x μ := hyk μ (ne_of_lt hμν)
    have hly : lst y μ := by unfold lst; rw [hyμ]; exact hl
    have htree : isTree (shift y μ, ν) := by
      refine ⟨?_, fun κ hκ => ?_⟩
      · simp only; unfold lst; rw [shift_ne _ (ne_of_gt hμν)]; exact hyl
      · simp only
        rcases lt_trichotomy κ μ with h1 | h1 | h1
        · rw [shift_ne _ (ne_of_lt h1), hyk κ (ne_of_lt (h1.trans hμν))]; exact hA κ h1
        · rw [h1]; exact shift_last hly
        · rw [shift_ne _ (ne_of_gt h1), hyk κ (ne_of_lt hκ)]; exact hmid κ h1 hκ
    have hσ : σ y μ ν = 1 := by
      unfold σ tw
      rw [if_neg]
      rintro ⟨⟨h1, h1'⟩ | ⟨h1, h1'⟩, h2, h3⟩
      · rw [← h1'] at h3; exact hyl h3
      · rw [h1, h1'] at hμν; exact absurd hμν (by decide)
    have hp := hε y μ ν
    rw [hσ] at hp
    unfold plaq at hp
    rw [hsp, hT _ htree] at hp
    simp only [mul_one] at hp
    -- b = d⁻¹ q⁻¹ a
    set a := v (y, μ)
    set b := v (x, μ)
    set d := v (y, ν)
    set q := a * b⁻¹ * d⁻¹
    have hb : b = d⁻¹ * q⁻¹ * a := by simp only [q]; group
    have htx : tgt (hol v) (x, μ) = tgt (hol v) (y, μ) := (tgt_eq_of hyμ).symm
    have htd : tgt (hol v) (y, ν) = 1 := by unfold tgt; simp [hyl]
    have hry1 : rank (y, μ) < r := by
      rw [← hr]; unfold rank; simp only; omega
    have hry2 : rank (y, ν) < r := by
      rw [← hr]; unfold rank; simp only
      have h1 := sum_lt_M y
      have h2 : ν.val ≤ 3 := by omega
      have h3 : μ.val < ν.val := hμν
      have h4 : (3 - ν.val) * Msz n + Msz n ≤ (3 - μ.val) * Msz n := by
        rw [← Nat.succ_mul]; exact Nat.mul_le_mul_right _ (by omega)
      omega
    have ih1 := ih _ hry1 (y, μ) rfl
    have ih2 := ih _ hry2 (y, ν) rfl
    rw [htd] at ih2
    have e1 : dist b (tgt (hol v) (x, μ)) ≤ dist d 1 + dist q 1 + dist a (tgt (hol v) (y, μ)) := by
      rw [hb, htx]
      calc dist (d⁻¹ * q⁻¹ * a) (tgt (hol v) (y, μ))
          = dist (d⁻¹ * q⁻¹ * a) (1 * 1 * tgt (hol v) (y, μ)) := by rw [one_mul, one_mul]
        _ ≤ dist (d⁻¹ * q⁻¹) (1 * 1) + dist a (tgt (hol v) (y, μ)) := dist_mul_mul_su2 _ _ _ _
        _ ≤ dist d⁻¹ 1 + dist q⁻¹ 1 + dist a (tgt (hol v) (y, μ)) := by
            gcongr; exact dist_mul_mul_su2 _ _ _ _
        _ = _ := by rw [dist_inv_one_su2, dist_inv_one_su2]
    have hp1 : (3 : ℝ) ^ rank (y, μ) * 3 ≤ 3 ^ r := by
      rw [← pow_succ]; exact pow_le_pow_right₀ (by norm_num) hry1
    have hp2 : (3 : ℝ) ^ rank (y, ν) * 3 ≤ 3 ^ r := by
      rw [← pow_succ]; exact pow_le_pow_right₀ (by norm_num) hry2
    have h3 : (1 : ℝ) ≤ 3 ^ rank (y, μ) := one_le_pow₀ (by norm_num)
    calc dist b (tgt (hol v) (x, μ)) ≤ dist d 1 + dist q 1 + dist a (tgt (hol v) (y, μ)) := e1
      _ ≤ 3 ^ rank (y, ν) * ε + ε + 3 ^ rank (y, μ) * ε := by gcongr
      _ ≤ 3 ^ r * ε := by nlinarith

lemma rank_le (e : Site n × Fin 4) : rank e ≤ 4 * Msz n := by
  unfold rank
  have := sum_lt_M e.1
  have h2 : (3 - e.2.val) * Msz n ≤ 3 * Msz n := Nat.mul_le_mul_right _ (by omega)
  omega

/-- Uniform form of the propagation bound. -/
theorem propagate' (v : Site n × Fin 4 → SU2) (hT : ∀ e, isTree e → v e = 1) (ε : ℝ)
    (hε : ∀ x μ ν, dist (plaq v x μ ν) (σ x μ ν) ≤ ε) :
    ∀ e, dist (v e) (tgt (hol v) e) ≤ 3 ^ (4 * Msz n) * ε := by
  have hε0 : 0 ≤ ε := le_trans dist_nonneg (hε (fun _ => 0) 0 0)
  intro e
  refine (propagate v hT ε hε e).trans (mul_le_mul_of_nonneg_right ?_ hε0)
  exact pow_le_pow_right₀ (by norm_num) (rank_le e)

/-! ### Corner plaquettes and the single-site relations -/

/-- Corner site `x_μ = x_ν = last`, other coordinates zero. -/
def Cs (μ ν : Fin 4) : Site n := update (Hs μ) ν (lastF ν)

lemma lst_lastF (μ : Fin 4) : (lastF (n := n) μ).val + 1 = n μ := by
  unfold lastF; simp only; have := Nat.pos_of_ne_zero (NeZero.ne (n μ)); omega

lemma lst_Cs_μ {μ ν : Fin 4} (h : μ ≠ ν) : lst (Cs (n := n) μ ν) μ := by
  unfold lst Cs Hs; rw [update_of_ne h, update_self]; exact lst_lastF μ

lemma lst_Cs_ν (μ ν : Fin 4) : lst (Cs (n := n) μ ν) ν := by
  unfold lst Cs; rw [update_self]; exact lst_lastF ν

/-- Plaquette of the targets at a corner. -/
lemma plaq_tgt_corner (h : Fin 4 → SU2) {μ ν : Fin 4} (hμν : μ ≠ ν) :
    plaq (tgt h) (Cs (n := n) μ ν) μ ν = h μ * h ν * (h μ)⁻¹ * (h ν)⁻¹ := by
  unfold plaq tgt
  simp only
  have h1 : lst (Cs (n := n) μ ν) μ := lst_Cs_μ hμν
  have h2 : lst (shift (Cs (n := n) μ ν) μ) ν := by
    unfold lst; rw [shift_ne _ (Ne.symm hμν)]; exact lst_Cs_ν μ ν
  have h3 : lst (shift (Cs (n := n) μ ν) ν) μ := by
    unfold lst; rw [shift_ne _ hμν]; exact h1
  have h4 : lst (Cs (n := n) μ ν) ν := lst_Cs_ν μ ν
  simp [h1, h2, h3, h4]

/-- Plaquette of the targets anywhere: `1` or a commutator. -/
lemma plaq_tgt (h : Fin 4 → SU2) (x : Site n) (μ ν : Fin 4) :
    plaq (tgt h) x μ ν = 1 ∨ plaq (tgt h) x μ ν = h μ * h ν * (h μ)⁻¹ * (h ν)⁻¹ := by
  by_cases hμν : μ = ν
  · subst hμν; left; unfold plaq; group
  unfold plaq tgt
  simp only
  have e2 : lst (shift x μ) ν ↔ lst x ν := by unfold lst; rw [shift_ne _ (Ne.symm hμν)]
  have e3 : lst (shift x ν) μ ↔ lst x μ := by unfold lst; rw [shift_ne _ hμν]
  simp only [e2, e3]
  by_cases a : lst x μ <;> by_cases b : lst x ν <;> simp [a, b]

/-- **Corner relations.** Under the plaquette hypothesis, the holonomies satisfy the single-site
relations `[h_μ, h_ν] ≈ σ_{μν}` with an explicit constant. -/
theorem corner (v : Site n × Fin 4 → SU2) (hT : ∀ e, isTree e → v e = 1) (ε : ℝ)
    (hε : ∀ x μ ν, dist (plaq v x μ ν) (σ x μ ν) ≤ ε) {μ ν : Fin 4} (hμν : μ ≠ ν) :
    dist (hol v μ * hol v ν * (hol v μ)⁻¹ * (hol v ν)⁻¹) (σ (Cs (n := n) μ ν) μ ν) ≤
      (4 * 3 ^ (4 * Msz n) + 1) * ε := by
  set C : ℝ := 3 ^ (4 * Msz n)
  have hP := propagate' v hT ε hε
  have hq : dist (plaq v (Cs (n := n) μ ν) μ ν) (plaq (tgt (hol v)) (Cs (n := n) μ ν) μ ν) ≤
      4 * (C * ε) := by
    have h1 := hP (Cs (n := n) μ ν, μ)
    have h2 := hP (shift (Cs (n := n) μ ν) μ, ν)
    have h3 := hP (shift (Cs (n := n) μ ν) ν, μ)
    have h4 := hP (Cs (n := n) μ ν, ν)
    unfold plaq
    linarith [dist4_su2 (v (Cs (n := n) μ ν, μ)) (v (shift (Cs (n := n) μ ν) μ, ν)) (v (shift (Cs (n := n) μ ν) ν, μ))
      (v (Cs (n := n) μ ν, ν)) (tgt (hol v) (Cs (n := n) μ ν, μ)) (tgt (hol v) (shift (Cs (n := n) μ ν) μ, ν))
      (tgt (hol v) (shift (Cs (n := n) μ ν) ν, μ)) (tgt (hol v) (Cs (n := n) μ ν, ν))]
  rw [plaq_tgt_corner _ hμν] at hq
  calc _ ≤ dist (hol v μ * hol v ν * (hol v μ)⁻¹ * (hol v ν)⁻¹) (plaq v (Cs (n := n) μ ν) μ ν) +
        dist (plaq v (Cs (n := n) μ ν) μ ν) (σ (Cs (n := n) μ ν) μ ν) := dist_triangle _ _ _
    _ ≤ 4 * (C * ε) + ε := by rw [dist_comm]; exact add_le_add hq (hε _ _ _)
    _ = _ := by ring

/-! ### Converse: near-target links give near-flat plaquettes -/

/-- **Lower-bound geometry.** If every link is within `r` of its target, every plaquette is within
`4 r + δ` of `1`, where `δ` bounds the commutator defects of the holonomies. -/
theorem flat_of_near (v : Site n × Fin 4 → SU2) (h : Fin 4 → SU2) (r δ : ℝ)
    (hv : ∀ e, dist (v e) (tgt h e) ≤ r)
    (hδ : ∀ μ ν, dist (h μ * h ν * (h μ)⁻¹ * (h ν)⁻¹) 1 ≤ δ) (x : Site n) (μ ν : Fin 4) :
    dist (plaq v x μ ν) 1 ≤ 4 * r + δ := by
  have hq : dist (plaq v x μ ν) (plaq (tgt h) x μ ν) ≤ 4 * r := by
    have h1 := hv (x, μ)
    have h2 := hv (shift x μ, ν)
    have h3 := hv (shift x ν, μ)
    have h4 := hv (x, ν)
    unfold plaq
    linarith [dist4_su2 (v (x, μ)) (v (shift x μ, ν)) (v (shift x ν, μ)) (v (x, ν))
      (tgt h (x, μ)) (tgt h (shift x μ, ν)) (tgt h (shift x ν, μ)) (tgt h (x, ν))]
  have hc : dist (plaq (tgt h) x μ ν) 1 ≤ δ := by
    rcases plaq_tgt h x μ ν with e | e
    · rw [e, dist_self]; exact le_trans dist_nonneg (hδ μ ν)
    · rw [e]; exact hδ μ ν
  calc _ ≤ dist (plaq v x μ ν) (plaq (tgt h) x μ ν) + dist (plaq (tgt h) x μ ν) 1 :=
        dist_triangle _ _ _
    _ ≤ 4 * r + δ := add_le_add hq hc

end YM001.YM_TONN_AxialSU2
