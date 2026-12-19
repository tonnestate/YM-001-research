/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.NonabelianCurvature).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T103 — nonabelian curvature: exact group-commutator identity for unit quaternions,
explicit Wilson negative-curvature witness with its exact nonlinear profile, YM_TONN_centraliser of two
non-commuting directions (irreducible-background obstruction), global plaquette Hessian lower
bound (−5 per plaquette), and the discrete spectral decay criterion. Standard axioms only.
-/
import Mathlib

open Real

namespace YM001.YM_TONN_NonabelianCurvature

/-- Re(A B A⋆ B⋆) = |A|²|B|² − 2|Im A × Im B|² (no unit-norm hypothesis needed). -/
theorem YM_TONN_comm_re (A B : Quaternion ℝ) :
    (A * B * star A * star B).re =
      (A.re ^ 2 + A.imI ^ 2 + A.imJ ^ 2 + A.imK ^ 2) * (B.re ^ 2 + B.imI ^ 2 + B.imJ ^ 2 + B.imK ^ 2)
      - 2 * ((A.imJ * B.imK - A.imK * B.imJ) ^ 2 + (A.imK * B.imI - A.imI * B.imK) ^ 2
          + (A.imI * B.imJ - A.imJ * B.imI) ^ 2) := by
  simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
    Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star]
  ring

/-- sin(x+y) sin(x−y) = sin²x − sin²y. -/
theorem YM_TONN_sin_prod (x y : ℝ) : Real.sin (x + y) * Real.sin (x - y) = Real.sin x ^ 2 - Real.sin y ^ 2 := by
  rw [Real.sin_add, Real.sin_sub]
  have hx := Real.sin_sq_add_cos_sq x
  have hy := Real.sin_sq_add_cos_sq y
  linear_combination (Real.sin x ^ 2) * hy - (Real.sin y ^ 2) * hx

/-- Witness: U₁ = cos(θ+t) + sin(θ+t)·i, U₂ = cos(θ−t) + sin(θ−t)·j.
    The (12)-plaquette deficit is exactly 2(sin²θ − sin²t)². -/
theorem YM_TONN_witness_deficit (θ t : ℝ) :
    1 - ((⟨Real.cos (θ + t), Real.sin (θ + t), 0, 0⟩ : Quaternion ℝ) *
          ⟨Real.cos (θ - t), 0, Real.sin (θ - t), 0⟩ *
          star (⟨Real.cos (θ + t), Real.sin (θ + t), 0, 0⟩ : Quaternion ℝ) *
          star (⟨Real.cos (θ - t), 0, Real.sin (θ - t), 0⟩ : Quaternion ℝ)).re =
      2 * (Real.sin θ ^ 2 - Real.sin t ^ 2) ^ 2 := by
  rw [YM_TONN_comm_re]
  simp only
  have h1 := Real.sin_sq_add_cos_sq (θ + t)
  have h2 := Real.sin_sq_add_cos_sq (θ - t)
  have hp := YM_TONN_sin_prod θ t
  have e : (Real.cos (θ + t) ^ 2 + Real.sin (θ + t) ^ 2 + 0 ^ 2 + 0 ^ 2) *
      (Real.cos (θ - t) ^ 2 + 0 ^ 2 + Real.sin (θ - t) ^ 2 + 0 ^ 2) = 1 := by
    nlinarith [h1, h2]
  rw [e, ← hp]; ring

/-- Exact nonlinear profile: v(t) − v(0) = −2 sin²t (2 sin²θ − sin²t); strictly negative for
    0 < sin²t < 2 sin²θ (the action decreases along the horizontal direction, down to the flat
    configuration sin²t = sin²θ, where v = 0). -/
theorem YM_TONN_witness_decrease (s u : ℝ) (hu : 0 < u) (hus : u < 2 * s) :
    2 * (s - u) ^ 2 < 2 * s ^ 2 := by nlinarith

/-- Centraliser lemma: v × a = 0 and v × b = 0 with a × b ≠ 0 force v = 0
    (a unit quaternion commuting with two non-commuting ones is real, i.e. ±1). -/
