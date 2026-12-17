import Mathlib
import YM001.WeightedGrover

/-!
# YM-001 D284 — O-3 from the all-scale chain and the spectral purity identity

Transfer representation (EXTERN, standard; YM-001 T143 Satz 24; Lüscher 1977, Osterwalder–Seiler
1978): on the gauge-invariant Hilbert space of a spatial torus the Wilson transfer matrix `T` is
positive and trace class with eigenvalues `λ₀ ≥ λₙ ≥ 0`, and the periodic partition function of a
box of temporal length `ℓ` is `log Z = ℓ·c + log Σₙ λₙ^ℓ` (`c` = per-slice normalisation).
With weights `wₙ = λₙ^ℓ / Σ λ^ℓ` the purity is `p = Σ wₙ² = exp(−d)`, `d = 2 log Z(ℓ) − log Z(2ℓ)`
(the constant `c` cancels), `p ≤ w₀`, hence `(λₖ/λ₀)^ℓ ≤ (1−w₀)/w₀ ≤ (1−p)/p = exp d − 1`.

Combined with `WeightedGrover.chain` (`75 Dⱼ ≤ (75 D₀)^{2^j} ≤ (15/32)^{2^j}`), `dⱼ = x₁(j) ≤ Dⱼ`
and `Lⱼ = 2^j L₀`, this gives `(λₖ/λ₀)^{L₀} ≤ 15/32` at **every** dyadic scale: the transfer gap is
`≥ log(32/15)/L₀` in lattice units, `≥ log(32/15)/(a L₀)` physically. No separate,
dimension-specific Grover gap criterion and no `log(450/449)` threshold is used.
-/

open Real

namespace YM001.TransferGap

