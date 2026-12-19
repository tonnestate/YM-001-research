/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.CenterTopology).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T096 — center topology: twist eaters, cube Bianchi sign rule, exact U(1) twist minimum,
Ito–Seiler continuation counterexample. Standard axioms only.
SU(2) is modelled as unit quaternions (normSq = 1); ½Tr = re.
-/
import Mathlib

open Real Finset

namespace YM001.YM_TONN_CenterTopology

/-- Twist eater: A = iσ₁ ↦ i, B = iσ₂ ↦ j in ℍ; A B A⁻¹ B⁻¹ = −1 (inverse of a unit = star). -/
theorem YM_TONN_twist_eater :
    (⟨0, 1, 0, 0⟩ : Quaternion ℝ) * ⟨0, 0, 1, 0⟩ * star ⟨0, 1, 0, 0⟩ * star ⟨0, 0, 1, 0⟩ = -1 := by
  ext <;> simp

/-- Conjugation (parallel transport in the lasso) preserves ½Tr. -/
theorem YM_TONN_re_conj (g q : Quaternion ℝ) (hg : Quaternion.normSq g = 1) :
    (g * q * star g).re = q.re := by
  rw [Quaternion.normSq_def'] at hg
  have : (g * q * star g).re = (g.re ^ 2 + g.imI ^ 2 + g.imJ ^ 2 + g.imK ^ 2) * q.re := by
    simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
      Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star]
    ring
  rw [this, hg, one_mul]

