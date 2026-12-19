/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.CoupledSurface).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T094/T095: coupled-surface referee and the 4D twist obstruction (real-analytic cores).
Sorry-free, no custom axioms. The interpolation F(s,t) (mixed derivative = tilted covariance)
and non-abelian Stokes are analytic steps in the theory file; here: Grüss (finite weights),
the ε-arithmetic of the owner's product bound, and the slice energy bound behind the twist
obstruction.
-/
import Mathlib

open Finset

namespace YM001

/-- Popoviciu: weighted variance ≤ (M-m)²/4. -/
theorem YM_TONN_popoviciu {ι : Type*} [Fintype ι] (w p : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (h1 : ∑ i, w i = 1) {m M : ℝ} (hp : ∀ i, m ≤ p i ∧ p i ≤ M) :
    ∑ i, w i * (p i - ∑ j, w j * p j) ^ 2 ≤ (M - m) ^ 2 / 4 := by
  set E := ∑ j, w j * p j with hE
  have hnn : 0 ≤ ∑ i, w i * ((M - p i) * (p i - m)) :=
    Finset.sum_nonneg fun i _ => mul_nonneg (hw i)
      (mul_nonneg (by linarith [(hp i).2]) (by linarith [(hp i).1]))
  have e1 : ∑ i, w i * ((M - p i) * (p i - m))
      = (M + m) * E - ∑ i, w i * p i ^ 2 - M * m := by
    have : ∀ i, w i * ((M - p i) * (p i - m))
        = (M + m) * (w i * p i) - w i * p i ^ 2 - M * m * w i := fun i => by ring
    simp_rw [this, Finset.sum_sub_distrib, ← Finset.mul_sum, h1, hE]; ring
  have e2 : ∑ i, w i * (p i - E) ^ 2 = ∑ i, w i * p i ^ 2 - E ^ 2 := by
    have : ∀ i, w i * (p i - E) ^ 2 = w i * p i ^ 2 - 2 * E * (w i * p i) + E ^ 2 * w i :=
      fun i => by ring
    simp_rw [this, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, h1, ← hE]
    ring
  rw [e2]; nlinarith [sq_nonneg (M + m - 2 * E)]

/-- Grüss inequality for finite probability weights:
`|Cov(p,q)| ≤ (M-m)(M'-m')/4`. -/
theorem YM_TONN_gruss {ι : Type*} [Fintype ι] [Nonempty ι] (w p q : ι → ℝ) (hw : ∀ i, 0 ≤ w i)
    (h1 : ∑ i, w i = 1) {m M m' M' : ℝ} (hp : ∀ i, m ≤ p i ∧ p i ≤ M)
    (hq : ∀ i, m' ≤ q i ∧ q i ≤ M') :
    |∑ i, w i * (p i * q i) - (∑ i, w i * p i) * (∑ i, w i * q i)|
      ≤ (M - m) * (M' - m') / 4 := by
  set E := ∑ j, w j * p j with hE
  set F := ∑ j, w j * q j with hF
  set Vp := ∑ i, w i * (p i - E) ^ 2
  set Vq := ∑ i, w i * (q i - F) ^ 2
  set C := ∑ i, w i * ((p i - E) * (q i - F)) with hCdef
  have hC : C = ∑ i, w i * (p i * q i) - E * F := by
    have : ∀ i, w i * ((p i - E) * (q i - F))
        = w i * (p i * q i) - F * (w i * p i) - E * (w i * q i) + E * F * w i :=
      fun i => by ring
    rw [hCdef]; simp_rw [this, Finset.sum_add_distrib, Finset.sum_sub_distrib,
      ← Finset.mul_sum, h1, ← hE, ← hF]; ring
  have hVp : Vp ≤ (M - m) ^ 2 / 4 := YM_TONN_popoviciu w p hw h1 hp
  have hVq : Vq ≤ (M' - m') ^ 2 / 4 := YM_TONN_popoviciu w q hw h1 hq
  have hVp0 : 0 ≤ Vp := Finset.sum_nonneg fun i _ => mul_nonneg (hw i) (sq_nonneg _)
  have hVq0 : 0 ≤ Vq := Finset.sum_nonneg fun i _ => mul_nonneg (hw i) (sq_nonneg _)
  have quad : ∀ t : ℝ, 0 ≤ t ^ 2 * Vp + 2 * t * C + Vq := by
    intro t
    have : ∀ i, w i * (t * (p i - E) + (q i - F)) ^ 2
        = t ^ 2 * (w i * (p i - E) ^ 2) + 2 * t * (w i * ((p i - E) * (q i - F)))
          + w i * (q i - F) ^ 2 := fun i => by ring
    have h0 : 0 ≤ ∑ i, w i * (t * (p i - E) + (q i - F)) ^ 2 :=
      Finset.sum_nonneg fun i _ => mul_nonneg (hw i) (sq_nonneg _)
    simp_rw [this, Finset.sum_add_distrib, ← Finset.mul_sum] at h0
    exact h0
  have hCS : C ^ 2 ≤ Vp * Vq := by
    rcases hVp0.lt_or_eq with hpos | hzero
    · have := quad (-C / Vp)
      have e : (-C / Vp) ^ 2 * Vp + 2 * (-C / Vp) * C + Vq = Vq - C ^ 2 / Vp := by
        field_simp; ring
      rw [e] at this
      have : C ^ 2 / Vp ≤ Vq := by linarith
      rwa [div_le_iff₀ hpos, mul_comm] at this
    · have hz : Vp = 0 := hzero.symm
      have hC0 : C = 0 := by
        by_contra hne
        have h := quad (-(Vq + 1) / (2 * C))
        have e : (-(Vq + 1) / (2 * C)) ^ 2 * Vp + 2 * (-(Vq + 1) / (2 * C)) * C + Vq = -1 := by
          rw [hz]; field_simp; ring
        linarith
      rw [hC0, hz]; simp
  have hk : 0 ≤ (M - m) * (M' - m') / 4 := by
    have := (hp (Classical.arbitrary ι))
    exact div_nonneg (mul_nonneg (by linarith [this.1, this.2])
      (by linarith [(hq (Classical.arbitrary ι)).1, (hq (Classical.arbitrary ι)).2])) (by norm_num)
  have hsq : C ^ 2 ≤ ((M - m) * (M' - m') / 4) ^ 2 := by
    calc C ^ 2 ≤ Vp * Vq := hCS
      _ ≤ ((M - m) ^ 2 / 4) * ((M' - m') ^ 2 / 4) :=
          mul_le_mul hVp hVq hVq0 (le_trans hVp0 hVp)
      _ = ((M - m) * (M' - m') / 4) ^ 2 := by ring
  rw [← hC]
  exact abs_le.mpr ⟨by nlinarith, by nlinarith⟩

/-- `L = log((1+ε)/(1-ε)) ≤ 3ε` for `0 ≤ ε ≤ 1/2`. -/
theorem YM_TONN_log_ratio_le {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1 / 2) :
    Real.log ((1 + ε) / (1 - ε)) ≤ 3 * ε := by
  have ha : 0 < 1 + ε := by linarith
  have hb : 0 < 1 - ε := by linarith
  rw [Real.log_div ha.ne' hb.ne']
  have e1 : Real.log (1 + ε) ≤ ε := by linarith [Real.log_le_sub_one_of_pos ha]
  have e2 : -Real.log (1 - ε) ≤ 2 * ε := by
    have := Real.log_le_sub_one_of_pos (inv_pos.mpr hb)
    rw [Real.log_inv] at this
    have : (1 - ε)⁻¹ - 1 ≤ 2 * ε := by
      rw [inv_eq_one_div, div_sub_one hb.ne', div_le_iff₀ hb]; nlinarith
    linarith
  linarith

/-- Owner's threshold arithmetic: `(9/4)·N(q-1)·ε² = 1/4` at `ε = 1/(3√(N(q-1)))`. -/
theorem YM_TONN_kappa_quarter {X : ℝ} (hX : 0 < X) :
    9 / 4 * X * (1 / (3 * Real.sqrt X)) ^ 2 = 1 / 4 := by
  have hs : Real.sqrt X ^ 2 = X := Real.sq_sqrt hX.le
  have hs0 : Real.sqrt X ≠ 0 := (Real.sqrt_pos.mpr hX).ne'
  field_simp; rw [hs]; ring

/-- Slice energy (Stokes + Cauchy–Schwarz): if the plaquette defects `a ≥ 0` of a spanning
surface `s` sum to at least 2 (centre flux), then `Σ a²/2 ≥ 2/|s|`. -/
theorem YM_TONN_slice_energy {ι : Type*} (s : Finset ι) (hs : s.Nonempty) (a : ι → ℝ)
    (h2 : 2 ≤ ∑ p ∈ s, a p) : 2 / (s.card : ℝ) ≤ ∑ p ∈ s, a p ^ 2 / 2 := by
  have hc : (0 : ℝ) < s.card := by exact_mod_cast hs.card_pos
  have cs : (∑ p ∈ s, a p) ^ 2 ≤ s.card * ∑ p ∈ s, a p ^ 2 := sq_sum_le_card_mul_sum_sq
  have : 4 ≤ s.card * ∑ p ∈ s, a p ^ 2 := le_trans (by nlinarith) cs
  have hsum : ∑ p ∈ s, a p ^ 2 / 2 = (∑ p ∈ s, a p ^ 2) / 2 := by rw [Finset.sum_div]
  rw [hsum, div_le_div_iff₀ hc (by norm_num)]
  linarith

/-- Twist energy: `K` slices, each of at most `m` plaquettes and carrying centre flux, force
total energy `≥ 2K/m`. In d = 4 a box of side n has `K ≈ n²` slices of area `n²`: the
bound is size-independent (marginality); in d = 2, 3 it decays like `n^{d-4}`. -/
theorem YM_TONN_twist_energy {ι : Type*} (K : ℕ) (s : Fin K → Finset ι) (a : ι → ℝ) {m : ℝ}
    (hm : ∀ k, (0 : ℝ) < (s k).card ∧ ((s k).card : ℝ) ≤ m)
    (h2 : ∀ k, 2 ≤ ∑ p ∈ s k, a p) :
    2 * K / m ≤ ∑ k, ∑ p ∈ s k, a p ^ 2 / 2 := by
  have hk : ∀ k, 2 / m ≤ ∑ p ∈ s k, a p ^ 2 / 2 := fun k => by
    have hne : (s k).Nonempty := Finset.card_pos.mp (by exact_mod_cast (hm k).1)
    exact le_trans (div_le_div_of_nonneg_left (by norm_num) (hm k).1 (hm k).2)
      (YM_TONN_slice_energy (s k) hne a (h2 k))
  calc 2 * (K : ℝ) / m = ∑ _k : Fin K, 2 / m := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring
    _ ≤ ∑ k, ∑ p ∈ s k, a p ^ 2 / 2 := Finset.sum_le_sum fun k _ => hk k

end YM001

#print axioms YM001.YM_TONN_popoviciu
#print axioms YM001.YM_TONN_gruss
#print axioms YM001.YM_TONN_log_ratio_le
#print axioms YM001.YM_TONN_kappa_quarter
#print axioms YM001.YM_TONN_slice_energy
#print axioms YM001.YM_TONN_twist_energy
