/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.HeatTraceSplit).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 D299 — Wärmespur-Zerlegung: Lücke × Kurzzeitspur, Extensivität, Machbarkeitsschranke.

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4

Reine Implikationen (BEWIESEN). Keine davon behauptet, dass ihre Voraussetzungen für die
Wilson-Trajektorie gelten.
-/
import Mathlib

namespace YM001.YM_TONN_HeatTraceSplit

open Real

/-- Exakt: Sind alle Anregungen Δ n ≥ m ≥ 0 und t ≥ t₀, dann
`Σ e^{−tΔ} ≤ e^{−m(t−t₀)} Σ e^{−t₀Δ}` (T151 Satz 61 / RECON (T*), Zerlegungsschritt). -/
theorem YM_TONN_tail_gap (Δ : ℕ → ℝ) {m t t₀ : ℝ} (hm : 0 ≤ m) (hΔ : ∀ n, m ≤ Δ n)
    (ht : t₀ ≤ t) (hs : Summable (fun n => exp (-(t₀ * Δ n)))) :
    ∑' n, exp (-(t * Δ n)) ≤ exp (-(m * (t - t₀))) * ∑' n, exp (-(t₀ * Δ n)) := by
  have hpt : ∀ n, exp (-(t * Δ n)) ≤ exp (-(m * (t - t₀))) * exp (-(t₀ * Δ n)) := by
    intro n
    rw [← exp_add]
    apply exp_le_exp.mpr
    have h1 : 0 ≤ t - t₀ := by linarith
    nlinarith [mul_le_mul_of_nonneg_left (hΔ n) h1]
  have hs' : Summable (fun n => exp (-(m * (t - t₀))) * exp (-(t₀ * Δ n))) := hs.mul_left _
  have hsum : Summable (fun n => exp (-(t * Δ n))) :=
    Summable.of_nonneg_of_le (fun n => (exp_pos _).le) hpt hs'
  calc ∑' n, exp (-(t * Δ n)) ≤ ∑' n, exp (-(m * (t - t₀))) * exp (-(t₀ * Δ n)) :=
        hsum.tsum_le_tsum hpt hs'
    _ = exp (-(m * (t - t₀))) * ∑' n, exp (-(t₀ * Δ n)) := hs.tsum_mul_left _

/-- Zweiseitige extensive Schranke |ln Z(t) + E·V·t| ≤ C·V·t (gleicher Gegenterm E für t₀ und
2t₀) ⇒ Kurzzeit-Reinheitsdefekt f(t₀) = 2 ln Z(t₀) − ln Z(2t₀) ≤ 4·C·V·t₀ (T151 §4). -/
theorem YM_TONN_f_of_stability (lZ : ℝ → ℝ) {E C V t₀ : ℝ}
    (h1 : |lZ t₀ + E * V * t₀| ≤ C * V * t₀)
    (h2 : |lZ (2 * t₀) + E * V * (2 * t₀)| ≤ C * V * (2 * t₀)) :
    2 * lZ t₀ - lZ (2 * t₀) ≤ 4 * C * V * t₀ := by
  have a := (abs_le.mp h1).2
  have b := (abs_le.mp h2).1
  nlinarith

