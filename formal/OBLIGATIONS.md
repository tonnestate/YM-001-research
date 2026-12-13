# YM-001 formal layer — status and open obligations (2026-12-04)

Files: `formal/YM001/Reconstruction.lean`, `formal/YM001/Commutator.lean`, `formal/YM001/FiniteSize.lean`.
Build: `cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean <repo>/formal/YM001/Reconstruction.lean`
Lean 4.35.0, Mathlib v4.35.0. Compiles without errors or warnings. Contains no `sorry`, no `admit` and no `axiom`.

## Proved (`#print axioms`: only propext, Classical.choice, Quot.sound)

| Lean name | content | source |
|---|---|---|
| `YM001.two_scale` | orthogonal split, IR and UV floors ⇒ (md/(m+d))‖f‖² ≤ q(f) | T084 §1 |
| `YM001.martingale_key` | ‖g‖ ≤ ‖h−k‖ + ρ‖h‖ | T087 §1 |
| `YM001.doubling_recursion` | F_n ≤ c/(1−γ/2)·2ⁿ for γ < 2, uniform in the number of scales | T087 §1 |
| `YM001.free_dispersion_no_uniform_gap` | 4 sin²(π/L) < m for some L: the free field has no uniform gap | Maxwell control (G4) |
| `YM001.kernel_constraint` | q_IR = q_ref + r, r ≥ −η q_ref, η < 1, q_IR(Ω) = 0 ⇒ q_ref(Ω) = 0 | T083 Prop 4.1 |
| `YM001.norm_comm_le`, `commutator_small_field` | ‖uv−vu‖ ≤ 2‖u−1‖‖v−1‖; ‖C−1‖ ≤ 2ε² for unitaries | T089 |
| `YM001.abelian_commutator_trivial` | commutators are trivial in an abelian group (U(1) control) | T089 / G4 |
| `YM001.small_large_core` | Var ≤ (1/η + (1+η^{−1/2})²/ε)·D (real core of the η* bound) | T086 §1 |
| `YM001.influence_pow`, `influence_pow_range`, `influence_tail` | ‖Cⁿ‖_∞ ≤ κⁿ; finite range; tail κ^d/(1−κ) | T090 S3a |
| `YM001.eigen_le_of_decay`, `mass_ge_of_eigen` | decay of iterates ⇒ \|λ\| ≤ κ ⇒ m ≥ −log κ/τ₀ | T090 S3a |
| `YM001.weight_obstruction` | weights cannot push a strongly coupled symmetric pair below c | T090 §2(c) |
| `YM001.diag_weight`, `diag_weight_inf` | some weighted row sum ≥ its unweighted row sum; constant row sums ⇒ inf over diagonal weights = s | T093 §1.4 |
| `YM001.one_sub_pow_le_exp`, `screen_compose` | (1−x)ⁿ ≤ e^{−nx}; r^{A−2}K ≤ K e^{−(A−2)x} (surface screening composition) | T093 §2.3 |
| `YM001.pos_decomp` | K¹K² = (1−ε)² + R, R ≥ 0; non-constant probability ≤ 4ε/(1+ε)² ≤ 4ε | T093 §2.4 |
| `YM001.area_threshold`, `fused_rate` | log(M/ε) ≤ s ⇒ Me^{−s} ≤ ε; 4ε_A ≤ e^{−A/(64t)} past the threshold | T093 §2.3, §3.5 |
| `YM001.su2_grading` | fusion-conserved SU(2) charges are Z₂ (φ(n) = nφ(1), 2φ(1) = 0) | T093 §4.4 |
| `YM001.popoviciu`, `gruss` | weighted variance ≤ (M−m)²/4; \|Cov\| ≤ ¼ osc·osc (owner product bound D ≤ L_A L_B) | T094 §1, T095 §1 |
| `YM001.log_ratio_le`, `kappa_quarter` | log((1+ε)/(1−ε)) ≤ 3ε for ε ≤ ½; (9/4)Xε² = ¼ at ε = 1/(3√X) | T095 §1 |
| `YM001.frame_projector`, `frame_symm`, `frame4`, `frame6` | S v = c v ⇒ S² = cS; 4 sites: c = 6, tr 12 (rank 2); 6 sites: c = 24, tr 120 (rank 5) | T094 §3 (Recoupling.lean) |
| `YM001.slice_energy`, `twist_energy` | Stokes + Cauchy–Schwarz: K flux slices of area ≤ m force energy ≥ 2K/m (4D marginality) | T095 §2 |
| `YM001.UniformGap` | **definition** of the target statement; not proved, not assumed anywhere | principal target |

## Principal theorem: NOT PROVED

`UniformGap` for the actual SU(2)/SU(N) Kogut–Susskind or Wilson energy form is open. It is the Clay problem.

Formalisation blockers. These are missing infrastructure, not mathematics:
- F1: Mathlib lacks the Laplace–Beltrami operator on SU(2) or the Peter–Weyl decomposition. Without one of them the electric term
  (g²/2a)ΣE² cannot be defined.
- F2: the self-adjoint unbounded H_KS on L²(SU(2)^E, Haar)^{gauge}, together with its form domain.
- F3: the Wilson transfer operator T = e^{−V/2}Ke^{−V/2} and its positivity (reflection positivity).

