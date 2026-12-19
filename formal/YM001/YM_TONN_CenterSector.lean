/-
YM_TONN_ formalization, YM-001 — Centre-sector comparison for E1/E2 (2026-12-19).
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Sector data of the direction-0 transfer `T` (`T ≥ 0`: certified `μ ≥ 0` in `TransferFamily`): finite sector set `E`,
finite twist group `C` (`n = |C|`), characters `χ e c` with `|χ| ≤ 1`, sector traces `S e = Tr(P_e T^L) ≥ 0`,
`Z = Σ_e S e = Tr T^L`, twisted traces `Zc c = Tr(U_c T^L) = Σ_e χ e c · S e` and their inversion
`S e = n⁻¹ Σ_c χ e c · Zc c` (character orthogonality, taken as data). `lam` = `λ₀^L`, the top eigenvalue lies in sector `e*`.

* `YM_TONN_sector_lower` (E1, step 1): `Zc ≥ 0`, `Zc ≤ Z`, one `Zc c* ≤ Z/2` ⇒ `lam ≤ (1 − 1/(2n)) Z`.
* `YM_TONN_sector_converse` (E2 ⇒ twists): `|Zc c − χ e* c · Z| ≤ 2 (Z − lam)`; small excited weight forces every
  twisted ratio to `χ e* c` (hence to 1 once `Zc > 0`).
* `YM_TONN_largest_crossing` / `YM_TONN_largest_crossing_unbounded`: if the defect exceeds `δ` for all `β ≥ βL`, the
  largest crossing `β⁺(L)` exists, and pointwise fixed-β decay (no uniformity on compacts) gives `β⁺(L) → ∞`.
-/
import Mathlib
import YM001.YM_TONN_IVTTrajectory

open Real Filter Topology Set

namespace YM001.YM_TONN_CenterSector

theorem YM_TONN_sector_lower {E C : Type*} [Fintype E] [Fintype C] [DecidableEq C]
    (χ : E → C → ℝ) (hχ : ∀ e c, χ e c ≤ 1) (S : E → ℝ) (Zc : C → ℝ) (Z lam : ℝ)
    (hinv : ∀ e, S e = (Fintype.card C : ℝ)⁻¹ * ∑ c, χ e c * Zc c)
    (hZc0 : ∀ c, 0 ≤ Zc c) (hZcZ : ∀ c, Zc c ≤ Z) (cs : C) (hcs : Zc cs ≤ Z / 2)
    (es : E) (hlam : lam ≤ S es) :
    lam ≤ (1 - 1 / (2 * Fintype.card C)) * Z := by
  have hn : (0 : ℝ) < Fintype.card C := by exact_mod_cast Fintype.card_pos_iff.2 ⟨cs⟩
  have h1 : ∑ c, χ es c * Zc c ≤ ∑ c, Zc c :=
    Finset.sum_le_sum fun c _ => by nlinarith [hχ es c, hZc0 c]
  have h2 : ∑ c, Zc c ≤ Z / 2 + ((Fintype.card C : ℝ) - 1) * Z := by
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ cs)]
    have : ∑ c ∈ Finset.univ.erase cs, Zc c ≤ ∑ _c ∈ Finset.univ.erase cs, Z :=
      Finset.sum_le_sum fun c _ => hZcZ c
    rw [Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ _), nsmul_eq_mul,
      Finset.card_univ, Nat.cast_sub (Fintype.card_pos_iff.2 ⟨cs⟩), Nat.cast_one] at this
    linarith
  have h3 : S es ≤ (Fintype.card C : ℝ)⁻¹ * (Z / 2 + ((Fintype.card C : ℝ) - 1) * Z) := by
    rw [hinv]; exact mul_le_mul_of_nonneg_left (h1.trans h2) (inv_nonneg.2 hn.le)
  have e : (Fintype.card C : ℝ)⁻¹ * (Z / 2 + ((Fintype.card C : ℝ) - 1) * Z) =
      (1 - 1 / (2 * Fintype.card C)) * Z := by field_simp; ring
  linarith

