/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.TheoremAChain).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib
import YM001.YM_TONN_WeightedGrover
import YM001.YM_TONN_ResidualCert
import YM001.YM_TONN_D271Budget
import YM001.YM_TONN_TransferGap
import YM001.YM_TONN_Continuum

/-!
# YM-001: Theorem A as a Lean-checked conditional YM_TONN_chain (2026-12-17)

This file composes results that are already proved elsewhere in `formal/YM001`; it proves no new
analytic estimate. It makes one thing machine-checkable: **which statements are still missing, and
that nothing else is missing** for the quantitative lattice YM_TONN_chain.

* Part I  — Satz C (strong coupling, finite lattice): gap `m ≥ 4/5` from the D265 certificate.
* Part II — the two ways the stage-0 entry `D₀ + B_UV < 1/160` can be discharged:
  (M1′) via D265 on the effective measure, or the D271 budget route.
* Part III — weighted Grover YM_TONN_chain: entry ⇒ defect below `log(450/449)` after two doublings.
* Part IV — `YM_TONN_uniform_physical_gap` (D284/D285): the former obligations O-3 (`GapCriterion`) and
  O-2 (`GroverStep`) are theorems: entry + transfer representation ⇒ physical gap
  `≥ log(32/15)/ℓ₀` at every cutoff and every dyadic volume.
* Part V — `YM_TONN_theoremA_concrete` (D286): the former opaque `Continuum` (O-4) is replaced by its
  concrete content. Lattice bound `0 ≤ C(t) ≤ e^{-m_* t}C(0)`, thermal suppression, the iterated
  continuum limit and the OS spectral conclusion `E_H([0,m_*))P_⊥ = 0` are proved
  (`YM001.YM_TONN_Continuum`); OS reconstruction, the spectral theorem, `Converges`, Lemma 5.3 and the
  lattice spectral form enter as named hypotheses.

Nothing here is an `axiom` and nothing uses `sorry`. Every open obligation is a *hypothesis of a
theorem*; physical objects that Mathlib cannot express (Wilson measure, transfer operator,
OS reconstruction: OBLIGATIONS.md F1–F3) appear only through the real numbers and propositions
they produce. Since D286 there is no opaque proposition left: the uniform lattice gap is a bound on the
transfer spectrum and the conclusion is a statement about the OS spectral projection (see the read-back in manuscript/YM-PROOF-COMPLETE.md).
-/

open Real

namespace YM001.YM_TONN_TheoremAChain

/-- Weighted defect with YM_TONN_multiplicities (8,4,2,1) at scale `j`. -/
def wD (x1 x2 x3 x4 : ℕ → ℝ) (j : ℕ) : ℝ := 8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j

/-! ## Part I — Satz C (PROVED under the D265 inputs) -/

/-- **Satz C, gap form, at `L = 8`.** Inputs (from D265, not formalised): the single-cluster bound
`Λ ≤ 216·8⁴·ρ³²` and the Gram YM_TONN_readout `exp(−8m) ≤ exp Λ − 1`. For `0 < ρ ≤ 1/2`
(i.e. `β ≤ 4.3·10⁻⁴` by `YM_TONN_rho_half`), the transfer gap is at least `4/5`. -/
theorem YM_TONN_theoremC_gap (m ρ Λ : ℝ) (hρ0 : 0 < ρ) (hρ : ρ ≤ 1 / 2) (hΛ0 : 0 < Λ)
    (hΛ : Λ ≤ 216 * 8 ^ 4 * ρ ^ 32) (hread : exp (-m * 8) ≤ exp Λ - 1) : 4 / 5 ≤ m := by
  have hρ32 : ρ ^ 32 ≤ (1 / 2 : ℝ) ^ 32 := pow_le_pow_left₀ hρ0.le hρ 32
  have hΛ' : Λ ≤ 216 * 8 ^ 4 * (1 / 2 : ℝ) ^ 32 :=
    le_trans hΛ (mul_le_mul_of_nonneg_left hρ32 (by norm_num))
  have hnum : (216 : ℝ) * 8 ^ 4 * (1 / 2) ^ 32 ≤ 1 / 2 := by norm_num
  have hg := YM001.YM_TONN_ResidualCert.YM_TONN_gap_from_cert m 8 Λ (by norm_num) hΛ0 (by linarith) hread
  have hlog : log (8 * Λ) ≤ log (1728 * 8 ^ 4 * (1 / 2 : ℝ) ^ 32) :=
    log_le_log (by positivity) (by linarith)
  have hv := YM001.YM_TONN_ResidualCert.YM_TONN_gap_value
  linarith

/-! ## Part II — stage-0 entry (R3): two sufficient routes -/

