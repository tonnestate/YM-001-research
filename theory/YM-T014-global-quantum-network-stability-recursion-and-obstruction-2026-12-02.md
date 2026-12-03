# YM-T014 — Global Quantum Network Stability: recursive block factorization and its exact obstruction

Date: 2026-12-02. Owner assignment "Global Quantum Network Stability" (sole priority line; other approaches
parked). Labels: BEWIESEN, BEDINGT, OFFEN, ZITAT, EXTERN BEHAUPTET, WIDERLEGT.
Object: the gauge-invariant Kogut–Susskind Hamiltonian
H = (g²/2a) Σ_e C₂(e) + (1/(g²a)) Σ_p (N − Re tr U_p),
and its exact ground-state form (T013 §2): H − E₀ = Ω (g²/2a)(−L) Ω⁻¹, L reversible w.r.t. Ω². Hence
Δ = (g²/2a) / C_P(Ω²), C_P = Poincaré constant of Ω² for the link-gradient Dirichlet form E(f) = Σ_e ∫|∇_e f|²Ω²
on gauge-invariant f. Nothing (funnels, defects, walls, diagonal terms) is assumed.

## 1. Literature on theorem level (step A)

**ZITAT (Yarotsky, CMP 261 (2006), arXiv:math-ph/0412040, Thm 1, read in TeX).** Sites x with Hilbert spaces
H_x, preferred vectors Ω_x; H = H₀ + Φ, H₀ = Σ h_x "classical" (a function of a product orthogonal partition of
unity containing the projection on Ω_x), h_xΩ = 0, h_x ≥ 1 on the complement; Φ = Σ φ_x finite range with
|φ_x(v,v)| ≤ α‖h_x^{1/2}v‖² + β‖v‖². There are α, β > 0 depending only on dimension and range such that: unique
gapped ground state with volume-independent gap γ, thermodynamic limit, exponential clustering, analyticity.
Example 1 (anharmonic crystal) requires |V₂(q_x,q_y)| ≤ c₁(V₁(q_x)+V₁(q_y)) + c₂ and small coupling.
**ZITAT (Caputo–Menz–Tetali 2015, arXiv:1405.0608, Thm "mainth", read in TeX).** Approximate tensorization
of entropy (hence of variance, Prop "athb": AT(C) ⇒ P(C)) with C = (1−γ−κ)⁻¹ if γ+κ < 1, where γ, κ are built
from α_{i,k} = sup ratios of single-site conditional densities under a change of site k (sup over all
configurations). Title and scope: high temperature.
**ZITAT from memory (Martinelli, Saint-Flour lectures 1997, LNM 1717; Martinelli–Olivieri 1994).** Bisection:
strong mixing SM(L,C,m) for all boundary conditions ⇒ spectral gap / LSI of Glauber dynamics uniform in volume,
via a recursion gap(L_{k+1}) ≥ gap(L_k)(1 − C e^{−m √L_k})-type with averaged cut positions.

Hypotheses not met by YM along β(a) → ∞:
- Yarotsky: with H₀ = electric part (links as sites; C₂ diagonal in the Peter–Weyl partition, unique ground
  state = trivial irreps, site gap (g²/2a)C₂,min) the plaquette term is bounded, relative size
  β = 4N/(g⁴C₂,min). Smallness holds only for g⁴ ≥ const (strong coupling). With H₀ = Lüscher blocks: not
  relatively bounded (T013 §28.2).
- CMT: sup density ratios α_{i,k} ~ e^{O(β)} → ∞ as β → ∞; high-temperature only.
- Martinelli: SM for *all* boundary conditions is an input, not an output (see §4 for why it is expected false
  for SU(N) at weak coupling).
- Dobrushin / RvH / spectral-independence type inputs: full-block influence at lattice resolution → 1 or ∞
  (YM-T009 Cor 4.2, Prop 4.3).

## 2. The recursion (steps B–D): what is proved

**Lemma 2.1 (BEWIESEN, Friedrichs-angle block factorization).** Let μ be a probability measure, G₁, G₂ sub-σ-
algebras with G₁ ∩ G₂ trivial, P_i = E[·|G_i] on L²₀(μ), ρ = ‖P₁P₂‖_{L²₀} (maximal correlation of G₁, G₂). Then
Var_μ(f) ≤ (1−ρ)⁻¹ ( μ Var(f|G₁) + μ Var(f|G₂) ).
Proof: g = f − μf, u = P₁g, v = P₂g, S = ‖u‖²+‖v‖² = ⟨u+v,g⟩ ≤ ‖u+v‖‖g‖; |⟨u,v⟩| = |⟨u,P₁P₂v⟩| ≤ ρ‖u‖‖v‖, so
‖u+v‖² ≤ (1+ρ)S, hence S ≤ (1+ρ)‖g‖², and Σ_i ‖g−P_ig‖² = 2‖g‖² − S ≥ (1−ρ)‖g‖². ∎
**Application (BEWIESEN as a reduction).** Λ = A ∪ B overlapping, exterior τ fixed, μ = Ω²(·|τ) restricted to
gauge-invariant functions, G₁ = invariant σ-algebra of links in Λ∖A, G₂ = of Λ∖B. These link sets are
disjoint and Ω > 0 (Perron–Frobenius), so G₁ ∩ G₂ is trivial mod null sets. With block Poincaré constants
C_A, C_B (sup over their exteriors) and Martinelli's averaging over s cut positions in an overlap of width w
(double counting factor 1 + 1/s):
C_{k+1} ≤ (1 − ρ_k)⁻¹ (1 + δ_k) C_k,  ρ_k = sup_τ ρ^τ(overlap width w_k), δ_k = O(w_k/L_k).
With w_k = L_k^{1/2}: Σε_k < ∞ ⇔ Σ_k ρ_k < ∞ (δ_k summable automatically). Then Δ ≥ (g²/2a)/(C₀ e^{Σε_k}),
the owner's target form. Remaining inputs: C₀ (local) and ρ_k (mixing).

