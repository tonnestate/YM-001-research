# YM-T205 — Exact discrete Wilson Hessian, exact lattice one-loop determinant, fixed-scale remainder, R1 budget, S0′ toron bound

Date 2026-12-10. Labels: BEWIESEN / BEDINGT / EMPIRISCH / OFFEN / EXTERN. Theorem A: NOT ESTABLISHED. No obligation removed.

## 1. Construction (code: solver/ym_wilson_hessian/main.rs)
- **Geometry and background.**
  - SF slab: spatially periodic L³, links pinned at t = 0 and t = T, L = T = ℓ.
  - Background: U_0 = 1 and U_k(t) = exp(iθ(t)σ3/2), with θ(t) = θ0 + εt/T and θ0 = π/ℓ. The θ0 scaling is the SF-type choice; it makes the charged momenta half-integer, so there are no accidental zero modes.
  - Note: θ0 = π/2 (ℓ = 4) and θ0 = 1 (ℓ = 6) gave exact and near-zero modes. This is recorded as an anomaly; it is explained by p ± θ0 ∈ 2πℤ/ℓ.
- **Exact Hessian.**
  - Chart: A_ℓ = exp(iX_ℓ·σ/2)U_ℓ (left), with oriented links.
  - Plaquette: U_p = A_μ(x)A_ν(x+μ)A_μ(x+ν)†A_ν(x)†.
  - Each factor is expanded exactly to second order: M0 + X^a M_a + ½X^aX^b M_ab, with M_ab = ½{T_a,T_b}U (dagger factors: U†, −U†T_a, U†·½{T_a,T_b}).
  - H = −½ Re ∂² tr U_p, summed over all plaquettes (β = 1). Pinned links carry no variables.
- **Orbit map (adjoint transport).** (DΩ)_μ(x) = ω_x − Ad(U_μ(x))ω_{x+μ}, with Ad_ab = −2 tr(T_a U T_b U†) and ω = 0 on t = 0, T (G0).
- **Exact one-loop free energy (Haar measure, Laplace at the critical background).**
  F1(ε) = ½ ln det(H + λDD†) − ½ ln det(λD†D) − ½ ln det(D†D).
  - Identity used: det(H + λDD†) = det′H · det(λD†D). It holds iff ker H = im D and HD = 0.
  - The Gram term det(D†D) is the orbit-volume (Faddeev–Popov) compensation.
- **Exact elimination.**
  - The background is t-dependent only, so spatial Fourier is exact (block size 2(4T−3)).
  - The colour σ3 decouples exactly (cross entries 0).
  - Cubic permutation symmetry of p is used.
  - Cholesky is done in Hermitian complex arithmetic, followed by a finite difference in ε with h = 1e−3.
- **PNP-001 provenance.** The PNP-001 Rust checks (checks/t27x–t30x) are GF(2)/combinatorial and were not reused as code. Reused are the principles: exact block elimination, Gram/compensation determinant and residual (λ-)invariance as the exactness certificate.

## 2. Results (EMPIRISCH, deterministic, double precision)
**Checks.** All three were satisfied for every ℓ:
- Gradient of S at the background: 0.0 exactly, so it is a critical point.
- Colour-3 cross entries: 0.0.
- λ-dependence of F1 (λ = 1 vs 0.37): ≤ 2.3e−10. This confirms ker H = im D exactly (prediction (a), (b)).

| ℓ | R_exact = F1″/c | R_model (T204 operator, same θ0) | difference |
|---|---|---|---|
| 4 | −1.27838 | −0.84211 | −0.43627 |
| 6 | −1.34783 | −0.96294 | −0.38489 |
| 8 | −1.43708 | −1.06888 | −0.36820 |
| 12 | −1.58365 | −1.22733 | −0.35632 |
| 16 | −1.69200 | −1.34024 | −0.35175 |
| 24 | −1.84600 | −1.49801 | −0.34799 |
| 32 | −1.95523 | −1.60882 | −0.34641 |

- The difference converges to a constant, i.e. the lattice polarisation placement gives no ln ℓ. Prediction (c) is CONFIRMED: the step difference at 16→32 is 0.0077 < 0.01.
- The exact Wilson Hessian therefore has the same logarithmic coefficient as the T204 operator (11/(3π²), T204 refuter-confirmed for the slab).
- The approach rate of the difference is slower than 1/ℓ² (8→16→32: 0.0164, 0.0053). This is consistent with unimproved O(a) SF boundary terms. It matters for the R2 rate in boundary geometries only; the doubling boxes are periodic.

**Exact one-loop dyadic steps and the remaining budget for all corrections:**

| ℓ→2ℓ | step R(ℓ) − R(2ℓ) | margin κ=2 (−0.171674) | margin κ=4 (−0.128756) |
|---|---|---|---|
| 4→8 | 0.15870 | **−0.01298** | 0.02994 |
| 6→12 | 0.23581 | 0.06414 | 0.10706 |
| 8→16 | 0.25492 | 0.08324 | 0.12616 |
| 12→24 | 0.26236 | 0.09068 | 0.13360 |
| 16→32 | 0.26323 | 0.09156 | 0.13447 |