/-- **Entry via (M1′).** (M1′)(a)–(c) are exactly what the D265 proof needs on the effective
measure; they enter through its two outputs: cluster bounds `Λ_k ≤ 27·2^k·W`, `W = L′⁴ρ^{4L′}`,
and the YM_TONN_readout `D_eff ≤ 2Σ m_k Λ_k`. (M1′)(d) is the torus-ratio compatibility `hd`. -/
theorem YM_TONN_entry_M1 (L : ℕ) (hL : 8 ≤ L) (ρ : ℝ) (hρ0 : 0 ≤ ρ) (hρ : ρ ≤ 1 / 2)
    (Λ0 Λ1 Λ2 Λ3 Deff D0 BUV : ℝ)
    (h0 : Λ0 ≤ 27 * ((L : ℝ) ^ 4 * ρ ^ (4 * L))) (h1 : Λ1 ≤ 54 * ((L : ℝ) ^ 4 * ρ ^ (4 * L)))
    (h2 : Λ2 ≤ 108 * ((L : ℝ) ^ 4 * ρ ^ (4 * L))) (h3 : Λ3 ≤ 216 * ((L : ℝ) ^ 4 * ρ ^ (4 * L)))
    (hD265 : Deff ≤ 2 * (8 * Λ0 + 4 * Λ1 + 2 * Λ2 + Λ3))
    (hd : |D0 - Deff| ≤ 1 / 320 - BUV) :
    D0 + BUV < 1 / 160 := by
  have hm := YM001.YM_TONN_ResidualCert.YM_TONN_multiplicities Λ0 Λ1 Λ2 Λ3 _ h0 h1 h2 h3
  have hc := YM001.YM_TONN_ResidualCert.YM_TONN_cert_small ρ hρ0 hρ L hL
  have hc' : 1728 * ((L : ℝ) ^ 4 * ρ ^ (4 * L)) < 1 / 320 := by
    rw [← mul_assoc]; exact hc
  have hdu := (abs_le.mp hd).2
  linarith

/-- **Entry via the D271 budget.** On one and the same physical trajectory: the D265 part is at
most `27/16384`, the D248 UV part is `B_UV ≤ 1/320`, and the D271 matching transfer is at most
`16/12000 + 1/11999`. The arithmetic is `YM_TONN_D271_strict_entry_budget`. -/
theorem YM_TONN_entry_D271 (D0 DIR BUV : ℝ) (hIR : DIR ≤ 27 / 16384) (hUV : BUV ≤ 1 / 320)
    (hmatch : D0 - DIR ≤ 16 / 12000 + 1 / 11999) :
    D0 + BUV < 1 / 160 := by
  have hq := YM001.YM_TONN_D271.YM_TONN_D271_strict_entry_budget
  have hr : (27 : ℝ) / 16384 + 1 / 320 + 16 / 12000 + 1 / 11999 < 1 / 160 := by
    have h := (Rat.cast_lt (K := ℝ)).mpr hq
    push_cast at h
    exact h
  linarith

/-! ## Part III — weighted Grover YM_TONN_chain (PROVED under the per-scale step hypotheses) -/

/-- Entry `wD 0 ≤ 1/160` and the D263 per-scale steps give `wD 2 < log(450/449)`. -/
theorem YM_TONN_below_threshold (x1 x2 x3 x4 : ℕ → ℝ)
    (h1 : ∀ j, 0 ≤ x1 j) (h2 : ∀ j, 0 ≤ x2 j) (h3 : ∀ j, 0 ≤ x3 j) (h4 : ∀ j, 0 ≤ x4 j)
    (s1 : ∀ j, x1 (j+1) ≤ YM_TONN_WeightedGrover.F (8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j))
    (s2 : ∀ j, x2 (j+1) ≤ YM_TONN_WeightedGrover.F (8 * x2 j + 4 * x3 j + 2 * x4 j + x1 (j+1)))
    (s3 : ∀ j, x3 (j+1) ≤ YM_TONN_WeightedGrover.F (8 * x3 j + 4 * x4 j + 2 * x1 (j+1) + x2 (j+1)))
    (s4 : ∀ j, x4 (j+1) ≤ YM_TONN_WeightedGrover.F (8 * x4 j + 4 * x1 (j+1) + 2 * x2 (j+1) + x3 (j+1)))
    (h0 : wD x1 x2 x3 x4 0 ≤ 1 / 160) :
    wD x1 x2 x3 x4 2 < log (450 / 449) := by
  unfold wD at *
  have hc := (YM_TONN_WeightedGrover.YM_TONN_chain x1 x2 x3 x4 h1 h2 h3 h4 s1 s2 s3 s4 h0 2).2
  norm_num at hc
  have hnn : 0 ≤ 75 * (8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0) := by
    have := h1 0; have := h2 0; have := h3 0; have := h4 0; positivity
  have hp : (75 * (8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0)) ^ 4 ≤ (75 * (1 / 160 : ℝ)) ^ 4 :=
    pow_le_pow_left₀ hnn (by linarith) 4
  have he : (75 * (1 / 160 : ℝ)) ^ 4 = 75 * (75 * (75 * (1 / 160) ^ 2) ^ 2) := by norm_num
  have ht := YM001.YM_TONN_ResidualCert.YM_TONN_two_steps
  nlinarith

/-- **Negative control (but-for).** The entry threshold is load-bearing: starting from
`wD 0 = 1/100` instead of `≤ 1/160`, the same two-step bound `75³·D₀⁴` is *not* below
`log(450/449)` (which is `≤ 1/449`). So the YM_TONN_chain does not close without the R3 entry. -/
theorem YM_TONN_entry_is_needed : ¬ ((75 : ℝ) ^ 3 * (1 / 100) ^ 4 < log (450 / 449)) := by
  have h := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 450 / 449 by norm_num)
  norm_num at h ⊢
  linarith

/-! ## Part IV — uniform physical gap from entry + transfer representation (D284, D285)

