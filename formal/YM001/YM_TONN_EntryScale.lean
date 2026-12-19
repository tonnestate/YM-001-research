/-
YM_TONN_ formalization, YM-001 — Entry scale: two-sided entry condition (2026-12-19).
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Reuse: `YM_TONN_T1ST_dirDefect_le_trace` (T1SpectralTrace), `YM_TONN_rectDefect_path1234` (WeightedGrover),
`YM_TONN_transferFamily_wilson` (WilsonZ), `YM_TONN_TheoremA_WilsonHT` (WilsonHT). New: only the converse
direction of `YM_TONN_T1ST_entry_of_traces` and the adapter `IsTransferFamily ⇒ IsTransferSpectrum`.

Content (namespace `YM001.YM_TONN_EntryScale`):
* `YM_TONN_spec_of_family` : `IsTransferFamily Z i R μ c` and `side i R = ℓ` ⇒ `IsTransferSpectrum Z i R μ ℓ c`.
* `YM_TONN_excited_of_lower` : δ ≤ rectDefect Z (A1 n) ⇒ in one of the four boxes A1..A4 the excited weight
  Σ_{j≥1}(μ_j/μ_0)^ℓ is ≥ exp(δ/30) − 1  (converse of the entry-of-traces bound).
* `YM_TONN_wilson_excited_of_lower` : the same for the Wilson free energy, all four lengths equal to L0.
* `YM_TONN_TheoremA_WilsonHT_entryScale` : on ONE trajectory β(N,p), the two-sided entry condition
  δ ≤ rectDefect < 1/160 gives the Theorem-A gap conclusion AND the uniform excited spectral weight
  ≥ exp(δ/30) − 1 at the entry scale L0. Excludes the vacuous trajectory β ≡ 0 (rectDefect = 0 there).
Open (not proved here): existence of β(N,p) with δ ≤ rectDefect < 1/160 (E1: sup_β rectDefect > δ; E2).
-/
import Mathlib
import YM001.YM_TONN_T1SpectralTrace
import YM001.YM_TONN_JointLimit

open Real Filter Topology MeasureTheory Set

namespace YM001.YM_TONN_EntryScale

open YM001.YM_TONN_WeightedGrover YM001.YM_TONN_TransferGap YM001.YM_TONN_Continuum
open YM001.T1.SpectralTrace

/-- Excited spectral weight `Σ_{j≥1} (μ_j/μ_0)^ℓ = Tr_{Ω⊥}((T/λ₀)^ℓ)`. -/
noncomputable def YM_TONN_excited (μ : ℕ → ℝ) (ℓ : ℕ) : ℝ := ∑' j, (μ (j + 1) / μ 0) ^ ℓ

lemma setSide_self (i : Fin 4) (R : Rect) : setSide i R (side i R) = R := by
  obtain ⟨a, b, c, d⟩ := R; fin_cases i <;> rfl

lemma dbl_eq (i : Fin 4) (R : Rect) : dbl i R = setSide i R (2 * side i R) := by
  obtain ⟨a, b, c, d⟩ := R; fin_cases i <;> rfl

lemma dbl_dbl_eq (i : Fin 4) (R : Rect) : dbl i (dbl i R) = setSide i R (4 * side i R) := by
  obtain ⟨a, b, c, d⟩ := R
  fin_cases i <;> simp [dbl, setSide, side, doubleA, doubleB, doubleC, doubleD] <;> ring

