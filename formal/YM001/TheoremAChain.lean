import Mathlib
import YM001.WeightedGrover
import YM001.ResidualCert
import YM001.D271Budget

/-!
# YM-001: Theorem A as a Lean-checked conditional chain (2026-12-17)

This file composes results that are already proved elsewhere in `formal/YM001`; it proves no new
analytic estimate. It makes one thing machine-checkable: **which statements are still missing, and
that nothing else is missing** for the quantitative lattice chain.

* Part I  — Satz C (strong coupling, finite lattice): gap `m ≥ 4/5` from the D265 certificate.
* Part II — the two ways the stage-0 entry `D₀ + B_UV < 1/160` can be discharged:
  (M1′) via D265 on the effective measure, or the D271 budget route.
* Part III — weighted Grover chain: entry ⇒ defect below `log(450/449)` after two doublings.
* Part IV — `theoremA_conditional`: Theorem A from four explicitly named open obligations.

Nothing here is an `axiom` and nothing uses `sorry`. Every open obligation is a *hypothesis of a
theorem*; physical objects that Mathlib cannot express (Wilson measure, transfer operator,
OS reconstruction: OBLIGATIONS.md F1–F3) appear only through the real numbers and propositions
they produce. `TheoremA` and `UniformLatticeGap` are opaque propositions: Lean checks the logic of
the chain, not their meaning (see the read-back in manuscript/YM-PROOF-COMPLETE.md).
-/

open Real

namespace YM001.TheoremAChain

/-- Weighted defect with multiplicities (8,4,2,1) at scale `j`. -/
def wD (x1 x2 x3 x4 : ℕ → ℝ) (j : ℕ) : ℝ := 8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j

/-! ## Part I — Satz C (PROVED under the D265 inputs) -/

/-- **Satz C, gap form, at `L = 8`.** Inputs (from D265, not formalised): the single-cluster bound
`Λ ≤ 216·8⁴·ρ³²` and the Gram readout `exp(−8m) ≤ exp Λ − 1`. For `0 < ρ ≤ 1/2`
(i.e. `β ≤ 4.3·10⁻⁴` by `rho_half`), the transfer gap is at least `4/5`. -/
theorem theoremC_gap (m ρ Λ : ℝ) (hρ0 : 0 < ρ) (hρ : ρ ≤ 1 / 2) (hΛ0 : 0 < Λ)
    (hΛ : Λ ≤ 216 * 8 ^ 4 * ρ ^ 32) (hread : exp (-m * 8) ≤ exp Λ - 1) : 4 / 5 ≤ m := by
  have hρ32 : ρ ^ 32 ≤ (1 / 2 : ℝ) ^ 32 := pow_le_pow_left₀ hρ0.le hρ 32
  have hΛ' : Λ ≤ 216 * 8 ^ 4 * (1 / 2 : ℝ) ^ 32 :=
    le_trans hΛ (mul_le_mul_of_nonneg_left hρ32 (by norm_num))
  have hnum : (216 : ℝ) * 8 ^ 4 * (1 / 2) ^ 32 ≤ 1 / 2 := by norm_num
  have hg := YM001.ResidualCert.gap_from_cert m 8 Λ (by norm_num) hΛ0 (by linarith) hread
  have hlog : log (8 * Λ) ≤ log (1728 * 8 ^ 4 * (1 / 2 : ℝ) ^ 32) :=
    log_le_log (by positivity) (by linarith)
  have hv := YM001.ResidualCert.gap_value
  linarith

/-! ## Part II — stage-0 entry (R3): two sufficient routes -/

