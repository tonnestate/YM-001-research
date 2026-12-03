# YM-T053 — Mass-free transport, gauge-invariant recomposition, and quantum lifting of the abelian valley

Date: 2026-12-03. Labels: BEWIESEN, WIDERLEGT, OFFEN, ZITAT, EXTERN BEHAUPTET, heuristic. No numerics.
Source: owner hypothesis (2026-12-03): "mass need not sit in the transport of single channels but in the rules of their
non-abelian, gauge-invariant recomposition" (transport / reconstruction / mass as three levels; unitary vs Euclidean
transport; U_AU_B ≠ U_BU_A). Formalised and checked by Claude. Adversarial referee: pending (§7).
Direction control (G1/G2): §3 is a rigorous counter-witness against one concrete reading of the hypothesis (type 2).
§4–§5 identify the reading that survives and turn it into an obligation (OBL-VALLEY). No progress on q_G is claimed.

## 1. Unitary and Euclidean transport carry the same spectral information (BEWIESEN)

For self-adjoint H ≥ 0 with vacuum Ω and spectral measure μ_ψ of ψ ⊥ Ω:
⟨ψ, e^{−itH}ψ⟩ = ∫e^{−itλ}dμ_ψ(λ) and ⟨ψ, e^{−tH}ψ⟩ = ∫e^{−tλ}dμ_ψ(λ).
- Both determine μ_ψ uniquely (Fourier resp. Laplace transform of a finite measure). The gap is the statement
  μ_ψ([0, m)) = 0 for all ψ ⊥ Ω, so it is the same statement in either picture.
- Unitarity (norm conservation) is not lost information in the Euclidean picture; the Euclidean damping e^{−tm} is
  the same spectral fact read on the imaginary axis.
- Consequence: switching to real time gives no new *content*, but different *tools* (interference, propagation
  bounds, commutators). §2 and §5 use real-time tools.

## 2. A mass-free transport law exists: Lieb–Robinson bounds (ZITAT; scope caveat)

- Lieb–Robinson (ZITAT Lieb–Robinson 1972; Nachtergaele–Sims 2006; Hastings–Koma 2006): for bounded finite-range
  lattice interactions, ‖[τ_t(A), B]‖ ≤ C‖A‖‖B‖e^{−μ(d(A,B) − v|t|)}. The velocity v depends only on the interaction
  norm, **not on any spectral gap**. This is the exact analogue of the owner's a = g: transport is mass-independent.
- Hastings–Koma / Nachtergaele–Sims (ZITAT): Lieb–Robinson **plus** a gap Δ ⇒ exponential clustering with rate
  ~ Δ/v. The mass enters only through the spectral input, never through the transport law.
- Maxwell (G4) satisfies a propagation bound (finite speed) and has no gap. So **the transport law alone cannot
  produce the mass** — consistent with the owner's three-level separation.
- Scope caveat (G5): the KS electric term is unbounded and on-site; it can be handled in the interaction picture,
  but the magnetic interaction norm is ~1/(g²a). In physical units v_phys ~ 1/g² ~ log(1/a) → ∞. Lattice Lieb–Robinson
  bounds therefore degenerate in the continuum (heuristic; continuum causality is an OS/Wightman axiom, E1).

## 3. Gauge-invariant recomposition alone forces no threshold (BEWIESEN)

**Lemma 3.1 (no linear gauge-invariant observables, SU(2)).** Let F be a smooth function of finitely many links,
invariant under *global* gauge transformations U_e ↦ gU_eg⁻¹. Write U_e = exp(A_e), A_e ∈ su(2), around A = 0.
Then the linear part of F at A = 0 vanishes.
- Proof: the linear part is a linear functional on ⊕_e su(2) that is invariant under Ad(g) acting diagonally. Each
  summand is the adjoint representation, which is irreducible and nontrivial for su(2) (simple). By Schur there is no
  nonzero invariant functional. ∎
- U(1) (G4): Ad is trivial, so linear invariants exist (sin θ_p creates a single photon).
- Physical reading: every gauge-invariant SU(2) observable is, at weak field, **at least bilinear** in the
  fluctuation: it creates at least two quanta. This is exactly the owner's two-photon picture.