## 3. Control models (step 7)

- **Uncoupled blocks:** ρ = 0, C_n = C₀ (BEWIESEN).
- **Free massless field / Maxwell:** maximal correlation of the free vacuum across a slab does not decay
  exponentially; scale invariance gives ρ_k ≥ ρ_* > 0 at every scale, so C_k ~ L_k² (gap ~ 1/L², i.e. none).
  Exact check `checks/ym_t014_maxcorr_free_vacuum.py` (1D chain, w = 4, 16, 64): m = 0: 0.693, 0.554, 0.325;
  m = 0.05: 0.388, 0.148, 0.008; m = 0.2: 0.133, 0.0074, ~0. The schema fails exactly where it must.
- **Strong coupling, any compact G (incl. U(1)):** Yarotsky Thm 1 applies verbatim to KS with H₀ = electric
  part for 4N/(g⁴C₂,min) ≤ β_Y: volume-uniform gap and exponential clustering (BEWIESEN by citation; the
  matching of hypotheses is checked in §1). Reproduces T013 §24. Non-discriminating, as expected.
- **Compact U(1), Coulomb phase:** ρ_k does not decay (massless photons; Guth 1980, Fröhlich–Spencer 1982,
  ZITAT); the schema gives nothing, as it must.

## 4. Obstruction (steps E–F)

**Prop 4.1 (BEWIESEN, circularity of the mixing input).** Summability Σ ρ(L_k^{1/2}) < ∞ requires (stretched-)
exponential decay of the maximal correlation of conditional vacuum measures, uniformly in the exterior, in
physical units, uniformly in a. Together with C₀ this implies Δ > 0 (Lemma 2.1); it is a sufficient criterion
of gap strength (stronger than the gap: maximal correlation over all L² functions, sup over exteriors). In the
asymptotically free regime (scales ≪ Λ⁻¹) ρ_k ≥ ρ_* (scale invariance up to logarithms), so ε_k = O(1) there;
decay can only start at the dynamically generated scale. No cited theorem produces ρ_k at g(ℓ) = O(1):
Yarotsky and cluster expansions need g large, CMT needs high temperature, Martinelli takes SM as input,
Dobrushin-type inputs hit the UV obstruction. Per assignment rules this reduction is not counted as progress.
**Prop 4.2 (BEDINGT on EXTERN roughening results).** Ω > 0 everywhere, so ess-sup over exteriors equals sup
over all exteriors (conditional constants depend continuously on τ). For SU(N) there are exteriors whose
boundary holonomies force a fundamental flux sheet through Λ (non-zero N-ality cannot be screened by gluons).
Above the roughening coupling the conditional measure contains a rough string with massless transverse
modes (Lüscher–Symanzik–Weisz 1980; roughening: Itzykson–Peskin–Zuber 1977, Hasenfratz et al. 1981 —
EXTERN), so ρ^τ_k → 1 for these τ. Consequence: the sup-form mixing input (and Martinelli's SM for all
boundary conditions) is expected FALSE for SU(N) at weak coupling, even if the gap holds. For G₂, F₄, E₈
(trivial centre) flux strings break by gluon screening (G₂: EXTERN, lattice studies, e.g. Pepe–Wiese 2007),
so this specific obstruction is absent; U(1) fails for the photon reason anyway.

**Missing lemmas (exact).**
- **OBL-14a (local, UV).** There is a physical scale ℓ* such that, uniformly in a ∈ (0,a₀], the Poincaré
  constant of Ω²(·|τ) on gauge-invariant functions of a block of physical side ℓ*, in physical units, is
  ≤ C₀ for all exteriors τ outside a bad set (see 14c). Status OFFEN. Small-ℓ* candidates (Lüscher/Bałaban)
  control periodic boxes, not arbitrary exteriors (T013 §25–§28).
- **OBL-14b (mixing).** Maximal correlation of Ω²(·|τ) between regions at physical distance r ≥ ℓ* is
  ≤ C e^{−m* r}, uniformly in a and in good τ. A one-scale ⇒ all-scales renormalization lemma in this
  (averaged, bad-set) L² form would reduce it to a single finite-volume statement at ℓ*; such a lemma
  (Martinelli–Olivieri–Schonmann type) exists only in the sup form. Status OFFEN.
