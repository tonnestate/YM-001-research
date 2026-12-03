# YM-T031 — Block-gradient model (OBL-BLOCKGRAD): confinement, deterministic conditional covariance, and what that does not give

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, NUMERISCH. No numerics used.
Author: Claude (own derivation, not an owner derivation). Independent check: see §6.

## 0. Model

There are n blocks (open chain or ring). Each block carries X_i = (X_i¹, X_i², X_i³) with X_i^a ∈ ℝ³ ≅ su(2): a is
the spatial index, and the vector index is colour. This is the Lüscher zero-mode block of T013 §25/§28.2, with
gradient coupling:

H = Σ_i [ −(g²/2)Δ_{X_i} + (1/(2g²)) Σ_{a<b} |X_i^a × X_i^b|² ] + κ Σ_{i∼i+1} |X_i − X_{i+1}|²,  with κ > 0.

The abelian control is the same operator with the commutator term removed (U(1) blocks).

## 1. Symmetries (BEWIESEN)

- H is invariant under global colour rotations X_i^a ↦ R X_i^a (R ∈ O(3), the same for all i, a).
- H is invariant under global spatial rotations X_i^a ↦ Σ_b O_{ab}X_i^b.
- **Local sign flips are broken.** The chain of T014 §8 has the local symmetry ℤ₂ⁿ (T016 1.1). Here X_i ↦ −X_i at
  one block changes κ|X_i − X_{i+1}|², because the cross term −2κX_i·X_{i+1} is odd. Only global flips survive.
  - **Consequence:** the reductions of T019/T020 to sectors (odd-sector gap; gap ⇔ even-sector gap) do not
    transfer to the block model.

## 2. Uniform linear confinement and existence of a unique ground state (BEWIESEN)

**Prop 2.1.** −(g²/4)Δ_{X_i} + (1/(2g²))Σ_{a<b}|X_i^a × X_i^b|² ≥ ½|X_i|, with |X_i|² = Σ_a|X_i^a|².
Hence H ≥ Σ_i[−(g²/4)Δ_{X_i} + ½|X_i|] + κΣ|X_i − X_{i+1}|².

Proof:
- Write Σ_{a<b}|X^a×X^b|² = ½Σ_bΣ_{a≠b}|X^a×X^b|² = ½Σ_b X^bᵀM_bX^b, with
  M_b = Σ_{a≠b}(|X^a|²I − X^aX^aᵀ) ⪰ 0. M_b does not depend on X^b.
- Fibrewise in X^b (the X^a, a ≠ b, are fixed), the harmonic ground energy gives
  −(g²/4)Δ_b + (1/(4g²))X^bᵀM_bX^b ≥ Σ_j √((g²/4)(1/(4g²))m_j) = ¼ tr√M_b.
- Since Σ√m_j ≥ √(Σm_j) and tr M_b = 2Σ_{a≠b}|X^a|²: tr√M_b ≥ √2 (Σ_{a≠b}|X^a|²)^{1/2}.
- Summing over b and using Σ_b√S_b ≥ √(Σ_bS_b) with Σ_bS_b = 2|X|²:
  ¼Σ_b tr√M_b ≥ (√2/4)·√2|X| = ½|X|.
∎

**Cor 2.2.** For every finite n, H has compact resolvent. Feynman–Kac gives a positivity-improving semigroup, so
the ground state Ω_n is unique and positive.

**Contrast with the abelian control (BEWIESEN).** There the potential κΣ|X_i − X_{i+1}|² does not depend on the
centre of mass X̄ = (1/n)ΣX_i. The X̄ motion separates exactly as a free particle (kinetic −(g²/(2n))Δ_{X̄}),
so the spectrum is purely continuous and there is no ground state at all. Even after confining X̄, the
relative modes are a harmonic chain with ω(q) = 2g√(2κ) |sin(q/2)| → 0 (ω² = 8κg² sin²(q/2); corrected after the referee check): gapless.

## 3. Deterministic conditional covariance (BEWIESEN)

Path measure (Feynman–Kac) of the ground state: exp(−∫[|Ẋ|²/(2g²) + V]dt).
Condition on all other blocks and on the other two components of block i. The action is then quadratic in the
path x = X_i^a:
- ½∫[ẋ²/g² + xᵀM x] − linear terms;
- M = (1/g²)Σ_{b≠a}(|X_i^b|²I − X_i^bX_i^bᵀ) + 4κI (open chain interior; 2κI at an end).

So x is a Gaussian process:
- precision P = (1/g²)(−d²/dt²) + M ⪰ (1/g²)(−d²/dt² + μ²), with μ = 2g√κ;
- mean m = P⁻¹[2κ(X_{i−1}^a + X_{i+1}^a)], linear in the neighbour paths.

**Thm 3.1.** (Gibbs specification: condition on [−T, T], then T → ∞.) P ⪰ P₀ implies P⁻¹ ⪯ P₀⁻¹. The kernel of P₀⁻¹ is g²e^{−μ|t−t′|}/(2μ), so the conditional time-zero
covariance satisfies

Σ_{i,a} ⪯ (g/(4√κ)) I deterministically, uniformly in n, i, a and in the conditioning.

