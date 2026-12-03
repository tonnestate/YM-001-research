# YM-001 knowledge graph (generated from ledger/registry.json — do not edit by hand)

363 nodes, 469 dependency edges. Status counts: BEWIESEN 220, OFFEN 50, WIDERLEGT 23, EXTERN BEHAUPTET 22, ZITAT 16, CITED 12, BEDINGT 8, BEDINGT BEWIESEN 7, DEFINED 3, NOT READ 1, NUMERISCH 1

## Open obligations

- **TARGET** — For every compact simple G a non-trivial quantum Yang-Mills theory exists on R^4 with mass gap Delta > 0.  (deps: T5.2, OBL-Omega, OBL-3, OBL-4, OBL-5, OBL-11)
- **OBL-Omega** — liminf m_lat(beta_n,L_n)/a_n >= c_G > 0 on a trajectory with beta_n -> inf, L_n a_n -> inf.  (deps: OBL-1, OBL-6, P3.11)
- **OBL-1** — d=4, SU(2): inf_L m_lat(beta,L) > 0 for every beta. [2026-12-02 T009: full-block Dobrushin/RvH contraction UV-obstructed (GFF); route continues as OBL-1a.]  (deps: OBL-14a, OBL-14b, OBL-14c, OBL-1a, OBL-1ab, OBL-1b, OBL-9b, T2.2, T5.3)
- **OBL-2** — limsup m_lat/a_n < inf on the same trajectory.  (deps: OBL-6)
- **OBL-5** — Limit is not generalised free and is Yang-Mills in the sense of JW, for every compact simple G. Existence part externally claimed (OpenAI 2026, unverified here).  (deps: OBL-3, P5.1)
- **OBL-6** — Bounds on all generated multi-staple terms, uniform in the number of steps, observables included.  (deps: C3.10, SRC-B)
- **OBL-7** — Extend T3.9(3) beyond SU(N), N<=6.  (deps: T3.9)
- **OBL-8** — Re-derive the correlation identity of T2.2 and the reconstruction step of T5.2 inside the programme. YM-T007: still unread at theorem level: vdBM94, Orland 2006/07, Cortes Cubero 2014, One-cube text, Balog et al. 1992.  (deps: T2.2, T5.2)
- **OBL-9b** — n=3, R={12,23}: gap with smallness of beta_13 independent of the large couplings; equals the weak-coupling end of the (2+1)D Hamiltonian theory.  (deps: T2-T3.4)
- **OBL-10** — Record the exact Lean target statement, limits and axioms of the OpenAI construction.  (deps: SRC-OAI)
- **OBL-11** — OBL-Omega must hold for every infinite-volume limit point of the external construction.  (deps: SRC-OAI, OBL-Omega, T5.2)
- **OBL-9a** — Wilson transfer operator, n=3, R={12,23}, equal large couplings: volume-uniform gap for beta_13 <= eps*m0. Route: adapt the polymer expansion of Yarotsky to T^N. Reduced form: volume-uniform |m(beta)-m0| <= C beta^2/m0. Partial (T4-C3.3): volume-uniform gap >= c min{gamma,1}/l proved for |beta|<=eps min{gamma,1}/l; rate is the edge gap, not m0; beta^2 form OFFEN.  (deps: T2-T3.4, T2-C3.5, T3-T2.1, T3-T4a.3, T3-P4a.2)
- **OBL-9c** — Unequal edge gaps: gap for lambda <= eps*m0 on the spin-network space, where the product structure is lost. Obstacle (YM-T004 §4): needs a signed polymer expansion on the spin-network basis; positive marking cannot see the loop gap. T4-P5.3: no beta-expansion converges uniformly in gamma_1/gamma_3 (width-1 loop band); needs non-perturbative treatment of that band. Free boundary only; periodic m0=min(2g1+2g3,L1 g1,L3 g3). YM-T005: true with sharp constant for Z2 width-1 strip at gamma_1=0 (two-kink reduction); SU(2) and width>=2 OFFEN. T5-T5.2: holds at the limit point gamma_1=0 for all widths and groups (up to log, cap min{.,1}); remaining part = OBL-9d.  (deps: T3-C3.2)
- **T5-C1.3** — Monotonicity of the gap in the confining field; holds in the check L<=10.  (deps: T5-T1.2)
- **OBL-9d** — Volume-uniform bound on lambda_1/lambda_0, uniform in gamma_1->0; ground state of T_lim not invariant under partial rotations. YM-T006: positive replica cuts reach only |beta|<=eps gamma_1/l_1 and gamma_1=0; window 0<gamma_1<~|beta| l_1 open; proposed route OBL-9e.  (deps: T5-T5.2)
- **OBL-9e** — R_{>x}(g)Omega_y approximated by operators localised near bond x, error C e^{-kappa r}||rho(g)-I||, uniform in chain length; proposed ingredient for OBL-9d. Precision (YM-T008): state form only (operator form false); norm of the excitation controlled by T8-C3, localisation and extensive summation OFFEN; template: Ogata index (finite groups, finite dim).  (deps: T6-P3.1, OBL-9e-a)
- **T9-P4.4** — Expected via interface coupling beta(a) and Gaussian harmonic response; needs uniform concentration near interface.  (deps: T9-C4.2)
- **OBL-1a** — Find coarse gauge-invariant variables + metrics: quasilocal specification uniform in a, RvH (3)/(4) with q<1 uniform in a, input false for U(1).  (deps: T9-P5.1, T9-P3.1)
- **OBL-9e-a** — Volume-uniform sum_{|alpha|=n}||(R-I)c_alpha|| <= A B^n; route: space-time polymer expansion with K3 exact (Kotecky-Preiss). Gives state quasilocality in reference model only; group-agnostic. [Classification 2026-12-02: strong-coupling-type convergent expansion (small magnetic beta, K3 exact); NOT a weak-coupling series, Dyson/renormalon divergence arguments do not apply.]  (deps: T10-P2, S-OS78)
- **OBL-1b** — Quantum energy floor from curvature of gauge-orbit space (nonabelian only; flat for U(1); holds for G2): prove regularised Bakry-Emery Ric >= kappa>0 for coarse block variables uniformly in a, combine with OBL-1a. Lattice analogue: SZZ23 (strong coupling only). [T013: weight must be marginal of Hamiltonian vacuum Omega^2 (ground-state transform), coarse scale forced by T13-P3.]  (deps: S-SINGER-ORBIT, S-MONDAL23, OBL-1a, T13-P2, T13-P3)
- **OBL-1ab** — (A) RG flow to g(ell*)=g* large (beyond Balaban); (B) coarse vacuum marginal quasilocal, |Hess U|<=delta C_A/4, small mixed Hessians; (C) gap >~ g*^2 C_A/(8 ell*) ~ Lambda. Maxwell fails (Ric=0, no AF).  (deps: OBL-1a, OBL-1b, S-OTTO-REZNIKOFF07, T13-P6.2)
- **OBL-1b-perc** — Good blocks Ric_BE/excess>=kappa on a set of bounded covering radius R (bounded transverse width of neutral set; percolation of neutral set allowed, T13-P12.1), weak dominance elsewhere => uniform gap (T13-P11.2). Walls must come from vacuum weight, not gauge compactness. Maxwell: weak dominance fails.  (deps: T13-P7.1, T13-P7.2, OBL-1ab)
- **T13-H15.3** — Anti-screening sign b0=11C_A/3>0 (group-agnostic, Maxwell wrong sign) gives one-loop minimum at B!=0; NO tachyon forces domains O(1/Lambda) with positive typical Hessian = Prop 11.1 input. One-loop heuristic only.  (deps: T13-P15.1, OBL-1b-perc)
- **OBL-14a** — Physical units, uniform in a.  (deps: T14-P4.1)
- **OBL-14b** — Needs one-scale=>all-scales lemma in averaged/bad-set L2 form (exists only in sup form).  (deps: T14-P4.1)
- **OBL-14c** — Required by T14-P4.2.  (deps: T14-P4.2)
- **T13-P30.4** — Small probability insufficient; BBCG08-type Lyapunov W with uniform theta,b required.  (deps: T13-P30.2, OBL-14c)
- **OBL-AC** — Anti-concentration of end radius: E|X_end| <= alpha sqrt(M)+beta, alpha<1  (deps: T15-P3.1)
- **OBL-ANG** — Global even/odd invariant angle <=1-eps plus conditional-independence substitute  (deps: T15-P5.4)
- **OBL-TENS** — uniform approximate tensorisation Var F <= K sum_i E Var_i(F|omega_{!=i}) on path space => even-sector gap >= delta/K  (deps: T20-C3.2, OBL-ANG)
- **OBL-SCALE** — necessary test case: Var(sum_i |X_i|^2) = O(n) (no global scale mode)  (deps: OBL-TENS-w, OBL-SCORE)
- **OBL-MIX** — uniform contraction of two-colour OU data-augmentation operator; t=inf version = path-form OBL-ANG (maximal correlation)  (deps: OBL-ANG, OBL-INFL, T24-P2b, T29-P2)
- **OBL-SCALE-loc** — Var(sum_i tr Sigma_i^{(L)}) = O(n): spatial correlation decay of time-window-local path observables, uniform in L~(log n)^{4/3}  (deps: T25-P5, OBL-ANG)
- **OBL-SPACE** — |Cov(trSigma_i^L,trSigma_j^L)| <= C exp(aL-bd/L^p): spatial transfer-operator decay for time-window observables  (deps: OBL-INFL, T26-P6)
- **OBL-INFL** — path-window (radial+angular) influence block matrix with summable expected powers; angular part bounded only by 2theta sqrt(C_ij R_ij), R_ij (parallel Green component) not in energy identity  (deps: T28-P4)
- **OBL-BLOCKGRAD** — volume-uniform gap for Luscher blocks with gradient coupling kappa|X_i-X_{i+1}|^2 (abelian control gapless); first verifiable transfer step  (deps: OBL-BLOCKGRAD-0, OBL-BLOCKGRAD-1, T30-W2)
- **OBL-BLOCKGRAD-1** — contraction of matrix-valued time-dependent composed photon mean map (repeated visits, path laws)  (deps: T32-P4)
- **OBL-CM** — Uniform-in-n Poincare inequality for Z_n = sqrt(n) Xbar / tail d > n^{19/8} of the Neumann series; environment mixing; mean map -> laws -> gap  (deps: T34-P3, T37-P3)
- **OBL-WINDOW** — Block-model gap for lambda = kappa g^{2/3} in [lambda0, O(1)]: realistic lambda0 or averaged mechanism (T032/T034) at lambda = O(1)  (deps: T36-P1, T36-P2)
- **OBL-POSBLOCK** — Positive product representation of renormalised block weights at fixed physical scale with bounded defect probability (replica cancellation survives block integration); P(A<->B) <= C exp(-m d_phys)  (deps: T35-P1)
- **OBL-GLOBAL** — PRIORITY 1 (owner 2026-12-03): block model Var_mu_n(F) <= C_{g,kappa} E_n(F) for ALL vacuum-orthogonal F, uniform in n, incl. nonlinear coupling of the three component fields | T038: block-model gap would NOT transfer to 4D (no Cartan gauge symmetry)  (deps: OBL-CM, T34-P3, T36-P1, OBL-WINDOW, T39-P2, T37-P3)
- **OBL-BRIDGE** — PRIORITY 2 (owner 2026-12-03): 4D Wilson theory ||T_hat_{a,L}^{ceil(l/a)}(1-Pi_0)|| <= q_G < 1 uniformly along the continuum trajectory and in L, via energetic blow-up after gauge quotient, Gauss law and renormalisation; plus totality and limit transfer (T033) | T038: local energetic blow-up refuted as mechanism (Ward, pure gauge); must use non-summable kernel / Cartan-centre disorder  (deps: T33-P1, T33-P3, T35-P1, T35-P3, OBL-POSBLOCK, T38-P3)
- **OBL-FLUX** — Node F1: OBL-BRIDGE on the full periodic Hilbert space needs E(e)-E(0) >= m uniformly in L >= L0; else restrict to e=0 or take L_t->inf first  (deps: OBL-BRIDGE)
- **OBL-GQXOR** — Gauge-compatible replica XOR (relative gauge fixing; Peierls-level saturation; G4 must fail for compact U(1) Coulomb phase)  (deps: OBL-POSBLOCK)
- **OBL-ACYL** — Branch B4 core: uniform column factorisation (A_cyl) of the 4D Wilson measure, uniform in a and L (spatial strong mixing)  (deps: OBL-BRIDGE)
- **OBL-BCYL** — Branch B4: column information loss (B_cyl) uniform in boundary data at fixed beta,b,l [T044: closed at fixed a (Doeblin); open uniformly in a]  (deps: OBL-BRIDGE)
- **OBL-DIS** — Projected-flux channel contraction sup_k <Psi_k,T^{2N}Psi_k> <= q_H^2||Psi_k||^2 uniform in a,L; implied by OBL-BRIDGE (necessary test)  (deps: OBL-BRIDGE)
- **OBL-WITTEN** — Route D: coercivity alpha_a/J_a >= c a^2 on all (incl. vertical) 1-forms at weak coupling, uniform in L (gauge obstruction)  (deps: OBL-BRIDGE)
- **OBL-PHYS** — TOP NODE: continuum connected correlations of a total family of local gauge-invariant observables decay with rate m>0, unique vacuum (OBL-BRIDGE is one sufficient route)  (deps: —)
- **OBL-WCYL** — Open core of B4: C* < inf uniformly in a,L for renormalised block-scale column coefficients  (deps: OBL-ACYL, OBL-BCYL)

## Dependency graph of the last theory files (T017–T021) and all obligations

