# YM-T122 — Hypercube covariance reconstructed; exact SU(2) order-g² cumulant (tree-invariant); certified Feshbach–Schur enclosures of the physical KS spectrum

Date: 2026-12-04. Language of status labels: BEWIESEN / BEDINGT / WIDERLEGT / OFFEN / EXTERN / ZITAT.

## 1. Reconstruction of the 17×17 covariance (BEWIESEN, exact rational)
Open hypercube {0,1}^4: 16 vertices, 32 edges, 24 plaquettes. Axial tree: edge (v,μ) ∈ T iff the bits of v below μ vanish (15 edges).
The remaining 17 edges form the free set. D ∈ ℤ^{24×17} is the oriented incidence of ∂p = +e(v,μ) + e(v+μ,ν) − e(v+ν,μ) − e(v,ν) on the free edges.
Exact results (`solver/ym_hypercube_cov`, rational i128):
- det Δ = 82944 ✓
- tr Δ⁻¹ = 179/12 ✓
- ΔM = 48·I ✓, with M ∈ ℤ^{17×17} (M is integral)
- Δ − ¼I ≻ 0 ✓: LDLᵀ pivots are all positive (exact; minimum pivot 11256659/88302244)

Float spectrum of Δ (informational only): λ_min ≈ 0.2589, so the margin above ¼ is about 0.009. The multiplicity-3 eigenvalue 1 and the eigenvalue 6 are visible in that spectrum.
Δ, M and D are stored in `solver/ym_hypercube_cov/hypercube_cov_17x17.txt`.
Tree dependence: det Δ is invariant under tree change (unimodular change of coordinates); tr Δ⁻¹ is not (random trees give 173/8, 21, 143/6).

## 2. Exact connected cumulant at fourth order in the fields (order g²)
Setup:
- U_e = exp(g X_e), X_e = (0, A_e/2) as a pure quaternion, i.e. U = exp(i g A·σ/2).
- Wilson action with β = 4/g²; Haar measure in exponential coordinates gives log J = −g²|A|²/12 per free link.
- The BCH expansion is done exactly through the truncated quaternion product of four exponentials, up to degree 4.
- S = S₂ + gS₃ + g²S₄ + O(g³). Exact check: S₂ = ½ Aᵀ(Δ⊗I₃)A.

The coefficient is

    log(Z/Z_Gauss) = g² c₂ + O(g⁴),   c₂ = −⟨S₄⟩ + ½⟨S₃²⟩ + ⟨log J⟩₂

(`solver/ym_cumulant4`, exact rational Wick contractions with C = Δ⁻¹ = M/48).

| term (axial tree) | value |
|---|---|
| −⟨S₄⟩ abelian part −\|F\|⁴/96 | 1445/768 |
| −⟨S₄⟩ commutator/BCH part | −1379/512 |
| ½⟨S₃²⟩, same plaquette | 43063/9216 |
| ½⟨S₃²⟩, mixed plaquettes p≠p′ | 751/1152 |
| ⟨log J⟩₂ (Haar) = −¼ tr Δ⁻¹ | −179/48 |
| **c₂(SU(2))** | **2407/3072 ≈ 0.78353** |
| c₂(U(1)) = ⟨F⁴⟩/24 | 289/192 ≈ 1.50521 |

**Validation (BEWIESEN by exact computation).**
- c₂ = 2407/3072 is identical for 6 different spanning trees (3 axial orderings, 3 random Kruskal trees).
- The individual terms change with the tree. Examples: Haar −179/48 vs −21/4; S₃ mixed 751/1152 vs 281/768.
- log Z is exactly gauge-invariant, so this simultaneously checks BCH, the Jacobian, the commutators and the Wick algebra.

**U(1) vs SU(2) (BEWIESEN).**
- Terms that vanish identically in U(1) but survive in SU(2):
  - (i) the cubic commutator vertex S₃, including the mixed-plaquette contractions;
  - (ii) the commutator/BCH part of the quartic vertex;
  - (iii) the Haar Jacobian.
- Each of them separately is gauge-dependent. Only their sum is an invariant:

      c₂^{nonab} = c₂ − (3-colour abelian part) = 2407/3072 − 1445/768 = −3373/3072 ≠ 0.

- The abelian part 1445/768 is tree-independent (the covariance of F is a projector) and equals 5/4 · c₂(U(1)).
- The nonabelian invariant −3373/3072 is the first concrete number in this programme that U(1) does not produce (cf. the T121 no-go).

**Boundary holonomies.** Not yet included. Conditioning on boundary links fixes a background B. The same code then applies with X_e → log(e^{gX_e}B_e), and the quadratic form becomes the background-covariant Δ_B (OFFEN; see §4).

**Qualitative single-block remainder (BEWIESEN, standard Laplace method).**
- In axial gauge on the simply connected block, S = 0 only at U_free = 1: a flat connection with trivial tree is trivial.
- The Hessian there is Δ⊗I₃ ≻ 0.
- Hence log Z = log Z_Gauss + c₂g² + O(g⁴) as g → 0. The O(g⁴) constant is not yet explicit (OFFEN).

## 3. Feshbach–Schur filter on the physical KS Hamiltonian (BEWIESEN for the stated system)
**System.** SU(2), 2+1D, spatial torus L=1, Gauss law imposed exactly:

    H = (g²/2)(C₁+C₂) + g⁻² W,   W = 2 − tr U_p = 4 − t₁² − t₂² − t₃² + t₁t₂t₃ ≥ 0   (Fricke)