Mathematical obligations (OPEN in T088 and T089; none is formalised as a hypothesis of a proved theorem):
- IR: m_IR > 0 for the exact reconstructed form at ℓ_UV. By T088 §1 this is equivalent to the gap. Constraints:
  - T082 Obstruction A: the estimate must depend on f^{abc} ≠ 0.
  - T083 Prop 4.1: the comparison operator must annihilate the exact IR vacuum.
  - T082 Obstruction B: T080 does not cover the crossover.
  - T089: commutator mixing alone fails.
- UV: per-scale ρ_j² < 1/2 (T088 U1–U3). This rests on Bałaban (H_traj), which is EXTERN and whose proof is unpublished.
- Continuum and Jaffe–Witten: OS axioms, the infinite-volume limit, uniqueness, and all compact simple G.

## Dependency chain of the principal theorem

```
UniformGap(YM)  ⇐  two_scale  [proved]
                     ├─ hUV: d* = 1/(C ℓ_UV) ⇐ martingale_key + doubling_recursion [proved]
                     │        ⇐ ρ_j² < 1/2 per scale ⇐ U1, U2, U3 [OPEN] ⇐ Bałaban H_traj [EXTERN]
                     └─ hIR: m_IR > 0 at ℓ_UV                                         [FIRST OPEN IMPLICATION]
```

## Decomposition of hIR into independent subgoals

Write gap_R(a) for the gap of the exact form restricted to a periodic box of physical side R at spacing a.

- **S1 — finite box, fixed a: gap_R(a) > 0.**
  - True mathematically: compact resolvent on L²(SU(2)^E)^{gauge}, and Perron–Frobenius for e^{−tH}, which is positivity improving,
    gives a simple ground state.
  - Not formalised; it needs F1 and F2. It contains no IR content.
- **S2 — fixed R, uniform in a: inf_a gap_R(a) > 0.**
  - This is a UV statement in a fixed physical box. It is BEDINGT on U1–U3 and H_traj.
- **S3 — uniform in R: inf_R gap_R > 0.** This is the genuine IR content. It splits into:
  - **S3a:** a finite-size criterion for a reflection-positive, **non-frustration-free** transfer operator. An estimate in one box R₀
    above a threshold θ(R₀) must imply a gap for all R. Knabe and Gosset–Mozgunov need frustration freeness, which Yang–Mills lacks
    (T083 §4). Dobrushin–Shlosman / Martinelli–Olivieri finite-size mixing conditions exist for classical spin measures; for the
    nonabelian effective gauge measure at scale ℓ_UV a version is OPEN.
  - **S3b:** the box estimate at one R₀ for the effective theory at coupling g_UV, with no small parameter (T082 Obstruction B).
    It has to fail for U(1) (T082 Obstruction A, `abelian_commutator_trivial`, Coulomb phase). It has to be analytic, since
    numerics are excluded by owner directive. OPEN.
- **Excluded routes (proved obstructions; their valid intermediate results are kept):**
  - lossy Feshbach recursion (T082 Thm 2);
  - Haar-constant references (T081, `kernel_constraint`);
  - T080 terminal mechanism (T082 Obstruction B);
  - global small-field split (T086 §1);
  - frozen-corridor B2 (T087 Stokes);
  - stand-alone commutator mixing (T089).

S3a combined with S3b is not a restatement of the gap. S3b is a property of one finite box, and S3a is a structural implication.
Neither is proved.

## Update T090

S3a is BEWIESEN, modulo the classical EXTERN Dobrushin/RvH comparison theorem. S3b reduces to (B-inv) (T090 §3):
the gauge-invariant block influence at a fixed physical scale must be ≤ κ < 1. It is OPEN and is the principal obligation.

## Update T093

- (B-inv)_bare ⟺ s(ℓ,a) < 1, where s is the row sum. It is independent of i and L, and diagonal weights add nothing (§1).
- Fused-root improvement of Shen §6: in the rate of Thm 6.1 only (EXTERN framework), with no isotropic claim.
- Coupled surfaces: sign-blind foam estimates (fusion + seam integration + absolute sums) are satisfied by U(1) and cannot give the
  nonabelian bound. Principal obligation (C1): a sign-sensitive SO(3)×Z₂ resummation at fixed physical scale. OPEN.

## Update T094/T095

- The owner's coupled-surface product bound is BEWIESEN under the factorisation (F_C).
- T094: no isotropic fused factor. Every sign-blind construction transfers to U(1) (Maxwell transfer), so the realisation reduces
  to (C1).
- T095: (F_C) implies a component twist (vortex) free energy ≤ 3ε. In d = 4 the classical twist cost is ≥ ½ for every box,
  whatever its size or anisotropy. Components with |C| ≲ β/log β are excluded rigorously. The O(log²(1/a)) area count holds only in
  2D.
- Merged principal obligation (V) = T093 C1: physical-scale vortex free energy ≤ 3ε, uniformly in a. OPEN.

## Update T096 (2026-12-04)
- New Lean file `formal/YM001/CenterTopology.lean` (std axioms): twist_eater, re_conj, re_mul_ge, re_mul_ge_cos, re_prod_ge,
  prod_ne_neg_one, bianchi_sign (b_p > √3/2 ⇒ δη = 1), u1_twist_min (exact U(1) twist minimum per slice), ito_seiler.
