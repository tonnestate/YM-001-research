# YM-T204 — R1: one-loop twist stiffness executed (slab and fully pinned box)

Date 2026-12-10. Labels: BEWIESEN / BEDINGT / EMPIRISCH / OFFEN / EXTERN. Theorem A: NOT ESTABLISHED.

## 1. Setup (actually computed)
- **Model.** SU(2) with an abelian background U_k(t,x) = exp(iθ(t)σ3/2), θ(t) = εt/T, U_0 = 1. This is a constant chromo-electric field ε/T in all (0,k) planes. The tree stiffness is F''_tree = (β/4)·#{(0,k) plaquettes}/T².
- **Fluctuations.** Background Feynman gauge. The charged sector is W±, adjoint charge 1. In the ε-independent neutral sector, F''_1 is:
  F''_1 = 2[log det Δ0(ε)]''(0) − (24/T²)·tr Δ0(0)^{−2}
  (4 polarizations − 2 ghosts = net 2 orbital; spin eigenvalues 2λε/T with λ ∈ {±√3, 0, 0}).
- **Geometries.**
  - (a) Slab: spatially periodic L³, Dirichlet at t = 0, T. Exact per spatial momentum, tridiagonal in t.
  - (b) Fully pinned box: Dirichlet on all faces, boundary-face links pinned at θ(t). Exact sine eigenbasis, Δ' = Σ_k τ1 ⊗ A_k (cross terms k ≠ k' vanish exactly), partial fractions, O(ℓ⁴).
- **Normalisation.** R(ℓ) = F''_1 / c with c = (3/4)L³/T (slab) or c = (3/4)L(L+1)²/T (box), so β_eff(ℓ) = β + R(ℓ). L = T = ℓ.
- **Code.** solver/ym_oneloop_twist/{main.rs, box.rs}. Results in results/ym_oneloop_twist.txt, ym_oneloop_box.txt and ym_oneloop_twist_split.txt.

## 2. Results (EMPIRISCH, exact sums in double precision, deterministic)
| ℓ | slab slope ΔR/ln2 | box slope ΔR/ln2 |
|---|---|---|
| 8 | −0.57330 | −0.38957 |
| 16 | −0.43079 | −0.47203 |
| 32 | −0.39579 | −0.46890 |
| 64 | −0.38267 | −0.44081 |
| 128 | −0.37686 | −0.41487 |
| 256 | — | −0.39695 |
| 512 | — | −0.38577 |

- **Target.** −11/(3π²) = −0.371511.
- **Slab.** The deviation halves per doubling (O(1/ℓ)). Richardson (64, 128) gives −0.37105. The fit with α·ln ℓ + b + d/ℓ + e/ℓ² gives α = 0.37155.
- **Box.** The deviation ratios 1.70 and 1.78 point to O(ln ℓ/ℓ) boundary corrections. Fits from ℓ ≥ 32/64 give α ∈ [0.3683, 0.3765] and bracket 0.3715.
- **Edges.** No additional edge/corner logarithm in F'' is visible at the ≈1 % level.
- **Split of the slab.** The spin part has ln coefficient −0.4053 = −4/π² (diamagnetic/paramagnetic); the orbital part has +0.0338 = +1/(3π²).

**Conclusion (EMPIRISCH, consistent with EXTERN one-loop asymptotic freedom):** At one loop, the twist stiffness decreases by 11/(3π²) per e-fold, i.e. φ = 1, in both geometries. This exceeds the R1 thresholds 0.2477 (κ = 2, φ > 2/3) and 0.1858 (κ = 4). Faces and edges change only O(ln ℓ/ℓ) terms.

## 3. Dual certificate W = ½CBx (owner construction, checked)
- **BEWIESEN (Gaussian, elementary).** For x ~ N(0, C), C = K⁻¹, the score of W = ½CBx is Y_W = Wᵀ Kx − div W = ½(xᵀBx − Tr BC) = J2. Hence Cov(J2, Y)²/Var Y = Var J2 = ½Tr(CBCB), with no factor loss. The T203 loss to 1/2 is a property of deterministic arrays, not of the dual method.
- **BEWIESEN (gauge averaging).**
  - Assumptions: G0 is compact and preserves the measure and div_Haar, and J is G0-invariant.
  - Let W̄ = ∫ h_*W dh. Then Y_{W̄} = ∫ Y_W∘h⁻¹ dh.
  - Cov(J, Y_W∘h⁻¹) = Cov(J∘h, Y_W) = Cov(J, Y_W).
  - Var(Y_{W̄}) ≤ ∫ Var(Y_W∘h⁻¹) dh = Var(Y_W) (Jensen/Cauchy–Schwarz).
  - So gauge averaging does not degrade the certificate.
