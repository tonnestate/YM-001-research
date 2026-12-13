# YM-T137: Physical consequences of the nonabelian spin instability under full quantum integration

Date: 2026-12-05.

**Labels and method.** Labels BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, EXTERN, ZITAT; scientific method as in `/root/.claude/CLAUDE.md`.

**Inputs.**
- T136 §8–§11: Satz 11/11′, refuter corrections; H_eff indefinite around off-shell backgrounds.
- Owner directive (2026-12-05):
  - Uniqueness of the classical constrained minimisers is **not** a necessary condition for quantum mass generation.
  - Separate the classical Schur complement from the exact quantum effective action.

## 1. Curvature identity of the exact Wilsonian effective action

**Setting.** Ω is a fixed compact integration domain: links in SU(2)^E (or G^E) with Haar measure. Any Jacobian is absorbed into S.
S(φ; Φ) is smooth in (φ, Φ). Define
  S_eff(Φ) = −log ∫_Ω e^{−S(φ;Φ)} dφ,
and let E_Φ, Cov_Φ be taken with respect to dμ_Φ ∝ e^{−S(φ;Φ)}dφ.

**Satz 14 (BEWIESEN).**
- (a) DS_eff = E_Φ[DS].
- (b) D²S_eff = E_Φ[D²S] − Cov_Φ(DS, DS).

*Proof.* Ω is compact and S is smooth, so differentiation under the integral is allowed.
- Z′ = −∫ DS e^{−S}, so DS_eff = −Z′/Z = E[DS].
- Z″ = ∫ (DS⊗DS − D²S) e^{−S}, so D²S_eff = −Z″/Z + (Z′/Z)⊗(Z′/Z) = E[D²S] − E[DS⊗DS] + E[DS]⊗E[DS]. ∎

**Corollaries (BEWIESEN).**
1. *Loewner bound.* D²S_eff ≤ E_Φ[D²S].
   - Quantum integration can only **lower** the curvature of the averaged classical Hessian.
   - Convexity of S_eff therefore comes, if at all, only from E_Φ[D²S] > Cov: the measure averages the Hessian over the
     configurations it actually weights. It does not come from the Hessian at an arbitrary background point.
2. *Gaussian block constraint.* For S = S₀(φ) + (k/2)|Φ − Qφ|²:
   - D²S_eff = k·1 − k²·Cov_Φ(Qφ).
   - So S_eff is convex at Φ **iff the conditional block fluctuation Cov_Φ(Qφ) < 1/k**.
   - Upper bound: D²S_eff ≤ k always.
3. *Classical Schur complement as a special case.*
   - For quadratic S, μ_Φ is Gaussian and Satz 14 is exactly the Schur complement (W + 1/k)⁻¹ (T136 §9).
   - For non-quadratic S, the classical Schur complement is the β → ∞ limit at the **minimiser**.
   - The indefinite H_eff from T136 §9 is the Gaussian formula at an off-shell point. This is not an approximation to S_eff,
     because DS ≠ 0 there (linear terms).
4. *Background redundancy without a constraint.*
   - If Φ enters only as a right translation of the links (U = φ·B(Φ)), Haar invariance gives Z(Φ) = Z. So S_eff is constant,
     and E[D²S] = Cov(DS) **exactly**.
   - The full integration removes every background curvature, negative modes included, as long as no constraint holds coarse
     degrees of freedom fixed.
   - Consequently every physical statement about "instability" refers to **constrained** quantities: block variables,
     sources, sectors.

## 2. The 1PI effective action is convex (BEWIESEN)

- W(J) = log ∫ e^{−S+⟨J,O⟩} with compact Ω satisfies D²W = Cov_J(O) ≥ 0.
- The Legendre transform Γ = W* is therefore convex, with D²Γ = Cov⁻¹ on the range.
- So every negative curvature of a classical or one-loop effective potential, e.g. the Savvidy potential for constant chromomagnetic F,
  is **convexified** in the exact Γ: a Maxwell construction.
- The imaginary part of the one-loop potential in the non-convex region signals that the homogeneous state is not the
  minimiser. It is not a property of the exact Γ (Weinberg–Wu interpretation: EXTERN, not read).

## 3. Stationary sectors: where negative modes exist

**Satz 15 (BEWIESEN modulo standard Landau-level spectral theory; verified on the 4D lattice).**
- *Setting.* A covariantly constant SU(2) background in Cartan direction, with field strengths f₁ (plane 12) and f₂ (plane 34).
- *Operator.* The background-Feynman-gauge fluctuation operator of the charged gluons (charge ±1) is H = −D² ⊗ 1₄ + 2iF.
- *Spectrum.*
  - Landau levels (2n₁+1)|f₁| + (2n₂+1)|f₂| + 0.
  - The spin term acts on the vector components in plane 12 with eigenvalues ±2f₁ (0 on plane 34), and vice versa.
  - Hence λ_min = |f₁| + |f₂| − 2·max(|f₁|, |f₂|) = **−||f₁| − |f₂||**.
