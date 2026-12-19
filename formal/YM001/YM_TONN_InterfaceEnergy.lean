/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.InterfaceEnergy).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 D301 — Grenzflächenenergie: O-1 ⇒ L₀·ΔE₀ ≤ D₄ (notwendig); nicht hinreichend (D300).

- Research Author: Björn Tonn
- AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
- Formal Verification: Lean 4

Karte i (Zeit L), Querschnitte C und 2ⱼC:
  Z(R)   = −L·E₀  + log(1+S),    Z(2ⱼR) = −L·E₀₂ + log(1+S₂),
  d₁ = dⱼ(R) = 2Z(R) − Z(2ⱼR),   log(1+S₂) ≤ d₂ (Reinheitsauslesung `YM_TONN_zperp_le` der zweiten Karte).
Dann L·(E₀₂ − 2E₀) ≤ d₁ + d₂ ≤ 8d₁ + 4d₂ + 2d₃ + d₄.
-/
import Mathlib

open Real

namespace YM001.YM_TONN_InterfaceEnergy

theorem YM_TONN_interface_le_defect (L E0 E02 S S2 ZR Z2R d1 d2 d3 d4 : ℝ) (hS : 0 ≤ S)
    (h1 : ZR = -(L * E0) + log (1 + S)) (h2 : Z2R = -(L * E02) + log (1 + S2))
    (hd1 : d1 = 2 * ZR - Z2R) (hread : log (1 + S2) ≤ d2)
    (hd1n : 0 ≤ d1) (hd2n : 0 ≤ d2) (hd3 : 0 ≤ d3) (hd4 : 0 ≤ d4) :
    L * (E02 - 2 * E0) ≤ 8 * d1 + 4 * d2 + 2 * d3 + d4 := by
  have hl : 0 ≤ log (1 + S) := log_nonneg (by linarith)
  subst h1 h2
  nlinarith

/-- Mit O-1 (D₄ + B_UV < 1/160, B_UV ≥ 0): L·ΔE₀ < 1/160. -/
theorem YM_TONN_entry_forces_interface (L E0 E02 S S2 ZR Z2R d1 d2 d3 d4 BUV : ℝ) (hS : 0 ≤ S)
    (h1 : ZR = -(L * E0) + log (1 + S)) (h2 : Z2R = -(L * E02) + log (1 + S2))
    (hd1 : d1 = 2 * ZR - Z2R) (hread : log (1 + S2) ≤ d2)
    (hd1n : 0 ≤ d1) (hd2n : 0 ≤ d2) (hd3 : 0 ≤ d3) (hd4 : 0 ≤ d4) (hB : 0 ≤ BUV)
    (hO1 : 8 * d1 + 4 * d2 + 2 * d3 + d4 + BUV < 1 / 160) :
    L * (E02 - 2 * E0) < 1 / 160 := by
  have := YM_TONN_interface_le_defect L E0 E02 S S2 ZR Z2R d1 d2 d3 d4 hS h1 h2 hd1 hread hd1n hd2n hd3 hd4
  linarith

end YM001.YM_TONN_InterfaceEnergy

#print axioms YM001.YM_TONN_InterfaceEnergy.YM_TONN_interface_le_defect
#print axioms YM001.YM_TONN_InterfaceEnergy.YM_TONN_entry_forces_interface