/-- **Entry via (M1′).** (M1′)(a)–(c) are exactly what the D265 proof needs on the effective
measure; they enter through its two outputs: cluster bounds `Λ_k ≤ 27·2^k·W`, `W = L′⁴ρ^{4L′}`,
and the readout `D_eff ≤ 2Σ m_k Λ_k`. (M1′)(d) is the torus-ratio compatibility `hd`. -/
theorem entry_M1 (L : ℕ) (hL : 8 ≤ L) (ρ : ℝ) (hρ0 : 0 ≤ ρ) (hρ : ρ ≤ 1 / 2)
    (Λ0 Λ1 Λ2 Λ3 Deff D0 BUV : ℝ)
    (h0 : Λ0 ≤ 27 * ((L : ℝ) ^ 4 * ρ ^ (4 * L))) (h1 : Λ1 ≤ 54 * ((L : ℝ) ^ 4 * ρ ^ (4 * L)))
    (h2 : Λ2 ≤ 108 * ((L : ℝ) ^ 4 * ρ ^ (4 * L))) (h3 : Λ3 ≤ 216 * ((L : ℝ) ^ 4 * ρ ^ (4 * L)))
    (hD265 : Deff ≤ 2 * (8 * Λ0 + 4 * Λ1 + 2 * Λ2 + Λ3))
    (hd : |D0 - Deff| ≤ 1 / 320 - BUV) :
    D0 + BUV < 1 / 160 := by
  have hm := YM001.ResidualCert.multiplicities Λ0 Λ1 Λ2 Λ3 _ h0 h1 h2 h3
  have hc := YM001.ResidualCert.cert_small ρ hρ0 hρ L hL
  have hc' : 1728 * ((L : ℝ) ^ 4 * ρ ^ (4 * L)) < 1 / 320 := by
    rw [← mul_assoc]; exact hc
  have hdu := (abs_le.mp hd).2
  linarith

/-- **Entry via the D271 budget.** On one and the same physical trajectory: the D265 part is at
most `27/16384`, the D248 UV part is `B_UV ≤ 1/320`, and the D271 matching transfer is at most
`16/12000 + 1/11999`. The arithmetic is `D271_strict_entry_budget`. -/
theorem entry_D271 (D0 DIR BUV : ℝ) (hIR : DIR ≤ 27 / 16384) (hUV : BUV ≤ 1 / 320)
    (hmatch : D0 - DIR ≤ 16 / 12000 + 1 / 11999) :
    D0 + BUV < 1 / 160 := by
  have hq := YM001.D271.D271_strict_entry_budget
  have hr : (27 : ℝ) / 16384 + 1 / 320 + 16 / 12000 + 1 / 11999 < 1 / 160 := by
    have h := (Rat.cast_lt (K := ℝ)).mpr hq
    push_cast at h
    exact h
  linarith

/-! ## Part III — weighted Grover chain (PROVED under the per-scale step hypotheses) -/

/-- Entry `wD 0 ≤ 1/160` and the D263 per-scale steps give `wD 2 < log(450/449)`. -/
theorem below_threshold (x1 x2 x3 x4 : ℕ → ℝ)
    (h1 : ∀ j, 0 ≤ x1 j) (h2 : ∀ j, 0 ≤ x2 j) (h3 : ∀ j, 0 ≤ x3 j) (h4 : ∀ j, 0 ≤ x4 j)
    (s1 : ∀ j, x1 (j+1) ≤ WeightedGrover.F (8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j))
    (s2 : ∀ j, x2 (j+1) ≤ WeightedGrover.F (8 * x2 j + 4 * x3 j + 2 * x4 j + x1 (j+1)))
    (s3 : ∀ j, x3 (j+1) ≤ WeightedGrover.F (8 * x3 j + 4 * x4 j + 2 * x1 (j+1) + x2 (j+1)))
    (s4 : ∀ j, x4 (j+1) ≤ WeightedGrover.F (8 * x4 j + 4 * x1 (j+1) + 2 * x2 (j+1) + x3 (j+1)))
    (h0 : wD x1 x2 x3 x4 0 ≤ 1 / 160) :
    wD x1 x2 x3 x4 2 < log (450 / 449) := by
  unfold wD at *
  have hc := (WeightedGrover.chain x1 x2 x3 x4 h1 h2 h3 h4 s1 s2 s3 s4 h0 2).2
  norm_num at hc
  have hnn : 0 ≤ 75 * (8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0) := by
    have := h1 0; have := h2 0; have := h3 0; have := h4 0; positivity
  have hp : (75 * (8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0)) ^ 4 ≤ (75 * (1 / 160 : ℝ)) ^ 4 :=
    pow_le_pow_left₀ hnn (by linarith) 4
  have he : (75 * (1 / 160 : ℝ)) ^ 4 = 75 * (75 * (75 * (1 / 160) ^ 2) ^ 2) := by norm_num
  have ht := YM001.ResidualCert.two_steps
  nlinarith