- T096 Thm 4.1: SO(3) monopoles have positive density; P(monopole-free) ≤ (1 − p_m e^{−108β})^{|Λ|/8}. Global class
  weighting of SO(3) backgrounds is ill-posed in infinite volume (Cor 4.2); C1 stays = (V), OPEN.
- Twist eating needs non-contractible cycles; T095 box bounds hold for SU(2). Neutral sector and trivial-centre G: OPEN.

## Update T097 (2026-12-04)
- New Lean file `formal/YM001/FixedLatticeEntropy.lean` (std axioms): comm_sub, normSq_comm_sub_one, anticomm_char,
  rare_class_dominates.
- Fixed lattice: Z_τ/Z₀ ≍_Λ β^{−3/2}/log β, F_v = (3/2)log β + log log β + O_Λ(1) (two-sided relator reduction + singular
  central stratum). Not uniform in Λ.
- T096 Lemma 4.3 interpretation retracted (erratum in T096); Thm 4.1 holds under ν₀ and ν_τ, fixed β only; no continuum monopole
  density. (V)/C1, neutral sector: OPEN.

## Update T098 (2026-12-04)
- New Lean file `formal/YM001/MonopoleLoop.lean` (std axioms): re_mul_comm, re_mul_sq_le, normSq_sub_one, re_perturb,
  shared_plaquette, other_plaquette, cost_values, exponent_ok, prod_one_sub_le_exp.
- E v_p ≤ A(β) proved (T092 §4 caveat closed), also twisted (≤ 6A(β)).
- Microscopic monopole proliferation in fixed physical boxes under ν₀ and ν_τ: BEDINGT on trajectory hypothesis; abelian-blind.
- Frame randomisation: fixed-insertion transport bounds cannot see twist eating. New obligation (F): gauge-covariant transport with
  controlled Jacobian. (V)/C1, neutral gap: OPEN.

## Update T099 (2026-12-04)
- New Lean file `formal/YM001/CovariantTransport.lean` (std axioms): covariant_central, conj_close, mul_close, re_lipschitz.
- Single-link covariant maps are centre multiplications; triangular covariant transports are exactly Haar-preserving (T098 (F)
  Jacobian framing corrected).
- Rigorous frame-coherent Gibbs bound F_v ≤ β[κ + |S*|(A+√(2A)) + 2√2 Σ√(1−⟨W(lasso)⟩)].
- The Jensen-transport route to C1 is self-defeating (heuristic). Remaining (F′): an entropy / beyond-Jensen F_v bound. (V)/C1,
  neutral sector: OPEN.

## Update T100 (2026-12-04)
- New Lean file `formal/YM001/SeamTransport.lean` (std axioms): stab_mono, crossing_identity, crossing_stability, conj_pure_re.
- Owner (F) items verified: optimal one-link rotation/radial transports, W = F_v + KL, checkerboard obstruction inf W/(β|Σ|) → 2,
  joint seam transport (shared frame q), crossing compensation, adjoint seam bound, stabiliser obstruction (scope: full covariance).
- Gap in owner's crossing bound derivation closed (second-order expansion, Lean). Linear terms cancel pointwise in q.

## Update T101 (2026-12-04)
- New Lean file `formal/YM001/UVHolonomy.lean` (std axioms): bessel_ratio, ratio_mono, geom_le_exp, deficit_lower, greedy_indep,
  second_deriv_unit, laplace_deg_one.
- UV adjoint loop bound 3ρ^{⌈n/19⌉} proved; T100 seam bound RHS ≥ Θ(L³) (bound, not W). Same damping in U(1) Coulomb phase:
  no gap information.
- SU(2) Wilson flow Jacobian log J = 12∫(A−|P|)ds exact. W(Φ⁻¹TΦ) = F_v + KL(flowed); inf = F_v + KL(flowed fixed marginals).
- Order Φ⁻¹TΦ amplifies UV (Gaussian control exact); use smooth-profile insertion instead. Relative centre elimination: in a box
  every twist ≡ boundary centre change (equivalent reformulation).
- OPEN: KL bound on flowed fixed marginals uniform in a, L (≡ (V)/C1); neutral sector; IR gap.

## Update T102 (2026-12-04, standing autonomous directive)
- New Lean file `formal/YM001/TwistDeterminant.lean` (std axioms): cheb_prod, anti_per_ratio, log_ratio_tail, walk_compare,
  second_order, pair_sum_le.
- T101 KL criterion corrected (sufficient, not equivalent). Owner determinant reconstruction verified, with a cutoff-independent
  majorant. Adjoint TE Gaussian = ⊕ scalar Z₂ twists. Collective Gaussian transport exact.
- Walk comparison: central cocycles only (adjoint TE ⇒ flat only).
- Exact Wilson Hessian = Re V_p|S|² + 2(ΣZ×Z)·Im V_p. The bare positivity criterion fails w.h.p. for L ≳ β^{1/4}.
- Exact sector UV cancellation via thermodynamic integration.
- Routes R1 (multiscale collective transport ⇒ C1 given (H_traj) + IR block mass), R2 (centre-equivariant RG + strong-coupling
  endpoint; Ito–Seiler gap), R3.
- (IR) at ℓ_UV and the neutral-sector datum merged. OPEN: (IR) / nonabelian gap.

## Update T103 (2026-12-04, owner "Nichtabelsche Krümmungsdynamik")
- Lean `formal/YM001/NonabelianCurvature.lean` (7 results, std axioms): comm_re, sin_prod, witness_deficit,
  witness_decrease, centraliser, plaquette_lower, decay_criterion.