**Counter-witness 3.2 (linearised SU(2): composition gives invariant masses down to 0).** Linearise the KS
Hamiltonian at g → 0 (A ↦ gA): three Maxwell copies a = 1,2,3 with the abelian Gauss law ∇·E^a = 0, physical
states additionally invariant under residual global SU(2) (SO(3) on the colour index). The state
  ψ_k = Σ_a a†_{a,λ}(k)a†_{a,λ}(−k)Ω (one transverse polarisation λ, no sum needed)
is a colour singlet, satisfies every constraint, has total momentum 0 and energy (= invariant mass) 2|k|.
Infinite volume: |k| → 0. Finite volume L: 2|k| = 4π/L → 0.
- **WIDERLEGT (exactly this statement):** "the gauge-invariant (singlet) recomposition of massless channels by
  itself forces a minimal total energy."
- This is the owner's M = 2E remark made rigorous for the recomposition rule: the singlet rule gives a two-quantum
  continuum starting at 0, exactly as for two photons.
- **G9 status of the mechanism:** not refuted. What is refuted is recomposition *without interaction*. Any surviving
  version must use the non-linear terms of the actual Hamiltonian: the covariant Gauss law ∇·E + g[A, E] = 0 and the
  commutator part of the magnetic energy, g²Σ|[A_i, A_j]|².

## 4. Where non-commutativity enters the energy (BEWIESEN, identification)

- The group commutator U_AU_BU_A⁻¹U_B⁻¹ of two transports is a holonomy. At the infinitesimal level the plaquette
  field is F_ij = ∂_iA_j − ∂_jA_i + g[A_i, A_j], so H_B contains the quartic term (g²/2)Σ|[A_i, A_j]|² (continuum
  normalisation). For U(1) it vanishes identically.
- Its zero set is the **abelian valley**: configurations whose components commute, i.e. (up to gauge) Cartan-valued
  fields. On the valley the theory is U(1)-like (Maxwell), hence gapless at the classical level.
- So "order of transport matters" acts in the energy only through this term, and the term is blind exactly on the
  abelian valley. This links the hypothesis to B2 (Cartan disorder, dynamic version OFFEN, T042) and to OBL-NAUNC.

## 5. The surviving mechanism: quantum lifting of classically flat valleys (BEWIESEN model; ZITAT literature)

**Prop 5.1 (Simon mechanism, self-contained).** H = p_x² + p_y² + x²y² on L²(ℝ²) has purely discrete spectrum, hence
a positive gap above its ground state, although the potential vanishes on the axes (classically continuous spectrum).
- Proof: for fixed x, p_y² + x²y² ≥ |x| (harmonic-oscillator ground energy). Writing H as half plus half,
  H ≥ ½(p_x² + |x|) + ½(p_y² + |y|) = ½(p² + |x| + |y|) as quadratic forms. The right side has compact resolvent
  (confining potential), so H does too (min-max). ∎ ZITAT for the result: B. Simon, Ann. Phys. 146 (1983) 209–220.
- Reading in the owner's three levels: each channel alone (x or y) is free and massless; the threshold arises only
  from their **coupling through the product term**, via the zero-point energy of the transverse channel. The valley
  coordinate and the transverse oscillator are entangled (Born–Oppenheimer). Superposition, entanglement and
  non-commutative coupling act together; none alone suffices.
- **G4:** for U(1) the commutator term is absent, the Hamiltonian is free, the spectrum is continuous from 0.
- **G3 counter-hypothesis (ZITAT de Wit–Lüscher–Nicolai, Nucl. Phys. B320 (1989) 135):** in the supersymmetric
  matrix model the fermionic zero-point energy cancels the bosonic lifting and the spectrum is continuous. So the
  mechanism is a *balance* of zero-point energies, not automatic.
- **SU(2) matrix version (EXTERN BEHAUPTET; ZITAT Lüscher, Nucl. Phys. B219 (1983) 233 for the small-volume effective
  Hamiltonian):** the constant (zero-momentum) modes of SU(2) on a spatial torus give
  H₀ = −½Δ + ½Σ_{i<j}|[X_i, X_j]|² on gauge-invariant functions of X ∈ su(2)³, with discrete spectrum. Small-volume
  glueball masses scale like g(L)^{2/3}/L.

**Transfer obstructions (G5/G6, honest).**
- At fixed g the zero-mode gap g^{2/3}/L → 0 as L → ∞. A uniform gap needs the non-zero-momentum modes and the
  running coupling g(L) → large; this is the non-perturbative regime.
