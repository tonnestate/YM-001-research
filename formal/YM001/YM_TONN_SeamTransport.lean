/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.SeamTransport).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T100 — joint seam transport: stabiliser monotonicity of equivariant maps, crossing-plaquette
identity, second-order crossing stability bound, π-rotation conjugation formula. Standard axioms only.
-/
import Mathlib

namespace YM001.YM_TONN_SeamTransport

/-- Equivariant maps cannot shrink stabilisers: Stab(x) ≤ Stab(f x). -/
theorem YM_TONN_stab_mono {G X Y : Type*} [Group G] [MulAction G X] [MulAction G Y] (f : X → Y)
    (hf : ∀ (g : G) (x : X), f (g • x) = g • f x) (x : X) :
    MulAction.stabilizer G x ≤ MulAction.stabilizer G (f x) := by
  intro g hg
  rw [MulAction.mem_stabilizer_iff] at hg ⊢
  rw [← hf, hg]

/-- Crossing plaquette after joint insertion A on u,w and B on v,t (P = u v w⁻¹ t⁻¹). -/
theorem YM_TONN_crossing_identity {G : Type*} [Group G] (A B u v w t : G) :
    A * u * (B * v) * (A * w)⁻¹ * (B * t)⁻¹ =
      A * (u * B * u⁻¹) * (u * v * w⁻¹ * t⁻¹) * (t * A⁻¹ * t⁻¹) * B⁻¹ := by
  group

lemma YM_TONN_re_comm (x y : Quaternion ℝ) : (x * y).re = (y * x).re := by
  simp; ring

