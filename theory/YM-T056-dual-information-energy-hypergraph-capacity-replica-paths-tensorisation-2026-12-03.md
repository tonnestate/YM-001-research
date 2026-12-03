# YM-T056 — Dual information–energy hypergraph: capacity = Poincaré constant; replica paths; why uniformity needs localisation

Date: 2026-12-03. Labels: BEWIESEN, OFFEN, ZITAT, heuristic, analogy. No numerics.
Source: owner proposal (2026-12-03, "Dual Quantum Information-Energy Hypergraph", DQIEH), checked by Claude.
Adversarial referee: pending.
Direction control: §1–§2 are exact but equivalent reformulations (G8). §3–§5 analyse the owner's replica-path
interface and show where it meets the existing open core (§5: approximate tensorisation = the B4/B6 IR core).
No progress on the gap is claimed.

## 1. Joint storage (BEWIESEN)

For vacuum-centred gauge-invariant observables F_i (loop products, spin networks):
G_ij = ⟨F_i, F_j⟩_ν (information), K_ij = (g²/2a)Σ_e⟨∇_eF_i, ∇_eF_j⟩_ν (energy, T054 §2), I(c) = c†Gc, E(c) = c†Kc.
Both matrices live on the same node set; K is a contact matrix (non-zero only for observables sharing an edge,
T054), G is not. Spin networks span the same algebra as loop products (ZITAT Baez 1996), so they add no new
directions but a better-conditioned basis (orthogonal under Haar by Peter–Weyl).

## 2. Information capacity per energy (BEWIESEN, equivalence)

- 𝒞 = sup_{c: E(c)>0} I(c)/E(c) is the Poincaré constant of ν for the KS Dirichlet form restricted to the family:
  Var_ν F ≤ 𝒞·(g²/2a)∫|∇F|²dν. On a total family (form core: loop products incl. non-simple loops, T054 §7)
  𝒞 = 1/Δ_phys, so m_G ≥ 1/𝒞 is exact and sharp.
- The owner's inversion "how much information at a given energy budget" has a sharper exact form (min-max):
  N(E) := max dim{V : K < E·G on V∖{0}} (strict; §8) = number of eigenvalues of H − E₀ below E in the closed span. The gap is
  N(m) = 0 on Ω⊥. 𝒞 is only the first level of this counting function.
- G8: equivalent reformulation. Legitimate as an instrument if 𝒞 or N(E) is estimated independently.

## 3. Replica interface (BEWIESEN; standard path method)

- Var_ν F = ½ E_{ν⊗ν}|F(U) − F(V)|² (exact).
- For a piecewise smooth path γ^{UV} from U to V: F(V) − F(U) = ∫₀¹ Σ_e⟨∇_eF(γ_t), γ̇_{t,e}⟩dt.
- Cauchy–Schwarz over (e, t) gives the congestion bound
  𝒞 ≤ (2a/g²)·½·‖dΠ/dν‖_∞, Π = ∫∫∫₀¹ ℓ(γ^{UV})|γ̇_t^{UV}| δ_{γ_t^{UV}} dt dν(U)dν(V), ℓ = path length.
  This is the continuum form of canonical paths / multicommodity flows (ZITAT Diaconis–Stroock 1991; Sinclair 1992).
- Gauge compatibility: F is gauge-invariant, so paths may be taken in any gauge; only the projection onto the
  orbit space matters.

## 4. Two calibrations (G4, G5)

**4.1 Product Haar: simultaneous geodesic paths lose the volume (BEWIESEN as a statement about the bound).**
For ν = Haar^{⊗N} (strong-coupling caricature) take γ_t = U·exp(t log(U⁻¹V)) linkwise (bi-invariant geodesics).
- The law of γ_t is Haar for every t: (U, V) ↦ (gU, gV) preserves Haar⊗Haar and maps γ_t to gγ_t (left invariance,
  linkwise). So congestion has no density problem.
- But ℓ² = Σ_e d(U_e, V_e)² ~ N, so the bound gives only 𝒞 = O(N), while the true constant is 1/λ_Haar = O(1)
  (tensorisation). Uniform constants are lost by non-local paths (heuristic: true for every path family that moves
  all links at once and uses plain Cauchy–Schwarz).

**4.2 Gaussian / Maxwell: the exact interpolation (ZITAT).** For a Gaussian ν with covariance Σ, the rotation
γ_t = cos(πt/2)U + sin(πt/2)V keeps the law ν at every t, and the Ornstein–Uhlenbeck covariance identity gives
Var F ≤ E⟨∇F, Σ∇F⟩ (sharp; ZITAT Houdré–Pérez-Abreu 1995; Chatterjee 2009). For gauge-fixed Maxwell, λ_max(Σ) ~
g²/(a·k_min) → ∞ as L → ∞ (corrected §8), so 𝒞 = ∞: the interface fails for Maxwell, as it must (G4 OK). The gain comes from
Gaussian integration by parts, not from path length. SU(2) has no linear structure; ν-preserving interpolations still exist (Moser; corrected §8), congestion control is what is missing.

## 5. Uniformity needs localisation: the interface meets the open core (BEWIESEN implication; OFFEN premise)

