# YM-T054 — Recombination energy matrix: Mandelstam gradient identity, exact K/G quotient, totality, G4 analysis

Date: 2026-12-03. Labels: BEWIESEN, OFFEN, ZITAT, heuristic. Numerics: only a floating-point check of the two
identities on 300 random SU(2) samples (max errors 1e-16 and 8e-11), not used as proof.
Source: owner plan (2026-12-03): real quantum transport on the graph algebra, energy of recomposition via the
Mandelstam identity, target K ⪰ m_G G. Checked by Claude. Adversarial referee: pending.
Direction control: the K/G criterion on a total family is an equivalent reformulation of the gap (G8: legitimate only
if the entries are estimated independently). §4 is a G4 finding that locates where any SU(2)/U(1) difference must sit.

Conventions: W(C) = ½Tr U_C; generators X_a = iσ_a/2, orthonormal for ⟨X, Y⟩ = −2Tr XY; Casimir j(j+1).
KS Hamiltonian and ground-state transform as in T050 §1.

## 1. The two recombination identities (BEWIESEN; owner)

- **Mandelstam:** 2W(A)W(B) = W(AB) + W(AB⁻¹) for A, B ∈ SU(2).
- **Gradient identity:** let simple loops A, B traverse edge e with the same orientation, holonomies based at e:
  M = U_eP, N = U_eQ. With M = m₀ + i m·σ, the derivative along X_a is ∂_aW(A) = −m_a/2, so
  ∇_eW(A)·∇_eW(B) = (m·n)/4 = [W(AB⁻¹) − W(AB)]/8,
  since W(MN⁻¹) = m₀n₀ + m·n and W(MN) = m₀n₀ − m·n.
- Checks: A = B gives (1 − m₀²)/4 = |∇W|² ≥ 0. Opposite orientation swaps AB ↔ AB⁻¹ (sign flip). Several shared
  edges: sum over e, each with its own base point and recombined loops.

## 2. Exact energy quotient (BEWIESEN)

For F = Σ_i c_i(W_i − ⟨W_i⟩_ν), W_i = W(C_i), C_i simple, ν = Ω²dU the KS vacuum slice measure:
  ⟨FΩ, (H − E₀)FΩ⟩ / ‖FΩ‖² = c†Kc / c†Gc,
with G_ij = Cov_ν(W_i, W_j) and
  K_ij = (g²/2a) Σ_{e ∈ C_i ∩ C_j} ⟨W(C_i ⊖_e C_j) − W(C_i ⊕_e C_j)⟩_ν / 8, where ⊖_e is the recombined loop with e
  cancelled and ⊕_e the one with e doubled (same orientation: C_iC_j⁻¹ resp. C_iC_j; opposite: swapped). [corrected, §7]
- Proof: ground-state transform (T050 §1) gives ⟨FΩ,(H−E₀)FΩ⟩ = (g²/2a)∫Σ_e|∇_eF|²dν for gauge-invariant F;
  expand and insert §1. ∎
- **Structure:** K is a *contact* matrix (K_ij = 0 unless C_i, C_j share an edge) and linear in single-loop
  expectations of the recombined loops. G is a *long-range* connected two-loop correlation. The criterion K ⪰ mG
  says the local recombination energy dominates the global covariance.

## 3. What K ⪰ mG proves (BEWIESEN; direction)

- On a finite family, min c†Kc/c†Gc ≥ Δ_phys. A bound K ⪰ mG on one family gives **no** lower bound on the gap (same
  direction as T052 §2.3).
- Single Wilson loops are not total: products of disjoint loops are not in their span. The multi-loop functions
  Π_k W(C_k) generate an algebra that contains constants and separates gauge orbits (SU(2) trace separation, ZITAT
  Giles 1981), so by Stone–Weierstrass it is dense in the gauge-invariant L²(ν) (finite volume).
- Hence: **K ⪰ mG for every finite family of multi-loop functions ⇔ Δ_phys ≥ m** (finite volume). For products the
  gradient produces 3- and 4-loop terms, reducible by Mandelstam wherever loops meet.