/-- **Negative control (but-for).** The entry threshold is load-bearing: starting from
`wD 0 = 1/100` instead of `≤ 1/160`, the same two-step bound `75³·D₀⁴` is *not* below
`log(450/449)` (which is `≤ 1/449`). So the chain does not close without the R3 entry. -/
theorem entry_is_needed : ¬ ((75 : ℝ) ^ 3 * (1 / 100) ^ 4 < log (450 / 449)) := by
  have h := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 450 / 449 by norm_num)
  norm_num at h ⊢
  linarith

/-! ## Part IV — Theorem A from four named open obligations -/

/-- **Theorem A, conditional.** `Θ` indexes cutoff and volume (and, for general `G`, the group
data); every hypothesis is required for **all** `θ`, which is where uniformity lives.

Open obligations (none is proved in YM-001):
* `R3entry`   — stage-0 entry on the physical trajectory; sufficient: `entry_M1` under (M1′)
  or `entry_D271` under the D271 matching theorem (both OPEN).
* `GroverStep` — the per-scale steps `s1…s4` (D263; ZITAT arXiv 2611.07400 for the squaring).
* `GapCriterion` — defect below `log(450/449)` for all `θ` ⇒ uniform lattice gap
  (Grover criterion, ZITAT; 4D (R3)-criterion of manuscript §12).
* `Continuum` — uniform lattice gap ⇒ Theorem A: B-COMPAT(ii), T1-α, (O1), (E1′) via §5–§6
  (T188); for general `G` also (AVG_G).

Lean checks that these four, and nothing else, close the chain. -/
theorem theoremA_conditional {Θ : Type*} (TheoremA UniformLatticeGap : Prop)
    (x1 x2 x3 x4 : Θ → ℕ → ℝ)
    (h1 : ∀ θ j, 0 ≤ x1 θ j) (h2 : ∀ θ j, 0 ≤ x2 θ j)
    (h3 : ∀ θ j, 0 ≤ x3 θ j) (h4 : ∀ θ j, 0 ≤ x4 θ j)
    (BUV : Θ → ℝ) (hBUV : ∀ θ, 0 ≤ BUV θ)
    (R3entry : ∀ θ, wD (x1 θ) (x2 θ) (x3 θ) (x4 θ) 0 + BUV θ < 1 / 160)
    (GroverStep : ∀ θ,
      (∀ j, x1 θ (j+1) ≤ WeightedGrover.F (8 * x1 θ j + 4 * x2 θ j + 2 * x3 θ j + x4 θ j)) ∧
      (∀ j, x2 θ (j+1) ≤ WeightedGrover.F (8 * x2 θ j + 4 * x3 θ j + 2 * x4 θ j + x1 θ (j+1))) ∧
      (∀ j, x3 θ (j+1) ≤ WeightedGrover.F (8 * x3 θ j + 4 * x4 θ j + 2 * x1 θ (j+1) + x2 θ (j+1))) ∧
      (∀ j, x4 θ (j+1) ≤ WeightedGrover.F (8 * x4 θ j + 4 * x1 θ (j+1) + 2 * x2 θ (j+1) + x3 θ (j+1))))
    (GapCriterion : (∀ θ, wD (x1 θ) (x2 θ) (x3 θ) (x4 θ) 2 < log (450 / 449)) → UniformLatticeGap)
    (Continuum : UniformLatticeGap → TheoremA) :
    TheoremA := by
  apply Continuum
  apply GapCriterion
  intro θ
  obtain ⟨s1, s2, s3, s4⟩ := GroverStep θ
  exact below_threshold (x1 θ) (x2 θ) (x3 θ) (x4 θ) (h1 θ) (h2 θ) (h3 θ) (h4 θ) s1 s2 s3 s4
    (by have := R3entry θ; have := hBUV θ; linarith)

end YM001.TheoremAChain

#print axioms YM001.TheoremAChain.theoremC_gap
#print axioms YM001.TheoremAChain.entry_M1
#print axioms YM001.TheoremAChain.entry_D271
#print axioms YM001.TheoremAChain.below_threshold
#print axioms YM001.TheoremAChain.entry_is_needed
#print axioms YM001.TheoremAChain.theoremA_conditional