theorem YM_TONN_sector_converse {E C : Type*} [Fintype E] [DecidableEq E]
    (χ : E → C → ℝ) (hχ : ∀ e c, |χ e c| ≤ 1) (S : E → ℝ) (hS : ∀ e, 0 ≤ S e) (Zc : C → ℝ) (Z lam : ℝ)
    (hZ : Z = ∑ e, S e) (hZc : ∀ c, Zc c = ∑ e, χ e c * S e) (es : E) (hlam : lam ≤ S es) (c : C) :
    |Zc c - χ es c * Z| ≤ 2 * (Z - lam) := by
  have hsplit : ∀ f : E → ℝ, ∑ e, f e = f es + ∑ e ∈ Finset.univ.erase es, f e := fun f =>
    (Finset.add_sum_erase _ _ (Finset.mem_univ es)).symm
  set R := ∑ e ∈ Finset.univ.erase es, S e
  have hR0 : 0 ≤ R := Finset.sum_nonneg fun e _ => hS e
  have hZR : Z = S es + R := by rw [hZ, hsplit]
  have hRb : |∑ e ∈ Finset.univ.erase es, χ e c * S e| ≤ R :=
    (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun e _ => by
      rw [abs_mul, abs_of_nonneg (hS e)]; exact mul_le_of_le_one_left (hS e) (hχ e c))
  have hRle : R ≤ Z - lam := by linarith
  rw [hZc, hsplit, hZR]
  have : χ es c * S es + ∑ e ∈ Finset.univ.erase es, χ e c * S e - χ es c * (S es + R) =
      ∑ e ∈ Finset.univ.erase es, χ e c * S e - χ es c * R := by ring
  rw [this]
  calc |∑ e ∈ Finset.univ.erase es, χ e c * S e - χ es c * R|
      ≤ |∑ e ∈ Finset.univ.erase es, χ e c * S e| + |χ es c * R| := abs_sub _ _
    _ ≤ R + R := by
        refine add_le_add hRb ?_
        rw [abs_mul, abs_of_nonneg hR0]; exact mul_le_of_le_one_left hR0 (hχ es c)
    _ ≤ 2 * (S es + R - lam) := by linarith

/-- **Largest crossing.** A continuous `f` with `f 0 ≤ δ` and `f β > δ` for all `β ≥ βL` has a largest point
`β⁺ ∈ [0, βL]` with `f β⁺ = δ` and `f > δ` beyond it. -/
theorem YM_TONN_largest_crossing (f : ℝ → ℝ) (hf : Continuous f) (δ βL : ℝ) (hβL : 0 ≤ βL)
    (h0 : f 0 ≤ δ) (htop : ∀ β, βL ≤ β → δ < f β) :
    ∃ βp ∈ Icc 0 βL, f βp = δ ∧ ∀ β, βp < β → δ < f β := by
  set K := {β ∈ Icc 0 βL | f β ≤ δ}
  have hK : IsCompact K := isCompact_Icc.inter_right (isClosed_le hf continuous_const)
  have hne : K.Nonempty := ⟨0, ⟨le_refl 0, hβL⟩, h0⟩
  obtain ⟨βp, hβp, hmax⟩ := hK.exists_isGreatest hne
  refine ⟨βp, hβp.1, ?_, fun β hβ => ?_⟩
  · by_contra hne'
    have hlt : f βp < δ := lt_of_le_of_ne hβp.2 hne'
    have hβpL : βp < βL := by
      rcases lt_or_eq_of_le hβp.1.2 with h | h
      · exact h
      · exact absurd (htop βp h.ge) (not_lt.2 hβp.2)
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (isOpen_lt hf continuous_const) βp hlt
    set β' := min (βp + ε / 2) βL
    have hβ' : βp < β' := lt_min (by linarith) hβpL
    have hmem : β' ∈ K := by
      refine ⟨⟨by linarith [hβp.1.1], min_le_right _ _⟩, (hball ?_).le⟩
      rw [Metric.mem_ball, Real.dist_eq, abs_of_pos (by linarith)]
      linarith [min_le_left (βp + ε / 2) βL]
    exact absurd (hmax hmem) (not_le.2 hβ')
  · by_contra hc; push Not at hc
    by_cases hb : β ≤ βL
    · exact absurd (hmax ⟨⟨by linarith [hβp.1.1], hb⟩, hc⟩) (not_le.2 hβ)
    · exact absurd (htop β (le_of_lt (not_le.1 hb))) (not_lt.2 hc)

/-- **β⁺(L) → ∞ from pointwise fixed-β decay.** -/
theorem YM_TONN_largest_crossing_unbounded (D : ℕ → ℝ → ℝ) (δ : ℝ) (βp : ℕ → ℝ)
    (habove : ∀ L β, βp L < β → δ < D L β)
    (hE2 : ∀ β, ∀ᶠ L in atTop, D L β < δ) : Tendsto βp atTop atTop := by
  rw [tendsto_atTop]; intro B
  filter_upwards [hE2 (B + 1)] with L hL
  by_contra hc; push Not at hc
  exact absurd (habove L (B + 1) (by linarith)) (not_lt.2 hL.le)

end YM001.YM_TONN_CenterSector
