# YM-T160 — Transport form of K1′ and K2: H⁻¹ Poincaré–Fisher without Fisher decay, measure-preserving lift, manifold version

Date: 2026-12-06. Input: owner directive "Autonomous Research Until Mathematical Closure". Builds on T159 (Sätze 87–91), T085 §1/§3,
T084 §3/§4, and T13-P10.2 (Otto–Reznikoff). T084–T159 are unchanged.

Rust: `compute/ym_barrier/src/bin/nongauss_angle.rs` (new) and `energy_angle.rs`, mode `pf`. The predictions were recorded in
`protocol/RESEARCH-LOG.md` before each run.

Convention: ‖h‖²_{−1,ν} := sup_g Cov_ν(g, h)²/E_ν|∇g|². No Poincaré inequality is assumed.

## 1. Satz 92 (transport bound for the H⁻¹ norm; BEWIESEN)

**Claim.** Let ν be a probability measure on a Riemannian manifold, h centred, and v a vector field with E_ν⟨∇g, v⟩ = E_ν[gh] for all
test functions g. In other words, −div_ν v = h: v is a velocity field of the continuity equation driven by h. Then
‖h‖²_{−1,ν} ≤ E_ν|v|².

*Proof.* Cov(g, h) = E⟨∇g, v⟩, then Cauchy–Schwarz. ∎

**Application to T159 Satz 91.** Set h = s_e = ∂_e log μ(y|x), so that ∂_eμ_x = s_eμ_x. Then C₋₁ ≤ sup_{x,e} E_x|v_{x,e}|² for **every**
velocity field that moves the fibre law μ_x to first order in the direction of μ_{x+te}.
- So K1′ only needs a *constructed* fibre transport with bounded kinetic energy (a coupling bound). The optimal v is not required.
- Gaussian case: v = Be (translation), giving equality.
- With the minimal choice v = ∇φ, the H⁻¹ norm equals the Otto–Wasserstein speed of x ↦ μ_x. That identification is EXTERN (Otto calculus,
  Benamou–Brenier); it is not used here.

**Contrast with T13-P10.2.** Otto–Reznikoff works with the mixed Hessian κ and the conditional constant ρ. It fails for Maxwell, because
ρ ~ 1/(g²L²) while κ ~ 1/g². That is the same frequency mismatch as in T159 Satz 90. The transport form is Gaussian-exact and therefore
not subject to this failure in the Maxwell control.

## 2. Satz 93 (measure-preserving lift, manifold version; BEWIESEN for smooth submersions)

**Setting.**
- (M, μ = e^{−V}vol) is a compact Riemannian manifold, V smooth.
- Φ: M → N is a smooth surjective submersion onto a Riemannian manifold. ρ = Φ_*μ, with disintegration μ_x.
- q(f) = E|∇f|². s(p) = inf{q(g) : E[g|Φ] = p∘Φ}.
- G := dΦ dΦᵀ (on T*N).

**(a) Divergence-score identity.** Let ξ be a vector field on N and X any lift with dΦX = ξ∘Φ. Then for ρ-a.e. x:

    (ξp)(x) = E_x[Xg] + Cov_x(g, div_μ X),      E_x[div_μ X] = div_ρ ξ.

*Proof.* For a test function h on N, integrate by parts on M:
∫ g·(ξh)∘Φ dμ = −∫ (Xg)·h∘Φ dμ − ∫ g·h∘Φ·div_μX dμ.
Integrating by parts on N, the left side equals −∫ (ξp)h dρ − ∫ p·h·div_ρξ dρ. The case g = 1 gives the second identity. Comparing the
two sides gives the first. ∎

The "mean-curvature centring" from T159 §6 is exactly the identity E_x[div_μX] = div_ρξ. It is now proved, not asserted.

**(b) Bound.**
- Take X = X_e^h, the horizontal lift at x, with |X_e^h|² = eᵀG⁻¹e.
- Set C_e(x) := ‖div_μX_e^h‖²_{−1,μ_x}, using the vertical (fibre) gradient.
- Then, by Cauchy–Schwarz with orthogonal horizontal and vertical parts,
  (e·dp)² ≤ (sup_F eᵀG⁻¹e + C_e)·E_x|∇g|².