- Matrix-potential relative determinant and short-time heat-trace bound: BEWIESEN. Vacuous for YM adjoint operators
  (Ad(−1) = I, S1). Physical uniformity of v fails on the measure support (S2, needs (H_traj)). Determinant/twist route with
  identical local operators CLOSED (with irreducible-background Prop 5.1; abelian/flat exceptions).
- −30 ≤ inf λ_min(Hess A) ≤ −4; Bakry–Émery window β < 1/15, global BE impossible for β > 1/2.
- Neutral criterion: local decay with F-dependent constants, uniform rate ⇒ K ≥ m(I−P₀).
- Remaining single estimate (IR-BE): effective block action at one physical scale satisfies Ric + Hess S_⋆ ≥ κ, plus (H_traj). OPEN.

## Update T104 (2026-12-04, owner: only IR-BE and OBL-BRIDGE)
- Lean `formal/YM001/BlockedBakryEmery.lean` (6 results, std axioms): osc_bound, antipodal_bias, stokes_norm, conj_norm,
  block_cost, horizontal_obstruction.
- Exact blocked variables (path-product): S★ = −log Z(V) exact; submersion metric g/ℓ, Ric = 2ℓ (no gain, BE scale-invariant);
  exact blocked Hessian = βE[D²A|V] − β²Var(DA|V) ≤ 6β.
- Horizontal IR-BE impossible for β > 2ℓ²[2π² + ℓ⁴(6log(βℓ²)+57.81)], volume-uniform (BEWIESEN); reach aℓ_A → 0.
  All perturbative scales: BEDINGT (Bałaban form). Fixed physical scale: OFFEN, undecidable with present inputs.
- Maxwell: IR-BE impossible for U(1) at every scale (BEWIESEN).
- OBL-BRIDGE: (IR-BE, B2 quasi-locality, B3 conditional decay) ⇒ H_L − E₀ ≥ m′(I−P₀) in all electric and magnetic
  sectors (BEWIESEN as implication). B2/B3 OFFEN.

## Update T105 (2026-12-04, owner: prove the conditional-variance form of IR-BE; B2, B3 same blocking)
- Lean `formal/YM001/ConvolutionSmoothing.lean` (8 results, std axioms).
- Path-product blocking: interior path links conditionally independent ⇒ Fourier smoothing (no fibre convexity);
  ‖r_b − 1‖_{C²} ≤ K(β)e^{−(ℓ−5)/(4β+1)}. Owner's operator = Ric + Hess S★ ≥ 2 − δ₂ − δ₁²min(4N_b, χ_V): κ → 2 at fixed
  physical scale/volume, uniform in a (BEWIESEN); volume-uniform ⟺ bounded conditional susceptibility (OFFEN).
- Obstruction: same blocking is information-free at physical scale; B3 ≡ unconditional decay up to O(γ); bridge tautological;
  κ>0 kinematic (U(1): κ=0). Informative path-product blocks only sub-physical.

## Update T106 (2026-12-04, owner: Bałaban-type multi-path blocking; (R)+(BE)+B2/B3)
- Lean `formal/YM001/MultiPathRandomization.lean` (5 results, std axioms).
- UV randomization: every one-step blocking through privately segmented long paths (path product, dense tubes, staples,
  any projection/weights) is TV-close (≤ 2MK₀e^{−(m−3)/(4β+1)}) to independent of the fine field at fixed physical scale:
  no retention, information-loss curvature → rejected (BEWIESEN).
- Any blocking: ambient BE(κ) ⇒ P(θ_p ≤ θ₀ | rest) ≤ (2/3π)e^{(2−κ)π²/2}θ₀³, median block angle ≥ 0.0496 (BEWIESEN).
- Hierarchical/overlapping (true Bałaban, flow smearing) at ℓ★Λ = O(1): (R), (BE), B2, B3 OFFEN.

## Update T106 scope correction (2026-12-04)
- T106 §5 S1–S8: TV bound is local (per finite block set B, ≤ 2M_Bε), volume-uniform only in that form; rejection is an (R)
  statement at TV level, not a C² curvature identity (C² only for path product, T105); Φ_*Haar = Haar needs common endpoints
  + endpoint equivariance; dense class needs a slice avoiding I; staple ends not private; cross-direction sparsity via
  I₈ = {Σz ≡ 2μ mod 8} (Lean `I8_sparse`, `I8_run`, BEWIESEN), m → m/8; trajectory condition aβ(a)log(1/a) → 0;
  Thm 2.1 ambient BE only; "Bałaban-type" = one-step only.
- Hierarchical/overlapping Bałaban at ℓ★Λ = O(1): no estimate and no obstruction obtained (OFFEN). Each L = 2 step has no
  private runs of length ≥ 8, so T106 Thm 1.2 does not apply per step; the necessary conditions (oscillation, anti-concentration)
  are not violated at O(1) block angles. Missing input: a volume- and a-uniform two-sided bound on the conditional law of the
  renormalized block link in the large-field region at the crossover scale (Bałaban controls only ℓ★Λ ≪ 1).

## Update T107 (2026-12-04)
- Isometric μ_β-preserving quotients cannot be blockings (orbit through 1 ⊆ ker Hess A, dim 3n+9 < fibre 12n(1−b⁻⁴);
  Lean rank_count/dim_gap/fibre_exceeds_kernel); curvature-preserving quotients cannot create IR-BE (T103). BEWIESEN.
