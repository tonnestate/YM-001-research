/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.EntrySpectral).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
EntrySpectral — Rückwärtsschritt unmittelbar vor T1: Stufe-0-Eintritt ⟸ Spektralunterdrückung,
ohne hmatch und ohne D265-Referenzmaß (2026-12-18).

Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude ·
Formal Verification: Lean 4

`lam` = Eigenwerte des positiven Transferoperators einer der vier Boxformen (D91), `lam 0` maximal.
`d = 2 log Σλ^ℓ − log Σλ^{2ℓ}` ist der Reinheitsfaktor, `A = Σ_{n≥1}(λ_n/λ_0)^ℓ` das Anregungsgewicht.
* `YM_TONN_purity_le_two_log`: d ≤ 2 log(1+A)  (neu; obere Schranke, bisher nicht formalisiert).
* `YM_TONN_purity_two_sided`: log(1+A) ≤ d ≤ 2 log(1+A)  (untere = `YM_TONN_Continuum.YM_TONN_zperp_le`).
* `YM_TONN_entry_of_spectral`: alle A_k ≤ 1/10000 und B_UV ≤ 1/320 ⇒ D₀ + B_UV < 1/160
  (dritter Eintrittsweg neben `YM_TONN_TheoremAChain.YM_TONN_entry_M1` / `YM_TONN_entry_D271`; braucht kein hmatch).
* `YM_TONN_entry_forces_spectral`: D₀ ≤ 1/160 ⇒ A₁ ≤ 1/1279 (notwendig; Abstand zur hinreichenden Schranke < Faktor 8).
-/
import Mathlib
import YM001.YM_TONN_Continuum

open Real

namespace YM001.YM_TONN_EntrySpectral

theorem YM_TONN_split_sum (lam : ℕ → ℝ) (ℓ : ℕ) (h0 : 0 < lam 0)
    (hs1 : Summable (fun n => lam n ^ ℓ)) :
    ∑' n, lam n ^ ℓ = lam 0 ^ ℓ * (1 + ∑' n, (lam (n + 1) / lam 0) ^ ℓ) := by
  have hsplit := hs1.tsum_eq_zero_add
  have hp : lam 0 ^ ℓ ≠ 0 := (pow_pos h0 ℓ).ne'
  have hA : ∑' n, (lam (n + 1) / lam 0) ^ ℓ = (∑' n, lam (n + 1) ^ ℓ) / lam 0 ^ ℓ := by
    simp_rw [div_pow]; exact tsum_div_const
  rw [hsplit, hA, mul_add, mul_one, mul_div_cancel₀ _ hp]