/-- **Spectral purity readout** (countable spectrum). -/
theorem purity_readout (lam : ℕ → ℝ) (ℓ k : ℕ) (hk : k ≠ 0)
    (hnn : ∀ n, 0 ≤ lam n) (hmax : ∀ n, lam n ≤ lam 0) (h0 : 0 < lam 0)
    (hs1 : Summable (fun n => lam n ^ ℓ)) (hs2 : Summable (fun n => lam n ^ (2 * ℓ))) :
    (lam k / lam 0) ^ ℓ ≤
      exp (2 * log (∑' n, lam n ^ ℓ) - log (∑' n, lam n ^ (2 * ℓ))) - 1 := by
  set S1 := ∑' n, lam n ^ ℓ with hS1
  set S2 := ∑' n, lam n ^ (2 * ℓ) with hS2
  have hl0 : 0 < lam 0 ^ ℓ := pow_pos h0 ℓ
  have hpair : lam 0 ^ ℓ + lam k ^ ℓ ≤ S1 := by
    have := hs1.sum_le_tsum ({0, k} : Finset ℕ) (fun i _ => pow_nonneg (hnn i) ℓ)
    rwa [Finset.sum_pair (Ne.symm hk)] at this
  have hS2le : S2 ≤ lam 0 ^ ℓ * S1 := by
    rw [hS1, ← tsum_mul_left]
    refine hs2.tsum_le_tsum (fun n => ?_) (hs1.mul_left _)
    rw [pow_mul']
    have a := pow_le_pow_left₀ (hnn n) (hmax n) ℓ
    have b := pow_nonneg (hnn n) ℓ
    nlinarith
  have hS2pos : 0 < S2 :=
    lt_of_lt_of_le (pow_pos h0 _) (hs2.le_tsum 0 (fun j _ => pow_nonneg (hnn j) _))
  have hS1pos : 0 < S1 := by linarith [pow_nonneg (hnn k) ℓ]
  have hexp : exp (2 * log S1 - log S2) = S1 ^ 2 / S2 := by
    rw [exp_sub, show 2 * log S1 = log S1 + log S1 by ring, exp_add, exp_log hS1pos,
      exp_log hS2pos]
    ring
  rw [hexp, div_pow, div_le_iff₀ hl0]
  have hq : S1 / lam 0 ^ ℓ ≤ S1 ^ 2 / S2 := by
    rw [div_le_div_iff₀ hl0 hS2pos]; nlinarith
  calc lam k ^ ℓ ≤ S1 - lam 0 ^ ℓ := by linarith
    _ = (S1 / lam 0 ^ ℓ - 1) * lam 0 ^ ℓ := by field_simp
    _ ≤ (S1 ^ 2 / S2 - 1) * lam 0 ^ ℓ := by gcongr

/-- `r^{N L₀} ≤ q^N` with `N ≥ 1` gives `r^{L₀} ≤ q`. -/
theorem root_le (r q : ℝ) (L0 N : ℕ) (hr : 0 ≤ r) (hq : 0 ≤ q) (hN : N ≠ 0)
    (h : r ^ (N * L0) ≤ q ^ N) : r ^ L0 ≤ q := by
  rw [pow_mul'] at h
  exact (pow_le_pow_iff_left₀ (pow_nonneg hr _) hq hN).1 h

/-- **Identification `dⱼ = x₁(j)`.** If the Wilson log-partition function on the hypercube `A1 n`
and on its direction-0 doubling has the transfer form `n·c + log Σ λ^n`, resp. `2n·c + log Σ λ^{2n}`,
then the bookkeeping defect `x1at Z n = dirDefect Z 0 (A1 n)` equals `2 log Σλ^n − log Σλ^{2n}`:
the per-slice constant `c` (and every volume-extensive normalisation) cancels exactly. -/
theorem defect_of_transfer (Z : WeightedGrover.Rect → ℝ) (n c S1 S2 : ℝ)
    (hZ1 : Z (WeightedGrover.A1 n) = n * c + log S1)
    (hZ2 : Z (WeightedGrover.doubleA (WeightedGrover.A1 n)) = 2 * n * c + log S2) :
    WeightedGrover.x1at Z n = 2 * log S1 - log S2 := by
  change 2 * Z (WeightedGrover.A1 n) - Z (WeightedGrover.doubleA (WeightedGrover.A1 n)) = _
  rw [hZ1, hZ2]
  ring

/-- **O-3 from the chain.** `lam j` is the gauge-invariant spectrum of the direction-0 transfer
matrix on the spatial torus `(2^j L₀)³`; `hd` identifies `x₁(j)` with its purity defect at temporal
length `Lⱼ = 2^j L₀` (i.e. `x1at Z Lⱼ = dirDefect Z 0 (A1 Lⱼ)`). Then at every scale `j`
every excited level satisfies `(λₖ/λ₀)^{L₀} ≤ 15/32`. -/
theorem dyadic_transfer_gap (x1 x2 x3 x4 : ℕ → ℝ)
    (h1 : ∀ j, 0 ≤ x1 j) (h2 : ∀ j, 0 ≤ x2 j) (h3 : ∀ j, 0 ≤ x3 j) (h4 : ∀ j, 0 ≤ x4 j)
    (s1 : ∀ j, x1 (j+1) ≤ WeightedGrover.F (8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j))
    (s2 : ∀ j, x2 (j+1) ≤ WeightedGrover.F (8 * x2 j + 4 * x3 j + 2 * x4 j + x1 (j+1)))
    (s3 : ∀ j, x3 (j+1) ≤ WeightedGrover.F (8 * x3 j + 4 * x4 j + 2 * x1 (j+1) + x2 (j+1)))
    (s4 : ∀ j, x4 (j+1) ≤ WeightedGrover.F (8 * x4 j + 4 * x1 (j+1) + 2 * x2 (j+1) + x3 (j+1)))
    (h0 : 8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0 ≤ 1 / 160)
    (L0 : ℕ) (lam : ℕ → ℕ → ℝ)
    (hnn : ∀ j n, 0 ≤ lam j n) (hmax : ∀ j n, lam j n ≤ lam j 0) (hpos : ∀ j, 0 < lam j 0)
    (hs1 : ∀ j, Summable (fun n => lam j n ^ (2 ^ j * L0)))
    (hs2 : ∀ j, Summable (fun n => lam j n ^ (2 * (2 ^ j * L0))))
    (hd : ∀ j, x1 j = 2 * log (∑' n, lam j n ^ (2 ^ j * L0))
                      - log (∑' n, lam j n ^ (2 * (2 ^ j * L0)))) :
    ∀ j k, k ≠ 0 → (lam j k / lam j 0) ^ L0 ≤ 15 / 32 := by
  intro j k hk
  obtain ⟨hdom, hit⟩ := WeightedGrover.chain x1 x2 x3 x4 h1 h2 h3 h4 s1 s2 s3 s4 h0 j
  -- dⱼ = x₁(j) ≤ Dⱼ (indeed ≤ Dⱼ/8)
  have hdD : x1 j ≤ 8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j := by
    linarith [h1 j, h2 j, h3 j, h4 j]
  have hd1 : x1 j < 1 := by linarith
  -- exp d − 1 ≤ d/(1−d) ≤ 75 d
  have he := WeightedGrover.exp_sub_one_le (x1 j) (h1 j) hd1
  have h75 : x1 j / (1 - x1 j) ≤ 75 * x1 j := by
    rw [div_le_iff₀ (by linarith)]; nlinarith [h1 j]
  -- 75 Dⱼ ≤ (75 D₀)^{2^j} ≤ (15/32)^{2^j}
  have hD0 : 0 ≤ 75 * (8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0) := by
    have := h1 0; have := h2 0; have := h3 0; have := h4 0; positivity
  have hq : (75 * (8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0)) ^ (2 ^ j) ≤ (15 / 32 : ℝ) ^ (2 ^ j) :=
    pow_le_pow_left₀ hD0 (by linarith) _
  have hread := purity_readout (lam j) (2 ^ j * L0) k hk (hnn j) (hmax j) (hpos j) (hs1 j) (hs2 j)
  rw [← hd j] at hread
  have hr : 0 ≤ lam j k / lam j 0 := div_nonneg (hnn j k) (hpos j).le
  exact root_le _ _ L0 (2 ^ j) hr (by norm_num) (pow_ne_zero _ two_ne_zero)
    (by linarith)

/-- Lattice ratio to energy: `r^{L₀} ≤ 15/32` ⇒ `r ≤ exp(−log(32/15)/L₀)`. -/
theorem ratio_exp (r : ℝ) (L0 : ℕ) (hL : 0 < L0) (hr : 0 ≤ r) (h : r ^ L0 ≤ 15 / 32) :
    r ≤ exp (-(log (32 / 15) / L0)) := by
  rcases hr.eq_or_lt with h0 | h0
  · rw [← h0]; exact (exp_pos _).le
  have hlog : (L0 : ℝ) * log r ≤ log (15 / 32) := by
    rw [← Real.log_pow]; exact log_le_log (pow_pos h0 _) h
  have h32 : log (15 / 32 : ℝ) = -log (32 / 15) := by
    rw [← Real.log_inv]; norm_num
  have hL' : (0 : ℝ) < L0 := by exact_mod_cast hL
  have : log r ≤ -(log (32 / 15) / L0) := by
    rw [neg_div', le_div_iff₀ hL']; linarith
  calc r = exp (log r) := (exp_log h0).symm
    _ ≤ _ := exp_le_exp.mpr this

/-- **Physical units.** With lattice spacing `a` and `a·L₀ ≤ ℓ₀`, the transfer ratio is bounded by
`exp(−a·m*)` with `m* = log(32/15)/ℓ₀`: the energy gap of `H = −a⁻¹ log T` is `≥ m*`. -/
theorem physical_gap (r a ℓ0 : ℝ) (L0 : ℕ) (hL : 0 < L0) (ha : 0 < a) (hphys : a * L0 ≤ ℓ0)
    (hr : 0 ≤ r) (h : r ^ L0 ≤ 15 / 32) :
    r ≤ exp (-(a * (log (32 / 15) / ℓ0))) := by
  have hL' : (0 : ℝ) < L0 := by exact_mod_cast hL
  have hℓ : 0 < ℓ0 := lt_of_lt_of_le (mul_pos ha hL') hphys
  have hlog : 0 < log (32 / 15 : ℝ) := log_pos (by norm_num)
  refine (ratio_exp r L0 hL hr h).trans (exp_le_exp.mpr ?_)
  rw [neg_le_neg_iff, mul_div_assoc', div_le_div_iff₀ hℓ hL']
  nlinarith

end YM001.TransferGap

#print axioms YM001.TransferGap.purity_readout
#print axioms YM001.TransferGap.root_le
#print axioms YM001.TransferGap.defect_of_transfer
#print axioms YM001.TransferGap.dyadic_transfer_gap
#print axioms YM001.TransferGap.ratio_exp
#print axioms YM001.TransferGap.physical_gap
