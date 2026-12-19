/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Bounded-observable Theorem A for the concrete Wilson partition function (composition)

Reuse-first composition (2026-12-19), no new mathematics:
* `YM_TONN_TheoremAChain.YM_TONN_theoremA_bounded` (existing): for bounded observables the
  torus-vs-vacuum estimate `hL53` (manuscript Lemma 5.3 / RECON D17, by hand) is a Lean theorem
  (via `YM_TONN_half_period_thermal` and `YM_TONN_bounded_connected_close`).
* `YM_TONN_WilsonZ` (existing): `TransferFamily (WilsonZ η rt β)` and the transfer data
  `specMu`, `specC` for the concrete Wilson SU(N) box (RECON D20, formal).

Result: at `Z := WilsonZ` the premises `TransferFamily`, `hfam` AND `hL53` are discharged.
`BUV := 0`. Still premises (stated honestly, not proved here):
* `R3entry` (finite-scale gap; open),
* `hT` (transfer-matrix spectral form of the periodic Wilson correlator with matrix elements
  `am`, `dg` of the bounded observable — RECON D20 for correlators, by hand). Caveat: in Lean
  `T`, `am`, `dg` are free; that `T` IS the concrete Wilson torus correlator
  `⟨O(U_0) O(U_τ)⟩` with `am`, `dg` its transfer matrix elements is not formalised here,
Bookkeeping discharged (2026-12-19): the dyadic depth is the concrete choice
`j = jSc a L0 = clog₂ ⌈p/(a·L0)⌉`, `Λ p = p/ℓ0`; hence `j`, `Λ`, `hΛ`, `hΛinf` and `hhalf` are no
longer premises (lemmas `two_pow_jSc_ge`, `hhalf_jSc`, `hΛ_jSc`). `BUV = 0` is not a
specialisation: `BUV` is the UV budget for replacing `Z` by an approximation; here `Z` is the
concrete Wilson `log Z` itself, so `R3entry` is exactly `rectDefect(WilsonZ) < 1/160`.
* `hconvN`/`hconvp` (convergence), `hint`/`hOS`/`hD`/`hP` (OS reconstruction).
No `sorry`, no axioms.
-/
import YM001.YM_TONN_WilsonZ
import YM001.YM_TONN_TheoremAChain

open MeasureTheory Real Filter Topology Set

namespace YM001.YM_TONN_WilsonBounded

open YM001.YM_TONN_WilsonZ YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonGauge
  YM001.YM_TONN_WeightedGrover

/-- Dyadic depth: smallest `j` with `2^j ≥ p/(a·L0)`. -/
noncomputable def jSc (a : ℕ → ℝ) (L0 : ℕ → ℕ → ℕ) (N p : ℕ) : ℕ :=
  Nat.clog 2 ⌈(p : ℝ) / (a N * L0 N p)⌉₊

lemma two_pow_jSc_ge (a : ℕ → ℝ) (L0 : ℕ → ℕ → ℕ) (N p : ℕ) :
    (p : ℝ) / (a N * L0 N p) ≤ (2 : ℝ) ^ jSc a L0 N p := by
  have h1 := Nat.le_ceil ((p : ℝ) / (a N * L0 N p))
  have h2 : ⌈(p : ℝ) / (a N * L0 N p)⌉₊ ≤ 2 ^ jSc a L0 N p := Nat.le_pow_clog (by norm_num) _
  have h3 : ((⌈(p : ℝ) / (a N * L0 N p)⌉₊ : ℕ) : ℝ) ≤ ((2 ^ jSc a L0 N p : ℕ) : ℝ) := by exact_mod_cast h2
  push_cast at h3; linarith

lemma hhalf_jSc (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N p, 0 < L0 N p)
    (t : ℝ) (ht : 0 ≤ t) :
    ∀ᶠ p in atTop, ∀ᶠ N in atTop, ⌊t / a N⌋₊ ≤ 2 ^ jSc a L0 N p * L0 N p := by
  filter_upwards [eventually_ge_atTop ⌈t⌉₊] with p hp
  refine Eventually.of_forall fun N => ?_
  have haN := ha N
  have hL : (0 : ℝ) < L0 N p := by exact_mod_cast hL0 N p
  have htp : t ≤ p := (Nat.le_ceil t).trans (by exact_mod_cast hp)
  have hj := two_pow_jSc_ge a L0 N p
  have hfl : (⌊t / a N⌋₊ : ℝ) ≤ t / a N := Nat.floor_le (div_nonneg ht haN.le)
  have key : t / a N ≤ (2 : ℝ) ^ jSc a L0 N p * L0 N p := by
    have e : (p : ℝ) / (a N * L0 N p) * L0 N p = p / a N := by field_simp
    calc t / a N ≤ p / a N := div_le_div_of_nonneg_right htp haN.le
      _ = (p : ℝ) / (a N * L0 N p) * L0 N p := e.symm
      _ ≤ _ := mul_le_mul_of_nonneg_right hj hL.le
  have : (⌊t / a N⌋₊ : ℝ) ≤ ((2 ^ jSc a L0 N p * L0 N p : ℕ) : ℝ) := by push_cast; linarith
  exact_mod_cast this

