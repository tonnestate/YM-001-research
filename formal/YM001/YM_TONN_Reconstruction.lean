/-
YM_TONN_ formalization, YM-001 (renamed 2026-12-18; original module YM001.Reconstruction).
Research Author: Björn Tonn · AI-assisted Research: OpenAI ChatGPT and Anthropic Claude · Formal Verification: Lean 4
The prefix YM_TONN_ marks the declarations of this original YM-001 formalization by Björn Tonn. It does not claim
authorship of external mathematics cited in this file (e.g. Mathlib, Osterwalder–Seiler, Knabe, Bałaban, the
OpenAI construction X1); such results keep the attribution given in the file. Rename map: formal/YM_TONN_RENAME_MAP.md.
-/
/-
YM-001 formal layer (2026-12-04). Lean 4 + Mathlib (/opt/lean-mathlib, v4.35.0).
Unconditional, sorry-free formalisations of the loss-free reconstruction steps
(T084 §1 two-scale theorem, T087 §1 martingale key step and YM_TONN_recursion) and a
free-dispersion (Maxwell-type) negative control.
The principal IR gap for Yang–Mills is NOT proved here; see `IRGapObligation`.
-/
import Mathlib

open scoped RealInnerProductSpace

namespace YM001

/-! ## T084 §1: two-scale theorem -/

/-- Real core: from `m‖p‖² ≤ q` and `d‖r‖² ≤ q` get `(md/(m+d))(‖p‖²+‖r‖²) ≤ q`. -/
theorem YM_TONN_two_scale_real {q p2 r2 m d : ℝ} (hm : 0 < m) (hd : 0 < d)
    (hP : m * p2 ≤ q) (hQ : d * r2 ≤ q) :
    m * d / (m + d) * (p2 + r2) ≤ q := by
  have hmd : 0 < m + d := by linarith
  rw [div_mul_eq_mul_div, div_le_iff₀ hmd]
  nlinarith [mul_le_mul_of_nonneg_left hP hd.le, mul_le_mul_of_nonneg_left hQ hm.le]

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Two-scale theorem for an orthogonal splitting `f = p + r`, `⟪p, r⟫ = 0`.
`hIR` is implied by `s(p) := inf_{v ∈ Ran Q} q(p+v) ≥ m‖p‖²` (T084 §1). -/
theorem YM_TONN_two_scale (q : E → ℝ) {m d : ℝ} (hm : 0 < m) (hd : 0 < d)
    (p r : E) (horth : ⟪p, r⟫ = 0)
    (hIR : m * ‖p‖ ^ 2 ≤ q (p + r)) (hUV : d * ‖r‖ ^ 2 ≤ q (p + r)) :
    m * d / (m + d) * ‖p + r‖ ^ 2 ≤ q (p + r) := by
  have hpy : ‖p + r‖ ^ 2 = ‖p‖ ^ 2 + ‖r‖ ^ 2 := by
    simpa [sq] using norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero p r horth
  rw [hpy]
  exact YM_TONN_two_scale_real hm hd hIR hUV

/-! ## T087 §1: martingale key step and YM_TONN_recursion -/

/-- Key step: if `⟪g,h⟫ = ‖g‖²` (g = P_j h) and `⟪g, k⟫ ≤ ρ‖g‖‖h‖`
(k = K_j h, using `⟪g,K h⟫ = ⟪K g,h⟫` and `‖K g‖ ≤ ρ‖g‖`), then
`‖g‖ ≤ ‖h - k‖ + ρ‖h‖`, i.e. `‖g_j‖ ≤ √D_j + ρ√F_j`. -/
theorem YM_TONN_martingale_key (g h k : E) {ρ : ℝ} (hρ : 0 ≤ ρ)
    (hgh : ⟪g, h⟫ = ‖g‖ ^ 2) (hk : ⟪g, k⟫ ≤ ρ * ‖g‖ * ‖h‖) :
    ‖g‖ ≤ ‖h - k‖ + ρ * ‖h‖ := by
  have hsplit : ⟪g, h⟫ = ⟪g, h - k⟫ + ⟪g, k⟫ := by
    rw [inner_sub_right]; ring
  have hcs : ⟪g, h - k⟫ ≤ ‖g‖ * ‖h - k‖ := real_inner_le_norm g (h - k)
  have hmain : ‖g‖ * ‖g‖ ≤ ‖g‖ * (‖h - k‖ + ρ * ‖h‖) := by nlinarith
  rcases (norm_nonneg g).eq_or_lt with h0 | hpos
  · rw [← h0]; have := norm_nonneg (h - k)
    nlinarith [norm_nonneg h, mul_nonneg hρ (norm_nonneg h)]
  · exact le_of_mul_le_mul_left hmain hpos