- Asymptotic step: (11/(3π²)) ln 2 = 0.257511. The exact finite-ℓ steps approach it from above for ℓ ≥ 8, so the available budget exceeds the asymptotic 0.085837 (κ = 2) for ℓ ≥ 12.
- In this scheme the step from 4 to 8 fails κ = 2 even at one loop (lattice artefact), so ℓ_0 ≥ 6 is required.

## 3. Fixed-scale remainder (Satz 230, BEDINGT on (L) = Laplace asymptotics with parameters around a compact Morse–Bott critical manifold, EXTERN standard)
**Lemma 230a (BEWIESEN, elementary).** For |ε| small and θ0 ∈ (0, π), the minimisers of S(·;ε) modulo G0 form one circle M ≅ U(1).
- M is obtained from the background by a diagonal h applied on all interior sites.
- Diagonal elements commute with every link of the background, so S is constant on M for every ε.
- At ε = 0, S = 0 exactly on flat configurations. These have holonomy fixed by the boundary, and the time transport lies in the stabiliser U(1) of diag(e^{iθ0/2}). So the flat set modulo G0 is M.
- Transversal nondegeneracy:
  - Charged sector: H + λDD† is positive definite for every p and every ℓ computed. Cholesky succeeded; this is a floating-point check.
  - Neutral sector: abelian lattice Maxwell with Dirichlet time boundary. Its kernel is gradients ⊕ H¹(T³×I, T³×∂I) = ℝ (the M direction). This is elementary cohomology.
- By compactness of the configuration space, S ≥ δ(ℓ) > 0 outside any neighbourhood of M for |ε| ≤ ε0(ℓ).

**~~Satz 230~~ (KILLED by the refuter: R_ℓ omitted the neutral sector; see Satz 230′ in the Nachtrag).** Assume (L). For every ℓ there are β0(ℓ) and C(ℓ) < ∞ such that for β ≥ β0(ℓ):
|H_ℓ(β) − β − R_ℓ| ≤ C(ℓ)/β, where R_ℓ is the exact lattice one-loop value of §2.

**Proof.**
1. Z_ℓ(β;ε) = ∫ e^{−βS} dHaar. The ε-dependence is smooth and the integrand is real-analytic.
2. (L) gives −log Z = β S_min(ε) + F1(ε) + const(M) + r(β,ε), with ∂_ε² r = O_ℓ(1/β) uniformly for |ε| ≤ ε0.
3. The constant comes from the volume of M and G0; it is ε-independent by Lemma 230a.
4. S_min″(0) = c_ℓ by the tree computation. ∎

**Corollary 230b (BEDINGT on (L)).** For each fixed dyadic pair with ℓ ≥ 6 (κ = 2) or ℓ ≥ 4 (κ = 4), the corrected R1 step inequality holds for all β ≥ β1(ℓ) = max(β0(ℓ), β0(2ℓ), (C(ℓ) + C(2ℓ))/margin(ℓ)). The margin is taken from the table, e.g. ≥ 0.0832 for ℓ ≥ 8 (κ = 2).

**Not shown (OFFEN, this is R1 proper).** Uniformity of β1(ℓ) along the trajectory β = β(a), ℓ ≤ ξ/a. The constants C(ℓ) come from a finite-dimensional Laplace method in ~12ℓ⁴ variables and are not controlled in ℓ. Controlling them is exactly the Bałaban-type multiscale problem (R2/UV_Q/BF).

**Perturbative sign of the next correction (EXTERN: b1 = (34/3)N²/(16π²)² > 0).** The universal two-loop term changes the β-step by −32 b1 ln 2/β ≈ −0.0403/β per dyadic step. It increases the decrease, so it consumes no budget. Scheme-dependent O(1/β) lattice terms are not computed.

## 4. S0′ at fixed lattice size: toron obstruction (Satz 231, BEDINGT on (L′) = Laplace with the singular-stratum moduli T⁴/W, EXTERN)
**Statement.** For a fixed periodic lattice box b with |b| sites, SU(2):
log Z(b) = −((9|b| − 3)/2) log β + O_b(1).
Hence Δ(b) = 16 log Z(b) − log Z(2b) = (45/2) log β + O_b(1) → ∞.

**Counting.**
- Number of variables: n = 12|b|.
- Minimiser set: gauge orbits of generic flat connections. The stabiliser is U(1), so the orbits have dimension 3|b| − 1. Together with the moduli T⁴ (dimension 4), m = 3|b| + 3.
- The exponent is (n − m)/2.
- Control: U(1) gives the same 45/2, consistent with massless Maxwell violating (S0′) (T200 §6).

