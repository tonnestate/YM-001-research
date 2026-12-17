import Mathlib
import YM001.WeightedGrover
import YM001.ResidualCert
import YM001.D271Budget
import YM001.TransferGap

/-!
# YM-001: Theorem A as a Lean-checked conditional chain (2026-12-17)

This file composes results that are already proved elsewhere in `formal/YM001`; it proves no new
analytic estimate. It makes one thing machine-checkable: **which statements are still missing, and
that nothing else is missing** for the quantitative lattice chain.

* Part I  — Satz C (strong coupling, finite lattice): gap `m ≥ 4/5` from the D265 certificate.
* Part II — the two ways the stage-0 entry `D₀ + B_UV < 1/160` can be discharged:
  (M1′) via D265 on the effective measure, or the D271 budget route.
* Part III — weighted Grover chain: entry ⇒ defect below `log(450/449)` after two doublings.
* Part IV — `uniform_physical_gap` (D284/D285): the former obligations O-3 (`GapCriterion`) and
  O-2 (`GroverStep`) are theorems: entry + transfer representation ⇒ physical gap
  `≥ log(32/15)/ℓ₀` at every cutoff and every dyadic volume. `theoremA_conditional`: Theorem A
  from R3entry (O-1), the transfer representation (assumed physical input, EXTERN) and
  Continuum (O-4).

Nothing here is an `axiom` and nothing uses `sorry`. Every open obligation is a *hypothesis of a
theorem*; physical objects that Mathlib cannot express (Wilson measure, transfer operator,
OS reconstruction: OBLIGATIONS.md F1–F3) appear only through the real numbers and propositions
they produce. Only `TheoremA` is an opaque proposition; the uniform lattice gap is stated concretely
as a bound on the transfer spectrum (see the read-back in manuscript/YM-PROOF-COMPLETE.md).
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

/-! ## Part IV — uniform physical gap from entry + transfer representation (D284, D285)

D284 eliminated O-3 (`GapCriterion`); D285 eliminates O-2 (`GroverStep`): every Grover step is
derived from T143 Satz 25 (`TransferGap.satz25_tsum`, `one_direction_step`) with sequential
smallness (`rect_step_seq`, `chain_seq`). Remaining inputs:
* `TransferRep` — ASSUMED physical input (T143 Satz 24; EXTERN Lüscher 1977, Osterwalder–Seiler
  1978): positive-transfer form of the fixed-coupling Wilson log-partition function `Z θ` on every
  periodic box with positive integer sides, in every direction;
* `R3entry` — O-1, on a box of physical size `a·L₀ ≤ ℓ₀`;
* `Continuum` — O-4. -/

/-- **Uniform physical transfer gap.** For every cutoff `θ`, every dyadic cube `A1(2^j L₀)` and
every spectral representation `μ` of its direction-0 transfer matrix, every excited level obeys
`μ_k ≤ μ₀·exp(−a·m*)` with `m* = log(32/15)/ℓ₀`. -/
theorem uniform_physical_gap {Θ : Type*}
    (a : Θ → ℝ) (L0 : Θ → ℕ) (ℓ0 : ℝ) (ha : ∀ θ, 0 < a θ) (hL0 : ∀ θ, 0 < L0 θ)
    (hphys : ∀ θ, a θ * L0 θ ≤ ℓ0)
    (Z : Θ → WeightedGrover.Rect → ℝ)
    (TransferRep : ∀ θ i R, TransferGap.PosNatRect R → TransferGap.TransferRep (Z θ) i R)
    (BUV : Θ → ℝ) (hBUV : ∀ θ, 0 ≤ BUV θ)
    (R3entry : ∀ θ, WeightedGrover.rectDefect (Z θ) (WeightedGrover.A1 (L0 θ : ℝ)) + BUV θ < 1 / 160) :
    ∀ θ j (μ : ℕ → ℝ) ℓ c,
      TransferGap.IsTransferSpectrum (Z θ) 0 (WeightedGrover.A1 ((2 ^ j * L0 θ : ℕ) : ℝ)) μ ℓ c →
      ∀ k, k ≠ 0 → μ k ≤ μ 0 * exp (-(a θ * (log (32 / 15) / ℓ0))) := by
  intro θ j μ ℓ c hspec k hk
  have hr := TransferGap.uniform_gap_spectral (Z θ) (L0 θ) (hL0 θ) (TransferRep θ)
    (by have := R3entry θ; have := hBUV θ; linarith) j μ ℓ c hspec k hk
  obtain ⟨-, hnn, -, hpos, -⟩ := hspec
  have hg := TransferGap.physical_gap _ (a θ) ℓ0 (L0 θ) (hL0 θ) (ha θ) (hphys θ)
    (div_nonneg (hnn k) hpos.le) hr
  rw [div_le_iff₀ hpos] at hg
  linarith

/-- **Theorem A, conditional (D285 form).** Open: `R3entry` (O-1) and `Continuum` (O-4).
Assumed physical input: `TransferRep`. No `GapCriterion` (D284) and no `GroverStep` (D285).
`Continuum` receives a concrete spectral statement. -/
theorem theoremA_conditional {Θ : Type*} (TheoremA : Prop)
    (a : Θ → ℝ) (L0 : Θ → ℕ) (ℓ0 : ℝ) (ha : ∀ θ, 0 < a θ) (hL0 : ∀ θ, 0 < L0 θ)
    (hphys : ∀ θ, a θ * L0 θ ≤ ℓ0)
    (Z : Θ → WeightedGrover.Rect → ℝ)
    (TransferRep : ∀ θ i R, TransferGap.PosNatRect R → TransferGap.TransferRep (Z θ) i R)
    (BUV : Θ → ℝ) (hBUV : ∀ θ, 0 ≤ BUV θ)
    (R3entry : ∀ θ, WeightedGrover.rectDefect (Z θ) (WeightedGrover.A1 (L0 θ : ℝ)) + BUV θ < 1 / 160)
    (Continuum : (∀ θ j (μ : ℕ → ℝ) ℓ c,
      TransferGap.IsTransferSpectrum (Z θ) 0 (WeightedGrover.A1 ((2 ^ j * L0 θ : ℕ) : ℝ)) μ ℓ c →
      ∀ k, k ≠ 0 → μ k ≤ μ 0 * exp (-(a θ * (log (32 / 15) / ℓ0)))) → TheoremA) :
    TheoremA :=
  Continuum (uniform_physical_gap a L0 ℓ0 ha hL0 hphys Z TransferRep BUV hBUV R3entry)

end YM001.TheoremAChain

#print axioms YM001.TheoremAChain.theoremC_gap
#print axioms YM001.TheoremAChain.entry_M1
#print axioms YM001.TheoremAChain.entry_D271
#print axioms YM001.TheoremAChain.below_threshold
#print axioms YM001.TheoremAChain.entry_is_needed
#print axioms YM001.TheoremAChain.uniform_physical_gap
#print axioms YM001.TheoremAChain.theoremA_conditional
