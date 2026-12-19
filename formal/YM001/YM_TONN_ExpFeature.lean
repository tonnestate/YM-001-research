/-
Research Author: Björn Tonn
AI-assisted Research: OpenAI ChatGPT and Anthropic Claude
Formal Verification: Lean 4

# Feature expansion of the Wilson weight `exp(β ⟨p, q⟩)`

For `β ≥ 0` and `p q : Fin m → ℝ`:
`exp (β Σ_j p_j q_j) = Σ_{(n, i)} φ_{n,i}(p) φ_{n,i}(q)`, `φ_{n,i}(p) = √(βⁿ/n!) Π_k p_{i k}`,
the index running over `Σ n, Fin n → Fin m`; absolutely convergent, with
`|φ_{n,i}(p)| ≤ √(βⁿ/n!) Rⁿ` when `|p_j| ≤ R`, and `Σ (√(βⁿ/n!) Rⁿ)² = exp(β m R²) < ∞`.
This is the positive-definite (Schur/exponential) form of the Wilson transfer weight used in D20,
without Peter–Weyl. No `sorry`, no axioms.
-/
import Mathlib

open Real Finset

namespace YM001.YM_TONN_ExpFeature

variable {m : ℕ}

/-- Feature index. -/
abbrev Idx (m : ℕ) := Σ n : ℕ, Fin n → Fin m

/-- Coefficient `βⁿ / n!`. -/
noncomputable def cf (β : ℝ) (n : ℕ) : ℝ := β ^ n / n.factorial

lemma cf_nonneg {β : ℝ} (hβ : 0 ≤ β) (n : ℕ) : 0 ≤ cf β n := by unfold cf; positivity

/-- The feature `φ_{n,i}(p) = √(βⁿ/n!) Π_k p_{i k}`. -/
noncomputable def feat (β : ℝ) (a : Idx m) (p : Fin m → ℝ) : ℝ :=
  √(cf β a.1) * ∏ k, p (a.2 k)

/-- Its bound. -/
noncomputable def featB (β R : ℝ) (a : Idx m) : ℝ := √(cf β a.1) * R ^ a.1

lemma abs_feat_le {β R : ℝ} (hR : 0 ≤ R) (a : Idx m) {p : Fin m → ℝ} (hp : ∀ j, |p j| ≤ R) :
    |feat β a p| ≤ featB β R a := by
  unfold feat featB
  rw [abs_mul, abs_of_nonneg (Real.sqrt_nonneg _), Finset.abs_prod]
  refine mul_le_mul_of_nonneg_left ?_ (Real.sqrt_nonneg _)
  calc ∏ k, |p (a.2 k)| ≤ ∏ _k : Fin a.1, R :=
        Finset.prod_le_prod₀ (fun _ _ => abs_nonneg _) fun k _ => hp _
    _ = R ^ a.1 := by simp

lemma feat_mul (β : ℝ) (hβ : 0 ≤ β) (a : Idx m) (p q : Fin m → ℝ) :
    feat β a p * feat β a q = cf β a.1 * ∏ k, (p (a.2 k) * q (a.2 k)) := by
  unfold feat
  rw [Finset.prod_mul_distrib]
  have := Real.mul_self_sqrt (cf_nonneg hβ a.1)
  calc _ = (√(cf β a.1) * √(cf β a.1)) * ((∏ k, p (a.2 k)) * ∏ k, q (a.2 k)) := by ring
    _ = _ := by rw [this]

/-- Inner sums over `i : Fin n → Fin m` are powers of the inner product. -/
lemma sum_idx (n : ℕ) (f : Fin m → ℝ) : ∑ i : Fin n → Fin m, ∏ k, f (i k) = (∑ j, f j) ^ n := by
  rw [show (∑ j, f j) ^ n = ∏ _k : Fin n, ∑ j, f j by simp, Finset.prod_univ_sum]
  simp