D284 eliminated O-3 (`GapCriterion`); D285 eliminates O-2 (`GroverStep`): every Grover step is
derived from T143 Satz 25 (`YM_TONN_TransferGap.YM_TONN_satz25_tsum`, `YM_TONN_one_direction_step`) with sequential
smallness (`YM_TONN_rect_step_seq`, `YM_TONN_chain_seq`). Remaining inputs:
* `TransferRep` — ASSUMED physical input (T143 Satz 24; EXTERN Lüscher 1977, Osterwalder–Seiler
  1978): positive-transfer form of the fixed-coupling Wilson log-partition function `Z θ` on every
  periodic box with positive integer sides, in every direction;
* `R3entry` — O-1, on a box of physical size `a·L₀ ≤ ℓ₀`;
* O-4 is treated in Part V. -/

/-- **Uniform physical transfer gap.** For every cutoff `θ`, every dyadic cube `A1(2^j L₀)` and
every spectral representation `μ` of its direction-0 transfer matrix, every excited level obeys
`μ_k ≤ μ₀·exp(−a·m*)` with `m* = log(32/15)/ℓ₀`. -/
theorem YM_TONN_uniform_physical_gap {Θ : Type*}
    (a : Θ → ℝ) (L0 : Θ → ℕ) (ℓ0 : ℝ) (ha : ∀ θ, 0 < a θ) (hL0 : ∀ θ, 0 < L0 θ)
    (hphys : ∀ θ, a θ * L0 θ ≤ ℓ0)
    (Z : Θ → YM_TONN_WeightedGrover.Rect → ℝ)
    (TransferRep : ∀ θ i R, YM_TONN_TransferGap.PosNatRect R → YM_TONN_TransferGap.TransferRep (Z θ) i R)
    (BUV : Θ → ℝ) (hBUV : ∀ θ, 0 ≤ BUV θ)
    (R3entry : ∀ θ, YM_TONN_WeightedGrover.rectDefect (Z θ) (YM_TONN_WeightedGrover.A1 (L0 θ : ℝ)) + BUV θ < 1 / 160) :
    ∀ θ j (μ : ℕ → ℝ) ℓ c,
      YM_TONN_TransferGap.IsTransferSpectrum (Z θ) 0 (YM_TONN_WeightedGrover.A1 ((2 ^ j * L0 θ : ℕ) : ℝ)) μ ℓ c →
      ∀ k, k ≠ 0 → μ k ≤ μ 0 * exp (-(a θ * (log (32 / 15) / ℓ0))) := by
  intro θ j μ ℓ c hspec k hk
  have hr := YM_TONN_TransferGap.YM_TONN_uniform_gap_spectral (Z θ) (L0 θ) (hL0 θ) (TransferRep θ)
    (by have := R3entry θ; have := hBUV θ; linarith) j μ ℓ c hspec k hk
  obtain ⟨-, hnn, -, hpos, -⟩ := hspec
  have hg := YM_TONN_TransferGap.YM_TONN_physical_gap _ (a θ) ℓ0 (L0 θ) (hL0 θ) (ha θ) (hphys θ)
    (div_nonneg (hnn k) hpos.le) hr
  rw [div_le_iff₀ hpos] at hg
  linarith

/-! ## Part V — O-4 made concrete (D286): from the uniform gap to the OS spectrum

The former opaque `Continuum : (uniform gap) → TheoremA` is replaced by its concrete content.
Lattice family `(N, p)`: mesh `a N → 0`, volume index `p` along the `volumeOrder` of the OpenAI
construction (3456e5e), limits taken as `lim_p lim_N` (RECON D17). Inputs, each named:
* `TransferRep` — ASSUMED physical input (T143 Satz 24; RECON D20; EXTERN Lüscher, OS);
* `R3entry` — O-1 in the iterated form `H_start^it` (for each `p`, eventually in `N`);
* `hspec`, `hΛ` — (DYADIC): the `(N,p)` torus is the cube of side `2^{j} L₀` with `a L₀ ≤ ℓ₀`,
  its direction-0 transfer spectrum is `μ N p`, and its physical length `≥ Λ p ℓ₀`, `Λ → ∞`;
* `hV` — spectral form of the lattice connected vacuum correlation (RECON D20, by hand):
  `V = Σ_{k≥1} c_k (μ_k/μ₀)^τ`, `c_k = |⟨k|ψ_F⟩|² ≥ 0`;
* `hL53` — manuscript Lemma 5.3(b,c) with the iterated moment bound `B F t` (RECON D17, by hand;
  the moment bound is what `Converges` gives, not the joint OBL-JOINT-O1);
* `hconvN`, `hconvp` — iterated convergence of the torus correlations (`Converges`, EXTERN);
* `hOS`, `hint`, `hP`, `hD` — OS reconstruction and the spectral theorem for the limit Hamiltonian
  (EXTERN; T130, T188 Satz 166 / (E1′)): `S_F(t) = ∫ e^{-tλ} dν_F`, `‖P ψ_F‖² = ν_F([0,m))`
  for `P = E_H([0,m_*))P_⊥`, and `{ψ_F}` total.
Conclusion: `P = 0`, i.e. `spec(H) ∩ [0, m_*) = ∅` on `Ω^⊥`, together with the continuum bound
`0 ≤ S_F(t) ≤ e^{-m_* t} S_F(0)` for every token word `F`. Theorem A additionally needs the
Wightman/Lorentz step and the selected-phase identification (T130 steps 2, 4), not formalised. -/