lemma hΛ_jSc (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N p, 0 < L0 N p)
    (ℓ0 : ℝ) (hphys : ∀ N p, a N * L0 N p ≤ ℓ0) (p : ℕ) :
    ∀ᶠ N in atTop, (p : ℝ) / ℓ0 ≤ (2 : ℝ) ^ jSc a L0 N p :=
  Eventually.of_forall fun N => by
    have hpos : 0 < a N * L0 N p := mul_pos (ha N) (by exact_mod_cast hL0 N p)
    exact (div_le_div_of_nonneg_left (Nat.cast_nonneg _) hpos (hphys N p)).trans
      (two_pow_jSc_ge a L0 N p)

theorem YM_TONN_TheoremA_WilsonBounded {G : Type*} [Group G] [MeasurableSpace G]
    [MeasurableMul₂ G] [MeasurableInv G] {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (H : IsRep rt ιr)
    (β : ℕ → ℕ → ℝ) (hβ : ∀ N p, 0 ≤ β N p)
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) (hL0 : ∀ N p, 0 < L0 N p) (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      rectDefect (WilsonZ η rt (β N p)) (A1 (L0 N p : ℝ)) < 1 / 160)
    {ι : Type*} (am : ι → ℕ → ℕ → ℕ → ℕ → ℝ) (dg : ι → ℕ → ℕ → ℕ → ℝ) (Mo : ι → ℝ)
    (ham : ∀ F N p k l, 0 ≤ am F N p k l) (hams : ∀ F N p k, Summable (am F N p k))
    (hamM : ∀ F N p k, ∑' l, am F N p k l ≤ Mo F ^ 2) (hdg : ∀ F N p k, |dg F N p k| ≤ Mo F)
    (hdiag : ∀ F N p, am F N p 0 0 = dg F N p 0 ^ 2)
    (T : ι → ℝ → ℕ → ℕ → ℝ)
    (hT : ∀ F t N p, let j := jSc a L0
      let μ := specMu η rt (β N p) (2 ^ (j N p + 1) * L0 N p)
      T F t N p =
      (∑' k, (μ k / μ 0) ^ (2 * (2 ^ j N p * L0 N p) - ⌊t / a N⌋₊) *
          ∑' l, (μ l / μ 0) ^ ⌊t / a N⌋₊ * am F N p k l) /
        (∑' k, (μ k / μ 0) ^ (2 * (2 ^ j N p * L0 N p))) -
      ((∑' k, (μ k / μ 0) ^ (2 * (2 ^ j N p * L0 N p)) * dg F N p k) /
        (∑' k, (μ k / μ 0) ^ (2 * (2 ^ j N p * L0 N p)))) ^ 2)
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
  exact YM001.YM_TONN_TheoremAChain.YM_TONN_theoremA_bounded a ha ha0 L0 hL0 ℓ0 hphys
    (fun N p => WilsonZ η rt (β N p))
    (fun N p => YM_TONN_transferFamily_wilson η (hβ N p) H)
    (fun _ _ => 0) (fun _ _ => le_refl 0)
    (fun p => (R3entry p).mono fun N h => by simpa using h)
    (jSc a L0) (fun N p => specMu η rt (β N p) (2 ^ (jSc a L0 N p + 1) * L0 N p))
    (fun N p => specC η rt (β N p) (2 ^ (jSc a L0 N p + 1) * L0 N p))
    (fun N p => spec_isTransferFamily η (hβ N p) H (by have := hL0 N p; positivity))
    (fun p => (p : ℝ) / ℓ0) (hΛ_jSc a ha L0 hL0 ℓ0 hphys)
    (tendsto_natCast_atTop_atTop.atTop_div_const hℓ0)
    am dg Mo ham hams hamM hdg hdiag T hT (fun t ht => hhalf_jSc a ha L0 hL0 t ht) row S hconvN hconvp ν hint hOS ψ hD P hP

end YM001.YM_TONN_WilsonBounded