```mermaid
graph LR
  OBL_C2["OBL-C2<br/>BEWIESEN"]
  OBL_ANG["OBL-ANG<br/>OFFEN"]
  OBL_K4["OBL-K4<br/>BEWIESEN"]
  T17_P1_1["T17-P1.1<br/>BEWIESEN"]
  T17_T2_1["T17-T2.1<br/>BEWIESEN"]
  T17_P2_2["T17-P2.2<br/>BEWIESEN"]
  T17_P3_1["T17-P3.1<br/>BEWIESEN"]
  T17_T3_2["T17-T3.2<br/>BEWIESEN"]
  T17_T3_4["T17-T3.4<br/>BEWIESEN"]
  OBL_SB["OBL-SB<br/>BEWIESEN"]
  T18_T1_3["T18-T1.3<br/>BEWIESEN"]
  T18_C2_1["T18-C2.1<br/>BEWIESEN"]
  T18_T2_2["T18-T2.2<br/>BEWIESEN"]
  T18_T2_3["T18-T2.3<br/>BEWIESEN"]
  T18_C2_5["T18-C2.5<br/>BEWIESEN"]
  T19_P1_1["T19-P1.1<br/>BEWIESEN"]
  T19_P1_2["T19-P1.2<br/>BEWIESEN"]
  T19_P1_3["T19-P1.3<br/>BEWIESEN"]
  T19_P1_4["T19-P1.4<br/>BEWIESEN"]
  T20_P1["T20-P1<br/>BEWIESEN"]
  T20_P2["T20-P2<br/>BEWIESEN"]
  T20_T3_1["T20-T3.1<br/>BEWIESEN"]
  T20_C3_2["T20-C3.2<br/>BEWIESEN"]
  OBL_TENS["OBL-TENS<br/>OFFEN"]
  T21_W0["T21-W0<br/>WIDERLEGT"]
  T21_P1["T21-P1<br/>BEWIESEN"]
  T21_P2["T21-P2<br/>BEWIESEN"]
  T21_P3["T21-P3<br/>BEWIESEN"]
  OBL_SCORE["OBL-SCORE<br/>BEWIESEN"]
  OBL_TENS_w["OBL-TENS-w<br/>WIDERLEGT"]
  T21_W5["T21-W5<br/>WIDERLEGT"]
  T15_P5_4 --> OBL_ANG
  T16_P2_3 --> OBL_K4
  T15_P2_3 --> T17_P1_1
  T15_P2_3 --> T17_T2_1
  T14_P10_2 --> T17_T2_1
  T17_P1_1 --> T17_P2_2
  T15_P2_1 --> T17_P3_1
  T17_P3_1 --> T17_T3_2
  T15_P2_3 --> T17_T3_2
  T17_T3_2 --> T17_T3_4
  T14_P10_2 --> T17_T3_4
  OBL_C2 --> T17_T3_4
  T17_T3_4 --> OBL_SB
  T14_P8_2 --> T18_T1_3
  T14_P10_3 --> T18_T1_3
  T18_T1_3 --> T18_C2_1
  T14_P10_2 --> T18_C2_1
  OBL_C2 --> T18_C2_1
  OBL_SB --> T18_C2_1
  T18_T1_3 --> T18_T2_2
  T18_T2_2 --> T18_T2_3
  T18_T2_3 --> T18_C2_5
  OBL_K4 --> T18_C2_5
  T16_P2_3 --> T18_C2_5
  T16_P1_1 --> T19_P1_1
  T19_P1_1 --> T19_P1_2
  T19_P1_1 --> T19_P1_3
  T19_P1_1 --> T19_P1_4
  T18_C2_5 --> T19_P1_4
  T14_P8_2 --> T20_P1
  T20_P1 --> T20_P2
  T20_P2 --> T20_T3_1
  T18_T2_3 --> T20_T3_1
  T19_P1_1 --> T20_T3_1
  T20_T3_1 --> T20_C3_2
  T19_P1_3 --> T20_C3_2
  T20_C3_2 --> OBL_TENS
  OBL_ANG --> OBL_TENS
  T19_P1_2 --> T21_W0
  T18_C2_5 --> T21_P1
  T21_P1 --> T21_P2
  T20_C3_2 --> T21_P3
  T21_P2 --> OBL_SCORE
  OBL_TENS --> OBL_SCORE
  T22_P4 --> OBL_TENS_w
  OBL_TENS --> OBL_TENS_w
  T21_P3 --> T21_W5
```

## All nodes

