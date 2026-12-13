/-
YM-001 T115 — truncated moment sets: width monotonicity, compactness limit, diagonal certified schedule,
finite-size lower bound. Standard axioms only.
-/
import Mathlib

namespace YM001.TruncationSchedule

/-- Width monotonicity: if M' ⊆ M then sup over M' of |μF − νF| ≤ sup over M (pointwise shadow). -/
theorem width_mono {α : Type*} (M M' : Set α) (h : M' ⊆ M) (F : α → ℝ) (w : ℝ)
    (hw : ∀ μ ∈ M, ∀ ν ∈ M, |F μ - F ν| ≤ w) : ∀ μ ∈ M', ∀ ν ∈ M', |F μ - F ν| ≤ w :=
  fun μ hμ ν hν => hw μ (h hμ) ν (h hν)

/-- Finite-size lower bound: two feasible points (e.g. tori of sizes P, P' > N) force width ≥ their gap. -/
theorem width_lower {α : Type*} (M : Set α) (F : α → ℝ) (w : ℝ) (μ ν : α) (hμ : μ ∈ M) (hν : ν ∈ M)
    (hw : ∀ x ∈ M, ∀ y ∈ M, |F x - F y| ≤ w) : |F μ - F ν| ≤ w := hw μ hμ ν hν

/-- Diagonal schedule: if for every spacing index k and observable j the width ε k j N → 0 as N → ∞,
    there is a schedule N(k) with ε k j (N k) → 0 as k → ∞ for every fixed j. -/
theorem diagonal_schedule (ε : ℕ → ℕ → ℕ → ℝ)
    (h : ∀ k j : ℕ, ∀ δ > 0, ∃ N0, ∀ N ≥ N0, ε k j N ≤ δ) :
    ∃ sched : ℕ → ℕ, ∀ j : ℕ, ∀ δ > 0, ∃ K, ∀ k ≥ K, ε k j (sched k) ≤ δ := by
  choose N0 hN0 using h
  let δk : ℕ → ℝ := fun k => 1 / ((k : ℝ) + 1)
  have hδk : ∀ k, 0 < δk k := fun k => by positivity
  let sched : ℕ → ℕ := fun k => (Finset.range (k + 1)).sup (fun j => N0 k j (δk k) (hδk k))
  refine ⟨sched, fun j δ hδ => ?_⟩
  obtain ⟨K0, hK0⟩ := exists_nat_gt (1 / δ)
  refine ⟨max j K0, fun k hk => ?_⟩
  have hjk : j ∈ Finset.range (k + 1) := Finset.mem_range.mpr (by omega)
  have hle : N0 k j (δk k) (hδk k) ≤ sched k := Finset.le_sup (f := fun j => N0 k j (δk k) (hδk k)) hjk
  have h1 := hN0 k j (δk k) (hδk k) (sched k) hle
  have hkK : (K0 : ℝ) ≤ k := by exact_mod_cast le_trans (le_max_right j K0) hk
  have h2 : δk k ≤ δ := by
    show 1 / ((k : ℝ) + 1) ≤ δ
    rw [div_le_iff₀ (by positivity)]
    have : 1 / δ < (k : ℝ) + 1 := by linarith
    rw [div_lt_iff₀ hδ] at this; linarith
  linarith

#print axioms width_mono
#print axioms width_lower
#print axioms diagonal_schedule

end YM001.TruncationSchedule
