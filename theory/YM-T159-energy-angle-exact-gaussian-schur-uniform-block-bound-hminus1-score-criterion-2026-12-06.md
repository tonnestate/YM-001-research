> **Correction notice (2026-12-06, T161):** the infima tabulated in §2/§3 are minima over a finite K-grid, so they over-estimate the true infimum (ℓ=32 scalar refined: 0.7799). The ν-reduction in §3 is valid but useless (it gives 0.031 where the exact value is 0.9999). The gauge bound is now T161 Satz 96 (candidate, c* ≈ 9.5·10⁻⁸).

# YM-T159 — Energy angle (K1′): exact Gaussian Schur complement, uniform block bound, H⁻¹ score criterion

Date: 2026-12-06. Input: owner directive "Close the energy-angle obligation". Builds on T084 §1/§2, T085 PF, and T158 §5 (K1′).
T084–T158 are unchanged.

Rust: `compute/ym_barrier/src/bin/energy_angle.rs`. Modes: `galerkin`, `realspace`, `scalar`, `gauge`, `kzero`, `big`.
The predictions were recorded in `protocol/RESEARCH-LOG.md` before the run.

## 0. Matching the energy forms against T084 §1 (checked at the source)

T084 §1 defines three objects:
- q, the vacuum-subtracted energy form κ·E_μ|∇f|² in the ground-state representation L²(μ), μ = Ω²;
- P = E[·|𝔅_ℓ], the conditional expectation onto the block variables;
- s(p) = inf_{u∈Ran Q} q(p+u).

The owner's quantities are the same objects:
- E[g|x] = p is equivalent to g = p + u with u ∈ Ran Q;
- the factor κ cancels in every ratio.

**One condition is essential.** The formula B = Σ_yx Σ_xx⁻¹ holds only in coordinates (x, y) that are orthonormal for the metric of q. In
the KS free field this metric is the flat metric on the link variables.
- The σ-algebra 𝔅_ℓ does not depend on the normalisation of the block averages, but B does: rescaling x ↦ αx rescales B ↦ B/α.
- Raw block averages x = ℓ^{-d}Σφ give the wrong ‖B‖ by a factor ℓ^{d/2}. The correct choice is x = ℓ^{-d/2}Σφ, i.e. orthonormal block
  indicators.
- Coordinate-free statement: B is the regression operator W → W^⊥, where W is the orthogonal image of the block functionals.

For the gauge field, W = P_T(block-constant fields) and W^⊥ ∩ 𝒯 = 𝒯 ∩ ker B_ℓ = F. This is exactly the T084 §2 fluctuation space.

## 1. Satz 87 (exact Schur complement; BEWIESEN, nonlinear and non-Gaussian)

**Setting.**
- Configuration space ℝ^{n_x} × ℝ^{n_y} with q(g) = E|∇g|², flat metric, (x, y) orthonormal.
- y = Bx + z, with z independent of x. Both laws are arbitrary; Gaussian is the special case B = Σ_yxΣ_xx⁻¹.

**Claim.** For every p = p(x),

    s(p) ≥ E[∇p · (I + BᵀB)⁻¹ ∇p] ≥ q(p)/(1+‖B‖²),

with equality for linear p. Hence the energy angle is θ² = 1 − inf s/q = ‖B‖²/(1+‖B‖²) **exactly**, and the owner's formula is correct. "Non-Gaussian" means only the additive model with independent noise, y = Bx + z with E|z|² < ∞. It says nothing about interacting conditional laws; those are treated in §4–5.

*Proof.*
1. Write g(x, y) = h(x, z) with z = y − Bx. Then ∇_x g = a − Bᵀb and ∇_y g = b, where a = ∇_x h and b = ∇_z h.
2. Pointwise, |a − Bᵀb|² + |b|² = (a, b)ᵀM(a, b) with M = [[I, −Bᵀ], [−B, I+BBᵀ]]. This is the owner's M.
3. Minimising over b gives the Schur complement I − Bᵀ(I+BBᵀ)⁻¹B = (I+BᵀB)⁻¹. So |∇g|² ≥ a·(I+BᵀB)⁻¹a.
4. Because z ⟂ x, E_z h(x, ·) = p(x) gives E_z a = ∇p.
5. Jensen for the convex quadratic form: E[a·(I+BᵀB)⁻¹a] ≥ E[∇p·(I+BᵀB)⁻¹∇p].
6. For equality with p = c·x, take h = c·x + d·z with d the pointwise minimiser of step 3, which is constant. ∎

