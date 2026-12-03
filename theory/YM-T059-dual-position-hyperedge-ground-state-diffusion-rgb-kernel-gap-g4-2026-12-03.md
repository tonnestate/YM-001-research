# YM-T059 — Dual-position hyperedge: one operator for diffusion and unitary evolution; RGB kernel gap; transfer limits

Date: 2026-12-03. Labels: BEWIESEN, ZITAT, analogy, heuristic. Numerics: the RGB spectrum was also enumerated
(9 characters), not used as proof.
Source: owner message (2026-12-03): Poincaré structure in PNP V26 (Ramanujan graphs), PNP Prop. 9.11 (exact
recursive contraction), V26 §6.4 (Hadamard binary ↔ phase), RGB kernel Laplacian, dual-position hyperedge.
PNP-001 is read-only and stopped; it was only read. Prop. 9.11 was located (V12/V14 manuscripts, line 800); the
V26 Ramanujan inequality was not located by Claude's search and is taken as owner-cited.
Direction control: no tree node is closed. §2 shows that the owner's "one operator, two evolutions" is already exact
for Yang–Mills (T050 §1), so no surrogate operator is needed. §1/§3 fix the scope of the PNP results (G4/G6).

## 1. RGB kernel gap (BEWIESEN; owner)

T = {(r,g,b) ∈ F₃³ : r+g+b = 0} ≅ Z₃², with shifts T₁ = (+1, 0, −1), T₂ = (0, +1, −1).
L_T = Σ_i (I − (T_i + T_i†)/2) is diagonal in the characters χ_k, k ∈ Z₃², with eigenvalue
Σ_i (1 − cos(2πk_i/3)) ∈ {0, 3/2, 3} (multiplicities 1, 4, 4). Hence Δ_T = 3/2.
- Scope: L_T is the Laplacian of an abelian Cayley graph. For n independent copies the gap stays 3/2
  (tensorisation) — the same mechanism as product Haar in T056 §4.1: **no interaction, abelian**, hence G4-blind and
  not a Yang–Mills statement (as the owner states). PNP colours, 0x16 and GF(3) are not identified with gauge
  variables.

## 2. One operator, two evolutions — exact for Yang–Mills (BEWIESEN, from T050 §1)

The ground-state transform U: f ↦ fΩ maps L²(ν) onto the physical Hilbert space, and
Ω⁻¹(H − E₀)Ω = (g²/2a)·L_ν, L_ν = −Δ − ∇log ν·∇ (ν-weighted Laplacian on G^E).
- e^{−t(g²/2a)L_ν} is a reversible diffusion (Langevin dynamics) on configuration space with stationary law ν;
  e^{−itH} is the unitary evolution. Both have the same spectrum; the Poincaré constant of ν equals 1/gap
  (T056 §2). So the owner's intended unification holds **for the actual KS operator**; the RGB Laplacian is not needed
  as a substitute.
- **Vacuum coherence (BEWIESEN).** Ω > 0 is real (Perron–Frobenius), so ρ_vac(x,y) = √ν(x)√ν(y): the vacuum's quantum
  position is fully determined by its classical distribution ν.
- **Phases add no soft directions (BEWIESEN).** H is real, so K and G are real symmetric on real F; for
  F = F₁ + iF₂, E(F) = E(F₁) + E(F₂) and I(F) = I(F₁) + I(F₂). Relative phases/coherence cannot lower the Rayleigh
  quotient below its real minimum; the gap problem is a real problem.

## 3. Graph Poincaré of space vs Poincaré of configuration space (G4/G6)

- PNP V26 (owner-cited): ⟨z, L_G z⟩ ≥ (4 − 2√3)‖z‖² on z ⊥ 1 for 4-regular Ramanujan graphs (λ₂ ≤ 2√(d−1); ZITAT
  Lubotzky–Phillips–Sarnak, Morgenstern for q = 3). Correct as a discrete Poincaré inequality on the graph.
- It does not transfer as a mechanism: Maxwell and Yang–Mills live on the same spatial lattice ℤ³, which is not an
  expander (graph gap ~ 1/L²). Spatial expansion therefore cannot distinguish them (G4). The relevant Poincaré
  inequality is on configuration space G^E with the interacting measure ν (§2, T056), where the open part is (AT).