open Filter Topology MeasureTheory Set in
theorem YM_TONN_theoremA_concrete
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N p, 0 < L0 N p) (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (Z : ℕ → ℕ → YM_TONN_WeightedGrover.Rect → ℝ)
    (TransferRep : ∀ N p i R, YM_TONN_TransferGap.PosNatRect R → YM_TONN_TransferGap.TransferRep (Z N p) i R)
    (BUV : ℕ → ℕ → ℝ) (hBUV : ∀ N p, 0 ≤ BUV N p)
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      YM_TONN_WeightedGrover.rectDefect (Z N p) (YM_TONN_WeightedGrover.A1 (L0 N p : ℝ)) + BUV N p < 1 / 160)
    (j : ℕ → ℕ → ℕ) (μ : ℕ → ℕ → ℕ → ℝ) (ℓ : ℕ → ℕ → ℕ) (cc : ℕ → ℕ → ℝ)
    (hspec : ∀ N p, YM_TONN_TransferGap.IsTransferSpectrum (Z N p) 0
      (YM_TONN_WeightedGrover.A1 ((2 ^ j N p * L0 N p : ℕ) : ℝ)) (μ N p) (ℓ N p) (cc N p))
    (Λ : ℕ → ℝ) (hΛ : ∀ p, ∀ᶠ N in atTop, Λ p ≤ (2 : ℝ) ^ j N p) (hΛinf : Tendsto Λ atTop atTop)
    {ι : Type*} (c : ι → ℕ → ℕ → ℕ → ℝ) (hc : ∀ F N p n, 0 ≤ c F N p n)
    (hcs : ∀ F N p, Summable (fun n => c F N p (n + 1)))
    (V : ι → ℕ → ℕ → ℕ → ℝ)
    (hV : ∀ F N p τ, V F N p τ = ∑' n, c F N p (n + 1) * (μ N p (n + 1) / μ N p 0) ^ τ)
    (T : ι → ℝ → ℕ → ℕ → ℝ) (B : ι → ℝ → ℝ) (hB : ∀ F t, 0 ≤ B F t)
    (hL53 : ∀ F t, 0 ≤ t → ∀ᶠ p in atTop, ∀ᶠ N in atTop,
      |T F t N p - V F N p ⌊t / a N⌋₊| ≤
        (∑' n, (μ N p (n + 1) / μ N p 0) ^ ℓ N p) * B F t +
          √((∑' n, (μ N p (n + 1) / μ N p 0) ^ ℓ N p) * B F t))
    (row : ι → ℝ → ℕ → ℝ) (S : ι → ℝ → ℝ)
    (hconvN : ∀ F t p, Tendsto (fun N => T F t N p) atTop (𝓝 (row F t p)))
    (hconvp : ∀ F t, Tendsto (row F t) atTop (𝓝 (S F t)))
    (ν : ι → Measure ℝ) [∀ F, IsFiniteMeasure (ν F)]
    (hint : ∀ F t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) (ν F))
    (hOS : ∀ F t, 0 ≤ t → S F t = ∫ x, exp (-(t * x)) ∂(ν F))
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (ψ : ι → E)
    (hD : Dense (Submodule.span ℂ (range ψ) : Set E)) (P : E →L[ℂ] E)
    (hP : ∀ F, ‖P (ψ F)‖ ^ 2 = (ν F (Iio (log (32 / 15) / ℓ0))).toReal) :
    P = 0 ∧ ∀ F, ν F (Iio (log (32 / 15) / ℓ0)) = 0 ∧
      ∀ t, 0 ≤ t → 0 ≤ S F t ∧ S F t ≤ exp (-(log (32 / 15) / ℓ0 * t)) * S F 0 := by
  have hℓ0 : 0 < ℓ0 := lt_of_lt_of_le (mul_pos (ha 0) (by exact_mod_cast hL0 0 0)) (hphys 0 0)
  have hm : 0 ≤ log (32 / 15) / ℓ0 := div_nonneg (log_nonneg (by norm_num)) hℓ0.le
  have hgapNp : ∀ p, ∀ᶠ N in atTop, ∀ k, k ≠ 0 →
      μ N p k ≤ μ N p 0 * exp (-(a N * (log (32 / 15) / ℓ0))) := fun p =>
    (R3entry p).mono fun N hE =>
      YM_TONN_uniform_physical_gap (Θ := Unit) (fun _ => a N) (fun _ => L0 N p) ℓ0 (fun _ => ha N)
        (fun _ => hL0 N p) (fun _ => hphys N p) (fun _ => Z N p) (fun _ => TransferRep N p)
        (fun _ => BUV N p) (fun _ => hBUV N p) (fun _ => hE) () (j N p) (μ N p) (ℓ N p) (cc N p)
        (hspec N p)
  obtain ⟨hzζ, hζ⟩ := YM_TONN_Continuum.YM_TONN_thermal_vanishes
    (fun N p => ∑' n, (μ N p (n + 1) / μ N p 0) ^ ℓ N p) j Λ
    (fun p => (R3entry p).mono fun N hE =>
      YM_TONN_Continuum.YM_TONN_thermal_suppression (Z N p) (L0 N p) (hL0 N p) (TransferRep N p)
        (by linarith [hBUV N p]) (j N p) (μ N p) (ℓ N p) (cc N p) (hspec N p)) hΛ hΛinf
  exact YM_TONN_Continuum.YM_TONN_continuum_core a ha ha0 _ hm μ ℓ (fun N p => (hspec N p).2.1)
    (fun N p => (hspec N p).2.2.2.1) hgapNp _ (fun p => (rpow_pos_of_pos (by norm_num) _).le)
    hzζ hζ c hc hcs V hV T B hB hL53 row S
    hconvN hconvp ν hint hOS ψ hD P hP

/-! ## Part VI — every period (D287): (DYADIC) eliminated

`TransferFamily` (one transfer spectrum per cross-section for all lengths: T143 Satz 24 / RECON D20
in full) and the RECON D16 interpolation replace (DYADIC): the `(N,p)` torus may be any integer cube
of side `n ≥ L₀`. Price: the rate is `m_*/2 = log(32/15)/(2ℓ₀)`. -/

open Filter Topology MeasureTheory Set in
theorem YM_TONN_theoremA_allperiods
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N p, 0 < L0 N p) (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (Z : ℕ → ℕ → YM_TONN_WeightedGrover.Rect → ℝ)
    (TransferFamily : ∀ N p, YM_TONN_Continuum.TransferFamily (Z N p))
    (BUV : ℕ → ℕ → ℝ) (hBUV : ∀ N p, 0 ≤ BUV N p)
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      YM_TONN_WeightedGrover.rectDefect (Z N p) (YM_TONN_WeightedGrover.A1 (L0 N p : ℝ)) + BUV N p < 1 / 160)
    (n : ℕ → ℕ → ℕ) (hn : ∀ p, ∀ᶠ N in atTop, L0 N p ≤ n N p)
    (μ : ℕ → ℕ → ℕ → ℝ) (cc : ℕ → ℕ → ℝ)
    (hfam : ∀ N p, YM_TONN_Continuum.IsTransferFamily (Z N p) 0 (YM_TONN_WeightedGrover.A1 (n N p : ℝ)) (μ N p)
      (cc N p))
    (Λ : ℕ → ℝ) (hΛ : ∀ p, ∀ᶠ N in atTop, Λ p ≤ (n N p : ℝ) / (2 * L0 N p))
    (hΛinf : Tendsto Λ atTop atTop)
    {ι : Type*} (c : ι → ℕ → ℕ → ℕ → ℝ) (hc : ∀ F N p k, 0 ≤ c F N p k)
    (hcs : ∀ F N p, Summable (fun k => c F N p (k + 1)))
    (V : ι → ℕ → ℕ → ℕ → ℝ)
    (hV : ∀ F N p τ, V F N p τ = ∑' k, c F N p (k + 1) * (μ N p (k + 1) / μ N p 0) ^ τ)
    (T : ι → ℝ → ℕ → ℕ → ℝ) (B : ι → ℝ → ℝ) (hB : ∀ F t, 0 ≤ B F t)
    (hL53 : ∀ F t, 0 ≤ t → ∀ᶠ p in atTop, ∀ᶠ N in atTop,
      |T F t N p - V F N p ⌊t / a N⌋₊| ≤
        (∑' k, (μ N p (k + 1) / μ N p 0) ^ n N p) * B F t +
          √((∑' k, (μ N p (k + 1) / μ N p 0) ^ n N p) * B F t))
    (row : ι → ℝ → ℕ → ℝ) (S : ι → ℝ → ℝ)
    (hconvN : ∀ F t p, Tendsto (fun N => T F t N p) atTop (𝓝 (row F t p)))
    (hconvp : ∀ F t, Tendsto (row F t) atTop (𝓝 (S F t)))
    (ν : ι → Measure ℝ) [∀ F, IsFiniteMeasure (ν F)]
    (hint : ∀ F t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) (ν F))
    (hOS : ∀ F t, 0 ≤ t → S F t = ∫ x, exp (-(t * x)) ∂(ν F))
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (ψ : ι → E)
    (hD : Dense (Submodule.span ℂ (range ψ) : Set E)) (P : E →L[ℂ] E)
    (hP : ∀ F, ‖P (ψ F)‖ ^ 2 = (ν F (Iio (log (32 / 15) / (2 * ℓ0)))).toReal) :
    P = 0 ∧ ∀ F, ν F (Iio (log (32 / 15) / (2 * ℓ0))) = 0 ∧
      ∀ t, 0 ≤ t → 0 ≤ S F t ∧ S F t ≤ exp (-(log (32 / 15) / (2 * ℓ0) * t)) * S F 0 := by
  have hℓ0 : 0 < ℓ0 := lt_of_lt_of_le (mul_pos (ha 0) (by exact_mod_cast hL0 0 0)) (hphys 0 0)
  have hm : 0 ≤ log (32 / 15) / (2 * ℓ0) := div_nonneg (log_nonneg (by norm_num)) (by linarith)
  -- per (N,p) with entry and L₀ ≤ n: the all-period bounds
  have hEP : ∀ p, ∀ᶠ N in atTop, ∃ k : ℕ, 2 ^ k * L0 N p ≤ n N p ∧ n N p ≤ 2 ^ (k + 1) * L0 N p ∧
      (∀ i, i ≠ 0 → (μ N p i / μ N p 0) ^ (2 * L0 N p) ≤ 15 / 32) ∧
      ∑' i, (μ N p (i + 1) / μ N p 0) ^ n N p ≤ (15 / 32 : ℝ) ^ (2 ^ k) := fun p =>
    ((R3entry p).and (hn p)).mono fun N ⟨hE, hnN⟩ =>
      YM_TONN_Continuum.YM_TONN_every_period (Z N p) (TransferFamily N p) (L0 N p) (hL0 N p)
        (by linarith [hBUV N p]) (n N p) hnN (μ N p) (cc N p) (hfam N p)
  have hgap : ∀ p, ∀ᶠ N in atTop, ∀ k, k ≠ 0 →
      μ N p k ≤ μ N p 0 * exp (-(a N * (log (32 / 15) / (2 * ℓ0)))) := fun p =>
    (hEP p).mono fun N ⟨_, _, _, hr, _⟩ k hk => by
      have h0μ := (hfam N p).2.2.1
      have hg := YM_TONN_TransferGap.YM_TONN_physical_gap _ (a N) (2 * ℓ0) (2 * L0 N p) (by have := hL0 N p; omega)
        (ha N) (by push_cast; nlinarith [hphys N p]) (div_nonneg ((hfam N p).1 k) h0μ.le) (hr k hk)
      rw [div_le_iff₀ h0μ] at hg
      linarith
  have hzζ : ∀ p, ∀ᶠ N in atTop,
      ∑' i, (μ N p (i + 1) / μ N p 0) ^ n N p ≤ (15 / 32 : ℝ) ^ Λ p := fun p =>
    ((hEP p).and (hΛ p)).mono fun N ⟨⟨k, _, hhi, _, hz⟩, hΛN⟩ => by
      refine hz.trans ?_
      rw [← Real.rpow_natCast]
      refine Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num) (hΛN.trans ?_)
      have hL : (0 : ℝ) < L0 N p := by exact_mod_cast hL0 N p
      rw [div_le_iff₀ (by positivity)]
      have : (n N p : ℝ) ≤ ((2 ^ (k + 1) * L0 N p : ℕ) : ℝ) := by exact_mod_cast hhi
      push_cast at this ⊢
      rw [pow_succ] at this
      linarith
  have hζ : Tendsto (fun p => (15 / 32 : ℝ) ^ Λ p) atTop (𝓝 0) :=
    (tendsto_rpow_atTop_of_base_lt_one _ (by norm_num) (by norm_num)).comp hΛinf
  exact YM_TONN_Continuum.YM_TONN_continuum_core a ha ha0 _ hm μ n (fun N p => (hfam N p).1)
    (fun N p => (hfam N p).2.2.1) hgap _ (fun p => (rpow_pos_of_pos (by norm_num) _).le)
    hzζ hζ c hc hcs V hV T B hB hL53 row S
    hconvN hconvp ν hint hOS ψ hD P hP


/-! ## Part VII — bounded observables (D288, owner proposal): Lemma 5.3 replaced by a theorem

For bounded observables (`‖A‖ ≤ M`, uniform in the cutoff: Wilson loops, characters, smeared
loops) the torus-vs-vacuum input `hL53` (manuscript Lemma 5.3, proved by hand) is now a Lean
theorem: `YM_TONN_Continuum.YM_TONN_half_period_thermal` bounds the excited weight at half the period on the dyadic
cube `2^{j+1} L₀` by `exp((1/75)(15/32)^{2^j}) − 1`, and `YM_TONN_Continuum.YM_TONN_bounded_connected_close` gives
`|C_per(t) − C_vac(t)| ≤ 6 M² Σ_{k≥1}(μ_k/μ₀)^{2^j L₀}` for lattice times up to half the period.
Remaining inputs for this class: the transfer-matrix (spectral) form `hT` of the periodic
correlator with matrix elements `|A_{kl}|²` and diagonal `A_{kk}` (RECON D20, by hand), the
half-period bookkeeping `hhalf`, and `Converges`/OS/spectral theorem as before. -/

open Filter Topology MeasureTheory Set in
theorem YM_TONN_theoremA_bounded
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N p, 0 < L0 N p) (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (Z : ℕ → ℕ → YM_TONN_WeightedGrover.Rect → ℝ)
    (TransferFamily : ∀ N p, YM_TONN_Continuum.TransferFamily (Z N p))
    (BUV : ℕ → ℕ → ℝ) (hBUV : ∀ N p, 0 ≤ BUV N p)
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      YM_TONN_WeightedGrover.rectDefect (Z N p) (YM_TONN_WeightedGrover.A1 (L0 N p : ℝ)) + BUV N p < 1 / 160)
    (j : ℕ → ℕ → ℕ) (μ : ℕ → ℕ → ℕ → ℝ) (cc : ℕ → ℕ → ℝ)
    (hfam : ∀ N p, YM_TONN_Continuum.IsTransferFamily (Z N p) 0
      (YM_TONN_WeightedGrover.A1 ((2 ^ (j N p + 1) * L0 N p : ℕ) : ℝ)) (μ N p) (cc N p))
    (Λ : ℕ → ℝ) (hΛ : ∀ p, ∀ᶠ N in atTop, Λ p ≤ (2 : ℝ) ^ j N p) (hΛinf : Tendsto Λ atTop atTop)
    {ι : Type*} (am : ι → ℕ → ℕ → ℕ → ℕ → ℝ) (dg : ι → ℕ → ℕ → ℕ → ℝ) (Mo : ι → ℝ)
    (ham : ∀ F N p k l, 0 ≤ am F N p k l) (hams : ∀ F N p k, Summable (am F N p k))
    (hamM : ∀ F N p k, ∑' l, am F N p k l ≤ Mo F ^ 2) (hdg : ∀ F N p k, |dg F N p k| ≤ Mo F)
    (hdiag : ∀ F N p, am F N p 0 0 = dg F N p 0 ^ 2)
    (T : ι → ℝ → ℕ → ℕ → ℝ)
    (hT : ∀ F t N p, T F t N p =
      (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p) - ⌊t / a N⌋₊) *
          ∑' l, (μ N p l / μ N p 0) ^ ⌊t / a N⌋₊ * am F N p k l) /
        (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p))) -
      ((∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p)) * dg F N p k) /
        (∑' k, (μ N p k / μ N p 0) ^ (2 * (2 ^ j N p * L0 N p)))) ^ 2)
    (hhalf : ∀ t, 0 ≤ t → ∀ᶠ p in atTop, ∀ᶠ N in atTop, ⌊t / a N⌋₊ ≤ 2 ^ j N p * L0 N p)
    (row : ι → ℝ → ℕ → ℝ) (S : ι → ℝ → ℝ)
    (hconvN : ∀ F t p, Tendsto (fun N => T F t N p) atTop (𝓝 (row F t p)))
    (hconvp : ∀ F t, Tendsto (row F t) atTop (𝓝 (S F t)))
    (ν : ι → Measure ℝ) [∀ F, IsFiniteMeasure (ν F)]
    (hint : ∀ F t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) (ν F))
    (hOS : ∀ F t, 0 ≤ t → S F t = ∫ x, exp (-(t * x)) ∂(ν F))
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (ψ : ι → E)
    (hD : Dense (Submodule.span ℂ (range ψ) : Set E)) (P : E →L[ℂ] E)
    (hP : ∀ F, ‖P (ψ F)‖ ^ 2 = (ν F (Iio (log (32 / 15) / ℓ0))).toReal) :
    P = 0 ∧ ∀ F, ν F (Iio (log (32 / 15) / ℓ0)) = 0 ∧
      ∀ t, 0 ≤ t → 0 ≤ S F t ∧ S F t ≤ exp (-(log (32 / 15) / ℓ0 * t)) * S F 0 := by
  have hℓ0 : 0 < ℓ0 := lt_of_lt_of_le (mul_pos (ha 0) (by exact_mod_cast hL0 0 0)) (hphys 0 0)
  have hm : 0 ≤ log (32 / 15) / ℓ0 := div_nonneg (log_nonneg (by norm_num)) hℓ0.le
  have hpos : ∀ N p, 0 < 2 ^ (j N p + 1) * L0 N p := fun N p => by have := hL0 N p; positivity
  have hgap : ∀ p, ∀ᶠ N in atTop, ∀ k, k ≠ 0 →
      μ N p k ≤ μ N p 0 * exp (-(a N * (log (32 / 15) / ℓ0))) := fun p =>
    (R3entry p).mono fun N hE =>
      YM_TONN_uniform_physical_gap (Θ := Unit) (fun _ => a N) (fun _ => L0 N p) ℓ0 (fun _ => ha N)
        (fun _ => hL0 N p) (fun _ => hphys N p) (fun _ => Z N p)
        (fun _ => YM_TONN_Continuum.YM_TONN_transferRep_of_family (Z N p) (TransferFamily N p))
        (fun _ => BUV N p) (fun _ => hBUV N p) (fun _ => hE) () (j N p + 1) (μ N p) _ (cc N p)
        (YM_TONN_Continuum.YM_TONN_spectrum_of_family (Z N p) _ (hpos N p) (μ N p) (cc N p) (hfam N p))
  set q : ℝ := 15 / 32
  have hzζ : ∀ p, ∀ᶠ N in atTop, ∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p) ≤
      exp ((1 / 75) * q ^ Λ p) - 1 := fun p =>
    ((R3entry p).and (hΛ p)).mono fun N ⟨hE, hΛN⟩ => by
      refine (YM_TONN_Continuum.YM_TONN_half_period_thermal (Z N p) (TransferFamily N p) (L0 N p) (hL0 N p)
        (by linarith [hBUV N p]) (j N p) (μ N p) (cc N p) (hfam N p)).trans ?_
      have : q ^ (2 ^ j N p) ≤ q ^ Λ p := by
        rw [← Real.rpow_natCast]
        refine Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num) ?_
        exact_mod_cast hΛN
      have := exp_le_exp.mpr (show (1 / 75) * q ^ (2 ^ j N p) ≤ (1 / 75) * q ^ Λ p by linarith)
      linarith
  have hζ0 : ∀ p, 0 ≤ exp ((1 / 75) * q ^ Λ p) - 1 := fun p => by
    have : 0 ≤ (1 / 75) * q ^ Λ p := by positivity
    linarith [add_one_le_exp ((1 / 75) * q ^ Λ p)]
  have hζ : Tendsto (fun p => exp ((1 / 75) * q ^ Λ p) - 1) atTop (𝓝 0) := by
    have h1 : Tendsto (fun p => q ^ Λ p) atTop (𝓝 0) :=
      (tendsto_rpow_atTop_of_base_lt_one _ (by norm_num) (by norm_num)).comp hΛinf
    have h2 := ((Real.continuous_exp.tendsto _).comp (h1.const_mul (1 / 75))).sub_const 1
    simpa using h2
  have hL53 : ∀ F t, 0 ≤ t → ∀ᶠ p in atTop, ∀ᶠ N in atTop,
      |T F t N p - (fun F N p τ => ∑' l, am F N p 0 (l + 1) * (μ N p (l + 1) / μ N p 0) ^ τ)
          F N p ⌊t / a N⌋₊| ≤
        (∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p)) * (6 * Mo F ^ 2) +
          √((∑' k, (μ N p (k + 1) / μ N p 0) ^ (2 ^ j N p * L0 N p)) * (6 * Mo F ^ 2)) := by
    intro F t ht
    filter_upwards [hhalf t ht] with p hp
    filter_upwards [hp] with N hτ
    obtain ⟨hnn, hmax, h0μ, hrep⟩ := hfam N p
    set r : ℕ → ℝ := fun k => μ N p k / μ N p 0
    set h := 2 ^ j N p * L0 N p
    set τ := ⌊t / a N⌋₊
    have hr0 : r 0 = 1 := div_self h0μ.ne'
    have hr : ∀ k, 0 ≤ r k := fun k => div_nonneg (hnn k) h0μ.le
    have hr1 : ∀ k, r k ≤ 1 := fun k => (div_le_one h0μ).2 (hmax k)
    have hhpos : 0 < h := by have := hL0 N p; positivity
    have hz : Summable (fun k => r k ^ h) := by
      have := ((hrep h hhpos).1).div_const (μ N p 0 ^ h)
      simpa [r, div_pow] using this
    have hb := YM_TONN_Continuum.YM_TONN_bounded_connected_close r (am F N p) (dg F N p) (Mo F) h τ hr0 hr hr1 hz
      hτ (ham F N p) (hams F N p) (hamM F N p) (hdg F N p)
    have hgs : Summable (fun l => r l ^ τ * am F N p 0 l) :=
      Summable.of_nonneg_of_le (fun l => mul_nonneg (pow_nonneg (hr l) τ) (ham F N p 0 l))
        (fun l => by nlinarith [pow_le_one₀ (hr l) (hr1 l) (n := τ), ham F N p 0 l])
        (hams F N p 0)
    have hvac : (∑' l, r l ^ τ * am F N p 0 l) - dg F N p 0 ^ 2 =
        ∑' l, am F N p 0 (l + 1) * r (l + 1) ^ τ := by
      rw [hgs.tsum_eq_zero_add, hr0, one_pow, one_mul, hdiag]
      simp only [mul_comm]; ring
    rw [hvac] at hb
    rw [hT F t N p]
    have hM : 0 ≤ Mo F := le_trans (abs_nonneg _) (hdg F N p 0)
    have hsq := Real.sqrt_nonneg ((∑' k, r (k + 1) ^ h) * (6 * Mo F ^ 2))
    calc _ ≤ 6 * Mo F ^ 2 * ∑' k, r (k + 1) ^ h := hb
      _ ≤ (∑' k, r (k + 1) ^ h) * (6 * Mo F ^ 2) +
            √((∑' k, r (k + 1) ^ h) * (6 * Mo F ^ 2)) := by linarith
  exact YM_TONN_Continuum.YM_TONN_continuum_core a ha ha0 _ hm μ (fun N p => 2 ^ j N p * L0 N p)
    (fun N p => (hfam N p).1) (fun N p => (hfam N p).2.2.1) hgap _ hζ0 hzζ hζ
    (fun F N p l => am F N p 0 l) (fun F N p l => ham F N p 0 l)
    (fun F N p => (summable_nat_add_iff 1).mpr (hams F N p 0))
    (fun F N p τ => ∑' l, am F N p 0 (l + 1) * (μ N p (l + 1) / μ N p 0) ^ τ)
    (fun _ _ _ _ => rfl) T (fun F _ => 6 * Mo F ^ 2)
    (fun F _ => by have := le_trans (abs_nonneg _) (hdg F 0 0 0); positivity) hL53 row S
    hconvN hconvp ν hint hOS ψ hD P hP


end YM001.YM_TONN_TheoremAChain

#print axioms YM001.YM_TONN_TheoremAChain.YM_TONN_theoremC_gap
#print axioms YM001.YM_TONN_TheoremAChain.YM_TONN_entry_M1
#print axioms YM001.YM_TONN_TheoremAChain.YM_TONN_entry_D271
#print axioms YM001.YM_TONN_TheoremAChain.YM_TONN_below_threshold
#print axioms YM001.YM_TONN_TheoremAChain.YM_TONN_entry_is_needed
#print axioms YM001.YM_TONN_TheoremAChain.YM_TONN_uniform_physical_gap
#print axioms YM001.YM_TONN_TheoremAChain.YM_TONN_theoremA_concrete
#print axioms YM001.YM_TONN_TheoremAChain.YM_TONN_theoremA_allperiods
#print axioms YM001.YM_TONN_TheoremAChain.YM_TONN_theoremA_bounded
