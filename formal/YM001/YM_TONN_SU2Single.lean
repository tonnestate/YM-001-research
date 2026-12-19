/-
YM-001 — G4/G5 for the single-site box (L = 0): quaternion algebra and rotated frames.
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4
-/
import YM001.YM_TONN_SU2Volume
import YM001.YM_TONN_CrossingE2

open MeasureTheory Metric Quaternion Set
open scoped Quaternion Pointwise InnerProductSpace

noncomputable section

namespace YM001.YM_TONN_SU2Single
open YM001.YM_TONN_SU2 YM001.YM_TONN_SU2Volume

/-! ### Quaternion identities -/

lemma inner_eq_sum (x y : ℍ) : ⟪x, y⟫_ℝ = ∑ j, Φ x j * Φ y j := by
  rw [inner_def, Fin.sum_univ_four]; simp [Φ_apply]

lemma norm_sq_eq_inner (x : ℍ) : ‖x‖ ^ 2 = ⟪x, x⟫_ℝ := by
  rw [inner_self, normSq_eq_norm_mul_self]; ring

lemma re_eq_inner (x : ℍ) : x.re = ⟪x, 1⟫_ℝ := by rw [inner_def]; simp

/-- `1 − Re p = ‖p − 1‖²/2` for unit `p`. -/
lemma one_sub_re (p : ℍ) (hp : ‖p‖ = 1) : 1 - p.re = ‖p - 1‖ ^ 2 / 2 := by
  rw [@norm_sub_sq_real, hp, ← re_eq_inner]; simp; ring