theorem YM_TONN_spec_of_family (Z : Rect → ℝ) (i : Fin 4) (R : Rect) (μ : ℕ → ℝ) (c : ℝ) (ℓ : ℕ)
    (h : IsTransferFamily Z i R μ c) (hside : side i R = ℓ) (hℓ : 0 < ℓ) :
    IsTransferSpectrum Z i R μ ℓ c := by
  obtain ⟨hnn, hle, h0, hf⟩ := h
  obtain ⟨s1, z1⟩ := hf ℓ hℓ
  obtain ⟨s2, z2⟩ := hf (2 * ℓ) (by omega)
  obtain ⟨s4, z4⟩ := hf (4 * ℓ) (by omega)
  refine ⟨hside.symm, hnn, hle, h0, s1, s2, s4, ?_, ?_, ?_⟩
  · have e : setSide i R (ℓ : ℝ) = R := by rw [← hside, setSide_self]
    rw [e] at z1; exact z1
  · rw [dbl_eq, hside]; push_cast at z2; exact z2
  · rw [dbl_dbl_eq, hside]; push_cast at z4; rw [z4]

lemma excited_nonneg (μ : ℕ → ℝ) (ℓ : ℕ) (hnn : ∀ n, 0 ≤ μ n) (h0 : 0 < μ 0) :
    0 ≤ YM_TONN_excited μ ℓ :=
  tsum_nonneg fun n => pow_nonneg (div_nonneg (hnn _) h0.le) ℓ

/-- **Converse entry bound.** A strictly positive lower bound on the rectangular defect forces a uniform
excited spectral weight in one of the four transfer directions. -/
theorem YM_TONN_excited_of_lower (Z : Rect → ℝ) (n δ : ℝ)
    (μ1 μ2 μ3 μ4 : ℕ → ℝ) (ℓ1 ℓ2 ℓ3 ℓ4 : ℕ) (c1 c2 c3 c4 : ℝ)
    (s1 : IsTransferSpectrum Z 0 (A1 n) μ1 ℓ1 c1) (s2 : IsTransferSpectrum Z 1 (A2 n) μ2 ℓ2 c2)
    (s3 : IsTransferSpectrum Z 2 (A3 n) μ3 ℓ3 c3) (s4 : IsTransferSpectrum Z 3 (A4 n) μ4 ℓ4 c4)
    (hδ : δ ≤ rectDefect Z (A1 n)) :
    exp (δ / 30) - 1 ≤ YM_TONN_excited μ1 ℓ1 ∨ exp (δ / 30) - 1 ≤ YM_TONN_excited μ2 ℓ2 ∨
      exp (δ / 30) - 1 ≤ YM_TONN_excited μ3 ℓ3 ∨ exp (δ / 30) - 1 ≤ YM_TONN_excited μ4 ℓ4 := by
  by_contra hc
  push Not at hc
  obtain ⟨a1, a2, a3, a4⟩ := hc
  have tr : ∀ (μ : ℕ → ℝ) ℓ (i : Fin 4) R c, IsTransferSpectrum Z i R μ ℓ c →
      YM_TONN_excited μ ℓ < exp (δ / 30) - 1 → 2 * log (YM_TONN_normTrace μ ℓ) < δ / 15 := by
    intro μ ℓ i R c h ha
    obtain ⟨-, hnn, -, h0, hs1, -⟩ := h
    have hA := excited_nonneg μ ℓ hnn h0
    rw [YM_TONN_T1ST_trace_eq_one_add μ ℓ h0 hs1]
    have : log (1 + YM_TONN_excited μ ℓ) < δ / 30 := by
      rw [log_lt_iff_lt_exp (by linarith)]; linarith
    unfold YM_TONN_excited at this; linarith
  have t1 := tr _ _ _ _ _ s1 a1; have t2 := tr _ _ _ _ _ s2 a2
  have t3 := tr _ _ _ _ _ s3 a3; have t4 := tr _ _ _ _ _ s4 a4
  have d1 := YM_TONN_T1ST_dirDefect_le_trace Z 0 _ μ1 ℓ1 c1 s1
  have d2 := YM_TONN_T1ST_dirDefect_le_trace Z 1 _ μ2 ℓ2 c2 s2
  have d3 := YM_TONN_T1ST_dirDefect_le_trace Z 2 _ μ3 ℓ3 c3 s3
  have d4 := YM_TONN_T1ST_dirDefect_le_trace Z 3 _ μ4 ℓ4 c4 s4
  have hpath := YM_TONN_rectDefect_path1234 Z (A1 n)
  have e2 : doubleA (A1 n) = A2 n := by simp [doubleA, A1, A2]
  have e3 : doubleB (A2 n) = A3 n := by simp [doubleB, A2, A3]
  have e4 : doubleC (A3 n) = A4 n := by simp [doubleC, A3, A4]
  rw [e2, e3, e4] at hpath
  rw [hpath] at hδ
  linarith