**Partition and basis.**
- Exact Casimir partition: P_n = {j₁, j₂ ≤ n/2}.
- Basis Φ_{abc} = χ_a(t₁)χ_b(t₂)χ_c(t₃) with a+c ≤ n, b+c ≤ n.
- Haar Gram: G = Σ_k [k ∈ a⊗a′][k ∈ b⊗b′][k ∈ c⊗c′]/(k+1), exactly.
- The kinetic term uses the Casimir differential operator in (t₁, t₂, t₃).
- Checks:
  - the generalized spectrum of (K, G) is exactly j₁(j₁+1) + j₂(j₂+1);
  - |K − Kᵀ| ≤ 7e−15;
  - the Z₂×Z₂ electric-flux sectors are respected.

**Certificate (no gap assumption).**
- Because V ≥ 0, D = QHQ ≥ d := (g²/2)(n+1)(n+3)/4.
- For E < d, Haynsworth inertia applied to H − E gives

      #{spec H < E} = #neg(H_eff(E) − E) ≤ #neg(A − E − BB*/(d−E)),
      BB* = g⁻⁴(PW²P − PWPWP),   PWPWP ≥ WY + YᵀW − YᵀGY  for all Y.

- The map E ↦ −B(D−E)⁻¹B* is monotonically decreasing and concave below inf spec D.
- The negative counts are certified by interval congruence plus interval Cholesky (IEEE with outward rounding, no libm).
- Upper bounds come from interval Rayleigh quotients.

**Results** (n=10, `solver/ym_feshbach_cert`; certified):

| g² | λ₀ ∈ | gap Δ ≥ (flux sector) | glueball gap (zero flux) ≥ | U(1), L=1 |
|---|---|---|---|---|
| 0.5 | [1.018942, 1.018944] | 0.020220 | 0.442007 | 0.25 |
| 0.6 | [1.023772, 1.023772] | 0.036859 | 0.473522 | 0.30 |
| 0.75 | [1.009057, 1.009057] | 0.069293 | 0.548930 | 0.375 |
| 1 | [0.951356, 0.951356] | 0.140564 | 0.729783 | 0.5 |
| 1.5 | [0.796769, 0.796769] | 0.331181 | 1.206742 | 0.75 |
| 2 | [0.657821, 0.657821] | 0.546406 | 1.735675 | 1 |
| 3 | [0.471470, 0.471470] | 0.972613 | 2.799166 | 1.5 |
| 6 | [0.246357, 0.246357] | 2.168475 | 5.891617 | 3 |

**Reading.**
- (a) Bound by bound, the ground state is in the zero-flux sector, so the physical gap is certifiably positive for each listed g².
- (b) The lowest excitation is the Z₂ electric-flux state.
  - Its energy falls roughly like e^{−2/g²} between g² = 1 and 0.5; ln Δ has slope about 1.8–2.1 in 1/g². This trend is not certified.
  - It is consistent with the tunnelling mechanism that lifts the center-sector degeneracy in small volume (ZITAT, abstracts only: Koller–van Baal NPB 273 (1986) 387; van Baal–Koller Ann. Phys. 174 (1987) 299).
- (c) In the zero-flux sector the gap is far larger than the U(1) value g²/2. At g² = 0.5 it is ≥ 0.442 vs 0.25.
  - This is the nonabelian potential lifting the toron directions. In U(1) at L=1 the potential vanishes identically.
- (d) Limits of the method: cond(G) grows to about 1e12 at n=10, and at n=12 the f64 interval certificate fails.
  - An orthonormal spin-network basis or double-double intervals would remove this and allow smaller g².

## 4. Local RG remainder ‖R_{k+1}‖_loc ≤ α‖R_k‖_loc + Cg_k⁴ + C′e^{−c/g_k²}
- Single open block:
  - the g² coefficient is exact (§2);
  - the g⁴ remainder exists qualitatively (Laplace);
  - the large-field part is bounded by C′e^{−c/g²} with the supplied C′ and c. This is BEDINGT on those constants: the derivation was not re-checked. It is non-vacuous only for β ≥ 6280 (T121).
- Interacting blocks: OFFEN. The required inequality is the core of Bałaban's small-field/large-field programme (ZITAT: Bałaban CMP 1985–89; exposition Dimock arXiv:1108.1335, 1212.5562).
- Concrete next computation:
  - (1) Explicit C for the single block: Taylor remainder of S₅, S₆ and log J₄ on the small-field domain, plus Gaussian moments with the exact M.
  - (2) The background version Δ_B for two adjacent blocks sharing a face, so that the mixed (inter-block) part of c₂ can be computed exactly.

## 5. Status
| item | status |
|---|---|
| 17×17 Δ, M, reference values | BEWIESEN (exact) |
| c₂(SU2) = 2407/3072, tree invariance, nonabelian invariant −3373/3072 | BEWIESEN (exact computation) |
| explicit O(g⁴) constant C for the single block | OFFEN |
| boundary holonomies / interacting blocks | OFFEN |
| Feshbach–Schur certificate, KS SU(2) 2+1D L=1, g² ∈ [0.5, 6] | BEWIESEN (interval-certified) |
| exponential flux-gap law | numerical trend, ZITAT for mechanism |
| volume-independent gap | OFFEN |