lemma comm_plaq (x y : ℍ) (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    ‖x * y * x⁻¹ * y⁻¹ - 1‖ = ‖x * y - y * x‖ := by
  have hx0 : x ≠ 0 := by rintro rfl; simp at hx
  have hy0 : y ≠ 0 := by rintro rfl; simp at hy
  have : x * y * x⁻¹ * y⁻¹ - 1 = (x * y - y * x) * (x⁻¹ * y⁻¹) := by
    rw [sub_mul, show y * x * (x⁻¹ * y⁻¹) = 1 by
      rw [mul_assoc, ← mul_assoc x, mul_inv_cancel₀ hx0, one_mul, mul_inv_cancel₀ hy0]]
    simp [mul_assoc]
  rw [this, norm_mul, norm_mul, norm_inv, norm_inv, hx, hy]; simp

lemma twist_plaq (x y : ℍ) (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    ‖-(x * y * x⁻¹ * y⁻¹) - 1‖ = ‖x * y + y * x‖ := by
  have hx0 : x ≠ 0 := by rintro rfl; simp at hx
  have hy0 : y ≠ 0 := by rintro rfl; simp at hy
  have e : (x * y + y * x) * (x⁻¹ * y⁻¹) = x * y * x⁻¹ * y⁻¹ + 1 := by
    rw [add_mul, show y * x * (x⁻¹ * y⁻¹) = 1 by
      rw [mul_assoc, ← mul_assoc x, mul_inv_cancel₀ hx0, one_mul, mul_inv_cancel₀ hy0]]
    simp [mul_assoc]
  have : -(x * y * x⁻¹ * y⁻¹) - 1 = -((x * y + y * x) * (x⁻¹ * y⁻¹)) := by rw [e, neg_add']
  rw [this, norm_neg, norm_mul, norm_mul, norm_inv, norm_inv, hx, hy]; simp

/-- Lagrange form of the commutator norm. -/
lemma norm_comm_sq (x y : ℍ) :
    ‖x * y - y * x‖ ^ 2 =
      4 * ((‖x‖ ^ 2 - x.re ^ 2) * (‖y‖ ^ 2 - y.re ^ 2) - (⟪x, y⟫_ℝ - x.re * y.re) ^ 2) := by
  rw [norm_sq_eq_inner, norm_sq_eq_inner x, norm_sq_eq_inner y]
  simp only [inner_def, re_mul, imI_mul, imJ_mul, imK_mul, re_star, imI_star, imJ_star, imK_star,
    re_sub, imI_sub, imJ_sub, imK_sub]
  ring

lemma re_anticomm (x y : ℍ) : (x * y + y * x).re = 4 * x.re * y.re - 2 * ⟪x, y⟫_ℝ := by
  simp only [inner_def, re_add, re_mul, re_star, imI_star, imJ_star, imK_star]; ring

lemma abs_re_le (x : ℍ) : |x.re| ≤ ‖x‖ := by
  have h := norm_sq_eq_inner x
  rw [inner_def] at h
  have : x.re ^ 2 ≤ ‖x‖ ^ 2 := by
    rw [h]; simp [re_mul]; nlinarith [sq_nonneg x.imI, sq_nonneg x.imJ, sq_nonneg x.imK]
  exact abs_le_of_sq_le_sq' this (norm_nonneg _) |> fun h2 => abs_le.2 h2

lemma abs_re_le_anticomm (x y : ℍ) (hx : ‖x‖ = 1) : |2 * y.re| ≤ ‖x * y + y * x‖ := by
  have hx0 : x ≠ 0 := by rintro rfl; simp at hx
  have h1 : x⁻¹ * (x * y + y * x) = y + x⁻¹ * y * x := by
    rw [mul_add, ← mul_assoc, inv_mul_cancel₀ hx0, one_mul, mul_assoc]
  have h2 : (x⁻¹ * y * x).re = y.re := by
    rw [mul_assoc, re_mul_comm, mul_assoc y, mul_inv_cancel₀ hx0, mul_one]
  calc |2 * y.re| = |(x⁻¹ * (x * y + y * x)).re| := by rw [h1, re_add, h2]; congr 1; ring
    _ ≤ ‖x⁻¹ * (x * y + y * x)‖ := abs_re_le _
    _ = ‖x * y + y * x‖ := by rw [norm_mul, norm_inv, hx]; simp

lemma comm_le_mul (x y : ℍ) : ‖x * y - y * x‖ ≤ 2 * ‖x - 1‖ * ‖y - 1‖ := by
  have : x * y - y * x = (x - 1) * (y - 1) - (y - 1) * (x - 1) := by noncomm_ring
  rw [this]
  calc _ ≤ ‖(x - 1) * (y - 1)‖ + ‖(y - 1) * (x - 1)‖ := norm_sub_le _ _
    _ = 2 * ‖x - 1‖ * ‖y - 1‖ := by rw [norm_mul, norm_mul]; ring


/-! ### Isometry invariance of the sphere measure -/

lemma cone_isom (R : ℍ ≃ₗᵢ[ℝ] ℍ) (T : Set ℍ) :
    Ioo (0:ℝ) 1 • ((↑) '' {x : SU2 | R x ∈ T} : Set ℍ) = R ⁻¹' (Ioo (0:ℝ) 1 • ((↑) '' {x : SU2 | (x : ℍ) ∈ T})) := by
  ext y
  simp only [mem_smul, mem_image, mem_preimage, mem_setOf_eq]
  constructor
  · rintro ⟨r, hr, _, ⟨x, hx, rfl⟩, rfl⟩
    refine ⟨r, hr, R x, ⟨⟨R x, by simp [norm_su2 x]⟩, hx, rfl⟩, ?_⟩
    simp
  · rintro ⟨r, hr, _, ⟨z, hz, rfl⟩, hy⟩
    refine ⟨r, hr, R.symm z, ⟨⟨R.symm z, by simp [norm_su2 z]⟩, by simpa using hz, rfl⟩, ?_⟩
    apply R.injective; simp [hy]

lemma toSphere_isom (R : ℍ ≃ₗᵢ[ℝ] ℍ) (T : Set ℍ) (hT : MeasurableSet T) :
    σ {x : SU2 | R x ∈ T} = σ {x : SU2 | (x : ℍ) ∈ T} := by
  have h1 : MeasurableSet {x : SU2 | R x ∈ T} :=
    (R.continuous.measurable.comp measurable_subtype_coe) hT
  have h2 : MeasurableSet {x : SU2 | (x : ℍ) ∈ T} := measurable_subtype_coe hT
  rw [σ, Measure.toSphere_apply' _ h1, Measure.toSphere_apply' _ h2, cone_isom]
  congr 1
  exact R.measurePreserving.measure_preimage_emb R.toHomeomorph.measurableEmbedding _

/-! ### Frames -/

/-- The vector part. -/
def vp (a : ℍ) : ℍ := a - (a.re : ℍ)

lemma inner_one_vp (a : ℍ) : ⟪(1 : ℍ), vp a⟫_ℝ = 0 := by
  simp [vp, inner_def]

/-- Frame: a linear isometry fixing `1` with `R (vp a) = ‖vp a‖ • I`. -/
def frame (a : ℍ) : ℍ ≃ₗᵢ[ℝ] ℍ :=
  (ℝ ∙ (‖vp a‖⁻¹ • vp a - ⟨0, 1, 0, 0⟩))ᗮ.reflection

lemma frame_one (a : ℍ) : frame a 1 = 1 := by
  apply Submodule.reflection_mem_subspace_eq_self
  rw [Submodule.mem_orthogonal_singleton_iff_inner_right, inner_sub_left, inner_smul_left,
    real_inner_comm, inner_one_vp]
  simp [inner_def]

lemma frame_vp (a : ℍ) (ha : vp a ≠ 0) : frame a (vp a) = ‖vp a‖ • (⟨0, 1, 0, 0⟩ : ℍ) := by
  have hn : ‖vp a‖ ≠ 0 := norm_ne_zero_iff.2 ha
  have hv : ‖‖vp a‖⁻¹ • vp a‖ = ‖(⟨0, 1, 0, 0⟩ : ℍ)‖ := by
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn]
    rw [← sq_eq_sq₀ zero_le_one (norm_nonneg _), norm_sq_eq_inner, inner_def]; simp
  have := Submodule.reflection_sub hv
  have e : vp a = ‖vp a‖ • (‖vp a‖⁻¹ • vp a) := by rw [smul_smul, mul_inv_cancel₀ hn, one_smul]
  calc frame a (vp a) = frame a (‖vp a‖ • (‖vp a‖⁻¹ • vp a)) := congrArg (frame a) e
    _ = ‖vp a‖ • frame a (‖vp a‖⁻¹ • vp a) := map_smul (frame a) _ _
    _ = _ := by rw [frame, this]

lemma re_frame (a x : ℍ) : (frame a x).re = x.re := by
  rw [re_eq_inner, re_eq_inner x]
  conv_lhs => rw [← frame_one a]
  exact LinearIsometryEquiv.inner_map_map _ _ _

lemma frame_apply_self (a : ℍ) (ha : vp a ≠ 0) :
    Φ (frame a a) = ![a.re, ‖vp a‖, 0, 0] := by
  have h1 : frame a (a.re : ℍ) = (a.re : ℍ) := by
    rw [show (a.re : ℍ) = a.re • (1 : ℍ) by ext <;> simp, LinearIsometryEquiv.map_smul, frame_one]
  have e : frame a a = frame a (a.re : ℍ) + frame a (vp a) := by
    rw [← map_add]; congr 1; simp [vp]
  rw [e, h1, frame_vp a ha, Φ_apply]
  ext j; fin_cases j <;> simp

lemma inner_frame (a x y : ℍ) : ⟪x, y⟫_ℝ = ∑ j, Φ (frame a x) j * Φ (frame a y) j := by
  rw [← inner_eq_sum, LinearIsometryEquiv.inner_map_map]


/-! ### Pointwise constraints of the twisted near-maximum set -/

set_option maxHeartbeats 4000000 in
/-- Real core of the twisted constraint analysis. -/
lemma real_core (a0 α b0 b1 b2 b3 c1 c2 c3 ε : ℝ) (hε0 : 0 < ε) (hε : ε ≤ 1 / 10)
    (hα : α ^ 2 = 1 - a0 ^ 2) (hα0 : 0 ≤ α) (hB : b0 ^ 2 + b1 ^ 2 + b2 ^ 2 + b3 ^ 2 = 1)
    (ha0 : |a0| < ε / 2) (hb0 : |b0| < ε / 2) (hab : |a0 * b0 - α * b1| < ε / 2)
    (hac : 4 * (α ^ 2 * (c2 ^ 2 + c3 ^ 2)) < ε ^ 2)
    (hbc : 4 * ((b1 * c2 - b2 * c1) ^ 2 + (b1 * c3 - b3 * c1) ^ 2 + (b2 * c3 - b3 * c2) ^ 2) < ε ^ 2) :
    |b1| < 2 * ε ∧ |c1| < 2 * ε ∧ |c2| < 2 * ε ∧ |c3| < 2 * ε := by
  have ha0' : a0 ^ 2 < ε ^ 2 / 4 := by
    have := sq_abs a0; nlinarith [abs_nonneg a0]
  have hb0' : b0 ^ 2 < ε ^ 2 / 4 := by
    have := sq_abs b0; nlinarith [abs_nonneg b0]
  have hα2 : 3 / 4 ≤ α ^ 2 := by nlinarith
  have hαh : 1 / 2 ≤ α := by nlinarith
  have hab0 : |a0 * b0| ≤ ε ^ 2 / 4 := by
    rw [abs_mul]; nlinarith [abs_nonneg a0, abs_nonneg b0]
  have hαb1 : |α * b1| < ε := by
    have := abs_sub_abs_le_abs_sub (α * b1) (a0 * b0)
    rw [abs_sub_comm] at this; nlinarith [abs_nonneg (a0 * b0)]
  have hb1 : |b1| < 2 * ε := by
    rw [abs_mul, abs_of_nonneg hα0] at hαb1; nlinarith [abs_nonneg b1]
  have hb1' : b1 ^ 2 < 4 * ε ^ 2 := by have := sq_abs b1; nlinarith [abs_nonneg b1]
  have hc23 : c2 ^ 2 + c3 ^ 2 < ε ^ 2 / 3 := by
    have := mul_le_mul_of_nonneg_right hα2 (add_nonneg (sq_nonneg c2) (sq_nonneg c3))
    linarith
  have hB23 : 1 / 2 ≤ b2 ^ 2 + b3 ^ 2 := by nlinarith [hε]
  have hXY : (b2 * c1 - b1 * c2) ^ 2 + (b3 * c1 - b1 * c3) ^ 2 < ε ^ 2 / 4 := by
    nlinarith [sq_nonneg (b2 * c3 - b3 * c2)]
  have h1 : (b2 * c1) ^ 2 ≤ 2 * (b2 * c1 - b1 * c2) ^ 2 + 2 * (b1 * c2) ^ 2 := by
    nlinarith [sq_nonneg (b2 * c1 - b1 * c2 - b1 * c2)]
  have h2 : (b3 * c1) ^ 2 ≤ 2 * (b3 * c1 - b1 * c3) ^ 2 + 2 * (b1 * c3) ^ 2 := by
    nlinarith [sq_nonneg (b3 * c1 - b1 * c3 - b1 * c3)]
  have h3 : (b1 * c2) ^ 2 + (b1 * c3) ^ 2 ≤ 4 * ε ^ 2 * (ε ^ 2 / 3) := by
    have e : (b1 * c2) ^ 2 + (b1 * c3) ^ 2 = b1 ^ 2 * (c2 ^ 2 + c3 ^ 2) := by ring
    rw [e]; exact mul_le_mul hb1'.le hc23.le (by positivity) (by positivity)
  have hε2 : ε ^ 2 ≤ 1 / 100 := by nlinarith
  have hc1 : c1 ^ 2 * (b2 ^ 2 + b3 ^ 2) < ε ^ 2 := by
    have e : c1 ^ 2 * (b2 ^ 2 + b3 ^ 2) = (b2 * c1) ^ 2 + (b3 * c1) ^ 2 := by ring
    rw [e]; nlinarith
  have hc1' : c1 ^ 2 < 2 * ε ^ 2 := by nlinarith [sq_nonneg c1]
  have hc2' : c2 ^ 2 < (2 * ε) ^ 2 := by nlinarith [sq_nonneg c3]
  have hc3' : c3 ^ 2 < (2 * ε) ^ 2 := by nlinarith [sq_nonneg c2]
  have hc1'' : c1 ^ 2 < (2 * ε) ^ 2 := by nlinarith
  have h2e : 0 ≤ 2 * ε := by positivity
  exact ⟨hb1, abs_lt.2 (abs_lt_of_sq_lt_sq' hc1'' h2e), abs_lt.2 (abs_lt_of_sq_lt_sq' hc2' h2e),
    abs_lt.2 (abs_lt_of_sq_lt_sq' hc3' h2e)⟩


lemma Φ_zero (x : ℍ) : Φ x 0 = x.re := by rw [Φ_apply]; rfl

lemma vp_ne_zero (a : ℍ) (ha : ‖a‖ = 1) (h : |a.re| < 1) : vp a ≠ 0 := by
  intro h0
  have him : a.im = 0 := by have := h0; simp [vp] at this; exact this
  have : a = (a.re : ℍ) := by conv_lhs => rw [← Quaternion.re_add_im a]
                              rw [him, add_zero]
  rw [this, Quaternion.norm_coe, Real.norm_eq_abs] at ha; linarith

lemma sum4 (f : Fin 4 → ℝ) : ∑ j, f j = f 0 + f 1 + f 2 + f 3 := Fin.sum_univ_four f

set_option maxHeartbeats 1000000 in
/-- **Twisted pointwise constraints.** Near-anticommuting `a, b` and `c` nearly commuting with both force
`|Re a|, |Re b| < ε/2` and, in the frame of `a`, `|b₁| < 2ε` and `|c₁|, |c₂|, |c₃| < 2ε`. -/
lemma twisted_point (a b c : ℍ) (ha : ‖a‖ = 1) (hb : ‖b‖ = 1) (hc : ‖c‖ = 1) (ε : ℝ) (hε0 : 0 < ε)
    (hε : ε ≤ 1 / 10) (hab : ‖a * b + b * a‖ < ε) (hac : ‖a * c - c * a‖ < ε)
    (hbc : ‖b * c - c * b‖ < ε) :
    |a.re| < ε / 2 ∧ |Φ (frame a b) 0| < ε / 2 ∧ |Φ (frame a b) 1| < 2 * ε ∧
      |Φ (frame a c) 1| < 2 * ε ∧ |Φ (frame a c) 2| < 2 * ε ∧ |Φ (frame a c) 3| < 2 * ε := by
  have ha0 : |a.re| < ε / 2 := by
    have := abs_re_le_anticomm b a hb; rw [add_comm] at this
    rw [abs_mul] at this; norm_num at this; linarith
  have hb0 : |b.re| < ε / 2 := by
    have := abs_re_le_anticomm a b ha
    rw [abs_mul] at this; norm_num at this; linarith
  have hva : vp a ≠ 0 := vp_ne_zero a ha (by linarith)
  have hA := frame_apply_self a hva
  set α := ‖vp a‖ with hαdef
  set R := frame a
  have hAj : ∀ j, Φ (R a) j = ![a.re, α, 0, 0] j := fun j => by rw [hA]
  have hA0 := hAj 0; have hA1 := hAj 1; have hA2 := hAj 2; have hA3 := hAj 3
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
    Matrix.head_cons, Matrix.tail_cons] at hA0 hA1 hA2 hA3
  have hB0 : Φ (R b) 0 = b.re := by rw [Φ_zero, re_frame]
  have hC0 : Φ (R c) 0 = c.re := by rw [Φ_zero, re_frame]
  have iaa := inner_frame a a a; have iab := inner_frame a a b; have iac := inner_frame a a c
  have ibb := inner_frame a b b; have icc := inner_frame a c c; have ibc := inner_frame a b c
  rw [sum4] at iaa iab iac ibb icc ibc
  rw [← norm_sq_eq_inner] at iaa ibb icc
  rw [ha] at iaa; rw [hb] at ibb; rw [hc] at icc
  rw [hA0, hA1, hA2, hA3] at iaa iab iac
  rw [hB0] at iab ibb ibc; rw [hC0] at iac icc ibc
  set b1 := Φ (R b) 1; set b2 := Φ (R b) 2; set b3 := Φ (R b) 3
  set c1 := Φ (R c) 1; set c2 := Φ (R c) 2; set c3 := Φ (R c) 3
  have hα : α ^ 2 = 1 - a.re ^ 2 := by nlinarith
  have hab' : |a.re * b.re - α * b1| < ε / 2 := by
    have h1 := abs_re_le (a * b + b * a)
    rw [re_anticomm, iab] at h1
    have : |4 * a.re * b.re - 2 * (a.re * b.re + α * b1 + 0 * Φ (R b) 2 + 0 * Φ (R b) 3)| =
      2 * |a.re * b.re - α * b1| := by
      rw [← abs_two, ← abs_mul]; congr 1; ring
    rw [this] at h1; linarith
  have hac' : 4 * (α ^ 2 * (c2 ^ 2 + c3 ^ 2)) < ε ^ 2 := by
    have h1 := norm_comm_sq a c
    rw [ha, hc, iac] at h1
    have e : 4 * ((1 ^ 2 - a.re ^ 2) * (1 ^ 2 - c.re ^ 2) -
        (a.re * c.re + α * c1 + 0 * c2 + 0 * c3 - a.re * c.re) ^ 2) = 4 * (α ^ 2 * (c2 ^ 2 + c3 ^ 2)) := by
      linear_combination (4 * (1 - a.re ^ 2)) * icc - (4 * (c1 ^ 2 + c2 ^ 2 + c3 ^ 2)) * hα
    rw [e] at h1; rw [← h1]
    exact pow_lt_pow_left₀ hac (norm_nonneg _) two_ne_zero
  have hbc' : 4 * ((b1 * c2 - b2 * c1) ^ 2 + (b1 * c3 - b3 * c1) ^ 2 + (b2 * c3 - b3 * c2) ^ 2) < ε ^ 2 := by
    have h1 := norm_comm_sq b c
    rw [hb, hc, ibc] at h1
    have e : 4 * ((1 ^ 2 - b.re ^ 2) * (1 ^ 2 - c.re ^ 2) -
        (b.re * c.re + b1 * c1 + b2 * c2 + b3 * c3 - b.re * c.re) ^ 2) =
        4 * ((b1 * c2 - b2 * c1) ^ 2 + (b1 * c3 - b3 * c1) ^ 2 + (b2 * c3 - b3 * c2) ^ 2) := by
      linear_combination (4 * (1 - b.re ^ 2)) * icc + (4 * (c1 ^ 2 + c2 ^ 2 + c3 ^ 2)) * ibb
    rw [e] at h1; rw [← h1]
    exact pow_lt_pow_left₀ hbc (norm_nonneg _) two_ne_zero
  have hB : b.re ^ 2 + b1 ^ 2 + b2 ^ 2 + b3 ^ 2 = 1 := by nlinarith
  obtain ⟨r1, r2, r3, r4⟩ := real_core a.re α b.re b1 b2 b3 c1 c2 c3 ε hε0 hε hα (norm_nonneg _) hB ha0 hb0
    hab' hac' hbc'
  exact ⟨ha0, by rw [hB0]; exact hb0, r1, r2, r3, r4⟩


/-! ### The single-site model on `SU(2)⁴` -/

abbrev Ω4 := SU2 × (SU2 × (SU2 × SU2))

/-- Product Haar measure. -/
def μ4 : Measure Ω4 := haarSU2.prod (haarSU2.prod (haarSU2.prod haarSU2))

instance : IsProbabilityMeasure μ4 := by unfold μ4; infer_instance

/-- Commutator and anticommutator deficits. -/
def dm (x y : SU2) : ℝ := ‖(x : ℍ) * y - y * x‖ ^ 2 / 2
def dp (x y : SU2) : ℝ := ‖(x : ℍ) * y + y * x‖ ^ 2 / 2

/-- Twisted deficit (twist in the plane of `a` (time) and `b`). -/
def Dtw (p : Ω4) : ℝ :=
  dp p.1 p.2.1 + dm p.1 p.2.2.1 + dm p.1 p.2.2.2 + dm p.2.1 p.2.2.1 + dm p.2.1 p.2.2.2 + dm p.2.2.1 p.2.2.2

/-- Untwisted deficit. -/
def Dun (p : Ω4) : ℝ :=
  dm p.1 p.2.1 + dm p.1 p.2.2.1 + dm p.1 p.2.2.2 + dm p.2.1 p.2.2.1 + dm p.2.1 p.2.2.2 + dm p.2.2.1 p.2.2.2

lemma continuous_Dtw : Continuous Dtw := by unfold Dtw dp dm; fun_prop
lemma continuous_Dun : Continuous Dun := by unfold Dun dm; fun_prop

lemma dm_nonneg (x y : SU2) : 0 ≤ dm x y := by unfold dm; positivity
lemma dp_nonneg (x y : SU2) : 0 ≤ dp x y := by unfold dp; positivity

/-- Generic Fubini stage. -/
lemma prod_le_of_slice {α β : Type*} [MeasurableSpace α] [MeasurableSpace β] (μ : Measure α) (ν : Measure β)
    [SFinite ν] {E : Set (α × β)} (hE : MeasurableSet E) (A : Set α) (M : ENNReal)
    (h : ∀ x, ν (Prod.mk x ⁻¹' E) ≤ A.indicator (fun _ => M) x) : μ.prod ν E ≤ M * μ A := by
  rw [Measure.prod_apply hE]
  exact (lintegral_mono h).trans (lintegral_indicator_const_le A M)

lemma lt_of_half_sq {x ε t : ℝ} (hε : ε = Real.sqrt (2 * t)) (hx : x ^ 2 / 2 < t) (hx0 : 0 ≤ x) : x < ε := by
  rw [hε]; apply Real.lt_sqrt_of_sq_lt; linarith

/-- Frame strip sets. -/
def T01 (r : ℝ) : Set ℍ := {y | |Φ y 0| < r ∧ |Φ y 1| < r}
def T123 (r : ℝ) : Set ℍ := {y | |Φ y 1| < r ∧ |Φ y 2| < r ∧ |Φ y 3| < r}

lemma measurableSet_T01 (r : ℝ) : MeasurableSet (T01 r) :=
  (measurableSet_lt ((measurable_pi_apply 0).comp measurable_Φ).abs measurable_const).inter
    (measurableSet_lt ((measurable_pi_apply 1).comp measurable_Φ).abs measurable_const)

lemma measurableSet_T123 (r : ℝ) : MeasurableSet (T123 r) :=
  (measurableSet_lt ((measurable_pi_apply 1).comp measurable_Φ).abs measurable_const).inter
    ((measurableSet_lt ((measurable_pi_apply 2).comp measurable_Φ).abs measurable_const).inter
      (measurableSet_lt ((measurable_pi_apply 3).comp measurable_Φ).abs measurable_const))

lemma T01_eq (r : ℝ) : {x : SU2 | (x : ℍ) ∈ T01 r} = strip {0, 1} r := by
  ext x; simp [T01, strip]

lemma T123_eq (r : ℝ) : {x : SU2 | (x : ℍ) ∈ T123 r} = strip {1, 2, 3} r := by
  ext x; simp [T123, strip]


lemma haar_isom (R : ℍ ≃ₗᵢ[ℝ] ℍ) (T : Set ℍ) (hT : MeasurableSet T) :
    haarSU2 {x : SU2 | R x ∈ T} = haarSU2 {x : SU2 | (x : ℍ) ∈ T} := by
  simp only [haarSU2, Measure.smul_apply, smul_eq_mul]
  rw [show (volume : Measure ℍ).toSphere = σ from rfl, toSphere_isom R T hT]

/-- Pointwise consequences of a small twisted deficit. -/
lemma pt_tw (p : Ω4) (t : ℝ) (ht0 : 0 < t) (ht : t ≤ 1 / 200) (hp : Dtw p < t) :
    (p.1 : SU2) ∈ strip {0} (2 * Real.sqrt (2 * t)) ∧
      frame p.1 p.2.1 ∈ T01 (2 * Real.sqrt (2 * t)) ∧
      frame p.1 p.2.2.1 ∈ T123 (2 * Real.sqrt (2 * t)) ∧
      frame p.1 p.2.2.2 ∈ T123 (2 * Real.sqrt (2 * t)) := by
  obtain ⟨a, b, c, d⟩ := p
  set ε := Real.sqrt (2 * t) with hε
  have hε0 : 0 < ε := Real.sqrt_pos.2 (by linarith)
  have hε1 : ε ≤ 1 / 10 := by
    rw [hε, Real.sqrt_le_left (by norm_num)]; linarith
  simp only [Dtw] at hp
  have h1 := dp_nonneg a b; have h2 := dm_nonneg a c; have h3 := dm_nonneg a d
  have h4 := dm_nonneg b c; have h5 := dm_nonneg b d; have h6 := dm_nonneg c d
  simp only [dp, dm] at hp h1 h2 h3 h4 h5 h6
  have eab : ‖(a : ℍ) * b + b * a‖ < ε := lt_of_half_sq hε (by linarith) (norm_nonneg _)
  have eac : ‖(a : ℍ) * c - c * a‖ < ε := lt_of_half_sq hε (by linarith) (norm_nonneg _)
  have ead : ‖(a : ℍ) * d - d * a‖ < ε := lt_of_half_sq hε (by linarith) (norm_nonneg _)
  have ebc : ‖(b : ℍ) * c - c * b‖ < ε := lt_of_half_sq hε (by linarith) (norm_nonneg _)
  have ebd : ‖(b : ℍ) * d - d * b‖ < ε := lt_of_half_sq hε (by linarith) (norm_nonneg _)
  obtain ⟨q1, q2, q3, q4, q5, q6⟩ := twisted_point a b c (norm_su2 a) (norm_su2 b) (norm_su2 c) ε hε0 hε1
    eab eac ebc
  obtain ⟨-, -, -, q4', q5', q6'⟩ := twisted_point a b d (norm_su2 a) (norm_su2 b) (norm_su2 d) ε hε0 hε1
    eab ead ebd
  refine ⟨?_, ⟨by linarith, q3⟩, ⟨q4, q5, q6⟩, ⟨q4', q5', q6'⟩⟩
  intro j hj
  simp only [Finset.mem_singleton] at hj
  subst hj; rw [Φ_zero]; linarith

lemma measurableSet_Dtw (t : ℝ) : MeasurableSet {p : Ω4 | Dtw p < t} :=
  measurableSet_lt continuous_Dtw.measurable measurable_const

/-- **Twisted upper volume bound, small `t`.** -/
theorem vol_tw_small (t : ℝ) (ht0 : 0 < t) (ht : t ≤ 1 / 200) :
    μ4 {p | Dtw p < t} ≤
      haarSU2 (strip {1, 2, 3} (2 * Real.sqrt (2 * t))) * haarSU2 (strip {1, 2, 3} (2 * Real.sqrt (2 * t))) *
        haarSU2 (strip {0, 1} (2 * Real.sqrt (2 * t))) * haarSU2 (strip {0} (2 * Real.sqrt (2 * t))) := by
  set r := 2 * Real.sqrt (2 * t)
  set E := {p : Ω4 | Dtw p < t}
  have hE : MeasurableSet E := measurableSet_Dtw t
  unfold μ4
  refine prod_le_of_slice _ _ hE (strip {0} r) _ fun a => ?_
  by_cases ha : a ∈ strip {0} r
  · rw [indicator_of_mem ha]
    have hEa : MeasurableSet (Prod.mk a ⁻¹' E) := measurable_prodMk_left hE
    refine (prod_le_of_slice _ _ hEa {b | frame a b ∈ T01 r}
      (haarSU2 (strip {1, 2, 3} r) * haarSU2 (strip {1, 2, 3} r)) fun b => ?_).trans (le_of_eq ?_)
    · by_cases hb : b ∈ {b : SU2 | frame a b ∈ T01 r}
      · rw [indicator_of_mem hb]
        have hEb : MeasurableSet (Prod.mk b ⁻¹' (Prod.mk a ⁻¹' E)) := measurable_prodMk_left hEa
        refine (prod_le_of_slice _ _ hEb {c | frame a c ∈ T123 r} (haarSU2 (strip {1, 2, 3} r))
          fun c => ?_).trans (le_of_eq ?_)
        · by_cases hc : c ∈ {c : SU2 | frame a c ∈ T123 r}
          · rw [indicator_of_mem hc]
            refine (measure_mono (t := {d : SU2 | frame a d ∈ T123 r}) fun d hd => ?_).trans (le_of_eq ?_)
            · exact (pt_tw (a, b, c, d) t ht0 ht hd).2.2.2
            · exact haar_isom (frame a) _ (measurableSet_T123 r) |>.trans (by rw [T123_eq])
          · rw [indicator_of_notMem hc]
            refine le_of_eq (measure_eq_zero_iff_ae_notMem.2 (Filter.Eventually.of_forall fun d hd => hc ?_))
            exact (pt_tw (a, b, c, d) t ht0 ht hd).2.2.1
        · rw [haar_isom (frame a) _ (measurableSet_T123 r), T123_eq]
      · rw [indicator_of_notMem hb]
        refine le_of_eq (measure_eq_zero_iff_ae_notMem.2 (Filter.Eventually.of_forall fun q hq => hb ?_))
        exact (pt_tw (a, b, q.1, q.2) t ht0 ht hq).2.1
    · rw [haar_isom (frame a) _ (measurableSet_T01 r), T01_eq]
  · rw [indicator_of_notMem ha]
    refine le_of_eq (measure_eq_zero_iff_ae_notMem.2 (Filter.Eventually.of_forall fun q hq => ha ?_))
    exact (pt_tw (a, q.1, q.2.1, q.2.2) t ht0 ht hq).1


/-! ### Explicit powers -/

/-- Normalisation constant `(σ univ)⁻¹` as a real number. -/
def kH : ℝ := ((volume : Measure ℍ).toSphere univ)⁻¹.toReal

lemma kH_ofReal : ENNReal.ofReal kH = ((volume : Measure ℍ).toSphere univ)⁻¹ := by
  unfold kH
  refine ENNReal.ofReal_toReal (ENNReal.inv_ne_top.2 ?_)
  intro h'; exact Measure.toSphere_ne_zero _ (Measure.measure_univ_eq_zero.1 h')

lemma kH_nonneg : 0 ≤ kH := ENNReal.toReal_nonneg

lemma haar_strip_le (J : Finset (Fin 4)) (r : ℝ) (hr : 0 ≤ r) :
    haarSU2 (strip J r) ≤ ENNReal.ofReal (kH * (4 * ∏ i : Fin 4, (if i ∈ J then 2 * r else 2))) := by
  simp only [haarSU2, Measure.smul_apply, smul_eq_mul]
  refine (mul_le_mul_right (toSphere_strip_le J r) _).trans (le_of_eq ?_)
  rw [← kH_ofReal, ENNReal.ofReal_mul kH_nonneg, ENNReal.ofReal_mul (by norm_num),
    ENNReal.ofReal_prod_of_nonneg (fun i _ => by split_ifs <;> positivity)]
  congr 2
  simp

lemma rpow_sqrt9 (t : ℝ) (ht : 0 ≤ t) : Real.sqrt t ^ 9 = t ^ ((9 : ℝ) / 2) := by
  rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul ht]; norm_num

/-- **Twisted volume bound `≲ t^{9/2}`, all `t > 0`.** -/
theorem vol_tw (t : ℝ) (ht0 : 0 < t) :
    μ4 {p | Dtw p < t} ≤ ENNReal.ofReal ((kH ^ 4 * 4 ^ 4 * 2 ^ 9 * 8 ^ 9 * 2 ^ ((9:ℝ)/2) + 200 ^ ((9:ℝ)/2)) *
      t ^ ((9:ℝ)/2)) := by
  have hpos : 0 ≤ kH ^ 4 * 4 ^ 4 * 2 ^ 9 * 8 ^ 9 * 2 ^ ((9:ℝ)/2) := by have := kH_nonneg; positivity
  by_cases ht : t ≤ 1 / 200
  · refine (vol_tw_small t ht0 ht).trans ?_
    set r := 2 * Real.sqrt (2 * t)
    have hr : 0 ≤ r := by positivity
    refine (mul_le_mul' (mul_le_mul' (mul_le_mul' (haar_strip_le _ r hr) (haar_strip_le _ r hr))
      (haar_strip_le _ r hr)) (haar_strip_le _ r hr)).trans ?_
    rw [← ENNReal.ofReal_mul (by have := kH_nonneg; positivity), ← ENNReal.ofReal_mul (by have := kH_nonneg; positivity),
      ← ENNReal.ofReal_mul (by have := kH_nonneg; positivity)]
    apply ENNReal.ofReal_le_ofReal
    simp only [Fin.prod_univ_four]
    simp (config := { decide := true }) only [Finset.mem_insert, Finset.mem_singleton, ite_true, ite_false]
    norm_num
    have e : r ^ 9 = 2 ^ 9 * (2 ^ ((9:ℝ)/2) * t ^ ((9:ℝ)/2)) := by
      rw [show r = 2 * Real.sqrt (2 * t) from rfl, mul_pow, rpow_sqrt9 _ (by positivity),
        Real.mul_rpow (by norm_num) ht0.le]
    have h200 : 0 ≤ (200:ℝ) ^ ((9:ℝ)/2) * t ^ ((9:ℝ)/2) := by positivity
    nlinarith [e, kH_nonneg, Real.rpow_nonneg ht0.le ((9:ℝ)/2), pow_nonneg kH_nonneg 4]
  · push_neg at ht
    refine (prob_le_one).trans ?_
    rw [← ENNReal.ofReal_one]; apply ENNReal.ofReal_le_ofReal
    have h1 : 1 ≤ (200:ℝ) ^ ((9:ℝ)/2) * t ^ ((9:ℝ)/2) := by
      rw [← Real.mul_rpow (by norm_num) ht0.le]
      exact Real.one_le_rpow (by linarith) (by norm_num)
    have := Real.rpow_nonneg ht0.le ((9:ℝ)/2)
    nlinarith


/-! ### Untwisted lower volume bound -/

lemma dm_lt (x y : SU2) (δ : ℝ) (hx : ‖(x : ℍ) - 1‖ < δ) (hy : ‖(y : ℍ) - 1‖ < δ) : dm x y < 2 * δ ^ 4 := by
  unfold dm
  have h := comm_le_mul (x : ℍ) y
  have h0 : 0 ≤ ‖(x : ℍ) * y - y * x‖ := norm_nonneg _
  have hx0 := norm_nonneg ((x : ℍ) - 1); have hy0 := norm_nonneg ((y : ℍ) - 1)
  have h2 : 2 * ‖(x : ℍ) - 1‖ * ‖(y : ℍ) - 1‖ < 2 * δ ^ 2 := by nlinarith
  have h3 : ‖(x : ℍ) * y - y * x‖ ^ 2 < (2 * δ ^ 2) ^ 2 := by nlinarith
  nlinarith

lemma box_sub (δ : ℝ) :
    qball 1 δ ×ˢ (qball 1 δ ×ˢ (qball 1 δ ×ˢ qball 1 δ)) ⊆ {p : Ω4 | Dun p < 12 * δ ^ 4} := by
  rintro ⟨a, b, c, d⟩ ⟨ha, hb, hc, hd⟩
  change ‖(a : ℍ) - ((1 : SU2) : ℍ)‖ < δ at ha
  change ‖(b : ℍ) - ((1 : SU2) : ℍ)‖ < δ at hb
  change ‖(c : ℍ) - ((1 : SU2) : ℍ)‖ < δ at hc
  change ‖(d : ℍ) - ((1 : SU2) : ℍ)‖ < δ at hd
  rw [show ((1 : SU2) : ℍ) = 1 from rfl] at ha hb hc hd
  show Dun (a, b, c, d) < 12 * δ ^ 4
  unfold Dun
  have := dm_lt a b δ ha hb; have := dm_lt a c δ ha hc; have := dm_lt a d δ ha hd
  have := dm_lt b c δ hb hc; have := dm_lt b d δ hb hd; have := dm_lt c d δ hc hd
  simp only at *; linarith

/-- **Untwisted lower volume bound `≳ β^{-3}`.** -/
theorem vol_un : ∃ c : ℝ, 0 < c ∧ ∀ β : ℝ, 1 ≤ β →
    ENNReal.ofReal (c * β ^ (-(3:ℝ))) ≤ μ4 {p | Dun p < 1 / β} := by
  obtain ⟨c, C, hc, hC, hball⟩ := YM_TONN_haar_ball_cube
  refine ⟨c ^ 4 * 13 ^ (-(3:ℝ)), by positivity, fun β hβ => ?_⟩
  have hβ0 : 0 < β := by linarith
  set δ := (13 * β) ^ (-(1:ℝ)/4) with hδ
  have h13 : 0 < 13 * β := by positivity
  have hδ0 : 0 < δ := Real.rpow_pos_of_pos h13 _
  have hδ1 : δ ≤ 1 := Real.rpow_le_one_of_one_le_of_nonpos (by linarith) (by norm_num)
  have hδ4 : δ ^ 4 = (13 * β)⁻¹ := by
    rw [hδ, ← Real.rpow_natCast, ← Real.rpow_mul h13.le, show (-(1:ℝ)/4) * ((4:ℕ):ℝ) = -1 by norm_num,
      Real.rpow_neg_one]
  have hδ12 : (δ ^ 3) ^ 4 = 13 ^ (-(3:ℝ)) * β ^ (-(3:ℝ)) := by
    rw [← pow_mul, show 3 * 4 = 4 * 3 by rfl, pow_mul, hδ4, ← Real.mul_rpow (by norm_num) hβ0.le,
      Real.rpow_neg h13.le, inv_pow, ← Real.rpow_natCast]; norm_num
  have hsub : qball 1 δ ×ˢ (qball 1 δ ×ˢ (qball 1 δ ×ˢ qball 1 δ)) ⊆ {p : Ω4 | Dun p < 1 / β} := by
    refine (box_sub δ).trans fun p hp => ?_
    simp only [mem_setOf_eq] at hp ⊢
    rw [hδ4] at hp
    calc Dun p < 12 * (13 * β)⁻¹ := hp
      _ ≤ 1 / β := by rw [mul_inv, one_div]; nlinarith [inv_pos.2 hβ0]
  refine le_trans ?_ (measure_mono hsub)
  simp only [μ4, Measure.prod_prod]
  have hb := (hball 1 δ hδ0 hδ1).1
  rw [← qball_eq_ball] at hb
  calc ENNReal.ofReal (c ^ 4 * 13 ^ (-(3:ℝ)) * β ^ (-(3:ℝ))) = ENNReal.ofReal (c * δ ^ 3) ^ 4 := by
        rw [← ENNReal.ofReal_pow (by positivity), mul_pow, hδ12]; ring_nf
    _ ≤ haarSU2 (qball 1 δ) ^ 4 := pow_le_pow_left' hb 4
    _ = _ := by ring


/-! ### Laplace step and the ratio -/

/-- Normalised partition functions `Z e^{-6β}` of the single-site model. -/
def Ztw (β : ℝ) : ℝ := ∫ p, Real.exp (-β * Dtw p) ∂μ4
def Zun (β : ℝ) : ℝ := ∫ p, Real.exp (-β * Dun p) ∂μ4

lemma Dtw_nonneg (p : Ω4) : 0 ≤ Dtw p := by
  unfold Dtw; have := dp_nonneg p.1 p.2.1; have := dm_nonneg p.1 p.2.2.1; have := dm_nonneg p.1 p.2.2.2
  have := dm_nonneg p.2.1 p.2.2.1; have := dm_nonneg p.2.1 p.2.2.2; have := dm_nonneg p.2.2.1 p.2.2.2; linarith

lemma Dun_nonneg (p : Ω4) : 0 ≤ Dun p := by
  unfold Dun; have := dm_nonneg p.1 p.2.1; have := dm_nonneg p.1 p.2.2.1; have := dm_nonneg p.1 p.2.2.2
  have := dm_nonneg p.2.1 p.2.2.1; have := dm_nonneg p.2.1 p.2.2.2; have := dm_nonneg p.2.2.1 p.2.2.2; linarith

lemma ofReal_Z (D : Ω4 → ℝ) (hD : Continuous D) (hD0 : ∀ p, 0 ≤ D p) (β : ℝ) (hβ : 0 ≤ β) :
    ENNReal.ofReal (∫ p, Real.exp (-β * D p) ∂μ4) = ∫⁻ p, ENNReal.ofReal (Real.exp (β * (-D p))) ∂μ4 := by
  have hm : Measurable fun p => Real.exp (-β * D p) := by fun_prop
  have hint : Integrable (fun p => Real.exp (-β * D p)) μ4 := by
    refine Integrable.mono' (integrable_const (1:ℝ)) hm.aestronglyMeasurable
      (Filter.Eventually.of_forall fun p => ?_)
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    exact Real.exp_le_one_iff.2 (by nlinarith [hD0 p])
  rw [ofReal_integral_eq_lintegral_ofReal hint (Filter.Eventually.of_forall fun p => (Real.exp_pos _).le)]
  congr 1; ext p; congr 2; ring

theorem Ztw_upper : ∃ A : ℝ, 0 ≤ A ∧ ∀ β : ℝ, 0 < β → Ztw β ≤ A * β ^ (-((9:ℝ)/2)) := by
  set K := (kH ^ 4 * 4 ^ 4 * 2 ^ 9 * 8 ^ 9 * 2 ^ ((9:ℝ)/2) + 200 ^ ((9:ℝ)/2))
  have hK : 0 ≤ K := by have := kH_nonneg; positivity
  set Cp := ∑' j : ℕ, Real.exp (-(j : ℝ)) * ((j : ℝ) + 1) ^ ((9:ℝ)/2)
  have hCp : 0 ≤ Cp := tsum_nonneg fun j => by positivity
  refine ⟨Cp * K, mul_nonneg hCp hK, fun β hβ => ?_⟩
  have h := YM001.YM_TONN_CrossingE2.YM_TONN_laplace_upper_real μ4 (fun p => -Dtw p)
    continuous_Dtw.measurable.neg (fun p => by linarith [Dtw_nonneg p]) K ((9:ℝ)/2) β hβ hK (by norm_num)
    (fun t ht => by
      have e : {x : Ω4 | -t < -Dtw x} = {p | Dtw p < t} := by ext x; simp
      rw [e]; exact vol_tw t ht)
  rw [← ofReal_Z Dtw continuous_Dtw Dtw_nonneg β hβ.le] at h
  have h2 := (ENNReal.ofReal_le_ofReal_iff (by positivity)).1 h
  unfold Ztw; linarith

theorem Zun_lower : ∃ b : ℝ, 0 < b ∧ ∀ β : ℝ, 1 ≤ β → b * β ^ (-(3:ℝ)) ≤ Zun β := by
  obtain ⟨c, hc, hv⟩ := vol_un
  refine ⟨Real.exp (-1) * c, by positivity, fun β hβ => ?_⟩
  have hβ0 : 0 < β := by linarith
  have h := YM001.YM_TONN_CrossingE2.YM_TONN_laplace_lower μ4 (fun p => -Dun p)
    continuous_Dun.measurable.neg β hβ0
  have e : {x : Ω4 | -1 / β < -Dun x} = {p | Dun p < 1 / β} := by
    ext x; simp only [mem_setOf_eq, neg_div, neg_lt_neg_iff]
  rw [e, ← ofReal_Z Dun continuous_Dun Dun_nonneg β hβ0.le] at h
  have h3 := (mul_le_mul_right (hv β hβ) (ENNReal.ofReal (Real.exp (-1)))).trans h
  rw [← ENNReal.ofReal_mul (Real.exp_pos _).le] at h3
  have h4 := (ENNReal.ofReal_le_ofReal_iff (by
    exact integral_nonneg fun p => (Real.exp_pos _).le)).1 h3
  unfold Zun; linarith [h4]

/-- **G4/G5 for the single-site box.** For all large `β`, the twisted partition function is at most half
the untwisted one. -/
theorem YM_TONN_single_site_ratio : ∀ᶠ β in Filter.atTop, Ztw β ≤ Zun β / 2 := by
  obtain ⟨A, hA, hup⟩ := Ztw_upper
  obtain ⟨b, hb, hlo⟩ := Zun_lower
  let Zf : ℝ → ℝ := fun β => if 1 ≤ β then Zun β else b * β ^ (-(3:ℝ))
  have hlo' : ∀ β, 0 < β → b * β ^ (-(3:ℝ)) ≤ Zf β := fun β _ => by
    simp only [Zf]; split_ifs with h
    · exact hlo β h
    · exact le_rfl
  have := YM001.YM_TONN_CrossingE2.YM_TONN_laplace_ratio Ztw Zf A b ((9:ℝ)/2) 3 hb hA (by norm_num) hup
    (by simpa using hlo')
  filter_upwards [this, Filter.eventually_ge_atTop 1] with β h1 h2
  simpa [Zf, h2] using h1

end YM001.YM_TONN_SU2Single