**Consequence.**

    s(p) ≥ q(p)/K,    K := sup_x [ sup_{Φ⁻¹(x)}‖G‖ · sup_{|e|=1} ( sup_{Φ⁻¹(x)} eᵀG⁻¹e + C_e(x) ) ].

- For a Riemannian submersion (G = I), K = 1 + C₋₁, which is T159 Satz 91.
- Flat Gaussian case. The horizontal lift (e, 0) gives C_e = |Be|². The non-horizontal lift (e, Be) has div_μ = −eᵀΣ_x⁻¹x, which is
  constant on each fibre, so it falls under the measure-preserving-lift bound below. Both give K = 1 + ‖B‖² exactly (T159 Satz 87).
  Refuter correction: an earlier version said "C_e = 0" here.

**Measure-preserving lift.** If some lift X_e (not necessarily horizontal) has fibre-constant div_μX_e, the covariance term vanishes and
(e·dp)² ≤ E_x|X_e|²·E_x|∇g|². One construction therefore yields K1′ together with its manifold version.

**Status.**
- BEWIESEN for smooth submersions of compact manifolds.
- For the lattice gauge block map, BEDINGT on two things: (i) a submersion on a full-measure open set, with integrable G⁻¹ singularities
  at reducible or singular strata; (ii) a finite distortion sup‖G‖·sup eᵀG⁻¹e. Both are OFFEN.

## 3. Satz 94 (H⁻¹ Poincaré–Fisher; BEWIESEN). The Fisher-decay rate of T085 §3 is replaced by a single-time transport contraction

**Setting (T085 §1).**
- Fibre F_b with law μ_b.
- Kernel k(x, y), smooth and positive. Y lives on a flat or compact Riemannian space.
- A = K*K, with a its top eigenvalue on fibre-centred functions.

Define

    C₁ := sup_{x,b} sup_{e∈TF,|e|=1} ‖e·∇_{F,x} log k(x,·)‖²_{−1, k(x,·)},
    C₁′ := sup_{y,b} sup_{|e′|=1} ‖e′·∇_y log k(·,y)‖²_{−1, μ_b(·|y)},

where the second norm uses the fibre gradient.

**Claim.** a ≤ √(C₁C₁′). Hence E Var(f|Y,B) ≥ (1 − √(C₁C₁′))·E Var(f|B).

*Proof.*
1. ∇_yKf(y) = Cov_{X|y}(f, ∇_y log k(X,y)), so E|∇Kf|² ≤ C₁′·E|∇_F f|².
2. ∇_{F,x}Af(x) = Cov_{Y|x}(Kf(Y), ∇_x log k(x,Y)), since ∫k dy = 1. So E|∇_F Af|² ≤ C₁·E|∇Kf|².
3. For an eigenfunction Af = af: a²E|∇_F f|² ≤ C₁C₁′·E|∇_F f|². Here E|∇_F f|² > 0, because f is non-constant on the connected
   fibre. ∎

Hypothesis: F_b is compact, or A is compact with a smooth kernel. For non-compact fibres a Weyl sequence does not carry the gradient
inequality over (refuter addition).

Unlike T085, no fibre Poincaré constant C_P is needed, no Weyl sequence (A is compact and smooth), and no integration by parts on the
fibre.

**Into T084 §3/§4.** Since E_τ(f) ≥ E Var(f|Y)/(2τ) ≥ E Var(f|Y,B)/(2τ):

    E_τ(f) ≥ (1 − √(C₁C₁′))·‖Qf‖²/(2τ),

for any τ. This replaces 1/(1+M*).

**Gaussian evidence (pf mode).** Free scalar field, d = 3, dyadic coordinates as in T159, fine fibre given all block data, Y = the full
field at time τ. sup_K of the a-bound:

| τ | ℓ=2 | 4 | 8 | 16 | 24 |
|---|---|---|---|---|---|
| ℓ/4 | 0.243 | 0.216 | 0.210 | 0.2084 | 0.2081 |
| ℓ/2 | 0.059 | 0.047 | 0.044 | 0.0434 | 0.0433 |
| ℓ | 0.0040 | 0.0030 | 0.0027 | 0.0026 | 0.0026 |

