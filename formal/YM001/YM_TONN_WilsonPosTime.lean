/-
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Positivzeit-Spektrallücke für den echten Wilson-Korrelator `Wcorr` (WilsonHT), ohne Konvergenz- und OS-Prämissen.

`YM_TONN_wilson_posTime_gap`: Aus R3entry allein (dazu die Gitterdaten von `YM_TONN_TheoremA_WilsonHT`:
Haar-Maß, Darstellung, β ≥ 0, a → 0, L0, a·L0 ≤ ℓ0, beschränkte messbare Observablen) folgt für jede
Observable F: es gibt eine Volumen-Teilfolge, Gitter-Teilfolgen je Volumen, ein Grenzmaß P̄ auf der
kompaktifizierten Achse u = e^{−E} ∈ [0,1] und w̄ ≤ Mo² mit
  Wcorr(t) → w̄ ∫ u^t dP̄ (iteriert, jedes t > 0) und ∫ u^t dP̄ ≤ e^{−m t}, m = log(32/15)/ℓ0.
Keine Annahme hconvN, hconvp, ν, hint, hOS, hD, hP. No `sorry`.
-/
import Mathlib
import YM001.YM_TONN_WilsonHT
import YM001.YM_TONN_PosTimeGap

open MeasureTheory Real Filter Topology Set unitInterval

namespace YM001.YM_TONN_WilsonPosTime

open YM001.YM_TONN_WilsonHT YM001.YM_TONN_WilsonBounded YM001.YM_TONN_WilsonZ
  YM001.YM_TONN_WeightedGrover YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice
  YM001.YM_TONN_WilsonGauge YM001.YM_TONN_Continuum YM001.YM_TONN_PosTimeGap

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

theorem YM_TONN_wilson_posTime_gap {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (H : IsRep rt ιr)
    (β : ℕ → ℕ → ℝ) (hβ : ∀ N p, 0 ≤ β N p)
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) [hL0 : ∀ N p, NeZero (L0 N p)] (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      rectDefect (WilsonZ η rt (β N p)) (A1 (L0 N p : ℝ)) < 1 / 160)
    {Ob : Type*}
    (O : (F : Ob) → (N p : ℕ) → (Spa (n := nS (2 ^ (jSc a L0 N p + 1) * L0 N p)) 0 → G) → ℝ)
    (hOm : ∀ F N p, Measurable (O F N p)) (Mo : Ob → ℝ) (hOb : ∀ F N p x, |O F N p x| ≤ Mo F)
    (F : Ob) :
    ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ ∃ φ : ℕ → ℕ → ℕ, (∀ k, StrictMono (φ k)) ∧
      ∃ (Pb : ProbabilityMeasure I) (wb : ℝ), 0 ≤ wb ∧ wb ≤ Mo F ^ 2 ∧
        (∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop,
          |Wcorr η rt (β (φ k n) (ψ k)) (2 ^ (jSc a L0 (φ k n) (ψ k) + 1) * L0 (φ k n) (ψ k))
              (O F (φ k n) (ψ k)) ⌊(0 : ℝ) / a (φ k n)⌋₊ - wb| < ε) ∧
        ∀ t, 0 < t → (∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)) ≤ exp (-(log (32 / 15) / ℓ0 * t)) ∧
          ∀ ε > 0, ∀ᶠ k in atTop, ∀ᶠ n in atTop,
            |Wcorr η rt (β (φ k n) (ψ k)) (2 ^ (jSc a L0 (φ k n) (ψ k) + 1) * L0 (φ k n) (ψ k))
                (O F (φ k n) (ψ k)) ⌊t / a (φ k n)⌋₊ -
              wb * ∫ u, (u : ℝ) ^ t ∂(Pb : Measure I)| < ε := by
  have hL0p : ∀ N p, 0 < L0 N p := fun N p => Nat.pos_of_ne_zero (NeZero.ne _)
  have hℓ0 : 0 < ℓ0 := lt_of_lt_of_le (mul_pos (ha 0) (by exact_mod_cast hL0p 0 0)) (hphys 0 0)
  have hspec := fun N p => wilson_spec η (hβ N p) H (2 ^ (jSc a L0 N p + 1) * L0 N p)
  choose MUf hTF hrest using hspec
  have h2 := fun N p => hrest N p (O F N p) (hOm F N p) (Mo F) (hOb F N p)
  choose AMf DGf hAMf using h2
  refine YM_TONN_posTime_gap a ha ha0 L0 hL0p ℓ0 hphys
    (fun N p => WilsonZ η rt (β N p)) (fun N p => YM_TONN_transferFamily_wilson η (hβ N p) H)
    R3entry (jSc a L0) MUf (fun _ _ => 0) hTF
    (fun p => (p : ℝ) / ℓ0) (hΛ_jSc a ha L0 hL0p ℓ0 hphys)
    (tendsto_natCast_atTop_atTop.atTop_div_const hℓ0)
    AMf DGf (Mo F) (fun N p => (hAMf N p).1) (fun N p => (hAMf N p).2.1)
    (fun N p => (hAMf N p).2.2.1) (fun N p => (hAMf N p).2.2.2.1)
    (fun N p => (hAMf N p).2.2.2.2.1)
    (fun t N p => Wcorr η rt (β N p) (2 ^ (jSc a L0 N p + 1) * L0 N p) (O F N p) ⌊t / a N⌋₊)
    (fun t N p hτ => ?_) (fun t ht => hhalf_jSc a ha L0 hL0p t ht)
  have e : 2 * (2 ^ jSc a L0 N p * L0 N p) = 2 ^ (jSc a L0 N p + 1) * L0 N p := by ring
  have hh : 0 < 2 ^ jSc a L0 N p * L0 N p := by have := hL0p N p; positivity
  rw [e]
  refine (hAMf N p).2.2.2.2.2 _ ?_
  rw [← e]
  generalize 2 ^ jSc a L0 N p * L0 N p = h at hτ hh ⊢
  omega

end YM001.YM_TONN_WilsonPosTime
