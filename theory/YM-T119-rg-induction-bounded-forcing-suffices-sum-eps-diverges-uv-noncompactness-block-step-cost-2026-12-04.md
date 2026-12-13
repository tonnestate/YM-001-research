# YM-T119 — Renormalization induction: bounded forcing suffices, Σε_k = ∞ under one-loop generation, UV non-compactness, block-step cost

Date: 2026-12-04.

Task (owner):
- S_{k+1}(V) = −log∫e^{−S_k}K_k dU, i.e. a certified RG in Rust;
- ‖R_{k+1}‖ ≤ α_k‖R_k‖ + ε_k with Σε_k < ∞;
- brute force, and an inductive certificate for arbitrarily many steps.

T079–T118 are kept unchanged.

Lean: `formal/YM001/RGInduction.lean`. Theorems: recursion_bound, harmonic_not_summable, step_pos. All 3 compile with standard axioms
only.

## 1. The correct inductive form (BEWIESEN)

**Lemma 1.1.** If R_{k+1} ≤ αR_k + E with 0 ≤ α < 1, then R_k ≤ α^kR₀ + E/(1−α) for all k (Lean `recursion_bound`).

An induction over arbitrarily many steps therefore needs only **sup_k ε_k < ∞** together with α̅ = sup α_k < 1. Summability is not
needed. The residual R_k contains the induced interactions; they are tracked, not discarded.

**Prop 1.2 (the demand Σε_k < ∞ is false in the UV; BEDINGT on one-loop generation).**
- In the UV regime the newly generated irrelevant (induced) interactions satisfy ε_k ≥ c·g_k². This is standard perturbation theory
  (Symanzik coefficients O(g²)) and is BEDINGT.
- With one-loop running, g_k² ≍ 1/(2b₀ ln b·(k₀ + k)).
- Hence Σ_kε_k ≥ c′Σ1/(k₀ + k) = ∞ (Lean `harmonic_not_summable`). Along the trajectory, the partial sum grows like log(number of UV
  steps) ~ log log(1/a).
- This is harmless by Lemma 1.1. The boxed demand should be replaced by sup ε_k < ∞.

## 2. UV non-compactness: no purely computational induction (BEWIESEN)

- One-loop step size for SU(2), b = 2: Δβ = 11 ln2/(3π²) ≈ 0.2575 > 0 (Lean `step_pos`).
- The trajectory starts at β(a) → ∞. Reaching any fixed crossover value β₁ takes k_UV(a) ≈ (β(a) − β₁)/Δβ → ∞ steps, through a
  **non-compact** parameter region [β₁, ∞).
- Certified computations (interval or exact arithmetic) prove statements on finitely many compact parameter boxes. So an induction over
  all k must contain an **analytic** contraction estimate valid uniformly for β ≥ β₁, i.e. UV stability (Bałaban, CMP 1983–89, ZITAT,
  not re-read).
- No brute-force computation can replace that step. This is a logical consequence, not a heuristic.

## 3. Cost of one exact block step in the crossover (BEWIESEN, method-specific)

Take one polymer = one 2⁴ block: n = 32 internal links, ≥ 24 plaquettes. Certified integration with the T116 method at β = 2.3:
- z = 2β|P| ≥ 110.4;
- degree N ≥ e³z ≈ 2217;
- ≥ N^{3n} = 2217^{96} ≈ **10^{321}** Peter–Weyl monomials, for a single polymer activity.

A full step needs all polymers with induced interactions, and the cost grows exponentially in the polymer size. Adaptive spin truncation
and PNP contraction act on the same space (T114 §2, T117 §1). **One exact 4D block step is therefore not certifiably computable by
brute force in the crossover.**

## 4. What can be computed (and was not run, with reasons)

- Exact RGs exist only in reduced models:
  - 2D: c_j → c_j^{b²}, with residual identically 0;
  - Migdal–Kadanoff decimation: an **approximation** to the 4D RG.
- A certified run of these would say nothing about S_{k+1} for 4D YM. Presenting it as an RG certificate for YM would be misleading, so
  it was not run.
- The strong-coupling end of the induction is available analytically: T118 Dobrushin for β < 0.0556, or the cluster expansion (ZITAT).
  Per the task, this threshold was not optimised.

## 5. Resulting structure of any complete RG certificate

| range | required input | status |
|---|---|---|
| UV, β ≥ β₁ (unboundedly many steps) | analytic uniform contraction (UV stability), α̅ < 1, sup ε < ∞ | ZITAT Bałaban / OFFEN for an independently checked proof |
| crossover β₀ ≤ β ≤ β₁ (finitely many steps) | per step polymer bounds; brute force ≥ 10^{321} per polymer | OFFEN (not computable) |
| strong coupling β ≤ β₀ | Dobrushin / cluster expansion | BEWIESEN (T118) |
| induction over all steps | Lemma 1.1 with sup ε, not Σε | BEWIESEN |