/-- Kombination: Rest ≤ e^{f}−1 ≤ e^{4CVt₀}, Lücke m, und m(t−t₀) ≥ 4CVt₀ + ln(1/δ) ⇒ Rest(t) ≤ δ. -/
theorem YM_TONN_combined (Δ : ℕ → ℝ) {m t t₀ f F δ : ℝ} (hm : 0 ≤ m) (hΔ : ∀ n, m ≤ Δ n)
    (ht : t₀ ≤ t) (hs : Summable (fun n => exp (-(t₀ * Δ n))))
    (hR : ∑' n, exp (-(t₀ * Δ n)) ≤ exp f - 1) (hf : f ≤ F) (hδ : 0 < δ)
    (hfeas : F + log (1 / δ) ≤ m * (t - t₀)) :
    ∑' n, exp (-(t * Δ n)) ≤ δ := by
  have h := YM_TONN_tail_gap Δ hm hΔ ht hs
  have hR' : ∑' n, exp (-(t₀ * Δ n)) ≤ exp F := by
    linarith [exp_le_exp.mpr hf]
  calc ∑' n, exp (-(t * Δ n)) ≤ exp (-(m * (t - t₀))) * exp F :=
        h.trans (mul_le_mul_of_nonneg_left hR' (exp_pos _).le)
    _ = exp (F - m * (t - t₀)) := by rw [← exp_add]; ring_nf
    _ ≤ exp (-log (1 / δ)) := exp_le_exp.mpr (by linarith)
    _ = δ := by rw [exp_neg, exp_log (by positivity)]; field_simp

/-- AM–GM-Hilfssatz: (x+2y)³ − 27xy² = (x−y)²(x+8y) ≥ 0. -/
theorem YM_TONN_amgm3 {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) : 27 * x * y ^ 2 ≤ (x + 2 * y) ^ 3 := by
  nlinarith [mul_nonneg (sq_nonneg (x - y)) (by linarith : 0 ≤ x + 8 * y)]

/-- NOTWENDIGE Teilbedingung, nur für die grobe UV-Majorante (D299-R; kein Ausschluss des
Verfahrens). Machbarkeit: Ist log M ≤ a·L³ die einzige Spurschranke (a = 4C t₀, Volumen L³) und soll
m·L ≥ a·L³ + b gelten (Zeit t ≈ L, b ≥ ln(1/δ)), dann muss m³ ≥ (27/4)·a·b² sein,
unabhängig von L. -/
theorem YM_TONN_feasibility_necessary {m a b L : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hL : 0 < L)
    (h : a * L ^ 3 + b ≤ m * L) : 27 / 4 * a * b ^ 2 ≤ m ^ 3 := by
  have hx : 0 ≤ a * L ^ 3 := by positivity
  have key := YM_TONN_amgm3 hx (by linarith : 0 ≤ b / 2)
  have hsum : a * L ^ 3 + 2 * (b / 2) = a * L ^ 3 + b := by ring
  rw [hsum] at key
  have hmL : 0 ≤ a * L ^ 3 + b := by positivity
  have hcube : (a * L ^ 3 + b) ^ 3 ≤ (m * L) ^ 3 := pow_le_pow_left₀ hmL h 3
  have hL3 : 0 < L ^ 3 := by positivity
  have : 27 / 4 * a * b ^ 2 * L ^ 3 ≤ m ^ 3 * L ^ 3 := by nlinarith
  exact le_of_mul_le_mul_right this hL3

/-! ## D299-R (Owner-Präzisierung): hinreichende Bedingung je Karte

Die Machbarkeitsschranke oben ist nur NOTWENDIG und nur für die grobe UV-Majorante. Hinreichend
für den gesamten gewichteten Eintrittsdefekt ist S_k(L₀) < 1/9600 für jede der vier Karten. -/

/-- Reinheitsdefekt einer Karte: d = 2 log(1+S) − log(1+S') mit S, S' ≥ 0 (normierte Spuren
Tr Tⁿ/λ₀ⁿ − 1 und Tr T²ⁿ/λ₀²ⁿ − 1, D4Bootstrap/D91) ⇒ d ≤ 2·S. -/
theorem YM_TONN_purity_defect_le {S S' : ℝ} (hS : 0 ≤ S) (hS' : 0 ≤ S') :
    2 * log (1 + S) - log (1 + S') ≤ 2 * S := by
  have h1 : log (1 + S) ≤ S := by
    have := log_le_sub_one_of_pos (by linarith : (0:ℝ) < 1 + S); linarith
  have h2 : 0 ≤ log (1 + S') := log_nonneg (by linarith)
  linarith

/-- Budget: d_k ≤ 2 S_k, S_k < 1/9600 für k = 1..4, B_UV ≤ 1/320 ⇒ 8d₁+4d₂+2d₃+d₄ + B_UV < 1/160
(Gewichte 8+4+2+1 = 15, also 30·S < 1/320). -/
theorem YM_TONN_entry_from_maps (d S : Fin 4 → ℝ) (BUV : ℝ) (hd : ∀ k, d k ≤ 2 * S k)
    (hS : ∀ k, S k < 1 / 9600) (hUV : BUV ≤ 1 / 320) :
    8 * d 0 + 4 * d 1 + 2 * d 2 + d 3 + BUV < 1 / 160 := by
  have := hd 0; have := hd 1; have := hd 2; have := hd 3
  have := hS 0; have := hS 1; have := hS 2; have := hS 3
  linarith

/-- Hinreichende Wärmespurbedingung je Karte (exakte Konstante log 9600 ≈ 9.1695184, strikt):
log(1+S(t₀)) + log 9600 < m(L₀−t₀) und Δ_n ≥ m ⇒ S(L₀) < 1/9600. -/
theorem YM_TONN_map_sufficient (Δ : ℕ → ℝ) {m L₀ t₀ : ℝ} (hm : 0 ≤ m) (hΔ : ∀ n, m ≤ Δ n)
    (ht : t₀ ≤ L₀) (hs : Summable (fun n => exp (-(t₀ * Δ n))))
    (hcond : log (1 + ∑' n, exp (-(t₀ * Δ n))) + log 9600 < m * (L₀ - t₀)) :
    ∑' n, exp (-(L₀ * Δ n)) < 1 / 9600 := by
  set S0 := ∑' n, exp (-(t₀ * Δ n))
  have hS0 : 0 ≤ S0 := tsum_nonneg fun n => (exp_pos _).le
  have h := YM_TONN_tail_gap Δ hm hΔ ht hs
  calc ∑' n, exp (-(L₀ * Δ n)) ≤ exp (-(m * (L₀ - t₀))) * S0 := h
    _ ≤ exp (-(m * (L₀ - t₀))) * (1 + S0) :=
        mul_le_mul_of_nonneg_left (by linarith) (exp_pos _).le
    _ = exp (log (1 + S0) - m * (L₀ - t₀)) := by
        rw [exp_sub, exp_log (by linarith), exp_neg]; field_simp
    _ < exp (-log 9600) := exp_lt_exp.mpr (by linarith)
    _ = 1 / 9600 := by rw [exp_neg, exp_log (by norm_num)]; norm_num

end YM001.YM_TONN_HeatTraceSplit

#print axioms YM001.YM_TONN_HeatTraceSplit.YM_TONN_tail_gap
#print axioms YM001.YM_TONN_HeatTraceSplit.YM_TONN_f_of_stability
#print axioms YM001.YM_TONN_HeatTraceSplit.YM_TONN_combined
#print axioms YM001.YM_TONN_HeatTraceSplit.YM_TONN_amgm3
#print axioms YM001.YM_TONN_HeatTraceSplit.YM_TONN_feasibility_necessary
#print axioms YM001.YM_TONN_HeatTraceSplit.YM_TONN_purity_defect_le
#print axioms YM001.YM_TONN_HeatTraceSplit.YM_TONN_entry_from_maps
#print axioms YM001.YM_TONN_HeatTraceSplit.YM_TONN_map_sufficient
