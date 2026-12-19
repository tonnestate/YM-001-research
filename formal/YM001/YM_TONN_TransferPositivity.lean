/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.TransferPositivity).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib

/-!
# YM-RECON-001 D20 / D17.1 / D21.2 — finite-dimensional cores

* `YM_TONN_transfer_psd`     — D20 composition: K ⪰ 0, M Hermitian ⇒ M K M ⪰ 0; with a Hermitian projection P
                       commuting with it, P (M K M) P ⪰ 0 (finite-dimensional truncation of T = P T₀ P).
* `YM_TONN_trace_ge_vacuum`  — D17.1 core: for weights e_n ≥ 0 and nonneg diagonal a_n, Σ e_n a_n ≥ e_0 a_0
                       (trace of e^{-(L-2s)H} G*G dominates the vacuum term ‖GΩ‖²).
* `YM_TONN_iterated_not_joint` — D21.2: a double sequence with all iterated limits (mesh then volume) that is
                       unbounded jointly; so iterated convergence does not imply joint boundedness.
-/

open Matrix Filter Topology
open scoped ComplexOrder

namespace YM001.YM_TONN_TransferPositivity

/-- D20 composition step (finite-dimensional). -/
theorem YM_TONN_transfer_psd {n : Type*} [Fintype n] [DecidableEq n]
    (K M P : Matrix n n ℂ) (hK : K.PosSemidef) (hM : M.IsHermitian) (hP : P.IsHermitian) :
    (P * (M * K * M) * P).PosSemidef := by
  have h1 : (M * K * M).PosSemidef := by
    have := hK.mul_mul_conjTranspose_same M
    rwa [hM.eq] at this
  have := h1.mul_mul_conjTranspose_same P
  rwa [hP.eq] at this

/-- D17.1 core: the full weighted trace dominates its vacuum term. -/
theorem YM_TONN_trace_ge_vacuum {ι : Type*} (S : Finset ι) (e a : ι → ℝ)
    (he : ∀ i ∈ S, 0 ≤ e i) (ha : ∀ i ∈ S, 0 ≤ a i) (i₀ : ι) (hi : i₀ ∈ S) :
    e i₀ * a i₀ ≤ ∑ i ∈ S, e i * a i :=
  Finset.single_le_sum (fun i hi => mul_nonneg (he i hi) (ha i hi)) hi

/-- D21.2: `a N p = p·[N < p] + r` converges to `r` in `N` for every `p` (mesh limit), the row limits
are constant `r` (volume limit), yet the family is not bounded above jointly. -/
theorem YM_TONN_iterated_not_joint (r : ℝ) :
    let a : ℕ → ℕ → ℝ := fun N p => (if N < p then (p : ℝ) else 0) + r
    (∀ p, Tendsto (fun N => a N p) atTop (𝓝 r)) ∧
      ¬ BddAbove (Set.range fun x : ℕ × ℕ => a x.1 x.2) := by
  intro a
  refine ⟨fun p => ?_, ?_⟩
  · apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop p] with N hN
    simp [a, not_lt.mpr hN]
  · rintro ⟨B, hB⟩
    obtain ⟨p, hp⟩ := exists_nat_gt (B - r)
    have := hB ⟨(0, p), rfl⟩
    have hp0 : 0 < p := by
      rcases Nat.eq_zero_or_pos p with h | h
      · subst h
        simp [a] at this
        have : (0:ℝ) ≤ B - r := by linarith
        exact absurd hp (not_lt.mpr (by exact_mod_cast (show (0:ℝ) ≤ B - r from this)))
      · exact h
    simp [a, hp0] at this
    linarith

end YM001.YM_TONN_TransferPositivity