/-- **Obere Schranke:** d ≤ 2 log(1 + A). -/
theorem YM_TONN_purity_le_two_log (lam : ℕ → ℝ) (ℓ : ℕ)
    (hnn : ∀ n, 0 ≤ lam n) (h0 : 0 < lam 0)
    (hs1 : Summable (fun n => lam n ^ ℓ)) (hs2 : Summable (fun n => lam n ^ (2 * ℓ))) :
    2 * log (∑' n, lam n ^ ℓ) - log (∑' n, lam n ^ (2 * ℓ)) ≤
      2 * log (1 + ∑' n, (lam (n + 1) / lam 0) ^ ℓ) := by
  set A := ∑' n, (lam (n + 1) / lam 0) ^ ℓ
  have hA : 0 ≤ A := tsum_nonneg fun n => pow_nonneg (div_nonneg (hnn _) h0.le) ℓ
  have hS1 := YM_TONN_split_sum lam ℓ h0 hs1
  have hp : 0 < lam 0 ^ ℓ := pow_pos h0 ℓ
  have hS2 : lam 0 ^ (2 * ℓ) ≤ ∑' n, lam n ^ (2 * ℓ) :=
    hs2.le_tsum 0 (fun j _ => pow_nonneg (hnn j) _)
  have hlog2 : log (lam 0 ^ (2 * ℓ)) ≤ log (∑' n, lam n ^ (2 * ℓ)) :=
    log_le_log (pow_pos h0 _) hS2
  have e1 : log (∑' n, lam n ^ ℓ) = log (lam 0 ^ ℓ) + log (1 + A) := by
    rw [hS1, log_mul hp.ne' (by linarith)]
  have e2 : log (lam 0 ^ (2 * ℓ)) = 2 * log (lam 0 ^ ℓ) := by
    rw [pow_mul', log_pow]; push_cast; ring
  linarith

/-- **Zweiseitig:** log(1+A) ≤ d ≤ 2 log(1+A). -/
theorem YM_TONN_purity_two_sided (lam : ℕ → ℝ) (ℓ : ℕ)
    (hnn : ∀ n, 0 ≤ lam n) (hmax : ∀ n, lam n ≤ lam 0) (h0 : 0 < lam 0)
    (hs1 : Summable (fun n => lam n ^ ℓ)) (hs2 : Summable (fun n => lam n ^ (2 * ℓ))) :
    log (1 + ∑' n, (lam (n + 1) / lam 0) ^ ℓ) ≤
        2 * log (∑' n, lam n ^ ℓ) - log (∑' n, lam n ^ (2 * ℓ)) ∧
      2 * log (∑' n, lam n ^ ℓ) - log (∑' n, lam n ^ (2 * ℓ)) ≤
        2 * log (1 + ∑' n, (lam (n + 1) / lam 0) ^ ℓ) := by
  refine ⟨?_, YM_TONN_purity_le_two_log lam ℓ hnn h0 hs1 hs2⟩
  have hz := YM001.YM_TONN_Continuum.YM_TONN_zperp_le lam ℓ hnn hmax h0 hs1 hs2
  have hA : 0 ≤ ∑' n, (lam (n + 1) / lam 0) ^ ℓ :=
    tsum_nonneg fun n => pow_nonneg (div_nonneg (hnn _) h0.le) ℓ
  rw [log_le_iff_le_exp (by linarith)]
  linarith

/-- **Hinreichender Eintritt (ohne hmatch).** -/
theorem YM_TONN_entry_of_spectral (d1 d2 d3 d4 A1 A2 A3 A4 BUV : ℝ)
    (h1 : d1 ≤ 2 * log (1 + A1)) (h2 : d2 ≤ 2 * log (1 + A2))
    (h3 : d3 ≤ 2 * log (1 + A3)) (h4 : d4 ≤ 2 * log (1 + A4))
    (a1 : 0 ≤ A1) (a2 : 0 ≤ A2) (a3 : 0 ≤ A3) (a4 : 0 ≤ A4)
    (b1 : A1 ≤ 1 / 10000) (b2 : A2 ≤ 1 / 10000) (b3 : A3 ≤ 1 / 10000) (b4 : A4 ≤ 1 / 10000)
    (hUV : BUV ≤ 1 / 320) :
    8 * d1 + 4 * d2 + 2 * d3 + d4 + BUV < 1 / 160 := by
  have l : ∀ x : ℝ, 0 ≤ x → log (1 + x) ≤ x := fun x hx => by
    have := log_le_sub_one_of_pos (show (0:ℝ) < 1 + x by linarith); linarith
  have := l A1 a1; have := l A2 a2; have := l A3 a3; have := l A4 a4
  nlinarith

/-- **Notwendig:** D₀ ≤ 1/160 (mit d_k ≥ 0, d₁ ≥ log(1+A₁)) ⇒ A₁ ≤ 1/1279. -/
theorem YM_TONN_entry_forces_spectral (d1 d2 d3 d4 A1 : ℝ) (hA : 0 ≤ A1)
    (h1 : log (1 + A1) ≤ d1) (h2 : 0 ≤ d2) (h3 : 0 ≤ d3) (h4 : 0 ≤ d4)
    (hD : 8 * d1 + 4 * d2 + 2 * d3 + d4 ≤ 1 / 160) : A1 ≤ 1 / 1279 := by
  have hlog : log (1 + A1) ≤ 1 / 1280 := by linarith
  have hpos : 0 < 1 + A1 := by linarith
  have hle : 1 + A1 ≤ exp (1 / 1280) := by
    rw [← exp_log hpos]; exact exp_le_exp.mpr hlog
  have h := add_one_le_exp (-(1 / 1280 : ℝ))
  have he : exp (-(1 / 1280 : ℝ)) * exp (1 / 1280) = 1 := by rw [← exp_add]; simp
  have hp := exp_pos (1 / 1280 : ℝ)
  have : exp (1 / 1280 : ℝ) ≤ 1280 / 1279 := by nlinarith
  linarith

end YM001.YM_TONN_EntrySpectral

#print axioms YM001.YM_TONN_EntrySpectral.YM_TONN_purity_le_two_log
#print axioms YM001.YM_TONN_EntrySpectral.YM_TONN_purity_two_sided
#print axioms YM001.YM_TONN_EntrySpectral.YM_TONN_entry_of_spectral
#print axioms YM001.YM_TONN_EntrySpectral.YM_TONN_entry_forces_spectral
