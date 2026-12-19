/-
YM-001 — Exact crossing logic for E2 and the Laplace specialization required by E1.
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Part 1 (E2 logic): for the largest crossing β⁺(L), `β⁺ → ∞` holds **iff** for every `B`, eventually in `L`
some `β ≥ B` has `D L β ≤ δ` (`YM_TONN_crossing_iff`). Under monotonicity in β this is exactly pointwise
decay at fixed β (`YM_TONN_crossing_iff_monotone`).

Part 2 (E1 Laplace specialization): for `g ≤ 0`,
* shell upper bound `∫⁻ e^{βg} ≤ K β^{-p} Σ_j e^{-j}(j+1)^p` from a sublevel-volume bound `μ{g > -t} ≤ K t^p`;
* Markov lower bound `∫⁻ e^{βg} ≥ e^{-1} μ{g > -1/β}`;
* ratio: `Zc ≤ A β^{-p}`, `Z ≥ b β^{-q}`, `q < p` ⇒ eventually `Zc ≤ Z/2`.
Reuse: `YM_TONN_sector_lower` (CenterSector).
-/
import YM001.YM_TONN_CenterSector

open Real Filter Topology Set MeasureTheory
open scoped ENNReal

namespace YM001.YM_TONN_CrossingE2

/-! ### Part 1: exact crossing logic -/

/-- **Exact crossing criterion.** `β⁺ → ∞` iff for every `B`, eventually some `β ≥ B` lies at or below `δ`. -/
theorem YM_TONN_crossing_iff (D : ℕ → ℝ → ℝ) (δ : ℝ) (βp : ℕ → ℝ)
    (hle : ∀ L, D L (βp L) ≤ δ) (habove : ∀ L β, βp L < β → δ < D L β) :
    Tendsto βp atTop atTop ↔ ∀ B, ∀ᶠ L in atTop, ∃ β, B ≤ β ∧ D L β ≤ δ := by
  constructor
  · intro h B
    filter_upwards [tendsto_atTop.1 h B] with L hL using ⟨βp L, hL, hle L⟩
  · intro h
    rw [tendsto_atTop]; intro B
    filter_upwards [h B] with L ⟨β, hBβ, hβ⟩
    by_contra hc; push Not at hc
    exact absurd (habove L β (by linarith)) (not_lt.2 hβ)

/-- Under monotonicity in `β`, the crossing criterion is exactly pointwise decay at each fixed `β`. -/
theorem YM_TONN_crossing_iff_monotone (D : ℕ → ℝ → ℝ) (δ : ℝ) (hmono : ∀ L, Monotone (D L)) :
    (∀ B, ∀ᶠ L in atTop, ∃ β, B ≤ β ∧ D L β ≤ δ) ↔ ∀ B, ∀ᶠ L in atTop, D L B ≤ δ := by
  constructor
  · intro h B
    filter_upwards [h B] with L ⟨β, hBβ, hβ⟩ using (hmono L hBβ).trans hβ
  · intro h B
    filter_upwards [h B] with L hL using ⟨B, le_rfl, hL⟩

/-! ### Part 2: Laplace specialization -/

section Laplace
variable {X : Type*} [MeasurableSpace X]

/-- Pointwise shell domination: `e^{βg} ≤ Σ_j e^{-j} 1{g > -(j+1)/β}` for `g ≤ 0`. -/
lemma YM_TONN_shell_pointwise (g : X → ℝ) (hg0 : ∀ x, g x ≤ 0) (β : ℝ) (hβ : 0 < β) (x : X) :
    ENNReal.ofReal (exp (β * g x)) ≤
      ∑' j : ℕ, ENNReal.ofReal (exp (-(j : ℝ))) * {y | -((j : ℝ) + 1) / β < g y}.indicator 1 x := by
  set j0 := ⌊-(β * g x)⌋₊
  have hnn : 0 ≤ -(β * g x) := by nlinarith [hg0 x]
  have h1 : (j0 : ℝ) ≤ -(β * g x) := Nat.floor_le hnn
  have h2 : -(β * g x) < (j0 : ℝ) + 1 := Nat.lt_floor_add_one _
  have hmem : x ∈ {y | -((j0 : ℝ) + 1) / β < g y} := by
    show -((j0 : ℝ) + 1) / β < g x
    rw [div_lt_iff₀ hβ]; linarith
  refine le_trans ?_ (ENNReal.le_tsum j0)
  rw [Set.indicator_of_mem hmem, Pi.one_apply, mul_one]
  exact ENNReal.ofReal_le_ofReal (exp_le_exp.2 (by linarith))

