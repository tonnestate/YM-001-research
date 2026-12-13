# YM-T206 — Exact residual compensation: identity, variational stiffness, Bochner residual, large-field density, Cauchy transfer R2→R1, nonperturbative SF steps

Date 2026-12-10. Labels: BEWIESEN / BEDINGT / EMPIRISCH / OFFEN / EXTERN. Theorem A: NOT ESTABLISHED. No obligation removed.

## 1. The owner identity (Satz 232, BEWIESEN)
**Setting.**
- Ω = SU(2)^{links} (dynamic links), with dμ = Z⁻¹e^{−S} dHaar and S smooth.
- W is a smooth vector field on Ω, D_W its derivative, and div = div_Haar (bi-invariant volume).
- Y_W := D_W S − div W.

**Integration by parts.** On the compact manifold without boundary, ∫ D_W(f e^{−S}) dHaar = −∫ f e^{−S} div W dHaar. Hence
E[D_W f] = E[f·Y_W] for every smooth f, and E[Y_W] = 0 (take f = 1).

**Consequence.** With J_c = J − EJ:
E[(J_c − Y_W)²] = Var J − 2E[J_c Y_W] + E[Y_W²] = Var J − 2E[D_W J] + E[Y_W²].
This is the owner identity, exact for the interacting Wilson measure.

**Stiffness.** With H_l = (E[S″] − Var J)/c_l (twist identity T203):
H_l = A_l(W) − ρ_l(W), where ρ_l(W) := E[(J_c − Y_W)²]/c_l ≥ 0.

Hence:
- (a) A_l(W) ≥ H_l for every W. The certificate is an upper bound on the stiffness.
- (b) H_l − H_{2l} = [A_l(W) − ρ_l(W)] − [A_{2l}(W′) − ρ_{2l}(W′)] ≥ A_l(W) − A_{2l}(W′) − ρ_l(W). This is the owner inequality; it also allows different W at the two scales.
- (c) **Precise content.** The scale 2l enters only through the variational upper bound A_{2l}(W′). The scale l needs a rigorous upper bound on the residual ρ_l(W). Inequality (b) is therefore exactly as strong as the two separate statements "H_l ≥ A_l − ρ̄_l" and "H_{2l} ≤ A_{2l}". No information is lost, and none is gained without a bound on ρ_l.

## 2. Exact interacting correction of W = ½CBx (Satz 233, BEWIESEN at finite volume)
**Generator.** L = Δ_Haar − ⟨∇S, ∇·⟩ is self-adjoint on L²(μ). It has compact resolvent and a simple eigenvalue 0 (Ω is connected), so its spectral gap is λ_1(l, β) > 0.

**Optimal field.** Let ψ* = −L⁻¹J_c (mean zero) and W* := ∇ψ*. Then Y_{W*} = ∇ψ*·∇S − Δψ* = −Lψ* = J_c. Hence:
- ρ_l(W*) = 0, A_l(W*) = H_l, and H_l = min_W A_l(W).
- The minimiser is unique among gradient fields. Arbitrary W differ from it by fields with Y = 0 (μ-divergence-free fields).

**Gaussian check.** For S = ½xᵀKx and C = K⁻¹:
- The gradient minimiser is W_G = Nx, where N solves the Lyapunov equation NK + KN = B, and tr N = ½ tr(BC).
- The owner field ½CBx differs from W_G by a μ-divergence-free field: both have Y = J_2.
- So "the interacting correction of ½CBx" is exactly ∇(−L⁻¹J_c) − ½CBx modulo μ-divergence-free fields.

**Residual of any trial field.** For W = ∇φ, ρ_l(W) = ‖L(ψ* − φ)‖²/c_l. With the elementary bound ‖L⁻¹‖ = 1/λ_1:
ρ_l(W) ≥ λ_1²‖ψ* − φ‖²/c_l.
An upper bound on ρ_l needs control of ‖L(ψ* − φ)‖ = ‖J_c − Y_{∇φ}‖, i.e. of how well the trial score reproduces J nonperturbatively.