- *Consequences.*
  - Negative modes ⇔ the background is not (anti-)self-dual.
  - Self-dual and anti-self-dual fields (|f₁| = |f₂|) have λ_min = 0: stable, with zero modes.
  - Purely chromomagnetic fields (f₂ = 0) are Nielsen–Olesen unstable with −|f₁|.
  - Neutral components and U(1) have no spin term coupling to F: no negative mode.

**Lattice verification** (Rust `landau4d`, N = 8⁴, exact U(1) Landau gauge on the torus, flux quanta n_i, f = 2πn/N²,
Lanczos with full reorthogonalisation):

| (n₁, n₂) | λ_min (lattice) | −\|\|f₁\|−\|f₂\|\| | difference |
|---|---|---|---|
| (0,0) | 0 | 0 | 3e−14 |
| (1,0) | −0.09937 | −0.09817 | −1.2e−3 |
| (2,0) | −0.20113 | −0.19635 | −4.8e−3 |
| (1,1) self-dual | −0.00240 | 0 | −2.4e−3 |
| (2,2) self-dual | −0.00956 | 0 | −9.6e−3 |
| (2,1) | −0.10416 | −0.09817 | −6.0e−3 |
| (3,1) | −0.20827 | −0.19635 | −1.2e−2 |
| (1,−1), (2,−2) anti-self-dual | as (1,1), (2,2) | 0 | — |

The difference scales as f²: factor 4 from n = 1 to n = 2. It is a discretisation artefact of the operator, which is not the exact Wilson
Hessian. **Verdict:** Satz 15 CONFIRMED.

**Satz 16 (BEWIESEN; nonconstant backgrounds, instanton sectors).**
- In each topological sector k, S = (1/2g²)∫|F|² ≥ (8π²/g²)|k| (Bogomolny), with equality exactly for (anti-)self-dual F.
- Instantons are therefore global minima within their sector. The sector is invariant under small variations, so their
  Hessian is ≥ 0: no negative mode, only zero modes. The count 8|k| for SU(2) comes from the index theorem (EXTERN).
- Negative modes therefore occur only at **non-minimising** stationary points and off-shell configurations: covariantly constant non-self-dual
  fields (Satz 15), constant non-commuting off-shell potentials (T136 Satz 11), and saddles.