/-- Summability of a nonnegative family over `Idx m` reduces to its fibrewise finite sums. -/
lemma hasSum_idx {g : Idx m → ℝ} {s : ℕ → ℝ} {S : ℝ} (hg : ∀ a, 0 ≤ g a)
    (hfib : ∀ n, ∑ i : Fin n → Fin m, g ⟨n, i⟩ = s n) (hs : HasSum s S) : HasSum g S := by
  have hsum : Summable g := by
    refine (summable_sigma_of_nonneg hg).2 ⟨fun n => (hasSum_fintype _).summable, ?_⟩
    refine hs.summable.congr fun n => ?_
    rw [tsum_fintype, hfib]
  have := hsum.hasSum.sigma fun n => (hasSum_fintype fun i : Fin n → Fin m => g ⟨n, i⟩)
  simp only [hfib] at this
  rw [hs.unique this]; exact hsum.hasSum

lemma hasSum_featB_sq {β R : ℝ} (hβ : 0 ≤ β) :
    HasSum (fun a : Idx m => featB β R a ^ 2) (exp (β * m * R ^ 2)) := by
  refine hasSum_idx (fun a => sq_nonneg _) (s := fun n => (β * m * R ^ 2) ^ n / n.factorial)
    (fun n => ?_) ?_
  · simp only [featB, mul_pow]
    rw [Real.sq_sqrt (cf_nonneg hβ _)]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fun, Fintype.card_fin,
      nsmul_eq_mul, cf]
    push_cast; ring
  · rw [Real.exp_eq_exp_ℝ]; exact NormedSpace.expSeries_div_hasSum_exp _

/-- **Feature expansion of the exponential weight.** -/
theorem hasSum_feat (β : ℝ) (hβ : 0 ≤ β) (p q : Fin m → ℝ) :
    HasSum (fun a : Idx m => feat β a p * feat β a q) (exp (β * ∑ j, p j * q j)) := by
  set R := max (∑ j, |p j|) (∑ j, |q j|) with hRdef
  -- absolute summability
  have hR : 0 ≤ R := le_max_of_le_left (Finset.sum_nonneg fun j _ => abs_nonneg _)
  have hpR : ∀ j, |p j| ≤ R := fun j => le_max_of_le_left
    (Finset.single_le_sum (fun j _ => abs_nonneg (p j)) (Finset.mem_univ j))
  have hqR : ∀ j, |q j| ≤ R := fun j => le_max_of_le_right
    (Finset.single_le_sum (fun j _ => abs_nonneg (q j)) (Finset.mem_univ j))
  have habs : Summable fun a : Idx m => |feat β a p * feat β a q| := by
    refine Summable.of_nonneg_of_le (fun _ => abs_nonneg _) (fun a => ?_)
      (hasSum_featB_sq (R := R) (m := m) hβ).summable
    rw [abs_mul, sq]
    exact mul_le_mul (abs_feat_le hR a hpR) (abs_feat_le hR a hqR) (abs_nonneg _)
      ((abs_nonneg _).trans (abs_feat_le hR a hpR))
  have hs := habs.of_abs.hasSum
  have hsig := hs.sigma fun n => hasSum_fintype fun i : Fin n → Fin m => feat β ⟨n, i⟩ p *
    feat β ⟨n, i⟩ q
  have hfib : ∀ n, ∑ i : Fin n → Fin m, feat β ⟨n, i⟩ p * feat β ⟨n, i⟩ q =
      (β * ∑ j, p j * q j) ^ n / n.factorial := fun n => by
    simp only [feat_mul β hβ, ← Finset.mul_sum]
    rw [sum_idx n (fun j => p j * q j), cf, mul_pow]; ring
  simp only [hfib] at hsig
  have hexp : HasSum (fun n : ℕ => (β * ∑ j, p j * q j) ^ n / n.factorial)
      (exp (β * ∑ j, p j * q j)) := by
    rw [Real.exp_eq_exp_ℝ]; exact NormedSpace.expSeries_div_hasSum_exp _
  rw [hexp.unique hsig]; exact hs

end YM001.YM_TONN_ExpFeature