## 3. Bochner form of the residual (Satz 234, BEWIESEN, Bakry–Émery Γ2 identity on a weighted compact Riemannian manifold)
For u smooth, ∫(Lu)² dμ = ∫ (‖∇²u‖²_HS + Ric(∇u, ∇u) + Hess S(∇u, ∇u)) dμ.

**Consequence.** For W = ∇φ and u = ψ* − φ:
c_l ρ_l(W) = E[‖∇²u‖²] + E[⟨∇u, (Ric + Hess S)∇u⟩].

**Geometry.**
- In the chart exp(iX·σ/2), SU(2) is a 3-sphere of radius 2, so Ric = ½ per link.
- A plaquette contributes β(1 − cos(φ/2)) in its class angle φ. Its curvature in φ is (β/4)cos(φ/2), which is negative exactly when ½tr U_p < 0, the large-field plaquettes.
- ~~So the residual splits into a small-field part, controlled by Ric + Hess S ≥ ½ − O(β·large-field indicator), and a large-field part.~~ (KILLED, see Nachtrag: commutator terms make Hess S negative in small fields too.)

## 4. Large-field density, uniform in volume (Satz 235, BEWIESEN, elementary)
**Statement.** For the Wilson measure on any periodic 4D lattice box, with N_l/N_p = 2/3, and every β > 0:

⟨s̄⟩ := N_p⁻¹ Σ_p E[1 − ½ tr U_p] ≤ min_{0<r≤π/2} [ (2/3) ln(2π/(r − sin r)) + 2βr² ] / β ≤ (ln β + 4.118)/β (closed form only for β ≥ 3.27; see Nachtrag).

Hence the expected fraction of large-field plaquettes (½ tr U_p ≤ 1 − δ) is ≤ (ln β + 4.118)/(βδ).

**Proof.**
1. φ(β) = log Z(β) is convex, φ(0) = 0 (Haar normalised) and φ′ = −N_p⟨s̄⟩.
2. Convexity gives 0 = φ(0) ≥ φ(β) − βφ′(β), i.e. βN_p⟨s̄⟩ ≤ −φ(β).
3. Restricting every link to the geodesic ball B_r around 1 gives Haar(B_r) = (r − sin r)/(2π), and every plaquette angle is ≤ 4r, so s_p ≤ 1 − cos 2r ≤ 2r². Hence −φ(β) ≤ N_l ln(2π/(r − sin r)) + 2βr²N_p.
4. The asymptotic form follows with r² = 1/(2β). The minimum was checked numerically against the closed form, e.g. β = 8: 0.7743 vs 0.7747. ∎