- *Admissible physical sectors* (finite action, torus with 't Hooft flux): their minimisers are (anti-)self-dual or flat where they exist.
  The instability thus belongs to **non-minimising** directions in every sector.

## 4. Constrained minimisers: bifurcation instead of uniqueness (Rust `minimizer`)

**Setup.**
- 2D SU(2) Wilson lattice, 9×9 periodic, M = 3 (3×3 blocks).
- Coarse links = holonomies along the centre lines.
- Penalty k·Σ4(1 − w(VV_g†)), with V_g from the constant non-commuting background (A₁ = a·e_x, A₂ = a·e_y, |F| = a²).
- Gradient descent, then a finite-difference Hessian (486 variables, Jacobi).

**Control.** The number of zero modes is exactly 216 = 3(N² − N_c²) in every case. These are the gauge transformations at non-centre
sites, as predicted.

**Results.**

| k | \|F\| | off-shell n₋ | at the symmetric minimiser n₋ / gap | kicked minimiser |
|---|---|---|---|---|
| 4 | 0.09 … 4.0 | 99 … 122 | 0 / 2.90 → 0.456 | — |
| 4 | 5.06 | 126 | 1 (saddle) | ΔE = −6.0e−3, n₋ = 0, gap 0.054 |
| 4 | 6.25 | 126 | 1 (saddle) | ΔE = −2.33, n₋ = 0 |
| 1 | 1.0 / 2.25 | 118 | 0 / 0.40, 0.038 | — |
| 1 | 4.0 … 6.25 | 126 … 134 | 2 (saddle) | ΔE = −1.1 … −5.9, n₋ = 0 |
| 16 | 1.0 … 6.25 | 112 … 118 | 0 / 5.29 → 0.973 | — |
| 64 | 1.0 … 6.25 | 102 … 112 | 0 / 7.03 → 2.45 | — |

**Verdict.**
- The off-shell negative modes (T136) are **absent at every constrained minimiser**.
- Increasing |F| produces a pitchfork bifurcation:
  - The symmetric stationary point becomes a saddle.
  - Below it lie symmetry-breaking minimisers with positive Hessian.
  - Their symmetry partners make the minimiser non-unique (BEDINGT: symmetry partners not constructed explicitly).
- Bifurcation points: |F|_b ∈ (2.25, 4.0) for k = 1, (4.0, 5.06) for k = 4, > 6.25 for k = 16 (gap at 6.25: 0.97) and k = 64 (gap 2.45).
  |F|_b grows monotonically with k, qualitatively as in H17. Whether it saturates is not determined (OFFEN).

**Interpretation, status separated.**
- *Evidence:* in this model, the spin instability **is transformed** into a multi-minimum structure of the classical
  constrained problem (symmetry breaking). It does not appear as an indefinite fluctuation operator at the minimiser.
- *Owner directive taken into account:* non-uniqueness is not an obstacle. Satz 14 shows that S_eff sums over all minimisers
  (smooth), and its curvature contains the Cov term.

## 5. Classical Schur complement vs exact quantum curvature (Rust `mc_curv`)

See §5a: results of the Monte Carlo test across the bifurcation (empirical evidence with error bars).

### 5a. Results (k = 4; 40 batches × 400 Metropolis sweeps per point; error = batch standard error)

**Prediction made before the measurement:**
- Below |F|_b: quantum ≈ classical at large β.
- Near and above |F|_b: a spike in the Var term.

| \|F\| | classical E_min'' | β = 32 | β = 8 | β = 2 |
|---|---|---|---|---|
| 3.24 | 30.70 | 31.86 ± 1.49 | 31.16 ± 1.46 | 27.74 ± 1.56 |
| 4.00 | 31.85 | 34.33 ± 1.12 | 34.43 ± 1.29 | 28.64 ± 1.71 |
| 4.84 | 32.68 | 32.99 ± 1.07 | 32.29 ± 1.18 | 23.76 ± 1.78 |
| 5.29 | −32.41 | 24.43 ± 2.53 | 27.31 ± 1.67 | 19.13 ± 2.48 |
| 5.76 | −38.00 | 6.02 ± 4.51 | 1.68 ± 4.97 | 10.98 ± 3.14 |
| 6.25 | −43.32 | −7.96 ± 8.47 | −0.87 ± 5.48 | 3.81 ± 4.14 |
| 7.29 | −52.58 | −70.6 ± 52.7 | −16.26 ± 6.23 | −17.91 ± 5.22 |
| 9.00 | −61.03 | −28.15 ± 7.48 | −27.23 ± 6.06 | −31.15 ± 6.79 |

**Findings (empirical evidence, n = 40 batches per point).**
- *Below the bifurcation* (|F| ≤ 4.84): quantum ≈ classical at β ≥ 8, within ≤ 2σ. At β = 2 the curvature is lowered by
  10–27 %, consistent with the Loewner bound (Cor. 1).
- *Classical side:* the jump of E_min'' to negative values from |F| = 5.29 on is the concavity of the minimum envelope over
  the symmetry-breaking branches (§4). It is not a negative fluctuation mode.
- *Quantum side:*
  - Integration smooths the classical jump. S_eff'' falls continuously and changes sign between |F| ≈ 6 and 7.
  - At |F| = 9, S_eff'' ≈ −28 … −31 at all three β, 4–4.6σ below zero.
- The Var term grows from ≈ 35 to 60–134, matching the predicted spike. At β = 32 and |F| = 7.29 the error is large
  (52.7). This is a sign of tunnelling between minima, and the sampling is not converged there.

**Verdict.**
- The prediction "quantum ≈ classical below |F|_b" is CONFIRMED.
- The instability **is preserved** in the Wilsonian S_eff for strong backgrounds, as non-convexity in the background
  parameter: Cov_Φ exceeds 1/k (Cor. 2). Below the bifurcation it is absent.
- Confidence 0.8. Main residual unknown: sampling convergence at β = 32 for |F| ≥ 6.25. The exact next probe is
  `mc_curv 4 32 2.7` with 4× more sweeps.
- This is no statement about the spectrum. By §6.1, H ≥ 0 holds independently of this.

## 6. Effect on vacuum, fluctuations and spectrum (status separated)

1. *Physical spectrum (EXTERN, OS/Lüscher; not re-read here).*
   - Reflection positivity of the Wilson action gives a positive transfer matrix, so H ≥ 0.
   - Classical negative modes **cannot** appear as negative energies or tachyons of the reconstructed theory.
   - The instability is removed in this sense, as a statement about the spectrum.
2. *Vacuum.*
   - The homogeneous chromomagnetic field is not the minimiser (Satz 15). Γ is convex (§2), so the "Savvidy minimum" is replaced by the
     convex envelope (Maxwell construction).
   - Reading this as an inhomogeneous ("domain") vacuum: OFFEN/EXTERN (Nielsen–Olesen–Ambjørn), not proven here.
3. *Fluctuations.*
   - In the Wilsonian S_eff the instability survives exactly where the conditional block fluctuation Cov_Φ(Qφ) exceeds 1/k
     (Cor. 2): as non-convexity or multimodality of the coarse weight.
   - Near bifurcations the Cov term carries the classically soft mode (gap 0.038 at k = 1, |F| = 2.25).
4. *Mass gap.*
   - None of the statements above implies a gap.
   - Proven so far: the instability gives no negative energy, it converts into minimiser multiplicity / convexification, and in the stable domain the interacting kernel
     contracts at L⁻² (T136).
   - The gap remains OFFEN. Precisely what is open is (IR) of T046 for the level-0 theory, i.e. clustering of the coarse
     observables under the convexified, multimodal coarse weight.

## 7. Reproduce

- `cd compute/ym_barrier`
- `~/.cargo/bin/cargo run --release --bin landau4d` (≈20 s)
- `~/.cargo/bin/cargo run --release --bin minimizer -- 4` (≈100 s)
- `~/.cargo/bin/cargo run --release --bin minimizer -- <k> 1.0 1.5 2.0 2.25 2.5`
- `~/.cargo/bin/cargo run --release --bin mc_curv -- <k> <beta> <a…>`
- No git commit. Date: 2026-12-05.

## 8. REFUTE corrections (independent refuter, 2026-12-05; these override the text above)

Probes the refuter ran:
- `landau4d`: table reproduced to every digit.
- `minimizer 4 1.0 2.25`.
- Commuting background with F = 0 as negative control: scratch copy of mc_curv, β = 8.

| Item | Verdict | Correction |
|---|---|---|
| Satz 14, Cor. 1, Cor. 4, §2 (finite volume) | confirmed | — |
| Cor. 2 | confirmed as a formula | ~~Applying it in §5a/§6.3 ("Cov exceeds 1/k")~~ is invalid: mc_curv uses e^{−βE} with a **nonlinear** penalty. The criterion actually measured is E[E_aa] < β·Var(E_a). |
| Cor. 3 | prototype | Needs a unique, non-degenerate minimiser mod gauge. The Gaussian case has non-compact φ, outside the hypotheses of Satz 14. |
| Cor. 4, last sentence | interpretation, not BEWIESEN | — |
| §2, Savvidy/Maxwell construction | BEDINGT/EXTERN | Constant F is not ⟨O⟩ of a lattice source; there is no infinite-volume control. |
| Satz 15 | BEDINGT (Landau-level theory not read) | "f² artefact" is from a single N = 8. Next probe: N = 12 at fixed f. |
| Satz 16, L97 "minimisers SD or flat" | research/EXTERN | T⁴ with \|Q\| = 1 has no SD connection (Braam–van Baal, EXTERN, not read). The Bogomolny bound does not transfer to the lattice models of §4/§5. |
| §4 "216 zero modes in every case" | ~~kill~~ → only at stationary points | Off-shell n_zero = 0. The off-shell n₋ counts come from a coordinate Hessian at non-critical points and are chart-dependent, so they are not intrinsic. |
| §4 "pitchfork" | prototype | k = 1 gives n₋ = 2, so it is not a simple Z₂ pitchfork. Only one kick was tried per point. Gap/energy column at \|F\| = 1 needs re-checking. |
| §5a measured quantity | confirmed in form | Var is the variance **within** a batch, which is biased low: slow and between-minima fluctuations are missing. The derivative is in a, not \|F\| = a², so convexity is chart-dependent. |
| §5a classical E_min'' | prototype | The single kick at a, a±h can switch branch. ~~"Concavity of the min envelope"~~ is wrong: a minimum over branches takes the curvature of the active branch. |
| §5a "consistent with the Loewner bound" | ~~kill~~ | Cor. 1 compares against E_μ[D²S], which holds trivially because Var ≥ 0. |
| §5a "instability preserved", "Var spike" | prototype | The F = 0 control already has a Var term of 62–70, so the spike is not specific. The control stays ≥ 0 (7.0 ± 3.5, 9.1 ± 4.2, 1.3 ± 4.0), which partly supports a nonabelian origin. σ figures corrected: \|F\| = 4 at β = 32 is 2.2σ; \|F\| = 9 at β = 32 is 3.8σ. |
| §6 "no negative energy … proven" | EXTERN-conditional (OS) | — |
| §6.3 "gap 0.038 carried by Cov" | OFFEN | mc_curv was run only at k = 4. |
| §4 "S_eff sums over all minimisers" | not a consequence of Satz 14 | Struck as a consequence. |

**Revised T137 verdict.**
- The core mathematics stands: Satz 14, Cor. 1/2/4, §2 in finite volume, Satz 15/16 core. Confidence 0.85.
- The physical interpretation in §5a is a prototype. Confidence 0.4.
- Next probes:
  1. Global or jackknife Var across batches.
  2. F = 0 control at a ∈ {4, 5, 6}.
  3. Periodicity of a up to 2π.
