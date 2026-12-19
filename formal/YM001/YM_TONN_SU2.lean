/-
YM-001 — A concrete non-abelian instance: SU(2) as the unit quaternions with Haar measure.
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

`SU2 = sphere (0 : ℍ) 1` (Mathlib group and topological group structure), Haar probability
`haarSU2 = (σ univ)⁻¹ • σ` with `σ = volume.toSphere` (Mathlib polar-coordinate sphere measure of the
inner-product volume on `ℍ ≅ ℝ⁴`). Left invariance: left multiplication by a unit quaternion is a
linear isometry of `ℍ`, hence preserves `volume`, hence preserves `toSphere`. Plaquette function
`rt g = Re g` (= tr/2 in the fundamental representation), features `ι g = (Re, I, J, K)`:
`IsRep rt ι` holds. The centre element `-1` is central. Consequently all hypotheses of the certified
Wilson framework except the volume comparison (G) are discharged for SU(2).
Reuse: Mathlib `Quaternion`, `Metric.unitSphere.instGroup`, `Measure.toSphere`, `toSphere_apply'`,
`LinearIsometryEquiv.measurePreserving`, `isProbabilityMeasureSMul`. No sorry, no axioms.
-/
import YM001.YM_TONN_E1Wilson
import Mathlib.Analysis.Quaternion
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace

open MeasureTheory Metric Quaternion Set
open scoped Quaternion Pointwise

noncomputable section

namespace YM001.YM_TONN_SU2

instance : MeasurableSpace ℍ := borel ℍ
instance : BorelSpace ℍ := ⟨rfl⟩

/-- SU(2) as the unit quaternions. -/
abbrev SU2 := sphere (0 : ℍ) 1

lemma norm_su2 (g : SU2) : ‖(g : ℍ)‖ = 1 := by simp

lemma coe_inv_su2 (g : SU2) : ((g⁻¹ : SU2) : ℍ) = (g : ℍ)⁻¹ := rfl

lemma ne_zero_su2 (g : SU2) : (g : ℍ) ≠ 0 := by
  intro h; have := norm_su2 g; rw [h, norm_zero] at this; exact zero_ne_one this

/-- Left multiplication by a unit quaternion, as a linear isometry of `ℍ`. -/
def lmul (g : SU2) : ℍ ≃ₗᵢ[ℝ] ℍ where
  toFun x := (g : ℍ) * x
  invFun x := (g : ℍ)⁻¹ * x
  map_add' x y := mul_add _ x y
  map_smul' r x := by simp
  left_inv x := by simp [← mul_assoc, inv_mul_cancel₀ (ne_zero_su2 g)]
  right_inv x := by simp [← mul_assoc, mul_inv_cancel₀ (ne_zero_su2 g)]
  norm_map' x := by simp [norm_mul]