The table shows sup_K √(C₁(K)C₁′(K)). This is legitimate: the K-sectors are independent and maximal correlation tensorises. The
theorem's literal constant √(sup C₁·sup C₁′) is slightly larger (ℓ = 4, τ = ℓ: 4.7e−3 vs 3.0e−3).

An independent dense check by the refuter gives the following. The exact top eigenvalue a (largest canonical correlation squared) lies
below the bound everywhere. It is equal to the bound at τ ≤ ℓ/2; at τ = ℓ it is 3.8e−3 vs 4.0e−3.

The values are uniform in ℓ = ℓ★/a and saturate. The prediction (uniformly < 1) is confirmed.

**Contrast with T085 §3.** There, C_P·J_a ~ ℓ★/a → ∞, which forced a Fisher-decay obligation. What drops out is the specific 1/τ
Fisher rate and the factor C_P.

Refuter correction: the decay content remains. In the Gaussian case, C₁(τ) ≈ e^{−2τω_min,F} with ω_min,F ≈ π/ℓ★, and C₁ → 1 at
τ = a. So C₁C₁′ < 1 at τ ≍ ℓ★ is still a contraction of fibre perturbations over ℓ★/a time steps, now in transport form.

The condition is only *sufficient* for the remaining T084 §5 obligation ρ(X,Y|B)² ≤ 1−η, and it is sharp for Gaussians. It is a
reformulation, not a weakening.

**New precise form of K2 (interacting; OFFEN).** sup C₁(τ)C₁′(τ) ≤ 1 − δ at some τ ≍ ℓ★, uniformly in a and L.
- Content: the time-τ vacuum transfer kernel forgets fine (fibre) perturbations of the initial data in the H⁻¹/transport sense.
- By Satz 92 it suffices to construct a coupling, i.e. a velocity field, with kinetic energy ≤ (1−δ).
- This replaces the T085 §3 obligation "J_{ℓ★} ≤ K/ℓ★" and the T088 ρ_j² route for d*. T088 remains valid but is no longer needed.

## 3a. Satz 95 (synchronous coupling bounds C₁; own derivation, not yet refuted, so Vermutung/prototype)

**Setting.** X_t is the ground-state diffusion of the KS vacuum (generator −κL_μ, drift ∇log Ω²). J_t = ∂X_t^x/∂x·e is the derivative flow
along a fine direction e, with dJ = −κ·Hess V(X_t)J dt and V = −2log Ω.

**Claim.**
- v(y) := E[J_τ|X_τ = y] solves the continuity equation of τ ↦ law(X_τ^{x+te}) at t = 0.
- Hence, by Satz 92 and Jensen, C₁(τ) ≤ sup_x sup_e E|J_τe|².

**What this means.**
- K2 follows from an *averaged* contraction of the derivative flow along fine directions, E|J_τe|² ≤ 1−δ.
- That is weaker than T085 §3 route (i), which needs sup‖D_xZ‖ ≤ 1 + o(1), and it needs no ∇V terms.
- The obstruction is visible: J can rotate from fine into soft coarse directions, through the nonlinear terms of Hess V. There it decays
  only at the rate of the gap. At ℓ★Λ = O(1) the leakage is not perturbatively small.
- This is the same core as K1, now in the time domain. It is not a DO-NOT-RE-ATTACK case: T067 excludes only *pointwise ambient*
  Bakry–Émery, while here averaged fibre contraction is needed.

**Refuter (2026-12-06): confirmed in flat space (ℝⁿ, U(1) torus), prototype on SU(N), confidence 0.85.**
- The flow equation dJ = −κHess V·J dt holds only for additive noise. On link manifolds, use the damped parallel transport W_τ with
  dW = −κ(Ric + Hess V)W dt; then C₁(τ) ≤ sup E|W_τe|². This is Bismut–Elworthy–Li (EXTERN, not searched), and Ric_SU(N) > 0 helps.
- K2 needs sup E|W_τe|²·C₁′(τ) ≤ 1−δ, not E|J|² ≤ 1−δ alone.
- Ω > 0 must be smooth.

**Next probe (superseded).** Refute Satz 95. Then measure E|J_τe|² in the U(1) and SU(2) two-plaquette model (be_two_plaq ground state) for the
leakage.

