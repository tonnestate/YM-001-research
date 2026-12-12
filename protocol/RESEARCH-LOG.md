# YM-001 research log

## 2026-12-02 — initialisation and YM-T001
- Programme created; PNP-001 untouched. PNP-001 V23–V26 are not on the server; the four graph operations were read from T187, T191, T262, V17, V22.
- YM-T001 written: representation theorem, operation table with proofs and counterexamples, non-closure of edge contraction in d ≥ 3 (SU(2)), solved d = 2 case, reduction theorem, group-agnostic barrier, obligation register.
- Checks: `checks/ym_t001_checks.py` all pass (S₃, ℤ₂, exact).
- Graph, proof book and register built from `ledger/registry.json` (40 nodes, 52 edges, 27 hyperedges).
- First barrier: OBL-1 (L-uniform gap at fixed β, d = 4, SU(2)).
- Not done: no FruitStack desk/longrunner missions were started (the longrunner is stopped); full-text reading of the primary sources is open (OBL-8).

## 2026-12-02 (later) — reorientation, YM-T002
- Owner deep-research note checked by web search: OpenAI existence proof (Lean, committee Gross/Jaffe, 4th statement 25 Nov 2026) confirmed as reported, mass gap open; Shen arXiv:2611.39042 theorem statements read (proofs not readable); SZZ23 condition confirmed.
- YM-001 no longer rebuilds existence; OBL-3/4 reclassified EXTERN BEHAUPTET; new OBL-9, OBL-10, OBL-11.
- YM-T002: matching criterion (Prop 3.1), exact solution of the large sector (Thm 3.2), certificate proposition (4.1).
- Import list YM-REF-007..010 and Douglas 2026 not yet read.
- Same day: Shen TeX source read (sections 2–3). YM-T002 corrected: the "maximal sector" claim was wrong (Grid × Path collapses); replaced by Theorem 3.4 (unperturbed transfer gap = girth · min log(1/r_λ), infinite iff forest) and Corollary 3.5. Shen's proof is group-agnostic. OBL-9 split into 9a (next target) and 9b (hard).
- Same day: YM-T003. Yarotsky (math-ph/0412040) read: gives the Kogut–Susskind strong-coupling gap (Thm 2.1, BEDINGT), not the Wilson transfer operator (OBL-9a stays open); unequal couplings need OBL-9c. Commutator indicator proved; Z_2 shows channel coupling is not necessary for a gap.
- Same day: YM-T003 §4 extended (Prop 4.4 quadratic approximation gapless) and §4a added (XOR rule, P1WP1=0, evenness of the gap in β). OBL-9a reduced to the uniform second-order bound.

## 2026-12-02 — YM-T004
- Proved volume-uniform gap of the discrete-time transfer operator T = e^{bW/2} K e^{bW/2} (Thm 2.2 single step, Thm 3.2 time blocks, Cor 3.3 regime |beta| <= eps min{gamma,1}/l, l = 1+log+(4(k(1)-1))). Method: replica exchange + Doeblin cut + path count; no KP expansion. Group-agnostic.
- Obstacle A of YM-T003 resolved. Not obtained: rate m0 (OBL-9c), beta^2 form of OBL-9a, removal of the logarithm. Obstacle recorded in YM-T004 §4.
- Check: checks/ym_t004_checks.py (Z2, exact) passes; it covers the single-step statements only.
- YM-T004 §5: block contraction (Cor 5.1); boundary remark (free vs periodic, winding loops); Prop 5.3: second-order shift ~ beta^2 a^2/gamma_1 -> anisotropy-uniform beta^2 bound WIDERLEGT; obstacle for OBL-9c = near-degenerate width-1 loop band.
- YM-T005: Z2 width-1 strip = Ising row transfer matrix (Prop 1.1 BEWIESEN); at gamma_1=0 m = 2 gamma_3 - 4|beta| (BEDINGT on Onsager; check L<=10); OBL-9c true there; SU(2)/width>=2 OFFEN; Shen covers corner gamma_3 large.
- YM-T005 §5: axial gauge (Prop 5.1), extreme anisotropic limit T_lim = product of principal-chiral chains, uniform gap via YM-T004 (Thm 5.2 BEWIESEN). New OBL-9d: gamma_1>0 uniformly (K_1^{1/2} T_lim K_1^{1/2}).
- YM-T006: commutator bounds verified/sharpened (2sqrt2 sqrt g1, 8 g1); band statements verified; K_1 = averaged half-chain twists (disorder operators); positive cuts cannot cover 0<g1<~|b|l1; Z2 width-1 flux correlations uniform in g1 via GHS (gap needs visibility); new OBL-9e.
- YM-T007: theorem-level literature register. Shen Remark 4 confirmed verbatim (our regime open). Replica cut = van den Berg-Maes / replica switching (method known). One-cube = not peer-reviewed, conditional on open bound (A). Orland/Cortes Cubero = form-factor physics. wedge^2 form = replica cut. No obligation closed.
- YM-T007 §5: centre-flux sector decomposition (exact); TMRG numerics, deflation, QTM finite-T lengths not transferable.
- YM-T007 §6: Z_exc criterion elementary (6.1); single fixed box cannot carry infinite-volume gap (Maxwell counterexample, 6.2); one-scale preprint = One-cube programme; stochastic quantisation subcritical only.
- YM-T008: owner's twist estimates verified (operator order, vacuum excitation (e^d-1)/(1-e^{-m}) via eigenvector equation, averaged ~beta^2 gamma_1, sharper constant 8). Precision: single twist leaves physical space -> full-space gap. Localisation/summation OFFEN.
- YM-T009: RvH 1308.4117 read (Thm 2.4, Cor 2.6, Thm 2.9). Maxwell fails every block condition (3.1). UV obstruction BEWIESEN for massive GFF: full-block l_inf face influence -> 1, l^p -> inf (4.1-4.3); gauge quotient alone insufficient (5.1). OBL-1a opened (coarse gauge-invariant variables). SU(N) transfer OFFEN.
- YM-T010: owner's order-by-order localisation of twist response checked (linked-cluster: local, connected, vanishes off cut). Uniform A B^n bound OFFEN (OBL-9e-a). Group-agnostic.
- YM-T011: owner's averaged-twist bound verified (Schur cancellation, constants match), ||P_perp K_e Omega0|| = O(gamma1); screening counterexample + trace anomaly != gap. OBL-9e/9d/1 OFFEN.
- Literature focus on quantum energy floor: Singer orbit curvature / Mondal Bakry-Emery / Karabali-Nair registered (EXTERN). OpenAI YM existence (Lean, Gross WG) registered EXTERN, mass gap not covered. OBL-1b opened.
- OBL-9e-a classified as convergent strong-coupling-type expansion (template Osterwalder-Seiler 1978); Dyson/renormalon arguments not applicable.
- Vacuum-transport reformulation assessed: equivalent to clustering (Fredenhagen 85); structural Maxwell/YM difference = continuous 1-form symmetry protecting photon (GKSW 14), absent in YM (necessary, not sufficient).
- YM-T013: D7 passes Maxwell test (no gap info); Hamiltonian = Bakry-Emery operator via ground-state transform; lattice-scale BE constant must vanish (coarse OBL-1b forced).
- PNP blow-up (basis_blowup-v4.0, read-only) assessed for YM: tw identity = known lexicographic-product tw; paper itself shows q>=4 analogue false and width alone does not force hardness. Graph invariants of interaction graph fail Maxwell test (same graph for U(1), SU(N); G[K_d] sees only dim g). Basis-invariant nonabelian content = structure constants -> O'Neill/Ric_G -> OBL-1b; no separate transfer theorem.
- T013 §5: Casimir identity = Ric_G (same object as c_N); per-link compactness gap also for U(1) -> discriminating effect only at weak coupling via BE (OBL-1b). Bulk transitions w/o SSB close 'no transition' route.
- T013 §6: Poincare passes only down to marginals; BE with Ric_G at weak coupling contradicts perturbative IR variance -> vacuum non-log-concave, multi-well mechanism (BEDINGT). Templates Otto-Reznikoff/GOVW/Bauerschmidt-Bodineau. OBL-1ab programme: RG to strong block coupling (beyond Balaban) + Otto-Reznikoff on coarse holonomies.
- T013 Prop 6.3: owner's covariance identity confirmed; Brascamp-Lieb (convex fibres) gives expected Schur complement, Poincare fibres give c_G + E[U_xx] - rho^-1 E[U_xy U_yx] >= kappa (GOVW).
- T013 §7: Zhong-Yang diameter bound dilutes with volume; tensorization vs curvature; integrated Bochner gains nothing on flat unbounded directions (Maxwell IR); owner's zero-curvature-region hypothesis made precise as bad-block percolation (OBL-1b-perc).
- T013 §8: P6.2 corrected (no multi-well inference). Gaussian contraction harmonic mean (owner) checked. Perturbatively the group curvature (Haar Jacobian, +C_A/12) is cancelled order by order (lattice measure term, Ward identity); running coupling softens IR -> lifting only non-perturbative.
- T013 §9: Ricci vs Riemann: in orbit space (sectional >=0) Ric=0 forces Riemann=0 in that direction; scalar gap sees only Ric_BE; light-by-light nonlinearity keeps photon massless.
- T013 §10: graph-to-energy bridge = (a) Bochner-Kato Schroedinger bound in config space, (b) Otto-Reznikoff weighted-graph diagonal dominance on blocks (rho_i includes compactness). Open: uniform dominance for coarse gauge-invariant blocks = OBL-1ab.
- T013 §11: owner's relatively-dense lemma verified; combined with Otto-Reznikoff: weak dominance everywhere + strict on R-dense set => uniform gap; quenched (Lifshitz, no gap) vs dynamical (Lyapunov) defects distinguished.
- T013 §12: waveguide = covering radius in Prop 11.1; OBL-1b-perc corrected (bounded transverse width, percolation allowed); periodic compact directions give no cutoff; Goepfert-Mack 3D U(1) as rigorous defect-gap precedent.
- T013 §13: PNP interface composition = transfer semigroup; permeability = Dobrushin/Birkhoff contraction (submultiplicative); extensive interface gives tau=1 for all theories -> local contraction needed (OBL-1a, time direction). PNP-001 untouched.
- 2026-12-02 T013 §14: GM kink bound checked (8√(2Kζ), topological); gap input = on-site curvature 2ζ; Debye needs point defects + Coulomb charge, absent in 4D YM. Registry +T13-P13.2, +T13-P14.3.
- 2026-12-02 T013 §15: amplitude self-blocking irrelevant for gap (quadratic form under Ω²); Savvidy/NO sign as group-agnostic Maxwell discriminant, H15.3 OFFEN.
- 2026-12-02 T013 §16: loop network = Hom(F_b,G)/G, abelian factors through H_1; holonomy algebra insufficient (Georgi-Glashow, Banks-Zaks); negative-example set extended.
- 2026-12-02 T013 §17: connection-Laplacian frustration: adjoint discriminates Maxwell/Georgi-Glashow; Weitzenböck spin term dominates for 1-forms (NO); eta needs scale-l loops.
- 2026-12-02 T013 §18: edge energy flux: pure YM conserves energy, real-time attenuation ≠ gap (both directions); redirect to Euclidean transfer contraction.
- 2026-12-02 T013 §19: owner triangle = Z2 centre frustration (adjoint-blind); adjoint pi-rotation pair eta=4(1-|cos phi|), checked.
- 2026-12-02 T013 §20 + §17 FP fix: divergence bound verified; scale-invariant condition Φ²<η(Φ)/2; Pauli factor-2 gap; OBL-1ab sharpened.
- 2026-12-02 T013 §21: owner loop-telescoping bound proved+checked; not uniform in a (loses (l/a)^(d-1)); route block Poincaré (OFFEN).
- 2026-12-02 T013 §22: eta(theta,phi) verified; divergence window WIDERLEGT (Young-optimal); reversal paradox (phi=pi gives 0; commutator theta^2 sin phi).
- 2026-12-02 T013 §23: dynamics vs spectrum: Omega^2-diffusion carries gap; Shen-Zhu-Zhu 2023 (Langevin+BE, strong coupling) found; lattice-scale dynamics degenerates; coarse dynamics = OBL-1a/1ab.
- 2026-12-02 T013 §24: binding-structure gap exact at strong coupling (closed flux loop, Gauss+Peter-Weyl); YM content = no-transition continuation (OFFEN).
- 2026-12-02 T013 §25: owner homogeneous collapse verified; Simon valley lifting + Luscher small volume = quantized non-abelian version; open L*Delta(L) through g=O(1).
- 2026-12-02 T013 §26: owner Wilson-loop Rayleigh quotient verified + loop generalization; upper bound only; bare loops UV-divergent.
- 2026-12-02 T013 §27: owner Casimir-oscillator bound verified; §25 criterion corrected (L·Δ→∞); constant valley pure gauge in R^d, lift finite-volume only; coupling danger = Cartan valley modes.
- 2026-12-02 T013 §28: owner reduced SU(2) gap 0.1096 g^(2/3) verified (0.300 sharper); Yarotsky inapplicable to Luscher blocks (g^(-4/3), not relatively bounded).
- 2026-12-02 T013 §29: network decomposition = KS exactly; emergence examples (Simon, toric code); Knabe/Gosset-Mozgunov need frustration-free; diagnosis of local-bound failure.
- 2026-12-02 YM-T014 (owner assignment GQNS): Lemma 2.1 Friedrichs block factorization; controls reproduced (Yarotsky strong coupling, free massless rho check); obstruction: mixing input gap-strength, sup-form expected false for SU(N) (rough strings); OBL-14a/b/c.
- 2026-12-02 T013 §30: owner graph Casimir bound + boundary gap closing verified (H_eff projection recomputed); §28 0.300 relabelled NUMERISCH; Agmon only global, Lyapunov needed (OBL-14c). ML/SHAP pipeline NOT executed (no-simulation rule).
- 2026-12-02 T014 §6: Lemma 6.1 extensive-discrepancy barrier: operator lower bounds give no n-uniform gap; T013 §25-30 demoted to local inputs only.
- 2026-12-02 T014 §7: owner supplement (spectral independence). CCP25/BB19/BCCPSV21/CP21 read; transfer = strong coupling only; Prop 7.1 (Gaussian factorization constant = 1/λ_min of the additive Schwarz operator), Prop 7.2 (sharp interfaces lose ℓ/a or log(ℓ/a); m→0 gives C→∞); RF/SHAP not run (simulation rule).
- 2026-12-02 T014 §8: SU(2) chain. Owner steps 1-3 checked (scaling, E|X|<=2.0045 g^-1/3, T_i, Hardy OK; commutator constant 5.67 not reproduced -> 5.78/7.28). Lipschitz susceptibility test Δ<=1/(2χ_h); accessibility over μ<=1/2 sets ≍ gap; local accessibility reduces to OBL-C2 (uniform end-site 2nd moment).
- 2026-12-02 T014 §9: Prop 9.1 exact Gaussian Schwarz identity (chaos; = variance half of Caputo-Salez rem:sigma); CS read; CP register corrected (continuous spins included). Bounded diagnostics run (~15 min): SU(2) chain n=4,8,16 PIMC N_eff≈4.4k; invariant block correlations resolved only at w=0 (~0.13), none above noise at w>=1; no nonlinear excess; E|X|^2≈1.30 (NUMERISCH).
- 2026-12-02 T014 §10: owner's extension-energy argument verified (H_n>=H_{n-2}+|X_end|, E r^2<=max(d,d^2)+1/8, liminf<=8.162, density version); OBL-C2 <= bounded boundary energy B; local variational extension cannot close (product: factor 3/2; aligned: marginal 1); orientation witness Δ<=2/χ_A verified; double commutator = Rayleigh; certificates not executed.
- 2026-12-03 T015: frozen-bulk class exact (d>=m_{n-2}); aligned test d_n<=m_{n-2}+9/4, step bound, M_n=O(n^2); owner target alpha<1 within class <=> anti-concentration (OBL-AC); OBL-C2 <=> sup d<inf, B<inf not necessary; rho_inv operator form, overlap=I_C; two-block 1-eps insufficient (OBL-ANG); Gaussian 1-rho_eo in [m/(1+m),m]; witness iff chi_h/chi_st->inf.
- 2026-12-03 T016: local Z2^n sign-flip symmetry; WM matrix = 0 (type A); nematic LRO excluded under OBL-K4 (BEDINGT); owner's Gram witness refuted for all weights (ratio <= 3/c1); flip-even quotient P_i=X_iX_i^T, nematic witness criterion OFFEN; Casimir bound for all compact simple g.
- 2026-12-03 T016 §7: owner correction accepted; strengthened: actual Rayleigh quotient of Gram family >= 2c/3 uniformly (flip symmetry + Du eigenvalues + Markov/Hardy).
- 2026-12-03 T017: owner ramp counterexample verified (general a_j); (d-2e_inf)_+^2<=(9/2)B_n, o(sqrt n) sharp abstractly; reweighted bulk with f=exp(-lambda|Z|) gives d<=9/4+inf[l^2/2+Lambda(2l)/(2l)]; OBL-C2 <=> OBL-SB (end small-ball), log-sensitive; OBL-SB OFFEN.
- 2026-12-03 T018: owner's interior insertion verified (sympy-exact Gaussian identities): d_n<=10.4309, OBL-C2 (M_n<=108.93), B<=26.59, local coercivity D<=30.85, all moments, OBL-K4 open+periodic closed; T016 2.3 now BEWIESEN. OBL-ANG, gap OFFEN.
- 2026-12-03 T019: XOR/Z2^n sector decomposition exact (s_i = parity of l_i), gap = min(sector-0 gap, odd-sector gaps); odd-sector upper bound 3/(2E|X_i|^2); coercivity of H_0 OFFEN.
- 2026-12-03 T020: owner's odd-sector coercivity verified (Feynman-Kac conditional Gaussians + Payne-Weinberger instead of Brascamp-Lieb); delta >= 1.92e-4 open / 2.11e-4 periodic uniform; full gap <=> even-sector gap; exact quotient Dirichlet form 2 tr(P (dF)^2); remaining: OBL-TENS (approximate tensorisation in path space).
- 2026-12-03 T021: owner correction [H,L_i^2]!=0 accepted (radial reduction WIDERLEGT); virial sum rule verified via W_w Omega = K A_w Omega, bound 12V_*|w|^2, E_0/9; dilation witness criterion via score susceptibility (OBL-SCORE); mixture obstruction verified.
- 2026-12-03 T022: owner's even-sector analysis verified: even Gaussian Poincare s/2; E exp(c|X|^{3/2}) c<1.885; E exp(s^3/4) (path DLR technical); ess sup s = inf; OBL-TENS-w => uniform gap; necessary test case Var(sum|X_i|^2)=O(n) (OBL-SCALE).
- 2026-12-03 T023: OBL-SCORE closed (owner; verified): score = conditional expectation of Gaussian scores, chi_s<=3 (9/2 odd ring), limit via duality; dilation vectors Rayleigh >= 7.8e-4; T021 mixture claim corrected (score does not see scale mode); OBL-SCALE/OBL-TENS-w OFFEN.
- 2026-12-03 T024: owner's counterexample verified: OBL-TENS-w WIDERLEGT (tail observable, s~R^{1/2}); conditional OU/data-augmentation operator verified, OBL-MIX => gap; OBL-MIX must use drift (Lyapunov), not local gap; t=inf = path-form OBL-ANG. 8 owner-named sources registered as EXTERN BEHAUPTET.
- 2026-12-03 T025: owner's temporal covariance localisation verified: coercivity 3/(16S^2), sqrt(s) regularity, Dirichlet truncation (Agmon step BEDINGT), decorrelation exp(-cL^{3/4}); OBL-SCALE reduced to OBL-SCALE-loc; OBL-SCALE necessary for gap.
- 2026-12-03 T026: owner's temporal Gaussian specification localisation verified: |G(.,0)e|^2 monotone, contraction 1/6 per 16S, Dirichlet truncation (T025 Agmon step closed), lower bound, KL and conditional mutual information e^{-cL^{3/4}}; correction: window must be L=d^theta per pair; OBL-SPACE OFFEN.
- 2026-12-03 T027: owner's derivation verified: infinite-time conditional Gaussian specification derived from finite bridges (Anderson/Jensen + boundary contraction, m_L -> 0), BEDINGT premise of T022/T025/T026 removed; uniform path sensitivity of tr Sigma. Spatial covariance step OFFEN (needs non-circular covariance inequality).
- 2026-12-03 T028: owner derivation verified: Gaussian-fluctuation sum rule (<J_w,K^-1 J_w> <= 2M|w|^2), substochastic radial influence matrix via Green energy identity, deficit delta_i with all inverse moments, summable E C^k without independence; angular block not dominated (OBL-INFL OFFEN).
- 2026-12-03 T029: owner derivation verified: energetic bound on test-state mass on {s_i>R^2} (4/R)(DN+E)+8R^2E_i, one-site defect <= C E^{1/3}; volume loss inherent at this level (fluctuation version open); window-minorisation route refuted.
- 2026-12-03 T030: owner 'T029 quantitative influence' verified (renumbered): ||d^-1||_p<=Cp^2 (window length corrected), radial contraction e^{-ck^{1/3}}, resolvent tail; angular domination refuted (constant-path example, d=1/2); joint-rotation identity; strategy correction accepted: chain lacks gradient/valley-photon channel, new first step OBL-BLOCKGRAD.
- 2026-12-03 T031 (Claude, own derivation; independent adversarial referee: no refutation, phonon constant corrected to 2g sqrt(2kappa)): block-gradient model confinement, deterministic covariance, photon channel; OBL-BLOCKGRAD-0.
- 2026-12-03 T032 (owner routes A+B; Claude check + adversarial referee: nothing refuted, minor gaps fixed): block-model coercivity, linear small-ball bound, stretched-exp scalar photon products; OBL-BLOCKGRAD-0 closed (scalar), OBL-BLOCKGRAD-1 open.
- 2026-12-03 T033: bridge foundations (transfer reduction exact, mixture criterion, external phase structure EXTERN BEHAUPTET, Shen pointwise-marking obstruction); wave 3 refereed.
- 2026-12-03 T034: operator->scalar photon propagator, sum rules, contraction e^{-c d^{3/19}} up to d<~n^{19/8}; OBL-CM open; refereed.
- 2026-12-03 T036: block model uniform gap for kappa g^{2/3} < lambda0 (cluster expansion); large-kappa degeneration; OBL-WINDOW; wave 2 refereed.
- 2026-12-03 T035: replica XOR defect expansion (4D Wilson), moment certificate, energetic (L) fails on centraliser; one own claim refuted by referee and corrected; OBL-POSBLOCK.
- 2026-12-03 Owner priorities: only OBL-GLOBAL and OBL-BRIDGE; registered.
- 2026-12-03 T038: Ward no-go, pure-gauge valley, block model refuted as bridge model, energetic blow-up refuted as 4D mechanism; wave 5 refereed.
- 2026-12-03 T039: block model FK walk representation, annealed killing, photon correlation decay, spectral weight of linear observables; wave 4 refereed; block-model scope (T038).
- 2026-12-03 T037 (owner derivation, renumbered from owner's T035): temporal small-ball amplification, AM-GM products, sup_n E|Z_n|^2 < inf; referee: not refuted.
- 2026-12-03 Direction control (owner): protocol/DIRECTION-CONTROL.md with gates G1–G7 and AND/OR proof tree; block model moved off the tree; FruitStack YM-GAUGEQ-01 and YM-ADVERS-01 submitted with gates.
- 2026-12-03 T040 (owner: replica saturation, gauge quotient, mixture witness; Claude: flux sectors) refereed and published; OBL-FLUX, OBL-GQXOR registered.
- 2026-12-03 T041 (owner: Tomboulis decomposition, slab-variance reduction; referee: local column form, T038 rate refuted; Claude: Maxwell fails (A)) published; branch B4 = OBL-ACYL + OBL-BCYL.
- 2026-12-03 Wave 6 done. Bridge → T042 (kinematic disorder routes refuted by compact-U(1) and U(1)^3 controls; OBL-DIS necessary). Global (block model, off tree): Z2^3 flip sectors, odd-sector bound trivial; weighted Poincaré needs sup-bound (U) on rho, referee: (U) very likely false (rho ~ g sqrt(R) on valleys); no T-file per direction control.
- 2026-12-03 T043 route D (Witten Laplacian) refereed: decay bound in Dirichlet norms, variance form refuted, gauge obstruction on vertical forms, strictly stronger than gap. FruitStack: multi-route A-D and YM-FINAL-01 submitted.
- 2026-12-03 T044 (owner: column Doeblin, weighted factorisation, observational spectral criterion) refereed: OBL-BCYL closed at fixed a only; OBL-PHYS new top node; open core OBL-WCYL.
- 2026-12-03 T045: wave 7 evaluated. Sharp (A_cyl) excluded as gap consequence (face-sheet log counter-witness, slice obs.; wave spacetime test 1+6/(abm^2) does not apply to slice obs.). Collared repair: Lemma 2.1 + Gaussian K<=2+2cr'/(wm)^2. Tree: OBL-ACYL-w open core. Reduction F not added (general reduction). Next gate: Proca collared calibration.
- 2026-12-03 FruitStack bridge01 evaluated: UNRESOLVED; supported claims (K(0)=0, replica XOR bound) already in T038/T035; no new node.
- 2026-12-03 FruitStack final01 evaluated: UNVERIFIED, no proof and no counter-witness; only restates T038/T042/T043 status (7 steps abandoned). No new node.
- 2026-12-03 T046: owner two-scale theorem verified + referee; converse (lossless for l~1/m), probabilistic form, Gaussian UV K<=cb mass-free; T044 corrections accepted; tree B6 (OBL-UV, OBL-IR).
- 2026-12-03 FruitStack multi-route A-D evaluated: all UNVERIFIED/UNRESOLVED; no proof, no counter-witness. A: character-expansion coefficient bound at high beta missing. B: no computed certificate. C: only 'effective block action route is sufficient' supported (already T043 sec.4). D: restates T043. No new node.
- 2026-12-03 FruitStack topxor01, infocon01 evaluated: UNVERIFIED, no new math. infocon01 claim 'delta(k)=1-exp(-2l|k|) -> 0 for |k|->inf' is WRONG (it -> 0 for k->0, -> 1 for |k|->inf; T041 sec.4). No new node.
- 2026-12-03 FruitStack continuum03 evaluated: block-model (off-tree, T38-W1) only; Casimir identity standard, Prop 5.5 restated; weighted embedding conditional on (R)+(L/E). No tree node.
- 2026-12-03 FruitStack gaugeq01, advers01 evaluated: UNVERIFIED/UNRESOLVED, no new math (gaugeq01 restates T040 P(p inactive) bound). Quality: advers01 answer contains template text about price comparisons (synthesis template leak). No new node.
- 2026-12-03 FruitStack continuum01, blockgrad02 evaluated: UNVERIFIED; continuum01 restates OBL-BRIDGE + block-model inequalities (off-tree); blockgrad02 block model g^{2/3}n^{-1/3} scaling unchecked (off-tree). No new node.
- 2026-12-03 T047: OBL-UV attack, outcome (c): orthogonal multiscale reduction to one-step inequality (P_j), no log loss, converse; Bałaban gap = large-field functional inequality. Referee pending.
- 2026-12-03 owner: T046 split is equivalent to the gap (contrapositive delta<=...eps); B6 relabelled as equivalent reformulation; information content != energy content. Accepted.
- 2026-12-03 FruitStack combine01, obsq01 evaluated: no new math. obsq01 marked the GOAL (spec H_G in {0}u[m_G,inf)) SUPPORTED via PROGRAM_CHECK = FALSE POSITIVE of the old CherryMe checker (inequality treated as quantity); fixed by CherryMe 5cb9873 (deployed 2026-12-03, inequality guard). No new node.
- 2026-12-03 T048 (owner): exact nesting by path products; rarity != energy control (two-state counter-witness); thin holonomies fail OBL-UV (Maxwell aliasing); T047 citation CMP 98 fixed. New OBL-AVG, OBL-EXIT. Referee pending.
- 2026-12-03 G8 (non-circular energy origin, owner form) added to DIRECTION-CONTROL + scaling check (dimensional transmutation). Casimir: E_min=3g^2/(8a), Gauss-law cycle >= 3g^2/(2a) verified (electric part only).
- 2026-12-03 obsq01 (old run) claim "spec(H_G) in {0}u[m_G,inf), m_G>0" SUPPORTED is marked INVALID_VERIFICATION (pre-fix CherryMe; computation cannot settle a main thesis). Regression rerun on CherryMe 76d29de started.
- 2026-12-03 CherryMe 76d29de deployed: main-thesis guard (goal restatement or set/quantifier statements -> MAIN_THESIS, NOT_COMPUTATIONAL). G8 clarifications added.
- 2026-12-03 T049 (owner): gauge-covariant cube-averaged transporter, alias weight <= 1, OBL-AVG closed for linearised Maxwell (K ~ b). Referee pending. SU(2) OBL-AVG open.
- 2026-12-03 T050: owner's three energy routes analysed under G5/G8: KS gap = (g^2/2a) Poincare(nu) (frustration-free form); overlap criterion ok but bounded range impossible, reduces to block gaps of nu; transport strictly stronger, curvature fails; continuation: virial-sign lemma + scaling counter-witness. New OBL-SMALLBOX. Referee pending.
- 2026-12-03 referee T048/T049: nothing wrong; fixes applied (T048 divergence is continuum limit K~b^2/a, not infinite volume; T049 dyadic (1,2,1)/4 formula; curl step needs midpoint-phase pairing). Both main results stand.
- 2026-12-03 referee T050: nothing wrong; fixes: lambda_P over gauge-invariant f, L_e local only after conjugation, sec.2.2 BEDINGT, transport 'at least as strong', virial counter-witness needs uniform-in-L and 'for some g^2'. G8 table stands.
- 2026-12-03 T051 (owner): rep-diameter thesis refuted (fusion), phase identity, quaternion frustration identity; Claude: identity has U(1) twin (G4-blind), non-abelian input must use su(2) commutators; OBL-AVG SU(2) = small-field + OBL-EXIT. Referee pending.
- 2026-12-03 owner (feather/vacuum): distinguish mass (rest energy at p=0) from transport damping; question 'can a vacuum-distinguishable gauge-invariant F be stored with arbitrarily small energy' = Poincare quotient of nu (T050 sec.1) = N1/G8 test; equivalent to the gap. Claude: in a Lorentz-invariant continuum the gap is attained at p=0, so only zero-momentum (spatially averaged) F need be controlled (BEDINGT on Lorentz invariance; no new node).
- 2026-12-03 referee T051: sec.1-3 ok (j0>=0, Omega real); Claude's su(2) commutator/Casimir candidates WRONG (vanish on gauge-invariant vacuum sector); sec.5 commutator formula wrong (O(a^3)), intermediate field band gap; OBL-NAUNC restated (collective, multi-link).
- 2026-12-03 G9 (openness/non-exclusion, owner) added to DIRECTION-CONTROL; status labels REFUTED/CONDITIONAL/UNRESOLVED/DORMANT/INCOMPLETE_METHOD; T050 routes relabelled (none excluded).
- 2026-12-03 T052 (owner): unbranched loop channels; exact single-loop Rayleigh quotient (Claude: gives m_C >= gap, upper bound only); gap <=> E >= m D^2; Claude: single loops G4-blind, soft modes are superpositions -> OBL-SUPERPOS. Referee pending.
- 2026-12-03 T052 referee: nothing WRONG; fixes (class functions for m_C ≥ Δ_phys, electric-only energy, simple-loop condition, Mandelstam–Tamm withdrawn, weak-convergence + U(1) crossover N≳1/g²); multi-loop Gram identity added (T52-P3), OBL-SUPERPOS restated as concrete inequality. obsq01 regression rerun (CherryMe-76d29de): main-goal claim now UNKNOWN/NOT_CHECKABLE, no longer SUPPORTED — regression passes (regression test only, not research).
- 2026-12-03 T053 (owner hypothesis: mass from recomposition, not transport): real-time ≡ Euclidean spectral content; Lieb–Robinson = mass-free transport (ZITAT); Schur: no linear SU(2) invariants; WIDERLEGT: singlet recomposition alone (linearised, ψ_k energy 2|k|→0); surviving reading = Simon-type quantum lifting of the abelian valley -> new OBL-VALLEY (Nielsen–Olesen warning). Referee launched.
- 2026-12-03 T053 referee: §4 valley identification downgraded (constant modes only), Prop 5.1 interpretation = analogy, U(1) G4 restricted to Coulomb phase, OBL-VALLEY formulation incomplete. T054 (owner plan K ⪰ mG): both identities verified; exact quotient; equivalence with gap on multi-loop algebra; G4 finding: identities and linearised K/G identical for U(1) — difference only in non-Gaussian ν. Referee launched.
- 2026-12-03 T055 (owner commutator determinant): det K_e=[1-W(comm)]/32 verified; averaged two-channel bound via figure-eight commutator loop; corrected: pointwise U(1) null direction is configuration-dependent (no cancellation for fixed c); exact kernel trivial in both groups; plaquette-span bound fails G4 (non-total family). PNP mapping = analogy, INCOMPLETE_METHOD unless quantitative. Referee launched.
- 2026-12-03 T054 referee: K_ij double sign fixed (e cancelled − e doubled); totality repaired via form core + non-simple loops (Procesi); 'non-Gaussian ν only' WRONG -> beyond quadratic approx. of (ν,W,∇); Chatterjee = SO(N).
- 2026-12-03 T055 referee: §1/§2/Haar OK; 3-channel extension GAP (OFFEN); minorisation must be uniform in L; G4 refutation downgraded to BEDINGT; 'U(1) softness in sin θ_p' WRONG (only large-loop C-odd families); c(U) null directions reopened as OFFEN via multi-loop totality.
- 2026-12-03 T056 (owner DQIEH): capacity = Poincaré constant (equivalence, counting form N(E)); replica path = canonical-path method (ZITAT); non-local paths lose volume (product Haar O(N)); Gaussian OU exact, Maxwell C=∞ (G4 ok); uniformity requires localisation: (AT)+(LP) ⇒ gap -> new OBL-ATENS (slice analogue of OBL-ACYL-w). Referee launched.
- 2026-12-03 T056 referee: core composition lemma OK; Maxwell scaling fixed (λ_max ~ g²/(a k_min)); ν-preserving SU(2) paths exist (Moser) — 'no rotation' WRONG; G4 needs uniform (LP); C_loc not OBL-UV; OBL-ATENS = block heat-bath (T041 (A) for ν); T050 §2.2 wording note added.
- 2026-12-03 T057 (owner): volume-uniform minorisation BEWIESEN (fixed a); Holley–Stroock ⇒ (LP) uniform in L for fixed blocks (closes T056 §8 gap at fixed a; degenerates for physical blocks); G4 at fixed a: (AT) fails for Coulomb U(1) ⇒ mass sits in (AT) (BEDINGT on ZITAT); three-channel det = [W(ABC)−W(ACB)]²/256 BEWIESEN. Referee launched.
- 2026-12-03 T058 (owner compiler Γ=½[F*,[H,G]]): exact carré du champ + f-sum rule reproduces K; Leibniz only Hamiltonian side; compiler closes on multi-loop functional ω, gap on a family ⇔ LMI linear in ω; needs electric nodes; new OBL-BOOT (bootstrap dual certificate, ZITAT Han–Hartnoll–Kruthoff, Anderson–Kruczenski, Kazakov–Zheng). Referee launched.
- 2026-12-03 Owner: (LP) constant sharpened (T057 §8); Schur/Feshbach contraction of pencil K−zG added (T058 §7, T58-P3): exact Ritz count, z-dependent M_eff = isospectral RG (Bach–Fröhlich–Sigal); two-scale form UV M_SS≻0 / IR n₋(M_eff)=0.
- 2026-12-03 T057 referee: nothing WRONG; J_S SU(2) = 4/(g²a) per plaquette; infinite volume only limit points; ZITAT label on e^{−C|S|/g²}; 'mass in (AT)' fixed a only; T055 §7 remark superseded (pointer).
- 2026-12-03 T058 §8 (owner): reconstruction operator R(z); G_eff=−M_eff′=R*GR, K_eff=R*KR exact; monotone eigen-branches; recursive order-independence; Cartan clarification for T057 §5.
- 2026-12-03 T058 referee: 3 WRONG fixed — Schur-bordering LMI (sign; set non-convex), Mandelstam not SU(2)-specific (U(1) cos), 'gap LMI needs E₀'; OBL-BOOT restated; citations fixed; §8 forms not linear in ω.
- 2026-12-03 T058 §8 referee: nothing WRONG; qualifiers added (zeros = Ritz energies only away from S-spectrum; order-independence needs invertible pivots; Crabtree–Haynsworth, BCFS pages).
- 2026-12-03 T059 (owner: PNP Poincaré/RGB/dual-position hyperedge): RGB gap 3/2 verified (abelian product, G4-blind); 'one operator two evolutions' exact for YM via ground-state transform; vacuum coherence = √ν, phases add no soft modes; spatial expander Poincaré is not the mechanism (ℤ³); dual-position hyperedge = Peter–Weyl. PNP read-only. No node closed.
- 2026-12-03 T059 referee: nothing WRONG; gauge-invariant restriction L²(ν)^G restored (T050 §6), factor 2a/g², Morgenstern not LPS, photon gap ~1/L, non-abelian 'dual position' only partial; spatial-complex scope note.
- 2026-12-03 T060 (owner: representation-space elimination): E^a preserve j, j-coupling magnetic only (Claude T059 remark WRONG); H-E0 >= H_el,S-J_S; Feshbach admissible; tail bound with tail/sharp projectors; G4: structure identical for U(1) -> route exclusion BEDINGT; referee pending.
- 2026-12-03 owner: double hypergraph D=(G_A,G_Q,B) with J=[[0,F^-1],[F,0]]: identities checked (J^2=I for invertible F, J*=J iff F unitary, J-fixed states = graph of F, sync iff F H_A = H_Q F). For YM: A = holonomy/configuration rep, Q = electric/Peter-Weyl rep (already used T057/T059/T060). Reformulation (acceptance rule: no result, no T-file, no nodes); sigma(H_A)=sigma(H_Q). Open lever: H = Casimir (diagonal in Q) + V (diagonal in A) -> lower bounds need an uncertainty inequality between the two layers.
- 2026-12-03 owner: three-layer hypergraph (classical field / quantum vacuum / excitations) on shared coordinates. Mapped to existing objects: (2,3) edge = ground-state transform + Gamma sum rule (T058); (1,2) quadratic order = Gaussian/photon, G4-blind (T054); classical 4D YM scale-free -> gap only in quantum layer (dimensional transmutation). Correction: pointwise Delta O(P) cannot carry a gap (local vs collective, G8); edges must be bi-local (P,P') correlations = OBL-PHYS. Classical<->quantum: Hall transform unitary on states; quantisation of observables not a homomorphism (Groenewold-van Hove). Reformulation, no T-file.
- 2026-12-03 T060 referee: nothing WRONG; J_S -> J_S/2 (Haar trial state), widget n_p=1 (3D: s=4), global error sqrt(N)eps, 1/g^2 window is bound artefact (true ~1/g), exclusion restricted to U(1) Coulomb range, center/1-form residual added, Tong et al. = dynamical leakage (related only).
- 2026-12-03 owner: multilayer hypergraph / IndoorGML InterLayerConnection / cellular sheaves (YM-MULTILAYER-001 draft, not launched). Checked: Re(comm) = 1-2|a x b|^2 OK; Maxwell-YM 'tunnel conflict' 2|a x b|^2 = 32*det G_e of T055-P1 (function on SU(2) layer only; U(1) side constant). Observation: lattice gauge field IS a connection sheaf on the graph; sheaf incompatibility (holonomy != 1) = curvature = magnetic term V; connection Laplacian = covariant Laplacian Delta_U, ker != 0 iff (locally) flat; frustration/Cheeger: Bandeira-Singer-Spielman 2013. So 'energetic cost of incompatibility' already in H as V; G4-blind at quadratic order. Non-abelian part = T055/T057 open (OBL-SUPERPOS, (LP) uniform in a). Mission tasks 1-7,9 reformulation; only 8,10 on tree.
- 2026-12-03 T061 (owner): horizontal vs vertical connectivity; Claude 'sheaf = V' WRONG (adjoint blind to centre); lambda_min(Delta_U)->0 in prob/mean at fixed a (T057 rare flat cubes) -> route WIDERLEGT, low-mode density UNRESOLVED; E Delta_U group-blind; observable tunnel = projected Dirichlet form (Legoll-Lelievre), one-sided: projected gap >= true gap. Referee pending.
- 2026-12-03 T061 §8 (owner): Maxwell calibration with one transverse B Fourier mode, Rayleigh = omega_k -> 0 (noncompact, exact; compact U(1) BEDINGT); Claude 'equally likely flat regions' WRONG.
- 2026-12-03 T061 referee: §6 'lower bound needs total family' WRONG (two-scale triple, new OBL-TWOSCALE-O); IDS Lifshitz lower bound BEWIESEN; adjoint blind to all Cartan configs; normalisation and DCT fixes; Legoll-Lelievre verified; Nuske et al. added.
- 2026-12-03 T058 §11 (owner 'vacuum the boundary'): z=0 Schur/DtN relaxed energy overestimates gap (2x2 example), only refutes; exact via pencil M_eff(z), isospectral => residual barrier = gap (equivalence). Maxwell DtN ~1/R; YM uniform DtN = (AT)-type OFFEN.
- 2026-12-03 T062 (owner: vacuum the overlap): two-block angle bound C_AT <= 1/(1-c_AB) OK; c_AB=1 unless cover; fixed delta under recursion -> polynomial L^{log2(1/delta)}, need summable c_k = spatial mixing (OBL-IR/ACYL-w form); Maxwell scale-invariant c_k const (heuristic). Referee pending.
- 2026-12-03 T063 (owner): norm-controlled relaxed interface, S>=mu N => gap >= mu d/(mu+d) OK; Claude: necessity S>=gap*N => two-sided equivalence (factor 2); K_t example sharp; Claude T058 §11 'nonlinear extension' WRONG. Referee pending.
- 2026-12-03 T062 referee: §3 'summable decay is the right target' WRONG (wrongful exclusion): global two-colour split with c<=1-delta + intra-colour tensorisation suffices; polynomial bound only for dyadic recursion. Gauge-invariant sector: cover not needed, only loop-free uncovered set. C_AT=1/(1-c) sharp (Duncan-Taylor). Gap does not imply rho-mixing.
- 2026-12-03 T064 (owner: recursive vacuuming): product bound = Martinelli/BCC scheme; c^2<=chi^2; cross-ratio |D|<=eps => c<=(e^eps-1)/2 (owner e^eps-1 OK); sup-|D| criterion WIDERLEGT as gap consequence (massive Gaussian sup|D|=inf); calibrate with top canonical correlation sigma_1. Referee pending.
- 2026-12-03 T063 referee: numerics 0 violations; z>=0 needed; factor 2 needs d=lambda_min(D); vacuum/G-orthogonal splitting fixed (keep S, T060 floors survive); 'Maxwell mu->0' WRONG (only min(mu,d)->0); gap <= lambda_min(D) => circularity intrinsic for spatial blocks.
- 2026-12-03 T065 (owner: conversion formulas between vacuum layers): J_eff formula, Gaussian Schur + c=||A^-1/2CB^-1/2|| (example 0.3245 OK), Maxwell slab correlation liminf>=|rho_inf|>0 (summable route fails, G4 ok; not c<=1-delta), Riccati link, sup-diameter criterion inherits T64-W1 -> replaced by block-Hessian OBL-BLOCKHESS. Screening = conjecture. Referee pending.
- 2026-12-03 T064 referee: w_k ~ l_k internal contradiction (use l^{1/3}); sup-D exclusion WRONG for compact spins, restricted to non-compact; typical-set/good-bad/L^p versions OFFEN; tanh(eps/4) conjectural; Caputo-Parisi = entropy block factorisation (related).
- 2026-12-03 T066 (owner: change space / Witten-Bochner on KS vacuum): identities exact, infimum formula = equivalent reformulation; horizontal only (no T043 vertical obstruction); Maxwell omega_k; pointwise BE = B5/T043 transposed, fails at weak coupling by G5 (heuristic); integrated Kato-type bound OFFEN. Referee pending.
- 2026-12-03 T065 referee: core OK; H^{1/2} essential, transverse component, c^G; Otto-Reznikoff hypotheses = conditional LSI (no convexity), Euclidean blocks (SU(2) BEDINGT); Maxwell fails OR criterion at every L; diameter requirement area not volume.
- 2026-12-03 T067 (owner): differentiated Riccati exact; sparsity = f-sum rule (generic), change family E_i Omega is adjoint-charged (not physical sector); ambient pointwise BE WIDERLEGT at weak coupling (h_e >= (2/D^2)log(1/Cg^2), no gap assumed) - upgrades T66-W1; horizontal/conditional routes open; relative form bound implication. Referee pending.
- 2026-12-03 T066 referee: infimum is a min; wrongful weakening fixed: quotient Bakry-Emery R^B >= R_F|hor (O'Neill A,T), pointwise route belongs on orbit space B; Ric=g/2 (S^3 radius 2), kappa Ric = g^2/4a; Hess F <~ -Ric horizontal is non-perturbative prediction (perturbative F would give gap >= g^2/4a contradicting gluons); refs verified (SZZ, MMM heuristic, Mondal heuristic).
- 2026-12-03 T067 referee (§7): nothing refuted; endpoint charge fixed (L-field charged at y(e), R-field at x(e)); Gram = 2x double commutator; ambient result recorded as T67-W1, horizontal T66-W1 stays heuristic; inf single-link R_F -> -inf.
- 2026-12-03 T068 (owner, counter-witness search): scaling is classical (holds for Maxwell); Maxwell scaled coherent states are an explicit low-energy sequence (photon number invariant); non-abelian shift not gauge-equivariant -> naive transfer excluded; capacity bound sharpened, bottleneck needs phase coexistence; valleys O(g^2/L) finite-volume. New target OBL-CAPFLAT. Referee pending.
- 2026-12-03 T069 (owner, mechanical connection): P_hor, A-tensor = -1/2 D L^+ S*[X,Y], |A|^2>=|b|^2/48, orbit volume sqrt det L verified; Claude: log J term is not independent (Lott identity, absorbed in R^B); fixed pointwise quotient BE bound excluded along beta(a) (CONDITIONAL, AF); A-tensor blows up at reducible stratum (valleys repelling, heuristic). New OBL-VALLEY-UB. Referee pending.
- 2026-12-03 T068 referee (§8): exclusion restricted to field-independent shifts (covariant displacement UNRESOLVED); capacity witness sharp form p-p+/(p-+p+), constant <=8; bottleneck=>coexistence downgraded to heuristic; valley levels O(g/L), O(g^{2/3}/L), e^{-c/g}/L. T069 OBL-VALLEY-UB adjusted to g/(aN).
- 2026-12-03 T069 referee (§7): §1-§3 confirmed; log J cancellation BEWIESEN via Besse 9.36c; pointwise exclusion relabelled CONDITIONAL/INCOMPLETE_METHOD; "valleys repelling" WRONG (Jacobian effect, wrongful exclusion) -> UNRESOLVED; OBL-VALLEY-UB needs Rayleigh bound.
- 2026-12-03 T070 (owner, chi brute force + theorem): chi>=||X||^2 refuted on continuous SU(2) (exact witness 0.6698); theorem chi>0 on regular connections of simple 3-connected graphs BEWIESEN (Claude added the horizontality step D*X=0); Claude cube checks: chi(U=I)=2.5, regular limit near I ~0.93, no zero. Open: OBL-CHI-INF, OBL-CHI-UNIF. Referee pending.
- 2026-12-03 T070 referee (§6): theorem confirmed; linearity via injective D_U; factorisation ad_X^T S = D T; determinant criterion rational; near-I cube min ~0.73 (200 samples); 3-connectivity sufficient not necessary.
- 2026-12-03 T071 (owner, formula audit): YM 1954 / Clay facts EXTERN; lattice action is a tool not a premise; T67-W1 robust for all class-function potentials quadratic at I (c_{v_lambda}=1+5lambda/4); audit: geometric layer kinematic, energy via F; new OBL-UNIV under E1. Referee pending.
- 2026-12-03 T071 referee (§5): robustness class widened (v>=0, C^2, v<=C theta^2); Clay for every compact simple G; audit rows refined (energetic open items depend on nu); Euclidean v_lambda fails the positive-type RP criterion -> OBL-UNIV posed for Hamiltonian family / positive-type actions.
- 2026-12-03 T072 (owner division-free P; Claude): polynomial system confirmed; at singular U need PX=X and arc limits; explicit first-order limit projectors at U(1) points P0-ww*, w=[T3,xi]; cube check O(t) agreement, limit chi_min 1.28-1.51, no zero. Referee pending.
- 2026-12-03 T072 referee (§5): nothing wrong; reachable first-order set = unit sphere of H_perp (no Cartan component); perturbation proof written out; conjecture all arc limits P0-nn*, n in S(H_perp); OBL-CHI-INF needs no arcs (compactness).
- 2026-12-03 T073 (owner state audit): geometric layer centre-blind ({+-1}^E link-flip symmetry, potential not); hidden state = Z2 plaquette-sign (centre-vortex) sector, BEWIESEN, not overlooked physics; phase states and intertwiners lose nothing in L2(nu); no YM-001 result invalidated; new OBL-Z2GAP. Referee pending.
- 2026-12-03 T073 referee (§8): 'hidden = plaquette signs' WRONG -> dz in B^2 (Bianchi) + H^1(Z2) flux bits; flips split into gauge B^1, exact flux symmetry Z^1/B^1, broken C^1/Z^1; SU(2) non-split extension; theta=0 assumption recorded for T066 real min formula.
- 2026-12-03 T074 (owner audit cont.): Haar adjoint compression PW_pP=0 -> PHP electric, artificial gap g^2 l/a; vacuum loss ||P Omega||->0 (given T067); parity cycle space + H1 flux sectors, Fourier dual of T073; no YM-001 result uses PHP; proposed G-artificial-gap check (owner decision). Referee pending.
- 2026-12-03 T074 referee (§6): nothing wrong; sector/minimality, constants, Pontryagin-duality wording; Omega supported on B1; artificial-gap rule reworded (QHQ needs complement bound); T046 passes, T033 to check.
- 2026-12-03 T075 (owner state audit III/IV + research): E_hidden exact; sharp centre flips >= 16(1-C'g^2)/(g^2a) excluded; XOR pencil exact, c*Kc identity, Rayleigh-Ritz only (OBL-XOR open); sign states infinite energy; OBL-Z2GAP subsumed (AST + reconstruction); barrier counter-witness: germ at +I does not fix finite-lattice gap; v_alpha = T071 lambda in [-1/2,0], RP; orientation witness (known). Referee pending.
- 2026-12-03 T076 (owner findings 15-16, G10 approved): same vacuum different gap (mobility A_eps, Delta<=kappa eps l/c0); kinetic+Omega fix V; G10 reduction control binding (DIRECTION-CONTROL §2c: complement, back-reaction, same dynamics, vacuum); T033/T046/T060 pass; OBL-KINETIC/DOMAIN fixed-a BEWIESEN; cause audit heuristic. Referee pending.
- 2026-12-03 T075 referee (§7): nothing wrong; |B_b|>=4 periodic only; OBL-Z2GAP subsumption via sector partition, AST part BEDINGT; h even needed; rose s_i = E_Omega; KS != Wilson transfer matrix.
- 2026-12-03 T076 referee (§7): rule 'nu alone' rephrased (inference must depend on kinetic metric); audit not theorem; OBL-KINETIC fixed-a WRONG as stated (T vs KS) -> BEDINGT; G10 revised (form level, 2(d) energy-relative, RG/cluster, comparisons, Kato/Davis-Kahan) to avoid wrongful exclusion (G9).
- 2026-12-03 T077 (owner XOR energy): parity Dirichlet identity + cut bound BEWIESEN; = T075 pencil in Fourier coordinates; upper-bound tool only; lower bounds = G10 compressions; parity mechanism trivial for G2/SO(3) -> not universal; OBL-XOR-ENERGY (sign tau) open. Referee pending.
- 2026-12-03 T077 referee (§7): §1-2 OK; non-invariance claim unproved/reason wrong; complement wording fixed; OBL-XOR counter-witness route likely empty (thin flips ~1/(g^2a)); SO(3) dropped as control (G2 clean); tau row sums >0, single loop tau>0 BEWIESEN.
- 2026-12-03 T078 (owner back-reaction): single-link-flip family K Gershgorin bound uniform in L; floor two-sided via lambda_max(G), G = 4Cov(parity); |G_ef|<=2u+4u^2 correction; small superpositions excluded (sub-physical only); gap => lambda_max(G) bound (necessary); mixture witness = T033 N1. Referee pending.
- 2026-12-03 T078 referee (§6): core OK; units fix lambda_max(G) <= 16(1+6u)/(g^2 a m_phys); hypothesis C'g^2<(sqrt10-3)^2; G nonsingular; T033 link heuristic; a g^3 m wording.
- 2026-12-03 T079 (owner occupation-interval polymers): owner norms/H_D/majorant OK; KP tree step replaced (Lemma 3.1, z<=lambda^2/(24e), g^4>=13.44); exact cluster factorisation under H3 (locality on occupation); arbitrary insertions A=|psi><Omega| -> uniform gap m=mu-(1+sqrt(6e))beta, simple ground state; H3 FAILS for tree-gauge KS ladder (bottom-link flux); G5 fails (strong coupling only).
- 2026-12-03 T079 §7: owner H3 argument holds only for nearest-neighbour site-generator H_el; Gauss-law tree-link fields (KS ladder) violate it (explicit |G_y|^2=2 state); need explicit H_el. Remaining task = Theorem 4.1 already.
- 2026-12-03 T080 (owner: flux occupation): ladder H_el (A_k,B_k) verified, 2-plaquette identity on singlets, x_i.x_j obstruction 2t confirmed; factorisation over VERTEX-adjacency components (corner-sharing counterexample); H_D=H_el-beta sum Q x Q >= lambda1|S|; KP + arbitrary insertions -> uniform gap ladder m=(1.5g^2-13620/g^2)/a (g^4>9080), 3D verbatim g^4>81700; G5 fails; referee pending.
- 2026-12-03 T080 G7 referee: no fatal error; fixes: x notation, beta convention (standard KS beta=4/(g^2a) -> ladder g^4>18160), insertion bookkeeping to write out (OBL-T080-INS), history in polymer.
- 2026-12-03 T081 (owner witness): two-character compression K_D, det<0 for g^4<1/sqrt6 (ledger beta) / g^8<2/3 (standard KS) CONFIRMED; instability of reference operator H_D, not of physical vacuum; true threshold larger. Next OBL-RG-REF with G4/G8 gates, Balaban prior art first.
- 2026-12-03 T080 §10: owner KS form = §1 (consistent, lambda_link = lambda1); OBL-T080-INS written out (vacuum atom, insertion polymers with KP, bridging terms e^{-4 lambda_r t}, limit); rank-one nonlocal insertions SOUND (affect C_A only). T079 §8: conditional NN theorem for H_el^loc kept.
- 2026-12-03 T080 §11: second G7 review of §10 done: SOUND after fixes (Lemma 4.3 KP with decay d=lambda_r tau; step1 lifetime via d; step2 condition vs consequence). beta=4/(g^2a) fixed by owner.
- 2026-12-03 T082: OBL-BRIDGE loss-free multiscale inertia (Haynsworth) BEWIESEN; lossy Feshbach recursion WIDERLEGT as bridge (massive free field, Haar shells, r_*>0); Gaussian shell floor 2/a_k^2; Obstruction A (abelian blindness, Coulomb phase extern) and B (T080 regime vs perturbative window disjoint, a-independent crossover). Not closed.
- 2026-12-03 T083 (owner inverse-gap theorem): lemma OK with 1/4 vacuum factor; LDL realisation + reconstructed floors (R1/R2), no accumulating loss; Wilson transfer form q_a=(1-T/lambda0)/a; UV sum <= C l* uniform (Gaussian), interacting CONDITIONAL; g_j^2 floor = bare Casimir signature; Prop 4.1: eta<1 => ker H_IR' subset ker H_ref' (reference must carry exact IR vacuum); IR = whole remaining content; Maxwell control passes.
- 2026-12-03 T084 (owner two-scale + Gaussian two-time variance): two-scale theorem BEWIESEN (no 1/4); Gaussian bound correct, improved via block Neumann Poincare c=4 and small tau: d*>=2/(l+2a); fluctuation space F = T cap ker B_l; nonabelian covariant blocks OPEN; Balaban is 4D Euclidean (time correlations included) but gives UV stability not conditional Poincare; interacting d* and m_IR OPEN.
- 2026-12-03 T084 §5: owner v2 (massive regulator, Hermite, direct two-scale m>=(3l+8/m_B)^-1) all BEWIESEN; needs R>=0 (Wilson positive) and I-R^2<=2(I-R); m_B hypothesis weaker than m_IR; m_B>0 <=> m_phys>0 up to constants (one-step coarse decorrelation) -> IR content unchanged.
- 2026-12-03 T085 (owner Poincare-Fisher): PF proved (own eigenfunction proof, J = op-norm sup, sharp Gaussian); Wilson score + 1/4 + J_a<=kappa^2 C1/16 + Markov OK; route J_l*<=J_a REFUTED for uniformity (C_P J_a ~ l*/a); needs Fisher decay J_tau<=K/tau (discrete Bismut, fiber non-expansion) OPEN; sup_x J breaks at large fields (C1(x) exp in beta) -> small/large-field split OPEN; Balaban propagator papers candidate for C_P small-field.
- 2026-12-03 T086 (owner small/large-field eta*): theorem + necessary cond BEWIESEN (constant m_G subtraction exact); local escape lemma eps_L>=inf_{x in L} S(x,G) (Schur); corridor (all-times) decoupling + Witsenhausen => D_b>=eta_loc E Var(.|Z_C,b) volume-uniform; physical cells fail as a->0 (Prop 4.1) => scale-localised polymers forced; open: AT corridor recovery (UV fibre mixing), MS chain rule, Balaban B1/B2 text inaccessible, IR gap.
- 2026-12-04 T087 (owner martingale MS + B2): MS key step proved (K_j P_{j+1}f=P_{j+1}f), generalised to rho^2<1/2; Gaussian MS closed globally rho_j^2<=1/3 -> d*>=1/(120 l*) (no AT needed); interacting rho_j OPEN (fibre Poincare + Fisher window); B2 uniform over frozen corridors REFUTED (nonabelian Stokes, |1-hol|<=A delta); background-relative B2 + joint corridor/large-field expansion OPEN; AT<=CNP, Gaussian reduces to linear; scispace PDFs 403 here.
- 2026-12-04 T088 (owner l_UV split): two-scale at l_UV correct but (IR)<=>gap (separation not reduction); Balaban only on scales<=l_UV, BEDINGT on H_traj (trajectory proof unpublished per CMP122 p355); (UV)<= rho_j^2<=1/2-delta with free window M; necessary: averaged-posterior non-persistence E[pi|L]-2p0<=rho^2; coarse Stokes forced events harmless (g=0), background-relative L forced; open U1 restricted fibre Poincare (1.9 is only quadratic form), U2, U3, IR gap principal.
- 2026-12-04 owner: T079-T088 FROZEN; only nonperturbative IR energy estimate or rigorous obstruction accepted. External referee (Faizal-Shabir arXiv 2606.19362, owner-read pages): counterexample A (single-observable decay != gap, H=diag(0,1,2), psi=e3) correct; B (g_{k+1}=g_k-b0 g^3+R, |R|<=c2(g^5+g|K|+|K|^2), |K'|<=theta|K|+c1 g^2 does not force g->0; fixed point g=eps,|K|=eps^2,R=eps^3) correct, because g|K| ~ g^3 is same order as b0 g^3. IR gap: no valid mechanism found -> OPEN, no new note.
- 2026-12-04 T089 (owner commutator-mixing candidate): formulas correct; OBSTRUCTION: commutator law = commutator-loop Wilson data (Goto: every element a commutator); K_C vacuum-invariant iff Haar, plaquette law not Haar (log Z strictly convex); any nu-reversible commutator kernel gap <= (1-<W_comm>)/Var(W); physical increment = lasso product of conjugated electric plaquettes. Mechanism REFUTED stand-alone; IR gap OPEN.
- 2026-12-04 formal: formal/YM001/Reconstruction.lean compiles (Lean 4.35 + Mathlib), no sorry/admit/axiom; proved two_scale (T084), martingale_key + doubling_recursion (T087), free_dispersion_no_uniform_gap (G4); UniformGap only defined. Principal IR theorem NOT proved; blockers F1-F3 (no Laplace-Beltrami/Peter-Weyl in Mathlib) + open math; see formal/OBLIGATIONS.md.
- 2026-12-04 formal round 2: Commutator.lean (T089 commutator bounds, U(1) control, T086 eta* core) + kernel_constraint (T083); all compile, std axioms only. Dependency chain + IR decomposition S1/S2/S3a/S3b in formal/OBLIGATIONS.md. First open implication: hIR (S3a finite-size criterion for non-frustration-free RP transfer; S3b one-box nonperturbative estimate).
- 2026-12-04 T090: S3a finite-size criterion formal (FiniteSize.lean: influence_pow/range/tail, eigen_le_of_decay, mass_ge_of_eigen, weight_obstruction; std axioms) + EXTERN Dobrushin/RvH comparison -> m>=-log kappa/tau0. S3b: strong bare coupling m>=-log(72 beta)/a; raw-link block Dobrushin REFUTED at weak coupling (center gauge flip, Laplace); weights REFUTED; open principal (B-inv): gauge-invariant block influence <=kappa<1 at fixed physical scale.
- 2026-12-04 T091 (owner S_eff Dobrushin criterion): criterion correct with centred norms; Wilson threshold beta<1/18 (g^2>72); nonlocal tails need decay per block > log(e*Delta)~3.89, small coupling insufficient; criterion fails on every Balaban-controlled scale (D>=4beta_k-r) -> window eps_B<g<sqrt72 uncontrolled = Obstruction B (Dobrushin form); Gibbsianness of block measure OPEN prerequisite. U(1) consistent.
- 2026-12-04 T091 corrected (owner): animal threshold only sufficient; diameter bound does not imply divergence; added owner single-link obstruction (antipodal staples, TV=E sinh(b|x|)/E cosh(bx), c>=4b/(3pi cosh b), kappa>1 for g^2<=30; monotonicity checked). Block/gauge-invariant contraction not refuted.
- 2026-12-04 T091 scope corrected (owner): D-criterion only sufficient; Hoelder weighting checked (m>=theta s0/tau0); kernel route: bare Wilson blocks are finite-range (<=80 nbrs) so temporal summability automatic, no quasilocality needed; S3b == (B-inv)_bare uniform in a; necessary: boundary-flux screening within one block (c>=|dE w|/2); OPEN.
- 2026-12-04 T092 (owner Shen surface integration): Z=2I1/b, r_j=I_{2j+1}/I1, 1-r>1/(32b), isolated-surface screening proved but constant corrected (needs upper bound on Z_2b; C~4e2 not 19); Shen remainder p_A<=4eps_A local; mixed plaquette Haar under decoupled layers, Var~(sqrt(pi)/4)b^{3/2}, TV->1 (obstruction to perturbation); marking obstruction BEDINGT (E v_p<=A(b) not in ledger). Screening is 2D, not nonabelian.
- 2026-12-04 T093 (owner I-V): T092 C_H restored (sup k bound; 4e2 claim retracted), T091 nbrs 80->32; block row sums i/L-independent, diagonal weights == unweighted (Lean diag_weight); fusion along any dual tree; eps_A<=26e^{-A/32b} (Turan); Shen t=N^2 beta (beta_ours=4beta_Shen); fused-root lemma + tree partition => Shen (6.4) layer term e^{-(L-A)/(256t)} vs (1-delta)^L, rate only, no isotropic claim; foam form, length-free seam amplitude, SU(2) conserved charges = Z2 (Lean su2_grading), adjoint ends/glue; obstruction: sign-blind foam bounds hold for U(1); OPEN C1 sign-sensitive SO(3)xZ2 resummation. SurfaceFusion.lean 8 thms std axioms.
- 2026-12-04 T094 (parallel session) + T095 (owner coupled-surface reconstruction): all owner items correct (D<=L_A L_B via Gruss under factorisation; link integral; D_eff>=12b-3log6b+log(2/pi); P4=(2/3)sumQ, P6=(1/3)sum; total covariance). T094: no isotropic fused factor, Maxwell transfer => =C1. T095: F_C => component twist free energy <=3eps; 4D classical twist cost >=1/2 for every box (n^{d-4}; anisotropy worse); |C|<~b/log b excluded; O(log^2) areas 2D-only; merged obligation (V). Lean: CoupledSurface.lean 6 thms; Recoupling.lean frame thms rebuilt after concurrent overwrite. All std axioms.
- 2026-12-04 T096 (owner nonabelian topological reconstruction): owner items correct (twist eater, U(1) exact min, Peierls, Bianchi √3/2, flux sectors); Lean CenterTopology.lean 9 thms; new: monopole density theorem => global class decomposition ill-posed (Cor 4.2); twist eating global-only; Z_tau/Z0 ~ beta^-3/2 heuristic; trivial-centre G voids centre route. C1=(V), neutral gap OPEN.
- 2026-12-04 T097 (owner singular background integration): owner fixed-lattice asymptotics verified (A0 two-sided relator reduction, J0~b^-3 log b, Jtw~b^-9/2, F_v=3/2 log b+log log b+O_L(1)); Lean FixedLatticeEntropy.lean 4 thms; T096 Lemma 4.3 conclusion retracted (erratum), Thm 4.1 scope = fixed beta only. (V), neutral gap OPEN.
- 2026-12-04 T098 (owner microscopic monopole integration): owner two-link construction verified (DeltaA<=63/8, C->11-5sqrt2, K<=264 own count); E v_p<=A(beta) now PROVED (closes T092 caveat), twisted <=6A; monopole-free physical box prob ->0 under nu0,nu_tau BEDINGT on trajectory; U(1)-blind; new frame-randomisation lemma: fixed-insertion transports average commutators away (twist eater invisible); obligation (F) gauge-covariant transport Jacobian OPEN. Lean MonopoleLoop.lean 9 thms.
- 2026-12-04 T099 (continuation of T098 (F)): covariant single-link maps central (Lean); triangular covariant transports Haar-preserving (Jacobian not the obstacle); rigorous frame-coherent Gibbs bound with lasso Wilson loops; Jensen-transport route to C1 self-defeating (heuristic); (F') entropy bound, (V), neutral gap OPEN. Lean CovariantTransport.lean 4 thms.
- 2026-12-04 T100 (owner (F) one-link/seam transports): all owner items verified; crossing-stability derivation gap closed (Lean SeamTransport.lean 4 thms); stabiliser obstruction scope = full covariance; Jensen seam route heuristically ≳ L³.
- 2026-12-04 T101 (owner UV cancellation order): UV adjoint loop bound verified + Lean UVHolonomy.lean (7 thms); seam bound RHS Θ(L³) proved; U(1) control shows UV damping ≠ gap; SU(2) flow Jacobian 12∫(A−|P|); exact KL reduction of flowed transports; Φ⁻¹TΦ ordering amplifies UV (Gaussian exact); box twists ≡ boundary centre change. Open: flowed-marginal KL ≡ C1, neutral gap.
- 2026-12-04 T102 (standing directive): T101 corrected; Lean TwistDeterminant.lean (6 thms incl. Chebyshev product via roots of unity); determinant UV finiteness with explicit majorant; adjoint TE Gaussian; exact Wilson Hessian + curvature bound; bare positivity fails for L≳β^{1/4}; thermodynamic-integration sector cancellation; scale-window obstruction; routes R1/R2/R3; (IR) merged with neutral datum.
- 2026-12-04 T103 (owner nonabelian curvature): Lean NonabelianCurvature.lean (7 results); matrix determinant theorem proved but vacuous in adjoint (Ad(−1)=I) → twist/determinant route closed; Hess A ∈ [−30,−4]; Bakry–Émery window β<1/15, impossible β>1/2; neutral local decay criterion; reduction to (IR-BE) + (H_traj).
- 2026-12-04 T104 (IR-BE/OBL-BRIDGE only): Lean BlockedBakryEmery.lean (6); exact blocked action/Hessian; horizontal IR-BE rigorously excluded for ℓ ≲ (β/log β)^{1/6} (sub-physical); perturbative scales excluded conditionally; fixed physical scale OFFEN; Maxwell IR-BE impossible; bridge (IR-BE,B2,B3) ⇒ transfer gap all sectors.
- 2026-12-04 T105: Lean ConvolutionSmoothing.lean (8); conditional-variance IR-BE proved for path-product blocking (κ→2 at fixed physical scale/volume, a-uniform) via vMF Fourier smoothing; rigorous obstruction: blocks information-free, B3 ≡ original decay, bridge tautological; volume-uniform needs conditional susceptibility.
- 2026-12-04 T106: Lean MultiPathRandomization.lean (5); one-step multi-path blockings UV-randomized (rejected, rigorous); curvature–retention anti-concentration for any blocking; hierarchical blocking at crossover OFFEN.
- 2026-12-04 T106 scope: §5 S1–S8 erratum (local TV, TV-not-C², endpoint equivariance, I₈ cross-direction sparsity Lean I8_sparse/I8_run); hierarchical Bałaban at ℓ★Λ=O(1): no estimate/obstruction, OFFEN, no new T file.
- 2026-12-04 T107: Lean QuotientInfluence.lean (5); owner quotient + Eckmann obstructions refereed (correct; second irrelevant for bridge); BP cube criterion classified (< sup-Dobrushin, ⇒ clustering); T028 angular OFFEN; exponential averaged influence WIDERLEGT (trapped pair).
- 2026-12-04 T108: Lean WilsonForceMass.lean (6); Wilson force-mass bound; abelian blindness of local control; PNP V26 §7 four-cycle transfer refuted (R₄ ≥ 1+2(n−2)n²ω₁⁴, scheme blow-up); BP OFFEN.
- 2026-12-04 post-T108: operator-norm separator contraction with overlapping slabs: ρ^𝒜 = e^{−wΔ_L} exactly (RP + T104 Thm 4.3); target ≡ mass gap; local one-step contraction must degenerate; no new T file.
- 2026-12-04 G₂ certificate: Schur implication proved (Δ ≥ −log q/(τ+a)); hypotheses ≡ gap up to rank dim V; Maxwell fails correctly; QTQ ⪯ γQ OFFEN; no new T file.
- 2026-12-04 replica-cluster switching: independent replicas disagree on every link a.s. (Haar marginals) ⇒ single cluster Λ, sum = 8Var f, θ=1 (WIDERLEGT as posed); Doeblin couplings ≤ C s^{3/2}e^{−2s}/link; QTQ⪯γQ OFFEN.
- 2026-12-04 T109: Lean LocalizationObstruction.lean (6); IMS error extensive; local bounds cannot beat it (Ω-average); Q(H−E₀)Q⪰cQ ⇏ QTQ⪯γQ (Jensen); owner force–curvature bound verified (Euclidean, Dirichlet); overlap-η ≡ gap up to r states.
- 2026-12-04 T110: Lean HamiltonianLehmann.lean (2); Hamiltonian G₂ certificate implication; QKQ⪰c★Q ≡ λ_{r+1} ≥ c★; extensive local-excitation bound λ_k ≤ κe/v (k ≤ M ∝ L³, Feynman–Kac Markov, no clustering) caps c★ ≤ ℰ_loc; lower bound OFFEN.
- 2026-12-04 T111: Lean LocalPoincareKnabe.lean (7); local Poincaré of Ω² conditionals (Holley–Stroock via Feynman–Kac, L-uniform); OBL-MIX reduced to C_BP; Knabe-with-deficit proved; diffusive Gaussian patch obstruction O(m⁻²). §6: Schur certificate, free-projection obstruction, pair-angle certificate (10 Lean).
- 2026-12-04 T112: Lean FriedrichsAngle.lean (6); plaquette bound (2logβ+18.5)/β; adjacent ρ ≥ E Re U_p (Schur, all G); separator-contraction saturation; Gaussian sup Σc ≥ 1; strong-coupling anchor.
- 2026-12-04 T113: Lean CrossingSaturation.lean (6); ρ ≥ |E⟨f,h⟩|/d all channels; crossing saturation; every box/shell cover has 24 crossings ⇒ sup Σc ≥ 24(1−ε_β): Schur pair-angle criterion WIDERLEGT at weak coupling.
- 2026-12-04 T114: Lean LoopGramCertificate.lean (4); RP loop certificate ≡ gap on dense V; finite V ⇒ only no-light-overlap; SDP-size obstruction 4^{τ/a}; continuum per-family criterion (BEDINGT OS limit).
- 2026-12-04 T115: Lean TruncationSchedule.lean (3); moment-set width → 0 at fixed a (finite volume), diagonal certified schedule; finite-size lower bound; carries no gap information.
- 2026-12-04 T116: Lean HaarPoissonCertificate.lean (5); explicit rate ε ≤ 2C_F r_N(z) with schedule; volume-uniform rate ⇔ quantitative Gibbs uniqueness (contraction cannot help).
- 2026-12-04 T117: Lean SparseCertificateLocality.lean (4); sparse-certificate residual ≥ χ_F(Q) (exact); uniform OMP rate ⇔ clustering; fixed-volume ν = 1/(3n). No Rust run (obstruction is algorithm-independent).
- 2026-12-04 T118: Lean BoundarySensitivity.lean (3); replica identity; Dobrushin anchor β < ½log(19/17); brute-force cost 10^{15800}; no finite coverage along a scaling trajectory. No Rust run needed.
- 2026-12-04 T119: Lean RGInduction.lean (3); bounded-forcing induction; Σε=∞ under one-loop generation (harmless); UV non-compactness forces an analytic step; block-polymer cost 10^{321}.
- 2026-12-04 T120: Lean OscStability.lean (3); Rust ym_dobrushin_cert (certified Dobrushin failure β≥0.13208); Σε<∞ ⟺ one-loop closure; bound 30.04C.
- 2026-12-04 T121: Lean KineticFilter.lean (4); Rust ym_kinetic_cert (libm-free); Doeblin anatomy, exact kinetic spectrum, U(1) no-go, β*=6280.
2026-12-04 T122: hypercube covariance exact; c2=2407/3072 tree-invariant; certified Feshbach KS L=1 enclosures
2026-12-04 T123: explicit C (3.41e11, g<=1.5e-6, BEDINGT coercivity); two-block mixed cumulant; boundary holonomy exact; spin-network Feshbach to g^2=0.25
- 2026-12-04 T124: solver/ym_ci_cert — C_I certified (1.21e90 / tight 3.49e84), log conversion, AB/A∩B, face-axial boundary reduction, T122 reconciliation (−1061/3072).
- 2026-12-04 T125: OP dual charges = centre grading (U(1) continuous, SU(2) Z2, G2 trivial); branching mechanism refuted (O(1)); transmutation criterion 1–4. No mechanism found that satisfies the criterion.
- T126 (2026-12-05): Karabali–Nair measure mass read (ZITAT KKN, Freidel); dimension count d=2 finite / d=3 ∝ g²c_Aμ BEWIESEN; 3+1 KN mass ≡ strong-coupling electric gap, WIDERLEGT as continuum mechanism; c_A-cancelling crossover μ*/Λ BEDINGT; next: absence of phase transition.
- T127 (2026-12-05): G2 Wilson bulk peak at 7/g²≈9.45 (EXTERN, disputed); strong→weak continuity in bare coupling not G-uniform; IR gap must be anchored on weak-coupling side for block theories.
- T128 (2026-12-05): proof system recombined; four-category classification; single open link = coupling-uniform block-Hamiltonian bound over [g_B, g_S]; Tomboulis/MK bracket Maxwell-blind (Ito 1985 via Ito–Seiler), (3.5) OFFEN.
- T129 (2026-12-05): F1–F3 constructive (Peter–Weyl spin-network basis, Kato–Rellich, c_ρ ≥ 0 for all G), S1 proved (Perron–Frobenius), two_scale instantiated on physical H_KS; Lean PhysicalOperator.lean (4 lemmas, std axioms). Necessity: S3a optional, U1–U3 only for continuum.
- T130 (2026-12-05): OpenAI YM construction (Lean-claimed, not rebuilt) integrated; Theorem A: uniform lattice clustering ⇒ single phase + mass gap ≥ m in their continuum theory; remaining (IR-0) = our hIR at weak coupling.

- T131 2026-12-05: u²-Schranke rein kinematisch (Lokalität+Spektrum+d=3+Masse); Spurgesetz β₀-frei; Satz 1: UV-Daten+Positivität schließen weiches Spektrum nicht aus; Banks–Zaks-Zeuge; offen K1 (keine IR-CFT), K3 (Spektralfluss in β̄).
- T131 Zyklus 2: K3 (β̄-Fluss) = Dilatation, gapblind; K1 schwach insuffizient (e^{-1/E}).
- T131-Korrekturen (Refuter): K3 kill, Satz 1 auf Maße skaliert, Spurgesetz nur ξ_*. T132: Weinberg–Witten-IR-Menü; Satz 3 selbst FALSIFIED (Feldinhaltssatz ist BZ-falsch); H6 Feldinhalts-Rigidität ⇒ Lücke OFFEN, keine Gegenzeugen.
- T132 §7: Kontinuums-Nullideal = freies Maxwell-Ideal unter linearer Umetikettierung (Lean Equation.lean:72, Chaletbin.lean:24); f^{abc} nur in V/τ und Schwinger-Werten. H6′ Feldinhalts-Rigidität OFFEN; nächste Probe Rust-Zählung F_d vs. Unitaritätsschranken.
- T132 §8: F_d-Zählung uninformativ (freies 𝔤-Maxwell sättigt); a-Theorem schließt volle IR-Freiheit aus (BEDINGT); Restmenü k<dim𝔤 Photonen / kleine IR-CFT; nächste Probe G₂.
- T133: Isomorphismus-Erhaltungstabelle; Satz 4 u²⟺temperiertes KL-Maß; Satz 5 exakte Strukturen Maxwell-verträglich; Satz 6 UV-Faser; H11 INCONCLUSIVE, fehlendes UV→IR-Transferprinzip (OPE nur asymptotisch); Proben: OPE-Konvergenz im Θ-Kanal.
- T133 Probe 1: OPE nur endliche Ordnung, nicht eindeutig, nicht konvergent; Konstruktion schließt GFF mit Kontinuum ausdrücklich nicht aus ⇒ Bootstrap-Transfer nicht verfügbar. H11 INCONCLUSIVE.
- T134: Quellenantwort exakt = Stufe-0-Effektivkorrelation (III.13); Dart-Transport reicht nur R_*Λ≍e^{-β_♭/κ_G}; Schussfamilie = Kopplungsquelle; bedingte IR-Restriktion χ_Θ<∞ (Δ≤2 ausgeschlossen, keine Lücke); PNP-Kontraktion auf Stufe 0 nicht anwendbar (T120); nächste Probe β_♭ aus uv_log.
- T134 §7: β_♭ in uv_log nur existenziell (obtain-Ketten) ⇒ nicht zertifiziert berechenbar ohne konstruktive Nachrechnung.
- T134 korrigiert (Abschätzungsgrenzen ≠ Theoriegrenzen; Konstanten sind explizit). T135: Barriere β̄ ≥ 8.966772e5 zertifiziert (Rust compute/ym_barrier); pullback_gain-Kette geschlossen rekonstruiert, log10 K 38.7–75.6; Stufe-0-Modell Struktur + Zahlen.
- T135 §6: m=4 (G-unabhängig) korrigiert; large_contraction exakt: L ≥ max(τ/η,K²), log10 L ≥ 75.57 (σ=τ=C=1), Rate L^{-1/2} β-unabhängig; β-Abhängigkeit nur in Barriere/III.9.7. cargo test 2/2.
- T136: large_contraction = UV limit of the free uncolored kernel (G-independent; Maxwell control). Physical rate L^-2 (Rust free_rate) vs Lean L^-1/2. Background kernel: M^-2 survives with centred blocks (bg_rate, 21 cases); off-centre transport gives a nonabelian O(a) artefact. Satz 11: the 1-form fluctuation operator with spin term is indefinite (-|F|, exact). meter L,H certified. H17 (block stabilisation) open. §5(a) withdrawn.
- T136 §9: H17 confirmed (|F|_c ≈ k, saturation ≈ 8.2 at M=9); full 4D vector kernel (12 dof, spin, constraint) M^-2 (ratios 0.113–0.117). Satz 12 (even a-expansion with centred blocks) BEDINGT. Open: non-constant backgrounds, G2/SU(3), cubic/quartic.
- T136 §10: Satz 13: interacting kernel gives exactly δ(1/g²) = −11C_A/(24π²)·log (spin 12 parts, dia −1; abelian 0) = κ of the construction. Same spin term → negative mode/stable domain. H18 (contraction domain g² ≲ F_c(k) instead of barrier) OFFEN; next: certified large-field probability.
- T136 §11: REFUTE results incorporated: H_eff indefinite (n₋=2, reproduced), 'abelian' → F=0 control, Satz 12 → V12, off-shell reclassification, centring identification OFFEN; vec_rate second ratio 0.11147 (M=81). Satz 13 unaffected. H18 revised (constrained minimisers).
- 2026-12-05 T137: Satz 14 (D²S_eff = E[D²S] − Cov), Γ convex, Satz 15 (λ_min = −||f₁|−|f₂||, 4D lattice confirmed), Satz 16 (instantons stable). Constrained minimisers: n₋ = 0, pitchfork at |F|_b(k) ↑ k. MC (§5a): quantum = classical below |F|_b; Wilsonian S_eff'' < 0 for |F| ≳ 7 (4σ at |F| = 9). Instability transformed (multiminimum) and preserved in S_eff, not in the spectrum (H ≥ 0 EXTERN). Gap OFFEN.
- 2026-12-05 T137 §8 REFUTE: core math confirmed (0.85); §5a interpretation only a prototype (0.4): within-batch Var biased low, F=0 control stays ≥0, '216 zero modes' only at stationary points, 'pitchfork' unproven, Satz 15/§2 Savvidy BEDINGT.
- 2026-12-05 T138: KS truncation. Satz 17 BEWIESEN (diamagnetic Lemma B + Sylvester): ‖Q_{≥n}P_δ‖ ≤ J/(κc(n)−δ)‖Q_{≥n−1}P_δ‖ — proposed denominator with −J correct but weaker (−J belongs to Feshbach invertibility); factorial bound confirmed; all compact G via α_G (SU(2) 1/4, SU(3) 1/4, G₂ ≥ 3/2, U(1) 1). Numerics: SU(2) 6j ladder + single plaquette U(1)/SU(2)/SU(3)/G₂, 0 violations. Satz 18: certified Rayleigh–Ritz enclosure for global spin cutoff, no states lost. Satz 19: same bounds hold for U(1) (massless in 3+1D, EXTERN) ⇒ compression alone cannot give a continuum gap; finite-volume gap trivial (Perron–Frobenius). Gap OFFEN; next: loop variant of Lemma B (static charge energy ≥ σ·dist).
- 2026-12-05 T138 §8 REFUTE: prototype; Q_n form of the owner's estimate OFFEN (only Q_{≥n} proven); Satz 19 BEDINGT (U(1) EXTERN), conf 0.75; KS normalisation J/κ = 4N_p d_F/g⁴; Satz 18′ bootstrap (a-priori certification from ΠHΠ alone) written, Rust implementation OFFEN.
- 2026-12-05 T138 Satz 18′ implemented (ks_ladder rrap): a-priori enclosures of E0..E3 from ΠHΠ only, all hold; width 7e−4 at γ=1,N=10, 6.6 at γ=6,N=13 (n* ∝ 1/g²).
- 2026-12-05 T139: Satz 20a (ℓ² projection) BEWIESEN; proposed B_n WIDERLEGT (cube g²=8 j≤½: shift 4.25e−5 > B 2.45e−5; extensivity), corrected B′ (factor N_e) BEWIESEN; two-copy identity verified, gap inequality BEWIESEN (finite lattice), equivalent to single-copy rank-one deflation; ks_graph engine (caterpillar resolution, 0.0625 closed-surface test, torus count 13251039 = interface contraction); cube SU(2)/U(1) gaps (BEDINGT Lanczos), ratio 0.75 Casimir; frustration f/Δ grows toward continuum; Satz 21 BEDINGT after REFUTE; open core: uniform gap at weak coupling.
- 2026-12-05 T140 REFUTE: confirmed BEDINGT on Yarotsky [Y05] Thm 1 (0.85); 4 wording fixes (γ/κ<c₀, ray CΩ, spectrum ⊂, girth≥4); §5 form-bound remark OFFEN. Next: read Albanese/Yarotsky proof for explicit c₁,c₂.
- 2026-12-05 T142: N* = O(log N_e/loglog N_e) (Satz 22), cost exp(s(N)N_e) with s table; finite-volume certificates = calibration only; H142 (frustrated Knabe) OFFEN.
- 2026-12-05 T141 (agent): explicit constants by own polymer proof, γ/κ < 5.82e-11, gap ≥ 3κ − 5.15e10 γ, also tori L≥4; BEDINGT (Ueltschi KP read), refuter pending.
- 2026-12-05 T143: local two-copy block certificates vacuous (Satz 23, ω_B=0 exactly; F absolute extensive, table); 4D purity bootstrap: Wilson transfer positivity any G (Satz 24), sharp squaring ε²/(2(1−ε)²) (25), coupling identity tautological + P≤1 transverse bound (26), recursion C=225 not 50000 (27, BEDINGT Grover), exact bulk cancellation (28); Gaussian exact validation incl. massless control; weak-coupling seed OFFEN (ℓ√σ≈6, 60^4).
- 2026-12-05 REFUTE T143/T141: Satz 23–26 confirmed; Satz 27 own derivation via A_m recursion → u' ≤ 62u² (sharper than Grover 225, user 50000), BEWIESEN modulo Lean; seed scale corrected to ℓ√σ≈3.3–3.5 (34^4 at a√σ=0.2, log Z to 6e-5); T141 → BEWIESEN mod Ueltschi.
- 2026-12-05 T144: seed via boundary reconnection: Satz 29 (bijection, N_b=96(2n^3-n^2)), 30 (<A_1>_0=0 ⇒ tangent log Q ≥ −βN_b w), 31 (tangent optimal under convexity alone), 32 (|w|≤1.5β SU(2)), 33 (cluster locality, BEDINGT KP); certified seeds β≤1.13e-3 (n0=2) and cluster β≤5e-3 (n0≤126); continuum: tangent diverges ~(ℓ/a)^3, cluster needs β<6e-3; missing = multiscale polymer rep of log Q.
- 2026-12-05 REFUTE T144: no kills; tangent seed β≤1.1346e-3 confirmed (cond. T143 Satz 27); Satz 31 corrected (t0>0 form), Satz 33 multiplicity wording + |X|≥6 only n≥3, KP feasible to β≈6.36e-3; U(1) not a control; scaling claims relabelled Vermutung/discovery.
- 2026-12-05 T144 §7: Satz 33' |C|≥4n for non-cancelling clusters (slice/girth argument) → n0 4–146 for β 1e-3..6e-3; β radius capped by KP ≈6.36e-3; weak coupling needs multiscale.
- 2026-12-05 T145: renormalized seed via OpenAI construction: Satz 34 bookkeeping log Q_a = log Q̃_0 + Σ(V_m(2ℓ)−16V_m(ℓ)), extensive terms cancel exactly, wrapping/far-field/bare-β mismatch remain; Satz 35 ε_UV(ℓ) a-independent (BEDINGT Z4–Z6); Satz 36 uniform reduction to one a-independent level-0 inequality (= IR-0 finite volume); 2D exact control certified (seed gℓ≥4.5 uniform in a); core = crossover step bounds H-X.
- 2026-12-05 REFUTE T145 (research 0.8): v_m,δ volume-dependent (III-9 L4.9), |b|-bookkeeping a-divergent, Z7 misread, volumes n_p=4(M+p+1); revised: Satz 34 with ρ̂, Satz 35′/36′ BEDINGT on new hypothesis H-W (wrap locality of v,δ,Δβ_m ≤ Ce^{-cℓD_m}), seed uniform over |b|≤b0; 2D control = empirical evidence.
- 2026-12-05 T145 §6: construction's reset bound is extensive (|Λ_m|c_mε_m, III-9 l.129) ⇒ published bounds give a-divergent Σ(ℓD_m)^4ε_m; H-W (wrap-locality) is a new UV ingredient (Vermutung, plausible via III-5 locality); seed certificate = H-W + level-0 inequality (IR-0 finite volume).
- 2026-12-05 T146: Satz 37 BEWIESEN (Gaussian wrap-locality via Poisson/images; Rust fluct_det: block step Δ per site 5e-14 at n=48 vs massless power law); induction scheme at common bare coupling (Δβ_N=0); source map L1–L9 (kernel exact, jets/window/cluster/α/δ local; step-Lipschitz MISSING); Satz 38 BEDINGT on L8* + Sh term + admissibility.
- 2026-12-05 T146 §4 Satz 39 BEWIESEN (path estimate: per-site log(1+S) wrap-local for non-translation-invariant S with ‖S‖_a<1); Rust wrap_logdet: positive case 5e-13 at l=24, period-5 control does not decay (but-for). Applicability to Sh (III-4:192) needs ‖S‖_a<1: OFFEN.
- 2026-12-05 T146 §5 Satz 39′ BEWIESEN: operator-norm version (finite range R_S + ‖S‖≤q, exactly the hypotheses of Prop III.4.5) → Sh and r_{i,n} wrap-local with q^{side/(2R_S)}; §3 item 2 closed. Remaining: L8*, admissibility.
- 2026-12-05 T146 §6 Satz 40 BEWIESEN (implication): at common bare coupling L8* reduces to (G-iter) germ locality relative to the bare action + (S) Lipschitz in finitely many scalars (β_k,v_k,δ_k); geometric series with (1+K)^{k-m} beaten by E_k ~ e^{-σℓL^k/4}, K≥1 allowed.
- 2026-12-05 T146 REFUTE: Satz 37 confirmed; Satz 39 prototype→corrected (split by total length, B_{side/4}, two-sided norm); §2 constant fixed (side_m ≥ ln(2K)/(c(L_m−1))); Satz 38 research; 'necessary' downgraded; §7 band margin withdrawn (o(s_m) not quantitative at small m). Next: UV only for m≥m_0, coarse levels into IR.
- 2026-12-05 T146 §9: reset theorem (III-9:138–144) makes admissibility ⇔ couplings in band; ℓ-history at common bare coupling admissible under (A′) shooting in shrunk band [0.6,1.9]β̂ (Vermutung). UV open: (G-iter), (S), (A′).
- 2026-12-05 T146 §10 Satz 41: shooting windows [β̄+κs/2, β̄+2κs] (Lemma 4.19) lie in band with margin ≥ β̄/2 uniformly → ℓ-history at common bare coupling admissible (modulo EXTERN 4.19/4.20); refuter's small-m objection answered. UV open: (G-iter), (S).
- 2026-12-05 T146 §11 Satz 42 BEWIESEN mod KP: polymer free energy per site wrap-local (owner's bound 32ℓ⁴κ₀e^{-κ side/2}) + Lipschitz 4η in activity norm via analytic interpolation+Cauchy, volume-uniform; v_x=avg of local f_y ⇒ reset wrap-local given polymer form of H_x(1). Left: pre-expansion activity map multilinear w/ fixed masks (forced/log letters).
- 2026-12-05 T146 Satz 42 Rust kp_wrap: (a) wrap diff 5e-9 at N=8 then f64 floor; N=64 'false' = precision artifact (bound<eps); (b) Lipschitz |Δf|=0.78η vs 4η, linear. Sanity only.
- 2026-12-05 T146 §12: v_x=τ_x−avg E_{x,i}(1) is avg of local terms ⇒ wrap-local (S42a); fused gas (III-10:152) is a polymer gas ⇒ S42; Satz 43: (S) from complexification (C), (C) proved for forced e^{-β charge} and Boltzmann factors; OFFEN: Gaussian sector β-dependence, log-letters ‖S‖<1 under complex β.
- 2026-12-05 T146 §13: precisions W=MᵀM, K_F β-free (III-4:41/167) ⇒ log-letters β-free; β only via spare(β)=(2πg²)^{dim g/2}J_sc ⇒ explicit ∂_β log spare; (S) closed mod β-freeness of J_sc/pref/teller and background. UV reduced to proved statements + EXTERN source lemmas; refuter on §§11–13 pending.
- 2026-12-05 T146 §14: III.13.7 Cauchy ok; families III.9(4.20) vs III.13(C) NOT identified → chain to fix on III.13, Satz 41 re-check; s-derivatives alone insufficient (bare-coupling diff extensive, |s1|≪a⁴ needed); Satz 44: ∂_βδ_m ≤ (2c_m/κ)β̂^{-11/10} (M² cancels) ⇒ ΠK_β bounded uniformly in N (BEDINGT (C), sup c_m); Satz 45 owner recursion closed: E_0 ≤ 2C_R e^{-σ side_0/4} if K_*<∞; ε_UV ≤ 128C_R side_0⁴e^{-σ side_0/4}. Meurice 2612.06189 abstract: no reuse.
- 2026-12-05 T146 §15 REFUTE §§9–13: S41 confirmed (III.9 only), S42a prototype (padded range (2B+1)⁴; compose a+b), S42b confirmed, S43 research, §13 KILL (β enters via −β𝓔 and Ψ(m+β^{-1/2}z)), 'no physical hypothesis' KILL. New route: III.13 coupled fixed-point (Lemma 4.22) contraction ⇒ (S)+(G-iter) jointly. UV not closed.
- 2026-12-05 T146 §16: III.13 contraction (rate 1/2) + far-UV influence soft^v (Lemma 4.8.3, EXTERN 'used as stated'); proved common-IR-target comparison diverges (side_m⁴ e^{-c side_0} summed) ⇒ only common bare works; Satz 46: (G-iter)+(S) as one 2×2 recursion, closes under (D) soft^v for general perturbations + (C′) Ση_m<∞. UV BEDINGT, not closed.
- 2026-12-05 T147: entropy route BEWIESEN but strictly harder (S≥−log P; model thr √σℓ 3.85 vs 3.48); residual route (owner) BEWIESEN and sharp (O(R²)) = reformulation; Satz 49 fidelity obstruction R≥(1−F)(1−μ)/(F+μ(1−F)) + free-field orthogonality catastrophe (logF=−0.0096(ℓ/a)³) ⇒ explicit trial states fail uniformly in a; only RG level-0 vacuum viable; flux decomposition Z_e exact, upper bounds OFFEN (IR core); Maxwell −log Q ≥ 6.11 ∀ℓ.
- 2026-12-05 T146 §17 Satz 50: (P) gives c_m ≤ (η r/2)β̂^{1/10}M² ⇒ Σ|∂_βδ| ≤ (sup η/κ)ΣM²/β̂: diverges for linear β̂, converges for β̂≥m^{1+ε} (schedule choice log L_m≥m², allowed by 'stable under raising'); owner α<1/10 borderline. T147 §8: source check — no uniform-in-a rigorous bound anywhere; 4Y-M StarCert physics inputs are hypotheses; §9: level-0 IR = full crossover at weak β̄ on torus ~e^{β̄/κ}; IR core = bridge β∈[0.36, β̄₀].
- 2026-12-05 T147 REFUTE+owner: fidelity obstruction restricted to product states (correlated Gaussian counterexample F≈0.91); NG D=4 fix → thresholds 3.555/3.905; Maxwell BEDINGT non-compact. Satz 51 BEWIESEN: P=Σp_e²P_e≥p0²P0, 2D exact (flux2d, identity asserted, a-uniform); G₂ control: flux term ≡0 ⇒ neutral purity is universal core; flux suppression at weak coupling ≡ confinement (Tomboulis–Yaffe criterion, EXTERN).
- 2026-12-05 T147 §12 Satz 52 BEDINGT (KP/T144 setup): charged-sector suppression 1−Z_h/Z ≤ 2κ₀|Λ|e^{−κn²} via wrapping-surface clusters (no state enumeration); strong-coupling bottleneck is neutral P₀; weak coupling = confinement criterion, OFFEN.
- 2026-12-05 T146 §18: owner right — summary.md:449 calls III.13 an alternative family not identified with public VIII.1/III.2/III.14 run; source internally inconsistent (III-9:107/524, VIII-1:260) → recorded anomaly; III.13 analyticity not transferable; Satz 50′ BEWIESEN: M_m=e^{(loglogβ̂)²}≤C_δβ̂^δ ⇒ ΣM²/β̂<∞ for β̂≥cm^{1+ε}.
- 2026-12-05 T147 §13 Satz 53 BEWIESEN: P(A) ≥ P(B)/(1+R_B)² for 0≤B≤A or B=ΠAΠ (compression, no order needed; HS argument); requirements: B carries all but 1e-4 of trace and near-pure, large rank allowed; open PNP task: compressed class with R_B ≤1e-4 uniform in a; candidate W = block-spin isometry → one-sided UV leakage (discovery; check reflection positivity of kernel in time direction). §9 'not reachable by contraction' withdrawn.
- 2026-12-05 T148: owner recursion/leakage/defect BEWIESEN; Satz 54 space-time step via trace Jensen BEWIESEN (P(T_j^n)≥P(T_{j+1}^{n/L})/(1+R_j)²); Satz 55 dichotomy: one-sided leakage extensive (needs per-mode infidelity ≲a⁴/ℓ⁴; demo compress_leak) or exact-cancellation ratio ⇒ time-direction wrap-locality ≡ T146; no UV bypass (0.85); architecture: UV via ratio (T146), IR level-0 via positive route.
- 2026-12-05 T148 REFUTE: §1 ok; Satz 54 needs T≥0,T=T*,n_{j+1}≥1; 55(a) prototype, route-dependent threshold; 55(b) tautological, ≡T146 → Vermutung; no-bypass restricted to isometric/contractive linear compressions (0.8), general 0.5 (Feshbach–Schur open).
- 2026-12-05 T149 Odusanya audit: P-III (27) vs L6.11 sign error (coupling grows along coarse-graining; Σg⁴ ≈ g*²/(b0 lnL)≈31, β0-independent; Rust odusanya_flow) ⇒ Cor 3.4 WIDERLEGT, circular m0; L3.2 equality → inequality, BEDINGT on KP at O(1) coupling; P-I Prop 4.5(ii) overlap = 0 (Haar), not −1/4; L3.3 Step1 overstrong/Step2 circular; multiplicative repair of 3.4 BEWIESEN conditional; winding upper bound needs no completeness (RR, Gram). IIa/IIb: wrong operator (mass by hand, 0-forms), CT false for large m, B Prop2.5 false; standard tools reusable.
- 2026-12-05 T149 §9: P-II (6) g²_{k+1}=g²_k−b0g⁴ with k=coarse-graining (source-checked) — RG direction reversed, carries all IR claims; H(k) µ_k=c1/g² asserted; counterterm summability tautological; audit tally 3 proven/5 carry/14 cond/19 open. DO-NOT-RE-ATTACK: Odusanya programme as source of IR/Bałaban closures. Reusable: KP combinatorics, DLR, CT/walk bounds, finite-rank det bounds.
- 2026-12-05 T149 REFUTE: sign error P-II/P-III L6.11 confirmed 0.95; Cor 3.4 summability holds on the β-ladder reading (withdrawn as a defect); core defect = Lemma 3.3 Step 1 (WIDERLEGT: uniform relative bound ⇒ δm=0) + Step 2 circular; overlap=0 confirmed 0.97; RR upper bound 0.85; exp(−2CΣg⁴).
- 2026-12-05 T150: Feshbach–Schur counter-route: fixed point = λ0 for F<1; certificate = vacuum dominance P ≥ (1+R_exc)^{-2}, leakage-free and sharp in the T148 model (Satz 56); exact identity 2ln(1+R_exc(n)) = Σ2^{-j}(−lnP(2^j n)) (Satz 57) ⇒ route equivalent to the original purity problem (plus tail), not a bypass. Rust feshbach_probe.
- 2026-12-05 T150 REFUTE: Satz 56/57 ok (λ0 simplicity unnecessary; T≥0); Satz 58 monotonicity of −lnP(T^m) proved ⇒ f ≤ 2ln(1+R_exc) ≤ 2f; absolute-λ0 obstruction only for separate evaluation (T148 §3 downgraded accordingly); vacuous Rust assert replaced by sandwich test.
- 2026-12-05 T150 §5: purity obligation ≍ ln Σ e^{−ℓ(E_i−E0)} (spectral target: gap + counting N(E) uniformly in a).
- 2026-12-05 T151: T150 'high states harmless' WIDERLEGT (Maxwell t=2a grows ~M³); Satz 59 owner split proved; Satz 61: tail ≤ e^{-(ℓ-t0)E*}(e^{f(t0)}-1), N(E) ≤ e^{t0E}(e^{f(t0)}-1) with f = short-time purity defect (vacuum energy cancels); UV part reduces to a-uniform finiteness of f(t0) — BEDINGT on UV stability with volume counterterm (Bałaban, EXTERN unread); Maxwell control a-uniform at physical t, split to 0.1% with N(E*)=5554; Tong et al. no continuum limit; BW nuclearity unread, not identified with global trace.
- 2026-12-05 T151 REFUTE: research grade; reduction = finiteness of R_exc(t0) restated; T150 §5 relabelled 'argument invalid, OFFEN'; 4C|box|t0 with physical-unit/no-surface-term conditions; non-compact zero modes ⇒ control only oscillator sector.
- 2026-12-05 T152 inverted problem: Satz 62 f-sum/ground-state transform ⇒ gap = (g²/2)/C_P(μ_Ω) (Poincaré of time-zero vacuum measure); Satz 63 am = −ln ρ_max(U0,U1); Satz 64 escape lemma (Doeblin, fixed a) + Kuwae–Shioya asymptotic compactness as anti-escape condition; Satz 65 abelian no-go for certificates (Maxwell; compact U(1) EXTERN); Satz 66/Cor 67 Bakry–Émery with Ric_G: gapless SU(N)/G₂ needs vacuum non-convexity ≥ κ_G; plaquette diagnostic SU(2) BE holds (κ≈1.3g² at weak coupling), U(1) fails; Misumi gap kinematic, no transfer. Cube N=5 g²=3: SU(2) gap [4.1175,4.4559].
- 2026-12-05 T152 REFUTE (prototype): gauge-invariant restriction in Satz 62/63; Satz 65 downgraded to BEDINGT; Cor 67 → liminf; κ_BE≈g² (not 1.3g²); U(1) BE failure forced (flat circle) — structural difference only from S³ Jacobian.
- 2026-12-05 cube N=5 g²=2.5 (diagnostic): SU(2) gap certified ∈ [1.4582, 3.6810] (η²=0.13; N=4 gave no E1 certificate); Ritz gap 3.6213; U(1) [4.9503, 4.9607]. results/cube5_g25.txt.
- 2026-12-05 T153: Quellen-Triage (FdV–O'C, Chatterjee, Milman, Lu-Volltext, Mihajlović, Meurice). Satz 68 BEWIESEN: Sandwich aus zweiseitigen Platzschranken liefert f(t0)/Seed-u nicht a-gleichmäßig (braucht c_u−c_l=O(a⁴)); DO-NOT-RE-ATTACK nur für diese Subtraktion. Satz 69 BEDINGT: Quotient/Einschränkung/Block-Spin transportieren Lücken nur fein→grob; Lipschitz-Transport Referenzmaß→μ_Ω OFFEN (nächste Probe). Lu = T143-Mechanismus (ZITAT). REFUTE: prototype.
- 2026-12-05 T153 §6: PNP-Korpus geprüft (T6, T304–T306, T345). Nur Werkzeuge für feste a (PSD-Dualzertifikate, rationale Rundung, Min-Plus-Fehlerfortpflanzung); T6↔Meurice↔Dobrushin–Shlosman als Seed-Alternative (EXTERN). Keine offene Lücke (UV O(a⁴), Transport-Lipschitz) geschlossen.
- 2026-12-05 T153 §7: Frage an PNP neu gestellt: inverses YM als Unerfüllbarkeit mit Ω_d=r_d^{A_mod∨A_psd∨AC} (PNP T363). Gaplessness nicht lokal (T143 Satz 23) → widerlegbar ist der Seed u(x)>1/450; Theorem S ↔ T143-Verdopplung; a-Gleichmäßigkeit = beschränkte Strahler-Härte. OFFEN, nächste Probe Bootstrap-SDP SU(2) 2⁴.
- 2026-12-05 T153 §8: PNP-Gauß-Befunde (Gauß Grad 1 widerlegt nichts; Gauß-Summen-Phasenfilter; T302 rational vs ganzzahlig) auf Gauß-Gesetz übertragen: P_G = Phasenfilter; U(1) rein affin ⇒ gaußsch, lückenlos; SU(2) = F₂-Parität ⊕ Dreiecksungleichung (nicht affin); G₂ ohne affinen Teil. Hypothese H-G OFFEN mit Würfel-Probe (a/b/c).
- 2026-12-06 T154: Doppelkommutator [F_p,[H,F_q]]=2κΣ∇F_p·∇F_q BEWIESEN; SU(2) geteilte Kante: (κ/2)(F_XF_Y−F_XY) bestätigt (Rust dcomm_check, 1e−11), koplanar: −(κ/2)(F_pF_q−F_{p∪q}) Rechteck; nichtabelsch = Faktor n̂·m̂. Satz 71: Vakuum-f-Summe = T152-Dirichlet-Form (nur obere Schranken, wie Nancarrow–Xin). Satz 72 Momenten-Versteck-Lemma: endlich viele Vakuummomente (auch kollektive Observablen) können keine untere Lücke zertifizieren. Ausweg: Spur/Zählung (T143), negative Momente/Zerfall. Ω_d^dyn mit Spur-Orakel OFFEN.
- 2026-12-06 T154 REFUTE: prototype 0.75; Satz 72′-Lücke (EOM ⇒ Seitenfläche) per Primärreduktion 72″ geschlossen (Skalarfall vollständig), Polynomrelationen OFFEN.
- 2026-12-06 T154 REFUTE: prototype 0.75; Satz 72′-Lücke (EOM ⇒ Seitenfläche) per Primärreduktion 72″ geschlossen (Skalarfall vollständig), Polynomrelationen OFFEN.
- 2026-12-06 T155: T154-§4-Schluss (nur Spuren) zurückgenommen (Owner-Oszillator). Satz 73 Owner-Lemma + Zusätze (AΩ=0 erzwungen; Näherungsabschluss E≥m0−r) BEWIESEN. Satz 74: K=κΣQ†Q, Q=ΩEΩ⁻¹, ker=ℂΩ algebraisch BEWIESEN; komponentenweises (★) liefert nur κHess V_Ω ⇒ m≤0 für jede kompakte Gruppe (BEWIESEN, Ricci-Fassung zurückgenommen); 74′ Intertwining mit Zieloperator K^(1)≥0 = Bakry–Émery inkl. Ric. Satz 75 Hodge: U(1) b1>0 ⇒ Intertwining-Schranke 0 bei jeder Kopplung (BEDINGT, 1D-Numerik hodge_plaquette O(h²)); H¹_bas=0 für halbeinfaches G (BEWIESEN); ko-exakte 1-Form-Lücke Vermutung/neue Pflicht. REFUTE research 0.85.
- 2026-12-06 T155 §8: (★′) bei schwacher Kopplung: gaußsches Kleinfeld gibt κ(Ric+HessV)≈W+κRic (UV-Scheinmasse ~g²); mit asymptotischer Freiheit muss das Infimum in nicht-gaußschen Regionen gegen 0 gehen (BEDINGT). Nächste Probe: 2-Plaketten-Orbitraum (α,β,γ).
- 2026-12-06 be_two_plaq (nmax=4, ngrid=4, g²=4): Mult.-Formel 7.95e−12, gap 6.01160 = Ladder, ρ_min(BE punktweise, horizontal) 0.3183 ⇒ BE/gap 0.106. Lauf 6/6/{4,2,1} abgebrochen (nur punktweiser Fehlschlagnachweis, Owner-Auftrag). Anomalie: 8 negative Koeffizienten im Grundzustand bei min Ω 0.898 > 0 — Hypothese Basiseffekt (Charakterprodukte), OFFEN.
- 2026-12-06 T156: Satz 76 Polarzerlegung σ(K|ℋ)\{0}=σ(DD*|cl ran d) BEWIESEN ⇒ koexakte Pflicht (T155 §3/§7) gestrichen; Maxwell-Kontrolle hodge_plaquette: exaktes Bild reproduziert Skalarspektrum 5-stellig, harmonische Mode außerhalb. 76′ geschlossen+invariant=exakt, Horizontalität automatisch (halbeinfach). 77 Owner-Gewichtsidentität nachgerechnet; skalare Gewichte gedeckelt durch Unterkante auf allen Formen (inkl. geladenem Sektor). 78 Jet-Zertifikat (J) sound; Decke=gap/κ nur auf invariant-horizontaler Jet-Menge. 78′ unreduzierter O'Neill-Term 𝒱 (S³: Ric+𝒱=Jacobi-Konvexität). 79 IMS-Komposition auf Skalaren (Großfeld via Dirichlet-Unterkante, Wahrscheinlichkeit nur im Vakuumüberlapp). 80 Vermutung: einskalig reicht nicht. PNP-T363-Abbildung §7.
- 2026-12-06 T156 REFUTE: prototype 0.80; Fehler „(J) entkommt der Decke“ (volle Jet-Menge ⇒ Decke = geladene Lücke) korrigiert; §5-Größenordnung zurückgenommen (𝒱 divergiert nahe reduziblen Punkten) → OFFEN; Satz 80 → Vermutung.
- 2026-12-06 T157 (Owner-Auftrag Elimination): SA=B mit B=−½ad_ω C, ‖B‖²=2Ric, inversenfreies Dual mit sup=𝒱 exakt, 𝒱 ≥ Ric/d_max (SU(N) 4N, SO(N) 2(N−2), G₂ 8, U(1) 0) BEWIESEN; gauge_hess.rs: HA=B ≤4.2e−7, Elimination vs Hesse 3.5e−8, 39 nichtabelsche Fälle inkl. reduzibel. ρ_geo ≈6·Ric/d_max (2D generisch, prototype).
- 2026-12-06 T157 REFUTE: confirmed 0.90 (Satz 81–85); §6 prototype 0.6 (125/L → Hypothese, 3D-Plateau unbelegt); Satz 86 o→O.
- 2026-12-06 T158 KONSOLIDIERUNG (Owner, keine Experimente): Wiederentdeckungen zugeordnet — T155 74′/T152 66 = T13-P2; T155 §8/T157 86 = T13-P3+P8.2; T156 76 = T13-P7.2+T43-P1 (Äquivalenz, G2 kein Gewinn); T156 79 ≈ T086 §1; T156 80 ZURÜCKGEZOGEN = T086 Prop 4.1; T157 82 auf T13-P5. Neu: Merge-Lemma M1 (Kato auf hh-Block × 𝒱 vertikal, keine Doppelzählung) BEWIESEN. Quellencheck: T104 Thm 4.2 braucht punktweises IR-BE ⇒ M1 gehört in Hamilton-Route R1-H (T084/T088 Zwei-Skalen + OBL-1b). Offen nur K1 (Grob-Schrödinger-Unterkante von Q_*μ_Ω bei ℓ★Λ=O(1), je Twist), K2 (UV d* wechselwirkend, OBL-8), K4 (Mannigfaltigkeits-R-dicht), K5 (Kontinuum). DO-NOT-RE-ATTACK-Liste T158 §2.
- 2026-12-06 T158 Quellencheck T084 §1/§5: M1 liefert nur q(p) auf der Grobmarginale; T084 braucht Schur-Komplement s(p) bzw. m_B ⇒ neue echte Pflicht K1′ (CBS-Winkel θ<1 grob/fein, s ≥ (1−θ²)q). G10 dokumentiert.
- 2026-12-06 T158 REFUTE: prototype 0.75 (M1/S4′ ≈0.9); §2-1 auf Gitter/ℓ≤ℓ_A/perturbativ eingeschränkt (ℓ★Λ=O(1) OFFEN, T105 kinematisch κ→2 aber nutzlos); C1/(V) nur R1-E; Hamilton-Hesse mit U=−2logΩ und M1-Decke in K1.
- 2026-12-06 T159 PREDICTION (vor Lauf energy_angle): (A) Galerkin min s/q = 1/(1+b²) exakt, nichtlinear nie darunter (Prior 0.95). (C) Skalar d=3: inf(1−θ²) ≥ (4/π²)³ ∀ℓ, ℓ=2 ≥ 1/8 (0.95); Owner-C = sup J/d_y wächst ~log ℓ (0.7) vs beschränkt (0.3). (D) Eich-transversal: inf(1−θ²) > 0, ℓ-stabil (0.75). Deterministisch, n=1 + Gitterverfeinerung.
- 2026-12-06 T159 Energiewinkel (K1′): θ²=‖B‖²/(1+‖B‖²) exakt, nichtlinear (Satz 87, BEWIESEN); Skalar 1−θ² ≥ (4/π²)³ ∀ℓ, ≥1/8 dyadisch (Satz 88; gemessen 0.778 bei ℓ=48); Eich-transversal 0.780 (ℓ≤48, EMPIRISCH, dichte Kontrolle 4e-14); Owner-C=J/d_y korrekt (Satz 89), aber C ≥ (4/π²)lnℓ − π²/4 → ∞ (Satz 90: Uniformität WIDERLEGT); Ersatz H⁻¹-Score C₋₁, für Gauss exakt =‖B‖² (Satz 91). Neues K1′ = gleichmäßiges C₋₁ wechselwirkend (OFFEN). K4 nicht berührt; Mannigfaltigkeit OFFEN. Vorhersagen: A/C-Schranke/D bestätigt, C~log ℓ asymptotisch bestätigt (präasymptotisch schneller, datierte Korrektur). Anomalie 0.729 (ℓ=8, K→0) = Konditionierungsartefakt, durch MGS behoben. Refuter: confirmed 0.88 / Eich prototype 0.75; Korrekturen eingearbeitet. DO-NOT-RE-ATTACK: K1′ über Varianz-Score/Poincaré-Produkt (verliert ln ℓ).
- 2026-12-06 T160 PREDICTION (vor Lauf nongauss_angle): nicht-gausssches 2D-Modell; inf s/q ≥ 1/(1+C₋₁) bis auf O(h)-Diskretisierung, Slack ≥ −1e-2 und mit Gitter schrumpfend (Prior 0.85); Fall λ=κ=0 (Gauss) Slack → 0 (exakt); C₋₁ ≤ C stets. Falsifiziert, wenn Slack negativ und mit Gitter nicht schrumpfend.
- 2026-12-06 T160 PREDICTION (vor Lauf energy_angle pf): H⁻¹-PF-Schranke a ≤ √(C₋₁(τ)C₋₁′(τ)) im freien Skalarfeld d=3, τ=c·ℓ: gleichmäßig < 1 in ℓ für c ∈ {0.25,0.5,1} (Prior 0.8); bei c=1 klein (~e^{-2π}·O(1)). Falsifiziert, wenn sup_K → 1 mit ℓ.
- 2026-12-06 T160 Transportform: Satz 92 (H⁻¹ ≤ kinet. Energie jedes Transportfelds), 93 (Divergenz-Score-Identität auf Mannigfaltigkeiten, s ≥ q/K mit Verzerrung; Gitter-Blockabbildung BEDINGT), 94 (H⁻¹-PF a ≤ √(C₁C₁′), ohne C_P; Gauss gleichmäßig: 0.21 bei τ=ℓ/4); nicht-gausssch 2D: Sätze 89/91 in 15/15 Läufen bestätigt (Vorhersage bestätigt). Refuter: prototype, Sätze 0.85, 'Fisher-Zerfall entfernt' überzogen → Rate/C_P entfernt, Zerfallsgehalt bleibt (Umformulierung). Satz 95 (synchrone Kopplung) ungeprüft. K1/K1′/K2/K4/K5 OFFEN.
- 2026-12-06 T161 Satz 96 (Kandidat, Subagent): gleichmäßige Eichfaser-Schranke 1−θ² ≥ c* ≈ 9.5e-8 ∀ℓ,K (Split-/Linien-/Paar-Lemmata), Slacks ≥0 ℓ≤32. Anomalie 0.7724 (ℓ=32) = f64-Artefakt (MGS: 0.8268). ν-Reduktion: gültig, aber unbrauchbar (DO-NOT-RE-ATTACK). T159-Tabellen = Gitterminima (Korrekturhinweis gesetzt). Refuter läuft.
- 2026-12-06 T161 Refuter: Satz 96 prototype→confirmed (0.85); S4 für ℓ=2 korrigiert, CS-Schritt S2(ii) ausgeschrieben, Linien-Slack 0 trivial (gemeinsamer Kern). Gauss-K1′ (Eichfeld, transversal, inkl. Nullmoden) damit BEWIESEN (c*≈9.5e-8, numerisch ≈0.78). Verifier-Spalte 'exact' nahe Achse unzuverlässig (beide Richtungen).
- 2026-12-06 T162 PREDICTION (vor Lauf block_bochner): Satz 97 (SG-Otto–Reznikoff auf Produktmannigfaltigkeiten) – gap ≥ λ_min(M) in allen 5 Rotor-Fällen (Prior 0.9); Fall a=0,k=1 (starke Kopplung) evtl. λ_min<0 (trivial). Falsifiziert bei gap < λ_min(M).
- 2026-12-06 T162 K4: Satz 97 (SG-Otto–Reznikoff auf kompakten Produktmannigfaltigkeiten, Γ₂-Blockargument) Refuter confirmed 0.92, Prior Art EXTERN (Helffer/Bodineau–Helffer/Ledoux/OR) – K4 als Werkzeug BEWIESEN; Eingabe für ν★ = K1. Rotortest 12/12 inkl. Schärfe (k=c=0: Slack 4e-15). Feinblock-Anwendung scheitert schon gaussisch (ρ~1/ℓ² vs κ~1) → nur auf ν★. Lean EnergyAngleCore (4 Sätze, Standardaxiome; block_two = Gershgorin-Spezialfall). T160 Satz 95: flach confirmed, SU(N) mit gedämpftem Paralleltransport W_τ (BEL, EXTERN), K2-Bedingung sup E|W_τe|²·C₁′ ≤ 1−δ.
- 2026-12-06 T163 PREDICTION (vor Lauf block_bochner local): Satz 98 (konfigurationsabhängige Blockmatrix M(u), ρ_i(u_{≠i}) punktweise) gap ≥ inf_u λ_min(M(u)) ≥ worst-case-λ_min (Satz 97) in allen Fällen (Prior 0.9); Holley–Stroock ρ_i(u) ≥ e^{-osc_i} stets (Prior 0.99).
- 2026-12-06 T163 K1: Satz 98 (punktweise Block-Bochner, eigenfunktionsgewichtet λ ≥ E_{w_f}[λ_min M(u)]) Refuter confirmed 0.90 nach Korrektur (c) '≥' + Perron; Vorhersage bestätigt (7/7, Fall 4: E_w Λ=0.361 vs inf Λ=−0.594). Satz 98.1 Defekt-Reduktion BEDINGT auf DGE; DGE NICHT lokal (Refuter); blockweiser BBCG-Lyapunov zirkulär (1/λ) bzw. Faktor N bzw. nur ρ_i-Schranke → DO-NOT-RE-ATTACK in Einzelblockform; offen: Cluster-Lyapunov bei unterkritischer Defektperkolation. block_bochner.rs e668de0b1ea630fc.
- 2026-12-06 T163 §5 Umkehrversuch H_inv ((α)+Seltenheit ⇏ DGE via Z₂-SSB): INCONCLUSIVE – SSB-Kandidat verletzt bereits (α) (Faser-Doppelmulde bzw. Lifshitz-Faserlücke), Flaschenhals erscheint als (α)-Versagen. Vermutung (α)+unterkritische Defektperkolation ⇒ DGE OFFEN. ~~Nächste Probe Rust-Rotorkette N=3–4~~ zurückgezogen (endliches N entscheidet Volumen-Uniformität nicht); nächster Schritt Herleitung (Cheeger/Pfade um Defektcluster).
- 2026-12-06 T164 PREDICTION (vor Lauf block_bochner Kato): Satz 99 (Bochner+Kato, lokaler Schrödinger-Operator) r := min_i inf spec(−L + V_i), V_i = ∂_i²H − |∂_1∂_2H| (Ric S¹=0): r ≤ gap in allen 7 Rotorfällen (Prior 0.95); in Produktfällen r < gap strikt (Prior 0.7, f' wechselt auf S¹ das Vorzeichen); r > inf_u λ_min M(u) (Satz 98a) in den Fällen mit seltenen negativen Krümmungsregionen (Fall 4) (Prior 0.6).
- 2026-12-06 T164 Satz 99 (Bochner–Kato, lokaler Schrödinger-Operator −L+V_i) BEWIESEN/EXTERN; Anti-Gibbs-Nullmode e^{H}: notwendig r ≤ E_{e^{H}}[V−ΔH] ⇒ leer für 1D/Ric=0-Blöcke (r=0 exakt im Produktfall). Vorhersagen: 1 bestätigt, 2+3 FALSIFIZIERT. DO-NOT-RE-ATTACK für U(1)-artige Blöcke; SU(2) (Ric=2) OFFEN. block_bochner.rs afe993fffef3af71.
- 2026-12-06 T164 Refuter confirmed 0.85 (numpy-Replik r auf 4 Stellen, nm 7/11); Korrekturen eingearbeitet: Formbereich, Bedingung min_i E_{e^H}[V_i+|∇H|²], Produkt-Nullmode e^{H_i} + Perron, Fall-3-Falsifikation nur empirisch für 7 Fälle, SU(2)-Ric-Normierung. Nächste Probe: echter SU(2)-Block, E_{e^H}-Mittel.
- 2026-12-06 T164b PREDICTION (vor Lauf su2_kato): Ein SU(2)-Block (Einheits-S³, Ric=2), H=−β cosψ, ∇²H=β cosψ·g, V=2+β cosψ. (1) gap ≥ r für alle β (Prior 0.97); (2) β=0: gap=3, r=2 (Kontrolle); (3) r > 0 auch für β > 2, wo Bakry–Émery punktweise versagt (V(π)=2−β<0) — Heuristik E_{e^H}[V+|∇H|²] ≈ 3.5+2β (Prior 0.5); (4) r ≥ 2−β stets (trivial).
- 2026-12-06 T164b su2_kato: Vorhersagen 1,2,4 bestätigt, 3 (r>0 für β>2) BESTÄTIGT: r≈β, gap−r=0.033 bei β=32, während BE punktweise 2−β. Satz 99 auf S³-Block fast scharf, auf S¹ leer. Nächste Probe: zwei gekoppelte SU(2)-Blöcke. su2_kato.rs da44332d166b8da8.
- 2026-12-06 T164c PREDICTION (vor Lauf su2_pair_kato): zwei SU(2)-Blöcke x,y∈S³, H=−β(x₀+y₀)−k x·y, V_1=2−k+βx₀+k x·y (κ=k, ‖P_xP_y‖=1). Invarianter Sektor (ψ₁,ψ₂,γ), Lanczos. (1) r ≤ gap_inv (2. Eigenwert im invarianten Sektor, obere Schranke der Lücke) (Prior 0.97); (2) r > 0 in Fällen mit min V = 2−β−2k < 0 (Prior 0.55); (3) r fällt mit k bei festem β (Prior 0.8); Kontrolle: Eigenwert 0 für −L (Konstante) auf 1e−8.
- 2026-12-06 T164c su2_pair_kato (n=24, Kontrollen e0≤3e−14, β=k=0 → r=2, gap_inv→3): Vorhersagen 1,2,3 bestätigt; r≈β (8.07 bei β=8,k=4 vs Satz 97 ≈0.9); Kopplung nur über k(1−x·y). Lanczos-Erstlauf verworfen (unkonvergiert). Nächste Probe: O(4)-Ring N SU(2)-Rotoren, r(N,k). su2_pair_kato.rs 7761306505c1f41e.
- 2026-12-06 T164 §5 Refuter confirmed 0.9; §6 prototype 0.8: gap_inv nicht scharf (wahre Lücke im Vektorsektor: 4.878 vs 6.12), FD-r von oben konvergent (Schätzung), Satz-97-Vergleich unter Monotonie-Annahme, O(4)-Kontrolle als tautologisch gestrichen. Offen: Vektorsektor des Paars; O(4)-Ring r vs gap~1/k.
- 2026-12-06 T164d PREDICTION (vor Lauf su2_pair_kato mit gap_ub): Vektorsektor-Testfunktionen f=e·(c₁Im x+c₂Im y), c₁=±c₂, orbit-gemittelt: E|∇f|²=E[c₁²(1−s₁²/3)+c₂²(1−s₂²/3)], Var=E[(c₁²s₁²+c₂²s₂²+2c₁c₂s₁s₂cosγ)/3]. (1) gap_ub ≥ r stets (Prior 0.97); (2) Kontrolle k=0, β=4: gap_ub innerhalb 5 % von 4.878 (Prior 0.7); (3) r/gap_ub ≥ 0.8 in allen gekoppelten Fällen (Prior 0.6).
- 2026-12-06 T164d gap_ub: Vorhersagen 1,2 bestätigt, 3 bei β=1 FALSIFIZIERT (r/ub=0.61), β≥4 ≥0.84, β=8 ≥0.95. Satz 99 auf SU(2)-Paar ohne Fenster (Verlust ≤ ~2/3 bei starker Kopplung). su2_pair_kato.rs b22d5bacd45507b8.
- 2026-12-06 T164e PREDICTION (vor Lauf su2_pair_kato cluster): Satz 100 Cluster-Reduktion r ≥ inf_bc λ₀(−L_N^{bc}+V_i). Kette d=1, Cluster N={x,y}, äußere Nachbarn kollinear ±e₀ (Probe, nicht bewiesener Worst Case). Vergleich Ein-Platz-Cluster r_site = r_single(|β−2k|) − 2k. (1) r_cl ≥ r_site in allen Fällen (Prior 0.8); (2) r_cl > 0 bei β=8,k=2 (Prior 0.7); (3) r_site < 0 bei β=4,k=2 (Prior 0.8).
- 2026-12-06 T164e Satz 100 (Cluster-Reduktion, volumen-unabhängig) BEWIESEN; Probe Kette SU(2), kollineare Ränder: Vorhersagen 1–3 bestätigt (β=8,k=2: Cluster 4.12 vs Einplatz 0.34); bei k=β/2 beide knapp negativ. Offen: nicht-kollineare Worst-Case-Ränder, Clusterwachstum. su2_pair_kato.rs abaa5c865ba71f4b.
- 2026-12-06 T164 §7–8 Refuter prototype 0.80: Satz 100 korrekt ohne N⊇N₁(i), braucht DLR/endliche Reichweite (K1-Satz BEDINGT); 'kein Fenster' zurückgenommen (Kette k=β/2 r<0); r_site ≠ Satz-97-Niveau (Satz 97 ≈0.88 bei (8,2)); Rand geht auch in V ein. Nächste Probe: nicht-kollineare Ränder (6D), Clusterwachstum, Block-Dobrushin-Baseline.
- 2026-12-06 T164f PREDICTION (vor Lauf su2_cluster): Kronecker-Ritz-Löser (Polynome·e^{b x₀/2} je Platz, Grad D). Kontrollen: (a) λ₀(S) ≈ 0 auf 1e−3 bei D=4; (b) N=2, kollinear, reproduziert FD-Cluster (4,1)=2.027, (8,2)=4.118 auf 2 % (Prior 0.75). Hauptfragen: (c) N=3-Cluster schließt das Fenster bei k=β/2 (r>0 bei (4,2)) (Prior 0.5); (d) nicht-kollineare Zufallsränder unterbieten kollineare um < 10 % (Prior 0.6).
- 2026-12-06 T164 §9 (Herleitung): Satz 99 mit Einzel-Link-Blöcken für SU(2)-Wilson d=4: V_l ≤ 2−12β punktweise ⇒ r ≤ E V < 0 für β>1/6, clusterunabhängig (Plaquette 3:1 Mischterme:Diagonale vs Kette 1:1). DO-NOT-RE-ATTACK Einzel-Link-Blöcke bei Plaquette-Wirkung; nötig: bindungsartige Blockkopplung oder Faserlücken-Kato-Hybrid.
- 2026-12-06 T165 Satz 101 (Herleitung): SU(2)-Wilson Langevin-gap ≥ 2−6(d−1)β via Satz 99+100+H/3-Lemma; d=4 β<1/9 (β_SZZ<1/36) vs SZZ 1/48; Kontrolle: punktweise Fassung reproduziert SZZ-Schwelle exakt. Refuter + Literaturcheck laufen.
- 2026-12-06 T165 Refuter confirmed 0.88 (SZZ-Normierung an Primärquelle 2204.12737 bestätigt); Korrekturen: Provenienz 'bekannte Methode (Helffer–Sjöstrand/OR), neue Anwendung', Dobrushin-Vergleich heterogen, L≥2, nicht scharf (3 vs 2). Neuheit research-level (3 Suchen).
- 2026-12-06 T165b PREDICTION (vor Lauf su2_kato vmf): vMF-Lemma: gap(μ_b ∝ e^{b x₀} auf S³) ≥ 3 für alle b ≥ 0, monoton in b (Prior 0.85). Falls ja: Satz 102 (Satz 97 + vMF) gap ≥ 3−6(d−1)β (d=4: β<1/6, β_SZZ<1/(8(d−1))).
- 2026-12-06 T165b vMF-Lemma Vorhersage bestätigt (EMPIRISCH: min(gap−3)=−6e−7 bei b=0, monoton, n=2000/4000). Satz 102 BEDINGT: gap ≥ 3−6(d−1)β (d=4 β<1/6). Literaturprüfung + Refuter gestartet.
- 2026-12-06 T165 Satz 102 BEWIESEN (Poincaré): gap ≥ 3−6(d−1)β (d=4 β<1/6, β_SZZ<1/(8(d−1))); vMF-Lemma gap ≥ n auf S^n BEWIESEN (Testfunktion sinψ e^{−a cosψ}, Sektoren l=0 via h=g′, l=1), Refuter confirmed 0.87, von mir nachgerechnet; Zeilensummen-Korrektur (L=2-Torus); ersetzt Satz 101; Literatur: keine Schwelle ≥1/(8(d−1)) gefunden (nicht erschöpfend).
- 2026-12-06 T164 N=3-Cluster: Fenster bei k=β/2 geschlossen (r=2.964, D=4; konvergiert). T165 Satz 103 (Störungsform, BEWIESEN als Implikation) + bedingte K1-Reduktion: ν★ Wilson-artig mit 3e^{−o}−18β★−r₂ ≥ κ; Zielschwelle g★²>24. su2_cluster.rs cf07f37dda4cd295.
- 2026-12-06 T164 N=3 Zufallsränder (10 Proben, D=3, (4,2)): alle ≥ 3.4, Minimum = kollinear (−,−) 2.972.
- 2026-12-06 T165 §5 Refuter: Satz 103 confirmed 0.85; 'Reduktion von K1/m_B' KILL wie formuliert → hinreichendes Kriterium für S4-Eingabe (Poincaré q≥κ‖p‖²), m_B braucht G10. T164 N=3: Code confirmed 0.85, Fensterschließung prototype 0.75; (8,4) D=3 unkonvergiert; r obere Schätzungen.
- 2026-12-06 T165 Erreichbarkeit (EXTERN, hep-lat/0609047v2 Tab.3 via Subagent): ein Blockschritt von β=2.5 gibt β_{1/2}≈2.0–2.5, |β_1|≲0.3; Zielschwelle 1/6 ~Faktor 12–15 tiefer, nur für ℓ★ ≫ ξ plausibel (unbelegt). Keine Iterationsdaten.
- 2026-12-06 T164 (8,4) N=3 D=4: r = 7.1525 (e₀=3.2e−3) vs D=3 7.141 → stabil ≈7.15±0.02. EMPIRISCH, obere Ritz-Schätzung.
- 2026-12-06 K2 via Satz 95 + Feynman–Kac (Blockvektor b_i=|W_i e|, kooperativer Vergleich, Irrfahrt mit Tötung 2V_i): ergibt E_μ|W_τe|² ≤ e^{−κτλ₀(−L+2V_i)} nur für stationären Start und blocklokales e — dasselbe Kato-Potential wie Satz 99, also durch T164 §9 für β>1/6 leer. Kein eigener T-Eintrag (Subsumtion). Exaktes E|W|² (Sym²-Witten-Operator) bleibt OFFEN = K1-Kern (T160 §3a).
- 2026-12-06 T166 PREDICTION (Herleitung, keine Rechnung): Für SU(2)-Wilson-artige eichinvariante Wirkung und jede Blockzerlegung der Links in Einzellinks oder Blöcke mit innerem Platz gilt λ_min(M_Satz97) ≤ 3 − N̄·(β − r_pair) (N̄ = mittlere Zahl Nachbarblöcke mit gemeinsamer Plaquette ≥ 2d). Folge: Satz 97 in Linkvariablen auf ν★ verlangt β★ < 3/(2d) (d=4: 3/8 vs Einzellink 1/6); erreichbares β★≈2 ausgeschlossen. Prior 0.8 (Risiko: ρ_B-Oberschranke, κ-Attainment).
- 2026-12-06 T166 Satz 104 (Herleitung + exakte Zählung): Vorhersage bestätigt und verschärft — Würfel-/Sternblöcke 3−20β★/3−24β★ schlechter als Einzellinks 3−18β★ (exakter Satz-97-Wert = Satz 102). Satz 97 auf ν★ braucht β★ < 3e^{o}/18 + r_pair. Refuter gestartet.
- 2026-12-06 T166 Refuter confirmed 0.88; Folgen auf Zerlegungsklassen eingeschränkt (Slabs N=2, L/m=2 N=10 als Gegenbeispiele zur allgemeinen Form); bei β★≈2 scheitert jede Klasse-(a)-Zerlegung mit N̄≥2 (meine Ergänzung, nicht refutiert). Nicht erfasst: N̄<2 und Eichfixierung.
- 2026-12-06 T164 (4,2) N=3 D=5: r = 2.96232 (e₀=2.1e−6) vs D=4 2.96381 → konvergiert ≈2.962±0.002, Fensterschließung bei k=β/2 bestätigt (EMPIRISCH, obere Ritz-Schätzung, Worst-Case-Rand angenommen).
- 2026-12-06 T167 PREDICTION (vor Lauf axial_chain): Eichfixierte Lücke von T166. Axialeichung, Block = ein räumlicher Link über 2 Zeitschichten; frustrierter Rand (Zeitfelder βa, −βa, räumliche Stapel paarweise ±) ⇒ Maß O(3)-invariant (Stabilisator von a) ⇒ ρ_B ≤ 3/s − 1, s = E sin²ψ₁. Vorhersage: s(β) ≥ 0.3 für alle β ∈ [0.1, 20], s(∞) > 0 ⇒ ρ_B = O(1) gleichmäßig in β, N = 14 (d=4) ⇒ Satz 97 in Axialeichung mit diesen Blöcken scheitert ab β★ ≈ 0.6 sicher bei β★ = 2. Prior 0.75. Falsifiziert, falls s(β) → 0 (Konzentration trotz Frustration).
- 2026-12-06 T167 Vorhersage bestätigt: s(β) ∈ [0.70, 0.75] für β ∈ [0, 50], s(∞) = 3/4 ⇒ ρ_B ≤ 3.28 gleichmäßig; Axialeichung rettet Satz 97 nicht (Decke 3.28 − 14β★). Mechanismus: frustrierter Rand + Stabilisator. Refuter gestartet.
- 2026-12-06 T167 Refuter confirmed 0.87 (Kern). Korrekturen: Axialeichung nur mit offener Zeitrichtung oder Polyakov-Schicht; 'exakt' gestrichen (Gleichheit nur L_t→∞); Mechanismus nur in Axialeichung gezeigt; Übertragung gap_orig|inv ≥ gap_axial ergänzt. DO-NOT-RE-ATTACK: Satz 97 mit sup-κ in Axialeichung (Einzellinks, 2-Ketten) bei β★ ≳ 0.24.
- 2026-12-06 T168 (Literatur + Herleitung): Li–Lu 2610.35759, CCP 2503.19419, Bonati et al. 0911.1721 gelesen. Vorab-Erwartung 'erste Ordnung bei β★≈2' (nicht vorab protokolliert) WIDERLEGT: Endpunkt β_c=2.727, β★≈2–2.5 im Crossover. Lemma 106 (lineare SL auf Sphären, Varianzerhaltung) + Hindernis: keine deterministische Konzentration auf S³ ⇒ f.s.-Endpunkt-Lücke zirkulär. Bedingte Reduktion: sup_h‖Cov‖ + Erwartungs-Endpunkt. Refuter gestartet.
- 2026-12-06 T168 Refuter prototype (Kern 0.85). Korrigiert: Hindernis = 4-Linearität der Plaquette (Γ-adaptierte SL entkoppelt deterministisch, vMF-Lemma gibt Endpunkt-Lücke ≥3); isotrope SL exakt zirkulär (essinf ≤ gap(ρ)); Bonati nur skalare Suszeptibilitäten; β★-Crossover-Zuordnung Vermutung (adjungiert β₁ bis −0.31). Nächste Probe: HS-artige Darstellung von e^{(β/2)ReTr U_p} mit quadratischer Link-Kopplung.
- 2026-12-06 T169 PREDICTION (Herleitung): Die 4-Linearität (T168 E1) ist kein Hindernis für eine HS-artige Zerlegung. Für Einheitsquaternionen gilt a·b = (|a+b|²−2)/2, also e^{βX·Y} = e^{−β}E_{φ∼N(0,β)}e^{φ·(X+Y)} mit X = U₁U₂, Y = U₄U₃. Zweimal angewandt wird das Wilson-Maß zur exakten positiven Mischung von Produkt-vMF-Maßen über Gauß-Hilfsfelder. Prior 0.85. Erwartete Restfrage: Konvexität/Mehrskalenkontrolle der Hilfsfeld-Marginale.
- 2026-12-06 T169 Lemma 107 Vorhersage bestätigt (Herleitung; Algebra numerisch 1.8e−15; MC bei β=0.1 konsistent, bei β≥0.5 schwerverteilt-verzerrt wie erwartet). Vergleichslemma gap ≥ 3(1−a), a = max. Korrelation U↔ζ. Refuter gestartet.
- 2026-12-06 T169 Refuter research 0.85: Lemma 107 korrekt aber BEKANNT (Vairinhos–de Forcrand 1409.8442); 'Hindernis erledigt' zurückgenommen → nur verlagert in ζ-Marginale; a<1 gleich stark wie Ziel. Glatte Variante übernommen. Meine Mitteilung an den Nutzer ('Hindernis aufgehoben') war Overclaim — korrigiert.
- 2026-12-06 T169-Nachtrag (Herleitung, nicht refutiert): Lineare Tests geben pro Plaquette a ≥ βs/(βs+1), s = (1+⟨½TrU_p⟩)/2 (Einzelplaquette β=2: a ≥ 0.59). Eichinvarianz macht Cov(S_p,S_q)=0 für p≠q (S_p = U₁U₂+U₄U₃ ist ein eichkovarianter Diagonallink), lineare Tests wachsen also nicht mit dem Volumen; Langreichweite nur über eichinvariante Hilfsfeld-Schleifen. Keine Entscheidung über a<1 möglich ohne die Zielaussage.
- 2026-12-06 Einordnung (EXTERN, aus Erinnerung: Stroock–Zegarlinski 1992): Für endliche Reichweite und kompakte Spins ist gleichmäßige LSI ⇔ Dobrushin–Shlosman-Mischung (vollständige Analytizität); Wilson-Links fallen darunter. K1 auf ν★ ist damit äquivalent zu DS-Mischung bei β★ — nicht durch T166 ausgeschlossen (Einfluss-Abfall statt sup-κ), aber eine endliche-Volumen-Prüfung in 4D mit Boxen ≫ ξ ist rechnerisch nicht zertifizierbar. Literatursuche (1 Suche): keine DS-Analyse für 4D-Gittereichtheorie gefunden.
- 2026-12-06 Direktive „Inverse Constructive Renormalization“ übernommen. Literatur gelesen (ZITAT): Tomboulis 0707.2179 (§3–§6), Ito–Seiler 0803.3019, 0901.4246. Einwände: (E-NA) MK-Fluss trennt U(1) nicht von SU(2) ⇒ jedes Argument ohne nichtabelsche Eigenschaft scheitert an U(1) (Guth/Fröhlich–Spencer); (E-IFT) lokales IFT ≠ globale Fortsetzung (Kanazawa Ψ=e^{−t}−1+2λ); (E-r) r<1 hebt effektive Dimension über 4 (Fluss zur schwachen Kopplung, Bifurkation β≈4.8 bei r=0.9); (E-Z) Erhalt skalarer Z-Gleichungen ≠ Erhalt der Theorie (gemeinsames α* für Z, Z⁻ unbewiesen).
- 2026-12-06 T170 PREDICTION (Herleitung): (a) Es gibt eine EXAKTE eichinvariante RG-Abbildung ohne Wilson-Familien-Annahme: Markov-Zellendezimation auf das (d−1)-Skelett der b-Blockzerlegung; Kovarianzen lokaler eichinvarianter Observablen in verschiedenen Zellen sind exakt Kovarianzen bedingter Erwartungen unter der Skelett-Marginale ⇒ exponentielles Clustering (Massenlücke im Korrelationssinn) überträgt sich EXAKT von der Marginale auf μ (beantwortet E-Z: Maß statt Skalar). (b) Ein Dobrushin-Becken in Link-/Stratum-Variablen ist eichbegrenzt: Σ_k C_ik ≥ τ_i := sup TV(γ_i, (g_x)_*γ_i); erwartet τ_i→1 bei schwacher effektiver Kopplung ⇒ Becken = starke effektive Kopplung der Grobvariablen. (c) Erwartung: das Treffen des Beckens bei beschränkter physikalischer Skala ist äquivalent zu K1/K2 und muss eine für U(1) falsche Eigenschaft benutzen; Kontrollen: U(1) (Becken nie erreicht, Coulomb-Phase), G₂, zusätzlich 2D-O(3) (asymptotisch frei, Lücke unbewiesen — jede Methode, die dort versagt, kann 4D nicht lösen). Ergebnis→Schluss: (a)+(b) bewiesen ⇒ Rahmen T170 steht, nächster Schritt nichtabelsche Kontraktion der Zellfaktoren; (b) widerlegt (τ<1 bei schwacher Kopplung) ⇒ Dobrushin-Becken direkt bei schwacher Kopplung prüfen.
- 2026-12-06 T170 Refuter: Satz 108 confirmed 0.9 (Randflächen-Plaquetten einer Zelle zuordnen; Rate pro Zellschritt); Lemma 110 confirmed 0.9 (β*=0.215117 unabhängig scipy/MC reproduziert; nur ungewichtetes Zeilensummen-Kriterium, L≥3; Bałaban-Übertragung = Vermutung); Folgerung 111 KILL als Kontrolle 0.85: Einzellink-Dobrushin auf der Skelettmarginale scheitert bei großem β für jede kompakte Gruppe (Laplace, g_x=−1) ⇒ U(1)-Scheitern trivial, Vorhersage (b) bestätigt, Vorhersage (c)/„SU(2) erwartet ja“ in Skelettvariablen WIDERLEGT. §4 K-inv in Blockform = bekanntes DS-/Martinelli–Olivieri-Kriterium (Umformulierung). DO-NOT-RE-ATTACK: Dobrushin-Zeilensummen in Link- oder Skelettlinkvariablen bei schwacher Kopplung; Markov-Skelett als „exakte RG + Becken“ (Exaktheit und Becken unvereinbar).
- 2026-12-06 KORREKTUR (Owner): T170-Schluss „Exaktheit und Grobvariablen unvereinbar“ war zu stark — ausgeschlossen ist nur Markov-Zellendezimation + ungewichtetes Einzellink-Dobrushin. Neue Direktive: exakte eichkovariante Wärmekern-Blocktransformation mit Rekonstruktionsidentitäten; kein Ausweichen auf Zentrumsvortices/2D-O(3); G₂ einschließen.
- 2026-12-06 Literatur (ZITAT 2012.03568 §3–4, Sonoda–Suzuki GFERG): Gitter-Definition e^{S_{n+1}} = e^{½Δ}∫δ(U−W'_{Δτ}(bU'))e^{−½Δ'}e^{S_n}; Z-Erhalt und Eichinvarianz gezeigt; Faktor e^{−½Δ'}e^{S_n} ist Rückwärts-Wärmeleitung (nichtperturbative Existenz nicht gezeigt). Owner-Variante (Vorwärts-Wärmekern, Markov-Kern) ist positiv und wohldefiniert.
- 2026-12-06 T171 PREDICTION (Herleitung): Für P_t(dV|U)=∏_E K_t(V_E Q_E(U)^{-1})dV gilt (A) E[F(V)|U] = (e^{tΔ}F)(Q(U)) für alle F∈L²(G^{E'}) (Spin-Netzwerke = Eigenfunktionen, Eigenwert e^{−tΣ_E C₂(R_E)}; Kantenwiederholung → Fusionskanäle, nicht ein Faktor); (B) für paarweise kantendisjunkte Spin-Netzwerke sind ALLE gemischten Kumulanten exakt κ_ν = e^{−tΣc_i} κ_μ(∘Q) ⇒ Zerfallsrate unabhängig von t (Glättung kann keine Lücke erzeugen); (C) Dichte dν/dHaar = Σ_Ψ e^{−tc_Ψ} conj(E_μ[Ψ∘Q]) Ψ; (D) Maxwell-Kontrolle: für jede lineare Blockung + Gauß-Glättung hat die exakte Gauß-Präzision P'(0)=0 ⇒ Gauß-Dobrushin-Zeilenverhältnis ≥ 1 für alle t,b (lokale S' ≠ Lücke); (E) U(1) kompakt: Aktivitäten e^{−tc}|EΨ∘Q| beliebig klein, trotzdem keine Lücke ⇒ Kleinheit der S'-Koeffizienten ist kein Lückenkriterium. Rust-Check: SU(2)-Quadratur E_{K_t}[χ_{1/2}]=2e^{−3t/4}, E[χ_{1/2}²]=1+3e^{−2t}; U(1) E[e^{2iθ}]=e^{−4t}; Maxwell-Zeilenverhältnis =1.
- 2026-12-06 T171 Ergebnis: Vorhersagen (A)–(E) bestätigt (Herleitung; Rust heat_recon: Identitäten bis 1e−8, Maxwell-Zeilenverhältnis exakt 1 bei t=0.1/1/10). Zusatz (nicht vorhergesagt): Satz 115 Komposition für Pfadprodukt-Q (Konjugationsinvarianz ⇒ Rauschen K_{nt}) ⇒ feste Schrittzeit entartet (t_n ≥ t b^{n−1}, ν_n → ⊗Haar für jede Theorie) = künstliche Unordnung exakt; Satz 117: Lücke(μ) ⇔ gleichmäßige Rate von ν_t bei b=1 (Spektrallemma, Vorfaktoren egal). Offen: bedingtes Feinfeld-Clustering für b>1; nichtabelsche Unterscheidung (Kandidat adjungierte Trivalenz).
- 2026-12-06 T171 Refuter: 112–114 confirmed (0.9), 115 Identität confirmed (bekannt: Migdal 1975, Driver/Lévy) / Deutung „künstliche Unordnung“ → nur zusätzlicher Perimeterfaktor (research), 116 b=1 confirmed / b>1 prototype / Nullmode ergänzt / Polymer-Satz als Widerspruchsargument umformuliert, 117 Spektrallemma confirmed, Äquivalenz BEDINGT (endl. Raumvolumen, T injektiv, m volumengleichmäßig). Kandidat 3 (Singulett-Kanal) gestrichen: auch U(1). Nächste Probe: Q≠1-Test, Maxwell b=2.
- 2026-12-06 Präzisierung (Owner-Rückmeldung): β-Konvention SU(2) S=β Σ(1−½Re tr U_p), β=4/g₀² (=2N/g₀²); kleines β = starke Kopplung. β★≈2–2.5 ist EXTERN-numerische Crossover-Angabe (Tomboulis–Velytsky Tab. 3, schema-/b-abhängig), kein Satz. 0.17–0.22 sind UNSERE Schranken für Einzellink-Kriterien (Satz 102 hinreichend / Lemma 110 notwendig, ungewichtete Zeilensumme), kein universelles β₀. Lattice-Starkkopplungslücke (Osterwalder–Seiler) berührt den Kontinuumslimes nicht; kontinuumsrelevant ist Bałabans UV-Stabilität (endliches Volumen, kleine Kopplung).
- 2026-12-06 T172 PREDICTION (Herleitung vor Lauf): Kommutator-Kontraktion unter Wärmekern-Gesetzen. U,V unabhängig ~ K_s (Brownsche Bewegung), C=UVU⁻¹V⁻¹, Darstellung R (Dim d). Unordnungsgrad δ := 1−E[χ_R(U)]/d (konventionsfrei). Kontraktion Γ := 1−E[χ_R(C)]/d. Vorhersage: (i) Γ = κ δ² + O(δ³) mit κ = 2·C₂(adj)/C₂(R) (BCH: log C=[X,Y]+O(3), tr log C=0); SU(2) fund κ=16/3=5.333, G₂ (7) κ=4, SU(N) fund 4N²/(N²−1); U(1) Γ≡0. (ii) Haar-Grenze δ→1: Γ → 1−1/d² (SU(2) 0.75, G₂ 0.9796). n: 2·10⁵ (SU(2)) bzw. 4·10³–10⁴ (G₂) Paare je Punkt, Standardfehler berichtet. Ergebnis→Schluss: κ bestätigt ⇒ nichtabelsche Kontraktion ist quadratisch in der Unordnung, Koeffizient gruppentheoretisch fixiert (Eingabe für Frage 4/5); Abweichung ⇒ Sampler/BCH-Annahme prüfen.
- 2026-12-06 T172 Ergebnis (vor Refuter): Vorhersage bestätigt. Γ/δ² → SU(2) 5.28±0.02 bei δ=0.0045 (Extrapol. ≈5.31; κ=16/3), G₂ 3.96±0.03 bei δ=0.006 (Extrapol. ≈3.97; κ=4); Haar-Grenzen 0.7506±0.0012 (0.75), 0.9779±0.0025 (0.9796); U(1) Γ≡0. Daten results/comm_contraction_2026-12-06.txt.
- 2026-12-06 T172 Refuter: L118 confirmed 0.95 (+R irreduzibel), L119 confirmed 0.93 → BEWIESEN über exakte e^{sΔ}-Entwicklung (f(U,1)=f(1,V)=d ⇒ führend s²Δ_UΔ_Vf(1,1)), Numerik confirmed 0.90 (SU(2) 5.315±0.018, G₂ 3.984±0.027). Gültigkeit nur im Modell unabhängiger Holonomien; Frage 5 unberührt.
- 2026-12-06 T172 Lemma 120: exakte SU(2)-Formel Γ=¾(1−e^{−sC_A})² hergeleitet (1⊕3-Zerlegung) und mit allen 5 Messpunkten ≤0.7σ verträglich. Shen 2611.39042 gelesen (ZITAT §1–6): Replica+Markierung vertikaler Plaquetten, q=1−e^{−4N²β_vert}, horizontale Lagen exakt (2D-YM-Baumintegration); Satz nur für N²β_vert ≤ b* (winzig); Bem. 4: nicht anwendbar wenn alle β groß.
- 2026-12-06 Owner-Vorschläge zu T172/Frage 5 geprüft: (a) δ-Form Γ=¾[1−(1−δ)^{8/3}]² = 16/3δ²−80/9δ³+… folgt algebraisch aus Lemma 120 (e^{−4s}=(1−δ)^{8/3}); Daten: δ=0.0045 Vorh. 5.293 vs 5.277±0.018, δ=0.0149 5.201 vs 5.211 ✓. (b) Globale Schranke Γ_R ≥ (1−1/d²)(1−e^{−sc*/2})²: mit SU(2)-exakt und G₂-Daten verträglich, Beweis NICHT erbracht (exakte Entwicklung in e^{−sC_S} hat Koeffizienten beider Vorzeichen, z. B. SU(2) (1+6e−3e²)/4) — OFFEN. (c) Elektrischer Kanal T_E W_{γ,j}=λ_j^k W_{γ,j}, λ_j=I_{2j+1}/I_1: korrekt (Schur, wie Satz 112); widerlegt nur die starke Fassung von Frage 5; λ_j<1 auch für U(1) — Einzelschleifen-Dämpfung beschränkt nicht das Spektrum. (d) U=V ⇒ Γ=0: korrekt; Minorisierung muss für das GEMEINSAME Gesetz gelten.

## 2026-12-06 — Provenienz-Nachtrag (Owner-Literaturprüfung) + Bewertung CNS 2505.16585 §4.3
- Lemma 118 (Haar-Kommutator 1−1/d²): Provenienz = Frobenius-Formel / Magee–Puder 1902.04873 (EXTERN, vom Owner gemeldet). Status unverändert BEWIESEN, aber als bekannt markieren, nicht als Neuheit.
- Satz 102 (Schwelle β_W < 1/6 für SU(2)): fällt laut Owner-Angabe mit CNS 2509.04688 Thm 1.6 (β < 1/(8(d−1))) zusammen → Provenienz „vermutlich bekannt (SZZ23/CNS)“; EXTERN, Primärquelle von mir nicht gelesen. Prüfung offen: Konventionsabgleich Def 1.4 in 2509.04688.
- Lemma 110 (0.215117): nur NOTWENDIGE Bedingung für Einzellink-Dobrushin, keine Gap-Region → nicht mit 1/6 vergleichbar.
- Lemma 119 (Koeffizient 2C₂(adj)/C₂(R)): keine Literaturquelle gefunden (Owner + eigene Suche); Provenienz „ungesucht in Lévy/Driver-Literatur“, Suchlog offen.
- CNS 2505.16585 (ZITAT, §1–3, §4 Anfang, §4.2 gelesen; §4.3 nur via Abfrage): Kontraktion ‖Gf‖ ≤ ½‖f‖ in Norm λ^ι γ^area ρ^{B−K}, λ=1/N, γ=(10³dβ)⁻¹; Bedingung 2dBλ + 2dB/(λN²) + 4dβγ/(λρN) ≤ ½ braucht dB ≪ N und dβγ=10⁻³. Remark 1.2(1): für beschränktes N fällt das Resultat auf OS78 zurück. Remark 1.7: Erweiterung braucht Norm mit Vorzeichenauslöschung („new ideas“).
  Urteil (Hypothese, kein Satz): §4.3 hat für SU(2) (N=2) keinen Spielraum — λ=1/2 macht schon 2dBλ ≥ ½ für B≥1, d=4. Eine Verbesserung mit unseren Reduktionen ist nur über eine neue auslöschungs-sensitive Norm denkbar = offene Forschungsfrage, keine Parameteranpassung. Konfidenz 0.8 (direkt aus der expliziten Bedingung abgelesen; Residuum: §4.3 im Volltext nicht Zeile für Zeile gelesen).

## 2026-12-06 T173 (Owner-Vorschlag „Exact Convolution Dilution“) — VORHERSAGE vor Rechnung
- Prüfobjekte: (a) b_max=min(w₊,w₋), p_min=|w₊−w₋|/(w₊+w₋)=tanh(½|Δlog w|); (b) ‖K_b^{*n}−1‖∞ ≤ λ_{1/2}^{n−2}(Z(2b)/Z(b)²−1); (c) Tabelle n(b) für Ziel p*=1/(2D₀), D₀=48²·81² (EXTERN, Kettenzählung nicht selbst geprüft).
- Vorhersage (inline nachgerechnet): (a) korrekt, trivial; Optimalität gilt nur in der Klasse uniform-symmetrischer Zerlegungen — für Produktgewichte ist min(∏w₊,∏w₋) nicht lokal, daher für Clusterentwicklung nicht nutzbar. (b) korrekt via K^{*n}=Σ d_j λ_j^n χ_j, |χ_j|≤d_j, Σd_j²λ_j²=‖K‖₂²−1, λ_j=I_{2j+1}/I_1 monoton fallend; Sup exakt = Σ d_j²λ_j^n (bei U=1, alle λ_j>0). (c) λ-Werte stimmen (0.4331/0.5072/0.8192/0.8542); mit Kriterium ‖K^{*n}−1‖≤p* erwarte ich n=23 bei b=2 (nicht 25) — Abweichung = andere Zielgröße beim Owner; exakter Sup liefert kleineres n.
- Negativkontrolle U(1): λ_n=I_n(b)/I_0(b)<1, gleiche exponentielle Verdünnung ⇒ Mechanismus ist NICHT nicht-abelsch; der gesamte Inhalt muss in der geometrischen Zerlegung (Restwechselwirkungen/Bianchi-Zwänge in d>2) liegen, sonst Widerspruch zu Guth/Fröhlich–Spencer. Prior: 0.9.
- Ergebnis → Schluss: λ/n wie vorhergesagt → (b),(c) bestätigt, Fokus auf Geometrie-Lücke; Abweichung >1 % in λ → Konvention klären.
- n=1 (deterministische Rechnung), Rust-Bin conv_dilution, Bessel-Reihe f64 (nicht zertifiziert).
- 2026-12-06 T173 ERGEBNIS (results/conv_dilution_2026-12-06.txt, Bug: Bessel-Reihe Endlosschleife bei Unterlauf t=s=0, behoben `<=`): λ_{1/2}=0.433127/0.507195/0.819249/0.854185 ✓ (Owner-Werte exakt). Parseval-Assert A=Σd²λ²=Z(2b)/Z(b)²−1 ✓. n (Kriterium ‖K^{*n}−1‖∞≤p*): Schranke 23/28/100/128, exakter Sup 23/28/94/119 — Owner 25/30/107/137 (andere Zielgröße, gleiche Größenordnung; Vorhersage „23 bei b=2“ bestätigt). U(1)-Kontrolle: λ₁=I₁/I₀=0.698/0.765/0.935/0.949, n=51/68/280/357 — ebenfalls exponentielle Verdünnung ⇒ Faltung allein ist NICHT nicht-abelsch (Vorhersage bestätigt). Refuter folgt.
- 2026-12-06 T173 Refuter: Satz 121 confirmed 0.95 (Standard: maximale Kopplung), Lemma 122 confirmed 0.95 (scipy unabhängig reproduziert; Migdal/Driver/Lévy), H173 research 0.6 — Korrekturen eingearbeitet: Faktor 2 in Folgerung (Δlog w ≤ 2b), U(1)-Konstante explizit, „nicht-abelsch“ → „Eigenschaft, die 4D-U(1) fehlt“ (Z_N, 3D-U(1) gapped), Fusion: keine NEUE Verdünnung (Drouffe–Zuber, Oeckl–Pfeiffer). Shen-Beschreibung: ZITAT aus eigener Lektüre §1–6 (N²β_vert ≤ b*, Remark 4). Nächste Probe Q173: einzelner dreiwertiger Link SU(2) vs U(1), Fusionsschranke über 6j.

## 2026-12-06 T174 (Owner-Vorschlag „Fusionswechsel“) — Inline-Prüfung + VORHERSAGE
- (1) P=∫⊗R_i(g)dg orthogonaler Projektor auf Inv, ‖P‖=1 sobald Inv≠0: korrekt, klassisch ⇒ Q173 für isolierte Fusion negativ (übernommen).
- (2) ⟨A,B⟩=1/d, ‖P_AP_B‖=1/d, ‖(P_AP_B)^n‖=d^{−(2n−1)}: nachgerechnet korrekt (a=δ_ijδ_kl/d, b=δ_ilδ_jk/d). Provenienz: Gram-Matrix der Paarungen = Brauer-/Weingarten-Kalkül (⟨σ,τ⟩=d^{#Zyklen−k}), 't Hooft-Doppellinien-Genusunterdrückung — nicht neu.
- Einwand (Hypothese H174, Prior 0.8): Der Faktor ist topologisch, nicht metrisch. Für eine geschlossene Einzel-Darstellungs-Fläche S im Charakterentwicklungs-Bild ist das Gewicht (d λ)^F·d^{−E}·d^{V}=d^{χ(S)}λ^{F} (Drouffe–Zuber). Erzwungene Paarungswechsel ⇔ Genus/Kreuzungen, nicht Abstand. Gegenbeispiel-Kandidat für „geschützter Kanal“: verbundene Korrelation ⟨W(C₁)W(C₂)⟩_c via Ringfläche (χ=0) ⇒ d⁰=1, kein Fusionsabzug; Abfall nur λ^{Fläche} = Faltungsverdünnung, die U(1) auch hat. ⇒ Fusionswechsel unterdrückt nur nichtplanare Beiträge, liefert keine abstandsextensive Kontraktion; Q174 voraussichtlich: geschützte Kanäle existieren (genus-0-Röhren).
- Ergebnis→Schluss: Refuter bestätigt d^χ-Zählung + Ringkanal ⇒ T174-Rust (Fusionsräume 4/6 Fundamentale) zurückstellen, Q174 negativ für abstandsextensive Kontraktion; Refuter findet Fehler ⇒ Owner-Plan (Rust Enumeration) ausführen.
- 2026-12-06 T174 Refuter: Satz 123 confirmed 0.95; Satz 124 confirmed 0.93 (numerisch dim Inv=2 für SU(2,3,4), G₂=4); Prop 125 BEDINGT auf (a) Orientierung/Selbstdualität, (b) Mannigfaltigkeit an Ecken, (c) Einbettung (sonst lokale Weingarten-Gewichte); H174 prototype 0.65: korrekt nur für W·W† bzw. selbstduale R und führende Einzel-R-Ordnung. Owner-Rust-Enumeration für diesen Fall zurückgestellt; NICHT für SU(N≥3) gleichorientiert/verzweigte Schäume. Nächste Probe: SU(3) ⟨χ_F(U_p1)χ_F(U_p2)⟩_c vs ⟨χ_F χ_F*⟩_c, 1×1×L-Röhre, führende Ordnung (baryonisch λ^{3·Fläche}?, d-Potenz am ε-Knoten).

## 2026-12-06 T175 (SU(3) gleichorientierter Röhrenkanal, verzweigt) — VORHERSAGE vor Prüfung
- Setup: p1,p2 parallele Plaquetten, Abstand L, 1×1×L-Röhre (4L Wände), Querschnittsplaquetten q_z (z=1..L−1). Wilson-Wirkung, e^{(β/N)ReTr U}/z = 1+Σ_R d_Rλ_Rχ_R(U), alle λ_R>0 (Schur-Produkt: Koeffizienten von exp(positiv-definit) positiv).
- Exakt (C-Symmetrie): χ_F=a+ib, ⟨χχ⟩_c=⟨aa⟩_c−⟨bb⟩_c, ⟨χχ*⟩_c=⟨aa⟩_c+⟨bb⟩_c.
- Vorhersage führende Ordnung: ⟨χ_Fχ_F*⟩_c=λ^{4L}; ⟨χ_Fχ_F⟩_c=(L−1)·d_F·λ^{4L+1}+O(λ^{4L+2}) via ε-Knoten am Rand von q_z (∫χ_F(j)³dj=1, Scheibe d_Fλ_F, Ringe λ^{Fläche}). Transfermatrix im {F,F̄}-Röhrensektor: λ⁴[[1,3λ],[3λ,1]] ⇒ Eigenwerte λ⁴(1±3λ_F): C-gerade langsamer, C-ungerade schneller. Fusionswechsel = Mischung, KEINE Kontraktion des führenden Kanals (Anti-Kontraktion).
- Allgemeines Prinzip (Hypothese): sind alle Wechselamplituden ≥0, kann Wechsel den Spektralradius nur erhöhen (Perron–Frobenius-Monotonie) ⇒ Kontraktion nur über Vorzeichen (Frobenius–Schur, 6j) möglich — vgl. CNS Remark 1.7.
- Probe: Rust-Weyl-Integration SU(3): ∫χ_F²=0, ∫|χ_F|²=1, ∫χ_F³=1, ∫χ_F²χ̄_F=0 (n=Quadratur, Toleranz 1e-8) + Refuter auf Gluing-Herleitung. Ergebnis→Schluss: Werte wie vorhergesagt ⇒ Q174 für SU(3)-Röhre negativ; Abweichung ⇒ Junction-Analyse revidieren.
- 2026-12-06 T175 ERGEBNIS: su3_weyl bestätigt ∫|χ_F|²=1, ∫χ_F²=0, ∫χ_F³=1, ∫χ_F²χ̄_F=0 (Fehler <1e-10). Theorie: theory/YM-T175-…; Mischungsbild λ⁴(1±3λ) wie vorhergesagt; Refuter läuft.
- 2026-12-06 T175 Refuter: prototype 0.80. Positivität λ_R + Lemma 126 confirmed; Prop 127 Struktur bestätigt (Orientierung, εε/6, Eckfaktoren), Koeffizient 3(L−1)→3(L+1) (Endpunkte z=0,L); Massen m_C±=−4logλ∓3λ+O(λ²); H175 mathematisch korrekt unter Nichtnegativität, Satz „einzige Quelle = Vorzeichen FS/6j“ GESTRICHEN (weitere: Weingarten, Ursell, Multiplizität). Ergebnis: Q173 (isoliert) und Q174 (Röhre, führende Ordnung, SU(2)/G₂/SU(3)) NEGATIV — Fusionswechsel liefert keine abstandsextensive Kontraktion des führenden Kanals. DO-NOT-RE-ATTACK: „Gap durch Fusionswechsel bei nichtnegativen Amplituden“. Offen: Abgleich ±3u mit Münster 1981/Seo 1982 (EXTERN).

## 2026-12-06 T176 (T163 §5 offene Frage H_inv vs H0 „(α)+Seltenheit ⇒ DGE“) — VORHERSAGE
- Kandidat-Gegenbeispiel (Hypothese H_inv, Prior 0.75): Z₂-Rotoren H=β Σ_i[−h cos2θ_i] − βJ Σ_⟨ij⟩ cos(θ_i−θ_j), d=2, STARKE Kopplung 2dJ>4h (T163 §5 betrachtete nur schwaches J ⇒ Doppelmulden-Faser). Dann Faserpotential bei ausgerichteter Umgebung unimodal, ρ_i ≈ β(4h+2dJ)−O(1), Σκ̃ ≤ 2dJβ ⇒ V_i ≈ 4hβ>0 (gut); in Wandmitte (Nachbarn ≈ π/2) V_i ≈ −4hβ<0 (Defekt). Defektdichte ~ e^{−cβ} (Peierls), Verhältnis v₀/(v₀+K) fest; symmetrischer Torus: Gap ≤ e^{−cβL^{d−1}} (Peierls-Flaschenhals, EXTERN klassisch) ⇒ H0 FALSCH, DGE trägt echten Inhalt (Phasenkoexistenz/Metastabilität).
- Probe (Rust, fiber_gap): 1D-Witten-Generator f''−U'f' auf S¹ (Gitter n=4000, reversible Kette), h=1, d=2, J=2.5, β∈{2,5,10,20,40}. Vorhersage: ρ_aligned/β → 14 (Abweichung O(1/β)), V_aligned/β → 4 (>0 ab moderatem β); Wand (Nachbarn π/2): V/β ≈ −4 (<0). Ergebnis→Schluss: so ⇒ Gegenbeispiel lokal bestätigt; V_aligned ≤ 0 für alle β ⇒ Kandidat verworfen.
- 2026-12-06 T176 ERGEBNIS (results/fiber_gap_2026-12-06.txt; erst Bug-Verdacht, dann durch dichte Eigenlösung bestätigt): Rotor-Vorhersage FALSCH — ρ_al/β → 6 statt 14 (Witten-Max-Mode: Oszillator am Maximum, |W''(π)|=6) ⇒ V_al≈−4β, Kandidat verworfen (gemäß Tabelle). Datierte Korrektur: neuer Kandidat φ⁴ (ℝ-Faser, keine Maxima): ρ_al/β=11.75–11.79 ⇒ V≈+3.75β (gut), Wand V≈−2β, Verhältnis fest ⇒ H0 im ℝ-Setting FALSCH; kompakt 1D: Max-Mode-Schranke erklärt (α)-Versagen. Notiz theory/YM-T176-…; Refuter folgt.
- 2026-12-06 T176 Refuter: confirmed mit Pflichtkorrekturen 0.80. φ⁴-Werte konvergiert neu (Sturm n=6000 = Refuter numpy): ρ_al/β→12, Wand→6. Gap→0 jetzt über Var(m)-Poincaré + LRO (FILS 1978, EXTERN) statt Cheeger-Rate. Satz 98/98.1 auf ℝⁿ BEDINGT (Lemma ausstehend). „η≈1“ gestrichen → η≥0.65 per Kontraposition. Prop 129 (Witten-Max-Mode) confirmed 0.85 mit „eindeutiges Minimum“. Folgerung: H0 in ℝ-Faser-Erweiterung WIDERLEGT; für kompakte S³-Fasern (K1) OFFEN. DO-NOT-RE-ATTACK: „DGE aus (α)+Seltenheit allein“.
- 2026-12-06 T177: Lemma 130 (Satz 98/98.1 auf ℝⁿ unter Hess H ≥ −c, Witten-Confinement) — macht T176 Prop 128 nur noch LRO-bedingt; Bem. 131: H176 ≡ starke Mischung (van den Berg–Maes, Stroock–Zegarlinski; EXTERN) = K-inv aus T170 §4, nicht neu; Bem. 132: SU(2)-S³-Faser ohne Max-Mode, aber Gitterskala V≈6β−18β<0 (bekannt T162/T166). Konsolidierungstabelle T170–T176. Refuter folgt.
- 2026-12-06 T177 Refuter: prototype 0.70. Lemma 130: Bochner auf D(L) nur „≥“ (Fatou), (H3) κ<∞ + Messbarkeit ergänzt; trägt nur η-Kontraposition, Prop 128 weiter bedingt auf LRO + Seltenheit. Bem. 131 KILL wie formuliert (vdB–Maes-Disagreement ≠ T163-Defekte; (α) wird gebraucht) → umgeschrieben: H176 = möglicher hinreichender Weg zu starker Mischung (research). Bem. 132 confirmed 0.85 (d=4). Tabelle: T174/T175 prototype/BEDINGT statt DO-NOT-RE-ATTACK; T171 präzisiert; „gemeinsamer Befund“ → Interpretation (OFFEN). Datei umbenannt: theory/YM-T177-satz98-on-rn-h176-as-route-to-strong-mixing-consolidation-t170-t176-2026-12-06.md.

## 2026-12-07 T178 (Probe aus T177: H176 ⇒ starke Mischung per Kopplung) — VORHERSAGE
- Hypothese (Prior 0.7): Der Kopplungsweg ist für kompakte Fasern mit starkem Feld blockiert: (i) Krümmungsdominanz (Wasserstein/Bakry–Émery-Faser) verlangt Σκ < sup Ric (Maximum des Faserpotentials hat Hess ≤ 0) ⇒ nur schwache Kopplung; (ii) TV-Dobrushin scheitert ab β≈0.215 (Lemma 110). Bleibt nur spektrale Dominanz (α) ⇒ DGE nötig, nichtlokal (T176). Gegenprobe: gibt es eine Kopplung, die spektrale Faserlücke (statt Krümmung/TV) als Kontraktion nutzt? Erwartung: nur gemittelt (L²), nicht pfadweise.
- 2026-12-07 T178 Refuter: research 0.80. Lemma 134 (Krümmungsdominanz ⇒ Σκ < sup Ric; SU(2) β<1/9) confirmed 0.93. Meine Folgerung „jede Kopplung blockiert, nur RG“ GEKILLT: W1-Wärmebad-Dobrushin mit C_ij ≤ κ_ij/ρ_i (Satz 137, Cov+Poincaré, nachgerechnet) — spektrale Dominanz hat lokales Kopplungsanalogon; Hindernis für H176 ist Nicht-Uniformität. Vorhersage T178 (Prior 0.7 „blockiert“) damit FALSIFIZIERT. Nächste Probe: Bad-Site-W1-Argument H176 ⇒ starke Mischung; numerisch zuerst C≈κ/a auf vMF-S³ (≈1/6 je Plaquette).

## 2026-12-07 T179 (W1-Bad-Site-Weg konkret) — VORHERSAGE
- vMF-Linkfaser exp(β⟨u,A⟩), A=Σ6 Staples: Rotationskopplung ⇒ C_ij ≤ 1/6 je Nachbar (Modusverschiebung ε/|A|, |A|=6 nahe Identität), Mittelwert-Schranke ≥ m(β|A|)/6. Zeilensumme 18/6=3 (Axialeichung 14/6) ⇒ bei großem β ist auf Gitterskala JEDER Platz Defekt ⇒ Bad-Site-Argument dort leer; nur auf ν★ sinnvoll.
- Daraus Zielaussage (D★): K1 ⟸ exakte effektive Wirkung bei ℓ★ in der spektralen Dobrushin-Region: β★ < 1/6 − r/18 (r = Hesse-Rest), bzw. H176-Version mit seltenen Defekten. Prior 0.85 dass Rechnung so stimmt.
- 2026-12-07 T179 Refuter: research 0.75. Prop 138 confirmed 0.85 (C≈1/6, m(k)=I₂/I₁ erst ab k≳10 nahe 1). Folgerung 139 eingeschränkt: Einzellink-W1-Dobrushin bei schwacher Kopplung UNINFORMATIV — Positivkontrolle 2D-SU(2) (gegappt) hat ebenfalls Zeilensumme 3; U(1)-Kontrolle nicht diskriminierend. (D★) GEKILLT: Duplikat von T165 Satz 103 mit 3 Fehlern (e^{−o} fehlte, 18→12 Plaquetten auf räumlichem Gitter, nur S4-Input statt K1). Tomboulis-/Ito–Seiler-Einordnung korrigiert. Lehre: vor neuer Reduktion eigene Sätze (theory/) per grep prüfen. DO-NOT-RE-ATTACK: Einzellink-Dobrushin (TV/W1/Krümmung) bei schwacher Kopplung.

## 2026-12-07 T180 (Owner-Vermutung globale Kommutatorschranke, SU(2) alle Spins) — VORHERSAGE
- Ziel: Γ_j(s) := 1 − E χ_j(UVU⁻¹V⁻¹)/d_j (U,V iid Brownsche Bewegung, E χ_j/d_j = e^{−2sj(j+1)}) ≥ (1−1/d_j²)(1−e^{−4s})² ∀ s ≥ 0, j ∈ ½ℕ (Owner-Vorschlag T172, c*: Adjungierten-Rate e^{−4s}).
- Exakte Formel: E χ_j([U,V]) = Σ_{abcd} M_{(ad),(bc)} M_{(ba),(cd)}, M = exp(−2s C_{j⊗j̄}), C = Σ_k (J_k⊗1 − 1⊗J_k^*)².
- Inline-Checks: s→0: LHS/RHS → (2j+1)²/4 ≥ 1 (Lemma 119); s→∞: Defizit LHS 6/d² e^{−4s} vs RHS 2(1−1/d²)e^{−4s} ⇒ ok für d ≥ 2, Gleichheit d=2; j=½ exakt Gleichheit (Lemma 120).
- Vorhersage: Ungleichung gilt für alle j ≤ 5 auf s-Gitter (Prior 0.75); Minimum des Verhältnisses (LHS)/(RHS) = 1 nur bei j=½. Gegenbeispiel bei mittlerem s ⇒ Vermutung WIDERLEGT, beste Konstante bestimmen.
- 2026-12-07 T180 ERGEBNIS (results/comm_bound_2026-12-07.txt): Vermutung numerisch bestätigt j≤5 (min Γ/RHS = 1 nur j=½, sonst >1, Infimum 1 bei s→∞). Einfacher Beweisversuch „alle Einträge −T_{LL'} ≥ 0“ FALSIFIZIERT (gemischte Vorzeichen ab j=1). Stattdessen allgemeiner Beweis gefunden (Satz 141): Bedingen auf V, E_U χ(UVU⁻¹V⁻¹) = ⟨v, M v⟩, M=Σx_λP_λ ⇒ d−E_Uχ ≥ y_*(d − |χ(V)|²/d); dann E_V|χ|² = Σ m_λ d_λ x_λ ⇒ Γ ≥ (1−1/d²)y_*², y_* = 1−e^{−s c_*}, c_* = min Casimir nichttrivialer Summanden von R⊗R̄ (G₂-7: der 7-Summand, nicht adj!). Refuter folgt.
- 2026-12-07 T180 REFUTER: confirmed, 0.95. Alle Schritte nachgerechnet; unabhängige Brownsche MC (scratch bm.py, n=40k/20k) bestätigt inkl. Gleichheit j=½ und SU(3)-fund. G₂-Adjungierten-Rate WIDERLEGT (~6σ, s=1), c(7)-Rate konsistent. Präzisierungen eingearbeitet (ℂ-irreduzibel, Zusammenhang unnötig, SU(N)-Gleichheitsfall, Provenienz ungesucht/kein Neuheitsanspruch). Grenze: nur unabhängige U,V; K1 braucht Minorisierung korrelierter Holonomien unter ν★ (T172 Frage 4) — OFFEN.
- 2026-12-07 T181 VORHERSAGE (vor Ausarbeitung). Owner-Vorschlag: Frage 4 via osc(S_eff)-Doeblin, Frage 5 als Dirichletform-Vergleich ⟨f,(I−T^n)f⟩ ≥ κ⟨f,(I−Q_C)f⟩, K1 via gewichtete Block-Dobrushin-Matrix. Erwartung: (a) Owner-Punkte 1/2 = Lemma 118/119/120 + Satz 141 in Konvention e^{−sc/2} (Prior 0.9); (b) der Vergleich ist bei gleichmäßigem γ_Q ÄQUIVALENT zur Lücke von T^n, also keine schwächere Voraussetzung in der Stärke (Prior 0.85); (c) die nackte Faltung Q_C erfüllt ihn für κ>0 nicht, weil sie Ω nicht fixiert (Prior 0.7); (d) Doeblin ε₀ allein liefert keine Dobrushin-Zeilensumme < 1 (Prior 0.8). Ausgang: (b)+(c) ja ⇒ Inhalt verschiebt sich vollständig auf ein Ω-angepasstes Q und dessen γ_Q; nein ⇒ Owner-Formulierung ist echte Abschwächung, ausarbeiten.
- 2026-12-07 T181 ERGEBNIS + REFUTER (confirmed mit Korrekturen, 0.88). Vorhersagen (a)(b)(c) bestätigt: Owner-Punkte 1/2 = Bestand; (V) qualitativ ⇔ Lücke (Satz 143); nackte Q_C ausgeschlossen (Prop 144, BEDINGT d_räumlich ≥ 2, Lücke q_R > −1 geschlossen; Ω nicht konstant numerisch). Vorhersage (d) FALSIFIZIERT in der Pauschalform: ε₀ reicht im Starkunordnungs-Regime (ε₀ > 1−1/k bzw. Disagreement-Percolation 1−ε₀ < p_c, EXTERN); für ε₀ = e^{−M} mit großem M unbrauchbar. DO-NOT-RE-ATTACK: „Kommutator-Observabilität als schwächere Voraussetzung als die Lücke“ (äquivalent); (V) mit nackter Kommutator-Faltung.
- 2026-12-10 T182 INTAKE: 20 Aurora-YM-Missionen vom 2026-12-03 (/var/lib/aurora/missions) erstmals in den Korpus übernommen. Wert: A1 Disagreement-Konnektivität als erste fehlende Ungleichung (= T181-Korrektur, lag schon 03.12. vor), A2 gewichtete Dobrushin-Hypergraph-Bedingung, A3 Negativkontrolle Doeblin→0 (Aurora-Schluss lim c=0 KORRIGIERT: nur Schranke degeneriert), A4 Block-Faktorisierung. Aurora-Fehlurteile: Phonon-Dispersion fälschlich REFUTED (nachgerechnet korrekt), Literatur-Nichtexistenz = Suchversagen. Ursache der Nichtübernahme: kein Importpfad Aurora→YM-Korpus (Ergebnisse nur www-data-lesbar unter /var/lib/aurora, Graph-Build liest sie nicht, Log ohne Missionseinträge). Neue Ziele K1-DP, K1-DS: OFFEN.
- 2026-12-10 YM-FINAL-PROOF-01: Konsolidiertes Beweisdokument manuscript/YM-FINAL-PROOF-01-2026-12-10.md, Status UNRESOLVED. Neu: Lemma A (OBSQ ⇔ Lücke auf zyklischem Span unter Momentenkonvergenz; δ unerheblich). Erste unbewiesene Ungleichung (IR-0) = K1∧K1′∧K2. Aurora f97c693f „SUPPORTED Endtheorem“ ausgeschlossen. T182 um 6 Missionen ergänzt (26 gesamt). Refuter läuft.
- 2026-12-10 YM-FINAL-PROOF-01 REFUTER: UNRESOLVED bestätigt (0.95); Dokument prototype 0.70 → Korrekturen eingearbeitet: Lemma A am Endpunkt falsch (⇔ nur bis auf Endpunkt, 0∈ℕ in MC), „IR-0 ⇔ K1∧K1′∧K2“ Overclaim → alternative hinreichende Route (+K5), IR-0⇒UC_m selbst OFFEN/EXTERN, P14 BEDINGT, MC nur für geglättete Wörter, Totalität/Eindeutigkeit in §5. Offen: zweiter Referee für korrigiertes Lemma A.
- 2026-12-10 YM-FINAL-PROOF-01 Lemma A zweiter Referee: confirmed 0.88 (Textkorrekturen eingearbeitet; rein umformulierend). P14 zurück auf BEWIESEN modulo [U04] (T141-Refuter lag vor). Endstatus UNRESOLVED unverändert.
- 2026-12-10 T183 VORHERSAGE (YM-FINAL-REPAIR-02). Angriff K2 über die einzige konstruktive Schranke des Korpus (T160 Satz 95: C₁ ≤ sup E|W_τe|², gedämpfter Paralleltransport, Grönwall). Erwartung (Prior 0.7): die Grönwall–Feynman–Kac-Schranke ist nach unten durch e^{−2Δτ} beschränkt (Δ = Gitter-Massenlücke), also schließt diese Route K2 nur bei bereits bekannter Lücke Δ ≳ 1/ℓ★ (zirkulär) — Ausschluss des Mechanismus. K1 über T165 Satz 103: Erwartung (Prior 0.85) exakte Nicht-Überlappung der Fenster Bałaban (g² ≤ ε_B) und Satz 103 (g★² > 16 räumlich).
- 2026-12-10 T183 REFUTER: Satz 145 confirmed (0.88) als Aussage über die Grönwall-Majorante B ≥ e^{−2Δτ} (+ Operator-Norm-Form). Ausschluss auf Majorante beschränkt; offen bleibt die Form mit fester feiner Richtung e (= K1′-Leckage). §2 Zahlen korrigiert (4 Plaketten×3=12, β★/2 Re tr), Fenster disjunkt bestätigt (Faktor 16/ε_B²). Vorhersagen: beide bestätigt.
- 2026-12-10 T184 VORHERSAGE (YM-FINAL-K1). (i) Scharfe Pfad-Holonomien (n=ℓ★/a Links), Bedingung auf alle übrigen feinen Links: Minorisierung gilt gleichmäßig, Dichte → 1 (Prior 0.8), Trägerobstruktion keine. (ii) Maxwell erfüllt dieselbe Minorisierung ⇒ nicht massenerzeugend (Prior 0.9). (iii) Jede feste lokale grobe Funktion h∘Q hat Rayleigh-Quotient ≥ c_h g²ℓ★/a² → ∞ ⇒ K1 in dieser Blockung trägt keine Lücke, Inhalt wandert vollständig in K2 (Prior 0.75). (iv) Zulässige Blockung (beschränkte Grobzeit, T171): Minorisierung = osc-Kontrolle im Fenster von T183 §2, nicht entscheidbar (Prior 0.8).
- 2026-12-10 T185 VORHERSAGE (YM-K2-SPECTRAL). Spektrale Elimination P=1_{[0,m)}(H), m=c_G/ℓ★: PHQ=0, QHQ≥mQ trivial (Prior 0.99). Transfer von K1 auf Ran P braucht zwei Ungleichungen: (R) Rekonstruktion ‖(I−Π)ψ‖²≤θ‖ψ‖² auf Ran P und (T) Energie-Nichtzunahme q(Πψ)≤K q(ψ). (R) ⇐ T084-d_*>m (= K2/UV, T085 M*), (T) = T160 C₋₁ (= K1′). Erwartung: K1′/K2 werden nicht eliminiert, sondern auf Ran P eingeschränkt wiederkehren; erste versagende Ungleichung (R) (Prior 0.75).
- 2026-12-10 T184/T185 REFUTER (frischer Kontext): T184 confirmed 0.80. Korrigiert: Vorfaktor κ³; F_ext ist 4D, Slice als Mischung; Joint-Dichte nicht volumen-gleichmäßig; Übertrag von Prop 148 auf ν★ heuristisch; Prop 149 → BEDINGT (Konflikt KS vs. isotropes T). T185 confirmed 0.85. Korrigiert: einfaches Vakuum; τ = ℓ★ ⇒ einzige Pflicht M* < ∞; Beispiel 153 ergänzt (zerfallendes Produkt); „erste versagende“ als Reihenfolge der Kette; Π = T084-Blockung. Vorhersagen T184 (i) bestätigt, (ii)/(iii) nur BEDINGT, (iv) bestätigt; T185 bestätigt.
- 2026-12-10 T186 VORHERSAGE (Owner YM-T186). (1) ‖Π_c P_s‖ ≤ e^{am}η_a/√(1−η_a) in fester physikalischer Box über T = e^{−aH} = Einschritt-Bedingungserwartung + Satz 147 (Prior 0.85). Daraus Prop 149 im isotropen Setting BEWIESEN (q ≥ a⁻¹(1−η)‖h‖²) (0.8). (2) Bessel analytisch per Riccati-Vergleich (Amos-Schranke) (0.95). (3) R_smear gleichmäßig in a und L: kein Beweis; reduziert sich auf ‖Π^⊥e^{−τH}‖ < e^{−τm} bzw. d_* (T084/T085 M*); keine rigorose Unmöglichkeit (0.75). (4) Eine Schranke für s(p), die nur aus dem Paargesetz Γ_R folgt, kann nicht volumengleichmäßig sein (Cusp-Gegenbeispiel aus Prop 148) (0.8).
- 2026-12-10 T186 REFUTER (frischer Kontext): confirmed 0.82. Lemma 154 bestätigt (mit scipy für k ≤ 9 nachgeprüft). Satz 155/157 korrekt, aber BEDINGT auf den β(a)-Fahrplan. Kor. 156: punktweise −log λ ≥ 1−λ statt Jensen; nur qualitativer Inhalt von Prop 149. Satz 157 nur für Pfadprodukt-Blockung; Prop 158 bestätigt. Vorhersagen (1) bis (4) bestätigt, (1) und (3) mit Bedingung. DO-NOT-RE-ATTACK: scharfe und T171-geschmierte Blockung als IR-Massenmechanismus (BEDINGT auf β(a)).
- 2026-12-10 T187 VORHERSAGE (Owner YM-T187, PNP nur gelesen). (1) Ein Zertifikat (C,L) ist verlustfrei äquivalent zum Hauptwinkel: optimal ist (MK)⁻² = sin²θ_min, keine Verbesserung möglich (0.95). (2) Die physikalische Konstruktion ist T160 Satz 93 (maßerhaltender Lift): C = E[⟨·,V_e⟩|x], L = horizontaler Lift, M_G² = 1+C₋₁, K_G = 1 (0.9). (3) Rekursive Komposition: Konstanten multiplizieren sich und sind schon in der Gauß-Kontrolle nicht gleichmäßig (Skaleninvarianz, (1+c)^k) (0.8). (4) Die PNP-Separatoren (T271.4 und Folgende) sind exakte Rang- bzw. F₂-Aussagen ohne Normen; sie liefern keine Singulärwertschranke (0.85). (5) ε_G > 0 für das wechselwirkende Maß bleibt OFFEN = C₋₁ ≤ C_P·J (T085 M*) (0.85).
- 2026-12-10 T187 REFUTER (frischer Kontext): prototype 0.80. Satz 159 bestätigt. Satz 160 bestätigt mit Korrekturen: zusammenhängende Fasern nötig; L = dΦᵀ; Dimensionsangabe korrigiert; lattice BEDINGT; Optimalität nur Gauß. Prop 161 abgeschwächt auf „nur die Produktschranke ist verlustbehaftet“. Bem. 162 durch Lesen geprüft. KORREKTUR einer eigenen Aussage: die Route C_P·J (M*) ist schon durch T159 Satz 90 WIDERLEGT (logarithmische Divergenz im Gauß-Fall), DO-NOT-RE-ATTACK. Dasselbe gilt für die Formulierung „einzige Pflicht M* < ∞“ in T185 §3(a) und T186 §3: die lebende Form ist C₋₁ (H⁻¹). Vorhersagen (1), (2), (4) und (5) bestätigt; (3) nur als Aussage über die Schranke.
- 2026-12-10 T188 VORHERSAGE (YM-FINAL-K5). Der Weg über T130 Theorem A erledigt die Punkte 1–4 bis auf eine Lücke: Zustandskompatibilität. Die Lean-Familie lebt auf symmetrischen periodischen 4-Tori (thermisch). Die Gap-Prämisse kontrolliert dagegen den Vakuumzustand (L_t = ∞). Das ergibt eine thermische Korrektur, die die Gap-Prämisse allein nicht kontrolliert (Prior 0.7). Zusätzlich KS- gegen Wilson-Transfermatrix (0.6). Gruppenabdeckung und Nichttrivialität in der Aussage vorhanden (0.8); nicht gebaut.
- 2026-12-10 T189 VORHERSAGE (YM-FINAL-K1′ zertifizierter Transport). (1) Die Residualschranke C₋₁ ≤ (M+R)² ist mit konditionaler Zentrierung und Überlappungszahl D korrekt (0.95). (2) Explizites W_h = horizontaler Lift plus kovariante, linearisierte Poisson-Korrektur; exakte Residuumsformel (zentrierte Wirkungsänderung plus Jacobi-Term); im Gauß-Fall r_h = 0 (0.85). (3) Die Kosten der Zerlegung sind exakt ⟨r, A_blk⁻¹ r⟩ (Blockdynamik); gleichmäßiges R für kollektive e braucht konditionale Block-Koerzivität auf Skala ℓ★, also K2 in lokaler Form; PNP-T198 dient als Analogon (Vollständigkeit = lokale Konsistenz, Regionsgröße ist eine Instanzeigenschaft) (0.8). (4) Keine uniformen Konstanten für das wechselwirkende Maß lieferbar (0.85).
- 2026-12-10 T188 REFUTER (frischer Kontext): research 0.85. Satz 166 „BEWIESEN gegeben E1“ verworfen. Die Lean-Aussage bindet das Gitter nur an die Mischung; Reflexionsabgeschlossenheit der Tokens und OS-Positivität pro Phase fehlen (Gegenbeispiel mit zwei Phasen). Neu BEDINGT auf (E1′), EXTERN. Lemma 163/164 und Prop 165 bestätigt. O1 (thermisch bzw. Zustandskompatibilität) und O2 (KS gegen Wilson-T) sind echte Lücken. Vorhersage zu O1/O2 bestätigt; Audit-Vorhersage teilweise: Gruppen bestätigt, Nichttrivialität nur für die ausgewählte Phase, die an das Gitter nicht gebunden ist.
- 2026-12-10 T189 REFUTER (frischer Kontext): research 0.80. Satz 167 und Satz 170 bestätigt; Konventionen ergänzt: λ = Spektrallücke, fasertangentiale Blöcke, G = I. Lemma 168: Formel korrigiert. W_h korrigiert zu ∇φ_h, vertikal, mit Drift-Generator. Diamagnetische M-Route WIDERLEGT (Typfehler; Spin-Kopplung, Nielsen–Olesen), M jetzt OFFEN. „⇔“ abgeschwächt zu „⇐“. Vorhersagen (1), (3), (4) bestätigt; (2) erst nach Korrektur.
- 2026-12-10 T189 REFUTER (frischer Kontext): research 0.80. Satz 167 und Satz 170 bestätigt; Konventionen ergänzt: λ = Spektrallücke, fasertangentiale Blöcke, G = I. Lemma 168: Formel korrigiert. W_h korrigiert zu ∇φ_h, vertikal, mit Drift-Generator. Diamagnetische M-Route WIDERLEGT (Typfehler; Spin-Kopplung, Nielsen–Olesen), M jetzt OFFEN. „⇔“ abgeschwächt zu „⇐“. Vorhersagen (1), (3), (4) bestätigt; (2) erst nach Korrektur.
- 2026-12-10 T190 VORHERSAGE (YM-FINAL Operator/Kontinuum). (1) Exakt: T̂_W = e^{−aV/2}e^{−aH_E^W}e^{−aV/2} mit H_E^W = Funktionalkalkül der Casimirs, h_β(j) = Σ_k arsinh-Schranken (Riccati); 0 ≤ H_E^W ≤ (4/3)H_E^KS; keine Umkehrung (log-Wachstum); keine Gap-Transfer-Ungleichung zwischen H_W und H_KS, nur Log-Majorisierung (0.75). (2) Abstrakte Hilbertraum-Teile (T084, T185, T187 §1) übertragen sich mit q = E_a; diffusionsspezifische Teile (M1, Bakry–Émery, T160 Satz 93, T189) nicht (0.8). (3) Vacuum-first: Obstruktion bleibt (E1 nur Tori) (0.75). (4) E1′-Strukturen liegen intern in Lean vor (EveryPhase.all_characters, Words.reflect, Slice/Reflection.reflected_positive), nicht exportiert und nicht gebaut (0.8).
- 2026-12-10 T190 §7 VORHERSAGE (Owner-Auftrag „Resolve O2“). (1) H_W ≥ a⁻¹(I−T̂_W) für normiertes T̂ (−log x ≥ 1−x) mit gap(H_W) ≥ a⁻¹(1−e^{−a·gap}) (0.95). (2) Keine globale Formschranke H_W ≥ c·H_KS + d bei festem a, L (elektrisch j log j gegen j²; Operatormonotonie des log) (0.85). (3) a⁻¹(I−T̂_W) ist beschränkt, H_KS nicht, also ist auch diese Richtung unmöglich (0.95). (4) Jede Formschranke überträgt Lücken nur bei vakuumenger Abstimmung der extensiven Grundenergien; das gleichmäßig im Volumen zu verlangen ist praktisch eine Identität (0.75). (5) Verschiedene Grundzustandsmaße ⇒ Dichteschranken nicht volumengleichmäßig (BEDINGT darauf, dass die Maße verschieden sind) (0.7). Erwartete Gesamtaussage: präzise Obstruktion, kein Transfer.
- 2026-12-10 T190 §1–6 REFUTER (frischer Kontext): prototype 0.80; §1–2 etwa 0.92. Korrekturen: Faktorisierung als EXTERN gekennzeichnet; Konstante in Kor. 173(b) ausgeschrieben, 4/3 nicht scharf (≈ 1.116); Prop 174 eingeengt auf „kein Transfer per Operatorvergleich oder ALT“; T159 Satz 87 ist nicht abstrakt (Kettenregel) und in der Tabelle als „nein“ umgestuft; §4 um volle Stützung, isTheory/euclid/into_onto, gleichmäßiges M und Dichte ergänzt. Die E1′-Teile werden mit dem Hauptsatz mitkompiliert, sind aber nicht exportiert. Vorhersagen (1), (2), (4) bestätigt; (3) bestätigt.
- 2026-12-10 T190 §7 REFUTER (frischer Kontext): research 0.75. Lemma 176 bestätigt. 177(a) Strohmann. 177(b): Operatorungleichung WIDERLEGT, über ALT-Zählung repariert (BEDINGT). 178: λ₁ statt λ₀ falsch, Lokalitätsschritt heuristisch; ersetzt durch Prop 178′ (BEWIESEN): übertragene Lücke ≤ c·gap·|⟨Ω_W,Ω_KS⟩|². 179 BEDINGT mit ergänzten Hypothesen. Strukturelle Routen (anisotrope Interpolation, automorphe Äquivalenz) nicht ausgeschlossen. Vorhersagen (1) und (3) bestätigt; (2) erst nach Reparatur; (4) nur in der Form 178′; (5) BEDINGT.
- 2026-12-10 T191 VORHERSAGE (Owner „Uniform Low-Energy Operator Transfer“). (1) 0.557·min(C₂/β,1) ≤ 1−r_j ≤ (8/3)·min(C₂/β,1), analytisch aus Lemma 172 (0.9). (2) Tensorisierung I−K ≥ 0.352·min(ΣC/β, I) und ≤ (8/3)·min (0.9). (3) Freier elektrischer Niedrigenergie-Transfer H_E^KS ≤ 5.7·a⁻¹(I−K) auf dem Spektralraum von a⁻¹(I−K) unter E* (0.85). (4) Exakte Vakuumkürzung: λ₀M⁻² = K(MΩ)/(MΩ); q_W = Zwei-Schichten-Inkrementenergie (0.9). (5) Wechselwirkender Transfer mit J: J = id scheitert an extensiver KS-Energie des Wilson-Vakuums (BEDINGT); J als Grundzustandstransformation braucht den verbotenen Vergleich der Vakuumdichten. Ergebnis: präzise Obstruktion, kein Beweis (0.7).
- 2026-12-10 T191 REFUTER: Satz 180–Lemma 183 confirmed 0.90–0.93; Prop 184(i) research 0.65 (local-f example withdrawn, clustering BEDINGT); fixed-lattice exclusion H_W ≥ cH_KS+d BEWIESEN (owner argument, appended).
- 2026-12-10 T192 VORHERSAGE (Owner „YM-T191 Direct Wilson Block Coercivity“; Note heißt T192, da T191 vergeben). (1) Löwner-Transfer: H ≥ dQ ⇒ q_W ≥ (1−e^{−ad})/(2a)·Q, Umkehrung trivial — q_W vs H ist für K2 gleichgültig (0.9). (2) Mit den vorhandenen Rekonstruktionsoperatoren (scharf T184, T171-geglättet) ist K2(Π,c) äquivalent zur Lücke ≥ (c/ℓ)(1−ε_a²) via T186 Satz 155/157 ⇒ kein UV-Satz, zirkulär (0.85). (3) Maxwell-Kontrolle: K2(Π_c) dort falsch (prototype, 0.6). (4) Für glatte kovariante Π bleibt K2 = T084 d_* interaktiv OFFEN; vollständiger Beweis nicht erwartet (0.9).
- 2026-12-10 T192 REPRO: python3 -c "import math;w=math.sqrt(12);k=(1-math.exp(-2*w))/(2*w);c=.5;K=math.ceil(4*math.pi/c)+1;[print(n,(lambda e:math.exp(c/n)*e/math.sqrt(1-e))(2*((1+2*math.exp(-k*n/2)/(1-math.exp(-k*n/2)))**(3*K**3)-1))) for n in (200,400)]" → κ=0.14420, ε(200)=0.1436, ε(400)=7.1e-8. Note geschrieben; Refuter läuft.
- 2026-12-10 T192 REFUTER: Satz 185/186/187 math confirmed 0.85; prototype overall → relabelled (SU(2)-Instanz BEDINGT β(a); 186 = Korollar T186 Satz 155; 187 Hamilton-Maxwell, ohne Windungsschleifen; Prop 188 Bałaban-Äquivalenz zurückgenommen → Vermutung). Vorhersage (1)(2)(4) bestätigt, (3) besser als erwartet (bewiesen statt prototype).
- 2026-12-10 T193 VORHERSAGE (Owner „Covariant Averaging and Uniform Fine-Field Coercivity“). (1) Quaternion-Mittelung über Zentrum-zu-Zentrum-Pfade ist SU(2)-kovariant, abelscher/linearisierter Limes = lineare Mittelung der Linienintegrale (0.85). (2) Lyapunov+lokale Poincaré-Kombination λ ≥ δ/(1+(δ+b)C) für reversibles P BEWIESEN (bekannt: Bakry–Barthe–Cattiaux–Guillin-Typ) (0.9). (3) Obstruktion: Drift ⇒ δ ≤ μ(U)/μ(U^c); Kleinfeldregion hat Fasermaß ≤ (1−q)^{|S|} → 0 (Volumen bei festem a BEWIESEN; a→0 bei festem Block BEDINGT AF) ⇒ uniformes δ unmöglich mit Kleinfeld-Kontrollregion; Kontrollregion muss extensive dünne Großfeldmengen enthalten = Großfeldproblem (0.75). Kein K2-Beweis (0.9).
- 2026-12-10 T193 REFUTER: confirmed 0.82 (scope: global/one-shot small-field U). Satz 192 Beweis Schritt 1 ersetzt (Einzellink-Bedingung + Turmregel). Kor 193 nur one-shot; iteriertes festes-L-Blocken mit blocklokalen Fasern entkommt (Tensorisierung OFFEN). Vorhersage (1)(2)(3) bestätigt mit Scope-Einschränkung.
- 2026-12-10 T194 VORHERSAGE (Owner „Block-Local Coercivity Without Volume Loss“). (1) Produkt-Tensorisierung exakt (Witsenhausen/Efron–Stein) BEWIESEN (0.9). (2) Lemma 191 ist b-unabhängig; b nur in Satz 190 (0.95). (3) Rückkehrdichte: Holley–Stroock mit R_ρ² ≤ R_t^{2m_B}, uniform nur bei festem t (0.8). (4) Transfer-Obstruktion: sup-Einfluss (W1-Dobrushin) eines Links bei verschwindender Staple-Summe ≥ β/4 → ∞; TV-Dobrushin in Maxwell = 1 ⇒ sup-basierter volumenfreier Transfer gleichmäßig über zulässige Konfigurationen unmöglich; gemittelter Einfluss = Großfeld-Polymerkontrolle, OFFEN (0.7). Kein K2-Beweis (0.9).
- 2026-12-10 T194 REFUTER: research 0.75 — Rechnungen korrekt, Schlagzeile überzogen (zurückgenommen). Korrekturen: Separator = ganze Linkschicht; Lemma 196 nur asymptotisch scharf; Satz 197 prototype, Faktor R_ρ; W1-Dobrushin scheitert schon im Vakuum (Zeilensumme 2.29–2.95), β/4 trennt nicht; offene Klassen: Lyapunov-gewichtete W1-Kontraktion, Disagreement-Perkolation. Vorhersage (4) falsifiziert in der Allgemeinheit.
- 2026-12-10 T195 VORHERSAGE (Owner-Konstruktion Datenaugmentation R_c; Konsequenzpropagation über alle offenen Verpflichtungen). (1) R_c = A*A reversibel+positiv auf L²(μ_c), Form = E[Var(F|Y,C)|C=c]; q_W ≥ (1/2τ)E Var(F|Y,C) via 1−x^n ≤ n(1−x) und L²-Optimalität der bedingten Erwartung (0.95). (2) gap(R_c) = 1−ρ_c² (bedingte maximale Korrelation X,Y_τ | C); K2 ⇐ inf_c gap ≥ κ mit c_G = κℓ/(2τ) (0.9). (3) Maxwell-Positivkontrolle: gap(R_c) ≥ (1−e^{−2τd_*})/2 ≈ 0.368 bei τ=ℓ (0.75). (4) Holonomie-C: uniformes gap ⇒ Lücke (T192) (0.9). (5) T193-Obstruktion bleibt (kernunabhängig); T194 Satz 197 obsolet (0.9). (6) Raumzeit-Separator-Säulen ⇒ exakte Witsenhausen-Tensorisierung, Rest = Separatorvarianz (Blockfaktorisierung) OFFEN (0.7).
- 2026-12-10 YM-FINAL-RECONSTRUCTION VORHERSAGE. (1) Rekonstruierter Pflichtgraph: FT ⇐ Satz166[E1′ ∧ UC_m^T] ⇐ L163/164[M_W ∧ O1] ⇐ T046[UV_Q ∧ IR_Q], Q = kovariante Mittelung; K1′ und O2 entfallen (T046 abstrakt, direkt am Wilson-Generator), K1 nur optional (0.85). (2) UV_Q ⇐ T195 (K = 2τ/κ), Gauß bewiesen; wechselwirkend OFFEN (0.9). (3) IR_Q bleibt masse-tragend und ist bis auf Konstanten äquivalent zur Lücke (T046 Umkehrung) — kein Beweis (0.95). (4) Ergebnis UNRESOLVED mit 4 irreduziblen Aussagen: IR_Q, UV_Q, O1, E1′(+E1 Build) (0.85). (5) Eigene Lean-Dateien bauen fehlerfrei ohne sorry (0.8).
- 2026-12-10 T195 REFUTER: research 0.82 — korrekt; Satz199/Kor200/201 ≈ T084(c)/(d) in Operatorform (Prior art), Kor 201 Whitening+Dispersion ergänzt (0.368 gilt), Kor 202 'äquivalent' gestrichen, 'exakt'→'⇐'. Neu nur: Satz 197 obsolet, (BF) lokalisiert.
- 2026-12-10 RECONSTRUCTION Phase 3: (BF) mit 2 Überdeckungen falsch (Schnitt der Separatorschichten; Gegenbeispiel Einzellink) → d+1=4 diagonal verschobene Überdeckungen; zentrum-zu-zentrum-Mittelung ist nicht blocklokal → Split-Mittelung A′=H·H′ über Flächenmittelpunkt (kovariant, E[F|H,H′]=E[F|HH′]); Retention der Split-Mittelung OFFEN.
- 2026-12-10 YM-FINAL-RECONSTRUCTION ABSCHLUSS: Dokumente manuscript/YM-FINAL-{PROOF,DEPENDENCIES,VERIFICATION}.md. Final-Refuter prototype→korrigiert (0.75, SU(2)-Komposition gültig). Lean 34/34 rc=0, kein sorry/axiom. Status NOT ESTABLISHED; irreduzibel: IR_Q, ρ_fib, O1(+O1a-F), E1′, (AVG_G für G≠SU(2)); Risiko β-C. Vorhersage (1)(3)(4)(5) bestätigt; (2) bestätigt mit d+1-Überdeckungs-/Split-Korrektur; Liste um AVG_G/O1a-F ergänzt (Vorhersage 'genau 4' falsifiziert).
- 2026-12-10 O1a-F VORHERSAGE (Owner-Rechnung). (1) R_L² ≤ z_L·Tr(e^{−(L−2t−2ε)H}A²) korrekt (CS mit Gewichten e^{−LE/2}, A_nn² ≤ (A²)_nn) (0.9); |C_L−V| ≤ z_L C_L + √(z_L Z_L M_4) korrekt (0.9). (2) Einpunkt-Restterm analog mit M_2(ε) (0.85). (3) V_conn(t) ≤ e^{−m(t−t0)}V_conn(t0) korrekt (0.95). (4) O1 reduziert auf z_L→0 (O1a) + Beschränktheit getrennter Torus-Momente (aus E1, falls Tokenfamilie unter zeitgetrennten Produkten abgeschlossen) — F-Normklausel entfällt (0.8). (5) Owner-Schranke Δ ≥ δ(1−ρ²)/(ℓ(1−ρ²)+8τK_BF) = δ/(ℓ+K) ist STÄRKER als Thm 3.1 liefert; korrekt: δ/(δK+(√ℓ+√K)²), K=8τK_BF/(1−ρ*²) (0.85). (6) Leake–Li λ_max(A)<1 auf Linkskala verletzt (T194: Zeilensumme 2.29–2.95, translationsinvariant ⇒ λ_max = Zeilensumme) (0.7).
- 2026-12-10 YM-FINAL-COMPUTATION VORHERSAGE. (1) Gleichmäßigkeit in a ist durch keine endliche Rechnung zu zeigen; die exakte nicht-rechnerische Obstruktion ist eine analytische UV-Kompaktheitsaussage (UV-K: effektive Wirkung bei fester physikalischer Skala in expliziter kompakter Klasse, gleichmäßig in a, inkl. Großfeld) — Bałaban-Typ, EXTERN unvollständig (0.9). (2) Stärkstes zertifizierbares Resultat jetzt: volumengleichmäßige Wilson-SU(2)-Masselücke bei starker Kopplung β ≤ β_* ≈ 5e-3 mit expliziter Schranke m(β) via KP + Bessel-Lemma 154 + P2, Rust-Rationalzertifikat (0.7). (3) δ, ρ*, K_BF sind Grenzwert-Eigenschaften unendlicher Familien; nicht durch Enumeration bestimmbar ohne (UV-K) (0.9). (4) Externe Lean-Konstruktion nicht baubar (Toolchain-/Mathlib-Pin abweichend, kein Netz) (0.8).
- 2026-12-10 OWNER „Alles Lean zertifizieren“. VORHERSAGE: formalisierbar sind nur die elementaren BEWIESENEN Glieder (T046-Satz 3.1 abstrakt, §7-Schranke, Lemma 5.3 a/b/d endlich-spektral, 4.1-Skalarkern, Überdeckungs-Pigeonhole, 4.3-Numerik); nicht formalisierbar ohne fehlende Mathlib-Infrastruktur (F1/F2: Peter–Weyl, unbeschränkte H_KS, Spektralsatz unbeschränkt, bedingte Varianz/Gebelein/Witsenhausen, OS-Rekonstruktion) und erst recht nicht die OFFENEN Blätter (IR_Q, ρ_fib, O1, E1′, AVG_G). (0.9)
- 2026-12-10 ERGEBNIS: formal/YM001/FinalChain.lean, 10 Sätze, Lean 4.35/Mathlib, 0 sorry/axiom, #print axioms nur propext/Classical.choice/Quot.sound. Refuter läuft.
- 2026-12-10 REFUTER FinalChain: kein Kill; 8 confirmed, lemma53a-als-Zertifikat und kappa_route prototype; Manuskriptfehler §3/§4.3 korrigiert. Nächste Sonde: Matrixform von 5.3(a).
- 2026-12-10 FinalChain +diag_sq_le, +lemma53a_matrix (A_nn² ≤ (A²)_nn für reell-symmetrisches A, Eigenbasis von H): kompiliert, Standardaxiome. Verbleibend unformalisiert für 5.3(a): Spurzyklizität/Identität R_L, komplex-hermitesche Fassung, abzählbares Spektrum.
- 2026-12-10 YM-FINAL-COMPUTATION ERGEBNIS (T196): Satz 206–210. Vorhersagen (1),(2),(3) eingetroffen; (2) mit β*=atanh(1/18)=0.0556 statt 5e-3 (besser), via TV-tanh statt KP. (4) eingetroffen. Refuter ausstehend.
- 2026-12-10 REFUTER T196: research. 206/207/208 confirmed (Fixes: L=2, Tabelle abgerundet, Provenienz SZZ 2204.12737/Seiler 1982, Totalität L=∞); 209(a) Bemerkung, 209(b) Unmöglichkeit gekillt → VERMUTUNG; 210 OFFEN (Lemma geblockter Abfall ⇒ IR_Q fehlt). Eingearbeitet.
- 2026-12-10 T197: O(3)-Mechanismus extrahiert ([O3] EXTERN); Satz 211/212 (Verdopplungskriterium, exakt übertragen, Lean trace_concentration) reparieren T196-210-Q-Mismatch; Satz 213 Bilanz φ > d/(d+κ): 4D braucht φ>2/3 (κ=2) bzw. κ=4; Audit OpenAI-YM (gültig für schwächere Aussage, keine Lücke), Anthropic-Arbeit nicht verfügbar; MC-Visualisierung + Maxwell-Kontrolle (Photon 1/L, SU(2) nicht). Refuter ausstehend.
- 2026-12-10 REFUTER T197/§11 (final, frischer Kontext): Gesamt 0.8, Theorem A NICHT ETABLIERT bestätigt. §1 confirmed 0.85; 211 confirmed→BEDINGT (T̂≥0/Spurklasse EXTERN, n∈aℕ); 212 Implikation ok, 'repariert' → 'ersetzt durch (E-cmp)'; 213 prototype 0.7 (κ=2−υ, γ=1/φ Definition); §6 research (Vorzeichen −f_abc, FKG-Aussage zurückgenommen → OFFEN); §7 confirmed, 'T131 WIDERLEGT' gekillt → OFFEN; §8 Zahlen confirmed 0.9, Kontrolle asymmetrisch → Nachlauf U(1) cos θ12. Alle Korrekturen eingearbeitet.
- 2026-12-10 Faire Kontrolle (U(1) cos θ12): skalarer Kanal auch bei U(1) schwer (a·E≈3.5) → MC-Kontrast gekillt; §8(b) zurückgenommen, Manuskript §11 angepasst.
- 2026-12-10 OWNER 'Complete the actual proof': nicht vollendet. YM-FINAL-PROOF §12: exakte Restungleichung (R1) 4D-Steifigkeit/Mischung mit γ<1+κ/4, (R2) Zustandssummenvergleich ε_K ≤ C n w³ L^{−κK}; Herleitung aus Satz 211/212/213. Kein neuer Refuter (Zusammensetzung bereits geprüfter Teile).
- 2026-12-10 OWNER-GEGENBEISPIEL zu §12 geprüft und bestätigt: (R1)∧(R2) ⇏ volumengleichmäßige Lücke (ε-Schranke wächst mit w). §12-Volumenaussage zurückgenommen; schärfere Schranke m ≥ −n⁻¹log(e^p−1) übernommen; fehlendes Glied neu als (R3) 4D-Rechteckverdopplungskriterium bei festem Cutoff; (R2) nur an festen Boxen. Lean cex_R1/cex_R2.
- 2026-12-10 Lean: cex_R1, cex_R2 in FinalChain.lean zertifiziert (Standardaxiome, kein sorry). Owner-Gegenbeispiel bestätigt.
- 2026-12-10 Auftrag 'Complete the Unconditional Proof': nicht erfüllbar mit vorhandenem Material. R3 bei festem Cutoff = Dobrushin–Shlosman/Martinelli–Olivieri-Finite-Size-Kriterium (T009, T118 §4; EXTERN). Gleichmäßigkeit für a→0 scheitert an T009 Prop 4.1 (UV-Obstruktion für Block-Metriken) und T118 §4 (keine endliche Abdeckung entlang der Skalierungstrajektorie). Fehlt: derselbe Schritt, der zwei Skalen koppelt, wie in R1. THEOREM A: NOT ESTABLISHED.

## 2026-12-10 — T198 Scale transfer (L→2L) via RP-doubling, prediction
Plan: exact L→2L inequality for s_L(t)=Σ_{j≥1}(λ_j/λ_0)^t from spatial chessboard + time doubling;
remaining input = vacuum-energy doubling defect V(L)=8 log λ0(L) − log λ0(2L) ≥ 0.
Prediction (H): quadratic recursion s_{k+1} ≤ exp(8 s_k² + 2 n_k V_k) − 1, closes iff V decays exponentially.
Control (Rust, empirical): massless lattice scalar (zero mode excluded) → L·V(L) → const > 0 (Casimir), i.e. (V) fails;
massive control M=0.5 → L·V(L) decays ~e^{−ML}. n: L = 4..128 dyadic, deterministic sum (no noise).
Outcome table: const>0 & decay → (V) is a genuine dynamical input, RP-only construction obstructed; else revisit.
- 2026-12-10 T198 result: prediction (H) CONFIRMED for the inequalities (refuter: Satz 214/215 confirmed, conf. 0.92 algebra);
  §4 obstruction downgraded to research (EMPIRISCH; (V) is of gap strength). Control M=0: L·V→6.2817 (Casimir, not 2π);
  M=1e-3 trace-class: 7.27→5.85 (L=4..128); M=0.5: exponential decay. Lean: scale_transfer_closure in FinalChain.lean
  (std. axioms). Corrections 1–5 of refuter applied. sha256 main.rs bf4cb83f…, results 1392da47….

## 2026-12-10 — T199 prediction: exact decomposition of V into winding free energies
Claim (derived from nested transfer matrices): E0(L) = L³φ − L²σ_A(L) − Lσ_B(L) − σ_C(L), σ_X ≥ 0 winding-excitation
free-energy densities (σ_A(L) = thermal pressure/T at T = 1/L). Hence V(L) = 4L²(2σ_A(L)−σ_A(2L)) + 2L(4σ_B(L)−σ_B(2L))
+ 8σ_C(L) − σ_C(2L) ≤ 8(L²σ_A + Lσ_B + σ_C)(L).
Check (Rust, Gaussian lattice scalar, M = 0.5, 0.2; L = 2..16; trapezoid N=128, exponentially convergent):
prediction: identity residual < 1e-9 relative. If residual O(1): derivation wrong (limit interchange or bookkeeping) → retract.

## 2026-12-10 — T201 prediction (owner's truncation + exact Haar route)
Checks: (a) truncation tail ≤ 2^{1−k} for k ≥ max(1,12β) [expect true via k! ≥ (k/e)^k]; (b) log Z − log Z_k ≤ N·2^{1−k}
[expect slight error: correct is N·ε/(1−ε)]; (c) |X−X_k| ≤ 16Nε' [expect true]; (d) Haar moment formula [expect true,
Dirichlet; exact rational check of Σ_i E[q_i² M] = E[M], degree ≤ 24]; (e) cost: rank of truncated time-transfer kernel
on gauge-invariant subspace ≥ 2^{L³/4} for k ≥ 2 [expect provable via link-disjoint plaquette loops + Peter–Weyl] ⇒
exact contraction cost unbounded as a → 0. Outcome: if (e) holds, sup_a X_a(n0) not reachable by exact compression.
- 2026-12-10 T200 refuter: confirmed (0.88) Satz 219 (Δ(2b) ≤ 256Δ², Δ ≤ 1/512; Lean arithmetic layer) and Satz 220 (V from (S0′));
  my "210 unreachable" KILLED (sharper squaring constant ≈ 1/2 ⇒ ≈ 60 asymptotic). T198/T199 retractions appended.
- 2026-12-10 T202 prediction: exact rank of truncated SU(2) time transfer T_k on spatial 2³ torus (24 links) =
  Σ over link spins j_ℓ ≤ J=(k−1)/2 of ∏_sites mult(0 in ⊗_{6 links} V_j). Expect ≥ 2^{L³/4}=4 (Satz 221), and growth
  roughly (k³/6)^{24}/(dim G)^{8} … i.e. ≫10^6 already at J=1. n=1 exact computation per J (deterministic).
- 2026-12-10 T202 written: AVG_G measure clause (Satz 222), Haar projector (223), exact ranks L=2: 2^23.7/2^45.0/2^61.7 (k=2,3,4), owner V/O1/R1-dual checked. Refuter pending.
- 2026-12-10 T202 refuter: confirmed (0.85); AVG_G measure clause discharged for tube families (corrections appended).
- 2026-12-10 T203: gauge vanishing of unweighted scores (BEWIESEN); deterministic link-profile certificate = Q-projection,
  exact (no ln ℓ at one loop, perturbative); twist identity Var J = E S'' − F'' (φ=1 at one loop for the variance, EXTERN b0).
  Next: 4D analogue of the [O3] random arrays Y_i, one-loop φ_cert. Refuter pending.
- 2026-12-10 T203 refuter: prototype (0.85); Satz 225 one-loop mechanism replaced by exact site-locality (Q block-diagonal); φ=1 downgraded to OFFEN.

## 2026-12-10 — T204 one-loop twist stiffness F''(0), prediction (before computation)
Setup: SU(2), abelian background U_k = exp(i θ(t) σ3/2), θ(t) = ε t/T (constant chromo-electric field), U_0 = 1;
Dirichlet at t = 0, T, spatially periodic L = T = ℓ. Charged sector, background Feynman gauge:
F_1 = log det_C(−D² + 2iF) − 2 log det_C(−D²) (complex W, two charged ghosts). Neutral sector ε-independent.
Tree F''_tree = (3β/4) L³/T. Define R(ℓ) = F''_1/((3/4)L³/T), so β_eff(ℓ) = β + R(ℓ).
Prediction: R(2ℓ) − R(ℓ) → −(11/(3π²)) ln 2 = −0.25751; split: spin part → −(4/π²) ln2 = −0.28094,
orbital/scalar part → +(1/(3π²)) ln2 = +0.02341. n = 5 sizes (ℓ = 4..64), deterministic, exact sums.
Outcomes: c1 → 0.3715 within finite-size drift: one-loop target confirmed (φ_variance = 1 in this geometry);
c1 ≈ 0.338 (10/11): ghost/dof count error; other: discretisation/normalisation error → debug before any conclusion.
T204 slab result (results/ym_oneloop_twist.txt): ΔR/ln2 = −0.5733, −0.4308, −0.3958, −0.3827 (ℓ=8..64) → −0.3715 (local slope drifts ~1/ℓ).
Spin part −0.4135 (→−0.4053), scalar +0.0308 (→+0.0338). Consistent with prediction row 1.
Prediction (fully pinned box, Dirichlet on all 4 faces, θ(t)=εt/T on spatial links incl. boundary faces,
c_box = (3/4)L(L+1)²/T): ln coefficient of R_box identical −0.3715 (universality), boundary faces/edges give O(1/ℓ)
corrections to the local slope, no extra ln at order c. Falsifier: local slope converging to a different value.
T204 result: slab slope → −0.37155 (fit), box slope −0.38577 at ℓ=512, fits α∈[0.368,0.377]; one-loop φ=1 in both geometries
(prediction row 1 CONFIRMED, EMPIRISCH). Owner W=½CBx: exact Gaussian certificate (BEWIESEN); gauge averaging non-degrading (BEWIESEN).
Anomaly: E-part ln coeff ≈ 2/π², V-part 17/(3π²) — split scheme-dependent; R1 must be stated for H = v − Var J (OFFEN correction).
T204 check (own falsification of "E/V split scheme-dependent"): shifted background θ=ε(t/T−½) in slab: F'' slope unchanged
(−0.37652 at ℓ=128), F'' shifted by const ≈ −0.215 (holonomy physical in periodic slab), E ln coeff 0.20263, V 0.57415 —
the 2/π² in E is NOT removed by this reparametrisation. Scheme-dependence remains asserted only w.r.t. gauge-fixing/ghost ε-dependence (unprobed).
T204 refuter: slope 11/(3π²), φ=1 at one loop CONFIRMED (0.92–0.95, brute-force cross-check); box PROTOTYPE 0.75;
"no edge log" retracted; E-log 2/π² and scheme-dependence downgraded to RESEARCH; §3 lemmas need B=Bᵀ, Var>0. R1 for H CONFIRMED 0.9.

## 2026-12-10 — T205 exact discrete Wilson Hessian, prediction (before computation)
Exact one-loop F_1(ε) = ½ log det(H + λDDᵀ) − ½ log det(λDᵀD) − ½ log det(DᵀD) (Haar measure, Laplace at the critical
background, G0 = gauge trivial on t=0,T), H = exact Hessian of Wilson action in left chart e^{iX·σ/2}U via ordered plaquette
products, D = orbit map δX = ω_x − Ad(U)ω_{x+μ}. SF slab, θ(t)=π/2+εt/T, charged colours (σ1,σ2) only (σ3 decouples exactly).
Predictions: (a) gradient of S at background = 0 to 1e-14, colour-3 cross terms = 0; (b) F_1 independent of λ to ≤1e-9
(exactness of ker H = im D); (c) R_exact(ℓ) − R_model(ℓ) (T204 operator, same θ0) → constant (no ln ℓ), i.e. per-doubling
step difference → 0 like 1/ℓ. Falsifier for (c): step difference staying ≥ 0.01 at ℓ=24→32+.
T205 result: exact Wilson Hessian: grad 0, colour-3 decoupled, λ-dependence ≤2.3e-10 (pred. a,b CONFIRMED); R_exact−R_model
→ const (−0.3464 at ℓ=32), step diff 0.0077 at 16→32 (pred. c CONFIRMED). Exact one-loop steps 0.1587/0.2358/0.2549/0.2624/0.2632;
κ=2 margin negative at 4→8. Anomaly: θ0=π/2 (ℓ=4), θ0=1 (ℓ=6) zero/near-zero modes — explained (p±θ0∈2πZ/ℓ), switched to θ0=π/ℓ.
New: Satz 230 fixed-scale Laplace (BEDINGT), Satz 231 S0′ toron bound Δ=(45/2)logβ+O(1) (BEDINGT). Manuscript R1 line corrected.
T205 refuter: neutral σ3 sector omitted (lattice ¼cos(ε/2T)) → Satz 230 KILLED, fixed as 230′ with R_total; neutral R→−¼ (no ln);
corrected steps 0.1676/0.2418/0.2594/0.2653/0.2655, κ=2 fails only at 4→8. Manuscript R1 edit KILLED (weakened > to ≥, dropped κ=4
clause) — restored strict form. Satz 231 research 0.7 (log-factor caveat). Lemma 230a wording fixed (ℓθ0∉2πZ; h on t≥1).

## 2026-12-10 — T206 nonperturbative step measurement, prediction (before computation)
Exact identity (integration by parts): H_l = A_l(W) − ρ_l(W), ρ_l = E[(J_c−Y_W)²]/c_l ≥ 0, hence H_l = inf_W A_l(W).
MC: SU(2) Wilson, SF slab (θ0=π/ℓ, boundary twist ε at t=T only), Kennedy–Pendleton heatbath + 2 overrelaxation per sweep,
8 independent chains (n=8 chain means → mean ± s.e.). Estimator Ĥ_ℓ = β + [(E_{+ε0}[∂S] − E_{−ε0}[∂S])/(2ε0) − tree(ε0)]/c_ℓ,
ε0 = 1 (tree nonlinearity subtracted exactly; loop-level O(ε0²/T²) bias accepted, stated).
Predictions: β=8: step(4→8) = 0.168 ± (O(1/β) ≈ 0.05), step(8→16) = 0.26 ± 0.05 (one-loop + favourable two-loop).
β=3 (nonperturbative): H1 step(4→8),(8→16) > 0.1717 (κ=2 threshold); H0 ≤ 0.1717. Prior 0.6/0.4.
Outcome → conclusion: s.e. ≤ 0.03 and step − 0.1717 > 2 s.e. → EMPIRISCH support of R1 step at that (β,ℓ); < −2 s.e. → R1 step
fails there (record as anomaly / ℓ0 constraint); otherwise INCONCLUSIVE with N increase.
T206 anomaly (resolved): with ε0=1, ℓ=4 the abelian linear background is NOT the global minimum (cooled S 1.955 vs 5.992):
holonomy class Lθ crosses the centre; Weyl-reflected path shorter (ratio (2.28/4)²=0.325 = measured 0.326). Constraint
L(θ0±ε0/2)∈(0,2π). Revised estimator: symmetric boundary θ0∓ε/2, θ0=π/L, F'(0)=0 by time reflection, H=β+(⟨∂S⟩_{ε0}/ε0−tree)/c,
ε0 = π/L and π/(2L) (bias check). Predictions unchanged.
T206 MC steps (ℓ 4→8, symmetric twist ε0=π/ℓ): β=3 0.340±0.019, β=4 0.283±0.020, β=8 0.324±0.035 (half ε0: 0.329±0.053);
all > 0.1717 by >2 s.e. → outcome row 1 (EMPIRISCH support of R1 step at these (β,ℓ)). Finite-ε0 bias on H ≈ 0.05, cancels in step.
Prediction "β=8 step ≈ one-loop 0.168" FAILED (0.324): stiffness definitions differ (symmetric finite-field vs asymmetric ε→0); anomaly logged, open.
T206 elimination prediction (before): residual fraction ‖r_k‖²/Var J = C(2k)/C(0) (alternating heat-bath autocorrelation, exact).
Predict τ_int(J) grows with ℓ (≈ℓ², critical slowing) and is roughly β-independent; residual needed ‖r‖²/c_l < 0.0877.
T206 elimination result: C(2k)/C(0) exponential; τ_int ≈1.1 (ℓ=4), ≈2.3 (ℓ=8), β-independent (β=3,8); VarJ/c ≈0.36βℓ.
Prediction "τ ∝ ℓ²" FAILED at these sizes (∝ℓ observed); "β-independent" CONFIRMED. Owner elimination BEWIESEN (Satz 237),
Satz 234 repaired via Gibbs contraction; uniform version = single-link analogue of (BF), OFFEN. Satz 239 zero-free radius ≈0.462/(βℓ³).
T206 MC: β=8 ℓ=16 H=6.0422±0.0430 → step 8→16 = 0.342±0.055 (>0.1717 by 3.1 s.e.).
T206 refuter §6–8: estimator confirmed 0.9; R1-step claim prototype 0.6 (scheme: symmetric vs asymmetric twist family; R1 definition must fix
the family — OFFEN); §6.1 EMPIRISCH, κ_D<2; Satz 237/238/239 confirmed (Doeblin added for ‖K*K‖<1). β=3 ℓ=16 run still pending.

## 2026-12-10 — T207
O1 norm clause (owner bound ‖ψ_F‖² ≤ (1+z_L)Var_L F, checked): BEWIESEN for Wilson loops; tokens (actual O1 family, unbounded curvature
polynomials) BEDINGT on O1a ∧ E1′ ∧ separated 2-pt bounds. Satz 233 corrected (Gaussian-only equivalence). Satz 241: (BF) ⇒ block
elimination contraction 1−1/(15K_BF) per sweep (Cauchy–Schwarz sweep lemma). Bałaban primary PDFs not retrievable (Project Euclid empty,
Springer login) — remains EXTERN; secondary local sources deliberately not used.
T207 refuter: Satz 240(a) repaired (c·e^{−sH}), (c) requires supp⊂[ε,s]; Satz 241 m=4 → rate 1−1/(10K_BF), C′ conditioning, all-L² quantifier; manuscript O1 row reworded (non-circular).
T206 MC: β=3 ℓ=16 H=0.8763±0.0533 → step 8→16 = 0.365±0.056 (symmetric family, >0.1717 by 3.4 s.e.).

## 2026-12-10 — T208 (predictions written before computation)
Bałaban primaries: supplied scispace PDF addresses attempted (WebFetch: HTTP 202 empty body; curl: CloudFront 403). DOIs verified via
Crossref: CMP 116:1–22 (10.1007/BF01239022), CMP 122:355–392 (BF01238433), CMP 122:175–202 (BF01257412), CMP 102:255–275 (BF01229380).
Springer PDF download refused by session permission policy → text not read; status stays EXTERN (no ZITAT).
K_BF plan (Gaussian/Maxwell control, linearised SU(2) = 3 × U(1)): (BF) for a Gaussian law ⇔ additive-Schwarz stable-decomposition
constant of the energy E(v)=‖curl v‖² on V = ker L + gauge (L = 4D box-average coarse links), subspaces V_i = (ker L ∩ {v|_{S_i}=0}) + gauge,
S_i = thin separators (links inside the hyperplanes x_k ≡ iℓ/4, k=1,2,3, all times). K_BF = 1/λ_min(Σ_i P_i^E). Chaos lemma: L² constant = linear constant.
Prediction (before run): with C: K_BF finite, 2 ≤ K ≤ 12, ℓ-change 8→16 < 20% (prior 0.6); grows ~log ℓ or faster (0.25); ℓ=4 anomalous (0.15).
Negative control (no C, N cells along x1, N=1,2,4): K grows ≈ N² (prior 0.7). With C: N-independent within 10% (prior 0.65).
Outcome → conclusion: bounded & ℓ-flat → Gaussian (BF) EMPIRISCH-uniform, analytic proof via Schwarz/Poincaré attempted; growing → (BF)
fails already for the Gaussian control with these C/covers → record WIDERLEGT for that geometry and change the cover/C definition.
T208 results. Gaussian K_BF ((2ℓ)⁴ torus = max over 8 sector classes): ℓ=4 4.836, ℓ=8 2.890 (worst sector θ_1=π; θ=0: 2.539/1.392).
Volume control ℓ=4: with C N=1,2,4: 2.54, 4.84, 4.84; without C N=1,2,4,8: 1.70, 3.50, 11.5, 43.7 (∝N², massless obstruction) → predictions
"bounded 2–12" CONFIRMED, "noc ∝ N²" CONFIRMED, "with C N-independent" CONFIRMED; "ℓ=4 anomalous" observed (4.84 → 2.89).
Poincaré P_ℓ (Coulomb reps of V): ℓ=4 1.70711, ℓ=8 6.5685 = 1/(4sin²(π/2ℓ)) to all printed digits (prediction made after ℓ=4, confirmed at ℓ=8);
N-independent with C, ∝N² without. Satz 245: K_BF ≤ 2(1+κ√(72P))² + 32Θ_rR²C_ΨP (inequality proved; uniform if (P)).
Satz 242: thick separators fail at ℓ=4 (explicit link); thin separators repair. Lemma 243/244 (chaos reduction, Schwarz identity) BEWIESEN.
Symmetric-twist one-loop (SYM=1, exact Hessian + neutral): steps 0.2886, 0.2842, 0.2800, 0.2737, 0.2701 (4→8 … 16→32), all > 0.1717.
T206 anomaly resolved: MC β=8 0.324±0.035 vs symmetric one-loop 0.2886 (1.0σ), β=4 0.283±0.020 (0.3σ); β=3 0.340±0.019 at 2.7σ (open, nonperturbative).
Lemma 247 F″_asym−F″_sym = ½∂_b∂_{θ0}F; Satz 246 RG covariance of symmetric family (exact F identity). Manuscript R1: symmetric family primary.
Open: ℓ=16 K_BF (running), interacting (BF), (P) analytic upper half, metastability probe (§3.7, not run).
T208 ℓ=16 K_BF worst sector (+;−++) = 2.4680 (8→16: −14.6%, prediction <20% CONFIRMED; other ℓ=16 sectors not all run → lower bound).
T208 refuter: Satz 242, Lemma 244, 246, 247, (P) lower half confirmed. Lemma 243 statement confirmed; step-4 proof replaced by the grading argument. Satz 245 downgraded to BEDINGT (χ, Ψ existence; uniformity also needs (P) and R²C_ΨΘ_r = O(ℓ⁻²)).
ℓ=4 K values confirmed by independent dense diagonalisation; generic-θ scan at ℓ=4: max 4.80 < 4.836. Control file regenerated. "Anomaly explained" downgraded to "consistent at β=4,8" (matched one-loop step 0.2846).
New ledger anomaly: large-β absolute R(ℓ=4) from MC (−1.34/−1.37) vs matched one-loop −1.250, 1.0–1.9σ, open.
T208 ℓ=16 θ=0 sector K=1.1841 (ℓ=4/8/16: 2.539/1.392/1.184).
T208 Nachtrag 2: owner centre identity A_b(zU)=(−1)^{⟨z,γ_b⟩}A_b(U) checked (BEWIESEN, flat z) → flat Z₂ sectors excluded as hidden-sector mechanism; vortex part (T073 B²) open. T073–T078 omission recorded.
Liu zenodo 24126866 v5 read in part (local pdftotext): (C2) one-sided Bałaban (0.31) upper bound assumed, SU(2) derivation in Liu zenodo 23970218 (not read); R-error split rests on open Hypothesis (S) etc.
(0.31) ≠ R1: cumulative coupling bound vs per-step SF stiffness; g_k ↔ H_ℓ identification OFFEN.

## 2026-12-11 YM-RECON-001: consolidated proof reconstruction (prediction recorded before writing the derivations)
- Prediction P1: cumulative (0.31)-type bounds with slope β ≤ φb are strictly insufficient for R1, and this is sharp (an explicit sequence satisfies them and violates R1). Prior 0.9.
- Prediction P2: Liu Cor 7.19 combined with (H2) gives per-step growth of Bałaban's g_j only for j ≥ j0 and g_j ≤ g_*. It does not reach the crossover region. Prior 0.8.
- Prediction P3: the R1 route needs only sup-per-step margins, not summability, so the Prop 212 obstruction does not apply to R1. It does apply to every cumulative comparison. Prior 0.7.
- Prediction P4: after reconstruction no obligation closes. What remains: SF-compatible blocking; a factor bridge L↔2; Δ_irr; the crossover (R1 at intermediate g); S0′ uniform; IR_Q/ρ_fib; O1 trace; E1′. Prior 0.85.
- Outcome table:
  - P1 false → the R1 obligation can be reduced to (0.31) (re-plan).
  - P2 false in the positive direction → the crossover gap disappears.
  - P4 false → re-run the refuter on the closure step.
- YM-RECON-001 results:
  - P1 CONFIRMED: D1 is sharp (refuter 0.88).
  - P2 CONFIRMED, BEDINGT (H2′ rather than H2).
  - P3: first bullet confirmed; the Prop 212 ≡ two-loop identification was withdrawn.
  - P4 CONFIRMED: no obligation closes.
  - D2 exact cancellation withdrawn: a tree-level residual β·O(ℓ₀⁻²) remains.
  - D5 downgraded to BEDINGT/Vermutung.
  - Stale V line in M corrected; pointer to RECON-001 added.
- 2026-12-11 D2 tree-level SF blocking ℓ=4→2. Prediction recorded before the run.
  - Analytic claim:
    - The tree-level twist curvature is c_ℓ = 3βℓ³/T (Cauchy–Schwarz over each k-line).
    - Wilson covariance: c_W(ℓ/L, T/L)·L² = c_W(ℓ, T).
    - Exact blocking with the min-of-min identity gives c_eff = c_ℓ.
    - Hence the residual β·O(ℓ₀⁻²) vanishes identically at tree level.
  - Expected numbers (β = 1): c_4 = c_eff = c_W(2)·4 = 48, to ~1e-10; M_eff ≠ M_W.
  - Outcome table:
    - c_eff ≠ 48 → the residual survives and its coefficient is (c_eff − 48)/48.
    - M_eff = M_W → the blocking is trivial at tree level; reported as such.
  - n = 1: deterministic linear algebra, no noise.
- D2-T result:
  - Prediction CONFIRMED: c_4 = c_eff = 48, residual 2.2e-14, ‖M_eff−M_W‖/‖M_W‖ = 0.678.
  - Satz D2-T BEWIESEN analytically for all L|ℓ, L|T: the tree-level residual is identically 0.
  - Remaining part of D2: the one-loop φ₀^{(k)} difference.
  - Manuscript: AVG_G (Satz 222), the T199–T203/S0′ block and κ 0.476 corrected.
  - Refuter pending.
- D7 Satz 219_M/220_M:
  - Prediction: the T200 scheme with 2→M closes with power M; M=2 reproduces ≤256.
  - Result: M=2 gives 247.2 (control OK); M=13 gives δ=2.161e-3, K=4.81e31.
  - The factor bridge is closed on the RP side.
- D8: Schur determinant ⇒ φ₀^{(k)} is not independent; the one-loop step is the known lattice step; uniformity in ℓ is EXTERN.
- D7 refuter: confirmed 0.90–0.93 (numbers EMPIRISCH). D8 refuter: prototype 0.65, BEDINGT on (a) ε-independent blocking and (b) FP blocking; corrections applied.
- D2-T 6→3: c_eff = c_W = c_ℓ = 108 (1.3e-12) with M_eff≠M_W (0.663) and l_eff≠l_W (5.09): non-trivial test passed.
- 2026-12-11 D9. Prediction recorded before the derivation:
  - (S0′_M) at one cubic scale is equivalent, up to explicit constants, to a single-scale thermal trace bound (T*) on Ω⊥ over the I1-boxes.
  - Consequently the RP route reduces to (T*) plus E1′ and G.
  - (T*) ⇐ (finite-volume gap at L0) ∧ (uniform trace class at a time s′ < L0).
  - Prior 0.8. If the converse fails, only the implication is recorded.
- D9 written: S0′_M ⟺ T*_M (thresholds τ₂=6.7e-5, τ₁₃=6.98e-8); §7 final consolidation. Refuter pending.
- D9 refuter: two-sided bound and D9 confirmed (0.92–0.93); 'same obligation as O1a' killed; two scales; D5 remains a Vermutung (E₁L₀ ≳ 16.3); §7 open links extended (UC_m^T via §5, O1 norm clause, β-C, E1′). Corrections applied.
- D10: (T*_M) ⇒ (M_W) and O1a along L_k (m = ln2/(2(M−1)L₀)); (UC_m^T) then BEDINGT on (E1) along an M-adic sequence. Refuter pending.
- D11: explicit Lemma-164 remainder; (T*_M) ⇒ (UC^T) for Wilson loops along L_k with m_* = min(m, 2ln2/(M(M−1)L₀)). Refuter pending.
- D11 refuter 0.88 (scope: equal-time normalised loops). D11′ slab version for bounded slab words (positive-kernel bound, RP), M ≥ 3. Inline-checked; refuter pending.
- D11′ refuter 0.80: confirmed after corrections (T*_M in status, M:186, O1 family unaffected). RECON-001 closed: all justified derivations executed; obstruction = (T*_M).
- D12: (E1) quantifies over all volume sequences ⇒ M-adic L_k admissible; interpolation not needed; β-C absorbed into (T*_M) along C. Only the a-commensurability detail remains EXTERN.
- D12 KILLED (0.90): (E1) quantifies only over index subsequences of the existential C.period (witness via .choose). Interpolation (link 6) stays OPEN; β-C stays a risk. Corrected in the document.
- Link 6: band/mixed-radix interpolation checked, negative (prime sides not reachable). Link 6 stays OPEN. RECON-001 end state recorded.
- 2026-12-11 D13 (link 6, interpolation). Hypothesis:
  - The T200 recursion holds additively. Every side n is reached from a band [n*, 2n*) along the binary path m_{k+1} ∈ {2m_k, 2m_k+1}, merging pieces of sizes {m_k, m_k+1}.
  - With E_k := max over the 16 shapes, E_{k+1} ≤ B_2(E_k) with the same constants as M=2.
  - Hence a band start (T*_band) gives a uniform gap at every volume.
  - Prior 0.7.
- Control (Rust, exact log det of a free lattice scalar):
  - m > 0 → E_k contracts super-exponentially and stays below B_2(E_{k−1}) (positive control);
  - m → 0 → no contraction (negative control).
  - Outcome table: violation of E_{k+1} ≤ B_2(E_k) at m > 0 → additive scheme false, re-plan.

## 2026-12-11 — D13 control outcome (correction) and D14 (owner proposal: monotone free energy)
- **D13 outcome.** The apparent violation at m=1, 37→75 (E=4.9e-7 > B2=2.2e-8) was f64 cancellation in naive log Z.
  - With the stable closed form, all massive paths pass up to side 150.
  - m=0.05 does not contract (negative control).
  - Outcome table row "precision artifact" → D13 numerically consistent. The proof is not refereed and is superseded by D14.
  - Files: `results/ym_rect_additive.txt`.
- **D14 prediction (before control).** z_n ≤ e^{2E}−1, 0 ≤ 2B−B_rect ≤ 2E and E(n) ≤ 16E(n_k) hold for every n in the free scalar (m>0); the bound is informationless at m→0.
  - Prior 0.9 (analytically checked).
  - Outcome → conclusion → next action:
    - pass → D14 BEWIESEN given (T*_M) → refuter;
    - fail → find the error in L1/L4.
- **D14 result.**
  - ALL_OK=true for m ∈ {1, 0.5, 0.05}, n=2..40.
  - 28 points at m=1, n≥20, fall below the f64 floor and are marked unresolved.
  - The naive summation first gave E<0, which is impossible: an artifact, fixed by Kahan summation.
  - Files: `results/ym_interp_check.txt`, `solver/ym_interp_check/main.rs`.
- **Link 6:** closed given (T*_M) via D14, pending the refuter.
- **Refuter D14 (prototype, 0.85).**
  - L1–L4 confirmed, given T ≥ 0.
  - The constant c₀ = ln(1/(K_MΔ₀)) is false for M ≥ 3 (K₁₃δ₁₃ ≈ 1e29). It is corrected using D7 u_k ≤ 2^{−(M^k−1)/(M−1)}: gap ≥ ln2/(M(M−1)L₀) at every period.
  - The factor 1.01 is corrected to 1+1/(2M⁴−1).
  - T > 0 at odd periods is Lüscher 1977, EXTERN.
  - The control tests only the generic inequalities.
  - All of this is applied in the RECON document.
- **Refuter D15 (prototype, 0.80).**
  - The identity and both directions survive with C_M (C₂ = 1.032) instead of 1.01.
  - "One scale" was overclaimed: E contains f_∞.
  - UV finiteness uniformly in a is a Vermutung. Centre/torelon decay belongs to link 1.
  - The orientation was compared with the wrong value: it should be 8.3 (M=2). The M=13 crossing is unresolved.
  - D15 gives no traction on link 1. All of this is applied in the RECON document.
- **D16 (explicit exponential interpolation, cubes and rectangular volumes; owner specification 2026-12-11).** Refuter: confirmed, 0.87.
  - Corrections applied:
    - C′_M renamed;
    - n₀ = ⌈L₀/a⌉;
    - status of the D7 numbers stated;
    - "D12 closed" restricted to "given H_start, (β-C)".
  - Results: E(n) ≤ C′_M q^{n/(Mn₀)}; z_n ≤ q^{n/(Mn₀)}; gap ≥ μ = log(1/q)/(ML₀) on every cubic torus; rectangular version with aspect loss.
- **D17–D19 (owner task, items 2–4, 2026-12-11).**
  - Predictions before derivation:
    - (a) the joint (O1) norm clause cannot be derived from Converges, but the iterated form can (prior 0.7);
    - (b) the source contains no gap (prior 0.9);
    - (c) phase collapse follows from mixture clustering plus source continuity (prior 0.5);
    - (d) H_start is not provable from the corpus (prior 0.95).
  - Outcomes:
    - (a) as predicted (D17);
    - (b) confirmed by audit (Damping.lean:8–9; assessment abstract);
    - (c) derived (D19), since `depends` (continuity), `univ_of_closed` (full support) and CompactSpace X (Mixture.lean:70) are all present in the source;
    - (d) confirmed: D18 gives an FTC identity and a strong-coupling segment, and the core is OPEN.
  - New named hypotheses:
    - (E1-tok): lattice token closure under conjugation/θ; absent from the public spec;
    - (Tok-YM): tokens = renormalised curvature fields; abstract in the public spec.
  - Source clone: /tmp/claude-0/s/621659582771/scratchpad/oaiym/src @3456e5e.
  - Audit: theory/YM-RECON-001-E1prime-audit-3456e5e-2026-12-11.md.
  - Refuter pending.
- **Refuter D17/D18/D19.** D17 confirmed (0.80), D18 confirmed (0.88), D19 prototype (0.60).
  - Corrections applied:
    - D17: volumeOrder, lattice-time t, L₀ notation.
    - D18: slope 2b₀ in the source C; the o(log) remainder stays free.
    - D19: citations (characterContinuity/heat instead of depends/cluster_zero); t-uniform majorant; new open bridge (B-ch); label BEDINGT.
- **2026-12-11 (directive: autonomous execution).**
  - (B-ch) located in the source: correlation(some i) = useAt(ensemble i) = chamber-i Gram/semigroup. File:line references are in D19.
  - D20: RP/TM proved for every compact G (character expansion with positive coefficients, Peter–Weyl). This removes the Lüscher EXTERN dependency.
  - D21: joint O1 holds at fixed N, uniformly in p. The joint form is not derivable from `Ordered` (counterexample double sequence) and is localised at (J).
  - Source has no free-energy control (grep: no freeEnergy/partitionFunction) and no gap (Damping.lean:8–9), so it gives no route to H_start.
  - E1-tok/Tok-YM audit running.
- D22: E1-tok proved by composing source lemmas (reality/oriented/real_eval/token_adjoint) with D20. Tok-YM content proved via the Fock–Schwinger identity; renormalisation remains EXTERN.
- §8 final state written: the single open obligation is H_start^it. Refuter on D20–D22 pending.
- **Refuter D20–D22.**
  - D20 confirmed 0.82; added the β ≥ 0 hypothesis and the trace = diagonal integral line.
  - D21.1 prototype: wrong source citation replaced by the terminal⁻¹/columns derivation; the equivalence is weakened to "⟸".
  - D21.2 narrowed to "not implied by `Ordered`".
  - E1-tok prototype → repaired with the site-plane transfer-matrix derivation G_{θ̄F} = G*.
  - Tok-YM research → split into Tok-YM-labels (BEWIESEN, with the FS bijection and residual gauge proved) and Tok-YM (BEDINGT/EXTERN).
  - B-ch confirmed 0.80, with the distinct-points caveat.
- **2026-12-11 D23 (Prove2Me cross-reference 4Y-M, reference only).**
  - Claim D23.1 (derived before measurement): E(n) = X(n) + C(n), where:
    - X = log Σ_i (λ_i/λ₀)^n ≥ 0;
    - C = n(log λ₀(n) − n³f_∞) ≥ 0, by the k-fold trace inequality per axis and D14.
  - Free-scalar test of C ≥ 0, `solver/ym_casimir_check`:
    - parameters: m ∈ {1, 0.5, 0.2}, n = 2..40; n is fixed by the existing control grid; the run is deterministic, so a single run suffices;
    - prediction: C ≥ −1e-12·n⁴ everywhere and |E − X − C| ≤ 1e-9; prior 0.95.
  - Outcome table:
    - C < −tol at any n → D23.1 FALSIFIED → stop, find the error in the per-axis step;
    - everything ok → keep D23.1 as BEWIESEN (the proof is the evidence, the run only a control) → derive the D23.2 flux corollary.
- **D23 outcome.**
  - Controls: `results/ym_casimir_check.txt` ALL_OK for m = 1, 0.5, 0.2. At m = 1, n ≥ 32 the values sit at the f64 floor (|C|/n⁴ ≤ 4e-17). Prediction met; D23.1 kept.
  - Lean `CasimirSplit.lean`: 3 theorems, standard axioms only.
  - D23.2 flux corollary derived; Maxwell and G₂ controls consistent.
  - Graph: +21 nodes (D1–D14 backlog plus D23), build.py gives 525/641/401; RustedDuck load via `graph/load_rustedduck.py` (old binary, SQL CLI; no build, because 2 foreign cargo jobs are running).
  - Anomaly: C/X ≈ 3.0 in the free field (hypercubic heuristic E ≈ 4X). Raised as Hypothesis H-D23a: "C ≤ 3X(1+o(1)) under a gap". It would mean (P) ⟺ H_start^it up to constants, but it presupposes a gap. Open, not used.
  - Refuter pending.
- **D24** (twist form): X ≥ −log avg_k(Z_k/Z), so H_start^it forces every temporal-twist ratio to satisfy 1 − Re r_k ≤ |Z|³(1 − e^{−η}). Lean `TwistAverage.lean` OK (standard axioms). Necessity only.
- **PNP-001 read-only scan (agent; confidence 0.75).** No non-circular constructive mechanism for H_start^it.
  - The only new lead is the certified finite seed from the EXTERN Haldane-gap preprint (PNP-001 `literature/sources/openai-math/repo/preprints/The-periodic-spin-one-Haldane-gap-September-24-2026/build/initialization.tex:91`, `bootstrap.tex:123`): polynomial filter on moments.
  - Using it would require (i) the cutoff comparison from YM-T145, which depends on the open H-W, and (ii) moments of T on L²(G^links) at fixed β̄ on an M₀⁴ torus.
  - Status: Hypothesis H-SEED, OFFEN, feasibility untested. Barvinok/Patel–Regts would require a zero-free strip uniform in n₀ and β (OPEN).
  - Garland and Kotecký–Preiss: no hits.
- **Refuter D23.** confirmed 0.82 for D23.1/D23.2. D23.3 downgraded: it is a sharpening of D14 (L4)/D16.5 (e^{2η} → e^{η}), BEDINGT on D15/D7 with EMPIRISCH constants. All 10 corrections applied:
  - λ_e > 0 claim dropped; PF via w > 0;
  - L₀(a) and the η < log 2 condition stated;
  - f64-floor points in the control now marked unresolved (rerun; main.rs cff28724…, results 25d23f52…);
  - Maxwell/SU(N) relabelled as heuristics;
  - Lean scope stated;
  - novelty claim withdrawn (literature unsearched: Borgs–Seiler 1983, Tomboulis–Yaffe 1985).
  - Realistic gain: constant ×2 in the exponent, plus explicit flux sectors. H_start^it unchanged OFFEN.
- **Provenance check D23/D24 (2026-12-11).**
  - hep-lat/0107018 read: eqs. (5), (10), (16) contain the D24 Fourier identity (ZITAT; origin 't Hooft 1979, EXTERN). D24 is therefore a known identity plus a trivial coupling to E.
  - Borgs–Seiler 1983 and Tomboulis–Yaffe 1985: abstracts only (Project Euclid blocked); EXTERN.
  - Prior art for C ≥ 0 (RP subadditivity): still unsearched.
  - Verdict: D23/D24 add no new depth toward H_start^it (confidence 0.85).
- **2026-12-11 late (directive repeated).**
  - Graph ↔ doc ↔ manuscript reconciliation: no semantic deviations. Manuscript RECON table generated (`graph/recon_table.py`).
  - H-SEED examined: depends on the OFFEN parts (S)/margin of H-W (T146) → not executed.
  - Prior art for C ≥ 0: Bachas quant-ph/0611082 and the chessboard literature (EXTERN, not read in detail).
  - §9 records the state: termination criterion (2) with the obstruction named precisely. H_start^it OFFEN; Theorem A NOT ESTABLISHED.
- **2026-12-11 D25 (owner anchor, decoupled anisotropic model).**
  - Derivation before measurement: only (01)/(23) plaquettes ⟹ 2n² independent 2D tori ⟹ Z = c₀^{2n⁴} S(n²)^{2n²}. Hence Δ_M = 2M⁴n² ln S(n²) − 2M²n² ln S(M²n²) ∈ [0, 2M⁴n² ln 1/(1−q^{n²})], using r_{k/2} = Π_{m≤k} I_{m+1}/I_m ≤ q^k (Amos at ν = 1 together with monotonicity in ν).
  - Test `solver/ym_anchor_check`: exact ratios by backward recurrence, β grid 0.5..64, n = 2..400, M = 2. Deterministic, so a single run suffices.
  - Predictions:
    - (P1) ρ₁ ≤ q and ρ_m decreasing, everywhere; prior 0.97.
    - (P2) 0 ≤ Δ_exact ≤ bound; prior 0.97.
    - (P3) n*(β) (exact Δ ≤ δ₂ = 2.02e-3) grows like √(β log β); about 18 at β = 32.
    - (P4) along β = 2.69 ln n the bound decreases monotonically to 0 from moderate n on.
  - Outcome table:
    - P1/P2 violated → the formula or the Amos citation is wrong → stop;
    - P3/P4 off → only the scaling statement is corrected.
- **D25 outcome.**
  - P1/P2 hold; P3 n*(32) = 19 (predicted ~18).
  - P4: my trajectory direction was wrong (2.69 ln n). Corrected to β = ln n/2.69 after the agent's note; the bound then falls even faster. Dated correction, original prediction kept.
  - Lean `AnchorBound.lean`: 3 theorems, standard axioms only.
  - Shen window in Wilson units: γ ≤ 2.87e-11.
  - New hypotheses: H-SHEN-TORUS (OFFEN); H-MONO (group-blind γ monotonicity), falsified via the U(1) control (BEDINGT on the U(1) finite-volume photon level).
  - PNP: no transfer.
  - Refuter pending.
- **2026-12-11 D26 (owner: residual compensation in the mixed coupling t).**
  - Derivation before measurement:
    - Layer gauge symmetry and Haar ⟹ κ₁ = 0, κ₂ = n⁴ (n ≥ 3), Δ′(0) = Δ″(0) = 0.
    - My extension: κ₃ = 0 (centre parity plus geometry), so Δ‴(0) = 0.
    - The first surviving order is 4 (tubes): κ₄ = n⁴(−1/4 + s·(3/2)r₁(A)²), s = ±1. The defect enters only through r₁(n²) − r₁(M²n²) = O(q^{n²}).
  - Test 1 `solver/ym_cumulant_enum`: even-corner configurations with k = 3, 4, 5 mixed plaquettes through a fixed plaquette (6⁴ torus).
    - Prediction: k = 3 → 0; k = 4 → exactly 4 tubes; k = 5 → 0 (odd in total? unknown); prior 0.85.
  - Test 2 `solver/ym_decoupled_mc`: heat bath of the decoupled model, n = 3, β ∈ {1, 2}.
    - Prediction: mean W = 0, E W² = 0.25, nearest-neighbour covariance 0, 3-face product 0, tube = s·r₁²/64 with r₁ ≈ I₂/I₁ (0.2402, 0.4331); prior 0.8 on |tube| = r₁²/64.
  - Outcome table:
    - κ₃ ≠ 0 or extra k = 4 classes → extend the enumeration;
    - |tube| deviates by > 5σ → recompute the Haar contraction;
    - everything as predicted → D26 BEWIESEN (analytic), with the MC as EMPIRISCH control.
- **2026-12-11 D26 outcomes, tests 1 and 2.**
  - Enumeration (`results/ym_cumulant_enum.txt`, L = 6):
    - k = 2, 3, 5 give 0 configurations;
    - k = 4 gives exactly 4 per plaquette (the two tube classes);
    - k = 6 gives 38 (includes winding strips, L = 6). As predicted.
  - Tube Haar check (`results/ym_tube_haar.txt`):
    - The first run compared against cap·cap/16. That was a coding slip (the derivation gives /64). The MC ratio was exactly 1/4, signs the same.
    - After the fix, z = 0.46, 1.08 and 0.13. E w⁴ = 0.12506 (0.125).
    - The analytic value tube = r₁²/64 is confirmed.
  - Test 2 (decoupled-model heat bath) is dropped as redundant: the Haar check plus layer independence fully covers it.
- **2026-12-11 D26 test 3, prediction (limit β → ∞ of the mixed-coupling path).**
  - At β = ∞ the layers are flat, U_0 = g g†, U_2 = h h†, V = g†h. The model becomes the 4D SU(2) plaquette-spin model S = t Σ_mixed ½tr(V V† V V†), with planar subsystem symmetry.
  - Question: does the t-path at large β cross a phase transition (then the t-expansion/analytic interpolation cannot reach t = β there)?
  - Prediction: prior 0.4 for a jump with hot/cold hysteresis at finite t_c on L = 8; 0.6 smooth.
  - n: 1 hot + 1 cold run per t, L = 6 and 8, 200 + 200 sweeps.
  - Outcome table:
    - hysteresis that grows with L → H-LAYER supported: the route needs a path around t_c;
    - smooth with no L dependence → no evidence for a crossing; t₀ is then bounded only by the convergence radius.
- **2026-12-11 D26 outcomes.**
  - Refuter: D26.0–D26.4 confirmed for n ≥ 3 (0.78–0.90). n = 2 kill (double strips). 7 corrections applied.
  - Test 3 (β = ∞ limit model), outcome by the table: L = 8 hot/cold hysteresis at t = 0.93–0.97 (Δw ≈ 0.15), t_pc 0.75/0.89/0.94 for L = 4/6/8 → H-LAYER supported (EMPIRISCH, ≈ 0.75).
  - Consequence D26.7: under H-LAYER-β, Δ_M(n; β, t_c) ≈ (M⁴−1)log 2 ≫ δ₂. H-MONO is false for SU(2) as well; the t-route at large β cannot work through small energy differences. H-LAYER-β is OFFEN; next probe: dynamical layers at β = 4, 8.
- **2026-12-11 D26 test 4, prediction (H-LAYER-β).**
  - Full anisotropic SU(2) Wilson MC: β on (01)/(23), t on mixed plaquettes. Link Metropolis. L = 6 and 8, β ∈ {4, 8}, hot/cold scan t ∈ [0.7, 1.5].
  - Prediction: β = 8 shows a jump/hysteresis at t ≈ 1.0–1.1 (prior 0.65). β = 4: weaker, or shifted to larger t (prior 0.5 for a jump).
  - Outcome table:
    - jump at both β → the line persists to at least β = 4, and D26.7 holds there;
    - jump only at β = 8 → endpoint between 4 and 8;
    - no jump at β = 8 → H-LAYER-β is not supported at finite β, and D26.7 holds only in the limit.
- **2026-12-11 D26 test 4 outcome.**
  - At L = 6, β = 8 and β = 4 are smooth with no hysteresis up to t = 1.5 (β = 8 is steepest at t ≈ 1.3).
  - By the table, H-LAYER-β is not supported at β ≤ 8, so D26.7 is relevant only for β > 8. Prediction "jump at β = 8" (0.65): FALSIFIED at L = 6.
  - Recorded as D26.8.
- **2026-12-11 D27 (Barvinok transfer from PNP-001 T6, read-only) — prediction before measurement.**
  - Derivation: if Z_m(β, ·) has no zeros on the δ-neighbourhood U_δ of [0, β] for m ∈ {n, Mn}, then Barvinok's polynomial map (degree N ~ e^{O(β/δ)}) carries the exact compensation of the t-coefficients (D26) to t = β. The result is Δ(β,β) − Δ^dec ≲ C M⁴n⁴[e^{O(N)}q^{3n²/4} + ρ^{−n/N}], so n₀ ~ e^{O(β/δ)}. Compatibility with n₀ ~ e^{2.69β} needs δ(β) ≥ c uniformly.
  - Test 5: mixed susceptibility χ(β) = d⟨w⟩/dt (peak), L = 8, β ∈ {4, 8, 16, 32}, t ∈ [0.8, 1.8].
  - Prediction: χ_max grows with β (approach to the β = ∞ pinch); prior 0.7. Proxy δ(β) ≈ Δw/χ_max falls.
  - Outcome table:
    - χ_max bounded in β → uniform δ plausible, ZF route open;
    - χ_max ~ β^a with a > 0 → δ → 0, and n₀ ≫ e^{2.69β} unless a is very small, so the route is obstructed at large β.
- **2026-12-11 D27 test 5, coarse result.**
  - Peak of d⟨w⟩/dt (finite differences, Δt = 0.1, L = 8): 0.45, 0.74, 0.89, 0.97 at t_peak ≈ 1.55, 1.35, 1.2, 1.15 for β = 4, 8, 16, 32. It grows and is limited by the grid.
  - The variance-based χ (40 measurements) is too noisy and is not used.
  - Prediction "grows with β" holds so far.
  - Test 5b: β = 32 at L = 6 and 8 and β = 64 at L = 8, t ∈ [1.0, 1.35], Δt = 0.025, hot + cold.
  - Prediction: at β = 32 the slope peak grows with L (true transition, β_e < 32), prior 0.5.
  - Outcome table:
    - grows with L → first-order line at finite β, ZF_δ false for β ≥ β_e;
    - L-independent → crossover with δ(β) → 0, quantified from the peak height.
- **2026-12-11 D27 test 5b outcome.**
  - β = 32: hot/cold gap at most 0.04 (L = 6), 0.083 (L = 8, t = 1.10). β = 64, L = 8: gap ≈ 0.1 over t ∈ [1.0, 1.2].
  - By the table, the hysteresis grows with L → first-order line at finite β, β_e ∈ (8, 32]. Prediction (0.5): confirmed. EMPIRISCH ≈ 0.7; residual: Metropolis dynamics, L ≤ 8.
  - Consequence: ZF_δ is false for β > β_e (t_c(β) ≈ 1.1 on [0, β]), and D26.7 gives Δ ≈ (M⁴−1)log 2 there.
  - Test 5c: β = 16 fine at L = 8; β = 32 at L = 10.
  - Prediction: L = 10, β = 32 gives a gap > 0.083 (prior 0.65); β = 16 gives a gap < 0.03 (prior 0.6).
- **2026-12-11 D27 test 5c outcome.**
  - β = 16, L = 8: maximum gap 0.031 at one point (t = 1.20); otherwise ≤ 0.011.
  - β = 32, L = 10: maximum gap 0.066 (t = 1.15). It does not grow relative to L = 8 (0.083). Prediction "> 0.083": FALSIFIED. Prediction for β = 16, "gap < 0.03": borderline (0.031).
  - Hysteresis in Metropolis depends on run length, so the result is ambiguous. H-LAYER-β is lowered to INCONCLUSIVE (≈ 0.5).
  - Test 5d (decisive): w_mix histogram at β = 32, L = 10, t = 1.10, 1500 sweeps from hot and from cold.
  - Prediction: bimodal (both peaks in each run, or long-lived separate states) → first order (prior 0.5); unimodal and identical → crossover.
- **2026-12-11 D27 test 5d outcome.**
  - β = 32, L = 10: hot and cold relax continuously to ≈ 0.43 (one state). β = 64, L = 8: two stable states (0.42 / 0.53).
  - Prediction "bimodal at β = 32, L = 10": FALSIFIED. H-ROUND (coexistence only for L ≲ √β, rounding beyond) supported ≈ 0.65; H-LAYER-β ≈ 0.3.
  - Robust: δ(β) → 0 in both scenarios, so the Barvinok continuation (D27.3) fails at large β.
- **2026-12-11 Owner directive: termination criterion (2) revoked.** Re-examination of D27.3–D27.5: the obstruction in D27.5 is narrowed to "the straight t-path within method D27.3". It is not universal.
- **2026-12-11 D28 (isotropic Barvinok route; prediction before derivation).**
  - Expectation 1: the Taylor coefficients of Δ_M(n; β) at β = 0 vanish for k < n, from the wrapping bound under the Haar product measure. Prior 0.95.
  - Expectation 2: from the Green's function of the zero-free domain, the success condition is n₀·g_D(β, 0) ≳ log(V/(g δ_M)).
  - Expectation 3: the critical strip width is δ* = π/(2·3π²/11) = 11/(6π) ≈ 0.584, which corresponds to Wick rotation of the scaling variable. The free-field zeros lie exactly on that line, so the route is marginal. Prior 0.6.
- **2026-12-11 D28 refuter applied.** The log loss is an artefact; amplification theorem D28.5 (Schwarz) added.
- **D28.6 prediction (flux area law ⇒ zeros at half the Wick angle).**
  - Exact 2D U(1): S_m(β) = Σ_r I_r(β)^{m²} (the bulk cancels in G). Continuum Z(A) = θ₃ is zero-free exactly for Re A > 0, i.e. arg β < π/2.
  - Prediction: the lattice zeros of S_m in the first quadrant (|β| ≤ 20) lie at arg β ∈ [π/2 − c/m², π/2 + …], approaching π/2 from below as m grows; none below 0.4π for m ≥ 4. Prior 0.75.
  - Outcome table:
    - confirmed → the mechanism holds in 2D; for 4D flux sectors it predicts δ_ZF ≈ δ*/2 and failure of the β-path by n₀;
    - zeros far from π/2 → the mechanism is wrong.
- **2026-12-11 D28.6 outcome.**
  - Prediction partly FALSIFIED: strong-coupling zeros at 0.58·π/2 (m = 6, |β| = 2.47).
  - Confirmed: no zeros at arg < π/4 (m ≤ 16, |β| ≤ 20); weak-coupling zeros approach π/2; edge zeros = sector exchange 1 + 2ρ₁^A = 0.
  - Files: results/ym_zeros_2d{,_count,_curve}.txt; sha main.rs 86a67385.
- **D28.7/8 (derived).**
  - H-FLUX (Vermutung): 4D electric flux sectors produce zeros at |Im β| → δ*/2, so OBL-ZF-B is not satisfiable by a β-strip uniformly in β, and H-WICK-B is contradicted.
  - New route R-ETWIST: e = 0 projection plus OBL-FLUX.
  - Refuter pending.
- **D28.6/8 refuter applied:**
  - D28.5 0.93; D28.6 0.85; D28.7 research 0.6 (multiplicity 3, comb); D28.8 prototype 0.7.
  - Vanishing order for Z^(0) upgraded to BEWIESEN.
- **D28.9 prediction (refuter probe).**
  - Setup: 2D U(1), ℤ₂ temporal-twist projection Z^(0) = ½(S + S^tw) = Σ_{r even} I_r^A.
  - The r = ±1 exchange is removed, so the edge moves to the curve |ρ₂| = 1.
  - Prediction: in sector arg < 0.6·π/2, |β| ∈ [0.5, 6], Z^(0) has 0 zeros for all m ≤ 16 (S has 1–5). Prior 0.7.
  - If Z^(0) zeros are present there, the projection does not widen the domain, and the R-ETWIST premise is weakened.
- **D28.9 outcome: CONFIRMED.**
  - Z^(0) has 0 zeros at arg < 0.6·π/2 for all m ≤ 16, and at arg < 0.7·π/2 for m ≥ 4.
  - Weak band arg < 0.8·π/2: 0 (S: 2, 1, 1).
  - Files: results/ym_zeros_2d_count_even.txt, sha 701aaed4.
- **Next:** the 4D question for R-ETWIST is the location of the glueball exchange zeros of Z^(0), i.e. OBL-ZF-B^(0).

## 2026-12-11 — Directive "Landscape Discovery" — slice D29 (wrapping structure of the defect)

**Inventory (verified).** The RustedDuck kernel (/root/RustedDuck-recover, 225k lines) has:
- GF(2)/GF(3) linear algebra and dynamic bases;
- tensor coefficient spans with Gram certificates;
- graph modules (PageRank, resolvent);
- factorised joins.

It has **no** Haar projection, Smith normal form, Schur elimination or character expansion for compact groups (grep for smith, haar, schur, annihilator: no hits). Physics computations therefore stay in standalone Rust. RustedDuck stays the graph store.

**D29 prediction (before computing).**
- Model: D = 3 ℤ₂ gauge theory, W = Σ_{closed 2-chains S} t^{|S|} (Ising duality with 8 twist sectors). Slice a×b, z-length n versus 2n, Δ_z = 2 log W(a,b,n) − log W(a,b,2n).
- Wrapping law, exact as a formal series:
  - Δ_z = 2(b t^{an} + a t^{bn}) [sheets] + 2ab t^{4n} [tubes] − 2abn t^{4n+2} [lost boxes] + (decorations).
  - All coefficients below min(an, bn, 4n) are 0.
- Concrete values:
  - (3,3,5): t^15 = 12, t^20 = 18, t^22 = −90, zero below 15.
  - (3,4,7): t^21 = 8, t^28 = 30, t^30 = −168, zero below 21.
- Priors: zero below the minimum, 0.95; leading coefficients, 0.8; box coefficient, 0.65.
- Outcome table:
  - all hit → wrapping theorem D29.1 (tubes = vacuum-sector glueball winding, sheets = flux) confirmed in the exact model;
  - box misses → miscount of the non-embeddable classes;
  - leading term misses → the lift argument D28.1 is defective (serious).

## 2026-12-11 — Owner addendum: zero compensation in R_M = Z_n^{(0)M⁴}/Z_{Mn}^{(0)} — slice D30

**Predictions (before computing).**
- **D30.0 (Hadamard).** Complete compensation on all of ℂ is impossible, since Δ is not affine by D29. Deductive; no prior needed.
- **D30.4a.** Exact 3D ℤ₂ case, W(a,b,L) as a polynomial in t over F_p.
  - Prediction: gcd(W(a,b,n), W(a,b,2n)) = 1, i.e. no common zeros. All extensive factors (cosh^P, 2^L) compensate exactly; the "sector" zeros do not.
  - Prior 0.85.
  - If the gcd is nontrivial → structural compensation exists; factor it and determine the multiplicities.
- **D30.4b.** 2D U(1) complete zero-charge projection gives I₀^A and Δ ≡ 0, with all zeros compensated (deductive). The ℤ₂ projection Σ_{r even} has no common zeros between m and 2m (prior 0.8).
- **D29 outcome: CONFIRMED.**
  - (3,3,5): 12 / 18 / −90, zero below 15.
  - (3,4,7): 8 / 30 / −168, zero below 21.
  - Refuter extra predictions: 3x3x6 and 3x3x4 hit; code checked against brute force on 2x2x2.
  - Refuter D29: 0.85 / 0.85 / 0.8 / 0.85 / 0.92; corrections 1–5 applied.
  - The isotropic exact check is OFFEN.
- **D30 outcome.**
  - D30.4a CONFIRMED: even tori give gcd = 1, no compensation of sector zeros. Odd tori show frustration factors (1+t), (1+t²), compensated irregularly.
  - D30.4b CONFIRMED: 2D U(1) has no common zeros.
  - D30.0, D30.1, D30.2 derived; D30.3 is a correction to D28.8 (full centre projection needed).
  - Refuter D30 pending.
- **Refuter D30.**
  - D30.0: 0.80 (conditional on D29.1).
  - D30.1: prototype 0.85. ℤ₂ cosh zeros are not zeros of Z (corrected).
  - D30.4: numbers 0.92 (brute force + exact ℚ gcd). One-directional only; "odd tori" reading withdrawn; (1+t) is never a zero of Z.
  - D30.2: 0.82.
  - D30.3: prototype 0.75. OBL-FLUX-M with mixed twists is OFFEN.
  - H-WICK-UB(00): Vermutung 0.8.
  - All corrections applied; manuscript addendum D29–D30 written; graph 575 nodes / 80-row table.
- **Next probes:**
  - isotropic gcd(W(2,2,2)^8, W(4,4,4)) (4×4 slice, 2^16 states, degree 192);
  - isotropic D29.1 check at n ≥ 5;
  - Lean certification of the slab lemma (combinatorial core).

## 2026-12-11 — Isotropic compensation test (owner: sector decomposition 4156 + 3·4140 + 12·4080)
- **Method.** Tr T^L is computed as the sum over translation orbits, weighted by orbit size. This is exactly the sum over all 16 momentum sectors; no restriction to k = 0.
- **Burnside check.**
  - k = 0: (65536 + 3·256 + 12·16)/16 = 4156.
  - Order-2 k: 4140. Order-4 k: 4080.
- **Prediction D30.5 (isotropic, M = 2, D = 3).**
  - gcd(W(2,2,2), W(4,4,4)) = 1 over F_p, so there is no common zero and no compensation (prior 0.8).
  - Alternative: frustration-free tori with all sides even give no special factors. Prior for "W(4,4,4) squarefree": 0.85.
  - Outcome table:
    - nontrivial gcd with 8·ord = ord → isotropic structural compensation (surprise; pursue);
    - nontrivial gcd without that relation → partial, uncompensated;
    - gcd = 1 → D30.4 extends isotropically.
- **D31 (symbolic regression on exact 3×3 data, n = 3…8).**
  - Laws: c₀ = 12, c₄ = 72n, c₆ = 12n(n+5), c₈ = 360n², c₉ = 4n(n−1)(n+4). Each fitted on 2 values and hit on the held-out ones.
  - c₄ and c₆ derived; c₈ and c₉ partly derived (residuals OFFEN).
  - CTRL-Z2-OBLAN added.
- **D32 prediction (bilinear squares versus RP for OBL-UB).**
  - Setting: complex symmetric T(t). Holomorphic identity Z_{2n} = Σ_{x,y}(T^n)_{xy}². RP bound |Z_{2n}| ≤ Z_{n,n}(t, t̄) = Σ|T^n_{xy}|². R := Z_{n,n}/|Z_{2n}|.
  - Prediction: log R → 2·ab·κ(t) with κ > 0 (squared Petermann factor of the vacuum). log R/(ab) is roughly constant across slices 2×2…3×4 for n ≥ 4, and κ ∝ (Im t)² for small arg t. Prior 0.7.
  - Consequence if true: the RP/chessboard route yields OBL-UB only on |Im β| ≲ V_spatial^{−1/2}. This is a minimal obstruction structure; OBL-UB needs cancellations beyond RP.
  - Kill condition: log R stays O(1) as ab grows → the RP route suffices for OBL-UB (major).
- **D32 outcome: CONFIRMED.**
  - log R/(ab) → κ(t), independent of n; κ ≈ 1.9 (Im t)².
  - D32.2 (Gaussian Petermann factor) and D32.3 (Lidskii split, OBL-UB ⟸ OBL-UB-spec) derived.
  - Refuter D31/D32 pending.

### 2026-12-11 — Refuter D31/D32 processed
- D31: confirmed (0.95 for n=4…9). Held-out n=9 5/5 exact (refuter, prediction before run). Small-n deviations (n=3; n=5 c9) recorded; c4/c6 derivation downgraded to BEDINGT.
- D32.1: **KILL of the first version** (solver applied VK instead of a symmetric T). I confirmed this in the code. Fix: T=V^{1/2}KV^{1/2}; control Σ(Tⁿ)²=Tr T²ⁿ agrees to 10 digits. New κ (3×4, |t|=0.4): 1.78e-3/1.13e-2/1.49e-2/1.10e-3 at arg .1/.3/.6/1.0; n-independent; slice-convergent. Old values struck through.
- D32.2: 4D consequence → Vermutung. D32.3: split BEDINGT (holomorphy hypotheses), OBL-UB-spec at n₀ and Mn₀, BKW heuristic only.

### 2026-12-11 — D33–D35 (extended execution contract)
- D33: dense complex spectra (ym_spec_ns). Prediction (made before the comparison): ln K₀ ≈ ab·κ. Outcome: ln((K₀+K₁)/2) = 9κ to 4–5 digits → CONFIRMED. Weyl majorant loss extensive in n·ab (new; no prediction logged → EMPIRISCH only).
- D34: held-out n=17 (fits on n ≤ 16), 7/7 exact. Effective ℤ₃ band: 5 overdetermined coefficients hit. Spectral check: an arithmetic error in b₇ (½Σb₅² mis-evaluated by hand) was found by the spectrum and corrected via an exact script. Residual now O(t^{11–12}).
- D35: BKW dominance map; complex σ (power iteration ≤ 4×4); magnetic f_m sign oscillation. H-SIGMA open; 4×5 probe running (scratchpad/sig45.txt).
- **Outcome D30.5 (2026-12-11, 16:2x).** gcd = 1; both squarefree (deg 24 / 192). Controls W(±1) ≡ 2⁶⁶ mod p; palindromic. The mod-p result lifts to ℚ (monic, Gauss). → **CONFIRMED** (third outcome row: D30.4 extends isotropically). No compensation; R₂ has 24 zeros of order 8 and 192 poles.
- **Refuter D33–D35 processed.**
  - D33.2 relabelled as a consistency check.
  - D34.1 upgraded to BEWIESEN (Courant–Fischer argument).
  - D34.4: β₁₀–β₁₂ undetermined; spectral residual O(t¹⁰), not O(t^{11–12}).
  - **D35.2 momentum-0 σ KILLED** (p = ±1 dominates for Re t^b < 0; verified against the dense spectrum: 0.9356 vs 1.0410). Rescan running with all-momenta σ (sigma2).
  - D35.3 large-L bound → Hypothese. The e_z mislabel was fixed.
- D35.4 gap scan: uniform complex gap ≤ 0.29 on |t| ≤ 0.55 (3×3…4×4). σ rescan over all momenta: zero radii unchanged. 4×5: zero 0.614 > 4×4 0.609 → H-SIGMA supported (weak). H0 (r₀ → 0) not seen on 5 slices.

### 2026-12-11 — 4D SU(2) turn: D36–D38 (Non-Abelian Landscape directive)
- **RustedDuck.**
  - Kernels inspected: exact Bareiss `solve_exact_linear`, ExactRegression, TensorTrain, rank certificates.
  - The library build is queued behind another session's cargo run (one build at a time); no linking yet.
  - Haar, character and SNF code exists only in YM-001 solvers (ym_haar_exact, ym_ci_cert, ym_feshbach_cert, ym_transfer_rank).
- **D37 prediction (before the run).** ε(β) ≈ |β| for small β, so the certified KP radius should be ≈ ε* ≈ 0.006. Kill condition: the radius is noticeably smaller (the enclosure is too loose). Outcome: 0.00591 → **CONFIRMED**.
- **Angular-coverage gap.** The first map checked rays only. Corrected to 64 full sector boxes; the result is unchanged.
- **D37.1 prediction.** Haar vanishing (closed polymers, m ≥ 6) gains about 2× but stays < 1/(20e). Outcome: 0.01087 → **CONFIRMED**.
- **D36.** Route classification. The trivial and real-majorant routes are extensive. The polymer route suffices without a spectral gap.
- **D38.** Cohomological locality of 't Hooft twists over 𝔽₂. On D_KP, OBL-FLUX-E and OBL-FLUX-M (full, mixed form) follow from the same cluster bound. Scope: strong coupling only; physical β* OFFEN.
- **Incident.** A Python str.replace with an empty old-string corrupted the theory file. It was recovered exactly by splitting on the inserted string; marker counts were checked (each exactly 1). Backup: scratchpad/theory.bak_d37.
- Refuter D36/D37 running.
- **Refuter D36/D37/D37.1 processed.**
  - Verdicts: D37 confirmed 0.87; D37.1 confirmed 0.83; D36.2 confirmed; D36.1 BEDINGT, its structural part research.
  - Fixed: outward-rounded decimals (ε* ≥ 5.9289e-3 and ≥ 1.0918e-2; sample values); decay weight via w̃ = w·e^{b|X|}; b marked as not certified; n ≥ 3.
  - Fixed: the closed gas needs the cube instead of {p} in KP, so C = 72a (also in D38).
  - Fixed: the D37.1 disc is open; |X| ≥ 6 proved by hand; log C₁ → log 2; limsup condition; Δ > 0 only for small |y|.
  - No overclaiming found.
- **D39.**
  - Prediction (before the run): ‖f‖₆ ≈ 0.654|β| for SU(2), giving a radius of ≈ 0.0109/0.654 ≈ 0.0166. Kill condition: the quadrature and the analytic bound disagree.
  - Outcome: L⁶ quadrature map 0.01628 and analytic Minkowski bound 0.016285 agree → **CONFIRMED**.
  - SU(3): the moment 130/64 was derived exactly and confirmed by Weyl quadrature; certified radius 0.027087.
- **Refuter D38/D39 processed.**
  - Verdicts: D38 confirmed 0.80; D39 confirmed 0.85. The radii were reproduced exactly; the decimal check shows the grid edges are tight.
  - Fixed: F_e constant 72a in the closed gas; F_e/n² ≥ b − O(log n/n²); separate notation for the two Z(0,0); provenance "not searched"; Weyl quadrature marked as a cross-check only.
  - Open residual: re-read Finner 1992 Thm 2.1 in the primary source.

### 2026-12-11 — Exact Polymer Resummation (D40–D42)
- **D40 prediction (before the computation).** ζ_β = Σ d²r⁶ agrees with the direct Haar MC within 2σ. Kill condition: |z| > 3 at small β, where the MC is reliable.
  - Outcome: β = 1 / 1.5 / 2 give z = −1.86 / −1.09 / +1.00 (cube, 1.6·10⁷ samples each) → **CONFIRMED**.
  - Box (10 faces): z = −0.83 / 0.61 / 0.87.
  - At β = 3 and 6 the MC is too heavy-tailed to be informative.
- **Divergence.** BEWIESEN by Laplace concentration. Thresholds β₁ = 6.2368 (SU(2)) and 4.3665 (U(1)).
- **Obstruction via the FP majorant:** n copies of one polymer give |φ^T| = n!.
- **D41.** The junction multiplicities dominate from β ≈ 7.
- **Sources read in the primary.** D42: Ito–Seiler (MK/MKT group-blind; Kanazawa counterexample) → U(1) negative control. Fernández–Procacci criterion (3.2) and Penrose trees.
- **PNP-001 (read-only).** Syzygy compensation 1 = Σp_i + P as the template for the large-field/small-field decomposition.
- **Prove2Me.** External platform; used only locally as a sketch template, because uploading would be an external disclosure.
- **RustedDuck.** The build is still waiting for the other session's cargo run. Bareiss/ExactRegression are not needed for D40–D42, since the identities are closed-form and no fits are involved.
- **Own correction (before the refuter):** the D42.3 positivity claim was restricted to valence-3 links that form disjoint circles; trivalent networks can carry 6j signs.
- **Refuter D40–D42 processed.**
  - Verdicts: D40.0/1 confirmed 0.92; D40.2 confirmed 0.90; D40.3 confirmed 0.88 (with KP threshold ζ ≤ 1/e: β = 4.117 SU(2), 2.389 U(1)); D41 formulas confirmed 0.90, interpretation research; D42.4 bound confirmed.
  - **KILL D42.1 as written** (misquote of Ito–Seiler): MKT with r < 1 flows to weak coupling and has a transition. Only plain MK (r = 1) flows to strong coupling for SU(N) and U(1). Corrected.
  - **D42.2** downgraded to a methodological rule (research).
  - Restated: "w(A∪B) dominant" (relative to the Ursell term −ζ², 1.60 > 1.31 at β = 7) and "MK discards exactly" are now Vermutungen. The shared-face MC is marked as non-discriminating. The entropic overclaim is fixed. The small-field statement and H_start^it ⟸ L1..L4 are Vermutungen.
- **Owner remark (Ursell coefficient + asymptotics), checked.**
  - Ursell: (n−1)! for n copies. The theory text (n+1 copies → n!) was correct; the report wording was wrong. Added resummed form log(1+ζ) (D40.4).
  - Prediction before the run: ζ/β^{3/2} → 0.085277 and w/ζ² → 1.043162. Kill condition: deviations that do not shrink.
  - Outcome: 0.085338 and 1.04309 at β = 3000, monotone; fusion integral identical to 9 digits → **CONFIRMED** (D40.5, D41.2).
  - Own slip during the run: an index shift in the Miller recurrence was caught by the β = 10 control against the D40 table and corrected before any evaluation.
- **Refuter D40.4/D40.5/D41.2 processed.**
  - Mathematics confirmed: 0.93 / 0.90 / 0.90. The Amos bound holds numerically (largest ratio 0.99995). The values were reproduced independently.
  - Fixed: complex-β scope of log(1+ζ) (branch points at ζ = −1); D41.2 tagged BEDINGT; "independent elimination excluded" downgraded to "pair interaction does not vanish; convergence of the resummed expansion OFFEN" (prototype).
  - Refuter defect "FP (2.4) contains 1/n!" **rejected.** In the primary source, (2.4) has no prefactor; 1/n! is in (2.3). The FP citation in D40.3 stays.

## 2026-12-11 — RECON D43–D45 (directive "Certified Exact Tensor Blocking")

- **Predictions** (written before ym_trunc_cert ran; recorded here as they were noted in the session plan):
  - (P1) The owner bound is valid, with slack O(10).
  - (P2) K grows logarithmically in n, faster along β(n).
  - (P3) Complex β only works relative to Z(Re β).
- **Post-hoc** (linkmult, no prediction recorded before the run): the control C(2) = 51 was checked by hand (Catalan).
- **Results:**
  - P1 confirmed: factor 10–20.
  - P2 confirmed: K = 14→41 at fixed β = 2.5, K = 15→69 at one loop, for n = 2…10⁹.
  - P3: an analytic limitation (D43.3); the needed K is ~n⁴Δ/s when Δ(β) > 0.
  - D44 channel counts exact.
  - D45 lemma with g values; group-blind (U(1) g > 0).
- **Status:**
  - New registry nodes: RECON-D43-TRUNC (BEWIESEN), RECON-D44-HAARBLOCK (BEDINGT), RECON-D45-COMPGAP (BEWIESEN).
  - Prove2Me sketch written locally; nothing uploaded.
  - Obligations unchanged, all OFFEN.
- **RustedDuck tensor kernels:** not linked. The build is waiting for another session's cargo process (one-build rule); the D44 counts were done in standalone Rust.
- **Refuter D43–D45 processed.**
  - Confirmed: D43.1 0.95, D43.2 0.92, D44.1 counts and parity 0.93, D45 asymptotics 0.93.
  - KILL: tightness entry 6.55e−12 at β = 2.5, K = 20. It was f64 roundoff and contradicted the certified bound. main.rs now uses the direct tail sum; the corrected value is 9.2e−15.
  - KILL: D44.2 "no subexponential bond dimension". The projector network is a counterexample; the statement is withdrawn and narrowed to the time-cut interface (Satz 221, PROTOTYPE).
  - KILL: D43.3 "Δ = OBL-UB quantity". Δ is a zero-freeness quantity of OBL-ZF-B type.
  - Fixed:
    - "K ≤ 8" corrected to "K ≤ 12";
    - log(48/…) term added to the K formula;
    - orientation (index transposition, ε-signs);
    - D45 statement is now the correct per-channel error bound; downgraded to BEDINGT and described as a sufficient condition, not a cost.
  - Open probe: Z_abs/Z on 2⁴ at K = 2 (are A(α) signs present in 4D?).

## 2026-12-11 — D46–D47 (directive "Global Contraction and Junction Closure", then owner redirect to the ∧²/R criterion)

- **Prediction D46 (before selftest):** the pairing-surface formula matches the exact 2I quadrature to rounding; RP² gives −1.
  - Result: 11/11, max diff 1.5e−14. Confirmed.
- **Z_abs on 2⁴ at K = 2:** not computed.
  - Reason: the cycle space is too large, and Z_abs does not contract.
  - Then closed by owner decision as representation-dependent.
  - Not run: the negative-polymer search (search mode exists in the code, no run).
- **Prediction D47 (before ym_wedge):** the owner identity is exact; Maxwell with multiplicity lies far above the threshold.
  - Result: identity exact where R ≥ 1e−8; R ≥ 4.29e−2 for Maxwell. Confirmed.
- **Analytic finding:** the criterion is equivalent to ρ < 6.5e−5, i.e. χ²-mixing of the slice chain. The flux part is quantitative OBL-FLUX-E. A box n₀√σ ≳ 3.4 is required (EXTERN spectroscopy).
- **RustedDuck:** the lock is still held by another session's cargo test (pid 3403524). Not integrated yet.
- 2026-12-11 owner Doeblin bound recorded as D47.6: valid (e^-960 on 4^4); necessary ratio corrected 0.1068 -> 0.0898 (factor 2 in rho).
- **Refuter D46/D47 processed (no kill).**
  - Confirmed: D46 0.90, D47.1 0.88, D47.2 0.85, D47.3 0.85.
  - D47.4 and D47.5 graded prototype, then corrected:
    - the sufficient condition is now marked OFFEN;
    - box-size direction reversed ("at least 3.4/√σ");
    - Lüscher 1983 / Koller–van Baal 1988 cited, and Lüscher term marked as at the edge of its validity;
    - σn₀² ≳ 11.8;
    - M2 restricted to strong coupling;
    - "R separates" replaced by "the flux decomposition separates".
  - Open: check the triple-junction Ξ formula with ym_sign at λ = ½, σ = 1; the lattice search mode is unchecked.
- 2026-12-11 D47.7: owner budget rho=x+y+xy checked (needs d<=2log(1+rho); R<=2rho fails by 1.3e-8); y <=> Sum(1-Z[k]/Z[0])<=2.604e-4 = OBL-FLUX-M; OBL-RHO reclassified as reformulation; 3.4/sqrt(sigma) marked non-input.
- 2026-12-11 D48 BW: owner commutator computation reproduced; range limited (abelian embedding DF=0; Schwinger protection opposes y; zero-mode commutator QM = rigorous core, magnitude insufficient). Refuter pending.
- 2026-12-11 D48.5 holonomy rotor: arithmetic checked; rotor = Cartan-holonomy valley, I=L/g^2; U(1) has same rotor (group-blind, rejected); gaps (i) lower bound vs reduced model, (ii) uniform I_eff = OBL-FLUX-M, (iii) local-to-global (frustration / strong spatial mixing) OFFEN.
- 2026-12-11 D48.6 owner Maxwell rotor control checked: y->7 (g->0); y<=3.26e-5 only for g>~4.93; combined criterion rejects via photons for all g; mixed flux obligation kept.
- **Refuter D48 processed.**
  - Confirmed: D48.1 0.95, D48.2(a) 0.90 after a sign fix (A_z = +tE T₂), (b) 0.90.
  - (c): the direction holds; the flux-energy bullet is downgraded to heuristic (ℤ₂ flux at small L is tunnelling, not Coulomb).
  - D48.3: U(1) "continuous spectrum" KILLED. Corrected: compact zero modes give a discrete spectrum; the rejection is by magnitude O(g²). "Rigorous self-consistency" downgraded to a Born–Oppenheimer analogy.
  - D48.4 relabelled as an assessment.
  - D48.5: SU(2) rotor flux energy corrected to a tunnelling splitting.
  - Open probe: SU(2) value of κ (Lüscher–Münster), unverified.

## 2026-12-11 — D49 zero-mode commutator model (owner operator inequality)

- **Prediction (before ym_zeromode):**
  - The Airy controls are reproduced.
  - The gap bound from K is positive but small (< 1).
  - The x criterion needs g ≫ 1.
- **Result:**
  - ε_{1,0} = 2.33811 and ε_{2,0} = 4.08795 reproduced.
  - gap ≥ 0.1298.
  - τ ≳ 80, i.e. g ≳ 710.
  - All three predictions confirmed.
- Refuter pending.
- **Refuter D49 processed.**
  - Confirmed: D49.1 0.93. D49.2 graded prototype; now BEDINGT on an uncertified ε_{1,1} (margin 0.15).
  - KILL: "τ ≳ 80, g ≳ 710" (ln 3 multiplicity omitted). Corrected to τ ≳ 88, g ≳ 830; code fixed.
  - Tail now certified via Tr e^{−K} (≤ 1e−37 for τ ≥ 50).
  - λ₂ corrected to 4.38208, λ₅ to 4.53031. D49.4 wording narrowed.
  - Next probe: interval or Temple bound for ε_{1,1}.

## 2026-12-11 — D50 directive "Native Parallel Mathematical Acceleration"

- **Prediction:**
  - (i) No obligation is compute-bound.
  - (ii) A Temple bound for ε_{1,1} reaches > 3.213 with a large margin.
- **Result:**
  - (i) Confirmed: most solvers run < 1 s; the slow ones are a toy certificate, a probe and a visualisation. Host has no AVX-512 and no GPU.
  - (ii) Confirmed: ε_{1,1} ≥ 3.361167, margin 0.148.
- **Not implemented:** asm/SIMD/GPU kernels, because there is no hot path that limits an obligation.
- External repos: licences checked; references only.

## 2026-12-11 — RECON D51: Voraussetzungs-Audit T004/T020–T029/T062–T064/D47 gegen SU(2)-Wilson entlang β(a)
- **Vorhersage (vor dem Refuter):** Kein Satz hat verifizierte Voraussetzungen im Übergangsbereich. T020–T029 betreffen das Kettenmodell. T062–T064 sind räumlich, nicht über die Auflösung. Ein Schrittfehler ~g² ist nicht summierbar.
- **Ergebnis:** siehe D51 im Konsolidierungsdokument. Keine neue Verpflichtung; Zuordnung zu OBL-IR/D47.7.
- **Refuter (frischer Kontext):** bestätigt mit Korrekturen, Konfidenz 0,85.
  - T064-Sup-Norm-Widerlegung gilt nur für nicht-kompakte Spins (T064 §6).
  - Σc_k < ∞ nur hinreichend (T062 §7).
  - b hängt von β ab.
  - Die TV-Schranke ist auf Haar-Räumen leer.
  - D47 ist strikt stärker als die Lücke nur heuristisch.
  - Alles eingearbeitet.

## 2026-12-11 — RECON D52: Kirk v4, Piazza–Shen, Shen 2611, Ramanujan, Perelman
- **Vorhersage (vor dem Lesen von §6–8):**
  - P = 0,9, dass Kirk eine gruppenblinde Lücke an der Kreuzung hat.
  - P = 0,95, dass die übrigen Quellen nur starke Kopplung, 2D oder kein Gap betreffen.
- **Ergebnis:**
  - Kirk: Kompaktstufe gruppengenerisch (Lemma 6.20, Kor. 6.11) ⇒ U(1)-Widerspruch. Refuter bestätigt, Konfidenz 0,80, prima facie WIDERLEGT.
  - Übrige Quellen: wie vorhergesagt.
- **DO-NOT-RE-ATTACK:** Haar-Pivot-Minorisierung als Lückenmechanismus (gruppenblind).
- **Owner-Korrekturen (2026-12-11):**
  - Kirk zurückgestuft auf „Lücke identifiziert, Widerlegung BEDINGT“. Stütze: ω₀ = ½ − 3ϵ lässt dem U(1)-Rest O(u) Platz.
  - Gegenbeispiel Lücke ≠ Spur: BEWIESEN, nachgerechnet.
  - g²-Kompensation: D51.5. Telescoping ist ohne explizites h äquivalent zum Ziel. Der Übergangsbereich hat nur endlich viele Schritte. Restfrage = OBL-WINDOW-Überlappung.
- **Refuter zu D51.4/D51.5/D52.1:**
  - Gegenbeispiel bestätigt (0,95; numpy-Probe).
  - D51.5 korrigiert: (A) ist die offene 4D-Gitterlücke bei festem β. Zuordnung jetzt OBL-IR statt OBL-WINDOW (T038).
  - Kirk-Stütze abgeschwächt: Großfeldnorm (46) ungeprüft.
  - Eingearbeitet.

## 2026-12-11 — RECON D53: ∧²-Hamilton-Zertifikat, Prozessorverifikation, eigene Werkzeuge
- **Vorhersage (P = 0,85):** Das ∧²-Zertifikat ist korrekt, scheitert aber an der Extensivität (A, B ~ Volumen, Lücke O(1)). Generische untere Lückenzertifikate sind nicht uniform.
- **Ergebnis:**
  - D53.1–D53.5.
  - Zusätzlich gefunden: Xu et al. 2606.03836, Bulk-Lücke unentscheidbar; generischer Weg ausgeschlossen.
- **Refuter D53:**
  - Rao-Zusammenfassung war falsch (killed). Seine ∧²-Hierarchie gibt n-unabhängige Schranken (XY: 2h − dJ). Korrigiert.
  - Extensivitätsaussage abgeschwächt auf „exakte lokale Zertifikate nötig“.
  - Unentscheidbarkeit enger gefasst.
  - Neue Einordnung (Vermutung): Raos Uniformität ist ein Störungsregime, YM-Analogon = starke Kopplung.

## 2026-12-11 — RECON D54: Ozawa-Typ-Zertifikate (Owner)
- **Vorhersage (P = 0,8):** Die Identitäten sind korrekt. Der Ozawa-Ansatz trifft aber dieselbe Extensivitäts-/Kernlücke wie D53.
- **Ergebnis:**
  - D54.1–D54.4 bestätigt (Rust-Probe solver/ym_ozawa_casimir.rs).
  - Übertragung scheitert an (i) Darstellung ≠ Elementfamilie und (ii) unbekanntem extensivem Kern.
- Refuter D54: D54.1/.2/.4 bestätigt (0,93–0,97). D54.3 umformuliert: Mackey-Imprimitivität; Nicht-FF-Lückenbeweise per Störung/Stabilität; „führt naheliegend auf“ statt „verlangt“. Eingearbeitet.

## 2026-12-11 — RECON D55: T060-Unterraumversion und Trunkierungs-Lückenvergleich (Owner)
- **Vorhersage (P = 0,8):** Die Herleitung ist im Kern korrekt. Sie fällt aber unter den U(1)-Ausschluss von T060 §5, ist also nur eine Reduktion ohne Uniformität.
- **Ergebnis:**
  - Owner-Nenner über die Schärfung J_e/2 reproduziert (D55.1).
  - Unterraumversion per Sylvester (D55.2).
  - Reichweite D55.4.
- Refuter D55: D55.1 = T060 C3 (nicht neu); D55.2 bestätigt (0,88); D55.3 Owner-Form nicht hergeleitet, korrekte schwächere Form (1−ε²)Δ_trunc − ‖V‖ε bewiesen; U(1)-Ausschluss gilt (Eingabe iv ergänzt). Eingearbeitet.

## 2026-12-11 — RECON D56: integrale Quaternionenform (Owner)
- **Vorhersage (P = 0,85):** Die Identitäten stimmen. Integralität liefert aber keine Lückengröße (D54.4), und U(1) hat dieselbe integrale Struktur.
- **Ergebnis:** D56.1–D56.3.
- Refuter D56: D56.1 bestätigt (0,95). D56.2(ii) korrigiert (Schranke (2dH)^{-d(d-1)}, rationales Büschel, Einheiten 8uv·am); Schluss bleibt. U(1)-Kontrolle auf volumenuniforme f(d,H) eingeschränkt. Eingearbeitet.

## 2026-12-11 — RECON D57 (kurz): kein exakter polynomialer Krylov-Abschluss (Owner)
- **Behauptung:** deg(H^k f) = deg f + 4k für f ≠ 0 im periodischen Gitter (L ≥ 2). Damit gibt es keinen endlichen, exakten polynomialen Krylov-Abschluss des untrunkierten H.
- **Beweisskizze (Claude):**
  - C erhält die Grade je Link.
  - W_p hebt den harmonischen Grad seiner vier Links um je 1. Die Top-Komponente ist ungleich 0 (Kopplung ℓ ⊗ 1 ⊃ ℓ+1).
  - Verschiedene Plaketten heben verschiedene Linkmengen. Ihre Top-Komponenten liegen in verschiedenen Multigrad-Sektoren und können sich nicht aufheben.
- **Status:** plausibel BEWIESEN (Skizze), nicht refutiert.
- **Folge:** Trunkierung (D55) ist notwendig. Keine Lückenaussage, daher kein U(1)-Test nötig.

## 2026-12-11 — RECON D58: Kommutator-Interferenzmoment η (Owner) — besteht den U(1)-Test
- **Vorhersage (P = 0,7):** Die Charakterschranke stimmt, weil die Zerlegung d = 2p + 3q trägt. Der offene Teil ist die Skala, denn η_link ~ g⁴.
- **Ergebnis:**
  - D58.1–D58.3 BEWIESEN, Rust-Probe.
  - D58.4: U(1)-Test bestanden.
  - D58.5: offen sind die Block-Skala und die Ankopplung an T181.
- Refuter D58: D58.1–3 bestätigt (0,92–0,95). „Verschärfung“ widerlegt: Verallgemeinerung mit schwächerer Konstante (1−3ε/8 vs 1−¾ε). „Erster U(1)-fester Kandidat“ korrigiert, da T181-Haar-Kriterium ihn auch besteht. Basispunkt-Bedingung ergänzt. Eingearbeitet.

## 2026-12-12 — RECON D59: η für unabhängige Holonomien (Owner)
- Vorhersage: Formel stimmt (Achsenmittel 2/3, 8/15). Ergebnis: bestätigt von Hand + MC (η = 0,66669 Haar); D58-Schranke im Haar-Fall verlustbehaftet (2/3 vs exakt 1/4). Offen: Orientierungsentkopplung (Teil von OBL-IR).
- D59-Nachtrag (Owner): η ≥ (8/15)(q_A+q_B−1) bei bedingt gleichverteilter relativer Achse, ohne Unabhängigkeit; nachgerechnet. Offen: Achsen-Entkopplung aus der Dynamik.

## D60 — Strategy reset (owner, 2026-12-12)

The owner stated that D51–D59 improved ways of detecting the gap, not why it exists. The new filter is:
- no equivalent reformulations;
- no instruments without proven information gain;
- no finite experiment without a statement about the limit;
- combine results only if they yield a constant uniform in a and L.

Recorded placement: "uniform in a" splits into (B) and (A).
- (B) RG flow from a→0 down to one fixed β₀. This needs a summable step error O(g⁴) or O(a²). Bałaban's UV stability is EXTERN; the mass gap is not contained in it.
- (A) Volume-uniform gap at that fixed β₀.

In (A), a-uniformity has disappeared and only L remains. That is the only place where a finite computation can carry a limit statement, through a finite-size mixing criterion (YM-T009 Prop 2.1 type: q<1 on a finite block ⇒ infinite volume). YM-T009 Prop 4.4 places the known obstruction only along β(a)→∞, not at fixed β.

Open for (A):
- gauge-invariant block variables (YM-T009 §5);
- a criterion that actually reaches 4D SU(2) at intermediate β (not known in the literature).

U(1) test: a computed q would discriminate by itself, because the Coulomb phase gives q≥1. Status: all five obligations remain OFFEN. No new D-entry for reformulations.

## D59.1 — Axis-condition correction (owner, 2026-12-12)
- **Prediction:** the owner's counterexample holds and the D59 sentence "E[1−t²|α,β] ≥ c suffices" is false. The conditional-uniform bound (8/15)(q_A+q_B−1) survives.
- **Check (by hand):**
  - α = β = π/2 with perpendicular axes gives X = 1, C = −I, η = 0, while E[1−t²] = 1.
  - Exact split: η = 4E[p t²(1−t²)] + 4E[p(1−p)(1−t²)²].
  - Dark set = abelian (p(1−t²) = 0) ∪ central (p = 1, t = 0).
- **Outcome:** as predicted. The sentence is struck through in the consolidated file, and D59.1 has been added. No numerics needed, because the identity is algebraic (D58 already numerically verified I = 4X(1−X)).

## D61 — Spectroscopy question: "empty vs. invisible" (owner, 2026-12-12)
- **Prediction:**
  - (i) The trace-anomaly channel Θ fails the U(1) test.
  - (ii) Finitely many sum rules give only power-law weight bounds, never a gap.
  - (iii) Universal probes (full T^{μν}, thermodynamics) pass the U(1) test.
- **Derivation (by hand):**
  - (i) Maxwell is conformal and Θ = T^μ_μ ≡ 0 in flat space, so the detector is dark even though the spectrum is gapless. On the lattice this holds only in the continuum: irrelevant operators give O(a^k).
  - (ii) For ρ ≥ 0, ∫_0^δ ρ ≤ δ^k ∫ρ s^{−k}. Further, supp ρ ⊂ [m², ∞) ⇔ limsup_k (∫ρ s^{−k})^{1/k} ≤ 1/m². A gap therefore needs infinitely many inverse moments (= exponential decay of the correlator). The low-energy theorem Π_Θ(0) ∝ ⟨Θ⟩ supplies k = 1 only, and the condensate carries a renormalon/a^{−4} subtraction.
  - (iii) The spin-2 part of ⟨TT⟩ ∝ c_T is > 0 for every nontrivial unitary CFT (EXTERN, standard), and Maxwell is visible. The pressure of Maxwell is ∝ T⁴ versus e^{−m/T} for a gapped spectrum.
- **Thermodynamic lemma (BEWIESEN, elementary):**
  - Let p_L(T) := (T/L³) log tr e^{−(H_L−E₀)/T}.
  - If p_L(T) ≤ C e^{−m/T} for all L and T ≤ T₀, then E₁(L) − E₀(L) ≥ m for all L.
  - Proof: log(1+x) ≥ x/2 on [0,1] gives E₁ − E₀ ≥ m − T log(2CL³/T), and the right side → m as T → 0 at fixed L.
  - The L→∞-first order (infinite-volume pressure) is insufficient in general, since a single excitation is O(1/V). The hypothesis is therefore again the uniform inequality, in thermodynamic form.
- **Outcome:**
  - The Θ channel alone is DO-NOT-USE as a gap criterion (fails U(1)).
  - Admissible channels: full T^{μν} (spin-2) and thermodynamics.
  - No new uniform constant; all five obligations remain OFFEN.
  - The owner's literature list (THz 2024, 2D spectroscopy 2019, Narison 1984, Meyer 2010, Karateev 2022, Athenodorou–Teper 2021) is EXTERN, not read here.

## D62 — Decoupling / medium removal (owner, 2026-12-12)

### Prediction
- Decoupling gives a homotopy from a theory with a proven gap to pure YM.
- The U(1) test puts all non-abelian content into the uniformity of the gap as the medium parameter → 0. No new constant comes for free.

### Analysis (by hand)

**Plasma example.**
- ω² = c²k² + ω_p² is the Anderson–Higgs mechanism. The medium gives U(1) a gap too, with m ∝ e·v (or ω_p).
- The medium is removed as v → 0 or ω_p → 0. For U(1), m → 0.

**Heavy quarks, M → ∞ (Appelquist–Carazzone perturbative, ALPHA nonperturbative).** EXTERN: Nature 2026 not read; ALPHA decoupling papers known only from memory.
- This transfers properties from QCD to pure YM, with corrections O(1/M²).
- Heavy quarks do not create a gap, so the starting point is not easier than pure YM. The route is useless as a proof direction.

**Higgs medium (fundamental SU(2) Higgs, hopping κ).**
- Known results, EXTERN from memory and unchecked:
  - Osterwalder–Seiler 1978: convergent cluster expansion and exponential clustering in the Higgs region.
  - Fradkin–Shenker: no phase boundary between the Higgs and confinement regions at finite β.
- The endpoint with a gap is therefore known on the lattice at finite β.

**Missing piece.**
- One needs a gap uniform along the path κ → 0 at β → ∞. That is the continuum corner (pure gauge, weak coupling), where the cluster expansion does not converge.
- U(1) (abelian Higgs) passes step 1 and fails here. All non-abelian content sits in this uniformity, which is OBL-IR with an extra parameter.
- Analyticity of the free energy (Fradkin–Shenker) does not by itself imply a nonclosing gap; there is no theorem for that.

### Outcome
- The prediction holds.
- Decoupling is a valid organising picture: starting point Higgs region, endpoint pure YM.
- It gives no constant that is uniform in (a, L, κ). The five obligations remain OFFEN.
- DO-NOT-RE-ATTACK: the heavy-quark direction (no gapped starting point).

## D63 — Cross-disciplinary mechanisms, understood on their own terms (owner, 2026-12-12)

The question for each mechanism: what produces the lower bound, and what makes it independent of system size?

Sources are from memory and EXTERN unless stated otherwise: Simon 1983 (Ann. Phys. 146), Maz'ya–Shubin 2005 (Annals 162), Kovrijkine 2001, Figotin–Kuchment 1996, Singer 1981, Dell'Antonio–Zwanziger 1991, Lüscher 1983, Feynman 1981.

### Waveguide
- The Dirichlet Laplacian on R×(0,b) separates: −∂_z² ⊗ I + I ⊗ (−Δ_⊥).
- The gap is π²/b², which comes from the Poincaré inequality on the compact cross-section.
- It is independent of the length because the gap of a sum of commuting pieces is the minimum of the gaps.
- YM analogue at constant width: the Casimir gap on the compact group G per link, which is strong coupling. It is group-blind, since U(1) is gapped there too.

### Variable-width waveguide (narrowing channels)
- Example: Simon, V = x²y². Along the channel the transverse width shrinks like 1/|x|, so the transverse ground energy grows like |x|.
- Hence H ≥ −∂_x² + |x|, giving discrete spectrum although the classical spectrum is continuous.
- YM analogue: the classical zero valleys (constant commuting fields) are closed off by the quartic commutator term |[A,A]|². This is Lüscher/van Baal small volume.
- It passes the U(1) test: abelian theory has no commutator term, so the channels stay open and free.
- Limitation: in small volume this gives E₁ ~ g(L)^{2/3}/L, so it is not uniform in L. Uniformity needs L ~ 1/Λ, which is again (A).

### Orbit-space geometry (same mechanism, global form)
- O'Neill: K_base = K_total + ¾|[X,Y]^V|², so the quotient G^E/G^V gains curvature from commutators.
- For U(1) the horizontal distribution is integrable, so the extra term is 0.
- Bakry–Émery: Ric + Hess V ≥ K gives a dimension-free Poincaré/LSI constant. This is the size independence.
- Shen–Zhu–Zhu use exactly this on G^E (strong coupling).
- Open: whether the O'Neill term (O(1) in lattice units) beats −β·Hess S on the quotient uniformly. That is not plausible at large β pointwise, since large-field regions are nonconvex.

### Maz'ya–Shubin / Logvinenko–Sereda–Kovrijkine
- These are local-to-global criteria with constants independent of domain size: cubes of fixed size r, a capacity condition or thickness.
- But they work in configuration space R^n with constants depending on n. For field theory n ∝ L³.
- So there is no direct transfer. Structurally they are the Schrödinger counterpart of Dobrushin–Shlosman finite-size criteria (T009 Prop 2.1).

### Photonic and acoustic gaps (Figotin–Kuchment, local resonances)
- High contrast decouples the cells, which gives a gap; the gap persists by perturbation.
- YM analogue: strong coupling. Group-blind, so it fails the U(1) test as a continuum argument.

### LEP invisible width
- Total width (lineshape) minus visible width gives the invisible part. This is sum-rule completeness (D61), whose total is the thermodynamics/trace.

### CMB nine channels and FRB (plasma vs. photon mass)
- Contributions are separated by different scaling laws.
- YM analogue: separating cutoff artefacts O(a^k) from the mass O(a⁰), i.e. Symanzik/RG. That is part (B).

### Infrared, UV lines, interferometry
- These read response functions, missing spectral windows, and long-distance correlations. That is clustering, the same as D61.

### Outcome
- The only genuinely nonabelian, U(1)-passing mechanism is the narrowing channel (commutator confinement of the flat directions) and its global form, the O'Neill curvature of orbit space. It is known, as the Feynman/Singer/Lüscher/Simon line.
- Its known gap: uniform only in small volume. The large-volume uniformity remains (A).
- No new constant; the five obligations remain OFFEN.

## D63.1 — Maz'ya–Shubin read in the original (arXiv math/0305278v3, Annals 162 (2005))

Status: ZITAT (primary source read).

**Theorem 2.9 (strict positivity).** Let H = −Δ + V with V ≥ 0 a measure on Ω ⊂ R^n, Dirichlet on ∂Ω. Then inf σ(H) > 0 if and only if there exist d > 0, κ > 0 and γ ∈ (0,1) such that for every cell G_d of size d:

  d^{−n} · inf_{F negligible} V(G_d \ F) ≥ κ.

Here F is negligible if cap(F) ≤ γ·cap(G_d), where cap is the Wiener capacity. γ may be chosen arbitrarily in (0,1); this is Gelfand's 1953 question, answered in the paper.

**Mechanism.** Lemma 4.1/4.2 give a local dichotomy for u in each cell. Set M_τ = {|u| > τ}.
- (a) The complement of M_τ has non-negligible capacity. Then u "vanishes" on a fat set, and capacity-Poincaré gives gradient cost ≥ (γ/(C₂ d²))·‖u‖².
- (b) The complement of M_τ is negligible. Then u is large on almost the whole cell, and the potential cost is ≥ (κ/C₂)·‖u‖².
- Summing over a tiling (multiplicity 1) gives a global bound, with a constant independent of the size of Ω.

**Waveguide.** This is the special case V = 0 (Remark 2.10): −Δ_Dirichlet > 0 if and only if every cell of size d meets the walls in capacity ≥ γ·cap(cell). This holds for a channel of width b < d.

**Capacity, not volume.** A zero set of V may have large volume as long as it has small capacity (thin channels, n ≥ 3). In n = 1 the integral alone suffices (Molchanov); for n ≥ 2 it does not.

**Dimension dependence.**
- Constants as written in the paper: λ⁻¹ ≤ N·C₂(G)·d²·max{1/γ, d^{n−2}/κ}, with C₂ = max{C(G)|G|/cap(G), 4|G|} and C(G) = 2C₁(G)(1+4A(G)).
- C₁ comes from an inversion extension onto B_{3d}.
- My estimate (not stated in the paper): |G|/cap(G) and C₁ grow super-exponentially in n.
- The bound is therefore uniform in the size of the domain but not in the dimension.

## D64 — Vacuum correlations, mass production, structured light (owner, 2026-12-12)

No YM inequality is derived here, as the owner directed. The mechanisms are understood on their own terms. None of the primary sources were read by me; they are EXTERN. The mechanisms below are standard theory.

### (1) Separating vacuum fluctuations from source radiation
- The Wightman function splits as ⟨E(x)E(y)⟩ = ½⟨{E,E}⟩ + ½⟨[E,E]⟩.
- The commutator is the causal response (retarded Green function). It is state-independent and vanishes outside the light cone.
- The anticommutator carries the state (the vacuum). The relative phase between response and fluctuation is 90° (Re/Im, Kramers–Kronig).
- In vacuum both are fixed by the same spectral measure ρ (FDT at T = 0).
- Outside the light cone only the vacuum part survives, which is what the 2022 experiment measures. Its spatial decay is ~e^{−m r} for a massive field and a power law for a massless one.
- Gap ⇒ exponential spacelike clustering (Fredenhagen 1985, CMP 97; EXTERN from memory). The converse does not hold in general.

### (2) γγ → e⁺e⁻, ττ, WW
- The threshold √s ≥ 2m comes from a mass that already exists in the theory. The interaction does not create the mass; it converts energy into particles that are already massive.
- The proven case of mass created dynamically from massless constituents in structureless, unbounded space is the 2D Gross–Neveu model at large N (Kopper–Magnen–Rivasseau, CMP 1995; EXTERN from memory). It is asymptotically free, like YM.

### (3) Waveguide, structured light (Giovannini 2015), photon BEC (Klaers 2010)
- One mechanism: ω² = c²k_z² + c²k_⊥². Frozen transverse momentum acts as rest mass m = ħk_⊥/c. This is the Kaluza–Klein mechanism.
- It needs external structure: a boundary, a cavity, or a beam profile.

### (4) Other mechanisms
- Photonic graphene: merging two Dirac points opens a gap. This is a topological transition and needs a lattice.
- Vacuum Rabi splitting: avoided crossing.
- Photon blockade: anharmonicity from a nonlinear medium.
- Dynamical Casimir effect: parametric pair creation by a time-dependent boundary.

### Outcome
- In every experiment listed, the gap or mass comes from external structure or from mass already present.
- Gross–Neveu (2D) is the known proven exception without external structure.
- The five obligations remain OFFEN.

## D65 — NASA and astrophysical sources (owner, 2026-12-12)

The primary sources were not read by me; they are EXTERN.

The classification from D64 continues to hold: every item either measures a mass, presupposes one, or takes it from external structure.

### Each source in turn

- **Haisch–Rueda (NASW-5050).**
  - This is stochastic electrodynamics: a charged oscillator with a presupposed resonance/cutoff is coupled to the zero-point field.
  - The mass comes out as a cutoff-dependent integral over the ZPF spectrum, so the resonance is an input.
  - It is not accepted physics. Millis 2005 is consistent with that assessment, per the owner.

- **Photon-mass bounds (Pioneer 10, Juno).**
  - Proca theory: the static field decays like a Yukawa potential, e^{−mr}/r, so the mass is read off a spatial decay length.
  - The same principle underlies the lattice determination of glueball masses (decay of Euclidean correlators) and the gap ⇔ clustering relation of D64.
  - Nothing new for a proof.

- **Fermi dispersion bounds.**
  - These test deviations of ω(k) at large k (Lorentz violation).
  - The gap concerns k → 0, so these bounds are irrelevant here.

- **Cold Atom Lab bubbles.**
  - The collective modes are discrete because of the compact shell geometry (gap ~ 1/R) set by the external trap.
  - This is the D64 class "external structure".

- **Casimir.**
  - Boundary dependence of the vacuum energy; again boundaries.

- **Cosmological phase transitions and GW from confinement (Huber–Phipps–Reichert 2026), glueball dark matter.**
  - These presuppose confinement and the glueball mass as input.
  - Remark (EXTERN, Svetitsky–Yaffe and the lattice literature): the SU(2) deconfinement transition is second order (3D Ising class). There is therefore no first-order bubble GW signal for SU(2). First order holds for N ≥ 3.

### Owner's point, recorded as correct

- A resonance is a peak in one channel; a gap is a property of the support of all spectral measures.
- This is consistent with D61: one needs universal channels (T^{μν}, thermodynamics) or the infimum over all local operators.

### Outcome

- No new mechanism. The five obligations remain OFFEN.

## D66 — Effective mass from correlations (owner, 2026-12-12)

The setting is a connected Euclidean correlator C_O(t) = ∫ e^{−Et} dρ_O(E), with ρ_O ≥ 0.

### Statements checked (all BEWIESEN, elementary)
- m_eff(t) = −(ln C_O)' = ⟨E⟩_t.
- m_eff' = −Var_t(E) ≤ 0, so m_eff is monotonically decreasing.
- lim_{t→∞} m_eff(t) = inf supp ρ_O.
- For a cyclic family, supp ρ_{a+b} ⊂ supp ρ_a ∪ supp ρ_b. Therefore inf_O inf supp ρ_O = inf σ(H|Ω⊥). Observables with ρ_O = 0 drop out automatically (inf ∅ = ∞).

### Direction of the inequality (decisive)
- Monotonicity gives m_eff(t) ≥ inf supp ρ_O for every finite t. A finite measurement or simulation therefore yields only **upper** bounds on the channel gap. This includes the lattice plateaus of Athenodorou–Teper (EXTERN, values not checked).
- A lower bound is impossible from data on [0,T]. Adding ε·δ_{E=η} with η → 0 changes C on [0,T] by at most ε, yet sends inf supp to η.
- So a lower bound needs an a priori operator statement (H ≥ m on Ω⊥). This matches D61 and the uniformity gate.

### Outcome
- The owner's interface is correct as stated.
- It confirms that measurement and numerics work in the wrong direction of the inequality for Clay.
- The five obligations remain OFFEN.

## D67 — Purity bootstrap (owner, 2026-12-12)

Sources:
- Grover, arXiv 2611.07400. Read in the original, §II and §III incl. "General dimensions" → ZITAT.
- Lu, arXiv 2611.11049. Loaded; only the header was looked at.
- OpenAI original. Not read → EXTERN.

### Theorem (Grover §III.d, ZITAT)
- Setting: d spatial dimensions, with a Hermitian spatial transfer representation in every spatial direction that is independent of the length along that direction.
- Define a = 2^{d+1} − 1 and Q(L,β) = Z(2L, 2β) / Z(L, β)^{2^{d+1}}.
- Statement: Q(L₀, β₀) ≥ 1 − 1/(2a²) ⇒ Δ_ℓ > log 2/β₀ for every even ℓ ≥ L₀.
- For d = 3: a = 15, so the threshold is 1 − 1/450.
- Mechanism: a purity is a sum of squared weights. The squaring inequality u' ≤ a²u² is iterated over doublings in all d+1 directions. This is a finite condition with a statement for all larger volumes, which is exactly the type the owner's gate requires.

### Fit to YM (part A)
- On the 4D Euclidean lattice with the Wilson action, reflection positivity holds in every lattice direction, so there is a positive transfer matrix in every direction (Osterwalder–Seiler, Lüscher 1977; EXTERN).
- Z on the L³×N torus equals tr T^N on the gauge-invariant space.
- The space–time rotation used in the proof is literally the hypercubic symmetry of the lattice.
- U(1) test: built in. Coulomb photons make the conclusion false, so the finite condition cannot hold.
- The theorem yields a gap uniform in L at fixed coupling β_g. That is part (A) and does not give uniformity in a.
- The near-degeneracy extension (symmetry twists, §IV) is relevant for centre/flux sectors. It was not checked here.

### Feasibility (my rough estimate, heuristic, not computed)
- Estimate used: 1 − Q ≈ 16·c·L³e^{−mL} (with N = L), plus torelons e^{−σLN}.
- SU(2), β_g = 2.4 (am ≈ 0.95, a²σ ≈ 0.07; EXTERN values): requires L₀ ≈ 20–22, i.e. a large lattice of about 44⁴.
- β_g = 2.0 (strong-coupling side): L₀ ≈ 10.
- The required certification is a ratio of partition functions on lattices of size ~20⁴–44⁴ to relative precision ~2·10⁻³, with rigorous error bounds.
- At β_g = 0, Q = 1 exactly, so the condition holds near strong coupling. There, though, a gap is already known from the cluster expansion.

### Outcome
- This is the first tool found in this research that converts a finite computation into a volume-uniform gap at fixed coupling, i.e. the (A) form.
- Open: rigorous enclosure of Z ratios for continuous group integrals at intermediate β_g (no known method beyond expansion regions); the matching with (B).
- "T210" (owner's reference) was not found by grep under theory/ and protocol/. The comparison with it remains unchecked.
- The five obligations remain OFFEN.

## D67.1 — Owner purity bound (2026-12-12)

**Bound — BEWIESEN, checked.**
- Statement: Δ ≥ (1/β)·ln(P/(1−P)), where P = Z(2β)/Z(β)².
- Proof steps:
  - P ≤ p₀, because Σp_i² ≤ max_i p_i.
  - p₁ ≤ 1 − p₀ ≤ 1 − P.
- The bound is nontrivial only for P > ½.
- It is identical to the Gibbs-weight step in Grover §II, written there as Δ ≥ β⁻¹ log((1−u)/u).
- The table values ln 9, ln 19, ln 99, ln 999, ln 9999 are correct.

**Product counterexample — BEWIESEN.**
- With fixed β and N independent two-level systems, P_N → 0 while Δ = m.
- The bootstrap gets around this through coupled scaling β_j = 2^j β₀, L_j = 2^j L₀:
  - u_j decays doubly exponentially, ~2^{−2^j};
  - the volume grows only as 2^{dj}.
- For the product: P ≈ exp(−N e^{−βm}) → 1 when β ∝ L.

**Outcome.**
- Of the owner's list, the item "coupled spacetime bootstrap" is already the solution of the extensivity problem.
- The open point is unchanged from D67: certifying Q at a single (L₀, β₀).

## D68 — Final consolidation (owner task, 2026-12-12)

- **Prediction:** a complete proof is not reachable. The consolidation reduces the gap to the bootstrap initialization. This initialization is the ledger's H_start^it.
- **Document:** theory/YM-FINAL-CONSOLIDATION-2026-12-12.md.
- **Lean:** formal/YM001/SpectralCertificate.lean — 15 lemmas, no sorry. Axioms: propext, Classical.choice, Quot.sound. Build takes ~2 min.

### Key findings
1. Δ_2(b) = 16 log Z(b) − log Z(2b) = −log Q(b).
   - T200/Satz 219 ("T210") and the purity bootstrap control the same quantity.
   - Thresholds: 1/512 versus ln(450/449).
   - Both recursions are instances of `squaring_iterate`.
2. General-D doubling step: own derivation by hand, agreeing with Grover §III.d. The constant is a = 2^D − 1.
3. Residual obligation: H_start^it, unchanged.
   - Of the five obligations, the other four are routes to H_start^it.
   - Nothing is reclassified.
- **Refuter (2026-12-12):** C1 0.88, C2 0.93, C3 0.92, C5 0.95 confirmed; C4 prototype 0.60 (Outcome over-claim, m_*, threshold) — corrected in consolidation §8/§12.


### D69 — Certified 4D partition-function bootstrap; Rényi/Jarzynski (2026-12-12)

**Prediction (written before the run).**
- Hoeffding certificate: β_max ∝ n⁻²; at n=4, about 8.7·10⁻⁵.
- The reference point n=4, β=1/12000 lies inside 1/450.
- Jarzynski bounds are area-extensive.

**Results.**
- Predictions confirmed; see consolidation §10–§11.
- Not predicted: 0.002048 > 1/512 and > δ_2 = 2.020·10⁻³. The owner's reference point is therefore only inside the Grover route, whose 4D readout is OFFEN.
- Rust: `solver/ym_d4_strong_cert/main.rs`, sha256 714600e3740a5152…
- Lean: `formal/YM001/D4Bootstrap.lean`. Exit 0, no sorry, axioms {propext, Classical.choice, Quot.sound}.

**Status.**
- (A) at deep strong coupling: BEWIESEN.
- H_start^it: OFFEN. Deficit is a factor ~10⁹–10¹² at β ≈ 2.4, n ≈ 20.
- Rényi/Jarzynski: exact, but no information gain for the residual. DO-NOT-RE-ATTACK unless a cancellation-aware bound is available.

**Obligations.** H_start^it, OBL-AN, OBL-UB, OBL-FLUX-E and OBL-FLUX-M remain OFFEN (consolidation §9; ~~OBL-IR~~ was a loose name for H_start^it).

### D70 — Cross-disciplinary prior art for the start inequality (2026-12-12)

**Owner directive:** research before new development (memory feedback_ym001_research_before_build_2026-12-12.md).

**Prediction (written before reading).**
- The KZ bounds are infinite-volume and floating-point.
- A joint SDP for u_n − u_{2n} gains nothing for n > L_max.

**Results.**
- Confirmed from the primary sources: KZ 2404.16925 ("local region of the infinite lattice", MOSEK, convergence "non-conclusive") and Guo 2502.14421 (aℤ^d, precision 10⁻⁵).
- No-go §13.2 BEWIESEN: for n > L_max the torus and infinite-volume expectation vectors lie in the same feasible set, and the joint set is a product. Hence sup(u_n − u_{2n}) = width.
- Deficit: about 10⁷ (width ~6·10⁻⁴ against the required 6·10⁻¹¹ at n = 20).
- CGW 2006.15933 (φ⁴₃): its uniformity in the cutoff comes from a model parameter (well depth), not from the trajectory. It transfers only to (A) + OBL-UB.
- Torus/Polyakov bootstrap: no prior art found.

**DO-NOT-RE-ATTACK:** plaquette bounds at finite L_max on the infinite lattice used as a D_4 certificate.

**OFFEN:**
- Polyakov/torus bootstrap with L_max ≳ 2n and dual certification.
- 2612.00849 (Misumi) read: the gap is proven at **fixed N**, g₀→0, with 't Hooft twist on ℝ²×T². It is not uniform in N (the author says so himself); the mathematics is AI-assisted, so EXTERN.
- Candidate: purity bootstrap with a twisted start box (§13.6). OFFEN; no prior art.

### D71 — Owner data check: COBE/FIRAS mode purity, MIT two-level purity, ground-state probability (2026-12-12)

**Prediction.**
- The owner's numbers reproduce.
- Every per-mode readout lies below hν/k.
- The global purity is a product over modes and tends to 0 (product obstruction, D66).

**Reproduction.**
- Code: `solver/ym_firas_purity_check.rs` (Rust, rustc -O).
- Purity per mode, measured vs Planck at 2.725 K:

| frequency | purity (measured) | purity (Planck) | readout | hν/k |
|---|---|---|---|---|
| 68.05 GHz | 53.649 % | 53.651 % | 0.40 K | 3.27 K |
| 353.76 GHz | 99.607 % | 99.607 % | 15.08 K | 16.98 K |
| 639.46 GHz | 99.9977 % | 99.9974 % | 29.05 K | 30.69 K |

- Readout means kT·ln(P/(1−P)).
- Two-level system: P = 0.998002 and S₂ = 2.000·10⁻³, which is below ln(450/449) = 2.2247·10⁻³.

**Verdict.**
- CONFIRMED (0.95): the numbers are correct, and every per-mode bound holds (readout < hν/k). Maxwell control passes.
- The certificate gives an energy bound **per mode**. The gap is the infimum over all modes. Below 68 GHz, n̄ ≈ kT/hν → ∞ and P → 0, so the infimum is 0, consistent with the gapless photon.
- The **missing property** is uniformity over the whole spectrum without extensivity. The global purity p₀ = 1/Z = Π_modes(…) tends to 0 like e^{−V·f}, even for a gapped system (D66).
- The doubling ratio Q = Z(2x)/Z(x)^{2^D} (Grover / T200) is exactly the quantity that cancels this extensivity. That is why the start is formulated with it, not with p₀.
- The criterion Δ ≥ kT·ln(p₀/(1−p₀)) is correct and is Lean `gap_of_purity`. In YM it is useful only in a box of fixed size (p₀ is then not small), which is exactly H_start^it again.
- Experimental datasets (Dryad partition functions, TU Delft Gibbs states, force spectroscopy) are statistical measurements on finite systems without a limit statement. Their value is as controls, not as proof inputs. No transfer to YM.

**Residual.** Unchanged: H_start^it.

### D72 — Owner port "thermodynamic certificate architecture" onto the 5 obligations (2026-12-12)

All claims were checked by hand. Numbers: e^{D/8} − 1 = 2.78126·10⁻⁴; p₀ ≥ 0.999722; ln(1/2.78126·10⁻⁴) = 8.1874.

| Owner § | Check | Ledger relation |
|---|---|---|
| 1 (OBL-UB) | Left Riemann bound correct, since E_λW is decreasing | Identical to D69 §11.2. Ledger OBL-UB is an **upper bound on a complex domain D** (line 1638), not a real-axis free energy; the port does not touch it. E_0W = 192n³βu_n is area-extensive (D69 §11.3). |
| 2 (OBL-AN) | D₄′ = 96n⁴(u_n − u_{2n}) and D₄″ = 16Var_n − Var_{2n}: correct | Identical to D69 §10.4. It **bypasses** OBL-AN (holomorphy on D, line 1637) instead of replacing it. The real-axis route carries the deficit 10⁹–10¹² (D69 §10.5). |
| 3 (FLUX-E) | Z = Σ_e Z(e,0) is exact for periodic Z (convention line 1651) | Identical to D30.3 / D23.3. Necessary: H_start^it ⇒ r_n ≤ η (D23.3). |
| 4 (FLUX-M) | Z_m/Z_0 = E_0 e^{−ΔS_m}: correct. The owner's caveat is right: m ≠ 0 is a different boundary condition / Hilbert space. | In the ledger, m enters only through the centre projection Z^{(00)} = 2^{−3}Σ_m Z(0,m) (D30.3), not as states of the periodic Z. |
| 5 (start / trace) | P ≤ p₀ and P₁ ≥ e^{−D₄/8}, hence Tr_{Ω⊥} ≤ e^{D₄/8} − 1 and Δ ≥ 8.187/τ: correct | Identical in form to D23.3 (there with η₂ = 1.30·10⁻⁴: L₀Δ ≥ 8.95). **One-directional:** H_start^it ⇒ trace control, not conversely. The bootstrap needs all 4 terms of D₄, not just the time-direction purity. |
| 6 (merger) | D₄ = D₄,₀ + 16 log(1+r_n) − log(1+r_{2n}) is exact, and dropping the last term gives a valid upper bound | This is D28.8 in **uncorrected** form. With Z_{n,0} = Z(0,0) (temporal projection only), D₄,₀ keeps the spatial-plane sheets and flux-comb zeros (D30.3, BEWIESEN topologically). The correct object is Z^{(00)}, which adds the magnetic term (the owner's §4); this is exactly D30.3. |

**Verdict.** CONFIRMED (0.92): all formulas are correct. No new obligation is closed. Five of the six points are existing ledger statements (D23.3, D28.8/D30.3, D69); §6 needs the D30.3 correction.

**No new information.** The new formulas reproduce D23.3, D28.8/D30.3 and D69 (owner rule: no equivalent reformulations).

**Residual.** Unchanged: H_start^it, together with its D30.3 sufficient route H_start^{(00)} ∧ OBL-FLUX-E ∧ OBL-FLUX-M.

### D73 — Owner: twisted→periodic transfer, de Forcrand–von Smekal, BHM stability, Giusti–Meyer; prior art on the vortex free energy (2026-12-12)

**Prediction.**
- The transfer identity is exact.
- The correction term is the vortex free energy F_v = −log(Z_tw/Z_per), i.e. the magnetic leg of D30.3.
- In directions crossing the twist plane, the twisted Z is a twisted trace and therefore not RP-positive.

**1. Fourier relation** Z_e = 2⁻³Σ_k(−1)^{e·k}Z(k).
- Correct; identical to the ledger convention (YM-RECON line 1651).
- de Forcrand–von Smekal (hep-lat/0107018 and hep-lat/0209149, numbers supplied by the owner): not read. EXTERN; their results are Monte Carlo.

**2. Transfer identity** D_per = D_tw − 16 log r_n + log r_{2n}.
- Algebra checked by hand: exact.
- Additions:
  - (a) BEWIESEN, cited: Z_tw ≤ Z_per by RP (Kanazawa 0805.2742, ref. [17] there, read). Hence r_n ≤ 1 and −16 log r_n = 16 F_v(n) ≥ 0. The criterion requires F_v(n) ≤ (ln(450/449) − d)/16 ≲ 1.4·10⁻⁴. This is the 't Hooft / vortex free energy, i.e. the pure-m part of OBL-FLUX-M (D30.3).
  - (b) BEWIESEN, elementary: in the directions μ = 3, 4 of the twist plane, Z_tw = Tr(T^n Ω) with the centre operator Ω, which has eigenvalues (−1)^{e}. A = T^nΩ is Hermitian but **not ≥ 0**. Then Tr A² / (Tr A)² can exceed 1 (if Tr A → 0, it diverges). The bootstrap squaring inequality and the purity readout (§4, `gap_of_purity`) require A ≥ 0. So D_tw is controlled by the bootstrap only in directions 1 and 2, which is exactly Misumi's ℝ²×T²_L geometry. The volume growth in 3 and 4 is not covered.
  - (c) Regime tension: the twist helps in small boxes (Misumi: torelon gap ~π/L for LΛ ≪ 1), where F_v is O(1). F_v → 0 (≈ e^{−ρL²}) only in large confining boxes. The windows "D_tw small" and "F_v small" have no a-priori overlap, so the identity relocates H_start^it instead of closing it.

**3. Prior art on the correction term F_v (read: ZITAT).**
- Tomboulis 0707.2179 claims F_v → 0 for all couplings (via a modified Migdal–Kadanoff decimation).
- Ito–Seiler 0803.3019 and Kanazawa 0805.2742 identify gaps:
  - the existence of t*;
  - an invalid use of the implicit-function theorem (counterexample e^{−t} − 1 + 2λ);
  - the r < 1 modification can change the RG flow;
  - the **U(1) test**: the argument does not distinguish U(1) (deconfined) from SU(2).
- Kanazawa Thm 1 (rigorous) holds for U(N) and SU(N) alike: "interpolation alone yields no new information".
- What is rigorous:
  - F_v ≤ e^{−ρL₁L₂} at strong coupling (cluster expansion, Münster 1981, cited);
  - the Tomboulis–Yaffe inequality ⟨W⟩ ≤ 2[½(1 − e^{−F_v})]^{A/L_μL_ν} (cited).
- **DO-NOT-RE-ATTACK:** MK-decimation interpolations for F_v.

**4. Bravyi–Hastings–Michalakis 1001.0344** (read: ZITAT).
- Hypotheses:
  - qudits with dim H_u = O(1);
  - H₀ a commuting, frustration-free sum of local projectors satisfying TQO-1/2;
  - perturbation V with ‖V_{r,A}‖ ≤ J e^{−μr} and J ≤ J₀, uniform in L.
- Lattice YM fails these: the local space L²(SU(2)) is infinite-dimensional and E² is unbounded.
- At best (strong coupling, H₀ = g²ΣE², J ~ g⁻⁴) the method gives part (A). The same holds for U(1), so it passes the U(1) test trivially.
- No continuum statement. The 2022 quasi-locality paper was not read (EXTERN).

**5. Giusti–Meyer 1011.2727** (read: ZITAT).
- Method: e^{−K} = Z(β,z)/Z(β), with shifted boundary conditions.
- It is a Monte Carlo reweighting chain with n intermediate steps, the same construction as Jarzynski/D69 §11. Cost ∝ a⁻⁷.
- Results: entropy and specific heat without UV renormalization. Finite-size effects are exponentially small in m(T)·L (screening mass).
- No bounds. EMPIRISCH tool.
- No contact with OBL-UB/OBL-AN, which are complex-domain bounds. Z(β,z) is likewise a twisted trace (phase e^{ip·z}) and not positive.

**Verdict.** CONFIRMED (0.85):
- the identity is exact;
- the correction term is F_v, the core of OBL-FLUX-M;
- the twisted bootstrap is RP-valid only in 2 of 4 directions (point (b));
- the prior art on F_v (Tomboulis) failed the U(1) test.

**Residual.** Unchanged. A new, precise sub-question (OFFEN): a bound F_v(n(a)) ≤ 1.4·10⁻⁴ uniform along the trajectory together with D_tw ≤ d. It must use non-abelian structure (U(1) control).

### D74 — Final continuum-uniform certificate: obstruction issued, no certificate (2026-12-12)

**Prediction (written before the work).** Grover §IV/§V.3 reproduces the D30.3 route and does not close it, and the start inequality stays uncertified on the trajectory. Prior estimate: 0.9.

**Result.** The prediction held. Details are in consolidation §14.

- **Unproved inequality (S).** sup_a D₄(n(a),β(a)) ≤ 1/512.
- **Certified region.** β ≤ 1/(768n²) (exact, since 512·1152 = 768²); for the Grover start, β ≤ 1/(720n²).
- **Deficit.** 5.44e11 at n = 20, β = 2.4, diverging like n²β in β.
- **Missing hypothesis H_miss.** A cutoff-uniform O(L⁻⁴e^{−μL}) finite-size estimate for the free-energy density.
- **Watanabe 1803.06558 (read, ZITAT).** It assumes a gap and a unique ground state, so it is circular here. Its twist is U(1), not a centre twist.
- **Grover §IV.A / App. B (read).**
  - Summing over twists gives Z^{(00)}, i.e. D30.3.
  - The per-sector ordering E₀(e,0) ≤ E₀(e,m) is OFFEN. App. B's stoquastic sign-flip argument does not transfer, because a centre twist reweights a positive kernel rather than flipping signs.
  - RP of the twist-summed theory is unverified.
- **Lean (new in D4Bootstrap.lean).** u_le_delta, lean_start_implies_grover_start, grover_start_not_lean_start, t200_to_u. Exit 0; standard axioms only.
- **Reference fix for D73.** The second de Forcrand–von Smekal paper is hep-lat/0209149 (owner-supplied; EXTERN, not read).
- **Status.** All five obligations remain OFFEN.
- **DO-NOT-RE-ATTACK.** Do not port Grover App. B to centre twists via the |ψ| argument.

### D75 — Checking the owner's sources: Borgs–Kotecký/Seiler, NPB 205 (1982), Duncan–Schweinhart, D73 refinement (2026-12-12)

**Prediction (before reading).** None of the sources delivers the start bound F_v(n₀) ≤ 1.39e-4 for SU(2) without assuming a gap or clustering. Prior 0.9.

**Result.**

- **D73 refinement (owner).** D_per ≤ D_tw + 16F_v(n).
  - The dropped term satisfies F_v(2n) ≥ 0. This holds because Z_tw ≤ Z_per (RP, Kanazawa; D73). BEWIESEN, conditional on RP.
  - F_v ≤ ln(450/449)/16 = 1.3904e-4 is a sufficient condition, valid only if D_tw ≤ 0. In general the condition is F_v ≤ (ln(450/449) − D_tw)/16.
  - For the Lean chain (1/512) the threshold is 1/8192 = 1.2207e-4.
  - D_tw is not certified: twisted positivity holds in only 2 of 4 directions (D73).
- **NPB 205 (1982) 130–140, "Inequalities for magnetic-flux free energies…"** Only the INSPIRE abstract was read, so this is EXTERN; authors not verified.
  - Content: if the flux free energy vanishes under uniform dilatation, it decays exponentially in the cross-sectional area.
  - This is an amplification result of the same type as `rect_iterate`. It needs a start bound and does not supply one.
  - The abstract proves V(R) ≥ cR for 3D U(N). This mechanism is group-blind and passes the U(1) test only in 3D.
- **Duncan–Schweinhart 2207.08339 (read in full).**
  - Dates: arXiv v1 is 2022-07, v3 is 2023-08. The owner's date (06/2025) is presumably the journal date; not checked.
  - Thm 5: E(W_γ) = μ(V_γ) for prime q, as an exact FK-type coupling.
  - Thm 8: on T⁴ with i = 2, homological percolation has a sharp transition at p_sd = √q/(1+√q), i.e. β_sd = log(1+√q). This requires char F ≠ 2, so Z₂ is excluded.
  - Consequence (negative control): 4D Z_q gauge theory has a proven topological transition at finite β. Any group-blind bound on the vortex free energy obtained via the PRCM must break down at β > β_sd. The route therefore needs genuinely non-abelian input.
- **Duncan–Schweinhart 2308.07534 (read in full).**
  - It concerns (d−2)-dimensional Potts LGT, i.e. codimension 2. In d = 4 this is a 2-form (hyperlattice) gauge theory, not ordinary 4D LGT; ordinary LGT is covered only for d = 3.
  - Unconditional only for Ising; q > 2 relies on the slab conjecture.
  - This corrects the owner's summary on dimension.
- **Transfer to SU(2).** It would need a positive FK/PRCM representation.
  - Alexandru–Haymaker 2001 (SO(3)×Z₂): not read, EXTERN.
  - Cherrington 2009 (negative amplitudes): not read, EXTERN.
  - If negative amplitudes are present, the FKG / positive-association tools are lost. These are the very tools behind Thm 8 (Lemma 41 needs positive association).
- **Borgs–Kotecký and Borgs–Seiler 1983.** Not read; owner abstract check only; EXTERN. The owner's circularity finding (finite correlation length / contour control assumed) is accepted.
- **Status.** All five obligations remain OFFEN. Consolidation §14 is unchanged.
- **DO-NOT-RE-ATTACK.** Do not port PRCM homological percolation group-blind to the SU(2) vortex free energy (Z_q negative control, β_sd = log(1+√q)).
- D74 refuter: confirmed 0.85; corrections applied: one-sided form of (S), sufficient region (SU(2)), BEDINGT on McDiarmid, Lean scope, character-basis sign flip (§14.4 ii).

### D76 — New research strategy A–F (owner, 2026-12-12); Phase A completed, Phase B started

**Phase A.** Results are in theory/YM-METAQUESTIONS-2026-12-12.md:
- the problem stated without labels;
- the structural features;
- the controls: positive, negative and open analogues;
- the seven meta-questions Q1–Q7.

**New gate (A.3).** A route that does not use 4D-YM-specific structure must also solve 2D O(N≥3) and the Haldane gap. If it would, treat that as an over-claim warning sign.

**Phase B.** Five independent breadth searches, B1–B5, with output in theory/phaseB/.

**Prediction.** At least one mechanism with a finite-size certificate for the gap (B1/B5) passes the U(1)/XY negative control. None of them is uniform up to the continuum without new input. Prior: 0.7.

The five-obligation architecture is no longer assumed.

### D77 — Owner reduction to two conditions, A and B; Phase B stopped (2026-12-12)

**Owner decision.** No new research directions. The five breadth searches B1–B5 were stopped before producing any results, and no files were written. D76 Phase B is closed as aborted.

**Check of the reduction: correct.** Details are in consolidation §15.
- The main chain is (P) ∧ (A) ⇒ (G), with H_{a,ℓ} − E₀ ≥ (ln2/ℓ*)(I − P_Ω), uniform in ℓ ≥ n(a) and in a.
- Grover Eq. 14 and App. A1–A3 were read in the original (ZITAT). App. A3 covers only d = 2; the d = 3 case was recomputed by hand: BEWIESEN, conditional on (P).
- (P), Lüscher/OS: EXTERN.
- (B) remains OFFEN, and so does the continuum transfer (T).

**Consequences.**
- FLUX-E, FLUX-M, AN and UB are dropped as steps of the main proof. They are not proven.
- Correction to §14.6: the route's constant is ln2/ℓ*; the D16 constant is superseded.

**(A) status.** Certified region β ≤ 1/(720 n²) (SU(2)). Deficit about 4.8e11 at (20, 2.4).

**Remaining.** Exactly (A) and (B).

### D78 — Check of the owner's target in pressure form; sequence instead of all lattice spacings (2026-12-12)

**Pressure form.** Define p_a(n) = log Z_{n⁴}/n⁴. Then D₄ = 16n⁴[p_a(n) − p_a(2n)], exactly; the sign was checked.
- The owner's bound p(n) − p(2n) ≤ 1/(8192n⁴) is the Lean start D₄ ≤ 1/512. It is sufficient but stricter than needed.
- The main chain §15 needs only D₄ ≤ ln(450/449), i.e. p(n) − p(2n) ≤ 1.3904e-4/n⁴. At n = 20 this is 8.690e-10, not 7.629e-10.
- Physical form: p_phys = p/a⁴. The condition becomes p_phys(ℓ) − p_phys(2ℓ) ≤ c/ℓ⁴ with ℓ = n·a. This is an identity, i.e. a reformulation, not a gap closure.

**Sequence instead of all a.** A sequence suffices.
- Clay requires only the existence of one theory, and the continuum limit is anyway taken along a subsequence a_k → 0.
- So (A) and (B) along the same sequence suffice, and the quantifier ∀a reduces to ∀k.
- No real saving: (A) must still hold for infinitely many a_k. Finitely many certificates never reach a → 0, so an analytic argument stays necessary.
- The natural choice is the dyadic sequence a_{k+1} = a_k/2, n_{k+1} = 2n_k. There, D₄(ℓ*) at fixed physical volume (ℓ*)⁴ and (2ℓ*)⁴ is a pure finite-volume UV question in k.
- Structural split (status: Vermutung that the split is complete; neither part proven):
  - (A1) lim_k D₄^{(a_k)}(ℓ*) exists, i.e. finite-volume continuum convergence of a free-energy difference. The extensive divergence cancels exactly in the 16:1 combination, and the torus has no surface or corner terms.
  - (A2) the limit satisfies D₄(ℓ*) < ln(450/449), with a margin, for some ℓ*.
- (A1) is the finite-volume UV regime of the type Balaban / Magnen–Rivasseau–Sénéor (EXTERN, not read). (A2) is the non-perturbative IR core.
- Nothing is proven by this. Both stay OFFEN.

**Owner sources (Casimir, nuclearity, cluster expansions, energy-momentum tensor).** Only the owner's abstract check exists, so EXTERN. None supplies a gap-free bound for (A2). This is consistent with the owner's own assessment.

### D79 — Owner refinements to D74 (2026-12-12)

1. **Deficit ≠ refutation.**
   - The bound D₄ ≤ 1152n⁴β² gives 1 061 683 200 at (20, 2.4), which is a factor 543 581 798 400 above 1/512. Both numbers checked.
   - What fails is the bound, not (S). (S) stays OFFEN, not WIDERLEGT. The true defect may be far smaller.
   - Consolidation §14.2 has been made more precise accordingly.
2. **Admission criterion, consolidation §16.** A new approach must:
   - name the non-abelian property that carries its bound;
   - explain why the argument does not also give Maxwell a gap;
   - pass the Z_q negative controls whenever its hypotheses apply to them;
   - not presuppose a gap;
   - hold uniformly in the continuum limit.
   A group-blind approach is admissible only if it provably excludes the gapless controls.
3. **Open point.** sup_a 16ℓ(a)⁴[p^phys(ℓ) − p^phys(2ℓ)] ≤ 1/512, with ℓ(a) → ℓ*. For the §15 chain ln(450/449) suffices (D78). This is the central point of this chain, not established as the only route to YM.
4. **Meta-question for any later research.** Under which intrinsic conditions does an interacting system lose its size dependence, independently of its resolution? Only proven quantitative laws count, no analogies.

### D80 — Owner refinements to D77; independent check of §15 started (2026-12-12)

1. **Subsequence.** A sequence a_j·n_j → ℓ* with limsup_j D₄(n_j, β_j) < ln(450/449), together with B along the same sequence, suffices. Every sufficiently large j then satisfies the Grover start.
2. **Regulator-dependent mass bound.**
   - On the lattice: Δ_{a_j} ≥ ln2/(a_j·n_j).
   - Hence liminf_j Δ_{a_j} ≥ ln2/ℓ*.
   - H_YM ≥ (ln2/ℓ*)(I − P_Ω) holds only under B, via (T).
3. **Sufficient, not necessary.** A and B are sufficient for this architecture; they are not shown to be necessary for every YM proof.

**Status table (owner), with my precisions.**

| Component | Status |
|---|---|
| Spectral certification | BEDINGT, on (P) (EXTERN) and A |
| Recursion | BEDINGT; refuter 0.88 (§4.4) |
| Continuation between doublings, d = 3 | Hand proof, conditional on (P). Independent refuter check started on 2026-12-12; not Lean |
| Threshold | Fixed at 449/450 |
| A | OFFEN |
| B | OFFEN |
| Clay | OFFEN |

Further work is focused on A and B only. Recursion, twists and purity bound are frozen.
- D80 refuter (2026-12-12): §15, (P) ∧ (A) ⇒ (G), confirmed as a conditional theorem, confidence 0.88. Corrections C1–C8 applied:
  - BEDINGT label;
  - β and P_G notation;
  - every integer ℓ ≥ n allowed, since λ ≥ 0;
  - only electric centre sectors, magnetic sectors not in Z_per;
  - side conditions a·u_j ≤ 1 − 1/a and u_j ≤ 1/(2a²) preserved;
  - strict limsup < for the subsequence.

  Residual: (P) is EXTERN (Lüscher CMP 54 (1977) 283, not read) and there is no Lean proof of the d = 3 readout. The implication proves no gap now, because (A) is OFFEN.

### D81 — Owner: comparison systems with scale and gap; scale ≠ gap; new meta-question (2026-12-12)

**Comparison systems.** All are EXTERN: the owner's check is not a full audit, and I did not read them.

- **2D contact interaction** (Camblong–Ordóñez 2001/02; Griesemer–Hofacker 2022, norm-resolvent convergence).
  - Recomputed by hand: 1 = g/(4π)·ln(1+Λ²/B) from 1 = g∫_{|k|<Λ} d²k/(2π)²·(k²+B)⁻¹. Correct.
  - Spectrum: σ = {−B} ∪ [0,∞), so the gap is B.
  - Mechanism: the fully spread-out limit of any state is the free threshold 0. A bound state below it can only lower its energy by unbinding, which costs B.
  - Limits: one-body relative-motion operator; scale fixed by a renormalisation condition. Spectrally a one-body gap, not a many-body gap uniform in volume.
- **Holten 2018 (PRL), Peppler 2018 (PRL), Murthy 2019 (Science; not APS).** Scale anomaly measured. No statement on a global gap.
- **Schwinger model.** m = e/√π, gap in the physical vacuum sector.
  - It is abelian. This does not contradict §16: the gapless negative control there is specifically 4D U(1). In 2D an abelian gauge field has no propagating photon, and the mass comes from the chiral anomaly.
  - §16 is made more precise accordingly: the criterion asks for the property that separates the target from its gapless control. For 4D pure gauge theory that property must be non-abelian; it is not a general law for all dimensions.
- **Kopper–Magnen–Rivasseau 1995 (GN, large finite N) and Kopper 1999 (σ-model, large finite N).** Mass generation or exponential decay, with a UV regulator.
  - The UV–IR connection for the massless model is not established, as the owner says.
  - Correction to theory/YM-METAQUESTIONS-2026-12-12.md A.3: the positive control "GN at large N" means large finite N with a UV regulator.
- **Check on "too quick exclusion".** The ledger and Phase A list GN, 3D compact U(1) and AKLT as positive controls and nowhere claim that no comparison systems exist. Accepted as a sharpening: scale generation (Q7) and gap (Q1) are separate questions. Scale generation is necessary but not sufficient.

**New meta-question (owner).**
- Which intrinsic mechanism prevents an excitation from spreading over a growing region and lowering its energy towards 0?
- Which proven law preserves that lower bound under arbitrary refinement?

**Link to condition A (synthesis, no new result).** A already forces exactly this property at the single scale ℓ*. D72 (Grover form) and D23.3 give:
- Tr_{Ω⊥} e^{−ℓ*·H(ℓ*)} ≤ e^{D₄/8} − 1 ≤ 2.781e-4, hence ℓ*·Δ(ℓ*) ≥ 8.187 on the box of size ℓ*;
- the excited states must be sparse in the box (a nuclearity-type count).

So A is the statement: in the box ℓ*, every excitation (including spread-out ones, e.g. flux loops wrapping the torus) costs at least 8.19/ℓ*, and their number is bounded. The meta-question asks for a mechanism that guarantees exactly this at fixed physical size, uniformly in a. This is a necessary condition for A, not a sufficient one, and it is not a new result.

**Status.** A and B remain OFFEN; no file in formal/ changed.

### D82 — Owner: atomic-physics spectral bridge (comparison operator + upper bound) ported to D80 (2026-12-12)

**Clarification.** D80 was never shelved and remains a conditional theorem. "Frozen" in D80 meant only that no further work on the recursion or the twist identities is planned.

**Helium check (recomputed, BEWIESEN, elementary).** The model is nonrelativistic with a fixed nucleus.
- H₀ = sum of two hydrogenic Z = 2 operators. λ₀ = −4 and λ₁ = −2(1 + 1/4) = −5/2. This lies below the essential threshold −2.
- H ≥ H₀ because 1/r₁₂ ≥ 0. Min-max then gives E₁ ≥ −5/2.
- The variational bound Z_eff = 27/16 gives E₀ ≤ −729/256.
- Hence Δ ≥ 89/256 = 0.34766 Hartree = 9.460 eV. Experiment (NIST, 2³S): 19.82 eV, so the bound is consistent.

**Port (recomputed, BEWIESEN, elementary).** Assume H ≥ K and E₀ ≤ U.
- R(τ) = Σ_{j≥1} e^{−τ(E_j−E₀)} ≤ e^{τU} Σ_{j≥1} e^{−τλ_j(K)}.
- P_G ≥ p₀² = (1+R)⁻².
- With the factorisation Q = S_x⁸ S_y⁴ S_z² T: D₄ ≤ 30·log(1+R). Here R is a common bound for the four directional purities, i.e. the transfers in x, y, z and t with transverse boxes (L,L,L), (2L,L,L), (2L,2L,L) and (2L,2L,2L), each at propagation length L.
- Start condition: R ≤ (450/449)^{1/30} − 1 = 7.416e-5. This is equivalent to ln(1/R) ≥ 9.509.

**New: necessary condition for the bridge (BEWIESEN, elementary; Helium as positive control).** Write V := H − K ≥ 0 and let Ω_H be the ground state of H.
1. E₀ = ⟨K⟩_{Ω_H} + ⟨V⟩_{Ω_H} ≥ λ₀(K) + ⟨Ω_H|V|Ω_H⟩.
2. The certificate R_bound ≤ R* requires λ₁(K) − U ≥ τ⁻¹ ln(1/R*).
3. Together, since U ≥ E₀:

   **gap(K) = λ₁(K) − λ₀(K) ≥ ⟨Ω_H|V|Ω_H⟩ + τ⁻¹ ln(1/R*).**

- **Helium (positive control).** gap(H₀) = 3/2. U − λ₀ = 1.1523 Hartree, of which ⟨1/r₁₂⟩_trial = 5·Z_eff/8 = 1.0547. Since 1.5 > 1.15, the bridge works, with Δ ≥ 0.3477.
- **Lattice YM.**
  - On the box n³ with τ = n, K must itself have a gap ≥ 9.51/n.
  - At the same time ⟨Ω_H|V|Ω_H⟩ must stay below that gap.
  - For a local decomposition V = Σ_p v_p with v_p ≥ 0, this requires ⟨v_p⟩_Ω ≲ gap(K)/(3n³) = O(n⁻⁴) per plaquette. This must hold uniformly as a → 0 (n = ℓ*/a).
  - In words: K must have a gap and must almost share the YM vacuum. This is a "parent operator" requirement.
  - The electric part alone (the owner's remark) fails because ⟨V_magn⟩_Ω is extensive. This is consistent with the condition.

**Comparison with §14.** The bulk-cancellation requirement shifts from relative O(n⁻⁴) on log Z (D₄) to vacuum-energy accuracy O(1/n) absolute on an energy of order n³. This is weaker by one power, but still structural: no fixed-size cluster comparison operator satisfies it uniformly in a.

**Admission check (§16).** This is a certification tool, not a mechanism; any non-abelian input must come through K.

**Sources.** The owner's list (Bazley 1960, Bazley–Fox 1961, Beattie 1985, the 2020 and 2022 papers, NIST) was not read by me, so EXTERN. Temple/Kato is standard.

**Status.**
- Construction of K: OFFEN.
- A and B: OFFEN.
- The bridge is recorded as a candidate method for A, together with its necessary condition.

### D83 — Owner: Bazley–Fox intermediate operators on Lüscher's T = BCB; trace interval; antisymmetric identity (2026-12-12)

**Prediction.** The construction is correct, and the bottleneck shifts to evaluating Tr T_J^n with relative precision, i.e. back to the bulk problem. Prior 0.8.

**Checks.** Each item: by hand (BEWIESEN) or numerically (Rust: solver/ym_su2_char_tail.rs, sha256 prefix noted in the session).

1. **Character expansion.**
   - e^{β cosθ} = (2/β)Σ_n n·I_n(β)·sin(nθ)/sinθ, hence c_j = 2I_{2j+1}(β)/β > 0. Correct.
   - Σ d_j² c_j = e^β checked numerically: 11.023176 at β = 2.4 and 20.085537 at β = 3.
   - (P) via Lüscher DESY 76/54: owner read the original (ZITAT for the owner); not re-read by me.
2. **Ordering 0 ⪯ T_J ⪯ T.** Correct.
   - The convolution by d_jχ_j is the isotypic projector P_j, so C_l = Σ c_j P_j.
   - Truncation per link preserves the order on ⊗_l; congruence by B preserves it too.
   - C_J commutes with gauge transformations (two-sided invariance), so the ordering also holds on H_inv.
3. **Trace of the remainder.** Tr E_J = (e^{βN} − s_J^N)∫B² is in fact an *equality* on L², because the kernel diagonal is constant. On H_inv it is "≤". Correct.
4. **Rank-one bound** λ_max(T_J) ≥ c₀^N ∫B². Correct; B is gauge-invariant.
5. **Trace interval** 0 ≤ Tr T^n − Tr T_J^n ≤ n·M^{n−1}·δ. Correct: cyclicity, Tr(EX) ≤ ‖X‖·Tr E for E, X ⪰ 0, and ‖T(t)‖ ≤ ‖T_J‖ + Tr E.
6. **Purity bound P_i ≥ L_i and Q ≥ L₁⁸L₂⁴L₃²L₄.** Correct. Per direction (449/450)^{1/15} = 0.99985185.
7. **Antisymmetric identity** (Tr A)² = Tr A² + 2Tr∧²A, P = 1/(1+2R_∧). Correct, but an exact reformulation:
   - ∧²(T^n) = (∧²T)^n with top eigenvalue λ₀λ₁, so R_∧ ≈ Σ_{k≥1}(λ_k/λ₀)^n is the excited trace from D82.
   - No new bound; consistent with P ≥ (1+R)⁻².
8. **Maxwell control.** e^{−2π} = 1.867e-3 > 7.416e-5, factor 25. Correct.
   - Note: this tests the *target criterion* (which implies a gap), not the method.
   - A sound certification method cannot certify falsely; what matters is achievability.

**Quantitative obstruction (numbers from solver/ym_su2_char_tail.rs).** At β = 2.4, n = 20, N = 3n³ = 24000 spatial links per time slice:

- **(a) Owner's relative bound is unusable.** In Tr E_J/λ_max ≤ (e^{βN} − s_J^N)/c₀^N, the factor (e^β/c₀)^N alone is e^{42005.5}; at β = 3 it is e^{48741.5}.
  - The rank-one bound via the trivial representation loses the entire extensive free energy, i.e. the bulk problem again.
- **(b) The intrinsic truncation requirement is modest.** Tr E_J/λ_max(T) ≥ 1 − (s_J/e^β)^N ≈ N·tail_J.
  - N·tail drops below 1 at J = 4 (0.40) and reaches 6.3e-5 at J = 6 and 5.7e-6 at J = 6.5.
  - The cutoff is therefore not the bottleneck.
- **(c) The real bottleneck.**
  - (i) The interval needs λ_max(T_J) (or Z_J) from below with *relative* precision O(1/n) on an extensive quantity. This is the bulk cancellation of §14.3 in finite-dimensional form.
  - (ii) The exact evaluation of Tr T_J^n is exponential in the volume: dimension per link Σ_{k≤2J+1} k² = 819 at J = 6, on 24000 links. Gauge invariance reduces this but stays exponential.
  - (iii) Along the trajectory: N = 3(ℓ*/a)³ → ∞, and at fixed J the tail per link grows with β. Hence J(a) → ∞.

**Verdict.**
- The method is CONFIRMED as a sound, deterministic finite-volume certification tool (BEWIESEN, elementary).
- It does not supply (A): it moves the problem to a relative-precision bound on Tr T_J^n, uniform in a. OFFEN.
- The suggestion to exploit the non-abelian interaction must enter in step (c)(i). This matches §16.

### D84 — Owner refinement to D82: correct the general necessary condition (2026-12-12)

**Owner's objection.** The per-plaquette requirement ⟨v_p⟩ = O(n⁻⁴) in D82 follows only when gap(K) = O(1/n). It is not a general necessary condition. **The objection is correct.** D82, final item under "Lattice YM", is withdrawn as a general claim.

**Corrected general necessary conditions (BEWIESEN, elementary).** Use only K ⪯ H, E₀ ≤ U, R* = 7.416e-5, ln(1/R*) = 9.509, τ = propagation length.

1. Min-max gives λ_j(K) ≤ E_j. The certificate needs λ₁(K) ≥ U + 9.509/τ.
   Hence **E₀ + 9.509/τ ≤ U + 9.509/τ ≤ λ₁(K) ≤ E₁**.
2. **The true box gap must satisfy E₁ − E₀ ≥ 9.509/τ.** This is consistent with D72/D23.3, which give 8.19 from the weaker trace formulation.
3. **Precision of the vacuum upper bound: U − E₀ ≤ (E₁ − E₀) − 9.509/τ.**
   - An absolute precision of order the box gap, O(1/n), is needed on an extensive energy E₀ ~ n³.
   - This holds for *every* comparison operator K. The extensive precision requirement sits on U, not on the local structure of K.
4. **K's first excitation must lie in the window [U + 9.509/τ, E₁].**
   - The window has width (E₁ − E₀) − 9.509/τ − (U − E₀).
   - gap(K) itself may be large, if λ₀(K) ≪ E₀.

**Consequence for the search (owner's meta-question).** A method qualifies only if it delivers excitation energies, or (H − E₀)-type quantities, with an absolute error of O(1/n) and without an extensive error. Variational vacuum bounds with an error per volume never qualify. Their error is ∝ n³ unless their trial state captures the vacuum to O(n⁻⁴) per site uniformly in a.

### D85 — Result of the focused search "excitation energies without extensive error" (QC / nuclear / atomic / math-phys) (2026-12-12)

Sources: subagent report and theory/phaseB/QC-intensive-gap-methods.md. The citations come from the subagent (marked ZITAT there) and have not been re-checked by me, so they count as EXTERN for the ledger.

**Prediction (D84).** Only methods with intensive error qualify; expected: none that is non-circular, applicable to frustrated systems, and works at weak coupling. Prior 0.75.

**Result: prediction confirmed.**

- **The only qualifying method is our own route.** The purity bootstrap (Grover; D80) cancels E₀ and all extensive terms exactly inside the ratio, via the Gibbs purity T(n,n) = Z(n,2n)/Z(n,n)². The full burden then sits on the seed Q(L₀) ≥ 449/450, which is condition A. The search found no independent, additional route.
- **Stability around solvable points** (BHM 1001.0344, read earlier in D73; Yarotsky math-ph/0412040).
  - Error is intensive and multiplicative: (1−b)K′ ⪯ H−c ⪯ (1+b)K′ with a common constant c.
  - Only near a solvable gapped point, i.e. strong coupling for lattice gauge theory. Not uniform along the continuum trajectory.
- **Rejected, extensive error:** Temple, Weinstein/Kato, Lehmann–Goerisch (these also need a lower bound on E₁), and Schrieffer–Wolff (error O(N|ε|^{m+1}), as stated by Bravyi–DiVincenzo–Loss).
- **Rejected, frustration-free only:** Knabe, Gosset–Mozgunov, martingale method, Kastoryano–Lucia, detectability lemma.
- **Rejected, wrong direction:** Feynman–Bijl and LSM give upper bounds on the gap. Lower bounds from bulk SDPs are reported as uncomputable in general (2606.03836; EXTERN for me).
- **Rejected, not rigorous:** IMSRG, EOM-CC.

**Structural statement (synthesis, no new proof).** Excitation energies with intensive error can only be obtained from quantities in which the vacuum energy cancels *exactly*: ratios of partition functions, or two-sided relative bounds with a common c.
- The bootstrap uses the first. Stability theory uses the second, but only near a solvable point.
- Condition A is therefore not avoidable by any of the methods found.

**Not done.** The subagent proposed an uncertified numerical estimate of T(L,β) at small L. Not done: no finite experiments without a limit statement.

**Status.** A and B remain OFFEN.

### D86 — Owner: transcorrelation / local energy, normalised transfer operator P_ψ (2026-12-12)

**Prediction.** The port is correct. The extensivity moves from the vacuum energy into the oscillation of the local energy, now in sup norm. Prior 0.8.

**Check (BEWIESEN by hand).**
- **Structure.** P_ψ = M_{1/Tψ}·T·M_ψ = r⁻¹·(ψ⁻¹Tψ). This is the transcorrelated transfer operator (Boys–Handy similarity transformation with C = ψ), normalised by the local energy r = Tψ/ψ. It is the rigorous, Hermitian-controllable version of the transcorrelation idea (a Doob-type transform).
- **Markov property.** P_ψ1 = 1, and P_ψ has a positive kernel, so it is Markov and λ₀(P_ψ) = 1.
- **Reversibility.** P_ψ is reversible with respect to μ ∝ ψ·Tψ: μ(U)p(U,V) = ψ(U)t(U,V)ψ(V).
- **Unitary equivalence.** L²(μ) → L²(dU) maps P_ψ to W·T·W with W = r^{−1/2}.
- **Eigenvalue comparison.** The nonzero spectrum of WTW equals that of T^{1/2}W²T^{1/2}, and T/r₊ ⪯ T^{1/2}W²T^{1/2} ⪯ T/r₋. This requires T ⪰ 0, which holds by (P) (Lüscher). Hence r₋λ_j(P) ≤ λ_j(T) ≤ r₊λ_j(P). Correct.
- **Trace bound.** R_T(n) ≤ e^{n·osc(log r)}·[Tr P_ψ^n − 1]. Correct.

**Analysis.**
1. **Exact vacuum.** For ψ = Ω (positive by Perron–Frobenius), osc = 0 and Tr P^n − 1 = R_T. So there is no gain: the method interpolates between ψ and the original problem. This agrees with the owner's Maxwell remark.
2. **Requirement.** n·osc(log r) ≤ ln(1/R*) = 9.51 means |log r(U) − log λ₀(T)| ≤ 9.51/n for **every** configuration U of the 3n³ spatial links (Collatz–Wielandt: r₋ ≤ λ₀ ≤ r₊). That is a pointwise (sup-norm) accuracy of the eigen-equation Tψ = λψ.
   - It is strictly stronger than the L² accuracy requirement on U from D84, which is average versus worst case.
   - For a ψ whose local energy decomposes into terms on disjoint regions, osc is additive. With N/c independent regions: osc ≥ (N/c)·osc_loc, so osc_loc ≲ 9.51·c/(nN) = O(n⁻⁴) per region, in sup norm.
   - Status: BEWIESEN for factorising (ψ, T), and Vermutung (expected) for local trial functions in general. This is the bulk problem in sup-norm form.
   - Chemistry agrees: Mouchet-type local-energy bounds are typically loose for extensive systems.
3. **Tr P_ψ^n − 1** is the excited trace of a reversible Markov operator on 3n³ links, i.e. a mixing statement. The non-abelian input must enter here (§16), and it must not hold for Maxwell.
4. **VSDP / verified SDP** (Ronto et al. 2020, EXTERN) fixes rounding errors. The D70 no-go is structural (blind for n > L_max), not numerical, so VSDP does not remove it.
5. **EOM-CC / size-intensivity** are properties of approximate, non-rigorous methods (D85). Not admitted as a certificate.

**Verdict.** The port is CONFIRMED as a correct inequality. It does not supply (A): it moves the extensivity into osc(log r) in sup norm. Both quantities must be controlled uniformly as a → 0. A and B remain OFFEN.

### D87 — Owner: Hilbert–Schmidt version (replaces the pointwise oscillation from D86) (2026-12-12)

**Prediction.** The bounds are correct. The extensivity reappears as a fidelity requirement, i.e. as a difference of extensive free energies, now in L² form. Prior 0.8.

**Check (BEWIESEN by hand).**
- B = T^{n/2} ⪰ 0 and R_T = (Tr B² − ‖B‖²)/‖B‖².
- Tr B² = ‖Bψ‖² + ‖BQ_ψ‖²_HS, which follows from an orthonormal basis containing ψ.
- ‖B‖² ≥ ‖Bψ‖². Hence **R_T ≤ ‖BQ_ψ‖²_HS/‖Bψ‖²**. Correct.
- Threshold √R* = 0.0086117. Correct.
- Rank one: B = s·uu* + E with ‖E‖_HS ≤ δ < s. Then ‖Bu‖ ≥ s − δ and ‖EQ_u‖_HS ≤ δ, so R ≤ δ²/(s−δ)². The threshold δ/s ≤ √R*/(1+√R*) = 0.0085382 is correct.
- The pointwise oscillation of D86 is indeed gone.

**Analysis (the owner's own caveat, quantified).**
1. **Tautology at the optimum.** The best HS rank-one approximation is the top eigenpair (Eckart–Young). There δ²/s² = Σ_{j≥1}(λ_j/λ₀)^n = R_T exactly. So the condition is (A) itself, unless u is not the exact vacuum.
2. **Certification form.** Take ψ = u, a computable state. Then ‖Bu‖² = ⟨u|T^n|u⟩ and Tr B² = Tr T^n. The certificate is
   **Z_per(L_⊥, n) / Z_{uu}(L_⊥, n) ≤ 1 + R*,  with R* = 7.416e-5,**
   where Z_per is the periodic partition function of length n and Z_uu = ⟨u|T^n|u⟩ is the slab partition function with boundary state u at both ends.
   - The ratio is always ≥ 1.
   - Required: log Z_per − log Z_uu ≤ 7.4e-5 *absolutely*, with both quantities extensive (∝ L_⊥³·n). This is the same structure as (A): a difference of extensive free energies to absolute precision O(10⁻⁴). Here it is periodic versus boundary state instead of n versus 2n.
3. **Fidelity.** With F = |⟨u|Ω⟩|² and ρ = (λ₁/λ₀)^n, ⟨u|T^n|u⟩ ≤ λ₀^n[F + ρ(1−F)]. A necessary condition is F ≳ 1 − R* − ρ, i.e. **fidelity with the exact YM vacuum ≥ 1 − ~10⁻⁴** on a box with 3n³ links.
   - For product-structured u and Ω, F is multiplicative, so the infidelity per region must be ≤ R*/N. That is 3.1e-9 at n = 20 (N = 24000), and it scales like a³ as a → 0. Status: BEWIESEN for factorising states; Vermutung in general (orthogonality catastrophe).
4. **Comparison.**
   - D86: sup norm, O(n⁻⁴) per region.
   - D87: L², O(n⁻³) per region. This is better, and equal in scaling to the U precision of D84.
   - The extensivity is not removed.

**Verdict.** The bound is CONFIRMED and strictly better than D86. It does not supply (A).
- The remaining task is: certify Z_per/Z_uu ≤ 1 + 7.4e-5 uniformly as a → 0, for a computable boundary state u, in all four directions.
- This is a boundary-condition comparison of extensive free energies.
- A and B remain OFFEN.

### D88 — Owner: remove technique-specific restrictions; HS certificate with projected correlated states u_m = T^{m/2}v (2026-12-12)

**Prediction.** The optimality identity is exact. Projected states remove the fidelity requirement of D87. No continuum-uniform certificate will result in this turn, because the ratio is still a finite-volume UV-limit quantity. Prior 0.85.

**Lean (BEWIESEN).** File `formal/YM001/HSProjection.lean`, sha256 prefix 5f2020165a3f36a3.
- Build: `cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean <file>`. Exit 0, no sorry. Axioms are only propext, Classical.choice and Quot.sound, checked for all 7 theorems.
- The setting is the diagonal form: λ_i are the eigenvalues of T ⪰ 0, and c_i = |⟨v|e_i⟩|².
- The step from operator to diagonal form is done by hand, as is the HS-norm identity ‖BQ_ψ‖²_HS/‖Bψ‖² = Tr Tⁿ/⟨ψ|Tⁿ|ψ⟩ − 1 (Lean docstring only). The hand step uses the spectral theorem.
- The Lean model is finite-dimensional. The case Tr over the gauge-invariant L²(SU(2)^{spatial links}), with Z_per = Tr Tⁿ there and T trace class by (P), needs the passage from finite sums to series: c ∈ ℓ¹ and 0 ≤ λ_i ≤ λ₀ give it by monotone or dominated convergence. That passage is a hand step, not yet written out. Status: BEDINGT.
- Theorems:
  - `hs_valid`: R_T(n) ≤ Tr Tⁿ/⟨ψ|Tⁿ|ψ⟩ − 1 = ‖BQ_ψ‖²_HS/‖Bψ‖² for every normalised ψ.
  - `hs_attained`, `hs_isLeast`: **inf_ψ of the RHS = R_T(n) exactly, attained at ψ = Ω.** This is an exact identity, distinct from any numerical sufficient bound.
  - `A_cross`: A(p+n)A(p+d) ≤ A(p)A(p+d+n), where A(m) = ⟨v|T^m|v⟩. This is log-convexity, proved by symmetrisation.
  - `proj_valid`: for **every** m, R_T(n) ≤ Z_per(n)·Z_vv(m)/Z_vv(m+n) − 1. **No gap and no convergence rate are assumed.**
  - `proj_antitone`: this certificate is non-increasing in m. A longer projection never hurts.
  - `proj_rate`: proj ≤ (Tr Tⁿ/λ₀ⁿ)·A(m)/(c₀λ₀^m) − 1. The excess factor equals 1 + Σ_{i≠0}(c_i/c₀)(λ_i/λ₀)^m.

**Audit: necessary versus technique-specific.**

| Requirement | Status |
|---|---|
| osc(log r) ≤ 9.51/n in sup norm (D86) | technique-specific (choice ψ = u in P_ψ); **dropped** |
| fidelity ≥ 1 − 10⁻⁴, 3.1e-9 per region (D87 item 3) | necessary only for **fixed** ψ = u; for u_m only c₀ > 0 is needed and proj ↓ R_T. **The cost moves** into the projection length: by proj_rate, m ≳ ln((1−c₀)/c₀ · 1/R*)/ln(λ₀/λ₁) is sufficient. This is itself not uniform in a (it is not shown to be necessary either) |
| orthogonality catastrophe | concerns factorising states only; **no obstruction** for correlated u_m |
| equal per-direction threshold R ≤ R* (D82) | sufficient, **not necessary**; see weighted criterion below |
| R_T ≤ R* itself | sufficient for (A) via D82, necessity not proved; owner's working target |
| (A), (B) | the only proof obligations of the main chain (D80, unchanged) |

**Weighted criterion (owner, retained as the weaker form).** P_x⁸P_y⁴P_z²P_t ≥ 449/450, with P_i ≥ (1+R_i)⁻².
- It suffices that 16 ln(1+R_x) + 8 ln(1+R_y) + 4 ln(1+R_z) + 2 ln(1+R_t) ≤ ln(450/449).
- Each R_i can be bounded separately by its own proj_i(m_i) for its own boundary state v_i and its own projection length m_i.
- Equal R_i is one special case.

**Convergence without a gap assumption (BEWIESEN by hand, finite volume).**
- For v > 0 (e.g. v ≡ 1) and positivity-improving T (Perron–Frobenius, as in D86), c₀ > 0.
- T is compact and its top eigenvalue is simple by Perron–Frobenius, so λ₁ < λ₀ in each finite volume. Then proj(m) ↓ R_T(n) by `proj_antitone` and `proj_rate`.
- What remains open is **uniformity**, not existence.

**Continuum uniformity: status, not an impossibility claim.**
- With m = κn, proj is a ratio of three partition functions of the same lattice theory: torus T³ × ℓ*, and two slabs of length κℓ* and (1+κ)ℓ* with boundary state v. The cancellation of bulk and boundary free energies within the ratio is heuristic (OFFEN).
- A bound uniform in a needs control of the UV limit of exactly this ratio. That is the same type of statement as A1 in D80 (Balaban/MRS type, EXTERN).
- No certified bound uniform as a → 0 was produced in this turn. 4D SU(2) at n = 20 (24000 links) is out of reach of a certified tensor-network contraction on this machine with relative error ≤ 7e-5. That is a resource statement, not a no-go theorem.
- No impossibility claim is made.

**Rust.** Not used. No finite computation would produce a certified limit statement here.

**Verdict.**
- Identity and projection theorems: CONFIRMED in Lean (diagonal model). The infinite-dimensional transfer is BEDINGT on the hand step. Refuter: confirmed 0.88. Corrections 1–6 applied.
- The fidelity and oscillation obstructions are technique-specific and removed.
- A and B remain OFFEN.
- The precise remaining task: a uniform-in-a bound for Z_per(n)·Z_vv(κn)/Z_vv((1+κ)n) in the weighted per-direction form.

### D89 — Owner: freeze D80/D87/D88; meta-question "certified ratio control of three correlated partition functions" (2026-12-12)

**Freeze (owner decision).**
- D80, D87 and D88 are frozen: no further replacement formulations, no extra sufficient conditions, no recursion optimisation.
- Removed from the requirements catalogue:
  1. a uniform projection length (m may grow arbitrarily as a → 0);
  2. a high initial vacuum overlap (c₀ > 0 suffices, provided the projection is controlled).
- Clarification: an orthogonality catastrophe can also occur for correlated states. It is not a general impossibility theorem for u_m.
- Remaining object (D88): Z_per(n)·Z_vv(m) / Z_vv(m+n) ≤ 1 + R*. Main condition B stays separate and OFFEN.

**Prediction.** Existing rigorous ratio methods fall into three classes:
- first-moment (Jensen / Bogoliubov) brackets;
- reflection-positivity / Cauchy–Schwarz convexity bounds;
- convergent expansions (cluster / Balaban).

The first is predicted to be surface-extensive, the second to give the wrong direction, and the third to need a small parameter at scale ℓ*. Prior 0.7.

**Exact geometry of the ratio (BEWIESEN, counting).** Take v ≡ 1, i.e. free time boundary. (P) gives Perron–Frobenius, so c₀ > 0.
- Union U = torus(n) ⊔ slab(m) and the long slab L = slab(m+n) have the **same configuration space**: n+m+1 time slices and (n+m)·n³ temporal links.
- They differ only at **one interface**: the closing temporal plaquettes of the torus (3n³ of them) are replaced by the gluing plaquettes slab top → torus slice 0.
- ΔS := S_L − S_U is a surface term, with area rather than volume scaling. In Lüscher's T = BCB convention it consists of 3n³ temporal plaquettes plus 2·3n³ half-weight spatial plaquettes (slab top: an end slice in U, interior in L; torus slice n−1: interior in U, an end slice in L). A general v adds log v terms at slices m and m+n. (Refuter correction 1.) Then Z_U/Z_L = ⟨e^{ΔS}⟩_L exactly.
- The ratio is therefore an interface free energy (codimension 1).

**Class 1: two-sided Bogoliubov inequality.** Sources: Delle Site–Ciccotti–Hartmann, J. Stat. Mech. 2017, 083201; Reible–Hartmann–Delle Site, Lett. Math. Phys. 112 (2022) 97. Theorem 1 was read in arXiv 2511.01442 (ZITAT). The identities below are derived independently via Jensen and need no EXTERN support.
- Applied here: ⟨ΔS⟩_L ≤ log(Z_U/Z_L) ≤ ⟨ΔS⟩_U.
- **Exact (BEWIESEN):** excess of the upper bound = D(P_U‖P_L); bracket width = D(P_U‖P_L) + D(P_L‖P_U) (J-divergence).
- For every gauge-invariant v, each gluing plaquette is Haar-distributed under P_U (independence plus gauge invariance at a slab-top site). Hence ⟨ΔS⟩_U = β·Σ_interface⟨½tr U_p⟩_torus ≈ β·3n³·(plaquette mean). That is surface-extensive, not ≤ 7.4e-5.
- Status:
  - the excess formula is BEWIESEN;
  - D(P_U‖P_L) = ⟨ΔS⟩_U − log(1+proj) exactly, i.e. surface-extensive minus O(R*) in the target regime. Status BEDINGT on the plaquette mean P > 0 (monotonicity in β); the earlier wording "Vermutung" is withdrawn (refuter correction 3).
- **Scope:** this concerns only bounds that use ΔS through its mean in one ensemble. It is not a statement about the ratio itself, whose cancellation happens across all cumulant orders.

**Class 2: reflection positivity / chessboard / Tomboulis–Yaffe.** Sources: Kanazawa arXiv 0808.3442, read (ZITAT); TY CMP 100 (1985) 313, EXTERN.
- RP Cauchy–Schwarz yields convexity, i.e. **upper** bounds on mixed quantities:
  - A(m+n)² ≤ A(m)A(m+2n);
  - Z^g ≤ Z;
  - Kanazawa Thm 5: the twist free energy controls the correlation length.
- The RP lower bounds (log-convexity, A(m+n)/A(m) ≥ A(n)/A(0)) are already absorbed into `proj_antitone`. They are capped at λ₀ⁿ and cannot bound Tr Tⁿ/λ₀ⁿ, so bounding R_T needs additional spectral input (refuter correction 4).
- Kanazawa Thm 5 is structurally the same as our route: boundary insensitivity ⇒ gap. It is again a ratio bound, not an easier one.
- Tomboulis 0707.2179 uses decimation bounds (MK type; owner ban). Its validity is disputed (EXTERN).

**Class 3: convergent expansions (cluster expansion of the interface ratio; Balaban RG).**
- Only interface-local polymers contribute, so the cancellation is preserved structurally.
- The class needs a small parameter on scale ℓ*.
- D81: A ⇒ ℓ*·Δ(ℓ*) ≥ 8.187.
- Lüscher's small-volume theory (EXTERN, asymptotic) gives ℓΔ(ℓ) ~ c·g(ℓ)^{2/3} → 0 in the perturbative regime. So ℓ* must lie outside the controlled perturbative regime, provided c·g^{2/3} < 8.187 holds throughout that regime. Lüscher's coefficient c is EXTERN, so this step is BEDINGT (refuter correction 5).
- A purely perturbative certificate at scale ℓ* therefore cannot reach A (BEDINGT on that EXTERN statement). This holds only for that method class.
- A certificate must carry the multiscale flow from the UV (Balaban, perturbatively controlled) down to ℓ*, nonperturbatively. That is related to the core of B; equivalence is not proved.

**Other disciplines (searched / known; status EXTERN).**
- BAR / AIS / Jarzynski: unbiased estimators. Their variance is ~ e^{J-divergence}, the same overlap problem. Statistical, not certified.
- TRW / convex upper bounds on log Z (Wainwright et al.): bound log Z_U and log Z_L separately. This violates the "no independent approximation" rule, and each error is extensive.
- QMC / numerical integration: no dimension-uniform certified error for this integrand.

**Verdict.**
- Among the three examined method classes, none certifies the ratio with resolution independence. ~~"Nothing from other disciplines fits"~~ is withdrawn (owner 2026-12-12): three classes do not support a statement about other disciplines.
- For each class there is a precisely scoped reason. **No impossibility claim for the ratio.**
- The best-fitting existing framework is class 3 (an interface cluster expansion inside a Balaban-type multiscale analysis). Its obstacle *overlaps* with the crossover problem of B. ~~"coincides with B"~~ is withdrawn (owner): equality of nonperturbative interface control with the full continuum construction B is unproven.
- Refuter: confirmed 0.80. Corrections 1–5 applied.
- A and B remain OFFEN.
- Next probe: read the primary source of the "interface free energy / boundary insensitivity" link, Tomboulis–Yaffe CMP 100 (1985) 313, §§ on the electric-flux free energy. Then check whether their bounds give a **lower** bound of the needed type.

### D90 — Owner: two induction directions (size × resolution); D_{j+1} ≤ D_j + ε_j (2026-12-12)

**Prediction.** The additive scheme is an exact telescoping argument, so it is correct. Its content lies entirely in ε_j. It is compatible with T119 if ε_j is understood at the level of an observable, not an action remainder. Prior 0.8.

**Lean (BEWIESEN).** `scale_induction` was appended to `formal/YM001/D4Bootstrap.lean`. Exit 0, standard axioms.
- Statement: D₀ ≤ d₀, D_{j+1} ≤ D_j + ε_j, ε ≥ 0 summable, and d₀ + Σε ≤ ln(450/449) imply sup_j D_j ≤ ln(450/449).
- It is a sufficient strategy, not a new obligation.

**Check 1: vacuum counterterm (owner, BEWIESEN).** 16c·n⁴ − c(2n)⁴ = 0.
- Every field-**independent** constant per unit volume cancels exactly in D₄ (periodic torus, no boundary).
- Field-dependent local counterterms do **not** cancel; they change the measure.
- This holds only for constants exactly linear in volume at the same bare coupling on both lattices. Finite-size or n-dependent constants do not cancel (refuter).

**Check 2: comparison with T119 (2026-12-04, `RGInduction.lean`).**
- T119 states: for the **effective-action remainder**, one-loop generation gives ε_k ≥ c·g_k², and Σ 1/k = ∞ (`harmonic_not_summable`). Hence the contraction form R_{k+1} ≤ αR_k + E is used there.
- For D_j, an **observable** at fixed ℓ* along the trajectory, the marginal coupling is absorbed by the trajectory β_j itself.
  - If the trajectory is not exactly the line of constant physics, a per-step mismatch δℓ*_j contributes D′(ℓ*)·δℓ*_j. Since ε ≥ 0, the requirement is Σ_j |D′·δℓ*_j| < ∞ (absolute summability), which is stronger than mere convergence of the trajectory (refuter).
  - Expected (Vermutung, Symanzik): ε_j = O((a_j/ℓ*)²·polylog), which is geometrically summable. This is plausible but not proved.
  - The trajectory must be defined nonperturbatively (scale setting). Per-step O(g_j²) mismatches would not be summable (T119).
- Verdict (argument, status OFFEN/Vermutung, not a result): no conflict with T119. Symanzik O(a²) is asymptotic and weak-coupling only; it does not cover the coarse steps. The additive form fits observables, the contraction form fits action remainders.

**Check 3: where the two inductions meet (precisely scoped, not an impossibility claim).**
- Base case: the size induction (D80) needs D₄ at a coarse level with ℓ*·Δ ≥ 8.187 (D81). On n₀⁴ this means Δ·a₀ ≥ 8.187/n₀, i.e. a lattice at **strong** coupling. Certifiable in principle by cluster expansion (EXTERN: Osterwalder–Seiler 1978); the current Hoeffding region β ≤ 1/(720n²) is too small.
- Resolution step:
  - Bałaban-type control (EXTERN) holds while g_j is small, i.e. at **weak** coupling.
  - Bounding ε_j needs the sensitivity of D on the coarse finite lattice to the irrelevant parts δS of the effective action. That is a finite-dimensional estimate, but it is needed in sup norm, **including large fields**. T119 noted a block-polymer cost of 10^{321}.
- Between the two regimes lies the crossover from weak to strong coupling. There neither expansion is controlled. This is related to the known core of the Clay problem (B); equivalence with B is not proved (owner correction).

**Sources named by the owner.** Bałaban 1988; Dimock–Yuan 2024; Basti et al. 2024 (joint numerator/denominator expansion with a small density parameter). None were read by me: EXTERN.
- Transferable component to check: whether the Basti mechanism (cancellation before the error estimate) works without a small parameter on the scale of the crossover.
- Expectation: no; for YM the small parameter must come from g_j, and that is exactly what is missing in the crossover.

**Verdict.**
- The strategy is CONFIRMED as a correct sufficient scheme (Lean).
- The quantitative content is two things: summable ε_j through the crossover, and a strong-coupling base case. Both are OFFEN.
- Refuter: confirmed (Lean and cancellation 0.90, prose 0.75); corrections applied.
- A and B remain OFFEN.
- Next probe: read Basti et al. 2024 for the exact cancellation mechanism, and the Dimock line (Balaban RG) for explicit sup-norm constants of a single step.

### D91 — Owner: cross-project algebraic cancellation (PNP-001 → YM-001), start inequality 450·Z_{(2n)⁴} − 449·Z_{n⁴}¹⁶ ≥ 0 (2026-12-12)

**Corrections to D89 (owner, applied there).**
- ~~"Nothing from other disciplines fits"~~: withdrawn. Three classes are not sufficient evidence.
- ~~"Interface control coincides with B"~~: withdrawn. The equivalence is unproven.
- Tomboulis–Yaffe A1.8 and A1.12 were checked by the owner. They give no upper bound on the gluing energy, and F_mag is not the periodic gluing energy. This literature path is closed with no impossibility claim (owner reading; my status EXTERN).

**Prediction.**
- PNP's exact mechanisms carry over as structure: induction, conservation of the interface sum, basis invariance.
- They carry over not as analytic bounds.
- The missing property is spectral and analytic, and it is already identified in YM (T150/T151).
- Prior 0.75.

**Inventory PNP-001 (read-only).**
- Sources: 134 + 128 Lean files plus theory T268–T271, T316, T364–T367. This was a delegated search; I spot-checked T268–T271 myself.
- Result: the proven content is Boolean, F₂ or ZMod algebra, combinatorial counting, or finite real sums.
  - There is **no** contraction rate, no summable error bound, no partition-function inequality, and no Haar or SU(2) character expansion.
- Closest pieces:
  - T283 `dist_elimAll_le`: an additive telescoping step. Its premise `PolyShared` is refuted (2^{3m}).
  - T345 `minplus_lipschitz`: errors add, α = 1.
  - T291 `tel_spec`: a character identity over F₄ only.
- T268–T271, mechanisms and mapping:

| PNP | Mechanism (exact) | YM counterpart | Status of transfer |
|---|---|---|---|
| 268.1 | structural induction with exact semantics | composition of the 2n torus from 16 n-blocks; `scale_induction` (D90) | structure transfers; no analytic content |
| 268.3 / 268.5 | conservation: exact contractions/basis changes keep the interface sum | purity Tr ρ² is unitarily invariant; Peter–Weyl basis changes keep it | BEWIESEN (trivial invariance) |
| 270.2 | work ∝ *effective support* of the interface | Rényi-2 effective number of states 1/P of the slab Gibbs state ρ = Tⁿ/Tr Tⁿ | analogy (interpretation), not a theorem |
| 270.3 | an adapted basis always exists (Hf = e₁); its cost is the problem | eigenbasis of T; D88 `hs_attained` (certificate exact at Ω) | same structure, already in D88 |
| 270.4 | Boolean rigidity: cancellation only in ring lifts | Lüscher positivity c_j > 0; the SU(2) 6j signs are a ring lift | OFFEN, not used |
| 271.4 | primal and dual separators coincide | non-abelian duality (spin networks) is **not** an F₂ duality; no assumption made | not transferred |
| 316 | absorption before tensor formation (exact iff) | volume constant cancels (D90: 16cn⁴ − c(2n)⁴ = 0) | BEWIESEN; only constants |

**Exact form of the start inequality (BEWIESEN).**
1. Lean `doubling_purity_factorisation` (D4Bootstrap.lean, exit 0, standard axioms). It is a telescoping identity over positive reals; Z_k = Tr Tⁿ and T ⪰ 0 are BEDINGT on transfer-matrix and reflection positivity (EXTERN, Lüscher):
   Q₄ = Z_{(2n)⁴}/Z_{n⁴}¹⁶ = P₁⁸P₂⁴P₃²P₄, with P_{k+1} = Z_{k+1}/Z_k² = Tr T^{2n}/(Tr Tⁿ)² (purity in direction k+1, transverse box with k doubled directions).
   The weighted purity criterion is the same number as Q₄ at fixed (n, β): a trivial rewrite, already stated at log lines ~2012/2063. It is weaker than the equal-threshold sufficient condition R ≤ R* (D82), which is the sense of "weaker" in D88. A itself is the limit statement with strict margin (D80).
2. Interface geometry (counting, BEWIESEN):
   - 16 tori n⁴ and the torus (2n)⁴ have the same 64n⁴ links (bijection by rerouting the closing links).
   - They differ by ΔS on 192n³ − 96n² interface plaquettes:
     - 8 cut hyperplanes × 3·(2n)³ plaquettes each;
     - minus the double crossings, 6 pairs × 16n².
   - Hence Q₄ = ⟨e^{−ΔS}⟩ under the product measure: A is itself a gluing free energy.
   - Jensen gives only e^{−⟨ΔS⟩} with ⟨ΔS⟩ = β(192n³ − …)·P_plaq, because the glued plaquette is Haar-distributed. This is the same as D89 class 1.
3. Decision versus computation:
   - The sign certificate 450Z − 449Z¹⁶ ≥ 0 is equivalent to Q₄ ≥ 449/450.
   - PNP itself shows that decision is not easier in general (T268.3: cost is conserved).
   - There is no gain without an additional structural property.

**The exact missing property (precisely scoped, no impossibility claim).**
- What exact algebra cannot change. Every exact algebraic contraction (basis change, absorption of constants, induction over blocks) leaves the purities P_k invariant. That is the YM form of PNP 268.3 and 270.2.
- What must be certified. The effective support of the directional slab Gibbs states at length ℓ*:
  - Π_k P_k^{w_k} ≥ 449/450, with w = (8, 4, 2, 1);
  - equivalently 1/P_k − 1 ≈ **2**Σ_{j≥1} e^{−ℓ*(E_j−E₀)} to leading order (P = (1+Σx²)/(1+Σx)², x_j = e^{−ℓ*ΔE_j}; refuter correction), each k with its own transverse box.
- This is an **analytic spectral property**: a gap plus counting of states at scale ℓ*, uniformly in a. It is already isolated in T150 §5 / T151 (status OFFEN there).
- T151 splits it into two parts:
  - UV: a-uniform finiteness of the short-time purity defect f(t₀). BEDINGT on Bałaban-type UV stability (EXTERN).
  - IR: tail ≤ e^{−(ℓ−t₀)E*}(e^{f(t₀)} − 1). This needs E*, i.e. spectral information at finite volume ℓ*³.
- The non-abelian input must enter in the IR part: Maxwell violates the threshold, since e^{−2π} > R* (§16).
- BEWIESEN only: P_k is invariant under unitary basis changes and exact absorption of constants. ~~"No algebraic identity can supply this"~~ withdrawn (refuter): invariance does not exclude certification, e.g. an exact character expansion together with positivity can bound Z. Status OFFEN, remark only.

**Verdict.**
- PNP transfer: interpretation only (structural analogy); the inventory is delegated and spot-checked (EXTERN). There is no analytic gain.
- Refuter: core identities confirmed 0.90 (entry as written 0.75); corrections applied.
- The missing property is identified: a-uniform spectral concentration (gap + counting) of the slab transfer operators at ℓ*. T151's UV/IR split is the existing work plan.
- A and B remain OFFEN.
- D80 and D87–D89 are unchanged, except the owner corrections in D89.

### D92 — Owner: "laws that restrict the solution space" (Ward / stability / compensation / decoupling) — reconciliation with prior work (2026-12-12)

**No new mathematics.** This entry reconciles the owner's four-principle table with what the project already found.

**Symmetry (Ward).**
- T038: Ward no-go.
- T133 Satz 5: every exact structure examined there is Maxwell-compatible.
- The scoped consequence is BEWIESEN by the §16 logic. Any constraint that also holds in 4D compact U(1) LGT cannot by itself imply a gap, because that theory has a gapless Coulomb phase at weak coupling (Guth 1980; Fröhlich–Spencer 1982; EXTERN).
- Abelian Ward identities are such constraints. Non-abelian Slavnov–Taylor content is not excluded by this argument.

**Stability (Lieb–Thirring type, Bałaban UV stability).**
- These bound the vacuum energy, i.e. extensive constants.
- Extensive constants cancel exactly in D₄ (D90), so these laws carry no gap information.
- In T151 they enter only the UV part (finiteness of f(t₀)).

**Compensation (renormalisation, PNP T269–T270).**
- D91: exact compensation leaves the purities invariant.

**Decoupling (screening, cluster decomposition, PNP T271 separators).**
- Exponential clustering is equivalent to the gap. Used as a premise it is circular.

**Laws that are genuinely non-abelian (admissible under §16).**
- Positive Ricci curvature of SU(2) (U(1)^k is flat):
  - T103/T104: the Bakry–Émery window is β < 1/15;
  - at blocked scales it is excluded only sub-physically;
  - at the fixed physical scale it is OFFEN.
- The sign of b₀ (asymptotic freedom): perturbative.
- Non-commuting electric operators (Casimir).

**Filter for the planned external question (recommendation).** "Which law holds for SU(2) and provably fails for U(1) or Z_q?" Without this filter, the answers will again yield Maxwell-compatible invariants.

A and B remain OFFEN.

### D93 — Owner: intrinsic progress and compositional stability (ranking, Lyapunov/LaSalle, small gain, dissipativity, Foster–Lyapunov, Ward) (2026-12-12)

**Prediction.** Most principles are already covered in YM. The qualitative ones carry no rate. The quantitative ones need a block condition at the physical scale, which is A. No new closure. Prior 0.8.

**Audit (reused, not re-proved).**

| Principle | Prior result | Status |
|---|---|---|
| Small gain / compositional stability | T062 §3 **as corrected there**: summability Σc_k < ∞ is sufficient only for the dyadic scheme. A **global checkerboard split** with a fixed c_AB ≤ 1 − δ (uniform in L) plus intra-colour tensorisation (Cesi quasi-factorisation, EXTERN) suffices. That is an open Dobrushin-type input, not a summability condition. | corrected citation (refuter) |
| Dobrushin = small gain at site level | T179 Prop. 138 (proof sketch, refuter 0.85): C_ij ≤ β/3, row sum < 1 ⇔ β < 1/6. "Every site bad at weak coupling" is Folgerung 139 (prototype 0.7). T178 Satz 137: spectral W1-Dobrushin. | sketch / prototype; not BEWIESEN |
| Block small gain (finite-size criterion) | `FiniteSize.lean` (S3a). The influence-to-covariance step is EXTERN. | Lean, algebraic part |
| Per-site stability bounds | T153 Satz 68: two-sided extensive bounds per site do not certify the purity defect uniformly in a. | BEWIESEN |
| Contraction direction | T153 Satz 69: contraction transports gaps only from fine to coarse. | BEDINGT (three map classes) |
| Curvature (non-abelian) | T103/T104/T178: Bakry–Émery window β < 1/15, curvature dominance at weak coupling only. | BEWIESEN / OFFEN at the physical scale |
| Ward | T038 no-go; T133 Satz 5 Maxwell-compatible; D92 | BEWIESEN (scope) |
| Well-founded descent (BSD-001) | `Descent*.lean`: 2-descent for Mordell–Weil, number theory. No analytic content for YM. | not transferable |
| PNP-001 | D91: no contraction rate or summable error bound | EXTERN (inventory) |

**New (D93).**
1. **Dissipativity = gap (Lean `dissipation_iff_gap`, D4Bootstrap.lean, exit 0, standard axioms; diagonal form).**
   - The dissipation inequality ⟨(H−E₀)²⟩ ≥ κ⟨H−E₀⟩ holds for all states iff every nonzero eigenvalue of H − E₀ is ≥ κ.
   - Exponential dissipativity with rate κ (storage function V = ⟨H−E₀⟩, unnormalised flow e^{−t(H−E₀)}, rate 2κ) is therefore **exactly** the gap statement, not a route towards it. For the normalised flow, d⟨H⟩/dt = −2Var(H); not covered.
   - Infinite-dimensional transfer: spectral theorem, hand step.
2. **Ranking functions / LaSalle.**
   - In every finite volume, T is compact with a simple top eigenvalue (D88). Convergence e^{−tH}ψ → Ω therefore already holds, and LaSalle adds nothing.
   - Qualitative principles give no rate, hence no threshold.
   - The same conclusions hold for the compact U(1) lattice, whose IR excitation e^{−2π} > R* (D82) violates the threshold.
   - Scope BEWIESEN: no principle without a rate certifies A.
3. **Foster–Lyapunov (drift + minorisation, Rosenthal / Meyn–Tweedie, EXTERN) on P_ψ (D86).**
   - For product kernels and product small sets, the global minorisation constant factorises: ε = Π_i ε_i. This is exponentially small in the number of links (BEWIESEN for product kernels; elementary, since inf over x of a product = product of infs).
   - The **certificate** is then ≲ ε: extensive degradation, the same class as D74. The true gap of a product kernel is the minimum of the per-site gaps; only the certificate degrades. P_ψ is not a product kernel, so this is an analogy (refuter).
   - Local (block) drift versions lead to Dobrushin / T062 (see table).
4. **Collective stability from coupling without single-component stability.**
   - The established mathematical form is the finite-volume criterion (Dobrushin–Shlosman complete analyticity, Martinelli–Olivieri; EXTERN). A condition on a block of size L gives infinite-volume mixing even when single-site Dobrushin fails, as it does here (T179).
   - D80 (Grover) is **analogous** to such a criterion (not identical; refuter).
   - Its block condition at the physical scale is A.
   - A Dobrushin–Shlosman or Cesi block route (T062 checkerboard) has its **own** block condition, which is not A. That condition is an open, non-identical route.

**Maxwell filter for all six classes (§16, scoped).**
- Any principle whose hypotheses hold for the compact U(1) lattice at weak coupling in the Coulomb phase (Guth; Fröhlich–Spencer; EXTERN), and which would imply A there, contradicts R ≥ e^{−2π} > R*.
- The filter admits the non-abelian classes (curvature, Casimir / non-commuting electric fields; controlled only at strong coupling or β < 1/15). It **also admits block criteria** whose block hypothesis fails for U(1): D80 and the T062 checkerboard route (refuter correction; the earlier "only" is withdrawn).

**Verdict.**
- No quantitative progress law towards D₄ ≤ ln(450/449) uniform under refinement could be derived from the six classes.
- A size-direction law exists, and it is D80 (Grover bootstrap, Satz 58 monotonicity of −ln P(T^m)).
- For the refinement direction, the D90 increments ε_j remain the open object.
- **No impossibility claim.** The statements are scoped per class (see above).
- Refuter: research 0.70; corrections applied.
- Open, admissible route besides D80: the checkerboard block condition (T062 corrected).
- A and B remain OFFEN.
- Next probe: state the checkerboard block condition for YM explicitly (c_AB^G for collared even/odd blocks in the gauge-invariant sector) and compare it with A.

### D94 — Owner: hypocoercivity, passivity, skew coupling, collective coercivity, Knabe / detectability lemma (2026-12-12)

**Prediction.**
- Knabe and the detectability lemma are already covered (T111, T013 §29). Hypocoercivity only converts an existing Poincaré input of the configuration measure (square-root law). Collective coercivity of the Hamiltonian sum is the D82 situation.
- No closure. Prior 0.8.

**Three dynamics, kept apart (binding).**
- (H) Physical Hamiltonian H_KS = H_E + H_B (Kogut–Susskind), or the transfer T (Lüscher) with H = −log T: the object of A and B.
- (E) Euclidean evolution: imaginary time, i.e. powers of T. The spectrum is that of (H).
- (S) Auxiliary stochastic dynamics on SU(2)^links with the Wilson measure as invariant measure:
  - overdamped Glauber/Langevin (generator −S with S = Σh_B, T111);
  - underdamped (kinetic) Langevin.
  - Its gaps are **not** spectral data of (H).
- **Proven link (standard, hand proof):** by reflection positivity, Euclidean decay ⟨F θ_t F⟩_c ≤ C_F e^{−mt} for all F implies gap(H) ≥ m. This follows from the spectral representation ⟨F,(Tᵗ − P_Ω)F⟩ = Σ_{j≥1} λ_jᵗ|⟨F, e_j⟩|². The converse direction and any equality of the gaps (S) ↔ (H) are **not** assumed.

**Audit (reused).**
- **Knabe / detectability lemma:**
  - T013 §29 / D85: these need frustration freeness. The KS Hamiltonian is frustrated. BEWIESEN, elementary: the unique gauge-invariant joint minimiser of all E_ℓ² is the constant function, and it is not a minimiser of the plaquette terms; the multiplication operator 1 − ½tr U_p has no eigenvectors.
  - T111 applies Knabe to the frustration-free projectors h_B = I − E[·|U_{Bᶜ}] of dynamics (S):
    - Prop 4.1 (Knabe with deficit): BEWIESEN. Lean `LocalPoincareKnabe.lean` checks the scalar algebra only; the operator steps are by hand.
    - Thm 4.3 (Gaussian/Maxwell patch gap O(m⁻²)): BEWIESEN, an obstruction for that class.
    - Thm 6.2: universal projector certificates are impossible, so model-specific relations are needed.
    - The a-uniform deficit bound remains OFFEN.
  - T111 Cor 1.2 (:24–27): for the KS ground-state measure Ω² with Dirichlet form 𝒟 (not the Wilson measure of (S)), BEDINGT on a finite continuum gap Δ, an a-uniform constant C★ in lattice units would force Δ_phys → ∞. By analogy, regulator-uniform estimates must be stated in physical units (refuter correction: attribution).
- **Collective coercivity of H_E + H_B:**
  - Weyl / D82: gap(H) ≥ gap(H_E) − (⟨Ω_E|H_B|Ω_E⟩ − λ₀(H_B)).
  - The correction term is extensive, since ⟨H_B⟩ is the Haar average over 3n³ plaquettes. So this bound fails, already recorded in D82 ("electric part alone fails").
  - H_B alone is a multiplication operator with no gap.
  - The collective gap of the sum is real (expected), but operator comparison does not see it.
- **Skew coupling / exact energy cancellation:** (H) and (E) are self-adjoint, with no skew part; T ⪰ 0. Skew terms occur only in (S), as the Hamiltonian transport of underdamped Langevin. T043: the sinh part is skew (Witten-Laplacian route; gauge obstruction there).
- **Passivity-based interconnection:** an interconnection of passive systems is passive, so storage is non-increasing. That gives stability without a rate, i.e. the D93 LaSalle case (qualitative). A rate needs strict passivity margins; at the site level these are the Dobrushin gains, which are bad at weak coupling (T179, prototype).

**New: the quantitative effect of kinetic coupling (Lean `kinetic_rate_le_sqrt`, D4Bootstrap.lean, exit 0, standard axioms).**
- Linear mode: drift [[0,1],[−ω², −γ]]. Eigenvalues satisfy λ₁λ₂ = ω².
- If Re λᵢ ≤ −r for both, then **r ≤ ω**. The bound is attained at γ = 2ω, a double root −ω (hand step).
- The overdamped rate is ω²/γ.
- So hypocoercive coupling improves at most from ω² (unit friction) to ω, the square-root law. The comparison depends on normalisation (unit mass and friction). The rate ω²/γ is exact for the overdamped SDE and is the large-γ limit of the slow underdamped root. At γ = 2ω the Jordan block adds a factor t. **It creates no rate when ω = 0.**
- In lattice units, ω_lat = m·a, so the kinetic rate is O(a) and the overdamped rate O(a²). Both vanish, and regulator uniformity exists only in physical units.
- Status:
  - BEWIESEN for linear (Gaussian) modes, which includes the Maxwell control;
  - for non-Gaussian measures, Dolbeault–Mouhot–Schmeiser give a rate ≥ c·λ_P/(1 + ‖∇²S‖ + …) (EXTERN, not read). ~~With ‖∇²S_W‖ ∝ β the bound degrades further~~ withdrawn: λ_P scales with β in the same coordinates, so the ratio is OFFEN (refuter).
- Consequence: hypocoercivity transports an existing Poincaré input of the Wilson measure in physical units, the OFFEN row of T111, into (S). Through Euclidean decay and reflection positivity it reaches gap(H). For Gaussian modes it cannot produce that input (BEWIESEN). Outside them this is a Vermutung. The step from an a-uniform Poincaré gap of (S) to Euclidean decay with a rate in physical units is not referenced (EXTERN/OFFEN).

**Application to the obligations.**
- A: finite-volume spectral concentration of T at ℓ*.
- Via (S) → Euclidean decay → (H), A would follow from a Poincaré constant of the 4D Wilson measure in physical units, uniform in a. That is T111 OFFEN; this is not a new obligation, it is the existing one.
- None of the five principles supplies it from the coupling alone. Scope: Gaussian square-root law BEWIESEN; frustration BEWIESEN; Weyl comparison extensive (D82).

**Verdict.**
- Audit: covered. New: the square-root law (Lean).
- No closure of A or B, and no impossibility claim beyond the stated scopes.
- Refuter: confirmed 0.82; corrections applied.
- A and B remain OFFEN.

### D95 — Owner: close the T062 block-coupling route; Frobenius commutator separation (2026-12-12)

**Owner's correction to the filter (accepted).** The admission filter must not keep only SU(2). The target is every compact simple group (SU(N), SO(3), …). The correct criterion is order dependence, i.e. the group commutator, not sign changes; an abelian phase interferes destructively too. The D92 wording "SU(2) versus U(1)" is replaced by "non-abelian compact simple G versus abelian groups".

**Prediction.**
- The checkerboard construction with collars avoids the T113 crossing saturation geometrically.
- The block estimate c ≤ 1 − δ, uniform in L and a, implies a physical mass gap (so it is at least as strong).
- The Frobenius factor is a β = 0 quantity that degenerates towards 1 at weak coupling.
- Prior 0.7.

**1. Frobenius commutator identity (owner; checked, BEWIESEN by hand).**
- ∫χ_ρ(UAU⁻¹B)dU = χ_ρ(A)χ_ρ(B)/d_ρ (Schur).
- Hence ∫∫χ_ρ(UVU⁻¹V⁻¹)/d_ρ = (1/d_ρ²)∫|χ_ρ(V)|² = 1/d_ρ².
- Values: SU(2) fundamental 1/4; d = 3 gives 1/9; abelian groups 1.
- **Scope: independent Haar measure, i.e. β = 0.**

**2. Degeneration at weak coupling (new; Lean `comm_le_dev`, D4Bootstrap.lean, exit 0, standard axioms).**
- In every normed ring, ‖UV − VU‖ ≤ 2‖U−1‖‖V−1‖. With K − I = (UV − VU)(VU)⁻¹ for unitaries this gives ‖K − I‖ ≤ 2‖U−1‖‖V−1‖.
- For gauge-invariant **small** holonomies (plaquettes, ‖U_p − 1‖ = O(β^{−1/2}) in probability), the commutator effect is O(β⁻¹). Its Wilson expectation tends to the abelian value 1 as β → ∞.
- **The order dependence therefore acts at lattice scale only perturbatively. A non-abelian separation of order 1 can only live at loops of physical size**, whose holonomies are not near I.
- Status:
  - the norm inequality is BEWIESEN (Lean);
  - the O(β^{−1/2}) plaquette concentration is BEDINGT (T112 Lemma 2.1, ε_β);
  - the statement at physical scale is OFFEN.

**3. Recovered prior results (reused).**
- T062 §1–2 two-block inequality and the cover condition (BEWIESEN).
- T062 §3 correction: global two-colour split, fixed δ, plus intra-colour tensorisation suffices (Cesi, EXTERN). Summability is needed only for the dyadic scheme.
- T062 §2 restricted to the gauge-invariant sector: c^G = 1 if (A∪B)ᶜ contains a closed loop.
- T113:
  - Thm 2.1, crossing saturation c ≥ 1 − C_ρε_β (BEWIESEN);
  - Cor 3.2, every box/shell cover has 24 crossings: the Schur sum is WIDERLEGT at weak coupling;
  - chain inequality ρ(X₀,X_k) ≤ Πρ (BEWIESEN).
- T111 (Knabe with deficit), T179 (Dobrushin β < 1/6, prototype), `FiniteSize.lean`.

**4. Checkerboard construction with collars (new, BEWIESEN, geometric/locality).**
- Setup: blocks of side b, collar w ≥ 1; A = all even collared blocks, B = all odd ones (parity of the sum of the block coordinates); Z = A ∩ B is the overlap.
- (a) Each core (A∖B, B∖A) ends at distance ≥ w from the face. So cores of different colour are ≥ 2w ≥ 2 apart.
  - No vertex is incident to both cores, so a T113 crossing is impossible.
  - No plaquette contains links from both cores. By locality of the Wilson action, **σ(A∖B) and σ(B∖A) are exactly conditionally independent given σ(Z)**: the conditional Friedrichs angle given Z is 0.
- (b) In d = 4, blocks of the same colour meet at codimension-2 faces (diagonal neighbours). With collars, same-colour blocks overlap, so intra-colour factorisation fails exactly there.
  - Fix: a 2⁴ = 16 colouring by the parity of each coordinate gives disjoint, separated same-colour collared blocks if w < b/2. Intra-colour independence is then exact given the rest (locality).
  - The price is a 16-colour composition instead of two blocks.
- (c) Therefore the **entire** quantitative content sits in the **unconditional** coupling: the maximal correlation c between σ(cores of one colour) and σ(cores of the other colour) across the overlap, uniform in L (and a).
- (d) The gauge-invariant sector: A and B are connected (corner overlaps). They contain large Wilson loops, including loops winding around the torus. Hence c^G is not reducible to local plaquette observables.

**5. Connection to the physical transfer gap (hand derivation, partly EXTERN).**
- (i) c ≤ 1 − δ uniform in L, plus the composition (T062 §3 / 16 colours), gives a Poincaré inequality for the block dynamics (S) with a constant ≲ 1/δ. BEDINGT: Cesi quasi-factorisation, EXTERN.
- (ii) A uniform gap γ of a local block dynamics with range ~b, together with finite propagation speed (Lieb–Robinson type for Markov semigroups), gives |Cov(F,G)| ≤ C e^{−m·dist}, with m ≳ γ/b in lattice units. EXTERN (Martinelli–Olivieri-type); not read, not proved here.
- (iii) Reflection positivity: Euclidean decay with rate m for all F gives gap(H) ≥ m (finite volume, T ⪰ 0, trace class; hand proof, D94; refuter confirmed).
- Chain: c ≤ 1 − δ (uniform, blocks of **physical** size b_phys) ⟹ gap(H) ≳ δ/b_phys. BEDINGT on (i) and (ii).
- So an auxiliary gap is not used as a physical gap: the transfer goes through Euclidean decay plus RP.

**6. Negative controls and the scope of the route (precise).**
- By contraposition of 5: in a provably gapless model (compact U(1) Coulomb phase, Guth / Fröhlich–Spencer, EXTERN; Z_q for q ≥ 5 in its massless intermediate phase, EXTERN), **c ≤ 1 − δ uniform in L must fail for every fixed block size**. BEDINGT on 5 (i)–(ii).
  - The negative controls therefore hold structurally and are not assumed.
- The same chain shows that the uniform block estimate **implies** a physical mass gap in infinite volume. The T062 route is independent of A, but it is not weaker than a mass-gap statement at scale b_phys.
- Deriving c ≤ 1 − δ from the Wilson interaction requires:
  - at lattice scale: §2, order dependence only O(β⁻¹), weak;
  - at physical scale: the crossover again.
- No proof of c ≤ 1 − δ uniform in a was obtained.
- A quantitative bound exists only at strong coupling (Dobrushin β < 1/6, T179, prototype). It is uniform in L, not in a.
- **No impossibility claim for SU(N).**

**Verdict.**
- Delivered:
  - checkerboard geometry: crossings excluded, exact conditional independence, 16-colour fix (BEWIESEN);
  - commutator degeneration (Lean);
  - the transfer chain block estimate → gap(H) (BEDINGT, with EXTERN steps named).
- Not delivered: c ≤ 1 − δ uniform in a. That is OFFEN, and it is at least as strong as a physical mass gap.
- A and B remain OFFEN.
- Next probe: prove step 5 (ii) (block gap → Euclidean decay with an explicit rate) in finite range, as a Lean scalar skeleton plus a hand proof, since it is the only unpublished link in the chain.

### D96 — Owner: order-averaging attenuation ‖½(UV+VU)ψ‖² = ‖ψ‖² − ¼‖[U,V]ψ‖²; transfer to the Wilson measure (2026-12-12)

**Prediction.**
- The identity and the Haar value (1+d⁻²)/2 are correct.
- Under the Wilson weight the attenuation degenerates like O(1/β). The plaquette is exactly the commutator of the transports in "constant fields", so the Wilson action suppresses precisely this effect.
- Prior 0.8.

**1. Identity (BEWIESEN).**
- Lean `order_average_identity` (D4Bootstrap.lean, exit 0, standard axioms; parallelogram law in a real inner product space with ‖UVψ‖ = ‖VUψ‖ = ‖ψ‖).
- The complex case follows via the realification.

**2. Haar value (owner; checked by hand, BEWIESEN).**
- E‖[U,V]ψ‖² = 2‖ψ‖² − 2Re⟨ψ, E ρ(K′)ψ⟩, with K′ = V⁻¹U⁻¹VU.
- Schur: E_U ρ(U⁻¹VU) = χ(V)/d · I. Then E_V χ(V)ρ(V⁻¹)/d = I/d².
- Hence E‖[U,V]ψ‖² = 2(1 − d⁻²)‖ψ‖², and E‖½(UV+VU)ψ‖² = (1+d⁻²)/2 · ‖ψ‖².
- Values:
  - SU(2): sup over nontrivial irreducible representations = 5/8 (at d = 2);
  - d = 3: 5/9;
  - abelian: 1, so the Maxwell/Z_q filter holds algebraically.

**3. Transfer to the Wilson measure: an exactly solvable test (new).**
- Model: SU(2)², weight e^{(β/2)tr K}, K = UVU⁻¹V⁻¹. This is 2D SU(2) LGT on the 1×1 torus, where the plaquette is exactly the commutator.
- The law of K is invariant under simultaneous conjugation, so E ρ(K) = E[χ(K)/d]·I. Hence the attenuation is **(1 + E_β[χ_f(K)/2])/2**.
- Exact (character expansion with the Frobenius density Σ_j χ_j(K)/d_j):
  E_β[χ_f/2] = Σ_j d_j c_j (1/(d_j+1) + [d_j>1]/(d_j−1)) / (2Σ_j c_j), with c_j = 2I_{d_j}(β)/β.
- Rust `solver/ym_su2_commutator_beta.rs` (sha256 prefix fe5b3d474b1e38f3; check Σd²c_j = e^β to 1e-9):

| β | 0 | 0.5 | 1 | 2 | 4 | 8 | 16 | 32 |
|---|---|---|---|---|---|---|---|---|
| E[χ/2] | 0.2500 | 0.3765 | 0.4826 | 0.6348 | 0.7856 | 0.8858 | 0.9411 | 0.9700 |
| attenuation (1+E)/2 | 0.625 | 0.688 | 0.741 | 0.817 | 0.893 | 0.943 | 0.971 | 0.985 |

- 1 − E ≈ 0.96/β at large β. The attenuation vanishes like ≈ 0.48/β.
- Status: the formula is BEWIESEN by hand; the values are certified to f64 accuracy (a check, not interval arithmetic).

**4. Consequence for YM-001 (precisely scoped).**
- (a) **The Wilson action penalises exactly the commutator.** For a plaquette in "constant fields", U_p = K(U,V), with weight e^{(β/2)tr U_p}. The non-abelian attenuation is therefore suppressed by the dynamics itself. It is maximal at β = 0 (5/8) and O(1/β) along the trajectory β → ∞. This agrees with D95 §2 (`comm_le_dev`).
- (b) At lattice scale the effect is perturbative, O(g²). An order-1 attenuation can only come from holonomies of loops of **physical** size, whose distribution at the physical scale is not near I. That is again the crossover.
- (c) Physical sector: link variables are commuting multiplication operators in the KS Hilbert space. The UV/VU order acts on colour indices, which in gauge-invariant states appear only through closed loops (traces). So the identity acts physically as "attenuation of loop observables by enclosed curvature", and that is the Wilson-loop / curvature dependence. Status of this interpretation: OFFEN/interpretation.
- (d) The missing step can be stated precisely, with no new obligation: a lower bound on E_β[1 − χ(K_ℓ)/d] for the commutators K_ℓ of transports around loops of physical size ℓ, uniform in a. By the Wilson-loop relation this is related to a lower bound on loop disorder at physical scale (area-law type). OFFEN; it is not implied by anything proved here.

**Verdict.**
- The identity and Haar value are CONFIRMED (Lean plus hand proof).
- The exactly solvable transfer shows the effect is suppressed at weak coupling (O(1/β)) and lives only at physical scale.
- No uniform bound for YM. A and B remain OFFEN.

**Refuter corrections to D95** (2026-12-12; verdict prototype; confidence 0.85 for §1, Lean and geometry, 0.7 overall)
- §1 Frobenius, Lean `comm_le_dev` and the geometry are CONFIRMED.
  - Geometry was checked with scratchpad geo.py for d = 2/4, b = 4–6, w = 1–2, with 2 and 16 colours.
  - Unstated assumptions: ℓ∞ collars and an even number of blocks per direction.
- The scale is ε_β = (2 log β + 18.5)/β, not O(β⁻¹). Plaquette holonomies are gauge-covariant, not gauge-invariant.
- Step 5(ii) needs a local dynamics. Only the 16-colour scheme supplies one.
  - ~~"two-colour split suffices"~~ (§3) contradicts §4(b).
  - §4(c) and §5 must use the 16-colour c.
  - The result reads gap(H) ≳ f(δ)/b_phys, not δ/b_phys.
- The contraposition holds only conditionally.
  - ~~"hold structurally"~~.
  - The Z_q threshold q ≥ 5 is not established. Fröhlich–Spencer give large q only (EXTERN).
- The verdict line ~~"at least as strong as a mass gap"~~ is BEDINGT on 5(i)–(ii).
- ~~"order-1 non-abelian separation only at physical size"~~ is now OFFEN. Perimeter-law fluctuations make holonomies O(1) already at ℓ ~ O(β) lattice units.
- Measure scope: T062 ν is the 3D KS ground-state measure. The exact conditional independence holds only for the 4D Wilson Gibbs measure. No conflict with T113.

**Refuter corrections to D96** (verdict confirmed for §1–3; confidence 0.92)
- The Lean proof, the Schur derivation and the exact character formula were reproduced independently.
  - Independent checks: scipy series, class-angle quadrature and MC with 2·10⁶ samples.
- The asymptotic coefficient was wrong.
  - β(1−E) = 0.962 at β = 32, 0.994 at 10³ and 0.998 at 10⁴, so 1−E ~ 1/β.
  - The attenuation defect is ~0.5/β (not 0.48/β).
- The β = 0 Rust line is a hard-coded print, not computed.
- 4(a): "Wilson penalises exactly the commutator" is model-scoped (constant fields, 1×1 torus).
- ~~4(b) "order 1 only at physical scale"~~ is OFFEN, a heuristic.
- 4(c) is correctly OFFEN: the matrix entries commute, the colour products do not.

### D97 — Owner: two-plaquette commutator attenuation under the Wilson measure (2026-12-12)

**Claim (owner).** In d = 4, SU(2), with S = β Σ(1 − ½ tr U_p):
- For two plaquette holonomies U, V based at one point, with exclusive links ℓ₁ ∈ U∖V and ℓ₂ ∈ V∖U:
  E_β|u×v|² ≥ 6/(4+6β)²,
  so E_β‖½(UV+VU)ψ‖² ≤ (1 − 6/(4+6β)²)‖ψ‖².
- Cumulatively, E Π f_i ≤ (1−c)^N, with f_i = 1 − |u_i×v_i|² and c = 6/(4+6β)².

**Prediction.** At β = 0 the bound must equal the exact Haar value E|u×v|² = 9/16 − 3/16 = 3/8 = 6/16.
The single-link inequality (4+‖h‖)E_h y² ≥ 1 should be sharp only at ‖h‖ = 0.

**Check (Claude).**
1. Conditional link law. Each link lies in 6 plaquettes. Its weight is ∝ e^{h·q} on S³ ⊂ ℝ⁴ with ‖h‖ ≤ 6β. CONFIRMED.
   - This uses the ½ tr convention. With β Σ Re tr U_p (no ½), ‖h‖ ≤ 12β and the constant changes.
2. Integration by parts. On S³, with y = e·q for e ⊥ h and x = q·ĥ:
   - ∇_S y·∇_S(h·q) = −‖h‖xy and Δ_S y = −3y.
   - Hence 1 = E_h[(4+‖h‖x)y²] and E_h y² ≥ 1/(4+‖h‖). BEWIESEN (hand derivation).
3. Gap in the owner's text. The cross-product step needs 2 directions for u and 3 for v. Those planes are not ⊥ h in general; with only the ⊥ h directions one gets 2/(4+6β)² at best. Closed as follows (BEWIESEN, hand derivation):
   - Write e = aĥ + bf with f ⊥ h. Reflecting f → −f preserves μ_h, so E[xz] = 0 and E y² = a²E x² + b²E z².
   - The marginal density of x is ∝ cosh(kx)(1−x²)^{1/2} in its even part. Both x² and cosh(kx) are increasing in |x|. By Chebyshev's association inequality, E_k x² ≥ E_0 x² = 1/4.
   - Rotational symmetry gives 1 = E x² + 3E z², so E z² ≤ 1/4 ≤ E x².
   - Therefore E_h(e·q)² ≥ E z² ≥ 1/(4+‖h‖) for every unit e.
   - EMPIRISCH: solver/ym_su2_s3_tilt_moments.rs (Simpson, n = 2·10⁵, k = 0…600).
     - min (4+k)·min(Ex², Ez²) = 1.000000 (at k = 0). E x² ≥ 1/4 at every k.
     - (4+k)E z² peaks at 1.30 (k = 2) and → 1 as k → ∞.
4. Two-plaquette bound.
   - Write U = A₁q₁A₂ (an SO(4) isometry of q₁, including reversed orientation via q̄). Then U ~ μ_{h′} with ‖h′‖ ≤ 6β, given all links except ℓ₁.
   - |u×v|² = |v|² Σ_{i=1,2}(U·e_i)², with e_i ⊥ 1 and ⊥ v.
   - Tower property: E|u×v|² ≥ (2/(4+6β))E|v|². Then, conditioning on all links except ℓ₂, E|v|² ≥ 3/(4+6β).
   - The joint measure is used throughout; no independence is assumed. Result: 6/(4+6β)². BEWIESEN, after the fix in 3.
   - At β = 0 the bound equals the Haar value 3/8. Prediction met.
5. Commutator identity. UV − VU = (0, 2u×v), so ¼[U,V]†[U,V] = |u×v|²I. CONFIRMED.
   - Gauge-invariant form: ½χ(UVU⁻¹V⁻¹) = 1 − 2|u×v|².
   - So the result is the Wilson-loop bound ⟨1 − ½W(C)⟩ ≥ 12/(4+6β)² for the figure-eight commutator loop C.
   - f = (1 + ½W(C))/2 is exactly the D96 attenuation quantity.
6. Cumulative bound.
   - Let g = Π_{i<N} f_i ∈ [0,1].
   - E[g|u_N×v_N|²] ≥ (2/(4+6β))E[g|v_N|²] ≥ c E[g], provided g does not depend on ℓ₁ᴺ or ℓ₂ᴺ.
   - Valid under a triangular exclusivity condition: the exclusive links of pair N appear in no plaquette of pairs i < N. BEWIESEN.
   - Owner's numbers checked:
     - c(β=1) = 0.06, c(2.4) = 0.017722, c(10) = 0.001465, c(100) = 1.645e-5.
     - N = 345 at β = 2.4 gives e^{−6.11} ≈ 1/450 (D80 threshold). This match is numerical only.

**Scope / YM-relevance (OFFEN, not refutations).**
- (a) Lattice scale, 1/β² per pair. This is the correct order: the true |u×v|² ~ |u|²|v|² ~ β⁻². The bound is not lossy in the exponent.
- (b) Direction of the bound.
  - E Π f ≤ e^{−cN} is a suppression (upper) bound. A needs a lower bound on Q₄. So it cannot enter D80 directly.
  - It can enter only where an upper bound is needed: the D95 core correlation c ≤ 1−δ (16-colour).
- (c) Extensivity.
  - If N ∝ bulk volume, the product is a bulk effect. Bulk effects cancel in Q₄ (D90: only volume constants cancel, D89: interface).
  - On the interface, N ~ (ℓ*/a)³ and c ~ 1/log²(1/a), so Nc → ∞. The bound does not saturate; it does not bound any physical quantity by itself.
- (d) Π f_i is an expectation of a product of scalar loop observables, not the norm of a product of averaged operators.
  - In KS the link entries commute as multiplication operators (D96 4(c)), so the transfer operator does not realise the order averaging.
  - The majorisation Π f ↔ block coupling is the open transfer step.
- (e) Maxwell/Z_q: c = 0 exactly (abelian). The negative control is passed.

**Verdict.**
- D97 is BEWIESEN (hand derivation): E_β|u×v|² ≥ 6/(4+6β)² and E Π f_i ≤ (1−c)^N under triangular exclusivity. Gap 3 is closed by the association argument.
- No Lean proof; S³ integration by parts is not formalised.
- Connection to T062/D80 is OFFEN. A and B remain OFFEN.

### D98 — Owner: closed form for the 1×1-torus commutator attenuation (2026-12-12)

**Claim (owner).** Set s = |u×v|², so that ½χ(UVU⁻¹V⁻¹) = 1−2s. Under Haar measure s has density p(s) = (4/π)arccos√s. With weight e^{β(1−2s)} the owner obtains:
- E_β s = 1/(2β) − (I₀−I₁)/(2(e^β − I₀));
- E_β s = 1/(2β) − 1/(4√(2π)β^{3/2}) + O(β⁻²);
- β E_β s → ½.

**Check (Claude).**
- p(s) is normalised: ∫₀¹ arccos√s ds = π/4, via the substitution s = cos²t.
- Z ∝ (e^β − I₀)/β implies the stated E_β s through d log Z/dβ = E[1−2s]. Algebra checked by hand.
- EMPIRISCH: solver/ym_su2_commutator_closed_form.rs (Simpson, n = 4·10⁵, log-space Bessel series).
  - Closed form and quadrature agree to 8 digits for β ∈ {0.5, 1, 2, 8, 32, 100, 1000}.
  - 1−2E s reproduces the D96 table (0.3765, 0.4826, 0.6348, 0.8858, 0.9700).
  - β E s = 0.4808, 0.4896, 0.4968 at β = 32, 100, 1000. The two-term asymptotic agrees to 1e-7 at β = 1000.
- CONFIRMED. The D96 coefficient is replaced by the exact limit β E s → ½ (attenuation factor (1+E[χ/2])/2 = 1 − E s, defect E s ~ 1/(2β)).
- Lean: OFFEN. Bessel identities are not formalised.

**Scope.**
- (a) Toy model: the 1×1 torus, with the weight on the commutator itself. This is not the 4D Wilson system. D97 gives the 4D two-plaquette bound, which is of order β⁻².
- (b) "Polynomial in β" means logarithmic in a. Asymptotic freedom gives β ~ (const)·log(1/a). The per-element defect therefore decays like 1/log(1/a), while the number of degrees of freedom per physical volume grows like a⁻⁴.
- (c) The owner's "collective compensation" question is OFFEN. It is not answered by counting:
  - Bulk-extensive contributions cancel in Q₄ (D89/D90). Only interface or physical-loop contributions count.
  - The question is equivalent to asking whether the attenuation of loops of fixed physical size stays a-uniformly ≥ δ > 0. This is the dimensional-transmutation content of the gap problem itself, not a separate lemma.
- A and B remain OFFEN.

**Refuter corrections to D97** (2026-12-12; verdict confirmed for the mathematics; confidence 0.90; no Lean proof)
- Steps 1–6 were re-derived independently.
  - ℓ₁ ∉ V and ℓ₂ ∉ U are sufficient. Shared links or a shared third plaquette do no harm.
  - A common base point is needed only for gauge invariance.
- EMPIRISCH, heat-bath Monte Carlo (solver/ym_su2_twoplaq_mc.rs; 4⁴ lattice, 2000 sweeps; plaquette 0.244 and 0.634):
  - β = 1: E|u×v|² = 0.345 against the bound c = 0.060;
  - β = 2.4: 0.180 against c = 0.0177.
  - The bound holds with a 5.8× and a 10× margin, both for disjoint plaquettes and for plaquettes sharing a link.
- Prediction corrected: ~~"sharp only at ‖h‖ = 0"~~. The bound is also asymptotically sharp as ‖h‖ → ∞ ((4+k)E z² → 1).
- (a) corrected: ~~"not lossy in the exponent"~~.
  - The order β⁻² is right, but the constant is about 9× too small, and in e^{−cN} that factor sits in the exponent.
  - The N = 345 ↔ 1/450 match is coincidental.
- (b) reframed.
  - The base result is a lower bound on ⟨1 − ½W(C)⟩, which is the direction D96 wants.
  - It does not close the gap because it is lattice-scale and vanishes as a → 0 (not a-uniform), not because of its direction.
  - Only the product form E Π f ≤ e^{−cN} is an upper bound.
- Next probe: Lean formalisation of the S³ integration by parts.

### D99 — Owner: from the scalar product to the operator norm, M_i†M_i = f_i I (2026-12-12)

**Claim (owner).**
- For M_i = ½(U_iV_i + V_iU_i) in the SU(2) fundamental representation, M_i†M_i = f_i I. Hence A_N = M_N⋯M₁ satisfies A_N†A_N = (Π f_i) I.
- E‖A_N‖² ≤ (1−c)^N.
- ‖E A_N‖ ≤ exp(−3N/(4+6β)²). This also holds with arbitrary unitaries inserted between the factors.

**Check (Claude).**
1. **M_i†M_i = f_i I — BEWIESEN.**
   - Lean `order_average_norm` (D4Bootstrap.lean; `ring`; standard axioms) proves |M|² + |u×v|² = |U|²|V|², the Euler four-square identity split into its symmetric and antisymmetric parts.
   - M is a real quaternion, so M†M = |M|²I. Hence M_i = √f_i·W_i with W_i ∈ SU(2), and A_N = √(Π f_i)·W.
   - The chain identity holds pointwise and is trivial once the factors are scaled unitaries. Inserted unitaries are harmless. CONFIRMED.
2. **Expectation bounds — CONFIRMED.**
   - E‖A_N‖² = E Π f_i ≤ (1−c)^N by D97.
   - Jensen and Cauchy–Schwarz give ‖E A_N‖ ≤ E‖A_N‖ ≤ (E Π f)^{1/2} ≤ e^{−cN/2}.
   - Owner's table (β = 2.4, cN/2 exponent): 0.4122 / 0.0470 / 0.002211 / 0.000142 reproduced. For N = 2000 the bound is ≈ 2.0e-8.
3. **SU(2)-specific — scope correction.**
   - Scalar M†M comes from the quaternion algebra: every real combination of SU(2) elements is a scaled SU(2) element.
   - Counterexample for SU(3): take U and V in an embedded SU(2) block with [U,V] ≠ 0. Then ¼[U,V]†[U,V] vanishes on e₃ but not on the block, so M†M = I − ¼[U,V]†[U,V] is not scalar.
   - For SU(N≥3) and SO(3) only a quadratic-form version holds (D96 identity); the norm chain becomes submultiplicative instead of exact. Per the owner's admission filter (all compact simple G) this is OFFEN for G ≠ SU(2).
4. **Information content.**
   - Pointwise, ‖A_N‖² = Π f_i = Π (1 + ½W(K_i))/2, a product of gauge-invariant loop observables. The operator form adds no information beyond D97 for SU(2).
   - If all loops are based at one point, then by gauge invariance and Schur, E A_N = (E ½tr A_N) I. So ‖E A_N‖ is a composite-Wilson-loop expectation.
5. **Maxwell but-for control (important).**
   - Two versions of the bound behave differently under the abelian control:
     - The pointwise statement E‖A_N‖² = E Π f is mechanism-specific: for U(1) and Z_q, f ≡ 1.
     - The averaged ‖E A_N‖ is not. Long composite loops decay by the perimeter law in every phase, including Maxwell (massless) and the deconfined/perturbative regime.
   - ~~Hence any majorisation "block coupling ≤ F(‖E A_N‖)" would prove a gap for Maxwell. That contradiction excludes it, so the transfer must use the pointwise, non-abelian-specific quantity Π f_i, not ‖E A_N‖.~~
   - ~~Scoped to the class of bounds that depend on ‖E A_N‖ alone. Not an impossibility claim for D95.~~
   - Withdrawn by the refuter (see below).
6. **Occurrence in the D95 block coupling — OFFEN.**
   - The physical transfer operator acts on L²(G^links)^gauge. There, holonomy chains enter only as multiplication operators (Wilson loops); the order averaging is not realised dynamically (D96 4(c)).
   - A link to the D95 core correlation would need c ≤ 1−δ expressed through covariances of observables controlled by Π f_i.
   - The owner's caution applies: untouched degrees of freedom (abelian-like directions, u ∥ v) give f = 1. Π f_i small on average does not bound the full block operator.

**Verdict.**
- Operator identity and bounds: BEWIESEN (SU(2); Lean for the algebraic core).
- Scope: SU(2) only; the general-G form is OFFEN.
- Usable for D95 only in its pointwise form (Maxwell control); identification with the block coupling is OFFEN. A and B remain OFFEN.

**Refuter corrections to D99** (2026-12-12; items 1–4 confirmed, confidence 0.85; item 5 killed, confidence 0.75)
- Items 1–2: the bounds E Π f ≤ (1−c)^N and ‖E A_N‖ ≤ e^{−cN/2} are BEDINGT on D97's triangular exclusivity and on the D97 hand proof (no Lean). They are not plain BEWIESEN.
  - The step M†M = |M|²I for a real quaternion is by hand.
  - Table re-derived: 0.41226 / 0.047026 / 0.0022114 / 0.00014180; N = 2000: 2.01e-8.
- Item 3 is CONFIRMED with an explicit check (solver/ym_d99_nonscalar_check.rs):
  - SU(3) block embedding: M†M = diag(0.75, 0.75, 1).
  - SO(3) adjoint: off-diagonal entries 0.25.
  - (1 + ½tr K)/2 = f = 0.75.
- Item 4 is CONFIRMED. ½tr A_N is an average of 2^N Wilson loops.
- Item 5 is WIDERLEGT as stated.
  - In U(1), A_N = W(∂Σ). A flat L×L tiling, paired along rows, satisfies triangular exclusivity and has |∂Σ| ≈ 4√(2N).
  - In the Coulomb phase the perimeter law then gives decay exp(−O(√N)), much slower than the SU(2) bound e^{−cN/2}. So ‖E A_N‖ does separate SU(2) from Maxwell on compact configurations, as an area-versus-perimeter test.
  - The Maxwell exclusion survives only for configurations with |∂Σ| ∝ N.
- Addition to item 6: on compact configurations ‖E A_N‖ tests confinement-type decay. Confinement does not imply a mass gap (and the converse fails too); this link is OFFEN.
- Next probe (EMPIRISCH): Monte Carlo of the flat-tiling A_N for U(1) Villain against SU(2), measuring √N versus N decay.

### D100 — Owner: interaction-induced spectral splitting; adjoint commutator coercivity (2026-12-12)

**Claims (owner).**
- (1) For H(k) = [[vk, m], [m, −vk]], H² = (v²k² + m²)I and the gap is 2|m|.
- (2) For U = u₀I + i u·σ and X = x·σ, ‖[U,X]‖²_HS = 8|u×x|². Then E_β‖[U,X]‖²_HS ≥ 8/(4+6β)·‖X‖²_HS for a plaquette holonomy with an exclusive integrated link, where X may depend on all other links. The constant is 2, 0.8, 0.4348, 0.125, 0.013245 at β = 0, 1, 2.4, 10, 100.
- (3) Programme: show H_eff² ≥ H_ref² + C_NA with C_NA ≥ 0 derived from YM.
- (4) Correction to an external answer: d/dx[(1+x)e^{−x}] = −x e^{−x}, so no barrier.

**Check (Claude).**
1. **(1) is correct and elementary.** The mechanism is exactly the anticommutation {vkσ_z, mσ_x} = 0, which makes the cross term in (A+B)² vanish. Without anticommutation, (A+B)² = A² + B² + {A,B}, and {A,B} is indefinite in general. CONFIRMED.
2. **(2) is BEWIESEN (hand derivation) and EMPIRISCH-checked.**
   - [u·σ, x·σ] = 2i(u×x)·σ and tr σ_aσ_b = 2δ_ab give 8|u×x|². Checked in solver/ym_su2_hs_commutator_check.rs over 10⁵ random samples: max error 8.5e-14.
   - The bound follows from the D97 all-directions single-link lemma: 2 directions ⊥ x give E|u×x|² ≥ 2|x|²/(4+6β), with ‖X‖² = 2|x|².
   - At β = 0 the constant 2 equals the exact Haar value (E|u_⊥|² = ½), so it is sharp there. The table is reproduced.
   - Equivalent form: since HS is unitarily invariant, ‖[U,X]‖² = ‖Ad_U X − X‖², so E Re⟨X, Ad_U X⟩ ≤ (1 − 4/(4+6β))‖X‖². The conditional adjoint holonomy is a strict contraction of order 1/β.
   - Abelian control: [U,X] ≡ 0 for U(1) and Z_q. Passed.
   - Degeneration is 1/β, against 1/β² in D97; the owner's remark is correct. In terms of a, this is still 1/log(1/a): lattice-scale and not a-uniform.
3. **(3) is OFFEN, with an important counter-indication (EXTERN, primary not re-read in this session).**
   - In non-abelian gauge theory the cross term of the squared fluctuation operator, −D² − 2F (spin–field coupling), is indefinite.
   - Around a chromomagnetic background it produces the Nielsen–Olesen unstable mode. This paramagnetic sign is the one behind asymptotic freedom.
   - So "C_NA ≥ 0" is not automatic for the natural squared operator. A positive C_NA must come from a specific anticommuting split, or from the KS structure H = (g²/2)E² + (1/g²)V_B; there [E², V_B] ≠ 0 and the cross term is unsigned.
   - D94 also recorded the KS Hamiltonian as frustrated and the kinetic square-root law r ≤ ω.
   - Maxwell control: H = Σ_k |k| a†a has two gapless components, E² and B², whose coupling gives no gap. Any splitting argument must use non-abelian structure, for example the D100(2) coercivity, and must fail for U(1).
4. **(4) is correct:** d/dx[(1+x)e^{−x}] = −x e^{−x} ≤ 0 for x ≥ 0. This corrects an external answer, not a Claude entry.

**Verdict.**
- (1) and (2) are BEWIESEN, (2) for SU(2) by hand derivation on D97.
- (3) is OFFEN. The positivity of C_NA is the open step; the natural squared operator has an indefinite (Nielsen–Olesen) cross term.
- The transfer to gauge-invariant physical excitations is OFFEN. A and B remain OFFEN.

**Refuter corrections to D100** (2026-12-12; (1), (2), (4) confirmed; confidence 0.85)
- (2) wording: ~~"strict contraction"~~. The bound controls only Re⟨X, E[Ad_U]X⟩, i.e. the numerical range, with a defect of order at least 1/β. It does not give an operator-norm contraction. It inherits the ½tr convention (‖h‖ ≤ 6β).
- (3) relabelled: ~~"counter-indication"~~. It is an EXTERN analogy only.
  - −2F is the spin–field (Zeeman) term of the one-loop background-field operator for vector fluctuations; there is no square structure.
  - It concerns perturbation theory around a constant chromomagnetic background, not the KS Hamiltonian or the transfer operator. It does not block the programme.
- (4) confirmed with a witness: for a single SU(2) plaquette in the character basis, {E², V} has eigenvalues −0.1895, 0.053, … (N = 40). It is indefinite.
- Maxwell control scoped: correct only for the continuum or the weak-coupling Coulomb phase.
  - On the lattice, E² of compact U(1) has an integer, gapped spectrum.
  - Strong-coupling compact U(1) is gapped.

### D101 — Owner: general-G contraction via density comparison; N(a)δ(a); towards the block operator (2026-12-12)

**Claims (owner).**
- (1) For an irreducible unitary ρ of dimension d:
  - E_Haar M†M = (1+d⁻²)/2 · I;
  - under the conditional Wilson measure, with two exclusive links and normalised action β Σ(1 − Re χ/d) in d = 4: B = E_β M†M ⪯ [1 − (1−d⁻²)/2 · e^{−24β}] I.
- (2) For SU(2) with D97, N(a)δ(a) ≳ ℓ²/(a² log²(1/a)) → ∞ on a flat tiling of fixed physical area. "Collective attenuation dominates."
- (3) Priority: identify averaged loops with the block operator (algebra before Monte Carlo).

**Check (Claude).**
1. **(1) BEWIESEN (hand derivation).**
   - M†M = ½I + ¼(K₁ + K₂), where K₁ = V†U†VU and K₂ = U†V†UV are unitaries. Hence 0 ⪯ I − M†M pointwise.
   - Haar: E ρ(K) = d⁻² I (D96) gives (1+d⁻²)/2.
   - Density: each plaquette term varies within [0, 2β], since Re χ/d ∈ [−1, 1]. The two links touch at most 12 plaquettes, so the joint conditional density with respect to Haar² is ≥ e^{−24β}.
   - Exclusivity makes (U, V) Haar² distributed under Haar² of (q₁, q₂). Then E_β(I − M†M) ⪰ e^{−24β} · (1−d⁻²)/2 · I.
   - Defects:
     - SU(2): (3/8)e^{−24β};
     - SU(3) and SO(3) (d = 3): (4/9)e^{−24β};
     - U(1) and Z_q: 0.
   - The filter for all compact simple G is passed. The bound is valid but exponentially weak in β.
2. **(2) Arithmetic correct; interpretation corrected.**
   - One-loop: β ≈ (11N²/(12π²)) ln(1/(aΛ)), which is 0.3715 ln for SU(2) and 0.836 ln for SU(3).
   - Then e^{−24β} = (aΛ)^{8.9} for SU(2) and (aΛ)^{20} for SU(3). With the general-G bound, N(a)δ(a) ~ (ℓ/a)²(aΛ)^{8.9} → 0.
   - Only the SU(2) D97 bound (1/β²) gives N δ → ∞. Collective compensation is not established for SU(3) or SO(3) with the current bounds.
   - Even for SU(2), the exponent scales as ℓ²/(a² log²), not as σℓ² with σ independent of a. This is the signature of a bulk UV-extensive quantity, the class that cancels in Q₄ (D89/D90). The unrenormalised averaged chain is not a physical area law.
   - U(1) also loses: Maxwell's perimeter self-energy e^{−O(g²)ℓ/a} → 0.
   - The owner's own UV caveat is confirmed.
3. **(3) Block operator — OFFEN. Structural observation (EMPIRISCH-free, elementary):**
   - The natural algebraic carrier of the averaging is the single-link conditional expectation P_ℓ. In the Peter–Weyl / spin-network basis of gauge-invariant functions, P_ℓ contracts every component carrying a nontrivial representation on ℓ.
   - This contraction is NOT non-abelian-specific. For U(1), |E_h e^{iθ}| = I₁(h)/I₀(h) < 1 as well.
   - Only the adjoint and commutator part (D100: Ad_U contraction, which is trivial for U(1)) is specific to non-abelian groups.
   - Consequences:
     - Any block-operator bound that uses only "nontrivial-representation contraction under P_ℓ" fails the Maxwell control.
     - P_ℓ is an auxiliary (S) dynamics. Its contraction is not the gap of H (owner rule H/E/S).
   - Next algebraic step: write the D95 core correlation c = sup Cov(F,G)/(Var F Var G)^{1/2} over gauge-invariant core observables in the spin-network basis. Then isolate the components whose decay needs the Ad-contraction (non-abelian), as opposed to the charged-component contraction (generic).
   - Next probe for the general-G gap: generalise the D97 S³ integration by parts to compact G via the Casimir. Matrix entries of ρ satisfy Δρ_ij = −C₂(ρ)ρ_ij. This aims at a polynomial-in-β replacement for e^{−24β}.

**Verdict.**
- (1) is BEWIESEN (hand derivation; exponentially weak).
- (2): the arithmetic is correct. The conclusion "collective dominates" holds only for SU(2), and there it is a UV-extensive, non-physical scaling. As a physical statement it is OFFEN.
- (3) is OFFEN, with the Maxwell constraint above. A and B remain OFFEN.

**Refuter corrections to D101** (2026-12-12; mathematics (1), (2), (4) confirmed, confidence 0.9; interpretations 0.7)
- The density constant is group-specific. The per-plaquette range is β·(1 − min Re χ/d), and the bound is e^{−12·range}:
  - SU(2): 2β, giving e^{−24β};
  - SU(3): min Re tr/3 = −½, range 1.5β, giving e^{−18β}, i.e. (aΛ)^{15};
  - SO(3) fundamental: min χ/3 = −⅓, range (4/3)β, giving e^{−16β}.
  - The conclusion N δ → 0 is unchanged.
  - ~~e^{−12β} via min/average~~ is not justified, since averaging does not halve the range.
- Cross-reference corrected (checked by Claude against log lines 2206–2209 and 2320):
  - D90 states that only field-independent volume constants cancel in Q₄. Π f_i is field-dependent, so ~~"the class that cancels in Q₄ (D89/D90)"~~ is withdrawn.
  - Remaining claim (heuristic): the a⁻²/log² scaling of the exponent is not a physical area law σℓ² with σ independent of a.
- "Fails the Maxwell control" for pure P_ℓ charged-component contraction is a meta-claim (heuristic). It rests on the U(1) Coulomb phase in d = 4 (Guth 1980; Fröhlich–Spencer 1982; EXTERN, primaries not read).
- ~~"EMPIRISCH-free"~~ → elementary, BEWIESEN (I₁/I₀ < 1).

### D102 — Owner: T062 block condition; extension of D97 to all SU(2) irreps; mean-zero L²(SU(2)) (2026-12-12)

**Claims (owner).**
- (1) T062 requires ‖P_A P_B‖ ≤ 1−δ on L²₀(ν)^G, with P_A f = E_ν[f | U_{A^c}] and ν the KS ground-state measure. This is not the D99 matrix averaging.
- (2) For all d ≥ 2: 1 − χ_d(K)/d ≥ ⅓ sin²θ, with sin²θ = 4s(1−s).
- (3) Moment bounds:
  - IBP gives E_h x² = E_h(6+‖h‖x)x²z², hence E_h x²z² ≥ 1/(4(6+‖h‖));
  - "the same" bound holds for ‖P_E q‖²‖P_{E⊥}q‖² with orthogonal 2-planes E and E⊥;
  - hence E_β s(1−s) ≥ 3/(4(4+6β)(6+6β)).
- (4) By Schur, E_β M_ρ†M_ρ ⪯ (1−δ_β)I for every nontrivial irrep, with δ_β = 1/(2(4+6β)(6+6β)).
- (5) Hence E‖S_{U,V} f‖² ≤ (1−δ_β)‖f‖² for every fixed mean-zero f on an auxiliary SU(2) variable, with S = ½(L_{UV}+L_{VU}).

**Prediction.**
- (2) is tight near θ → 0, where 1 − χ/d ≈ (d²−1)θ²/6.
- (3) is sharp at h = 0 (Haar E x²z² = 1/24).

**Check (Claude).**
1. (1) agrees with the D95 refuter: the scope mismatch between ν (3D KS) and the 4D Wilson measure. CONFIRMED.
2. (2) BEWIESEN (hand derivation).
   - Write χ_d = Σ_m cos(mθ) with m = d−1, d−3, …, −(d−1).
   - For each pair (m, m+2): 2 − 2cos((m+1)θ)cosθ ≥ 2(1−|cosθ|) ≥ sin²θ.
   - The worst case is d = 3 (the m = 0 term is zero), which gives ⅓.
   - EMPIRISCH (solver/ym_su2_allrep_checks.rs, d ≤ 300, θ-grid 2·10⁴): min (1−χ/d)/sin²θ = 0.5, attained at d = 2, θ → 0. So ⅓ is valid but not sharp; ½ is supported numerically only.
3. (3a) The IBP identity E x² = E(6+kx)x²z² is confirmed numerically to 6 digits (k = 0…100).
   - With E x² ≥ ¼ (D97 association), E x²z² ≥ 1/(4(6+k)). Sharp at k = 0: 4(6+k)E x²z² = 1.0000.
   - BEWIESEN modulo the hand IBP; the numerical identity check supports it.
4. (3b) Gap: "the same bound for orthogonal 2-planes" is not derived in the owner's text. Reduction (Claude, BEWIESEN):
   - Write ĥ = cosφ·a + sinφ·b with a ∈ E, b ∈ E⊥. Then ‖P_E q‖²‖P_{E⊥}q‖² ≥ (a·q)²(b·q)².
   - The reflection z → −z kills the odd terms, so E(a·q)²(b·q)² = (sin²2φ/4)·E(x²−z²)² + cos²2φ·E x²z² ≥ min(¼E(x²−z²)², E x²z²).
   - So (3b) follows from E(x²−z²)² ≥ 1/(6+k).
   - That inequality is EMPIRISCH only: solver/ym_su2_plane_moment_check.rs, k ∈ [0, 2000], gives min (6+k)E(x²−z²)² = 1.000000 at k = 0. Proof OFFEN.
   - Direct scan of (3b) (Hopf coordinates, 41 angles φ, k ≤ 600): inf 4(6+k)E‖P_E q‖²‖P_{E⊥}q‖² = 4.0, so the owner's constant holds with a factor-4 margin (EMPIRISCH).
   - Hence E s(1−s) ≥ 3/(4(4+6β)(6+6β)) is BEDINGT on that inequality. It uses s(1−s) ≥ |v|²‖P_E U‖²‖P_{E⊥}U‖² (1−s ≥ ‖P_{E⊥}U‖², since |v|² ≤ 1), then E|v|² ≥ 3/(4+6β) (D97).
5. (4) Schur: E ρ(K) = E[χ_d(K)/d]·I (D96 refuter). The defect is ½E[1−χ/d] ≥ ⅔E s(1−s) ≥ δ_β.
   - Owner's table reproduced: 2.0833%, 0.4167%, 0.13320%, 0.011837%, 0.000137%.
   - BEDINGT on gap 4. With the empirical constants (½ instead of ⅓, and a factor 4) the defect would be about 6× larger. That is not proven.
6. (5) Peter–Weyl: L_g acts on the ρ-isotypic part as ρ(g) ⊗ I (via the contragredient, still an irrep of the same dimension).
   - Since f does not depend on U or V, E‖Sf‖² = Σ_ρ⟨f_ρ, (E M_ρ†M_ρ ⊗ I) f_ρ⟩ ≤ (1−δ_β)‖f‖². Valid (BEDINGT as in 5).
   - U(1) and Z_q: S is unitary, defect 0. Abelian control passed.

**Scope (OFFEN, not refutations).**
- (a) This is still the D99/D100 class: averaging of group translations on an auxiliary variable. It is not P_A P_B, as the owner says.
- (b) δ_β ~ 1/(36β²) is lattice-scale and not a-uniform.
- (c) A structural candidate bridge (heuristic): T062's ‖P_A P_B‖ < 1 is a Friedrichs-angle statement between two conditional-expectation ranges. The order-average identity ‖½(XY+YX)ψ‖² = ‖ψ‖² − ¼‖[X,Y]ψ‖² needs X and Y unitary, so it does not apply to the projections P_A, P_B directly.
- (d) Measure: T062 ν (3D KS ground state) versus the 4D Wilson Gibbs measure. Transfer between them is OFFEN.

**Verdict.**
- (2) BEWIESEN; (3a) BEWIESEN (hand); (3b) BEDINGT on E(x²−z²)² ≥ 1/(6+k), which is EMPIRISCH.
- (4) and (5) BEDINGT on (3b). Their identification with the T062 block operator is OFFEN. A and B remain OFFEN.

**Refuter corrections to D102** (2026-12-12; confirmed; confidence 0.88)
- The gap is CLOSED.
  - Take f = x² − z², which is harmonic with Δ_S f = −8f. IBP gives E(12+2kx)f² = 2 + 2kE x³.
  - Since E x³ ≥ 0 for k ≥ 0, (6+k)E(x²−z²)² ≥ 1.
  - Second-reader check by Claude (solver/ym_su2_plane_moment_identity.rs): the identity holds to 1e-11 relative error for k = 0 … 600.
  - Hence (3b), (4) and (5) are BEWIESEN (hand derivation plus two independent numerical identity checks), under the D97 exclusivity conditions. No Lean proof.
  - The same family gives E x² ≥ ¼ directly: 4E x² = 1 + kE x(1−x²).
- (3a): the working test function is f = x⁴, not xz.
- (2) wording: the ⅓ comes from r pairs out of 2r+1 terms with the leftover term dropped. ~~"the m = 0 term"~~ is not the reason; at d = 3 the true ratio is 4/3.
- Scope (b): δ_β ~ 1/(72β²), not ~~1/(36β²)~~.

### D103 — Owner: singlet projection of spin-network nodes; adjoint contraction (2026-12-12)

**Claims (owner).**
- (1) P_G(ρ(U)⊗I)P_G = (χ_ρ(U)/d_ρ)P_G on the invariant tensors of a node.
- (2) For SU(2), t(U) = χ_Ad(U)/3 = 1 − (4/3)|u|². Then E_β t² ≤ 1 − 8/(3(4+6β)), so E‖P_G(Ad_U⊗I)Ψ‖² ≤ (1 − 8/(3(4+6β)))‖Ψ‖² for every singlet Ψ that does not depend on the exclusive link.
- (3) Cumulatively, E‖Ψ_N‖² ≤ exp(−8N/(3(4+6β)))‖Ψ₀‖².

**Check (Claude).**
1. (1) BEWIESEN, general for any representation σ on the other legs.
   - P_G(ρ(g)⊗σ(g)) = P_G, so P_G(A⊗I)P_G = P_G(∫ρ(g)Aρ(g)⁻¹dg ⊗ I)P_G = (tr A/d)P_G by Schur.
   - The singlet space may be multidimensional.
2. (2) BEWIESEN (hand derivation; Lean for the quadratic step).
   - χ_Ad = 4u₀² − 1 = 3 − 4|u|², so t ∈ [−⅓, 1].
   - Lean `adj_char_sq_le` (D4Bootstrap.lean): (2/3)(1−t) ≤ 1 − t² for t ∈ [−⅓, 1].
   - D97 gives E|u|² ≥ 3/(4+6β), using three pure directions and the all-directions lemma. Hence E(1−t²) ≥ 8/(3(4+6β)).
   - Owner's table reproduced: 66.67%, 26.67%, 14.49%, 4.167%, 0.4415%. Haar control: E t² = 1/9, so the exact defect is 88.9% ≥ 66.67%.
3. (3) BEWIESEN under D97 triangular exclusivity, by the same tower argument with t_i² ∈ [0, 1].
4. Abelian control. For d = 1, |χ/d| = 1 pointwise: the U(1) and Z_q phase gives no norm loss. The pointwise mechanism |χ_ρ/d_ρ| < 1 is therefore specific to irreps of dimension > 1. It is distinct from the stochastic dephasing E e^{iθ} = I₁/I₀ < 1 of D101 (3), which U(1) also has.

**Scope (OFFEN, not refutations).**
- (a) Spin-network evaluation Ψ(U) contracts ρ(U_ℓ) with intertwiners, so P_G(ρ(U)⊗I)P_G is the normalised Wilson-loop matrix element. E t² ≤ 1−δ is then a bound on the fluctuation of one normalised adjoint plaquette character. This is the D97/D100 content and lattice-scale (~1/β).
- (b) Heuristic (near-identity expansion). Π t_i² ≈ exp(−(8/3)Σ|u_i|²), and Σ_p|u_p|² ≈ (2/β)·S_W. So the cumulative bound is essentially an extensive Gibbs/free-energy shift, not a correlation decay; N·δ → ∞ carries no gap information by itself.
- (c) As the owner notes, the inserted singlet projections are not part of the YM dynamics, and Ψ may not depend on the integrated link. The identification with the D95 block operator is OFFEN.

**Verdict.** (1)–(3) BEWIESEN (SU(2); (2) partly Lean). The physical transfer is OFFEN. A and B remain OFFEN.

### D104 — Owner: collective coercivity of two adjoint actions (2026-12-12)

**Claims (owner).**
- C_U = (I−Ad_U)ᵀ(I−Ad_U) = 4(|u|²I − uuᵀ), so λ_min(C_U) = 0.
- For C = C_U + C_V: λ_min(C) = 2(S − √(S²−4s)), with S = |u|² + |v|² and s = |u×v|².
- λ_min(C) ≥ 2s, hence E_β λ_min(C) ≥ 12/(4+6β)².

**Check (Claude).**
1. Ad_U is a rotation by angle φ about û, with |u| = sin(φ/2). Then 2I − R − Rᵀ = 2(1−cosφ)(I − ûûᵀ) and 1 − cosφ = 2|u|². CONFIRMED.
2. C = 4(S·I − uuᵀ − vvᵀ). On span(u, v), the matrix uuᵀ + vvᵀ has trace S and determinant |u|²|v|² − (u·v)² = s. Its eigenvalues are (S ± √(S²−4s))/2, and on the orthogonal direction C has eigenvalue 4S. So λ_min = 2(S − √(S²−4s)). CONFIRMED.
3. λ_min = 8s/(S + √(S²−4s)) ≥ 4s/S ≥ 2s, since S ≤ 2. D97 then gives 12/(4+6β)². Table reproduced: 0.75, 0.12, 0.035444, 0.00293, 3.29e-5. BEWIESEN (hand).
4. Abelian control: the adjoint action of U(1) and Z_q is trivial, so C ≡ 0. Passed.

**Provenance and structure (EXTERN, primaries not re-read in this session).**
- The mechanism "each term has a null direction, the non-abelian sum is coercive" is the classical constant-mode mechanism of Yang–Mills:
  - B. Simon, Ann. Phys. 146 (1983) 209: H = −Δ + x²y² has discrete spectrum despite classically open valleys;
  - M. Lüscher, Nucl. Phys. B219 (1983) 233: the small-volume SU(2) spectrum, with gap ~ g^{2/3}/L from the commutator potential of constant modes;
  - van Baal: the femtouniverse.
- For constant adjoint X, Σ_μ‖(Ad_{U_μ}−I)X‖² = ⟨X, Σ_μ C_{U_μ} X⟩. So λ_min(Σ C) is the constant-mode floor of the lattice covariant adjoint Laplacian. It is positive iff the holonomies have no common fixed vector (irreducible connection).
- This mechanism is known to give a gap in small finite volume. The known open part is exactly its uniform persistence into large volume (the crossover, D96/D98). This is a known mechanism with a known limitation, not a new route.

**Verdict.** The algebra is BEWIESEN (hand; elementary). The physical transfer and a-, L-uniformity are OFFEN. A and B remain OFFEN.

**Refuter corrections to D103/D104** (2026-12-12; algebra confirmed, confidence 0.93; transfer and provenance: research/EXTERN, confidence 0.75)
- D103 (1) needs ρ irreducible and P_G built from unitary Haar measure.
- D103 (2) checked: Rust, 2·10⁶ samples, |tr Ad − (3−4|u|²)| ≤ 4e-16; Haar E t² = 0.11125 against 1/9. Lean `adj_char_sq_le` compiles with standard axioms. Scope (b) is fair as a heuristic.
- D104 numerics: λ_min formula relative error ≤ 6e-13; 0 violations of λ_min ≥ 2s.
  - Haar E λ_min = 1.335 against the bound 0.75, so the step 2s loses about a factor 2.
- D104 expectation bound inherits the D97 hypotheses: common base point, exclusive links ℓ₁ ∉ V and ℓ₂ ∉ U, ½tr convention.
- D104 provenance wording corrected.
  - For plaquette holonomies U and V, Σ C is a curvature-commutator ‖[F,X]‖²-type term with scale 1/β². It is ~~"the constant-mode floor of the lattice covariant adjoint Laplacian"~~.
  - Simon (1983) and Lüscher (1983; torus, link/Polyakov constant modes, E ~ g^{2/3}/L) match only structurally: each term has a null direction, and the non-abelian sum is coercive.
  - Both citations stay EXTERN; the primaries were not fetched.
  - Next probe: Lüscher NPB 219 §3, to confirm the variables of the effective Hamiltonian.

### D105 — Owner: two analytic closures of the D102 plane gap (2026-12-12)

**Claims (owner).**
- (1) Rotation-generator proof. With L = x∂_z − z∂_x and E_k Lf = k E_k[zf], take f = xz(x²−z²). This gives:
  - Lf = (x²−z²)² − 4x²z²;
  - E(x²−z²)² = 4E x²z² + kE[xz²(x²−z²)];
  - the last term is ≥ 0, so E(x²−z²)² ≥ 4E x²z² ≥ 1/(6+k).
- (2) Direct plane proof. Choose e₂ ∈ E and f₂ ∈ E⊥ both ⊥ ĥ; then ĥ ∈ span(e₁, f₁). This gives E‖Pq‖²‖Qq‖² ≥ A + 2B ≥ A = E x²z² ≥ 1/(4(6+k)).

**Check (Claude, hand derivation).**
1. **(1) is correct.**
   - L is antisymmetric under Haar and L(e^{kx}) = −kz e^{kx}, so E Lf = kE[zf].
   - Lf = x⁴ − 6x²z² + z⁴.
   - Positivity of the last term:
     - Write I = ∫z²(x²−z²)φ(x) with φ(t) = t sinh(kt). The swap x ↔ z gives 2I = ∫(x²−z²)·x²z²·[ψ(x) − ψ(z)], where ψ(t) = sinh(kt)/t.
     - ψ is even and increasing in |t|, so the integrand is ≥ 0.
     - Wording correction: the monotone function needed is sinh(kt)/t, not t·sinh(kt).
   - EMPIRISCH (solver/ym_su2_rotation_generator_identity.rs): the identity holds to ≤ 4e-15 absolute for k = 0…600, and E[xz²(x²−z²)] ≥ 0 at every sampled k.
   - This is a third independent proof besides the refuter's f = x²−z² IBP (D102 corrections).
2. **(2) is correct**, and it bypasses the 1D inequality entirely.
   - With w the transverse coordinate in span(e₁, f₁), write e₁·q = cosφ·x − sinφ·w and f₁·q = sinφ·x + cosφ·w.
   - Expand the product and keep three terms. The odd w-terms vanish by reflection. What remains is (cos²φ·A + sin²φ·B) + (sin²φ·A + cos²φ·B) + B = A + 2B, with A = E x²z_i² and B = E z_iz_j² by the symmetry of the three transverse coordinates.
   - Then A ≥ 1/(4(6+k)): the IBP with f = x⁴ gives E x² = E(6+kx)x²z², and E x² ≥ ¼.
3. **Consequence.** The D102 bounds E_β s(1−s) ≥ 3/(4(4+6β)(6+6β)) and E M_ρ†M_ρ ⪯ (1 − 1/(2(4+6β)(6+6β)))I (all nontrivial SU(2) irreps), together with the Peter–Weyl step, are BEWIESEN (hand; three independent routes for the plane step; no Lean). δ_β ~ 1/(72β²).

**Verdict.** The D102 gap is closed. Lean is OFFEN: S³ IBP/rotation identities are not formalised in Mathlib form here. The physical transfer to T062 is OFFEN. A and B remain OFFEN.

**Refuter corrections to D105** (2026-12-12; points 1–4 confirmed, confidence 0.90; point 5 prototype, confidence 0.75)
- B = E z_i²z_j² (typo E z_iz_j² fixed).
- Numerics: the identity residual is ≤ 5.9e-13 (at k = 14.4), not ~~≤ 4e-15~~. Only 6 sampled k values; ~~"k = 0…600"~~ overstated it as a sweep.
- ~~"three independent proofs"~~. Routes (1) and (2) both rest on the (3a) lemma (IBP with f = x⁴ plus E x² ≥ ¼). The refuter's f = x²−z² route is partly independent.
- Point 5: the D102 step s(1−s) ≥ |v|²‖P_E U‖²‖P_{E⊥}U‖² is re-derived by Claude:
  - s = |u×v|² = |v|²·Σ_{i=1,2}(U·e_i)², with e_i pure-imaginary unit vectors ⊥ v in ℝ⁴; E = span(e₁, e₂), which depends only on V.
  - Since |v|² ≤ 1 and |U| = 1: 1−s ≥ 1 − ‖P_E U‖² = ‖P_{E⊥}U‖².
  - Conditioning on all links except ℓ₁ (ℓ₁ ∉ V) gives U ~ μ_{h′} with ‖h′‖ ≤ 6β, so E[·] ≥ |v|²/(4(6+6β)).
  - Then E|v|² ≥ 3/(4+6β) by conditioning on ℓ₂ (|v|² does not depend on ℓ₁).
  - CONFIRMED (hand derivation).
- Status of D102 (4)/(5): BEWIESEN (hand derivation; no Lean) under D97 exclusivity (ℓ₁ ∉ V, ℓ₂ ∉ U, ½tr convention). For cumulative use, D97 triangular exclusivity is also required.

### D106 — Owner: quantum closure of classically open directions in the constant-mode SU(2) model (2026-12-12)

**Claims (owner).**
- H_g = −½Δ_x − ½Δ_y + (g²/2)|x×y|² on L²(ℝ³×ℝ³).
- Splitting H_g symmetrically and using the transverse oscillator bound gives H_g ≥ (g/√2)(|x|+|y|).
- Hence H_g has compact resolvent, discrete spectrum, a simple ground state and a positive gap. The gap scales as Δ(g) = g^{2/3}Δ(1).
- Maxwell: no such bound. Known from Simon 1983 and Lüscher 1983.

**Check (Claude, hand derivation).**
1. **Fibre bound.** For fixed x, |x×y|² = |x|²|y_⊥|², where y_⊥ is the component of y perpendicular to x (2 dimensions).
   - −½Δ_y + (g²/4)|x|²|y_⊥|² is a 2D oscillator with ω = g|x|/√2 times a free direction, so it is ≥ ω.
   - x commutes with Δ_y, so the inequality holds as an operator on L²(ℝ⁶). Both halves together give H_g ≥ (g/√2)(|x|+|y|). CONFIRMED.
2. **Compactness.** H = ½H + ½H ≥ ¼(−Δ) + (g/(2√2))(|x|+|y|), using that the potential is ≥ 0. Rellich then gives a compact resolvent.
3. **Simple ground state.** e^{−tH} is positivity improving (Schrödinger operator, Perron–Frobenius), so the ground state is simple and gap > 0. CONFIRMED.
4. **Scaling.** With x = λx′ and λ = g^{−1/3}, the spectrum scales as g^{2/3}. CONFIRMED.
5. **Maxwell.** The potential is 0, so the free Laplacian has purely continuous spectrum and no gap. Passed (continuum constant modes).
6. **Terminology.** Magnetic coercivity (hysteresis) ≠ mathematical coercivity; the owner's distinction is correct.
7. **Relation to D104.** The structure is the same (null directions closed by the non-abelian sum). D106 is the quantum, constant-mode, small-volume version with the correct dynamics. D104 is the 1/β² curvature-commutator version on the lattice.

**Scope and provenance (EXTERN, primaries not read in this session).**
- Simon (Ann. Phys. 146 (1983) 209) proves exactly this bound mechanism. Lüscher (NPB 219 (1983) 233) has the small-torus effective Hamiltonian with 3 constant components and potential Σ_{i<j}|A_i×A_j|², with E ~ g^{2/3}/L. A known mechanism.
- Generalising to "quantum closure of all classically open field directions" (OFFEN) faces two known issues:
  - (i) In infinite volume, constant commuting A is pure gauge. The low-energy directions are extended, weak but non-zero F configurations, and the transverse zero-point energy around them is the one-loop effective potential. Around a constant chromomagnetic F it contains the Nielsen–Olesen unstable mode (Savvidy). The naive "transverse oscillators are positive" step (point 1) therefore does not carry over unchanged. Status: EXTERN obstruction for the one-loop generalisation, not an impossibility.
  - (ii) The small-volume expansion holds only for L ≪ Λ⁻¹. Its breakdown at L ~ Λ⁻¹ is again the crossover (D96/D98).

**Verdict.**
- D106 (1)–(5) is BEWIESEN (standard; hand derivation).
- The mechanism is known. The a-, L-uniform generalisation is OFFEN, with (i) and (ii) as the concrete known difficulties. A and B remain OFFEN.

**Refuter corrections to D106** (2026-12-12; points (1)–(4) confirmed, confidence 0.90; scope (i) and (ii) fair)
- Compactness: use a min–max comparison against ¼(−Δ) + c(|x|+|y|), not ~~"Rellich"~~ directly. Because the ground state is unique, it is a gauge singlet.
- EMPIRISCH (refuter; scratchpad ev/m.rs): for the 2D analogue −½Δ + (g²/2)x²y², E₀(1) = 0.553846, stable when the box grows from L = 6 to L = 8. E₀(8)/4 = 0.553846, confirming g^{2/3} scaling. The 2D analogue bound is (g/(2√2))(|x|+|y|) (one transverse dimension).
- Maxwell control scoped:
  - continuous spectrum holds only for the ℝⁿ model;
  - on the torus the abelian constant modes are compact and discrete, and Maxwell is gapless there because of the 2π/L photons.
- Model scope: x, y ∈ ℝ³ is a two-component model; Lüscher's has three components.
- Sources for (i) (EXTERN): Savvidy, PLB 71 (1977) 133; Nielsen–Olesen, NPB 144 (1978) 376.

### D107 — Owner: matrix-Chernoff collective coercivity of Σ C_i (2026-12-12)

**Claim (owner).**
- Let C_i = (I−Ad_{U_i})ᵀ(I−Ad_{U_i}). Then 0 ⪯ C_i ⪯ 4I and E[C_i | rest] ⪰ μ_β I, with μ_β = 8/(4+6β).
- Golden–Thompson plus iterated conditioning gives E Tr e^{−tK_N} ≤ 3exp[−Nμ(1−e^{−4t})/4] for K_N = Σ C_i.
- Hence Pr(λ_min(K_N) ≤ Nμ/2) ≤ 3exp(−Nμ(1−ln2)/8). N ~ β suffices.

**Check (Claude, hand derivation).**
1. Inputs.
   - C_i = 4(|u_i|²I − u_iu_iᵀ) ⪯ 4|u_i|²I ⪯ 4I.
   - ⟨x, C x⟩ = 4|u×x|². By D100/D97, E[·|rest] ≥ 4·2|x|²/(4+6β) = μ_β|x|². CONFIRMED.
2. Chernoff step (Ahlswede–Winter / Tropp, adapted sequence; EXTERN technique, standard).
   - Golden–Thompson: Tr e^{A+B} ≤ Tr(e^A e^B).
   - Convexity on [0,4]: e^{−tC} ⪯ I − (1−e^{−4t})C/4. So E[e^{−tC_N} | rest] ⪯ exp(−(1−e^{−4t})μ/4)·I.
   - Tr(AB) ≤ Tr A·‖B‖ for A ⪰ 0. Induction then gives the bound with Tr I = 3.
   - Requirement: K_{N−1} must not depend on the exclusive link of C_N. This is D97 triangular exclusivity. The owner's "no independence" is correct only in that sense.
   - CONFIRMED.
3. Tail. Pr(λ_min ≤ θ) ≤ e^{tθ}E Tr e^{−tK}. With θ = Nμ/2 the optimum is t = ln2/4, giving exponent −Nμ(1−ln2)/8. CONFIRMED.
   - Table at β = 2.4 (μ = 0.434783):

     | N | threshold Nμ/2 | bound |
     |---|---|---|
     | 100 | 21.74 | 0.566 |
     | 500 | 108.70 | 7.19e-4 |
     | 1000 | 217.39 | 1.72e-7 |
     | 2000 | 434.78 | 9.8e-15 |

   - Since μ_β ~ 4/(3β), N ∝ β keeps Nμ fixed. CONFIRMED.
4. Abelian control: C_i ≡ 0. Passed.

**Structural identification (BEWIESEN, elementary; important for scope).**
- Under a global constant colour rotation g = e^{εX}, every plaquette holonomy becomes U_p → gU_pg⁻¹. The tangent vector is ε[X, U_p], with ‖[X, U_p]‖ = ‖(Ad_{U_p} − I)X‖.
- So ⟨X, K_N X⟩ = Σ_p ‖δ_X U_p‖² is the squared length of the global gauge-orbit tangent vector, measured in plaquette variables.
- λ_min(K_N) > 0 means the configuration's plaquettes have no common stabiliser direction. It is a statement about gauge-orbit geometry (the orbit metric or "moment of inertia" for colour rotations).
- It is not a statement about energy: the Hamiltonian is gauge invariant, so it does not see these directions, and physical states are colour singlets.
- Hence D107 controls the global orbit metric with high probability, not an excitation energy.

**Provenance and possible use (EXTERN, primaries not read; OFFEN).**
- The orbit-space geometry route to a gap is a known heuristic programme:
  - Feynman 1981 (2+1);
  - Singer 1981 (orbit space curvature);
  - Babelon–Viallet;
  - Karabali–Nair 1996–98 (2+1 gap from the orbit-space measure).
- The local analogue of K_N is the covariant adjoint Laplacian (Faddeev–Popov-type operator) X(x) ↦ Ad_{U_ℓ}X(y) − X(x). Its spectrum relates to the orbit-space metric and the Gribov horizon.
- A D107-type concentration bound for the local operator would be the natural continuation. That bound would be a statement about the orbit-space metric. Turning it into a statement about the gap of H is the open step (Karabali–Nair do this only heuristically, in 2+1).

**Verdict.**
- D107 (1)–(3) is BEWIESEN (hand; standard matrix Chernoff) under D97 triangular exclusivity.
- It controls gauge-orbit geometry, not energy. Its transfer to gap(H) is OFFEN. A and B remain OFFEN.

**Refuter corrections to D107** (2026-12-12; (1)–(3) confirmed; confidence 0.85)
- Exclusivity requirement weakened: one exclusive link ℓ_i per plaquette suffices, provided ℓ_i lies in no plaquette j < i. The D97 pair condition is stronger than needed. The single-link lemma holds pointwise in all other links.
- Table: the N = 500 entry is 7.17e-4 (not ~~7.19e-4~~).
- Scope reworded.
  - ~~"the squared length of the global gauge-orbit tangent vector / orbit metric"~~ → "the global-rotation tangent norm in plaquette variables, on a chosen family of plaquettes".
  - With N = 100–2000 the plaquettes necessarily have different base points; only about 12–24 share one site. K_N is then not invariant under local gauge transformations, so λ_min(K_N) is gauge-dependent and not an observable.
  - "Not energy" stands; it was if anything understated.
- Terminology: the local orbit metric is the covariant Laplacian D*D. The Faddeev–Popov operator (∂·D) is a different object; ~~"Faddeev–Popov-type"~~ is withdrawn.

### D108 — Owner: componentwise oscillator bound for Fourier-truncated YM; Casimir step (2026-12-12)

**Claims (owner).**
- (0) Lüscher 1983, App. D, proves discreteness for the full reduced constant-mode SU(n) model by the D106 mechanism. Owner read the primary: ZITAT for the owner, EXTERN for Claude.
- (1) With A_i (i ≠ j) fixed, F_ij = D_iA_j − ∂_jA_i is affine in A_j. The conditional potential is an exact sum of squares, with no one-loop expansion.
- (2) In a Fourier-truncated YM on a periodic volume V, with B_jX = (D_iX)_{i≠j}:
  - H ≥ (1/(2√2))Σ_j Tr√(B_j†B_j);
  - via the Casimir identity Σ_a‖[A, T^a]‖² = C_A‖A‖²: H ≥ √(C_A/(2V))·(Σ_i‖A_i‖₂²)^{1/2}, independent of the number of modes.
- (3) Open: a gauge-invariant regulator, and vacuum subtraction.

**Check (Claude, hand derivation).**
1. **Split.**
   - H_mag = ½Σ_{i<j}‖F_ij‖² = Σ_j ¼‖B_jA_j − c_j‖², with c_j = (∂_jA_i)_{i≠j}; each pair is counted twice.
   - For fixed others, −½Δ_{A_j} + ¼‖B_jy − c‖² has ground energy (1/(2√2))Tr√(B†B) + ¼‖P_{ran B⊥}c‖² ≥ (1/(2√2))Tr√(B†B).
   - Consistency check against D106: B y = x×y has 2 singular values |x|, giving |x|/√2. CONFIRMED.
   - Exactness: no one-loop expansion is used. The bound drops the simultaneous-component cross directions (where the Nielsen–Olesen curvature lives); it is weaker but valid. Owner's point (1) is correct.
2. **Casimir step.**
   - The owner's justification "restriction to constant test functions" goes the wrong way: ⟨e, √M e⟩ ≤ √⟨e, M e⟩.
   - Correct route: Tr√M ≥ √(Tr M) ≥ (Σ_a⟨e_a, M e_a⟩)^{1/2}, with e_a = T^a/√V orthonormal constants.
   - Then ‖B_j e_a‖² = V⁻¹Σ_{i≠j}‖[A_i, T^a]‖², and the pointwise Casimir sum gives (C_A/V)Σ_{i≠j}‖A_i‖². [A_i, T^a] stays inside the truncation.
   - Final constant: with S = Σ‖A_i‖² and s_j = ‖A_j‖², the concave sum Σ_j√(S−s_j) is minimal at the extreme points, so it is ≥ 2√S.
   - Hence H ≥ (1/(2√2))·√(C_A/V)·2√S = √(C_A/(2V))·√S. The owner's constant is CONFIRMED.
   - Status: BEWIESEN in the truncated model (hand derivation).
3. **Maxwell:** C_A = 0, so the bound vanishes. Passed.

**Gauge-invariance obstruction (BEWIESEN, scoped; new).**
- Lemma. Let H ≥ 0 commute with unitaries U_g implementing the local gauge transformations A ↦ A^g = gAg⁻¹ + g d g⁻¹ (affine, measure-preserving). Then no bound H ≥ c‖A‖₂ + K with c > 0 holds on any nonzero form-domain vector.
- Proof:
  - Conjugation gives H ≥ c‖A^g‖₂ + K for every g.
  - Take g = exp(tλT³). Then ‖A^g‖₂ ≥ t‖dλ‖₂ − ‖A‖₂ → ∞.
  - So ⟨ψ, Hψ⟩ = ∞ for every ψ, a contradiction. ∎
- Consequences:
  - The owner's bound exists only because Fourier truncation breaks local gauge invariance.
  - Along the pure-gauge valley A = t·dλ·T³ we have F ≡ 0 exactly, even in the truncated model, and the bound grows like t.
  - In the untruncated theory the transverse fluctuations there are gauge-equivalent to those around A = 0. They are modulated by e^{±itλ(x)}, whose Fourier content leaves the truncation. Heuristic: the linear growth is a cutoff artefact.
- Vacuum subtraction (owner's open point (3)):
  - The unsubtracted bound is far below the truncated zero-point energy E₀(Λ) ~ Λ⁴V for large cutoffs, so it is trivially satisfied.
  - After subtraction, a cutoff-uniform bound H − E₀ ≥ c‖A‖₂ − K would contradict the restored gauge invariance by the lemma. That is the heuristic limit statement; the lemma itself is rigorous for exactly gauge-covariant models.
- Admissible repair: replace ‖A‖₂ by a gauge-invariant functional, e.g. inf_g‖A^g‖₂ (the norm in the fundamental modular region, Gribov/Zwanziger; EXTERN) or ‖F‖. The lemma does not exclude these. On the constant-mode/torus sector the residual gauge orbits are bounded, so D106 and Lüscher are unaffected.

**Verdict.**
- D108 (1) and (2) are BEWIESEN for the Fourier-truncated model; the Casimir step is corrected via Tr√M ≥ √(Tr M).
- Bounds in ‖A‖₂ are excluded for gauge-covariant models (scoped lemma, not an impossibility for YM). The next admissible target is a bound in inf_g‖A^g‖ or ‖F‖, with vacuum subtraction. A and B remain OFFEN.

**Refuter corrections to D108** (2026-12-12; (1) and (2) confirmed, confidence 0.88; lemma: research, confidence 0.6)
- Casimir step reworded.
  - Restricting to constant test functions is itself valid: Tr√M ≥ Σ⟨e,√M e⟩.
  - The invalid step is replacing ⟨e,√M e⟩ by √⟨e,M e⟩. Counterexample: a rank-1 projection onto (1,1)/√2 gives √2 > 1.
  - ~~"goes the wrong way"~~ refers only to that replacement.
- The constant uses d = 3 spatial dimensions: min Σ_j√(S−s_j) = (d−1)√S.
- Lemma relabelled BEWIESEN → BEDINGT.
  - Its hypothesis, a unitary affine local gauge action on L² with unbounded orbits, holds only in the formal continuum or in noncompact abelian lattices.
  - No nonabelian regularisation satisfies it: compact lattices have bounded orbits, and truncation breaks the symmetry. The lemma is therefore vacuous for every existing nonabelian regulator.
  - ~~"exists only because truncation breaks gauge invariance"~~ → heuristic.
- Vacuum subtraction: ~~"trivially satisfied"~~ is false, since c‖A‖ is unbounded. Correct: "no information for √S ≲ E₀(Λ)/c".
- Next probe: numerical check of the d = 3 constant on a small truncation.

### D109 — Owner: gauge-invariant transported coercivity; covariant-Laplacian bound (2026-12-12; owner's label "D108", renumbered since D108 is taken)

**Claims (owner).**
- (1) Ũ_i = W_iU_iW_i⁻¹, with W_i the parallel transport from v. Then K_v = Σ_i (I−Ad_{Ũ_i})ᵀ(I−Ad_{Ũ_i}) transforms by Ad_{g_v}, so λ_min(K_v) is gauge invariant.
- (2) For a loop C of length L: ‖(I−Ad_{U_C})X_v‖² ≤ L Σ_{e∈C}‖(DX)_e‖².
- (3) Family: N parallel plaquettes perpendicular to one spatial axis, transported along the axis, with L_j = 2j+4. Union bound: Pr(∃v: λ_min(K_v) ≤ Nμ/2) ≤ 3V·exp(−Nμ(1−ln2)/8). Outside this event, D†D ⪰ μ/(2(2N+2)²)·I.
- (4) N = O(log²(1/a)). The bound in physical units is ≳ 1/(a² log⁵(1/a)) → ∞. Possibly a UV effect.

**Check (Claude).**
1. **(1) BEWIESEN.** U_i ↦ g_{x_i}U_ig_{x_i}⁻¹ and W_i ↦ g_vW_ig_{x_i}⁻¹, so Ũ_i ↦ g_vŨ_ig_v⁻¹.
   - The D107 induction needs ℓ_i ∉ W_i, and ℓ_i not in any plaquette or path W_j with j < i.
   - In the owner's family the plaquette links are perpendicular to the axis and the paths run along it; the plaquettes sit at distinct sites. Exclusivity holds.
   - Ũ_i is an SO(4)-isometric image of q_{ℓ_i}, so the D97 single-link lemma applies.
2. **(2) BEWIESEN.**
   - Telescoping: (I−Ad_{U_C})X_v is a sum of L isometric images of the edge differences (DX)_e.
   - Lean `loop_cs` (D4Bootstrap.lean) proves ‖Σ_{k<L}a_k‖² ≤ L·Σ‖a_k‖² (norm_sum_le plus sq_sum_le_card_mul_sum_sq).
3. **(3) CONFIRMED.** The union bound needs no independence.
   - Edge-multiplicity count (Claude):
     - An axis edge is used by about N base points, each loop traversing it twice: Σ_{d<N}2(N−d) = N(N+1) appearances.
     - Plaquette edges appear ≤ 2N times. L_max = 2N+2.
   - Hence (Nμ/2)‖X‖² ≤ (2N+2)·N(N+1)‖DX‖², i.e. D†D ⪰ μ/(4(N+1)²)·I.
   - The owner's μ/(8(N+1)²) is weaker and therefore valid. Lattice extent ≥ N+1 along the axis is required (no wrap-around).
4. **(4) arithmetic CONFIRMED.** μ ~ 4/(3β), β ~ log(1/a) and ln V ~ log(1/a) give N ~ log², a lattice-unit bound ~ 1/log⁵, and a physical bound ~ 1/(a² log⁵).

**Scope (OFFEN, not refutations).**
- (a) UV interpretation (heuristic, consistent with the owner's caveat). λ_min(D†D) in lattice units ≳ 1/log⁵ is weaker than, and of the same type as, the perturbative quadratically divergent self-energy of an adjoint scalar in a random gauge background (~g²/a²). It is an unrenormalised UV quantity, not an infrared scale.
- (b) Maxwell but-for (important).
  - For U(1) the adjoint is trivial: passed.
  - But for a charged (fundamental) field in U(1), single holonomies already give |1 − e^{iθ_C}|² > 0 with no null directions. Random fluxes lift λ_min of the U(1) covariant Laplacian in the same way (diamagnetic lift).
  - So "λ_min(D†D) > 0 with high probability" is not, as a mechanism, non-abelian-specific. Maxwell with charged test fields has it and is gapless.
  - Any use for gap(H) must therefore go beyond λ_min(D†D) alone. This is a scoped observation about the class of λ_min(D†D)-based arguments, not an impossibility claim.
- (c) Meaning. For adjoint gauge parameters, D†D is the local gauge-orbit metric (D107 corrections). A positive λ_min says typical configurations are far from reducible: orbit geometry again. The step to gap(H) is OFFEN (Feynman/Singer/Karabali–Nair heuristic; EXTERN).
- (d) Measure. These statements hold under the 4D isotropic Wilson measure, for spatial plaquettes. Transfer to the KS ground-state measure (T062 ν) is OFFEN.

**Verdict.**
- D109 (1)–(4) is BEWIESEN (hand; (2) in Lean). The constant can be improved to μ/(4(N+1)²).
- It is a gauge-invariant, quantitative, lattice-scale statement on orbit geometry. Its connection to the vacuum-subtracted H is OFFEN, with the Maxwell-charged caveat (b). A and B remain OFFEN.

**Refuter corrections to D109** (2026-12-12; confirmed, confidence 0.85)
- Exclusivity holds for every ordering. `loop_cs` compiled (exit 0, standard axioms).
- Indexing: j = 0…N−1 gives an axis multiplicity of N(N−1), not ~~N(N+1)~~.
  - N(N+1) is conservative, so μ/(4(N+1)²) holds. With consistent indexing μ/(4N(N−1)) is about as sharp.
  - The owner's μ/(8(N+1)²) is valid. The periodic extent along the axis must be ≥ N.
- (b) wording: the diamagnetic inequality alone gives only λ_min(A) ≥ λ_min(0) = 0. The strict lift comes from nonzero holonomy (|1−e^{iθ}|² > 0; von Mises conditional law). Renamed ~~"diamagnetic lift"~~ → "flux lift". The scoping stands.
- μ_β for transported Ũ = (WA)q(BW⁻¹) (Claude). The map q ↦ (WA)q(BW⁻¹) is an SO(4) isometry, so every component of ũ is e·q for some unit e ∈ ℝ⁴. The D97 all-directions lemma and the D100 bound apply unchanged: μ_β = 8/(4+6β). CONFIRMED.

### D110 — Owner: polar split of the trace norm; partial vacuum subtraction (2026-12-12)

**Claims (owner).**
- (1) With B_j = B_j⁽⁰⁾ + gC_j, W_j the polar isometry of B_j⁽⁰⁾, P₀ the projection onto constant modes and Q_j = I − W_jW_j†: ‖B_j‖₁ ≥ ‖B_j⁽⁰⁾‖₁ + g‖Q_jC_jP₀‖₁. The mixed term vanishes because ad generators are traceless.
- (2) H − E_ref ≥ (g/(2√2))Σ_j‖Q_jC_jP₀‖₁, with E_ref = (1/(2√2))Σ_j‖B_j⁽⁰⁾‖₁.
- (3) For SU(2): H − E_ref ≥ (g/√(2V))‖A^T‖₂, independent of the number of modes. Maxwell: 0.
- (4) Open: E₀(Λ) − E_ref(Λ).

**Check (Claude, hand derivation).**
1. **(1) BEWIESEN.**
   - Duality: ‖B‖₁ ≥ Re Tr(Z†B) for ‖Z‖ ≤ 1. Take Z = W + Z₂, with Z₂ the polar isometry of QCP₀.
   - W has initial space (ker B⁽⁰⁾)^⊥ (nonconstant modes) and final space ran W. Z₂ has initial space ⊂ constants and final space ⊂ ran Q = (ran W)^⊥. So Z is a partial isometry with ‖Z‖ ≤ 1.
   - The terms:
     - Tr(W†B⁽⁰⁾) = ‖B⁽⁰⁾‖₁;
     - Tr(Z₂†B⁽⁰⁾) = 0, since B⁽⁰⁾ kills constants;
     - Tr(Z₂†C) = ‖QCP₀‖₁;
     - Tr(W†C): W is diagonal in momentum, while C shifts momentum by the modes q of A_i. Only q = 0 contributes, with colour factor tr ad_{A_i(0)} = 0. This holds with the truncation projection too.
2. **(2) BEWIESEN**, using the D108 componentwise oscillator bound.
3. **(3) BEWIESEN (SU(2)), with two lemmas.**
   - (a) Trace-norm lemma.
     - With M = QCP₀ and Y_m(k) = (P_{k,j}^⊥Â(k))_m, where P^⊥ projects out the direction k_{−j} in the index plane i ≠ j:
       - M†M = V⁻¹(tr G·I − Re G), where G = Σ YY† is a colour Gram matrix (since Σ_a|Y×e_a|² structure);
       - its eigenvalues are tr G − g_i;
       - by concavity, Σ√(tr G − g_i) ≥ 2√(tr G), with extreme point g = (tr G, 0, 0).
     - Hence ‖M‖₁ ≥ 2√(T_j/V), with T_j = Σ_k|Y(k)|². This is better than HS (√2·√(T_j/V)), and it is the source of the owner's constant.
   - (b) Transverse lemma: Σ_j T_j ≥ ‖A^T‖².
     - T_j is blind to the longitudinal part, since (A^L)_{−j} ∥ k_{−j}.
     - For A ⊥ k: T_j = (A×k)_j²/(|k|² − k_j²) ≥ (A×k)_j²/|k|².
     - Summing over j gives ≥ |A×k|²/|k|² = |A|².
     - EMPIRISCH (solver/ym_transverse_split_check.rs, 2·10⁶ random (k, A)): ratio min = 1.000000, max = 2.000000.
   - Combining: H − E_ref ≥ (g/√2)Σ_j√(T_j/V) ≥ (g/√2)√(ΣT_j/V) ≥ (g/√(2V))‖A^T‖₂. The owner's constant is CONFIRMED.
4. **Maxwell:** C ≡ 0, so the extra term is 0. Passed.

**Vacuum-subtraction residue (new, quantitative; BEWIESEN mode by mode, scoped to this componentwise class).**
- For free fields, the ground energy per (k, colour) is |k|: two transverse oscillators, the longitudinal mode has ω = 0.
- E_ref per (k, colour) is (1/(2√2))Σ_j|k_{−j}| = (|k|/(2√2))Σ_j√(1−n_j²).
- Cauchy–Schwarz gives Σ_j√(1−n_j²) ≤ √(3·2) = √6, so E_ref ≤ (√3/2)·E₀^free mode by mode.
- The isotropic average is 3π/(8√2) = 0.8330.
- Hence E₀^free(Λ) − E_ref(Λ) ≥ (1 − √3/2)E₀^free(Λ) ≈ 0.134·E₀^free ~ Λ⁴V.
- With E₀ = E₀^free + O(g²Λ⁴V), the route yields H − E₀ ≥ (g/√(2V))‖A^T‖ − (≈ 0.13–0.17)·E₀^free(Λ).
- So the componentwise oscillator scheme loses a fixed fraction of the divergent zero-point energy, because it drops the inter-component cross terms. It cannot give a vacuum-subtracted bound below field strengths ‖A^T‖ ~ √V·Λ⁴V/g.
- Scoped to bounds built from the D108 componentwise split. Not an impossibility statement for vacuum subtraction in general. The owner's point (4) is quantified, not closed.

**Verdict.**
- D110 (1)–(3) are BEWIESEN (SU(2), truncated model, hand derivation).
- The free/non-abelian split is exact, but the reference E_ref misses at least 13.4% of the free zero-point energy, from the componentwise split.
- Next admissible step: a split that keeps the cross terms, e.g. the exact free normal-mode reference E₀^free plus a non-abelian correction, rather than componentwise oscillators. A and B remain OFFEN.

**Refuter corrections to D110** (2026-12-12; (1)–(3) confirmed, confidence 0.88; residue confirmed as a lower bound only, confidence 0.8)
- Split: Tr(W†C) = 0 is basis-independent; the cos/sin basis does not break it. ker B⁰ also contains k ∥ e_j, not only constants. The bound is unaffected.
- The transverse check code is correct. Its comment "0-term if k_{−j} = 0" is wrong: the code uses |A_{−j}|², the correct Q = I case.
- ~~E₀ = E₀^free + O(g²Λ⁴V)~~ is heuristic. The first-order shift is positive, which only enlarges the deficit.
- The residue statement now reads "≥ 0.134·E₀^free" (lower bound), not ~~"≈ 0.13–0.17"~~.
  - EMPIRISCH, exact on the cubic cutoff (solver/ym_eref_cubic_cutoff.rs, K = 8/32/96): E_ref/E₀^free = 0.84491, deficit 0.15509.
- ~~"cannot give a bound below"~~ → "no information for ‖A^T‖ ≲ …".
- ‖A^T‖ is not gauge-invariant. The D108 truncation-artefact caveat still applies.

### D111 — Owner: horizontal projection and the Gauss law under D109 coercivity (2026-12-12)

**Claim (owner).** If L_U = D_U†D_U ⪰ κI, then:
- P_hor = I − D L⁻¹D† is the orthogonal projection onto the horizontal directions;
- ‖E − P_hor E‖² ≤ κ⁻¹‖D†E‖².

The owner then asks whether non-abelian coercivity survives on the physical, horizontal degrees of freedom.

**Check (Claude).**
1. **Elementary, BEWIESEN.**
   - D L⁻¹D† is the orthogonal projection onto ran D, the vertical (gauge-orbit tangent) directions, so P_hor projects onto ker D†.
   - ‖D L⁻¹D†E‖² = ⟨D†E, L⁻¹D†E⟩ ≤ κ⁻¹‖D†E‖².
   - Lean: not done; it is a one-line spectral inequality.
2. **Quantum reading.**
   - In KS, D†E = G is the Gauss-law generator, and physical states satisfy Gψ = 0. The vertical part of E then annihilates ψ exactly, so the inequality is 0 ≤ 0 on physical states.
   - It is quantitative only for approximately gauge-invariant (trial) states.
   - L and E do not commute, so the operator version needs an ordering. The c-number version is fine.
3. **Where L acts on physical dynamics (answer to the owner's question; structural, partly EXTERN).**
   - For gauge-invariant ψ, the kinetic energy is exactly horizontal: ∫|∇ψ|² = ∫|∇_hor ψ|². D109 coercivity is a statement about the vertical directions, so it does not bound the horizontal kinetic or magnetic energy directly.
   - L enters the physical dynamics only through the orbit-space volume (Jacobian).
     - Lattice, elementary: the orbit map g ↦ U^g has differential D, and L_{U^g} = Ad·L_U·Ad⁻¹, so det L is constant on orbits.
     - The orbit volume is ∝ det(L_U)^{1/2} for a trivial stabiliser; D109's λ_min > 0 guarantees the stabiliser is trivial with high probability.
     - Hence Haar measure on links disintegrates as dU = det(L)^{1/2}·d(orbit)·dμ_quot. Status: BEWIESEN modulo the standard coarea formula (EXTERN).
   - Writing ψ = J^{−1/2}φ with J = det(L)^{1/2} turns the gauge-invariant kinetic term into −½Δ_quot + V_J, with V_J = ⅛|∇_hor log J|² + ¼Δ_hor log J (standard Laplace–Beltrami conjugation).
   - This V_J is the Feynman 1981 / Karabali–Nair (2+1) channel (EXTERN, primaries not read), where the field dependence of log det of the orbit metric generates a mass term.
   - D109 gives only a lower bound on λ_min(L), hence log det L ≥ (dim)·log κ: a constant. It does not control the horizontal gradient or Laplacian of log det L, which is what enters V_J.
4. **Coulomb aside (EXTERN).** In Coulomb-gauge reductions (Christ–Lee 1980), the instantaneous colour-Coulomb term involves the inverse of a gauge-fixing operator. Here L ⪰ κ bounds ⟨G, L⁻¹G⟩ from above, i.e. no infrared enhancement. In the Gribov–Zwanziger scenario confinement comes from the opposite (near-zero modes of the Faddeev–Popov operator ∂·D, a different operator). So D109 coercivity is not by itself a confinement or gap mechanism along that line either.

**Verdict.**
- The projection estimate is BEWIESEN (elementary); on exact physical states it is trivial.
- On the physical degrees of freedom, D109 acts only via the orbit-volume Jacobian J = det(L)^{1/2}.
- Concrete next object (OFFEN): bounds on the horizontal derivatives of log det L_U, i.e. on V_J, under the Wilson/KS measure, with the Maxwell control (for U(1), L is the plain lattice Laplacian on gauge parameters and log det L is field-independent, so V_J = 0).
- A and B remain OFFEN.

**Refuter corrections to D111** (2026-12-12; confirmed with corrections; confidence 0.85)
- The stabiliser is never trivial, because the centre Z_N acts trivially. Read "discrete stabiliser". λ_min(L) > 0 gives exactly that, deterministically; ~~"with high probability"~~ was not needed.
- The disintegration holds on the principal stratum only, with normalised orbit measure (Riemannian-submersion fibre formula).
- V_J = ⅛|∇log J|² + ¼Δlog J is verified symbolically by the refuter (sympy, residual 0). ∇_hor and Δ_hor mean the quotient gradient and Laplace–Beltrami operator.
- Maxwell control fixed. For U(1), L has the constant zero mode, so det L = 0. Use det′L divided by the U(1) stabiliser volume. It is field-independent, so V_J = 0.
- Over-claim withdrawn: ~~"L enters only through J"~~.
  - L⁻¹ also enters through the quotient metric (P_hor) and through the quotient curvature: O'Neill, Riemannian submersion; Singer 1981 and Babelon–Viallet (EXTERN).
  - Structure: K_quot(X,Y) = K_tot(X̃,Ỹ) + ¾|V[X̃,Ỹ]|². For YM the O'Neill term is of the form ⟨ρ, L⁻¹ρ⟩ with ρ ∝ Σ_i[X_i, Y_i] (normalisation EXTERN). It is zero for U(1), so it is non-abelian-specific.
  - Direction note (Claude): a curvature lower bound (Lichnerowicz/Bakry–Émery-type eigenvalue bound for the quotient Laplacian) needs ⟨ρ, L⁻¹ρ⟩ bounded below, i.e. an upper bound on L.
    - D109's lower bound L ⪰ κ gives only an upper bound on this term.
    - The trivial bound L ⪯ ‖D‖² (lattice units) gives a positive, lattice-scale O'Neill contribution. It acts on the kinetic (electric, g²/a) part only, so it is a strong-coupling-type statement and not a-uniform (heuristic).
- OFFEN objects now: V_J (log det L derivatives) and the O'Neill term ⟨ρ, L⁻¹ρ⟩ under the Wilson/KS measure.

### D112 — Owner: exact square completion with full free vacuum subtraction; constant-mode Airy bound (2026-12-12; owner's label "D111", renumbered)

**Claims (owner).** Fourier-truncated model, H = ½(−Δ_A + ‖B(A)‖²) with B = curl A + gN(A).
- (1) With b = R·B, R = sgn(curl) on Q-range (nonzero transverse modes): div_A b = Tr|curl|. Hence, exactly, H − E₀^free = ½(∇+b)†(∇+b) + ½‖(I−Q)B‖², with E₀^free = ½Tr|curl|.
- (2) The constant SU(2) modes x_i satisfy B^{(0)}_{ij} = (g/√V)x_i×x_j + c_ij(A′). Spending half the kinetic energy and applying D106 cyclically: H − E₀^free ≥ −¼Σ_jΔ_{x_j} + (g/√(2V))Σ_i|x_i|.
- (3) Airy: E₀ − E₀^free ≥ 3·|a₁|·α^{1/3}γ^{2/3} = 3.50716·g^{2/3}V^{−1/3}.

**Check (Claude, hand derivation).**
1. **(1) BEWIESEN.**
   - Operator identity: (∇+b)†(∇+b) = −Δ − div b + |b|². R is unitary on the Q-range and zero elsewhere, so |b|² = ‖QB‖².
   - div b = Tr(R·dB/dA) = Tr(R·curl) + g·Tr(R·DN(A)). The first term is Tr|curl|.
   - In the second term, DN(A) shifts momentum by the modes of A, and R is diagonal in momentum and colour. Only q = 0 contributes, with colour trace tr ad_{A(0)} = 0. This is the D110 argument; the truncation projection does not change it.
   - The owner's (1) is exact. Corollary: H ≥ E₀^free in the truncated model.
   - Note (structural): in the free case b = |curl|A = ∇W, and ψ = e^{−W} is the free vacuum. In the interacting case b need not be a gradient; the identity does not need it.
2. **(2): structure correct, constant off by √2.**
   - b has no component along the constant-mode coordinates (R vanishes at k = 0), so ½(∇+b)†(∇+b) ≥ −½Δ_x. The shifts c_ij(A′) cannot lower the shifted-oscillator ground energy (D108).
   - Recomputation with g′ = g/√V:
     - Give each component x_j the potential ¼g′²Σ_{i≠j}|x_i×x_j|², with kinetic −αΔ.
     - Ground energy √α·(g′/2)·Tr√M ≥ √α·g′·max_{i≠j}|x_i|, using Tr√M ≥ 2·max (rank-2 blocks; √ is subadditive, so not a sum).
     - Σ_j max_{i≠j}|x_i| ≥ Σ_i|x_i|.
   - With α = ½ (full kinetic) this gives (g/√(2V))Σ|x_i|, the owner's constant, but then no kinetic energy is left.
   - With α = ¼ (half kinetic) it gives (g/(2√V))Σ|x_i|. Corrected: H − E₀^free ≥ −¼Σ_jΔ_{x_j} + (g/(2√V))Σ_i|x_i|.
   - Consistency with D106 (two components, full kinetic, g|x|/√2): reproduced.
3. **(3) corrected.**
   - The Airy ground energy |a₁|α^{1/3}γ^{2/3} (3D s-wave) is correct, and the three components decouple.
   - With α = ¼ and γ = g/(2√V): E₀ − E₀^free ≥ 2.7836 (refuter: 3|a₁|·4^{−1/3}·2^{−2/3} = 2.78364)·g^{2/3}V^{−1/3}.
   - ~~The owner's 3.50716 uses γ = g/√(2V) together with α = ¼, which double-counts the kinetic energy; it is too large by 2^{1/3}.~~ (retracted in D115)
   - The kinetic split θ = ½ is already optimal (θ(1−θ) is maximal there). BEWIESEN (hand), truncated model, constant independent of the number of modes.

**Scope (OFFEN, not refutations).**
- (a) This is exactly the Lüscher small-volume constant-mode effect (E ~ g^{2/3}/L), now with full free vacuum subtraction. The scaling V^{−1/3} = 1/L means the shift vanishes as L → ∞ at fixed g.
- (b) It is a ground-state energy shift, not a gap. The owner states this too.
- (c) g is the bare truncated-model coupling. The truncation breaks local gauge invariance, and the D108 caveat applies.
- (d) The exact identity H − E₀^free = ½(∇+b)†(∇+b) + ½‖(I−Q)B‖² is the most robust new piece. Whether a similar square completion with a gauge-covariant R exists for a gauge-invariant regulator is OFFEN.

**Verdict.**
- (1) BEWIESEN (exact identity, truncated model).
- (2) and (3) BEWIESEN with the corrected constant 2.7836. (D115: 2.7836 superseded by 3.50716, BEWIESEN)
- Ground-state shift only, ~1/L: not a gap, not L-uniform. A and B remain OFFEN.

### D113 — Owner: variational upper bound for E₀ − E₀^free (2026-12-12)

**Claims (owner).**
- H = H_free + gV₃ + g²V₄, with V₃ = ⟨curl A, N(A)⟩ and V₄ = ½‖N‖².
- Test state: the free Gaussian on the nonconstant transverse modes, times a Gaussian with variance t on the 9 constant SU(2) coordinates. Then:
  - ⟨V₃⟩ = 0;
  - g²⟨V₄⟩ ≤ 9g²V(σ_Λ² + t/V)², with σ_Λ² = (3V)⁻¹Σ_{0<|k|≤Λ}|k|⁻¹;
  - E₀ − E₀^free ≤ 9/(8t) + 9g²V(σ² + t/V)².
- With t = (V/(16g²))^{1/3}: upper bound 4.25223·g^{2/3}V^{−1/3} + 18g²σ²t + 9g²Vσ⁴. Lower bound (D112): 3.50716·g^{2/3}V^{−1/3}. Gap between the bounds 21.2% in the constant-mode-only model.

**Check (Claude, hand derivation).**
1. **Kinetic part:** a Gaussian of variance t per coordinate gives ½·(1/(4t)) per coordinate, so 9/(8t) in total. CONFIRMED.
2. **⟨V₃⟩ = 0:** the test state is invariant under A → −A and V₃ is cubic. CONFIRMED.
3. **Wick contraction.**
   - Pointwise variance per (spatial component, colour) is s = σ_Λ² + t/V. Free transverse ⟨|Â(k)|²⟩ = 1/(2|k|) per polarisation, two polarisations, averaged over 3 components.
   - Off-diagonal i ≠ j same-point covariances vanish by cubic symmetry.
   - For independent Gaussian 3-vectors: E|A_i×A_j|² = 9s² − 3s² = 6s². Three pairs and the ½ give 9Vs². Equality, not just ≤. CONFIRMED.
4. **Optimisation:** for f(t) = 9/(8t) + 9g²t²/V, t³ = V/(16g²) and f = 27/(16t) = (27/16)·16^{1/3}·(g²/V)^{1/3} = 4.2522. CONFIRMED.
5. **Lower bound:** the owner still uses 3.50716. The corrected D112 value is 2.7836 (refuter confirmed). With it, the constant-mode-only bounds differ by a factor 1.528 (upper/lower), i.e. a gap of 52.8%, not ~~21.2%~~.

**Scope (OFFEN; important).**
- (a) The test state is valid in the transverse-truncated model. That model removes the longitudinal modes, a further gauge-structure change: Coulomb-like, but without the FP determinant or Coulomb term (cf. D111). The D112 lower bound was derived for the model with B = curl A + gN(A). Applying both bounds to the same model requires checking that D112 holds in the transverse-only truncation.
  - D112's trace argument is unaffected.
  - B's longitudinal parts from N stay in (I−Q)B.
- (b) The cutoff terms are the standard perturbative vacuum-energy shift:
  - 9g²Vσ⁴ ~ g²VΛ⁴/(144π⁴)·… is extensive and quartically divergent;
  - 18g²σ²t ~ g²Λ²t is the constant-mode mass from free fluctuations.
  - At O(g²) the true E₀ − E₀^free = g²⟨V₄⟩_free − g²Σ|⟨n|V₃|0⟩|²/E_n generically contains such a cutoff-dependent extensive term too. The owner's caution "does not imply divergence" is formally right; perturbatively such a term is expected (heuristic).
- (c) Main point: E₀ − E₀^free is a vacuum-energy quantity. Two-sided bounds on E₀ give no information on E₁ − E₀, the gap. Even exact knowledge of E₀ leaves the gap undetermined.
  - The next object must be a lower bound on H − E₀ on (ground state)^⊥.
  - Example route: H − E₀ = [½(∇+b)†(∇+b) + ½‖(I−Q)B‖²] − (E₀ − E₀^free). Using it needs a lower bound of the bracket on the orthogonal complement that exceeds the upper bound on (E₀ − E₀^free). This is feasible only where the constant-mode part dominates, i.e. small V and small Λ (Lüscher regime).

**Verdict.**
- D113 upper bound (1)–(4): BEWIESEN (hand; truncated transverse model). The relative gap between the bounds is 52.8% after the D112 correction. ~~52.8%~~ → 21.2% after D115
- These are vacuum-energy statements, not gap statements. A and B remain OFFEN.

### Refuter corrections D112 / D113 (2026-12-12)
- **D112** (refuter: confirmed, 0.88; independent re-derivation plus numerics, 60k samples: min(Tr√M − 2max) = +1e−5):
  - Identity, signs, Tr(R·DN) = 0 and "no kinetic loss" all hold.
  - ~~The constant is 2.78364, written ~~2.7837~~ **2.7836**. The owner's 3.50716 = 2^{1/3}·2.78364 is the double-counted kinetic term.~~ (retracted in D115)
  - θ = ½ is optimal only within the family of half-split bounds, not globally.
  - D108 shift step: add that a sum of shifted PSD quadratics equals one shifted quadratic plus a constant ≥ 0.
  - Next probe: exact diagonalisation of a tiny truncated model to check H − E₀^free ≥ 0.
- **D113** (refuter: confirmed, 0.92; MC E|a×b|²/s² = 5.995; cubic-cutoff covariance diagonal to 1e−16):
  - (1)–(4) are BEWIESEN (hand), in the transverse-truncated model only. Ratio 4.25223/2.78364 = 1.5276.
  - The 52.8% applies only to the constant-mode-only comparison, because the cutoff terms are extensive.
  - ~~The owner's 3.50716 is not refuted by the upper bound; its rejection rests solely on the D112 double-count argument.~~ (retracted in D115)
  - Scope (a) OFFEN: D112 must be shown to hold in the transverse model. Next probe: write out div_A b in transverse-only coordinates.

## D114 — Correlated test state (1 − g u)ψ₀, optimal cubic correlation, helicity cancellation (owner, 2026-12-12)
**Prediction (before checking):** the optimal u reproduces the second-order Rayleigh–Schrödinger coefficient (Hylleraas). Therefore correct, but the result is again a vacuum-energy statement, extensive ~ g²VΛ⁴, and carries no gap information.

**Hand check (Claude):**
1. V₃² ≤ 4V₂V₄ pointwise is Cauchy–Schwarz (equivalently ½‖B‖² ≥ 0 for all g). Correct, and it adds nothing beyond positivity. Abelian configurations (N = 0) are quartic null directions: correct.
2. Ground-state transform with φ = 1 − gu, u odd cubic. Exactly: E₀ − E₀^free ≤ [g²(E V₄ − E uV₃ + ½E|∇u|² − E uV₃) + g⁴E u²V₄] / (1 + g²E u²). The g³ terms vanish by parity. This is a rigorous upper bound for every g at fixed cutoff, with no constant modes.
3. EL equation: Lu = 2V₃ with L = −Δ + 2Σωᵢqᵢ∂ᵢ (L = 2(H₀ − E₀^free) after the ground-state transform). Correct. The value at the optimum is E V₄ − 2⟨V₃, L⁻¹V₃⟩ = the exact second-order RS coefficient E^{(2)}. Equivalence with D112: ½E‖RN − ∇u‖² + ½E‖(I−Q)N‖², using div(RN) = 0 and ⟨ωq, RN⟩ = V₃.
4. T is totally symmetric, because ε_ijk f^{abc} is symmetric under pair exchange. Tadpoles vanish for colour-diagonal modes (f^{aab} = 0). On distinct triples L(q_iq_jq_k) = 2Ω q_iq_jq_k, so u = Σ T (Λ/(3Ω)) qqq. Correct.
5. Coefficient (unordered triples, Q range): ½E‖QN‖² = Σ 4ΩT²vvv, and E uV₃ = Σ 4T²(Λ²/Ω)vvv. Residual Σ 4T²vvv·Ω(1 − r²), with 1 − r² = 4Ω₊Ω₋/Ω². In ordered form this is (2/3)Σ T²vvv·4Ω₊Ω₋/Ω = C_T. **Owner's formula correct.** Same-helicity triads (r = ±1) contribute 0.
6. Lean: `helicity_residual`, `helicity_residual_bounds` in D4Bootstrap.lean (exit 0, standard axioms).

**Scope:**
- (a) This is the second-order PT coefficient in Hylleraas form (provenance: known, Hylleraas 1930 / RS). New is only the helicity factorisation of the YM triad term. The analogy to A₃(+++) = 0 (spinor helicity) is EXTERN and only an analogy.
- (b) Power counting (heuristic): T² ~ 1/V and #triads ~ (VΛ³)² give C_T + C_⊥ ~ VΛ⁴. This is the standard extensive UV vacuum-energy shift, a c-number counterterm. "Control on cutoff removal" without subtraction is therefore not meaningful; the object diverges like D113's 9g²Vσ⁴.
- (c) Constant modes are excluded (v₀ = ∞, L not invertible). Triads with one zero mode (k, −k, 0) need the D113 treatment, so a combination with the g^{2/3} term is OFFEN.
- (d) E₀ bounds say nothing about E₁ − E₀ (as in D113).

**Verdict:** (1)–(5) BEWIESEN (hand + Lean for the algebraic core) in the Fourier-truncated transverse model without constant modes. The helicity cancellation holds at O(g²). Scope (b)–(d) as above. A, B OFFEN.

## D115 — Transverse transfer of D112; constant 3.50716 via a split over ordered pairs (owner, 2026-12-12)
**Prediction:** (1) correct (same as the refuter's colour-diagonal argument from D112); (2) to be checked, because my D112 objection rested on an unproven double count.

1. **div_q(RN) = 0 in the transverse model:** ∂N^a/∂q_{αa} = 0 because f^{aac} = 0. R and the transverse projection act only on space. Hence div(RB) = Tr|curl| and the square completion holds in the transverse truncation. BEWIESEN (hand), for any compact simple G in an orthonormal colour basis. Scope: the transverse truncation is not the Coulomb-gauge Hamiltonian (no Coulomb term, no FP determinant); this is a statement about the model.
2. **Constant mode split:** the kinetic term splits as −½ΣΔ = −¼ΣΔ + Σ_jΣ_{i≠j}(−⅛Δ_{x_j}). Each j has two partners, so the sum is exactly −½. The potential satisfies ½Σ_{i<j} = Σ_ordered ¼, so it too is used exactly once.
   - Per ordered pair, x_i is a fibre parameter (Δ_{x_j} does not act on it). There is a 2D oscillator perpendicular to x_i; the component of c_k along x_i contributes a constant ≥ 0, and c_k is x-independent (zero-momentum component, cyclic (i,j,k)). This gives 2√(⅛·¼g²|x_i|²/V) = g|x_i|/(2√(2V)).
   - Summing over the two partners gives (g/√(2V))Σ|x_i| alongside −¼ΣΔ. Airy: 3|a₁|·4^{−1/3}·(g²/(2V))^{1/3} = (3/2)|a₁|·g^{2/3}V^{−1/3} = **3.50716**. BEWIESEN (hand).
   - **Retraction (Claude):** my D112 correction "only g/(2√V), 2.7837" was wrong as an objection to the constant. My route (Tr√M_j ≥ 2·max, sorted-sum step) is valid but lossier; 2.7836 remains a valid but weaker bound. The refuter's D112 "double count confirmed" referred to the owner's original route (γ from D106 at α = ½ combined with α = ¼, without justification). The constant itself is correct.
   - Consequence for D113: the constant-mode-only ratio is 4.25223/3.50716 = 1.2124, so the gap is **21.2%** (the owner's value).
3. **Unchanged:** vacuum-energy statements only, no information on E₁ − E₀; the cutoff terms are extensive; A, B OFFEN.

### Refuter D114 (confirmed, 0.93)
- Exact Wick check (solver/ym_d114_helicity_wick_check.rs: 6 modes, 4 trials) gives F(u*) = EV₄ − EuV₃ = formula to relative error ≤ 8.6e−16. The first variation is ≤ 5e−12, including repeated indices; the second variation is > 0. Because the functional is convex, u* is the global minimiser of the g² coefficient.
- Correction (i): T_iij = 0 does not follow from total symmetry. It is a premise and holds only in a colour-diagonal basis (f^{aac} = 0). Such a basis exists, because curl is real symmetric and colour-blind, so e_α ⊗ c_a is real, curl-diagonal and colour-diagonal (Claude).
- Correction (ii): u* is optimal only for the g² coefficient, not for the full Rayleigh quotient at finite g. The bound remains valid.
- (iii) C ~ VΛ⁴ stays heuristic/OFFEN; (iv) scope (c) is correct.
- Next probe: build T explicitly from the SU(2) helicity modes on T³ (|k| ≤ √2), and check total symmetry, T_iij = 0 and the zero residual for same-helicity triads.

### Refuter D115 (confirmed, 0.88)
- Each step re-derived independently:
  - b_x = 0, because k = 0 is not in the Q range;
  - c is x-independent, by momentum conservation at k = 0;
  - the ordered-pair split uses each term exactly once;
  - 2D oscillator gives g|x_i|/(2√(2V));
  - Airy: (¼·½)^{1/3} = ½, so 1.5|a₁| = 3.507161;
  - div(RPN) = 0 via f^{aac} = 0.
- Residual risk: the normalisation convention ‖B‖² = Σ_{i<j}|B_ij|² and the g/√V factor on the zero mode were matched to D112 but not checked against the source.
- Note: the refuter evaluated the Airy constant with scipy (Python). That breaks the Rust/Lean rule, but it is only a constant check and agrees with |a₁| = 2.338107 in the log.
- Next probe: the ground energy of the 9D constant-mode model −½Δ + (g²/2V)Σ_{i<j}|x_i×x_j|² must lie in [3.50716, 4.25223]·g^{2/3}V^{−1/3}. The refuter recalled the Lüscher–Münster value (~4.12) without checking it; it is UNVERIFIED and must not be cited before the primary source is read.

- Lean (2026-12-12): `pair_osc_const` (2√(⅛·¼) = 1/(2√2)) and `airy_prefactor` ((¼·½)^{1/3} = ½) in D4Bootstrap.lean, exit 0, standard axioms. The operator steps (fibre bound, Airy ground state) remain hand proofs.

## D116 — Singlet gap of the 9D constant-mode model (owner, 2026-12-12)
**Prediction:** correct for the pure 9D model H₉ = −½Δ + ½Σ_{i<j}|x_i×x_j|² (units g²/V = 1) in the colour-singlet sector. It does not transfer to the full truncated model, because the D113 upper bound there carries extensive cutoff terms.

**Hand check (Claude):**
1. H₉ ≥ K = Σh_i with h_i = −¼Δ_i + |x_i|/√2 (D115 with c = 0). Both commute with global SO(3) colour rotation. Min–max on the invariant subspace gives E_n(H₉|inv) ≥ E_n(K|inv).
2. Rescaling: h_i is ½(−d²/ds² + s + l(l+1)/s²) per partial wave, because λ = 2^{−1/2} and the energy factor is ½. Ground state 3|a₁|/2 = 3.50716.
3. Singlet spectrum of K: (l₁,l₂,l₃) needs the triangle condition, so a single l = 1 is excluded. The candidates are a radial excitation, (2|a₁|+|a₂|)/2 = 4.382081, and (1,1,0) ≥ |a₁|/2 + L₁-bound. Higher l lie higher.
4. L₁u/u = r/2 + (9√2/4)r^{−1/2} with u = r²exp(−(√2/3)r^{3/2}) is correct (hand). The minimum is (3/2)(81/8)^{1/3} = 3.245063, and the ground-state transform gives L₁ ≥ 3.2451. Numerical control (solver/ym_d116_l1_airy_eig.rs, FD n = 2·10⁵, Sturm): λ₁(L₁) = 3.361255, |a₁|, |a₂| reproduced to 6 digits. True E_rot = 4.5303 > E_rad.
5. E₀(H₉|inv) ≤ 4.252234: the isotropic Gaussian from D113 (σ = 0) is a colour singlet.
6. ⇒ **E₁ − E₀ ≥ 0.12985·g^{2/3}V^{−1/3}** for H₉ in the singlet sector. BEWIESEN (hand), Lean OFFEN.

**Scope:**
- (a) This holds only for the pure 9D model. In the full truncated model, H − E^free ≥ K still holds (D115), but the upper bound on E₀ − E^free carries 18g²σ²t + 9g²Vσ⁴ ~ g²VΛ⁴. The subtraction then gives nothing, so it is NOT transferable without new control of the nonconstant modes.
- (b) Qualitatively a gap > 0 for H₉ is known (discrete spectrum, Simon 1983; unique ground state); the new part is the explicit constant. The g^{2/3}/L scaling is Lüscher's small-volume regime (EXTERN) and → 0 as L → ∞, so it is not a-/L-uniform.
- (c) Toron/centre periodicity of the torus and effective potentials from integrating out the nonconstant modes are not contained in H₉.
- (d) "Δ_phys" is a misnomer; this is the gap of the 9D model.

### Refuter D116 (confirmed, 0.90)
- (i)–(iv) re-derived independently. Further singlet candidates of K: (1,1,0) 4.530; (1,1,1) 5.042; (2,2,0) 5.417; double radial excitation 5.257. None lies below 4.382; the radial level is 3-fold degenerate. The ground-state transform is valid, since the C_c^∞ core and 0 are limit-point.
- Independent Rust check (FD n = 4·10⁵) gives gap 0.129849. Exact value: E_rad = 4.3820821.
- The bound is not sharp; the true singlet gap is very likely larger (unchecked).
- Simon 1983 and Lüscher scaling: EXTERN (primary sources not read).
- Addition: only the Gauss law of constant gauge transformations is imposed. Large gauge transformations and Weyl/centre symmetries are not; imposing them would not break the bound, because the Gaussian is fully symmetric.
- Next probe: Rayleigh–Ritz for H₉ in an SO(3)-singlet oscillator basis (Rust), giving upper bounds on E₀ and E₁. Lean for the arithmetic.

## D117 — Correlated variational state (1 − P/60)·Gauss, E₀(H₉) ≤ 1477163/356400 (owner, 2026-12-12)
**Prediction:** the value is reproducible, because the state is a legitimate singlet trial function. The gap bound improves accordingly, still only for H₉.

**Independent exact check (Claude, Rust, i128 rationals; solver/ym_d117_correlated_variational_exact.rs):**
- ΔP = 0 for P = W − (2/11)|y|⁴: 0 non-vanishing Laplacian terms. Correct.
- E = [(1/(2t))(E|∇φ|² − E φ y·∇φ + ¼E|y|²φ²) + ½t²E Wφ²]/Eφ² with φ = 1 − εP, y ~ N(0, I₉).
- Control at ε = 0, t = 1 gives 9/8 + 9 = 10.125, consistent with D113.
- **ε = 1/60, t = 5/12: E = 1477163/356400 = 4.144677328844, exact, agreeing with the owner.** ~~A grid scan (ε ∈ [0, 1/30], t ∈ [0.30, 0.60]) finds no lower value.~~ (wrong: my t grid had step 0.01; the refuter finds 4.144620 at ε = 0.0165, t = 0.4155, i.e. Δ ≈ 6·10⁻⁵. Irrelevant, because the bound holds for the stated point; per the owner rule, no further constant optimisation.)
- Singlet: W and |y|⁴ are invariant under O(3)_colour (indeed O(3)×O(3)), so ψ lies in the singlet sector. ψ is in the form domain (polynomial × Gauss).
- ⇒ E₀(H₉|inv) ≤ 4.1446773. With D116, E₁ ≥ 4.3820821, so **E₁ − E₀ ≥ 0.2374048·g^{2/3}V^{−1/3}** for H₉. BEWIESEN (exact rational computation plus hand frame; Lean OFFEN).

**Scope:** as in D116(a)–(d). This holds only for H₉, is not L-uniform (→ 0 as L → ∞), and "Δ_phys" is a misnomer. D116 is already confirmed independently (refuter 0.90), contrary to the owner's note.

### Refuter D117 (confirmed, 0.88)
- Re-implemented independently (own Rust code, Q = 11P). Exact moments: EQ = 0, EQ² = 9900, EW = 18, EWQ = 900, EWQ² = 487800.
- E = 1477163/356400 reproduced exactly; singlet property confirmed; combination with D116 is correct.
- Correction: the grid-scan claim was wrong; struck above.
- Residual risk: the D116 E₁ bound (Lean OFFEN). Next probe: certify E₁ ≥ 4.3820821 exactly (Lean or exact Rust).

## D118 — Temple threshold, Ritz extension by Q = R² − 22R + 99 (owner, 2026-12-12)
**Prediction:** the Ritz matrix is reproducible; the D117 variance lies above the Temple threshold.

**Exact check (Claude, Rust i128 rationals; solver/ym_d118_ritz_variance_exact.rs, t = 5/12, R = |y|²):**
- Var_D117(H) = 31537730111/127020960000 = **0.248288**, above the owner's bound of 0.19. Temple threshold (E − 3.50716)(b − E) = 0.151350, matching the owner's 0.15134. ⇒ D117 does not certify anything via Temple. Correct.
- ⟨φ₁, Q⟩ = 0 exactly: a harmonic degree-4 P is orthogonal to radial functions, and EQ = 0. Coupling A₁₂ = A₂₁ = 75/11, normalised √(125/2178) = 0.2395665; H₂₂ = 30589/2640 = 51/10 + 10275/1584 = 11.5867424. **Ritz matrix exactly as the owner gives it.**
- Smaller Ritz eigenvalue: **E₀(H₉|inv) ≤ 4.1369735** (Q is radial, hence a singlet). With D116, **E₁ − E₀ ≥ 0.2451086·g^{2/3}V^{−1/3}**. BEWIESEN (exact computation, owner algebra + independent Rust).
- Additional finding: Var of the D118 Ritz state = **0.2705**, larger than for D117, with Temple threshold 0.1544. Energy minimisation does not lower the variance. Temple remains out of reach and the lower bound stays 3.50716.
- Residual/Krylov extension: ‖(H − ⟨H⟩)ψ‖² = Var is standard (Lanczos; Temple 1928; provenance known). The polynomial parameter count is OFFEN, as the owner says.

**Scope:** as in D116(a)–(d), H₉ only. Not L-uniform; the transfer to nonconstant modes without extensive UV errors is OFFEN and is the actual obstruction.

### Refuter D118 (confirmed, 0.92)
- Fresh exact recomputation reproduces Var 0.248288, the threshold 0.151350, the Ritz matrix, 4.136973452 and the Ritz-state variance 0.270465. The Temple lower bounds would be 3.0988 and 3.0335, both < 3.50716.
- Correction: "Energy minimisation does not lower the variance" was observed only for this pair of states. It is not a general statement.

## D119 — Exact certificate λ₁ ≥ b₁, λ₂ ≥ b₂ for −u'' + ru on (0,∞) (owner assignment, 2026-12-12)
**Prediction:** u_{b₁} > 0 on (0,∞) and u_{b₂} has exactly one zero. A negative control with b just above |a_n| must fail.

**Reduction (hand, classical SL theory):** Neumann bracketing at R = 12 gives H ≥ H_{D,N}(0,R) ⊕ H_N(R,∞). The outer part is ≥ R = 12 > b. For the inner part, the Prüfer angle θ(R; b) increases in b, θ' = 1 at zeros of u, and eigenvalues are θ(R) = π/2 + (n−1)π. Hence u_b with k zeros in (0,R) and u(R)u'(R) > 0 means exactly k eigenvalues < b. So: k = 0 ⇒ λ₁ ≥ b₁; k = 1 ⇒ λ₂ ≥ b₂.

**Certificate (exact arithmetic):**
- Taylor recurrence, Rust with integers e_n (c_n = e_n/(n!Dⁿ)) and a self-written bigint; tail bound 3mρ/(1−ρ), with an analogous bound for u'.
- On [0,b], a grid with K = 200/400 and local Grönwall bounds (|u| + |u'|)·1/(1 − Lh), with L = max(1,b). Each interval is certified as positive or negative or as monotone (u' < 0); u' > 0 on [0,h].
- On [b,R] the lemma: u'' = (r−b)u allows at most one simple zero, so equal signs at b and R mean no zero.
- Result: b₁ has 0 zeros, u(b), u(12), u'(12) > 0 (u(12) ≈ 2.1e−2, tail 8e−43). b₂ has 1 zero, u(b), u(12), u'(12) < 0 (u(12) ≈ −3.1e−4, tail 1.5e−40). **CERTIFIED.**
- **Negative control:** b₁ + 2e−10 and b₂ + 2e−10 are rejected, because the sign at R flips (u(12) ≈ −4.9e−2 and +1.6e−4).
- Rotational sector: 2.1633³ < 81/8, so E_rot ≥ b₁/2 + (3/2)·2.1633 = 4.414004 > E_rad.
- ⇒ E₁(K|sing) ≥ b₁ + b₂/2 = 4.3820821324, and with D117 **E₁ − E₀ ≥ 0.2374048036 > 0.2374048** (H₉, units g^{2/3}V^{−1/3}).
- Lean: formal/YM001/D119Cert.lean has an independent ℚ implementation (grid NG = 60, endpoint N = 220). `#eval` gives (true, true, false, false) including both negative controls. The kernel check `decide +kernel` of the endpoint part `endpoint_b1` passed (standard axioms). The kernel checks of the full certificates cert_b1 and cert_b2 are running (> 10 min).
- Not in Lean: the SL/Prüfer reduction, the tail lemma and the Grönwall lemma (hand proofs).
- Files: solver/ym_d119_airy_eigen_certificate.rs, formal/YM001/D119Cert.lean.

### D119 completed — certificate from six signs (owner variant, 2026-12-12)
- **Zero count on (0,b]:** Sturm comparison with w'' + bw = 0 (b − r ≤ b) gives zero spacing ≥ π/√b. Since 4π² > b₁³ and 9π² > b₂³, there is at most 1 inner zero for b₁ and at most 2 for b₂. The sign of u(b) fixes the parity, so 0 zeros (b₁) and exactly 1 zero (b₂).
- **[b,R]:** at most one simple zero; with equal signs at b and R there is none. Beyond R, u and u' share a sign, so u is monotone and has no further zero.
- **Eigenvalue count:** Neumann bracketing at R (as above) gives λ₁ ≥ b₁ and λ₂ ≥ b₂.
- **Six signs, R = 16, N = 260, exact:**

  | case | u(b) | u(16) | u'(16) | u(16) | tail |
  |---|---|---|---|---|---|
  | b₁ | + | + | + | ≈ 1.6e4 | 8e−30 |
  | b₂ | − | − | − | ≈ −81 | 2e−27 |

- **Negative control:** with +2e−10 above the true zeros, the signs at R flip, so the certificate is rejected.
- **Lean, formal/YM001/D119Cert.lean, exit 0, standard axioms only, no sorry, all four theorems kernel-checked:**
  - `six_signs` (decide +kernel; independent ℚ implementation including the tail bound and the ρ < ½ check);
  - `sturm_spacing` (b₁³ < 4π², b₂³ < 9π², via π > 3);
  - `gap_arith` (b₁ + b₂/2 − 1477163/356400 > 0.2374048);
  - `rot_arith` (2.1633³ < 81/8, E_rot > E_rad).
- **Hand proofs, not in Lean:** Sturm comparison, Prüfer/Neumann bracketing, the forbidden-region lemma, the tail lemma (3mρ/(1−ρ)), and the D116 reduction (H₉ ≥ K, min–max, triangle rule).
- The grid certificate (Rust, K = 200/400, Grönwall) agrees and serves as a second, independent zero count. The Lean kernel checks of the grid variant were stopped as superseded.
- **Result: E₁(H₉|sing) ≥ 4.3820821324 and Δ₉ > 0.2374048·g^{2/3}V^{−1/3}. CERTIFIED** (exact arithmetic + Lean arithmetic + classical SL theory by hand).
- **D115–D119 FROZEN** (owner decision 2026-12-12). No further constant optimisation. Next focus: nonconstant modes, cutoff-uniform vacuum subtraction.

### Refuter D119 (confirmed, 0.93)
- Bracketing via form-domain inclusion and min–max, the Prüfer quadrant argument, the tail indices (3mρ/(1−ρ) and the u' tail), Grönwall, grid coverage without gaps, and the forbidden-region lemma all hold.
- The refuter reran independently: identical output; N = 300 unchanged; b₁ − 2e−8 gives u(12) = 7.04, consistent with linear sensitivity.
- Corrections:
  - (a) Negative controls in main: already done in the six-sign version (`sturm6`, +2e−10 rejected).
  - (b) The gap figure is conditional on D117 (refuter 0.88) and D116 (E₁ ≥ b₁ + b₂/2, refuter 0.90). Both are confirmed, so the overall status is CERTIFIED for H₉ in the chain D116 + D117 + D119.
  - (c) The kernel checks cert_b1 and cert_b2 (grid variant) were stopped as superseded. The six-sign certificate `six_signs` is kernel-checked.

## D122–D124 — Constant chromomagnetic background: proper-time UV subtraction (owner, 2026-12-12)
Note: the owner references D120/D121, but these are not in this log (not received). Numbering follows the owner.
**Prediction:** the one-loop result is the known Savvidy/Nielsen–Olesen calculation (EXTERN); correct; the rigorous bound holds only for b·a² ≤ 1; not a statement about the interacting H.

**Hand check (Claude):**
- **D122, spectrum:** charged spin-1 modes with g = 2: λ = k₃² + (2n+1)b ± 2b. The s_z = 0 component cancels against the gauge direction.
  - Landau heat kernel per charge: (4πt)^{−3/2}·bt/sinh(bt). Two charges (real colours 1, 2) and the spin factor 2cosh(2bt), minus the free comparison of 4 modes, gives ΔK = 4(4πt)^{−3/2}[bt·cosh(2bt)/sinh(bt) − 1]. Correct.
  - Series: 11/6 x² + 127/360 x⁴. Correct (Lean `d122_coeffs` for the coefficient arithmetic).
  - Energy: δE = −(1/(4√π))∫dt t^{−3/2}ΔK. The x² term gives −(11b²/(48π²))·log(T/a²). Correct.
  - Agreement with Savvidy (SU(2), 11/(48π²)) and the β coefficient: EXTERN; I have not read the cited MDPI source, so not ZITAT.
  - The field-linear and "quadratic" t-orders cancel (the bracket starts at x²). Consistent with the owner's D120 statement as quoted.
- **D123, inequality:**
  - The coefficients c_n = [4ⁿ − 1/(2n+1) − 11n/3]/(2n)! are correct; c₁ = 0, c₂ = 127/360.
  - c_n > 0 for n ≥ 2: Lean `d123_coeff_pos` (11n + 3 < 3·4ⁿ).
  - Majorant: 10/13 = (2/3)/(1 − 2/15). Lean `d123_consts`.
  - **Condition:** f/x⁴ ≤ Σc_n is shown for 0 ≤ x ≤ 1 (proof route via x^{2n−4} ≤ 1, sinh x ≥ x). Numerically (refuter) the inequality holds up to x ≈ 4.12 and fails beyond, since f ~ x·eˣ. b·a² ≤ 1 is therefore sufficient, not necessary.
  - Numerically (solver/ym_d123_propertime_bound_check.rs): Σc_n = 0.4325, f(1) = 0.368.
  - Error: (1/(4√π))∫₀^{a²} t^{−3/2}·(1/(2π^{3/2}))t^{−3/2}·(10/13)b⁴t⁴ dt = (5/(104π²))b⁴a⁴. Correct. For b = 1 this is 4.87e−7, −11, −15, −19 at a = 10^{−1..−4}.
- **D124:** Σ_{α>0} α(B)² = ½Tr(ad_B²) = (C_A/2)‖B‖² in an orthonormal basis. This gives −(11C_A/(96π²))g²‖B‖²·log. Correct; SU(2) is reproduced. The error bound holds root by root, under b_α a² ≤ 1 for all α.

**Verdict:** D122–D124 BEWIESEN (hand + Lean for the coefficient and constant arithmetic), as statements about the one-loop proper-time energy density on (0,T] in a fixed constant Cartan background.

**Scope (essential):**
- (a) This is a one-loop Gaussian fluctuation determinant around a classical background, i.e. the standard background-field calculation (Savvidy 1977, Nielsen–Olesen 1978; EXTERN). New is only the explicit remainder constant.
- (b) A proper-time regulator is not a lattice regulator and not a regularisation of the Hamiltonian. "Cutoff-uniform" holds only for this one-loop density, not for H.
- (c) IR: λ_{0,−} = k₃² − b < 0 (Nielsen–Olesen). The t-integral diverges for T → ∞ (e^{bt} growth). Without T there is no well-defined real energy; the owner names this correctly.
- (d) The log term is the coupling renormalisation, i.e. asymptotic freedom. It says nothing about E₁ − E₀ and gives no gap.
- (e) Lean covers the coefficients and constants only. The heat-kernel and spectrum derivation is a hand proof.

### Refuter D122–D124 (confirmed, 0.88)
- Mode counting re-derived independently: M = −D² + 2F maps D_iφ to D_i(−D²φ), so subtract one scalar; W₃ is a pure scalar and cancels. Factor 4 confirmed.
- Log coefficient in Rust: 0.02321944 = 11/(48π²). D124 normalisation confirmed.
- Corrections:
  - (i) The condition b·a² ≤ 1 is sufficient, not necessary (entry adjusted above).
  - (ii) The bound (5/(104π²))b⁴a⁴ covers only the remainder on (0, a²]. The finite T-dependent part on (a², T] is not controlled.
  - (iii) "BEWIESEN" rests on a hand derivation of the spectrum, which this refuter has checked independently; Lean covers only the arithmetic.
- Next probe: read Nielsen–Olesen 1978 (Nucl. Phys. B144) as primary source, to raise the status from EXTERN to ZITAT.

### Source check D122/D124 (2026-12-12)
- **Read (ZITAT, secondary source):** G.K. Savvidy, arXiv:1910.00654v3.
  - Eq. (5.90), p. 17: Re L⁽¹⁾ ≈ −(11g²/48π²)(H²/2)·ln(g²H²/μ⁴) for SU(2).
  - Eq. (6.95)/(6.96), p. 19: L = −F − (11N/96π²)g²F(ln(2g²F/μ⁴) − 1).
  - p. 25: unstable mode k₀² = k_∥² − gf₁, attributed to Nielsen–Olesen [30] and Skalozub.
- **Comparison:** ε = −L for a static magnetic field gives (11/48π²)g²H²·ln(gH/μ²) for SU(2), and (11N/96π²)g²B²·ln(gB/μ²) for SU(N). With T ~ 1/b and μ² ~ 1/a², this agrees with D122 (−11b²/(48π²)·log(T/a²)) and D124 (C_A = N). λ_{0,−} = k₃² − b agrees with p. 25.
- **Primary sources NOT read (stay EXTERN):**
  - Nielsen–Olesen NPB 144 (1978) 376: Elsevier 403; CERN-CDS blocked by an Anubis bot check; KEK ECONNRESET (×2); INSPIRE record 130542 has no full text.
  - Savvidy PLB 71B (1977) 133: not attempted.
  - Savvidy PhD 1977 (inp.demokritos.gr/~savvidy/phd.pdf): HTTP 404.
- Primary access needs a JS-capable browser for CDS or an interlibrary loan. (The owner's MDPI source remains unread.)

## D125–D127 — Nonlinear stabilisation of the Nielsen–Olesen mode in the LLL sector (owner, 2026-12-12)
**Prediction:** the energy identity is correct, given the normalisation A¹ + iA² = w and the unstable polarisation. This is the Ambjørn–Nielsen–Olesen "hidden Higgs" mechanism (NPB 152 (1979) 75; EXTERN, known secondarily from Savvidy arXiv:1910.00654 p. 25). Classical, fixed neutral background, no gap statement.

**Hand check (Claude):**
- **D125, identity:**
  - With A³ = background (curl = Bẑ) and charged w₁ = w, w₂ = −iw, w₃ = 0: F³₁₂ = B + g·Im(w₁*w₂)·2/2 = B − g|w|², F^ch₁₂ = D₁w₂ − D₂w₁ = −i(D₁ − iD₂)w, and F^ch₃ⱼ = ∂₃wⱼ, giving 2|∂₃w|²·½.
  - So E = ½∫[(B − g|w|²)² + |(D₁−iD₂)w|² + 2|∂₃w|²] holds exactly within the ansatz. Correct for the normalisation A¹ + iA² = w; with the 1/√2 normalisation, g → 2g.
  - LLL reduction: correct, and the quadratic coefficient −gB reproduces λ = k₃² − gB.
  - The Cauchy–Schwarz bound E ≥ (g²/(2V))(S − BV/g)² + ‖∂₃w‖² is correct.
  - Remark: classically, ½‖F‖² ≥ 0 always holds. "Not unbounded below" is therefore trivial; the substance is the amplitude control S ≈ BV/g.
- **D126:** S* = BV/(gβ_A), E/V = (B²/2)(1 − 1/β_A). Correct.
  - β_A(square) = θ₃(e^{−π})² = 1.180341. Independently checked by direct quadrature of the LLL lattice function, solver/ym_d126_abrikosov_beta_check.rs: 1.180341. 1 − 1/β = 0.152787, i.e. 15.28%. Correct.
  - Provenance: Abrikosov parameter (Abrikosov 1957); W-condensate lattice (Ambjørn–Olesen). Known, EXTERN.
- **D127, mode density:** (b/2π)·(2√b/2π) = b^{3/2}/(2π²). Correct, finite, UV-independent.
- **D127, quantum bound:** ⟨(S/V − B/g)²⟩ ≤ 2e/(g²) needs e = ⟨H⟩/V (energy density) and kinetic ≥ 0. It holds as stated if the sector contains ONLY the unstable modes |k₃| < √b. If it contains all LLL k₃ modes, ⟨H⟩ includes zero-point energy ~ bΛ² (cutoff-dependent), and the bound is not cutoff-uniform.

**Verdict:** D125–D127 BEWIESEN (hand plus Rust β_A check) within the ansatz: LLL, one polarisation, neutral background B FIXED, classical or restricted quantisation.

**Scope:**
- (a) The ansatz restricts the configuration space. The true classical minimum is A = 0 (E = 0); B is not protected in the nonabelian theory, since flux can unwind ~~(on T³ only up to 't Hooft flux sectors)~~ (retracted per refuter: twisted SU(2) sectors on T³ have flat twist-eater connections, so the classical minimum is E = 0 in every sector). The 84.72% reduction is relative to the fixed-B ansatz and is not a vacuum statement.
- (b) Back-reaction on the neutral background and coupling to all other modes are OFFEN (the owner states this correctly).
- (c) No gap statement.
- (d) Provenance: the mechanism is known (ANO 1979, Flory 1983, Ambjørn–Olesen). New is only the collective Cauchy–Schwarz form of the amplitude bound.

### Refuter D125–D127 (confirmed for D125 and the D126 formula; D127 quantum bound "prototype"; 0.88)
- **Identity:** re-derived pointwise; no integration by parts needed. The log line "Im(w₁*w₂)·2/2" is garbled, but the result F³₁₂ = B − g|w|² is correct. The unstable polarisation requires gB > 0.
- **D126 correction:** 15.28% is an upper bound for the square lattice in the LLL, not the minimum of the ansatz.
  - The triangular lattice has β ≈ 1.1596 (literature, not recomputed), giving ≈ 13.76%.
  - Admixture of higher Landau levels via the quartic term lowers it further.
  - Per the owner rule, no further constant optimisation; not pursued.
- **D127 correction:** the quantum amplitude bound needs the ordering ∫ρ(x)², because then ∫ρ² − Ŝ²/V = ∫(ρ − Ŝ/V)² ≥ 0 as an operator.
  - Normal ordering :ρ²: shifts the linear coefficient by a UV-divergent δ(0)·Ŝ term. This is a second non-uniformity, alongside the zero-point energy.
  - Status: prototype until H is specified with its ordering.
- **Scope correction:** the 't Hooft flux remark is retracted (struck through above).

## D128–D131 — Frobenius traces (Sato–Tate) as quadrature for SU(2)-Haar; link to D80 (owner, 2026-12-12)
**Prediction:** formally correct, but tautological. Isotropic directions plus Sato–Tate traces give exactly the Haar measure, so the arithmetic contributes only an equidistributed quadrature sequence for the class marginal and no information about YM. D131 confirms this.

**Hand check (Claude):**
- **D128, moments:** 1/4, 1/8, 3/4, 5/8 are correct.
- **D128, construction:** U_p = x_p I + i√r_p n·σ with n uniform on S² is Haar-distributed, because the marginal density of the first coordinate of S³, (2/π)√(1−x²), is the Sato–Tate density. Then s_pq = r_p r_q(1 − (n·m)²), E = (2/3)(3/4)² = 3/8, and E ½tr[U,V] = 1 − 2·3/8 = 1/4 = Haar value χ(e)/d²·… Correct.
  - But this is the Haar value by construction: the isotropy is put in by hand (the owner says so).
- **D129:** Z(h) = ∫e^{h·q}dU = 2I₁(|h|)/|h| (Haar on S³). The prime-average formula is this integral evaluated with an equidistributed sequence. Correct.
  - The physical moments ∂log Z do not need the primes; they are Bessel quotients in closed form. "More than an analogy" therefore holds only in the sense of a quadrature rule; any equidistributed sequence does the same.
  - Sato–Tate for non-CM curves: EXTERN (Barnet-Lamb–Geraghty–Harris–Taylor 2011, not read).
- **D130:** the bound is correct with δ_X = W_∞ distance of the angle distributions (monotone quantile coupling). Each link moves ≤ δ in geodesic distance, |Δ½tr U_P| ≤ δ per link per plaquette, and 4·#P = 6M. The Q₄ arithmetic gives 6·128 = 768. Correct.
- **Empirical control** (solver/ym_d128_sato_tate_control.rs, curve 37a y² + y = x³ − x, p ≤ 3·10⁴, 3243 primes):
  - E x² = 0.2479 and E x⁴ = 0.1219; prime-average Z(1,1) = 1.2634 vs Haar 1.2717, and Z(3,2) = 3.7043 vs 3.7869.
  - **δ_X = 0.105.** For 768βn⁴δ < 0.01 at β = 2, n = 2 one needs δ < 4·10⁻⁷. Extrapolated (δ ~ N^{−1/3} near the poles, heuristic) that means ~10¹⁶ primes.
  - Moreover, evaluating Z_X requires a full lattice integral (direction integrals per link remain coupled; a closed form exists only for a single link) or a sum with N^M terms. **The certificate is not computable in practice**, and its error grows like the volume (not uniform).
- **D131:** correct and important. Scalar Frobenius data cannot see commutators, because the same direction for all p gives s = 0. All nonabelian structure comes from the hand-chosen isotropic directions.

**Verdict:**
- ~~D128–D130 are mathematically correct, i.e. BEWIESEN (hand + empirical control).~~ (corrected by refuter, see below) D128–D130: hand derivation BEWIESEN; the 3243-prime control is EMPIRISCH; the D129 convergence is BEDINGT on Sato–Tate for 37a (EXTERN, not read).
- Content for YM is nil: an equidistributed quadrature of the Haar measure, with an error term that grows with volume (~~heuristic ~10¹⁶ primes~~).
- D131: BEWIESEN, as a negative result for the Frobenius bridge.
- **Assessment:** the BSD↔YM link via Sato–Tate does not lead toward A/B; do not pursue it further (Claude recommendation, owner decides). Effective Sato–Tate rates: EXTERN, unchecked.

### D128–D131 refuter result (agent a4ea24aa45880b952, verdict confirmed, 0.92)
- Re-derived the Haar moments, Z(h)=2I₁(|h|)/|h| and the D130 coupling (quantile map, 4·#P = 6M, 768 = 6·128). Brute-force point count for y²+y=x³−x, p ≤ 23, matches the Legendre code. Reproduced 3243 primes, 0.2479, 0.1219 and δ=0.1048.
- Correction 1: the "~10¹⁶ primes, heuristic" figure was wrong. A rigorous bound replaces it: F(θ)≈2θ³/(3π) at the poles gives W_∞ ≥ F⁻¹(1/2N) for any N-atom measure, so δ<4.07e−7 needs N ≳ 3.5·10¹⁹. This strengthens the conclusion.
- Correction 2: status split as above (EMPIRISCH / BEDINGT-EXTERN instead of "BEWIESEN (hand + empirical)").
- Correction 3: what grows with the volume is the *absolute* error in log Z. Per unit volume it is 6βδ. The Q₄ ratio needs O(1) absolute accuracy, hence the volume problem.
- Final: D131 negative result confirmed; the BSD↔YM bridge via Sato–Tate brings no YM content. DO-NOT-RE-ATTACK unless a correlated (non-marginal) Frobenius structure is proposed.

## D132–D135 — Neutral/charged split, fixed-W quantisation, UV counter-test (owner, 2026-12-12)
**Prediction (before checking):** D132/D133 are algebraically correct. D134 is a valid lower bound only via T_W ≥ 0, which loses the charged zero-point energy. D135 coefficient 1/(12π²) is correct, and the Λ² term is a regulator/gauge artefact of the fixed-W scheme, not physics.

**D132 (hand):** F³ = da + g·Im(W̄_iW_j) because W̄∧W = 2i·A¹∧A². F¹+iF² = dW + ig·a∧W (checked componentwise). ½Σ_a|F^a|² = ½|F³|² + ½|F^ch|². Both pieces are affine in a, so E = ½‖L_W u + Y_W‖² exactly, and inf_u = ½‖(I−P_W)Y_W‖², with P_W the projection onto the closure of ran L_W, taken in the real inner product Re⟨·,·⟩ because L_W is only real-linear (refuter). This is an infimum, not a minimum, unless the range is closed; in the Fourier regulator (finite dimension) it is a minimum. Scope: static, magnetic energy only. **BEWIESEN.**

**D133 (hand):** with W=(w,−iw,0), Im(W̄₁W₂) = −|w|², so ∫F³₁₂ = BV − gS. Cauchy–Schwarz gives ½∫|F³₁₂|² ≥ (g²/2V)(S−BV/g)². With W₃=0, F^ch₁₃ = −D₃w and F^ch₂₃ = iD₃w, so ½(|F^ch₁₃|²+|F^ch₂₃|²) = |D₃w|² ≥ |∂₃|w||² (diamagnetic, Kato). The F^ch₁₂ term ≥ 0 is dropped. **BEWIESEN** for this polarisation ansatz. Note: the bound is minimised to 0 at S = BV/g, ∂₃|w|=0, so it gives a variance/penalty and not a gap. It replaces the D126 LLL assumption only for this inequality.

**D134 (hand):** for real u, Lagrange gives |u∧W|² = |u|²|W|² − |u·W|². So g²|u∧W|² = g²uᵀG_W u with G_W = |W|²I − Re(W̄_iW_j) ⪰ 0, and M_W = d†d + g²G_W ⪰ M₀. √· is operator monotone, so Tr(√M_W − √M₀) ≥ 0. With W frozen, the neutral ground energy is ½Tr√M_W + ½‖(I−P_W)Y_W‖² (if M_W > 0 on the space quantised). **BEWIESEN (conditional formula).** Scope corrections:
- (i) As a bound for the full H it holds only by dropping T_W ≥ 0. That gives E₀(full) ≥ inf_W E_neutral(W) ≥ ½Tr√M₀, and so loses the *entire charged zero-point energy* (O(Λ⁴V) relative to E₀^free). It is not cutoff-uniform in the opposite direction too.
- ~~(ii) Without a gauge condition, M_W acts on the gradient modes u = dχ (d†d dχ = 0). These pick up the spurious mass g²G_W, so the residual-U(1) gauge directions are quantised as physical oscillators.~~ (ii, refuter correction) At frozen W, u = dχ is not a gauge direction, because W would have to rotate as well. The frozen-W scheme has no gauge freedom left, so the "mass" of the gradient modes is a judgment about the scheme, not an internal error.

**D135 (hand + Rust):** W=(0,0,w), m=gw, G_W = m²(I−e₃e₃ᵀ).
- In Coulomb gauge (u ⟂ k) the frequencies are √(k²+m²) along k̂×e₃ and √(k²+m²c²) along f, with c=k₃/|k|; the off-diagonal term is 0. ✓
- The expansion gives (m²/4|k|)(1+c²), and ⟨c²⟩=1/3 gives (m²/3)Σ1/|k|. The remainder satisfies 0 ≤ R ≤ (m⁴/8)Σ1/|k|³. The leading term is m²VΛ²/(12π²). ✓
- **Rust check** (solver/ym_d135_uv_coefficient_check.rs; Z³ lattice, L=2π, m=1, Λ=20/40/80): δE/(VΛ²) = 8.3867e−3 / 8.4254e−3 / 8.4375e−3, approaching 1/(12π²) = 8.4434e−3. R is in its interval in all three. **EMPIRISCH, consistent.**
- **Correction / scope:**
  - (a) D135 uses the Coulomb projection; D134's M_W does not. Unprojected, the longitudinal mode has eigenvalue λ₋ → m²s² (s² = 1−c²), which adds Σ m|s| ~ Λ³V. That is even worse: an internal inconsistency between D134 and D135, and it must be fixed together with the gauge condition.
  - (b) A constant W=(0,0,w) is a flat connection (abelian, F=0). On ℝ³ it is pure gauge; on T³ it is a toron. With a gauge-covariant regulator (lattice), the one-loop energy around it is finite and depends only on the holonomy gwL mod 2π. The Λ² term is the known "photon mass" artefact of non-covariant momentum cutoffs, here caused by quantising the neutral sector at frozen W.
- **Verdict on the conclusion:** "sector-wise subtraction is not cutoff-uniform" is **BEWIESEN for the D134 scheme** (Λ² Coulomb, Λ³ unprojected). It says nothing against cutoff uniformity of a covariant scheme.
- **Next step agrees with the owner's proposal:** joint gauge-covariant quantisation of all colour sectors, i.e. background-field gauge with the charged fluctuations quantised along with the neutral ones, on the lattice or with a covariant heat-kernel regulator. Probe: one-loop energy around the toron on an L⁴ or L³ lattice regulator must stay Λ-independent. Status OFFEN.

A and B remain OFFEN. Nothing committed, nothing pushed.

### D132–D135 refuter result (agent a94ba7bd8fad6fec6)
- D132 confirmed (0.93), D133 confirmed (0.92), D134 confirmed as a conditional formula (0.88), D135 confirmed with its conclusion limited to the scheme (0.88). The refuter rebuilt and re-ran the Rust check and got the same numbers.
- (i) The loss is 4 of 6 polarisations, so ≈ ⅔·E₀^free = O(Λ⁴V). Monotonicity M_W ⪰ M₀ needs the same cutoff projection on both sides.
- (a) Λ³ is confirmed: λ₋ = m²s²k²/(k²+m²), extra energy ~ m·VΛ³/(96π). For k ∥ e₃ the mode stays massless.
- (b) A model check (0.80; EMPIRISCH, not a proof): a scalar-shift model with a Wilson lattice dispersion, k₃→k₃±gw, gives ΔE(δ=0.3) = 0.43176 (N=8) to 0.42720 (N=128). It converges, i.e. is Λ-independent, and is periodic in δ (Poisson). Not tested: full adjoint content with ghosts and Gauss law.
- Corrections are applied above (Re-projection, wording of (ii), terminology).
- **Next probe (OFFEN):** background-gauge one-loop energy around A = wT¹dx³ on an N³ lattice: 3 colours × 3 polarisations − 2 ghosts. Test whether ΔE(w) stays Λ-independent and periodic in gwL.

## D128–D131 FROZEN (owner, 2026-12-12). The Sato–Tate approach is not pursued for YM-001.

## D136–D138 — Lattice holonomy energy, flat backgrounds, quadratic (owner, 2026-12-12) — brief check
**Classification under the owner's strict closure criterion (2026-12-12):** a reduced model (quadratic, flat backgrounds). It closes neither (1) H−E₀ ⪰ m_*(I−P₀) uniformly in a, L nor (2) the continuum construction. Its only value is a consistency check: with a gauge-invariant lattice regulator the D135 Λ² term does not appear. No Lean work and no refuter round, by the owner's criterion.
- **Hand:** the proper-time formula is valid by Fubini (the integrand (1−e^{−tf²})t^{−3/2} is ≥ 0, with integral ∝ ∫f), so f̂(r) < 0 for r ≠ 0. The aliasing identity is exact because f̂ is absolutely summable, ~|r|⁻⁴ in 3D. Equality holds iff θ ∈ 2πℤ³. The leading term −8π/((2π)³|r|⁴) = −1/(π²|r|⁴) is correct. The O(|r|⁻⁶) remainder (degree-3 anisotropic term Σp_i⁴/|p|) is plausible but not written out rigorously.
- **Rust** (solver/ym_d137_lattice_holonomy_check.rs, a=1, L=n=8…128):
  - θ=(0.7,0.3,1.1): L·δE → 2.14397, n²·err → 1.1226, Richardson ratio 4.000.
  - θ=(π,π,π): L·δE → 4.13299, n²·err → 8.382, ratio 4.001.
  - θ=2πe₁: the lattice value is exactly 0. The continuum value 0.0102 is an artefact of my tail correction 4π/M, which is only valid for non-resonant θ.
  - f̂(r) < 0 for all 7 tested r; |r|⁴f̂ is anisotropic and only slowly approaches −1/π² (−0.219 at (1,0,0), −0.095 at (3,3,3)).
  - Overall the O(a²/L³) rate is EMPIRISCH confirmed; a uniform constant in θ was not determined.
- **Status:** D137 positivity BEWIESEN (hand). D138 is BEDINGT on the rigorous O(|r|⁻⁶) estimate. Transfer to full YM: none.

## D139 — Localised winding-1 path, classical barrier and path action (owner, 2026-12-12) — brief check
**Classification under the strict criterion:** classical. It closes neither (1) nor (2); the owner says so too.
- **Hand check, all confirmed:**
  - U_R is the stereographic map ℝ³→S³. Ω_i = U⁻¹∂_iU is orthogonal with quaternion norm λ = 2R/(r²+R²).
  - [Ω_i,Ω_j] has vector norm 2λ². With ‖X‖² = −2trX², Σ_{i<j}‖[Ω_i,Ω_j]‖² = 3·4·4λ⁴ = 768R⁴/(r²+R²)⁴.
  - F_ij = s(s−1)/g·[Ω_i,Ω_j] follows from Maurer–Cartan (∂_iΩ_j−∂_jΩ_i = −[Ω_i,Ω_j]).
  - ∫u²/(1+u²)⁴du = π/32 gives ∫R⁴/(r²+R²)⁴ = π²/(8R), so E = 48π²s²(1−s)²/(g²R) and E_bar = 3π²/(g²R) (R=1: 29.6088; R=10: 2.96088; R=100: 0.296088; R=1000: 0.0296088).
  - M: Σ_i‖Ω_i‖² = 48R²/(r²+R²)², and ∫u²/(1+u²)²du = π/4 gives M = 48π²R/g².
  - The path action is ∫√(2ME)ds = (48√2π²/g²)·∫s(1−s)ds = 8√2π²/g². ✓
- **Scope and known facts (EXTERN, not re-read):**
  - (a) In A₀=0 gauge the action is an upper bound. With A₀ (the Gauss projection of the tangent Ω) it only gets smaller.
  - (b) Control: the Bogomolny bound S ≥ 8π²|Q|/g² is attained by the BPST instanton. The path value 8√2π²/g² ≈ 1.414·S_BPST is consistent.
  - (c) R-independence is the classical scale invariance (free instanton size). E_bar→0 is the known absence of a sphaleron in pure YM (Christ–Lee). On T³ it is bounded by R ≲ L.
  - (d) The endpoints are vacua related by a large gauge transformation. In the physical space this yields θ-vacua/tunnelling amplitudes, not a gap statement. U(1) has π₃ = 0, so no analogue exists, but that is not a gap argument either.
- **Status:** computation BEWIESEN (hand). Transfer to H−E₀ ⪰ m_*(I−P₀): none.

## D136–D138 FROZEN (owner, 2026-12-12). The Fourier remainder estimate stays open and will not be pursued.

## External check (owner, 2026-12-12), no D-number
- **Shen, arXiv:2611.39042 (2026-11-28), "Anisotropic lattice Yang–Mills: mass gap at semi-strong couplings".** ZITAT, abstract and introduction read. The gap holds in 3D for arbitrary β₁₂ and small β₁₃, β₂₃, where the smallness is independent of β₁₂. In 4D, β₁₂, β₃₄ are arbitrary and the rest small. Infinite-volume Gibbs uniqueness is also proved. The method integrates out the horizontal layers (2D YM is exactly solvable) and counts chains of boxes.
  Assessment against Q₄(n(a),β(a)) ≥ 449/450 with an(a)→ℓ_*, β(a)→∞: not applicable. The criterion needs *all* couplings to go to ∞ isotropically, whereas Shen keeps the mixed planes in strong coupling. The mechanism is the 2D gap plus weak inter-layer coupling, which works for U(1) too (2D U(1) is also gapped), so it fails the admission criterion's non-abelian requirement. Value: a rigorous reference point that strong coupling in *some* directions suffices.
- **Preprints.org 202611.1282 (v4), "Proof of the Yang–Mills Mass Gap from a Finite-Volume Bound".** EXTERN, only the search abstract read, authors not seen, not peer-reviewed. Its structure matches our D80 approach: a partition-function inequality on two finite tori at one scale implies Δ ≥ log(63/32)/(4τ). It is reported proven up to β_W = 0.3626; the local criterion fails from β_W = 1.205. That is strong coupling, so B (weak coupling) stays open there too. The title overclaims.
- No new D-set opened. A and B OFFEN.

## Owner research note (2026-12-12): Lieb–Robinson, instanton fluctuation operator, size modulus, local gaps, spectral argument. No D-number; brief check
- **(1) Lieb–Robinson for Kogut–Susskind.**
  - Structure check (hand): the unbounded on-site Casimirs commute across links; the plaquette interaction is bounded and supported on 4 links. That is the "unbounded on-site + bounded interaction" class of Nachtergaele–Sims–Young (arXiv:1810.02428; EXTERN, not re-read here). The application at fixed a is plausible, at most BEDINGT on that source.
  - Velocity: in lattice units it is ∝ ‖Φ_p‖ ~ 1/(g²a) per unit time, so the physical velocity is ~ 1/g² → ∞ along the asymptotically free trajectory. This is not uniform, and it says nothing about the gap.
- **(2) Instanton fluctuation operator, inf σ(M|ker⊥) = 0.**
  - Correct (hand; ‖η_R‖² = 1 checked in 4D; F ~ ρ²/|x|⁴ in singular gauge).
  - It is the trivial Weyl-sequence statement σ_ess(M) = σ_ess(−∂²) = [0,∞): the background is a relatively compact perturbation. The same holds around the trivial vacuum. Content: perturbatively massless gluons; nothing instanton-specific.
  - Zero-mode count 8 = 4N for SU(2) ✓. BEWIESEN (standard).
- **(3) Size density.** dn ∝ ρ⁻⁵(ρΛ)^{b₀}dρ with b₀ = 22/3 gives ρ^{7/3} ✓ (one-loop, EXTERN 't Hooft). This is the known IR problem. Not a mathematical result.
- **(4) Henheik–Wessel**, arXiv:2410.10809 (first posted 2024-10-14; 2026-10-12 is presumably the journal date). Henheik–Teufel–Wessel, arXiv:2106.13780, abstract read: it assumes "uniformly gapped on-site terms" plus weak interaction.
  - For KS that is exactly strong coupling: the on-site Casimir gap ~ g²/a dominates the plaquette term ~ 1/(g²a).
  - Same regime restriction as Shen and the Preprints.org work; B stays untouched.
- **(5) Spectral argument.** Correct, and in sharper form: a uniform *rate* already suffices. If C_O(t) ≤ K_O e^{−m_*t} with an arbitrary O-dependent K_O < ∞, then w·e^{εt} ≤ K_O is impossible.
  - Cyclicity: in finite volume the vacuum is strictly positive (Perron–Frobenius), and gauge-invariant multiplication operators generate a dense set. Hence the gap follows.
  - The converse holds trivially, so this is an **equivalent reformulation** of target (1), the standard clustering⇔gap equivalence (Osterwalder–Seiler type). By the owner's criterion it is not progress. The open content is unchanged: a rate m_* in physical units, uniform as a→0, is exactly B.
- **Shen as the "most promising connection":** caution. The mechanism relies on 2D integrability plus strong coupling in the mixed planes, and it passes the U(1) test (2D U(1) also has a gap). Extending it to isotropic weak coupling *is* the whole open problem, not one remaining step.
- Status: no new closure of (1) or (2). A and B OFFEN.

## External status check 2026-12-12 (owner question: "which publication did you find?"), no D-number
- Claude announced no new publication in this session. The only sources found were Shen 2611.39042 (read), Preprints.org 202611.1282 (search abstract only), and HTW 2106.13780 / HW 2410.10809 (abstracts).
- The alphaXiv search also listed arXiv:2606.19362, "Reflection-Positive Construction of a Four-Dimensional SU(N) Yang-Mills Theory with Mass Gap and Confinement" (2026-06-09). Title only, not read, unverified (EXTERN).
- **OpenAI existence proof:** press reports (Scientific American, Dataconomy and others) say a 5-member committee chaired by D. Gross validated the Lean code on 2026-11-10. It establishes the existence of pure 4D YM; the mass gap is open; the 1147-page written proof is unpublished. EXTERN; neither the primary source (Lean repo, validation report) nor the exact theorem statement (which axioms, ℝ⁴ or torus, which gauge groups) has been read. Relevance: potentially closes obligation (2). **Next probe:** read the validation report and the Lean main theorem, then check whether our (1) can be formulated on that construction.
- Misumi arXiv:2612.00849 (2026-12-01), title and abstract: glueball bound state and mass gap at weak coupling, SU(2) Wilson lattice on ℝ²×T² with 't Hooft flux. That is not ℝ⁴ and not a continuum limit.

## Bridge check: OpenAI existence construction ↔ D80/Q₄ (owner, 2026-12-12), no D-number
- **Primary source read (ZITAT):** github.com/yang-mills-group/YM, submissions/openai-20261028/submission/README.md and verification/joint-headlines.txt (fetched via gh api 2026-12-12). Challenge.lean contains `theorem YangMills.jointExistence : YangMills.JointExistence`. 17 headline theorems; per the README the kernel replay finds only propext, Classical.choice and Quot.sound. Not built ourselves; the standalone Comparator was not run.
- **Statement scope (README wording):**
  - For each closed matrix group with simple non-abelian Lie algebra, one Wilson lattice family (plaquette action, product Haar).
  - Bare coupling: β/log(1/a) → positive slope, uniformly in the volume.
  - For *every* increasing sequence of volumes, a **subsequence** with a continuum hierarchy.
  - Wightman W0–W3, positive energy, and a unique translation-invariant vacuum *in the selected phase* (character decomposition).
  - All-orders separated OPE; non-freeness test via the stress trace (3·dim/π⁴ coefficient).
  - Explicitly outside the scope: a positive mass gap, uniqueness over other contact prescriptions, and general exclusion of continuous-mass generalized free fields.
  - The owner's statement (no gap, no uniqueness of the volume limit) is confirmed. Armstrong–Hairer and the panel report: EXTERN, not read.
- **Arithmetic (hand):** log(450/449) = 0.0022246950. The required per-cell accuracy is ε ≤ 0.0022247/(32n⁴): n=2: 4.35e−6; n=4: 2.72e−7; n=8: 1.70e−8; n=16: 1.06e−9. The cell count for Q₄ = Z_{2n}/Z_n^{16} is (2n)⁴ + 16n⁴ = 32n⁴ ✓.
- **Correction to the 32n⁴ε argument:** it is the worst case. If the difference between the effective action and the reference is local and translation-invariant, its extensive part cancels in log Q₄ just like c_n. Only the finite-size part remains, and on the periodic torus that decays only with clustering at scale nℓ, i.e. with the gap. So the bridge requirement is circular, not merely numerically demanding: Q₄ ≥ 449/450 *is* a finite-size statement of the gap. The table shows that no pure UV estimate suffices; it does not show the size of the actual remainder.
- **Connection obligations, all OFFEN:**
  - (i) Q₄ must be proved for exactly their β(a) trajectory, which fixes only the slope. Our ℓ_* must fit their scale.
  - (ii) liminf along *their* subsequence of volumes; no uniqueness.
  - (iii) Q₄ on the periodic torus sums all character/center sectors, while their Wightman theory is the selected phase. The transfer from Q₄ to a gap in the selected phase must be stated.
- **Decision proposal:** adopt the construction as the external module for obligation (2), status EXTERN-validated, not re-proven. Obligation (1) = liminf Q₄ ≥ 449/450 for this family stays OFFEN. A and B OFFEN.

## Construction source check (Lean spec, primary), 2026-12-12
- **Read (ZITAT):** yang-mills-group/YM, submissions/openai-20261028/submission/, files ChallengeSpec.lean (190 lines), PublicWilson.lean (92), PublicTheory.lean (W0 excerpt). `JointExistence` at lines 186–188 matches the owner's quote.
- **Coupling, owner's point confirmed:** `WilsonFamily.beta : ℕ → ℕ → ℝ` is indexed by (N = mesh, p = volume). `WilsonRegularity.running` fixes only sup_p |β_{N,p}/log(1/a_N) − slope| → 0, i.e. only the leading log. A difference of o(log(1/a)) between volumes is allowed and can grow unboundedly in absolute terms. ~~Two tori in the family therefore need not have the same coupling, nor the same Λ scale. The physical scale is fixed implicitly by the existence of the limit at fixed physical volume, not by the spec.~~ (owner correction 2026-12-12, Armstrong–Hairer III.9 / Thm 5.6 / §14.1, EXTERN-owner reading: the construction tunes β_{N,p} so that after all UV steps the same effective reference coupling β̄ results for all N, p. The bare couplings differ, the reference coupling is common. Only the public *spec* fixes no more than the slope.) A D80/Q₄ statement on this family needs either the same β or explicit control of β_{N,2p} − β_{N,p}. OFFEN.
- **Limit structure:** first a = mesh → 0 at fixed period p (fixed physical volume), then p → ∞ along volumeOrder (subsequence). `unselected` = the unselected limit; the Wightman theory is the `selected` character phase (Hierarchy.selected, phaseMeasure on compact Character). W0: spectral representation, positiveEnergy (projection outside the forward cone = 0), uniqueVacuum. **No decay rate or clustering rate in the spec.** The gap would be an additional statement about `energyMomentum.projection` on {p : 0 < p² < m_*²} ∪ {massless non-vacuum}.
- **IR assessment (secondary only: Quanta 2026-12-09 via search snippet; Armstrong–Hairer not read):** the RG reportedly stops at a fixed physical scale with a large effective β; the infinite volume comes from compactness/subsequence and is not unique. If so, the open gap problem *is* the IR problem of lattice YM at large fixed β_eff in infinite volume, i.e. exactly the original B core. The construction isolates it but does not shorten it. There are no IR estimates in the construction that could be "examined for the gap". To be verified on the Armstrong–Hairer text (next probe: read the IR/volume-limit chapter of the informalization).
- Next concrete, criterion-compliant step (proposal): write the target statement `MassGap (T : Hierarchy C)` as a Lean Prop over their `WightmanTheory`/`EnergyMomentumMeasure` (formal definition of obligation (1); this is not progress on the gap itself).

## Owner research note: EveryPhase bounds, RG endpoint, Faizal–Shabir, RG gap transport (2026-12-12), no D-number
- **Primary source read (ZITAT):** YM/EveryPhase/Light.lean:221 `light_bound`, i.e. ν(lowE u) ≤ M·u² for u ∈ (0,1], for finite word sums. YM/EveryPhase/Decay.lean:173 `inverse_square`, i.e. 0 ≤ ⟨A,(e^{−sH} − P₀)A⟩ ≤ M·s⁻² for s ≥ 1. The owner's reading is confirmed. Vacuum.lean, Part III.9 (β̂_m = β̄ + 11C_G/(24π²)·log(1/a_m)), the 4th committee statement and the 2026-11-04 submission were not read (EXTERN, owner's reading).
- **Counterexample (hand, BEWIESEN):** dμ = 2E·1_{(0,1)}dE gives μ((0,u]) = u² and C(t) = 2[1−(1+t)e^{−t}]/t² ≤ 2/t². Both bounds hold and there is no gap. These are generic locality/spectrum bounds, satisfied by the Maxwell control as well, so they fail the U(1) test. The gap must come from non-abelian dynamics.
- **Faizal–Shabir arXiv:2606.19362:** only the owner's reading (via a mirror); the page and equation references are not checked by me (EXTERN). The three mathematical counterexamples are correct (hand, BEWIESEN):
  - (1) A lower bound T_{k+1} ⪰ ΠT_kΠ − R gives a lower bound on λ₂(T_{k+1}), i.e. an *upper* bound on the gap. With diag(1,0.5) → diag(1,0.99), Π=I, R=0, the gap goes 0.6931 → 0.01005.
  - (2) C ⪰ 0 does not imply C_mix ⪰ 0: the eigenvalues are ±½.
  - (3) Σc_kε_k < ∞ does not imply < Δ₀, and c_k ∝ 1/a_{k+1} needs a uniform bound.
  - The manuscript is therefore not adoptable as a gap proof (only the central arguments were checked).
- **RG gap transport (owner's §6), checked by hand:** assume T_{k+1} ⪯ V†T_k^bV + εI with V an isometry, VΩ_{k+1} = Ω_k (so V maps Ω⊥ to Ω⊥), and a_{k+1} = b·a_k (needed, add it explicitly). Then e^{−a_{k+1}Δ_{k+1}} ≤ e^{−ba_kΔ_k} + ε. With −log(e^{−x}+ε) ≥ x − εe^{x} this gives Δ_{k+1} ≥ Δ_k − e^{ba_kΔ_k}ε/(ba_k). BEWIESEN under these assumptions.
  - Direction: fine → coarse. The required direction is the reverse: a known gap at the coarse end implies one at the fine end. That needs control of range(V)⊥, e.g. a Feshbach–Schur structure: H_k on range(V)⊥ ≥ c/a_k (fluctuation modes at scale 1/a_k), and the Schur complement ≈ the coarse Hamiltonian.
  - Even then the transport ends where the RG ends, at large β̄. There no gap is known. Strong coupling is not reached, so the core is again the flow β̄ → strong coupling (B).
- **Status:** no new gap bound. The adoption of the construction (obligation 2) stands (EXTERN-validated). Obligation (1) is OFFEN, localised as: a spectral IR bound for the Wilson theory at large fixed β̄ in infinite volume, with a non-abelian mechanism (U(1)/Maxwell must fail). A and B OFFEN.

## Owner note: common β̄, D80 not necessary, phase transfer, Lean MassGap (2026-12-12), no D-number
- **(1) Common reference coupling β̄:** accepted (EXTERN, owner's reading of A–H III.9, Thm 5.6, §14.1). My earlier statement about "uncontrolled scales" is struck above. It holds only for the spec, not for the construction.
- **(2) D80 is not a necessary criterion:** agreed. Per Prop. 5.7 / Thm 6.1 (EXTERN, owner) the normalisation factors of the partition functions are not controlled, and the volume limit is a phase mixture. D80/Q₄ stays a *sufficient* criterion for a finite-volume gap. It is no longer the acceptance criterion; D80 stays frozen.
- **(3) Phase transfer (hand, BEWIESEN, BEDINGT on A–H Lemma 17.9: ν has full support, ξ ↦ C_{A,ξ}(t) is continuous for t>0, C ≥ 0, the vacuum is cyclic in each phase):**
  - Hypothesis: ∫C_{A,ξ}(t)dν ≤ K_A e^{−mt} for all word operators A, with a common m.
  - For b<m, W_A(b)e^{−bt} ≤ K_A e^{−mt}, so W_A(b) = 0. Hence μ_{A,ξ}((0,b]) = 0 ν-a.e., and on that set C_{A,ξ}(t) ≤ C_{A,ξ}(t₀)e^{−m(t−t₀)} for t ≥ t₀ > 0.
  - Per A this set is closed (continuity) and has full measure, so by full support it is all of X. No countability argument is needed, and continuity at t=0 is not needed either.
  - For every ξ, μ_{A,ξ}((0,b]) = 0. With cyclicity, E_ξ((0,m)) = 0 on a dense set, hence = 0, i.e. H_ξ ⪰ m(I−P_{0,ξ}). ✓
  - Additional observation: ∫C_{A,ξ}dν = G_A(t) − lim_{s→∞}G_A(s), where G_A is the unselected (Wilson-limit) correlation, given clustering in each phase (unique vacuum per phase). So the hypothesis is directly a statement about the Wilson limit, with no phase selection.
  - The open content is unchanged: the common rate m.
- **(4) Lean target:** `time` (PublicTheory.lean:57, `x timeAxis`) and `EnergyMomentumMeasure.projection : Set Spacetime → H.Operator` (line 181) exist, so the owner's definition `MassGap := ∃ m>0, projection {p | 0 < time p ∧ time p < m} = 0` is well-typed by type inspection. Not compiled: it needs Lean 4.32 plus the 9 pinned packages, while ours is 4.35. It corresponds to σ(H) ∩ (0,m) = ∅. Together with W0.uniqueVacuum and Lorentz covariance this excludes massless states at p≠0 (they would have arbitrarily small p₀), so it is Clay-equivalent.
- **Status:** obligation (1), reformulated in the constructed theory: the common exponential rate m for G_A(t) − G_A(∞) of the Wilson limit, i.e. control of the effective non-abelian theory at β̄ in infinite volume. OFFEN. A and B OFFEN.

## Owner work order: extend the OpenAI construction at Lemma 14.32 / conditional covariance (2026-12-12), no D-number
- **Source:** github.com/yang-mills-group/OpenAI-informal-20261115, continuum-yang-mills-theory.pdf (1147 pp., SHA-256 1b010c93… matches the README), pdftotext. The Armstrong–Hairer numbering (Def. 5.1, Thm 5.6, Lemma 14.32, (14.62)–(14.64)) is *not* this manuscript's numbering; the A–H text was not found or read. Lemma 14.32 and F₀ ∝ exp(|Λ|q) are therefore EXTERN (owner's reading).
- **ZITAT from the manuscript:**
  - Abstract, p.1: "We do not prove the existence of a mass gap, or that the infinite-volume limit and its chosen vacuum sector are unique."
  - Before Cor. 46.2: "The estimate subtracts the full zero-energy projection and allows positive energies arbitrarily close to zero."
  - "Exponential decay of the conditional kernel" (text line ~15029): the conditional fluctuation covariance given the coarse field has exponential decay in coarse units, and "the real gap from (8.37) is uniform over the admitted periods, including coarse zero modes".
- **Check (hand):**
  - (a) The total-covariance identity Cov(A_x,A_y) = Cov(Â_x,Â_y) + E[Cov(A_x,A_y|V)] is exact for every joint law. BEWIESEN (standard).
  - (b) Term 2 (UV fluctuations given V) is essentially already supplied by the manuscript: conditional kernel exponentially decaying, uniform in the period, rate at the block scale. For the non-Gaussian part via the expansion: plausible, BEDINGT on the details.
  - (c) **Term 1 is the entire open problem**, and the existing rooted expansion *cannot* supply it, by the U(1) control. All its ingredients (block-spin RG, small activities with volume-uniform weights, leading action at large β̄, total covariance) are also present for 4D U(1) Wilson at large β. There the Coulomb phase with a massless photon holds (Guth 1980; Fröhlich–Spencer 1982; EXTERN, theorem). Any estimate built only from these ingredients would give U(1) a gap as well, which is a contradiction. The precise uncontrolled term is Cov_{ρ_β̄}(Â_x,Â_y) in infinite volume. Its leading part is e^{−P_β̄}, a Wilson-type action at large β̄ whose small-field (Gaussian) part is massless. Only a non-abelian mechanism at β̄ can close it.
  - (d) Lemma 14.32 (stopping estimate) controls the UV truncation error of an observable at fixed volume, not spatial decay. A volume-uniform F₀ would be a sensible technical improvement (uniform UV truncation), but no separation-dependent replacement yields IR decay of term 1. The requirement B_m ≥ 64(log 2F₀ + μr) mixes UV error with IR distance.
- **Result of the work order:** the existing expansion does *not* supply the missing estimate. The uncontrolled term is identified: term 1 = the IR covariance of the effective theory at β̄. No non-perturbative bound was achieved. A and B OFFEN.

## Lemma 14.32 (stopping estimate) and IR contraction at β̄ — owner work order (2026-12-12), no D-number
**Source (ZITAT, read):** github.com/scottnarmstrong/yang-mills-informalization, manuscript/ (LaTeX, shallow clone 2026-12-12).
- part2/E-fixed-level.tex lines 63–110: Lemma `lem:E-stopping`, its proof, and (E-stopping-constant) F₀ = exp{|Λ_{n_{p,k₀}}|q_{k₀} + n(s₀^reg+s₀^for+2)}/∏w_i.
- part2/E-section.tex: Lemma `lem:E-normalization-cost`, eq. (E-vacuum-ratio), q_m = Q_{J_m}(β̂_m) = O(1+log β̂_m).
- part2/E-Gaussian-sources.tex:119ff: Lemma `lem:E-source-integral`, the axial-gauge improvement. It removes only the log β̂ per site; "all remaining constants are exponential in V".
- part1/05-renormalization.tex:12–22: β̂_m = β̄ + κ_G·s_m with s_m = log D_m, B_m = ⌈(log β̂_m)²⌉.
- part1/02-definitions.tex:33: κ_G = 11n²/(12π²) for SU(n).
- part1/09-constants.tex item 7: β̄ ≥ 2^224.
- part1/05-renormalization.tex:222: shooting gives β_{N,p,0} = β̄ for all N, p (confirms the owner's point 1).

**(Q1) Does exp(|Λ|q) cancel in the normalised connected two-point function?** Hand, on my reading of the proof.
- (a) **No algebraic cancellation.** Only modes with ≥ 2 marks are omitted, so the one-point stopping error is 0 and C_m(x) = M(x). Hence M_c − C_c = M(x,y) − C_m(x,y): the connected error *is* the two-mark stopping error, with the same F₀. The volume factor sits in the bound of the connected part itself, not in an extensive part that cancels.
- (b) **Origin:** the global comparison of the absolute representation e^Φ·Σ_A∏|K_Y| with the positive density (normalization cost). That is an energy–entropy ratio per site, i.e. extensive. Lemma E-source-integral lowers only the per-site log β̂ to O(1), so the extensivity remains.
- (c) **Volume-free substitute (derivation, BEDINGT):**
  - Construction. Use the manuscript's own replication device (E-several-mark: a copy in every tiling cell, nilpotent marks, |C^tile|-th root) together with reflection positivity (chessboard) applied to the difference D = O_xO_y − Ô_xÔ_y. D is a function of the Wilson field via the probability block kernels, supported in a box of side R ≥ |x−y|.
  - Result. F₀ → F₀(R) = exp{q_{k₀}(R/a_{k₀})⁴ + n(s₀+2)}/∏w_i. This is independent of the volume L_p, but grows like exp(c·R⁴).
  - Conditions. The tiling must be compatible with the period (L_p is a multiple of 4), and the reflection positivity of the replicated representation must hold. Not written out in full.
- (d) **Local cancellation via the polymer expansion fails with the existing constants.** Decay per mode is e^{−σ·cover_B(X)} with σ = 100 (in the proof: 100 → 98). A local normalization cost costs ≥ q·|X̄| ≥ 1 per site, while the support exponent pays only σ per B-block. Already for thin polymers σ/B₀ = 100/24108 = 0.0041 per site, far below q ≥ 1 (β̄ = 2^224 gives log β̄ = 155.27 and B₀ = 24108).
- (e) Even a volume-free F₀ gives **no decay in |x−y|**. Lemma 14.32 estimates UV truncation (B_m → ∞ at fixed r). The IR covariance sits entirely in C_c = Cov of the transported one-mark functions under the base-level density, which is term 1 of the total-covariance decomposition.

**(Q2) Does the full reference-scale interaction at β̄ admit an IR contraction without assuming a gap?** Hand.
- (a) Each further block step (Thm 5.6 structure) contracts the irrelevant activity directions as long as the admissibility (large β) holds. The conditional fluctuation kernel has a uniform gap. These are the construction's own mechanisms.
- (b) The marginal coupling runs (C-section.tex:273): one blocking step lowers β by κ_G·log ℓ + O(1), with κ_G = 2b₀ > 0 (non-abelian). From β̄ = 2^224 down to β = O(1) takes β̄/κ_G = 2.70e67/0.3715 = 7.26e67 e-folds (SU(2)). Consequently Λ_YM ≈ exp(−7.3e67) in reference units, and the expected gap is of that size.
- (c) There is **no IR fixed point in the weak-coupling domain**. A contraction toward a fixed point is impossible; the flow necessarily leaves the controlled domain (β ≥ threshold, here constants of the order of 2^224). With the existing constants not a single step below the admissibility threshold is possible: β̄ is chosen at the entry threshold (item 7).
- (d) U(1) control: κ = 0, β does not run, the contraction holds indefinitely, and the limit is massless (Coulomb phase, EXTERN Guth/Fröhlich–Spencer). Consistent: the non-abelian mechanism is precisely the *exit* of β from the weak-coupling domain (dimensional transmutation), not a contraction within it.
- **Precise remaining obstruction:** non-perturbative control (spectral bound / exponential decay, uniform in volume) of the lattice gauge theory with small irrelevant activities in the window β ∈ [β_sc, β_min]. Here β_sc is the strong-coupling radius (Osterwalder–Seiler; Preprints.org 202611.1282 up to 0.3626; Shen only anisotropic), and β_min is the lower limit of weak-coupling RG control (in the construction ≈ 2^224; physically unknown). No known technique covers this window. It is the Clay core and was not closed here.
- Status: (a)–(e) and (Q2)(a)–(d) are hand derivations (EMPIRISCH/arith for the numbers; (Q1c) BEDINGT). No new gap bound. A and B OFFEN.

## Owner proposal: counter-conjectures V1–V5 on gaplessness (2026-12-12), no D-number; check
- **V3 (Feshbach-type 2×2):** the bound is correct (hand). From ⟨Hv,v⟩ ≥ α|p|² + γ|q|² − 2η|p||q| ≥ λ_min of [[α,−η],[−η,γ]] we get λ = (α+γ−√((α−γ)²+4η²))/2, which is > 0 ⟺ αγ > η² (for α,γ > 0). BEWIESEN.
  But **equivalent to the gap**: for a gapped H choose P = E_H([m,∞)), Q = 0, η = 0; conversely the bound gives the gap. Content arises only with RG-native P,Q. Then γ ~ 1/a_k is the conditional kernel gap (manuscript, present), and α = gap of the coarse sector = window problem (Lemma 14.32 entry, Q2).
- **V5 (inverse moments):** **exactly equivalent** to the gap per observable.
  - Because μ_A is finite, lim M_n^{1/n} = ‖E⁻¹‖_{L^∞(μ_A)} = 1/inf supp μ_A. So M_n ≤ CKⁿ for all n ⟺ μ_A((0,1/K)) = 0.
  - Moreover M_n = ∫₀^∞ t^{n−1}/(n−1)!·C_A(t)dt, so it is equivalent to exponential decay of C_A at rate 1/K.
  - Existing bounds: light_bound (μ((0,u]) ≤ Mu²) gives M₁ ≤ μ((0,1]) + ∫₀¹ μ((0,u])/u² du + μ((1,∞)) < ∞. But M₂ = ∫2μ((0,u])/u³ du is uncontrolled, and the owner's counterexample measure 2E·dE has M₂ = ∞. So the construction gives exactly n = 1.
- **V4 (exponential suppression of connected polymer chains):** equivalent to clustering of the effective theory, i.e. the window problem [β_sc, β_min] (see Lemma 14.32 entry).
- **Assessment by the owner's criterion "no equivalent reformulations":** V3–V5 have the shortest path to the proof *because* they are equivalent to it. They provide no new handle. They count only if P/Q or a moment recursion come from Wilson identities, and then the window problem reappears as α resp. as the recursion seed.
- **V1/V2: genuinely structural, but they can only exclude mechanisms, never enforce a gap.**
  - Anomaly matching / generalized symmetries (GKSW 2015; Gaiotto–Kapustin–Komargodski–Seiberg 2017; EXTERN, from memory) forbid trivially gapped phases (e.g. at θ = π). At θ = 0 they impose no constraint in either direction.
  - V1: Banks–Zaks-type theories are non-abelian and gapless, so "not effectively abelian" does not imply a gap.
  - V2 (trace anomaly): a lower bound on long-distance Θ correlations contradicts the gap itself. The usable form is the opposite one: ⟨Θ(x)Θ(0)⟩ = O(|x|^{−D}) for all D (superpolynomial). ~~That excludes an IR CFT in which Θ flows to an operator of finite dimension, and it is strictly weaker than the gap (μ ~ e^{−1/E} decays superpolynomially but not exponentially).~~ (owner correction 2026-12-12: the trace is unsuitable as a sole witness. Counterexample: massive ⊗ Maxwell, Θ = Θ_massive ⊗ I decays exponentially, H is gapless. A decoupled IR CFT sector contributes nothing to Θ.)
- **Heuristic gapless classification (not a theorem):** pure YM has no fermions, no continuous internal 0-form symmetry (no Goldstone), only the Z_N 1-form symmetry, and anomalous scale symmetry (no dilaton). Remaining gapless options: emergent photon(s) (V1; would require an emergent continuous 1-form symmetry, incompatible with an area law), an IR CFT/unparticle continuum (V2), or exotic continua without a particle interpretation. A *proven* classification is lacking; that would be the actual research target if this line is pursued.
- **Recommendation:** treat V3–V5 as equivalences (record, do not pursue). If counter-conjectures, then V2 in the superpolynomial form on the existing stress trace of the construction, as an exclusion lemma, with the honest limit that it does not prove the gap. A and B OFFEN.

## Owner: spectral witness for V3 via the Stieltjes transform (2026-12-12), no D-number; check
- **Lemma 14.1 (normalization cost):** the owner's reading agrees with mine (entry "Lemma 14.32…" Q1b). |K| in the numerator and the true density in the denominator. Removal requires control of signs/compensations, not mere normalisation. ✓
- **Witness (hand):**
  - C_n = ∫₀¹xⁿdν_A, |R_n| ≤ K'qⁿ ⇒ S_R is holomorphic on |z| > q.
  - ν((u,v)) = −(1/π)lim∫Im S_C(x+iε)dx (sign ✓). For q < u < v ≤ 1, Im S_R(x+iε) → 0, since S_R is real-analytic there because the R_n are real. Hence ν|_{(q,1]}, i.e. μ_A on energies E < κ, is determined by S_IR alone. Hausdorff determinacy on [0,1] ✓.
  - **BEWIESEN**, under the hypothesis |R_UV(t)| ≤ K_A e^{−κt}. That hypothesis is the manuscript's conditional kernel gap (rate ~ block scale), extended to the non-Gaussian part: BEDINGT. It is essentially uniqueness of the Laplace transform below κ.
- **Scope:** the statement excludes "UV-hidden" low-lying states (V3 in this sense). But it shows at the same time that **the gap is again exactly term 1**: μ_A((0,m)) = 0 for m < κ ⟺ S_IR is analytic on |z| > e^{−ℓm} ⟺ C_IR(n) = O(e^{−ℓmn}). It is a spectral version of the earlier finding "term 2 supplied, term 1 = everything". It does not close obligation (1).
- **V4 at β̄:** that is the window problem [β_sc, β_min] (entry Lemma 14.32/Q2). With β̄ ≥ 2^224 the IR fluctuations at β̄ are perturbatively massless over ~7.3·10⁶⁷ e-folds. "Non-abelian suppression at β̄" means control of the entire run into strong coupling. A and B OFFEN.

## Owner: spin-2 witness T₁₂ against an IR CFT (2026-12-12), no D-number; check
- **Counterexample massive⊗Maxwell:** correct (Θ_Maxwell = 0). My superpolynomial-Θ claim is struck above.
- **CFT two-point function (hand):** I_{μν}(x) = δ_{μν} − 2x_μx_ν/x². At x = re₄: I₁₁ = I₂₂ = 1, I₁₂ = 0. With I_{12,12} = ½(I₁₁I₂₂ + I₁₂I₂₁) − ¼δ₁₂δ₁₂ = ½ this gives G₁₂ = C_T/(2r⁸). ✓
  - Reflection: θT₁₂ = T₁₂ (spatial indices), so G₁₂(r) = ⟨T₁₂, e^{−rH}T₁₂⟩ ≥ 0, i.e. it has a positive spectral representation (smeared). ✓
  - ∫E⁷e^{−rE}dE = 5040/r⁸, so dμ₁₂ = C_T/10080·E⁷dE and μ₁₂(0,ε) = C_T·ε⁸/80640. ✓
- **Criterion:** if the large-distance limit is a unitary non-trivial CFT, the Ward-normalised T (it generates the translations) goes over into T_IR, and r⁸G₁₂ → C_T^IR/2 > 0 (C_T = 0 ⟹ T = 0 ⟹ trivial). Contrapositive: r⁸G₁₂(r) → 0 excludes every non-trivial IR CFT, including decoupled sectors; the massive⊗Maxwell counterexample is caught. **BEWIESEN** (structural), under the assumption that "IR limit" means convergence of the rescaled correlations.
- **Not equivalent to the gap:** strictly weaker. Gapless phases without a CFT scaling limit are not excluded.
- **U(1) test passed:** Maxwell has C_T > 0, so the witness correctly fails for U(1).
- **Calibration (EXTERN, from memory, Osborn–Petkou):** C_T(vector)/C_T(conformal scalar) = 12 in 4D, so C_T(Maxwell) = 4/π⁴ (C_T,scalar = 1/(3π⁴)). In the UV (asymptotic freedom), SU(2) gives r⁸G₁₂ → 3·4/(2π⁴) = 6/π⁴ (up to 1/log corrections). The witness requires r⁸G₁₂ to fall from 6/π⁴ (r→0) to 0 (r→∞). Caution: there is no C_T theorem in 4D (only the a-theorem), so no monotonicity is available.
- **Remaining obstruction:** the large-r coefficient is pure IR information (r ≫ Λ⁻¹ ≈ exp(7·10⁶⁷) reference units). The construction controls only r → 0. The proof of r⁸G₁₂ → 0 again needs IR control in the window [β_sc, β_min], though only polynomially (o(r⁻⁸)), not exponentially. No mechanism known. A and B OFFEN.

## Owner: coupling drift as the object of refutation, V6–V8 (2026-12-12), no D-number; check
- **Ito–Seiler 2008 Thm 2.1 / Kanazawa:** owner's reading, EXTERN for me. The conclusion is consistent with what is known: the MK recursion drives U(1) to strong coupling too (d ≤ 4), although 4D U(1) has a Coulomb phase. So the flow of *approximate* couplings is not evidence about the phase. ✓
- **κ_G(SU(2)) = 11·4/(12π²) = 11/(3π²) = 0.371511** ✓ (matches my earlier entry).
- **ODE counterexample (hand):**
  - With y = β−β_c, dy/ds = −κ(1−e^{−y}), so d log(e^y−1) = −κ ds and y(s) = log(1+(e^{y₀}−1)e^{−κs}). ✓
  - β → β_c. The correction κe^{−(β−β_c)} = O(e^{−1/g²}) is invisible in every order of perturbation theory. ✓
  - Note: corrections of this size (instanton-like e^{−8π²/g²}) actually exist in YM, so the counterexample is not merely formal. BEWIESEN as a logical counterexample.
- **V6 witness (hand):** R_k ≤ (1−η)κ log b_k ⇒ β_n ≤ β̄ − ηκΣlog b_k ✓.
  - U(1)/Z_q controls: κ = 0, so the witness is impossible, as it should be ✓. Non-abelian ✓. Not a gap reformulation ✓.
- **Caveats / precisions:**
  - (a) β_k is not a canonical quantity at intermediate coupling. The effective action is not of Wilson type, so the "coupling" is a choice of coordinates. Following Ito–Seiler, V6 makes sense only with a *physically* defined coupling (e.g. Schrödinger-functional coupling ḡ²(L), Lüscher–Weisz–Wolff). So V6 and V8 merge.
  - (b) Drift alone is not enough. Entering a "controlled strong-coupling region" requires the *entire* effective action, all activities included, to lie in the convergence domain of the strong-coupling expansion (V7). A large physical coupling ≠ small strong-coupling activities.
  - (c) Link to V2: an IR fixed point at finite coupling with an interacting continuum limit means an IR CFT, so C_T^IR > 0 and r⁸G₁₂ ↛ 0. V6 (if continuum-relevant) is therefore a subcase of the IR-CFT option and is also excluded by the spin-2 witness. Alternative: a lattice bulk transition without a continuum meaning (known for mixed fundamental-adjoint actions; EXTERN).
  - (d) Evidence (EXTERN, from memory, not checked): SF-coupling numerics for SU(2)/SU(3) show monotonically growing ḡ²(L) without a sign of an IR fixed point. Evidence for ¬V6, not a proof.
- **Remaining obstruction:** a proof of R_k ≤ (1−η)κ log b requires non-perturbative control of the effective action in the window [β_sc, β_min], i.e. the same problem in another coordinate. No new handle beyond the cleaner formulation. A and B OFFEN.

## Owner: V9 (positive Wilson-loop correlations) refuted (2026-12-12), no D-number; check
- **Haar computation (hand):** ½tr(UV) = u₀v₀ − u·v and ½tr(UV⁻¹) = u₀v₀ + u·v. E u₀²v₀² = (1/4)² = 1/16, E(u·v)² = Σ_i(1/4)(1/4) = 3/16, EA = EB = 0, so Cov = −1/8. ✓
  At β=0 the holonomies of two edge-disjoint plaquettes are independent and Haar ✓ (products of independent Haar links).
- **Positive β (hand):** reference = Haar on one exclusive link per loop, given the rest; other plaquettes ≤ 12; normalised density ρ ∈ [e^{−24β}, e^{24β}] (convention: weight exp(β·½tr U_p)), |ρ−1| ≤ δ.
  - Then E_β[AB] ≤ −1/8 + δ·(E₀A²E₀B²)^{1/2} = −1/8 + δ/4 (E₀A² = 1/4), and |E_βA| ≤ δ·E₀|A| ≤ δ/2.
  - So Cov_β ≤ −1/8 + δ/4 + δ²/4 ✓, which is < 0 ⟺ δ < (√3−1)/2 ⟺ β < (1/24)log((1+√3)/2) = 0.0129946 ✓. Volume-uniform ✓.
- **Rust control** (solver/ym_v9_su2_loop_covariance_check.rs, 2·10⁷ samples, Haar via normalised Gaussian 4-vectors):
  - SU(2) Cov = −0.12494 (prediction −0.125).
  - U(1) analogue cos(θ₁+θ₂), cos(θ₁−θ₂): Cov = 0.00010 (prediction 0, consistent with Ginibre).
  - Bound at β=0.01: −0.03879 (owner: < −0.0387 ✓); the threshold is confirmed at 0.012995.
- **Assessment:** V9 is WIDERLEGT (BEWIESEN, hand + EMPIRISCH control). It is a genuinely non-abelian sign structure: ~~the u·v term, which U(1) gives exactly 0~~ (owner precision 2026-12-12: in U(1) the corresponding s₁s₂ term does not vanish, but E(c₁c₂)² = E(s₁s₂)² = 1/4 cancel exactly, whereas SU(2) gives 1/16 vs 3/16). Content for obligation (1): none directly; the refutation shows only that Griffiths/Ginibre methods do not transfer globally (expected, EXTERN folklore). The strong-coupling range β < 0.013 is far below the window anyway.
- hexagonmath.org (2026-12-05, 3D SU(2), computer-assisted, partition-function doubling): EXTERN, not read; 3D, not relevant to the 4D obligation.
- A and B OFFEN.

## Owner: final in-depth research 2026-12-12 (Eriksson, Odusanya, Cao–Park–Sheffield, loop equations, V10), no D-number; check
- **Frobenius–Schur (hand):** U² = (u₀²−|u|²) + 2iu₀u·σ, so tr U² = 4u₀²−2 and E = 4·¼ − 2 = −1 ✓. Table ✓: SO(3) real +1, SU(N≥3) complex 0, U(1) 0, Sp(N) pseudoreal −1. Eriksson 2026-12-09: EXTERN, certificates not reproduced.
- **Odusanya B†B counterexample (hand):** the central twist Z of a transverse plane leaves spatial plaquettes invariant (two crossing links per (1,j) plaquette). It also leaves the temporal plaquettes of the half-step operator invariant, because the same slice appears twice. Then B(ZU) = B(U) and W(ZU) = −W(U) for a winding loop, so Haar invariance gives BW = 0 and the factorisation would give ⟨W,TW⟩ = 0.
  The true T = MCM has c_j = I_{2j+1}(β)/I₁(β) > 0, so C > 0 strictly, M > 0, W ≠ 0, and ⟨W,TW⟩ > 0. **Refutation BEWIESEN**, conditional on the owner's reading of eq. (12) (paper not read by me).
- **SU(2) Mandelstam:** tr U·tr V = tr UV + tr UV⁻¹ ✓ (tr V⁻¹ = tr V). For W = ½tr, W_AW_B = ½(W_AB + W_{AB⁻¹}), and the Cov formula ✓ (for any connecting path).
- **V10 (finite moments):** correct (Vandermonde invertible, weights stay positive for small ε, moments identical, inf supp = 0). This is classical moment indeterminacy for finite data; BEWIESEN, consistent with the D80 lesson (finite data only with a dynamical transfer inequality).
- **Cao–Park–Sheffield, Universal dualities, Kazakov–Zheng, Guo, Liu–Yang, Adhikari–Cao, Shen–Zhu–Zhu, Dybalski–Tanimoto–Stottmeister:** EXTERN (owner's reading). Plausible from memory: CPS is an exact finite-volume surface sum with Weingarten weights; volume-uniform control is only available at strong coupling.
- **Objection to the focus decision "sign compensation via ν₂":** ν₂ = 0 for SU(N≥3) (no Möbius sign) and +1 for SO(3), while the gap is expected for *all* compact simple G (Clay). A mechanism carried by ν₂ = −1 therefore cannot be the general cause; at best it is SU(2)/Sp(N)-specific. A carrying mechanism must use what all simple G share (e.g. the Weingarten structure / non-commutativity in general, κ_G > 0) and fail for U(1) (ν₂ = 0 as well, positive surface sum). Recommendation: if CPS, then with the question of which *G-independent* property of the Weingarten weights cancels the long surfaces, with SU(3) as the control.
- **Overall status:** the construction is adopted (EXTERN-validated). V3–V5 are equivalences, V9 and V10 WIDERLEGT, Odusanya step (12) WIDERLEGT, V6 a hypothesis, the spin-2 witness BEWIESEN (structural), the window [β_sc, β_min] OFFEN. A and B OFFEN; no gap proof.

## Owner: V11 (universal negative conditional covariance) refuted (2026-12-12), no D-number; check
- **Hand:**
  - For U ~ e^{hu₀}dU and V Haar, independent: EA = EB = 0 (EV = 0). E[AB] = ¼E_hu₀² − Σ_iE_hu_i²·¼ = ¼(2E_hu₀² − 1) ✓.
  - IBP on S³: Δ_S u₀ = −3u₀ and |∇_S u₀|² = 1−u₀², so h(1−E_hu₀²) = 3E_hu₀ ✓, hence Cov ≥ ¼ − 3/(2h). With h = 6β (convention exp(β·½tr), Σ staples = 6·1): (β−1)/(4β) ✓.
  - Realisability: for SU(2) the staple sum is k·R with R ∈ SU(2). The cold environment (all other links 1) gives k=6, R=1 and mean direction 1 ✓. Compensated environment: staples pairwise S, −S (−S ∈ SU(2)), so Σ = 0 and the link is Haar ✓. The two links are far apart, hence conditionally independent ✓. Both signs occur on sets of positive measure (continuity + full support) ✓.
- **Rust control** (solver/ym_v11_conditional_covariance_check.rs, rejection-sampled vMF, 4·10⁶ samples):
  - β=0.5: Cov −0.03403 (formula −0.03393).
  - β=1: 0.05941 / 0.05940.
  - β=2: 0.14015 / 0.14026 (bound 0.125).
  - β=5: 0.20253 / 0.20248 (bound 0.200).
  - IBP identity confirmed to ~1e−3.
- **Assessment:** V11 WIDERLEGT (BEWIESEN + EMPIRISCH). It is not specifically non-abelian. The U(1) analogue with a vMF link has E[AB] = ½E cos2θ₁ > 0 as well; the aligned environment is the spin-wave regime. Only the compensated case (−1/8 vs 0) is non-abelian. "Statistical control of the staple environments" is the window problem in probabilistic language. No contribution to obligation (1). V9 and V11 frozen. A and B OFFEN.

## Owner: V12 (staple-environment statistics), V13, V14 (Weingarten compensation), V15 (2026-12-12), no D-number; check
- **Strict criterion:** these checks move neither obligation (1) nor (2); the purpose is classification.
- **Prediction (before the run):**
  - vMF moment matrix and Cov = VarX − VarY agree with MC to ~1e−3.
  - Max Cov over all environments with h,k ≤ 6β is attained in the aligned environment; sign threshold β₀ ≈ 0.66.
  - The V12 bounds are non-trivial only at large β.
- **V12.1 (moment matrix, Cov = VarX − VarY):** BEWIESEN (hand: standard vMF formula for p=4, trace 1 ✓; A = X−Y, B = X+Y, so the identity is pure algebra).
  - Rust (solver/ym_v12_stack_environment_check.rs, 2·10⁶ samples): max|M_MC − M_formula| ≤ 2.4e−4.
  - Cov MC / exact: −0.13956/−0.13965, −0.05443/−0.05455, −0.13705/−0.13741 ✓.
- **V12.2:**
  - Conditional defect 6 − h·m(h)/β ✓ (H = βΣ staples, h ≤ 6β). Markov gives P(h ≤ 6sβ) ≤ e_β/(1−s) ✓; this needs lattice symmetry (torus).
  - e_β bound, checked by hand:
    - convexity of f = |P|⁻¹log Z with f(0) = 0 gives f′(β) ≥ f(β)/β;
    - restricting every link to a ball of radius r = (8β)^{−1/2} gives plaquette defect ≤ 8r²;
    - Jordan's inequality gives vol ≥ 8r³/(3π³); links/plaquettes = 2/3;
    - result C₀ = 1 + log 8 + (2/3)log(3π³/8) = 4.7150 ✓. BEWIESEN.
  - The table values (18.64 / 2.325 / 0.279 / 0.00371 %) are reproduced.
  - The P bound is < 1 only for β > 14.83.
- **V12.3:** BEWIESEN.
  - Efron–Stein gives Var ≤ (1−m(h)²) + (1−m(k)²), using λ_max(Cov_u) ≤ tr Cov_u = 1−m².
  - 1−m ≤ defect_l/6 because h ≤ 6β, and 1−m² ≤ 2(1−m), hence E|Cov| ≤ 4e_β ✓.
  - The bound is non-trivial (< 1/8, the Haar value) only for β > 337.2, i.e. deep in weak coupling.
  - It is generic (it holds identically for U(1), which is massless).
- **V13:** both signs exist only above a threshold.
  - For β ≤ β₀ every environment gives Cov < 0: grid maximum over (h, k ≤ 6β, all directions) at β = 0.3 / 0.5 / 0.6 / 0.65 is −0.061 / −0.025 / −0.011 / −0.0002.
  - The optimum is one link Haar (compensated) with the other aligned, i.e. Cov = ¼(1 − 6m(k)/k) The exact threshold is β₀ = 0.65103 (k₀ = 3.9062). With both links aligned the threshold is β₀ = 0.800.
  - Status of the sub-claims:
    - "both signs at every finite coupling" holds only for β > β₀ (EMPIRISCH, grid 24);
    - negativity for small β BEWIESEN by continuity to Haar (−1/8);
    - the owner's r_β formula requires β > 1 anyway, so the explicit lower bound is consistent;
    - the 360β Lipschitz constant was not recomputed.
- **V12.5:** Cov(W_x,W_y) = Cov(E[W_x|F], E[W_y|F]) is the total-covariance decomposition already logged (term 1 = whole IR problem). Not new.
- **Side correction V11:** the β=1 "formula" value was 0.05940; the closed form ¼(1−m(6)) gives 0.05932. β=0.5 closed form −0.03396 (logged −0.03393). The MC values agree with both within error; conclusions unchanged.
- **V14:** algebra ✓ (⟨s,t⟩ = 1/d, G⁻¹ off-diagonal −d/(d²−1) = d²·Wg_U(d)(transposition)).
  - Restriction: the 2×2 coefficient is the Weingarten coefficient only if Inv(V⊗V̄⊗V⊗V̄) = span{s,t}.
    - True for SU(2) and SU(N) fundamental.
    - Not true for SO(3) (dim 3; the third pairing gives O(d) Weingarten −d/((d−1)(d+2)) = −3/10, not −3/8), G₂ (dim 4) or E₈ adjoint (dim 5). Table rows for those groups are not Weingarten coefficients.
  - Gap-witness status: none.
    - Not necessary: compact U(1) at strong coupling is gapped (Osterwalder–Seiler, EXTERN) with w undefined.
    - Not quantitative: w ≈ −1/d → 0 for SU(N), N→∞, while the large-N glueball mass in units of √σ stays O(1) (lattice, EXTERN).
- **V15:** the refutation is correct but tautological.
  - Every invariant vector is a fixed point of every group averaging, including s itself and including U(1) (s = t).
  - Damping comes from the Boltzmann weights on plaquettes / the transfer matrix, not from Haar projection.
  - "Non-abelian invariant channels can stay undamped" is therefore neither non-abelian-specific nor an IR statement.
- **Assessment:**
  - V12.1–V12.3 BEWIESEN (weak-coupling concentration, generic, volume-uniform).
  - V13 BEWIESEN for β > 1 / EMPIRISCH threshold β₀ ≈ 0.651; false below β₀.
  - V14 BEWIESEN as algebra on the pairing subspace (table restricted to SU(N)); no gap witness.
  - V15 WIDERLEGT (trivially).
  - No contribution to obligations (1)/(2). A and B OFFEN.

## Owner: BSD method transfer, finite-rank witness dim Ran 1_{(0,m)}(H) ∈ {0,∞} (2026-12-12), no D-number; check
- **Strict criterion:** classification only. The result below shows that the proposal is an equivalent form of obligation (1).
- **Theorem (owner) — BEWIESEN by hand (standard: no normalisable momentum eigenstates with p ≠ 0):**
  - Translations commute with H, so Ran P_m is translation invariant.
  - On a finite-dimensional space, commuting unitaries have a joint eigenvector ψ with momentum p, p⁰ ∈ (0,m), hence p ≠ 0.
  - Boosts Λ near 1 have Λp ≠ p, which gives ⟨ψ,U(Λ)ψ⟩ = 0. That contradicts strong continuity.
  - Only strong continuity is needed; separability and Lorentz invariance of Ran P_m are not.
- **Target rank 1_{(0,m)}(H_{a,L}−E₀) ≤ N_*:**
  - By min-max this is the same as λ_{N_*+2}(H−E₀) ≥ m, i.e. H−E₀ ⪰ m(I−Q) with rank Q ≤ N_*+1 uniform. This is obligation (1) with P₀ replaced by a uniformly bounded finite-rank Q.
  - Under the strict criterion this is a reformulation, not progress.
- **Transfer (BEDINGT):** this is the easy direction, lower semicontinuity of the rank.
  - It needs convergence of finitely many Schwinger functions along the subsequence, Wilson reflection positivity and min-max on T = e^{−aH}.
  - k orthonormal continuum vectors below m′ < m give k lattice eigenvalues below m, plus the vacuum.
  - It is exactly as hard (easy) as transferring the uniform gap itself. Nothing is gained.
- **Controls:**
  - Maxwell on T³: N(m,L) ≈ 2·(4π/3)(mL/2π)³ → ∞, so it fails correctly.
  - massive⊗Maxwell: fails.
  - Free massive field of mass μ: rank 0 for m < μ; ~L³(m²−μ²)^{3/2} for m > μ.
  - SSB/tunnelling: N_* = #vacua − 1. Passes the U(1) test.
- **Structural limit (heuristic, Vermutung):**
  - Every state with continuum energy below m comes with a momentum band; on the torus that band contains ~L³ allowed momenta.
  - So a uniform N_* only tolerates finitely many global zero-momentum states (flux/tunnelling/flat-connection sectors). Every local low-energy excitation must still be excluded completely.
  - "Bounded number of obstructions" = "no local obstruction". The BSD annihilator analogy does not remove the core of the problem.
- **Section 3:** correct that nuclearity (Buchholz–Wichmann) also holds for massless free fields (EXTERN).
- **Section 4 (merging Weingarten, labels and surfaces):** V14/V15 showed these are local, group-averaging data, which by the structural limit cannot produce a non-extensive count. No concrete step.
- **Assessment:**
  - Theorem BEWIESEN.
  - Rank target ≡ (1) up to finite rank; it only tolerates finitely many global states.
  - No contribution to (1)/(2). A and B OFFEN.

## Owner: strategy correction — drop confinement obligations (G₂, Gribov–Zwanziger, centre vortices) (2026-12-12), no D-number; check
- **Provenance:** grep of this log finds no GZ string-tension derivation and no vortex-percolation obligation. Those proposals came from the other chat.
  - Since the strict criterion (2026-12-12) only (1) H−E₀ ⪰ m_*(I−P₀) and (2) the continuum construction count.
  - G₂ has been a negative control here throughout (e.g. D23.2), and D73 records DO-NOT-RE-ATTACK for group-blind vortex free-energy bounds.
- **G₂ (HMPW 2003, EXTERN abstract level):** 1 ⊂ 7⊗14⊗14⊗14 and asymptotic σ₇ = 0 (string breaking) ✓. A universal σ > 0 is not necessary and is false for G₂. Jaffe–Witten separate gap and confinement ✓.
- **Gribov potential (hand):** D = p²/(p⁴+M⁴) = ½[(p²+iM²)⁻¹+(p²−iM²)⁻¹]; 3D FT with μ = Me^{±iπ/4} gives V = −g²C_R e^{−MR/√2}cos(MR/√2)/(4πR) ✓.
  - No linear growth, so σ ≥ cγ² does not follow at tree level ✓.
  - The 4D integral (1/16π²)[Λ² − M² log(1+Λ²/M²)] is quadratically divergent ✓.
- **FP operator (hand):**
  - For φ = X sin(2πx₁/L): ⟨X,[A_μ,X]⟩ = 0 pointwise (ad-invariance), so the Rayleigh quotient is exactly 4π²/L² ✓.
  - Lattice version: same; the antisymmetric part vanishes for fixed colour, the symmetric part is ≤ the lattice Laplacian.
  - λ_min(M) → 0 in every group, every coupling, including U(1). The FP gap is never a mass-gap proxy. BEWIESEN (trivial).
- **Literature (EXTERN):** refined GZ (Dudal et al. 2008) ✓; compact-U(1) lattice Gribov copies (1999) ✓; FGO vortex model, phenomenological ✓.
- **Corrections table:**
  - U(1) centre = U(1) ✓; 4D Coulomb potential ∝ 1/R ✓; Bachas 1986: V nondecreasing and concave ✓.
  - Caution: G₂ itself has trivial centre (simply connected = adjoint form). If the row "besitzt triviales Zentrum" refers to G₂, the original claim was right. The row text was truncated in the message.
- **Decision (owner, accepted):**
  - No confinement models as obligations.
  - Target only (1) + (2), and (1) concerns the gauge-invariant physical dynamics.
  - Remaining localisation unchanged: the window [β_sc, β_min].
  - A and B OFFEN.

## Owner decision: acceptance criterion tightened (2026-12-12)
- V16 (finite-rank witness) frozen.
- Recurring errors named by the owner:
  - replacing the gap by equivalent conditions;
  - local non-abelian properties without global dynamical consequence;
  - statements that also hold for massless controls.
- **New criterion:** only previously unknown, quantitatively proven constraints on the actual YM dynamics beyond the controlled coupling range count.
- **Excluded:**
  - reduced models;
  - spectral equivalences;
  - local Haar identities;
  - confinement obligations;
  - further V-pattern counter-conjectures.
- A and B OFFEN.

## Owner: gravitational-collapse approach / trace-anomaly virial identity (2026-12-12), no D-number; check against the acceptance criterion
- **Classical virial identity (hand):**
  - I = ∫x²T⁰⁰ gives I′ = 2∫x_iT^{0i} and I″ = 2∫T^{ii}. With T^μ_μ = 0 this is I″ = 2E ✓ (Coleman 1977 setting).
  - It holds identically for free Maxwell, so it says nothing non-abelian.
  - Formal quantum version I″ = 2E − 2∫Θ: sign ✓.
- **Key fact (model-independent):** for any one-particle state of a Poincaré-covariant theory, ∫d³x⟨T^{μν}⟩ = ⟨p^μp^ν/E⟩ (forward form factor A(0) = 1).
  - So ⟨∫Θ⟩ = ⟨m²/E⟩ and I″ = 2⟨p²/E⟩. Asymptotic multiparticle states give Σm_i²/E_i.
  - The anomaly term on asymptotic states is exactly the mass-shell term. A lower bound on ∫Θ/E for low-energy states is the gap itself: a spectral equivalence, excluded by the criterion.
  - Massive wave packets spread too (I″ = 2E⟨v²⟩ > 0). Energy localisation is not the gap mechanism; the gap concerns E ≥ √(m²+p²).
- **Controls (anomaly ≠ 0 without gap):**
  - massless QED: Θ = β(e)/(2e)F² ≠ 0, photon massless;
  - massive⊗Maxwell;
  - Banks–Zaks: non-abelian, β ≠ 0 in the UV, IR CFT gapless (EXTERN, perturbative).
  - Θ ≠ 0 neither implies a gap nor is it non-abelian-specific.
- **Closed before:** the trace-anomaly line V2 was already closed at line ~3920 (owner counterexample massive⊗Maxwell); YM-T011 recorded "trace anomaly ≠ gap". This is a re-examination.
- **Gravity side:**
  - CCB 1996 Type I (BK threshold) / Type II (M ∝ (p−p*)^{≈0.20}) and Christodoulou 2009: classical PDE results; ✓ (EXTERN, abstract level). The 2025 EYM paper and AMY 2026 were not checked.
  - Classical YM in flat space disperses (Coleman). No transfer to the quantum spectrum is available.
  - Scale: 1.65 GeV gives λ_C = ħc/E ≈ 1.20e−16 m and r_s = 2GE/c⁴ ≈ 4.4e−54 m, ratio ≈ 3.6e−38.
- **Assessment:**
  - Classical identities BEWIESEN (standard).
  - The quantum transfer is an equivalence to the gap (one-particle form factor) plus a re-examined closed line.
  - It fails the anomaly controls as a mechanism.
  - Not accepted under the 2026-12-12 criterion. A and B OFFEN.

## Owner: consolidated state 2026-12-12 — check
- **Documentation:**
  - origin/main (tonnestate/YM-001-research) is at the last local commit 3ba1669 (2026-12-03). Nothing has been committed or pushed since, per the no-push rule.
  - Local ledger/registry.json has 609 nodes (owner saw 483 on GitHub). protocol/RESEARCH-LOG.md has 4138 lines and reaches V16 and the trace-anomaly check.
  - The owner's "Dokumentationsgrenze" is a push gap, not missing work.
- **Checked and consistent:**
  - β(g) = −11C_A g³/(48π²) and Λ ∝ μ exp(−24π²/(11C_A g²)) ✓;
  - T011 counterexample ρ = 2E: χ = 2, C(t) ~ 2/t² ✓;
  - adjoint-holonomy bound → 0 under n ~ P/a, β ~ log(1/a) ✓;
  - G₂ trivial centre ✓;
  - rank-theorem proof variant (boosted eigenvectors stay in (0,m) for small boosts, distinct momenta are orthogonal, so infinite dimension) ✓.
- **Contradiction in §13:** the "new central direction" (trace-anomaly virial identity) was assessed in the entry above as an equivalence to the gap. The one-particle forward form factor gives ⟨∫Θ⟩ = ⟨m²/E⟩. It is also a re-examination of the closed V2/YM-T011 line and fails the controls (massless QED, Banks–Zaks). Under the owner's own 2026-12-12 acceptance criterion it is not admissible as a central direction.
- **§10/§12:** "refutation of the gap OFFEN" is correctly listed as symmetric. No counter-witness sequence has been constructed. Status table otherwise consistent with this log. A and B OFFEN.

## Owner: "system architecture" replication → pressure transfer (T1–T3) (2026-12-12), no V-number; ledger check
- **Prior coverage in this log:**
  - Thermodynamic lemma (line ~1335, BEWIESEN): p_L(T) ≤ Ce^{−m/T} uniformly in L implies E₁−E₀ ≥ m. It notes that the infinite-volume pressure alone misses a single O(1/V) excitation.
  - D72: thermodynamic certificate architecture.
  - D78: the pressure form p(n)−p(2n) is an identity/reformulation of the Q₄ route.
  - Line ~3894: replication device from the manuscript.
  - The new element is only T1 (replication), which makes single excitations extensive so that the infinite-volume pressure sees them.
- **T2:** BEWIESEN. Via Peierls, tr e^{−βH} ≥ Σ_i e^{−β⟨ψ_i,Hψ_i⟩} for orthonormal ψ_i, so expectation values suffice and eigenstates are not needed.
- **T1 + T2 + pressure bound (logic):** valid. It excludes replicable excitations with ε+δ < M.
  - Maxwell control: cell size R costs δ ~ π/R. With cell density r ~ T³ the bound reproduces p ~ T⁴, consistent.
  - Every long-wavelength gapless state is replicable with δ → 0 as R grows. So "βp ≤ Ce^{−βM}" (infinite volume, low T) is equivalent to the gap (heuristic, Vermutung; the rigorous direction is pressure bound ⇒ no replicable low states).
- **Decisive premise:** the spectrum-independent pressure bound.
  - Any bound obtained from general axioms (nuclearity, Buchholz–Junglas type) also holds for Maxwell, so it can at best be a power law, never exponential.
  - An exponential bound must use YM-specific dynamics. The only known source is the strong-coupling cluster expansion, i.e. the controlled range. Across [β_sc, β_min] it is exactly the open window.
- **Assessment:**
  - The chain is correct but carries the difficulty entirely in the pressure bound, which is (1) in thermodynamic form (D78).
  - Not a new constraint on YM dynamics; not admissible under the 2026-12-12 criterion.
  - No V17. A and B OFFEN.

## Autonomous turn (2026-12-12): physical/collective transfer principles — filters, rejects, surviving architecture
Ledger pre-check: finite-size criteria (Dobrushin–Shlosman, Martinelli–Olivieri, Knabe, Gosset–Mozgunov; T013 §29, T090, T111, D94), replication/pressure (thermodynamic lemma ~1335, D72, D78) and the trace anomaly (V2, YM-T011) are closed and were not reopened. No prior entry exists for items R1–R3.

**R1 — Maxwell-tensor no-go (BEWIESEN, elementary).**
- Statement:
  - Let P be a property of local QFTs with P(T) ⇒ P(T ⊗ M), where M is the free Maxwell field coupled to nothing.
  - If P holds for any T, then P does not imply a mass gap, because T ⊗ M is gapless (photon wave packets with momenta below m give Ran 1_{(0,m)}(H) ≠ 0 for every m > 0).
- Additive or multiplicative collective quantities satisfy this whenever M meets the bound. Examples:
  - log Z and the pressure: p_{T⊗M} = p_T + p_M;
  - Θ = T^μ_μ: additive, and Θ_M = 0;
  - nuclearity indices: multiplicative, and M is nuclear;
  - light_bound ν((0,u]) ≤ Mu²: M satisfies it;
  - finite susceptibility (T011);
  - local Haar/Weingarten identities: M is untouched.
- Maxwell-sensitive properties (violated by every T ⊗ M):
  - exponential clustering of all local observables;
  - exponential low-T pressure;
  - uniform finite-rank spectral bounds;
  - the spin-2 witness r⁸G₁₂ → 0 (C_T(M) = 4/π⁴ > 0).
- **Consequence:** every closed V/D direction fails R1 or is Maxwell-sensitive only through an equivalent form of the gap. A non-circular transfer theorem needs an input that is Maxwell-sensitive and established independently of the spectrum.

**R2 — θ = π control (BEDINGT on EXTERN: GKKS 2017 mixed centre/CP anomaly; lattice version with Lüscher admissibility, Abe–Morikawa–Onoda–Suzuki–Tanizaki 2023, not read).**
- Pure SU(N) at θ = π cannot be trivially gapped with a unique vacuum.
- Hence any gap proof that, applied verbatim at θ = π, would yield "unique vacuum + gap uniformly in a" is refuted. This holds in particular for methods that use only |e^{−S}| bounds, or that are uniform in θ.
- Positivity of the θ = 0 measure (reflection positivity, Ginibre-type, chessboard) must enter every uniform proof.
- Not uniform in a, so outside the filter: strong-coupling cluster expansions converge for every θ at small β. This is consistent, because the anomaly needs admissible fields, i.e. a → 0.
- This is a new necessary condition on methods, a sixth control alongside U(1), Maxwell, G₂, SU(3) and Z_q.

**R3 — Unruh/Bisognano–Wichmann thermal transfer (rejected early).**
- The vacuum restricted to a wedge is KMS at boost temperature 1/(2π), with local temperature 1/(2πρ).
- "Rindler pressure suppressed like e^{−2πρm}" is the same as vacuum clustering across the horizon, i.e. an equivalence to the gap.
- An astrophysical thermal picture gives no spectrum-independent pressure bound.

**Rejected without new content:**
- Entanglement/area-law/MPS-compressibility (CS): finite correlation length is equivalent to clustering.
- Eguchi–Kawai volume reduction: large N only. Clay needs SU(2), so it fails the group requirement.
- Jeans/virial pictures: reduce to the Θ identity (closed).

**Surviving architecture.** Intersecting all six controls (U(1), Maxwell-tensor R1, G₂, SU(3), Z_q, θ = π R2) with uniformity in a and L leaves one known method class: a multiscale RG on the positive θ = 0 measure (Bałaban/Armstrong–Hairer type), carried from β̄ down to the confinement scale, with a final strong-coupling/cluster step. Its unbridged part is exactly the window [β_sc, β_min] (log entry "IR contraction": 7.26e67 e-folds with existing constants). This is a classification result, not a closure.

**Status:** R1 BEWIESEN; R2 BEDINGT (EXTERN anomaly); R3 rejected. No contribution to the closure of (1)/(2). A and B OFFEN.

## Owner: natural threshold mechanisms across disciplines (2026-12-12), no V-number; novelty check and transfer test
**Novelty check against this log:**
- Avoided crossing / vacuum Rabi splitting: covered in the photon-mass catalogue (~line 1476).
- Knabe / Gosset–Mozgunov: closed (frustration-free; T013 §29, T111, D94).
- Higgs medium: covered (~line 1362).
- New items: HVZ, spin-dimer QPT (TlCuCl₃), conical intersections. Two new controls follow (C7, C8 below).

**HVZ — rejected (circular).** HVZ gives inf σ_ess = inf over cluster decompositions of the sum of sub-cluster ground-state energies, i.e. thresholds m₁+m₂ above one-particle masses.
- It presupposes the particle structure and says nothing about the lowest one-particle mass.
- For field theory, splitting a gauge-invariant excitation into separated colour fragments costs either flux energy (confinement, an excluded obligation) or nothing (G₂ screening).

**Conical intersections:** von Neumann–Wigner codimension counting (2 real / 3 complex parameters). Gap closure is generic only in multi-parameter families; the Wilson line is a one-parameter family. No transfer.

**Spin dimer (TlCuCl₃, P_c = 0.42 kbar, EXTERN):**
- The physical cause of the gap is strong intra-dimer coupling. That is the strong-coupling/cluster-expansion regime, the analogue of YM at β < β_sc.
- The gap closes by triplon condensation into Néel order, which breaks the continuous spin SU(2) and produces Goldstone magnons.

**Catalogue of gaplessness mechanisms (condensed matter, standard) applied to pure 4D YM at θ = 0 (side B):**
- G1 Goldstone: needs a continuous internal 0-form symmetry. Pure YM has none: the centre is a discrete 1-form symmetry, plus C, P, T, and scale symmetry is explicitly broken (anomaly, lattice). Inapplicable (BEWIESEN at the level of the symmetry list).
- G4 LSM/'t Hooft anomaly: only at θ = π (GKKS). Inapplicable at θ = 0.
- G5 Fermi surface: no fermions. Inapplicable.
- G2 emergent photon (Coulomb phase) and G3 tuned criticality: the only remaining routes. Both are excluded only numerically for SU(2)/SU(3) Wilson in 4D (smooth crossover, EXTERN).
- So a counter-witness (B) needs G2 or G3 inside the window, or a mechanism outside the standard catalogue. Status: Vermutung/EMPIRISCH; not a proof of A.

**C7 — 5D SU(2) control (EXTERN: Creutz 1979 bulk transition; power counting, coupling irrelevant for d > 4):**
- 5D SU(2) Wilson lattice theory is non-abelian, simple, has a positive measure and θ = 0. At large β it is IR-free with massless gluons (Coulomb-like phase).
- Consequence: every dimension-blind mechanism would predict a gap in 5D and is refuted. This includes local Haar/Weingarten compensation (V14), staple statistics (V12), sign compensation (V9–V11) and FP/Gribov bounds.
- A gap proof must use d = 4 specifically, i.e. marginality and asymptotic freedom (running coupling, dimensional transmutation). This matches the surviving RG-window architecture (previous entry).

**C8 — mixed fundamental–adjoint action (Bhanot–Creutz 1981 phase diagram; endpoint scalar-mass dip, Heller 1995; EXTERN, EMPIRISCH):**
- A first-order line ends in a critical endpoint where the lattice 0⁺⁺ mass vanishes (generic Ising-type endpoint).
- This is the lattice analogue of TlCuCl₃: β_a plays the role of pressure.
- Consequence: any method that bounds the lattice gap at intermediate coupling uniformly over local gauge-invariant actions near Wilson is refuted (empirically). Methods must use the specific position of the action. Universality makes the endpoint irrelevant to the continuum, but not to fixed-β window arguments.

**Assessment:**
- No transfer mechanism passes C7 except dimension-specific RG. HVZ circular; dimer = strong-coupling analogue.
- New: the controls C7 (5D) and C8 (mixed action), and the B-side catalogue G1–G5.
- No closure. A and B OFFEN.

## Owner: Mott–Hubbard / Lieb–Wu mechanism, e-fold audit (2026-12-12), no V-number
**Ledger check:**
- Already in the log: GN (KMR 1995) and σ-models at large finite N (Kopper 1999) as positive controls with a UV regulator (~line 1936); "scale generation necessary, not sufficient" (Q7); O(3) mechanism T197.
- New: Hubbard/Lieb–Wu, LSM spin sector, Coleman–Mandula, e-fold audit.

**Reference check (solver/ym_hubbard_liebwu_gap_check.rs):**
- Formula: Ovchinnikov 1970 Bethe-ansatz charge gap Δ_c = U − 4t + 8t∫₀^∞ J₁(ω)/[ω(1+e^{ωU/2t})]dω (EXTERN formula, numerically evaluated here).
- Prediction: ratio to (8/π)√(Ut)e^{−2πt/U} → 1 as U → 0.
- Result Δ_c/t:

| U/t | Δ_c/t | ratio to asymptotic |
|---|---|---|
| 8 | 4.6795 | 1.425 |
| 4 | 1.28673 | 1.215 (literature 1.287 ✓) |
| 2 | 0.172780 | 1.110 |
| 1.5 | 0.051268 | 1.084 |
| 1 | 0.0050278 | 1.057 |

- Prediction holds.

**How the gap is obtained:** by exact solvability (Bethe ansatz, Lieb–Wu 1968; completeness Essler–Korepin–Schoutens 1992, EXTERN).
- It is not obtained by RG or by traversing a coupling window. The formula is valid for all U at once.
- Rigour level: as rigorous as the Bethe-ansatz thermodynamic limit (EXTERN).

**Physical mechanism (bosonization picture, EXTERN standard):** umklapp in the charge sector is marginally *relevant*, giving dimensional transmutation Δ_c ∝ e^{−2πt/U}. The same-order coupling in the spin sector is marginally *irrelevant*, so the spin sector is gapless.
- **Negative control (spin sector):** the spin gaplessness is enforced by LSM/Affleck–Lieb (spin ½ per site, continuous SU(2)), i.e. by catalogue item G4. Pure YM at θ = 0 has no such constraint. The distinction confirms catalogue G1–G5.
- **Thresholds:** transport threshold (activation, optical gap) = charge gap ≠ full spectral gap (= 0 here). Clay needs the full gap in the vacuum sector; a sector gap is insufficient.

**Transfer test to pure 4D YM:**
- (i) Integrability: not available. No Bethe ansatz/factorized S-matrix in d > 2 (Coleman–Mandula, heuristic here since CM presupposes a gap); only self-dual YM is classically integrable. Killed.
- (ii) Marginal relevance (AF) ⇒ gap: false as a general principle.
  - O(3) σ-model at θ = π and the Hubbard spin sector: gapless. The first is AF, the second is the LSM-protected control.
  - Banks–Zaks (with matter): AF in the UV, gapless in the IR.
  - For non-integrable AF models without anomaly the implication is an open conjecture even in 2D. The O(3) lattice σ-model gap uniform as β → ∞ is rigorously open (Polyakov conjecture; Patrascioiu–Seiler argued for a massless phase; EXTERN from memory).
- **Conclusion:** the "no tipping point, arbitrarily weak coupling" feature of Hubbard is delivered by integrability, not by a transferable dynamical principle. No non-circular transfer theorem exists. The window problem is the generic absence of non-integrable rigorous control of marginal relevance (it already exists in 2D), not a YM-specific defect.

**e-fold audit:**
- N = (β̄ − β₀)/κ_G + O(log β̄), with κ_G = 0.371511 (one-loop, intrinsic) and β̄ = 2^224 = 2.6959e67 (Armstrong–Hairer proof constant, 09-constants.tex item 7). So N ≈ 7.2566e67.
- The 10⁶⁷ comes entirely from β̄, not from the dynamics.
- With the realistic asymptotic-scaling onset for SU(2) Wilson (β ≈ 2.5–3, EXTERN numerics): crossover β ≈ 2.2 → 3 is ≈ 2.2 e-folds; β ≈ 0 → 3 is ≈ 8 e-folds (one-loop over-counts at strong coupling).
- Correction to my earlier wording: "7.26e67 e-folds" is a property of the AH constants. The intrinsic window is O(10) e-folds.
- The difficulty is not the length but the absence of a small parameter at β = O(1). Reducing β̄ is the full non-perturbative problem, not cosmetic optimisation.

**R1 (owner remark accepted):** R1 is a filter on properties and does not exclude unknown mechanisms. Additive quantities fall under R1 only if M satisfies the bound in question (an exponential pressure bound is not Maxwell-stable).

**Status:** no closure. A and B OFFEN.

## Owner: umklapp counterpart in 4D YM + "detection-first" spectral scanning (2026-12-12); ledger check, no new quantitative result
**Owner corrections accepted:**
- "Surviving architecture" means the only *identified* one that passes all controls, not the only possible one.
- G1 (no continuous internal symmetry) does not exclude emergent symmetries or critical states. The catalogue entry is a list of known mechanisms, not an exclusion theorem.
- The von Neumann–Wigner counting applies to finite matrix families only and says nothing about thermodynamic-limit critical points. My C-entry used it only for the one-parameter Wilson family at finite size; that conclusion is withdrawn for L → ∞.

**Umklapp mechanism (Hubbard):**
- A marginally relevant cosine of a compact dual field (charge boson φ) pins φ in discrete minima, giving the gap e^{−2πt/U}. In the spin sector SU(2) forbids the pinning cosine, so it is gapless.
- Gauge-theory counterpart with the same structure: Polyakov's 3D compact U(1). Monopole instantons generate cos σ for the dual photon, giving a gap at arbitrarily weak coupling (Göpfert–Mack 1982, rigorous). It is already in the log as a positive control (~line 1939).
- 4D counterpart, quantitative point:
  - Pointlike events are instantons, but classical scale invariance gives them a size modulus.
  - The density is n(ρ)dρ ∝ ρ^{−5}(ρΛ)^{11N/3}dρ, i.e. ρ^{7/3−5}·Λ^{22/3} for SU(2) (owner research note ~line 3792).
  - Hence the "pinning amplitude" per Λ-volume is dominated by ρ ~ 1/Λ, where g(ρ) = O(1). No small parameter remains; the dilute gas is uncontrolled exactly at the scale where it would act.
  - 4D YM also has no compact dual field to pin (abelian duality only).
  - The Hubbard/Polyakov mechanism therefore has no controlled 4D counterpart. The obstruction is the same marginality that creates Λ (C7-consistent).
- Controls:
  - Maxwell: 4D monopoles are worldlines, Coulomb phase, no pinning ✓;
  - 5D SU(2): instantons are particles, not events, so no pinning ✓;
  - G₂: has instantons, consistent ✓;
  - Hubbard spin: cosine symmetry-forbidden ✓.
- **Result:** mechanism identified, transfer fails at the IR end of the size integral. No transfer theorem.

**Detection-first (BG/HLT spectral scanning):** redundant with D66 (BEWIESEN).
- m_eff(t) ≥ inf supp ρ_O at every finite t, so finite data give only *upper* bounds on channel gaps.
- Weight ε·δ_η with η → 0 changes C on [0,T] by at most ε.
- Channel completeness: inf_O inf supp ρ_O = inf σ(H|Ω⊥) (cyclic family), reachable only as an infimum over infinitely many O.
- Backus–Gilbert/HLT reconstructions are smeared ρ at finite resolution and inherit the same direction.
- The only operator-independent complete probe is the trace Tr T^n (HSProjection.lean, partition function in time extent n), i.e. the thermodynamic route (D78; closed).
- New structural consequence: detection serves B (a certified upper bound → 0, uniform in a, L, would be a counter-witness), never A without an a-priori operator inequality.
- Diagnostics remain EMPIRISCH (Panero et al. 2023 / Athenodorou–Teper, EXTERN).

**Status:** no new quantitative result, so no new turn. A and B OFFEN.

## 2026-12-12 — YM-NATURE-SCAN-001: impulsaufgelöster Volumen-Verdopplungs-Scanner (Vorhersage vor Messung)

Status: Diagnoseinstrument, EMPIRISCH. A und B bleiben OFFEN. Keine Glueball-Masse im Code fest verdrahtet.
Code: `solver/ym_nscan001/main.rs` (sha256 eed0e5d9…, Gitterkern wörtlich aus `solver/ym_final_viz/main.rs` Z. 7–64; Wärmebad + 3 OR).
Observablen je Zeitschicht auf APE-geglätteten Raumlinks (10×, c=0.5): G(t,n) skalarer Plakettenkanal bei p = 2πn/L (n=0,1,2);
B(t,n) = Im P_12 · e^{ipx_1} (nur U(1), transversales Photon); Pol(t) = räumliche Polyakov-Schleife entlang x_1 (Torelon, reiner Endlichvolumenzustand);
verbundene 3-Punkt-Funktion ⟨G(t1+t2)G(t1)G(0)⟩_c bei t1=1 (Zwei-Puls-Analogon). Fehler: Jackknife 20 Blöcke; aE_eff über cosh-Form (T=L).
Wilson-Fluss t₀ geprüft und verworfen: t²E erreicht bei L=8 nur ein Plateau ≈0.07 bei β=2.5 (√(8t)≈L/2) — Skala in diesen Volumina nicht messbar;
Skala stattdessen aus Torelon m_T(L) ≈ σL − π/(3L).

Läufe (Seeds 11–19): SU(2) β=2.4 L=6/8/12; SU(2) β=2.3, 2.5 L=8; U(1) β=1.5 (Coulomb, lückenlos) L=6/12; U(1) β=0.8 (konfiniert, Lücke) L=6/12.

Vorhersage (Literaturwerte EXTERN, Teper 1998: SU(2) β=2.4 a√σ≈0.27, a m_0++≈0.94):
| Nr | Vorhersage | Prior | wenn eingetreten → | wenn nicht → |
|---|---|---|---|---|
| P1 | Torelon SU(2) β=2.4: aE_T(L=6) ∈ [0.25,0.45], aE_T(L=12) ∈ [0.7,0.9]: wächst ~linear in L | 0.75 | Instrument erkennt Endlichvolumenzustand durch Verdopplung | Torelon-Operator oder Statistik unzureichend |
| P2 | U(1) β=1.5, B n=1: aE ≈ 2 sin(π/L) (1.00 → 0.52), E·L ≈ konstant | 0.8 | lückenlose Kalibrierung bestanden | Photon-Kanal kontaminiert |
| P3 | SU(2) β=2.4, G n=0: L=6 kleiner (Torelon-Paar ≈ 2·aE_T), L=12 ≈ 0.9–1.0 | 0.6 | Verdopplung trennt Artefakt von Lücke | Fehlklassifikation bei L=6 möglich |
| P4 | U(1) β=0.8: G n=0 Lücke L-unabhängig (L=6 vs 12 innerhalb 2σ) | 0.6 | massive Kalibrierung bestanden | Kalibrierung offen |
| P5 | 3-Punkt-Exponent = 2-Punkt-aE(0) innerhalb Fehler | 0.6 | gleiche Spektralinformation, neu nur Matrixelemente | unabhängige Information/Artefakt prüfen |

### 2026-12-12 — YM-NATURE-SCAN-001: Ergebnisse Teil 1 (EMPIRISCH; A und B OFFEN)

Reproduce: `solver/ym_nscan001/main.rs`, `rustc --edition 2021 -O main.rs`; Modi `<su2|u1> β L nmeas seed`, `flow su2 β L ncfg seed eps tmax`,
`gevp β L nmeas seed [T Lx Ly Lz]`, `ana dump.bin` (Rohdaten per `YM_DUMP=pfad`). Ausgaben (Scratch): `/tmp/claude-0/s/621659582771/scratchpad/nscan_out/`.
Literatur gelesen (ZITAT): Athenodorou–Teper arXiv:2106.00364 Tab. 1/23/34 (SU(2): a√σ, am_G; M_0++/√σ = 3.781(23); Ditorelon-Signatur aE_D ≃ 2a²σL, S. 22);
Holten u. a. arXiv:1803.08879 (Breathing-Mode-Anomalie, gemessen bis +1.3 %); Urbach arXiv:1710.07526 Tab. I (t0/a² = 1.737/2.790/5.038, Clover-E, t²E=0.1);
Misumi arXiv:2612.00849 (s. Audit unten).

Kalibrierung:
- U(1) β=1.5 (Coulomb): Photon B n=1 aE = 0.940(14) [L=6], 0.47(2) [L=12]; E·L = 5.6 konstant → lückenlos erkannt (P2 bestätigt). Gitterdispersion 2 arsinh(p̂/2): 0.962/0.512.
- U(1) β=0.8 (konfiniert): alle Kanäle aE ≳ 4 (4.4(6) L=6, 4.8(1.2) L=12) → L-unabhängige Lücke (P4 schwach bestätigt).
- FSCAN-LP auf alten Maxwell-Kontrolldaten (±2σ-Intervalle, statistisch, nicht streng): U(1) W(0.7) ≥ 0.054 (Gewicht nachgewiesen), SU(2) W(0.7) ∈ [0, 0.085].
SU(2) Torelon (Pol-Kanal): β=2.4 aE_T = 0.317(7) L=6, 0.40(2) L=8, ≈0.68(6) L=12 (P1 bestätigt); a√σ (führende Stringformel) 0.371/0.258/0.208 bei β=2.3/2.4/2.5 (L=8) gegen Literatur 0.368/≈0.265/≈0.187.
Einzeloperator-Fehlzuordnung: β=2.4 L=6 skalarer Kanal fällt auf 0.61(11) = Ditorelon (2·0.32). GEVP (Basis G_s4,G_s10,G_s20,D_s10,D_s20) trennt:
| β | L | G-artiger Zustand aE (t=1; t=2) | D-artiger Zustand aE | Fidelity G/D | Lage zu L_c |
|---|---|---|---|---|---|
| 2.3 | 8 | 1.19(9); 0.97(19) | ≈1.5 | 0.93 / 0.81 | über L_c=5.85 |
| 2.3 | 10 | 1.07(8); 0.88(24) | ≈1.0(2) | 0.98 / 0.90 | über |
| 2.4 | 6 | 0.935(50); 0.91(12) | 0.710(15); 0.639(49) | 0.77 / 0.99 | unter L_c=8.4 |
| 2.4 | 8 | 0.99(7); 1.00(16) | 0.70(3); 0.55(4) | gemischt | an L_c |
| 2.4 | 10 | 0.90(5); 1.04(7) | — | beide ≈0.8 (gemischt) | knapp über |
| 2.4 | 12 | 0.952(67); 0.62(9) (!) | 1.48(19) (Vorhersage 1.42–1.54) | 0.93 / 0.84 | über |
| 2.5 | 12 | 0.86(7); 0.86(11) | 0.54(2); 0.49(4) | 0.77 / 0.98 | an L_c≈12.3 |
Niveaukreuzung bei L*≈8.45 (β=2.4) bestätigt: Reihenfolge Glueball/Ditorelon L=6 → L=12 vertauscht. Zweizustandsmodell (Meyer hep-lat/0412021, Form übernommen, Parameter nicht):
an den Kreuzungspunkten Mittelwert erhalten (β=2.5: gemessen 0.69 vs. ungestört 0.67), Mischung |v| ≈ 0.17 (β=2.5 L=12), ≈0.14 (β=2.4 L=8). EMPIRISCH.
Offene Anomalie A-1: β=2.4 L=12 G-Zustand fällt bei t=2 auf 0.62(9) (3σ unter t=1). Kandidaten: konstanter Hintergrund, Statistik. Probe: Lauf T=16×12³ (läuft) + `ana` mit mid/diff-Filter.
Filter (arXiv:2504.09120-Idee) implementiert: mid C(t)−C(T/2), diff −(C(t+1)−C(t−1))/2; Positivkontrolle: injizierter Hintergrund 5 %·C(0) senkt Roh-aE 1.115→0.520,
mid/diff bitgleich unverändert (β=2.3 L=10, 800 Messungen). Eigentümer-Formel M = arcosh((C1−C3)/(2C2−C3) − 1) korrigiert zu arcosh((C1−C3)/(2(C2−C3)) − 1).
Gradientenfluss: Normierung gegen Baumgraph-Ordnung geprüft (β=20: t²E 0.00167 vs 0.00142, O(a²/t)), Flussgeschwindigkeit linearisiert = Wärmeleitungskern.
L=12, Plakette-E: t0(t²E=0.2) = 0.771(19)/1.746(44)/3.50(34); √(t0σ_lit) = 0.323/0.351/0.349 (β=2.3/2.4/2.5). Gegen Urbach (Clover, t²E=0.1) Faktor ≈3.4 im t²E bei
gleichem t, nicht konstant über β — Konvention/Volumen ungeklärt; Urbach meldet selbst Faktor-2-Konventionsdiskrepanz zu Berg–Clarke. Probe läuft: Clover-E bei L=16.
Audit Misumi arXiv:2612.00849 (gelesen, Theoreme 1–5 + Abschn. III C, X; Beweise nicht nachvollzogen → EXTERN): Aussage gilt für festes N (Gitterpunkte je kompakter Richtung),
g0→0, R²×T² mit ’t-Hooft-Fluss; Gap → ω0 = 2 arsinh(sin(π/2N)) ist kinematisch (Fluss); „No estimate uniform as N → ∞ is claimed“; g0→0 bei festem N ist ausdrücklich
nicht der Kontinuumslimes bei festem physikalischem L. Bindung m_gl = 2m_ch − g0⁴f/L, f(+∞) > 0 explizit (Tab. I: 0.0094…0.0175). KI-gestützte Beweise (Offenlegung im Paper).
Einordnung nach Akzeptanzkriterium: kein Beitrag zu (1) (keine Gleichmäßigkeit in a und L), Transferhindernis = Dekompaktifizierung N→∞. Diagnostisch relevant: Bindung
unterhalb der Zwei-Torelon-Schwelle ist in unseren periodischen (ungetwisteten) Boxen bei L<L_c nicht aufgelöst (β=2.4 L=6: 0.639(49) vs 2·0.317=0.634).

## 2026-12-12 YM-MECH-001: Innere mechanische Stabilisierung (Owner-Vorschlag) — Vorhersage vor Messung

Primärquelle gelesen (ZITAT): Abbott, Hackett, Pefkou, Romero-López, Shanahan, arXiv:2508.21821 — SU(3), β=5.95, 24³×48,
O(10⁷) Konfigurationen in O(10⁵) Strömen; EMT clover aus 2–3 Stout-Schritten; Ratio-Fits ts∈[5,13]; GFF A(t), D(t) via
⟨G(p′)|T^μν|G(p)⟩ = 2P^μP^ν A + ½(Δ^μΔ^ν − g^μν Δ²) D; r_mass = 0.263(31) fm; D(t) laut Autoren statistisch kaum interpretierbar.

Handherleitung (vor Messung):
- (H1) Feynman–Hellmann für Boxdeformation: ∂E_n/∂ln L_i = −⟨n|∫d³x T_ii|n⟩_conn (Minkowski-T_ij = euklid. T_ij, geprüft:
  T^E_xx = E_x² − B_x² − ½E² + ½B² = T^M_xx; T^M_00 = −T^E_44). Also ist die geometrische Sensitivität χ_i = ∂lnE/∂lnL_i
  bereits eine Messung der integrierten inneren Spannung: ∫T_ii = −χ_i·E.
- (H2) Folge: drei integrierte Mechanik-Klassen, ohne Mechanismusannahme: lokalisiert (von Laue ∫p=0 ⇒ χ=0),
  gespannt/String (∫T_xx = −dE/dlnL_x < 0, χ_x≈+1), Strahlung/gaplos (Spur 0: Σ∫T_ii = E ⇒ χ_iso = −1).
- (H3) Von Laue ∫p d³x = 0 folgt aus Energie-Impuls-Erhaltung für JEDEN stabilen lokalisierten Zustand (auch freie massive
  Teilchen, Solitonen) — kein dynamisches Gesetz, unterscheidet nicht den Mechanismus. Lokale Kriterien (D<0,
  2/3 s(r)+p(r)>0, Polyakov–Schweitzer) brauchen Δ≠0-Formfaktoren.
- (H4) Wellenpaket vs. intrinsisch: Impulsprojizierte Quellen/Senken ⇒ Impulseigenzustände; GFF im Breit-Frame sind
  intrinsisch (Restunschärfe ~1/m, relevant wenn m·r ≲ 1). Boxdeformation misst dagegen Wechselwirkung mit Bildern
  (Lüscher ~e^{−mL}), nicht intrinsische Steifigkeit.
- Abgrenzung: Kein Virial-/Spuranomalie-Beweisweg (T011/T021 geschlossen); T_μμ wird nicht verwendet.

Vorhersagen (n vorab: β=2.3 8³×16 N=3000, β=2.4 8³×16 N=3000, U(1) β=1.5 6³×12 N=3000; jackknife 20):
| Größe | Vorhersage | Prior |
| P1 Vorwärts G: R44 = C3/C2 (T_44) | negativ, |R44| ≈ Z_T·m, S/N≥2 bei ts=2–3 | 0.6 |
| P2 Vorwärts G: Σ R_ii / R44 | ≈ 0 (von Laue; = −χ_iso, gemessen χ_G ≈ −0.15(13)) | 0.6 |
| P3 Torelon Qx: R_11/R44 | ≈ (σL+π/3L)/(σL−π/3L) ≈ 1.27 (β=2.3) bzw. ≈1.4 (β=2.4,L=8); R_22,R_33 ≈ 0 | 0.5 |
| P4 Δ≠0 transversal (D-Term) | S/N < 1 bei allen ts ≥ 2; benötigtes N ≥ 10⁶ | 0.9 |
| P5 U(1) β=1.5 Kontrolle | Σ R_ii/R44 ≈ −1 (Strahlung) | 0.4 (2-Photon-Signal schwach) |
Ergebnis → Schluss: P1–P3 bestätigt ⇒ Gitter-EMT konsistent mit Geometrie-Scan (H1), keine neue Physik, nur Kalibrierung;
P1/P3 verletzt ⇒ EMT-Normierung/Mischung prüfen vor jeder Deutung; P4 widerlegt (Signal) ⇒ erste lokale Druckmessung.
G₂- und 5D-Kontrollen: kein MC-Code vorhanden (nur Zertifikatscode) — separat.

### 2026-12-12 YM-MECH-001 KORREKTUR der Vorhersage (vor den Pilotläufen, nach Smoke-Test 6³×12 N=200)
Smoke-Test gibt Σρ_i = −1.000(0) exakt: der Clover-EMT ist klassisch spurfrei (T_00+ΣT_ii ≡ 0 punktweise). H1 (Feynman–Hellmann)
gilt nur für den VOLLEN renormierten EMT inkl. Spurteil; der Spurteil ist der Spuranomalie-Operator (β(g)/2g)F² — geschlossene
Richtung (T011/T021), wird nicht verwendet. Herleitung für den spurfreien Teil T̄ (Minkowski, aus vollem T eindeutig):
massiver lokalisierter Zustand in Ruhe (∫T_ii=0): T̄_00=¾E, T̄_ii=¼E ⇒ ρ_i ≡ R_ii/R_00 = −1/3; Strahlung (Spur 0): ebenfalls −1/3.
⇒ P2 und P5 sind mit spurfreiem EMT prinzipiell NICHT unterscheidbar (gestrichen: ~~P2~~, ~~P5~~). Die von-Laue-Balance eines
massiven Zustands sitzt vollständig im Spurteil — Strukturbefund, kein neuer Weg.
Allgemein (anisotrop, ∫T_jj = −χ_j E): ρ_x = −[ −χ_x + ¼(1+Σχ) ] / [1 − ¼(1+Σχ)]; für String (χ_y=χ_z=0):
ρ_x = (3χ_x−1)/(3−χ_x), ρ_y = −(1+χ_x)/(3−χ_x); invertiert χ_x = (3ρ_x+1)/(ρ_x+3).
Neue P3′: Qx β=2.3 L=8 (χ_x≈1.27): ρ_1≈1.62, ρ_2=ρ_3≈−1.31; β=2.4 L=8 (χ_x≈(σL+π/3L)/(σL−π/3L)=0.70/0.44≈1.6): ρ_1≈2.9(!), ρ_{2,3}≈−1.9.
Maxwell-Flusszustand (E∝L_x/(L_yL_z): χ=(1,−1,−1)) ergibt ρ=(1,−1,−1) = LO-String ⇒ EMT-Vorwärtsverhältnisse trennen
String und Maxwell-Fluss nicht; nur χ_y (Geometrie) trennt (0 vs −1).
Unabhängiger Mechanikgehalt bleibt nur im Off-Forward-Kanal (D-Term, Scherung s(r)) — beide aus spurfreien Irreps bestimmbar
(so auch 2508.21821: τ1^(3), τ3^(6)). Smoke: |D/A|_2σ ≲ 22 bei N=200 (6³) ⇒ für |D/A|-Auflösung 0.5 grob N≈4·10⁵. P4 bleibt.

### 2026-12-12 Owner-Notiz: gelöste Massenerzeugung (O(3), Schwinger) — Prüfung
Bereits im Log: O(3)-Mechanismus T197 ([O3] EXTERN), Schwinger-Modell §Vergleichssysteme (m=e/√π, EXTERN), Lieb–Wu (ym_hubbard_liebwu_gap_check.rs).
Neu nur die Zahlen, geprüft: 8/e = 2.9430355 (HMN 1990, m/Λ_MS̄; allg. O(N): (8/e)^{1/(N−2)}/Γ(1+1/(N−2)), N=3 ⇒ 8/e); 1/√π = 0.5641896.
Schwinger-Herleitung nachvollzogen: ∂_μF^{μν}=e j^ν, ∂_μ j^μ5 = (e/π)ε^{μν}F_μν, j^μ = ε^{μν}j_ν5 (2D) ⇒ (□+e²/π)F=0 — BEWIESEN als formale
Herleitung (Operatorstatus EXTERN). Strukturvergleich: In beiden Systemen folgt die Lücke aus einer GESCHLOSSENEN Dynamik
(Schwinger: Anomalie macht das Feld frei/gaussisch; O(3): Integrabilität, Gap-Existenz dort Eingabe des Bethe-Ansatzes; Gitter-O(3)-Lücke OFFEN).
4D-YM-Analogon des Schwinger-Bausteins ist die Spuranomalie: heute im EMT-Smoke-Test sichtbar (von-Laue-Balance eines ruhenden massiven
Zustands sitzt vollständig im Spurteil; spurfreier Teil gibt ρ_i ≡ −1/3 für massiv UND Strahlung). Sie liefert m = ⟨T^μ_μ⟩-Identität, keine
geschlossene Gleichung, weil F² nicht frei ist ⇒ keine Schranke (= T011 „trace anomaly ≠ gap“). DO-NOT-RE-ATTACK bleibt. A, B OFFEN.

### 2026-12-12 YM-MECH-001 Ergebnisse (EMPIRISCH; Code solver/ym_nscan001/main.rs Modus `emt`, rustc -O --edition 2021; Rohdaten scratch emt_out/)
Läufe: SU(2) β=2.3 6³×12 N=20000; β=2.3 8³×16 N=3000; β=2.4 8³×16 N=3000; U(1) β=1.5 8³×16 N=3000; jackknife 20, ρ über τ∈[1,ts−1] gemittelt.
- Nullkontrolle G vorwärts: ρ_i ≈ −1/3 (β2.4 ts=3: −0.47(18), −0.25(25), −0.28(23)) — trivial (Symmetrie + Spurfreiheit), kein Mechanikgehalt.
- Positivkontrolle Torelon Qx (P3′): β2.3 L6 ts=4: ρ=(2.10(50), −1.80(27), −1.30(33)), ts=5: (1.76(67), −1.57(32), −1.19(51)); Vorhersage
  aus χ_x=1.54 (LO-String): (2.48, −1.74, −1.74). β2.4 L8 ts=5: (2.41(1.5), −1.63(84), −1.78(92)), Vorh. (2.71, −1.86). Fällt mit ts (Anregungen),
  kein Plateau, aber verträglich ⇒ Gitter-EMT ist mit Geometrie-Scan (Feynman–Hellmann) konsistent. β2.3 L8 (E_T≈0.92): Rauschen.
- Maxwell-Kontrolle U(1) β=1.5 Flusszustand (aE=0.025–0.035): ρ=(1.41(65), −1.25(38), −1.16(39)), Vorh. (1,−1,−1) ✓ — identisch zur LO-String-
  Signatur, wie vorhergesagt; EMT-Vorwärts trennt Maxwell-Fluss und String nicht.
- Off-forward D-Term (P4): β2.3 6³ N=20000: ts=2 ρ_T=0.330(34) ⇒ D/A=−1.90(16) bei aΔ=1.05; ts=3: −0.31(1.91). β2.4 8³ N=3000: ts=2 −2.22(47),
  ts=3 −3.47(1.07); ts=4 Rauschen. Vorzeichen negativ (stabilitätskonform, wie Nukleon/Pion/Glueball-Literatur), ABER nur ts=2–3 mit
  einem τ-Punkt: Anregungskontamination unkontrolliert, Kontinuums-Lorentzzerlegung mit Gitterimpulsen genähert, D(t) bei großem |t|, nicht D(0).
  P4 („S/N<1 überall“) WIDERLEGT für ts=2 — Signal existiert, ist aber noch kein Grundzustands-D-Term. Status: Hinweis, nicht Befund.
- Nicht durchgeführt: G₂- und 5D-SU(2)-Kontrollen (kein MC-Code; Lat ist 4D-fest), Kompressibilität/Rückstellung (2. Ableitung) nicht separat.
Bewertung gegen Owner-Gate: Die integrierte Mechanik ist durch Identitäten fixiert (von Laue = Spurteil = T011); einzig unabhängige Größe ist
D(t)/s(r) — lokal, statistisch teuer (2508.21821: 10⁷ Konf.), und auch bei sauberem Wert eine Eigenschaft eines Zustands, keine Schranke
H−E₀ ⪰ m_*(I−P₀). Kein unabhängiges Naturgesetz identifiziert. A, B OFFEN. Konfidenz „D<0 für Grundzustand bei β2.3/2.4“: 0.65
(Vorzeichen in 3 unabhängigen Fenstern gleich, Literaturprior ~0.8, Kontamination ungeklärt).
Nächster Probe-Befehl (falls gewünscht): ./nscane emt su2 2.4 30000 <seed> 16 8 8 8 (≈50 min, 1 Kern) für ts=3–4-Plateau.

### 2026-12-12 Geometrie/Thermik/Bindung (Fortsetzung YM-FSCAN-001, EMPIRISCH; scratch nscan_out/geo_*, spec_*)
- χ_x (β=2.4, T16×Lx×12²): D-Zustand Lx 6→8: χ=1.92(43), 8→12: 1.38(29); LO-2E_T-Vorhersage 1.95 bzw. 1.38 ✓. G-Zustand 6→12: χ=−0.15(13) ≈ 0.
  Lx=10: G/D maximal gemischt (Fidelities 0.6–0.8) ⇒ Kreuzung zwischen Lx=8 und 10 (Owner-L_c≈8.4) ✓; Lx=12 wieder getrennt (G 0.949(48), D 1.40(12)).
- Torelon Qx β=2.4: Lx=6: 0.165(15) bei T=16, 0.21(1) bei T=24 (thermisch, 2.5σ); NG 0.182, LO 0.252. Lx=8: 0.39(3); NG 0.418, LO 0.438.
- E_bind = 2E_T − E_TT (Lx=6, T=24): 0.42 − [0.29…0.46] ⇒ zwischen −0.04 und +0.13: INCONCLUSIVE; späte t von thermischem Übergang E_TT−E_T≈E_T überlagert.
- β=2.5: T=8 |P_t|=0.054 (2.2× Rauschniveau) vs T=12 0.014, T=16 0.010 ⇒ T=8 thermisch kontaminiert (β_c(8)=2.51). L=16: G/D gemischt 0.776(39)/0.918(84).
- Dimensionslos (t₀ bei t²E_plaq=0.3, L16; σ Literatur, EXTERN): R3=M/√σ: 2.88(22) (β2.3), 3.68(19) (β2.4), 4.15(21) (β2.5, gemischter Zustand);
  R1=√t₀M: 1.20(9), 1.49(8), 1.79(10). Kein Plateau ⇒ Zustandsidentifikation bei 2.3/2.5 unsicher (Mischung), keine Kontinuumsaussage.

## D140 — Owner-Paket: Q₄-Zielzahlen, externe Schranken (GCY/Bhattacharjee), x²y²-Selbstbindung (2026-12-12)
**1. Q₄-Zielrechnung.** −log Q_n = 96n⁴∫₀^β(w_n−w_{2n})ds nachgerechnet (d log Z_{N⁴}/dβ = 6N⁴w_N, Q(0)=1) — identisch zur Druckform D78
(D₄ = 16n⁴[p(n)−p(2n)], p = 6∫w). Zahlen geprüft: ln(450/449)/24576 = 9.0523e−8; /96 = 2.3174e−5; pro n: 4: 9.052e−8, 8: 5.658e−9,
12: 1.118e−9, 16: 3.536e−10, 32: 2.210e−11, 64: 1.381e−12; Mittelwert über [0,β] bei n=4: 3.936e−8 (2.3), 3.772e−8 (2.4), 3.621e−8 (2.5).
Owner-Korrektur fester n → n(a)a→ℓ* = D78/D80 (bereits so formuliert). Fester n ist zusätzlich durch Satz 231 ausgeschlossen
(Toron: D = (45/2)log β + O(1) → ∞ bei festem n). Keine neue Verpflichtung, keine Erfüllung. A OFFEN.
**2. Externe Quellen** (GCY Paper 63/66/67/73, Bhattacharjee v4, Nauenberg–Schalk–Brower 1981): nicht selbst gelesen ⇒ EXTERN. Shen–Zhu–Zhu bereits
T013 (starke Kopplung). Misumi bereits auditiert (YM-NATURE-SCAN Teil 1). Langevin-Lücke ≠ physikalische Lücke (Owner, korrekt).
Peierls-Methodenschwelle β_min ≥ log(1/p)/τ: als EXTERN-Hindernis notiert; nicht nachgeprüft.
**3. x²y²-Modell** H = −Δ + x²y²: Herleitung geprüft — ½(−∂_y²+x²y²) ≥ ½|x| (Oszillator), analog in x, ⇒ H ≥ ½(−Δ+|x|+|y|) =: K;
min-max E₁(H) ≥ E₁(K) = (|a′₁|+|a₁|)/2 = 1.678450191; Gauß α=2^{−1/3}: E₀ ≤ 1.190550789; Δ ≥ 0.487899; Skalierung κ^{2/3}λ^{1/3} korrekt.
BEWIESEN (Hand, elementar). Rust-Kontrolle solver/ym_d140_x2y2_gap_check.rs (FD Paritätssektoren, 2 Gitter, 2 Boxen): E₀ = 1.1082(2) (ee),
E₁ = 2.3784(4) (eo/oe, entartet), E(oo) = 5.010; wahre Lücke ≈ 1.270 ⇒ Schranke gültig, Faktor 2.6 konservativ. Vorhersage (E₀∈[1.0,1.19],
E₁ ≥ 1.678) bestätigt.
Einordnung: Das ist der 2D-Spezialfall von D115–D119 (9D-Konstantmodenmodell H₉, dort E₁−E₀ ≥ 0.2451 g^{2/3}V^{−1/3}, BEWIESEN) — dieselbe
Airy-Vergleichstechnik, Simon 1983 (EXTERN). Für YM gibt die Skalierung κ^{2/3}λ^{1/3} genau Lüschers Kleinvolumenlücke ~g^{2/3}/L: nicht
L-uniform (→0 relativ zu 1/L bei g→0), nur Konstantmoden; Transfer auf nichtkonstante Moden ohne extensive UV-Fehler = Hindernis aus D116–D118.
Kein neuer Beitrag zu A oder B. DO-NOT-RE-ATTACK: Konstantmoden-Airy-Schranken als Weg zu A.

## D141 — Option 3: Gegenprobe zu A entlang n(a)a→ℓ*; Schnittstelle zur OpenAI-Konstruktion (2026-12-12)
**Vorhersage (vor Herleitung):** (a) toronischer log log n-Term ist Artefakt nicht-gleichmäßiger Restglieder (Prior 0.7);
(b) A ist entlang der Folge nicht widerlegbar ohne IR-Information (0.8); (c) skalare Normalisierung ist echtes Hindernis (Owner, 0.5).
**1. Exakte Struktur (BEWIESEN, Gitter, Hand; benutzt T_k ≥ 0 aus RP und Q₄=P₁⁸P₂⁴P₃²P₄, Log ~2324):**
P_k = Tr T_k^{2m}/(Tr T_k^m)² ist invariant unter T_k → cT_k. ⇒ D₄ hängt NUR von den normierten Spektren {E_i−E₀} der vier Raumboxen
(ℓ,ℓ,ℓ),(2ℓ,ℓ,ℓ),(2ℓ,2ℓ,ℓ),(2ℓ,2ℓ,2ℓ) ab; alle skalaren Normalisierungen (v_sc, Vakuum-, Casimir-, extensive Konstanten) fallen exakt
heraus, bei jedem a, sofern beide Zustandssummen dieselbe Kopplung tragen. Ferner exakt: −log P = log g₀ + Σ_{j≥2m}δ_j + 2Σ_{j=m}^{2m−1}δ_j,
δ_j = log Z̃(j) − log Z̃(j+1) ≥ 0, Z̃ = Tr(T/λ_max)^j; also D₄ ≥ 0 und D₄ ≥ 15 log g₀ bei Grundzustandsentartung g₀.
⇒ Vorhersage (c) WIDERLEGT: Die von Prop. 5.7 nicht behauptete Konvergenz der skalaren Normalisierungen ist für D₄ irrelevant.
**2. Toron-Term:** Nach 1. ist D₄ Funktion der Spektren in Einheiten 1/ℓ*. Im Lüscher-Bereich hängen diese nur von g²(ℓ*) ab
⇒ D₄ ≈ (45/2)ln(1/g²(ℓ*)) + O(1), beschränkt entlang der Folge. Der Owner-Term (45/2)ln β(a) ~ (45/2)ln ln n entsteht nur durch Extrapolation
der Festes-n-Entwicklung; deren O_n(1)-Rest enthält −(45/2)ln(1+2b₀g₀² ln n+…), was entlang β~ln n nicht klein ist. Ein additiver ±c·ln n-Term
ist strukturell ausgeschlossen (er müsste aus Normalisierungen kommen, die exakt herausfallen); log-Divergenz von D₄ wäre nur durch Divergenz
der normierten Spektren möglich. Konsistenzprüfung: 15·d/6 mit d=9 Konstantmoden = 45/2 = Satz-231-Koeffizient (Skalierung E·ℓ ~ g^{2/3}).
Status BEDINGT (Einschleifen-Laufen, Lüscher-Effektivhamiltonian EXTERN, Satz 231 research 0.7). Vorhersage (a) bestätigt (BEDINGT).
**3. Gegenbeispiel bei kleinem ℓ*:** fast entartete Zustände (Fluss/Toron) geben −log P → ln2 je Reinheit ⇒ D₄ → bis 15 ln2 ≈ 10.4 ≫ 2.2e−3.
A ist für perturbativ kleine ℓ* falsch (BEDINGT); A verlangt ℓ* im nichtperturbativen Bereich.
**4. Rust-Modell (solver/ym_d141_d4_purity_threshold.rs; Eingaben EMPIRISCH/EXTERN: NG-Flussenergien je Zentrumssektor, 0++ M₀/√σ∈{3.5,3.7,4.0},
2++ ×5, kleinste Impulse):** Schwelle D₄ = ln(450/449) bei ℓ*√σ = 3.31–3.35 (fast unabhängig von M₀; dominiert durch die 7 elektrischen
Flusssektoren der periodischen Box). D₄(ℓ*√σ = 2,3,4,5) = 2.17, 1.57e−2, 5.0e−5, 1.0e−6 (M₀=3.7). Kein Gegenbeispiel zu A bei großem ℓ*;
A2 ist plausibel, aber äquivalent zu einer Endlichvolumen-Lücke E·ℓ* ≳ 10 in allen Zentrumssektoren und 4 Boxformen (= Confinement + Gap
bei ℓ*√σ≈3.3) — IR-Kern, OFFEN. Vorhersage (b) bestätigt.
**5. OpenAI-Manuskript (mgubi.org, Entwurf 13.11.2026; Agent-Lesung Abschnitte 2–6.3, Zitate ≤125 Zeichen ⇒ ZITAT nur für die zitierten Sätze):**
Thm 5.6: β_{N,p} „for all N, p“ per Shooting, Slope gleichmäßig in p; „scalar normalizations and activities need not agree“.
Prop 5.7: feste Ebene m, N→∞: Kopplungen + Aktivitäten konvergieren; „No convergence of the scalar normalizations is asserted.“
Thm 5.9: normierte Gitterdifferenzen der Momente renormierter lokaler Einfügungen, getrennte Punkte, festes kubisches Torusvolumen L_p,
volle Folge N→∞. Keine Aussage zu Z, log Z, Spuren.
**Präzises Restglied (Schnittstelle):**
(R1) Konvergenz entlang EINER gemeinsamen Kopplung von Tr e^{−s(H_k−E₀)}, s∈{ℓ*,2ℓ*}, in den 4 Boxformen inkl. aller Zentrumssektoren —
nicht in Thm 5.9 enthalten (lokale normierte Korrelationen ≠ normierte Spuren; anisotrope Boxen nicht in der Familie). OFFEN.
(R2) Kopplungskompatibilität: δ_N = β_{N,p(2ℓ*)} − β_{N,p(ℓ*)} → 0 (dann ist D₄ stetig, ∂D₄/∂β = 96n⁴(w_n−w_{2n})); Def. 2.5(c)/Thm 5.6
liefern nur o(log 1/a). OFFEN. (Nicht o(a⁴): bei gemeinsamer Kopplung ist das Extensive exakt weg.)
(R3) A2: lim D₄(ℓ*) < ln(450/449) für ein ℓ* (Modell: ℓ*√σ ≳ 3.3) — IR-Kern. OFFEN.
Kein Fortschritt auf A oder B; Korrektur der Owner-Schlussfolgerung zur skalaren Normalisierung (siehe 1). A, B OFFEN.

## D142 — R2 über analytische Endpunktvariation und Überlappung der Kopplungsintervalle (2026-12-12)
Quelle: Manuskript mgubi.org (Entwurf 13.11.2026), lokal gelesen: Remark 7.2, Table 3 Item 10, Lemma 13.14, 13.21, 13.23, 14.4, (13.25)–(13.26), β̂_m = β̄ + κ_G m log ℓ (Z. 10002/30411), Familienbedingung (Z. 3138). Keine Simulation, keine Spektralanalyse, keine skalare Normierung erneut untersucht.
Vorhersage (vor Herleitung): Überlappung folgt NICHT aus den angegebenen Schranken; Rest = Volumenvergleich der skalaren Korrekturen + N-gleichmäßige untere Bildbreite. Eingetroffen.
0. KORREKTUR zu D141(R2), Owner akzeptiert: δ_N→0 allein genügt nicht. Gleichmäßig gilt nur |D₄(β+δ)−D₄(β)| ≤ 192n⁴|δ|, also hinreichend |δ_N| = o(n⁻⁴) (grob). D141-Formulierung „δ_N→0 ⇒ stetig“ gestrichen.
1. Exakte Überlappung macht die δ-Frage gegenstandslos (BEWIESEN, trivial): Gibt es s_p,s_q ∈ [−1,1] mit β_{N,p}(s_p) = β_{N,q}(s_q), so ist Q₄ exakt bei gemeinsamer nackter Kopplung; 192n⁴ wird nicht gebraucht.
2. Bildintervall (BEWIESEN aus Lemma 14.4 + Vorwärtsdeterminismus): s ↦ β_{N,p}(s) stetig, injektiv ⇒ monoton; I_{N,p} := β_{N,p}([−1,1]) ist ein Intervall um β_{N,p}(0).
3. Untere Breite (BEWIESEN aus Lemma 13.23-Rechnung): β'_N−β_N = b_N(𝔵'−𝔵)(z+z'), z,z'∈[17/20,23/20]; b_N|Δ𝔵| ≥ |δ| − 4g_*b_N𝔡, 𝔡 ≤ 2|δ|/b_min ⇒ Halbbreite W_{N,p} ≥ 1.7·w_tun·(1 − b_N/(16 b_min)).
   Positiv nur für b_N < 16 b_min ⇔ β̂_N/β̂_0 < 16^{32/31} ≈ 17.50 ⇔ N ≲ 16.5·β̄/(κ_G log ℓ) (≈2^228 Stufen). Endlich, aber NICHT gleichmäßig in N → (O2) OFFEN.
4. Volumenabstand (BEWIESEN, nur obere Schranke): Bei gemeinsamem Endpunkt β_{N,p}(0) − β_{N,q}(0) = Σ_{i<N}(Δ^{(p)}_{N,i} − Δ^{(q)}_{N,i}) (α_{N,m} p-unabhängig via Lemma 12.3; Reset Lemma 13.14). Angegeben ist nur |Σ| ≤ g_* b_N je Volumen; das wächst mit N, w_tun = 2g_* b_min bleibt fest. → Überlappung folgt nicht.
5. Präziser Rest R2 = (O1)∧(O2)∧(O3), alle OFFEN:
   (O1) sup_N |Σ_i (Δ^{(p)}_{N,i} − Δ^{(q)}_{N,i})| < W_p + W_q, für ein Paar L_q = 2L_p der Familie. Verlangt Volumenvergleich der Resetkoeffizienten auf verschiedenen Räumen X_{m,p}, X_{m,q}; nicht im Manuskript. Heuristik (Vermutung): jede Stufe hat ≥ L_p Blöcke, Wickelpolymere ~ e^{−cL_p}; nötig ist aber Summierbarkeit gegen das wachsende φ̄_i.
   (O2) inf_N W_{N,p} > 0 (s. 3). Grobe Schranke versagt; erwartete Störungsrechnung dβ_N/dβ_0 = 1+O(1/β) ist Vermutung.
   (O3) Thm 5.9 für Endpunkte β̄+w_tun s gleichmäßig in s ∈ [−1+ε,1−ε]. Remark 7.2: Analytik „not used later“ ⇒ nur s=0 bewiesen. Reduktion (BEDINGT): sind die normierten Observablen holomorph in z, |z|<1, gleichmäßig beschränkt und konvergieren für reelle s, so gibt Vitali gleichmäßige Konvergenz auf Kompakta; dann genügt Teilfolge mit s_p(N)→s∞. Holomorphie der Observablen in z ist nicht gezeigt.
   Familie: L_p = 4·(2k)!, 8·(2k)! erfüllt „Vielfache von 4, streng wachsend, jede Zahl teilt L_p unendlich oft“ (Z. 3138); zusätzlich L_p D_m ≥ 100(B_m+1) — erfüllt für große k. Verdopplungspaar existiert (BEWIESEN modulo Lesart der Familienbedingung).
Kontrollen: Gegenrichtung — ohne (O1) kann die Bildlücke |β_p(0)−β_q(0)| bis g_*(b_N^{(p)}+b_N^{(q)}) betragen ≫ 2w_tun; Gegenbeispiel aus den angegebenen Schranken nicht ausschließbar ⇒ Überlappung OFFEN, nicht WIDERLEGT.
Urteil: R2 INCONCLUSIVE, Rest exakt (O1)–(O3). Konfidenz, dass (O1)∧(O2) wahr: 0.6 (Lokalität/asymptotische Freiheit dafür, keine Schranke im Text). Kein Fortschritt auf A oder B. A, B OFFEN.
Rust: keine Rechnung nötig (rein analytisch; einzige Zahl 16^{32/31}=17.50 von Hand).

## D143 — Cutoff-gleichmäßige Wickelschranke (Owner) + Prüfung am Manuskript; O2 gleichmäßig in N (2026-12-12)
Quelle: lokale Kopie Manuskript 13.11.2026; gelesen: Lemma 13.8 (13.10–13.12), (13.14)–(13.16) mit Z. 14862 „Set q_f = 0 when Z wraps“, Z. 15015, Z. 16607 (φ_m, φ̄_m), (5.2)–(5.3), Lemma 13.23 inkl. (13.35), Lemma 13.24, Lemma 14.2, Def. 2.4, Z. 3136–3139, Z. 3411/11907 (Pfadarrays p-unabhängig), Z. 14487 („common local formulas on different periods“).
Vorhersage: Owner-Wickelschranke korrekt; O1 bleibt offen; O2 ohne neue Eingabe nicht gleichmäßig. Teilweise falsch: O2 schließt aus (13.35) (s. 3).
1. Owner-Wickelschranke — geprüft, Status BEDINGT (Manuskript-Lemmata EXTERN):
   Δ_u = Σ_{o_i=o} q_{f_{i,u}}(r,r); t²|q_f| ≤ a_f (13.14); (13.11) ⇒ |Σ_{cov≥R} q| ≤ (ε^pre_m/t_m²)e^{−(σ+3)R}; ε^pre_m/t_m² = θc·β̂_m^{−1/10}(M^cut_m)^{−2} ≤ β̂_m^{−1/10}/64 (schärfer als 1/64).
   Mit R_m ≳ L_p D_m/(C B_m), D_m ≥ 3^m (ℓ_m ≥ 3), B_m = ⌈(log β̂_m)²⌉: Σ_m ≤ e^{σ+3}/64 · e^{−KL_p}/(1−e^{−KL_p(√3−1)}), gleichmäßig in N. Rest: gleichmäßige untere Schranke des Exponenten σ_{J_m}+3 (bei σ_j ≥ 0 trivial ≥ 3) — nicht nachgeprüft.
   PRÄZISIERUNG: Direkte Beiträge wickelnder Träger zu Δ_u sind exakt 0 (q_f = 0, Z. 14862). Die Owner-Schranke ist trotzdem die richtige — für die Fehlklasse „nichtwickelnd auf L_q, wickelnd auf L_p“ (Torus L_q=2L_p erlaubt mehr nichtwickelnde Träger); diese haben cov ≥ R_m.
2. Owner-Korrekturen geprüft:
   (a) Familie: Z. 3136–3139/Lemma 14.2 enthalten „streng wachsend, 4|L_p, jede Zahl teilt unendlich viele L_p“; eine Verdopplungsrelation L_q = 2L_p steht NICHT darin, p,q unabhängig, Volumen fest bei N→∞ — Owner hat recht. D142 „Verdopplungspaar BEWIESEN modulo Lesart“ ~~gestrichen~~ → Vermutung: Paar (L,2L) ist eine eigene Wahl; per grep nur untere Schranken an L_p gefunden, also vermutlich zulässig.
   (b) O3: Lemma 13.24 erfasst konvergierende verstellte Endpunktfolgen für Kopplungen und Aktivitäten bei festem p,m; skalare Normierungen ausgenommen. Bestätigt. Markierte Korrelationen OFFEN.
3. NEU — O2 gleichmäßig in N (BEDINGT: Lemma 13.21/13.23/(13.35) EXTERN + Identität I1):
   I1: Δβ_m = δ + Σ_{i<m}(D'_{N,i} − D_{N,i}) (α kürzt sich; Lesart von „summing the scalar recursion“, mit der gedruckten Ungleichung konsistent).
   (13.35): ‖ΔA_m‖ ≤ (1/16)max(|Δ𝔵_{m+1}|,‖ΔA_{m+1}‖), Top-Map ebenso ⇒ ‖ΔA_{i+1}‖ ≤ max_{k≥i+2}|Δ𝔵_k|. |ΔD_i| ≤ 4φ̄_i max_{k≥i+1}|Δ𝔵_k|. |Δ𝔵_k| ≤ |Δβ_k|/(1.7 b_k), b_k wachsend.
   Mit X = sup_k|Δβ_k|: X ≤ |δ| + ΦX, Φ := Σ_i 4φ̄_i/(1.7 b_{i+1}). φ̄_i = 2η_par ε^pre_i/t_i² ≤ β̂_i^{−1/10}/8192, b = β̂^{31/32}, β̂_{i+1} ≥ β̂_i + κ_G log 3.
   ⇒ |Δβ_N| ≥ |δ|(1 − Φ/(1−Φ)), Φ ≤ 9.47e−7 (Rust, unten). Bild-Halbbreite ≥ (1−2·10⁻⁶)·w_tun gleichmäßig in N. Ersetzt D142-3 (dort nur für b_N < 16 b_min).
   Kontrolle: ohne Laufen (β̂ konstant) divergiert Φ linear in N — die Gleichmäßigkeit kommt aus β̂_i ~ κ_G s_i.
4. O1 — Rest präzise (OFFEN):
   Lücke g_N := |β_{N,p}(0) − β_{N,q}(0)| = |Σ_i(D^p_i − D^q_i)|. Grob: ≤ Σ_i φ̄_i ~ Σ β̂_i^{−1/10}M_i^{−2}, divergent ⇒ nicht gleichmäßig (aber Marge w_tun = β̄^{31/32}/64 ≥ 2^211 riesig).
   Bedingte Schließung: Unter (H-loc) — Schrittabbildungen auf Trägern, die auf beiden Tori nichtwickelnd sind, sind gemeinsame lokale Formeln mit den Lipschitz-Konstanten aus (13.35) in einer lokalen Norm — gilt g_N ≤ (Σ_m (ε^pre_m/t_m²)e^{−(σ+3)R_m})/(1−Φ) ≤ Owner-Reihe ≪ 1 ≪ w_tun, gleichmäßig in N. Dann gemeinsame nackte Kopplung mit |s_q − s_p| ≤ 2^{−200}, Endpunkte konvergent auf Teilfolge ⇒ Lemma 13.24 anwendbar.
   (H-loc) steht nicht im Manuskript; Hinweise: Pfadarrays/Multilinearformen p-unabhängig (Z. 3411, 11907), „common local formulas on different periods“ (Z. 14487, nur für Reflexionswürfel). Owner-Punkt bestätigt: Lokalität allein garantiert die Übereinstimmung nicht; nötig ist die Kreuzvolumen-Lipschitz-Aussage.
Rust: solver/ym_d143_phi_bound.rs (sha256 97bd7d476faa3256…), `rustc -O --edition 2021`; Ausgabe Φ ≤ 9.470e−7, Breitenfaktor ≥ 0.999999053, Asserts ok, Negativkontrolle c=0 divergent.
Urteil: Wickelschranke BEDINGT (eingetragen, nicht als O1-Abschluss). O2: CONFIRMED relativ zu EXTERN-Lemmata + I1, Konfidenz 0.8 (Residuum: Lesart I1, Gültigkeit von (13.35) außerhalb Distanz 1/4 mit den „weaker constants“ — gedruckt als dieselben). O1: OFFEN, reduziert auf (H-loc). O3: Kopplungen/Aktivitäten EXTERN gedeckt, markierte Korrelationen OFFEN. R2 nicht geschlossen. A, B OFFEN.

## D144 — Konsolidierung D143 mit Owner-Fällen A/B; O1-Propagation; O2 als Ableitungsschranke (2026-12-12)
(Hinweis: „Fall A/B“ = Owner-Hilfsfälle, NICHT Hauptverpflichtungen A/B.)
Gelesen (lokale Kopie 13.11.2026): Lemma 13.20 (Z. 16614–16735) wörtlich, Lemma 13.21, (13.34) (Z. 16944–16960), Z. 16224–16231 (gemeinsame Adresslisten), Def. 13.2 (Z. 13134), (13.9) + Hilfstori (Z. 14280–14300), Z. 14742–14750, Z. 15955–15960, (13.25) + 𝒳_{m,p}-Definition.
Vorhersage: O2 schließt (unbedingt relativ zu Manuskript-Lemmata); O1 nur bedingt, weil Kreuzvolumen-Lokalität nicht als Lemma formuliert ist. Eingetroffen.
1. Owner-Fall B übernommen (geprüft, wörtlich Lemma 13.20 Ende): φ̄_m = 2η_par ε^pre_m/t_m² = 2η_par θ c_{J_{m+1}} β̂_m^{−1/10}(M^cut_m)^{−2} ≤ (η_par/32)β̂_m^{−1/10}; Σ_{i<m}φ̄_i ≤ C_G η_par β̂_m^{9/10}; mit β̂_m ≥ β̄ + m κ_G log 3 ⇒ Σ_{m<N} φ̄_m = O(N^{9/10}). Status: ZITAT (gelesen) + Integralvergleich BEWIESEN. (Meine D143-Konstante 1/8192 nutzte zusätzlich η_par ≤ g_*/2 — gleichwertig.)
2. I1 jetzt am Text BEWIESEN: aus (13.34) und (13.26): b_m u_m(2z_m + χ_m u_m) = Δβ_m = 𝔢 − Σ_{i<m} ΔD̂_{N,i}. Exakte Identität, α_{N,i} gekürzt (Pfadarrays p-unabhängig, Z. 11907).
3. O2 — BEDINGT nur auf EXTERN-Lemmata 13.20/13.21/(13.35), sonst vollständig:
   Gleiches Volumen, Endpunkte s, s': X := sup_{k≤N}|Δβ_k|; (13.35) ⇒ ‖ΔA_{i+1}‖ ≤ max_{k≥i+2}|Δ𝔵_k| ⇒ |ΔD_i| ≤ 4φ̄_i X/(1.7 b_{i+1}); I1 ⇒ X ≤ |δ| + ΦX, Φ = Σ_i 4φ̄_i/(1.7 b_{i+1}) ≤ 9.47e−7 (Rust).
   ⇒ (1 − Φ/(1−Φ)) w_tun|s−s'| ≤ |β_{N,p}(s) − β_{N,p}(s')| ≤ w_tun|s−s'|/(1−Φ), alle N.
   Ableitung: β_{N,p}(·) holomorph (Lemma 14.4), monoton ⇒ (1−2·10⁻⁶) w_tun ≤ |dβ_{N,p}/ds| ≤ (1+2·10⁻⁶) w_tun auf [−1,1], gleichmäßig in N, p.
   ⇒ β_{N,p}([−1,1]) ⊇ [β_{N,p}(0) − 0.999998 w_tun, β_{N,p}(0) + 0.999998 w_tun].
4. O1 — Propagation hergeleitet, BEDINGT auf (L*):
   (L*) Kreuzvolumen-Lokalität: Mit gemeinsamen Wahlen (Truncation-Index = Maximum beider; laut Z. 14748 erhält Vergrößern die Schwanzschranke) wirken F_{N,m}, D_{N,m}, F^W_N auf Keime (verankerte Träger mit cov ≤ R_m, auf beiden Tori nichtwickelnd) durch p-unabhängige Formeln; Ausgabe im Fenster hängt nur von Eingaben im (geblockten) Fenster ab.
   Stützen: Def. 13.2 (Aktivitäten lesen nur interne Links), lokale Dichten über Hilfstori Λ_i der Seite 2(w+i) unabhängig von L_p (Z. 14289ff.), „common local formulas on different periods“ (Z. 14487), Schranken „taken before the period was counted“ (Lemma 13.19), Pfad/Multilinearformen p-unabhängig (Z. 3411). Fenster konsistent über Stufen: R_{m+1} = R_m ℓ_m B_m/B_{m+1}.
   Unter (L*): Keimabstand e_m ≤ 8g_* max(x_{m+1}, e_{m+1}) OHNE Quellterm (Fenster identisch); einzige Quelle = Fehlklasse in D (Träger cov ≥ R_m^{(p)}, nichtwickelnd auf L_q, wickelnd auf L_p ⇒ dort q_f = 0): ω_m ≤ (ε^pre_m/t_m²)e^{−(σ+3)R_m} ≤ β̂_m^{−1/10}e^{−3R_m}/64 (σ ≥ 0).
   |ΔD_m| ≤ 4φ̄_m max_{k≥m+1}x_k + ω_m, x_k ≤ |Δβ_k|/(1.7 b_k), I1 mit δ = 0 ⇒
   g := sup_N |β_{N,p}(0) − β_{N,q}(0)| ≤ Σ_m ω_m/(1−Φ). R_m ≥ L_pD_m/(20B_m) − O(1) (dist ≤ 2B·cov), D_m ≥ 3^m ⇒ Reihe konvergent, gleichmäßig in N; entspricht der Owner-Reihe e^{−KL_p}/(1−e^{−KL_p(√3−1)}).
   Rust (konservativ R_m ≥ 3^m): g ≤ 1.4e−10 ≪ w_tun ≥ 3.3e63 (Verhältnis 4e−74).
   ⇒ Unter (L*): für jedes N existiert s_q(N) mit |s_q| ≤ 10^{−70}, β_{N,q}(s_q) = β_{N,p}(0) (Zwischenwertsatz + 3.). Gemeinsame nackte Kopplung exakt; 192n⁴-Schranke entfällt.
5. O3: Endpunktfolgen s_q(N) ∈ [−10^{−70},10^{−70}] ⊂ 𝔍; Teilfolge konvergiert ⇒ Lemma 13.24 gibt Konvergenz der Kopplungen und Aktivitäten (EXTERN). Markierte Korrelationen bei verstelltem Endpunkt: OFFEN (Owner).
Rust: solver/ym_d143_phi_bound.rs (sha256 7a1c83dbc1906884…), Asserts ok.
Urteil: O2 CONFIRMED relativ zu EXTERN (Konf. 0.85). O1 BEDINGT auf (L*) (Konf. dass (L*) gilt: 0.7; Residuum: Lokalität der Fusions-/Subtraktions-/Truncation-Schritte §13.1–13.3 nicht Zeile für Zeile verifiziert). R2 damit = (L*) ∧ O3-markiert; Abnahmekriterium „R2 vollständig“ NICHT erreicht. A, B OFFEN.
Nächste Probe (discovery): §13.1–13.3 auf jede globale Größe prüfen: `grep -n 'tree gauge\|truncation index\||\\Lambda|' main.txt` im Bereich Z. 13060–15500.
D144-Nachtrag (Probe ausgeführt): grep nach globalen Größen in Z. 13060–15500 (`tree gauge|truncation index|\Lambda|global|tau_u`). Treffer nur: τ_u|Λ| und c_u/|Λ| (13.20) — beides skalare Normierung (fällt in Q₄ exakt heraus, D141), Δ_u bleibt die verankerte Summe (13.16); Truncation-Index liest nur „prescribed path, coupling, incoming addresses“ (Z. 14740) und darf erhöht werden. Keine globale Größe in den Aktivitäten gefunden. Evidenz für (L*), kein Beweis (grep ≠ Durchsicht). Konfidenz (L*) 0.7 → 0.75. Rest: zeilenweise Prüfung von Lemma 13.5–13.7 (Connected expansion, Lokalisierung) und Fusion §13.3 auf Fensterlokalität.

## D145 — (L*) aus (13.5), Lemma 13.5 Schritt 1/6, (11.15) und (13.35): Kreuzvolumen-Vergleich (2026-12-12)
Gelesen: Lemma 13.5 Schritt 1, 5 (13.5), 6 (Z. 13598–13870); Lemma 11.14(v); (11.15) + Tabelle 6 (Z. 10795–10845); Z. 7585 (Periodisierungen); Owner-Hinweis Lemma 13.7 (Hilfstori, vierte Differenzen).
Vorhersage: (L*) folgt bei GLEICHEN Eingaben aus Lokalität der Bausteine; ungleiche Eingaben brauchen einen Trick, nicht eine neue Lipschitz-Schranke. Eingetroffen bis auf Rest (R-a).
Trennung (Owner-Einwand berücksichtigt): Gleichheit bei verschiedenen Eingangskopplungen wird NICHT behauptet. Zerlegung:
 (i) Gleichheit nur bei gleichen Eingaben: π F_q(ι_q g, x) = π F_p(ι_p g, x) für jeden Fensterkeim g und Kopplung x.
 (ii) Verschiedene Eingaben werden im EINEN Raum 𝒳_{m+1,p} verglichen: e_m = ‖πF_p(ι_pπA^p, x^p) − πF_p(ι_pπA^q, x^q)‖ ≤ 8g_* max(|Δx|, e_{m+1}) direkt aus (13.35) (volumengleichmäßig, Lemma 13.21) — keine neue Gronwall-/Lipschitz-Schranke. Voraussetzung: π F_p(A) = π F_p(ι_pπA) (Fensterausgabe hängt nur vom Fensterkeim ab, innerhalb EINES Torus) — derselbe Lokalitätsbeweis wie (i). ι_p = Fortsetzung durch 0 außerhalb des Fensters, Norm ≤ Original ⇒ im Definitionsbereich ‖A‖ ≤ 1.
Beweis (i), Baustein für Baustein:
 1. Faktoren: Funktionen der internen Links ihres Lesesupports (Def. 13.1/13.2, Z. 13138) — identisch unter zentriertem Lift.
 2. Gauß-/Haar-Gesetz: Kovarianz Γ = ½(P+P*) mit Spalten aus lokalen Lösungen von A_Y = D*D auf Fenstern Ω_i (Radius ~B), Mittel m_Y = −P*f_Y: endliche Reichweite, lokal konstruiert (11.15, Tab. 6) ⇒ Randverteilung auf nichtwickelnder Menge torusunabhängig. Lemma 11.14(v): disjunkte Lesesupporte faktorisieren ⇒ z_M hängt nur von der Randverteilung auf Z_M ab (Schritt 1).
 3. Cluster: φ^T in (13.5) hängt nur vom Überlappungsgraphen ab; Cluster mit nichtwickelnder Vereinigung im Fenster haben identische Indexmengen auf beiden Tori. Forced-Komponenten: exakte Überdeckungssumme, ebenso lokal.
 4. Lokalisierung (Lemma 13.7): Hilfstori Λ_i der Seite 2(w+i), unabhängig von L_p (Owner: betrifft Hilfstori, nicht die physikalischen Volumina — eben deshalb torusunabhängig).
 5. Subtraktion/Reset: verankert; q_f = 0 auf wickelnden Trägern; Δ_u-Differenz nur Fehlklasse ω_m (D144).
 6. Truncation-Index: gemeinsame Wahl (Maximum), zulässig (Z. 14748).
 7. Differenzen: Schritt-6-Teleskopierung ist nur für (ii) relevant und dort durch (13.35) ersetzt (Schritt-6-Konstante „may depend on the fixed volume“ — wird nicht benutzt).
Rest (OFFEN):
 (R-a) Block-/Alias-Kern (Z. 8124) und Pfadkerne sind Periodisierungen analytischer Kerne, NICHT endlicher Reichweite. Bilder n ≠ 0 sind nach Paley–Wiener ≤ C e^{−κ L_p D_m} (Standard, BEWIESEN für analytische Symbole im Streifen). Zu prüfen: ob die Lokalisierung sie wickelnden Trägern zuordnet (dann Fehlklasse, schon in ω_m) oder ob sie als Quelle W_m in die Fensterkeime eingehen. Im zweiten Fall: e_m ≤ 8g_*max(·) + W_m, Gesamtlücke ≤ (Σω_m + (16/15)Σ_i 4φ̄_i sup_{k>i}W_k)/(1−Φ) — weiterhin gleichmäßig in N und ≪ w_tun. Bedingung also nur: W_m ≤ C·e^{−κ L_p D_m} mit C volumengleichmäßig.
 (R-b) ι_p (Nullfortsetzung ganzer Translationsbahnen) erhält die Vervollständigungsbedingungen von 𝒳_{m,p} (lokale Auslöschungen, Zulässigkeit, Permutationen sind trägerweise) — plausibel, nicht Zeile für Zeile geprüft.
Urteil: (L*) BEDINGT auf (R-a)∧(R-b); Konfidenz 0.8. Mit D144: R2 gilt unter (R-a)∧(R-b) und O3-markiert. A, B OFFEN.
Nächste Probe: `sed -n 8110,8140p` und `grep -n 'alias' main.txt` — wie Lemma 13.7/§13.1 die Bilder des periodisierten Alias-Kerns lokalisiert.
D145-Nachtrag (Probe R-a ausgeführt): Alias-Kern T (Z. 8118ff.) erscheint nur in der linearen/Gauß-Analyse §10–11 (Z. 8191–8900), nicht im Schritt §13 (grep: kein „alias“ in Z. 12900–15600). In den Schritt gehen die Pfadarrays ein: Lemma 12.3 „independent of p and β“, Koeffizienten auf Pfaden in ℤ⁴ mit exponentieller Pfadnorm. Ein Pfadterm liest die Links entlang des Pfades ⇒ ein auf L_p wickelnder Pfad hat wickelnden Lesesupport ⇒ gehört zur Fehlklasse (bereits in ω_m bzw. Gewicht e^{−σ cov}), nicht zu Fensterkeimen. Damit (R-a) Fall 1 gestützt (Vermutung, Konf. 0.8): keine zusätzliche Quelle W_m. Offen bleibt die zeilenweise Bestätigung, dass §12-Aktionen als Pfadsummen auf dem Torus (nicht als periodisierte Kerne) ausgewertet werden.
Gesamt R2: bedingt auf (R-a′: Pfadsummen-Lesart) ∧ (R-b) ∧ O3-markiert. Konfidenz R2 (ohne markierte Korrelationen) 0.75. A, B OFFEN.

## D146 — Owner-O2 (gewichteter Kopplungsvergleich) geprüft; identisch mit D143/D144; O1 additiv (2026-12-12)
Owner-Rechnung Zeile für Zeile geprüft: V_N ≤ (1/16)max((10/17)U_N, V_N) ⇒ V_N ≤ (5/136)U_N ✓ (b_m wachsend, z+z' ≥ 17/10); |ΔD_m| ≤ (40/17)(φ̄_m/b_{m+1})U_N ✓; U_N ≤ |δ| + S U_N ✓ (I1, D144-2); |Δβ_N| ≥ (1−2S)/(1−S)|δ| ✓; Integralschranke S ≤ (5η_par/68)(β̄^{−171/160} + 160/(11d) β̄^{−11/160}) ✓.
Befund: S ≡ Φ aus D143/D144 (Φ = Σ 4φ̄_i/(1.7 b_{i+1}) = (40/17)Σ φ̄_i/b_{i+1}). Rust (scratch s_check.rs): η_par ≤ g_*/2 ⇒ S ≤ 9.470e−7 (= D143-Wert); selbst mit η_par = 1: S ≤ 2.42e−4. ⇒ S ≤ 1/4 gilt mit den FESTEN Konstanten (β̄ ≥ 2^224, κ_G ≥ 11/(12π²)), keine Vergrößerung von β̄ nötig. Faktor (1−2S)/(1−S) ≥ 0.999999 (Owner: ≥ 2/3, konservativ).
Owner-Präzisierung übernommen: (13.35) kontrahiert nur die Aktivitätskoordinate; die Kopplung läuft über die skalare Identität (so in D143/D144 bereits verwendet: Kopplung via I1, Aktivität via (13.35)).
O2: CONFIRMED relativ zu EXTERN-Lemmata 13.20/13.21/13.23, zwei unabhängige Herleitungen (Owner, D143) mit identischer Größe. W_{N,p} ≥ 0.999998·w_tun (Owner-Form: ≥ b_min/96). Konfidenz 0.9.
O1 additiv (Owner-Vorgabe; D144/D145 waren bereits additiv, hier explizit): Fensterkeimabstand e_m (UNGEWICHTET, sonst multipliziert b_m eine additive Quelle): e_m ≤ 8g_*max(|Δ𝔵_{m+1}|, e_{m+1}) + W_m; ⇒ max(|Δ𝔵_{i+1}|, e_{i+1}) ≤ (10/17)U/b_{i+1} + Ŵ_i, Ŵ_i ≤ (16/15)sup_{k>i}W_k.
 |ΔD_i| ≤ (40/17)(φ̄_i/b_{i+1})U + 4φ̄_iŴ_i + ω_i ⇒ U^{pq} ≤ [Σ_i ω_i + 4Σ_i φ̄_iŴ_i]/(1−S).
 Kopplungsdiskrepanz NICHT mit Wickelunterdrückung multipliziert; Quellen nur additiv (ω_i: Fehlklasse in Δ; W_m: Fensterquelle, nach D145-Nachtrag vermutlich 0).
Probe (R-a′): Pfadaktion (5.10) = Σ_{x,𝔭} lokaler Terme (clip, Zeilen |L^path(U,x)|², invariante Multilinearformen mit Health-Indikator des Footprints); lange Pfade werden in Lemma 13.8 separat gebucht („long paths together by ε^pre/16“, Z. 14735). Ob wickelnde lange Pfade wickelnden Trägern zugeordnet werden: nicht explizit gefunden. Zeilen |L^path|² mit unendlicher Pfadsumme sind nicht trägerlokal ⇒ (R-a′) bleibt echte Prüfpflicht; Fallback: W_m ≤ C A^path e^{−w L_p D_m} (exp. Pfadnorm, Lemma 12.3) additiv — reicht, wenn C·Σ φ̄_i sup W ≪ w_tun (trivial bei w_tun ≥ 2^211, sofern C volumengleichmäßig).
Stand R2: O2 erledigt; O1 bedingt auf (R-a′ oder Fallback mit volumengleichmäßigem C) ∧ (R-b); O3 markierte Korrelationen OFFEN. A, B OFFEN.

## D147 — Kreuzvolumen-Abbildungsvergleich: Fensterkeimraum, Defekte E und F, Stabilität (2026-12-12)
Gelesen: Lemma 13.7 (Z. 14410ff., „Finite-period localization“), 13.22 (Z. 16786ff.), 14.31 (Z. 21669), 14.32 (Z. 21828), Table-3-Mindestperiode (Z. 5866–5880, v_j^per, h_j^per ≥ 1, „postponing stage entry achieves“).
Owner-Stabilität geprüft: V ≤ 5U/136 + 16F/15; U ≤ (17/10)S·max(10U/17,V) + E ⇒ U ≤ (E + (272/150)S F)/(1−S) = (4/3)E + (136/225)F bei S = 1/4 ✓. Rust (scratch stab.rs, Worst-Case-Fixpunkt): Schranke gilt, scharf in E. O2 und Summierbarkeit nicht wieder geöffnet.
1. Kompatible Koordinaten (ersetzt D145-(ii)/(R-b)): G_m := Keime auf verankerten, auf L_p nichtwickelnden Trägern (Fenster), über zentrierten Lift identisch für p und q; Seminorm = (13.25) auf G_m eingeschränkt. Fenster translations- und permutationsinvariant ⇒ Nullfortsetzung ι erfüllt die trägerweisen Bedingungen von 𝒳_{m,p} (lokale Auslöschungen, Zulässigkeit, Permutationen) — (R-b) erledigt (Lesart: Bedingungen trägerweise linear).
   Fensterkontraktion: π C_k(A_1,…) = π C_k(ιπA_1,…) (Lokalität, s. 2) und ‖ι‖, ‖π‖ ≤ 1 ⇒ Grad-k-Koeffizienten der Fensterabbildungen haben Norm ≤ g_* bzw. φ̄_m ⇒ (13.35) gilt auf G_m mit denselben Konstanten. Die p-Dynamik ist auf G_m abgeschlossen (D^p liest nur nichtwickelnde Träger, q_f = 0 sonst).
2. Defekte (Abbildungsvergleich π∘F_q vs π∘F_p auf gleichen Keimen):
   Null-Defekt-Bausteine: Faktoren lesen interne Links (Def. 13.1/13.2); Gauß-Gesetz endlicher Reichweite, lokal (11.15) + Faktorisierung (Lemma 11.14(v)); Polymergewichte z_M und φ^T (13.5) lokal; Lemma 13.7: G_x lokal auf N_w̄(x) (Hilfstori, L_p-unabhängig), L_x liest N_{2w̄}(x), c|Λ| = skalare Normierung (fällt heraus), f^tail Polymerterme mit Trägern (gemeinsamer Truncation-Index); Lemma 13.8 (13.10–13.12) verankert.
   Einzige Defektquelle in Aktivitäten: Pfadterme der Aktion (5.10), deren Zeilen |L^path|² Pfadsummen enthalten. Arrays p-unabhängig (Lemma 12.3), auf dem Torus projiziert; Unterschied nur bei Pfaden der Länge ≳ L_pD_m/2, gewichtet mit Pfadnorm bei w'_J > w_J (Lemma 12.3/13.22: gleichmäßig bei strikt größerem Exponenten). ⇒ ‖f_m‖_G ≤ C_J e^{−c_J L_p D_m}, c_J ∝ (w'_J − w_J), C_J ∝ A^path_J (Stufendaten, volumen- und N-unabhängig). Lemma 13.22 liefert die Vorlage (Vergleich N vs N' bei festem p, Reihenfolge: Zeilen, dann Kerne, Gewichte per dominierter Konvergenz); hier mit Differenz- statt Konvergenzaussage.
   Skalardefekt: r_m = Fehlklasse in Δ (D144: ≤ β̂_m^{−1/10}e^{−3R_m}/64) + Pfadanteil ≤ C'_J e^{−c_J L_pD_m}.
   ⇒ E ≤ Σ_m [β̂_m^{−1/10}e^{−3R_m}/64 + C'_{J_m}e^{−c_{J_m}L_pD_m}], F ≤ sup_m b_m C_{J_m} e^{−c_{J_m}L_pD_m}.
3. Überlappung: U ≤ (4/3)E + (136/225)F < W_p + W_q ≥ b_min/48 genügt. E ≪ 1 ≪ b_min. F/b_min ≤ sup_m (b_m/b_min)C_J e^{−c_J L_pD_m}; b_m/b_min ≤ β̂_m ≤ e^{√B_m} (B_m = ⌈(ln β̂_m)²⌉).
   Bedingung (P): sup_m e^{√B_m} C_{J_m} e^{−c_{J_m}L_pD_m} ≤ 1/40. Mit Mindestperiode L_pD_m ≥ v_J(1+2B_m)^{h_J}, h_J ≥ 1: hinreichend v_J ≥ (1 + ln(40 C_J))/c_J. Zulässig: v_j^per hängt nur von Stufendaten ab und ist per „postponing stage entry“ vergrößerbar (Table 3).
   ⇒ Unter (P): gemeinsame nackte Kopplung für jedes N (Zwischenwertsatz, O2), Endpunkte in 𝔍, |s_q − s_p| ≤ (4/3)E + (136/225)F)/(0.999998 w_tun).
4. O3 (Owner): Lemma 13.24 deckt konvergente verstellte Endpunkte; Lemma 14.31 stützt sich auf 13.24 (gelesen), 14.32 mit F_0 von Basisstufe k_0 — Übertragung auf konvergente reelle Endpunktfolgen bei festem kubischem Volumen: plausibel, EXTERN (Owner-Prüfung), von mir nur auf Aussageebene gelesen.
Status: R2 BEDINGT auf (P′) = Pfaddefekt-Schranke ‖f_m‖_G ≤ C_J e^{−c_J L_pD_m} (aus Lemma 12.3-Pfadnorm, Ableitung skizziert, nicht zeilenweise) ∧ Zulässigkeit der vergrößerten v_j^per ∧ Manuskript-Lemmata (EXTERN). Konfidenz R2: 0.8. Kein Satz BEWIESEN im Sinne unabhängiger Prüfung (Manuskript EXTERN). A, B OFFEN.
Nächste Probe: Zeilen |L^path(U,x)|² — Pfadsumme auf dem Torus: `grep -n 'mathcal{L}_{\\mathfrak{p}}^{\\text{path}}' main.txt | head` und Definition 12.1 lesen; Ziel: c_J, C_J explizit.
D147-Nachtrag (Probe ausgeführt, Z. 3360–3375, 13320–13335): Zeilen ½|L^path_𝔭|² werden in die Produkte ½ r_𝔭i r_𝔭k⟨F_𝔭i, F_𝔭k⟩ entwickelt = abzählbare Familie lokaler Energieterme λ mit eigenen Adressen; F_𝔭i = Krümmung, transportiert längs eines FESTEN ENDLICHEN Pfades. ⇒ Jeder Pfadterm hat endlichen Footprint; auf L_p wickelnde Footprints liegen außerhalb G_m (Fehlklasse), nichtwickelnde sind auf p und q identisch (r p-unabhängig). KORREKTUR zu D147-2: Pfaddefekt in G_m ist exakt 0, nicht C_J e^{−c_J L_pD_m}; Bedingung (P) entfällt.
Neue einzige globale Lesestelle: Relaxierter Schwellentest χ^rel_{m,x} (5.9): sup_y ch(U_{y;ab}) ≤ t_m e^{dist(x,y)/R^rel}. Da ch ≤ 2, ist er für dist(x,y) > R^rel ln(2/t_m) automatisch erfüllt ⇒ Leseradius R^rel ln(2/t_m) ≲ R^rel(½ln β̂_m) ≤ R^rel√B_m. Bedingung (P″): R^rel ln(2/t_m) < L_pD_m/20 — durch Mindestperiode L_pD_m ≥ v_J(1+2B_m)^{h_J} bei v_J ≥ 20R^rel erfüllt (zulässig wie oben; ob schon durch die gedruckten v_j^per gedeckt: nicht geprüft).
⇒ F = 0, E ≤ Σ_m β̂_m^{−1/10}e^{−3R_m}/64 (D144-Rust: ≤ 1.4e−10 bei R_m ≥ 3^m) ⇒ U ≤ (4/3)E ≪ b_min/48. Gemeinsame nackte Kopplung für jedes N, gleichmäßig.
Status R2 (aktualisiert): BEDINGT auf (P″) ∧ Lokalitätslesart der Bausteine (D145/D147, Text gestützt, nicht unabhängig formal geprüft) ∧ EXTERN-Lemmata ∧ O3-Übertragung (14.31/14.32, Owner). Konfidenz 0.8. A, B OFFEN.

## D148 — R2 konsolidiert: Kopplungskompatibilität über das Volumenpaar (L_p, 2L_p) (2026-12-12)
Credit: additive Vergleichsstrategie (Defekte statt Multiplikation mit Wickelunterdrückung) und Teleskopierungs-Anstoß: Meta-Modell (via Owner); gewichtete O2-/Stabilitätskonstanten: Owner; D143–D147: Claude.
Vorhersage: Mit F = 0 (D147-Nachtrag) und σ_j = 100 bleibt nur E; Überlappung mit astronomischer Marge. Eingetroffen.
Satz R2 (BEDINGT — einzige Annahme: Manuskript-Lemmata 12.3, 13.5, 13.7, 13.8, 13.14, 13.20–13.24, 14.4 und Def. 13.1/13.2, (11.15), (13.14)–(13.16), (13.34)–(13.35) korrekt; EXTERN, nicht unabhängig geprüft):
 Für jedes zulässige Paar L_q = 2L_p und jedes N gibt es s_q(N) ∈ 𝔍-Parameter mit |s_q(N)| ≤ 5.3·10^{−79} und β_{N,q}(s_q(N)) = β_{N,p}(0) exakt.
Beweis:
 (1) Kompatible Koordinaten G_m (D147-1): Keime auf verankerten, auf L_p nichtwickelnden Trägern; ι/π mit Norm ≤ 1; (13.35) gilt auf G_m mit denselben Konstanten (Grad-k-Koeffizienten πC_k(ι·,…,ι·)).
 (2) Abbildungsdefekte auf G_m, komponentenweise (keine Gleichheit „aus Lokalität allein“; je Baustein Textbeleg):
   Wilson-Initialisierung F^W_N: Plakettensumme, Footprint = Plakette ⇒ f_N = 0.
   Faktoren lesen interne Links (Def. 13.1/13.2, Z. 13138); Gauß-Referenzgesetz: Γ = ½(P+P*) endlicher Reichweite aus lokalen Lösungen auf Ω_i, Mittel −P*f_Y (11.15, Tab. 6); Faktorisierung disjunkter Lesesupporte (Lemma 11.14(v)) ⇒ z_M torusunabhängig; φ^T (13.5) nur Überlappungsgraph; Lemma 13.5 Schritt 5 Forced-Abtrennung lokal; Lemma 13.7: G_x lokal auf N_w̄(x) (Hilfstori 2(w+i), L_p-unabhängig), L_x liest N_{2w̄}(x), c|Λ| skalare Normierung; Lemma 13.8 verankert; Truncation-Index gemeinsam (Z. 14748); Pfadterme = Produkte endlicher Transporte r_𝔭i r_𝔭k⟨F,F⟩ mit p-unabhängigen Arrays (Z. 13320, Lemma 12.3) — Kerne W_0, T gehen nur über diese Arrays ein (Lemma 13.22-Beweis); relaxierter Test (5.9) liest Radius ≤ R^rel_J ln(2/t_m) ≤ R^rel_J √B_m.
   Leseradien < L_pD_m/20 sichergestellt durch Mindestperiode mit v_j^per ≥ max(gedruckt, 10R^rel_j, 20w̄_j, …) — zulässig: v_j^per hängt nur von Stufendaten ab, „postponing stage entry achieves“ (Table 3). (P″) damit durch Wahl erledigt, keine Annahme.
   ⇒ F = sup b_m‖f_m‖ = 0.
   Skalardefekt r_m: nur Fehlklasse in (13.16) (auf L_q nichtwickelnd, auf L_p wickelnd ⇒ q_f = 0): |r_m| ≤ (ε^pre_m/t_m²)e^{−(σ+3)R_m} ≤ β̂_m^{−1/10}e^{−103R_m}/64, σ_j = 100 (Z. 5781), R_m ≥ L_pD_m/(10(2B_m+1)) (dist ≤ (2B+1)cov, Z. 3552).
 (3) E = Σ|r_m| ≤ 8.6·10^{−16} (Rust, konservativ mit Exponent 3 statt 103, minimale Periode L_pD_0 = 100(B_0+1), D_m ≥ 3^m; gleichmäßig in N, p).
 (4) U ≤ (4/3)E + (136/225)F ≤ 1.2·10^{−15} < b_min/48 = 4.4·10^{63}.
 (5) Überlappung: β_{N,q}(0) ∈ β_{N,p}(0) ± U; Bild von β_{N,q} ⊇ β_{N,q}(0) ± b_min/96 (O2) ⇒ Zwischenwertsatz + Monotonie ⇒ eindeutiges s_q(N), |s_q| ≤ U/(b_min/96).
 (6) Endpunkte: s_q(N) ∈ [−ε, ε] kompakt ⇒ konvergente Teilfolge; Lemma 13.24 (Kopplungen, Aktivitäten), 14.31/14.32 (markierte Größen, Owner-Übertragung auf konvergente reelle Endpunktfolgen) anwendbar. Für A genügt eine Folge (Teilfolge) mit n(a)a → ℓ*.
 Zulässiges Verdopplungspaar: Familie L_k ∈ {4·(2k)!·M, 8·(2k)!·M} (M groß für Mindestperiode): streng wachsend (8(2k)! < 4(2k+2)!), 4 | L, jede Zahl teilt unendlich viele; Manuskript stellt an L_p nur untere Schranken (grep). 
Rust: solver/ym_d148_r2_close.rs (sha256 5a1d9f9cc0cbefcb…), Asserts ok; Negativkontrolle ohne Wickelfaktor wächst ~N.
Urteil: R2 CONFIRMED relativ zum Manuskript (Status BEDINGT nur auf EXTERN-Lemmata; keine offene eigene Annahme). Konfidenz 0.85 (Residuum: textlich gelesene Lokalität der Bausteine, Flag_m-Lokalität nur auf Aussageebene). Eine unbedingte Aussage im Sinne unabhängiger Prüfung ist ohne formale Prüfung des Manuskripts nicht möglich — das ist keine neue Verpflichtung, sondern der EXTERN-Status.

## D149 — R1 (Konvergenz von Q₄ bei gemeinsamer Kopplung) und R3 (IR-Kern) nach R2 (2026-12-12)
Gelesen: Z. 3270–3306 (Blockschritt als Markov-Kern, ∫B f = ∫f; Dichte = Kopplung + akkumulierter Skalar + lokale Korrekturen + Large-Field; Flags = Plaketten-Chord > t_m, lokal), Z. 13222–13229.
Vorhersage: UV-Anteil von D₄ kontrollierbar mit derselben Maschinerie; der gesamte Inhalt von A landet im Stufe-0-Integral; im Regime des Manuskripts (β̄ ≥ 2^224 bei a_0) ist D₄ groß. Eingetroffen (bedingt).
1. Exakte Zerlegung (BEWIESEN aus Markov-Kern-Identität, Z. 3270ff.): Z_{N,p} = ∫ H_{0,p}; H_0 = e^{Σ_m sc_m}·ĥ_0 mit akkumuliertem Skalar sc_m (Stufe m+1→m) und flach normierter Stufe-0-Dichte ĥ_0. Bei exakt gemeinsamer nackter Kopplung (D148):
   D₄ = Σ_{m<N} Δ_m + D₄^{(0)}, Δ_m := 16 sc^p_m − sc^q_m, D₄^{(0)} := 16 log∫ĥ^p_0 − log∫ĥ^q_0.
2. Fein→grob-Stabilität bei gemeinsamer nackter Kopplung (neu, BEDINGT wie D148): Δβ_N = 0, f_N = 0 (gleiche Wilson-Daten); Δβ_m = Σ_{i≥m}ΔD_i; Aktivitäten fließen fein→grob ⇒ u_{≥m} := max_{k≥m}|Δβ_k| ≤ (4/3)Σ_{i≥m}|r_i| ≲ β̂_m^{−1/10}e^{−103R_m}/48, e_m ≤ u_{>m}/(1.7b_{m+1}). Abweichungen klingen zu feinen Stufen superexponentiell ab (R_m ~ L_pD_m/B_m). (Nebenbefund: liefert eine zweite Überlappungsherleitung ohne O2 — Endpunktabstand ≤ u_{≥0}.)
3. R1-UV: Δ_m = |Λ^q_m|(ν^p_m − ν^q_m) + (Wickelcluster-Vakuumanteile), ν = lokale Pro-Platz-Dichte (Cluster bei U = 1, verankert; Lemma 13.7: c|Λ| lokal aus Hilfstori). ⇒ |Δ_m| ≤ C_J (2L_pD_m)^4 [e^{−ηR_m} + Lip_ν u_{≥m}], η = Anhangsexponent aus (13.5)-Hypothese. Summierbar gleichmäßig in N (exponentiell in L_pD_m/B_m schlägt Polynom (L_pD_m)^4). Für festes m: Δ_m(N) konvergiert, wenn die Historie konvergiert (Lemma 13.24) und sc_m stetig ist (Lemma 13.8 „continuous scalar τ_u“, Lemma 13.5 Schritt 6) — die N-Abhängigkeit über α_{N,m}, Pfadarrays ist p-unabhängig und kürzt sich in Δ_m. D₄^{(0)}: endlichdimensionales Integral auf Λ_{L_pD_0}, stetig in (𝔵_0, A_0) ⇒ konvergiert mit Lemma 13.24.
   ⇒ R1 (BEDINGT): lim_N D₄ existiert längs der Teilfolge aus D148(6). Annahmen: (R1-a) Pro-Platz-Zerlegung des Skalarinkrements wie oben (Cluster-Lesart von τ_u, nicht als Lemma im Text; Prop. 5.7 schließt nur Konvergenz einzelner Normierungen aus, nicht diese Differenz); (R1-b) Lemma-13.22-Argument (dominierte Konvergenz verbundener Gewichte) auch für τ_u bei festem m. Konfidenz 0.65.
4. R3 — präziser Kern, KEIN Fortschritt auf A:
   lim D₄ = lim D₄^{(0)} + O(Σ_m (2L_pD_m)^4 e^{−ηR_m}). Der Inhalt von A ist vollständig das Stufe-0-Verhältnis: Gittereichtheorie (Wilson + kleine Aktivitäten) auf Tori L_pD_0 und 2L_pD_0 bei Kopplung β̄ ≥ 2^224.
   Gegenbeispiel-Regime (BEDINGT auf Satz 231-Übertrag auf die Stufe-0-Wirkung): für festes L_p mit physikalischer Box ℓ*Λ ≪ 1 (die Referenzskala a_0 liegt wegen asymptotischer Freiheit bei Λa_0 ~ e^{−β̄/(2b_0)}, astronomisch klein) gilt D₄^{(0)} ≈ (45/2) ln β̄ ≈ 3.5·10³ ≫ ln(450/449) ⇒ A scheitert dort (konsistent mit D141-Kleinbox-Gegenbeispiel).
   A braucht ℓ*√σ ≳ 3.3 (D141-Modell) ⇒ L_p ~ e^{β̄/(2b_0)}: dann ist das Stufe-0-Integral eine schwach gekoppelte Gittertheorie auf exponentiell großem Gitter, die durch den Crossover zum Confinement läuft. Das Manuskript liefert dafür keine Kontrolle (Z. 13229 „No volume-independent bound on the full density“; Konstruktion endet bei Stufe 0). R3 = das IR-Problem selbst. Status OFFEN, unverändert.
5. B: Thm 5.9 (EXTERN) gibt Momentkonvergenz bei festem Torus; OS-Axiome im unendlichen Volumen, Nichttrivialität: OFFEN.
Urteil: R2 CONFIRMED rel. EXTERN (D148). R1 BEDINGT (0.65). R3 OFFEN, präzise lokalisiert, kein Fortschritt. A, B OFFEN.
Nächste Probe (R1-a): `grep -n 'tau_u' main.txt` in Z. 13500–15500 — Definition von τ_u als Clustersumme bei U = 1 prüfen.
D149-Nachtrag (Probe R1-a): Lemma 13.5(a) (Z. 13526ff.): die verbundene lokale Entwicklung erzeugt H_u = exp{τ_u^old|Λ| − β'K − 𝓛 − αQ − Σ_a h f_a^0}; Lemma 13.8: Skalaränderung τ^old − F_0(1) (Z. 14758), Lemma 13.7: c|Λ| aus Hilfstori (lokal). ⇒ Skalarinkrement = |Λ|·(Platzdichte aus verankerten Vakuum-Clustern) + Wickelcluster; Lesart (R1-a) textgestützt, Konfidenz R1 0.65 → 0.7. τ_u ist laut Lemma 13.8 stetig in u; (R1-b) Cutoff-Stetigkeit von τ bei festem m bleibt zu zeigen (Lemma 13.22 nennt nur F, D).

## D150 — Owner-Prüfung D144/D148 eingearbeitet: Periodisierungsschranke, schärfere Stabilität, Zertifizierung zurückgenommen (2026-12-12)
Keine weiteren Meta-Aufträge (Owner).
1. Periodisierung (Owner) geprüft ✓: Σ_x e^{c|x|∞}|k(x)| ≤ M ⇒ für |x|∞ ≤ n/4: |k_n(x) − k(x)| ≤ Σ_{j≠0}|k(x+nj)| ≤ M e^{−3cn/4} (|x+nj|∞ ≥ 3n/4), also |k_n − k_{2n}| ≤ 2M e^{−3cn/4}. Gilt für die freien Kerne aus Lemma 11.5. Bedingung |x|∞ ≤ n/4 = Fensterbedingung (10·dist < n ist strenger) ✓.
2. Stabilität (Owner) geprüft ✓: V ≤ max{10U/17, 16F/15} (Fall V ≥ 10U/17 ⇒ V ≤ V/16 + F); damit U ≤ max{(4/3)E, E + (34/75)F}. Scharf: die Worst-Case-Fixpunkte aus stab.rs (E=0,F=1: U*=0.4533 = 34/75; E=1,F=1: U*=1.4533 = E+34F/75) erreichen die neue Schranke genau. Ersetzt (4/3)E + (136/225)F.
3. Endpunkt (Owner-Korrektur): laut (13.33) ist δ = β'_0 − β_0, der gemeinsame renormierte Endpunkt ist die Stufe-0-Kopplung β_0 = β̄ + w_tun s; nackt ist β_N. Notation in D144-4/D148: „β_{N,p}(0)“ heißt nackte Kopplung bei s = 0 (Lemma 14.4), Vergleich bei gemeinsamem β_0. D149-2 vergleicht dagegen bewusst bei gemeinsamem β_N (fein→grob) — getrennte Aussage. Falls der Owner eine andere Stelle meint: dort korrigieren.
4. Zertifizierung D148 ZURÜCKGENOMMEN: ~~R2 CONFIRMED relativ zum Manuskript~~ → BEDINGT auf
   (NL) Volumengleichheit (bzw. additive Defektschranke) der nichtlinearen Integrations- und Large-Field-Beiträge auf Fensterkeimen. Owner richtig: Lemma 13.5 Schritt 6 vergleicht nur bei festem Volumen; meine F = 0-Aussage für diese Teile stützt sich auf Lokalitätslesart (Prädiktor (5.5): argmin über endliche Blockmittel, endliche Reichweite; Large-Field-Komponenten = Zusammenhangskomponenten lokaler Tests, Schritt 3; Forced-Exact-Cover), nicht auf ein Lemma.
   Kontrolliert sind: Pfadkoeffizienten (Lemma 12.3, volumen- und kopplungsunabhängig), freie Kerne (1.), Stabilität (2.), O2, Skalardefekt E (Fehlklasse).
   Rest für F: (NL-a) Gauß-Integration mit Mittel/Präzision aus Fensterinversen (Lemma 11.13) und Large-Field-Komponenten (Lemma 11.12/11.14) auf Fensterkeimen: Volumendefekt additiv ≤ C_J e^{−c_J L_pD_m}; (NL-b) Fusion §13.3 und Forced-Summen. Mit 2. genügt jede Schranke F ≤ b_min/50 (dann U ≤ E + 34F/75 < b_min/48).
5. D149 (R1, R3) unverändert gültig in ihrer Abhängigkeit von R2; R1 erbt (NL).
Urteil: R2 BEDINGT auf (NL), Konfidenz 0.8. A, B OFFEN.

## D151 — Owner-NL-b (Fusionsreserve) und NL-a (Gauß-Vergleich) geprüft; Sektorzuordnung am Text (2026-12-12)
1. NL-b (Owner) geprüft: Halbierung der Support-Reserve (Eingang bei σ+1, Baumsumme bei σ+1/2 mit (2B_m+1)^4γ_m ≤ ½) ⇒ große Fusionsträger cov ≥ R_m: Σ e^{σ cov}v_P ≤ e^{−κ_fus}γ_m e^{−R_m/2}; Fusionsausgabe ≤ ε^for/1024 (Lemma 13.20-Beweis, gelesen) ⇒ ‖A^{forced,tail}_m‖ ≤ e^{−R_m/2}/1024. Logik ✓; Lemma 13.4 (Baumsumme) selbst nicht nachgelesen (EXTERN). Gewichtete Marge, Rust (scratch nlb.rs): sup_m (b_m/b_min)e^{−R_m/2}/512 ≤ 1.6e−4 ≤ 1/50 ✓ (b_m/b_min = (β̂_m/β̄)^{31/32} ≈ 1, R_m ≥ 5 bei Minimalperiode).
2. NL-a (Owner) geprüft ✓: d/dt∫G dν_t = ∫G ∂_t log ρ_t dν_t ≤ ‖G‖_{L²(ν_t)}·I_t^{1/2}, Fisher-Information längs linearer Interpolation I_t = Δμᵀ Γ_t^{−1}Δμ + ½tr(Γ_t^{−1}ΔΓΓ_t^{−1}ΔΓ) ≤ |Δμ|²/c + ‖ΔΓ‖_F²/(2c²) (Γ_t ⪰ c I, konvex). Nur Messbarkeit + L²-Majorante von G nötig. Resolvente: ‖A_p^{−1} − A_q^{−1}‖ ≤ c_A^{−2}‖A_p − A_q‖ ✓ (gleicher Raum).
3. Sektorzuordnung (Owner-Rest) am Text, Z. 10218–10300, 10725–10795:
   Allokationssektor = ausgewählte Tests in A^{[5B]}, deren Zuordnung zu Zusammenhangskomponenten ihrer Nachbarschaften, Blockbaum, Frame-/Prädiktor-Tags; lokale Energie 𝓔_A über Anker in A^{[2B]}. Eichung: gewurzelter BLOCK-Baum (pro Block, lokal). Aktive Koordinaten: freie Kantenlogarithmen außerhalb der Radius-10B-Nachbarschaften. Stencils „fixed in advance, do not depend on configuration“, Radius R_*+5+r_pred. Fenster Ω^sec (Schwelle B/20), Ω^loc (Schwelle B). Lemma 11.12: κ und Schwelle „uniform in the period and the sector“, n_tor ≥ 100(B+1).
   ⇒ Für Sektoren, deren Selektion samt 10B-Nachbarschaft und Stencils in einer auf L_p nichtwickelnden Menge liegt, ist die Zuordnung p ↔ q der zentrierte Lift: Tests, Komponenten (Zusammenhang lokal), Blockbäume, Tags, D, b_Y, A_Y = D*D, f_Y = D*b_Y, Ω, Γ = ½(P+P*) (lokale Lösungen), m_Y = −P*f_Y identisch ⇒ Δμ = ΔΓ = 0 ⇒ NL-a-Schranke gibt Differenz 0 für diese Sektoren. Sektoren mit wickelnder Selektion gehören zu Trägern außerhalb G_m (Fehlklasse / NL-b-Tail).
   Rest (präzise, OFFEN): die „Determinanten- und Gauß-Dichte-Korrekturfaktoren“ vor Lemma 11.14 und der exakte Gauß-Variablenwechsel im Sektorintegral benutzen A_Y^{−1} („coercive with exponential decay; inverse not finite range“, Tab. 6) — global auf dem Torus. Weg: geometrische Resolventenidentität + Combes–Thomas (A_Y ⪰ c_A, D endlicher Reichweite r_D): ‖1_W(A_{Y,p}^{−1} − A_{Y,q}^{−1})1_W‖ ≤ C e^{−μ_J(L_pD_m/4 − diam W)}, μ_J ~ c_A/(r_D²‖A‖) (Standard, für endliche Reichweite BEWIESEN-Standard; Anwendung hier nicht ausgeführt). Mit 2. ⇒ additiver F-Beitrag ≤ C' e^{−μ_J L_pD_m/8}; Marge b_min/50 durch Mindestperiode (v_j^per ≥ c/μ_J, zulässig) erreichbar.
4. Stand R2: BEDINGT auf (NL-a′) = Ausführung von 3.-Rest für Determinanten-/Dichtekorrekturen + Lemma 13.4 (EXTERN). Fusions-Tail (NL-b) und lokale Gauß-Integrale (NL-a, finite-range-Teil) erledigt. Konfidenz 0.8. D148 nicht rezertifiziert. A, B OFFEN.
Nächste Probe: Korrekturfaktoren vor Lemma 11.14: `sed -n 11360,11386p main.txt` — enthalten sie A_Y^{−1} global oder nur Fensterinverse?
D151-Nachtrag (Probe ausgeführt, Z. 11300–11360): Der Korrekturfaktor ist ℛ_I(V,z) = |det D_z z_{V,I}|·(det Γ_I(V))^{−1/2}e^{−½zᵀΓ_I(V)^{−1}z} / (dieselbe Größe bei V_0), mit z_V = g^{−1}(u_V − m_Y(V)). Er liest nur die Vereinigung I der Lesesupporte; Γ_I = Einschränkung der komprimierten Kovarianz Γ = ½(P+P*) (lokale Fensterlösungen, endliche Reichweite), m_Y = −P*f_Y lokal; Forced-Aktivitäten werden nicht differenziert (konstant auf geschützten Links). Kein globales A_Y^{−1} in ℛ_I. ⇒ Für Fenstersektoren Δμ = ΔΓ_I = 0, det-Faktoren identisch; NL-a-Schranke gibt 0. Der Combes–Thomas-Weg aus D151-3 wird nur gebraucht, falls an anderer Stelle das exakte A_Y^{−1} eingeht (in Z. 10725–11360 nicht gefunden; Tab. 6: exakte Inverse nur als Vergleichsobjekt für m_Y, „approximates the minimizer“).
Stand R2: alle (NL)-Bestandteile am Text auf Lokalität bzw. exponentielle Tail-Schranken zurückgeführt; verbleibend nur EXTERN-Status (Manuskript-Lemmata, u. a. 13.4, 11.12–11.14) und textliche (nicht formale) Prüfung der Lokalität. Keine offene mathematische Teilbehauptung mehr in meiner Kette identifiziert. Zertifizierung bleibt beim Owner. Konfidenz 0.85. A, B OFFEN.

## D152 — Reset-induzierter Aktivitätsdefekt (Owner) geprüft; Schwellen/Majoranten periodenunabhängig (2026-12-12)
Keine Meta-Aufträge.
1. Lemma 13.12-Beweis gelesen (Z. 15270–15300): Eintrittsschwelle bis m_j ≤ log 2 ⇒ |e^{ℓ_a} − 1| ≤ 2|ℓ_a|, e^{sup|ℓ|} ≤ 2 ✓; (2B+1)^4γ ≤ ½ mit γ = e^{−κ_fus} + 2m_j ✓; (1+B)^4 m_j → 0 ✓.
2. Owner-Rechnung geprüft: ℓ_λ affin in Δ (aus Z. 15360: (α+Δ)L_λ + Δh(L^cl − L^raw) − ℓ_λ = αhL^raw + Δh_{o}L^cl) ⇒ ‖e^{ℓ^p} − e^{ℓ^q}‖ ≤ 2|∂_Δℓ|·D^reset ✓; Fusion: Teleskopierung Faktor n ≤ 2^n, durch verdoppelte Majoranten absorbiert ✓ (Standard); ‖A^{reset,p} − A^{reset,q}‖ ≤ D^reset/(1024h_m); D^wrap ≤ 2h_m e^{−(σ+3)R_m} (Faktor 2 konservativ, nur q hat Fehlklasse) ⇒ ‖f^{reset,wrap}_m‖ ≤ e^{−(σ+3)R_m}/512 ✓.
   KORREKTUR zu D148: F war nicht 0 — der Reset-Unterschied der Fehlklasse wirkt über ℓ_λ auch auf die Aktivitäten. Neuer additiver Term F_reset ≤ (1/512)sup_m b_m e^{−103R_m}; relativ F_reset/b_min ≤ e^{−515}/512 (b_m/b_min ≈ 1, R_m ≥ 5). Stabilität U ≤ max{4E/3, E + 34F/75} nimmt ihn auf; Marge b_min/48 unberührt.
3. Owner-Rest „kompatible Majoranten der abgeschnittenen vorbereitenden Familien in beiden Volumina“ am Text:
   - Z. 14736: „This fixes a coupling threshold independent of the period.“ (Lemma 13.8)
   - Lemma 13.12: alle Schwellenbedingungen (m_j ≤ log 2, (2B+1)^4γ ≤ ½, γ ≤ 1, …) enthalten nur Stufen-/Level-Größen (B_m, t_m, ε^pre_m, α, κ_fus), keine Periode.
   - Lemma 13.19-Ende: „All bounds were taken before the period was counted, so they are uniform in the period.“
   - Truncation-Index: hängt nur von Adresslisten ab, Vergrößern erhält die Schwanzschranke (Z. 14740–14748) ⇒ gemeinsamer Index max(p,q) zulässig.
   - Majoranten (13.11)/(13.12): verankerte sup_x-Summen mit Schranken ε^pre_m, e^{−κ(M^cut)^2} — periodenfrei.
   ⇒ Beide Volumina mit denselben Schwellen, demselben Truncation-Index und denselben Majorantenschranken konstruierbar (Lesart; die Konstruktion wählt Schwellen einmal, vor der Periode).
   Nebenbefund: relaxierter Test — entfernte Fehltests werden durch Pfadzerfall bezahlt (R^rel w^path ≥ 12, Z. 15272); konsistent mit (P″).
Stand R2: alle bisher benannten Defektquellen (E: Fehlklasse; F: Fusions-Tail, Reset-Wickel, freie Kerne/Periodisierung als Rückfall, Sektordaten lokal) mit expliziten, cutoff-gleichmäßigen Schranken weit unter der Marge. Offen nur: EXTERN-Status (Lemmata 13.4, 13.11, 11.12–11.14 u. a.) und die textliche statt formale Lokalitätsprüfung. Zertifizierung beim Owner. Konfidenz 0.85. A, B OFFEN; R3 = IR-Kern (D149).

## D153 — Statusneuordnung (Owner): Konstruktion (B) vs. Masselücke (A); Prüfung am Manuskript (2026-12-12)
Owner-Zuordnung am Text geprüft (lokale Kopie, gelesen):
- Thm 5.9 (Kontinuumslimes, fester Torus), Thm 6.1 (IV, Z. 4171: unendliches Volumen längs Teilfolge P = p∘q, Tabelle S erfüllt E1–E7), Thm 6.16 (RC, Z. 4806: Wightman-Theorie je ξ ∈ X, ker H_ξ = ℂΩ_ξ), Thm 6.18 (TR, Z. 4925: Spurfeld Θ ≠ 0, r^8 log²(1/r) G_Θ → A_G > 0; Nichttrivialität über Nicht-Wick-Profil) — vorhanden ✓.
- Lean: Z. 255–262, 1043: Lean-Code (OpenAI, Commit 3456e5e) kernel-geprüft, nur Standardaxiome (propext, choice, Quot.sound). ABER: Prosa „not machine-checked and have not been refereed“; Entsprechung Prosa ↔ Lean-Deklarationen von KI-Agenten verglichen, Tabelle separat. Wir haben weder Lean-Log noch Tabelle selbst geprüft ⇒ Status EXTERN.
- Ausdrücklich NICHT bewiesen (Z. 247, 1017, 2486): Masselücke, Eindeutigkeit des Volumenlimes oder der Phase, Unabhängigkeit vom Blockstrafterm. Remark 6.2: S kann von der Volumenfolge abhängen.
Korrigierter Status (ersetzt pauschales „A, B OFFEN“ der Berichte D141–D152):
| Verpflichtung | Status |
| B-ext: Existenz (Kontinuum, IV, E1–E7, Wightman, eindeutiges Vakuum je Phase, Nichttrivialität) | EXTERN (OpenAI-Manuskript 13.11.2026 + Lean 3456e5e, nicht von uns geprüft) |
| B-compat: dieselbe Theorie wie in A | OFFEN — (i) A-Folge: festes p, Paar (L_p,2L_p), verstellte Endpunkte s_q(N): Lemma 13.24/14.31/14.32 (Owner-Übertrag) ✓ bedingt; (ii) Lücke muss in der IV-Theorie von Thm 6.1 gelten (Teilfolge P, Tabelle S volumenfolgenabhängig) — Übertrag H ≥ (ln2/ℓ*)(I−P) aus Q₄ in diese Theorie ungeprüft; (iii) Phasenabhängigkeit ξ |
| O1–O3, R2 | Abschlusskandidat D152, Zertifizierung beim Owner (BEDINGT nur auf EXTERN) |
| R1 | BEDINGT (D149) |
| R3 | OFFEN — eigentliches Forschungsziel |
| A | OFFEN |
Einordnung R3 (aus D149, präzise): lim D₄ = lim D₄^{(0)} + exponentiell kleiner UV-Fehler; D₄^{(0)} = Verhältnis der Stufe-0-Integrale (Gittertheorie bei β̄ ≥ 2^224, Tori L_pD_0, 2L_pD_0). A verlangt ℓ* im IR (Modell D141: ℓ*√σ ≳ 3.3) ⇒ L_p ~ e^{β̄/(2b_0)}; das Stufe-0-Integral durchläuft dann den Crossover zur starken Kopplung. Das Manuskript enthält dafür keine Abschätzung. R3 ist ein endlich-volumiges Kriterium (Q₄ auf zwei Tori), aber auf einer physikalischen Skala ohne kleinen Parameter: inhaltlich der Kern des Masselückenproblems.
Prüfaufgabe für B-compat (ii) (nächste Probe): wo im Programm wird aus Q₄ ≥ 449/450 die Lücke im unendlichen Volumen gefolgert? `grep -n '449/450\|(T)' protocol/RESEARCH-LOG.md | head`.
D153-Nachtrag (Probe B-compat (ii)): Die Kette steht in D80: limsup_j D₄(n_j,β_j) < ln(450/449) ⇒ (§15-Kette: Grover-Start, Rekursion, Fortsetzung zwischen Verdopplungen; BEDINGT auf (P) EXTERN) ⇒ Gitterlücke Δ_{a_j} ≥ ln2/(a_j n_j) ⇒ über (T) H_YM ≥ (ln2/ℓ*)(I−P_Ω). B-compat (ii) ist genau (T): gleichmäßige exponentielle Abklingschranke der Gitterkorrelationen längs der A-Folge muss in die Schwinger-Funktionen der IV-Tabelle S von Thm 6.1 (Teilfolge P) und dann über OS-Rekonstruktion (Thm 6.16) in eine Spektrallücke von H_ξ übergehen. Benötigt: (T1) Gitterlücke im unendlichen Gittervolumen bzw. gleichmäßig in L ≥ L_p entlang P; (T2) Clustering ⇒ Spektrallücke für die renormierten lokalen Insertionen von Def. 2.4 (Standard: gleichmäßiges exponentielles Clustering der verkürzten Zweipunktfunktionen dichter Felder ⇒ spec(H) ∩ (0, m) = ∅); (T3) dieselbe Kopplungsfolge (D148) und dieselbe Phase ξ. Status OFFEN, aber ohne neuen Inhalt jenseits von A: (T2) ist Standard, (T1)/(T3) sind Verträglichkeitsprüfungen.

## D154 — Owner: algebraische R2-Schließung mit F ≤ b_min/50; Vollständigkeit der Defektliste (2026-12-12)
Keine Meta-Aufträge. Vorhersage: Ungleichung hält; offene Frage nur, ob die F-Liste erschöpfend ist.
1. Arithmetik ✓ (Hand): (34/75)(1/50) = 34/3750 = 0.0090667 < 1/96 = 0.0104167, Marge 0.00135·b_min; (4/3)E/b_min ≤ 5.5e−81 (b_min ≈ 2.6e65 aus D148), vernachlässigbar. ⇒ U < b_min/96 ≤ W_{N,q} (O2) ⇒ Zwischenwertsatz + Monotonie (wie D148 (5)) ⇒ ∃! s_q(N) ∈ [−1,1] mit β_{N,q}(s_q) = β_{N,p}(0). Die Owner-Form ist robuster als D148: sie toleriert F bis b_min/50 statt der tatsächlichen Summe.
2. Tatsächliche F-Summe (D151/D152): Fusions-Tail ≤ 1.6e−4·b_min (nlb.rs) + Reset-Wickel ≤ e^{−515}b_min/512 + Periodisierungs-Rückfall ≤ 2Me^{−3cn/4} + Sektordaten 0 (lokal) ⇒ F ≤ 1.7e−4·b_min, ≈ 120× unter b_min/50; damit U/b_min ≤ 7.7e−5, ≈ 135× unter 1/96.
3. Vollständigkeit (Owner-Vorbehalt): Die Liste ist eine Partition nach Trägerklasse, nicht eine Aufzählung gefundener Terme: jeder Polymerträger ist entweder in G_m (nichtwickelnd) oder nicht. Nicht in G_m ⇒ Fehlklasse (E) bzw. Reset-Wickel und Fusions-Tail (F). In G_m ⇒ Differenz p↔q nur über Zutaten, die global sein könnten; einzeln am Text geprüft: Schwellen/Majoranten/Truncation (D152, periodenfrei), Sektorselektion/Blockbäume/Stencils/Γ/m_Y/ℛ_I (D151, lokal; kein globales A_Y^{−1}), freie Kerne (Periodisierungsschranke D150), Pfadterme (endliche Produkte, D147). (13.35) wird nur für die gleichvolumige Kontraktion benutzt, nicht für den Volumenvergleich ✓ (Owner-Punkt).
   Restrisiko: eine globale Zutat, die in keiner der vier geprüften Gruppen steht. Billigste Gegenprobe: im Manuskript nach weiteren globalen Objekten in Stufe-m-Karten suchen (`grep -n 'global\|whole torus\|on the torus' main.txt` in §13).
Urteil: R2 = CONFIRMED relativ zu EXTERN-Lemmata und textlicher Lokalitätsprüfung (wie D152), Konfidenz 0.85 → 0.87 (zusätzliche Marge ändert die Logik nicht, nur Robustheit). Zertifizierung beim Owner.
Abgrenzung (Owner, übernommen): R2 liefert die gemeinsame Kopplungsfolge, nicht A. A hängt an R3 (IR-Schranke, OFFEN) und R1 (BEDINGT); B-compat OFFEN.
D154-Nachtrag (Gegenprobe ausgeführt): `grep -n -i 'whole torus|global|full torus|entire torus' main.txt`, Z. 13000–16500: ein Treffer, Z. 14484 („globally healthy“). Kontext Z. 14470–14488: Faltungskonstruktion für 4R < n, gefolgt von „Locality then permits this replacement when comparing the common local formulas on different periods.“ ⇒ keine weitere globale Zutat in den Stufe-m-Karten gefunden; der Text selbst vergleicht lokale Formeln über verschiedene Perioden. Restrisiko gesenkt, nicht null (Suche nach Stichwort, nicht formal).

## D155 — Owner-Abnahme D154 (R2 relativ abgeschlossen); Prüfung „B muss nicht verändert werden“ (2026-12-12)
Keine Meta-Aufträge; R2 nicht wieder geöffnet.
1. Owner-Zahlen ✓: (34/75)·1.7e−4 = 7.7067e−5; (1/96)/7.7067e−5 = 135.16; |s_q(N)| ≤ 96U/b_min ≤ 0.0073984 (cutoffuniform, da alle Eingänge es sind).
2. Thm 6.1 am Text (Z. 4171): „For every strictly increasing p … there are a strictly increasing q and a table S … along P = p∘q“ ✓ (beliebige Volumenfolge, Teilfolge).
3. Konkreter Prüfpunkt zur Aussage „Konstruktion muss nicht verändert werden“ (kein Fehler in R2, sondern in der Übertragung):
   - Z. 2353–2360: Die Hauptaussage betrifft EINE Wilson-Familie, deren Kopplungen „are tuned, volume by volume, so that the running coupling reaches one common endpoint β̄“. In Thm 6.1 trägt also jedes Volumen L_{P(k)} seine eigene unverstellte Kopplung β_{N,P(k)}(0).
   - D80 (2.): Die §15-Kette liefert die Gitterlücke Δ_{a_j} ≥ ln2/(a_j n_j) im unendlichen Volumen bei FESTER nackter Kopplung β_j = β_{N,p}(0) (Rekursion über alle Verdopplungen bei gleicher Kopplung).
   - D154 macht nur Volumen p unverstellt; für alle größeren Volumina ist die Kopplung der Kette β_{N,p}(0) = β_{N,P(k)}(s_{P(k)}(N)), also der VERSTELLTE Zweig, nicht die Kopplung der Wilson-Familie.
   ⇒ (T1) zerfällt in genau eine von zwei Alternativen:
   (T1-α) Thm 6.1/6.16 auf die Familie fester nackter Kopplung W' = {β_{N,p}(0) auf allen L_{p'}} anwenden. W' ist regulär im Sinn von Def. 2.5(c) (Verschiebung O(U), |s| ≤ 0.0074), aber ihre Endpunkte variieren pro Volumen in 𝔍. Zu prüfen: ob Prop. 5.8 / Lemmata 15.1–15.6 Endpunkte nur „im Intervall von Lemma 13.23, konvergent“ verlangen (Lemma 13.24 tut das für feste p, m) oder den gemeinsamen Endpunkt β̄ benutzen. Falls ersteres: B-ext deckt W' ohne Neukonstruktion — Owner-Aussage gilt in dieser Lesart.
   (T1-β) In der Originalfamilie bleiben und die Lücke über die Kopplungsdifferenz |β_{N,P(k)}(0) − β_{N,p}(0)| ≤ U volumengleichmäßig übertragen. Das ist eine Stetigkeit der Lücke in der Kopplung, gleichmäßig im Volumen — nicht vorhanden; nicht verfolgen.
   - Zusätzlich: Für die Ausgangsvolumina P(k) > p muss s_{P(k)}(N) existieren; R2 wurde für das Paar (p, 2p) geführt. Die Schranken (Fehlklasse, Tail, Reset) hängen nur über R_m ≥ L_pD_m/(10(2B+1)) von der Periode ab und werden mit wachsender Periode kleiner ⇒ Übertrag auf beliebige q ≥ p erwartet, aber nicht ausgeschrieben.
4. Status: B-compat = (T1-α) [Textprüfung Endpunktfreiheit in Thm 6.1-Beweis] + R3 entlang der Folge + (T2) Standard-OS + (T3) Phase ξ. R3 OFFEN, A OFFEN. Owner-Tabelle übernommen (O2 „bewiesen“ = relativ zu EXTERN 13.20/13.21/13.23).
Nächste Probe (T1-α): `grep -n 'common endpoint\|endpoint coupling\|\\bar{\\beta}' main.txt | awk -F: '$1>21000'` im Beweis von Lemma 15.1–15.6 / Prop. 5.8.
D155-Nachtrag (Probe T1-α, Text gelesen): Z. 2846–2850: „trajectories for different cutoffs are compared only through their common endpoint, and two fixed-level limits with that endpoint coincide by the contraction.“ Prop. 5.8 (Z. 4071) ist für die feste Familie formuliert („every N ≥ N_0, every p“). Lemma 13.24 verlangt konvergente Endpunkte im Intervall von 13.23.
   ⇒ Für W' (feste nackte Kopplung β_{N,p}(0) auf allen L_{p'}): Endpunkt von Volumen p' ist β̄ + δ(s_{p'}(N)), |s| ≤ 0.0074; Konvergenz in N nur längs Teilfolge (Kompaktheit, Diagonalauswahl über p' möglich). Der Offset verschwindet NICHT für p' → ∞ (Schranke U des Paars (p,p') hängt an der kleineren Periode L_p). W' ist physikalisch die übliche thermodynamische Familie (gleiche Gittertheorie, wachsender Kasten); die Manuskript-Tunung pro Volumen ist eine technische Wahl.
   Offene Textprüfung (T1-α), präzise: gelten Prop. 5.8 und Lemmata 15.1–15.6 gleichmäßig für Endpunkte in einem festen Teilintervall von 𝔍 (statt exakt β̄), mit Konstanten unabhängig von p'? Die Kontraktion (13.23) ist gleichmäßig auf dem Endpunktintervall — Erwartung ja, nicht ausgeführt. Ohne das: kein Übertrag ohne Eingriff in B.

## D156 — Owner-Prüfung eines Meta-R3-Abschlussbeweises: zwei Definitionsfehler + unbegründete Gleichsetzung (2026-12-12)
Keine Meta-Aufträge. Den Meta-Text selbst habe ich nicht vorliegen; geprüft sind die Owner-Korrekturen am Manuskript und an unserem Ledger.
1. (5.1) am Text (Z. 3093–3101) ✓: D_0 = 1, D_{m+1} = ℓ_m D_m, a_m = D_m^{−1}. Stufe-0-Torus hat L_pD_0 = L_p Plätze, fest bei N → ∞; n(a) = L_pD_N → ∞. Eine Stufe-0-Schranke Ce^{−KL_p} verschwindet im UV-Limes NICHT; nur L_p → ∞ (IR) würde sie klein machen. Owner-Punkt 1 korrekt.
2. (5.7) am Text (Z. 3255–3263) ✓: ∫(𝓑^{(m)}f)dV = ∫f dU; Z. 3867: alle Integrale der Trajektorie „equal Z_{L_pD_N,β_{N,p}} by (5.7)“. ⇒ Q₄ = Z_q/Z_p^{16} = I^{(q)}_{0,N}/(I^{(p)}_{0,N})^{16} (q = Torus 2L_p, 16 Kopien von p). Owner-Punkt 2 korrekt; I^{(p)}/I^{(q)} ohne Exponent 16 und mit vertauschter Reihenfolge ist falsch (nicht einmal extensiv-neutral: log I ~ |Λ|f ⇒ log(I_p/I_q) ≈ −15|Λ_p|f, divergiert).
   Unser Ledger ist konsistent mit der Owner-Form: D149 (Z. 4675) D₄^{(0)} := 16 log∫ĥ^p_0 − log∫ĥ^q_0 ✓ (Skalaranteile separat in Δ_m = 16sc^p_m − sc^q_m).
3. Gleichsetzung „log-Quotient der Stufe-0-Integrale = Σ Kopplungsresets“: folgt aus keinem der Lemmata. Das Stufe-0-Integral ist die volle Gittertheorie (Wilson + kleine Aktivitäten) bei β̄ auf L_p^4 bzw. (2L_p)^4; Resets steuern nur die Kopplungsbahn bis Stufe 0, nicht den Wert des Integrals. Owner-Punkt 3 korrekt.
4. Eigene Zusatzkontrollen gegen jede Schranke D₄^{(0)} ≤ Ce^{−KL_p} mit K > 0 unabhängig von L_p:
   - Eine solche Schranke wäre inhaltlich bereits die IR-Aussage (exponentiell kleine Endlichkeitskorrektur der freien Energie ⇔ Lücke); sie kann daher nicht aus UV-Lemmata ohne IR-Eingabe kommen.
   - Negativkontrolle U(1)/Maxwell (Zulassungskriterium D79 §16): masselos ⇒ Endlichkeitskorrekturen polynomial bzw. logarithmisch (Nullmoden), nicht e^{−KL_p}. Ein Argument, das die nicht-abelsche Struktur nicht benutzt, gäbe Maxwell fälschlich dieselbe Schranke.
   - Kleinbox-Regime (D149, BEDINGT auf Satz 231): D₄^{(0)} ≈ (45/2)ln β̄ ≈ 3.5·10³ ⇒ C ≥ 3.5·10³·e^{KL_p,klein}; keine Konstante „von der Ordnung 1“.
Urteil: Meta-R3-Abschluss FALSIFIED (Definitionsfehler 1 + 2, unbegründete Gleichsetzung 3). R2 bleibt abgeschlossen (D154), additive Stabilität U ≤ (4/3)E + (136/225)F bzw. D150-Form bleibt verwendbar. Keine neue Verpflichtung; R3 OFFEN unverändert. DO-NOT-RE-ATTACK: R3 über „Stufe-0-Quotient = Σ Resets“ oder über Ce^{−KL_p} ohne IR-Eingabe.

## D157 — Owner-Klarstellung R3 (Bezeichnung, Stufe 0); Strenge der Schwelle (2026-12-12)
Owner: R3 = interne Bezeichnung für den Kern von A, keine neue Verpflichtung, kein Manuskript-Lemma; liegt nach RG-Reduktion auf Stufe 0. ✓ mit D149 (Z. 4671ff.): D₄ = Σ_m Δ_m + D₄^{(0)}; R1 trägt Σ Δ_m (UV, BEDINGT), R3 trägt D₄^{(0)} = 16 log I^{(p)}_0 − log I^{(q)}_0 (IR).
Präzisierung (keine neue Verpflichtung, Rückgriff auf D80 Punkt 1 und Z. 1869 (A2)): Die §15-Kette braucht limsup_j D₄ < ln(450/449) STRIKT, damit jedes hinreichend große j den Grover-Start erfüllt. Die Form liminf Q₄ ≥ 449/450 (nicht strikt) lässt Q₄(a_j) < 449/450 für unendlich viele j zu. Ziel von A/R3 daher: liminf_{a→0} Q₄ > 449/450 (bzw. ≥ 449/450 + Marge). Status R3 OFFEN unverändert.
D157-Nachtrag (Owner-Abnahme): Verbindliches Akzeptanzkriterium A: liminf_{a→0} Z_{2n(a)}/Z_{n(a)}^{16} > 449/450 ⇔ limsup D₄ < ln(450/449). Zahlenwert (Hand, Reihe ln(1+x) bis x⁴, x = 1/449): ln(450/449) = 0.0022246950 2…; die Dezimalform 0.002224695 liegt um ≈ 2·10⁻¹¹ darunter, ist also minimal strenger und damit hinreichend (konservativ). Zerlegung D₄ = Σ_m Δ_m (R1) + D₄^{(0)} (R3) unverändert; R2 relativ abgeschlossen (D154). Keine neue Verpflichtung.

## D158 — Owner-Prüfung zweier Fremdansätze für R3 (Eriksson 2026-12-09; Adhikari–Cao) — beide nicht tragfähig (2026-12-12)
Quellen EXTERN (von mir nicht gelesen). Geprüft: Owner-Rechnung und -Logik.
1. Eriksson (SDP/Schwinger–Dyson, Thm 1.6, thermodynamische f): D₄(L) = 16·6L⁴f_L − 6(2L)⁴f_{2L} = 96L⁴(f_L − f_{2L}) ✓. Breite ε(β=20) = 17.352608 − 16.489691 = 0.862917 ✓; 96·12⁴ = 1 990 656; ·ε = 1.7178·10⁶ ✓; /ln(450/449) = 7.72·10⁸ ✓.
   Strukturell: benötigt |f_L − f_{2L}| < ln(450/449)/(96L⁴) = 2.3·10⁻⁵/L⁴ für ein Paar endlicher Tori; Einzelschranken an f_L, f_{2L} kommen bei unkorrelierten Fehlern nie darunter (Fehler addieren sich, Differenz nicht direkt kontrolliert). Zusätzlich Regime: β = 10, 20 vs. unser β̄ ≥ 2^224. ⇒ ausgeschlossen.
2. Adhikari–Cao (endliche Gruppen, schwache Kopplung, Korrelationszerfall): Owner-Argument ✓: U_P = U₁U₂U₃⁻¹U₄⁻¹; bedingt auf alle übrigen Links hat U₁ eine Haar-Dichte ⇒ U_P hat Dichte ⇒ P(U_P = I) = 0; endlich viele Plaquetten ⇒ P(supp U = 𝒫_L) = 1 ✓. Dasselbe für U(1).
   Ergänzung (eigene Prüfung des naheliegenden Rettungsversuchs): Ersetzt man „U_P ≠ I“ durch „|U_P − I| > δ“, so werden Defekte bei schwacher Kopplung selten, aber der Kleinfeldbereich trägt ein Gauß-/Spinwellenfeld mit polynomialem Zerfall. Das ist genau die Balaban-Kleinfeld-/Großfeld-Zerlegung; sie liefert keinen Zerfall, und für U(1) ist der Kleinfeldsektor das masselose Photon ⇒ Maxwell-Gegenprobe nicht bestanden. Ausschluss bleibt also auch für die Schwellenvariante.
Urteil: beide Ansätze FALSIFIED als R3-Route (Konfidenz 0.9, hergeleitet: strukturelle Gegenargumente unabhängig von Zahlenwerten). R3 OFFEN, A OFFEN. Keine neue Verpflichtung. DO-NOT-RE-ATTACK: Einzelschranken an f_L (SDP/Bootstrap) für D₄; Defektträger-Kombinatorik endlicher Gruppen (auch mit δ-Schwelle) für SU(2).

## D159 — Owner: Lokalität ⇏ Stufe-0-Schranke; exakte Gegenprobe; UV-Skalierung (2026-12-12)
Keine neue Verpflichtung; R2 unberührt (D154).
1./2. Reset/Majoranten (Owner, am Manuskript): e^{|ℓ_λ|} ≤ 2 und Kontrolle über verankerte gewichtete Majoranten wie D152 ✓; die globale Mayer-Summenschranke Σ_λ e^{max ℓ}|J_λ| ≤ Cφ̄/b steht nicht im Manuskript und wurde in D151–D154 nicht benutzt ⇒ F ≤ 1.7·10⁻⁴ b_min bleibt.
3. UV-Skalierung ✓: |f_n − f_{2n}| ≤ Ca|log a| mit n = ℓ*/a ⇒ |D₄| ≤ 96Cℓ*⁴a⁻³|log a| → ∞. Dichtefehler → 0 impliziert keinen kleinen Quotientenfehler (Faktor n⁴).
4. Gegenprobe (Owner), nachgerechnet ✓: s_x ∈ {±1}, Zwang s_x = s_y für Nachbarn, normiertes Produktmaß: Z_L = 2·2^{−L⁴}, Z_{2L} = 2·2^{−16L⁴}, Q₄ = 2^{1−16L⁴}/2^{16−16L⁴} = 2^{−15}, D₄ = 15 ln 2 = 10.397 = 4674 × Schwelle, L-unabhängig. Lokale Faktoren identisch, Differenz bleibt ⇒ „identische lokale Leseträger ⇒ D₄ klein“ FALSIFIED.
   Einordnung (eigene Ergänzung): allgemein liefert k-fache Vakuumentartung D₄ → 15 ln k (16 Kopien je eigenes Vakuum vs. ein gemeinsames). D₄ < ln(450/449) verlangt daher auf Stufe 0 asymptotisch ein eindeutiges Torus-Vakuum (k = 1) neben exponentiellem Abklingen. Bezug: Manuskript Thm 6.13 (Phasenzerlegung ν, Phasen ξ) und B-compat (T3). Ob Torus-Superauswahlsektoren (Zentrumsflüsse/Polyakov-Sektoren) auf Stufe 0 ein k > 1 erzeugen, ist eine Prüffrage innerhalb R3, keine neue Verpflichtung.
Urteil: vorgelegter Ansatz schließt R3 nicht (FALSIFIED durch 3. und 4.); additive RG-Trajektorienkontrolle bleibt gültig. R3 OFFEN, A OFFEN.

## D160 — Owner-Reparatur der Stufe-0-Zerlegung (Def. 5.2/5.4) geprüft (2026-12-12)
Keine neue Verpflichtung; R2 unberührt.
1. Def. 5.2 am Text (Z. 3466–3496) ✓: dens ρ = e^{−𝒱}Σ_{𝔞∈𝔉_m(U)}Π K_i^for, 𝒱 = P^path + Σ 1_healthy E^reg − v_sc|Λ|; ohne Flags Summe = 1. Identität D₄ = 16L⁴(v_sc^p − v_sc^q) + 16 log J_L − log J_{2L} nachgerechnet ✓ (log Z_L = v^pL⁴ + log J_L, log Z_{2L} = 16L⁴v^q + log J_{2L}). Faktor 16 erhalten.
2. Large-Field-Schranke: Def. 5.4 (Z. 3558ff.) ✓ 𝒦_m = sup_x Σ_{x∈Y_i} e^{σ cov_B(Y_i)} k_i^maj. Rekursive Verankerung am ersten unbedeckten Flag ⇒ |𝓕(U)| ≤ e^{−σΣcov}·(𝒦_m)^k ≤ exp(−σN_F/(2B+1)⁴) bei 𝒦_m ≤ 1 ✓ (ohne Unabhängigkeit, ohne Lücke).
   Korrektur: „0 ≤ 𝓕“ ist so nicht belegt — Def. 5.4 kontrolliert nur |K_i^for|, Vorzeichen der K^for sind nicht festgelegt. Gilt als |𝓕| ≤ …; Positivität bräuchte ein eigenes Argument (Gesamtdichte ≥ 0 reicht nicht für den Faktor allein).
   Quantitativ (Hand): Stufe 0: β̂_0 = β̄ ≥ 2^224, log β̂_0 = 155.27, B_0 = ⌈155.27²⌉ = 24108, (2B_0+1)⁴ = 48217⁴ = 5.41·10¹⁸ ⇒ σ/(2B_0+1)⁴ = 100/5.41·10¹⁸ = 1.85·10⁻¹⁷ pro Flag. Die Unterdrückung durch 𝓕 ist pro Flag praktisch null; die eigentliche Flag-Unterdrückung kommt aus e^{−P^path} (Großfeldkosten), nicht aus 𝓕.
3. Manuskript Z. 13228–13229 ✓: „the density sums of Definition 5.2 converge. No volume-independent bound on the full density follows.“ Owner-Schluss ✓: Größenkontrolle der Large-Field-Beiträge ≠ Kontrolle der 16:1-Differenz; der kinetische Anteil (P^path auf J_L, J_{2L}) bleibt voll zu integrieren — das ist R3.
Urteil: Reparatur der Zerlegung korrekt (mit |𝓕| statt 0 ≤ 𝓕); R3 nicht geschlossen. R3 OFFEN, A OFFEN.

## D161 — Owner: Faizal–Shabir, Kirk v4, eigene SU(2)-Haar-Invariante (2026-12-12)
Keine neue Verpflichtung; R2 unberührt. Beide Fremdarbeiten von mir nicht gelesen (EXTERN). Websuche (standard): Faizal–Shabir als arXiv 2606.19362 auffindbar; Kirk „Karcher Blocking / Haar-Pivot“ nicht auffindbar (nur andere Zenodo-Selbstveröffentlichungen mit Lückenanspruch).
1. Faizal–Shabir, Owner-Gegenprobe ✓ mit Vorbehalt: R_k = c₃g_k‖K_k‖ erfüllt die Restschranke; g_{k+1} − g_k = g_k(c₃‖K_k‖ − β₀g_k²) > 0, sobald c₃‖K_k‖ > β₀g_k². Trägt nur, wenn die Arbeit ‖K_k‖ nicht an g_k koppelt (bei ‖K_k‖ = O(g_k³) wäre c₃g‖K‖ = O(g⁴) < β₀g³ für kleines g und die Kontraktion stimmte). Owner hat die Induktionsvoraussetzung Thm 10.4 gelesen, ich nicht. Vorzeichen ✓: Vergröberung a_{k+1} = ba_k, b > 1, asymptotische Freiheit ⇒ g_{k+1} = g_k + β₀ log b · g_k³ + O(g⁵) (Kopplung wächst ins IR); eine im IR abnehmende Kopplung widerspricht dem.
2. Kirk v4: Flussrichtung ✓ (u = g², μdg/dμ = −b₀g³, b₀ = 11C_A/(48π²) ⇒ du/dlog L = 2b₀u² ⇒ Δu = (11C_A log 2/(24π²))u²). Beweis nicht zugänglich ⇒ kein Urteil.
3. Haar-Invariante (Owner), von Hand nachgerechnet ✓:
   - ∫_{SU(2)} e^{x Tr U}dU = (2/π)∫₀^π e^{2x cos θ}sin²θ dθ = I₁(2x)/x. A = B = ±I: (β/2)ReTr(U·(±2I)) = ±β Tr U ⇒ W = I₁(2β)/β (U → −U); A = −B: W = 1.
   - 𝒞_β = (I₁(2β)/β)², invariant unter W(A,B) → f(A)g(B)W(A,B) (f, g kürzen sich kreuzweise) ✓.
   - I₁(z) ~ e^z/√(2πz): log(I₁(2β)/β) = 2β − (3/2)log β − ½log(4π) + O(1/β) ⇒ log 𝒞_β = 4β − 3 log β − log 4π + O(1/β) ✓.
   Einordnung: bei β̄ ≥ 2^224 ist log 𝒞 ~ 2^226 — die Restwechselwirkung in absoluten Gruppenvariablen ist maximal stark (Grenzfall β → ∞ ist der harte Zwang A = B, vgl. D159-Gegenprobe s_x = s_y). Klein kann sie nur in relativen Variablen (Fluktuation um ein Blockmittel, z. B. Karcher) sein. ⇒ Owner-Schluss ✓: lokale Haar-Normierung ersetzt keinen geometrischen Kopplungsmechanismus. Befund BEWIESEN (elementar), kein Lückenbeweis.
Urteil: R3 nicht geschlossen. R3 OFFEN, A OFFEN. DO-NOT-RE-ATTACK: Kopplungskontraktion ohne Kopplung ‖K‖ ≲ g³; Normierung einzelner Haar-Faktoren als Ersatz für Blockvariablen.

## D162 — Owner: v_sc normiert nur am flachen Feld; Positivität 𝓕; exakte anisotrope Referenz D₄^aniso (2026-12-12)
Keine neue Verpflichtung; R2 unberührt.
1. v_sc = |Λ|⁻¹ log 𝓗(1) (Owner, am Text) ⇒ Normierung an einer Konfiguration, nicht am Integral; (5.10) nichtlinear ⇒ keine Aufhebung des kinetischen Anteils über v_sc. Übernommen (Textstellen von mir nicht erneut gelesen).
2. Positivität ✓ (Präzisierung D160): k_β^{(m)} > 0, Wilson-Dichte > 0, (5.7) exakt ⇒ 𝓗 > 0; Lemma 13.13: 𝓕 = 𝓗·e^{−v_sc|Λ|+P^path+E^reg} > 0 (verlangt P^path, E^reg reell — für die aus Wilson erzeugte Dichte gegeben). Mit D160: 0 < 𝓕 ≤ 1. D160-Korrektur damit für die tatsächliche Konstruktion aufgelöst.
3. Anisotrope Referenz (β₁₂ = β₃₄ = β, übrige 0), von Hand nachgerechnet ✓:
   - Richtung-1/2-Links erscheinen nur in 12-Plaketten ⇒ L² unabhängige 2D-Tori je Ebenenpaar ⇒ Z^{4D}_L = (Z^{(2)}_L)^{2L²}.
   - e^{(β/2)TrU} = (2/β)Σ_n n I_n(β) χ_n ⇒ Torus (Euler-Charakteristik 0): Z^{(2)}_L = Σ_n (2I_n(β)/β)^{L²} = (2I₁/β)^{L²} S_β(L²) ✓.
   - D₄ = 16·2L²[L² log c + log S(L²)] − 8L²[4L² log c + log S(4L²)] = 32L² log S(L²) − 8L² log S(4L²) ✓ (extensiv exakt weg).
   - I_{k+1}/I_k ≤ e^{−1/β} ⇒ S(A) ≤ (1 − e^{−A/β})⁻¹; log(1/(1−x)) ≤ x/(1−x) ⇒ D₄ ≤ 32L²/(e^{L²/β} − 1) ✓.
     Vorbehalt: die Ratio-Schranke gilt nur für β oberhalb einer Schwelle (z. B. Amos-Schranke I₂/I₁ ≤ x/(3/2 + √(25/4 + x²)): bei x = 0.2 ist 0.050 > e^{−5} = 0.0067 ✗). Für β ~ 2^224 unproblematisch.
   - L = ⌈√(200β)⌉, β = 2^224 = 2.696·10⁶⁷: 32·200β·e^{−200} = 6400·2.696·10⁶⁷·1.384·10⁻⁸⁷ = 2.39·10⁻¹⁶ ✓ (≈ 10¹³ unter ln(450/449)).
   Einordnung: die Referenz ist 2D-Physik (Korrelationslänge ~ √β, Flächengesetz in 2D für jede kompakte Gruppe). Dieselbe Rechnung gelingt für U(1) (2D U(1) ebenfalls gegappt) ⇒ sie besteht die Maxwell-Gegenprobe nicht als Mechanismus, sondern ist nur eine exakt lösbare Positivkontrolle für das Kriterium. Übertrag auf isotrop: von Shen nicht gedeckt (Querkopplungen klein), von D154 nicht gedeckt (Wirkungs-, nicht Volumenänderung) — Owner-Schluss ✓; konsistent mit früherem externen Check (Shen arXiv:2611.39042, „not applicable … works for U(1)“).
Urteil: Referenzrechnung BEWIESEN (elementar, β ≥ Schwelle); R3 nicht geschlossen. R3 OFFEN, A OFFEN.
D161-Nachtrag (Owner, Faizal–Shabir S. 114–125 gelesen; von mir nachgerechnet):
- Thm 10.4 benutzt 𝒟(ε_*,δ_*) = {|g| ≤ ε_*, ‖K‖ ≤ δ_*} mit unabhängigen Schranken ⇒ mein Vorbehalt (Kopplung ‖K‖ an g) entfällt; Gegenprobe gilt ✓.
- Hinreichend wäre ‖K_k‖ ≤ Cg_k² mit c₃C < β₀: |R|/g³ ≤ c₂g² + c₃C + c₃C²g ✓. Die Rekursion ‖K_{k+1}‖ ≤ θ‖K_k‖ + c₁g_k² trägt höchstens C = c₁/(1−θ) fort (Quellterm O(g²), nicht O(g³) — meine stärkere Bedingung wird nicht fortgeschrieben ✓); c₃c₁/(1−θ) < β₀ ist eine Zahlenbedingung, die das Manuskript nicht stellt.
- (10.72): R/g³ = O(g²) + O(‖K‖/g²) + O(‖K‖²/g³) ✓ (Manuskript-Nenner falsch).
- (10.73): mit g_k² ~ 1/(2β₀k) ist Σg_k² ~ (2β₀)⁻¹ log k divergent ✓; in x_k = 1/g_k² gilt x_{k+1} = x_k + 2β₀ + O(g_k²) ⇒ Rest O(log k) (die bekannte Zwei-Schleifen-Logarithmik), nicht beschränkt.
- Unabhängig davon bleibt der Vorzeichenfehler (IR-Richtung, Kopplung wächst).
- Kirk: DOIs 10.5281/zenodo.21765806 (v4), 21479499 (SU(2), v3) laut Owner; von mir nicht abgerufen, kein Urteil.
Urteil D161: Faizal–Shabir als R3-Route FALSIFIED (Konfidenz 0.95: drei unabhängige konkrete Fehler). R3 OFFEN.

## D163 — Owner Check B: Interpolation anisotrop → isotrop, Aufhebung bis 3. Ordnung, Schranke 4. Ordnung (2026-12-12)
Keine neue Verpflichtung; R2 unberührt. Von Hand nachgerechnet:
1. Z_L(b) = Z_L(0)⟨e^{bS_L}⟩₀, S_L = Σ_{gemischt} ½TrU_P (4L⁴ Plaketten), D₄′ = 16⟨S_L⟩_b − ⟨S_{2L}⟩_b ✓.
2. ⟨X_P⟩₀ = 0, ⟨X_PX_Q⟩₀ = 0 (P ≠ Q) ✓ — eigene Begründung: bei b = 0 sind 12-Ebenen-Eichtransformationen, die nur auf 1-/2-Links wirken, Symmetrien des Maßes; jede gemischte Plakette enthält einen Ebenen-Platz (z. B. x+e₁ in Ebene (x₃,x₄) für 13-Plakette), an dem genau ein Faktor g auftritt und den Q nicht enthält ⇒ ∫g dg = 0. Gleiches Argument ⇒ U_P Haar-verteilt ⇒ ⟨X_P²⟩₀ = ¼∫|χ_{1/2}|² = ¼ ✓. Var₀ S_L = L⁴ ⇒ D₄″(0) = 16L⁴ − 16L⁴ = 0 ✓.
   Zentrumstransformation U_i(x) → (−1)^{x₃+x₄}U_i(x), i ∈ {1,2}, L gerade: 12-Plaketten (−1)⁴, 34 unberührt, gemischte (−1)^{2(x₃+x₄)+1} = −1 ✓ ⇒ S → −S Symmetrie ⇒ Z(b) = Z(−b), D₄ gerade in b, alle ungeraden Ableitungen 0 (stärker als nur D₄‴(0) = 0).
3. |κ₄| ≤ 4M⁴ für |S| ≤ M ✓ (κ₄ ≤ μ₄ ≤ (2M)²μ₂ ≤ 4M⁴ via Popoviciu μ₂ ≤ M²; κ₄ ≥ −2μ₂² ≥ −2M⁴). Taylor mit κ₄ am Zwischenpunkt (Maß bei b′, Schranke gleichmäßig) ✓: |ΔD₄| ≤ 4·4⁴(16 + 16⁴)/24 · L¹⁶b⁴ = 2 796 885.3·(bL⁴)⁴ ✓.
4. bL⁴ = 0.005: 2 796 885.3·6.25·10⁻¹⁰ = 1.748053·10⁻³ ✓; + 2.4·10⁻¹⁶ < ln(450/449) ✓. L ≈ √(200·2^224) = 7.34·10³⁴ (gerade), L⁴ = 2.91·10¹³⁹, b = 1.72·10⁻¹⁴² ✓.
Einordnung:
   - Die Schranke benutzt nur |S| ≤ 4L⁴ und verlangt b·L⁴ = O(1): Die gesamte Zusatzwirkung ist O(1) — eine Störung des ganzen Systems um eine beschränkte Gesamtenergie, nicht volumengleichmäßig. Für b unabhängig von L bräuchte D₄⁗ = 16κ₄(S_L) − κ₄(S_{2L}) Clustering bei b′ > 0 (extensive Teile heben sich dann 16:1 auf). Das liefert Shens Cluster-Entwicklung für b ≤ b₀ (b₀ unabhängig von β) — dort ist der Bereich volumengleichmäßig erreichbar, aber ebenfalls nur kleine Querkopplung.
   - Maxwell-Kontrolle: Rechnung identisch für U(1) (Zentrum ±1, Haar-Argumente gleich) ⇒ nicht nicht-abelsch; kein Widerspruch, da U(1) bei kleiner Querkopplung ebenfalls gegappt ist.
   - Abstand zum Ziel: b/β ≈ 6·10⁻²¹⁰; Stufe-0-Aktivitäten nicht enthalten.
Urteil: Interpolationsschranke BEWIESEN (elementar, Wilson, anisotrop, b ≤ 0.005/L⁴); R3 nicht geschlossen. R3 OFFEN, A OFFEN.

## D164 — Owner Check A: h_Z, Clover-Term, e^{|ℓ|}; globale Trägersumme (2026-12-12)
Keine neue Verpflichtung; D154 unberührt.
1. Z. 13074 gelesen ✓: h_X(U) = 1{X ∩ Flag_m(U) = ∅} (Indikator). o ∈ Z ⇒ h_Z ≤ h_{o}, |h_Z − h_{o}| ≤ 1 uniform ✓. Lemma 13.10 (Z. 14886): h_X f = f(1) + h_{o}Q_f − ζ_f + h_Z R_f — benutzt h_Z als Indikator ✓.
2. „cl“ = Clover-Krümmung (Owner, am Text); kein Zusatzfaktor ✓ (von mir nicht erneut gelesen).
3. e^{|ℓ_λ|} ≤ 2 ✓ (wie D152).
4. Die Summe Σ_λ w(λ) ≤ C₂/b_{m+1} (bloße Trägergewichte) ist nicht Teil meiner R2-Kette: D151–D154 benutzen nur verankerte, gewichtete Majoranten (Def. 5.4, (13.11)/(13.12)); sie stammt aus der vorgelegten Meta-Herleitung (vgl. D159 Punkt 1/2). Owner-Urteil ✓: durch Lemma 13.5 nicht gedeckt; absolute Konvergenz kommt aus den Amplituden.
Urteil: Wachstumsfaktoren treten nicht auf; globale Summationsschranke für die Interpolation nicht hergeleitet. R3 OFFEN.

## D165 — Owner: Misumi (ℝ²×T², ’t-Hooft-Fluss), Holonomie-Ungleichung, Zentrumssummation auf Tori (2026-12-12)
Keine neue Verpflichtung; R2 unberührt. Misumi, Bhattacharjee et al. v4: EXTERN, von mir nicht gelesen.
1. Holonomie-Ungleichung, nachgerechnet ✓: A = iσ₁, B = iσ₃, U = u₀ + iu·σ. [A,U] = 2i(u₃σ₂ − u₂σ₃), [B,U] = 2i(u₂σ₁ − u₁σ₂) ⇒ ‖[A,U]‖² + ‖[B,U]‖² = 4(u₁² + 2u₂² + u₃²) ✓. dist(U,{±I})² = 2 − 2|u₀|; 4(u₁²+2u₂²+u₃²) ≥ 4(1−u₀²) ≥ 4(1−|u₀|) = 2·dist² ✓ global. U(1): Kommutatoren 0 ⇒ Maxwell-Gegenprobe bestanden ✓.
2. Zentrumssummation, nachgerechnet ✓: Σ_η Π_p e^{βh_pη_p}·(1+Πη_p)/2 = ½Π2cosh(βh_p)[1 + Π tanh(βh_p)] (bis auf konstante Multiplizität Eichorbits/Holonomien). |R − 1| ≤ tanh(βN²)^{M²}; symmetrisch (M = N = L): (1 − 2e^{−2βL²})^{L²} → 1 ✓; Grenzfall flache Konfiguration ✓. Beitrag 15 log 2 falls R → 2 auf beiden Tori ✓ (= D159-Mechanismus, k = 2).
   Eigene Ergänzung (exakte Identifikation): mit Z_± = Sektoren Πη = ±1 gilt Π tanh(βh_p) = (Z_+ − Z_−)/(Z_+ + Z_−), also R = 2/(1 + Z_−/Z_+). R → 1 ⇔ Z_−/Z_+ → 1 (Freie Energie des magnetischen Zentrumswirbels → 0, ’t-Hooft-Kriterium für Konfinement); R → 2 ⇔ Wirbel-Freie-Energie → ∞ (Higgs/Coulomb-artig). ⇒ Im reduzierten Zentrumsmodell ist der 15 log 2-Term genau die Wirbel-Freie-Energie; seine Kleinheit auf L und 2L ist das ’t-Hooft/Tomboulis–Yaffe-Kriterium, nicht ein Nebeneffekt. Einordnung, kein Fortschritt; vgl. Tomboulis-Linie T093/D73 (nicht wieder geöffnet).
3. Unverdrehter Torus: flache Verbindungen haben kommutierende Holonomien ⇒ gemeinsame U(1) ⇒ Konstante 0 ✓.
4. Zusätzliche Prüffragen zum Übertrag (keine Verpflichtung):
   - Regime: Misumi kontrolliert festes kompaktes N bei schwacher Kopplung ⇒ kleiner physikalischer T² (NΛ ≪ 1), semiklassisch; R3 braucht ℓ*√σ ≳ 3.3 in allen vier Richtungen.
   - Fluss-Additivität: ’t-Hooft-Fluss ist Z₂-additiv; 2×2 Zellen mit je Fluss 1 in der verdrehten Ebene ergeben Fluss 0 mod 2 ⇒ ein „verdrehtes Q₄ = Z_tw(2L)/Z_tw(L)^{16}“ vergleicht verschiedene Sektoren; ob die §15-Kette (RP-Schnitte) mit verdrehten Zustandssummen konsistent ist, ist ungeprüft.
5. Bhattacharjee et al. v4 (Owner): Kontrolle bis β_W = 0.3626 (starke Kopplung), darüber offen ⇒ kein Übertrag ✓.
Urteil: Holonomie-Ungleichung und Zentrumssummation BEWIESEN (elementar); R3 nicht geschlossen. R3 OFFEN, A OFFEN.

## D166 — Owner-Reparatur Check A: isolierter Reset über die Clover-Energie (2026-12-12)
Keine neue Verpflichtung; R2 unberührt.
1. (13.17) am Text (Z. 15033–15062) ✓: Exponent nach 13.2 enthält αQ_m + (Δ_u/2)Σ_o h_{o}Σ_q|F^cl_q|²; e_λ = Δ(L^cl − L^raw) (Maske h_Z), ℓ_λ wie Owner. Algebra ✓ mit J_λ := ∂_Δℓ_λ = L − h_ZL^raw + (h_Z − h_o)L^cl: −L − h_Z(L^cl − L^raw) + J_λ = −h_oL^cl. Inhaltlich zwangsläufig: (13.17)/(Lemma 13.11) schreiben dieselbe Funktion nur um; ihre Δ-Abhängigkeit (bei festem α, festen vorbereitenden Aktivitäten, Masken, Pfadkoeffizienten) ist die ursprüngliche Δ·Σ h_o L^cl.
2. q_{Δ+δ} = q_Δe^{−δC_m}, 0 ≤ C_m ≤ 3|Λ_m|t_m² (|F^cl| ≤ t_m auf ungeflaggten Ankern: Clover = Mittel von Plakettenkrümmungen, Flag-Schwelle — von mir nicht am Text nachgelesen) ⇒ Z_{Δ+δ}/Z_Δ = ⟨e^{−δC}⟩ ∈ [e^{−|δ|sup C}, e^{|δ|sup C}] ⇒ |log|/|Λ_m| ≤ 3t_m²|δ| ✓.
3. |δΔ_m| ≤ (40/17)(φ̄_m/b_{m+1})|δβ_{m+1}| ✓ (= D150, Z. 4619). Produkt 3·40/17 = 120/17 ✓.
Einordnung:
   - Korrekt als Pro-Platz-Schranke für log Z und verwendbar für R2-artige Kopplungsvergleiche; die Meta-Summe Σ_λ w(λ) entfällt ✓.
   - Für D₄ ist sie extensiv: |δD₄| ≤ (16|Λ_p| + |Λ_q|)(120/17)t²φ̄/b|δβ| = 32|Λ_p|·…, keine 16:1-Aufhebung. Aufhebung bräuchte δD₄/δΔ = −(16⟨C_m⟩_p − ⟨C_m⟩_q), d. h. die Endlichkeitsdifferenz einer lokalen Observablen (Clover-Energie) — gleiche Struktur wie D163 (16⟨S_L⟩ − ⟨S_{2L}⟩), klein nur mit Clustering. Auf Stufe 0 ist |Λ_0| = L_p⁴ mit L_p ~ e^{β̄/(2b₀)} ⇒ extensive Schranke wertlos.
   - α (eingehende Kopplung) und vorbereitende Aktivitäten festgehalten — wie Owner selbst vermerkt.
Urteil: Reparatur ✓ (isolierter Reset, pro Platz). R3, A OFFEN.

## D167 — Owner: erforderliche Genauigkeit der Interpolation D163; Gegenprüfung der Referenzwahl L (2026-12-12)
Keine neue Verpflichtung; D154, D166 unberührt.
1. Formel ✓: ⟨S_L⟩_b = 4L⁴s_L(b), ⟨S_{2L}⟩_b = 64L⁴s_{2L}(b) ⇒ D₄′ = 64L⁴(s_L − s_{2L}) ⇒ D₄(β̄) − D₄(0) = 64L⁴∫₀^β̄(s_L − s_{2L})db exakt ✓. Zahl ✓: L⁴ ≈ (200·2^224)² = 2.91·10¹³⁹, 64L⁴ = 1.86·10¹⁴¹, ln(450/449)/1.86·10¹⁴¹ = 1.2·10⁻¹⁴⁴. Bei festem Vorzeichen: mittlere Differenz ≲ 4.4·10⁻²¹² über b ∈ [0, 2^224].
2. Gegenprüfung (eigene, BEDINGT auf Satz-231-Übertrag wie D149): Die Wahl L = ⌈√(200β̄)⌉ ist auf die 2D-Ebenenskala (ξ₂D ~ √β) zugeschnitten, nicht auf die 4D-Skala. Am isotropen Endpunkt ist Λa ~ exp(−β̄/(8b₀)), b₀ = 11·2/(48π²) ⇒ L·aΛ ≈ 7·10³⁴·e^{−7·10⁶⁷} ≪ 1: tiefe Kleinbox. Dort D₄ ≈ (45/2)ln β̄ ≈ 3.5·10³ (Nullmoden der flachen Verbindungen; kontinuierliche Version des D159-Entartungsmechanismus) ⇒ ∫(s_L − s_{2L})db ≈ 3.5·10³/1.86·10¹⁴¹ ≈ 1.9·10⁻¹³⁸ > 1.2·10⁻¹⁴⁴.
   ⇒ Die benötigte Integralschranke ist bei dieser L-Wahl nicht nur unbewiesen, sondern (bedingt) falsch; D163 + Integralschranke kann für L ~ √β̄ R3 nicht liefern.
   Konsequenz: L muss ≳ e^{cβ̄} sein (D149: L_p ~ e^{β̄/(2b₀)}); D₄(0) bleibt dann klein (anisotrope Schranke gilt erst recht für L² ≫ β̄), aber der Interpolationsweg b: 0 → β̄ führt die Korrelationslänge von √β̄ zu e^{cβ̄} und durchläuft den 4D-Crossover — der R3-Kern, unverändert.
Urteil: Owner-Rechnung ✓; Interpolationsweg mit L ~ √β̄ FALSIFIED (bedingt, Konfidenz 0.8: Residuum = Satz-231-Übertrag auf die isotrope Kleinbox). R3 OFFEN, A OFFEN. DO-NOT-RE-ATTACK: anisotrop→isotrop-Interpolation bei L ~ √β̄.

## D168 — Owner: Entropie-Identitäten für D₄ (Wilson, 16 Tori vs. großer Torus) (2026-12-12)
Keine neue Verpflichtung; R2 unberührt. Nur YM-Teil bearbeitet.
1. Identitäten nachgerechnet ✓: gleiche Linkmenge (64L⁴ Links), Kreuzlinks = Wickellinks des Ausgangsblocks; log dP/dQ = D₄ − Φ ⇒ D₄ = D_KL(P‖Q) + E_PΦ = E_QΦ − D_KL(Q‖P) ✓ (Gibbs–Bogoliubov-Sandwich E_PΦ ≤ D₄ ≤ E_QΦ).
2. Zählung ✓: Kreuzplaketten je Orientierung 16L⁴(1 − (L−1)²/L²) = 16(2L³ − L²), 6 Orientierungen ⇒ N_L = 96(2L³ − L²).
   E_Q[Kreuzplakette] = 0 ✓: Eichtransformation von Block j′ am Platz x+μ̂ tritt in der Plakette genau einmal auf (U_μ(x) gehört zu Block j) ⇒ ∫g dg = 0. E_P[entfernte Wickelplakette] = 0 ✓: auf dem großen Torus offener Weg, Endpunkt-Eichfaktor einmal. ⇒ D₄ = βN_Lw_L − D_KL(Q‖P) = D_KL(P‖Q) − βN_Lw_{2L}, D_KL(P‖Q) + D_KL(Q‖P) = βN_L(w_L + w_{2L}) ✓.
3. Bewertung (eigene):
   - Die „entscheidende Größe“ βN_Lw_L − D_KL(Q‖P) ist identisch D₄; Donsker–Varadhan mit f = Φ ist bei t = 1 exakt (E_Pe^Φ = e^{D₄}). Ohne unabhängige Abschätzung von D_KL(Q‖P) mit absolutem Fehler < ln(450/449) ist das eine äquivalente Umformulierung (Owner-Gate 2026-12-12), kein Hebel. Thermodynamische Integration H_t = (1−t)ΣH_L + tH_{2L}: D₄ = ∫₀¹⟨Φ⟩_t dt, ⟨Φ⟩₀ = βN_Lw_L, ⟨Φ⟩₁ = −βN_Lw_{2L} — oberflächenextensiv, Integral muss bis O(10⁻³) aufheben (= verschwindende Grenzflächen-Freie-Energie des Klebens).
   - Neuer Negativbefund aus der Summen-Identität: symmetrisierte KL = βN_L(w_L + w_{2L}) ≈ 384βL³ (w ≈ 1 bei schwacher Kopplung), bei β̄ = 2^224 ≥ 10⁶⁹L³. P und Q sind zwingend weit entfernt ⇒ jeder Ansatz, der Q als kleine Störung von P behandelt (Pinsker, kleine KL, Störungsreihe in Φ), ist ausgeschlossen. Erforderliche relative Genauigkeit für D_KL(Q‖P): ln(450/449)/(192βL³) ≈ 4·10⁻⁷³/L³, mit L ≳ e^{cβ̄}.
   - Maxwell-Kontrolle: alle Identitäten gelten wörtlich für U(1) (∫e^{iθ}dθ = 0); D₄ wird dort nicht klein ⇒ Rahmen nicht diskriminierend; nicht-abelsche Information muss in der KL-Abschätzung stecken.
   - Was eine echte Abschätzung bräuchte: Kettenregel-Zerlegung von D_KL(Q‖P) über die Grenzflächen in lokale bedingte Terme, deren Summe exakt βN_Lw_L bis auf e^{−cL} reproduziert — das ist Clustering/eindeutiges Vakuum (D159), also der R3-Kern.
Urteil: Identitäten BEWIESEN (elementar); als R3-Hebel äquivalente Umformulierung; Negativbefund „KL zwingend ~ βL³“ festgehalten. R3 OFFEN, A OFFEN. DO-NOT-RE-ATTACK: Ansätze mit kleiner KL/Störung zwischen P und Q.

## D169 — Owner: Zentrumszerlegung; „topologische Klassen erzeugen keinen automatischen Defekt“ (2026-12-12)
Keine neue Verpflichtung; R2 unberührt.
1. Zählung ✓: 4V Links, |ker d₁| = |im d₀|·|H¹(T⁴;Z₂)| = 2^{V−1}·2⁴ = 2^{V+3}; |im d₁| = 2^{3V−3}; 2^{−4V}Σ_z F(d₁z) = 2^{−3V+3}Σ_{η∈im d₁}F(η) ✓. Konstantes F: Faktoren kürzen sich ✓.
2. Grenze des Tests (eigene Prüfung): konstantes F ist das ungeordnete (stark gekoppelte/konfinierende) Regime. Im entgegengesetzten Regime, F auf η ≡ +1 konzentriert (reine Z₂-Eichtheorie, β > β_c, dekonfiniert), gilt Z_L = 2^{3−3V}e^{6Vβ}·e^{Vc(β)+o(1)} ⇒ D₄ = 16(3 − 3V) − (3 − 48V) = 45 ⇒ lim D₄ = 45 log 2 = 15 log 8 ≈ 31.2 (= 16·4 log 2 − 4 log 2 aus H¹ minus 15 log 2 aus der globalen Zentrumseichung). ⇒ Topologische Klassen erzeugen den Defekt genau dann, wenn das Gewicht auf trivialem Fluss konzentriert ist, und nicht, wenn es gleichverteilt ist. „Widerlegt“ (Owner-Tabelle, letzte Zeile) ist zu stark; richtig ist Owner-Punkt 2: entscheidend ist die Gewichtung — und diese Gewichtung ist eine Konfinierungsfrage (Zentrumswirbel-/’t-Hooft-Fluss-Freie-Energie, D165).
3. SU(2): Zentrumsholonomien ±I liegen im zusammenhängenden Modulraum flacher Verbindungen (kommutierende Holonomien e^{iθσ₃} ∋ ±I) ⇒ keine getrennten Sektoren; in der Kleinbox erscheint der Defekt stattdessen als Nullmoden-Term (45/2)ln β̄ (D149, bedingt). Im großen Kasten ist die zentrumsrelevante Größe die Wirbel-Freie-Energie (D165).
4. Übrige Owner-Korrekturen ✓ übernommen: Clustering ist hinreichend, als notwendig nicht bewiesen (D168 „bräuchte“ ist so zu lesen); getrennte f-Schranken scheitern an Präzision (D158), nicht an Zirkularität; ungebrochene Zentrumssymmetrie allein genügt für R3 nicht bewiesen.
Urteil: Owner-Identität ✓; Schluss nur für das ungeordnete Regime gültig; Z₂-Kontrolle zeigt 45 log 2 im geordneten Regime. R3 OFFEN, A OFFEN.

## D170 — Owner: Einbettungsargument zurückgewiesen; präzisierte abstrakte Frage; Dimensionskontrolle (2026-12-12)
Keine neue Verpflichtung; R2 unberührt.
1. Owner-Punkte ✓: (a) Z₂ auf Links = 4D-Z₂-Eichtheorie, flache Multiplizität 2^{L⁴+3}, D₄ → 45 log 2 bei J → ∞, festem L (= D169). Bei festem großem J, L → ∞: Tieftemperatur-Clusterentwicklung (Standard, EXTERN) gibt dieselben 45 log 2 bis auf e^{−cL} — für Z₂ schließbar, für SU(2) irrelevant (endliche Gruppe). (b) −KΣ(TrU_ℓ)² nicht eichinvariant ✓. (c) Linkmarginal Haar ✓ (Eichtransformation an einem Endpunkt ⇒ Linksinvarianz der Randverteilung), P(U_ℓ ∈ {±I}) = 0 ✓.
2. Präzisierte Frage (Owner): 16 log Z_L − log Z_{2L} ≤ C(β)L^{−α} bei fester Kopplung aus lokaler Symmetrie + zusammenhängender kompakter einfacher Gruppe + geschlossenen Produktwechselwirkungen. Bezug ✓: R3 ist nach D149 genau eine Aussage bei fester Kopplung β̄ (plus kleine Aktivitäten) und großem L_p; jede Rate α > 0 genügt (es reicht ein L mit D₄ < ln(450/449)).
3. Kontrollen der Hypothesenmenge (eigene):
   - Positiv: 2D (D162, exponentiell), 4D SU(2) bei kleinem β (Clusterentwicklung, Standard).
   - Ausgeschlossen durch „einfach“: U(1) (masselos ⇒ D₄ → skalenfreie Konstante ≠ 0) ✓; durch „zusammenhängend“: Z₂ (45 log 2) ✓.
   - Gegenprobe Dimension: dieselben Hypothesen gelten für SU(2) in d = 5. Dort zeigt die Gittertheorie einen Bulk-Übergang (Creutz 1979, EMPIRISCH, Monte Carlo, EXTERN) mit nicht-konfinierender Schwachkopplungsphase (5D-YM IR-frei) ⇒ dort ist D₄ → 0 nicht zu erwarten. ⇒ Eine Herleitung aus den genannten Strukturmerkmalen allein, ohne d = 4-spezifische Eingabe (asymptotische Freiheit/Dimension), würde 5D-Konfinement mitbeweisen; sie muss die Dimension benutzen. Status der 5D-Aussage: empirische Evidenz, nicht bewiesen ⇒ Gegenprobe als starke Plausibilitätskontrolle, nicht als Widerlegung.
Urteil: Owner-Korrekturen ✓; abstrakte Frage um Dimensionsbedingung zu ergänzen (Prüfkriterium, keine Verpflichtung). R3 OFFEN, A OFFEN.

## D171 — Owner: Plakettenzentrum ≠ Linkzentrum; Fluktuationsschranken; RP; Frage nach unterscheidender Eigenschaft (2026-12-12)
Keine neue Verpflichtung; R2 unberührt.
1. AB = (iσ₁)(iσ₃) = iσ₂, BA = −iσ₂ ⇒ ABA⁻¹B⁻¹ = −I ✓. K → ∞ erzwingt U_P ∈ {±I}: flache SO(3)-Verbindungen mit Z₂-Flussklassen (η geschlossen, Klasse in H²(T⁴;Z₂) = Z₂⁶), nicht reine Z₂-Eichtheorie ⇒ 45 log 2 gilt nur für letztere ✓.
2. Fluktuationsschranke ✓: Link in 6 Plaketten, je Term Spannweite 2β ⇒ bedingte Dichte bzgl. Haar ≥ e^{−12β} (inf ≥ sup·e^{−12β}, inf ≤ 1 ≤ sup). |TrU| ≤ 1 ⇔ θ ∈ [π/3, 2π/3]; (2/π)∫sin²θ dθ = 1/3 + √3/(2π) = 0.6090 ✓. Gemischt: Spannweite je Plakette 4J + 4K ⇒ e^{−24(J+K)} ✓.
3. (TrU)² = 1 + χ₁ ✓; e^{Jχ_{1/2}+Kχ₁} hat für J, K ≥ 0 nichtnegative Charakterkoeffizienten ⇒ RP-Kriterium erfüllt ✓.
4. Zur gesuchten unterscheidenden Eigenschaft (eigene Einordnung):
   - Phasenbild der gemischten SU(2)-Wirkung (Bhanot–Creutz 1981, EMPIRISCH/EXTERN, nicht gelesen): die Übergangslinie, die bei K = ∞ vom Z₂-Übergang ausgeht, endet bei endlichem K in einem Endpunkt ⇒ alle Punkte mit endlichem (J,K) sind analytisch mit der Wilson-Achse verbunden; gleiche Kontinuumsphysik. Erwartung daher: kein permanenter Defekt bei endlichem K; topologische Ordnung (D₄ → 15 log k) nur bei K = ∞ (harte Nebenbedingung).
   - ⇒ Eine Eigenschaft, die e^{βχ_{1/2}} von e^{Jχ_{1/2}+Kχ₁} (K < ∞) trennt und nur erstere R3 erfüllen lässt, existiert nach dieser Evidenz vermutlich nicht. Die physikalisch erwartete Trennlinie ist: beschränkte Klassenfunktion mit endlicher Log-Oszillation (endliche Kopplungen, beide Wirkungen) vs. Nebenbedingung (K = ∞).
   - Vorschlag für die Prüfkriterien eines künftigen Mechanismus (keine Verpflichtung): (i) gilt für jede beschränkte Klassenfunktion mit nichtnegativen Charakterkoeffizienten in d = 4, (ii) versagt bei K = ∞ (Z₂-topologische Ordnung), (iii) versagt in d = 5 (D170), (iv) versagt für U(1) (Maxwell), (v) besteht G₂ (trivialer Zentrumsrest, Kontrolle laut Methodik).
Urteil: Owner-Punkte 1–3 ✓ (BEWIESEN, elementar); die Frage in Punkt 4 ist nach empirischer Evidenz falsch gestellt. Gemischtes „Gegenbeispiel“ bei endlichem K nicht bewiesen und vermutlich falsch. R3 OFFEN, A OFFEN.

## D172 — Owner: Frobenius–Schur-Vorzeichen, Twist-Mittelung als exakte Homologie-Projektion (2026-12-12)
Keine neue Verpflichtung; D154 unberührt. Eriksson (9.12.2026), Brydges–Giffen–Durhuus–Fröhlich 1986, Tomboulis–Yaffe-Verallgemeinerung 2009: EXTERN, nicht gelesen.
1. ν₂ ✓: Cayley–Hamilton U² − (TrU)U + I = 0 ⇒ TrU² = (TrU)² − 2; ∫(TrU)² = 1 ⇒ ν₂(SU(2)) = −1 (Fundamentaldarstellung pseudoreell). U(1): ∫e^{2iθ} = 0 ✓.
   Kontrolle (eigene): FS-Indikatoren der Fundamentaldarstellungen: SU(2), Sp(N): −1; SU(3) (N ≥ 3): 0 wie U(1); G₂ (7-dim), SO(3): +1. SU(3) und G₂ konfinieren (Clay verlangt jede kompakte einfache G). ⇒ Das Vorzeichen ν₂ = −1 trennt SU(2) von Maxwell, aber auch von SU(3); es kann nicht der tragende Lückenmechanismus sein (Zulassungskriterium D79 §16: tragende Eigenschaft muss für alle Lückengruppen vorliegen). Für SU(2) als Werkzeug zulässig, als Erklärung nicht.
2. Charakterentwicklung ✓ (= (2/β)Σ_n nI_n(β)χ_{(n−1)/2}); χ_j(−U) = (−1)^{2j}χ_j(U) ✓. Z_L(B) = Σ_Flächen w·(−1)^{⟨B,[S_½]⟩}, [S_½] ∈ H₂(T⁴;Z₂); (1/64)Σ_B(−1)^{⟨B,c⟩} = δ_{c,0} (nichtentartete Paarung H² × H₂ → Z₂) ⇒ Z̄_L projiziert exakt auf homologisch triviale halbzahlige Flächen ✓.
3. D₄ = 16 log Z̄_L − log Z̄_{2L} − 16 log r_L + log r_{2L}, r = Z̄/Z(0) = (1/64)(1 + Σ_{B≠0}Z(B)/Z(0)) ✓ (trivial aus Definition).
   Einordnung: r → 1 ⇔ alle Wirbel-Freien-Energien → 0 (’t-Hooft-Konfinement, symmetrischer Torus); r → 1/64 in der Kleinbox ⇒ r-Terme +15 log 64. Der r-Anteil ist genau die Tomboulis-Größe (Z(B)/Z(0)); Tomboulis–Yaffe kontrollieren Wilson-Schleifen DURCH Wirbel-Freie-Energie, beweisen deren Verschwinden bei schwacher Kopplung nicht; Tomboulis’ Abschlussversuch mit Ito–Seiler-Einwand (T093/D73, nicht wieder geöffnet). Der Z̄-Anteil hat dieselbe 16:1-Struktur wie D₄ selbst. ⇒ Zerlegung exakt, aber beide Teile offen; kein Hebel ohne neue Abschätzung von Z(B)/Z(0).
4. Holonomie-Beispiel ✓: U₁ ≡ e^{iπσ₃/L} konstant ⇒ alle Plaketten I, Holonomie −I, Wirkungskosten 0 (flacher Modulraum, vgl. D169 Punkt 3).
Urteil: Punkte 1–4 rechnerisch ✓; Mechanismus besteht Maxwell, aber nicht die SU(3)/G₂-Kontrolle als Erklärung; Twist-Zerlegung führt auf die Tomboulis-Größe. R3 OFFEN, A OFFEN.

## D173 — Owner: Korrektur der D171-Prüfkriterien (Phasenkoexistenz bei endlicher Kopplung); Konsolidierung (2026-12-12)
Keine neue Verpflichtung; D154 unberührt.
1. KORREKTUR zu D171 Punkt 4: „kein permanenter Defekt bei endlichem K“ ist zu stark. Auf der Linie erster Ordnung bei endlichem (J,K) (Bhanot–Creutz 1981; bestätigt Rinaldi–Lacagnina–Lucini–Patella–Rago, Endpunkt β_adj ≈ 1.25 — EMPIRISCH/EXTERN, nicht gelesen) koexistieren zwei Phasen; nach Borgs–Kotecký (periodische Z ≈ Σ_q e^{−f_qV}) ergibt Koexistenz von k Phasen D₄ → 15 log k (hier k = 2 ⇒ 15 log 2), wenn die BK-Voraussetzungen gelten. Analytische Verbundenheit um den Endpunkt herum sagt nichts über Punkte auf der Linie. Owner ✓.
2. van Enter–Shlosman (CMP 2005, EXTERN, nicht gelesen): rigorose Übergänge erster Ordnung für hinreichend nichtlineare Eichmodelle mit kontinuierlicher, auch nichtabelscher Symmetrie, d ≥ 3, via RP + Schachbrett. V_p = ((2 + χ_{1/2})/4)^p ∈ [0,1] ✓, nichtnegative Charakterkoeffizienten (Potenzen von 2 + χ_{1/2}) ✓, e^{βV_p} ebenso ✓. ⇒ Kriterium (i) „gilt für jede beschränkte Klassenfunktion mit nichtnegativen Charakterkoeffizienten“ ist falsch als universelle Forderung. Korrigierte Fassung: Mechanismus muss die konkrete Wirkung benutzen (Wilson bzw. effektive Stufe-0-Wirkung) und an Koexistenzpunkten versagen. Für R3 folgt: die effektive Stufe-0-Wirkung (Wilson + kleine Aktivitäten) darf bei β̄ nicht auf einer Koexistenzfläche liegen — für 4D-SU(2)-Wilson ist kein Bulk-Übergang bekannt (Crossover), Aktivitäten klein; Prüfpunkt, keine Verpflichtung.
3. T180 (theory/YM-T181…, T186 verweisen darauf) ✓ nachgerechnet: 1 − d_R⁻² = 0 (U(1)), 3/4 (SU(2)), 8/9 (SU(3)), 48/49 (G₂). T181 (Datei theory/YM-T181-commutator-observability-is-equivalent-to-the-gap-…) schließt die Kommutator-Faltung als Vergleichsoperator aus — wird nicht erneut vorgelegt ✓.
4. FS-Vorzeichen: G₂ (+1) und SU(3) (0) ⇒ kein universeller Mechanismus (= D172) ✓. D170 steht in protocol/RESEARCH-LOG.md Z. 4919ff. (nicht in Chats).
5. Owner-Konsolidierung übernommen: Zentrumsfluss (G₂), FS-Vorzeichen (G₂/SU(3)), lokale Kommutator-Kontraktion (T181), endliche Log-Oszillation und RP (Koexistenz möglich), lokale Haar-Integration (keine 4D/5D-Trennung) — jeweils nicht ausreichend. Gemeinsame Restanforderung: dimensionsabhängige nichtabelsche kollektive Dynamik.
Urteil: D171-Kriterium (i) korrigiert. R3 OFFEN, A OFFEN.

## D174 — Methodik: Zulassungsfilter VOR jeder Rechnung (Owner, 2026-12-12)
Kein mathematischer Befund. Erweiterung von D79 §16 um D170–D173: Ein R3-Mechanismus wird erst gerechnet, wenn er vorab (ohne Rechnung) besteht: SU(2), SU(3), G₂ ✓; versagt bei Maxwell und beweist kein 5D-Konfinement mit; versagt an Koexistenzpunkten (nutzt die konkrete Wirkung); erfasst die volle nichtlineare Wirkung; kontrolliert den absoluten Volumendefekt D₄; setzt keine Lücke/exponentielle Entkopplung voraus; wiederholt keine DO-NOT-RE-ATTACK-Richtung (D156–D173). Scheitert ein Punkt: Ablehnung in einer Zeile, keine D-Eintragung der Rechnung. R3 OFFEN, A OFFEN.
D174-Vorfilter 1 (Owner-Vorschlag „Kollisionsauflösung“, Erdős–Taylor-Schnittpunkte, A_N = A₀q^{I_N}): abgelehnt ohne Rechnung. Besteht Maxwell (q = 1) und 5D (endlich viele Schnitte); scheitert an (a) Kontrolle kritisches φ⁴₄: d = 4, logarithmisch viele Schnitte, trotzdem masselos/trivial (Aizenman–Duminil-Copin 2021, EXTERN) ⇒ Schnittzahl trennt nicht gegappt/gaplos; entscheidende d = 4-Eingabe ist das Vorzeichen der β-Funktion, nicht enthalten; (b) q < 1 pro Begegnung = lokale Haar-Kontraktion T180, als Vergleichsoperator durch T181 ausgeschlossen; festes q gibt in d = 4 nur A_N = N^{log q} (Potenzgesetz, keine Skala); (c) keine Abbildung auf D₄ bzw. die volle Wirkung. Erdős–Taylor (d ≤ 4 unendlich viele Schnitte, d = 4 kritisch mit EI_N ≍ log N) ✓ als Satz; Mechanismus DO-NOT-RE-ATTACK.
D174-Vorfilter 2 (Owner-Vorschlag „strukturtreue Interpolation L → 2L“): abgelehnt ohne Rechnung. Rahmen, kein Mechanismus: nennt keine tragende nicht-abelsche Eigenschaft, gilt wörtlich für Maxwell und 5D. Bereits vorhandene Formen: D168 (thermodynamische Integration H_t zwischen 16 Tori und großem Torus, D₄ = ∫⟨Φ⟩_t dt), D163/D167 (Kopplungsinterpolation, bei L ~ √β̄ falsifiziert), §15-„Fortsetzung zwischen Verdopplungen“ (D80, eingefroren), Tomboulis-interpolierende RG (T093/D73, nicht wieder öffnen). Schritt L → L+1 in Zeitrichtung = Transfermatrix-Spektralfrage (Owner-Regel: keine Spektralanalyse). Zerlegung von D₄ in Inkremente ist äquivalente Umformulierung. DO-NOT-RE-ATTACK.
D174-Vorfilter 3 (Owner „Reversible Conditional Reconstruction“): Identitäten ✓, aber identisch mit dem Purity-Bootstrap D67/D67.1 und dem gewichteten Purity-Kriterium (Z. 2164ff., D80/D87/D88 eingefroren). Nachgerechnet: Z_{2L}/Z_L² = 𝔼_Q e^{−C_L} (Umbenennung B₁ ↔ B₂, Q = Produkt zweier geschlossener L-Maße) ✓; mit M_L = Slab-Kern (≙ T^L) ist 𝔼_Q e^{−C_i} = Tr T^{2L}/(Tr T^L)² = Gibbs-Purity P_i; D₄ = 8δ₁ + 4δ₂ + 2δ₃ + δ₄ = −Σ w_i log P_i, w = (8,4,2,1) ✓ (Teleskop 16F₀ − F₄); Jensen −log 𝔼e^{−C} ≤ 𝔼C ✓ (Gibbs–Bogoliubov wie D168). C_i klein ⇔ M_L nahe Rang 1 ⇔ (λ₁/λ₀)^L klein = Transfermatrix-Lücke (Spektralfrage, Owner-Regel). Kein nicht-abelsches Merkmal; gilt wörtlich für Maxwell. ⇒ äquivalente Umformulierung, DO-NOT-RE-ATTACK.
D174-Vorfilter 4 (Owner: nichtabelsches Aharonov–Bohm-Caging, Ionenfalle 2026, EXTERN, nicht gelesen): Rechnungen ✓, als R3-Mechanismus abgelehnt. Nachgerechnet: T = ½[[−1,−1],[1,1]] ⇒ T² = 0 ✓. Für A, B ∈ SU(2): A†B + B†A = Tr(A†B)·I ⇒ (A+B)†(A+B) = (2 + Tr A†B)I ✓ ⇒ reelle Spanne von SU(2) = ℝ·SU(2) (Quaternionen) ⇒ T ≠ 0, T² = 0 mit reinen SU(2)-Pfaden unmöglich ✓. Vierpfad: n_i ∈ {(+++),(+−−),(−+−),(−−+)}/√3, iN·σ ∈ SU(2), Σ = 0 ✓ (Tetraeder); Auslöschung schon mit zwei Pfaden B = −A (Zentrum) möglich, vier Pfade nur für paarweise Nichtkommutativität nötig. Vorfilter: Einteilchentransport in festem Hintergrundfeld (keine Dynamik des Eichfelds), abelsches AB-Caging existiert ebenso (Photonik) ⇒ nicht diskriminierend; keine volle Wirkung, keine D₄-Kontrolle, keine Dimensionsabhängigkeit. Behauptung „Auslöschung nur abelsch“ steht in diesem Log nicht (vgl. D172: ν₂(SU(2)) = −1 vs. ν₂(U(1)) = 0). DO-NOT-RE-ATTACK.
D174-Vorfilter 5 (Owner: lokale XOR-Parität, Paartransport, Singulett-Erhaltung; Danieli et al. 2021, Di Liberto, Martinez et al., EXTERN, nicht gelesen): Rechnungen ✓, als R3-Mechanismus abgelehnt. Nachgerechnet: b = (s+d)/√2, c = (s−d)/√2 ⇒ b†²b² + c†²c² = ½[s†²s² + d†²d² + s†²d² + d†²s² + 4n_sn_d] ✓ (ungerade d-Potenzen heben sich; Δn_d ∈ {0, ±2} ⇔ Spiegelsymmetrie d → −d). M₂ = ¼Σ_jU_j⊗U_j = −(1/3)Σ_aσ_a⊗σ_a ✓ (Σ_j n_an_b = 4δ_ab für die Tetraeder-Vorzeichen); Eigenwerte Singulett +1, Triplett −1/3 ✓; (U⊗U)|S⟩ = |S⟩ für U ∈ SU(2) ✓. Z_pair = 2cosh βw ✓. Vorfilter: lokale Erhaltung [H,P_j] = 0 ist im Eichkontext das Gauß-Gesetz — gilt ebenso für Maxwell; neutrale Komposita (R⊗R̄ ∋ Invariante) existieren für jede Gruppe inkl. U(1); Z₂-Parität fehlt für G₂ (trivialer Zentrumsrest), das trotzdem konfiniert; Einteilchen-/Materiebild, keine Dynamik des reinen Eichfelds, keine D₄-Kontrolle. DO-NOT-RE-ATTACK.

## D175 — KORREKTUR (Owner, 2026-12-12): Reichweite der Ausschlüsse D174-VF4/VF5
Datierte Korrektur, Einträge VF4/VF5 bleiben stehen, ihr „DO-NOT-RE-ATTACK“ gilt nur eingeschränkt:
- Ausgeschlossen ist ausschließlich Einteilchen-Caging in extern vorgegebenen Eichfeldern (VF4) bzw. das Einteilchen-/Materie-Analogiebild als R3-Mechanismus (VF5).
- NICHT ausgeschlossen (ohne eigene mathematische Begründung): wechselwirkende Vielteilchensysteme, dynamische Eichfelder, nichtabelsche Tensorprodukt-Kompensation. Insbesondere bleibt die Struktur M₂ = −(1/3)Σ_aσ_a⊗σ_a (Singulett +1, Triplett −1/3; neutrale vs. nichtneutrale Kanäle durch interne nichtabelsche Struktur getrennt) offen und darf weiter untersucht werden.
- Allgemeine Regel für R3-EXCLUSIONS.md: Die Widerlegung einer physikalischen Realisierung schließt den zugrunde liegenden Mechanismus nicht aus; jeder Ausschluss nennt seine genaue Reichweite.
D175-Nachtrag (Owner „erneute Sabotage“, 2026-12-12): In VF5 gehen die Sätze „neutrale Komposita existieren für jede Gruppe inkl. U(1)“ und „Z₂-Parität fehlt für G₂“ über die Einteilchen-Reichweite hinaus und gelten als ~~zurückgenommen~~ für Vielteilchen-/Tensorprodukt-Kompensation: sie sind keine Ausschlussbegründung, sondern höchstens offene Kontrollfragen für eine spätere konstruktive Untersuchung. Dasselbe gilt für die Schlussbemerkung des Berichts zu D175.