The owner's argument used linear functions plus optimality. Here optimality over all nonlinear functions is proved directly, without Wiener
chaos.

**Evidence (galerkin mode).**
- Setup: 5 parameter sets (b, Var x, Var z); polynomials with deg p ≤ 4 and deg u ≤ 6.
- min s/q = 1/(1+b²) to within ≤ 7·10⁻¹⁶.
- Higher degrees lie strictly above: b = 1 gives 0.500, 0.600, 0.619, 0.655.

**Evidence (realspace mode).** The dense real-space ‖B‖² agrees with the fibre formula of §2 to within ≤ 4·10⁻¹⁶ (d = 1, three cases).

## 2. Satz 88 (uniform scalar block bound; BEWIESEN)

**Setting.**
- Free scalar on ℤ³ or an L-torus, Σ = (2ω)⁻¹ with ω² = m² + Σ4sin²(k_i/2). Any mass m ≥ 0.
- Blocks of side ℓ (dyadic ℓ = 2 included).
- In the fibre over the coarse momentum K ∈ (−π/ℓ, π/ℓ]³ the coarse space is one-dimensional, with weights
  w_n = Π_i sin²(ℓK_i/2)/(ℓ²sin²(k_i/2)), where k = K + 2πn/ℓ.

**Fibre formula.** 1+‖B_K‖² = E_wσ²/(E_wσ)².

**Claim.** 1 − θ² = inf_K (E_wσ)²/E_wσ² ≥ inf_K w_0 ≥ (4/π²)³ ≈ 0.0666, uniformly in L, m and ℓ. For ℓ = 2 the bound is ≥ 1/8 (the owner's
claim).

*Proof.*
1. E_wσ² ≤ σ_max·E_wσ, so the ratio is at least E_wσ/σ_max ≥ w_0.
2. σ_0 = σ(K) is maximal in the fibre because |K_i| ≤ π/ℓ ≤ dist(K_i + 2πn_i/ℓ, 2πℤ).
3. The per-axis weight satisfies w_0 ≥ 1/(ℓ²sin²(π/2ℓ)) ≥ 4/π². For ℓ = 2 it is ≥ ½.
4. Zero mode (K = 0): w_n = 0 for n ≠ 0, so B_0 = 0 and the zero mode decouples exactly. At m = 0, σ_0 = ∞ is harmless. ∎

**Evidence (scalar and big modes).** inf_K(1−θ²) for m = 0:

| ℓ | 2 | 3 | 4 | 8 | 16 | 24 | 32 | 48 |
|---|---|---|---|---|---|---|---|---|
| 1−θ² | 0.940 | 0.899 | 0.873 | 0.822 | 0.797 | 0.786 | 0.782 | 0.778 |

The values are monotone and saturating. m > 0 gives larger values.

## 3. Gauge sector: transverse lattice Maxwell field (zero modes BEWIESEN; uniform bound empirical)

**Setting.**
- Coarse variables are componentwise block averages of the link field A_j(x + e_j/2), with phase e^{ik_j/2}, projected to 𝒯.
- Transverse projector P_T(k) = I − ŝŝᵀ, with ŝ_j ∝ sin(k_j/2).
- Σ = σ(k)P_T(k).
- Fibre: 1−θ² = 1/λ_max(G⁻¹HG⁻¹), with G = QᴴΣQ, H = QᴴΣ²Q, and Q an orthonormal basis of W (double MGS).