/-- **Laplace upper bound (shell form).** -/
theorem YM_TONN_laplace_upper (μ : Measure X) (g : X → ℝ) (hg : Measurable g) (hg0 : ∀ x, g x ≤ 0)
    (K p β : ℝ) (hβ : 0 < β) (hK : 0 ≤ K) (hp : 0 ≤ p)
    (hvol : ∀ t, 0 < t → μ {x | -t < g x} ≤ ENNReal.ofReal (K * t ^ p)) :
    ∫⁻ x, ENNReal.ofReal (exp (β * g x)) ∂μ ≤
      ∑' j : ℕ, ENNReal.ofReal (exp (-(j : ℝ)) * ((j : ℝ) + 1) ^ p * (K * β ^ (-p))) := by
  have hmeas : ∀ j : ℕ, MeasurableSet {y | -((j : ℝ) + 1) / β < g y} := fun j =>
    measurableSet_lt measurable_const hg
  calc ∫⁻ x, ENNReal.ofReal (exp (β * g x)) ∂μ
      ≤ ∫⁻ x, ∑' j : ℕ, ENNReal.ofReal (exp (-(j : ℝ))) *
          {y | -((j : ℝ) + 1) / β < g y}.indicator 1 x ∂μ :=
        lintegral_mono fun x => YM_TONN_shell_pointwise g hg0 β hβ x
    _ = ∑' j : ℕ, ENNReal.ofReal (exp (-(j : ℝ))) * μ {y | -((j : ℝ) + 1) / β < g y} := by
        rw [lintegral_tsum fun j => ((measurable_one.indicator (hmeas j)).const_mul _).aemeasurable]
        congr 1; ext j
        rw [lintegral_const_mul _ (measurable_one.indicator (hmeas j)), lintegral_indicator_one (hmeas j)]
    _ ≤ ∑' j : ℕ, ENNReal.ofReal (exp (-(j : ℝ)) * ((j : ℝ) + 1) ^ p * (K * β ^ (-p))) := by
        refine ENNReal.tsum_le_tsum fun j => ?_
        have hj : (0 : ℝ) < ((j : ℝ) + 1) / β := div_pos (by positivity) hβ
        have hset : {y | -((j : ℝ) + 1) / β < g y} = {y | -(((j : ℝ) + 1) / β) < g y} := by
          ext y; simp only [Set.mem_setOf_eq]; rw [neg_div]
        rw [hset]
        calc ENNReal.ofReal (exp (-(j : ℝ))) * μ {y | -(((j : ℝ) + 1) / β) < g y}
            ≤ ENNReal.ofReal (exp (-(j : ℝ))) * ENNReal.ofReal (K * (((j : ℝ) + 1) / β) ^ p) :=
              by gcongr; exact hvol _ hj
          _ = ENNReal.ofReal (exp (-(j : ℝ)) * ((j : ℝ) + 1) ^ p * (K * β ^ (-p))) := by
              rw [← ENNReal.ofReal_mul (exp_pos _).le]
              congr 1
              rw [div_rpow (by positivity) hβ.le, rpow_neg hβ.le]
              ring

