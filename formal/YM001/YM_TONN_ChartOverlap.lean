/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.ChartOverlap).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 D300 — Kartenüberlappungen: Kozykel, Zwei-Niveau-Negativkontrolle, spektrale Kanalungleichung.

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4
-/
import Mathlib
import YM001.YM_TONN_TransferGap

open Real

namespace YM001.YM_TONN_ChartOverlap

open YM001.YM_TONN_WeightedGrover YM001.YM_TONN_TransferGap

/-- (V1) Kozykel: 2dᵢ(R) + dⱼ(2ᵢR) = 4Z(R) − Z(2ᵢ2ⱼR) = 2dⱼ(R) + dᵢ(2ⱼR), sobald 2ᵢ2ⱼR = 2ⱼ2ᵢR. -/
theorem YM_TONN_defect_cocycle (Z : Rect → ℝ) (i j : Fin 4) (R : Rect)
    (hcomm : dbl j (dbl i R) = dbl i (dbl j R)) :
    2 * (2 * Z R - Z (dbl i R)) + (2 * Z (dbl i R) - Z (dbl j (dbl i R))) =
      2 * (2 * Z R - Z (dbl j R)) + (2 * Z (dbl j R) - Z (dbl i (dbl j R))) := by
  rw [hcomm]; ring

def vol (R : Rect) : ℝ := R.a * R.b * R.c * R.d

lemma YM_TONN_vol_dbl (i : Fin 4) (R : Rect) : vol (dbl i R) = 2 * vol R := by
  fin_cases i <;> simp [vol, dbl, doubleA, doubleB, doubleC, doubleD] <;> ring

lemma YM_TONN_side_dbl (i : Fin 4) (R : Rect) : side i (dbl i R) = 2 * side i R := by
  fin_cases i <;> simp [side, dbl, doubleA, doubleB, doubleC, doubleD]

/-- Zwei-Niveau-Spektrum {1, y}. -/
def mu2 (y : ℝ) (n : ℕ) : ℝ := if n = 0 then 1 else if n = 1 then y else 0