- Eckmann mean obstruction correct (Lean no_symmetric_mean) but not an obstruction to OBL-BRIDGE (a.e.-defined Φ suffices;
  Bałaban averages only in small field). 
- Averaged cube criterion BP(n,ϖ) (hexagonmath 2610.00341v7 Def 62/Thm 64/Prop 67, read in TeX): weaker than sup-Dobrushin,
  but implies clustering ⇒ not a weaker screening condition; best single OBL-BRIDGE target (replaces IR-BE+B2+B3). OFFEN at n=ℓ/a.
- T028 angular channel OFFEN (R_ij pointwise unbounded). Exponential-in-k decay of E Σ(C^k) WIDERLEGT (trapped pair,
  Lean trap; full support BEDINGT). Open: distance decay via multi-site large-deviation bound for the deficit field.

## Update T108 (2026-12-04)
- Wilson force-mass bound (T029 Thm 1.1 analogue, all su(2) directions): E[F²(D_aA)²] ≤ (12/β)‖F‖² + (4/β²)‖D_aF‖² BEWIESEN;
  abelian-blind, so local rare-event control cannot give BP (BEDINGT on U(1) Coulomb phase, EXTERN).
- PNP V26 §7 transfer: R₄ = 1 + Σσ⁴ correct and multiplicative; exact gauge-orthogonal crossing blocks give
  R₄(cube; ext) − 1 ≥ 2(n−2)n²ω₁⁴ → ∞ at fixed physical scale (all sectors) — R₄ ≤ 2−ε WIDERLEGT; recursive two-block
  certificate ≥ 1 + ω₁log₂(L/n) — scheme WIDERLEGT. Open: gauge-invariant compressed R₄^𝒜; BP itself.

## Update after T108: operator-norm separator contraction (2026-12-04, no new T file)
- Correction to the reading of T108 Thm 3.4: it refutes only the Schatten criterion R₄ ≤ 2−ε, not separator contraction.
  Owner example: N independent binary pairs, σ = 1/2: R₄ = (17/16)^N → ∞, gap 1/2. T108 Thm 3.5 uses σ₁ (operator norm) and
  concerns non-overlapping recursive bisection only.
- Operator-norm separator contraction is exact and multiplicative: for a Markov chain X — Z — Y, ρ(X,Y) ≤ ρ(X,Z)ρ(Z,Y)
  (T_XY = T_XZ T_ZY on mean-zero parts).
- Overlapping time-slab blocks: by RP and the transfer identity (T104 Thm 4.3 (i)–(iii)), in the infinite-time limit state
  the gauge-invariant maximal correlation is ρ^𝒜(U_{t≤0}, U_{t≥w}) = ‖(𝕋/λ₀)^w|_{Ω⊥}‖ = e^{−wΔ_L}. This holds exactly,
  over all electric-flux sectors (spatial Polyakov loops ∈ ℋ_L) and per magnetic twist.
  - Upper bound: the Markov property through slice 0, with contraction of the conditional expectation.
  - Equality: slice functions FΩ are dense.
- Consequence (rigorous): volume-uniform ρ^𝒜 ≤ 1−ε at physical overlap w = ℓ★/a ⇔ Δ_L ≥ |log(1−ε)|a/ℓ★ ⇔ physical gap
  ≥ |log(1−ε)|/ℓ★. In slab geometry the target is exactly the mass gap; no weaker intermediate exists.
- One-step (local) contraction ρ_step = e^{−Δ_L}. A uniform bound ρ_step ≤ 1−c would force the physical gap ≥ c/a → ∞. So
  local separator bounds must degenerate as a → 0 for any nontrivial continuum limit with finite masses. Contraction can
  come only from accumulation over ℓ★/a steps. Cube-shell geometry: same Markov product, same conclusion.
- OBL-BRIDGE: OFFEN.

## Owner G₂ certificate (PNP/RustedDuck transfer), 2026-12-04, no new T file
- Implication BEWIESEN (Schur complement). Assumptions: T = T̂^{⌈τ/a⌉}, 0 ⪯ T ⪯ I, TΩ = Ω, Ran V ⊥ Ω, G₀ > 0,
  P = VG₀⁻¹V*, Q = I − P_Ω − P.
  - On Ω⊥ = Ran P ⊕ Ran Q write T = [[A, B], [B*, D]].
  - Since D ⪯ γQ, (qQ − D)⁻¹ ⪯ (q−γ)⁻¹Q.
  - BB* = PT²P − (PTP)², because PTP_ΩTP = PP_ΩP = 0.
  - In W = VG₀^{−1/2} coordinates the Schur condition reads Ĝ₂ − Ĝ₁² ⪯ (q−γ)(q − Ĝ₁). Conjugating by G₀^{1/2} gives the
    boxed condition, and it yields T ⪯ P_Ω + q(I − P_Ω).
  - G₁ ⪯ qG₀ follows from the boxed condition, so it is redundant.
  - T commutes with P_Ω, so C(kτ) = (I−P_Ω)T^k ⪯ q^k(I−P_Ω).
  - Rounding: a⌈τ/a⌉ ≥ τ, so the correct conclusion is Δ ≥ −log q/(a⌈τ/a⌉) ≥ −log q/(τ+a), not −log q/τ.