- **Composition lemma (BEWIESEN, standard).** Suppose for collared blocks B (overlap multiplicity r):
  (AT) Var_ν F ≤ C_AT Σ_B E_ν Var_ν(F | F_{B^c})  (approximate tensorisation of ν), and
  (LP) E_ν Var_ν(F | F_{B^c}) ≤ C_loc (g²/2a)∫Σ_{e∈B}|∇_eF|²dν  (local Poincaré of the conditional block measure).
  Then 𝒞 ≤ r·C_AT·C_loc, i.e. m_G ≥ 1/(r C_AT C_loc).
- This is the owner's "common separator structure" made precise: the separators are the block boundaries, the
  information side is (AT), the energy side is (LP). It has exactly the T046 shape: (LP) is local/UV, (AT) carries
  the mass (IR).
- G4: (LP) holds for compact U(1) at fixed a (finite block, positive density); so (AT) must fail in the 4D Coulomb
  phase. G5: C_loc must be uniform in a at physical block size — an OBL-UV-type statement.
- (AT) is sufficient. Whether it is necessary for the gap is OFFEN (cf. T045: sharp cuts fail, collars are needed).

**OBL-ATENS (new, OFFEN).** Approximate tensorisation (AT) of the KS vacuum slice measure ν over collared blocks of
physical size, with C_AT uniform in a ≤ a₀ and L. Slice-measure analogue of OBL-ACYL-w (T045); carries the mass.

## 6. Soft modes and counter-witnesses in the same object (BEWIESEN, by §2)

The owner's "information preserved, energy vanishing" channels are exactly the c with K ≤ εG, i.e. the spectral
subspace below ε (N(ε) > 0). A constructive proof bounds N(ε) = 0; an adversarial search constructs such c. Both use
the same pair (G, K), so the hypergraph serves prover and refuter alike. The PNP blow-up/overlap correspondence stays
an analogy (G9); PNP colours, 0x16, GF(3) are not identified with gauge variables.

## 7. Status

| item | label |
|---|---|
| joint storage I(c) = c†Gc, E(c) = c†Kc | BEWIESEN |
| 𝒞 = Poincaré constant; 𝒞 = 1/Δ_phys on a total family | BEWIESEN (equivalence) |
| counting form N(E) via min-max | BEWIESEN |
| replica identity, path formula, congestion bound | BEWIESEN (standard; ZITAT) |
| geodesic interpolation preserves product Haar; non-local paths give only O(N) | BEWIESEN (bound) / heuristic (general) |
| Gaussian OU interpolation sharp; Maxwell 𝒞 = ∞ | ZITAT |
| (AT) + (LP) ⇒ m_G ≥ 1/(r C_AT C_loc) | BEWIESEN |
| OBL-ATENS uniform in a, L | OFFEN — carries the mass (block heat-bath Poincaré; not new in substance, §8) |
| (AT) necessary for the gap | OFFEN |

## 8. Referee corrections (adversarial referee, 2026-12-03; accepted)

Core lemma (§5 composition, factor r = max number of collared blocks containing an edge), §2 capacity, §3 congestion
constants and §4.1 (Haar invariance, cut locus of measure zero, dΠ/dν = N·E d² exactly) hold.
- **§1.** Spin networks are orthonormal under Haar, not under ν (and centring breaks it); cond(G) is bounded by the
  density ratio dν/dHaar, which grows with the volume. "Better-conditioned" is heuristic.
- **§2.** On a non-total family 1/𝒞_fam ≥ Δ is an *upper* bound on the gap. N(E) needs the strict inequality.
- **§4.1 nit.** The true product-Haar constant is (2a/g²)/λ_Haar.
- **§4.2.** The rotation path with Cauchy–Schwarz gives the Pisier–Maurey constant π²/8; the sharp
  Var F ≤ E⟨∇F,Σ∇F⟩ comes from the OU covariance identity (Houdré–Pérez-Abreu 1995) / Gaussian Poincaré, not from
  the path. Maxwell: per mode the variance is g²/(2a|k|), so λ_max(Σ) ~ g²/(a k_min) and 𝒞 ~ 1/k_min (photon
  dispersion); conclusion 𝒞 → ∞ unchanged.
- **§4.2 (G9, WRONG, corrected).** ν-preserving paths exist on SU(2)^E: Moser's theorem gives φ with φ_*Haar = ν,
  and images of Haar geodesics preserve ν. Missing is congestion control, not existence.
- **§5 G4 (GAP).** At fixed L both (AT) and (LP) hold trivially. The correct statement for the Coulomb phase is:
  "(AT) or (LP) uniformly in L fails". Uniform (LP) is unproved even for compact U(1) (Ω is non-local).
- **§5 C_loc (GAP).** Conditional block gaps of ν are not the small-box periodic theory (T050 §2.2, G6). "OBL-UV-type"
  is withdrawn; C_loc uniform in a, L is its own open premise.
- **OBL-ATENS positioning.** (AT) is the block heat-bath Poincaré inequality of ν, i.e. T041 (A) for the vacuum
  measure; "new" applies only to the slice/collared formulation. T050 §2.2 is corrected accordingly (its "conditional
  block gaps" are (LP); the collared OBL-ACYL-w analogue is (AT)). Relation to OBL-IR(Q_b): (AT) is spatial
  factorisation, OBL-IR temporal clustering of block observables; T046 + §5 together show both carry the mass, no
  implication between them is proved. If (AT) proves necessary, OBL-ATENS is another G8-equivalent of the gap.
- **§6.** Counter-witnesses may come from finite families; a proof of N(ε) = 0 needs a total family.