lemma YM_TONN_tsum_mu2 (y : ℝ) (k : ℕ) (hk : 0 < k) : ∑' n, mu2 y n ^ k = 1 + y ^ k := by
  rw [tsum_eq_sum (s := Finset.range 2)]
  · simp [Finset.sum_range_succ, mu2]
  · intro n hn
    simp only [Finset.mem_range, not_lt] at hn
    simp [mu2, show n ≠ 0 by omega, show n ≠ 1 by omega, zero_pow hk.ne']

lemma YM_TONN_summable_mu2 (y : ℝ) (k : ℕ) (hk : 0 < k) : Summable (fun n => mu2 y n ^ k) := by
  apply summable_of_ne_finset_zero (s := Finset.range 2)
  intro n hn
  simp only [Finset.mem_range, not_lt] at hn
  simp [mu2, show n ≠ 0 by omega, show n ≠ 1 by omega, zero_pow hk.ne']

lemma YM_TONN_ypow (q : ℝ) (hq0 : 0 < q) (v s : ℝ) (ℓ k : ℕ) (hs : s ≠ 0) (hℓ : (ℓ : ℝ) = s) :
    (q ^ (v / s)) ^ (k * ℓ) = q ^ ((k : ℝ) * v) := by
  rw [← rpow_natCast, ← rpow_mul hq0.le]
  congr 1
  push_cast; rw [hℓ]; field_simp

/-- (V2) Negativkontrolle: Z(R) = log(1 + q^{vol R}) besitzt in JEDER Richtung i eine
Transferdarstellung im Sinn von `TransferRep` (Spektrum {1, q^{vol/side}}, c = 0). -/
theorem YM_TONN_twolevel_transferRep (q : ℝ) (hq0 : 0 < q) (hq1 : q < 1) (i : Fin 4) (R : Rect)
    (ℓ : ℕ) (hℓ : (ℓ : ℝ) = side i R) (hpos : 0 < ℓ) (hperp : 0 ≤ vol R / side i R) :
    TransferRep (fun R => log (1 + q ^ vol R)) i R := by
  set y := q ^ (vol R / side i R) with hy
  have hs : side i R ≠ 0 := by rw [← hℓ]; exact_mod_cast hpos.ne'
  have hy0 : 0 ≤ y := (rpow_pos_of_pos hq0 _).le
  have hy1 : y ≤ 1 := rpow_le_one hq0.le hq1.le hperp
  have e1 : y ^ ℓ = q ^ vol R := by
    have := YM_TONN_ypow q hq0 (vol R) (side i R) ℓ 1 hs hℓ; simpa using this
  have e2 : y ^ (2 * ℓ) = q ^ vol (dbl i R) := by
    rw [YM_TONN_vol_dbl, YM_TONN_ypow q hq0 (vol R) (side i R) ℓ 2 hs hℓ]; norm_num
  have e4 : y ^ (4 * ℓ) = q ^ vol (dbl i (dbl i R)) := by
    rw [YM_TONN_vol_dbl, YM_TONN_vol_dbl, YM_TONN_ypow q hq0 (vol R) (side i R) ℓ 4 hs hℓ]; congr 1; ring
  refine ⟨mu2 y, ℓ, 0, hℓ, ?_, ?_, by simp [mu2], YM_TONN_summable_mu2 y _ hpos, YM_TONN_summable_mu2 y _ (by omega),
    YM_TONN_summable_mu2 y _ (by omega), ?_, ?_, ?_⟩
  · intro n; unfold mu2; split_ifs <;> linarith
  · intro n; rw [show mu2 y 0 = 1 by simp [mu2]]; unfold mu2; split_ifs <;> linarith
  · simp only [mul_zero, zero_add]; rw [YM_TONN_tsum_mu2 y ℓ hpos, e1]
  · simp only [mul_zero, zero_add]; rw [YM_TONN_tsum_mu2 y _ (by omega), e2]
  · simp only [mul_zero, zero_add]; rw [YM_TONN_tsum_mu2 y _ (by omega), e4]

/-- (V2) … und trotzdem verletzt es den Eintritt: für y = q^{vol R} ≥ 1/2 ist
D₄ = 16 log(1+y) − log(1+y¹⁶) > 1/160. -/
theorem YM_TONN_twolevel_entry_fails (y : ℝ) (h1 : 1 / 2 ≤ y) (h2 : y ≤ 1) :
    1 / 160 < 16 * log (1 + y) - log (1 + y ^ 16) := by
  have hA : 1 / 3 ≤ log (1 + y) := by
    have := log_le_sub_one_of_pos (by positivity : (0:ℝ) < (1 + y)⁻¹)
    rw [log_inv] at this
    have hx : (1 + y)⁻¹ ≤ 2 / 3 := by rw [inv_le_comm₀ (by linarith) (by norm_num)]; linarith
    linarith
  have hB : log (1 + y ^ 16) ≤ 1 := by
    have hy16 : y ^ 16 ≤ 1 := pow_le_one₀ (by linarith) h2
    have := log_le_sub_one_of_pos (by positivity : (0:ℝ) < 1 + y ^ 16)
    linarith
  linarith

/-- (V3) Spektrale Kanalungleichung. In Karte i auf Querschnitt C und 2ⱼC (Zeit n):
Z(R) = −n E₀(C) + log(1+S(C)), Z(2ⱼR) = −n E₀(2ⱼC) + log(1+S(2ⱼC)); aus dⱼ(R) ≥ 0 (Karte j)
folgt log(1+S(2ⱼC)) ≤ 2 log(1+S(C)) + n·(E₀(2ⱼC) − 2E₀(C)). -/
theorem YM_TONN_channel_inequality (ZR Z2R n E0 E02 S S2 : ℝ)
    (h1 : ZR = -(n * E0) + log (1 + S)) (h2 : Z2R = -(n * E02) + log (1 + S2))
    (hd : 0 ≤ 2 * ZR - Z2R) :
    log (1 + S2) ≤ 2 * log (1 + S) + n * (E02 - 2 * E0) := by
  subst h1 h2; linarith

end YM001.YM_TONN_ChartOverlap

#print axioms YM001.YM_TONN_ChartOverlap.YM_TONN_defect_cocycle
#print axioms YM001.YM_TONN_ChartOverlap.YM_TONN_twolevel_transferRep
#print axioms YM001.YM_TONN_ChartOverlap.YM_TONN_twolevel_entry_fails
#print axioms YM001.YM_TONN_ChartOverlap.YM_TONN_channel_inequality