- The hypotheses are equivalent to the gap (a reformulation, not progress):
  - (⇒) If dim V = r, then QTQ ⪯ γQ gives, by min–max, at most r eigenvalues of T|Ω⊥ above γ.
  - (⇐) If Δ_L ≥ m uniformly, take V = 0 and γ < q with γ = e^{−mτ}.
  - So QTQ ⪯ γQ with r and γ uniform in a and L is the mass gap up to finitely many states. The boxed condition only closes
    those r states.
- Maxwell control: for U(1), T has ≍ (L·log(1/γ)/τ)³ eigenvalues above γ (photon modes e^{−τ|k|}). So QTQ ⪯ γQ fails for
  every V of rank independent of L, and the certificate correctly produces no false gap.
- Proving QTQ ⪯ γQ for SU(2) without clustering or a gap: OFFEN; no available tool.

## Owner replica-cluster switching + G₂ (2026-12-04): premise WIDERLEGT as posed, no new T file
- Setting: U, U′ are independent replicas of μ (E F² = 2Var f for F = f(U) − f(U′)), and the clusters are the components
  of the disagreement set {e : U_e ≠ U′_e}. Switching on such a cluster is the only measure-preserving swap.
- Lemma (BEWIESEN): every single-link marginal of μ is Haar (gauge invariance), so P(U_e = U′_e) = 0. Hence a.s. the
  disagreement set is all of E, and there is one cluster, K = Λ.
  - F^Λ = −F, so E|F − F^Λ|² = 4E F² = 8 Var f.
  - The sum is exactly 8Var f, i.e. θ = 1 for every f, β and L, and as soon as diam Λ > ℓ★.
  - This holds even at β = 0, where the gap is trivial. The inequality is blind to the gap, and θ < 1 is impossible.
- Repair by dependent couplings (Doeblin/maximal coupling, van den Berg–Maes):
  - The boundary-uniform agreement probability per link is ≤ inf_U p_h(U)/1, with p_h ∝ e^{βRe(Uh)} and ‖h‖ ≤ 6.
  - With Z(s) ≥ c s^{−3/2}e^{s}, this is ≤ C s^{3/2}e^{−2s} at s = 6β. It → 0 as β → ∞, so it works only in the Dobrushin
    regime (small β), not along the continuum tuning.
  - An averaged (non-uniform) coupling needs the decorrelation that is to be proved.
- Consequence: QTQ ⪯ γQ cannot be derived from this premise. The G₂ certificate stays at its proved implication (Schur, see
  above). QTQ ⪯ γQ uniformly in a, L: OFFEN.

## Update T109 (2026-12-04)
- IMS error is extensive for local small-/large-field splits; state-independent local bounds cannot exceed it. Energy
  coercivity Q(H−E₀)Q ⪰ cQ does not give QTQ ⪯ γQ (Jensen). Owner force–curvature bound is verified (Euclidean, Dirichlet,
  s ≥ 6/ε ⇒ ≥ 3s/2). Open: its transfer to the Ω² Dirichlet form, the small-staple region, QTQ ⪯ γQ.

## Update T110 (2026-12-04)
- Hamiltonian G₂ certificate: implication BEWIESEN; hypothesis QKQ ⪰ c★Q ≡ λ_{r+1}(K|Ω⊥) ≥ c★.
- New: λ_k ≤ κE_{Ω²}|∇F|²/E[Var(F|outside paths)] for k ≤ M ∝ L³ (Feynman–Kac spatial Markov property, no clustering), so
  c★ ≤ ℰ_loc. Remaining: the lower bound λ_{r+1} ≥ c·ℰ_loc, i.e. variance tensorization for Ω² (OBL-MIX).

## Update T111 (2026-12-04)
- Var_{Ω²} ≤ C★𝒟 ⇔ gap ≥ κ/C★ (target = gap; an a-uniform C★ is impossible if Δ is finite). Non-circular form: block tensorization constant C_BP × local Poincaré.
- BEWIESEN: local Poincaré for Ω² conditionals (static and path-conditioned), Var ≤ (Γ_R/3)E|∇_R|², Γ_R = e^{16tN_R/g⁴}h(t)^{2n_R}; L-uniform, all sectors; gap ≥ 3κ/(C_BP mΓ). Not a-uniform at physical size.
- Knabe with deficit BEWIESEN; Gaussian patch gap O(m⁻²) < 4RD/m for every boundary ⇒ deficit weighting cannot remove the bulk deficit. Open: C_BP (≡ patch gap at scale ≥ ξ).
- T111 §6: Schur certificate implication BEWIESEN; universal free-projection certificates impossible; minimal input = pair Friedrichs cosine c, certificate S² ⪰ (1−D·c)S; D·c<1 OFFEN. ML/SDP discovery needs numerical Gram data (rule conflict), not run.

## Update T112 (2026-12-04)
- Plaquette bound 1−E Re U_p ≤ (2logβ+18.5)/β (trial ball + convexity, volume-uniform). Schur: ρ(X,Z|W) ≥ E[Re U_p|W] for adjacent regions, all G incl. centerless.
- Obstructions: adjacent-separator contraction saturates (→1 along the trajectory); massless Gaussian has sup Σc ≥ 1 for every geometry. Anchor: Σc ≤ 144β²DN_XZN_ZY at strong coupling.
- Open: sup Σc < 1 at block scale ≳ ξ using separated separators (nonperturbative).

