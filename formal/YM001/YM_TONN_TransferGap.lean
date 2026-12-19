/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.TransferGap).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
import Mathlib
import YM001.YM_TONN_WeightedGrover

/-!
# YM-001 D284 — O-3 from the all-scale YM_TONN_chain and the spectral purity identity

Transfer representation (EXTERN, standard; YM-001 T143 Satz 24; Lüscher 1977, Osterwalder–Seiler
1978): on the gauge-invariant Hilbert space of a spatial torus the Wilson transfer matrix `T` is
positive and trace class with eigenvalues `λ₀ ≥ λₙ ≥ 0`, and the periodic partition function of a
box of temporal length `ℓ` is `log Z = ℓ·c + log Σₙ λₙ^ℓ` (`c` = per-slice normalisation).
With weights `wₙ = λₙ^ℓ / Σ λ^ℓ` the purity is `p = Σ wₙ² = exp(−d)`, `d = 2 log Z(ℓ) − log Z(2ℓ)`
(the constant `c` cancels), `p ≤ w₀`, hence `(λₖ/λ₀)^ℓ ≤ (1−w₀)/w₀ ≤ (1−p)/p = exp d − 1`.

Combined with `YM_TONN_WeightedGrover.YM_TONN_chain` (`75 Dⱼ ≤ (75 D₀)^{2^j} ≤ (15/32)^{2^j}`), `dⱼ = x₁(j) ≤ Dⱼ`
and `Lⱼ = 2^j L₀`, this gives `(λₖ/λ₀)^{L₀} ≤ 15/32` at **every** dyadic scale: the transfer gap is
`≥ log(32/15)/L₀` in lattice units, `≥ log(32/15)/(a L₀)` physically. No separate,
dimension-specific Grover gap criterion and no `log(450/449)` threshold is used.
-/

open Real

namespace YM001.YM_TONN_TransferGap

