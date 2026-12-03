# YM-T074 — Haar adjoint compression kills the magnetic term (artificial gap, vacuum loss); Z₂ representation parity = cycle space, flux sectors

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, OFFEN, ZITAT. No numerics.
Source: owner audit continuation (2026-12-03), checked by Claude. Adversarial referee: §6.
Direction control: type-(2) statements about a concrete (faulty) reduction route: "compress SU(2) to its adjoint layer,
then bound the gap". No YM-001 result uses this compression (checked: T060 is a Feshbach-type j-elimination keeping
the magnetic back-reaction; T066–T073 work on L²(SU(2)^E, ν)).

H = κΣ_eC_e + γΣ_p(1 − W_p), κ = g²/2a, γ = 2/(g²a), W_p = ½tr U_p. (Pψ)(U) = 2^{−|E|}Σ_{σ∈{±1}^E}ψ(σU)
(Haar-orthogonal projection onto flip-invariant functions = functions on SO(3)^E = integer spins on every link).

## 1. Compression (BEWIESEN; owner)

- W_p(σU) = (Π_{e∈p}σ_e)W_p(U) (four distinct links). For φ, ψ ∈ Ran P, Haar invariance under U ↦ σU and averaging over
  σ give ⟨φ, W_pψ⟩ = 0: **PW_pP = 0**. C_e commutes with flips (left multiplication by a central element).
- PHP = κΣC_e + γ|P_lat| on Ran P: the strong-coupling (pure electric) Hamiltonian on integer-spin networks.
- Gap of the compression: gauge-invariant integer-spin states need a closed j = 1 network; the minimum is a shortest
  loop, energy κ·ℓ_min·2 = g²ℓ_min/a. ℓ_min = 4 on cubic lattices with periodic side ≥ 4 (side 3: winding loops of
  length 3). **Δ_proj = g²ℓ_min/a**, which diverges in physical units along β(a). Correct for the compressed operator;
  an artificial gap for SU(2) YM.
- Caveat (Claude): this kills the *fundamental* Wilson term. The SO(3) lattice theory with an adjoint plaquette term
  χ₁(U_p) lives on Ran P with a non-trivial magnetic term; the statement is about compressing the SU(2) Wilson H, not
  about adjoint theories as such.

## 2. Vacuum loss under the compression (BEWIESEN, given T067 §4 step 3)

- E_ν[1 − W_p] ≤ Cg² (T067 §4, T071 §5) gives ν(W_p ≤ 0) ≤ Cg². For M edge-disjoint plaquettes and A = {≥ 75 % have
  W_p > 0}: ν(A^c) ≤ 4Cg² (Markov on the count, no independence).
- For flip-invariant φ, |φ|²dU is flip-invariant; edge-disjoint plaquettes have independent, uniform sign patterns under
  flips, so ∫_A|φ|²dU ≤ e^{−M/8} (Hoeffding).
- Cauchy–Schwarz on A and A^c: |⟨φ,Ω⟩| ≤ e^{−M/16} + 2√C g, so **‖PΩ‖ ≤ 2√C g + e^{−M/16} → 0** at weak coupling and
  large M. (Haar projection; the ν-conditional expectation of T073 §2 is a different operation.)
- Reading (Claude): Ω is invariant under B¹ (gauge) and Z¹ (exact symmetry, Perron–Frobenius), so P effectively averages
  over vortex patterns B²; ‖PΩ‖ → 0 says the weak-coupling vacuum suppresses thin vortices.

## 3. Representation parity = cycle space (BEWIESEN; owner) — Fourier dual of T073 §8

- b_e = 2j_e mod 2. Gauss law: an invariant at v exists only if Σ_{e∼v}2j_e is even, so b ∈ ker ∂₁ (F₂ cycle space),
  dim = |E| − |V| + 1 (connected). Every cycle is realised by a j = ½ loop network. Periodic N³ lattice: 2^{2N³+1}
  parity classes; the compression keeps only b = 0.
