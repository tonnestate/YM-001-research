# YM-T007 — Theorem-level literature register for the open obligations (2026-12-02)

Scheme (owner): obligation -> existing theorem -> hypothesis check -> remaining gap.
Tags: ZITAT (closed by a cited theorem whose hypotheses were checked), BEDINGT (closed under a hypothesis that is itself
an obligation), UEBERGANG (genuine gap), EXTERN BEHAUPTET (claim not peer reviewed or not read at theorem level).
Verification depth is stated per row. "Read" = statement read in the source; "abstract" = abstract/listing only.

## 1. Sources checked today

| Source | What was checked | Depth | Status |
|---|---|---|---|
| Shen, arXiv 2611.39042 (TeX in scratchpad) | Remark item 4: "not clear yet if the method can be used ... with β12, β23 arbitrary and only β13 small in 3D"; method = "replica and switching", citing GHS70, Percus75, Aizenman82, van den Berg–Maes94, Duminil-Copin18, Forsström22, Adhikari–Cao25 | read | confirmed verbatim |
| van den Berg–Maes, Ann. Probab. 22 (1994) 749–763, disagreement percolation | cited by Shen as the replica-switching source | bibliographic | ZITAT for the method, not read |
| Orland, hep-th/0607013 (2006), hep-th/0610262, Phys. Rev. D 75 (2007) 101702(R) | axial gauge: H = H0 + e'^2 H1, H0 = decoupled (1+1)D principal chiral models, H1 non-local coupling of charge densities; string tension at small e' from form factors | abstract | physics (form-factor perturbation theory), not rigorous |
| Cortés Cubero, arXiv 1405.7639 (Phys. Rev. D), thesis 1409.8341 | SU(N) extension of Orland via form-factor perturbation theory | abstract | physics, not rigorous |
| Hollowood, hep-th/9402084 (1994) | exact PCM mass gaps for classical algebras via TBA vs perturbation theory | abstract | physics; mass-gap ratio m/Λ, not a gap-existence proof |
| Balog–Naik–Niedermayer–Weisz (1992) | not found in today's search | — | unverified |
| Bhattacharjee–Bhattacharya–Lockwood–Romanov, "One cube" (Zenodo records 23933856 ff., GitHub anaxia-research/4Y-M, "Hexagon preprint 2610.00341") | README: strong-coupling lattice gap proved for SU(2) up to β_W ≈ 0.345–0.361 (versions differ); continuum step conditional on an orbit/cube bound "(A)", stated by the authors as open; Lean certifies finite arithmetic only | README read (untrusted copy in scratchpad) | EXTERN BEHAUPTET; not peer reviewed; several versions with differing constants |
| Aru–Garban–Sepúlveda (2025) | not found | — | unverified; do not cite |

## 2. Register

