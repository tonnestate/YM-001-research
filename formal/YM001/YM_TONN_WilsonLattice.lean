/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Periodic 4D lattice, Wilson plaquette action, and its slice decomposition

Sites of the periodic box with sides `n μ` are `Π μ, Fin (n μ)`; links `(x, μ)`. The Wilson action
is `S(U) = ½ Σ_x Σ_{μ ≠ ν} rt(U_p(x,μ,ν))` (= `Σ_x Σ_{μ<ν} rt(U_p)`, `U_p` and its reverse have the
same `rt`), with `U_p = U(x,μ) U(x+μ,ν) U(x+ν,μ)⁻¹ U(x,ν)⁻¹` and `rt = Re tr ρ` (any class
function with `rt(g⁻¹) = rt(g)`). For any direction `i` the sites split as `x = (x_i, x')`
with `x' ∈ {x | x_i = 0}`, and `S(U) = Σ_t F(y_t, y_{t+1})` for the slice configurations
`y_t(x', μ) = U((t, x'), μ)` (`YM_TONN_action_slices`). No `sorry`, no axioms.
-/
import Mathlib

open Function Finset

namespace YM001.YM_TONN_WilsonLattice

variable (n : Fin 4 → ℕ) [∀ μ, NeZero (n μ)]

/-- Sites of the periodic box. -/
abbrev Site := ∀ μ : Fin 4, Fin (n μ)

variable {n}

/-- Unit shift `x + μ̂` (periodic). -/
def shift (x : Site n) (μ : Fin 4) : Site n := update x μ (x μ + 1)

variable {G : Type*} [Group G]

/-- Plaquette holonomy. -/
def plaq (U : Site n × Fin 4 → G) (x : Site n) (μ ν : Fin 4) : G :=
  U (x, μ) * U (shift x μ, ν) * (U (shift x ν, μ))⁻¹ * (U (x, ν))⁻¹

/-- Wilson action `½ Σ_x Σ_{μ≠ν} rt(U_p)`. -/
noncomputable def action (rt : G → ℝ) (U : Site n × Fin 4 → G) : ℝ :=
  ∑ x, ∑ μ, ∑ ν, if μ = ν then 0 else rt (plaq U x μ ν) / 2

/-! ### Time slices in direction `i` -/

variable (i : Fin 4)

