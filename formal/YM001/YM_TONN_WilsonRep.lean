/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# The plaquette function `Re tr ρ` of a unitary representation satisfies `IsRep`

For any group `G` with a unitary matrix representation `ρ : G →* Matrix (Fin N) (Fin N) ℂ`
(measurable entries), `rt g = Re tr ρ(g)` is a class function with
`rt (a b⁻¹) = Σ_{k,l} (Re ρ(a)_{kl} Re ρ(b)_{kl} + Im ρ(a)_{kl} Im ρ(b)_{kl})`, all coordinates
bounded by `1`. Hence `YM_TONN_transferFamily_wilson` applies to Wilson's action for SU(N), U(N),
and every compact group given by a unitary matrix representation (e.g. G₂ ⊂ SO(7)).
No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonZ

open MeasureTheory Real Finset

namespace YM001.YM_TONN_WilsonRep

open YM001.YM_TONN_WilsonZ Matrix

variable {G : Type*} [Group G] [MeasurableSpace G] {N : ℕ}
  (ρ : G →* Matrix (Fin N) (Fin N) ℂ)

/-- `Re tr ρ`. -/
noncomputable def rtr (g : G) : ℝ := (trace (ρ g)).re

/-- Real coordinates `(Re, Im)` of the matrix entries. -/
noncomputable def coordR (g : G) (k : Fin (Fintype.card (Fin N × Fin N × Bool))) : ℝ :=
  let p := (Fintype.equivFin (Fin N × Fin N × Bool)).symm k
  if p.2.2 then (ρ g p.1 p.2.1).re else (ρ g p.1 p.2.1).im

variable {ρ}

lemma inv_eq_star (hu : ∀ g, ρ g ∈ unitaryGroup (Fin N) ℂ) (b : G) : ρ b⁻¹ = star (ρ b) := by
  have h1 : ρ b * star (ρ b) = 1 := Matrix.mem_unitaryGroup_iff.1 (hu b)
  calc ρ b⁻¹ = ρ b⁻¹ * (ρ b * star (ρ b)) := by rw [h1, mul_one]
    _ = star (ρ b) := by rw [← mul_assoc, ← map_mul, inv_mul_cancel, map_one, one_mul]

theorem isRep (hu : ∀ g, ρ g ∈ unitaryGroup (Fin N) ℂ)
    (hm : ∀ k l, Measurable fun g => ρ g k l) : IsRep (rtr ρ) (coordR ρ) where
  cl g h := by
    unfold rtr
    rw [map_mul, map_mul, Matrix.trace_mul_comm, ← mul_assoc, ← map_mul, inv_mul_cancel,
      map_one, one_mul]
  rep a b := by
    unfold rtr coordR
    rw [map_mul, inv_eq_star hu]
    rw [Equiv.sum_comp (Fintype.equivFin (Fin N × Fin N × Bool)).symm
      (fun p : Fin N × Fin N × Bool => (if p.2.2 then (ρ a p.1 p.2.1).re else (ρ a p.1 p.2.1).im) *
        (if p.2.2 then (ρ b p.1 p.2.1).re else (ρ b p.1 p.2.1).im))]
    simp only [Fintype.sum_prod_type, Fintype.sum_bool, if_true, Bool.false_eq_true, if_false,
      Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.star_apply, Complex.re_sum]
    refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
    simp [Complex.mul_re]
  meas_rt := by
    unfold rtr
    refine Complex.measurable_re.comp ?_
    simp only [Matrix.trace, Matrix.diag]
    exact Finset.measurable_sum _ fun k _ => hm k k
  meas_ι j := by
    unfold coordR
    dsimp only
    by_cases h : ((Fintype.equivFin (Fin N × Fin N × Bool)).symm j).2.2 = true
    · simp only [if_pos h]; exact Complex.measurable_re.comp (hm _ _)
    · simp only [if_neg h]; exact Complex.measurable_im.comp (hm _ _)
  bdd g j := by
    unfold coordR
    have hb := entry_norm_bound_of_unitary (hu g)
    dsimp only
    by_cases h : ((Fintype.equivFin (Fin N × Fin N × Bool)).symm j).2.2 = true
    · rw [if_pos h]; exact (Complex.abs_re_le_norm _).trans (hb _ _)
    · rw [if_neg h]; exact (Complex.abs_im_le_norm _).trans (hb _ _)

/-- **D20 for the Wilson action `Re tr ρ`** of any unitary representation. -/
theorem YM_TONN_transferFamily_wilson_unitary [MeasurableMul₂ G] [MeasurableInv G]
    (hu : ∀ g, ρ g ∈ unitaryGroup (Fin N) ℂ) (hm : ∀ k l, Measurable fun g => ρ g k l)
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] {β : ℝ} (hβ : 0 ≤ β) :
    YM001.YM_TONN_Continuum.TransferFamily (WilsonZ η (rtr ρ) β) :=
  YM_TONN_transferFamily_wilson η hβ (isRep hu hm)

end YM001.YM_TONN_WilsonRep