| Obligation | Candidate theorem | Hypothesis check | Tag | Remaining gap |
|---|---|---|---|---|
| Reflection positivity, transfer operator T >= 0 | Osterwalder–Seiler 1978; YM-T001 Thm 2.2 | standard (Wilson / heat-kernel weights, non-negative character coefficients) | ZITAT + internal proof | none |
| OBL-1 at strong coupling (all L, β < β0) | Osterwalder–Seiler 1978 (cluster expansion); YM-T004 Cor 3.3 | β0 small, group-agnostic | ZITAT (OS) | none in that range; OBL-1 asks for every β |
| OBL-1, every β | none | — | UEBERGANG | the Millennium core (strong -> weak coupling); the One-cube project reduces it to its own condition (A), which it states as open; that reduction is EXTERN BEHAUPTET |
| OBL-Omega (uniform physical gap along a continuum trajectory) | One-cube reduction (EXTERN BEHAUPTET) | hypothesis = uniform cube estimate along the tuning, i.e. the open part | BEDINGT on an unproved hypothesis | entire content remains open |
| YM-T004 Lemma 2.1 (replica cut) | van den Berg–Maes 1994 disagreement percolation; replica switching as in Shen | ours: two copies, Doeblin minorisation, exchange outside the cluster of slice 0 | method ZITAT; the application to the transfer operator with time blocks is internal | relabel as known technique, not new method |
| Owner's ∧²-identity ||∧²T|| = λ0λ1 | spectral theorem (T compact, T >= 0) | T >= 0 holds (YM-T001 Thm 2.2) | BEWIESEN (elementary) | equivalent form, see §3 |
| OBL-9a (equal couplings, β13 small) | Shen Thm (β12 arbitrary, β13, β23 small) | covers only β23 small (γ3 large); not the regime γ3 moderate | partial ZITAT (corner) | YM-T004 Cor 3.3 covers all γ3 relative to γ; β^2/m0 form OFFEN |
| OBL-9c / OBL-9d (γ1 -> 0 uniform, β13 small) | none rigorous. Shen Remark 4 names exactly this regime as open. Orland / Cortés Cubero treat it by form-factor perturbation theory | their H1 expansion is formal; hypotheses of a stability theorem not established | UEBERGANG | 0 < γ1 <~ |β| (YM-T006 §4) |
| Uniform stability under local perturbations (Yarotsky 2006; Bravyi–Hastings–Michalakis 2010 with local topological order) | requires a gap for H0 and local finite-dimensional structure (BHM: frustration-free + LTQO) | our local spaces are infinite-dimensional; K_1 is not a local perturbation | BEDINGT (YM-T003 Thm 2.1, Hamiltonian only) | the LTQO-type hypothesis is the analogue of OBL-9e; no theorem covers the transfer operator |
| OBL-9e (quasi-locality of disorder operators) | no rigorous source found; physics: non-vanishing disorder parameter in the disordered phase (Kramers–Wannier for Z2) | — | UEBERGANG | open |
| PCM chain gap (input to YM-T005 Thm 5.2) | YM-T004 Cor 3.3 (internal) at β13 <~ γ3 | rigorous only at strong coupling of the chain; Bethe-ansatz mass gaps (Hollowood et al.) are not existence proofs | internal BEWIESEN in that range | the weak-coupling PCM gap is itself open (asymptotically free) |
| Poincaré / Bakry–Émery route | Shen–Zhu–Zhu 2023 | applies (curvature of the group) only at strong coupling | ZITAT in that range | it does not give a loop-gap-relative bound |

Corrections to points in the owner's message:
1. Bakry–Émery is not excluded by non-convexity: SZZ23 use the positive Ricci curvature of SU(N); the limit is small β.
2. A uniform Poincaré inequality for a Glauber dynamics implies exponential decay of correlations, but it is not
   equivalent to a transfer-matrix gap; the converse direction is not available.
3. "Münster; Brydges–Fröhlich–Seiler–Sokal" for small-coupling clustering: not checked today; Osterwalder–Seiler
   suffices for that row.

## 3. The ∧²-form and the replica cut are the same object (BEWIESEN)

L²⊗L² splits into the parts symmetric and antisymmetric under the exchange of the two copies; the antisymmetric part is
∧²L². T⊗T preserves both, and ||T⊗T restricted to ∧²|| = λ0λ1 for compact T >= 0. In YM-T004 Lemma 2.1,
Cov_n(f,g) = ½ E⊗E[(f⊗1 - 1⊗f)(g⊗1 - 1⊗g)] is a matrix element of (T⊗T)^n between the antisymmetric vectors
f⊗1 - 1⊗f and g⊗1 - 1⊗g, normalised by ||T||^{2n} asymptotically. So the replica cut *is* a bound on ||∧²T^n||/||T||^{2n}
obtained by positivity. The owner's proposed target ||∧²T|| <= e^{-cγ3}||T||² for OBL-9d is therefore exactly the
statement that YM-T006 §4 shows positive cuts cannot reach in the window 0 < γ1 <~ |β|. The ∧²-form adds no new
estimate; it may help only if ∧²T is bounded by a non-probabilistic (signed or algebraic) argument.

## 4. Consequence

- Library work closes: RP and T >= 0, strong-coupling gap (OS), the method of YM-T004 (vdBM / replica switching), the
  ∧²-identity, the Shen corner of OBL-9a.
- Genuine transitions (UEBERGANG): OBL-9c/9d in the window 0 < γ1 <~ |β| (confirmed open by Shen Remark 4), OBL-9e,
  OBL-1 at every β.
- No open obligation is closed by today's literature. The One-cube project neither closes OBL-1 nor OBL-Omega;
  its condition (A) would itself become an UEBERGANG if imported.
- Not done: full reading of vdBM94, Orland 2006/2007, Cortés Cubero 2014, the One-cube preprint text (only README),
  Balog et al. 1992. These are OBL-8 items.

## 5. Addendum: what transfers from QTM/TMRG practice (owner's note, same day)