/-- The shell constant is finite: `Σ_j e^{-j} (j+1)^p < ∞` for `p ≥ 0`. -/
theorem YM_TONN_shell_summable (p : ℝ) (hp : 0 ≤ p) :
    Summable (fun j : ℕ => exp (-(j : ℝ)) * ((j : ℝ) + 1) ^ p) := by
  set k := ⌈p⌉₊
  have hs : Summable (fun j : ℕ => ((j + 1 : ℕ) : ℝ) ^ k * exp (-1 * ((j + 1 : ℕ) : ℝ))) :=
    (summable_nat_add_iff 1).2 (Real.summable_pow_mul_exp_neg_nat_mul k one_pos)
  refine Summable.of_nonneg_of_le (fun j => by positivity) (fun j => ?_) (hs.mul_left (exp 1))
  have h1 : (1 : ℝ) ≤ (j : ℝ) + 1 := by linarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
  have hpow : ((j : ℝ) + 1) ^ p ≤ ((j : ℝ) + 1) ^ (k : ℝ) := rpow_le_rpow_of_exponent_le h1 (Nat.le_ceil p)
  rw [rpow_natCast] at hpow
  have he : exp (-(j : ℝ)) = exp 1 * exp (-1 * ((j + 1 : ℕ) : ℝ)) := by
    rw [← exp_add]; push_cast; ring_nf
  rw [he]; push_cast
  calc exp 1 * exp (-1 * ((j : ℝ) + 1)) * ((j : ℝ) + 1) ^ p
      ≤ exp 1 * exp (-1 * ((j : ℝ) + 1)) * ((j : ℝ) + 1) ^ k := by gcongr
    _ = exp 1 * (((j : ℝ) + 1) ^ k * exp (-1 * ((j : ℝ) + 1))) := by ring