lemma YM_TONN_abs_re_le (x : Quaternion ℝ) : |x.re| ≤ ‖x‖ := by
  have h : x.re ^ 2 ≤ ‖x‖ * ‖x‖ := by
    rw [← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
    nlinarith [sq_nonneg x.imI, sq_nonneg x.imJ, sq_nonneg x.imK]
  exact abs_le.mpr ⟨by nlinarith [norm_nonneg x], by nlinarith [norm_nonneg x]⟩

lemma YM_TONN_unit_mul_star (a : Quaternion ℝ) (h : ‖a‖ = 1) : a * star a = 1 := by
  rw [Quaternion.self_mul_star, Quaternion.normSq_eq_norm_mul_self, h]; simp

lemma YM_TONN_unit_star_mul (a : Quaternion ℝ) (h : ‖a‖ = 1) : star a * a = 1 := by
  rw [Quaternion.star_mul_self, Quaternion.normSq_eq_norm_mul_self, h]; simp

lemma YM_TONN_dist_sq_unit (x y : Quaternion ℝ) (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    ‖x - y‖ ^ 2 = 2 - 2 * (x * star y).re := by
  have hx2 : Quaternion.normSq x = 1 := by rw [Quaternion.normSq_eq_norm_mul_self, hx, one_mul]
  have hy2 : Quaternion.normSq y = 1 := by rw [Quaternion.normSq_eq_norm_mul_self, hy, one_mul]
  rw [Quaternion.normSq_def'] at hx2 hy2
  rw [sq, ← Quaternion.normSq_eq_norm_mul_self, Quaternion.normSq_def']
  simp
  linear_combination hx2 + hy2

lemma YM_TONN_re_prod_le (x : Quaternion ℝ) (y : ℝ) (h : ‖x‖ ≤ y) : x.re ≤ y :=
  (abs_le.mp ((YM_TONN_abs_re_le x).trans h)).2

/-- Crossing stability (second order): for units with AB = −BA,
    Re P + Re(A B' P C B⋆) ≤ ½(d₁+d₂)² + ‖P−1‖(d₁+d₂), d₁ = ‖B'−B‖, d₂ = ‖C−A⋆‖.
    Left side = twisted-minus-untwisted action of the crossing plaquette (τ = −1). -/
theorem YM_TONN_crossing_stability (A B B' C P : Quaternion ℝ) (hA : ‖A‖ = 1) (hB : ‖B‖ = 1)
    (hB' : ‖B'‖ = 1) (hC : ‖C‖ = 1) (hP : ‖P‖ = 1) (hanti : A * B = -(B * A)) :
    P.re + (A * B' * P * C * star B).re ≤
      (‖B' - B‖ + ‖C - star A‖) ^ 2 / 2 + ‖P - 1‖ * (‖B' - B‖ + ‖C - star A‖) := by
  have uA := YM_TONN_unit_star_mul A hA
  have uB := YM_TONN_unit_star_mul B hB
  have hsA : ‖star A‖ = 1 := by rw [norm_star, hA]
  have hsB : ‖star B‖ = 1 := by rw [norm_star, hB]
  have hs : star B * star A = -(star A * star B) := by
    have := congrArg star hanti
    simpa [star_mul, star_neg] using this
  have expand : A * B' * P * C * star B =
      A * B * P * star A * star B + A * (B' - B) * star A * star B + A * B * (C - star A) * star B
      + A * (B' - B) * (P - 1) * star A * star B + A * B * (P - 1) * (C - star A) * star B
      + A * (B' - B) * P * (C - star A) * star B := by noncomm_ring
  -- (i) Re(A B P A⋆ B⋆) = −Re P
  have k1 : star A * star B * (A * B) = -1 := by
    rw [hanti]
    calc star A * star B * -(B * A) = -(star A * (star B * B) * A) := by noncomm_ring
      _ = -1 := by rw [uB, mul_one, uA]
  have h1 : (A * B * P * star A * star B).re = -P.re := by
    rw [show A * B * P * star A * star B = (A * B) * (P * star A * star B) by noncomm_ring,
      YM_TONN_re_comm, show P * star A * star B * (A * B) = P * (star A * star B * (A * B)) by noncomm_ring,
      k1]
    simp
  -- (ii) Re(A β A⋆ B⋆) = ‖β‖²/2
  have k2 : star A * star B * A = -star B := by
    have : star A * star B = -(star B * star A) := by rw [hs]; simp
    rw [this]
    calc -(star B * star A) * A = -(star B * (star A * A)) := by noncomm_ring
      _ = -star B := by rw [uA, mul_one]
  have h2 : (A * (B' - B) * star A * star B).re = ‖B' - B‖ ^ 2 / 2 := by
    rw [show A * (B' - B) * star A * star B = A * ((B' - B) * star A * star B) by noncomm_ring,
      YM_TONN_re_comm, show (B' - B) * star A * star B * A = (B' - B) * (star A * star B * A) by noncomm_ring,
      k2, YM_TONN_dist_sq_unit B' B hB' hB]
    have e : (B' - B) * -star B = 1 - B' * star B := by
      rw [mul_neg, sub_mul, YM_TONN_unit_mul_star B hB]; abel
    rw [e, Quaternion.re_sub]; simp; ring
  -- (iii) Re(A B γ B⋆) = ‖γ‖²/2
  have k3 : star B * (A * B) = -A := by
    rw [hanti]
    calc star B * -(B * A) = -((star B * B) * A) := by noncomm_ring
      _ = -A := by rw [uB, one_mul]
  have h3 : (A * B * (C - star A) * star B).re = ‖C - star A‖ ^ 2 / 2 := by
    rw [show A * B * (C - star A) * star B = (A * B) * ((C - star A) * star B) by noncomm_ring,
      YM_TONN_re_comm, show (C - star A) * star B * (A * B) = (C - star A) * (star B * (A * B)) by noncomm_ring,
      k3, YM_TONN_dist_sq_unit C (star A) hC hsA, star_star]
    have e : (C - star A) * -A = 1 - C * A := by
      rw [mul_neg, sub_mul, YM_TONN_unit_star_mul A hA]; abel
    rw [e, Quaternion.re_sub]; simp; ring
  -- (iv) remainder terms
  have h4 : (A * (B' - B) * (P - 1) * star A * star B).re ≤ ‖B' - B‖ * ‖P - 1‖ :=
    YM_TONN_re_prod_le _ _ (by simp only [norm_mul, hA, hsA, hsB]; simp)
  have h5 : (A * B * (P - 1) * (C - star A) * star B).re ≤ ‖P - 1‖ * ‖C - star A‖ :=
    YM_TONN_re_prod_le _ _ (by simp only [norm_mul, hA, hB, hsB]; simp)
  have h6 : (A * (B' - B) * P * (C - star A) * star B).re ≤ ‖B' - B‖ * ‖C - star A‖ :=
    YM_TONN_re_prod_le _ _ (by simp only [norm_mul, hA, hP, hsB]; simp)
  rw [expand]
  simp only [Quaternion.re_add]
  rw [h1, h2, h3]
  nlinarith [h4, h5, h6]

/-- π-rotation conjugation (pure unit n): Re(n X n⋆ Y) = x₀y₀ − 2(n·x)(n·y) + x·y.
    Averaging n over S² gives x₀y₀ + x·y/3 (owner's −1/3 YM_TONN_factor). -/
theorem YM_TONN_conj_pure_re (n X Y : Quaternion ℝ) (hn0 : n.re = 0)
    (hn : n.imI ^ 2 + n.imJ ^ 2 + n.imK ^ 2 = 1) :
    (n * X * star n * Y).re = X.re * Y.re
      - 2 * (n.imI * X.imI + n.imJ * X.imJ + n.imK * X.imK)
          * (n.imI * Y.imI + n.imJ * Y.imJ + n.imK * Y.imK)
      + (X.imI * Y.imI + X.imJ * Y.imJ + X.imK * Y.imK) := by
  simp [hn0]
  linear_combination (X.re * Y.re + X.imI * Y.imI + X.imJ * Y.imJ + X.imK * Y.imK) * hn

#print axioms YM_TONN_stab_mono
#print axioms YM_TONN_crossing_identity
#print axioms YM_TONN_crossing_stability
#print axioms YM_TONN_conj_pure_re

end YM001.YM_TONN_SeamTransport