**Zero modes and Gauss constraint.**
- In the K = 0 fibre, Σ_{n≠0}|D_n|² = 0 (numerically 3·10⁻²⁸). The constant (harmonic) modes are exactly coarse variables with B = 0.
- The longitudinal part is factored out by the restriction to 𝒯, exactly as in T084 §2.

**Controls.**
- Positive: the 3-component path without P_T reproduces the scalar formula to within 10⁻¹².
- Coarse-longitudinal mode as K → 0: the limit is stable, constant for t ∈ [10⁻⁵, 10⁻²].
- *Anomaly, resolved:* the first version, which orthonormalised through a 6×6 eigenproblem with a rank tolerance, gave a spurious 0.729
  (ℓ = 8, |K| = 10⁻⁴π/ℓ). The cause was ill-conditioning of the M0 eigenproblem. MGS removes it.

**Evidence.** inf_K(1−θ²), K-grid plus rays:

| ℓ | 2 | 3 | 4 | 8 | 16 | 24 | 32 |
|---|---|---|---|---|---|---|---|
| 1−θ² | 0.943 | 0.906 | 0.881 | 0.827 | 0.796 | 0.787 | 0.782 |

ℓ = 48 gives 0.780.

Refuter correction (K-grid): a sign flip K_i → −K_i is **not** a symmetry of the gauge fibre, because of the link phases. Measured: ℓ = 8 gives 0.89912 vs 0.89745. The grid now covers all 8 sign octants; axis permutations remain a symmetry. The infima are unchanged.

Dense real-space control (`dense` mode; 3D torus, transverse projection, constants removed) against the fibre formula. The match is within ≤ 4·10⁻¹⁴:
- L = 6, ℓ = 2: ‖B‖² = 0.0418755;
- L = 6, ℓ = 3: ‖B‖² = 0.0312325;
- L = 4, ℓ = 2: trivially 0.

The gauge values follow the scalar values almost exactly.

**Status.** EMPIRISCH: 1−θ² ≥ 0.78 for ℓ ≤ 48, on a finite K-grid. A uniform analytic bound for the gauge fibre is OFFEN.

The proof of Satz 88 does not carry over directly. Coarse-longitudinal directions w ∈ W have no component at n = 0, so the w_0 argument
fails. The step that is missing is an inequality ⟨w, Σw⟩ ≥ c·σ_max(supp w)·|w|² on W.

Partial reduction: with weights ν_n ∝ |D_n|²|P_T(k_n)c_n|², the fibre quotient is bounded below by (E_νσ)²/E_νσ², the same form as the scalar case. What is missing is a lower bound on ν at the σ-maximal mode of supp ν. Next probe: prove that inequality analytically.

**Controls Maxwell and G₂.**
- The computation above *is* the Maxwell (U(1)) free field. A uniform angle θ < 1 therefore also holds for Maxwell, which has no gap.
- K1′ is purely kinematic and cannot carry the mass gap. Within R1-H the gap sits solely in K1 (the coarse marginal gap), consistent
  with T158.
- At the Gaussian level the angle is group-independent, up to multiplicity dim 𝔤. G₂ and SU(N) give the same value.

## 4. The owner's interacting criterion: correct but not uniform

**Satz 89 (BEWIESEN).**
- Assumptions:
  - flat (x, y) coordinates as in §1;
  - a smooth positive conditional density μ(y|x);
  - conditional gap d_y(x), i.e. Var_{y|x} ≤ E_{y|x}|∇_y·|²/d_y.
- Let s := ∇_x log μ(y|x), J(x) := Cov_{y|x}(s), and C := sup_x‖J‖/d_y.
- Then s(p) ≥ q(p)/(1+C).

*Proof.*
1. ∇p = E[∇_x g|x] + Cov_{y|x}(g, s). This holds because E[s|x] = 0.
2. |e·Cov(g, s)|² ≤ (eᵀJe)·Var(g|x) ≤ C·E[|∇_y g|²|x].
3. Combine: |∇p| ≤ |E∇_x g| + √(C·E|∇_y g|²).
4. Cauchy–Schwarz gives (a + √C·b)² ≤ (1+C)(a² + b²). Integrate. ∎