- Transfer statement (heuristic): the PNP spectral-expansion technique is a template for configuration-space
  arguments (e.g. canonical paths, T056 §3), not a result about Yang–Mills.

## 4. The dual-position hyperedge for Yang–Mills (BEWIESEN as construction; analogy to PNP)

For a link e: 𝔢 = (S_e, 𝒜_e, ℋ_e, X_e, H_e, 𝒯_e) with
- S_e: the link and the plaquettes containing it; 𝒜_e = C(G); ℋ_e = L²(G);
- X_e: two conjugate positions — the holonomy U_e (magnetic position) and the representation labels (j, m, m′)
  (electric position), exchanged by the Peter–Weyl transform. This is the SU(2) analogue of the owner's
  Hadamard / Z₃-Fourier step (V26 §6.4);
- H_e: (g²/2a)·Casimir, diagonal in (j, m, m′), plus the plaquette terms, diagonal in U;
- 𝒯_e: the compiler Γ, Schur/Feshbach contraction and reconstruction R(z) (T058).
Gauge invariance is the Gauss law at vertices: intertwiners contract the (j, m) labels, which gives spin networks.
PNP Prop. 9.11 (exact recursive contraction over shared interfaces) corresponds structurally to intertwiner
contraction / Feshbach elimination over separators — analogy (G9), no identification.

## 5. Status

| item | label |
|---|---|
| RGB kernel spectrum {0, 3/2, 3}, Δ_T = 3/2; uniform for products | BEWIESEN (abelian, interaction-free, G4-blind) |
| Ω⁻¹(H−E₀)Ω = (g²/2a)L_ν: diffusion and unitary evolution share the spectrum | BEWIESEN (T050) |
| vacuum coherence determined by ν; phases add no soft directions | BEWIESEN |
| Ramanujan graph Poincaré (PNP V26) | ZITAT / owner-cited; not a YM mechanism (ℤ³ not an expander, G4) |
| dual-position hyperedge (U_e ↔ (j,m,m′) via Peter–Weyl) | BEWIESEN as construction |
| PNP Prop. 9.11 ↔ intertwiner / Feshbach contraction | analogy |

## 6. Referee corrections (adversarial referee, 2026-12-03; accepted)

Nothing WRONG. RGB spectrum, the ground-state formula (sign and normalisation), "phases add no soft directions"
(cross terms cancel for real H; (a₁+a₂)/(b₁+b₂) ≥ min aᵢ/bᵢ), the Ramanujan bound and Casimir/spin-network facts hold.
- **§1.** L_T is half the combinatorial D − A of C₃×C₃ (gap 3). The gap 3/2 for n copies holds for the summed
  Laplacian; with averaged normalisation it is 3/(2n).
- **§2 (GAP, corrected).** f ↦ fΩ maps L²(ν) onto all of L²(G^E); the physical space is the gauge-invariant subspace
  L²(ν)^G. On unrestricted L²(ν) the bottom of spec L_ν is min(physical gap, charged-sector energy) (as in T050 §6).
  The Poincaré statement is: Poincaré constant on L²(ν)^G = (2a/g²)/Δ_phys (T056 §8). The vacuum-coherence statement
  is true but trivial (any real positive pure state). Phase statement: fails with a θ-term or chemical potential.
- **§3.** No 4-regular LPS graph exists (p ≡ 1 mod 4 gives p+1 ≠ 4); Morgenstern (q = 3) or Marcus–Spielman–Srivastava
  are the sources. The photon gap on a torus is ~1/L (1/L² is the scalar graph gap). Scope: on other spatial complexes
  the question changes but stays G4-consistent — on H³ coexact 1-forms have bottom of spectrum 0 (Maxwell gapless),
  and on high-dimensional coboundary expanders Maxwell itself can be gapped; expansion does not separate YM from
  Maxwell.
- **§4 (wording).** For non-abelian SU(2) there is no Pontryagin dual group; (j, m, m′) diagonalise only Casimir and
  E_z^L, E_z^R, which do not commute with the other Eᵃ. "Conjugate position" and the exact Hadamard/Z₃-Fourier
  analogy hold only in the abelian case. At 6-valent vertices the intertwiner space has dimension > 1, so a basis
  choice is needed.