theorem YM_TONN_centraliser (v₁ v₂ v₃ a₁ a₂ a₃ b₁ b₂ b₃ : ℝ)
    (ha1 : v₂ * a₃ - v₃ * a₂ = 0) (ha2 : v₃ * a₁ - v₁ * a₃ = 0) (ha3 : v₁ * a₂ - v₂ * a₁ = 0)
    (hb1 : v₂ * b₃ - v₃ * b₂ = 0) (hb2 : v₃ * b₁ - v₁ * b₃ = 0) (hb3 : v₁ * b₂ - v₂ * b₁ = 0)
    (hw : a₂ * b₃ - a₃ * b₂ ≠ 0 ∨ a₃ * b₁ - a₁ * b₃ ≠ 0 ∨ a₁ * b₂ - a₂ * b₁ ≠ 0) :
    v₁ = 0 ∧ v₂ = 0 ∧ v₃ = 0 := by
  -- |v|² (a×b) = (v·a)(v×b) − (v·b)(v×a) + (v·(a×b)) v, and v·(a×b) = (v×a)·b
  have k1 : (v₁^2+v₂^2+v₃^2) * (a₂*b₃ - a₃*b₂) = 0 := by
    linear_combination (v₁*a₁+v₂*a₂+v₃*a₃) * hb1 - (v₁*b₁+v₂*b₂+v₃*b₃) * ha1
      + v₁ * (b₁ * ha1 + b₂ * ha2 + b₃ * ha3)
  have k2 : (v₁^2+v₂^2+v₃^2) * (a₃*b₁ - a₁*b₃) = 0 := by
    linear_combination (v₁*a₁+v₂*a₂+v₃*a₃) * hb2 - (v₁*b₁+v₂*b₂+v₃*b₃) * ha2
      + v₂ * (b₁ * ha1 + b₂ * ha2 + b₃ * ha3)
  have k3 : (v₁^2+v₂^2+v₃^2) * (a₁*b₂ - a₂*b₁) = 0 := by
    linear_combination (v₁*a₁+v₂*a₂+v₃*a₃) * hb3 - (v₁*b₁+v₂*b₂+v₃*b₃) * ha3
      + v₃ * (b₁ * ha1 + b₂ * ha2 + b₃ * ha3)
  have hn : v₁^2+v₂^2+v₃^2 = 0 := by
    rcases hw with h | h | h
    · exact (mul_eq_zero.mp k1).resolve_right h
    · exact (mul_eq_zero.mp k2).resolve_right h
    · exact (mul_eq_zero.mp k3).resolve_right h
  refine ⟨?_, ?_, ?_⟩ <;> nlinarith [sq_nonneg v₁, sq_nonneg v₂, sq_nonneg v₃]

/-- Global plaquette Hessian bound: with x = |Re P|, y = |Im P| (x² + y² ≤ 1),
    |S|² ≤ 4σ and |Σ_{i<j} Z_i × Z_j| ≤ (3/2)σ (σ = Σ|Z_i|²): x|S|² + 2|w|y ≤ 5σ,
    hence d²A_p ≥ −5σ and Hess A ≥ −30|X|² in four dimensions. -/
theorem YM_TONN_plaquette_lower (x y s w σ : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : x ^ 2 + y ^ 2 ≤ 1)
    (hs0 : 0 ≤ s) (hs : s ≤ 4 * σ) (_hw0 : 0 ≤ w) (hw : w ≤ 3 / 2 * σ) :
    x * s + 2 * w * y ≤ 5 * σ := by
  have hσ : 0 ≤ σ := by linarith
  have h43 : 4 * x + 3 * y ≤ 5 := by nlinarith [sq_nonneg (3 * x - 4 * y)]
  nlinarith [mul_le_mul_of_nonneg_left hs hx, mul_le_mul_of_nonneg_left hw hy]

/-- Discrete spectral decay criterion: if w ≤ C e^{−δt} for all t ≥ 0 with δ > 0, then w ≤ 0.
    Applied to the spectral weight w = μ_F([0, m−δ]) of a local observable F ⊥ Ω under
    ⟨F, e^{−tK} F⟩ ≤ C_F e^{−mt}: the constant C_F may depend on F; only the rate must be uniform. -/
theorem YM_TONN_decay_criterion (w C δ : ℝ) (hδ : 0 < δ) (h : ∀ t : ℝ, 0 ≤ t → w ≤ C * Real.exp (-(δ * t))) :
    w ≤ 0 := by
  have ht : Filter.Tendsto (fun t : ℝ => C * Real.exp (-(δ * t))) Filter.atTop (nhds 0) := by
    have h1 : Filter.Tendsto (fun t : ℝ => δ * t) Filter.atTop Filter.atTop :=
      Filter.Tendsto.const_mul_atTop hδ Filter.tendsto_id
    have h2 := Real.tendsto_exp_neg_atTop_nhds_zero.comp h1
    simpa using h2.const_mul C
  exact ge_of_tendsto ht (Filter.eventually_atTop.mpr ⟨0, fun t hti => h t hti⟩)

#print axioms YM_TONN_comm_re
#print axioms YM_TONN_witness_deficit
#print axioms YM_TONN_witness_decrease
#print axioms YM_TONN_centraliser
#print axioms YM_TONN_plaquette_lower
#print axioms YM_TONN_decay_criterion

end YM001.YM_TONN_NonabelianCurvature
