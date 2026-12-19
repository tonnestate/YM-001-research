/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# D20 for SU(N) Wilson lattice gauge theory with Haar measure

`SU(N)` (Mathlib's `specialUnitaryGroup`) is a compact topological group; its normalised Haar
measure is a left-invariant probability measure. With `rt = Re tr`, the concrete Wilson
log-partition function satisfies `TransferFamily` for every `β ≥ 0`.
No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonRep

open MeasureTheory Real Finset Topology

namespace YM001.YM_TONN_WilsonSUN

open YM001.YM_TONN_WilsonZ YM001.YM_TONN_WilsonRep Matrix

variable (N : ℕ)

instance : SecondCountableTopology (Matrix (Fin N) (Fin N) ℂ) :=
  inferInstanceAs (SecondCountableTopology (Fin N → Fin N → ℂ))

/-- The gauge group `SU(N)`. -/
abbrev SU := ↥(specialUnitaryGroup (Fin N) ℂ)

instance : IsTopologicalGroup (SU N) where
  continuous_mul := by
    apply Continuous.subtype_mk
    exact (continuous_subtype_val.comp continuous_fst).mul (continuous_subtype_val.comp continuous_snd)
  continuous_inv := by
    apply Continuous.subtype_mk
    exact continuous_star.comp continuous_subtype_val

lemma isCompact_SU : IsCompact (specialUnitaryGroup (Fin N) ℂ : Set (Matrix (Fin N) (Fin N) ℂ)) := by
  have hcl : IsClosed (specialUnitaryGroup (Fin N) ℂ : Set (Matrix (Fin N) (Fin N) ℂ)) := by
    have : (specialUnitaryGroup (Fin N) ℂ : Set (Matrix (Fin N) (Fin N) ℂ)) =
        {A | A * star A = 1} ∩ {A | A.det = 1} := by
      ext A
      simp only [SetLike.mem_coe, mem_specialUnitaryGroup_iff, Matrix.mem_unitaryGroup_iff,
        Set.mem_inter_iff, Set.mem_setOf_eq]
    rw [this]
    exact (isClosed_eq (continuous_id.mul continuous_star) continuous_const).inter
      (isClosed_eq (continuous_id.matrix_det) continuous_const)
  have hK : IsCompact (Set.pi Set.univ fun _ : Fin N =>
      Set.pi Set.univ fun _ : Fin N => Metric.closedBall (0 : ℂ) 1) :=
    isCompact_univ_pi fun _ => isCompact_univ_pi fun _ => isCompact_closedBall _ _
  refine hK.of_isClosed_subset hcl fun A hA => ?_
  simp only [Set.mem_pi, Set.mem_univ, true_implies, Metric.mem_closedBall, dist_zero_right]
  intro k l
  exact entry_norm_bound_of_unitary (specialUnitaryGroup_le_unitaryGroup hA) k l

instance : CompactSpace (SU N) := isCompact_iff_compactSpace.1 (isCompact_SU N)

/-- Normalised Haar measure on `SU(N)`. -/
noncomputable def haarSU : Measure (SU N) :=
  Measure.haarMeasure ⟨⟨Set.univ, isCompact_univ⟩, by simp⟩

instance : IsProbabilityMeasure (haarSU N) := ⟨Measure.haarMeasure_self⟩

lemma measurable_entry (k l : Fin N) : Measurable fun g : SU N => (g : Matrix (Fin N) (Fin N) ℂ) k l :=
  (Matrix.measurable_apply (i := k) (j := l)).comp measurable_subtype_coe

instance : MeasurableMul₂ (SU N) where
  measurable_mul := by
    show Measurable fun p : SU N × SU N =>
      (⟨p.1.1 * p.2.1, (p.1 * p.2).2⟩ : SU N)
    apply Measurable.subtype_mk
    apply Measurable.of_eval_matrix
    intro k j
    simp only [Matrix.mul_apply]
    exact Finset.measurable_sum _ fun l _ =>
      ((measurable_entry N k l).comp measurable_fst).mul ((measurable_entry N l j).comp measurable_snd)

instance : MeasurableInv (SU N) where
  measurable_inv := by
    show Measurable fun g : SU N => (⟨star g.1, (g⁻¹).2⟩ : SU N)
    apply Measurable.subtype_mk
    apply Measurable.of_eval_matrix
    intro k j
    simp only [Matrix.star_apply, Complex.star_def]
    exact Complex.continuous_conj.measurable.comp (measurable_entry N j k)

instance : (haarSU N).IsMulLeftInvariant := by
  unfold haarSU; infer_instance

/-- The defining representation. -/
def ρSU : SU N →* Matrix (Fin N) (Fin N) ℂ := (specialUnitaryGroup (Fin N) ℂ).subtype

/-- **RECON D20 for SU(N) Wilson lattice gauge theory**, every `β ≥ 0`. -/
theorem YM_TONN_transferFamily_SU {β : ℝ} (hβ : 0 ≤ β) :
    YM001.YM_TONN_Continuum.TransferFamily (WilsonZ (haarSU N) (rtr (ρSU N)) β) :=
  YM_TONN_transferFamily_wilson_unitary (fun g => specialUnitaryGroup_le_unitaryGroup g.2)
    (fun k l => measurable_entry N k l)
    (haarSU N) hβ

end YM001.YM_TONN_WilsonSUN
