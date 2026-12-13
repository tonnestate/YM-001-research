# YM-T162 — K4 closed as a tool: Otto–Reznikoff (spectral-gap version) on products of compact Riemannian manifolds via block-Bochner, and R-dense composition

Date: 2026-12-06. Builds on T13 Prop 10.2/11.1/11.2 and T158 §5 (K4). T001–T161 are unchanged.

Rust: `compute/ym_barrier/src/bin/block_bochner.rs` (falsification test).
Lean: `formal/YM001/EnergyAngleCore.lean`, theorem `block_two`. It also contains the scalar cores of T159/T160: schur_scalar,
schur_scalar_eq, cs_split. Standard axioms only; checked with `#print axioms`.

## 1. Satz 97 (BEWIESEN, independently checked; prior art EXTERN)

**Setting.**
- M = Π_{i∈I} M_i is a finite product of compact connected Riemannian manifolds with the product metric. Blocks of links of G^E fit this
  setting.
- μ = e^{−H}dvol/Z with H smooth. L = −Δ + ∇H·∇, so ⟨f, Lf⟩ = E|∇f|².
- ρ_i := inf over the other coordinates u_{≠i} of the spectral gap of the conditional generator L_i on M_i, with density ∝ e^{−H(·,u_{≠i})}.
- κ_ij := sup_u ‖∇_i∇_jH(u)‖_op for i ≠ j.
- M := (ρ_iδ_ij − κ_ij(1−δ_ij)).

**Claim.** gap(L) ≥ λ_min(M).

*Proof.*
1. Integrated Bochner on M: E(Lf)² = E|∇²f|² + E[Ric_M(∇f,∇f) + ∇²H(∇f,∇f)].
2. Product structure: |∇²f|² ≥ Σ_i|∇_i∇_if|² (the mixed blocks are dropped), Ric_M = ⊕Ric_{M_i}, and ∇_i∇_jH is the mixed partial
   derivative.
3. Hence E(Lf)² ≥ Σ_i E[|∇_i∇_if|² + Ric_{M_i}(∇_if,∇_if) + ∇_i∇_iH(∇_if,∇_if)] − Σ_{i≠j}κ_ij·E|∇_if||∇_jf|.
4. Each bracket, at fixed u_{≠i}, is the integrated Bochner identity of the fibre: it equals E_i(L_if)². By the fibre spectral theorem,
   E_i(L_if)² ≥ ρ_i·E_i|∇_if|². This holds for all f, since constants contribute 0.
5. With a_i := (E|∇_if|²)^{1/2} and Cauchy–Schwarz: E(Lf)² ≥ aᵀMa ≥ λ_min(M)|a|² = λ_min(M)·⟨f, Lf⟩.
6. By the spectral theorem, gap ≥ λ_min(M). ∎

**Remarks.**
- The proof needs no curvature lower bound and no convexity: ρ_i are *conditional* spectral gaps. The mixed Hessian enters only as an
  operator norm. No manifold-specific obstruction arises, because the Levi-Civita connection of the product splits.
- The bound holds on **all** functions, so in particular on gauge-invariant ones. In T13 Prop 10.2 Otto–Reznikoff had been cited "from
  memory, ℝⁿ, manifold version OFFEN". The spectral-gap version is now proved on its own.
- The LSI version is not needed for R1-H.
- Provenance (refuter, from memory, not searched): the Γ₂ block argument with conditional Poincaré constants is Helffer (1999),
  Bodineau–Helffer (2000) and Ledoux (2001). The matrix form is the spectral-gap case of Otto–Reznikoff (2007). This is therefore EXTERN prior art; what is new here is only the verified transfer to products of compact manifolds within the programme.

## 2. Corollary 97.1: R-dense composition (closes K4 as a tool)

Take I = the blocks at scale ℓ★, with the block graph E_B.
- Suppose (i) weak dominance V_i := ρ_i − Σ_jκ̃_ij ≥ 0 everywhere, with κ̃_ij := max(κ_ij, w₀) on E_B;
- and (ii) strict excess V_i ≥ v₀ on an R-dense set of blocks.

Then T13 Prop 11.1 (graph version, BEWIESEN) applied to aᵀMa = Σκ̃_ij(a_i−a_j)² + ΣV_ia_i² gives

    gap ≥ min(v₀, w₀/R)/(2N_R),

uniformly in the volume.