**Remarks.**
- The bound is sharp only up to ln β (true value 3/(4β) at weak coupling, MC at β = 8: 0.095). The ln β is the gauge-orbit entropy lost by the one-sided convexity step.
- The suppression is polynomial (Markov), not exponential. It does not replace Bałaban's large-field bounds.
- (EXTERN, not ZITAT: Bałaban's CMP 1983–89 UV-stability results are not read here.)
- What §3 needs is E[1_{LF}·‖∇u‖²·β]. The polynomial density alone does not control this because of the factor β. This is recorded precisely as the remaining large-field obligation (part of R2/UV_Q).

## 5. Cauchy transfer: quantitative R2 ⇒ R1 (Satz 236, BEWIESEN given the stated hypothesis)
**Setting.** Let G_l(ε) := log Z_l(ε) − log Z_l(0) for the SF block with the symmetric twist θ0 ∓ ε/2, θ0 = π/l.
- Z_l is entire in ε: a finite-dimensional compact integral of an entire integrand.
- Hypothesis (R2_l^η): Z_l has no zeros on the complex disc |ε| ≤ r_l = κπ/l, and there is a reference G_l^ref (e.g. renormalised perturbation theory) with sup_{|ε| ≤ r_l} |G_l − G_l^ref| ≤ η_l.

**Cauchy estimate.** |G_l″(0) − G_l^ref″(0)| ≤ 2η_l/r_l². With c_l = (3/4)l²:
|H_l − H_l^ref| ≤ 2η_l/(c_l r_l²) = 2η_l/(0.75 κ²π²) = 0.2702·η_l/κ².

**Consequence.** If the reference steps satisfy H_l^ref − H_{2l}^ref ≥ threshold + m_l, then R1 holds at (l, 2l) provided
0.2702(η_l + η_{2l})/κ² < m_l.
- With the one-loop margin m_l ≥ 0.0877 (l ≥ 8, κ = 2 budget, T205) and κ ≤ 1 (holonomy limit, T206 §6.1), this needs η_l + η_{2l} < 0.325.
- So it is sufficient to compare twisted/untwisted free-energy differences to the reference with absolute error ≈ 0.16 per block, uniformly along the trajectory, on a zero-free complex disc of radius π/l.

**Status.**
- This is a quantitative form of R1 ⇐ R2 restricted to the twisted free-energy difference, which is not volume-extensive. R1 and R2 both remain as obligations.
- The zero-free disc and the η-bound are OFFEN; they are R2.

## 6. Nonperturbative SF step measurement (EMPIRISCH; code solver/ym_sf_mc/main.rs, results results/ym_sf_mc.txt)
**6.1 Holonomy constraint (EMPIRISCH by cooling, see Nachtrag 2; anomaly from the earlier asymmetric code).**
- With twist ε0 = 1 at ℓ = 4, the abelian linear background is not the global minimum: the cooled action is 1.955 against 5.992 classically.
- Reason: the class of Lθ(t) passes through the centre, and the Weyl-reflected path is shorter. Predicted action ratio (2.28/4)² = 0.325, measured 0.326.
- So the twisted SF background is the global minimum only if L(θ0 ± ε/2) ∈ (0, 2π). This also bounds the real twist range of every stiffness definition, and the disc of §5 (κ_D ≤ 1 for θ0 = π/L).

**6.2 Estimator.**
- Symmetric twist θ0 ∓ ε/2 with θ0 = π/ℓ. Time reflection gives F′(0) = 0.
- Ĥ_ℓ = β + (⟨∂_εS⟩_{ε0}/ε0 − tree(ε0))/c_ℓ, where tree(ε0) = 3ℓ³(β/2) sin(ε0/2ℓ)/ε0 is subtracted exactly, and ε0 = π/ℓ.
- Algorithm: Kennedy–Pendleton heat-bath + 2 overrelaxation sweeps per measurement, 300 thermalisation sweeps, 8 independent chains (s.e. from the chain means).

| β | ℓ | Ĥ_ℓ | s.e. | step 4→8 |
|---|---|---|---|---|
| 3 | 4 / 8 | 1.5807 / 1.2409 | 0.0050 / 0.0187 | **0.340 ± 0.019** |
| 4 | 4 / 8 | 2.6367 / 2.3536 | 0.0067 / 0.0187 | **0.283 ± 0.020** |
| 8 | 4 / 8 | 6.7089 / 6.3846 | 0.0110 / 0.0331 | **0.324 ± 0.035** |
| 8, ε0 halved | 4 / 8 | 6.7606 / 6.4315 | 0.0139 / 0.0511 | 0.329 ± 0.053 |

- At all three β the step lies above the κ = 2 threshold 0.1717 by more than 2 s.e. At β = 3 the margin is 8.8σ.
- β = 3 is not perturbative (Ĥ_8 = 1.24).
- Halving ε0 shifts Ĥ by ≈ 0.05 but leaves the step unchanged.
- **Anomaly (open).** At β = 8 the measured step 0.324 is about twice the exact one-loop step 0.168 of T205. The two stiffness definitions differ (symmetric finite-field here vs. asymmetric ε → 0 there), and ℓ = 4 is lattice-dominated. The pre-registered prediction "≈ one-loop" FAILED. The cause is not separated.

**Scope.** This is evidence at ℓ ≤ 8 only. It is not a bound uniform along the trajectory. ℓ = 16 runs are appended when finished.

## 7. Owner's constructive residual elimination (Satz 237, BEWIESEN; Satz 238, BEWIESEN standard; Satz 234 repaired)
**Satz 237.**
- Definitions: P_i = E[·|all links except i] (orthogonal projection on L²(μ)), r_0 = J − EJ, h_i = (I − P_i)r_{i−1}, r_i = P_i r_{i−1}.
- Then ‖r_i‖² = ‖r_{i−1}‖² − ‖h_i‖², and Var J = Σ_{i≤m}‖h_i‖² + ‖r_m‖² exactly.
- Local score field: let w_i be the conditional density of link i. Then ∫ w_i h_i dg = 0. Solve −Δ_G u_i = w_i h_i by spin-j projection, with eigenvalue j(j+1) in the chart exp(iX·σ/2) (S³ of radius 2: k(k+2)/4 with k = 2j). Set W_i = w_i⁻¹∇u_i.
- Then Y_{W_i} = −w_i⁻¹ div(w_i W_i) = h_i, and for W = Σ_i W_i, Y_W = r_0 − r_m.
- Consequently ρ_l(W) = ‖r_m‖²/c_l and A_l(W) = H_l + ‖r_m‖²/c_l. The elimination represents H exactly but gives no independent evaluation of the expectations in A_l.
- **Residual = autocorrelation (exact).** Let K = P_N⋯P_1. A forward heat-bath sweep acts on functions as K*, a backward sweep as K. After k forward–backward double sweeps of elimination, ‖r‖² = ⟨r_0, (K*K)^{2k} r_0⟩ = C(2k), the lag-2k autocorrelation of J in the alternating heat-bath chain.

**Satz 234 repaired.**
- No curvature assumption is needed: ρ_l(W_k) = C(2k)/c_l.
- C(2k) → 0 because ∩ ran P_i = constants (connected Ω), so ‖K*K‖ < 1 on L²_0 at finite volume.
- The Bochner identity remains true. Its small/large-field split stays KILLED.

**Satz 238 (standard).**
- Σ_i E[Var_i f] = Σ_i ‖(I − P_i)f‖² is the Dirichlet form of the random-scan heat bath, with gap γ_HB.
- Then Var f ≤ γ_HB⁻¹ Σ_i E[Var_i f] (Efron–Stein form).
- A uniform γ_HB > 0 is the single-link analogue of (BF). (BF) is the block-cover version Var(F|C) ≤ K_BF Σ E Var(F|C, Z^{(i)}) in the manuscript; it feeds (ρ_fib) via (ρ* < 1) ∧ (BF).

**Measured elimination (EMPIRISCH; results/ym_sf_elim.txt; ε = 0, pure alternating heat bath, 8 chains):**

| ℓ, β | Var J/c | τ_int | C(2k)/C(0): k = 1 | 2 | 4 | 8 | 16 |
|---|---|---|---|---|---|---|---|
| 4, 3 | 2.89 | 1.08 | 0.140 | 0.032 | ≤ noise | | |
| 4, 8 | 7.87 | 1.06 | 0.139 | 0.016 | ≤ noise | | |
| 8, 3 | 7.91 | 2.36 | 0.328 | 0.182 | 0.066 | 0.017 | 0.008 |
| 8, 8 | 22.84 | 2.29 | 0.344 | 0.172 | 0.052 | 0.019 | 0.011 |

- Observed scaling: Var J/c ≈ 0.36βℓ (boundary-current variance ∝ βℓ³ over c ∝ ℓ²), and τ_int roughly ∝ ℓ and β-independent at these sizes.
- The required elimination depth for ρ_l < δ is k ≈ ½τ·ln(0.36βℓ/δ). This is finite but grows like ℓ ln(βℓ).
- **Uniform statement (OFFEN).** For the single-link elimination, γ_HB is expected to degrade like ℓ⁻² at weak coupling (Gaussian heat-bath relaxation of the longest mode). Single-link elimination therefore cannot give uniform bounds. The block version is exactly (BF) and (ρ_fib), which stay OFFEN.
- No new closure. The construction connects R1's residual to the existing BF/ρ_fib obligations quantitatively; no obligation is removed.

## 8. Zero-free disc of Satz 236 (Satz 239, BEWIESEN, elementary)
**Statement.** For the symmetric SF twist, Z_l(ε) ≠ 0 for |ε| < r_0 := 4 ln(1 + ln2/(6βℓ³)) ≈ 0.462/(βℓ³).

**Proof.**
1. Only the 6ℓ³ boundary plaquettes depend on ε.
2. For complex ε, |s_p(ε) − s_p(0)| = ½|tr(A(e^{iεσ3/4} − 1))| ≤ e^{|ε|/4} − 1.
3. Hence |Z(ε)/Z(0) − 1| ≤ e^M − 1 with M = 6βℓ³(e^{|ε|/4} − 1). This is < 1 iff M < ln 2. ∎

**Comparison with the requirement.**
- Satz 236 needs zero-freeness for |ε| ≤ κ_Dπ/ℓ.
- The elementary radius is smaller by a factor of about βℓ². Moving the ε-dependence into the bulk by a complex left translation (a contour deformation in SL(2,ℂ)) still leaves M extensive.
- So the zero-free requirement is genuinely nonperturbative and at least as strong as an analyticity statement for the twisted free energy (R2-type). It remains OFFEN as part of the Satz 236 hypothesis.
- No evidence of zeros exists: the Gaussian and one-loop forms are zero-free.

## Nachtrag — refuter verdict on §1–5 (fresh context, 2026-12-10)
| Satz | Verdict | Confidence |
|---|---|---|
| 232 | confirmed | 0.95 |
| 233 | confirmed | 0.90 |
| 234 | Γ2 identity confirmed; Geometry bullet 3 **killed** | 0.85 |
| 235 | min-form confirmed; the closed form "for every β > 0" **killed** | 0.95 |
| 236 | prototype, correct as a conditional statement | 0.85 |

**Satz 232.**
- Definition added: A_l(W) := (E[S″] − 2E[D_W J] + E[Y_W²])/c_l.
- Statement (c) is true but tautological.

**Satz 233.**
- Retracted: "Arbitrary W differ from it by fields with Y = 0". Only the minimisers differ in that way.
- The λ_1 bound needs ψ* − φ centred.
- W* restates the problem, since A(W*) = H_l by construction. It is not a gain in itself.

**Satz 234, Geometry bullet 3 killed.**
- Hess S on the link manifold also has a commutator (second fundamental form) term of size ~β·sin(φ/2), of either sign.
- Numbers from a single plaquette with exact exponentials:

| ½ tr U_p | min eigenvalue of Hess S |
|---|---|
| 0.9933 | −0.031β |
| 0.974 | −0.064β (worst sample −0.16β) |
| 0.72 | −0.26β |

- So small-field configurations at β = 8 also have Ric + Hess S < 0 locally. The curvature obstruction is not confined to the large field.
- OFFEN: whether the negative curvature survives summation over plaquettes once gauge directions are excluded. Probe: minimum eigenvalue of Ric + Hess S on 2⁴ periodic configurations, thermalised at β = 8.

**Satz 235, closed form killed.**
- (ln β + 4.118)/β is valid only for β ≥ 3.27; e.g. at β = 1 the minimum is 4.1294 > 4.118.
- The min-form bound holds for every β > 0.

**Satz 236.**
- Renamed: the disc factor κ → κ_D, to avoid a clash with the dyadic κ.
- The factor convention H = −G″/c relative to T203 is not checked. The bound is in absolute value, so the sign does not matter.
- The zero-free disc is an assumption stronger than R1. R1 and R2 both remain obligations.

## Nachtrag 2 — refuter verdict on §6–8 (fresh context, 2026-12-10)
| Item | Verdict | Confidence |
|---|---|---|
| §6.2 estimator and code | confirmed | 0.9 |
| §6.2 "R1 step > 0.1717" | **prototype** | 0.6 |
| §6.1 | prototype; relabelled EMPIRISCH | 0.75 |
| Satz 237 and residual = C(2k) | confirmed | 0.85 |
| Satz 238 | confirmed (standard; "Efron–Stein" is loose naming) | 0.85 |
| Satz 238, link to BF/ρ_fib | research (interpretive) | |
| Satz 239 | confirmed | 0.9 |

**§6.2 estimator.** Independent checks:
- The observable `ds()` agrees with the finite difference of the action to 1e−8.
- Heat-bath, overrelaxation and staples are correct.
- With t₇ statistics the margins remain 8.8σ, 5.5σ and 4.4σ.

**§6.2, scheme mismatch.**
- The MC measures the stiffness of the **symmetric** twist family θ0 ∓ ε/2: F_sym″ = ½(F_tt − F_bt). The one-loop margins (T205) belong to the **asymmetric** family: F_asym″ = F_tt.
- The two differ by ¼∂²_θ0 F_1. This term has no ln ℓ, so the continuum step is the same, but the ℓ = 4 lattice artefacts differ.
- Large-β ℓ = 4 MC gives R = −1.342 ± 0.089 (β = 24) and −1.368 ± 0.097 (β = 64). These values differ from the asymmetric one-loop value −1.511. This points to the definitional difference, not to a bug.
- Consequence: the measured steps support the R1 step inequality **for the symmetric twist family only**.
- The manuscript R1 statement ("pinned block with field-strength twist ε") does not fix the parametrisation, so it must. Recorded as OFFEN: the R1 definition must specify the twist family. The asymmetric family fails at 4→8 already at one loop.
- Required next measurement: the asymmetric ε → 0 stiffness by MC, or the one-loop symmetric step via the ¼∂²_θ0 F_1 term.

**§6.1 corrections.**
- "BEWIESEN by cooling" → EMPIRISCH.
- The 1.955 vs 5.992 anomaly arose in the earlier **asymmetric** code (endpoints π, π+4).
- In the symmetric code at fac 2.4, outside the window, the cooled action is 9.456 against a Weyl-path prediction of 9.43. This confirms the window.
- For the symmetric twist the window is |ε| < 2π/ℓ (κ_D < 2), not κ_D ≤ 1. The earlier statement erred in the conservative direction.

**§7 corrections.**
- "∩ ran P_i = constants ⇒ ‖K*K‖ < 1" is not sufficient in infinite dimensions. A Doeblin minorisation is added: compact group, finite β, conditional densities bounded below by e^{−cβ} > 0. This closes the step at finite volume.
- "Var J/c ≈ 0.36βℓ" is wrong at ℓ = 4, where the factor is 0.24. The scaling is from two points only; "τ ∝ ℓ" likewise rests on two points.
- The ℓ = 4 rows are now added to results/ym_sf_elim.txt.

**MC addendum.** β = 8, ℓ = 16: Ĥ = 6.0422 ± 0.0430. Step 8→16 = 0.342 ± 0.055 (symmetric family), 3.1 s.e. above 0.1717.
T206 MC: β=3 ℓ=16 H=0.8763±0.0533 → step 8→16 = 0.365±0.056 (symmetric family, >0.1717 by 3.4 s.e.).