## 4. Non-Gaussian falsification test of T159 Sätze 89/91 (EMPIRISCH)

**Model.** V(x,y) = x²/2s_x + (y−bx)²/2s_z + λcos(2y−x) + κx²y²/2 on a box. Finite-difference Dirichlet form; exact discrete Schur
complement. C₋₁ is a discrete H⁻¹ solve; C is Var/gap.

**Results (grids 16/24/32).**
- inf s/q ≥ 1/(1+C₋₁) in all 5 cases and on all grids. The slack is +5.6·10⁻⁵ to +0.19.
- The Gaussian case (λ = κ = 0) has slack → 0, decreasing like O(h²): 1.4e−3, 1.7e−4, 5.6e−5. So the bound is sharp.
- C₋₁ ≤ C everywhere. Case 3: C is degenerate (1/(1+C) ≈ 0) through the tail columns, while C₋₁ stays finite. This illustrates why the
  variance criterion is too coarse.
- Case 4 (b = 0, purely nonlinear coupling) is also covered.
- Caveat: a discrete test of a continuum statement. A pivot floor of 1e−15·max diag is used in regions where the density underflows.

## 5. Structural consequence (reduction; not a closure)

Within R1-H, K1′ and K2 are now both transport bounds (H⁻¹ scores) on vacuum conditional laws:

| Item | Object | Gaussian | Interacting |
|---|---|---|---|
| K1′ | coarse score in the fine conditional μ_{y\|x}, C₋₁ < ∞ | ‖B‖² ≤ 0.29 | OFFEN |
| K2 | fine score in the transfer kernel, C₁C₁′ < 1 at τ ≍ ℓ★ | ≤ 0.21 (τ = ℓ/4) | OFFEN |
| K1 | gap of the coarse marginal Q_*μ (m_B) | — | OFFEN (contains the full IR problem, T084 G2/G8) |

- Neither K1′ nor K2 distinguishes Maxwell from SU(2), since both are satisfied for Maxwell. **The gap is carried by K1 alone** (control,
  consistent with T158).
- K4 (the composition bound T13-P11.1) is not touched. K5 (continuum) is not touched.

## 6. Status table

| Item | Status |
|---|---|
| Satz 92 transport bound for H⁻¹ | BEWIESEN |
| Satz 93(a) divergence-score identity (manifold, any lift) | BEWIESEN (smooth submersion, compact) |
| Satz 93(b) s ≥ q/K with distortion K | BEWIESEN; for the lattice block map BEDINGT (submersion regularity, finite distortion: OFFEN) |
| Satz 94 H⁻¹ Poincaré–Fisher a ≤ √(C₁C₁′) | BEWIESEN |
| Gaussian a-bound uniform in ℓ | EMPIRISCH (finite K-grid, ℓ ≤ 24, power iteration) |
| T159 Sätze 89/91 non-Gaussian | EMPIRISCH supported |
| K1′ interacting (C₋₁) | OFFEN |
| K2 interacting (C₁C₁′ < 1) | OFFEN, new form |
| T159 hypothesis "H⁻¹ removes Fisher decay" | partly: rate and C_P removed; decay content remains (reformulation, Gaussian-sharp) |
| K1, K4, K5 | OFFEN, unchanged |

## Reproduce

Working tree on commit 544c9aa, rustc 1.100.1. sha256 prefixes: energy_angle.rs d45f5928ae19f514, nongauss_angle.rs 840b67a2ce4102c8.

    cd compute/ym_barrier
    cargo build --release --bin energy_angle --bin nongauss_angle
    ./target/release/energy_angle pf
    ./target/release/nongauss_angle

`energy_angle pf` takes about 20 s and `nongauss_angle` about 3 s.

## Refuter (fresh context, 2026-12-06)

- Verdict: prototype. Theorems correct after the corrections (0.85); the headline "obligation removed" was overclaimed (0.25).
- Corrections adopted: C_e = 0 corrected; compactness hypothesis added to Satz 94; per-sector sup stated; decay content made explicit.
- Provenance: the transport/H⁻¹ reading is Otto calculus. The mechanism "gradient or Wasserstein contraction bounds maximal correlation" is known (Bakry–Émery commutation, Ollivier, Mehler). Status: EXTERN technique, no search log, so "not searched".