This is the same mechanism as T085 PF (score covariance × Poincaré), applied to the coarse/fine Schur complement instead of the transfer
kernel.

**Satz 90 (non-uniformity; BEWIESEN).** In the free scalar field with m = 0 and lattice-scale fine variables, C(ℓ) ≥ (4/π²)·ln ℓ − π²/4 → ∞.

*Proof.* Use the fibre K = (π/ℓ, 0, 0), which is effectively one-dimensional.
1. Conditional precision: Σ_z⁻¹ = (Σ⁻¹)_yy, so J_K = E_w(2ω) − 1/E_w(1/2ω) exactly.
2. With Σ_n 1/|sin(π(2n+1)/2ℓ)| ≥ (2ℓ/π)·ln ℓ we get E_w(2ω) ≥ 8·ln ℓ/(πℓ).
   - The sum bound uses sin x ≤ x on n < ℓ/2 and the reflection sin(π − x) = sin x on the other half. Each half contributes ≥ (ℓ/π)·ln ℓ.
   - Refuter check: it holds numerically for ℓ = 2…1000.
3. 1/E_w(1/2ω) ≤ 2ω_0/w_0 ≤ π³/(2ℓ).
4. d_y ≤ 4sin(π/2ℓ) ≤ 2π/ℓ, using a fine vector in the span of the modes k = ±π/ℓ orthogonal to v. ∎

**Evidence.** C(ℓ) = 0.087, 0.17, 0.26, 0.57, 1.10, 1.52, 1.83, 2.29 for ℓ = 2, 3, 4, 8, 16, 24, 32, 48.

The bound is nontrivial only for ℓ > e^{π⁴/16} ≈ 440. The computed values are therefore evidence, not an instance of the bound.

The prediction "~log ℓ" holds asymptotically. Pre-asymptotically C grows faster, because J sinks only slowly (dated correction: the
growth rate was not predicted exactly).

**Cause.**
- d_y is set by the softest fine mode, |k| ~ π/ℓ.
- J is dominated by the UV score fluctuations.
- Cauchy–Schwarz couples the two across different frequencies.

**Consequence.** Since ℓ = ℓ★/a → ∞, the criterion in the form C = sup‖J‖/d_y cannot close K1′ in the continuum limit, not even for the
free field.

## 5. Satz 91: sharp replacement, the H⁻¹ score criterion (BEWIESEN; exact for Gaussians)

**Definition.** ‖h‖²_{−1,x} := sup_g Cov_{y|x}(g, h)²/E_{y|x}|∇_y g|². Set C₋₁ := sup_x sup_{|e|=1}‖e·s‖²_{−1,x}.

**Claim.** s(p) ≥ q(p)/(1+C₋₁) and C₋₁ ≤ C.

**Gaussian case.** e·s = (Be)·Σ_z⁻¹(y − Bx) is linear. The solution of L_{y|x}φ = e·s is φ = (Be)·y, so ‖e·s‖²_{−1} = |Be|². Hence
C₋₁ = ‖B‖², and by Satz 88 it is uniformly bounded (≤ 0.29 measured for ℓ ≤ 48, ≤ (π²/4)³ − 1 proved).

*Proof.* Steps 1–4 of Satz 89, with step 2 replaced by the definition of ‖·‖₋₁. The inequality C₋₁ ≤ C follows from
Cov² ≤ Var·Var ≤ Var(h)·E|∇g|²/d_y. ∎

**New precise form of K1′ (interacting; OFFEN).** sup_x‖∇_x log μ(y|x)‖²_{Ḣ⁻¹(μ_{y|x})} ≤ C₋₁ < ∞, uniformly in a, L, at fixed ℓ★.

This is a statement about the conditional fine measures alone, in the H⁻¹ norm and not the variance norm. Together with T084 §1 it gives
m_IR ≥ gap(coarse marginal Q_*μ)/(1+C₋₁) (K1).

## 6. Joint control with K2, the manifold, and K4