- Euclidean check (owner's step): for the Wilson transfer matrix T̂ (reflection positive), the same quotient reads
  K^W_ij = Cov(W_i(0), W_j(0)) − Cov(W_i(0), W_j(a)), so K^W ⪰ mG ⇔ G(a) ⪯ (1−m)G: the slab contraction of T041/T044.

## 4. G4: the identities do not distinguish SU(2) from U(1) (BEWIESEN)

- **Cartan restriction:** on U = diag(e^{iθ/2}, e^{−iθ/2}), W = cos(θ/2) and both identities become
  2cos(α)cos(β) = cos(α+β) + cos(α−β) and ¼sin(θ_A/2)sin(θ_B/2) = [cos((θ_A−θ_B)/2) − cos((θ_A+θ_B)/2)]/8.
  The opposite sign of the two recombined loops is therefore **not** non-abelian; U(1) has it too.
- **Linearised theory (exact):** with Gaussian fluxes φ_i^a, covariance C_ij δ^{ab}, and F = Σc_i(|φ_i|² − ⟨·⟩):
  SU(2): Dirichlet form 12 c^T(Γ∘C)c, variance 6 c^T(C∘C)c; U(1) (θ_i): 4 c^T(Γ∘C)c and 2 c^T(C∘C)c.
  Both give E_lin(F) = (g²/2a)·2·c^T(Γ∘C)c / c^T(C∘C)c (Γ = loop Gram matrix of T052 §6, ∘ = Hadamard product).
  **The colour factor cancels exactly.**
- Consequence: any dynamical difference between SU(2) and U(1) in K/G must come from the **non-Gaussian** part of ν,
  i.e. from the self-interaction (in SU(2): off-parallel fluxes, m × n ≠ 0, which do not exist for U(1)).
- G4 control is restricted to the 4D U(1) Coulomb phase (weak coupling); at strong coupling compact U(1) is gapped too.

## 5. Scaling (G5) and tools

- At every finite order of weak-coupling perturbation theory the composites stay gapless (the gap ~ e^{−1/(2b₀g²)} is
  invisible order by order). The entries of K and G must be estimated **non-perturbatively**.
- Natural tool: lattice master loop equations (Makeenko–Migdal type), which express ⟨W⟩ of a loop through
  splittings (AB, AB⁻¹) and plaquette deformations — the owner's recombination rule as dynamics. ZITAT Chatterjee,
  CMP 366 (2019); Jafarov (SU(N)); Cao–Park–Sheffield (2023, random surfaces). Caveats: they are proved for the
  Euclidean Wilson measure (fits §3 K^W, not ν_KS) and controlled at strong coupling only, where U(1) is also gapped
  (Osterwalder–Seiler 1978) — the G4-blind regime.

## 6. Status

| item | label |
|---|---|
| Mandelstam 2W(A)W(B) = W(AB) + W(AB⁻¹) | BEWIESEN |
| ∇_eW(A)·∇_eW(B) = [W(AB⁻¹) − W(AB)]/8 | BEWIESEN |
| E(F) = c†Kc/c†Gc; K contact, G long-range | BEWIESEN |
| K ⪰ mG on all finite multi-loop families (incl. non-simple loops) ⇔ Δ_phys ≥ m (finite volume) | BEWIESEN after §7 repair (form core) |
| Euclidean form K^W = G(0) − G(a) | BEWIESEN |
| identities identical on the Cartan subgroup (opposite sign also in U(1)) | BEWIESEN |
| linearised K/G identical for SU(2) and U(1) (colour factor cancels) | BEWIESEN |
| difference must come from beyond the quadratic approximation of (ν, W, ∇) | BEWIESEN (corrected, §7; "non-Gaussian ν only" WRONG) |
| K ⪰ mG uniformly in a, L for SU(2) | OFFEN (= OBL-SUPERPOS / gap) |

## 7. Referee corrections (adversarial referee, 2026-12-03; accepted)

- **K_ij sign (WRONG, fixed in §2).** The orientation sign was applied twice. Correct: per shared edge,
  ⟨W(e cancelled) − W(e doubled)⟩/8, independent of orientation bookkeeping.
- **Totality (GAP, repaired).** The ⇒ direction needs density in the form domain, not only in L². Repair: Ω is
  continuous and strictly positive on a compact space, so ν is comparable to Haar; gauge-invariant Peter–Weyl
  polynomials form a form core, and by invariant theory (Procesi) they are spanned by products of traces of closed
  loops, **including non-simple loops**. The gradient formula of §1 must then be applied with multiplicities (an edge
  traversed twice contributes coherent terms). Giles 1981 is a continuum result; the lattice statement is standard
  invariant theory.
- **Euclidean form.** m in K^W ⪰ mG is dimensionless, m = 1 − e^{−aΔ_W} ≈ aΔ_W, and the measure is the Wilson vacuum,
  not ν_KS.
- **§4 consequence (WRONG as stated, corrected).** The SU(2)/U(1) difference can come from beyond the quadratic
  approximation of the whole triple (ν, W, ∇): non-quadratic terms of W, the non-commuting group vector fields
  (m × n is a property of observables and gradients, not of ν), and Haar Jacobian/compactness. Compact U(1) also has
  non-Gaussian ν. The colour-factor cancellation holds for the singlet-quadratic family with covariance δ^{ab}.
- **Labels.** "G long-range" is descriptive; "gapless at every finite order" is heuristic.
- **Citations.** Chatterjee CMP 366 (2019) 203–268 treats SO(N) at large N; Jafarov extends to SU(N). Master loop
  equations hold at every β; only their solution is controlled at strong coupling. Osterwalder–Seiler (Ann. Phys. 110,
  1978) covers every compact group, U(1) included.