- **OBL-14c (bad exteriors).** A defective version of Lemma 2.1 / the recursion that tolerates exteriors of
  small Ω²-probability (flux-forcing, Prop 4.2) via a Lyapunov or Griffiths-region argument. Not available for
  this setting. Status OFFEN.
Lemma 2.1 and the recursion are group-agnostic; the strong-coupling control holds for every compact G
(C₂,min > 0). The non-abelian content has to enter through OBL-14b at g(ℓ*) = O(1), which is again the window
of T013 §20.3 / H15.3 / §28.

## 5. Status

Acceptance criterion: no uniform recursion bound is proved; an explicit obstruction is delivered: the
recursion is reduced (Lemma 2.1, controls reproduced) to OBL-14a/b/c; the natural sup-form of the mixing input
is expected false for SU(N) (Prop 4.2). OBL-1 remains OFFEN. PNP-001 unchanged; no FruitStack run.

## 6. Why operator lower bounds cannot give an n-uniform gap (diagnostic lemma)

**Lemma 6.1 (BEWIESEN).** If H_n ≥ K_n (forms) and K_n has gap γ_K above E₀(K_n), then
gap(H_n) ≥ γ_K − (E₀(H_n) − E₀(K_n)), and this is all min–max gives: E₁(H_n) ≥ E₁(K_n) = E₀(K_n) + γ_K.
For sums of local comparison operators (T013 Prop 27.1, 28.1, 30.1: K_n = Σ_i k_i) the discrepancy
E₀(H_n) − E₀(K_n) is extensive (each site loses a fixed amount, e.g. 9/4 vs 2^{−4/3}·2a₁ per block in §28), so the
bound is void for n ≥ n₀ = O(γ_K/discrepancy per site). The same holds for any approach that compares H with a
solvable operator having a different ground-state energy density.
**Consequence (BEWIESEN).** n-uniform statements must be made in a form without extensive constants: the
Ω²-Poincaré / Dirichlet-form formulation (§0, Lemma 2.1, T013 Prop 11.1) or local-gap theorems (Yarotsky,
Knabe), where only Ω⊥ and local energies enter. T013 §25–§30 bounds are finite-n results only and are used
from now on solely as local inputs (OBL-14a), never as global gap evidence.
**Example (BEWIESEN).** T013 §30.2's boundary-closing is a conditional (fixed-exterior) statement. In the full
network the exterior is dynamical: holding a neighbour at amplitude R costs, by 30.1 applied to its own
neighbours, ≳ (g√C_A/4)R unless the whole surrounding is aligned; global alignment is lifted extensively.
Hence the bad exteriors of OBL-14c are energetically expensive, but turning this into a bound requires the
local (non-extensive) form of the comparison — exactly the Lyapunov statement of T013 Prop 30.4.

## 7. Owner supplement "Spectral independence and network dynamics" (2026-12-02)

**7.0 Not re-derived.** The owner's two-block bound Var f ≤ (E Var_A f + E Var_B f)/(1−ρ), ρ = ‖P_A P_B‖ on
L²_0, is Lemma 2.1 above. ρ is the maximal correlation between σ(A^c) and σ(B^c) (Friedrichs angle); A^c and
B^c are disjoint and separated by the overlap A∩B.

**7.1 Literature at theorem level (ZITAT, TeX sources read 2026-12-02).**
- Caputo–Chen–Parisi arXiv:2503.19419. Thm 2: if Γ(i,a;j,b) = φ_ij(a,b) is psd with λ(Γ) ≤ 1−δ, then an
  approximate Shearer inequality holds with C = 1/δ (δ ≥ 1/n). Thms 3–4: arbitrary components μ_i, pairwise
  inter-component interactions; if R·λ(Γ) < 1 with R = 2 max_i sup_ψ λ(Σ_i^ψ) (top eigenvalue of the
  component covariance, sup over all self-potentials), then block factorization holds with constant
  (1−Rλ(Γ))^{-1} max_i C_i. Setting: finite spins [q], pairwise φ.
- Bauerschmidt–Bodineau arXiv:1907.12308, Thm "LSI-heat": ν ∝ e^{−½(φ,Aφ)−V(φ)} on linear X ⊂ ℝ^N. If
  Q_t Hess V_t Q_t ≥ μ̇_t (Q_t = e^{−tA/2}, V_t the Polchinski-renormalised potential), then LSI holds with
  1/γ = ∫_0^∞ e^{−λt−2μ_t} dt, where λ = min spec A. Sine-Gordon β < 6π: γ ≥ m² − O(m^{β/4π}|z|).
- Blanca–Caputo–Chen–Parisi–Štefankovič–Vigoda arXiv:2103.07459 (abstract and statement level): a
  contractive coupling of a local chain gives spectral independence, which gives entropy factorization for
  arbitrary blocks. Setting: finite q, bounded degree.
- Caputo–Parisi arXiv:2004.10574 (abstract level): strong spatial mixing on ℤ^d gives weighted block
  factorization of entropy. Setting: finite spins.

