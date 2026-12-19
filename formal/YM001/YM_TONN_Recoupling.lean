/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.Recoupling).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T094 §3 (parallel session) — exact SU(2) recoupling frames, rebuilt 2026-12-04 after a
concurrent overwrite of YM_TONN_CoupledSurface.lean. Unnormalised singlet-pairing vectors
v_π = ⊗_{(i,j)∈π} (|01⟩ - |10⟩)_{ij} ∈ ℤ^{2^{2n}}, S w = Σ_π ⟨v_π,w⟩ v_π.
YM_TONN_frame4: S v_σ = 6 v_σ for all 3 pairings of 4 sites, tr S = 12 ⇒ rank 2, P₄ = (2/3)ΣQ_π.
YM_TONN_frame6: S v_σ = 24 v_σ for all 15 pairings of 6 sites, tr S = 120 ⇒ rank 5, P₆ = (1/3)ΣQ_π.
Kernel `decide`, no native code, standard axioms only.
-/
import Mathlib

namespace YM001

/-- Abstract frame lemma: if `S v_i = c v_i` for all frame vectors, then `S ∘ S = c • S`. -/
theorem YM_TONN_frame_projector {ι E : Type*} [Fintype ι] [AddCommGroup E] [Module ℝ E]
    (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (v : ι → E) (c : ℝ)
    (hS : ∀ i, (∑ k, B (v k) (v i) • v k) = c • v i) (w : E) :
    (∑ k, B (v k) (∑ j, B (v j) w • v j) • v k) = c • ∑ j, B (v j) w • v j := by
  have : ∀ k, B (v k) (∑ j, B (v j) w • v j) = ∑ j, B (v j) w * B (v k) (v j) := by
    intro k; simp [map_sum, map_smul, smul_eq_mul]
  simp_rw [this, Finset.sum_smul, mul_smul]
  rw [Finset.sum_comm]
  simp_rw [← Finset.smul_sum, hS, Finset.smul_sum, smul_comm c]

/-- Symmetry: `⟨u, S w⟩ = ⟨S u, w⟩` for a symmetric bilinear form. -/
theorem YM_TONN_frame_symm {ι E : Type*} [Fintype ι] [AddCommGroup E] [Module ℝ E]
    (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (hB : ∀ x y, B x y = B y x) (v : ι → E) (u w : E) :
    B u (∑ k, B (v k) w • v k) = B (∑ k, B (v k) u • v k) w := by
  simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [hB u (v k)]; ring

def sing (b i j : ℕ) : ℤ :=
  (if (!b.testBit i) && b.testBit j then 1 else 0) - (if b.testBit i && !b.testBit j then 1 else 0)

def pvec (n : ℕ) (π : List (ℕ × ℕ)) : List ℤ :=
  (List.range (2 ^ n)).map fun b => (π.map fun p => sing b p.1 p.2).prod

def ip (v w : List ℤ) : ℤ := (List.zipWith (· * ·) v w).sum

def frameS (n : ℕ) (Ps : List (List (ℕ × ℕ))) (w : List ℤ) : List ℤ :=
  (List.range (2 ^ n)).map fun b =>
    (Ps.map fun π => ip (pvec n π) w * (pvec n π).getD b 0).sum

def P4 : List (List (ℕ × ℕ)) := [[(0,1),(2,3)], [(0,2),(1,3)], [(0,3),(1,2)]]

def P6 : List (List (ℕ × ℕ)) :=
  [[(0,1),(2,3),(4,5)], [(0,1),(2,4),(3,5)], [(0,1),(2,5),(3,4)],
   [(0,2),(1,3),(4,5)], [(0,2),(1,4),(3,5)], [(0,2),(1,5),(3,4)],
   [(0,3),(1,2),(4,5)], [(0,3),(1,4),(2,5)], [(0,3),(1,5),(2,4)],
   [(0,4),(1,2),(3,5)], [(0,4),(1,3),(2,5)], [(0,4),(1,5),(2,3)],
   [(0,5),(1,2),(3,4)], [(0,5),(1,3),(2,4)], [(0,5),(1,4),(2,3)]]

/-- 4 sites: `S v_σ = 6 v_σ`, `tr S = 12` (rank 2), normalised overlaps `|⟨v_π,v_σ⟩|/4 = 1/2`. -/
theorem YM_TONN_frame4 :
    (P4.all fun σ => frameS 4 P4 (pvec 4 σ) == (pvec 4 σ).map (6 * ·)) = true ∧
    (P4.map fun π => ip (pvec 4 π) (pvec 4 π)).sum = 12 ∧
    (P4.all fun π => P4.all fun σ => π == σ || (ip (pvec 4 π) (pvec 4 σ)).natAbs == 2) = true := by
  decide +kernel

/-- 6 sites: `S v_σ = 24 v_σ` for all 15 pairings, `tr S = 120` (rank 5). -/
theorem YM_TONN_frame6 :
    (P6.all fun σ => frameS 6 P6 (pvec 6 σ) == (pvec 6 σ).map (24 * ·)) = true ∧
    (P6.map fun π => ip (pvec 6 π) (pvec 6 π)).sum = 120 := by
  decide +kernel

end YM001

#print axioms YM001.YM_TONN_frame_projector
#print axioms YM001.YM_TONN_frame_symm
#print axioms YM001.YM_TONN_frame4
#print axioms YM001.YM_TONN_frame6