lemma image_lmul (g : SU2) (s : Set SU2) :
    Ioo (0 : ℝ) 1 • ((↑) '' ((fun x : SU2 => g * x) ⁻¹' s) : Set ℍ) =
      (lmul g) ⁻¹' (Ioo (0 : ℝ) 1 • ((↑) '' s)) := by
  ext x
  simp only [mem_smul, mem_image, mem_preimage]
  constructor
  · rintro ⟨r, hr, _, ⟨y, hy, rfl⟩, rfl⟩
    refine ⟨r, hr, _, ⟨g * y, hy, rfl⟩, ?_⟩
    change r • ((g : ℍ) * y) = (g : ℍ) * (r • (y : ℍ))
    simp
  · rintro ⟨r, hr, _, ⟨w, hw, rfl⟩, hx⟩
    refine ⟨r, hr, _, ⟨g⁻¹ * w, by simpa using hw, rfl⟩, ?_⟩
    change r • (w : ℍ) = (g : ℍ) * x at hx
    change r • ((g : ℍ)⁻¹ * w) = x
    rw [← mul_smul_comm, hx]
    simp [← mul_assoc, inv_mul_cancel₀ (ne_zero_su2 g)]

/-- The sphere measure is invariant under left multiplication. -/
lemma toSphere_map_mul (g : SU2) :
    ((volume : Measure ℍ).toSphere).map (fun x : SU2 => g * x) = (volume : Measure ℍ).toSphere := by
  have hm : Measurable fun x : SU2 => g * x := measurable_const_mul g
  ext s hs
  rw [Measure.map_apply hm hs, Measure.toSphere_apply' _ (hm hs), Measure.toSphere_apply' _ hs,
    image_lmul]
  congr 1
  exact (LinearIsometryEquiv.measurePreserving (lmul g)).measure_preimage_emb
    (lmul g).toHomeomorph.measurableEmbedding _

/-- **Haar probability measure on SU(2).** -/
def haarSU2 : Measure SU2 :=
  (((volume : Measure ℍ).toSphere) univ)⁻¹ • (volume : Measure ℍ).toSphere

instance : NeZero ((volume : Measure ℍ).toSphere) := ⟨Measure.toSphere_ne_zero _⟩

instance : IsProbabilityMeasure haarSU2 := by unfold haarSU2; infer_instance

instance : haarSU2.IsMulLeftInvariant := by
  refine ⟨fun g => ?_⟩
  unfold haarSU2
  rw [Measure.map_smul, toSphere_map_mul]
  all_goals exact (measurable_const_mul g).aemeasurable

/-- Plaquette function `Re g` (= tr/2). -/
def rtSU2 (g : SU2) : ℝ := (g : ℍ).re

/-- Features `(Re, I, J, K)`. -/
def ιSU2 (g : SU2) : Fin 4 → ℝ := ![(g : ℍ).re, (g : ℍ).imI, (g : ℍ).imJ, (g : ℍ).imK]

lemma re_mul_comm (a b : ℍ) : (a * b).re = (b * a).re := by simp; ring

lemma normSq_su2 (g : SU2) : normSq (g : ℍ) = 1 := by
  rw [normSq_eq_norm_mul_self, norm_su2]; norm_num

/-- **`IsRep` for SU(2).** -/
theorem isRep_SU2 : YM001.YM_TONN_WilsonZ.IsRep rtSU2 ιSU2 where
  cl g h := by
    unfold rtSU2
    change ((h : ℍ) * g * (h : ℍ)⁻¹).re = (g : ℍ).re
    rw [re_mul_comm, ← mul_assoc, inv_mul_cancel₀ (ne_zero_su2 h), one_mul]
  rep a b := by
    unfold rtSU2 ιSU2
    change ((a : ℍ) * (b : ℍ)⁻¹).re = _
    rw [inv_def, normSq_su2, inv_one, one_smul]
    simp [Fin.sum_univ_four]
  meas_rt := (continuous_re.comp continuous_subtype_val).measurable
  meas_ι j := by
    fin_cases j
    · exact (continuous_re.comp continuous_subtype_val).measurable
    · exact (continuous_imI.comp continuous_subtype_val).measurable
    · exact (continuous_imJ.comp continuous_subtype_val).measurable
    · exact (continuous_imK.comp continuous_subtype_val).measurable
  bdd a j := by
    have h := normSq_su2 a
    rw [normSq_def'] at h
    have h0 := sq_nonneg (a : ℍ).re
    have h1 := sq_nonneg (a : ℍ).imI
    have h2 := sq_nonneg (a : ℍ).imJ
    have h3 := sq_nonneg (a : ℍ).imK
    unfold ιSU2
    fin_cases j <;> simp <;> rw [abs_le] <;> constructor <;> nlinarith

/-- The centre element `-1` of SU(2) is central. -/
lemma neg_one_central (g : SU2) : (-1 : SU2) * g = g * (-1 : SU2) := by
  rw [neg_one_mul, mul_neg_one]

/-- **SU(2) instance of the E1-reduced trajectory theorem.** All structural hypotheses (Haar
probability, left invariance, `IsRep`, centrality of the twist) are discharged; the only remaining
hypothesis is the centre-sector volume comparison (G). -/
theorem YM_TONN_ivt_trajectory_SU2 (δ : ℝ) (hδ : 0 ≤ δ) (hδ2 : δ ≤ 1 / 2)
    (hG : ∀ L : ℕ, ∃ βt : ℝ, 0 ≤ βt ∧
      (∫ x, ∏ s, YM001.YM_TONN_CyclicKernel.kern
          (YM001.YM_TONN_WilsonKernel.psi (n := fun _ => L + 1) (i := 0) haarSU2 rtSU2 ιSU2 βt) (x s)
          (YM001.YM_TONN_TwistTrace.nxt (YM001.YM_TONN_CenterTwist.twc (-1 : SU2) 1) x s)
        ∂(Measure.pi fun _ : Fin (L + 1) =>
          Measure.pi fun _ : YM001.YM_TONN_WilsonSlice.Spa (n := fun _ => L + 1) 0 => haarSU2)) ≤
      (∫ x, ∏ s, YM001.YM_TONN_CyclicKernel.kern
          (YM001.YM_TONN_WilsonKernel.psi (n := fun _ => L + 1) (i := 0) haarSU2 rtSU2 ιSU2 βt) (x s)
          (x (s + 1))
        ∂(Measure.pi fun _ : Fin (L + 1) =>
          Measure.pi fun _ : YM001.YM_TONN_WilsonSlice.Spa (n := fun _ => L + 1) 0 => haarSU2)) / 2) :
    ∃ β : ℕ → ℝ, ∀ L, 0 ≤ β L ∧
      YM001.YM_TONN_WeightedGrover.rectDefect
        (YM001.YM_TONN_WilsonZ.WilsonZ haarSU2 rtSU2 (β L))
        (YM001.YM_TONN_WeightedGrover.A1 ((L + 1 : ℕ) : ℝ)) = δ :=
  YM001.YM_TONN_E1Wilson.YM_TONN_ivt_trajectory_of_G haarSU2 isRep_SU2 neg_one_central 1 δ hδ hδ2 hG

end YM001.YM_TONN_SU2