(At an end block, μ = g√(2κ) and the bound is g/(2√(2κ)).) ∎

**Contrast with the chain (BEWIESEN, T022-P3).** In the chain ess sup s = ∞. That rare-large-covariance difficulty,
which drove T022–T030, is **absent** in the block-gradient model.

## 4. Bounded covariance does not give a gap: negative control (BEWIESEN)

- The abelian control (with X̄ confined by any κ₀|X̄|², κ₀ → 0) has the same conditional Gaussian structure.
  Its covariance bound is g/(4√κ) as in 3.1, yet it is gapless (§2).
- Therefore a gap proof for the block model **cannot** run through the size of the conditional covariances
  alone (a "T022-type" route).
- **Where the abelian control loses the gap.** Its conditional-mean map x_{i±1} ↦ m_i is the harmonic transfer
  operator. Its spectral radius on the q → 0 modes tends to 1.
- **The only non-abelian input that can change this is M.** It depends on the other components of the same
  block and enters both the covariance and the mean map: m_i = P⁻¹[2κ(·)] with P ⪰ (1/g²)(−d² + μ²) + (1/g²)A_i.
- **Mean-map contraction.**
  - If λ_min(A_i(t)) ≥ λ for all t, then P ⪰ (1/g²)(4κg² + λ)I as operators on L²(ℝ, ℝ³).
  - So the mean map (y, z) ↦ m = P⁻¹[2κ(y + z)] has L²-path operator norm ≤ 4κg²/(4κg² + λ)
    (sum of both neighbour coefficients).
  - Time-constant check: m = ((1/g²)A + 4κ)⁻¹·2κ(y + z). On the valley (λ = 0) this equals the harmonic average (y + z)/2 on ker A;
    the other directions still contract, and the operator norm is 1.
- **Conclusion (BEWIESEN at the level of the Gaussian specification):** the photon channel contracts by a
  factor 4κg²/(4κg² + λ) when λ_min(A_i(t)) ≥ λ for all t. The factor is 1 on the valley, as in the
  abelian control.
- **Caveat:** over all of ℝ, inf_t λ_min(A_i(t)) = 0 almost surely, so the uniform-in-time version is
  empty. A windowed or averaged version is needed (§5).

## 5. The precise remaining problem (OFFEN)

**OBL-BLOCKGRAD-0.** Show that the spatial products of the photon-channel factors
q_i = 4κg²/(4κg² + λ_min(A_i(t))), averaged over the relevant time window and under the ground-state path measure,
contract in expectation: E Π_{k≤d} q_{i_k} ≤ A ρ^d with ρ < 1, uniformly in n. No independence may be assumed.
- **Non-abelian input:** the block ground state cannot sit on the valley. By the Simon mechanism (Prop 2.1:
  transverse fluctuations cost ½|X|), λ_min(A_i) should be bounded below in probability.
- **What is missing:** a small-ball bound P(λ_min(A_i(t)) < η) ≤ Cη^β, uniform in n. This is the block-model
  analogue of T028's deficit moments and of T029's energetic bad-event control.
- **Abelian control:** A_i ≡ 0 gives q_i ≡ 1 and no contraction, consistent with §2.
- **Caveat:** contraction of the time-zero mean map is not yet a statement about the conditional laws on path
  windows. The T028 §5(b)/(c) gaps apply here verbatim. What this file gives is the reduction of the 4D-relevant
  obstruction (Cartan photons) to one explicit small-ball problem.

**Heuristic, not a proof (OFFEN).** Born–Oppenheimer for the centre of mass X̄ (mass n/g²) gives X̄ a quadratic
potential (n/(2g²))·c⟨|Y|²⟩|X̄|², with Y_i = X_i − X̄. That is a frequency independent of n, i.e. a
"fluctuation-induced photon mass". In the abelian control it is exactly zero.

## 6. Status and verification

| item | label |
|---|---|
| symmetries; local flips broken; T019/T020 do not transfer | BEWIESEN |
| linear confinement ½|X_i| per block; compact resolvent, unique Ω | BEWIESEN |
| abelian control: free centre of mass, gapless phonons | BEWIESEN |
| Σ_{i,a} ⪯ g/(4√κ) deterministically (no rare-large-covariance problem) | BEWIESEN |
| bounded covariance ⇏ gap (abelian control) | BEWIESEN |
| mean-map norm ≤ 4κg²/(4κg² + λ) if λ_min(A_i(t)) ≥ λ ∀t; = 1 on the valley | BEWIESEN (L² path operator norm) |
| OBL-BLOCKGRAD-0: small-ball bound for λ_min(A_i) and expected product contraction | OFFEN |
| fluctuation-induced photon mass (Born–Oppenheimer) | OFFEN (heuristic) |

Verification (2026-12-03): an independent adversarial referee redid §1–§4.
- Result: no refutation.
- Constant error: the phonon dispersion (fixed above).
- Precision: the time-constant check on the valley holds on ker A (fixed above).
- The mean-map bound is sharper by 1/√2 in the direct-sum norm.
The owner check is pending.