/-- Any `Z` with a transfer family: the converse entry bound with all four lengths equal to `L0`. -/
theorem YM_TONN_excited_of_lower_family (Z : Rect → ℝ) (hT : TransferFamily Z) (L0 : ℕ) (hL : 0 < L0)
    (δ : ℝ) (hδ : δ ≤ rectDefect Z (A1 (L0 : ℝ))) :
    ∃ (i : Fin 4) (R : Rect) (μ : ℕ → ℝ) (c : ℝ), PosNatRect R ∧ side i R = L0 ∧
      IsTransferFamily Z i R μ c ∧ exp (δ / 30) - 1 ≤ YM_TONN_excited μ L0 := by
  obtain ⟨μ1, c1, f1⟩ := hT 0 _ (YM_TONN_pnr_A1 L0 hL)
  obtain ⟨μ2, c2, f2⟩ := hT 1 _ (YM_TONN_pnr_A2 L0 hL)
  obtain ⟨μ3, c3, f3⟩ := hT 2 _ (YM_TONN_pnr_A3 L0 hL)
  obtain ⟨μ4, c4, f4⟩ := hT 3 _ (YM_TONN_pnr_A4 L0 hL)
  have q1 : side 0 (A1 (L0 : ℝ)) = L0 := rfl
  have q2 : side 1 (A2 (L0 : ℝ)) = L0 := rfl
  have q3 : side 2 (A3 (L0 : ℝ)) = L0 := rfl
  have q4 : side 3 (A4 (L0 : ℝ)) = L0 := rfl
  rcases YM_TONN_excited_of_lower Z L0 δ μ1 μ2 μ3 μ4 L0 L0 L0 L0 c1 c2 c3 c4
      (YM_TONN_spec_of_family Z 0 _ μ1 c1 L0 f1 q1 hL) (YM_TONN_spec_of_family Z 1 _ μ2 c2 L0 f2 q2 hL)
      (YM_TONN_spec_of_family Z 2 _ μ3 c3 L0 f3 q3 hL) (YM_TONN_spec_of_family Z 3 _ μ4 c4 L0 f4 q4 hL)
      hδ with h | h | h | h
  · exact ⟨0, _, μ1, c1, YM_TONN_pnr_A1 L0 hL, q1, f1, h⟩
  · exact ⟨1, _, μ2, c2, YM_TONN_pnr_A2 L0 hL, q2, f2, h⟩
  · exact ⟨2, _, μ3, c3, YM_TONN_pnr_A3 L0 hL, q3, f3, h⟩
  · exact ⟨3, _, μ4, c4, YM_TONN_pnr_A4 L0 hL, q4, f4, h⟩

section Wilson
open YM001.YM_TONN_WilsonHT YM001.YM_TONN_WilsonBounded YM001.YM_TONN_WilsonZ
  YM001.YM_TONN_WilsonLattice YM001.YM_TONN_WilsonSlice YM001.YM_TONN_WilsonGauge

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul₂ G] [MeasurableInv G]

