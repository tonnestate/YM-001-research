/-
YM-001 — Twisted lattice cohomology: H⁰ = H¹ = 0 for every lattice size.
Research Author: Björn Tonn / AI-assisted Research: OpenAI ChatGPT and Anthropic Claude / Formal Verification: Lean 4

Model: cochains on the universal cover `ℤ⁴`, quasi-periodic with characters `ε μ` (`f (x + L e_μ) = ε μ f x`).
This is the lattice de Rham complex of the 4-torus of side `L` with coefficients in one line of the adjoint bundle
at a twisted flat connection. At the SU(N) twist eater, `ad` splits into `N² − 1` such lines, and each line has
some `ε μ₀ ≠ 1` (SU(2): `Ad P₀ = diag(1,−1,−1)`, `Ad P₁ = diag(−1,1,−1)`).

Contracting homotopy (summation along `μ₀`):
* `YM_TONN_twisted_H1_zero`: every closed quasi-periodic 1-cochain is `d` of a quasi-periodic 0-cochain;
* `YM_TONN_twisted_H0_zero`: the only quasi-periodic 0-cocycle is `0`.
Both hold for every `L`. The Rust check (`solver/ym_twist_hessian.rs`, L = 2, 3) is a consistency check of this.
-/
import YM001.YM_TONN_CrossingE2

open Finset

namespace YM001.YM_TONN_TwistCohomology

variable {𝕜 : Type*} [Field 𝕜]

/-- Points of the cover `ℤ⁴`. -/
abbrev Pt := Fin 4 → ℤ

/-- Unit vector in direction `μ`. -/
def e (μ : Fin 4) : Pt := Pi.single μ 1

/-- Quasi-periodicity with characters `ε` and period `L`. -/
def QP (ε : Fin 4 → 𝕜) (L : ℕ) (f : Pt → 𝕜) : Prop :=
  ∀ μ x, f (x + (L : ℤ) • e μ) = ε μ * f x

/-- Lattice differential on 0-cochains. -/
def d0 (ξ : Pt → 𝕜) : Fin 4 → Pt → 𝕜 := fun μ x => ξ (x + e μ) - ξ x

/-- Closedness of a 1-cochain (lattice `d¹ω = 0`, plaquette by plaquette). -/
def Closed (ω : Fin 4 → Pt → 𝕜) : Prop :=
  ∀ μ ν x, ω ν (x + e μ) - ω ν x = ω μ (x + e ν) - ω μ x

/-- The contracting homotopy along direction `μ₀`. -/
noncomputable def hom (ε : Fin 4 → 𝕜) (L : ℕ) (μ₀ : Fin 4) (ω : Fin 4 → Pt → 𝕜) : Pt → 𝕜 :=
  fun x => (ε μ₀ - 1)⁻¹ * ∑ k ∈ range L, ω μ₀ (x + (k : ℤ) • e μ₀)

/-- **H¹ = 0 for every lattice size.** -/
theorem YM_TONN_twisted_H1_zero (ε : Fin 4 → 𝕜) (L : ℕ) (ω : Fin 4 → Pt → 𝕜)
    (hω : ∀ ν, QP ε L (ω ν)) (hc : Closed ω) (μ₀ : Fin 4) (hε : ε μ₀ ≠ 1) :
    QP ε L (hom ε L μ₀ ω) ∧ d0 (hom ε L μ₀ ω) = ω := by
  have hne : ε μ₀ - 1 ≠ 0 := sub_ne_zero.2 hε
  refine ⟨fun ν x => ?_, ?_⟩
  · simp only [hom]
    have hs : ∑ k ∈ range L, ω μ₀ (x + (L : ℤ) • e ν + (k : ℤ) • e μ₀) =
        ε ν * ∑ k ∈ range L, ω μ₀ (x + (k : ℤ) • e μ₀) := by
      rw [mul_sum]; refine sum_congr rfl fun k _ => ?_
      rw [add_right_comm, hω μ₀ ν]
    rw [hs]; ring
  · funext ν x
    simp only [d0, hom]
    rw [← mul_sub, ← sum_sub_distrib]
    have hstep : ∀ k : ℕ, ω μ₀ (x + e ν + (k : ℤ) • e μ₀) - ω μ₀ (x + (k : ℤ) • e μ₀) =
        ω ν (x + ((k + 1 : ℕ) : ℤ) • e μ₀) - ω ν (x + (k : ℤ) • e μ₀) := by
      intro k
      have h := hc μ₀ ν (x + (k : ℤ) • e μ₀)
      rw [add_right_comm x (e ν)]
      rw [← h]
      congr 2
      push_cast; rw [add_smul, one_smul, add_assoc]
    rw [sum_congr rfl fun k _ => hstep k,
      sum_range_sub (fun k : ℕ => ω ν (x + (k : ℤ) • e μ₀)) L]
    simp only [Nat.cast_zero, zero_smul, add_zero]
    rw [hω ν μ₀ x, ← sub_one_mul, ← mul_assoc, inv_mul_cancel₀ hne, one_mul]

/-- **H⁰ = 0.** A quasi-periodic 0-cochain with `d0 ξ = 0` vanishes when some character differs from `1`. -/
theorem YM_TONN_twisted_H0_zero (ε : Fin 4 → 𝕜) (L : ℕ) (ξ : Pt → 𝕜) (hξ : QP ε L ξ)
    (hd : d0 ξ = 0) (μ₀ : Fin 4) (hε : ε μ₀ ≠ 1) : ξ = 0 := by
  have hinv : ∀ (n : ℕ) x, ξ (x + (n : ℤ) • e μ₀) = ξ x := by
    intro n; induction n with
    | zero => intro x; simp
    | succ n ih =>
      intro x
      have h := congrFun (congrFun hd μ₀) (x + (n : ℤ) • e μ₀)
      simp only [d0, Pi.zero_apply, sub_eq_zero] at h
      rw [← ih x, ← h]; congr 1; push_cast; rw [add_smul, one_smul, add_assoc]
  funext x
  have h1 := hξ μ₀ x
  rw [hinv L x] at h1
  have : (ε μ₀ - 1) * ξ x = 0 := by rw [sub_mul, ← h1]; ring
  simpa [sub_ne_zero.2 hε] using this

end YM001.YM_TONN_TwistCohomology