/-- Spatial positions of a slice: sites with `x_i = 0`. -/
abbrev Sp := {x : Site n // x i = 0}

variable {i}

/-- Spatial shift inside a slice. -/
def sh (x : Sp (n := n) i) (μ : Fin 4) (h : μ ≠ i) : Sp (n := n) i :=
  ⟨shift x.1 μ, by simp [shift, update_of_ne (Ne.symm h), x.2]⟩

/-- Site with time coordinate `t`. -/
def at_ (t : Fin (n i)) (x : Sp (n := n) i) : Site n := update x.1 i t

lemma shift_at_self (t : Fin (n i)) (x : Sp (n := n) i) :
    shift (at_ t x) i = at_ (t + 1) x := by
  simp [shift, at_]

lemma shift_at_ne (t : Fin (n i)) (x : Sp (n := n) i) {μ : Fin 4} (h : μ ≠ i) :
    shift (at_ t x) μ = at_ t (sh x μ h) := by
  simp only [shift, at_, sh, update_of_ne h]
  exact (update_comm h _ _ _).symm

/-- Sites ≃ time × slice positions. -/
def siteEquiv : Site n ≃ Fin (n i) × Sp (n := n) i where
  toFun x := (x i, ⟨update x i 0, by simp⟩)
  invFun p := at_ p.1 p.2
  left_inv x := by simp [at_]
  right_inv p := by
    obtain ⟨t, x⟩ := p
    simp only [at_, update_self, update_idem, Prod.mk.injEq, true_and]
    exact Subtype.ext (update_eq_self_iff.2 x.2.symm)

/-- Slice-pair plaquette: links at time `t` from `y`, at time `t+1` from `y'`. -/
def plaqS (y y' : Sp (n := n) i × Fin 4 → G) (x : Sp (n := n) i) (μ ν : Fin 4) : G :=
  y (x, μ) * (if h : μ = i then y' (x, ν) else y (sh x μ h, ν)) *
    (if h : ν = i then y' (x, μ) else y (sh x ν h, μ))⁻¹ * (y (x, ν))⁻¹

/-- Slice configuration at time `t`. -/
def slice (U : Site n × Fin 4 → G) (t : Fin (n i)) : Sp (n := n) i × Fin 4 → G :=
  fun p => U (at_ t p.1, p.2)

lemma plaq_at (U : Site n × Fin 4 → G) (t : Fin (n i)) (x : Sp (n := n) i) (μ ν : Fin 4) :
    plaq U (at_ t x) μ ν = plaqS (slice U t) (slice U (t + 1)) x μ ν := by
  unfold plaq plaqS slice
  congr 3
  · by_cases h : μ = i
    · subst h; simp [shift_at_self]
    · simp [h, shift_at_ne t x h]
  · by_cases h : ν = i
    · subst h; simp [shift_at_self]
    · simp [h, shift_at_ne t x h]

/-- Slice-pair action. -/
noncomputable def F (rt : G → ℝ) (y y' : Sp (n := n) i × Fin 4 → G) : ℝ :=
  ∑ x, ∑ μ, ∑ ν, if μ = ν then 0 else rt (plaqS y y' x μ ν) / 2

/-- **Slice decomposition of the Wilson action.** -/
theorem YM_TONN_action_slices (i : Fin 4) (rt : G → ℝ) (U : Site n × Fin 4 → G) :
    action rt U = ∑ t : Fin (n i), F (i := i) rt (slice (i := i) U t) (slice (i := i) U (t + 1)) := by
  unfold action F
  rw [← (siteEquiv (n := n) (i := i)).symm.sum_comp, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun t _ => Finset.sum_congr rfl fun x _ => ?_
  change ∑ μ, ∑ ν, (if μ = ν then 0 else rt (plaq U (at_ t x) μ ν) / 2) = _
  simp only [plaq_at]

/-! ### Spatial and temporal parts of the slice-pair action -/

/-- Spatial part (links of `y` in directions `≠ i` only). -/
noncomputable def Aact (rt : G → ℝ) (y : Sp (n := n) i × Fin 4 → G) : ℝ :=
  ∑ x, ∑ μ : {μ // μ ≠ i}, ∑ ν : {ν // ν ≠ i}, if μ.1 = ν.1 then 0 else
    rt (y (x, μ) * y (sh x μ μ.2, ν) * (y (sh x ν ν.2, μ))⁻¹ * (y (x, ν))⁻¹) / 2

/-- Temporal part: `Σ_x Σ_{ν≠i} rt(y(x,i) y'(x,ν) y(x+ν,i)⁻¹ y(x,ν)⁻¹)`. -/
noncomputable def Bact (rt : G → ℝ) (y y' : Sp (n := n) i × Fin 4 → G) : ℝ :=
  ∑ x, ∑ ν : {ν // ν ≠ i}, rt (y (x, i) * y' (x, ν) * (y (sh x ν ν.2, i))⁻¹ * (y (x, ν))⁻¹)

theorem F_eq (rt : G → ℝ) (hrt : ∀ g, rt g⁻¹ = rt g) (y y' : Sp (n := n) i × Fin 4 → G) :
    F rt y y' = Aact rt y + Bact rt y y' := by
  unfold F Aact Bact
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun x _ => ?_
  have h1 : ∀ μ : Fin 4, (∑ ν, if μ = ν then (0 : ℝ) else rt (plaqS y y' x μ ν) / 2) =
      (if μ = i then 0 else rt (plaqS y y' x μ i) / 2) +
        ∑ ν : {ν // ν ≠ i}, if μ = ν.1 then 0 else rt (plaqS y y' x μ ν) / 2 :=
    fun μ => Fintype.sum_eq_add_sum_subtype_ne _ i
  rw [Fintype.sum_eq_add_sum_subtype_ne _ i]
  simp only [h1]
  have hne : ∀ ν : {ν // ν ≠ i}, ¬ (i = ν.1) := fun ν h => ν.2 h.symm
  have hne' : ∀ μ : {μ // μ ≠ i}, ¬ (μ.1 = i) := fun μ => μ.2
  have hA : ∀ ν : {ν // ν ≠ i}, plaqS y y' x i ν =
      y (x, i) * y' (x, ν) * (y (sh x ν ν.2, i))⁻¹ * (y (x, ν))⁻¹ := fun ν => by
    simp [plaqS, hne']
  have hB : ∀ μ : {μ // μ ≠ i}, plaqS y y' x μ i =
      y (x, μ) * y (sh x μ μ.2, i) * (y' (x, μ))⁻¹ * (y (x, i))⁻¹ := fun μ => by
    simp [plaqS, hne']
  have hC : ∀ μ ν : {μ // μ ≠ i}, plaqS y y' x μ ν =
      y (x, μ) * y (sh x μ μ.2, ν) * (y (sh x ν ν.2, μ))⁻¹ * (y (x, ν))⁻¹ := fun μ ν => by
    simp [plaqS, hne']
  have hinv : ∀ μ : {μ // μ ≠ i}, rt (y (x, μ) * y (sh x μ μ.2, i) * (y' (x, μ))⁻¹ * (y (x, i))⁻¹) =
      rt (y (x, i) * y' (x, μ) * (y (sh x μ μ.2, i))⁻¹ * (y (x, μ))⁻¹) := fun μ => by
    rw [← hrt]; congr 1; group
  simp only [hne, hne', if_false, hA, hB, hC, hinv, Finset.sum_add_distrib]
  rw [← Finset.sum_div]
  simp only [if_true, zero_add]
  ring

end YM001.YM_TONN_WilsonLattice