- W_p shifts each j_e on p by ±½: b ↦ b ⊕ ∂p. The class [b] ∈ H₁(Λ;F₂) = ker ∂₁/im ∂₂ is conserved; on T³,
  H₁ ≅ F₂³: eight sectors not connected by H (electric centre flux, 1-form symmetry; ZITAT Gaiotto–Kapustin–Seiberg–
  Willett 2014; T040).
- **Duality (Claude).** Characters of the flip group C¹ = {±1}^E are labelled by b ∈ C₁ (ψ(σU) = Πσ_e^{b_e}ψ(U)).
  Gauge invariance under B¹ ⇔ b ∈ ker ∂₁ (= Gauss law parity). The exact symmetry Z¹/B¹ of H (T073 §8) acts by the
  character [b] ∈ H₁. So T073's configuration-side "hidden data dz ⊕ H¹" and this representation-side "parity cycle
  space mod boundaries" are Fourier-dual descriptions of the same Z₂ layer. Ω lies in [b] = 0.

## 4. Audit rule proposed (Claude; for owner decision)

**G-artificial-gap check:** every claimed gap mechanism must state the operator it bounds and show it is H itself (or
an exact Feshbach/Schur reduction of H), not a compression PHP with P ≠ I. Test case: the compression of §1 must fail
the check.

## 5. Status

| item | label |
|---|---|
| PW_pP = 0, PHP = electric H on integer spins | BEWIESEN |
| compressed gap g²ℓ_min/a (artificial) | BEWIESEN |
| ‖PΩ‖ ≤ 2√C g + e^{−M/16} | BEWIESEN (given T067 §4) |
| parity b ∈ cycle space, magnetic XOR by ∂p, H₁ sectors conserved | BEWIESEN |
| duality with T073 §8 | BEWIESEN |
| low-energy states in odd parity / non-trivial flux sectors | OFFEN (OBL-Z2GAP, F1) |
| YM-001 results affected | none (no file uses PHP) |

Verification: Claude re-derived §1–§3, added the SO(3)-action caveat, the side-3 exception and the duality. Referee: §6.

## 6. Referee corrections (adversarial referee, 2026-12-03)

Nothing WRONG; wording fixes:
- **§1.** The gap is that of PHP on Ran P ∩ gauge-invariant (a single j = 1 link costs 2κ off the gauge-invariant part).
  Minimality: a single non-zero spin at a vertex admits no invariant, so the support has minimum degree ≥ 2 and
  |supp| ≥ girth; j ≥ 2 costs 6κ > 2κ. ℓ_min = 4 for side ≥ 4 and open boxes, 3 for side 3; side ≤ 2 excluded (double
  edges/self-loops). χ₁(U_p) = 4W_p² − 1 is flip-invariant (SO(3) caveat OK).
- **§2.** C is T067 §4 step 3's C′, volume-independent (T067 §7). M explicit: e.g. xy-plaquettes at even (x,y) are
  edge-disjoint, M = N³/4 for even N. Uniform signs: one private edge per plaquette maps s ↦ τ·s for every τ.
  Ω(σU) = Ω(U) for σ ∈ Z¹ by uniqueness and positivity of the ground state.
- **§3.** Write ∂₂p. Duality as Pontryagin duality of filtrations: Z₁ = (C¹/B¹)^, B₁ = im ∂₂ = (C¹/Z¹)^ ≅ (B²)^,
  H₁ = Z₁/B₁ = (Z¹/B¹)^; T073's "dz ⊕ H¹" is an extension 0 → H¹ → C¹/B¹ → B² → 0, split only non-canonically.
  Sharper: Ω is supported on b ∈ B₁, with vanishing weight on b = 0 itself (restatement of ‖PΩ‖ → 0).
- **§4 rule, reworded:** a spectral bound on QHQ or Qe^{−tH}Q proves a gap of H only together with a bound on the
  complement (exact Feshbach/Schur, or an explicit Q^⊥ estimate). Check (Claude): T046 §1 passes — its (UV) hypothesis
  ‖(I−Q)ψ‖² ≤ K·E is exactly the complement bound. T033's compressed slab-word algebra to be checked before adoption.
