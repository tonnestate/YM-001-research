import Mathlib
import YM001.WeightedGrover
import YM001.ResidualCert
import YM001.D271Budget
import YM001.TransferGap
import YM001.Continuum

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
  `≥ log(32/15)/ℓ₀` at every cutoff and every dyadic volume.
* Part V — `theoremA_concrete` (D286): the former opaque `Continuum` (O-4) is replaced by its
  concrete content. Lattice bound `0 ≤ C(t) ≤ e^{-m_* t}C(0)`, thermal suppression, the iterated
  continuum limit and the OS spectral conclusion `E_H([0,m_*))P_⊥ = 0` are proved
  (`YM001.Continuum`); OS reconstruction, the spectral theorem, `Converges`, Lemma 5.3 and the
  lattice spectral form enter as named hypotheses.

Nothing here is an `axiom` and nothing uses `sorry`. Every open obligation is a *hypothesis of a
theorem*; physical objects that Mathlib cannot express (Wilson measure, transfer operator,
OS reconstruction: OBLIGATIONS.md F1–F3) appear only through the real numbers and propositions
they produce. Since D286 there is no opaque proposition left: the uniform lattice gap is a bound on the
transfer spectrum and the conclusion is a statement about the OS spectral projection (see the read-back in manuscript/YM-PROOF-COMPLETE.md).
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
* O-4 is treated in Part V. -/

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
theorem theoremA_concrete
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N p, 0 < L0 N p) (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (Z : ℕ → ℕ → WeightedGrover.Rect → ℝ)
    (TransferRep : ∀ N p i R, TransferGap.PosNatRect R → TransferGap.TransferRep (Z N p) i R)
    (BUV : ℕ → ℕ → ℝ) (hBUV : ∀ N p, 0 ≤ BUV N p)
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      WeightedGrover.rectDefect (Z N p) (WeightedGrover.A1 (L0 N p : ℝ)) + BUV N p < 1 / 160)
    (j : ℕ → ℕ → ℕ) (μ : ℕ → ℕ → ℕ → ℝ) (ℓ : ℕ → ℕ → ℕ) (cc : ℕ → ℕ → ℝ)
    (hspec : ∀ N p, TransferGap.IsTransferSpectrum (Z N p) 0
      (WeightedGrover.A1 ((2 ^ j N p * L0 N p : ℕ) : ℝ)) (μ N p) (ℓ N p) (cc N p))
    (Λ : ℕ → ℝ) (hΛ : ∀ p, ∀ᶠ N in atTop, Λ p ≤ (2 : ℝ) ^ j N p) (hΛinf : Tendsto Λ atTop atTop)
    {ι : Type*} (c : ι → ℕ → ℕ → ℕ → ℝ) (hc : ∀ F N p n, 0 ≤ c F N p n)
    (hcs : ∀ F N p, Summable (fun n => c F N p (n + 1)))
    (V : ι → ℕ → ℕ → ℕ → ℝ)
    (hV : ∀ F N p τ, V F N p τ = ∑' n, c F N p (n + 1) * (μ N p (n + 1) / μ N p 0) ^ τ)
    (T : ι → ℝ → ℕ → ℕ → ℝ) (B : ι → ℝ → ℝ) (hB : ∀ F t, 0 ≤ B F t)
    (hL53 : ∀ F t p, 0 ≤ t → ∀ᶠ N in atTop,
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
  set m := log (32 / 15) / ℓ0 with hmdef
  -- ℓ₀ > 0 and m ≥ 0
  have hℓ0 : 0 < ℓ0 := lt_of_lt_of_le (mul_pos (ha 0) (by exact_mod_cast hL0 0 0)) (hphys 0 0)
  have hm : 0 ≤ m := div_nonneg (log_nonneg (by norm_num)) hℓ0.le
  -- per (N,p) with entry: gap and thermal suppression
  have hgapNp : ∀ N p, WeightedGrover.rectDefect (Z N p) (WeightedGrover.A1 (L0 N p : ℝ)) +
      BUV N p < 1 / 160 → ∀ k, k ≠ 0 → μ N p k ≤ μ N p 0 * exp (-(a N * m)) := by
    intro N p hE
    exact uniform_physical_gap (Θ := Unit) (fun _ => a N) (fun _ => L0 N p) ℓ0 (fun _ => ha N)
      (fun _ => hL0 N p) (fun _ => hphys N p) (fun _ => Z N p) (fun _ => TransferRep N p)
      (fun _ => BUV N p) (fun _ => hBUV N p) (fun _ => hE) () (j N p) (μ N p) (ℓ N p) (cc N p)
      (hspec N p)
  have hthermNp : ∀ N p, WeightedGrover.rectDefect (Z N p) (WeightedGrover.A1 (L0 N p : ℝ)) +
      BUV N p < 1 / 160 →
      ∑' n, (μ N p (n + 1) / μ N p 0) ^ ℓ N p ≤ (15 / 32 : ℝ) ^ (2 ^ j N p) := by
    intro N p hE
    exact Continuum.thermal_suppression (Z N p) (L0 N p) (hL0 N p) (TransferRep N p)
      (by linarith [hBUV N p]) (j N p) (μ N p) (ℓ N p) (cc N p) (hspec N p)
  set z : ℕ → ℕ → ℝ := fun N p => ∑' n, (μ N p (n + 1) / μ N p 0) ^ ℓ N p with hz
  obtain ⟨hzζ, hζ⟩ := Continuum.thermal_vanishes z j Λ
    (fun p => (R3entry p).mono fun N hE => hthermNp N p hE) hΛ hΛinf
  set ζ : ℕ → ℝ := fun p => (15 / 32 : ℝ) ^ Λ p
  -- error bound η(F,p) → 0 for every F
  have herr : ∀ F t, 0 ≤ t → (∀ p, ∀ᶠ N in atTop,
      |T F t N p - V F N p ⌊t / a N⌋₊| ≤ ζ p * B F t + √(ζ p * B F t)) ∧
      Tendsto (fun p => ζ p * B F t + √(ζ p * B F t)) atTop (𝓝 0) := fun F t ht =>
    Continuum.lemma53_error_vanishes (fun N p => |T F t N p - V F N p ⌊t / a N⌋₊|) z ζ (B F t)
      (hB F t) hzζ (fun p => hL53 F t p ht) hζ
  -- the continuum two-sided bound
  have hbound : ∀ F t, 0 ≤ t → 0 ≤ S F t ∧ S F t ≤ exp (-(m * t)) * S F 0 := by
    intro F t ht
    obtain ⟨het, hηt⟩ := herr F t ht
    obtain ⟨he0, hη0⟩ := herr F 0 le_rfl
    set η : ℕ → ℝ := fun p => ζ p * B F t + √(ζ p * B F t)
    set η0 : ℕ → ℝ := fun p => ζ p * B F 0 + √(ζ p * B F 0)
    have hvac : ∀ N p, WeightedGrover.rectDefect (Z N p) (WeightedGrover.A1 (L0 N p : ℝ)) +
        BUV N p < 1 / 160 → ∀ τ : ℕ,
        0 ≤ V F N p τ ∧ V F N p τ ≤ exp (-(m * (a N * τ))) * V F N p 0 := by
      intro N p hE τ
      obtain ⟨hnn, hmax, h0μ⟩ := (hspec N p).2.1, (hspec N p).2.2.1, (hspec N p).2.2.2.1
      have hb := Continuum.vacuum_correlation_bound (μ N p) (c F N p) (a N) m (ha N).le hm
        (hc F N p) hnn h0μ (hgapNp N p hE) (hcs F N p) τ
      rw [hV, hV]
      simpa using hb
    have hup : ∀ p, ∀ᶠ N in atTop,
        T F t N p ≤ exp (-(m * (a N * ⌊t / a N⌋₊))) * T F 0 N p + (η0 p + η p) := by
      intro p
      filter_upwards [R3entry p, het p, he0 p] with N hE h1 h2
      simp only [zero_div, Nat.floor_zero] at h2
      obtain ⟨-, hv⟩ := hvac N p hE ⌊t / a N⌋₊
      have hc1 : exp (-(m * (a N * ⌊t / a N⌋₊))) ≤ 1 :=
        exp_le_one_iff.mpr (by
          have := mul_nonneg (ha N).le (Nat.cast_nonneg (α := ℝ) ⌊t / a N⌋₊); nlinarith)
      have hc0 : 0 ≤ exp (-(m * (a N * ⌊t / a N⌋₊))) := (exp_pos _).le
      have hηp : 0 ≤ η0 p := add_nonneg (mul_nonneg (rpow_nonneg (by norm_num) _) (hB F 0))
        (Real.sqrt_nonneg _)
      have a1 := (abs_le.mp h1).2
      have a2 := (abs_le.mp h2).1
      nlinarith
    have hlo : ∀ p, ∀ᶠ N in atTop, -η p ≤ T F t N p := by
      intro p
      filter_upwards [R3entry p, het p] with N hE h1
      obtain ⟨hv, -⟩ := hvac N p hE ⌊t / a N⌋₊
      have a1 := (abs_le.mp h1).1
      linarith
    have hcl : ∀ p : ℕ, Tendsto (fun N : ℕ => exp (-(m * (a N * ⌊t / a N⌋₊)))) atTop
        (𝓝 (exp (-(m * t)))) := fun _ =>
      (Real.continuous_exp.tendsto _).comp
        ((Continuum.floor_mesh_tendsto a ha ha0 t ht).const_mul m).neg
    refine ⟨Continuum.iterated_limit_nonneg (T F t) (row F t) η (S F t) (hconvN F t)
      (hconvp F t) hlo hηt, ?_⟩
    have h2η : Tendsto (fun p => η0 p + η p) atTop (𝓝 0) := by simpa using hη0.add hηt
    exact Continuum.iterated_limit_le (T F 0) (T F t)
      (fun N _ => exp (-(m * (a N * ⌊t / a N⌋₊)))) (row F 0) (row F t) (fun p => η0 p + η p)
      (S F 0) (S F t) _ (hconvN F 0) (hconvN F t) (hconvp F 0) (hconvp F t) hcl hup h2η
  -- OS side: Laplace bound ⇒ no spectral mass below m ⇒ P = 0
  have hnull : ∀ F, ν F (Iio m) = 0 := by
    intro F
    refine Continuum.laplace_gap (ν F) m (hint F) (fun t ht => ?_)
    have h := (hbound F t ht).2
    rw [hOS F t ht, hOS F 0 le_rfl] at h
    simp only [zero_mul, neg_zero, exp_zero, integral_const, smul_eq_mul, mul_one,
      measureReal_def] at h
    exact h
  have hPz : P = 0 := Continuum.proj_zero_of_dense_span P (range ψ) hD (by
    rintro _ ⟨F, rfl⟩
    have := hP F
    rw [hnull F, ENNReal.toReal_zero] at this
    exact norm_eq_zero.mp (pow_eq_zero_iff (two_ne_zero) |>.mp this))
  exact ⟨hPz, fun F => ⟨hnull F, hbound F⟩⟩

end YM001.TheoremAChain

#print axioms YM001.TheoremAChain.theoremC_gap
#print axioms YM001.TheoremAChain.entry_M1
#print axioms YM001.TheoremAChain.entry_D271
#print axioms YM001.TheoremAChain.below_threshold
#print axioms YM001.TheoremAChain.entry_is_needed
#print axioms YM001.TheoremAChain.uniform_physical_gap
#print axioms YM001.TheoremAChain.theoremA_concrete