/-- **Spectral purity YM_TONN_readout** (countable spectrum). -/
theorem YM_TONN_purity_readout (lam : ℕ → ℝ) (ℓ k : ℕ) (hk : k ≠ 0)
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
theorem YM_TONN_root_le (r q : ℝ) (L0 N : ℕ) (hr : 0 ≤ r) (hq : 0 ≤ q) (hN : N ≠ 0)
    (h : r ^ (N * L0) ≤ q ^ N) : r ^ L0 ≤ q := by
  rw [pow_mul'] at h
  exact (pow_le_pow_iff_left₀ (pow_nonneg hr _) hq hN).1 h

/-- **Identification `dⱼ = x₁(j)`.** If the Wilson log-partition function on the hypercube `A1 n`
and on its direction-0 doubling has the transfer form `n·c + log Σ λ^n`, resp. `2n·c + log Σ λ^{2n}`,
then the bookkeeping defect `x1at Z n = dirDefect Z 0 (A1 n)` equals `2 log Σλ^n − log Σλ^{2n}`:
the per-slice constant `c` (and every volume-extensive normalisation) cancels exactly. -/
theorem YM_TONN_defect_of_transfer (Z : YM_TONN_WeightedGrover.Rect → ℝ) (n c S1 S2 : ℝ)
    (hZ1 : Z (YM_TONN_WeightedGrover.A1 n) = n * c + log S1)
    (hZ2 : Z (YM_TONN_WeightedGrover.doubleA (YM_TONN_WeightedGrover.A1 n)) = 2 * n * c + log S2) :
    YM_TONN_WeightedGrover.x1at Z n = 2 * log S1 - log S2 := by
  change 2 * Z (YM_TONN_WeightedGrover.A1 n) - Z (YM_TONN_WeightedGrover.doubleA (YM_TONN_WeightedGrover.A1 n)) = _
  rw [hZ1, hZ2]
  ring

/-- **O-3 from the YM_TONN_chain.** `lam j` is the gauge-invariant spectrum of the direction-0 transfer
matrix on the spatial torus `(2^j L₀)³`; `hd` identifies `x₁(j)` with its purity defect at temporal
length `Lⱼ = 2^j L₀` (i.e. `x1at Z Lⱼ = dirDefect Z 0 (A1 Lⱼ)`). Then at every scale `j`
every excited level satisfies `(λₖ/λ₀)^{L₀} ≤ 15/32`. -/
theorem YM_TONN_dyadic_transfer_gap (x1 x2 x3 x4 : ℕ → ℝ)
    (h1 : ∀ j, 0 ≤ x1 j) (h2 : ∀ j, 0 ≤ x2 j) (h3 : ∀ j, 0 ≤ x3 j) (h4 : ∀ j, 0 ≤ x4 j)
    (s1 : ∀ j, x1 (j+1) ≤ YM_TONN_WeightedGrover.F (8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j))
    (s2 : ∀ j, x2 (j+1) ≤ YM_TONN_WeightedGrover.F (8 * x2 j + 4 * x3 j + 2 * x4 j + x1 (j+1)))
    (s3 : ∀ j, x3 (j+1) ≤ YM_TONN_WeightedGrover.F (8 * x3 j + 4 * x4 j + 2 * x1 (j+1) + x2 (j+1)))
    (s4 : ∀ j, x4 (j+1) ≤ YM_TONN_WeightedGrover.F (8 * x4 j + 4 * x1 (j+1) + 2 * x2 (j+1) + x3 (j+1)))
    (h0 : 8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0 ≤ 1 / 160)
    (L0 : ℕ) (lam : ℕ → ℕ → ℝ)
    (hnn : ∀ j n, 0 ≤ lam j n) (hmax : ∀ j n, lam j n ≤ lam j 0) (hpos : ∀ j, 0 < lam j 0)
    (hs1 : ∀ j, Summable (fun n => lam j n ^ (2 ^ j * L0)))
    (hs2 : ∀ j, Summable (fun n => lam j n ^ (2 * (2 ^ j * L0))))
    (hd : ∀ j, x1 j = 2 * log (∑' n, lam j n ^ (2 ^ j * L0))
                      - log (∑' n, lam j n ^ (2 * (2 ^ j * L0)))) :
    ∀ j k, k ≠ 0 → (lam j k / lam j 0) ^ L0 ≤ 15 / 32 := by
  intro j k hk
  obtain ⟨hdom, hit⟩ := YM_TONN_WeightedGrover.YM_TONN_chain x1 x2 x3 x4 h1 h2 h3 h4 s1 s2 s3 s4 h0 j
  -- dⱼ = x₁(j) ≤ Dⱼ (indeed ≤ Dⱼ/8)
  have hdD : x1 j ≤ 8 * x1 j + 4 * x2 j + 2 * x3 j + x4 j := by
    linarith [h1 j, h2 j, h3 j, h4 j]
  have hd1 : x1 j < 1 := by linarith
  -- exp d − 1 ≤ d/(1−d) ≤ 75 d
  have he := YM_TONN_WeightedGrover.YM_TONN_exp_sub_one_le (x1 j) (h1 j) hd1
  have h75 : x1 j / (1 - x1 j) ≤ 75 * x1 j := by
    rw [div_le_iff₀ (by linarith)]; nlinarith [h1 j]
  -- 75 Dⱼ ≤ (75 D₀)^{2^j} ≤ (15/32)^{2^j}
  have hD0 : 0 ≤ 75 * (8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0) := by
    have := h1 0; have := h2 0; have := h3 0; have := h4 0; positivity
  have hq : (75 * (8 * x1 0 + 4 * x2 0 + 2 * x3 0 + x4 0)) ^ (2 ^ j) ≤ (15 / 32 : ℝ) ^ (2 ^ j) :=
    pow_le_pow_left₀ hD0 (by linarith) _
  have hread := YM_TONN_purity_readout (lam j) (2 ^ j * L0) k hk (hnn j) (hmax j) (hpos j) (hs1 j) (hs2 j)
  rw [← hd j] at hread
  have hr : 0 ≤ lam j k / lam j 0 := div_nonneg (hnn j k) (hpos j).le
  exact YM_TONN_root_le _ _ L0 (2 ^ j) hr (by norm_num) (pow_ne_zero _ two_ne_zero)
    (by linarith)

/-- Lattice ratio to energy: `r^{L₀} ≤ 15/32` ⇒ `r ≤ exp(−log(32/15)/L₀)`. -/
theorem YM_TONN_ratio_exp (r : ℝ) (L0 : ℕ) (hL : 0 < L0) (hr : 0 ≤ r) (h : r ^ L0 ≤ 15 / 32) :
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
theorem YM_TONN_physical_gap (r a ℓ0 : ℝ) (L0 : ℕ) (hL : 0 < L0) (ha : 0 < a) (hphys : a * L0 ≤ ℓ0)
    (hr : 0 ≤ r) (h : r ^ L0 ≤ 15 / 32) :
    r ≤ exp (-(a * (log (32 / 15) / ℓ0))) := by
  have hL' : (0 : ℝ) < L0 := by exact_mod_cast hL
  have hℓ : 0 < ℓ0 := lt_of_lt_of_le (mul_pos ha hL') hphys
  have hlog : 0 < log (32 / 15 : ℝ) := log_pos (by norm_num)
  refine (YM_TONN_ratio_exp r L0 hL hr h).trans (exp_le_exp.mpr ?_)
  rw [neg_le_neg_iff, mul_div_assoc', div_le_div_iff₀ hℓ hL']
  nlinarith


/-! ## Part B (D285) — O-2 from the transfer representation

Certified spectral implication: T143 Satz 25 for countable nonnegative weights, the one-direction
step `d′ ≤ F(d)`, and the sequential smallness argument that removes `hsmall`.
Assumed physical input: `TransferRep` — on every periodic box with positive integer sides, in every
direction, the Wilson log-partition function has the positive-transfer form (T143 Satz 24; EXTERN
Lüscher 1977, Osterwalder–Seiler 1978). -/

open YM_TONN_WeightedGrover in
/-- Satz 25, homogeneous finite form: for `a ≥ 0`,
`Σa² ≤ (Σa)²` and `2((Σa²)² − Σa⁴) ≤ ((Σa)² − Σa²)²`. With `wₙ = aₙ/Σa` this is
`1 − p′ ≤ (1 − p)²/(2p²)`, `p = Σw²`, `p′ = Σw⁴/p²`. -/
theorem YM_TONN_satz25_finset (s : Finset ℕ) (a : ℕ → ℝ) (ha : ∀ n, 0 ≤ a n) :
    (∑ n ∈ s, a n ^ 2) ≤ (∑ n ∈ s, a n) ^ 2 ∧
    2 * ((∑ n ∈ s, a n ^ 2) ^ 2 - ∑ n ∈ s, a n ^ 4) ≤
      ((∑ n ∈ s, a n) ^ 2 - ∑ n ∈ s, a n ^ 2) ^ 2 := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert x s hx ih =>
    rw [Finset.sum_insert hx, Finset.sum_insert hx, Finset.sum_insert hx]
    obtain ⟨h1, h2⟩ := ih
    have hA : 0 ≤ ∑ n ∈ s, a n := Finset.sum_nonneg (fun n _ => ha n)
    have hx0 := ha x
    have hB := sub_nonneg.2 h1
    constructor
    · nlinarith [mul_nonneg hx0 hA]
    · nlinarith [mul_nonneg (mul_nonneg hx0 hA) hB, mul_nonneg (sq_nonneg (a x)) hB,
        mul_nonneg hx0 hA]

/-- Satz 25 for countable spectra (limit of partial sums). -/
theorem YM_TONN_satz25_tsum (a : ℕ → ℝ) (ha : ∀ n, 0 ≤ a n) (h1 : Summable a)
    (h2 : Summable (fun n => a n ^ 2)) (h4 : Summable (fun n => a n ^ 4)) :
    2 * ((∑' n, a n ^ 2) ^ 2 - ∑' n, a n ^ 4) ≤ ((∑' n, a n) ^ 2 - ∑' n, a n ^ 2) ^ 2 := by
  have t1 := h1.hasSum.tendsto_sum_nat
  have t2 := h2.hasSum.tendsto_sum_nat
  have t4 := h4.hasSum.tendsto_sum_nat
  have hlim := (((t1.pow 2).sub t2).pow 2).sub (((t2.pow 2).sub t4).const_mul 2)
  have := ge_of_tendsto' hlim
    (fun n => sub_nonneg.2 (YM_TONN_satz25_finset (Finset.range n) a ha).2)
  linarith

/-- On `0 ≤ d ≤ 3/50` the argument of `F` is positive. -/
lemma YM_TONN_F_dom (d : ℝ) (h0 : 0 ≤ d) (h : d ≤ 3 / 50) : 0 < 1 - (exp d - 1) ^ 2 / 2 := by
  have hq : 0 ≤ exp d - 1 := by linarith [Real.add_one_le_exp d]
  have hb := YM_TONN_WeightedGrover.YM_TONN_exp_sub_one_le d h0 (by linarith)
  have : d / (1 - d) ≤ 1 := by rw [div_le_iff₀ (by linarith)]; linarith
  nlinarith

/-- **One-direction step** `d′ ≤ F(d)` from Satz 25, with `d = 2 log S₁ − log S₂`,
`d′ = 2 log S₂ − log S₄`, provided the argument of `F` is positive. -/
theorem YM_TONN_one_direction_step (S1 S2 S4 : ℝ) (h1 : 0 < S1) (h2 : 0 < S2) (h4 : 0 < S4)
    (h : 2 * (S2 ^ 2 - S4) ≤ (S1 ^ 2 - S2) ^ 2)
    (hy : 0 < 1 - (exp (2 * log S1 - log S2) - 1) ^ 2 / 2) :
    2 * log S2 - log S4 ≤ YM_TONN_WeightedGrover.F (2 * log S1 - log S2) := by
  have hexp : exp (2 * log S1 - log S2) = S1 ^ 2 / S2 := by
    rw [exp_sub, show 2 * log S1 = log S1 + log S1 by ring, exp_add, exp_log h1, exp_log h2]
    ring
  unfold YM_TONN_WeightedGrover.F
  rw [hexp] at hy ⊢
  have hyle : 1 - (S1 ^ 2 / S2 - 1) ^ 2 / 2 ≤ S4 / S2 ^ 2 := by
    rw [le_div_iff₀ (pow_pos h2 2)]
    have key : (1 - (S1 ^ 2 / S2 - 1) ^ 2 / 2) * S2 ^ 2 = S2 ^ 2 - (S1 ^ 2 - S2) ^ 2 / 2 := by
      field_simp
    rw [key]; linarith
  have hl := log_le_log hy hyle
  rw [log_div h4.ne' (pow_pos h2 2).ne', log_pow] at hl
  push_cast at hl
  linarith

/-- Side length in direction `i`. -/
def side (i : Fin 4) (R : YM_TONN_WeightedGrover.Rect) : ℝ :=
  match i.val with | 0 => R.a | 1 => R.b | 2 => R.c | _ => R.d

/-- Doubling in direction `i`. -/
def dbl (i : Fin 4) (R : YM_TONN_WeightedGrover.Rect) : YM_TONN_WeightedGrover.Rect :=
  match i.val with
  | 0 => YM_TONN_WeightedGrover.doubleA R | 1 => YM_TONN_WeightedGrover.doubleB R
  | 2 => YM_TONN_WeightedGrover.doubleC R | _ => YM_TONN_WeightedGrover.doubleD R

lemma YM_TONN_dirDefect_eq (Z : YM_TONN_WeightedGrover.Rect → ℝ) (i : Fin 4) (R : YM_TONN_WeightedGrover.Rect) :
    YM_TONN_WeightedGrover.dirDefect Z i R = 2 * Z R - Z (dbl i R) := by
  fin_cases i <;> rfl

/-- **Assumed physical input (one box, one direction).** `μ` is the gauge-invariant spectrum,
largest first, of the direction-`i` transfer matrix on the cross-section of `R`; `ℓ` is the side of
`R` in direction `i`; `c` the per-slice normalisation. The same `μ` serves `R`, its doubling and
its double doubling in direction `i` (the cross-section is unchanged). -/
def IsTransferSpectrum (Z : YM_TONN_WeightedGrover.Rect → ℝ) (i : Fin 4) (R : YM_TONN_WeightedGrover.Rect)
    (μ : ℕ → ℝ) (ℓ : ℕ) (c : ℝ) : Prop :=
  (ℓ : ℝ) = side i R ∧ (∀ n, 0 ≤ μ n) ∧ (∀ n, μ n ≤ μ 0) ∧ 0 < μ 0 ∧
  Summable (fun n => μ n ^ ℓ) ∧ Summable (fun n => μ n ^ (2 * ℓ)) ∧
  Summable (fun n => μ n ^ (4 * ℓ)) ∧
  Z R = ℓ * c + log (∑' n, μ n ^ ℓ) ∧
  Z (dbl i R) = 2 * ℓ * c + log (∑' n, μ n ^ (2 * ℓ)) ∧
  Z (dbl i (dbl i R)) = 4 * ℓ * c + log (∑' n, μ n ^ (4 * ℓ))

/-- The transfer representation exists for `(Z, i, R)`. -/
def TransferRep (Z : YM_TONN_WeightedGrover.Rect → ℝ) (i : Fin 4) (R : YM_TONN_WeightedGrover.Rect) : Prop :=
  ∃ μ ℓ c, IsTransferSpectrum Z i R μ ℓ c

/-- Periodic boxes with positive integer sides (the only boxes on which `Z` is physical). -/
def PosNatRect (R : YM_TONN_WeightedGrover.Rect) : Prop :=
  ∃ a b c d : ℕ, 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧ R = ⟨a, b, c, d⟩

section PosNat
open YM_TONN_WeightedGrover
variable {R : Rect}
lemma PosNatRect.YM_TONN_dA (h : PosNatRect R) : PosNatRect (doubleA R) := by
  obtain ⟨a, b, c, d, ha, hb, hc, hd, rfl⟩ := h
  exact ⟨2 * a, b, c, d, by omega, hb, hc, hd, by ext <;> simp [doubleA]⟩
lemma PosNatRect.YM_TONN_dB (h : PosNatRect R) : PosNatRect (doubleB R) := by
  obtain ⟨a, b, c, d, ha, hb, hc, hd, rfl⟩ := h
  exact ⟨a, 2 * b, c, d, ha, by omega, hc, hd, by ext <;> simp [doubleB]⟩
lemma PosNatRect.YM_TONN_dC (h : PosNatRect R) : PosNatRect (doubleC R) := by
  obtain ⟨a, b, c, d, ha, hb, hc, hd, rfl⟩ := h
  exact ⟨a, b, 2 * c, d, ha, hb, by omega, hd, by ext <;> simp [doubleC]⟩
lemma PosNatRect.YM_TONN_dD (h : PosNatRect R) : PosNatRect (doubleD R) := by
  obtain ⟨a, b, c, d, ha, hb, hc, hd, rfl⟩ := h
  exact ⟨a, b, c, 2 * d, ha, hb, hc, by omega, by ext <;> simp [doubleD]⟩
lemma PosNatRect.YM_TONN_dbl (h : PosNatRect R) (i : Fin 4) : PosNatRect (dbl i R) := by
  fin_cases i
  exacts [h.YM_TONN_dA, h.YM_TONN_dB, h.YM_TONN_dC, h.YM_TONN_dD]
lemma YM_TONN_pnr_A1 (m : ℕ) (hm : 0 < m) : PosNatRect (A1 (m : ℝ)) := ⟨m, m, m, m, hm, hm, hm, hm, rfl⟩
lemma YM_TONN_pnr_A2 (m : ℕ) (hm : 0 < m) : PosNatRect (A2 (m : ℝ)) := by
  rw [show A2 (m : ℝ) = doubleA (A1 m) by ext <;> simp [A2, A1, doubleA]]
  exact (YM_TONN_pnr_A1 m hm).YM_TONN_dA
lemma YM_TONN_pnr_A3 (m : ℕ) (hm : 0 < m) : PosNatRect (A3 (m : ℝ)) := by
  rw [show A3 (m : ℝ) = doubleB (A2 m) by ext <;> simp [A3, A2, doubleB]]
  exact (YM_TONN_pnr_A2 m hm).YM_TONN_dB
lemma YM_TONN_pnr_A4 (m : ℕ) (hm : 0 < m) : PosNatRect (A4 (m : ℝ)) := by
  rw [show A4 (m : ℝ) = doubleC (A3 m) by ext <;> simp [A4, A3, doubleC]]
  exact (YM_TONN_pnr_A3 m hm).YM_TONN_dC
end PosNat

/-- Spectral consequences of one representation: the defect is `≥ 0`, and the doubled defect obeys
`d′ ≤ F(d)` whenever `d ≤ 3/50`. -/
theorem YM_TONN_spectral_defect (Z : YM_TONN_WeightedGrover.Rect → ℝ) (i : Fin 4) (R : YM_TONN_WeightedGrover.Rect)
    (h : TransferRep Z i R) :
    0 ≤ YM_TONN_WeightedGrover.dirDefect Z i R ∧
    (YM_TONN_WeightedGrover.dirDefect Z i R ≤ 3 / 50 →
      YM_TONN_WeightedGrover.dirDefect Z i (dbl i R) ≤ YM_TONN_WeightedGrover.F (YM_TONN_WeightedGrover.dirDefect Z i R)) := by
  obtain ⟨μ, ℓ, c, -, hnn, -, h0, hs1, hs2, hs4, hZ1, hZ2, hZ4⟩ := h
  set a : ℕ → ℝ := fun n => μ n ^ ℓ with hadef
  have ha : ∀ n, 0 ≤ a n := fun n => pow_nonneg (hnn n) ℓ
  have e2 : (fun n => a n ^ 2) = fun n => μ n ^ (2 * ℓ) := funext fun n => by simp [hadef, ← pow_mul']
  have e4 : (fun n => a n ^ 4) = fun n => μ n ^ (4 * ℓ) := funext fun n => by simp [hadef, ← pow_mul']
  have hs2' : Summable (fun n => a n ^ 2) := e2 ▸ hs2
  have hs4' : Summable (fun n => a n ^ 4) := e4 ▸ hs4
  have hsat := YM_TONN_satz25_tsum a ha hs1 hs2' hs4'
  rw [e2, e4] at hsat
  set S1 := ∑' n, μ n ^ ℓ
  set S2 := ∑' n, μ n ^ (2 * ℓ)
  set S4 := ∑' n, μ n ^ (4 * ℓ)
  have pos : ∀ k, Summable (fun n => μ n ^ k) → 0 < ∑' n, μ n ^ k := fun k hk =>
    lt_of_lt_of_le (pow_pos h0 k) (hk.le_tsum 0 (fun j _ => pow_nonneg (hnn j) k))
  have p1 := pos ℓ hs1
  have p2 := pos _ hs2
  have p4 := pos _ hs4
  -- S₂ ≤ S₁²
  have hS2 : S2 ≤ S1 ^ 2 := by
    have hle : ∀ n, μ n ^ (2 * ℓ) ≤ S1 * μ n ^ ℓ := fun n => by
      have hn : μ n ^ ℓ ≤ S1 := hs1.le_tsum n (fun j _ => pow_nonneg (hnn j) ℓ)
      rw [pow_mul']; nlinarith [pow_nonneg (hnn n) ℓ]
    calc S2 ≤ ∑' n, S1 * μ n ^ ℓ := hs2.tsum_le_tsum hle (hs1.mul_left _)
      _ = S1 ^ 2 := by rw [tsum_mul_left]; ring
  have hd : YM_TONN_WeightedGrover.dirDefect Z i R = 2 * log S1 - log S2 := by
    rw [YM_TONN_dirDefect_eq, hZ1, hZ2]; ring
  have hd' : YM_TONN_WeightedGrover.dirDefect Z i (dbl i R) = 2 * log S2 - log S4 := by
    rw [YM_TONN_dirDefect_eq, hZ2, hZ4]; ring
  have hnonneg : 0 ≤ 2 * log S1 - log S2 := by
    have := log_le_log p2 hS2
    rw [log_pow] at this; push_cast at this; linarith
  refine ⟨hd ▸ hnonneg, fun hsm => ?_⟩
  rw [hd', hd]
  rw [hd] at hsm
  exact YM_TONN_one_direction_step S1 S2 S4 p1 p2 p4 hsat (YM_TONN_F_dom _ hnonneg hsm)

section Sequential
open YM_TONN_WeightedGrover

/-- **Sequential smallness (replaces `hsmall`).** At one scale `n = m`, from the transfer
representation on all positive integer boxes and only `rectDefect Z (A1 m) = D ≤ 1/160`, the four
directional inequalities hold. The comparison-box smallness is derived in order:
`x′₁ ≤ D/200 ⇒ s₂ ≤ 3/50`, `x′₂ ≤ D/50 ⇒ s₃ ≤ 3/50`, `x′₃ ≤ D/10 ⇒ s₄ ≤ 3/50`. -/
theorem YM_TONN_rect_step_seq (Z : Rect → ℝ) (m : ℕ) (hm : 0 < m)
    (hTR : ∀ i R, PosNatRect R → TransferRep Z i R)
    (hD : rectDefect Z (A1 (m : ℝ)) ≤ 1 / 160) :
    x1next Z m ≤ F (8 * x1at Z m + 4 * x2at Z m + 2 * x3at Z m + x4at Z m) ∧
    x2next Z m ≤ F (8 * x2at Z m + 4 * x3at Z m + 2 * x4at Z m + x1next Z m) ∧
    x3next Z m ≤ F (8 * x3at Z m + 4 * x4at Z m + 2 * x1next Z m + x2next Z m) ∧
    x4next Z m ≤ F (8 * x4at Z m + 4 * x1next Z m + 2 * x2next Z m + x3next Z m) ∧
    0 ≤ x1at Z m ∧ 0 ≤ x2at Z m ∧ 0 ≤ x3at Z m ∧ 0 ≤ x4at Z m ∧
    0 ≤ x1next Z m ∧ 0 ≤ x2next Z m ∧ 0 ≤ x3next Z m ∧ 0 ≤ x4next Z m := by
  have nn : ∀ i R, PosNatRect R → 0 ≤ dirDefect Z i R :=
    fun i R h => (YM_TONN_spectral_defect Z i R (hTR i R h)).1
  have st : ∀ i R, PosNatRect R → dirDefect Z i R ≤ 3 / 50 →
      dirDefect Z i (dbl i R) ≤ F (dirDefect Z i R) :=
    fun i R h => (YM_TONN_spectral_defect Z i R (hTR i R h)).2
  have p1 := YM_TONN_pnr_A1 m hm
  have p2 := YM_TONN_pnr_A2 m hm
  have p3 := YM_TONN_pnr_A3 m hm
  have p4 := YM_TONN_pnr_A4 m hm
  set n : ℝ := (m : ℝ) with hn
  have hS1 : S1 n = doubleD (doubleC (doubleB (A1 n))) := by
    ext <;> simp [S1, A1, doubleB, doubleC, doubleD]
  have hS2 : S2 n = doubleD (doubleC (doubleA (A2 n))) := by
    ext <;> simp [S2, A2, doubleA, doubleC, doubleD] <;> ring
  have hS3 : S3 n = doubleD (doubleB (doubleA (A3 n))) := by
    ext <;> simp [S3, A3, doubleA, doubleB, doubleD] <;> ring
  have hS4 : S4 n = doubleC (doubleB (doubleA (A4 n))) := by
    ext <;> simp [S4, A4, doubleA, doubleB, doubleC] <;> ring
  have q1 : PosNatRect (S1 n) := hS1 ▸ p1.YM_TONN_dB.YM_TONN_dC.YM_TONN_dD
  have q2 : PosNatRect (S2 n) := hS2 ▸ p2.YM_TONN_dA.YM_TONN_dC.YM_TONN_dD
  have q3 : PosNatRect (S3 n) := hS3 ▸ p3.YM_TONN_dA.YM_TONN_dB.YM_TONN_dD
  have q4 : PosNatRect (S4 n) := hS4 ▸ p4.YM_TONN_dA.YM_TONN_dB.YM_TONN_dC
  -- comparison-box geometry: u_i ≤ s_i
  have g1 : dirDefect Z 0 (S1 n) ≤ rectDefect Z (A1 n) := by
    have h := YM_TONN_rectDefect_path2341 Z (A1 n)
    have := nn 1 _ p1; have := nn 2 _ p1.YM_TONN_dB; have := nn 3 _ p1.YM_TONN_dB.YM_TONN_dC
    rw [hS1, h]; linarith
  have g2 : dirDefect Z 1 (S2 n) ≤ rectDefect Z (A2 n) := by
    have h := YM_TONN_rectDefect_path1342 Z (A2 n)
    have := nn 0 _ p2; have := nn 2 _ p2.YM_TONN_dA; have := nn 3 _ p2.YM_TONN_dA.YM_TONN_dC
    rw [hS2, h]; linarith
  have g3 : dirDefect Z 2 (S3 n) ≤ rectDefect Z (A3 n) := by
    have h := YM_TONN_rectDefect_path1243 Z (A3 n)
    have := nn 0 _ p3; have := nn 1 _ p3.YM_TONN_dA; have := nn 3 _ p3.YM_TONN_dA.YM_TONN_dB
    rw [hS3, h]; linarith
  have g4 : dirDefect Z 3 (S4 n) ≤ rectDefect Z (A4 n) := by
    have h := YM_TONN_rectDefect_path1234 Z (A4 n)
    have := nn 0 _ p4; have := nn 1 _ p4.YM_TONN_dA; have := nn 2 _ p4.YM_TONN_dA.YM_TONN_dB
    rw [hS4, h]; linarith
  obtain ⟨hs1, hs2, hs3, hs4⟩ := YM_TONN_s_geometry Z n
  obtain ⟨he1, he2, he3, he4⟩ := YM_TONN_next_is_doubled_comparison_box Z n
  have x1 : 0 ≤ x1at Z n := nn 0 _ p1
  have x2 : 0 ≤ x2at Z n := nn 1 _ p2
  have x3 : 0 ≤ x3at Z n := nn 2 _ p3
  have x4 : 0 ≤ x4at Z n := nn 3 _ p4
  have y1 : 0 ≤ x1next Z n := by rw [he1]; exact nn 0 _ q1.YM_TONN_dA
  have y2 : 0 ≤ x2next Z n := by rw [he2]; exact nn 1 _ q2.YM_TONN_dB
  have y3 : 0 ≤ x3next Z n := by rw [he3]; exact nn 2 _ q3.YM_TONN_dC
  have y4 : 0 ≤ x4next Z n := by rw [he4]; exact nn 3 _ q4.YM_TONN_dD
  have hD0 : 0 ≤ rectDefect Z (A1 n) := by rw [hs1]; positivity
  -- step 1
  have k1 : x1next Z n ≤ F (rectDefect Z (A1 n)) := by
    rw [he1]
    exact le_trans (st 0 _ q1 (by linarith)) (YM_TONN_F_mono_small (nn 0 _ q1) g1 (by linarith))
  have f1 : F (rectDefect Z (A1 n)) ≤ 3 / 5 * rectDefect Z (A1 n) ^ 2 :=
    YM_TONN_f_le _ hD0 (by linarith)
  have a1 : x1next Z n ≤ rectDefect Z (A1 n) / 200 := by nlinarith
  -- step 2
  have s2D : rectDefect Z (A2 n) ≤ 201 / 100 * rectDefect Z (A1 n) := by
    rw [hs2]; rw [hs1] at a1 ⊢; linarith
  have s20 : 0 ≤ rectDefect Z (A2 n) := by rw [hs2]; positivity
  have k2 : x2next Z n ≤ F (rectDefect Z (A2 n)) := by
    rw [he2]
    exact le_trans (st 1 _ q2 (by linarith)) (YM_TONN_F_mono_small (nn 1 _ q2) g2 (by linarith))
  have f2 : F (rectDefect Z (A2 n)) ≤ 3 / 5 * rectDefect Z (A2 n) ^ 2 :=
    YM_TONN_f_le _ s20 (by linarith)
  have a2 : x2next Z n ≤ rectDefect Z (A1 n) / 50 := by
    have : rectDefect Z (A2 n) ^ 2 ≤ (201 / 100 * rectDefect Z (A1 n)) ^ 2 :=
      pow_le_pow_left₀ s20 s2D 2
    nlinarith
  -- step 3
  have s3D : rectDefect Z (A3 n) ≤ 403 / 100 * rectDefect Z (A1 n) := by
    rw [hs3]; rw [hs1] at a1 a2 ⊢; linarith
  have s30 : 0 ≤ rectDefect Z (A3 n) := by rw [hs3]; positivity
  have k3 : x3next Z n ≤ F (rectDefect Z (A3 n)) := by
    rw [he3]
    exact le_trans (st 2 _ q3 (by linarith)) (YM_TONN_F_mono_small (nn 2 _ q3) g3 (by linarith))
  have f3 : F (rectDefect Z (A3 n)) ≤ 3 / 5 * rectDefect Z (A3 n) ^ 2 :=
    YM_TONN_f_le _ s30 (by linarith)
  have a3 : x3next Z n ≤ rectDefect Z (A1 n) / 10 := by
    have : rectDefect Z (A3 n) ^ 2 ≤ (403 / 100 * rectDefect Z (A1 n)) ^ 2 :=
      pow_le_pow_left₀ s30 s3D 2
    nlinarith
  -- step 4
  have s4D : rectDefect Z (A4 n) ≤ 817 / 100 * rectDefect Z (A1 n) := by
    rw [hs4]; rw [hs1] at a1 a2 a3 ⊢; linarith
  have k4 : x4next Z n ≤ F (rectDefect Z (A4 n)) := by
    rw [he4]
    exact le_trans (st 3 _ q4 (by linarith)) (YM_TONN_F_mono_small (nn 3 _ q4) g4 (by linarith))
  rw [hs1] at k1; rw [hs2] at k2; rw [hs3] at k3; rw [hs4] at k4
  exact ⟨k1, k2, k3, k4, x1, x2, x3, x4, y1, y2, y3, y4⟩

lemma YM_TONN_next_eq_at (Z : Rect → ℝ) (n : ℝ) :
    x1next Z n = x1at Z (2 * n) ∧ x2next Z n = x2at Z (2 * n) ∧
    x3next Z n = x3at Z (2 * n) ∧ x4next Z n = x4at Z (2 * n) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · show dirDefect Z 0 (doubleAll (A1 n)) = dirDefect Z 0 (A1 (2 * n))
    congr 1
  · show dirDefect Z 1 (doubleAll (A2 n)) = dirDefect Z 1 (A2 (2 * n))
    congr 1
  · show dirDefect Z 2 (doubleAll (A3 n)) = dirDefect Z 2 (A3 (2 * n))
    congr 1
  · show dirDefect Z 3 (doubleAll (A4 n)) = dirDefect Z 3 (A4 (2 * n))
    congr 1

/-- **All-scale YM_TONN_chain from the transfer representation** (O-2 eliminated). Only the entry
`D(L₀) ≤ 1/160` and the transfer representation are assumed; every Grover step is derived. -/
theorem YM_TONN_chain_seq (Z : Rect → ℝ) (L0 : ℕ) (hL0 : 0 < L0)
    (hTR : ∀ i R, PosNatRect R → TransferRep Z i R)
    (h0 : rectDefect Z (A1 (L0 : ℝ)) ≤ 1 / 160) :
    ∀ j, 0 ≤ rectDefect Z (A1 ((2 ^ j * L0 : ℕ) : ℝ)) ∧
      rectDefect Z (A1 ((2 ^ j * L0 : ℕ) : ℝ)) ≤ 1 / 160 ∧
      75 * rectDefect Z (A1 ((2 ^ j * L0 : ℕ) : ℝ)) ≤ (75 * rectDefect Z (A1 (L0 : ℝ))) ^ (2 ^ j) := by
  have hm : ∀ j, 0 < 2 ^ j * L0 := fun j => by positivity
  set D : ℕ → ℝ := fun j => rectDefect Z (A1 ((2 ^ j * L0 : ℕ) : ℝ)) with hDdef
  have hpos : ∀ j, 0 ≤ D j := by
    intro j
    simp only [hDdef]
    have h1 := (YM_TONN_s_geometry Z ((2 ^ j * L0 : ℕ) : ℝ)).1
    have r := YM_TONN_rect_step_seq Z _ (hm j) hTR
    have x1 := (YM_TONN_spectral_defect Z 0 _ (hTR 0 _ (YM_TONN_pnr_A1 _ (hm j)))).1
    have x2 := (YM_TONN_spectral_defect Z 1 _ (hTR 1 _ (YM_TONN_pnr_A2 _ (hm j)))).1
    have x3 := (YM_TONN_spectral_defect Z 2 _ (hTR 2 _ (YM_TONN_pnr_A3 _ (hm j)))).1
    have x4 := (YM_TONN_spectral_defect Z 3 _ (hTR 3 _ (YM_TONN_pnr_A4 _ (hm j)))).1
    rw [h1]
    change 0 ≤ 8 * dirDefect Z 0 _ + 4 * dirDefect Z 1 _ + 2 * dirDefect Z 2 _ + dirDefect Z 3 _
    linarith
  have hstep : ∀ j, D j ≤ 1 / 160 → D (j + 1) ≤ 75 * D j ^ 2 ∧ D (j + 1) ≤ 1 / 160 := by
    intro j hj
    simp only [hDdef] at hj ⊢
    obtain ⟨k1, k2, k3, k4, x1, x2, x3, x4, y1, y2, y3, y4⟩ := YM_TONN_rect_step_seq Z _ (hm j) hTR hj
    have hD := (YM_TONN_s_geometry Z ((2 ^ j * L0 : ℕ) : ℝ)).1
    have hcast : ((2 ^ (j + 1) * L0 : ℕ) : ℝ) = 2 * ((2 ^ j * L0 : ℕ) : ℝ) := by
      push_cast; ring
    have hD' := (YM_TONN_s_geometry Z (2 * ((2 ^ j * L0 : ℕ) : ℝ))).1
    obtain ⟨e1, e2, e3, e4⟩ := YM_TONN_next_eq_at Z ((2 ^ j * L0 : ℕ) : ℝ)
    rw [← e1, ← e2, ← e3, ← e4] at hD'
    rw [hcast, hD', hD]
    exact YM_TONN_step_exact _ _ _ _ _ _ _ _ x1 x2 x3 x4 y1 y2 y3 y4 (by rw [← hD]; exact hj) k1 k2 k3 k4
  have hdom : ∀ j, D j ≤ 1 / 160 := by
    intro j
    induction j with
    | zero => simpa [hDdef] using h0
    | succ k ih => exact (hstep k ih).2
  have hit := YM_TONN_iterate D hpos (fun j => (hstep j (hdom j)).1)
  intro j
  refine ⟨hpos j, hdom j, ?_⟩
  have h := hit j
  have hD0 : D 0 = rectDefect Z (A1 (L0 : ℝ)) := by simp [hDdef]
  rw [hD0] at h
  exact h

/-- **Uniform transfer gap from entry and transfer representation alone.** For every spectral
representation `μ` of the direction-0 transfer matrix at the cube `A1(2^j L₀)`:
`(μ_k/μ₀)^{L₀} ≤ 15/32` for all `k ≠ 0`. -/
theorem YM_TONN_uniform_gap_spectral (Z : Rect → ℝ) (L0 : ℕ) (hL0 : 0 < L0)
    (hTR : ∀ i R, PosNatRect R → TransferRep Z i R)
    (h0 : rectDefect Z (A1 (L0 : ℝ)) ≤ 1 / 160)
    (j : ℕ) (μ : ℕ → ℝ) (ℓ : ℕ) (c : ℝ)
    (hspec : IsTransferSpectrum Z 0 (A1 ((2 ^ j * L0 : ℕ) : ℝ)) μ ℓ c)
    (k : ℕ) (hk : k ≠ 0) : (μ k / μ 0) ^ L0 ≤ 15 / 32 := by
  have hmj : 0 < 2 ^ j * L0 := by positivity
  obtain ⟨-, hdom, hit⟩ := YM_TONN_chain_seq Z L0 hL0 hTR h0 j
  obtain ⟨hℓ, hnn, hmax, h0μ, hs1, hs2, -, hZ1, hZ2, -⟩ := hspec
  have hℓ' : ℓ = 2 ^ j * L0 := by
    have : (ℓ : ℝ) = ((2 ^ j * L0 : ℕ) : ℝ) := by simpa [side, A1] using hℓ
    exact_mod_cast this
  subst hℓ'
  set n : ℝ := ((2 ^ j * L0 : ℕ) : ℝ)
  have hd : dirDefect Z 0 (A1 n) =
      2 * log (∑' i, μ i ^ (2 ^ j * L0)) - log (∑' i, μ i ^ (2 * (2 ^ j * L0))) := by
    rw [YM_TONN_dirDefect_eq, hZ1, hZ2]; ring
  have d0 := (YM_TONN_spectral_defect Z 0 _ (hTR 0 _ (YM_TONN_pnr_A1 _ hmj))).1
  have x2 := (YM_TONN_spectral_defect Z 1 _ (hTR 1 _ (YM_TONN_pnr_A2 _ hmj))).1
  have x3 := (YM_TONN_spectral_defect Z 2 _ (hTR 2 _ (YM_TONN_pnr_A3 _ hmj))).1
  have x4 := (YM_TONN_spectral_defect Z 3 _ (hTR 3 _ (YM_TONN_pnr_A4 _ hmj))).1
  have hs := (YM_TONN_s_geometry Z n).1
  have hdD : dirDefect Z 0 (A1 n) ≤ rectDefect Z (A1 n) := by
    rw [hs]
    change dirDefect Z 0 (A1 n) ≤ 8 * dirDefect Z 0 (A1 n) + 4 * dirDefect Z 1 (A2 n)
      + 2 * dirDefect Z 2 (A3 n) + dirDefect Z 3 (A4 n)
    linarith
  have hd1 : dirDefect Z 0 (A1 n) < 1 := by linarith
  have he := YM_TONN_WeightedGrover.YM_TONN_exp_sub_one_le _ d0 hd1
  have h75 : dirDefect Z 0 (A1 n) / (1 - dirDefect Z 0 (A1 n)) ≤ 75 * dirDefect Z 0 (A1 n) := by
    rw [div_le_iff₀ (by linarith)]; nlinarith
  have hE0 : 0 ≤ 75 * rectDefect Z (A1 (L0 : ℝ)) := by
    have := (YM_TONN_chain_seq Z L0 hL0 hTR h0 0).1; simp at this; linarith
  have hq : (75 * rectDefect Z (A1 (L0 : ℝ))) ^ (2 ^ j) ≤ (15 / 32 : ℝ) ^ (2 ^ j) :=
    pow_le_pow_left₀ hE0 (by linarith) _
  have hread := YM_TONN_purity_readout μ (2 ^ j * L0) k hk hnn hmax h0μ hs1 hs2
  rw [← hd] at hread
  have hr : 0 ≤ μ k / μ 0 := div_nonneg (hnn k) h0μ.le
  exact YM_TONN_root_le _ _ L0 (2 ^ j) hr (by norm_num) (pow_ne_zero _ two_ne_zero) (by linarith)

/-- **Non-vacuity control.** The hypotheses of `YM_TONN_uniform_gap_spectral` are jointly satisfiable:
the trivial theory `Z ≡ 0` with spectrum `μ = (1,0,0,…)` satisfies `TransferRep` on every positive
integer box in every direction and the entry bound. (It says nothing about Yang–Mills; it only
rules out that the YM_TONN_chain is vacuous.) -/
theorem YM_TONN_hypotheses_satisfiable :
    (∀ i R, PosNatRect R → TransferRep (fun _ => (0 : ℝ)) i R) ∧
    rectDefect (fun _ => (0 : ℝ)) (A1 (1 : ℝ)) ≤ 1 / 160 := by
  refine ⟨fun i R hR => ?_, by simp [rectDefect]⟩
  obtain ⟨a, b, c, d, ha, hb, hc, hd, rfl⟩ := hR
  let μ : ℕ → ℝ := fun n => if n = 0 then 1 else 0
  have key : ∀ ℓ : ℕ, 0 < ℓ → (fun n => μ n ^ ℓ) = fun n => if n = 0 then (1 : ℝ) else 0 := by
    intro ℓ hℓ; funext n; by_cases h : n = 0 <;> simp [μ, h, hℓ.ne']
  have sm : ∀ ℓ : ℕ, 0 < ℓ → Summable (fun n => μ n ^ ℓ) ∧ ∑' n, μ n ^ ℓ = 1 := by
    intro ℓ hℓ; rw [key ℓ hℓ]; exact ⟨(hasSum_ite_eq 0 (1 : ℝ)).summable, (hasSum_ite_eq 0 (1 : ℝ)).tsum_eq⟩
  have mk : ∀ ℓ : ℕ, 0 < ℓ → (ℓ : ℝ) = side i ⟨a, b, c, d⟩ →
      TransferRep (fun _ => (0 : ℝ)) i ⟨a, b, c, d⟩ := by
    intro ℓ hℓ hs
    have e1 := sm ℓ hℓ
    have e2 := sm (2 * ℓ) (by omega)
    have e4 := sm (4 * ℓ) (by omega)
    refine ⟨μ, ℓ, 0, hs, fun n => ?_, fun n => ?_, by simp [μ], e1.1, e2.1, e4.1, ?_, ?_, ?_⟩
    · by_cases h : n = 0 <;> simp [μ, h]
    · by_cases h : n = 0 <;> simp [μ, h]
    · rw [e1.2]; simp
    · rw [e2.2]; simp
    · rw [e4.2]; simp
  fin_cases i
  exacts [mk a ha (by simp [side]), mk b hb (by simp [side]), mk c hc (by simp [side]),
    mk d hd (by simp [side])]

end Sequential

end YM001.YM_TONN_TransferGap

#print axioms YM001.YM_TONN_TransferGap.YM_TONN_purity_readout
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_root_le
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_defect_of_transfer
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_dyadic_transfer_gap
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_ratio_exp
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_physical_gap
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_satz25_tsum
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_one_direction_step
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_spectral_defect
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_rect_step_seq
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_chain_seq
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_uniform_gap_spectral
#print axioms YM001.YM_TONN_TransferGap.YM_TONN_hypotheses_satisfiable