- **EMPIRISCH, scheme-dependent caveat** (shift test θ→ε(t/T−½): E-log 2/π² unchanged, so its origin is not the uniform twist shift; dependence on gauge-fixing/ghost ε-terms is asserted, not probed).**
  - In the background-gauge computation, "V" = 2 tr GΔ'GΔ' + (24/T²) tr G² (ghosts subtracted) has slab ln coefficient 0.57423 = 17/(3π²).
  - "E" = 2 tr GΔ'' has +0.2026 ≈ 2/π² (fits n = 9–13, residual ≤ 5e−7).
  - Only F'' = E − V is invariant (ln coefficient −11/(3π²)).
  - The E/V split moves with the gauge-fixing and ghost ε-dependence and with the choice of twist parametrisation. In the pinned box, E and V each grow like ℓ²·c (a pure-gauge part, since constant θ is pure gauge on the open box) and cancel in F''.
  - **Consequence for the R1 wording.** The decisive quantity is the stiffness H = v − Var J, not Var J alone. A bound on Var J only helps if v is controlled with the same logarithmic accuracy. In the background-gauge parametrisation, v carries a log at one loop. Correction to manuscript line 273 recorded as OFFEN: R1 must be stated for H (equivalently for Var J − (v − v_tree)).

## 4. What remains OFFEN for R1 (precisely)
- (i) **Nonperturbative extension.**
  - Needed: the Wilson-measure score Y_W = D_W S − div_Haar W with W̄ gauge-averaged, and a bound on the nonlinear residual Var J − Cov(J, Y_W̄)²/Var Y_W̄ that is uniform in ℓ and β along the whole RG flow.
  - One loop is valid only while β_eff(ℓ) = β − (11/(3π²)) ln ℓ + … ≫ 1. The window ends exactly where R1 must still hold.
  - This is Bałaban-type control (R2/UV_Q/BF) and is not provided here.
- (ii) **Exact Wilson Hessian with link-placed polarisations.**
  - The computation uses the continuum-structured operator −D²δ_{μν} + 2iF_{μν}, with all polarisations on site-Dirichlet sets.
  - The ln coefficient is universal (EXTERN: SF one-loop, Lüscher–Narayanan–Weisz–Wolff 1992). Lattice polarisation placement changes only O(1) and O(1/ℓ) terms; this is not checked here.
- (iii) Analytic proof of the box asymptotics (currently a fit).
- All other obligations are unchanged: R2, IR_Q, UV_Q, ρ_fib, BF, O1 (ψ_F clause) and E1′. AVG_G measure clause per T202.

## Reproduce
`export PATH=$HOME/.cargo/bin:$PATH; cd solver/ym_oneloop_twist; rustc -O -o ol main.rs; rustc -O -o box box.rs;`
`./ol 4 8 16 32 64 128; ./box 4 8 16 32 64 128 256 512` (box 512 takes ≈ 1m50s on 8 threads). rustc stable, 2026-12-10.

## Nachtrag — refuter verdict (fresh context, 2026-12-10)
- **(1) Formula and normalisation: CONFIRMED, 0.92.** Correction: the spin part (−4/π²) is the paramagnetic part, not "dia-/paramagnetic".
- **(2) Implementation: CONFIRMED, 0.95.** An independent brute force (full complex covariant Laplacian, slogdet, finite difference in ε) reproduces slab ℓ=4 and box ℓ=4/6/8 to 6 digits.
- **(3) Fits.**
  - Slab: CONFIRMED, 0.93 (α ∈ [0.3710, 0.3728] across 4 ansätze).
  - Box: PROTOTYPE, 0.75. The window is fit-dependent, and some fits interpolate exactly with 4 parameters on 4 points.
  - Retracted: "no edge log at ~1 %". By power counting, edge terms enter R only as O(ln ℓ/ℓ²), so the statement was nearly vacuous.
  - Next probe: box at ℓ = 384/768/1024, refit with b + ln ℓ/ℓ + 1/ℓ + 1/ℓ².
- **(4) §3 lemmas: CONFIRMED (conditional), 0.9.** Missing hypotheses added:
  - B = Bᵀ.
  - Var Y_W̄ > 0.
  - Integrability (Fubini) for the averaging.
- **(5) R1 wording for H = v − Var J: CONFIRMED, 0.9** (from F'' = ⟨S''⟩ − Var S').
- Supporting narrative: RESEARCH, 0.5. Corrections:
  - The ℓ²·c growth of E and V also occurs in the slab, with coefficient 0.15964 in both. It is the seagull/Ward cancellation, not specific to the pure gauge of the box.
  - The E ln coefficient is ansatz-dependent, 0.196–0.209; identifying it as 2/π² is not established.
  - 17/(3π²) = 0.57415, not 0.57423.
  - Scheme dependence is not shown (a time-link twist parametrisation in the same geometry is unprobed).