**Proposition 5.1 (centre-flux sectors; BEWIESEN, SU(2)).** Let K_sp be the spatial 2-complex (free boundary or
periodic). For a spin network s let q(s) ∈ C_1(K_sp; Z2) be the set of edges with half-integer spin. Then q(s) is a
Z2-cycle (at every vertex an invariant tensor needs an even number of half-integer legs), K preserves s, and W_p maps
q to q + ∂p (YM-T003 Prop 4a.1). Hence T preserves the classes [q] ∈ H_1(K_sp; Z2), and
L²_inv = ⊕_{c ∈ H_1} H_c with T = ⊕ T_c, λ1(T) = max( λ1(T_0), max_{c≠0} λ0(T_c) ).
- Free boundary (planar disc, YM-T003–T006): H_1 = 0, one sector; nothing to separate.
- Periodic L1 × L3: H_1 = Z2², the non-trivial sectors are the winding (torelon) sectors; their leading eigenvalue
  gives the candidates L1γ1, L3γ3 of YM-T004 Remark 5.2 at β = 0. For a 3-torus (4D theory): H_1 = Z2³.
So the "symmetry sector" strategy is exact here and separates the torelons from the glueball sector; a volume-uniform
gap statement must bound each separately (the torelon sector is controlled by a string tension times L).

Not transferable: (i) non-Hermitian deflation and bi-orthogonality: T = K^{1/2}e^{βW}K^{1/2} is self-adjoint and ≥ 0,
so its spectrum is real and non-negative and complex Λ1 (oscillating correlations) cannot occur in the time direction;
(ii) Arnoldi/DMRG sweeps with bond-dimension truncation and Trotter extrapolation: these produce approximate
eigenvalues, not certified lower bounds, and are excluded by the charter (no simulations);
(iii) a spatial (QTM) correlation length at finite temperature is not a zero-temperature gap; on the anisotropic
lattice the decay rates in different directions differ, and no inequality between them is known to us.

## 6. Single-scale partition-function criterion (owner's proposal, same day)

Z_exc(t) := Tr e^{-t(H-E0)} - 1 for a Hamiltonian with unique ground state and discrete spectrum.

**Proposition 6.1 (BEWIESEN, elementary).** e^{-tΔ} <= Z_exc(t); hence Z_exc(t0) <= q < 1 implies Δ >= -log(q)/t0.

**Proposition 6.2 (a single fixed box cannot carry the infinite-volume gap; BEWIESEN modulo the free-field formula).**
1. Free Maxwell field (massless in infinite volume) on a periodic box of side L, zero modes removed:
   log Tr e^{-tH} = -Σ_k 2 log(1 - e^{-t|k|}), k ∈ (2π/L)Z³∖{0}; this is finite for every a -> 0 and tends to 0 as
   L/t -> 0. So Z_exc(t0) <= q holds for L/t0 small enough, uniformly in the UV cutoff, while the infinite-volume
   theory has no gap. The criterion on one box of fixed physical size bounds only the box gap (here ~ 2π/L).
2. For any translation-invariant theory with a one-particle state of mass m, the two-particle states (p, -p) alone
   give Z_exc(t0) >= Σ_p e^{-2t0 ω(p)} ~ c (L/t0)³ e^{-2t0 m} -> ∞ as L -> ∞ (also in the zero-momentum sector).
   So Z_exc(t0) <= q fails in large boxes for every theory, gapped or not.
Consequence: the criterion is usable only on a box of fixed size, and then it is satisfied by gapless theories. The
step box -> infinite volume is not a corollary; it is the whole content (the analogue of finite-size criteria such
as Knabe / Gosset–Mozgunov, which need frustration-freeness, absent for Yang–Mills). Any reduction of the type
"one bound at one scale" must contain a further hypothesis that excludes the Maxwell example.

**Source check.** preprints.org 202611.1282 ("The Yang–Mills Mass Gap from One Bound at One Scale", abstract only):
the bound is stated as open at weak coupling; not peer reviewed. The constant log(63/32) is the "two doublings"
constant of the One-cube project (README, YM-T007 §1), i.e. the same programme: the transfer to infinite volume runs
through their doubling/orbit bound (A), which the authors state as open. Status EXTERN BEHAUPTET; it closes nothing.

**Stochastic quantisation (owner's table, agreed).** Chevyrev–Shen (2D invariant measure), Chandra–Chevyrev–Hairer–Shen
(3D local solutions of the renormalised stochastic YMH flow), Chevyrev–Shen (3D gauge-covariant renormalisation),
SZZ23 (strong lattice coupling) are rigorous but sub-critical; d = 4 is critical by power counting. Not usable for
OBL-1 now. Not read at theorem level today.