- **Warning (heuristic contradiction, not a refutation, G9):** around a constant chromomagnetic background on the
  abelian valley, the spin-1 transverse modes have a negative mode −gB (Nielsen–Olesen 1978; Savvidy 1977, ZITAT).
  In infinite volume the transverse zero-point energy is therefore not simply positive; naive Simon lifting fails at
  one loop and must be replaced by a non-perturbative statement.
- Scaling (G5/G8): a valid lifting bound must yield dimensional transmutation, a·m ~ e^{−1/(2b₀g²)}.

## 6. Obligation and status

**OBL-VALLEY (new, OFFEN).** Quantum lifting of the abelian valley for 4D SU(2) KS/Wilson, uniform in a and L: an
operator inequality H − E₀ ≥ W_eff on Ω⊥ in which the transverse (non-Cartan) zero-point energy supplies an
effective confining term on the abelian valley, with a threshold scaling as dimensional transmutation. It must fail
for U(1) (no transverse sector) and for the supersymmetric balance. It is a candidate independent energy source in
the sense of G8 (origin: zero-point energy of transverse channels created by the commutator term), linked to
OBL-SUPERPOS (Gram form with Ad-factors, T052 §6), OBL-NAUNC and B2.

| item | label |
|---|---|
| unitary and Euclidean transport carry the same spectral information | BEWIESEN |
| Lieb–Robinson: mass-free transport law; LR + gap ⇒ clustering; LR alone does not give a gap (Maxwell) | ZITAT |
| LR velocity degenerates in the continuum (v_phys ~ 1/g²) | heuristic |
| no linear global-gauge-invariant SU(2) observable (Schur) | BEWIESEN |
| singlet recomposition alone forces a threshold | WIDERLEGT (linearised SU(2), ψ_k with energy 2\|k\| → 0) |
| recomposition with the non-linear (commutator) terms forces a threshold | OFFEN (UNRESOLVED, G9) |
| p_x² + p_y² + x²y² has discrete spectrum (Simon lifting) | BEWIESEN |
| SU(2) zero-mode matrix Hamiltonian discrete; small-volume masses ~ g^{2/3}/L | EXTERN BEHAUPTET (Lüscher 1983) |
| SUSY cancels the lifting | ZITAT (de Wit–Lüscher–Nicolai 1989) |
| Nielsen–Olesen negative mode on the valley | ZITAT, warning only |
| OBL-VALLEY | OFFEN |

PNP quantum graph: not used; no identification of PNP colours, 0x16 or GF(3) with gauge variables.

## 7. Verification

Claude derived §1, Lemma 3.1, Counter-witness 3.2 and Prop 5.1 independently. Adversarial referee: pending.

## 8. Referee corrections (adversarial referee, 2026-12-03; accepted)

Lemma 3.1, Counter-witness 3.2 (scope correct), §1, §2 and the Simon proof hold. Corrections:
- **§4 (downgraded to heuristic).** The pointwise zero set of Σ|[A_i, A_j]|² (A_i(x) ∥ n(x)) is larger than the gauge
  orbit of Cartan fields; for varying n(x) the quadratic term keeps non-abelian ∂n content. "U(1)-like on the valley"
  is exact only for constant modes (Lüscher setting).
- **Prop 5.1.** A strictly positive gap also needs a simple ground state (Perron–Frobenius, positivity-improving
  semigroup). The interpretation "non-commutative coupling, entanglement … none alone suffices" is an **analogy**:
  x²y² is a commuting potential.
- **Lemma 3.1** holds at A = 0 only; around backgrounds not fixed by conjugation (torons) linear invariants exist.
  "At least two quanta" is a heuristic reading.
- **U(1) controls.** "Free, continuous from 0" holds for non-compact / continuum U(1) only. Compact lattice U(1) is
  gapped at strong coupling in 4D and at all couplings in 3D (Polyakov; Göpfert–Mack). G4 statements are restricted to
  the 4D Coulomb phase (weak coupling).
- **Nielsen–Olesen:** the unstable mode has ω² = −gB (tachyonic), not energy −gB.
- **Label upgrade:** discreteness of the SU(2) zero-mode Hamiltonian is a Simon-type theorem (likely in Simon 1983;
  not checked) — EXTERN BEHAUPTET kept until checked.
- **OBL-VALLEY (reformulation needed).** With W_eff undefined it nearly restates the gap; "uniform" must mean physical
  units; the valley needs a lattice definition beyond constant fields. Status: OFFEN, formulation incomplete
  (INCOMPLETE_METHOD).