| id | type | status | statement | deps | file |
|---|---|---|---|---|---|
| TARGET | TARGET | OFFEN | For every compact simple G a non-trivial quantum Yang-Mills theory exists on R^4 with mass gap Delta > 0. | T5.2, OBL-Omega, OBL-3, OBL-4, OBL-5, OBL-11 |  |
| SRC-JW | SOURCE | CITED | Official problem description. |  |  |
| SRC-W | SOURCE | CITED | Lattice gauge theory, Wilson action. |  |  |
| SRC-OS | SOURCE | CITED | Reconstruction theorem from Euclidean axioms incl. reflection positivity and regularity. |  |  |
| SRC-OSe | SOURCE | CITED | Lattice gauge theory: reflection positivity, transfer matrix, convergent strong-coupling expansion (gap, area law) for small beta. |  |  |
| SRC-Lu | SOURCE | CITED | Self-adjoint strictly positive transfer matrix. |  |  |
| SRC-B | SOURCE | CITED | Block-averaging RG for lattice gauge theories, ultraviolet stability in d=3,4 at fixed physical volume. |  |  |
| SRC-FS | SOURCE | CITED | Massless (non-confining) phase of 4D U(1) lattice gauge theory at large beta. |  |  |
| SRC-M | SOURCE | CITED | Recursion equations; exact in d=2. |  |  |
| D1.1 | DEFINITION | DEFINED | K=(V,E,P;s,t,iota,boundary). |  |  |
| D1.2 | DEFINITION | DEFINED | a(Z/LZ)^4, \|V\|=L^4, \|E+\|=4L^4, \|P+\|=6L^4. | D1.1 |  |
| D1.4 | DEFINITION | DEFINED | Measure prod_p w(U_dp) prod_e dU_e / Z; hypergraph with variables E+ and hyperedges P+. | D1.1 |  |
| T1.5 | THEOREM | BEWIESEN | mu_Y independent of choices, gauge invariant, equals Wilson's measure on Lambda; H(Y) determines K. | D1.2, D1.4, SRC-W |  |
| T1.6 | THEOREM | BEWIESEN | C(A)^G is the closed span of spin networks; A/G = G^{b1}/Ad G; integrals of invariant f unchanged by tree gauge. | D1.4 |  |
| T2.2 | THEOREM | BEWIESEN | T is self-adjoint, compact, >= 0 with simple top eigenvalue; m_lat(beta,L) > 0 for all finite L. Correlation identity cited from OSe/Lu. | T1.6, SRC-OSe, SRC-Lu |  |
| P3.1 | PROPOSITION | BEWIESEN | Automorphisms, choices of representatives and integration order preserve everything. | T1.5 |  |
| C3.2 | COUNTEREXAMPLE | WIDERLEGT | Does not preserve holonomy classes for non-abelian G. |  |  |
| P3.3 | PROPOSITION | BEWIESEN | Measure-preserving; holonomies re-routed; RP as functional preserved. | T1.5 |  |
| C3.4 | COUNTEREXAMPLE | WIDERLEGT | Torus vs sphere attachment with equal cell counts: Z differs. |  |  |
| P3.5 | PROPOSITION | BEWIESEN | Blow-up is exact iff new cycles carry flat (delta) cells. | T1.6 |  |
| C3.6 | COUNTEREXAMPLE | WIDERLEGT | Twin edges decorrelate; not gauge twins. |  |  |
| P3.7 | PROPOSITION | BEWIESEN | Exact iff w1*w2=w; heat-kernel class closed; Wilson class not closed (SU(2), small beta). |  |  |
| T3.8 | THEOREM | BEWIESEN | Preserves all gauge-invariant expectations, RP, spectrum, gap. | T1.6 |  |
| T3.9 | THEOREM | BEWIESEN | Marginal factor Phi; Migdal closure for d=2; for SU(2), d>=3 a genuine >=4-staple interaction appears for all beta outside a discrete set. | SRC-M |  |
| C3.10 | COROLLARY | BEWIESEN | Recursive contraction is an exact RG; in d>=3 it leaves every nearest-cell class after one step. | T3.9, P3.3 |  |
| P3.11 | PROPOSITION | BEDINGT BEWIESEN | Rate in coarse units is b*m_lat; OBL-Omega equivalent to uniform unit-scale gap of effective theories. | T2.2, T3.9 |  |
| T4.1 | THEOREM | BEWIESEN | Eigenvalues (c_l/d_l)^L; m_lat = L min log(c_0 d_l/\|c_l\|) > 0, all compact G, all weights. | T3.9 |  |
| C4.2 | COROLLARY | BEWIESEN | m_lat/a = g^2 C2min l / 2 for all a. | T4.1 |  |
| P5.1 | PROPOSITION | BEDINGT BEWIESEN | Fixed beta < beta_0: m_lat/a -> infinity and all correlations at positive distance vanish. | SRC-OSe, T2.2 |  |
| T5.2 | THEOREM | BEDINGT BEWIESEN | RP passes to the limit for free; OS reconstruction; uniform clustering gives spec(H) in {0} u [c,inf). | T2.2, SRC-OS, SRC-JW |  |
| T5.3 | THEOREM | BEDINGT BEWIESEN | All of sections 1-3 hold for U(1), where the 4D gap fails at large beta; such arguments cannot prove OBL-1. | SRC-FS, T3.9, P3.1, P3.3, P3.5, T3.8 |  |
| OBL-Omega | OBLIGATION | OFFEN | liminf m_lat(beta_n,L_n)/a_n >= c_G > 0 on a trajectory with beta_n -> inf, L_n a_n -> inf. | OBL-1, OBL-6, P3.11 |  |
| OBL-1 | OBLIGATION | OFFEN | d=4, SU(2): inf_L m_lat(beta,L) > 0 for every beta. [2026-12-02 T009: full-block Dobrushin/RvH contraction UV-obstructed (GFF); route continues as OBL-1a.] | OBL-14a, OBL-14b, OBL-14c, OBL-1a, OBL-1ab, OBL-1b, OBL-9b, T2.2, T5.3 |  |
| OBL-2 | OBLIGATION | OFFEN | limsup m_lat/a_n < inf on the same trajectory. | OBL-6 |  |
| OBL-3 | OBLIGATION | EXTERN BEHAUPTET | Existence and OS regularity of limits of gauge-invariant correlation functions in infinite volume. | OBL-6, SRC-B, SRC-OAI |  |
| OBL-4 | OBLIGATION | EXTERN BEHAUPTET | Rotation invariance of the limit. | OBL-3 |  |
| OBL-5 | OBLIGATION | OFFEN | Limit is not generalised free and is Yang-Mills in the sense of JW, for every compact simple G. Existence part externally claimed (OpenAI 2026, unverified here). | OBL-3, P5.1 |  |
| OBL-6 | OBLIGATION | OFFEN | Bounds on all generated multi-staple terms, uniform in the number of steps, observables included. | C3.10, SRC-B |  |
| OBL-7 | OBLIGATION | OFFEN | Extend T3.9(3) beyond SU(N), N<=6. | T3.9 |  |
| OBL-8 | OBLIGATION | OFFEN | Re-derive the correlation identity of T2.2 and the reconstruction step of T5.2 inside the programme. YM-T007: still unread at theorem level: vdBM94, Orland 2006/07, Cortes Cubero 2014, One-cube text, Balog et al. 1992. | T2.2, T5.2 |  |
| SRC-OAI | SOURCE | CITED | Existence of 4D quantum Yang-Mills claimed and Lean-checked; mass gap and uniqueness of infinite-volume limit open. Not verified by us. |  |  |
| SRC-Sh26 | SOURCE | CITED | Anisotropic lattice YM: volume-uniform exponential decay when large orientations form a matching and the others are small. |  |  |
| SRC-SZZ | SOURCE | CITED | Log-Sobolev, Poincare, uniqueness, exponential decay for \|beta\| < 1/(16(d-1)). |  |  |
| SRC-PEND | SOURCE | NOT READ | On the import list; not yet read or verified. |  |  |
| T2-P3.1 | PROPOSITION | BEWIESEN | The large-orientation set R has every edge in <= 2 large plaquettes iff R is a matching; these are the hypotheses of Sh26. | D1.2 | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| T2-T3.2 | THEOREM | BEWIESEN | With small couplings 0 and R a matching, mu is a product of 2D YM measures; plaquette holonomies independent; all plaquette covariances vanish for every large coupling. | T2-P3.1, T1.6, T3.9 | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| T2-C3.3 | COROLLARY | BEWIESEN | From the proof as read (sections 2-3): integration along dual trees is contraction B on degree-1 edges; only Haar invariance and bounded Re chi are used, so it holds for all compact G incl. U(1). | T2-T3.2, T3.9, SRC-Sh26 | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| T2-P4.1 | PROPOSITION | BEWIESEN | Existence of H - Delta(I-P) = sum B*B is equivalent to the gap bound; content lies in uniformity. | T2.2, SRC-SZZ | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| OBL-9b | OBLIGATION | OFFEN | n=3, R={12,23}: gap with smallness of beta_13 independent of the large couplings; equals the weak-coupling end of the (2+1)D Hamiltonian theory. | T2-T3.4 | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| OBL-10 | OBLIGATION | OFFEN | Record the exact Lean target statement, limits and axioms of the OpenAI construction. | SRC-OAI | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| OBL-11 | OBLIGATION | OFFEN | OBL-Omega must hold for every infinite-volume limit point of the external construction. | SRC-OAI, OBL-Omega, T5.2 | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| T2-X1 | COUNTEREXAMPLE | WIDERLEGT | For R={12,23} the complex Grid x Path collapses completely; degree-4 edges need not be integrated. | T2-T3.2 | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| T2-T3.4 | THEOREM | BEWIESEN | Gap infinite iff Gamma is a forest; otherwise m0 = girth(Gamma) min_l log(1/r_l), tending to 0 at large coupling. | T1.6, T2.2 | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| T2-C3.5 | COROLLARY | BEWIESEN | Matching: unperturbed gap infinite, uniform perturbation possible. Non-matching: m0 = 4 min log(1/r_l) -> 0. | T2-T3.4, T2-P3.1, SRC-Sh26 | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| OBL-9a | OBLIGATION | OFFEN | Wilson transfer operator, n=3, R={12,23}, equal large couplings: volume-uniform gap for beta_13 <= eps*m0. Route: adapt the polymer expansion of Yarotsky to T^N. Reduced form: volume-uniform \|m(beta)-m0\| <= C beta^2/m0. Partial (T4-C3.3): volume-uniform gap >= c min{gamma,1}/l proved for \|beta\|<=eps min{gamma,1}/l; rate is the edge gap, not m0; beta^2 form OFFEN. | T2-T3.4, T2-C3.5, T3-T2.1, T3-T4a.3, T3-P4a.2 | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| T2-P4.2 | PROPOSITION | BEWIESEN | For a dense probe family, sum 2^-n <psi_n, e^{-tH} psi_n> <= C e^{-Delta t} iff spec(H) on the vacuum complement lies in [Delta, inf). Explicit for spin networks in the unperturbed model. | T5.2, T2-T3.4, T1.6 | theory/YM-T002-reorientation-spectral-gap-and-anisotropic-contraction-2026-12-02.md |
| SRC-Y | SOURCE | CITED | Gap stability and exponential clustering for relatively bounded perturbations of classical (product) lattice systems; continuous time only. |  | theory/YM-T003-gap-stability-yarotsky-and-nonabelian-indicator-2026-12-02.md |
| T3-T2.1 | THEOREM | BEDINGT BEWIESEN | Hypotheses of Yarotsky Thm 1 verified (alpha=0, beta=2 lambda/gamma); gap also on the gauge-invariant space. All compact Lie G incl. U(1). | SRC-Y, T1.6 | theory/YM-T003-gap-stability-yarotsky-and-nonabelian-indicator-2026-12-02.md |
| T3-P3.1 | PROPOSITION | BEWIESEN | m0 = min over admissible labellings of sum_e log(1/r^e); planar grid, heat kernel: 2 gamma_1 + 2 gamma_3. | T2-T3.4 | theory/YM-T003-gap-stability-yarotsky-and-nonabelian-indicator-2026-12-02.md |
| T3-C3.2 | COROLLARY | BEWIESEN | min(gamma_1,gamma_3) vs 2 gamma_1 + 2 gamma_3; Yarotsky needs smallness relative to the former. | T3-P3.1, T3-T2.1 | theory/YM-T003-gap-stability-yarotsky-and-nonabelian-indicator-2026-12-02.md |
| T3-P4.1 | PROPOSITION | BEWIESEN | Haar mean of D_rho = 1 - 1/d^2; zero for abelian groups. | C3.4 | theory/YM-T003-gap-stability-yarotsky-and-nonabelian-indicator-2026-12-02.md |
| T3-X4.2 | COUNTEREXAMPLE | WIDERLEGT | 4D Z_2 gauge theory decays exponentially at weak coupling (cited, unread); channel coupling is not necessary for a gap. | T3-P4.1 | theory/YM-T003-gap-stability-yarotsky-and-nonabelian-indicator-2026-12-02.md |
| OBL-9c | OBLIGATION | OFFEN | Unequal edge gaps: gap for lambda <= eps*m0 on the spin-network space, where the product structure is lost. Obstacle (YM-T004 §4): needs a signed polymer expansion on the spin-network basis; positive marking cannot see the loop gap. T4-P5.3: no beta-expansion converges uniformly in gamma_1/gamma_3 (width-1 loop band); needs non-perturbative treatment of that band. Free boundary only; periodic m0=min(2g1+2g3,L1 g1,L3 g3). YM-T005: true with sharp constant for Z2 width-1 strip at gamma_1=0 (two-kink reduction); SU(2) and width>=2 OFFEN. T5-T5.2: holds at the limit point gamma_1=0 for all widths and groups (up to log, cap min{.,1}); remaining part = OBL-9d. | T3-C3.2 | theory/YM-T003-gap-stability-yarotsky-and-nonabelian-indicator-2026-12-02.md |
| T3-P4.4 | PROPOSITION | BEWIESEN | Hessian of the Wilson action at the trivial configuration = (beta/N) d*d; smallest non-zero eigenvalue (beta/N) 4 sin^2(pi/L) -> 0, multiplicity (n-1) dim G. | D1.2, T5.3 | theory/YM-T003-gap-stability-yarotsky-and-nonabelian-indicator-2026-12-02.md |
| T3-P4a.1 | PROPOSITION | BEWIESEN | Multiplication by tr U_p shifts the spin parity q by the boundary of p (mod 2). | T1.6 | theory/YM-T003-gap-stability-yarotsky-and-nonabelian-indicator-2026-12-02.md |
| T3-P4a.2 | PROPOSITION | BEWIESEN | E_1 is spanned by the elementary plaquette loops; the magnetic term has no matrix elements inside E_1 and zero vacuum expectation. | T2-T3.4, T3-P4a.1 | theory/YM-T003-gap-stability-yarotsky-and-nonabelian-indicator-2026-12-02.md |
| T3-T4a.3 | THEOREM | BEWIESEN | A centre flip sigma conjugates T_beta to T_-beta; m(beta)=m(-beta), m'(0)=0, all odd orders vanish (finite volume). | T3-P4a.1, T2-T3.4 | theory/YM-T003-gap-stability-yarotsky-and-nonabelian-indicator-2026-12-02.md |
| T4-L1.1 | PROPOSITION | BEWIESEN | If Cov_n(f,f)<=C_f rho^n for all continuous f and even n (C_f may depend on volume) then lambda_1/lambda_0<=rho. |  | theory/YM-T004-volume-uniform-transfer-gap-replica-cut-2026-12-02.md |
| T4-L2.1 | PROPOSITION | BEWIESEN | \|Cov_n(f,g)\|<=2\|f\|\|g\| P(slice 0 connected to slice n) in the two-copy marking graph. | T4-L1.1 | theory/YM-T004-volume-uniform-transfer-gap-replica-cut-2026-12-02.md |
| T4-T2.2 | THEOREM | BEWIESEN | If 2*Delta*(1-e^{-4\|beta\|})<1-sqrt(p_t), p_t=1-(min k/max k)^2, then lambda_1/lambda_0<=sqrt(p_t) for every finite complex. | T4-L2.1 | theory/YM-T004-volume-uniform-transfer-gap-replica-cut-2026-12-02.md |
| T4-T3.2 | THEOREM | BEWIESEN | Block length b: if 4D(1-e^{-4\|beta\|(b+1)})<x(1-x)/2, x=sqrt(p_L(b)), then m(beta)>=log(1/p_L)/(2b). | T4-L2.1 | theory/YM-T004-volume-uniform-transfer-gap-replica-cut-2026-12-02.md |
| T4-C3.3 | COROLLARY | BEWIESEN | l=1+log+(4(k(1)-1)); every compact group; also on the gauge-invariant subspace. Resolves Obstacle A of YM-T003 (discrete time, infinite-dimensional local spaces). | T4-T3.2, T3-T2.1 | theory/YM-T004-volume-uniform-transfer-gap-replica-cut-2026-12-02.md |
| T4-C5.1 | COROLLARY | BEWIESEN | \|\|That^b P_perp\|\|<=4/5 for b~l/gamma, \|beta\|<=1/(400D(b+1)); relative to m0 OFFEN. | T4-C3.3 | theory/YM-T004-volume-uniform-transfer-gap-replica-cut-2026-12-02.md |
| T4-P5.3 | PROPOSITION | BEWIESEN | Two-plaquette strip: m=m0-beta^2 a^2/gamma_1 (1+o(1)); Z2 a=1 verified exactly, SU(2) a=1/4 derived. | T3-P4a.2, T3-P3.1 | theory/YM-T004-volume-uniform-transfer-gap-replica-cut-2026-12-02.md |
| T4-X5.3 | COUNTEREXAMPLE | WIDERLEGT | \|m-m0\|<=C beta^2/m0 with C independent of gamma_1/gamma_3 is false; correct scale beta^2/gamma_min. | T4-P5.3 | theory/YM-T004-volume-uniform-transfer-gap-replica-cut-2026-12-02.md |
| T5-P1.1 | PROPOSITION | BEWIESEN | Width-1 strip, Z2: T_beta is the 2D Ising strip transfer matrix, J=gamma_3/2, K*=beta, field gamma_1, + boundaries. | T2-T3.4 | theory/YM-T005-width-one-loop-band-exact-ising-reduction-2026-12-02.md |
| T5-T1.2 | THEOREM | BEDINGT BEWIESEN | m(beta)>=2 gamma_3-4\|beta\| for all L, equality as L->inf (Onsager/Kaufman from memory; boundary bound states excluded only numerically, L<=10). | T5-P1.1 | theory/YM-T005-width-one-loop-band-exact-ising-reduction-2026-12-02.md |
| T5-C1.3 | OBLIGATION | OFFEN | Monotonicity of the gap in the confining field; holds in the check L<=10. | T5-T1.2 | theory/YM-T005-width-one-loop-band-exact-ising-reduction-2026-12-02.md |
| T5-P5.1 | PROPOSITION | BEWIESEN | U_h=1 on the horizontal forest; W_p two-site in V; K_h=int k_1(g)R_h(g); \|\|[W,R_h(g)]\|\|<=4; K_3 commutes with K_1. |  | theory/YM-T005-width-one-loop-band-exact-ising-reduction-2026-12-02.md |
| T5-T5.2 | THEOREM | BEWIESEN | T_lim=K_3^{1/2}e^{beta W}K_3^{1/2} factorises over rows into principal-chiral chains; m_lim>=c min{gamma_3,1}/l_3 for \|beta\|<=eps min{gamma_3,1}/l_3, all sizes, all compact G. | T5-P5.1, T4-C3.3 | theory/YM-T005-width-one-loop-band-exact-ising-reduction-2026-12-02.md |
| OBL-9d | OBLIGATION | OFFEN | Volume-uniform bound on lambda_1/lambda_0, uniform in gamma_1->0; ground state of T_lim not invariant under partial rotations. YM-T006: positive replica cuts reach only \|beta\|<=eps gamma_1/l_1 and gamma_1=0; window 0<gamma_1<~\|beta\| l_1 open; proposed route OBL-9e. | T5-T5.2 | theory/YM-T005-width-one-loop-band-exact-ising-reduction-2026-12-02.md |
| T6-P1.1 | PROPOSITION | BEWIESEN | \|\|[W,K_h]\|\|<=2sqrt2 sqrt(1-e^{-g1}), \|\|[W,[W,K_h]]\|\|<=8(1-e^{-g1}) (SU(2) fund.); owner's 4sqrt(1-r), 16(1-r) correct; extensive when summed. | T5-P5.1 | theory/YM-T006-commutator-bounds-half-chain-twists-2026-12-02.md |
| T6-P2.1 | PROPOSITION | BEWIESEN | P_B W P_B = A_B/4, norm (cos(pi/(L+2))+cos(2pi/(L+2)))/2; P_B(H0-bW)P_B>=m0-\|b\|; \|\|Q_B W P_B\|\|>=sqrt(L-3)/2. | T4-P5.3 | theory/YM-T006-commutator-bounds-half-chain-twists-2026-12-02.md |
| T6-P3.1 | PROPOSITION | BEWIESEN | T_lim chains have global left/right symmetry; R_h(g)=half-chain right action on row y times half-chain left action on row y-1; twist differs from symmetry at one bond. | T5-T5.2, T5-P5.1 | theory/YM-T006-commutator-bounds-half-chain-twists-2026-12-02.md |
| T6-P5.1 | PROPOSITION | BEDINGT BEWIESEN | Truncated flux correlations non-increasing in gamma_1; decay rate >= 2gamma_3-4\|beta\| for all gamma_1, L. Gap needs visibility of the first excited state (OFFEN). | T5-P1.1, T5-T1.2 | theory/YM-T006-commutator-bounds-half-chain-twists-2026-12-02.md |
| OBL-9e | OBLIGATION | OFFEN | R_{>x}(g)Omega_y approximated by operators localised near bond x, error C e^{-kappa r}\|\|rho(g)-I\|\|, uniform in chain length; proposed ingredient for OBL-9d. Precision (YM-T008): state form only (operator form false); norm of the excitation controlled by T8-C3, localisation and extensive summation OFFEN; template: Ogata index (finite groups, finite dim). | T6-P3.1, OBL-9e-a | theory/YM-T006-commutator-bounds-half-chain-twists-2026-12-02.md |
| S-SHEN-R4 | SOURCE | BEWIESEN | Verified verbatim in the TeX source; same regime as OBL-9c/9d. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| S-VDBM94 | SOURCE | ZITAT | Method source of the replica cut (YM-T004 Lemma 2.1); not read in full. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| S-ONECUBE | SOURCE | EXTERN BEHAUPTET | Strong-coupling lattice gap claimed; continuum conditional on their bound (A), stated open; not peer reviewed; README only. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| S-ORLAND | SOURCE | EXTERN BEHAUPTET | Form-factor perturbation theory; not rigorous; abstracts only. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| T7-P3 | PROPOSITION | BEWIESEN | \|\|T⊗T on wedge^2\|\| = lambda0*lambda1; replica covariance is a matrix element on the antisymmetric part; no new estimate. | T4-L2.1 | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| T7-P5.1 | PROPOSITION | BEWIESEN | Half-integer support of a spin network is a Z2-cycle; T splits over H_1(K_sp;Z2); free boundary one sector, torus = torelon sectors. | T3-P4a.1 | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| T7-P6.1 | PROPOSITION | BEWIESEN | Elementary spectral bound for one Hamiltonian with discrete spectrum. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| T7-X6.2 | COUNTEREXAMPLE | WIDERLEGT | Maxwell on a small box satisfies Z_exc<=q uniformly in the cutoff; in large boxes Z_exc->inf for every theory. Transfer box->infinite volume is the content. | T7-P6.1 | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| S-ONESCALE | SOURCE | EXTERN BEHAUPTET | Same programme as One-cube (log(63/32)); bound open at weak coupling; abstract only. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| T8-P1 | PROPOSITION | BEWIESEN | e^{-delta}T0<=R T0 R*<=e^{delta}T0, delta<=2\|beta\|\|\|rho(g)-I\|\|, independent of length. | T6-P1.1, T5-T5.2 | theory/YM-T008-half-chain-twist-vacuum-excitation-2026-12-02.md |
| T8-P2 | PROPOSITION | BEWIESEN | \|\|P_perp R Omega0\|\|<=(e^delta-1)/(1-e^{-m}), m = full-space (single-chain) gap since R does not preserve the physical space. | T8-P1 | theory/YM-T008-half-chain-twist-vacuum-excitation-2026-12-02.md |
| T8-C3 | COROLLARY | BEWIESEN | int k1 \|\|P_perp R Omega0\|\|^2 <= 8e^{8\|beta\|}beta^2(1-e^{-gamma_1})/(1-e^{-m})^2; \|\|P_perp K_e Omega0\|\| = O(\|beta\| sqrt(gamma_1)). | T8-P2 | theory/YM-T008-half-chain-twist-vacuum-excitation-2026-12-02.md |
| S-RVH14 | SOURCE | ZITAT | arXiv:1308.4117 Thm 2.4 (arbitrary metrics eta_i, covers, weights), Cor 2.6 (1)-(6), one-sided Thm 2.9; uniqueness necessary. |  | theory/YM-T009-block-to-infinite-volume-dobrushin-rvh-uv-obstruction-2026-12-02.md |
| T9-P2.1 | PROPOSITION | BEWIESEN | RvH (3) with q<1, range r => \|Cov(f,g)\| <= const q^{d/r}/(1-q); rate >= -log q/(r ell). Sufficient criterion only. | S-RVH14 | theory/YM-T009-block-to-infinite-volume-dobrushin-rvh-uv-obstruction-2026-12-02.md |
| T9-P3.1 | PROPOSITION | BEWIESEN | Non-compact 4D Maxwell: F-F ~ r^-4, so no blocks/metrics satisfy RvH hypotheses; compact U(1) via Froehlich-Spencer. YM proof must use input false for U(1); centre alone insufficient (G2,F4,E8). | T9-P2.1 | theory/YM-T009-block-to-infinite-volume-dobrushin-rvh-uv-obstruction-2026-12-02.md |
| T9-P4.1 | PROPOSITION | BEWIESEN | Massive lattice GFF, blocks side L=ell/a, l_inf block metric: R_ij = sup_u P_u(exit via face) >= 1-eps(L), eps->0 at fixed m ell. | S-RVH14 | theory/YM-T009-block-to-infinite-volume-dobrushin-rvh-uv-obstruction-2026-12-02.md |
| T9-C4.2 | COROLLARY | BEWIESEN | sum_j R_ij >= 2d(1-eps)>1, \|\|R^n\|\| grows; all RvH conditions fail although clustering at rate m holds. l^p metrics: R_ij >= (cL)^{1/p}/2 -> inf. | T9-P4.1 | theory/YM-T009-block-to-infinite-volume-dobrushin-rvh-uv-obstruction-2026-12-02.md |
| T9-P4.4 | PROPOSITION | OFFEN | Expected via interface coupling beta(a) and Gaussian harmonic response; needs uniform concentration near interface. | T9-C4.2 | theory/YM-T009-block-to-infinite-volume-dobrushin-rvh-uv-obstruction-2026-12-02.md |
| T9-P5.1 | PROPOSITION | BEWIESEN | GFF has no gauge redundancy and shows the obstruction; only coarse variables can; for YM that is Balaban-type quasilocality (OBL-1a). | T9-C4.2 | theory/YM-T009-block-to-infinite-volume-dobrushin-rvh-uv-obstruction-2026-12-02.md |
| OBL-1a | OBLIGATION | OFFEN | Find coarse gauge-invariant variables + metrics: quasilocal specification uniform in a, RvH (3)/(4) with q<1 uniform in a, input false for U(1). | T9-P5.1, T9-P3.1 | theory/YM-T009-block-to-infinite-volume-dobrushin-rvh-uv-obstruction-2026-12-02.md |
| T10-P1 | PROPOSITION | BEWIESEN | Omega0'(0)=r3/(1-r3^2) W; (R-I)Omega0'(0) supported on <=2 cut plaquettes. | T8-P2 | theory/YM-T010-order-by-order-localisation-twist-response-2026-12-02.md |
| T10-P2 | PROPOSITION | BEWIESEN | Taylor coefficients of log Omega0: local, vanish on disconnected supports, (R-I)c_alpha=0 off the cut; order n within distance n. | T10-P1 | theory/YM-T010-order-by-order-localisation-twist-response-2026-12-02.md |
| OBL-9e-a | OBLIGATION | OFFEN | Volume-uniform sum_{\|alpha\|=n}\|\|(R-I)c_alpha\|\| <= A B^n; route: space-time polymer expansion with K3 exact (Kotecky-Preiss). Gives state quasilocality in reference model only; group-agnostic. [Classification 2026-12-02: strong-coupling-type convergent expansion (small magnetic beta, K3 exact); NOT a weak-coupling series, Dyson/renormalon divergence arguments do not apply.] | T10-P2, S-OS78 | theory/YM-T010-order-by-order-localisation-twist-response-2026-12-02.md |
| T11-P1.1 | PROPOSITION | BEWIESEN | Central k1 + Schur: int k1 DeltaW_g = (r1-1)W_cut; int k1\|\|rho-I\|\|^2 <= 2N(1-r1). | T8-P1 | theory/YM-T011-averaged-twist-linear-gamma1-and-screening-vs-gap-2026-12-02.md |
| T11-P2.1 | PROPOSITION | BEWIESEN | \|\|[K_e,T0]Omega0\|\|/lambda0 <= C(beta,m_full)(1-r1), C=2\|b\|+4b^2e^{4\|b\|}+8sqrt2 b^2e^{8\|b\|}/(1-e^{-m}) (SU(2)). | T11-P1.1, T8-P2 | theory/YM-T011-averaged-twist-linear-gamma1-and-screening-vs-gap-2026-12-02.md |
| T11-C3.1 | COROLLARY | BEWIESEN | \|\|P_perp K_e Omega0\|\| <= C gamma1/(1-e^{-m_phys}); volume uniform; group-agnostic. | T11-P2.1 | theory/YM-T011-averaged-twist-linear-gamma1-and-screening-vs-gap-2026-12-02.md |
| T11-P4.1 | PROPOSITION | BEWIESEN | rho=2E on (0,1): chi(0)=2, C(t)~2/t^2; plus: trace anomaly != gap (QED, massless QCD). |  | theory/YM-T011-averaged-twist-linear-gamma1-and-screening-vs-gap-2026-12-02.md |
| S-SINGER-ORBIT | SOURCE | EXTERN BEHAUPTET | O'Neill term 3/4\|[X,Y]_vert\|^2 >0 only nonabelian; Ricci not trace class, zeta-regularisation proposed; Lichnerowicz gap heuristic. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| S-MONDAL23 | SOURCE | EXTERN BEHAUPTET | Conditional on existence of quantised YM and positivity of regularised BE curvature; not consensus. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| S-KARABALI-NAIR | SOURCE | EXTERN BEHAUPTET | Gauge-invariant H=M^dagger M; gap from measure on orbit space; 2+1D only, non-rigorous. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| S-OPENAI-YM-EXIST | SOURCE | EXTERN BEHAUPTET | Existence of pure YM claimed and committee-validated for existence criterion; mass gap not covered; public target omits some lattice links. To read on theorem level (OS axioms? volume? group?). |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| OBL-1b | OBLIGATION | OFFEN | Quantum energy floor from curvature of gauge-orbit space (nonabelian only; flat for U(1); holds for G2): prove regularised Bakry-Emery Ric >= kappa>0 for coarse block variables uniformly in a, combine with OBL-1a. Lattice analogue: SZZ23 (strong coupling only). [T013: weight must be marginal of Hamiltonian vacuum Omega^2 (ground-state transform), coarse scale forced by T13-P3.] | S-SINGER-ORBIT, S-MONDAL23, OBL-1a, T13-P2, T13-P3 | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| S-OS78 | SOURCE | ZITAT | Ann. Phys. 110 (1978): lattice gauge theories, analyticity in infinite volume and mass gap / confinement for sufficiently strong coupling (small beta). Template for OBL-9e-a (polymer expansion in small magnetic coupling). |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| S-FREDENHAGEN85 | SOURCE | ZITAT | CMP 97 (1985): in relativistic QFT a mass gap implies exponential decay of spacelike vacuum correlations. Transport/response formulations are equivalent criteria, not new inputs. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| S-GKSW14 | SOURCE | EXTERN BEHAUPTET | Photon = Goldstone of spontaneously broken continuous U(1) 1-form symmetry (protected massless mode). Pure SU(N): only discrete Z_N 1-form; G2: none. Absence of protection is necessary, not sufficient, for a gap. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| S-OPENAI-D7 | SOURCE | EXTERN BEHAUPTET | Low-energy spectral weight bound uniform over phases; Euclidean decay <= 2M/t^2. | S-OPENAI-YM-EXIST | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P1.1 | PROPOSITION | BEWIESEN | Free scalar mu~u^2, Maxwell F mu~u^4: D7 carries no gap information. | S-OPENAI-D7 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P2 | PROPOSITION | BEWIESEN | H-E0 = Omega (g^2/2a)(-L) Omega^{-1}, U=-2logOmega; CD(kappa) => gap >= g^2 kappa/(2a). Physical H, not artificial Langevin. |  | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P3 | PROPOSITION | BEWIESEN | Finite continuum gap => kappa_a <= 2a Delta/g^2 -> 0; vacuum far from log-concave; Maxwell kappa=0. Forces coarse-scale OBL-1b. | T13-P2 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P5 | PROPOSITION | BEWIESEN | sum_a\|\|[T_a,X]\|\|^2=C_A\|\|X\|\|^2 equals 4 Ric_G; Gauss law kills vertex Casimirs; link gap lambda_1>0 also for U(1); compact U(1) gapped at strong coupling; discrimination only at weak coupling via Ric jointly with Hess U = OBL-1b. Bulk transitions w/o symmetry breaking exist: OBL-1 continuation along one trajectory. | T13-P2, T13-P3, S-OS78 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P6.2 | PROPOSITION | BEDINGT | BE with kappa~C_A/4 => Var(IR mode)<=1/kappa, contradicts perturbative g^2/(2\|k\|a): vacuum non-log-concave at level C_A/4. [Corrected: does not imply multi-well; mechanism OPEN.] | T13-P3, T13-P5 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| S-OTTO-REZNIKOFF07 | SOURCE | ZITAT | Uniform conditional LSI + small mixed Hessians => LSI: Dobrushin x Bakry-Emery in one theorem; R^n setting. |  | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| S-BB-POLCHINSKI | SOURCE | EXTERN BEHAUPTET | Linear fields with Gaussian decomposition; no compact-group gauge version known. |  | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| OBL-1ab | OBLIGATION | OFFEN | (A) RG flow to g(ell*)=g* large (beyond Balaban); (B) coarse vacuum marginal quasilocal, \|Hess U\|<=delta C_A/4, small mixed Hessians; (C) gap >~ g*^2 C_A/(8 ell*) ~ Lambda. Maxwell fails (Ric=0, no AF). | OBL-1a, OBL-1b, S-OTTO-REZNIKOFF07, T13-P6.2 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P7.1 | PROPOSITION | BEWIESEN | Zhong-Yang pi^2/D^2 with D~sqrt\|E\| -> 0; uniform gaps without curvature come from tensorization; Ric of normalised collective direction stays C_A/4 (U(1): 0). | T13-P5 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P7.2 | PROPOSITION | BEWIESEN | lambda int\|grad f\|^2 >= int Ric_BE + int\|Hess f\|^2; affine test functions (Maxwell IR modes) gain nothing; helps only where flat directions close up. | T13-P2 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| OBL-1b-perc | OBLIGATION | OFFEN | Good blocks Ric_BE/excess>=kappa on a set of bounded covering radius R (bounded transverse width of neutral set; percolation of neutral set allowed, T13-P12.1), weak dominance elsewhere => uniform gap (T13-P11.2). Walls must come from vacuum weight, not gauge compactness. Maxwell: weak dominance fails. | T13-P7.1, T13-P7.2, OBL-1ab | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P8.1 | PROPOSITION | BEWIESEN | Fourier split lossless (U_xy=0); mixed soft/hard gives 2sh/(s+h)->0 as s->0: linear coarse-graining cannot stiffen soft directions. | T13-P5 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P8.2 | PROPOSITION | BEDINGT | Haar Jacobian gives +C_A/12 Hessian per link (curvature in flat coords); cancelled order by order by fluctuations (measure term/Ward identity, Pi_T(0)=0); running coupling softens IR. Lifting can only be non-perturbative. | T13-P8.1, T13-P5 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P9 | PROPOSITION | BEWIESEN | Sectional curvatures >=0 (O'Neill) => Ric(v,v)=0 implies R(v,.,.,v)=0. Scalar Bochner involves only Ric(_BE); Weyl-type curvature only diameter bounds. Nonlinearity (light-by-light) keeps photon massless. | T13-P7.1, T13-P8.2 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P10.1 | PROPOSITION | BEWIESEN | Bochner + refined Kato: lambda >= inf spec(-Delta_mu + rho), rho = lowest eigenvalue of Ric_BE; neutral bounded regions cost min(kappa,c/D^2), negative regions Kato-small. | T13-P2, T13-P7.2 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P10.2 | PROPOSITION | BEDINGT | Blocks with rho_i = conditional LSI constant (curvature + compactness), edges kappa_ij = mixed Hessian bound; M=diag(rho)-kappa >= kappa I uniformly => gap. Maxwell fails (rho_i~1/(g^2L^2) vs kappa_ij~1/g^2). Manifold version OPEN. | S-OTTO-REZNIKOFF07, OBL-1ab | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P11.1 | PROPOSITION | BEWIESEN | Q=L_w+V, w>=w0, V>=v0 on R-dense V+, balls <=N_R: Q >= min(v0,w0/R)/(2N_R), size-independent; negative part subtracts \|\|V_-\|\|. |  | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P11.2 | PROPOSITION | BEDINGT | M = L_kappa + diag(rho_i - sum kappa_ij); weak dominance with edges >= w0 everywhere and excess >= v0 on R-dense blocks => uniform gap. Conditional on Otto-Reznikoff manifold version. | T13-P11.1, T13-P10.2 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-R11.3 | REMARK | BEWIESEN | Fixed random potentials: R=inf a.s., Lifshitz tails, no gap. Dynamical: deterministic worst-case (Otto-Reznikoff) or mu-weighted via Lyapunov criterion (BBCG08). | T13-P11.2 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P12.1 | PROPOSITION | BEWIESEN | Infinite neutral channel of width D bordered by stabilising vertices: R<=D/2, size-independent gap; periodic compact transverse directions give no cutoff. | T13-P11.1 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| S-GOEPFERT-MACK | SOURCE | ZITAT | Debye screening of dilute monopole gas; gap ~e^{-c/g^2}; non-perturbative defect-generated gap. Fails in 4D U(1) (monopole loops). Template for defect-induced gap. |  | theory/YM-T007-theorem-level-literature-register-2026-12-02.md |
| T13-P13.2 | proposition | BEWIESEN | Composition K_{A∪B}=∫K_A K_B is the transfer semigroup; uniform per-slab contraction q<1 gives gap>=-log q/l; extensive interface forces tau=1 (Maxwell and YM), so a local contraction (OBL-1a time direction) is needed. | OBL-1a | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P14.3 | proposition | BEDINGT | GM sine-Gordon term gives on-site curvature 2zeta (strict dominance); kink bound 8sqrt(2K zeta) is topological, not the gap. 4D: U(1) monopole loops, instantons (no Coulomb charge), vortices (centre) fail (i)+(ii). | OBL-1ab, S-GOEPFERT-MACK | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P15.1 | proposition | BEWIESEN | Gap is quadratic form in excitation under Omega^2; quartic self-interaction dilutes (lambda/N); dynamical hypothesis reduces to vacuum structure (OBL-1ab). | OBL-1ab | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-H15.3 | hypothesis | OFFEN | Anti-screening sign b0=11C_A/3>0 (group-agnostic, Maxwell wrong sign) gives one-loop minimum at B!=0; NO tachyon forces domains O(1/Lambda) with positive typical Hessian = Prop 11.1 input. One-loop heuristic only. | T13-P15.1, OBL-1b-perc | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P16.1 | proposition | BEWIESEN | Hom(F_b,G)/G; abelian G factors through F_b/[F_b,F_b]=H_1; non-abelian sees [F_b,F_b]; infinitesimal form = Casimir/Ric_G. |  | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P16.3 | proposition | EXTERN BEHAUPTET | Negative-example set extended to {Maxwell, compact U(1) 4D, Georgi-Glashow 4D, Banks-Zaks}; mechanism must use pure-gauge dynamics. | T13-P16.1, T13-H15.3 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P17.1 | proposition | BEWIESEN | Frustration in fundamental is abelian too; adjoint discriminates Maxwell and Georgi-Glashow; common fixed vectors = centralizer Lie algebra. | T13-P16.1, T13-P16.3 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P17.2 | proposition | BEWIESEN | Hess S_YM = nabla*nabla + 2 ad F; constant B: \|gB\|(2n+1) - 2\|gB\| -> -\|gB\|; plaquette eta -> 0 as a->0, needs scale-l loops (OBL-1a). | T13-P17.1, T13-H15.3, OBL-1a | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P18.2 | proposition | BEWIESEN | Pure YM conserves gauge-invariant energy (no J.E sink); massless field attenuates without gap, massive packet transports without attenuation; correct permeability = Euclidean transfer contraction (T13 §13). | T13-P13.2, T13-P15.1 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P19.3 | proposition | BEWIESEN | Owner triangle Q>=\|x\|^2 is Z2 connection Laplacian = centre-vortex mechanism, Ad(-I)=I; adjoint two-loop frustration eta(phi)=4(1-\|cos phi\|), centre-free, zero for Georgi-Glashow; §17.2/17.3 obstructions remain. | T13-P17.1, T13-P17.2 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P20.3 | proposition | BEWIESEN | Owner bound verified; constant field gives b=inf; Pauli constant 1 vs spin-1 factor 2; condition dimensionless, window at intermediate flux g(l)=O(1); OBL-1ab sharpened to (i) axis dispersion (ii) divergence-form spin with b<=eta0/(2l^2). | T13-P19.3, T13-P17.2, OBL-1ab | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P21.1 | proposition | BEWIESEN | Proof checked; numerical check checks/ym_t013_s21_loop_telescoping.py (holds, far from sharp). | T13-P19.3 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P21.2 | proposition | BEWIESEN | Scale-l loops: L~l/a, M~(l/a)^d, physical bound eta0 a^(d-1)/l^(d+1)->0; route: block Poincare + frustration of block means (OFFEN, Rem 21.3). | T13-P21.1, OBL-1a | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P22.2 | proposition | WIDERLEGT | eta(theta,phi)=4sin^2(theta/2)(1-\|cos phi\|)<=theta^2; optimal Q>=lambda-sqrt(2b lambda) needs b<lambda/2, impossible. | T13-P20.3, T13-P19.3 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P22.3 | proposition | BEWIESEN | Axis rotation (phi~pi/2), not reversal, is the only candidate; next: direct lambda_min of nabla*nabla+2adF on explicit cell. | T13-P22.2 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| S-SZZ23 | source | ZITAT | Langevin + Bakry-Emery via Ric of G: LSI and mass gap for lattice YM at strong coupling \|beta\|<1/(16(d-1)) SU(N). |  | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P23.3 | proposition | BEWIESEN | Gap-carrying dynamics is the Omega^2 diffusion; Euclidean Langevin links via Stroock-Zegarlinski at fixed a; uniformity needs coarse-variable dynamics (OBL-1a/1ab). | S-SZZ23, OBL-1a, OBL-1ab | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P24.1 | proposition | BEWIESEN | Owner binding-structure hypothesis exact at strong coupling; content for YM = no phase transition / analytic connection to beta->inf with Delta/Lambda bounded below (OFFEN); SU(N>=5) Wilson bulk transition caveat. | OBL-1, S-OS78 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P25.2 | proposition | ZITAT | Owner magnetic collapse/rebuild: classical no gap; quantum lifting of abelian valleys is non-abelian (Simon 1983, Luscher 1983); gap reduces to L*Delta(L) bounded through g(L)=O(1) (OFFEN). | T13-H15.3, T13-P20.3 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P26.2 | proposition | BEWIESEN | Owner formula confirmed (\|grad_e W\|^2=(1-W^2)/4); strong coupling reproduces 3g^2/2a; bare loops give quotient ->inf (UV), need smeared loops (OBL-1a); exact gap = Poincare constant of Omega^2. | T13-P24.1, OBL-1a | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P27.1 | proposition | BEWIESEN | Owner reduced matrix model; Tr\|ad_X\| >= sqrt(C_A)\|X\|; positivity improving -> simple ground state; centre-free. | T13-P25.2 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P27.3 | proposition | BEWIESEN | Valley physical only via torus holonomies; infinite-volume analogue is Savvidy/CW on field strength (no mass term); coupling: gap not monotone, valley Cartan modes = open danger (H15.3). | T13-P27.1, T13-H15.3 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| S-YAROTSKY06 | source | ZITAT | Gap stability for relatively bounded small quantum perturbations of independent gapped site Hamiltonians. |  | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P28.1 | proposition | BEWIESEN | Checked by checks/ym_t013_s28_reduced_su2_gap.py; Airy zeros, Gaussian E0<=9/4 g^(2/3). | T13-P27.1 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P28.2 | proposition | BEWIESEN | Obstruction located on abelian valley (Cartan photons); usable block needs valley potential growing >= quadratically (=T13-P27.3/H15.3). | T13-P28.1, S-YAROTSKY06, T13-P27.3 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| S-CMT15 | source | ZITAT | AT(C) with C=(1-gamma-kappa)^-1 from sup conditional density ratios; high temperature. |  | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| S-MARTINELLI99 | source | ZITAT | Bisection: SM for all boundary conditions => uniform gap/LSI of Glauber. |  | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-L2.1 | lemma | BEWIESEN | rho = maximal correlation of G1,G2; recursion C_{k+1}<=(1-rho_k)^-1(1+delta_k)C_k for Omega^2 conditional measures on gauge-invariant functions. | S-MARTINELLI99 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P3 | proposition | BEWIESEN | checks/ym_t014_maxcorr_free_vacuum.py; Yarotsky with H0=electric part, beta=4N/(g^4 C2min). | T14-L2.1, S-YAROTSKY06 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P4.1 | proposition | BEWIESEN | Sum rho(L_k^1/2)<inf needs uniform exponential maximal-correlation decay; asymptotically free scales give rho_k>=rho_*. | T14-L2.1, T14-P3, S-CMT15 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P4.2 | proposition | BEDINGT | Omega>0 so ess-sup = sup over exteriors; roughening (EXTERN) gives rho^tau->1; G2/F4/E8 string breaking. | T14-P4.1 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| OBL-14a | obligation | OFFEN | Physical units, uniform in a. | T14-P4.1 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| OBL-14b | obligation | OFFEN | Needs one-scale=>all-scales lemma in averaged/bad-set L2 form (exists only in sup form). | T14-P4.1 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| OBL-14c | obligation | OFFEN | Required by T14-P4.2. | T14-P4.2 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T13-P30.1 | proposition | BEWIESEN | Discrete spectrum, simple ground state; no uniformity in \|V\|. | T13-P27.1 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P30.2 | proposition | BEWIESEN | Valley: transverse heavy gR, longitudinal light sqrt(g/R); boundary-uniform block gap false in matrix network. | T13-P30.1, T13-P28.2, T14-P4.2 | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T13-P30.4 | proposition | OFFEN | Small probability insufficient; BBCG08-type Lyapunov W with uniform theta,b required. | T13-P30.2, OBL-14c | theory/YM-T013-ground-state-transform-bakry-emery-and-d7-maxwell-test-2026-12-02.md |
| T14-L6.1 | lemma | BEWIESEN | n-uniform gap only via Omega^2-Poincare or local-gap theorems; T013 §25-30 are local inputs only. | T14-L2.1, T13-P30.1 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| S-CCP25 | source | ZITAT | Caputo-Chen-Parisi 2503.19419: block/Shearer factorization if R*lambda(Gamma)<1 (finite q, pairwise) |  | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| S-BB19 | source | ZITAT | Bauerschmidt-Bodineau 1907.12308: multiscale Bakry-Emery via Polchinski; 1/gamma=int e^{-lambda t-2mu_t} |  | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| S-BCCPSV21 | source | ZITAT | Blanca et al. 2103.07459: contractive coupling => spectral independence => block entropy factorization |  | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| S-CP21 | source | ZITAT | Caputo-Parisi 2004.10574: SSM => weighted block entropy factorization; setup includes compact and unbounded continuous spins (bounded U) |  | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P7.1 | proposition | BEWIESEN | Gaussian block factorization constant >= C_lin = 1/lambda_min(MQ), M additive Schwarz | T14-L2.1 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P7.2 | proposition | BEWIESEN | Free field: sharp interfaces lose l/a (Eucl) or log(l/a) (Omega^2); C>=c/(kappa (m l)^k), infinite for m=0 | T14-P7.1, T14-P4.1 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P8.2 | proposition | BEWIESEN | Chain: H>=-1/4 Lap+(g/sqrt2)Sum\|X_i\|; E\|X_i\|<=2.0045 g^-1/3 uniform in n |  | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P8.4 | proposition | BEWIESEN | P(\|X_i x X_i+1\|<=s)<=min(1,5.78 (g^{2/3}s)^{2/3}) | T14-P8.2 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P8.5 | proposition | BEWIESEN | Delta_inv<=1/(2 chi_h) for Lipschitz local sums; f-sum rule E\|X\|^2<=3/(2 Delta_adj) |  | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P8.6 | proposition | BEDINGT | Accessibility over mu<=1/2 sets ~ gap; local A(S_is)>=kappa/s-2pi g sqrt(M) given OBL-C2 | T14-P8.2 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| OBL-C2 | obligation | BEWIESEN | sup_n E\|X_end\|^2 < infinity for open SU(2) chain |  | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P9.1 | proposition | BEWIESEN | Gaussian: optimal variance block-factorization constant = 1/lambda_min(Q^1/2 M Q^1/2) (Wiener chaos); invariant-sector rho = rho_lin^2 | T14-P7.1 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| S-CS24 | source | ZITAT | Caputo-Salez 2407.13457: entropy factorization via W_inf/W_1 curvature; Gaussian kappa<=lambda<=sigma |  | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-N9.4 | numeric | NUMERISCH | SU(2) chain n<=16: invariant block correlation ~0.13 at w=0, unresolved (<~0.08) at w>=1; no nonlinear excess | T14-P9.1 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P10.2 | proposition | BEWIESEN | Open chain: H_n>=H_{n-2}+\|X_end\|; E\|X_end\|^2<=max(d_n,d_n^2)+1/8, d_n=E0(n)-E0(n-2) | OBL-C2 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P10.3 | proposition | BEWIESEN | Superadditivity; d_n<=K on density>=1-2e/K; liminf E\|X_end\|^2<=8.162 | T14-P10.2 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P10.4 | proposition | BEWIESEN | Bounded boundary energy B => sup d_n<inf => OBL-C2 | T14-P10.2 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P10.5 | obstruction | BEWIESEN | Local variational extension: recursion factor 3/2 (product) / 1 (aligned) - does not close | T14-P10.4 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T14-P10.6 | proposition | BEWIESEN | Orientation witness Delta_inv<=2/chi_A; double commutator = Rayleigh quotient | T14-P8.5 | theory/YM-T014-global-quantum-network-stability-recursion-and-obstruction-2026-12-02.md |
| T15-P2.1 | lemma | BEWIESEN | Frozen-bulk energy identity | T14-P10.2 | theory/YM-T015-aligned-extension-and-invariant-angles-2026-12-03.md |
| T15-P2.2 | obstruction | BEWIESEN | Frozen-bulk class: d_n >= E\|X_{n-2}\| | T15-P2.1 | theory/YM-T015-aligned-extension-and-invariant-angles-2026-12-03.md |
| T15-P2.3 | theorem | BEWIESEN | Aligned test: d_n <= m_{n-2}+9/4; step bound; M_n=O(n^2) | T15-P2.1 | theory/YM-T015-aligned-extension-and-invariant-angles-2026-12-03.md |
| T15-P3.1 | reduction | BEWIESEN | In frozen-bulk class: owner target alpha<1 iff anti-concentration OBL-AC | T15-P2.2, T15-P2.3 | theory/YM-T015-aligned-extension-and-invariant-angles-2026-12-03.md |
| OBL-AC | obligation | OFFEN | Anti-concentration of end radius: E\|X_end\| <= alpha sqrt(M)+beta, alpha<1 | T15-P3.1 | theory/YM-T015-aligned-extension-and-invariant-angles-2026-12-03.md |
| T15-T4.1 | theorem | BEWIESEN | OBL-C2 iff sup d_n<inf; sup d <= 2e_inf+O(sqrt B); B<inf not necessary | T15-P2.3, T14-P10.4, OBL-C2 | theory/YM-T015-aligned-extension-and-invariant-angles-2026-12-03.md |
| T15-P5.1 | lemma | BEWIESEN | rho_inv = \|\|P_A P_B - P_{A^B}\|\| on spin-0 sector; overlap info = I_C; invariant conditioning = full | T14-P9.1 | theory/YM-T015-aligned-extension-and-invariant-angles-2026-12-03.md |
| T15-P5.4 | obstruction | BEWIESEN | Uniform two-block 1-eps insufficient (multiscale product; Omega^2 non-Markov) | T15-P5.1 | theory/YM-T015-aligned-extension-and-invariant-angles-2026-12-03.md |
| OBL-ANG | obligation | OFFEN | Global even/odd invariant angle <=1-eps plus conditional-independence substitute | T15-P5.4 | theory/YM-T015-aligned-extension-and-invariant-angles-2026-12-03.md |
| T15-P5.5 | theorem | BEWIESEN | Gaussian quantum chain: 1-rho_eo in [m/(1+m), m], n-independent | T14-P9.1 | theory/YM-T015-aligned-extension-and-invariant-angles-2026-12-03.md |
| T15-P5.6 | lemma | BEWIESEN | 1-Corr(f_E,f_O)=2chi_st/(chi_h+chi_st): witness iff chi_h/chi_st->inf | T15-P5.1 | theory/YM-T015-aligned-extension-and-invariant-angles-2026-12-03.md |
| T16-P1.1 | lemma | BEWIESEN | Local sign flips Z2^n are symmetries; mu invariant; flip-odd expectations vanish | T14-P8.2 | theory/YM-T016-goldstone-gram-witness-and-sign-flip-symmetry-2026-12-03.md |
| T16-P2.1 | lemma | BEWIESEN | Watanabe-Murayama matrix vanishes (singlet ground state); type-A only | T16-P1.1 | theory/YM-T016-goldstone-gram-witness-and-sign-flip-symmetry-2026-12-03.md |
| T16-P2.3 | theorem | BEDINGT | Nematic LRO excluded via Pitaevskii-Stringari if OBL-K4 | T16-P2.1 | theory/YM-T016-goldstone-gram-witness-and-sign-flip-symmetry-2026-12-03.md |
| OBL-K4 | obligation | BEWIESEN | sup_n E\|X_j\|^2\|X_{j+1}\|^2 < inf | T16-P2.3 | theory/YM-T016-goldstone-gram-witness-and-sign-flip-symmetry-2026-12-03.md |
| T16-T3.1 | refutation | WIDERLEGT | Gram witness \|sum w_i u_i\|^2: Var/(\|w\|^2 E) <= 3/c1 for all w; cannot detect gap closure | T16-P1.1, T14-P8.4 | theory/YM-T016-goldstone-gram-witness-and-sign-flip-symmetry-2026-12-03.md |
| T16-P4.2 | lemma | BEWIESEN | Flip-even quotient P_i=X_i X_i^T; nematic Gram witness bound; criterion chi_Q->inf OFFEN | T16-T3.1 | theory/YM-T016-goldstone-gram-witness-and-sign-flip-symmetry-2026-12-03.md |
| T16-P5.1 | theorem | BEWIESEN | Casimir bound for all compact simple g: H >= -1/4 sum Lap + (g/sqrt2) sum sigma_g(X_i), c_g>0 | T14-P8.2 | theory/YM-T016-goldstone-gram-witness-and-sign-flip-symmetry-2026-12-03.md |
| T16-T7.1 | refutation | BEWIESEN | Gram family Rayleigh quotient >= 2c/3 (c>=4.7e-7) uniformly in n,w: family itself cannot witness gap closure | T16-T3.1, T14-P8.2 | theory/YM-T016-goldstone-gram-witness-and-sign-flip-symmetry-2026-12-03.md |
| T17-P1.1 | refutation | BEWIESEN | Owner ramp family: superadditive, b=o(n), step<=9/4, sup d=inf; abstract route cannot close OBL-C2 | T15-P2.3 | theory/YM-T017-ramp-sharpness-and-reweighted-bulk-2026-12-03.md |
| T17-T2.1 | theorem | BEWIESEN | (d_n-2e_inf)_+^2 <= (9/2)B_n, B_n=o(n) => d=o(sqrt n), M=o(n) | T15-P2.3, T14-P10.2 | theory/YM-T017-ramp-sharpness-and-reweighted-bulk-2026-12-03.md |
| T17-P2.2 | theorem | BEWIESEN | o(sqrt n) sharp in abstract class up to summable factors | T17-P1.1 | theory/YM-T017-ramp-sharpness-and-reweighted-bulk-2026-12-03.md |
| T17-P3.1 | theorem | BEWIESEN | Reweighted bulk quotient d<=[1/2 E\|grad f\|^2+E f^2 e_ext]/E f^2, cross term vanishes | T15-P2.1 | theory/YM-T017-ramp-sharpness-and-reweighted-bulk-2026-12-03.md |
| T17-T3.2 | theorem | BEWIESEN | f=exp(-lambda\|Z\|): d_n<=9/4+inf_l[l^2/2+Lambda_{n-2}(2l)/(2l)], Lambda=-log E exp(-s\|X_end\|) | T17-P3.1, T15-P2.3 | theory/YM-T017-ramp-sharpness-and-reweighted-bulk-2026-12-03.md |
| T17-T3.4 | theorem | BEWIESEN | OBL-C2 <=> OBL-SB (uniform end small-ball lower bound); d<=9/4+R+1.5(log(1/p)/2)^{2/3} | T17-T3.2, T14-P10.2, OBL-C2 | theory/YM-T017-ramp-sharpness-and-reweighted-bulk-2026-12-03.md |
| OBL-SB | obligation | BEWIESEN | exists R: inf_n P(\|X_end\|<=R)>0; quantitative: p_n>=exp(-o(n^{3/4})) already new | T17-T3.4 | theory/YM-T017-ramp-sharpness-and-reweighted-bulk-2026-12-03.md |
| T18-T1.3 | theorem | BEWIESEN | Interior two-site Gaussian insertion: d_n <= 5e_inf+107/32 <= 10.4309 for n>=4 | T14-P8.2, T14-P10.3 | theory/YM-T018-interior-insertion-closes-C2-K4-2026-12-03.md |
| T18-C2.1 | theorem | BEWIESEN | OBL-C2 closed: M_n <= 108.93 (n>=4); OBL-SB holds | T18-T1.3, T14-P10.2, OBL-C2, OBL-SB | theory/YM-T018-interior-insertion-closes-C2-K4-2026-12-03.md |
| T18-T2.2 | theorem | BEWIESEN | Boundary energy B <= K-2e_inf <= 26.59 via insertion gluing + Fekete | T18-T1.3 | theory/YM-T018-interior-insertion-closes-C2-K4-2026-12-03.md |
| T18-T2.3 | theorem | BEWIESEN | Local coercivity E(\|X_i\|-D)f^2 <= 1/2 E\|grad f\|^2, D<=30.85 open, <=29.43 periodic | T18-T2.2 | theory/YM-T018-interior-insertion-closes-C2-K4-2026-12-03.md |
| T18-C2.5 | theorem | BEWIESEN | OBL-K4 closed (open+periodic): sup E\|X_j\|^2\|X_{j+1}\|^2 <= 9.1e5; T016 2.3 nematic LRO excluded | T18-T2.3, OBL-K4, T16-P2.3 | theory/YM-T018-interior-insertion-closes-C2-K4-2026-12-03.md |
| T19-P1.1 | theorem | BEWIESEN | H=sum_s H_s over F_2^n flip characters; Pi_0 H = H Pi_0 (owner CH=H_red C) | T16-P1.1 | theory/YM-T019-flip-sector-decomposition-2026-12-03.md |
| T19-P1.2 | theorem | BEWIESEN | flip sector s_i <=> parity of partial wave l_i; H_0 kinetic = cone over RP^2 | T19-P1.1 | theory/YM-T019-flip-sector-decomposition-2026-12-03.md |
| T19-P1.3 | theorem | BEWIESEN | gap = min(gap in sector 0, min_{s!=0} E_s-E_0) | T19-P1.1 | theory/YM-T019-flip-sector-decomposition-2026-12-03.md |
| T19-P1.4 | theorem | BEWIESEN | E_{e_i}-E_0 <= 3/(2E\|X_i\|^2); lower bound OFFEN | T19-P1.1, T18-C2.5 | theory/YM-T019-flip-sector-decomposition-2026-12-03.md |
| T20-P1 | theorem | BEWIESEN | Feynman-Kac: mu is mixture of centred Gaussians in each X_i (conditioning on other paths) | T14-P8.2 | theory/YM-T020-uniform-odd-sector-coercivity-2026-12-03.md |
| T20-P2 | theorem | BEWIESEN | odd ball Poincare: int_B f^2 dgamma <= (4/pi^2)R^2 int_B \|grad_i f\|^2 for odd f, any centred Gaussian (Payne-Weinberger log-concave) | T20-P1 | theory/YM-T020-uniform-odd-sector-coercivity-2026-12-03.md |
| T20-T3.1 | theorem | BEWIESEN | all nontrivial Z2^n sectors: E_s-E_0 >= 1/(13.5 c D^2+2/D) >= 1.92e-4 open, 2.11e-4 periodic, uniform in n | T20-P2, T18-T2.3, T19-P1.1 | theory/YM-T020-uniform-odd-sector-coercivity-2026-12-03.md |
| T20-C3.2 | theorem | BEWIESEN | uniform chain gap <=> uniform gap of even (quotient) sector | T20-T3.1, T19-P1.3 | theory/YM-T020-uniform-odd-sector-coercivity-2026-12-03.md |
| OBL-TENS | obligation | OFFEN | uniform approximate tensorisation Var F <= K sum_i E Var_i(F\|omega_{!=i}) on path space => even-sector gap >= delta/K | T20-C3.2, OBL-ANG | theory/YM-T020-uniform-odd-sector-coercivity-2026-12-03.md |
| T21-W0 | refutation | WIDERLEGT | radial subspace invariant / centrifugal reduction ([H,L_i^2]!=0) | T19-P1.2 | theory/YM-T021-virial-sum-rule-and-mixture-obstruction-2026-12-03.md |
| T21-P1 | theorem | BEWIESEN | virial sum rule <W_w,K^-1 W_w> = <A_w Omega,K A_w Omega> = 2sum w^2<T>+2sum(w_i+w_j)^2<V> <= 12 V_* \|w\|^2; V_c susceptibility = E_0/9 (A_w Omega in Q(H)) | T18-C2.5 | theory/YM-T021-virial-sum-rule-and-mixture-obstruction-2026-12-03.md |
| T21-P2 | theorem | BEWIESEN | dilation counter-witness: gap <= 12V_*\|w\|^2/Var(sum w_i s_i), s_i = X_i.grad_i log Omega+3/2 | T21-P1 | theory/YM-T021-virial-sum-rule-and-mixture-obstruction-2026-12-03.md |
| T21-P3 | refutation | BEWIESEN | mixture of two Gaussian product widths: all local properties hold, gap ~4/n; local properties insufficient | T20-C3.2 | theory/YM-T021-virial-sum-rule-and-mixture-obstruction-2026-12-03.md |
| OBL-SCORE | obligation | BEWIESEN | sup_n,w Var(sum w_i s_i)/\|w\|^2 < inf for the true ground state (excludes global scale mode) | T21-P2, OBL-TENS | theory/YM-T021-virial-sum-rule-and-mixture-obstruction-2026-12-03.md |
| T22-P1 | theorem | BEWIESEN | even Gaussian Poincare Var F <= (lambda_max/2) E\|grad F\|^2 (chaos degree >=2) |  | theory/YM-T022-even-sector-weighted-tensorisation-2026-12-03.md |
| T22-P2.1 | theorem | BEWIESEN | sup E exp(c\|X_i\|^{3/2})<inf for c<1.885 from local coercivity | T18-T2.3 | theory/YM-T022-even-sector-weighted-tensorisation-2026-12-03.md |
| T22-P2.2 | theorem | BEWIESEN | sup E exp(s_{i,omega}^3/4)<inf for conditional covariance top eigenvalue (path DLR technical) [path premise removed by T27-P4] | T22-P2.1, T27-P4, T20-P1 | theory/YM-T022-even-sector-weighted-tensorisation-2026-12-03.md |
| T22-P3 | theorem | BEWIESEN | ess sup s_{i,omega}=inf (s>=3L/10 when neighbours <=1/L on \|tau\|<=L) | T20-P1 | theory/YM-T022-even-sector-weighted-tensorisation-2026-12-03.md |
| T22-P4 | theorem | BEWIESEN | OBL-TENS-w (weighted tensorisation) => even-sector gap >=1/K => uniform chain gap | T22-P1, T20-C3.2 | theory/YM-T022-even-sector-weighted-tensorisation-2026-12-03.md |
| OBL-TENS-w | obligation | WIDERLEGT | Var F <= K sum_i E[Var_{i,omega}F / s_{i,omega}] uniformly in n (even sector) | T22-P4, OBL-TENS | theory/YM-T022-even-sector-weighted-tensorisation-2026-12-03.md |
| OBL-SCALE | obligation | OFFEN | necessary test case: Var(sum_i \|X_i\|^2) = O(n) (no global scale mode) | OBL-TENS-w, OBL-SCORE | theory/YM-T022-even-sector-weighted-tensorisation-2026-12-03.md |
| T23-P1 | theorem | BEWIESEN | score = posterior expectation of conditional Gaussian scores on independent sets (chi^2_3: mean 0, var 3/2) | T20-P1 | theory/YM-T023-score-bound-closes-obl-score-2026-12-03.md |
| T23-P2 | theorem | BEWIESEN | Var(sum w_i s_i) <= (3/2)k\|w\|^2 (k colour classes): chi_s<=3 open/even periodic, 9/2 odd periodic; limit via duality | T23-P1 | theory/YM-T023-score-bound-closes-obl-score-2026-12-03.md |
| T23-P4 | theorem | BEWIESEN | dilation test vectors: Rayleigh quotient >= 3/(4 sup E\|X_i\|^2) >= 7.8e-4; not counter-witnesses | T23-P2, T21-P1, T18-C2.5 | theory/YM-T023-score-bound-closes-obl-score-2026-12-03.md |
| T21-W5 | refutation | WIDERLEGT | T021 claim: mixture example has Var(sum s_i)~n^2 / score detects scale mode | T21-P3 | theory/YM-T021-virial-sum-rule-and-mixture-obstruction-2026-12-03.md |
| T24-P1 | refutation | WIDERLEGT | OBL-TENS-w false: F_R tail observable, RHS/Var -> 0 (tails carried by s~R^{1/2}) | T22-P3, T22-P2.2, OBL-TENS-w | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| T24-P2 | theorem | BEWIESEN | conditional OU data-augmentation kernels M_A,M_B reversible; <F,(I-M(t))F> <= (t/2)E(F) | T20-P1, T22-P1 | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| T24-P2b | theorem | BEWIESEN | OBL-MIX (lambda_max M(t)\|even L2_0 <= 1-eta uniformly) => even-sector gap >= 2eta/t | T24-P2, T20-C3.2 | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| OBL-MIX | obligation | OFFEN | uniform contraction of two-colour OU data-augmentation operator; t=inf version = path-form OBL-ANG (maximal correlation) | OBL-ANG, OBL-INFL, T24-P2b, T29-P2 | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| LIT-T24-6063e0 | source | EXTERN BEHAUPTET | Kozitsky-Pasurek Euclidean Gibbs measures quantum anharmonic crystals (named by owner, not read) |  | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| LIT-T24-41bdc7 | source | EXTERN BEHAUPTET | Menz Otto-Reznikoff revisited (named by owner, not read) |  | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| LIT-T24-9590e0 | source | EXTERN BEHAUPTET | Schlichting Poincare/LSI for mixtures (named by owner, not read) |  | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| LIT-T24-d2cb86 | source | EXTERN BEHAUPTET | Chen-Eldan localization schemes (named by owner, not read) |  | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| LIT-T24-5a3b20 | source | EXTERN BEHAUPTET | Caputo-Parisi block factorization spatial mixing (named by owner, not read) |  | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| LIT-T24-f24949 | source | EXTERN BEHAUPTET | Caputo-Chen-Parisi factorizations via stochastic localization (2026) (named by owner, not read) |  | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| LIT-T24-2a21f2 | source | EXTERN BEHAUPTET | Spectral gap bounds for reversible hybrid Gibbs chains (2025) (named by owner, not read) |  | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| LIT-T24-6fbed2 | source | EXTERN BEHAUPTET | Shen, Anisotropic lattice Yang-Mills: mass gap at semi-strong couplings (2026-11-28) (named by owner, not read) |  | theory/YM-T024-weighted-tensorisation-refuted-ou-data-augmentation-2026-12-03.md |
| T25-P2 | theorem | BEWIESEN | point variance s<=S on all centres => q_omega >= 3/(16S^2) (IMS triangle localisation) | T22-P2.2 | theory/YM-T025-temporal-covariance-localization-and-scale-susceptibility-2026-12-03.md |
| T25-P3 | theorem | BEWIESEN | Dirichlet truncation 0<=Sigma-Sigma^L <= C poly e^{-cL/S} on {s<=S} (standard Agmon, constants untracked) [closed by T26-P2] | T25-P2, T26-P2 | theory/YM-T025-temporal-covariance-localization-and-scale-susceptibility-2026-12-03.md |
| T25-P4 | theorem | BEWIESEN | (E\|\|Sigma-Sigma^L\|\|^2)^{1/2} <= C exp(-c L^{3/4}) (path DLR + T25-P3) [path premise removed by T27-P4] | T22-P2.2, T27-P4, T25-P3 | theory/YM-T025-temporal-covariance-localization-and-scale-susceptibility-2026-12-03.md |
| T25-P5 | theorem | BEWIESEN | OBL-SCALE reduces to OBL-SCALE-loc with L~(log n)^{4/3} | T25-P4, OBL-SCALE | theory/YM-T025-temporal-covariance-localization-and-scale-susceptibility-2026-12-03.md |
| T25-P6 | theorem | BEWIESEN | OBL-SCALE is necessary for uniform gap (Var <= E/delta) | OBL-SCALE | theory/YM-T025-temporal-covariance-localization-and-scale-susceptibility-2026-12-03.md |
| OBL-SCALE-loc | obligation | OFFEN | Var(sum_i tr Sigma_i^{(L)}) = O(n): spatial correlation decay of time-window-local path observables, uniform in L~(log n)^{4/3} | T25-P5, OBL-ANG | theory/YM-T025-temporal-covariance-localization-and-scale-susceptibility-2026-12-03.md |
| T26-P1 | theorem | BEWIESEN | \|G(t,0)e\|^2 convex and o(t) hence monotone decreasing away from 0 |  | theory/YM-T026-temporal-gaussian-specification-localization-2026-12-03.md |
| T26-P2 | theorem | BEWIESEN | Green contraction \|u(t+16S)\|^2 <= \|u(t)\|^2/6 in good region; Dirichlet truncation \|\|Sigma-Sigma^L\|\| <= C S^2 6^{-L/(16S)} | T26-P1, T25-P2 | theory/YM-T026-temporal-gaussian-specification-localization-2026-12-03.md |
| T26-P4 | theorem | BEWIESEN | Sigma^L >= I/(2+int\|A\|); E KL(N(Sigma)\|\|N(Sigma^L)) <= C exp(-cL^{3/4}) (path DLR) [path premise removed by T27-P4] | T18-C2.5, T26-P2, T25-P4, T27-P4 | theory/YM-T026-temporal-gaussian-specification-localization-2026-12-03.md |
| T26-P5 | theorem | BEWIESEN | I(X_I(0);W_ext\|W_L) <= C\|I\|exp(-cL^{3/4}) (golden formula, product KL) [path premise removed by T27-P4] | T26-P4, T27-P4 | theory/YM-T026-temporal-gaussian-specification-localization-2026-12-03.md |
| T26-P6 | theorem | BEWIESEN | OBL-SPACE => OBL-SCALE with pair-dependent window L=d^theta, theta<1/(1+p) (single log-window fails) | T26-P4, OBL-SCALE-loc | theory/YM-T026-temporal-gaussian-specification-localization-2026-12-03.md |
| OBL-SPACE | obligation | OFFEN | \|Cov(trSigma_i^L,trSigma_j^L)\| <= C exp(aL-bd/L^p): spatial transfer-operator decay for time-window observables | OBL-INFL, T26-P6 | theory/YM-T026-temporal-gaussian-specification-localization-2026-12-03.md |
| T27-P2 | theorem | BEWIESEN | sup E exp(s_L^3/4) uniform in n,i,L via finite bridges + Anderson/Jensen; Sigma_inf = lim Sigma_L exists | T22-P2.1, T18-T2.3 | theory/YM-T027-infinite-time-gaussian-specification-and-path-sensitivity-2026-12-03.md |
| T27-P4 | theorem | BEWIESEN | bridge means m_L -> 0 in L^p (exp(-cL^{3/4})); X_i(0)\|omega_{!=i} ~ N(0,Sigma_inf): infinite Gaussian specification derived, DLR premise removed | T27-P2, T26-P2 | theory/YM-T027-infinite-time-gaussian-specification-and-path-sensitivity-2026-12-03.md |
| T27-P5 | theorem | BEWIESEN | \|\|Sigma_M-Sigma_L\|\| <= 2S exp(-c0 L/S) (two-sided boundary contraction) | T27-P4 | theory/YM-T027-infinite-time-gaussian-specification-and-path-sensitivity-2026-12-03.md |
| T27-P6 | theorem | BEWIESEN | path sensitivity \|\|d trSigma_{i,L}/dX_j(t)\|\|_p <= C exp(-c\|t\|^{3/4}), integrated square bounded uniformly in n,i,L | T27-P5 | theory/YM-T027-infinite-time-gaussian-specification-and-path-sensitivity-2026-12-03.md |
| T28-P1 | theorem | BEWIESEN | Gaussian-fluctuation sum rule: <J_w Omega,K^-1 J_w Omega> <= 2M\|w\|^2, M=sup E trSigma^3; low-energy weight <= 2M eps\|w\|^2 | T27-P4, T22-P2.2 | theory/YM-T028-gaussian-fluctuation-sum-rule-and-radial-influence-matrix-2026-12-03.md |
| T28-P2 | theorem | BEWIESEN | energy identity trSigma_i = sum_a int(\|u_a'\|^2+u_a^T A_i u_a); radial influence C_ij=-dlog trSigma_i/dlog lambda_ij substochastic | T27-P4, T26-P1 | theory/YM-T028-gaussian-fluctuation-sum-rule-and-radial-influence-matrix-2026-12-03.md |
| T28-P3 | theorem | BEWIESEN | deficit sum_j C_ij <= 1-delta_i, delta_i=1/(256(1+s)(1+sB)^2); sup E delta^-p < inf for all p | T28-P2, T22-P2.2, T18-C2.5 | theory/YM-T028-gaussian-fluctuation-sum-rule-and-radial-influence-matrix-2026-12-03.md |
| T28-P4 | theorem | BEWIESEN | E sum_j (C^k)_ij <= e^{-sqrt k}+(2k+1)M_p k^{-p/2}; sup E sum (I-C)^-1 < inf without independence | T28-P3 | theory/YM-T028-gaussian-fluctuation-sum-rule-and-radial-influence-matrix-2026-12-03.md |
| OBL-INFL | obligation | OFFEN | path-window (radial+angular) influence block matrix with summable expected powers; angular part bounded only by 2theta sqrt(C_ij R_ij), R_ij (parallel Green component) not in energy identity | T28-P4 | theory/YM-T028-gaussian-fluctuation-sum-rule-and-radial-influence-matrix-2026-12-03.md |
| T29-P1 | theorem | BEWIESEN | E[1_{s_i>R^2}F^2] <= (4/R)(DN+E(F)) + 8R^2 E_i(F) for all F, uniform in n,i (energetic control of large-covariance events) | T18-T2.3, T27-P4 | theory/YM-T029-energetic-control-of-large-covariance-events-2026-12-03.md |
| T29-P2 | theorem | BEWIESEN | one-site update defect E Var_{i,omega}F <= 9R^2 E_i + (4/R)(DN+E) <= C E(F)^{1/3}; counter-witnesses asymptotically invariant under every single-site Gaussian update | T29-P1, T22-P1 | theory/YM-T029-energetic-control-of-large-covariance-events-2026-12-03.md |
| T29-W1 | theorem | WIDERLEGT | window minorisation e^{-aL} + localisation error e^{-cL^{3/4}} => contraction (ratio e^{aL-cL^{3/4}} -> inf) | T26-P4, T27-P4 | theory/YM-T029-energetic-control-of-large-covariance-events-2026-12-03.md |
| T30-P1 | theorem | BEWIESEN | \|\|d_i^-1\|\|_p <= C p^2 (B_q with q=p, window h=(4(1+sB_q))^-a) | T28-P3, T22-P2.1, T22-P2.2 | theory/YM-T030-stretched-exponential-radial-contraction-angular-obstruction-joint-rotation-2026-12-03.md |
| T30-P2 | theorem | BEWIESEN | E sum_j (C^k)_ij <= C exp(-c k^{1/3}); radial resolvent tail <= C exp(-c r^{1/3}); window cost absorbed only if paid once per pair | T30-P1, T28-P4 | theory/YM-T030-stretched-exponential-radial-contraction-angular-obstruction-joint-rotation-2026-12-03.md |
| T30-W1 | theorem | WIDERLEGT | angular influence deterministically dominated by radial deficit (constant paths, angle theta: d=1/2, dlog trSigma/dtheta ~ -1/theta) | T28-P2 | theory/YM-T030-stretched-exponential-radial-contraction-angular-obstruction-joint-rotation-2026-12-03.md |
| T30-P3 | theorem | BEWIESEN | joint-rotation identity D_W trSigma_i = 2 sum_a int u_a^T W'(t) u_a' dt; only relative angles uncontrolled | T28-P2 | theory/YM-T030-stretched-exponential-radial-contraction-angular-obstruction-joint-rotation-2026-12-03.md |
| T30-W2 | theorem | WIDERLEGT | chain model contains the 4D valley-photon obstruction (no gradient coupling; cf. T013 s27.4/28.2) |  | theory/YM-T030-stretched-exponential-radial-contraction-angular-obstruction-joint-rotation-2026-12-03.md |
| OBL-BLOCKGRAD | obligation | OFFEN | volume-uniform gap for Luscher blocks with gradient coupling kappa\|X_i-X_{i+1}\|^2 (abelian control gapless); first verifiable transfer step | OBL-BLOCKGRAD-0, OBL-BLOCKGRAD-1, T30-W2 | theory/YM-T030-stretched-exponential-radial-contraction-angular-obstruction-joint-rotation-2026-12-03.md |
| T31-P1 | theorem | BEWIESEN | block model: local flips broken (T019/T020 do not transfer); linear confinement -(g^2/4)Lap+V_comm >= 1/2\|X_i\|; compact resolvent, unique Omega | T30-W2 | theory/YM-T031-block-gradient-model-structure-2026-12-03.md |
| T31-P2 | theorem | BEWIESEN | abelian control: free centre of mass (continuous spectrum), phonons omega=2g sqrt(2kappa)\|sin(q/2)\| | T30-W2 | theory/YM-T031-block-gradient-model-structure-2026-12-03.md |
| T31-P3 | theorem | BEWIESEN | block model conditional covariance Sigma <= g/(4 sqrt kappa) deterministically (no rare-large-covariance problem) | T31-P1, T27-P4 | theory/YM-T031-block-gradient-model-structure-2026-12-03.md |
| T31-P4 | theorem | BEWIESEN | bounded conditional covariance does not imply a gap (abelian control); photon-channel mean map norm <= 4kappa g^2/(4kappa g^2+lambda) if lambda_min(A_i(t))>=lambda for all t, =1 on valley | T31-P2, T31-P3 | theory/YM-T031-block-gradient-model-structure-2026-12-03.md |
| OBL-BLOCKGRAD-0 | obligation | BEWIESEN | small-ball bound P(lambda_min(A_i)<eta)<=C eta^beta uniform in n + windowed expected-product contraction of photon-channel factors [closed for scalar factors by T032; operator part -> OBL-BLOCKGRAD-1] | T31-P4, T32-P3, T32-P4 | theory/YM-T031-block-gradient-model-structure-2026-12-03.md |
| T32-P1 | theorem | BEWIESEN | block model: sup(E_{n+1}-E_n)<inf via Gaussian-copy insertion | T31-P1 | theory/YM-T032-fluctuation-induced-photon-channel-contraction-2026-12-03.md |
| T32-P2 | theorem | BEWIESEN | block model: uniform local coercivity 1/2 E\|X_i\|F^2 <= D\|\|F\|\|^2+E(F); sup E exp(c\|X_i\|^{3/2})<inf | T32-P1 | theory/YM-T032-fluctuation-induced-photon-channel-contraction-2026-12-03.md |
| T32-P3 | theorem | BEWIESEN | small ball P(lambda_min(A_i(t))<eta) <= C eta (beta=1) | T32-P2, T31-P3 | theory/YM-T032-fluctuation-induced-photon-channel-contraction-2026-12-03.md |
| T32-P4 | theorem | BEWIESEN | E prod_k q_k <= C exp(-c d^{3/8}) for scalar photon factors at distinct sites, no independence | T32-P3 | theory/YM-T032-fluctuation-induced-photon-channel-contraction-2026-12-03.md |
| OBL-BLOCKGRAD-1 | obligation | OFFEN | contraction of matrix-valued time-dependent composed photon mean map (repeated visits, path laws) | T32-P4 | theory/YM-T032-fluctuation-induced-photon-channel-contraction-2026-12-03.md |
| T33-P1 | theorem | BEWIESEN | Transfer reduction is an identity; liminf Delta >= -log q/l under q,l uniform in a; continuum passage sufficient under bounded OS norms + convergent correlations; 0<T_hat<=1 on gauge-invariant L2 (Wilson, all beta_0i>0) |  | theory/YM-T033-transfer-reduction-mixture-criterion-external-phase-structure-2026-12-03.md |
| T33-P2 | theorem | BEWIESEN | For T>=0: diagonal decay rate m on family A <=> gap >= m on cyclic subspace H_A; time-zero loop algebra total at finite volume (infinite volume OFFEN) |  | theory/YM-T033-transfer-reduction-mixture-criterion-external-phase-structure-2026-12-03.md |
| T33-P3 | theorem | BEWIESEN | Mixture criterion: C_F = int C_{F,alpha} + Var_pi; clustering <=> unique vacuum; q<1 uniform in L => every weak limit has unique vacuum (not uniqueness across limit points) | T33-P1 | theory/YM-T033-transfer-reduction-mixture-criterion-external-phase-structure-2026-12-03.md |
| T33-P4 | theorem | EXTERN BEHAUPTET | External construction (YM@319ecd5): subsequential mixed limit S = int omega_i dmu, per-phase unique vacua, OS for one selected phase; MassLimit not spectral; no gap predicate; uniform lattice clustering would force Var_mu=0 |  | theory/YM-T033-transfer-reduction-mixture-criterion-external-phase-structure-2026-12-03.md |
| T33-P5 | theorem | BEWIESEN | Shen pointwise-marking obstruction: q >= 1-exp(-2 osc V), so disagreement percolation fails at weak coupling in all orientations; bridge must be non-pointwise (averaged, as T031/T032) |  | theory/YM-T033-transfer-reduction-mixture-criterion-external-phase-structure-2026-12-03.md |
| T34-P1 | theorem | BEWIESEN | Matrix Green operator dominated by scalar kernel; windowed mass bound; lambda_min(A^a) comparable to \|X^b x X^c\|^2/M^2; mean-propagator mass <= (walk-averaged scalar product)^{1/2} | T31-P4 | theory/YM-T034-operator-to-scalar-photon-propagator-diffusive-scale-contraction-2026-12-03.md |
| T34-P2 | theorem | BEWIESEN | Photon sum rules: m_ph^2=(4/9)E\|X\|^2 >= g^{4/3}/(1+2kappa g^{2/3}); gap <= m_ph; positive moments give no lower bound; q=0 energy does not imply gap |  | theory/YM-T034-operator-to-scalar-photon-propagator-diffusive-scale-contraction-2026-12-03.md |
| T34-P3 | theorem | BEWIESEN | Frozen photon propagator: E\|(M^d x)_i(0)\| <= C exp(-c d^{3/19}) for d <~ n^{19/8} (interior/ring), uniformly in n | T34-P1, T32-P4 | theory/YM-T034-operator-to-scalar-photon-propagator-diffusive-scale-contraction-2026-12-03.md |
| OBL-CM | obligation | OFFEN | Uniform-in-n Poincare inequality for Z_n = sqrt(n) Xbar / tail d > n^{19/8} of the Neumann series; environment mixing; mean map -> laws -> gap | T34-P3, T37-P3 | theory/YM-T034-operator-to-scalar-photon-propagator-diffusive-scale-contraction-2026-12-03.md |
| T36-P1 | theorem | BEWIESEN | Block model: exact scaling gap = g^{2/3} G_n(kappa g^{2/3}); uniform gap >= 0.1059 c* g^{2/3} for kappa g^{2/3} < lambda0 ~ 1.8e-52/c* (Mobius/Kotecky-Preiss) |  | theory/YM-T036-block-model-small-kappa-gap-large-kappa-degeneration-2026-12-03.md |
| T36-P2 | theorem | BEWIESEN | Block model large kappa: n-uniform gap m(kappa) <= 4.30 g^{1/2} kappa^{-1/4} sqrt(1+ln(...)) -> 0; at kappa=kappa0/g^2, Delta_phys <= C g^{2/3} n^{-1/3} for n <~ 1/g (block gap not inherited) |  | theory/YM-T036-block-model-small-kappa-gap-large-kappa-degeneration-2026-12-03.md |
| OBL-WINDOW | obligation | OFFEN | Block-model gap for lambda = kappa g^{2/3} in [lambda0, O(1)]: realistic lambda0 or averaged mechanism (T032/T034) at lambda = O(1) | T36-P1, T36-P2 | theory/YM-T036-block-model-small-kappa-gap-large-kappa-degeneration-2026-12-03.md |
| T35-P1 | theorem | BEWIESEN | 4D Wilson replica XOR expansion: S_b S_c = S_{b xor c}; W_p = m_p + D_p positive expansion; swap cancellation gives \|Cov(F_A,F_B)\| <= 2\|\|F_A\|\| \|\|F_B\|\| P_D(A<->B); P(p in D\|fields) = 1-exp(-delta_p) |  | theory/YM-T035-replica-xor-defect-expansion-moment-certificate-energetic-blowup-2026-12-03.md |
| T35-W1 | refutation | WIDERLEGT | Lower bound P(p in D) >= 1-exp(-2 osc) (it is an upper bound 1-exp(-osc)) |  | theory/YM-T035-replica-xor-defect-expansion-moment-certificate-energetic-blowup-2026-12-03.md |
| T35-P2 | theorem | BEWIESEN | Moment certificate q c_{2k} >= c_{2k+1} for all k is equivalent to supp nu_psi in [0,q]; dense vacuum-orthogonal family with common q gives gap >= -log q / l; finitely many moments insufficient | T33-P2 | theory/YM-T035-replica-xor-defect-expansion-moment-certificate-energetic-blowup-2026-12-03.md |
| T35-P3 | theorem | BEWIESEN | Energetic overlap \|\|[u,v]\|\|^2: trace identity sum_j \|\|[X,e_j]\|\|^2 = C_A \|\|X\|\|^2; zero set of one background = centraliser z(X), dim >= rank G; kernel of sum_b ad^T ad = joint centraliser |  | theory/YM-T035-replica-xor-defect-expansion-moment-certificate-energetic-blowup-2026-12-03.md |
| OBL-POSBLOCK | obligation | OFFEN | Positive product representation of renormalised block weights at fixed physical scale with bounded defect probability (replica cancellation survives block integration); P(A<->B) <= C exp(-m d_phys) | T35-P1 | theory/YM-T035-replica-xor-defect-expansion-moment-certificate-energetic-blowup-2026-12-03.md |
| OBL-GLOBAL | obligation | OFFEN | PRIORITY 1 (owner 2026-12-03): block model Var_mu_n(F) <= C_{g,kappa} E_n(F) for ALL vacuum-orthogonal F, uniform in n, incl. nonlinear coupling of the three component fields \| T038: block-model gap would NOT transfer to 4D (no Cartan gauge symmetry) | OBL-CM, T34-P3, T36-P1, OBL-WINDOW, T39-P2, T37-P3 | CHATGPT.md |
| OBL-BRIDGE | obligation | OFFEN | PRIORITY 2 (owner 2026-12-03): 4D Wilson theory \|\|T_hat_{a,L}^{ceil(l/a)}(1-Pi_0)\|\| <= q_G < 1 uniformly along the continuum trajectory and in L, via energetic blow-up after gauge quotient, Gauss law and renormalisation; plus totality and limit transfer (T033) \| T038: local energetic blow-up refuted as mechanism (Ward, pure gauge); must use non-summable kernel / Cartan-centre disorder | T33-P1, T33-P3, T35-P1, T35-P3, OBL-POSBLOCK, T38-P3 | CHATGPT.md |
| T38-P1 | theorem | BEWIESEN | Lattice Ward identity: summable translation-invariant gauge-invariant Cartan kernel has K(0)=0 (no local Cartan mass); block model T031 has no Cartan gauge symmetry, its photon factor is an on-site diamagnetic artefact |  | theory/YM-T038-ward-no-go-pure-gauge-valley-what-the-bridge-must-use-2026-12-03.md |
| T38-W1 | refutation | WIDERLEGT | Block-gradient model as bridge model for 4D YM (T030 Sec.6 proposal); block-model gap does not imply 4D gap |  | theory/YM-T038-ward-no-go-pure-gauge-valley-what-the-bridge-must-use-2026-12-03.md |
| T38-P2 | theorem | BEWIESEN | Flat Cartan configurations on contractible lattice blocks are pure gauge (lattice de Rham); no gauge-invariant valley lift for embedded blocks; only torons on tori |  | theory/YM-T038-ward-no-go-pure-gauge-valley-what-the-bridge-must-use-2026-12-03.md |
| T38-W2 | refutation | WIDERLEGT | Local commutator-energy (energetic blow-up) lower bound for long-wavelength Cartan modes as 4D bridge (flat modes; quadratic level) | T35-P3 | theory/YM-T038-ward-no-go-pure-gauge-valley-what-the-bridge-must-use-2026-12-03.md |
| T38-P3 | theorem | BEWIESEN | 4D gap requires non-summable effective Cartan kernel, i.e. non-perturbative Cartan/centre disorder; surviving pointer: damp abelian-projected F^H by non-abelian magnetic field (OFFEN) |  | theory/YM-T038-ward-no-go-pure-gauge-valley-what-the-bridge-must-use-2026-12-03.md |
| T39-P1 | theorem | BEWIESEN | Block model: multi-site matrix-to-scalar Green domination; Feynman-Kac walk representation incl. revisits; space-time small ball without non-adjacency; annealed killing e^{-c tau^{1/5}}; walk sums e^{-c d^{3/19}} uniformly in n | T34-P1, T32-P4 | theory/YM-T039-block-model-feynman-kac-walk-killing-photon-correlation-decay-2026-12-03.md |
| T39-P2 | theorem | BEWIESEN | Block model: full-measure photon correlation time decay e^{-c D^{1/3}}; spectral weight of linear observables in (0,eps] <= C eps e^{-c eps^{-1/3}}, uniformly in n |  | theory/YM-T039-block-model-feynman-kac-walk-killing-photon-correlation-decay-2026-12-03.md |
| T39-P3 | theorem | BEWIESEN | Block model kappa scaling k=kappa g^{2/3}; inf_n gap <= 4 k^{-1/4}(1+ln k)^{1/2} for k >~ 70: no gap uniform in n and kappa | T36-P2 | theory/YM-T039-block-model-feynman-kac-walk-killing-photon-correlation-decay-2026-12-03.md |
| T37-P1 | theorem | BEWIESEN | Block model temporal small-ball amplification: P(Lambda_i <= eta) <= C_m eta^m for every m, uniformly in n,i,t | T32-P3, T34-P1 | theory/YM-T037-temporal-small-ball-amplification-centre-of-mass-variance-2026-12-03.md |
| T37-P2 | theorem | BEWIESEN | AM-GM: E prod q <= C_m d^{-m} for arbitrary repeated sites/times; annealed Neumann series summable for all d, uniformly in n |  | theory/YM-T037-temporal-small-ball-amplification-centre-of-mass-variance-2026-12-03.md |
| T37-P3 | theorem | BEWIESEN | Uniform conditional covariance row sums; bridge means vanish; sup_n E\|sqrt(n) Xbar\|^2 < inf (necessary, not sufficient for OBL-CM) |  | theory/YM-T037-temporal-small-ball-amplification-centre-of-mass-variance-2026-12-03.md |
| T37-W1 | refutation | WIDERLEGT | T034 S6 heuristic that late repeated visits break second-moment control |  | theory/YM-T037-temporal-small-ball-amplification-centre-of-mass-variance-2026-12-03.md |
| T40-P1 | theorem | BEWIESEN | Single-link replica swap: mixed plaquette Haar given U0 and gauge invariants of U1; P(p not in D) <= C(log b/b)^{3/5} (volume-uniform) | T35-P1 | theory/YM-T040-replica-saturation-gauge-quotient-flux-sectors-mixture-witness-2026-12-03.md |
| T40-P2 | theorem | BEWIESEN | Deterministic interface: W_eff = W_d prod W_B > 0; joint activity bound C rho^k with D rho<1 (D=80 *-neighbours) => exponential connectivity decay (conditional implication) | T35-P1 | theory/YM-T040-replica-saturation-gauge-quotient-flux-sectors-mixture-witness-2026-12-03.md |
| T40-P3 | theorem | BEWIESEN | Mixture witness mu_n=1/2N(0,I)+1/2N(0,2I), F=mean X_i^2: E/Var = 12/(n+20) -> 0 with all local controls bounded | T33-P3 | theory/YM-T040-replica-saturation-gauge-quotient-flux-sectors-mixture-witness-2026-12-03.md |
| T40-P4 | theorem | BEWIESEN | Periodic Euclidean measure sums all 't Hooft flux sectors e in Z2^3; ground state in e=0; compact U(1) E(e)=g^2e^2/(2L)->0 | T33-P3 | theory/YM-T040-replica-saturation-gauge-quotient-flux-sectors-mixture-witness-2026-12-03.md |
| OBL-FLUX | obligation | OFFEN | Node F1: OBL-BRIDGE on the full periodic Hilbert space needs E(e)-E(0) >= m uniformly in L >= L0; else restrict to e=0 or take L_t->inf first | OBL-BRIDGE | theory/YM-T040-replica-saturation-gauge-quotient-flux-sectors-mixture-witness-2026-12-03.md |
| OBL-GQXOR | obligation | OFFEN | Gauge-compatible replica XOR (relative gauge fixing; Peierls-level saturation; G4 must fail for compact U(1) Coulomb phase) | OBL-POSBLOCK | theory/YM-T040-replica-saturation-gauge-quotient-flux-sectors-mixture-witness-2026-12-03.md |
| T41-P1 | theorem | BEWIESEN | Tomboulis SU(2)/Z2: U_p=(-1)^{db}V_p exact; b not covariant, [z] invariant; centre-neutral channels depend only on V-marginal; centre-only mechanism not universal (G2,F4,E8) | T38-P1 | theory/YM-T041-centre-decomposition-slab-variance-reduction-column-factorisation-2026-12-03.md |
| T41-P2 | theorem | BEWIESEN | Slab identity E Var(f(X)\|Y)=<f,(I-P^2)f>; delta-form equivalent to OBL-BRIDGE with q^2=1-delta (reformulation) | T33-P1 | theory/YM-T041-centre-decomposition-slab-variance-reduction-column-factorisation-2026-12-03.md |
| T41-P3 | theorem | BEWIESEN | (A)+(B) => delta >= c/(rC); local form (A_cyl)+(B_cyl) on the 4D Wilson Gibbs measure |  | theory/YM-T041-centre-decomposition-slab-variance-reduction-column-factorisation-2026-12-03.md |
| T41-P4 | theorem | BEWIESEN | Massless field: (A) fails, C >= cR/b (Gagliardo); massive Gaussian: (A) holds; Maxwell failure sits in (A) |  | theory/YM-T041-centre-decomposition-slab-variance-reduction-column-factorisation-2026-12-03.md |
| T41-W1 | theorem | WIDERLEGT | T038 rate \|\|K_hat(q)\|\| <= C\|q\| from l1 alone (counterexample \|n\|^{1/2}P_perp); needs first moment | T38-P1 | theory/YM-T041-centre-decomposition-slab-variance-reduction-column-factorisation-2026-12-03.md |
| OBL-ACYL | obligation | OFFEN | Branch B4 core: uniform column factorisation (A_cyl) of the 4D Wilson measure, uniform in a and L (spatial strong mixing) | OBL-BRIDGE | theory/YM-T041-centre-decomposition-slab-variance-reduction-column-factorisation-2026-12-03.md |
| OBL-BCYL | obligation | OFFEN | Branch B4: column information loss (B_cyl) uniform in boundary data at fixed beta,b,l [T044: closed at fixed a (Doeblin); open uniformly in a] | OBL-BRIDGE | theory/YM-T041-centre-decomposition-slab-variance-reduction-column-factorisation-2026-12-03.md |
| T42-P1 | theorem | BEWIESEN | Non-commutativity forces misalignment of any covariant projection field n (all Gribov copies); projected flux gauge-invariant; monopole dichotomy | T38-P1 | theory/YM-T042-abelian-projection-kinematic-disorder-refuted-obl-dis-2026-12-03.md |
| T42-W1 | theorem | WIDERLEGT | Kinematic disorder routes: uniform monopole density => decay (compact U(1) massless); config-level non-commutativity => projected Cartan decay (U(1)^3 Gaussian) | T38-P1 | theory/YM-T042-abelian-projection-kinematic-disorder-refuted-obl-dis-2026-12-03.md |
| OBL-DIS | obligation | OFFEN | Projected-flux channel contraction sup_k <Psi_k,T^{2N}Psi_k> <= q_H^2\|\|Psi_k\|\|^2 uniform in a,L; implied by OBL-BRIDGE (necessary test) | OBL-BRIDGE | theory/YM-T042-abelian-projection-kinematic-disorder-refuted-obl-dis-2026-12-03.md |
| T43-P1 | theorem | BEWIESEN | Helffer-Sjostrand on SU(2)^E (A invertible, H^1=0); weighted conjugation: A>=alpha on all 1-forms => \|Cov\| <= (2/alpha)e^{-theta d}\|\|dF\|\| \|\|dG\|\|, theta~sqrt(alpha/J) | T41-P2 | theory/YM-T043-witten-laplacian-route-weighted-resolvent-scope-and-gauge-obstruction-2026-12-03.md |
| T43-W1 | theorem | WIDERLEGT | Variance form of the route-D bound; route D necessary for the gap (strictly stronger, Ising analogue) |  | theory/YM-T043-witten-laplacian-route-weighted-resolvent-scope-and-gauge-obstruction-2026-12-03.md |
| OBL-WITTEN | obligation | OFFEN | Route D: coercivity alpha_a/J_a >= c a^2 on all (incl. vertical) 1-forms at weak coupling, uniform in L (gauge obstruction) | OBL-BRIDGE | theory/YM-T043-witten-laplacian-route-weighted-resolvent-scope-and-gauge-obstruction-2026-12-03.md |
| T44-P1 | theorem | BEWIESEN | Column Doeblin: c_BCYL >= 1-(1-e^{-2J})^{2k}, volume-independent at fixed a; bound degenerates super-exponentially as a->0 | T41-P3 | theory/YM-T044-column-doeblin-contraction-weighted-factorisation-physical-spectral-criterion-2026-12-03.md |
| T44-P2 | theorem | BEWIESEN | Weighted factorisation Var F <= C* sum E[c_j Var(F\|F_j)] => delta >= 1/(rC*); compact U(1) Coulomb must fail it; exterior-measurable Z refutes (A_cyl) | T41-P3 | theory/YM-T044-column-doeblin-contraction-weighted-factorisation-physical-spectral-criterion-2026-12-03.md |
| T44-P3 | theorem | BEWIESEN | Spectral criterion: moment convergence + vanishing weight below m' for a total family + unique vacuum => sigma(H) in {0} u [m,inf) | T33-P2 | theory/YM-T044-column-doeblin-contraction-weighted-factorisation-physical-spectral-criterion-2026-12-03.md |
| OBL-PHYS | obligation | OFFEN | TOP NODE: continuum connected correlations of a total family of local gauge-invariant observables decay with rate m>0, unique vacuum (OBL-BRIDGE is one sufficient route) |  | theory/YM-T044-column-doeblin-contraction-weighted-factorisation-physical-spectral-criterion-2026-12-03.md |
| OBL-WCYL | obligation | OFFEN | Open core of B4: C* < inf uniformly in a,L for renormalised block-scale column coefficients | OBL-ACYL, OBL-BCYL | theory/YM-T044-column-doeblin-contraction-weighted-factorisation-physical-spectral-criterion-2026-12-03.md |