/-- **Joint trajectory (entry scale).** On one trajectory `β(N,p)`, the two-sided entry condition
`δ ≤ rectDefect < 1/160` yields the Theorem-A gap conclusion together with a uniform excited spectral
weight `≥ exp(δ/30) − 1` at the entry scale `L0 N p` (nontrivial spectrum, excluding `β ≡ 0`). -/
theorem YM_TONN_TheoremA_WilsonHT_entryScale {m : ℕ} {rt : G → ℝ} {ιr : G → Fin m → ℝ}
    (η : Measure G) [IsProbabilityMeasure η] [η.IsMulLeftInvariant] (H : IsRep rt ιr)
    (β : ℕ → ℕ → ℝ) (hβ : ∀ N p, 0 ≤ β N p)
    (a : ℕ → ℝ) (ha : ∀ N, 0 < a N) (ha0 : Tendsto a atTop (𝓝 0))
    (L0 : ℕ → ℕ → ℕ) [hL0 : ∀ N p, NeZero (L0 N p)] (ℓ0 : ℝ)
    (hphys : ∀ N p, a N * L0 N p ≤ ℓ0)
    (R3entry : ∀ p, ∀ᶠ N in atTop,
      rectDefect (WilsonZ η rt (β N p)) (A1 (L0 N p : ℝ)) < 1 / 160)
    (δ : ℝ) (hlow : ∀ p, ∀ᶠ N in atTop, δ ≤ rectDefect (WilsonZ η rt (β N p)) (A1 (L0 N p : ℝ)))
    {Ob : Type*}
    (O : (F : Ob) → (N p : ℕ) → (Spa (n := nS (2 ^ (jSc a L0 N p + 1) * L0 N p)) 0 → G) → ℝ)
    (hOm : ∀ F N p, Measurable (O F N p)) (Mo : Ob → ℝ) (hOb : ∀ F N p x, |O F N p x| ≤ Mo F)
    (row : Ob → ℝ → ℕ → ℝ) (S : Ob → ℝ → ℝ)
    (hconvN : ∀ F t p, Tendsto (fun N => Wcorr η rt (β N p) (2 ^ (jSc a L0 N p + 1) * L0 N p)
      (O F N p) ⌊t / a N⌋₊) atTop (𝓝 (row F t p)))
    (hconvp : ∀ F t, Tendsto (row F t) atTop (𝓝 (S F t)))
    (ν : Ob → Measure ℝ) [∀ F, IsFiniteMeasure (ν F)]
    (hint : ∀ F t, 0 ≤ t → Integrable (fun x => exp (-(t * x))) (ν F))
    (hOS : ∀ F t, 0 ≤ t → S F t = ∫ x, exp (-(t * x)) ∂(ν F))
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (ψ : Ob → E)
    (hD : Dense (Submodule.span ℂ (range ψ) : Set E)) (P : E →L[ℂ] E)
    (hP : ∀ F, ‖P (ψ F)‖ ^ 2 = (ν F (Iio (log (32 / 15) / ℓ0))).toReal) :
    (P = 0 ∧ ∀ F, ν F (Iio (log (32 / 15) / ℓ0)) = 0 ∧
      ∀ t, 0 ≤ t → 0 ≤ S F t ∧ S F t ≤ exp (-(log (32 / 15) / ℓ0 * t)) * S F 0) ∧
    (∀ p, ∀ᶠ N in atTop, ∃ (i : Fin 4) (R : Rect) (μ : ℕ → ℝ) (c : ℝ), PosNatRect R ∧
      side i R = L0 N p ∧ IsTransferFamily (WilsonZ η rt (β N p)) i R μ c ∧
      exp (δ / 30) - 1 ≤ YM_TONN_excited μ (L0 N p)) := by
  refine ⟨YM_TONN_TheoremA_WilsonHT η H β hβ a ha ha0 L0 ℓ0 hphys R3entry O hOm Mo hOb row S hconvN hconvp
    ν hint hOS ψ hD P hP, fun p => (hlow p).mono fun N hN => ?_⟩
  exact YM_TONN_excited_of_lower_family _ (YM_TONN_transferFamily_wilson η (hβ N p) H) (L0 N p)
    (Nat.pos_of_ne_zero (NeZero.ne _)) δ hN

end Wilson

end YM001.YM_TONN_EntryScale