## Update T113 (2026-12-04)
- ρ_max ≥ |E⟨f,h⟩_HS|/d (trace Cauchy–Schwarz, every representation channel incl. centerless).
- Crossing saturation c_BC ≥ 1 − C_ρ ε_β. Every box and box-shell cover has 24 crossings ⇒ sup Σc ≥ 24(1−ε_β) ≥ 1: the pair-angle Schur criterion is WIDERLEGT at weak coupling, independent of block scale and of separated factors.
- Separated shell factor (adjoint screening) OFFEN and no longer decisive. Remaining route: patch-level certificates (input: patch gap ≳ ξ).

## Update T114 (2026-12-04)
- RP loop certificate: per-F empty; on a dense V ⇔ gap; finite V with all k ⇔ no light overlap; elimination preserves the feasible set (SDP duality).
- Obstruction: truncation ℓ ≥ τ/a, SDP size ≥ 4^{τ/a}/(2τ/a+1); no a-independent certificate.
- Continuum per-family criterion: δ_V(a) → 0 non-uniformly suffices (regulator states harmless); BEDINGT on the OS limit. Open: feasible-width → 0, OS limit.

## Update T115 (2026-12-04)
- Truncated moment sets: ε_F(a,N) ↓ 0 at fixed a in finite volume (compactness + Giles + ℒ-invariance uniqueness); a certified diagonal schedule N(a) exists (non-quantitative). Infinite volume ⇔ Gibbs uniqueness.
- The width is ≥ the torus finite-size sensitivity at size N, so N(a)a ≳ max(ℓ_F, ξ). No gap information; quantitative widths and compressed certificates OFFEN.

## Update T116 (2026-12-04)
- Haar–Poisson loop certificate: ε_F(a,L,N) ≤ 2C_F r_N(z), z = 2β|P|; explicit C_F and schedule N = O(β(L/a)⁴ + (L/a)⁴log(L/a) + |S_F|log j_F); no gap or clustering used (H1′ positivity of open-line Grams; Lukács).
- The true width is volume-independent for L > N; a volume-uniform rate ⇔ quantitative Gibbs uniqueness and finite-size control (mixing). Contraction cannot remove the volume dependence.

## Update T117 (2026-12-04)
- Sparse SD certificates: ‖R‖_μ ≥ χ_F(Q) = ‖E[F|U_{Qᶜ}] − μF‖ for every certificate supported in Q (exact). A uniform rate Ce^{−ck^ν} with ν>0 ⇒ (stretched-)exponential clustering; this is not obtainable by OMP or contraction without mixing.
- Fixed-volume certified rate ν = 1/(3n) (from T116). Counting active terms without support/degree is meaningless (k = 1 is exact with a global atom).

## Update T118 (2026-12-04)
- χ_F² = E[F₁F₂] − μF². Certified Dobrushin anchor: χ_F(B_R) ≤ 2‖F‖|S_F|α^d/(1−α) with α ≤ 18 tanh β < 1 for β < ½log(19/17) ≈ 0.0556, volume-uniform.
- The T116 brute-force cost is ≥ N^{3n} (≥ 10^{15800} at ℓ=4, β=2.3). Finite coverage with bounded boxes ⇒ m_phys → ∞ (BEDINGT on finite Δ). The physical target needs an RG step (OFFEN).

## Update T119 (2026-12-04)
- RG induction needs only sup ε_k < ∞ (R_k ≤ α^kR₀ + E/(1−α)); Σε_k = ∞ under one-loop generation ε_k ≳ g_k² (BEDINGT) — harmless.
- UV parameter region non-compact (k_UV ≈ (β(a)−β₁)/0.2575 → ∞): an analytic UV-stability step is unavoidable. One exact crossover block polymer costs ≥ 10^{321} monomials (T116 method). Toy RGs (2D, MK) not run: not evidence for 4D.

## Update T120 (2026-12-04)
- osc stability exact (Lean step_bounds); Birkhoff factor depends only on the kernel, is additive ⇒ volume-uniform α = 1. Local transfer Thm 2.1 BEDINGT on boundary-uniform Dobrushin.
- Certified (Rust): Dobrushin fails for β ≥ 0.13208 (free links) and on β ∈ [0.13208, 4] for single-vMF-kernel links. The boundary-uniform local route is closed on the crossover.
- Σε < ∞ ⟺ retained class ⊇ one-loop induced action; then Σε ≤ 30.04C + geometric (Lean inv_sq_uniform). Remainder bound OFFEN (Bałaban). The osc invariant is gap-neutral (Maxwell).

## Update T121 (2026-12-04)
- Doeblin: log(B/b) = 12βL³ exactly; after gauge projection ≥ 2βN_p (Z₊ = Z₋). The kinetic part is redundant (exact spectrum (I₂/I₁)⁴, volume-independent); the potential is the only extensive source.
- No-go (BEDINGT, ZITAT U(1)₄): positivity + kinetic factorisation + gauge elimination + local potential + spectral filters cannot give a volume-independent m. Non-abelian input is required.
- Large-field C′ non-vacuous only for β ≥ 6280.38. The 17×17 matrix was not supplied.

