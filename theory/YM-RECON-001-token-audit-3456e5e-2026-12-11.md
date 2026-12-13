# Token audit (E1-tok, Tok-YM) — OpenAI-YM-20261028 @3456e5e, read-only, 2026-12-11
Paths relative to scratchpad/oaiym/src.

## Definitions
- Family.book : Register G := ⟨C.labels, a(ref d), pos⟩ — YM/Extraction/LatticeFamily.lean:20
- Family.seen t y := C.O N p (d:=t.1) t.2 y — LatticeFamily.lean:26 ; numeric = ∫∏ seen (num, :71, rfl)
- O N p v := (factory d N p).cylinder (localSection d) v — Source/Construction.lean:41
- cylinder = initial C H N p (terminal.symm v) = a_N^{-d} • places(scaled v) — Source/Insertion.lean:77-87
- SectionData: stencil + evalC : Coeff →ₗ MvPolynomial in link entries AND conj entries (Bool flag) — Source/Local.lean:91-105
- Sound (hyp): gaugeInvariant, unit, Hpart (Signed covariance), ordinary_real (evaluate (star c) = star(evaluate c)), projects (classical jet match) — Local.lean:140-147
- Based (hyp): realForm/orients of terminal, bare_coord, reads, unnormalized RG push — Insertion.lean:89-114
- Signed.mirror i = ⟨id, flip i⟩ — Space/Index.lean:55; affine s b x = s.act x + b — Lattice/Path.lean:145

## E1-tok (finite (N,p), under C.Makes and C.ref d ≤ N)
- Family.reality: O(star x) o U = star(O x o U) — Construction.lean:74  BEWIESEN-in-source
- Family.rotated: O(act s x)(affine s b o) U = O x o (pull s b U) — Construction.lean:88  BEWIESEN
- Family.oriented: numeric(move s∘v)(affine s t∘x) = numeric v x — LatticeFamily.lean:74 (uses Wilson/Symmetry.lean:106 moment_pull)  BEWIESEN
- Family.real_eval: numeric(conjugate∘v) x = star(numeric v x) — LatticeFamily.lean:93  BEWIESEN
- token_adjoint: move(mirror a)∘conjugate = reflectedToken a (rfl) — Euclid/Register.lean:95
- Combined lemma numeric(reflectedToken a∘v)(affine(mirror a) t∘x) = star(numeric v x): NOT stated (absent as named lemma); 3-line corollary of oriented+real_eval+token_adjoint (not compiled here).
- Real-valued generating subfamily: Frame basis is real (realForm, Labels/Basis.lean:55); star(Pi.single i 1)=Pi.single i 1 → by reality O(e_i) real-valued. Corollary, not a stated lemma.
- Lattice RP (positivity of θ-pairing at finite N): absent in YM/Wilson, YM/Lattice, YM/Source, YM/Extraction, YM/Euclid (grep). Euclid/Pairing.lean:58 `tied` is continuum-side only.
- Caveats: all require C.Makes (hypothesis, Construction.lean:44); existence claimed by MergeProof/Summit.lean:32 `xanadu` (not audited). Reflection is site-reflection x_a ↦ -x_a + t. Nothing for N < ref d.
- Unused: Family.oriented / Family.real_eval have no call sites outside LatticeFamily.lean (grep).

## Tok-YM
- Key/Jet/Pol: Raw G j = Axis → Sym tensor (deg j+1) in Lie algebra; radial (Fock–Schwinger) gauge constraint — Labels/Jet.lean:18-39
- generation k = j+2 (engineering dim), bidegree = (gen,1) — Labels/Polynomial.lean:51-53
- limited G d = polys with weighted height ≤ d — :60 ; invariantSpace = invariant under global Ad (colored) — :103 ; Label G d = localFields = limited ⊓ invariant — :109-112 ("before dynamical mixing")
- No quotient by YM eqs (Jet.lean:10 docstring).
- Frame G d: Basis of Label G d, basis 0 = unit, real, pure bigrade; grades i = (dimension, #field factors) — Labels/Basis.lean:50-57; Frames = coherent family over d — :102; Coeff = Index → ℂ ≅ Label via coords — Labels/Reference.lean:17-20
- So Token = Σ d, Coeff(level d) spans ALL of Label G d by construction (definitional, basis). 
- Identification radial-gauge-jet invariants ≡ gauge-invariant polynomials in D^k F: NOT proved (no curvature/F lemma in YM/Labels; grep). Mathematically standard (Fock–Schwinger), status unclear-in-source.
- tr F² ∈ Label G 4: not named/constructed in Labels (absent as explicit element); would be degree-2 Ad-invariant poly in j=0 coords, weight 4 — exists in Label G 4 mathematically (not stated).
- Renormalization: TransferData/Based give RG transfer with `normalized` readout = v at ref scale (Construction.lean:65, docstring "normalized readout, not actual value"); Based is hypothesis via Makes.calibrated (:62). `projects` (Local.lean:147) = tree-level classical-jet matching, hypothesis.
- ChallengeSpec `covers` (ChallengeSpec.lean:122) = surjectivity of Tag→abstract Wightman label carrier; `represents` (:123) = surjectivity Token→Σd Field d (Field = solver-chosen S.Field, HierarchyBridge.lean:31-33). Neither says "all local gauge-invariant fields" — that notion is absent from the spec.
- centeredTrace := TraceExtension.center F = theta(selected F) F.sector.energy (trace of a Stress : Axis→Axis→S.Field 4) — HierarchyBridge.lean:42, TraceExtension/WilsonTrace.lean:48, Euclid/Stress.lean:57. Link to tr F² only via TraceTest asymptotic 3 dim g/π⁴ (ChallengeSpec.lean:166-168), not by definition.