/-- **Laplace upper bound, real constant.** `∫⁻ e^{βg} ≤ C_p K β^{-p}` with `C_p = Σ_j e^{-j}(j+1)^p < ∞`. -/
theorem YM_TONN_laplace_upper_real (μ : Measure X) (g : X → ℝ) (hg : Measurable g) (hg0 : ∀ x, g x ≤ 0)
    (K p β : ℝ) (hβ : 0 < β) (hK : 0 ≤ K) (hp : 0 ≤ p)
    (hvol : ∀ t, 0 < t → μ {x | -t < g x} ≤ ENNReal.ofReal (K * t ^ p)) :
    ∫⁻ x, ENNReal.ofReal (exp (β * g x)) ∂μ ≤
      ENNReal.ofReal ((∑' j : ℕ, exp (-(j : ℝ)) * ((j : ℝ) + 1) ^ p) * (K * β ^ (-p))) := by
  refine (YM_TONN_laplace_upper μ g hg hg0 K p β hβ hK hp hvol).trans (le_of_eq ?_)
  have hKb : 0 ≤ K * β ^ (-p) := mul_nonneg hK (rpow_nonneg hβ.le _)
  rw [← ENNReal.ofReal_tsum_of_nonneg (fun j => by positivity)
    ((YM_TONN_shell_summable p hp).mul_right _), tsum_mul_right]

/-- **Laplace lower bound (Markov form).** -/
theorem YM_TONN_laplace_lower (μ : Measure X) (g : X → ℝ) (hg : Measurable g) (β : ℝ) (hβ : 0 < β) :
    ENNReal.ofReal (exp (-1)) * μ {x | -1 / β < g x} ≤ ∫⁻ x, ENNReal.ofReal (exp (β * g x)) ∂μ := by
  have hsub : {x | -1 / β < g x} ⊆ {x | ENNReal.ofReal (exp (-1)) ≤ ENNReal.ofReal (exp (β * g x))} := by
    intro x hx
    have hx' : -1 / β < g x := hx
    rw [div_lt_iff₀ hβ] at hx'
    exact ENNReal.ofReal_le_ofReal (exp_le_exp.2 (by linarith))
  calc ENNReal.ofReal (exp (-1)) * μ {x | -1 / β < g x}
      ≤ ENNReal.ofReal (exp (-1)) *
          μ {x | ENNReal.ofReal (exp (-1)) ≤ ENNReal.ofReal (exp (β * g x))} := by
        gcongr
    _ ≤ ∫⁻ x, ENNReal.ofReal (exp (β * g x)) ∂μ :=
        mul_meas_ge_le_lintegral₀ (ENNReal.measurable_ofReal.comp
          (measurable_exp.comp (hg.const_mul β))).aemeasurable _

/-- **Ratio step.** Power bounds with `q < p` force `Zc ≤ Z/2` for all large `β`. -/
theorem YM_TONN_laplace_ratio (Zc Zf : ℝ → ℝ) (A b p q : ℝ) (hb : 0 < b) (hA : 0 ≤ A) (hqp : q < p)
    (hup : ∀ β, 0 < β → Zc β ≤ A * β ^ (-p)) (hlo : ∀ β, 0 < β → b * β ^ (-q) ≤ Zf β) :
    ∀ᶠ β in atTop, Zc β ≤ Zf β / 2 := by
  have hlim : Tendsto (fun β : ℝ => β ^ (q - p)) atTop (𝓝 0) := (tendsto_rpow_neg_atTop (y := p - q) (by linarith)).congr'
    (Eventually.of_forall fun β => by rw [neg_sub])
  have hev : ∀ᶠ β : ℝ in atTop, A * β ^ (q - p) ≤ b / 2 := by
    have : Tendsto (fun β : ℝ => A * β ^ (q - p)) atTop (𝓝 0) := by simpa using hlim.const_mul A
    exact (this.eventually (ge_mem_nhds (by linarith : (0 : ℝ) < b / 2)))
  filter_upwards [hev, eventually_gt_atTop 0] with β hβ hpos
  have hqpos : 0 < β ^ (-q) := rpow_pos_of_pos hpos _
  have hsplit : β ^ (-p) = β ^ (q - p) * β ^ (-q) := by
    rw [← rpow_add hpos]; ring_nf
  calc Zc β ≤ A * β ^ (-p) := hup β hpos
    _ = (A * β ^ (q - p)) * β ^ (-q) := by rw [hsplit]; ring
    _ ≤ (b / 2) * β ^ (-q) := mul_le_mul_of_nonneg_right hβ hqpos.le
    _ ≤ Zf β / 2 := by linarith [hlo β hpos]

end Laplace

/-- **E1 from the Laplace ratio and the sector identity.** If, for all large `β`, one centre sector obeys the
power bounds of `YM_TONN_laplace_ratio` and the sector identity of `YM_TONN_sector_lower` holds, then the
vacuum weight is at most `(1 - 1/(2n)) Z` for all large `β`. -/
theorem YM_TONN_E1_of_laplace {E C : Type*} [Fintype E] [Fintype C] [DecidableEq C]
    (χ : ℝ → E → C → ℝ) (hχ : ∀ β e c, χ β e c ≤ 1) (S : ℝ → E → ℝ)
    (Zc : ℝ → C → ℝ) (Z lam : ℝ → ℝ) (es : E) (cs : C)
    (hinv : ∀ β e, S β e = (Fintype.card C : ℝ)⁻¹ * ∑ c, χ β e c * Zc β c)
    (hZc0 : ∀ β c, 0 ≤ Zc β c) (hZcle : ∀ β c, Zc β c ≤ Z β) (hlam : ∀ β, lam β ≤ S β es)
    (A b p q : ℝ) (hb : 0 < b) (hA : 0 ≤ A) (hqp : q < p)
    (hup : ∀ β, 0 < β → Zc β cs ≤ A * β ^ (-p)) (hlo : ∀ β, 0 < β → b * β ^ (-q) ≤ Z β) :
    ∀ᶠ β in atTop, lam β ≤ (1 - 1 / (2 * (Fintype.card C : ℝ))) * Z β := by
  filter_upwards [YM_TONN_laplace_ratio (fun β => Zc β cs) Z A b p q hb hA hqp hup hlo] with β hβ
  exact YM001.YM_TONN_CenterSector.YM_TONN_sector_lower (χ β) (hχ β) (S β) (Zc β) (Z β) (lam β)
    (hinv β) (hZc0 β) (hZcle β) cs hβ es (hlam β)

end YM001.YM_TONN_CrossingE2
