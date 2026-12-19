/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.SparseCertificateLocality).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 T117 — sparse (OMP-type) Schwinger–Dyson certificates: locality orthogonality, residual lower bound
by the conditional-expectation influence χ_F(Q), rate-to-mixing transfer. Standard axioms only.
-/
import Mathlib

namespace YM001.YM_TONN_SparseCertificateLocality

open Finset

/-- Dirichlet-form orthogonality: if for every link e either ∇_e B = 0 or ∇_e h = 0, then Σ_e ∇_eB·∇_eh = 0,
    hence ⟨ℒB, h⟩_μ = −Σ_e E[∇_eB·∇_eh] = 0. -/
theorem YM_TONN_disjoint_dirichlet {ι : Type*} (s : Finset ι) (gB gh : ι → ℝ)
    (h : ∀ e ∈ s, gB e = 0 ∨ gh e = 0) : ∑ e ∈ s, gB e * gh e = 0 :=
  sum_eq_zero fun e he => by rcases h e he with h0 | h0 <;> simp [h0]

/-- Residual lower bound: if ⟨g, h⟩ = 0 then ‖f − g‖·‖h‖ ≥ ⟨f, h⟩. With h = E[F|U_{Qᶜ}] − μF this gives
    ‖R‖_μ ≥ χ_F(Q). -/
theorem YM_TONN_residual_lower {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (f g h : E)
    (hg : inner ℝ g h = 0) : inner ℝ f h ≤ ‖f - g‖ * ‖h‖ := by
  have e : inner ℝ f h = inner ℝ (f - g) h := by rw [inner_sub_left, hg, sub_zero]
  rw [e]; exact real_inner_le_norm _ _

/-- Rate-to-mixing transfer: ‖R_k‖ ≤ C e^{−c k^ν} and ‖R_k‖ ≥ χ(k) give χ(k) ≤ C e^{−c k^ν}. -/
theorem YM_TONN_rate_to_mixing (χ R C c ν k : ℝ) (h1 : R ≤ C * Real.exp (-(c * k ^ ν))) (h2 : χ ≤ R) :
    χ ≤ C * Real.exp (-(c * k ^ ν)) := le_trans h2 h1

/-- Stretched exponent in physical radius: k = R⁴/s ⇒ k^ν = R^{4ν}/s^ν (R, s > 0). -/
theorem YM_TONN_radius_exponent (R s ν : ℝ) (hR : 0 < R) (hs : 0 < s) :
    (R ^ 4 / s) ^ ν = R ^ (4 * ν) / s ^ ν := by
  rw [Real.div_rpow (by positivity) hs.le, ← Real.rpow_natCast, ← Real.rpow_mul hR.le]; norm_num

#print axioms YM_TONN_disjoint_dirichlet
#print axioms YM_TONN_residual_lower
#print axioms YM_TONN_rate_to_mixing
#print axioms YM_TONN_radius_exponent

end YM001.YM_TONN_SparseCertificateLocality
