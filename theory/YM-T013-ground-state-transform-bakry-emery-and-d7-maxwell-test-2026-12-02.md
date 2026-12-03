# YM-T013 — Ground-state transform, Bakry–Émery on the lattice Hamiltonian, and the Maxwell test of D7

Date: 2026-12-02. YM-T012 is reserved for the owner's imported file "Spectral Response and Infrared Dilution".

## 1. D7 (OpenAI construction; EXTERN BEHAUPTET, not read by me)
Stated form: μ_{AΩ}((0,u]) ≤ M_A u², hence 0 ≤ ⟨x,(e^{−tH}−P_0)x⟩ ≤ 2M_A/t². The integration by parts ∫e^{−tE}dμ = ∫ t e^{−tE} μ((0,E]) dE gives the constant 2.

**Prop 1.1 (BEWIESEN, Maxwell test).** D7 is satisfied by free massless fields. For a smeared massless free scalar, dμ(E) = ∫|f̂(E,p)|² δ(E−|p|) d³p/(2E) ~ E dE, so μ((0,u]) ~ u². For the smeared Maxwell field strength there is an extra factor E², so μ((0,u]) ~ u⁴ ≤ u² for u ≤ 1.
Hence D7 carries no gap information. Strengthening it from u² to 0 on (0, Δ) is the entire gap problem, not a refinement of it. D7 is useful only as a regularity input: control of the low-energy weight, and uniformity over phases.

## 2. The physical Hamiltonian is a Bakry–Émery operator (BEWIESEN, finite lattice)
Kogut–Susskind: H = (g²/2a) Σ_e (−Δ_e) + (1/(g²a)) V on L²(G^E), restricted to gauge-invariant functions, with ground state Ω > 0.
Ground-state transform: (H − E_0) = Ω ∘ (g²/2a)(−L) ∘ Ω^{-1}, with L = Δ − ∇U·∇ and U = −2 log Ω. The Dirichlet form is (g²/2a)∫|∇f|² Ω² dvol.
Consequently the operator controlled by Bakry–Émery *is* the physical H. The concern "artificial Langevin dynamics only" is void on the lattice, provided the vacuum measure is Ω² dvol (the Hamiltonian vacuum), not the Euclidean Gibbs measure. A curvature-dimension condition Ric_{G^E} + Hess U ≥ κ gives a gap of H ≥ (g²/2a)κ.
Ric of SU(N) with the bi-invariant metric of the Casimir is a positive constant c_N, link by link. For U(1), Ric = 0.

## 3. Obstruction: lattice-scale Bakry–Émery must degenerate (BEWIESEN, conditional on a finite continuum gap)
If the physical gap Δ is finite along the trajectory, then any valid lattice constant κ_a satisfies κ_a ≤ 2aΔ/g²(a) → 0. Therefore inf(Ric + Hess U) → 0, and Hess(−log Ω²) must have negative directions nearly cancelling c_N: the YM vacuum is far from log-concave.
- Maxwell check: G = U(1), Ric = 0, and Ω² is Gaussian with Hess U ~ |k|, which tends to 0 in the IR. So κ = 0, consistent with no gap.
Conclusion: like the TV block influence of YM-T009, pointwise lattice-scale Bakry–Émery cannot give a cutoff-independent bound. It must be applied to coarse variables at the scale where g(ℓ) = O(1). This fixes the form of OBL-1b.

## 4. Status
OBL-1, OBL-1a and OBL-1b are OFFEN. The precise form of OBL-1b is: for coarse gauge-invariant variables at scale ℓ, Ric_coarse + Hess U_coarse ≥ κ/ℓ²-type, uniformly in a, with U_coarse = −log of the marginal of Ω² (not the Gibbs measure).

## 5. Casimir identity, Gauss law and the Maxwell test (added 2026-12-02)
**Prop 5.1 (BEWIESEN, standard).** For simple compact 𝔤 with an orthonormal basis (T_a), Σ_a ‖[T_a, X]‖² = C_A ‖X‖². For the bi-invariant metric, Ric_G(X, X) = ¼ Σ_a ‖[T_a, X]‖² = (C_A/4)‖X‖². So the Casimir identity *is* the group curvature c_N of §2. It is the same object, not a new input.
**Prop 5.2 (BEWIESEN).**
(a) On gauge-invariant states the Gauss law sets every vertex generator to 0, so vertex Casimirs give nothing.
(b) The link electric term −Δ_e has spectral gap λ_1(G) on non-constant functions. That gap is also positive for U(1) (λ_1 = 1), by compactness. A per-link spectral gap therefore does not discriminate.
(c) Compact U(1) is gapped at strong coupling (Osterwalder–Seiler covers it) and loses the gap at weak coupling (Guth, Fröhlich–Spencer).
Hence any discriminating mechanism must act at weak coupling. There the relevant difference is curvature (Ric_G > 0 vs. Ric = 0), acting only jointly with Hess U, which is the Bakry–Émery combination. "Preservation of the algebraic bound under contraction/renormalisation" is exactly OBL-1b.
**Remark 5.3 (owner, literature).** Bulk phase transitions without symmetry breaking exist for the 4D SU(N) Wilson action at larger N (also in mixed fundamental-adjoint actions). So "no transition for all β" is false in general. OBL-1 continuation must read: gap > 0 along *one* chosen action/trajectory (a first-order transition need not close the gap).