**Transfer verdict (BEWIESEN as a statement about hypotheses).** Each theorem's input is one of:
(H) a weak-dependence or high-temperature bound (λ(Γ) < 1, Rλ(Γ) < 1, contractive coupling);
(M) a mass or mixing input (λ > 0 in BB, SSM in CP);
(D) convexity of the renormalised potential at all scales (BB with λ = 0).
For lattice YM:
- (H) involves the bare interface coupling, of order β(a) → ∞. This is the UV obstruction of T009 §4, so
  (H) reproduces only strong coupling (as Yarotsky in §1 and Shen–Zhu–Zhu in T013 §23).
- (M) is of gap strength (Prop 4.1).
- (D) is an equivalent reformulation of mass generation and is not pursued (directive: no equivalent
  criteria). BB also needs a linear field space; G^{edges} modulo gauge is not linear.
No paper among the five supplies an input that could come from non-abelian structure at g(ℓ) = O(1).
Extensions needed in any case: compact continuous G (q → ∞), many-body plaquette interfaces, gauge quotient.

**Prop 7.1 (BEWIESEN).** For any measure, blocks B with weights, and coordinates x, the variance
factorization constant (Var f ≤ C Σ_B E Var_B f) obeys C ≥ C_lin := sup_v ⟨v,Cov v⟩ / Σ_B E⟨v_B, Cov(x_B | x_{B^c}) v_B⟩.
For a Gaussian with precision Q: C_lin = 1/λ_min(MQ), with M = Σ_B E_B Q_BB^{-1} E_B^T.
Proof: restrict to f = ⟨v,x⟩. Gaussian conditioning gives Cov(x_B | x_{B^c}) = Q_BB^{-1}, independent of the
boundary, so the denominator is ⟨v,Mv⟩ and sup ⟨v,Q^{-1}v⟩/⟨v,Mv⟩ = 1/λ_min(MQ). ∎
So for Gaussian fields, the owner's factorization constant is the lower spectral end of one-level additive
Schwarz domain decomposition (ZITAT from memory, not re-read today: Dryja–Widlund; Toselli–Widlund 2005).

**Prop 7.2 (free massive field; physical mass m, block size ℓ, lattice spacing a, L = ℓ/a).**
(a) BEWIESEN. Euclidean (local) measure, disjoint blocks: C ≥ 1 + 2d/(m²aℓ).
    For disjoint blocks C_lin = sup_u ⟨u,Du⟩/⟨u,Qu⟩ with D = blockdiag Q. Test u = 1:
    ⟨1,D1⟩ = (ma)²N + 2dN/L and ⟨1,Q1⟩ = (ma)²N.
(b) BEWIESEN. Ground-state measure Ω² (precision 2ω, ω = (−Δ+(ma)²)^{1/2}), disjoint blocks:
    C ≥ 1 + c_d·log(ℓ/a)/(mℓ). Uses ω ≥ ½(ma + (−Δ)^{1/2}) and ⟨1_B, (−Δ)^{1/2} 1_B⟩ ≥ c L^{d−1} log L
    (H^{1/2} cost of a jump; in d = 1, c = 2/π). So the T009 UV obstruction survives in L² for sharp
    interfaces: like 1/a in the Euclidean measure, like log(1/a) in Ω².
(c) NUMERISCH, plus ZITAT for the Euclidean case. With overlap δ = ℓ/4 (physical), C is bounded uniformly
    in a: d = 1, mℓ = 2 gives 1.55→1.88 (Euclidean) and 1.17→1.22 (Ω²) for L = 4…64.
    Check: `checks/ym_t014_s7_gaussian_block_factorization.py`.
(d) BEWIESEN (d ≥ 3 Euclidean, d ≥ 2 Ω²). For any blocks of size ℓ with overlap multiplicity κ:
    C ≥ c/(κ(mℓ)²) (Euclidean) and C ≥ c/(κ mℓ) (Ω²).
    Test v = 1_R with R ≫ 1/m: Var = ⟨1_R,Q^{-1}1_R⟩ ~ |R|/m² resp. |R|/m. Each conditional variance is at
    most the unconditional block variance, of order L^{d+2} resp. L^{d+1} in lattice units.
    Hence C = ∞ in infinite volume for m = 0, for every block geometry and every overlap
    (mandatory Maxwell example). Numerically, at fixed a: C ∝ m^{−2} resp. m^{−1} (same check).

**Consequence (obstruction, precise).** An a-uniform L² factorization needs:
(i) overlaps of physical width. Sharp or lattice-width interfaces lose ℓ/a or log(ℓ/a), by Prop 7.2(a),(b).
(ii) A finite block susceptibility at scale ℓ, by Prop 7.2(d). This is exactly where any non-abelian
contribution would have to enter, and it is the gap input of Prop 4.1.
The literature of 7.1 supplies (ii) only at strong coupling or high temperature. The missing lemma is still
OBL-14b. In domain-decomposition language, the coarse space (the two-level part) is what removes the
m-dependence of C (ZITAT from memory). The gap then sits entirely in the coarsest level, so a scale-uniform
multilevel constant alone does not imply a gap. The T014 recursion must therefore be stated for the Poincaré
constant itself, as in §3.
**Computational part of the supplement (SU(2) conditional correlations, RF/TreeSHAP):** not executed.
It falls under the simulation rule and needs a scope limit and a fixed test set from the owner.
Restricted observable bases would give only lower bounds on ρ.