## Update T122 (2026-12-04)
- 17x17 axial-gauge covariance reconstructed from {0,1}^4: det 82944, tr 179/12, ΔM=48I, Δ ≻ I/4 — BEWIESEN (solver/ym_hypercube_cov).
- c2(SU2) = 2407/3072 exact, tree-invariant over 6 trees; nonabelian invariant −3373/3072; U(1) 289/192 — BEWIESEN (solver/ym_cumulant4).
- Certified Feshbach–Schur enclosures, KS SU(2) 2+1D L=1, g²∈[0.5,6] — BEWIESEN (solver/ym_feshbach_cert).
- OFFEN: explicit g⁴ remainder constant, boundary holonomies, interacting blocks, volume independence.

## Update T123 (2026-12-04)
- Explicit C: |log(Z/Z_G) − 2407/3072 g²| ≤ 3.41e11 g⁴ for g ≤ 1.5e-6 (BEDINGT on supplied coercivity; solver/ym_remainder_c).
- Two-block c₂(AB) = 65989891/44452800, mixed −20100547/355622400 (U(1): +2753/151200); boundary dependence with exact pure-gauge invariance (solver/ym_blocks).
- Orthonormal spin-network Feshbach certificate to g² = 0.25 (solver/ym_spinnet_cert).
- OFFEN: interacting-block RG inequality, certified coercivity constant, sharper C via plaquette-local moments.

## Update T124 (2026-12-04)
- C_I (user formula) = 1.213645e90, tightened 3.491957e84; log: C_log 5.063e84 (g ≤ 5.99e−22), C_glob 1.098e87 (0<g≤1). BEDINGT on S ≥ |A|²/256.
- T122 reconciled: c₂ = 289/256 (U(1)³, charge ½) + 289/384 (colour cross term) − 3373/3072; nonabelian content relative to U(1)³ = −1061/3072. BEWIESEN.
- Face-axial reduction: boundary data = 5 face links; pure-gauge invariance nonperturbative; S_cl = 41/35 s² confirmed in a second gauge. BEWIESEN.
- OFFEN: extensive remainder (polymer bound), certified coercivity, RG inequality with α < 1.

## Update T125 (2026-12-04)
- BEWIESEN: duale Erhaltungsladungen (Oeckl–Pfeiffer) = Gradierungen der Fusionsregeln = Ẑ(G): U(1) kontinuierlich, SU(2) ℤ₂, G₂ trivial; Hamiltonsches Gegenstück (Fluss-Erhaltung). Maxwell-Photon = Goldstone der U(1)-1-Form-Symmetrie (ZITAT) — notwendige, nicht hinreichende Bedingung.
- WIDERLEGT: Verzweigung/Fusions-Nichterhaltung als Massenmechanismus (Kanalgewicht → ½ bei jedem g).
- BEDINGT: Transmutationskriterium 1–4 für Mechanismen. Kein Mechanismus erfüllt es in hergeleiteter Form (OFFEN).

## Update T126 (2026-12-05)
- KN measure mass: d=2 anomaly-finite, d=3 cutoff mass g²c_Aμ = strong-coupling electric gap (T080). Continuum mechanism WIDERLEGT; one-loop crossover μ*/Λ is G-independent (BEDINGT).
- Next open obligation: absence of a bulk transition between the T080 region (g⁴ > 18160) and weak coupling for SU(2)/G₂; U(1) transition = breaking of the continuous 1-form symmetry (T125).

## Update T126–T129 (2026-12-05)
- New Lean file `formal/YM001/PhysicalOperator.lean`: electric_form_nonneg, electric_floor, sandwich_pos, mass_pos (std axioms only).
- F1–F3 resolved mathematically (T129 §1–3) via Peter–Weyl spin-network basis (EXTERN), Kato–Rellich (EXTERN), c_ρ ≥ 0 for all compact G (BEWIESEN). Lean still lacks Peter–Weyl / Perron–Frobenius infrastructure.
- S1 CLOSED mathematically (T129 Thm 4.1). two_scale instantiated on physical H_KS (T129 Thm 5.1).
- S3a optional; U1–U3 needed only for continuum (T129 §6). Remaining: coupling-uniform bridge (T128) + Bałaban UV (EXTERN).

## Update T131
- Kontinuums-Kanal: OPE/Spurgesetz/RP/Positivität insuffizient (Banks–Zaks). Notwendig: Banks–Zaks-falsche Eingabe; Kandidaten K1, K3 (OFFEN).

## Update T136 (2026-12-05)
- OBL-T136-1: Satz 11/11′ (negative mode −a² of the Weitzenböck operator, root-su(2) restriction). Finite matrix algebra; formalisable in Lean/Mathlib.
- OBL-T136-2: Satz 13. a⁴ log coefficient via S³ moments for general constant backgrounds. Identity holds to ≤1.1e−14 relative on 10 000 random backgrounds (Rust beta0); polynomial identity
  ½c(Δ₁) − c(Δ₀) = (11/12)Σtr_adj F². Currently certified for 3 backgrounds (Rust beta0); proof for general A_μ outstanding.
- OBL-T136-3: Satz 12 (even a-expansion with centred covariant block). Currently evidence only (30 cases).
- OBL-T136-4: H17 → theorem: positivity of H + kQ†Q for |F|ℓ² < F_c(k) with an explicit lower bound for F_c.
- OBL-T136-5: H18 (domain of the contraction via the field-strength condition instead of the barrier), including the large-field probability.