**Consequence (BEDINGT).**
- (S0′) Δ(L0⁴) ≤ 1/512 fails at every fixed lattice size once β ≥ β2(L0).
- So (S0′) "uniformly in a" can only hold with L0/a → ∞ along the trajectory. This is consistent with T200 §6 (the (n0/a)⁴ remark) and makes it quantitative.
- (S0′) remains OFFEN and unchanged. At strong coupling (β → 0, log Z → 0) it holds trivially; this is not along the asymptotically free trajectory.

## 5. Obligation ledger (unchanged set, updated status)
| Obligation | Status |
|---|---|
| R1 (corrected, complete stiffness H) | One-loop: exact lattice ln coefficient = 11/(3π²) (EMPIRISCH). Fixed scale, β ≥ β1(ℓ): BEDINGT (Satz 230). Uniform: OFFEN. |
| R2 | OFFEN. One-loop SF slab exact-vs-model difference converges (O(a) boundary rate). Periodic-box comparison is blocked by torons at one loop (§4). |
| S0′ uniform | OFFEN. Weak coupling at fixed lattice size is excluded (Satz 231, BEDINGT). |
| UV_Q, BF, IR_Q, ρ_fib, O1 (ψ_F clause), E1′ | OFFEN, unchanged. |
| AVG_G | Measure clause per T202. Rest unchanged. |
| V, O1 thermal clause | BEWIESEN given (S0′) (T200). |

## Reproduce
`export PATH=$HOME/.cargo/bin:$PATH; cd solver/ym_wilson_hessian; rustc -O -o wh main.rs; rustc -O -o model model.rs;`
`THETA0=pi/l ./wh 4 6 8 12 16 24 32` (32 takes ≈ 3 min on 8 threads); `./model 4 6 8 12 16 24 32`. 2026-12-10.

## Nachtrag — refuter verdict and corrections (2026-12-10)
**Defect.** §1–2 computed only the charged colours. The neutral colour σ3 is not ε-independent on the lattice: its temporal-plaquette stiffness is ¼cos(ε/2T). The neutral code is now solver/ym_wilson_hessian/neutral.rs (written by the refuter, reviewed and adopted). It handles the p = 0 harmonic temporal mode with vv†, where v is an ε-independent kernel vector. λ-dependence is ≤ 3e−11.

| ℓ | R_neutral | R_total = charged + neutral |
|---|---|---|
| 4 | −0.23213 | −1.51051 |
| 6 | −0.23807 | −1.58590 |
| 8 | −0.24106 | −1.67814 |
| 12 | −0.24404 | −1.82769 |
| 16 | −0.24553 | −1.93753 |
| 24 | −0.24702 | −2.09303 |
| 32 | −0.24777 | −2.20299 |

The neutral term converges to −¼, a constant with no ln ℓ, so the ln-coefficient claim is unaffected.

**Corrected exact one-loop steps.**

| ℓ→2ℓ | step | margin κ=2 (> 0.1716745 needed) | margin κ=4 (> 0.1287559 needed) |
|---|---|---|---|
| 4→8 | 0.16762 | −0.00405 (fails) | 0.03887 |
| 6→12 | 0.24179 | 0.07011 | 0.11303 |
| 8→16 | 0.25939 | 0.08772 | 0.13064 |
| 12→24 | 0.26533 | 0.09366 | 0.13658 |
| 16→32 | 0.26546 | 0.09379 | 0.13671 |

**Lemma 230a, wording corrected.**
- M is obtained by applying a diagonal h on every site with t ≥ 1. This is the uniform diagonal temporal holonomy, H¹(T³×I, T³×∂I).
- The condition is ℓθ0 ∉ 2πℤ (non-central spatial holonomy), not θ0 ∈ (0, π).

**Satz 230′ (BEDINGT on (L)).** Satz 230 holds with R_ℓ := R_total(ℓ) (charged + neutral). Corollary 230b holds with the corrected margins, requiring strictly positive margin. κ = 2 needs ℓ ≥ 6; κ = 4 holds at all computed ℓ.

**Satz 231 caveat.**
- Singular strata (trivial and central flat connections, quartic constant modes) give the same power of β times log factors.
- The refuter estimates a positive term of 15·log log β in Δ, so Δ → ∞ is unchanged.
- Status: research, BEDINGT on (L′).

**Manuscript.**
- The first R1 edit weakened the obligation: it changed > into ≥ and dropped the κ = 4 strict saving and the dimension-6 clause. It was KILLED and has been corrected.
- The obligation now reads: φ > 2/3 strictly, or φ = 1/2 plus a strict saving with the dimension-6 running couplings in (R2).
- The mixed label was replaced by EMPIRISCH.

**Verdicts.**
- §1–2 ln coefficient: prototype, 0.75, before the neutral term. The neutral term is now included.
- Lemma 230a: confirmed with wording fixes, 0.8.
- Satz 230 as written: kill, 0.9. Satz 230′ is the corrected version: prototype.
- Satz 231: research, 0.7.
- Manuscript edit: kill, 0.85, now fixed.