**Joint control with K2 (BEWIESEN, partial).** d* ≥ inf_x d_y(x), because E Var(f|x) ≤ E|∇_y f|²/d_min ≤ q(f)/d_min.
- K2 and K1′ are therefore two properties of the same conditional measures μ_{y|x}:
  - (i) a uniform conditional gap;
  - (ii) a uniform H⁻¹ score bound.
- Satz 90 shows only that the route (ii) ⇐ (i) + variance score loses ln ℓ.
- Whether (i) and (ii) imply one another with uniform constants is OFFEN (refuter correction: "do not follow" was not proved).
- *Hypothese (OFFEN):* replacing C_P·J in T085 PF by an H⁻¹ score norm of Y|X removes the Fisher-decay obligation of T085 §3.
  - Probe: rewrite T085 step 3 with ‖s‖₋₁ and check whether step 4 closes with E|∇_Y Kf|² instead of Var.

**Manifold version (OFFEN/Vermutung; refuter correction: the centring through the mean-curvature term is only asserted, not proved).** The proof of Satz 89/91 carries over to a Riemannian submersion π: M → N with disintegrated μ, under the
following conditions.
- s is replaced by the horizontal derivative of the log fibre density plus the mean-curvature term of the fibres. The sum is
  automatically centred.
- |∇_x p| is measured in the quotient metric.
- Nonabelian block maps are not Riemannian submersions. They cost a distortion factor sup G/inf G of dΦdΦᵀ along the fibres.
- That bound is OFFEN.

**K4 is not addressed.** K4 is the Schrödinger-type composition bound T13-P11.1 on the manifold, a different object (an energy floor, not
an angle). There is no claim of simultaneous closure.

## 7. Status table

| Item | Status |
|---|---|
| θ² = ‖B‖²/(1+‖B‖²), exact, nonlinear, non-Gaussian z (Satz 87) | BEWIESEN |
| Correct coordinate normalisation (orthonormal blocks) vs T084 §1 | BEWIESEN (check) |
| Scalar 1−θ² ≥ (4/π²)³ ∀ℓ, ≥ 1/8 dyadic, zero mode decoupled (Satz 88) | BEWIESEN |
| Gauge-transverse 1−θ² ≥ 0.78 (ℓ ≤ 48, all octants, dense control), K = 0 / harmonic modes B = 0 | EMPIRISCH / BEWIESEN |
| Gauge uniform analytic bound | OFFEN |
| Owner criterion s ≥ q/(1+C) (Satz 89) | BEWIESEN |
| C → ∞ (≥ (4/π²)ln ℓ − π²/4) in the free field (Satz 90) | BEWIESEN (WIDERLEGT: uniformity of C) |
| H⁻¹ criterion C₋₁, exact for Gaussians (Satz 91) | BEWIESEN |
| Interacting C₋₁ < ∞ uniformly (new K1′) | OFFEN |
| K2 ⇐ uniform conditional gap | BEWIESEN (reduction) |
| (i) ⇔ (ii) uniformly | OFFEN |
| Manifold version | OFFEN (Vermutung) |
| K4 via this route | not addressed |
| T085 Fisher decay via H⁻¹ | Hypothese |

## Reproduce

Commit 544c9aa (working tree), rustc 1.100.1, energy_angle.rs sha256 prefix 1533e8218047a7c1.

    cd compute/ym_barrier && cargo build --release --bin energy_angle
    ./target/release/energy_angle
    ./target/release/energy_angle kzero
    ./target/release/energy_angle big
    ./target/release/energy_angle dense

The default run takes about 3 s, `big` about 30 s and `dense` about 12 s. The computations are deterministic.

## Refuter (fresh context, 2026-12-06)

- Verdict: Sätze 87–91 confirmed (0.88); gauge empirical claim prototype (0.75); nothing killed.
- Corrections adopted: the K-grid sign octants, the ℓ = 48 artefact in `big`, the dense gauge control, 0.28 → 0.29, the reflection step in Satz 90, the trivial range ℓ < 440, §6 "do not follow" → OFFEN, the manifold version BEDINGT → OFFEN, and the non-Gaussian scope.