Enlarging κ to κ̃ is allowed because κ only enters as an upper bound and a_i ≥ 0 (refuter addition).
- The identity sums over **unordered** pairs {i,j}.
- V_i subtracts κ_ij for all j; with finite range, κ_ij = 0 off E_B. This is T13 Prop 11.2, which is now **BEWIESEN unconditionally**
on product manifolds (previously "BEDINGT on the Otto–Reznikoff manifold version").

**Status of K4: BEWIESEN** in the deterministic form: ρ_i is the worst case over boundary data, κ_ij is a sup.

What remains is in K1/S6:
- verifying (i)/(ii) for the vacuum density H = −log Ω² at ℓ★;
- controlling large-field and rare-defect configurations, where (i)/(ii) fail pointwise (T13 Remark 11.3, Lyapunov/BBCG, OFFEN).

**Scale of application.**
- On the *fine* vacuum blocks (links at lattice scale a), Satz 97 fails already in the Gaussian case. The conditional gap of a block of side
  ℓ = ℓ★/a is ρ_i ~ 1/ℓ², while the mixed Hessian of −log Ω² across a shared face is κ_ij ~ O(1), because the kernel ω(x−y) is O(1) at short
  distance.
- Satz 97 therefore belongs, as in T158 S4, on the **coarse marginal ν★ = Q_*μ_Ω** at ℓ★, with one variable set per block. Verifying (i)/(ii)
  there is exactly K1.

**Maxwell control (unchanged, consistent).** Weak dominance (i) fails in the IR: ρ_i ~ 1/(g²L²) < Σκ_ij ~ 1/g² (T13). Satz 97 therefore
gives no gap for U(1), as required. G₂/SU(N): no statement without the K1 input.

## 3. Falsification test (EMPIRISCH)

**Model.** Two coupled rotors on S¹×S¹, H = a₁cos t₁ + a₂cos t₂ + k·cos(t₁−t₂) + c·cos(2t₁+t₂).
- Exact gap from the ground-state-transformed Schrödinger operator in a Fourier basis (|n| ≤ 7, 225 dimensions).
- ρ_i is the worst-case 1D conditional gap over a 64-point grid; κ = sup|∂₁∂₂H|.

| (a₁, a₂, k, c) | gap | λ_min(M) | slack |
|---|---|---|---|
| (1, 1.5, 0.3, 0) | 1.0399 | 0.8495 | +0.19 |
| (2, 0.5, 0.6, 0.2) | 0.8567 | 0.0549 | +0.80 |
| (0, 0, 1, 0) | 0.6619 | 0.1655 | +0.50 |
| (3, 3, 1.2, 0.4) | 1.2074 | −0.594 (trivial) | +1.80 |
| (0.5, 0.5, 0.1, 0.05) | 0.9882 | 0.8031 | +0.19 |

The prediction (gap ≥ λ_min(M) in all cases) is confirmed.

The refuter added 7 cases, all passing, with no change between NM = 7 and NM = 10:
- Positive control (sharpness): k = c = 0 gives gap = λ_min(M) = min ρ_i, slack 4e−15.
- Strong coupling k = 3 and k = 6 gives ρ ≈ 2.4 and 5.4 but a full gap of ≈ 0.5. The bound is correctly trivial there (λ_min < 0), a Maxwell-like counterexample to naive conditional reasoning that the theorem handles correctly. The bound is not sharp when κ is large, because κ is a sup.

## 4. Status table

| Item | Status |
|---|---|
| Satz 97 spectral-gap Otto–Reznikoff on compact products | BEWIESEN (own proof, refuter pending → see ledger) |
| Corollary 97.1 R-dense composition, volume-uniform | BEWIESEN (with T13 Prop 11.1) |
| K4 (T158) as a composition tool | BEWIESEN |
| Input (i)/(ii) for the YM vacuum at ℓ★ | OFFEN (= K1/S4–S6) |
| Lean: scalar cores (schur_scalar, schur_scalar_eq, cs_split, block_two) | BEWIESEN (formal, standard axioms). block_two covers only the weaker two-block Gershgorin case ρ_i ≥ c+κ, not λ_min(M). |

## Reproduce

Working tree on commit 544c9aa, rustc 1.100.1, Lean 4.35.0 + Mathlib (/opt/lean-mathlib). sha256 prefixes: block_bochner.rs
9f409b4a0403e402 (with positive control), EnergyAngleCore.lean d8ea3908aa1a7f50.

    cd compute/ym_barrier && cargo build --release --bin block_bochner && ./target/release/block_bochner   # about 2 s
    cd /opt/lean-mathlib && lake env lean /root/fruits/research/YM-001/formal/YM001/EnergyAngleCore.lean