## 6. When can non-abelian curvature survive coarse-graining? (added 2026-12-02)
**Prop 6.1 (BEWIESEN, elementary).** Poincaré passes *down* to marginals under a Riemannian submersion π: Var(f∘π) ≤ C ∫|∇(f∘π)|² = C ∫|∇f|² dπ_*μ. This is the wrong direction for a gap: a coarse gap does not imply a fine gap.
**Prop 6.2 (BEWIESEN; the interpretation is BEDINGT).** If Ric_{G^E} + Hess U ≥ κ held globally with κ ≥ C_A/4 − ε, then every 1-Lipschitz f would satisfy Var_{Ω²}(f) ≤ 1/κ. Apply this to an IR Fourier mode c = N^{-1/2} Σ_x e^{ikx} X_x, which is 1-Lipschitz. Its perturbative variance is g²/(2|k|a). That exceeds 1/κ for |k|a < g²κ/2.
Consequence (BEDINGT on the perturbative IR covariance): at weak coupling the vacuum Ω² cannot be log-concave up to the curvature C_A/4. Hess U must be ≲ −C_A/4 in IR directions of moderate amplitude. [Corrected 2026-12-02, owner: negative curvature does NOT imply a multi-well structure; a single-minimum potential can have negative-curvature regions. Eyring–Kramers is one candidate mechanism, not a consequence.] What follows is only that the vacuum is non-log-concave at the level C_A/4; the gap mechanism is OPEN.
**Existing theorem templates (ZITAT from memory, not re-read):**
- Otto–Reznikoff 2007 (JFA 243): LSI for μ if the conditional block measures satisfy uniform LSI (ϱ_i) and the mixed Hessians are bounded by κ_ij with (ϱ_i δ_ij − κ_ij) ≥ ϱ > 0. This is a Dobrushin-type condition combined with Bakry–Émery, i.e. OBL-1a ∧ OBL-1b in one statement.
- Grunewald–Otto–Villani–Westdickenberg 2009: two-scale LSI (macroscopic marginal plus microscopic conditionals).
- Bauerschmidt–Bodineau 2020 / Bauerschmidt–Bodineau–Dagallier 2023: multiscale Bakry–Émery along the Polchinski RG flow. These are stated for linear (ℝ^n-valued) fields with a Gaussian decomposition. A version for compact-group-valued gauge fields is not known to me (OFFEN).
- Holley–Stroock: a bounded perturbation costs a factor e^{osc}, which is extensive unless localised.
- Balaban: small-field effective actions with running coupling g_k, valid only while g_k is small. In the small-field region these are Maxwell^{dim 𝔤}-like (gauge-fixed Hessian ≈ transverse Laplacian, gapless).
- SZZ23: Bakry–Émery with Ric_G at strong coupling.
**Programme (OBL-1a ∧ 1b, OFFEN).**
(A) Control the RG flow from small g down to a scale ℓ* where g(ℓ*) = g* is large. This lies beyond Balaban, whose control requires small g; it is the classical intermediate-coupling gap.
(B) On coarse holonomy variables at ℓ*, the coarse vacuum marginal is quasi-local with |Hess U_coarse| ≤ δ C_A/4 and mixed Hessians small: the Otto–Reznikoff hypotheses in the strong-coupling regime at block scale.
(C) Conclusion: physical gap ≳ (1−δ) g*² C_A/(8ℓ*) ~ Λ.
Maxwell fails twice: Ric = 0, and g(ℓ) does not grow (no asymptotic freedom), so (B) is unreachable.
Remaining caveat: Otto–Reznikoff and Bakry–Émery are pointwise (sup) criteria, so large-field regions must be controlled pointwise or removed by a Lyapunov/Holley–Stroock argument localised per block.
**Prop 6.3 (BEWIESEN on ℝ^n × ℝ^m; owner's identity plus a standard refinement).** For U_eff(x) = −log ∫ e^{−U(x,y)} dy:
∇²U_eff = E_x[U_xx] − Cov_x(∇_x U).
(a) Convex fibres (U_yy > 0): by Brascamp–Lieb, Cov_x(∇_x U) ≤ E_x[U_xy U_yy^{-1} U_yx]. Hence ∇²U_eff ≥ E_x[U_xx − U_xy U_yy^{-1} U_yx], the expected Schur complement. This is Prékopa's preservation of κ-convexity.
(b) Fibres with Poincaré constant ρ only: Cov_x(∇_x U) ≤ ρ^{-1} E_x[U_xy U_yx]. The coarse condition becomes c_G + E_x[U_xx] − ρ^{-1}E_x[U_xy U_yx] ≥ κ, which is the GOVW / Otto–Reznikoff mechanism.
Maxwell: everything is Gaussian, the Schur complement is the exact coarse Hessian (IR Laplacian, gapless), and c_G = 0.
On G^E/gauge, additional terms come from the induced metric and the fibre volume (O'Neill, mean curvature of fibres): OFFEN.

## 7. Zero curvature, diameter, and integrated Bochner (added 2026-12-02)
**Prop 7.1 (BEWIESEN / ZITAT).**
(a) Zhong–Yang (ZITAT): Ric ≥ 0 on a compact manifold gives λ_1 ≥ π²/D² (weighted version: Bakry–Qian). On G^E the diameter is D ~ √|E| · diam G, so this bound tends to 0 with volume.
(b) Volume-uniform gaps without curvature come from tensorization, not from diameter. For U(1)^E with H = −Δ, the gap is λ_1(U(1)) = 1 because of the product structure. With interactions, tensorization becomes Dobrushin / Otto–Reznikoff (OBL-1a).
(c) The curvature mechanism does not dilute: in the product metric, the normalised collective direction (X,…,X)/√|E| has Ric = C_A/4. Lichnerowicz gives λ_1 ≥ C_A/4, independent of volume. For U(1) the same quantity is 0.
**Prop 7.2 (BEWIESEN).** Integrated Bochner: ∫(Lf)² dμ = ∫‖∇²f‖² dμ + ∫Ric_BE(∇f, ∇f) dμ. For an eigenfunction this reads λ∫|∇f|² ≥ ∫Ric_BE(∇f, ∇f) + ∫‖∇²f‖². The Hessian term vanishes for affine f. So it gives nothing along *flat, unbounded* directions; Maxwell IR modes are exactly such directions (linear test functions, equality). It helps only where low-curvature directions close up (circle: λ = 1/R² comes entirely from ‖∇²f‖²). Integral/Kato-class Ricci bounds (Schrödinger-operator form) are the matching literature (EXTERN, not read).
**Hypothesis 7.3 (OFFEN; owner's hypothesis made precise).** Call a block bad if the coarse Ric_BE ≤ κ there. If
(i) Ric_BE ≥ κ on good blocks,
(ii) bad blocks form finite clusters with exponential tails (subcritical percolation in physical space), and
(iii) each bad cluster is compact with diameter ∝ cluster size, giving a local gap ≳ 1/D²,
then a volume-uniform gap should follow, by a Martinelli/Zegarlinski-type block argument (not verified).
Maxwell: the bad set is everywhere, since Ric = 0 and Hess U → 0 in the IR; it percolates, so there is no gap. Consistent.
The graph component is the percolation and cluster analysis of the bad set. It is not a treewidth argument.

## 8. Gaussian contraction and the perturbative fate of the curvature (added 2026-12-02)
**Prop 8.1 (BEWIESEN; owner's computation, checked).** For exact Fourier splitting, U_xy = 0 and the contraction is lossless. Mixing a soft mode (s) and a hard mode (h) by a rotation gives Schur complement 2sh/(s+h), the harmonic mean, which tends to 0 as s → 0 for every h. Numbers: s = 0.1, h = 5 gives 0.1961 and a loss of 2.3539. Linear coarse-graining cannot create stiffness in a soft direction.
**Prop 8.2 (ZITAT from memory: Kawai–Nakayama–Seo 1981 lattice perturbation theory; BEDINGT as stated).** In exponential coordinates the group curvature appears as the Haar Jacobian: log det(sinh(ad X/2)/(ad X/2)) = −C_A|X|²/24 + O(X⁴). This adds a positive Hessian ≈ C_A/12 per link to U, which would not dilute in a normalised IR direction. In lattice perturbation theory this "measure term" is a mass-like counterterm. It is cancelled order by order by the fluctuation (tadpole) contributions; lattice gauge invariance / the Ward identity forces Π_T(0) = 0. In the language of Prop 6.3 the covariance term cancels the curvature term exactly, at every finite order.
Moreover, the perturbative IR stiffness of Ω² is 2|k|/g²(k), and asymptotic freedom makes g²(k) grow, so the soft direction becomes *softer* in perturbation theory.
**Consequence.** The answer to "sign of ∇²U_nonabelian in the softest direction" is 0 at every finite order, with a negative trend from the running coupling. A non-abelian lifting of the soft direction can only be non-perturbative, i.e. invisible in every finite order, like e^{−1/g²}. The first non-Gaussian correction therefore cannot decide OBL-1ab; it is protected by gauge invariance.
Maxwell: identical conclusion (Π_T(0) = 0), with no curvature to cancel. So the perturbative level does not discriminate, as expected.

## 9. Ricci vs. full Riemann curvature (added 2026-12-02)
**Prop 9.1 (BEWIESEN; finite-dimensional, regularised orbit space assumed).** On the gauge-orbit space, every sectional curvature is ≥ 0 (O'Neill: K = K_flat + ¾|[X,Y]_vert|² ≥ 0; Singer). Since Ric(v,v) = Σ_i K(v,e_i) with K(v,e_i) ≥ 0 for every i, Ric(v,v) = 0 implies K(v,·) = 0, hence R(v,·,·,v) = 0. The case "Ricci-flat but Riemann-curved" (Schwarzschild/Weyl type) cannot occur in a soft direction of the orbit space. That case needs sectional curvatures of mixed sign.
**Prop 9.2 (BEWIESEN / standard).** The Hamiltonian acts on scalar functions. The Bochner identity for −Δ (and its weighted version) contains only Ric (Ric_BE) and ‖∇²f‖². The full Riemann tensor enters the Weitzenböck formulas only on p-forms with p ≥ 1. Ricci-flat compact manifolds with Riemann ≠ 0 (e.g. K3) obey only the diameter bound (Zhong–Yang), which dilutes with volume (Prop 7.1). Weyl-type curvature therefore gives no additional volume-uniform scalar gap mechanism.
**Remark 9.3.** Light-by-light scattering (Euler–Heisenberg nonlinearity; ATLAS 2019) is nonlinear but keeps the photon massless: gauge invariance gives Π_T(0) = 0, the same mechanism as Prop 8.2. Nonlinearity is not mass.
Remaining genuine case: vanishing *effective* Ric_BE by compensation (Prop 8.2). That is OBL-1ab / OBL-1b-perc.

## 10. From a curvature-labelled graph to the excitation energy (added 2026-12-02)
**Prop 10.1 (BEWIESEN, standard: Bochner + refined Kato inequality).** Let ρ(q) be the lowest eigenvalue of Ric_BE at configuration q; it may be negative or zero. Then Γ₂(f) ≥ ρ|∇f|² + |∇|∇f||². For an eigenfunction, Lf = −λf, so λ∫|∇f|² = ∫(Lf)² ≥ ∫ρ|∇f|² + ∫|∇|∇f||².
Hence λ ≥ inf spec(−Δ_μ + ρ), the ground-state energy of a Schrödinger operator whose potential is the local curvature bound. By YM-T013 Prop 2, λ is the physical gap (up to the factor g²/2a).
What this means for the three states:
- Neutral regions (ρ = 0) are harmless if they are surrounded by ρ ≥ κ and have bounded size D; their contribution to the bottom of the spectrum is ≳ min(κ, c/D²).
- Negative regions are compensated if ρ_− is small in Kato class.
This is a configuration-space statement; it does not live on physical space.
**Prop 10.2 (ZITAT from memory: Otto–Reznikoff 2007, ℝ^n setting; manifold version OFFEN).** The physical-space graph form. Vertices are blocks i, with vertex weight ρ_i = the LSI/Poincaré constant of the conditional block measure given its neighbours; edge weights κ_ij = sup|∇_i∇_j U|. If M = diag(ρ_i) − (κ_ij) ≥ κ I with κ > 0 uniform in the number of blocks and in a, then μ satisfies LSI(κ), and the gap is ≥ κ.
- ρ_i is not the curvature. It contains curvature *and* compactness of the block, so ρ_i > 0 always for compact blocks. "Neutral in curvature" ≠ "neutral in ρ_i". The owner's worry ("positive but arbitrarily small") becomes the uniformity requirement inf_i ρ_i ≥ ρ > 0 together with Σ_j κ_ij ≤ (1 − δ)ρ: diagonal dominance with a margin, i.e. a weighted-graph property.
- Maxwell: block conditionals have ρ_i ~ (Dirichlet stiffness)/g² ~ 1/(g²L²) while interface κ_ij ~ 1/g². Diagonal dominance fails as L grows (cf. YM-T009 Cor 4.2). Consistent.
The open bridge (the owner's "remaining step") is therefore precisely: uniform diagonal dominance of M for *coarse* gauge-invariant block variables, with the vacuum marginal Ω² as measure. That is OBL-1ab in graph form.

## 11. Relatively dense stabilisation on graphs (added 2026-12-02)
**Prop 11.1 (BEWIESEN; owner's lemma, proof checked).** Setting: Q = L_w + V on a graph, with edge weights ≥ w₀, V ≥ v₀ on V₊ and V ≥ 0 elsewhere. Every vertex has a geodesic of length r ≤ R to V₊, and every ball of radius R contains ≤ N_R vertices. Then
Q ≥ (1/(2N_R)) min(v₀, w₀/R).
Proof: f_x² ≤ 2f_{p(x)}² + 2R Σ_{e∈path(x)} (df_e)². Each p ∈ V₊ and each edge is used by ≤ N_R start points x. Hence Σf² ≤ 2N_R[(1/v₀)⟨f,Vf⟩ + (R/w₀)⟨f,L_w f⟩]. ∎
The bound is independent of graph size. It scales like R^{−(d+1)}, which is weaker than the optimal R^{−2} but sufficient.
Negative part: if V = V₊ − V₋ and κ₀ denotes the bound above, then Q ≥ κ₀ − ‖V₋‖_∞.
(Lenz–Stollmann–Stolz, uncertainty principle / Dirichlet Laplacian lower bounds on graphs: EXTERN, not read.)
**Prop 11.2 (BEWIESEN given Otto–Reznikoff, Prop 10.2).** M = diag(ρ_i) − (κ_ij) = L_κ + diag(V_i), with V_i := ρ_i − Σ_j κ_ij. κ_ij may be enlarged to max(κ_ij, w₀), since it is an upper bound. Hence:
if (i) *weak* dominance ρ_i ≥ Σ_j max(κ_ij, w₀) holds at every block, and (ii) *strict* excess V_i ≥ v₀ holds on an R-dense set of blocks,
then M ≥ (1/(2N_R)) min(v₀, w₀/R) and the gap is ≥ that value, uniformly in volume.
Interpretation (owner's principle, now exact): stabilising blocks need only be relatively dense; the coupling w₀ transports their stabilisation, so coupling helps here.
Maxwell: weak dominance (i) already fails in the IR (ρ_i ~ 1/(g²L²) < Σκ_ij ~ 1/g²). Consistent.
**Remark 11.3 (quenched vs. dynamical).** For a *fixed* random potential with i.i.d. good/bad blocks, R = ∞ almost surely in infinite volume, and the bottom of the spectrum is 0 (Lifshitz tails). Exponential cluster tails do not bound R; the owner's caveat is correct.
In our setting the defects are part of the field configuration:
- In Otto–Reznikoff, ρ_i is a worst case over boundary conditions, a deterministic quantity, so (i)/(ii) must hold deterministically.
- In the configuration-space form (Prop 10.1), rare large defects are weighted by μ. The Lyapunov criterion (Bakry–Barthe–Cattiaux–Guillin 2008: ρ ≥ κ outside a set B, with LW ≤ −θW + b·1_B) is the tool by which exponentially rare defects *can* suffice.
That is the precise route for OBL-1b-perc with probabilistic defect control (OFFEN).

## 12. Waveguide picture: transverse width, not length (added 2026-12-02)
**Prop 12.1 (BEWIESEN).** In Prop 11.1 only the covering radius R = sup dist(x, V₊) enters. An infinitely long neutral channel of width D bordered by stabilising vertices has R ≤ ⌈D/2⌉ and hence a size-independent gap. This is the graph form of the waveguide cutoff (transverse Poincaré, −Δ ≥ π²/D² with Dirichlet walls). Stabilising vertices act as soft walls; below v₀ the modes are evanescent.
**Correction to OBL-1b-perc.** The condition is a bounded covering radius (bounded transverse width) of the neutral set, not subcritical percolation. Percolating neutral sets are allowed.
**Remark 12.2 (BEWIESEN).** Compact *periodic* transverse directions do not give a cutoff: the transversally constant mode propagates freely (circle λ₀ = 0). A threshold needs Dirichlet-type or potential walls, i.e. V ≥ v₀. The gauge quotient is a quotient, not a Dirichlet condition. So the walls must come from the vacuum weight / ρ_i, not from compactness of gauge directions.
**Remark 12.3 (literature from memory; status as marked).**
- The self-generated waveguide is the dual-superconductor picture of confinement ('t Hooft, Mandelstam): chromo-electric flux is squeezed into tubes (EXTERN, heuristic).
- Rigorous precedent: Göpfert–Mack (CMP 1981/82) prove a mass gap for 3D compact U(1) lattice gauge theory at *all* couplings, via Debye screening of a dilute monopole gas. The gap is ~e^{−c/g²}, non-perturbative and created by defects (ZITAT, not re-read).
- Maxwell test: in 4D, monopoles are loops whose action grows with length, so they do not condense at weak coupling (Fröhlich–Spencer). The 3D mechanism fails in 4D for U(1).
- The 4D non-abelian analogue would be 2D defect surfaces (centre vortices) whose entropy beats action only because of the running coupling. This is centre-dependent; G2, F4, E8 need a different defect class (OPEN).

## 13. Interface composition (PNP separator principle) = transfer semigroup (added 2026-12-02)
**Remark 13.1.** K_{A∪B}(x,z) = ∫ K_A(x,y) K_B(y,z) dμ(y) is the transfer-matrix composition already used in YM-T004/T005. The "permeability" of an interface for low excitations is the normalised second singular value of the Doob h-transformed kernel.
**Prop 13.2 (BEWIESEN / standard).**
(a) The Dobrushin ergodic coefficient is submultiplicative: τ(PQ) ≤ τ(P)τ(Q) for Markov kernels. After the h-transform with the Perron vector, a uniform per-slab bound τ ≤ q < 1 at physical thickness ℓ gives a gap ≥ −log q/ℓ.
(b) Birkhoff–Hopf: a positive kernel with projective diameter Δ contracts Hilbert's projective metric by tanh(Δ/4) < 1. This is a purely algebraic barrier, needing positivity and bounded cross-ratios. The YM transfer kernels are positive (heat-kernel/Wilson, RP).
**Obstruction (BEWIESEN, same mechanism as YM-T009 Cor 4.2).** For a slab of fixed thickness and infinite transverse extent, the interface is extensive: Δ = ∞ and τ = 1, for every theory. Maxwell has τ = 1 for a physical reason (soft modes pass); YM has τ = 1 for a counting reason.
A small *interface* does not help; neither does its dimension (owner's caveat). What is needed is a *local* contraction, as with the one-sided RvH Thm 2.9 with blocks, or local cone contraction (Liverani-type, EXTERN). That is again OBL-1a, in the time direction.
The Boolean PNP composition (∨, ∧) has no attenuation at all. The YM analogue of the PNP separator is therefore the contraction coefficient, not the separator size λ(A,B) = 2|S|.

## 14. Göpfert–Mack as template: what the mechanism needs (owner reading of GM 1982, 2026-12-02)

**Prop 14.1 (BEWIESEN, Bogomolny).** For E[φ] = ∫_ℝ (K/2)φ'² + 2ζ(1−cos φ) dx and φ(−∞)=0, φ(+∞)=2π:
(K/2)φ'² + V ≥ √(2KV)|φ'| = 2√(2Kζ)|sin(φ/2)||φ'|, hence E ≥ 2√(2Kζ)∫_0^{2π}|sin(φ/2)|dφ = 8√(2Kζ),
independent of the kink width. The owner's bound is correct.

**Remark 14.2 (BEWIESEN).** The kink bound is a bound in the *topological* sector (winding 0→2π). The gap of the
vacuum sector is fixed by the curvature at the minimum, m² = V''(0)/K = 2ζ/K, i.e. by a strict on-site term
ρ_i = 2ζ > 0 in the graph form of §10–11 (strict dominance everywhere, R = 0). So GM is an instance of
"defects generate the on-site curvature that the free theory lacks"; the barrier height is not the gap input.

**Prop 14.3 (ZITAT/EXTERN, structural prerequisites of the Debye mechanism).** The GM sine-Gordon term arises
because in d = 3 the monopoles are (i) point-like (codimension d), (ii) carry integer charges with long-range
Coulomb interaction, so (iii) any dilute neutral gas with activity ζ > 0 screens (Debye). Status for 4D:
- compact U(1), d = 4: monopoles are loops; dilute loops do not screen (Guth 1980, Fröhlich–Spencer 1982:
  massless phase). A positive activity alone gives no on-site term; condensation is required.
- SU(N) instantons, d = 4: point-like, but no Coulomb charge (dipole-type ~r^{-4} interactions); the dilute
  instanton gas gives no area law (Callan–Dashen–Gross 1978, ZITAT from memory). Debye mechanism absent.
- abelian-projection monopoles: gauge-dependent loops (as U(1)). Centre vortices: surfaces, centre-dependent
  (excluded for G2, F4, E8).
Conclusion (BEDINGT on the cited results): no known 4D YM defect ensemble satisfies (i)+(ii). A transfer of GM
to 4D needs a different source of the on-site term: condensation of codimension-3 objects (dual
superconductor, 't Hooft–Mandelstam), which is a phase statement and so far not derivable without assuming
the gap. This sharpens OBL-1ab; it does not close it.

## 15. Dynamical self-blocking: reduction to the vacuum, and the Savvidy sign (owner hypothesis 2026-12-02)

**Prop 15.1 (BEWIESEN).** The gap is inf spec(H−E0) on Ω⊥ = inf of the quadratic form (g²/2a)∫|∇ψ|²Ω²/∫ψ²Ω²
(ground-state transform, §2). It is quadratic in the excitation ψ. Any blocking that depends on the excitation's
amplitude (optical-limiting type, λΣ|f_i|⁴ = λ/N → 0, owner's example) has no effect on the gap. A "funnel
created by the field itself" can only enter through Ω², i.e. through U = −2 log Ω. The dynamical hypothesis is
therefore the statement that the *vacuum* has undergone the reorganization; it is not a route separate from OBL-1ab.
The three-colour graph is configuration-dependent (signs of Hess U(x)) and random under Ω²; this is the
Lyapunov/random-defect version already noted in §11.

**Remark 15.2 (EXTERN BEHAUPTET / heuristic, ZITAT from memory: Savvidy 1977, Nielsen–Olesen 1978).** One-loop
effective energy of a constant field strength B: E(B) = B²/2 + (b0 g²/32π²) B² log(B/μ²) (normalization schematic).
QED/Maxwell sign: no non-trivial minimum. YM: b0 = (11/3)C_A > 0 with the opposite sign (anti-screening:
paramagnetic spin term −4 beats diamagnetic +1/3), so E has a minimum at B ≠ 0. The "polarity reversal" that
matters is this sign of the vacuum response, not light polarization. It is group-agnostic (C_A > 0 for every
compact simple G, no centre). Caveats: one loop only; the Savvidy state has the Nielsen–Olesen tachyonic mode
(Hess negative), so it is not the vacuum; domain ("spaghetti") vacua are not constructed rigorously; a
reorganized vacuum need not be gapped.
**Hypothesis 15.3 (OFFEN).** The NO instability forces domains of size O(Λ⁻¹) on which the Ω²-typical Hessian is
strictly positive, giving the R-dense strict dominance of Prop 11.1 with R = O(Λ⁻¹). Maxwell: b0 sign wrong, no
instability, no domains (negative example passes). Compact U(1) 4D: same sign as QED, consistent with massless
phase.

## 16. Loop network and non-commuting holonomies (owner hypothesis 2026-12-02)

**Prop 16.1 (BEWIESEN, standard).** Fix a base vertex; the lattice graph Γ has fundamental group F_b (free, rank
b = number of independent cycles). A gauge field mod gauge is a class in Hom(F_b, G)/G. For G abelian every
homomorphism factors through the abelianization F_b/[F_b,F_b] = ℤ^b = H_1(Γ) (cycle space): Maxwell sees only
homology. For non-abelian G the holonomy also detects the commutator subgroup [F_b,F_b]
(ABA⁻¹B⁻¹ ≠ I). This is the exact extra information of the loop network. Infinitesimally it is the Casimir
identity / Ric_G = (C_A/4)g of §5.
**Remark 16.2 (ZITAT from memory: Makeenko–Migdal 1979; Chatterjee 2019 CMP, Jafarov, Basu–Ganguly).** The
composition law of the loop network is the lattice master loop equation: Wilson loops split at
self-intersections and merge with other loops. For U(1), tr is the identity, so splitting is the trivial
identity W(l) = W(l₁)W(l₂). The rigorous results hold at strong coupling, where compact U(1) is also gapped:
no Maxwell discrimination there.
**Prop 16.3 (EXTERN, perturbatively established, not rigorous).** Non-commuting holonomies do not suffice for a
gap. Non-abelian but gapless: 4D Georgi–Glashow (SU(2)+adjoint Higgs, Coulomb phase, massless photon);
Banks–Zaks (SU(N) with N_f just below 11N/2, IR conformal). Hence the negative-example set for any mechanism is
{Maxwell, compact U(1) 4D, Georgi–Glashow 4D, Banks–Zaks}. An argument using only the holonomy algebra fails
this test; it must use pure-gauge dynamics (sign of b0 and absence of an unbroken abelian subgroup/IR fixed
point), cf. §15.

## 17. Connection-Laplacian frustration (owner proposal, Bandeira–Singer–Spielman 2013)

E(f) = Σ w_ij ‖f_i − ρ(U_ij)f_j‖², f in a representation ρ of G. ZITAT from memory (BSS, SIAM J. Matrix Anal.
Appl. 2013, arXiv:1204.3873): Cheeger-type inequality λ_1 ≳ (frustration constant)², λ_1 > 0 iff no global
parallel section.

**Prop 17.1 (BEWIESEN).** (a) The representation matters. In the fundamental of U(1) a flux e^{iΦ} ≠ 1 already
frustrates (Hofstadter/Landau: abelian twists gap a charged field), so frustration per se is not non-abelian.
In the adjoint, ρ = Ad: trivial for U(1) ⇒ E = ordinary graph Laplacian, gapless (Maxwell passes).
(b) For semisimple G, common fixed vectors of Ad(H_1), Ad(H_2) = Lie algebra of the centralizer of {H_1,H_2};
for a pair generating a dense subgroup it is 0, so the owner's two-loop bound holds with η(H_1,H_2) > 0.
(c) Georgi–Glashow: the adjoint Higgs forces low-energy holonomies into the unbroken U(1), whose generator is a
common fixed vector ⇒ η = 0 (negative example passes). Banks–Zaks is not excluded by (b) alone.

**Prop 17.2 (BEWIESEN, standard Weitzenböck; obstruction).** The adjoint connection Laplacian on 0-forms equals the
Faddeev–Popov operator of the background-field gauge D̄·(A−Ā)=0 evaluated at A = Ā (−D̄²); it is NOT the Landau-gauge FP operator −∂·D (owner correction 2026-12-02). Gluon fluctuations are adjoint 1-forms: Hess S_YM = ∇*∇ + 2 ad F (+ gauge
fixing). Frustration bounds only ∇*∇ (diamagnetic, Landau part). In a constant chromomagnetic background,
spec(−D²_⊥) = |gB|(2n+1) while the spin-1 term contributes ±2|gB|: lowest −|gB| < 0 (Nielsen–Olesen, = §15).
For spin 1 the paramagnetic term beats frustration; the bound does not transfer to Hess S.
**Remark 17.3 (BEWIESEN).** Plaquette holonomies are I + O(a²F); η per plaquette → 0 as a → 0. A uniform η needs
loops of physical size ℓ with O(1)-dispersed holonomies under Ω² (coarse variables, OBL-1a). Gauge-invariant
singlet sector: E acts on charged test fields, not on the orbit space; the link is via Hess U (Prop 11.1).
**Status.** The frustration mechanism is a correct Maxwell- and Georgi–Glashow-discriminating lower bound for the
scalar (FP) sector; for the physical 1-form sector it is dominated by the spin term. OBL-1ab unchanged.

## 18. Energy flux on edges (owner proposal 2026-12-02): why real-time attenuation is not the gap

**Prop 18.1 (BEWIESEN, standard).** Pure YM has an exact local, gauge-invariant conservation law
∂_t u + ∇·S = 0 with u = tr(E²+B²)/2, S = tr(E×B), B including the commutator [A,A]. There is no J·E sink;
the split "propagating" vs "stored in interactions" (quadratic vs cubic/quartic in A) is gauge-dependent and
has no invariant three-state classification. On the lattice (Kogut–Susskind) electric energy already sits on
edges (−Δ_e per link), magnetic energy on plaquettes; in the ground-state form the Dirichlet form is a sum over
link directions. Edge energies are therefore already part of the quadratic form of Prop 15.1.
**Prop 18.2 (BEWIESEN).** Real-time attenuation is neither necessary nor sufficient for a gap:
(a) massless free field: the energy flux through a sphere of radius r spreads (density ~ r^{−2}) with total
energy conserved — attenuation without a gap; (b) massive free field: a wave packet carries its energy
≥ m arbitrarily far without attenuation — gap without attenuation. The gap is a minimum cost of creating any
excitation, not an obstruction to transport. Its decay form is Euclidean (imaginary time): exponential
clustering ⇔ gap (YM-T004 Lemma 1.1); "permeability" in that sense is the transfer contraction of §13.
The condition "stored energy must not admit arbitrarily cheap collective excitations" is the gap itself.

## 19. Sign frustration (owner's triangle) and its adjoint version

**Prop 19.1 (BEWIESEN, owner).** Q = (x+y)²+(y+z)²+(z+x)² = x²+y²+z²+(x+y+z)², spectrum {1,1,4}, Q ≥ ‖·‖².
This is the ℤ₂ connection Laplacian of §17 with an odd number of sign flips on the cycle.
**Remark 19.2 (BEWIESEN).** ℤ₂ = centre of SU(2) and ℤ₂ ⊂ U(1). A sign holonomy −1 per plaquette is a ℤ₂
centre-vortex flux; it frustrates fields in the fundamental (Wilson loops / static quarks), but Ad(−I) = I:
the adjoint (gluon) sector does not see it. The sign model is the centre-vortex mechanism (excluded for
G2, F4, E8) and it does not separate compact U(1) either.
**Prop 19.3 (BEWIESEN, checked numerically: `python3 -I` inline, values below).** Adjoint version: an SU(2)
element of angle π acts in the adjoint as a rotation R_n by π: it reverses two directions and fixes its axis
n, so a single loop never fully frustrates the adjoint. For two loops with axes at angle φ:
Σ_k (I−R_k)ᵀ(I−R_k) = 4(2I − n₁n₁ᵀ − n₂n₂ᵀ), λ_min = η(φ) = 4(1−|cos φ|).
(φ = 0, 0.3, π/3, π/2 → 0, 0.1787, 2, 4.) η > 0 iff the axes are non-parallel: genuinely non-abelian,
centre-free (exists for every compact simple G via any non-commuting pair of rotations in Ad), η = 0 for
Georgi–Glashow (all axes along the Higgs). The obstructions of §17.2/17.3 (spin-1 term 2 ad F; η → 0 for
plaquettes as a → 0; singlet sector via Hess U only) apply unchanged.

## 20. Alternating spin terms: divergence bound (owner) and its scaling

**Prop 20.1 (BEWIESEN, owner; checked).** Q = L_U + S on a weighted graph, S_i = Σ_j B_ij with edge matrices
satisfying B_ji = −U_ji B_ij U_ij, B_ij symmetric. Then ⟨f_i,B_ij f_i⟩ − ⟨g,B_ij g⟩ = ⟨f_i−g, B_ij(f_i+g)⟩ with
g = U_ij f_j, so |⟨f,Sf⟩| ≤ √(2b)√⟨f,L_U f⟩‖f‖ (b = max_i Σ_j ‖B_ij‖²/w_ij, up to the convention constant);
Young gives Q ≥ L_U/2 − b ≥ λ/2 − b.
**Remark 20.2 (BEWIESEN).** (a) Constant field: S = div B forces B to grow linearly, b = ∞ in infinite volume,
consistent with Nielsen–Olesen. (b) Pauli: |⟨f,σ·F f⟩| ≤ ⟨f,−D² f⟩ is the non-oscillating analogue with
constant exactly 1 (spin ½ marginal, zero modes); spin 1 with g = 2 has twice the coefficient and overshoots.
Oscillation must therefore buy a factor > 2 over Pauli.
**Prop 20.3 (BEWIESEN, scaling).** On domains of size ℓ with plaquette-scale flux Φ = |F|ℓ² (dimensionless):
B ~ A ~ |F|ℓ, b ~ Φ²/ℓ²; frustration λ ~ η(Φ)/ℓ² with η ≤ 4 (Prop 19.3) and η ~ cΦ² for small Φ. The condition
b < λ/2 reads Φ² < η(Φ)/2: dimensionless, ℓ-independent. Classical YM is scale invariant, so no classical
inequality of this type creates a mass scale; the bound is c/ℓ² with ℓ the domain size, and ℓ ~ Λ⁻¹ must come
from the quantum vacuum Ω² (dimensional transmutation). For small Φ the condition is a pure constant comparison
(c vs 2), for large Φ it fails (η ≤ 4). The admissible window is intermediate flux per domain — g(ℓ) = O(1),
again the regime beyond Bałaban control (§6, OBL-1ab).
**Open (OBL-1ab, sharpened).** Show under Ω²: on an R-dense set of ℓ-domains, (i) adjoint holonomy axes
dispersed (η ≥ η₀), (ii) spin term in divergence form with b ≤ η₀/(2ℓ²)·(1−δ), uniformly in a.

## 21. Global loop-telescoping bound (owner) and its a-dependence

**Prop 21.1 (BEWIESEN; owner's statement, proof checked).** At each vertex i pick loops γ_{i,1}, γ_{i,2} based
at i with holonomies H_{i,k}, η_i = λ_min Σ_k (I−H_{i,k})*(I−H_{i,k}) ≥ η₀, lengths ≤ L, and every edge used
at most M times in total by all loops of all vertices; w_e ≥ w₀. Telescoping with unitary transports:
‖(I−H_{i,k})f_i‖ ≤ Σ_{e∈γ_{i,k}} ‖d_e f‖ ≤ √L (Σ_{e∈γ_{i,k}} ‖d_e f‖²)^{1/2}. Summing over k and i:
η₀‖f‖² ≤ L M Σ_e ‖d_e f‖² ≤ (LM/w₀) E(f), so L_U ≥ η₀w₀/(LM). Numerical check (adjoint SO(3) links,
2D torus, plaquette pairs, L = 4, M = 4): `checks/ym_t013_s21_loop_telescoping.py`, bound holds, e.g.
λ_min = 0.637 ≥ 0.0011; it is far from sharp.
**Prop 21.2 (BEWIESEN, scaling obstruction).** Uniformity in the volume is not uniformity in a. (a) Plaquette
loops: L, M = O(1), but η₀ → 0 as a → 0 (H_p = I + O(a²F), Rem 17.3). (b) Loops of physical size ℓ: η₀ = O(1)
is possible, but L ~ ℓ/a, and since every vertex of a block needs its own based loop (or a lasso to a shared
hub loop), the hub edges carry M ~ (ℓ/a)^d uses. In lattice units (w₀ = 1) the bound is
η₀(a/ℓ)^{d+1}, i.e. physically η₀ a^{d−1}/ℓ^{d+1} → 0 for d ≥ 2. The expected order is η₀/ℓ²; the
teleskoping loses (ℓ/a)^{d−1}.
**Remark 21.3 (OFFEN, route).** Replace per-vertex lassos by block Poincaré + frustration of the block mean
(the structure of the R-dense lemma, Q ≥ min(v₀, w₀/R)/(2N_R)): fluctuation part costs ≥ c(a/ℓ)² by the block
Poincaré inequality, the transported block means see η₀ between neighbouring blocks. Expected L_U ≳ η₀/ℓ²
physically. Not proved here (needs a covariant block Poincaré inequality with near-flat connection inside
blocks).
**Remark 21.4 (BEWIESEN, owner's point).** Holonomies of loops of size ℓ do not control F at plaquette scale:
interior plaquettes can carry large F with fixed boundary holonomies. Axis dispersion (η) and spin-term control
(b of §20) are independent conditions.

## 22. Rotation angle vs axis angle; small-flux test (owner) and the reversal paradox

**Prop 22.1 (BEWIESEN, owner; checked numerically).** (I−R_{n,θ})ᵀ(I−R_{n,θ}) = 2I−R−Rᵀ = 4 sin²(θ/2)(I−nnᵀ).
For two rotations of equal angle θ with axis angle φ: η(θ,φ) = 4 sin²(θ/2)(1−|cos φ|) (checks: (π/2,π/2) → 2,
(0.3,1.0) → 0.041063, (1.0,π) → 0). Small θ: η = θ²(1−|cos φ|) + O(θ⁴), c(φ) = 1−|cos φ| ≤ 1, and
η ≤ 4 sin²(θ/2) ≤ θ² for all θ.
**Prop 22.2 (BEWIESEN).** With b = Φ²/ℓ², λ = η(Φ,φ)/ℓ² (normalization of §20.3), b < λ/2 is impossible for every
Φ (owner). The threshold is not an artefact of Young's inequality: from |⟨f,Sf⟩| ≤ √(2bE)‖f‖ and E ≥ λ‖f‖² the
optimal bound is Q ≥ λ − √(2bλ), positive iff b < λ/2. The divergence/Cauchy–Schwarz route is closed in this
normalization; only a different geometric prefactor of b (or a direct spectral computation avoiding
Cauchy–Schwarz) could reopen it.
**Prop 22.3 (BEWIESEN, reversal paradox).** (a) η(θ,π) = 0: antiparallel axes (a literal polarity reversal)
produce no frustration; the maximum is at φ = π/2. (b) Alternating polarity cancels the abelian (first-order)
part of composite holonomies: for rotations A, B of angle θ with axis angle φ, the loop A B A⁻¹ B⁻¹ has
rotation angle θ² sin φ + O(θ³) (checked: θ = 0.05, φ = π/2: 0.0024995 vs 0.0025). The surviving frustration
at the larger scale is O(θ⁴) by 22.1, while local spin terms are O(θ). Polarity alternation suppresses
frustration faster than it suppresses the spin term. The mechanism that can help is axis rotation
(φ ≈ π/2), not axis reversal.
**Status.** Divergence route: WIDERLEGT in the §20.3 normalization. Next test (OFFEN): explicit elementary cell
(links, plaquette holonomies, weights) and direct λ_min of ∇*∇ + 2 ad F on adjoint 1-forms, comparing
orthogonal-axis vs parallel-axis arrangements at equal |F|.

## 23. From static graphs to dynamics: which dynamics carries the gap

**Prop 23.1 (BEWIESEN, §2 restated).** "Algebra → dynamics → spectrum" has an exact form: configuration
(orbit) space = algebra + geometry; the diffusion with generator L = Δ − ∇U·∇, U = −2 log Ω, reversible w.r.t.
Ω², is a dynamics; its spectral gap times g²/(2a) is the physical gap. No transition step is lost; the
obstacle is that U (i.e. Ω) is not known explicitly.
**Remark 23.2 (BEWIESEN, distinction).** Two different dynamics must not be confused: (i) the spatial
ground-state diffusion above (gap = mass gap); (ii) Langevin / Glauber dynamics on Euclidean d+1
configurations with stationary law e^{−S} (stochastic quantization). The gap of (ii) is a mixing rate, not
the mass gap. They are linked for finite-range compact-spin systems by the dynamics ⇔ spatial-mixing
equivalence (Stroock–Zegarlinski, Martinelli–Olivieri; ZITAT from memory): a volume-uniform log-Sobolev
constant of (ii) gives exponential clustering of e^{−S}, hence (transfer matrix) a gap at fixed a.
**ZITAT (Shen–Zhu–Zhu, CMP 400 (2023) 805–851, arXiv:2204.12737; abstract-level).** Langevin dynamics of
lattice YM; Bakry–Émery via the Ricci curvature of the structure group; LSI and positive mass gap for
|β| < (N−2)/(32(d−1)N) (SO(N)) or |β| < 1/(16(d−1)) (SU(N)); follow-up with Higgs arXiv:2401.13299.
This is exactly the "Ric_G + Hess S" route of §5–§6, already in the literature, at strong coupling.
**Prop 23.3 (BEWIESEN by §3 + SZZ scope).** The SZZ condition is β-small; T013 §3 shows lattice-scale
Bakry–Émery must degenerate (κ_a ≤ 2aΔ/g² → 0) along β(a) → ∞. Dynamics on lattice variables therefore
meets the same obstruction as the static bounds of §21 (Prop 21.2). For SO(2) = U(1) the SZZ bound is empty
(N−2 = 0, Ric = 0) although compact U(1) is gapped at strong coupling: the method discriminates by curvature,
not physically.
**Consequence.** The dynamical programme must be one for coarse variables: a Langevin/RG dynamics of block
fields at scale ℓ, whose Bakry–Émery constant is uniform in a. This is OBL-1a + OBL-1ab in dynamical form, not
a new obligation.

## 24. "Minimum cost to change the binding structure" (owner, 2026-12-02): exact at strong coupling

**Prop 24.1 (BEWIESEN, standard Kogut–Susskind strong coupling, finite volume).** H = (g²/2a)Σ_e C₂(e) +
(1/(g²a))Σ_p(N − Re tr U_p). For V = 0 the eigenstates are spin networks; C₂ has discrete spectrum with
C₂ ≥ C₂(min nontrivial) on non-trivial irreps (Peter–Weyl, compact G). Gauss law forbids open flux, so
the cheapest gauge-invariant excitation is a closed flux loop of ≥ 4 links: Δ₀ = (g²/2a)·4·C₂(F)
(adjoint/fundamental as allowed by N-ality sector). The plaquette operator is the "reconnection": it fuses
link representations (non-abelian fusion rules; U(1): integer addition). For small 1/g⁴ the isolated
eigenvalue persists (analytic perturbation; infinite volume via strong-coupling cluster expansion,
Osterwalder–Seiler 1978, ZITAT).
**Remark 24.2 (BEWIESEN).** Maxwell (non-compact): C₂ = E² has continuous spectrum down to 0, no Δ₀;
negative example passes. Compact U(1): same Δ₀ = 4g²/2a, gapped at strong coupling, but the Coulomb phase
appears at weak coupling (Guth 1980, Fröhlich–Spencer 1982, ZITAT): the binding structure is destroyed by a
phase transition. So the owner's mechanism is real and exact at strong coupling; its content for YM is the
statement that the strong-coupling binding structure is analytically connected to β → ∞ without a phase
transition (and with Δ(β)/Λ(β) bounded below). This is the classical no-transition route (OFFEN). Caveats
(EXTERN): SU(N ≥ 5) Wilson action shows a bulk first-order lattice transition (lattice artefact, action
dependent; Creutz, Lucini–Teper); bulk transitions without symmetry breaking exist (§5). Hence the
statement must be action-independent or made for a suitable action.

## 25. Magnetic collapse and rebuild: homogeneous modes, Simon's theorem, Lüscher's small volume

**Prop 25.1 (BEWIESEN, owner; checked by hand).** SU(2), A_i^a = f(t)δ_i^a: B_i^a = ½ε_ijk g ε^{ajk} f² = g f² δ_i^a,
u_B = (3/2)g²f⁴, u_E = (3/2)ḟ², L = (3/2)ḟ² − (3/2)g²f⁴ ⇒ f̈ + 2g²f³ = 0. Energy conserved, B = 0 at f = 0,
frequency ∝ g f_max → 0 for small amplitude. Classically no gap.
**Prop 25.2 (ZITAT from memory, rigorous: B. Simon, Ann. Phys. 146 (1983) 209; M. Lüscher, Nucl. Phys. B219
(1983) 233).** Zero-momentum (spatially constant) modes A_i^a in a box of side L, V = L³: potential
(g²/4)Σ(εAA)² vanishes exactly on commuting (abelian) configurations — flat valleys; classically the
spectrum is continuous. Quantum mechanically (Simon, x²y²-type potentials) the transverse zero-point energy
lifts the valleys and the spectrum is discrete. Scaling of the quartic problem (mass ~ V, coupling ~ g²V):
E ~ g^{2/3}/L. Lüscher: rigorous small-volume effective Hamiltonian, glueball energies ε(g) g^{2/3}/L.
**Remark 25.3 (BEWIESEN).** Maxwell / U(1): the zero modes are free (V ≡ 0), spectrum continuous, no lifting.
The owner's "quantization prevents arbitrarily slow collapse" is exactly Simon's mechanism, and it is
genuinely non-abelian (valleys = abelian configurations, lifted only by non-commuting transverse
fluctuations; Georgi–Glashow-type Higgs would pin the valley). Limit: Δ(L) ≳ c g(L)^{2/3}/L → 0 as L → ∞ at
fixed g. The gap problem becomes the step-scaling question whether L·Δ(L) grows linearly (Δ(L) → m > 0; corrected 2026-12-02, see §27.2) while g(L)
grows to O(1) (van Baal–Koller intermediate-volume programme, EXTERN, not rigorous). OPEN: rigorous control
of L·Δ(L) through g(L) = O(1) — same window as §20.3/H15.3.

## 26. Exact Rayleigh quotient of Wilson-loop excitations (owner, SU(2)); checked

**Lemma 26.1 (BEWIESEN).** SU(2), X_a left-invariant fields of iσ_a/2, −Δ = −ΣX_a², −Δχ_{1/2} = (3/4)χ_{1/2}.
For W = ½χ_{1/2}(U_e M) (dependence on one link U_e, M fixed): with U_eM = cos α + i sin α n·σ,
X_aW = −½ sin α n_a, so |∇_e W|² = ¼ sin²α = (1 − W²)/4. Equivalently Γ(W,W) = ½Δ(W²) − WΔW with
W² = ¼(1 + χ_1), −Δχ_1 = 2χ_1.
**Prop 26.2 (BEWIESEN; owner's formula confirmed and generalized).** For a spatial Wilson loop C traversing
|C| distinct links once each, W_C = ½ tr U_C, ψ = (W_C − ⟨W_C⟩)Ω, ground-state transform (§2):
⟨ψ,(H−E₀)ψ⟩/‖ψ‖² = (g²/2a)·(|C|/4)·(1 − ⟨W_C²⟩_Ω)/Var_Ω(W_C).
Plaquette (|C| = 4) gives the owner's formula; strong coupling (Haar: ⟨W⟩ = 0, ⟨W²⟩ = ¼) gives 3g²/(2a) = Δ₀ of
§24. Since ψ ⊥ Ω it is an upper bound: Δ ≤ that quotient; and exactly Δ = (g²/2a)·inf_F E_Ω(F)/Var_Ω(F) over
gauge-invariant F (Poincaré constant of Ω²). ⟨W_C⟩_Ω, ⟨W_C²⟩_Ω = ¼(1+⟨χ_1(U_C)⟩_Ω) are time-zero Euclidean
expectations (OS reconstruction).
**Remark 26.3 (BEWIESEN, UV behaviour).** At weak coupling 1 − ⟨W_p²⟩ = O(g²), Var(W_p) = O(g⁴): plaquette
quotient ~ 1/a → ∞. For large loops ⟨W_C²⟩ → ¼, Var → ¼ (adjoint loop screened, fundamental area law), quotient
~ (3g²/8a)(P/a) → ∞. Bare Wilson loops create lattice-scale excitations along their perimeter; useful trial
states need smeared (coarse) loops — again OBL-1a. Fusion (½⊗½ = 0⊕1) lets single bonds dissolve completely
(owner, Part 1): the gap cannot come from indestructibility of individual bonds.

## 27. Casimir–oscillator bound for the reduced matrix model (owner) and its infinite-volume fate

**Prop 27.1 (BEWIESEN; owner, checked).** X, Y ∈ 𝔤 (compact simple), H_g = −½Δ_X − ½Δ_Y + (g²/2)‖[X,Y]‖².
For fixed X, (g²/2)‖ad_X Y‖² = ½Σ_k g²s_k²y_k² (s_k singular values of ad_X), so −½Δ_Y + (g²/2)‖[X,Y]‖² ≥
(g/2)Σ s_k = (g/2)Tr|ad_X| ≥ (g/2)‖ad_X‖_HS = (g√C_A/2)‖X‖ (ℓ¹ ≥ ℓ², Casimir identity §5). Splitting H_g
symmetrically: H_g ≥ −¼(Δ_X+Δ_Y) + (g√C_A/4)(‖X‖+‖Y‖), a confining operator; hence compact resolvent,
discrete spectrum; the semigroup is positivity improving, so the ground state is simple and Δ > 0; scaling
X → g^{−1/3}X gives Δ ∝ g^{2/3}. Extends to three matrices (Σ_{i<j}‖[A_i,A_j]‖²). No centre needed.
**Correction 27.2 (owner; accepted).** (a) §25: L·Δ(L) bounded below is insufficient — a massless theory has
Δ(L) ~ c/L. The criterion is L·Δ(L) → ∞ linearly (Δ(L) → m > 0); §25 corrected. (b) On a torus, constant
abelian modes are compact (large gauge transformations, holonomies): U(1) zero modes are rotors with discrete
spectrum ~ g²/L. In finite volume the abelian/non-abelian distinction of §25.3 is quantitative (g²/L vs
g^{2/3}/L), not qualitative.
**Prop 27.3 (BEWIESEN).** In ℝ^d a constant commuting field A_i = H_i (Cartan) is pure gauge: A = U⁻¹dU with
U(x) = exp(Σ x_i H_i). The valley of the reduced model is physical only through torus holonomies; as L → ∞
the Simon/Lüscher lift (∝ 1/L) disappears. Its infinite-volume counterpart acts on field strength, not on
constant potentials: the effective potential for (slowly varying) Cartan field strength = Savvidy /
Coleman–Weinberg (§15), quartic-log, no mass term.
**Remark 27.4 (BEWIESEN, coupling).** For decoupled identical blocks Δ_n = Δ_1 (owner). Inter-block coupling
is a positive gradient term, giving E_k(H) ≥ E_k(H_dec) for each k, but the gap E_1 − E_0 is not monotone
under positive perturbations. The danger is explicit: long-wavelength Cartan (valley) modes, along which
the theory is abelian. OPEN: show that W-type transverse fluctuations give these valley modes a mass
uniformly in volume — this is H15.3 in another form.

## 28. Explicit gap of the reduced SU(2) model (owner) and the inter-block coupling obstruction

**Prop 28.1 (BEWIESEN; owner's derivation checked, `checks/ym_t013_s28_reduced_su2_gap.py`).** X, Y ∈ ℝ³,
H_g = −½(Δ_X+Δ_Y) + (g²/2)|X×Y|². ad_X has singular values |X|,|X|,0, so H_g ≥ K = h(X)+h(Y),
h = −¼Δ + (g/2)|x| = 2^{−4/3}g^{2/3}(−Δ_u + |u|). Gaussian trial (α = g^{2/3}): E₀ ≤ 3α/2 + 3g²/(4α²) = (9/4)g^{2/3}.
Rotation-invariant (gauge-invariant) sector, min–max with H_g ≥ K: E₁^inv ≥ 2^{−4/3}g^{2/3} min{a₁+a₂, 2E_{ℓ=1}},
E_{ℓ=1} ≥ 3/2 + 2^{−2/3}a₁ (from r + 2/r² ≥ r/2 + 3/2). Numbers: a₁ = 2.33811, a₂ = 4.08795; Δ_inv ≥ 0.1096 g^{2/3}
(owner). With the exact ℓ = 1 radial eigenvalue 3.36125 (finite differences) the minimum is a₁+a₂ and
Δ_inv ≥ 0.3002 g^{2/3} — NUMERISCH, not certified (needs a rigorous lower bound for the ℓ = 1 radial eigenvalue; owner precision 2026-12-02); the rigorous constant is 0.1096. For n decoupled blocks Δ(n) = Δ(1).
**ZITAT (Yarotsky, CMP 2006, arXiv:math-ph/0412040, abstract level).** Unperturbed sum of independent site
Hamiltonians with gapped unique ground states; finite-range perturbations small and relatively bounded in the
quadratic-form sense ⇒ volume-uniform gap, exponential clustering, analytic ground state.
**Prop 28.2 (BEWIESEN, obstruction to applying it to Lüscher blocks).** Continuum normalization (1/2g²)∫(E²+B²),
block zero modes A = X/ℓ: block H = (g²/ℓ)(−½Δ_X) + |[X,Y]|²/(2g²ℓ), natural scale X = g^{2/3}u, energy g^{2/3}/ℓ.
Gradient coupling between neighbouring blocks ~ |X_i − X_j|²/(g²ℓ) = g^{−2/3}|u_i − u_j|²/ℓ.
(a) Relative strength coupling/block ~ g(ℓ)^{−4/3} ≫ 1 in the small-g (Lüscher) regime; small only for large g
(strong coupling, where §24 already gives a gap). (b) Independently of size: |X|² is not form-bounded by
−Δ + |X| (quadratic vs linear growth along the valley), so the coupling is not relatively bounded by the block
Hamiltonians — Yarotsky's hypothesis fails structurally. Both failures sit on the abelian valley: X_i = X_j
costs nothing, differences cost quadratically = Cartan photons.
**Status.** The "maximal admissible coupling" is ε_Y·(block gap) with relative boundedness; the Lüscher block
violates both. A usable block must already have the valley modes gapped by a potential growing at least
quadratically along the valley — the same open point as §27.4 / H15.3.

## 29. Network as primary object (owner): what is already exact, and local-to-global tools

**Remark 29.1 (BEWIESEN).** The owner's H_n = Σ H_i + Σ V_ij + Σ_γ W_γ is the Kogut–Susskind Hamiltonian with no
free terms: nodes = links (H_i = (g²/2a)C₂(i)), no direct link–link energy (links meet only through the vertex
Gauss constraint, a constraint, not an energy), W_γ = plaquette terms (1/(g²a))(N − Re tr U_p). Larger loops
appear only in effective (RG) Hamiltonians.
**Remark 29.2 (BEWIESEN / ZITAT, emergence examples).** (a) Simon x²y² (§25): each coordinate alone is free,
the coupling term alone generates a discrete spectrum — a gap that no single node has (finite size).
(b) Kitaev toric code = ℤ₂ lattice gauge theory at a solvable point: gap from vertex and plaquette terms,
deconfined. Finite gauge groups are gapped in every phase; the gap-killer is a continuous abelian structure
(photon, continuous 1-form symmetry; §24 note, §27.4). Maxwell test unchanged.
**Remark 29.3 (ZITAT from memory: Knabe 1988; Gosset–Mozgunov 2016).** Local-to-global gap theorems exist:
for frustration-free Hamiltonians the infinite-volume gap is bounded below by an explicit function of
finite-patch gaps (finite-size criteria). Hypothesis fails for YM: electric and plaquette terms do not commute
and the ground state does not minimise each term (not frustration-free). Prop 11.1 is the analogue for
quadratic forms and needs no frustration-freeness.
**Diagnosis (BEWIESEN, from §3, §21, §27, §28).** Local bounds did not lose force because the gap is emergent
per se, but for two identified reasons: lattice-unit constants degenerate as a → 0 (§3, Prop 21.2), and
abelian valley modes are not controlled as L → ∞ (§27.3, §28.2). An emergent gap still needs a local-to-global
theorem whose local input avoids both.

## 30. Collective valley lifting on graphs and boundary-induced gap closing (owner, 2026-12-02)

**Prop 30.1 (BEWIESEN; owner, checked).** Finite graph G without isolated vertices, X_i ∈ 𝔤,
H_G = −½Σ_iΔ_i + (g²/2)Σ_{ij∈E}‖[X_i,X_j]‖². Write the potential as ½Σ_iΣ_{j∼i}‖ad_{X_j}X_i‖² = ½Σ_i⟨X_i,M_iX_i⟩,
M_i = Σ_{j∼i}ad*_{X_j}ad_{X_j}. Fibre-wise in the other variables, −¼Δ_i + (g²/4)⟨X_i,M_iX_i⟩ ≥ (g/4)Tr√M_i, hence
H_G ≥ −¼Σ_iΔ_i + (g/4)Σ_i Tr√M_i ≥ −¼Σ_iΔ_i + (g√C_A/4)Σ_i(Σ_{j∼i}‖X_j‖²)^{1/2}
(Tr√M ≥ (Tr M)^{1/2}, Tr M_i = C_AΣ_{j∼i}‖X_j‖²). d-regular: Cauchy–Schwarz and double counting give
(g√(dC_A)/4)Σ_i‖X_i‖; general graphs: ≥ (g√C_A/4)(max deg)^{−1/2}Σ_j‖X_j‖. Confining ⇒ discrete spectrum;
positivity improving ⇒ simple ground state. No axis dispersion assumed. Not shown: gap uniform in |V|.
**Prop 30.2 (BEWIESEN; owner, checked).** SU(2), two vertices X, Y, each with one external neighbour fixed at
R·n: H_R = −½(Δ_X+Δ_Y) + (g²/2)(R²|X_⊥|² + R²|Y_⊥|² + |X×Y|²). With X = x_⊥ + z n, Y = y_⊥ + w n:
|X×Y|² = |x_⊥×y_⊥|² + |z y_⊥ − w x_⊥|². Transverse ground states: 2D oscillators of frequency gR, energy gR each,
component variance σ² = 1/(2gR); ⟨|x_⊥×y_⊥|²⟩ = 2σ⁴, ⟨|z y_⊥ − w x_⊥|²⟩ = 2σ²(z²+w²). Projection:
H_eff = 2gR − ½(∂_z²+∂_w²) + (g/2R)(z²+w²) + 1/(4R²), ω_R = √(g/R). Trial states φ⊗(transverse ground) are
invariant under the residual rotations about n. Min–max (E₀ ≤ e₀(H_eff), E₁ ≤ e₁(H_eff)) and E₀ ≥ 2gR
(transverse oscillators, |X×Y|² ≥ 0) give 0 < Δ(H_R) ≤ 2√(g/R) + 1/(4R²) → 0 (g = 1, R = 10: 0.6350).
**Remark 30.3 (BEWIESEN).** Parallel large neighbours are the abelian valley: W-type transverse modes become
heavy (gR), Cartan-type longitudinal modes light (√(g/R)) because their induced curvature comes from
transverse zero-point fluctuations σ² ~ 1/(gR). This is T013 §28.2(b) and T014 Prop 4.2 in the matrix network:
a boundary-uniform block gap is false in this model.
**Prop 30.4 (BEWIESEN / OFFEN, step 5).** Agmon estimate with the form bound of 30.1 (⟨e^Fψ,(H − ½|∇F|² − E)e^Fψ⟩
= 0 and H ≥ V_low) gives |Ω| ≲ exp(−(1−ε)d_A) for the Agmon distance of V_low − E₀. Since E₀ is extensive,
this suppresses only global valley excursions (Σ‖X_i‖ ≳ |V|), not a local parallel boundary of strength R
inside a large network: no |V|-uniform local suppression follows. Moreover small probability is insufficient:
μ[C(τ)E_τ(f)] ≤ C*E(f) fails when f concentrates its energy on bad τ. Required (OFFEN, instance of OBL-14c): a
Lyapunov function W ≥ 1 with LW ≤ −θW + b1_K, K a product of bounded per-block sets, θ, b uniform in |V|
(Bakry–Barthe–Cattiaux–Guillin 2008 template), so that local Poincaré on K plus the drift away from the valley
yields a |V|-uniform Poincaré constant.