## 8. SU(2) matrix chain (sole priority, owner 2026-12-02)

H_n(g) = −½Σ_iΔ_i + (g²/2)Σ_i|X_i×X_{i+1}|², X_i ∈ ℝ³ ≅ su(2), periodic, n sites; μ_n = Ω_n² dX.
Owner's steps 1–3 checked independently.

**8.1 (BEWIESEN, owner's derivation confirmed).** X = g^{−1/3}Y gives H_n(g) ≅ g^{2/3}H_n(1), so Δ_n(g) = g^{2/3}Δ_n(1).
**8.2 (BEWIESEN).**
- Split −¼Δ_i equally over the two bonds of site i. Bond (i,i+1) with X_{i+1} = Y fixed:
  −⅛Δ_i + (g²/4)|Y|²|X_{i,⊥}|² ≥ g|Y|/(2√2) (2D oscillator, fibrewise). Hence
  H_n ≥ −¼ΣΔ + (g/√2)Σ|X_i|.
- Consequences: compact resolvent; unique positive ground state (Perron–Frobenius); translation invariance.
- Gaussian product test: E_0 ≤ (9/8)2^{1/3} n g^{2/3} = 1.4174·n g^{2/3}.
  Per site: kinetic 3/(8s), bond energy 3g²s²; optimum s³ = 1/(16g²).
- E|X_i| ≤ (9/8)2^{5/6} g^{−1/3} = 2.0045·g^{−1/3}, uniform in n.
**8.3 (BEWIESEN).**
- Virial (V homogeneous of degree 4): ⟨T⟩ = 2⟨V⟩, E_0 = 3⟨T⟩/2, ⟨T_i⟩ ≤ (3/4)2^{1/3}g^{2/3} = 0.9449·g^{2/3}.
- Local virial: ⟨T_i⟩ = ⟨V_{i−1,i} + V_{i,i+1}⟩.
- Hardy (fibrewise): E|X_i|^{−2} ≤ 8⟨T_i⟩ ≤ 6·2^{1/3}g^{2/3}, so P(|X_i| ≤ r) ≤ 7.56·g^{2/3}r².
**8.4 (BEWIESEN with corrected constant).** Small-commutator bound.
- Inclusion: {K_i ≤ s} ⊂ {|X_{i+1}| ≤ r} ∪ {|e·X_i| ≤ s/r}, with e ⊥ X_{i+1}.
- 1D Sobolev |ψ(t)|² ≤ ‖ψ‖‖ψ'‖ plus Cauchy–Schwarz over fibres: P(|e·X_i| ≤ ρ) ≤ 2ρ‖∂_eΩ‖.
- Choosing e fibrewise as the better of the two directions ⊥ X_{i+1} gives ‖∂_eΩ‖² ≤ T_i.
- Optimising over r: P(K_i ≤ s) ≤ min{1, 5.78·(g^{2/3}s)^{2/3}}.
  With ‖∂_eΩ‖² ≤ 2T_i (the owner's B_g), the constant is 7.28, not 5.67. The owner's 5.67 is not reproduced.
**8.5 (BEWIESEN) Collective test without second moments.**
- For f = Σ_i h(X_i) with h rotation-invariant and |∇h| ≤ 1:
  Δ_n^{inv} ≤ ½ / χ_h, where χ_h = Var_{μ_n}(f)/n.
- Conversely, Poincaré gives χ_h ≤ 1/(2Δ_n^{inv}).
- So a uniform gap ⇔ (for this test class, one direction) uniformly bounded Lipschitz-sum
  susceptibilities. h = |X| replaces the owner's S_n = Σ|X_i|², whose bound needs E|X|², which is not
  controlled.
- f-sum rule: Σ_k(E_k−E_0)|⟨k|X_i^a|0⟩|² = ½, hence E|X_i|² ≤ 3/(2Δ_n^{adj}) (spin-1 sector).
  A uniform second moment is therefore itself gap-type information.
**8.6 Energetic accessibility A_n(S) (owner's definition = Dirichlet eigenvalue of −L on S = bottom of
H − E_0 on states supported in S).**
(a) BEWIESEN, equivalence; standard, Maz'ya / Barthe–Roberto type.
    Δ_n ≥ A_*(½) := inf{A_n(S): μ_n(S) ≤ ½}; split f at its median into f₊ and f₋.
    A_n(S) ≥ Δ_n(1−μ_n(S)), since (∫f)² ≤ μ(S)∫f².
    Hence Δ_n ∈ [A_*(½), 2A_*(½)]. Over all sets of measure ≤ ½, accessibility is gap-equivalent (no new
    criterion). Over local sets such as S_{i,s} = {K_i ≤ s} it is necessary but not sufficient: the
    critical sets for n-uniformity are collective (half-space sets of the 8.5 type).
(b) BEDINGT, the local bound. A_n(S_{i,s}) ≥ κ/s − 2πg√M_n − c_0.
    - κ = λ_D(−½Δ on {|X×Y| ≤ 1} ⊂ ℝ⁶) > 0. By Lieb's theorem (1983, ZITAT from memory): every ball of
      radius 2 has a fixed fraction outside the set.
    - M_n = E|X_end|² for the open chain of n−2 sites.
    - Proof: drop the bonds touching i, i+1 (nonnegative), then compare E_0 with test Ω_rest⊗φ, where φ is
      localised at radius ε and the cost is π²/ε² + g²ε²M_n.
    So local accessibility is uniform in n as soon as **OBL-C2: sup_n M_n < ∞** holds. That is the
    concrete missing lemma, a uniform second moment of the end site of the open chain.
    Only first moments (8.2) are proved, for the periodic chain.
**Status.** Steps 1–2: done. Step 3 (Lyapunov) reduces at first order to OBL-C2.
Steps 4–6: OFFEN. The uniform gap is OFFEN.

## 9. Spectral factorization diagnostics (owner release 2026-12-02, bounded)

**Prop 9.1 (BEWIESEN; sharpening of Prop 7.1, owner's argument checked).**
Setting: nondegenerate Gaussian μ ∝ e^{−½xᵀQx} on ℝⁿ, a block cover with weights θ_B ≥ 0, and
M_θ = Σ_B θ_B R_Bᵀ Q_BB^{−1} R_B. Then the optimal variance factorization constant
(Var f ≤ C Σ_B θ_B E Var_B f, for all f ∈ L²) is exactly
C_fac = 1/λ_min(Q^{1/2} M_θ Q^{1/2}).
Proof.
- Let H₁ be the Gaussian Hilbert space and P_B the orthogonal projection onto span{x_j : j ∉ B}.
- E[·|x_{B^c}] = Γ(P_B), which acts on the k-th Wiener chaos as P_B^{⊗k} (Janson, Gaussian Hilbert
  Spaces, Thm 4.9; ZITAT from memory).
- On H₁^{⊗k}: I − P^{⊗k} − (I−P)⊗I^{⊗(k−1)} = P⊗(I − P^{⊗(k−1)}) ≥ 0 (commuting positive factors). This
  restricts to symmetric tensors.
- Hence on chaos k ≥ 1: Σθ_B(I − P_B^{⊗k}) ≥ [Σθ_B(I−P_B)]⊗I ≥ σ·I, with σ = λ_min(Σθ_B(I−P_B)|_{H₁}).
- Chaoses are orthogonal and invariant under every Γ(P_B), so the infimum is attained in chaos 1.
- For f_v = vᵀx: Var = vᵀQ^{−1}v and Σθ_B E Var_B = vᵀM_θv, so σ = λ_min(Q^{1/2}M_θQ^{1/2}). ∎
Consequences:
- **Invariant-sector corollary:** for O(3)-invariant observables of a vector Gaussian (3 iid copies), only
  chaoses k ≥ 2 occur. The maximal correlation between disjoint regions is then ρ_lin², via K^{⊗k}.
  This is the exact Gaussian reference for §9.3.
- **Comparison with Caputo–Salez:** Prop 9.1 is the variance half λ = σ of their Remark (rem:sigma).
  There they prove only κ ≤ λ ≤ σ and 2κ ≥ σ, and conjecture κ = λ = σ.
  Novelty is not claimed; the chaos argument is standard (cf. Amit 1991/1996 on Gaussian Gibbs samplers,
  not re-read). The entropy part κ = σ stays open there.

**9.2 Literature (ZITAT, TeX read).**
- Caputo–Salez arXiv:2407.13457, Thm "Main result": for Markov operators T_i with weights θ_i, assume
  (i) W_∞(T_i*(x,·), T_i*(y,·)) ≤ ℓ_i d(x,y), (ii) Σθ_iℓ_i W₁(T_i(x,·), T_i(y,·)) ≤ (1−κ)d(x,y),
  (iii) Lip(T_i f) < ∞. Then entropy contraction holds with constant κ. Spaces are arbitrary (continuous
  allowed).
- Caputo–Salez, Thm "gauss": GFF with Γ = (I−P)^{−1} has κ ≥ δθ_*; Glauber has λ = κ = δ/n, saturated by a
  linear function.
- Caputo–Salez, Remark "rem:sigma": for general Γ, κ ≥ 1−√(1−σ) and κ ≤ λ ≤ σ.
- Transfer: (ii) is a sup-type (all x,y) W₁ contraction for block kernels. For lattice YM at weak coupling it
  is excluded uniformly in a by T009 §4 (interface response ≥ 1 − ε) and by Prop 7.2(a),(b). So it again
  gives strong coupling only.
**Register correction.** Caputo–Parisi 2004.10574 §2.2 explicitly includes continuous compact spins and
unbounded spins (with bounded interaction U). The statement "finite spins" in §7.1 is withdrawn. The
binding hypothesis remains strong spatial mixing (Prop 4.1).

**9.3 Definition (maximal block correlation by observable family).**
- Two-block cover of the periodic chain: A^c = [0, h−w) and B^c = [h, n−w), h = n/2. The overlaps are the
  two gaps of w sites.
- For families F ⊂ L²(A^c) and G ⊂ L²(B^c): ρ_F,G = σ_max(C_FF^{−1/2} C_FG C_GG^{−1/2}). This is
  nondecreasing in F and G, and ≤ ρ(A,B) for population covariances.
- Stages:
  - S1: components of X (diagnostic, non-invariant).
  - S2: |X_i|².
  - S3: + |X_i×X_{i+1}|².
  - S4: + X_i·X_{i+1}.
  - S5: + X_i·X_j (|i−j| ≥ 2), |X_i|⁴, X_i·(X_{i+1}×X_{i+2}).
  - S6: 32 random Fourier (RBF) features of standardised S5.
  - Each stage is capped at 32 features per block.
- D_NL = ρ_{S≥2} − ρ_lin² is the excess over the Gaussian invariant reference. It is exactly 0 for Gaussian
  measures (Prop 9.1 corollary).

**9.4 Results (NUMERISCH; not certified; no extrapolation).**
Script: `checks/ym_t014_s9_factorization_diagnostics.py`; data: `data/ym_t014_s9_results.json`.
Compute used: about 15 min on ≤4 threads.
- *Vacuum sampling (SU(2) chain, g=1).* Path-integral MC: β = 8, τ = 0.1, mid slice, HMC with DCT
  acceleration, acceptance 0.91–0.96. τ_int ≈ 9.5; N_eff = 4320/4576/4320 for n = 4/8/16.
  - Projection check: ⟨|X|²⟩ is 1.293/1.296/1.300 at β/2 = 4 versus 1.309–1.311 at distance 2 from the end.
  - Trotter check (n = 4): 1.293 at τ = 0.1 versus 1.276 at τ = 0.2, so the O(τ²) error at τ = 0.1 is
    ≈ 0.006 (0.5%).
  - Side result: E|X_i|² ≈ 1.30 for n = 4, 8, 16. This is evidence only, for the periodic analogue of
    OBL-C2 (not the open chain).
- *Estimator validation.*
  - Massive Gaussian: every stage stays within the permutation noise floor around exact values of
    ρ_lin ≤ 0.27 and ρ_inv ≤ 0.07. S1 has a small upward bias.
  - Massless Gaussian (zero mode projected): ρ_lin = 0.48/0.78/0.93 at w = 1 for n = 4/8/16, rising toward 1
    as expected for a gapless field. At w = 0, ρ = 1 is an artefact of the Σx = 0 constraint.
  - The invariant prediction ρ_lin² is reached only when all pair products X_i·X_j are included (S5), e.g.
    n = 8, w = 1: 0.622 vs 0.611 exact. With nearest-neighbour invariants only (S2–S4) it is
    underestimated: 0.48 vs 0.61.
  - Lesson: the extremal invariant observable is collective (Σu_iu_j X_i·X_j), not local.
- *SU(2) chain.* Values above the 95% permutation floor are listed in brackets.

  | config | S2 | S5 | S6 (kernel) | S1 (non-inv.) |
  |---|---|---|---|---|
  | n=4, w=0 | 0.124 [0.044] | 0.139 [0.078] | 0.170 [0.213] | 0.106 [0.079] |
  | n=8, w=0 | 0.135 [0.060] | 0.169 [0.133] | 0.170 [0.168] | 0.111 [0.107] |
  | n=16, w=0 | 0.133 [0.091] | 0.182 [0.174] | 0.180 [0.170] | 0.181 [0.155] |

  For w = 1, 2 no stage at any n exceeds its noise floor (S2: 0.012/0.048/0.076 against floors
  0.024/0.046/0.081).
- *Reading.*
  - (i) Correlation is resolved only for adjacent regions (w = 0, one bond crosses), ≈ 0.12–0.15 in S2,
    without visible growth from n = 4 to 16.
  - (ii) With one or two overlap sites, the invariant correlation stays below the resolution
    (≈ 0.05–0.08 for S2, ≈ 0.1–0.19 for S5/S6) for n ≤ 16. The massless Gaussian reference, in contrast,
    is 0.23–0.86 there.
  - (iii) D_NL (the kernel stage S6 above S5) is nowhere resolved.
  - (iv) None of this bounds ρ(A,B) from above, since CCA gives lower bounds only, at n ≤ 16. It bounds
    neither the gap nor the block dynamics.
- RF/TreeSHAP: not started; the dataset is not robust enough (owner's condition).

## 10. Extension energy, OBL-C2, witnesses (owner 2026-12-02)

Setting: open chain, g = 1. H_n has n sites and n−1 bonds; μ_n = Ω_n²; r = |X_n| (new end);
d_n = E_0(n) − E_0(n−2).
**10.1 (BEWIESEN, owner's claim verified).** H_n ≥ H_{n−2}⊗I + r.
Proof: drop −½Δ_n ≥ 0 and V_{n−2,n−1} ≥ 0. With X_n fixed, −½Δ_{n−1} + ½|X_n|²|X_{n−1,⊥}|² is a 2D
oscillator with ground energy |X_n| (fibrewise). ∎
**10.2 (BEWIESEN, owner's claim verified).**
- Ground-state identity ⟨fΩ,(H_n−E_0)fΩ⟩ = ½∫|∇f|²dμ_n together with 10.1 gives
  ∫(r − d_n)f² dμ_n ≤ ½∫|∇f|² dμ_n for f in the form domain. Unbounded f: truncate f_R = f∘min(r,R) and
  use monotone convergence (Ω has all moments: confining Casimir bound).
- f = 1: E r ≤ d_n (in particular d_n > 0).
- f = √(1+r): E r² ≤ d_n + (d_n−1)E r + 1/8, hence E r² ≤ max(d_n, d_n²) + 1/8.
- General f = r^α: E r^{2α+1} ≤ d_n E r^{2α} + (α²/2) E r^{2α−2}.
**10.3 (BEWIESEN, sharpened).**
- Superadditivity: E_0(n+m) ≥ E_0(n) + E_0(m), dropping the joining bond (≥ 0). By Fekete,
  e_∞ = lim E_0(n)/n = sup E_0(n)/n ≤ 1.4174 (Gaussian product test; the open chain has fewer bonds).
- Along each parity class, the average of d_n tends to 2e_∞ ≤ 2.8349. Since d_n > 0, for every K the set
  {n : d_n ≤ K} has lower density ≥ 1 − 2e_∞/K within each parity class.
- On that set E|X_end|² ≤ K² + 1/8. With K = 2.8349 this is liminf ≤ 8.162 (owner's value confirmed).
**10.4 (BEWIESEN, reduction).** Let b_n = E_0(n) − n e_∞ ≤ 0 and B := sup_n(−b_n), the boundary energy. Then
d_n = 2e_∞ + b_n − b_{n−2} ≤ 2e_∞ + B. Hence
**B < ∞ ⇒ sup_n d_n < ∞ ⇒ OBL-C2.**
This is a surface-energy statement, not a gap criterion: it also holds for gapless chains such as the free
harmonic chain.
**10.5 (BEWIESEN) Obstruction to closing by local variational extension (owner's task 4).**
- Product test Ω_{n−2}⊗φ, with Gaussian φ of variances s₁ (site n−1) and s₂ (site n) per coordinate:
  d_n ≤ 3/(8s₁) + 3/(8s₂) + 3s₁s₂ + s₁M_{n−2}, using E|a×b|² = (2/3)E|a|²E|b|² for isotropic independent
  a and b.
- Optimisation gives d_n ≤ √(3M_{n−2}/2) + O(M^{1/4}). Combined with 10.2: M_n ≤ (3/2)M_{n−2} + O(M^{3/4}).
- The recursion has amplification 3/2 > 1 and does not close. The 10.2 bound E r² ≲ d² is sharp for the
  information it uses (it only localises r ≲ d).
- Gluing bound: n e_∞ − E_0(n) ≤ M_n²/3, by gluing copies with one bond (energy ½E|a×b|² = M²/3).
  Through 10.4 this is again quadratic in M, so it also does not close.
- OFFEN, sketch only: an "aligned" extension (X_{n−1} ∥ X_{n−2}, transverse width ~ |X_{n−2}|^{−1/2}) has
  Casimir cost exactly E|X_{n−2}|. Its rotation cost is of order E|X_{n−2}|^{−1}. This gives
  d_n ≤ E r_{n−2} + C + c·E r_{n−2}^{−1} ≤ d_{n−2} + C′: amplification exactly 1, marginal. Constants are
  not computed.
- Status: uniform sup d_n is OFFEN. Local extension arguments reach the marginal factor 1 at best. A
  uniform bound needs one non-local input: B < ∞, or uniform first moments of the open-chain end (the
  periodic first-moment bound 8.2 does not transfer to the end site).
**10.6 Witnesses (owner).**
- (a) BEWIESEN. Orientation witness: u = X/√(1+|X|²) and A_n = ½Σ(u_i·u_{i+1})². Here
  ‖Du‖ ≤ 1 and |u| < 1, so |∇_iA_n| ≤ 2, which gives Δ_n^{inv} ≤ 2/χ_A(n). This is the same class as 8.5;
  it needs no moments.
- (b) The double-commutator energy E_M = ⟨[M,[H,M]]⟩/(2Var M) = ½E|∇M|²/Var M for multiplication operators
  M. This is exactly the Rayleigh quotient of 8.5 and 10.6(a), not a new tool. A counter-witness requires
  χ → ∞ along invariant Lipschitz families.
- (c) Certificate principle: K ≥ 0 and K² − δK = ΣB†B imply spec K ⊂ {0} ∪ [δ,∞). It is correct but not
  executed. For an extensive K, K² is non-local. Known hierarchies (Rai et al. 2026, Rao 2025, as cited by
  the owner and not read by me) need frustration-freeness or finite qubit systems. The chain is not
  frustration-free.
  Usable now: Han–Hartnoll–Kruthoff-type bootstrap bounds on E_0(n), which would certify d_n for fixed n.
- (d) Not relevant to the chain spectrum and not pursued: measurement-induced entanglement and entanglement
  harvesting. Entanglement does not separate the negative examples (Maxwell is entangled and gapless).