/-- Recursion with doubling windows: `F₀ ≤ c`, `F_{n+1} ≤ γ F_n + c 2^{n+1}`,
`0 ≤ γ < 2`, `0 ≤ c` ⇒ `F_n ≤ c/(1-γ/2) · 2^n` (uniform in the number of scales). -/
theorem YM_TONN_doubling_recursion (F : ℕ → ℝ) {γ c : ℝ} (hγ0 : 0 ≤ γ) (hγ : γ < 2) (hc : 0 ≤ c)
    (h0 : F 0 ≤ c) (hs : ∀ n, F (n + 1) ≤ γ * F n + c * 2 ^ (n + 1)) :
    ∀ n, F n ≤ c / (1 - γ / 2) * 2 ^ n := by
  have hpos : 0 < 1 - γ / 2 := by linarith
  set A := c / (1 - γ / 2) with hA
  have hAc : A * (1 - γ / 2) = c := by rw [hA]; field_simp
  have hA0 : 0 ≤ A := div_nonneg hc hpos.le
  intro n
  induction n with
  | zero =>
    simp only [pow_zero, mul_one]
    nlinarith
  | succ n ih =>
    have h2 : (0 : ℝ) < 2 ^ n := by positivity
    calc F (n + 1) ≤ γ * F n + c * 2 ^ (n + 1) := hs n
      _ ≤ γ * (A * 2 ^ n) + c * 2 ^ (n + 1) := by gcongr
      _ = A * 2 ^ (n + 1) := by rw [pow_succ, ← hAc]; ring

/-! ## Negative control: free (abelian, massless) lattice dispersion has no uniform gap -/

/-- Lowest nonzero eigenvalue `4 sin²(π/L)` of the cycle Laplacian is below any `m > 0`
for some `L`: a uniform-in-volume gap statement fails for the free field. -/
theorem YM_TONN_free_dispersion_no_uniform_gap (m : ℝ) (hm : 0 < m) :
    ∃ L : ℕ, 0 < L ∧ 4 * Real.sin (Real.pi / L) ^ 2 < m := by
  obtain ⟨L, hL⟩ := exists_nat_gt (4 * Real.pi / m + Real.pi)
  have hpi := Real.pi_pos
  have hLpos : (0 : ℝ) < L := by
    have : 0 < 4 * Real.pi / m := by positivity
    linarith
  refine ⟨L, by exact_mod_cast hLpos, ?_⟩
  set x := Real.pi / L with hx
  have hx0 : 0 ≤ x := by positivity
  have hx1 : x ≤ 1 := by rw [hx, div_le_one hLpos]; have : 0 < 4 * Real.pi / m := by positivity
                         linarith
  have hsin0 : 0 ≤ Real.sin x :=
    Real.sin_nonneg_of_nonneg_of_le_pi hx0 (by linarith [Real.pi_gt_three])
  have hsinx : Real.sin x ≤ x := Real.sin_le hx0
  have hsq : Real.sin x ^ 2 ≤ x := by nlinarith
  have hxm : 4 * x < m := by
    rw [hx, mul_div_assoc', div_lt_iff₀ hLpos]
    have : 4 * Real.pi / m < L := by linarith
    rw [div_lt_iff₀ hm] at this; linarith
  linarith

/-! ## Principal obligation (OPEN, stated, not assumed) -/

/-- Abstract shape of the IR gap obligation for a family of energy forms `q a L`
on spaces with vacuum `Ω a L`: one `m > 0` for all lattice spacings and volumes.
This is a *definition* (a proposition), never an axiom or hypothesis of any theorem here.
The concrete Kogut–Susskind Hamiltonian is not formalised (Mathlib lacks the
Laplace–Beltrami operator / Peter–Weyl on SU(2)); see formal/OBLIGATIONS.md. -/
def UniformGap {ι κ : Type*} (H : ι → κ → Type*)
    [∀ a L, NormedAddCommGroup (H a L)] [∀ a L, InnerProductSpace ℝ (H a L)]
    (q : ∀ a L, H a L → ℝ) (Ω : ∀ a L, H a L) : Prop :=
  ∃ m > 0, ∀ a L (ψ : H a L), ⟪ψ, Ω a L⟫ = 0 → m * ‖ψ‖ ^ 2 ≤ q a L ψ

/-! ## T083 Prop 4.1: kernel constraint for IR comparison operators -/

/-- Form version: `q_IR = q_ref + r`, `r ≥ -η q_ref` with `η < 1`, `q_ref ≥ 0`.
If the exact IR vacuum has `q_IR Ω = 0`, then `q_ref Ω = 0`: a reference operator
must annihilate the exact IR vacuum. -/
theorem YM_TONN_kernel_constraint {X : Type*} (qIR qref r : X → ℝ) {η : ℝ} (hη : η < 1)
    (hsum : ∀ x, qIR x = qref x + r x) (hdom : ∀ x, -η * qref x ≤ r x)
    (hpos : ∀ x, 0 ≤ qref x) (Ω : X) (hΩ : qIR Ω = 0) : qref Ω = 0 := by
  have h1 := hsum Ω; have h2 := hdom Ω; have h3 := hpos Ω
  nlinarith

end YM001

#print axioms YM001.YM_TONN_two_scale
#print axioms YM001.YM_TONN_martingale_key
#print axioms YM001.YM_TONN_doubling_recursion
#print axioms YM001.YM_TONN_free_dispersion_no_uniform_gap
#print axioms YM001.YM_TONN_kernel_constraint