lemma YM_TONN_re_sq_le (q : Quaternion ℝ) (hq : Quaternion.normSq q = 1) : q.re ^ 2 ≤ 1 := by
  rw [Quaternion.normSq_def'] at hq
  nlinarith [sq_nonneg q.imI, sq_nonneg q.imJ, sq_nonneg q.imK]

lemma YM_TONN_re_mem (q : Quaternion ℝ) (hq : Quaternion.normSq q = 1) : -1 ≤ q.re ∧ q.re ≤ 1 := by
  have := YM_TONN_re_sq_le q hq
  constructor <;> nlinarith [sq_nonneg (q.re + 1), sq_nonneg (q.re - 1)]

/-- Angle subadditivity, algebraic form (Cauchy–Schwarz on the imaginary parts). -/
theorem YM_TONN_re_mul_ge (p q : Quaternion ℝ) (hp : Quaternion.normSq p = 1)
    (hq : Quaternion.normSq q = 1) :
    p.re * q.re - √(1 - p.re ^ 2) * √(1 - q.re ^ 2) ≤ (p * q).re := by
  rw [Quaternion.normSq_def'] at hp hq
  rw [Quaternion.re_mul]
  set s := p.imI * q.imI + p.imJ * q.imJ + p.imK * q.imK
  have h1 : 1 - p.re ^ 2 = p.imI ^ 2 + p.imJ ^ 2 + p.imK ^ 2 := by linarith
  have h2 : 1 - q.re ^ 2 = q.imI ^ 2 + q.imJ ^ 2 + q.imK ^ 2 := by linarith
  have hcs : s ^ 2 ≤ (1 - p.re ^ 2) * (1 - q.re ^ 2) := by
    rw [h1, h2]
    nlinarith [sq_nonneg (p.imI * q.imJ - p.imJ * q.imI), sq_nonneg (p.imI * q.imK - p.imK * q.imI),
      sq_nonneg (p.imJ * q.imK - p.imK * q.imJ)]
  have hs : s ≤ √(1 - p.re ^ 2) * √(1 - q.re ^ 2) := by
    rw [← Real.sqrt_mul (by nlinarith [sq_nonneg p.imI, sq_nonneg p.imJ, sq_nonneg p.imK])]
    exact (le_abs_self s).trans (Real.abs_le_sqrt hcs)
  have : p.re * q.re - p.imI * q.imI - p.imJ * q.imJ - p.imK * q.imK = p.re * q.re - s := by ring
  rw [this]; linarith

/-- Angle form: with θ = arccos(re), re(pq) ≥ cos(θ_p + θ_q). -/
theorem YM_TONN_re_mul_ge_cos (p q : Quaternion ℝ) (hp : Quaternion.normSq p = 1)
    (hq : Quaternion.normSq q = 1) :
    cos (arccos p.re + arccos q.re) ≤ (p * q).re := by
  have hp' := YM_TONN_re_mem p hp; have hq' := YM_TONN_re_mem q hq
  rw [cos_add, cos_arccos hp'.1 hp'.2, cos_arccos hq'.1 hq'.2, sin_arccos, sin_arccos]
  exact YM_TONN_re_mul_ge p q hp hq

/-- Iterated angle subadditivity along a product (lasso order). -/
theorem YM_TONN_re_prod_ge (l : List (Quaternion ℝ)) (hu : ∀ q ∈ l, Quaternion.normSq q = 1)
    (hs : (l.map fun q => arccos q.re).sum ≤ π) :
    cos (l.map fun q => arccos q.re).sum ≤ l.prod.re := by
  induction l with
  | nil => simp
  | cons q l ih =>
    simp only [List.map_cons, List.sum_cons, List.prod_cons] at hs ⊢
    have hq := hu q (by simp)
    have hl : ∀ x ∈ l, Quaternion.normSq x = 1 := fun x hx => hu x (by simp [hx])
    have hθq : 0 ≤ arccos q.re := arccos_nonneg _
    set φ := (l.map fun q => arccos q.re).sum
    have hφ0 : 0 ≤ φ := List.sum_nonneg (by simp; intro a _; exact arccos_nonneg _)
    have ih' := ih hl (by linarith)
    have hP : Quaternion.normSq l.prod = 1 := by
      rw [map_list_prod]; exact List.prod_eq_one (by simpa using hl)
    -- ψ := arccos (re P) ≤ φ
    have hψ : arccos l.prod.re ≤ φ := by
      calc arccos l.prod.re ≤ arccos (cos φ) := arccos_le_arccos ih'
        _ = φ := arccos_cos hφ0 (by linarith)
    calc cos (arccos q.re + φ) ≤ cos (arccos q.re + arccos l.prod.re) :=
          cos_le_cos_of_nonneg_of_le_pi (by linarith [arccos_nonneg l.prod.re]) hs (by linarith)
      _ ≤ (q * l.prod).re := YM_TONN_re_mul_ge_cos q l.prod hq hP

/-- Cube Bianchi sign rule (general form): unit factors whose angles sum to < π cannot multiply to −1. -/
theorem YM_TONN_prod_ne_neg_one (l : List (Quaternion ℝ)) (hu : ∀ q ∈ l, Quaternion.normSq q = 1)
    (hs : (l.map fun q => arccos q.re).sum < π) : l.prod ≠ -1 := by
  intro h
  have h1 := YM_TONN_re_prod_ge l hu hs.le
  rw [h] at h1
  have h0 : 0 ≤ (l.map fun q => arccos q.re).sum :=
    List.sum_nonneg (by simp; intro a _; exact arccos_nonneg _)
  have := cos_lt_cos_of_nonneg_of_le_pi h0 le_rfl hs
  simp at h1; rw [cos_pi] at this; linarith

/-- T096 Prop 3.1: six (transported) cube faces with ½Tr > √3/2 cannot multiply to −1;
hence b_p > √3/2 on all faces forces δη = +1 on the cube. -/
theorem YM_TONN_bianchi_sign (q : Fin 6 → Quaternion ℝ) (hu : ∀ i, Quaternion.normSq (q i) = 1)
    (hb : ∀ i, √3 / 2 < (q i).re) : (List.ofFn q).prod ≠ -1 := by
  apply YM_TONN_prod_ne_neg_one
  · intro x hx; obtain ⟨i, rfl⟩ := (List.mem_ofFn' q x).1 hx; exact hu i
  · rw [List.map_ofFn, List.sum_ofFn]
    have hlt : ∀ i, arccos (q i).re < π / 6 := by
      intro i
      have hm := YM_TONN_re_mem (q i) (hu i)
      have h6 : arccos (√3 / 2) = π / 6 := by
        rw [← cos_pi_div_six, arccos_cos (by positivity) (by linarith [pi_pos])]
      rw [← h6]
      exact arccos_lt_arccos (by nlinarith [Real.sqrt_nonneg 3]) (hb i) hm.2
    calc ∑ i, (fun x => arccos x.re) (q i) < ∑ _i : Fin 6, π / 6 :=
          Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty (fun i _ => hlt i)
      _ = π := by simp; ring

/-- Exact U(1) twist minimum per 2-torus slice (N ≥ 5 plaquettes, principal angles, total angle
an odd multiple of π): Σ (1 − cos θ) ≥ N (1 − cos (π/N)). -/
theorem YM_TONN_u1_twist_min (N : ℕ) (hN : 5 ≤ N) (θ : Fin N → ℝ) (hθ : ∀ i, |θ i| ≤ π) (k : ℤ)
    (hsum : ∑ i, θ i = (2 * k + 1) * π) :
    (N : ℝ) * (1 - cos (π / N)) ≤ ∑ i, (1 - cos (θ i)) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hN5 : (5 : ℝ) ≤ N := by exact_mod_cast hN
  have hnn : ∀ i, 0 ≤ 1 - cos (θ i) := fun i => by linarith [cos_le_one (θ i)]
  -- the target is < 1
  have hsmall : (N : ℝ) * (1 - cos (π / N)) < 1 := by
    have h1 := one_sub_sq_div_two_le_cos (x := π / N)
    have h2 : (N : ℝ) * (π / N) ^ 2 / 2 = π ^ 2 / (2 * N) := by field_simp
    have h3 : π ^ 2 / (2 * N) < 1 := by
      rw [div_lt_one (by positivity)]; nlinarith [pi_lt_d2, pi_pos]
    have h4 : (N : ℝ) * (1 - cos (π / N)) ≤ (N : ℝ) * (π / N) ^ 2 / 2 := by
      have := mul_le_mul_of_nonneg_left (show 1 - cos (π / N) ≤ (π / N) ^ 2 / 2 by linarith) hNpos.le
      linarith
    linarith
  by_cases hbig : ∃ i, π / 2 ≤ |θ i|
  · obtain ⟨i, hi⟩ := hbig
    have hc : cos (θ i) ≤ 0 := by
      rw [← cos_abs]; exact cos_nonpos_of_pi_div_two_le_of_le hi (by linarith [hθ i, pi_pos])
    have := Finset.single_le_sum (f := fun i => 1 - cos (θ i)) (fun j _ => hnn j) (Finset.mem_univ i)
    linarith
  · push Not at hbig
    -- Σ|θ| ≥ π
    have habs : π ≤ ∑ i, |θ i| := by
      have h1 : |∑ i, θ i| ≤ ∑ i, |θ i| := Finset.abs_sum_le_sum_abs _ _
      have h2 : π ≤ |(2 * (k : ℝ) + 1) * π| := by
        rw [abs_mul, abs_of_pos pi_pos]
        rcases le_or_gt 0 k with hk | hk
        · have : (0 : ℝ) ≤ k := by exact_mod_cast hk
          rw [abs_of_nonneg (by linarith)]; nlinarith [pi_pos]
        · have : (k : ℝ) ≤ -1 := by exact_mod_cast (show k ≤ -1 by omega)
          rw [abs_of_neg (by linarith)]; nlinarith [pi_pos]
      rw [hsum] at h1; linarith
    -- Jensen for cos on [-π/2, π/2]
    set m := ∑ i, (1 / (N : ℝ)) * |θ i|
    have hJ := (strictConcaveOn_cos_Icc.concaveOn).le_map_sum (t := Finset.univ)
      (w := fun _ : Fin N => 1 / (N : ℝ)) (p := fun i => |θ i|)
      (fun _ _ => by positivity) (by simp; field_simp)
      (fun i _ => ⟨by linarith [abs_nonneg (θ i), pi_pos], (hbig i).le⟩)
    simp only [smul_eq_mul] at hJ
    have hm_eq : m = (∑ i, |θ i|) / N := by
      simp only [m]; rw [← Finset.mul_sum]; field_simp
    have hm_lo : π / N ≤ m := by rw [hm_eq]; exact div_le_div_of_nonneg_right habs hNpos.le
    have hm_hi : m ≤ π := by
      rw [hm_eq, div_le_iff₀ hNpos]
      calc ∑ i, |θ i| ≤ ∑ _i : Fin N, π := Finset.sum_le_sum (fun i _ => hθ i)
        _ = π * N := by simp; ring
    have hcm : cos m ≤ cos (π / N) := cos_le_cos_of_nonneg_of_le_pi (by positivity) hm_hi hm_lo
    have hcos : ∑ i, cos (θ i) ≤ N * cos (π / N) := by
      have e : ∑ i, cos (θ i) = N * ∑ i, 1 / (N : ℝ) * cos |θ i| := by
        rw [Finset.mul_sum]; congr 1; ext i; rw [cos_abs]; field_simp
      rw [e]; nlinarith
    have : ∑ i, (1 - cos (θ i)) = N - ∑ i, cos (θ i) := by simp [Finset.sum_sub_distrib]
    rw [this]; nlinarith

/-- Ito–Seiler: Ψ(λ,t) = e^{−t} − 1 + 2λ has ∂_tΨ ≠ 0 everywhere, the branch t(λ) = −log(1−2λ)
solves it for λ < 1/2, and no solution exists at λ = 1/2. -/
theorem YM_TONN_ito_seiler :
    (∀ t : ℝ, -Real.exp (-t) ≠ 0) ∧
    (∀ l : ℝ, l < 1 / 2 → Real.exp (-(-Real.log (1 - 2 * l))) - 1 + 2 * l = 0) ∧
    (∀ t : ℝ, Real.exp (-t) - 1 + 2 * (1 / 2) ≠ 0) := by
  refine ⟨fun t => by simp [(Real.exp_pos _).ne'], fun l hl => ?_, fun t => by
    have := Real.exp_pos (-t); intro h; linarith⟩
  rw [neg_neg, Real.exp_log (by linarith)]; ring

end YM001.YM_TONN_CenterTopology

#print axioms YM001.YM_TONN_CenterTopology.YM_TONN_bianchi_sign
#print axioms YM001.YM_TONN_CenterTopology.YM_TONN_u1_twist_min
#print axioms YM001.YM_TONN_CenterTopology.YM_TONN_twist_eater
#print axioms YM001.YM_TONN_CenterTopology.YM_TONN_re_conj
#print axioms YM001.YM_TONN_CenterTopology.YM_TONN_ito_seiler
