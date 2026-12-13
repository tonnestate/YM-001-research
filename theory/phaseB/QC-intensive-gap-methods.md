# QC-intensive-gap-methods — rigorous gap / excitation-energy methods with intensive error

Date: 2026-12-12. Scope: one question. Which RIGOROUS methods bound E1−E0 (or Σ_{j≥1} e^{−τ(E_j−E0)})
of a many-body Hamiltonian directly, with error independent of N, without passing through E0?
Target: gap ≥ 9.5/n and Σ_{j≥1} e^{−τ(E_j−E0)} ≤ 7.4e-5 at τ = n, error O(1/n), N ~ n³ sites.
Known obstruction (ours): any comparison bound K ⪯ H needs U − E0 ≤ (E1−E0) − 9.5/n.

Status labels (CLAUDE.md "Wissenschaftliche Methode"): ZITAT = primary text read in this session
(alphaXiv full-text pages); EXTERN = from memory/secondary, not re-read; OFFEN = own hypothesis.

## 0. Key structural observation (OFFEN, elementary, checked by hand)

The target tail sum is a Gibbs-weight statement. With w_j = e^{−τE_j}/Z(τ),
  Σ_{j≥1} e^{−τ(E_j−E0)} = (1−w_0)/w_0,  and  T(τ) := Z(2τ)/Z(τ)² = Σ_j w_j² ≤ w_0.
So T(n) ≥ 1−u implies Σ_{j≥1} e^{−n(E_j−E0)} ≤ u/(1−u) and E1−E0 ≥ (1/n)·log((1−u)/u).
For u = 7.4e-5: (1/n)·log(1/u) ≈ 9.5/n. **Both targets are the single inequality T(n,n) ≥ 1 − 7.4e-5**
on the n³ box. T is a ratio of partition functions: E0 and every extensive free-energy term cancel
exactly. This is the reason the purity bootstrap (§1) is the only family found that has intensive
error without frustration-freeness. Check: w_0 ≥ Σ w_j² follows from w_j ≤ w_0. Holds for any H.

## 1. Purity bootstrap (finite-temperature, OpenAI 2026; Grover 2026) — MOST RELEVANT

Source: T. Grover, arXiv:2611.07400 (ZITAT: Sec. II, III, App. A1–A2 read). Original: "OpenAI, The
periodic spin-one Haldane gap", preprint 2026-09-24 (EXTERN, not read; described in Grover and in
Richards-Smith arXiv:2611.39275, ZITAT, which Lean-4-verifies the deduction, axioms only propext,
Classical.choice, Quot.sound; numerical premises certified outside Lean).
- Hypotheses: (i) a Hermitian spatial transfer matrix in every spatial direction, independent of the
  length in that direction: Z(L_x,L_y,β) = Σ_a |λ_{x,a}(L_y,β)|^{L_x} (and likewise for y); (ii) certified
  values of Z at a small size L0 and inverse temperature β0 (and one trial state at 2L0).
- Conclusion (d spatial dims, Grover Eq. 13–14): Q(L0,β0) = Z(2L0,2β0)/Z(L0,β0)^{2^{d+1}} ≥ 1 − 1/(2a²),
  a = 2^{d+1}−1  ⇒  Δ_ℓ > log2/β0 for every even ℓ ≥ L0 (unique ground state). d=1: 1−u, u ≤ 0.01
  ⇒ Δ > log20/β0. Core inequality: if w has purity 1−u, its normalized square has purity ≥ 1−u²/(2(1−u)²).
- Error: intensive. Only ratios of Z enter; E0 cancels identically. No variational E0 anywhere.
- Exact ground state: not needed. Frustration-free: NOT required (Heisenberg spin-1 chain, TFIM,
  bilayer Heisenberg, toric code in a field, interacting fermions with SMG).
- Circularity: none; gap is derived from finite traces. The seed test, though, only passes if the system
  is already "effectively gapped" at scale L0 (spatial purities ~1 means spatial correlation length ≪ L0).
- Extensions (ZITAT, Grover Sec. IV): symmetry twists give near-degenerate multiplets plus a gap above
  them. Sec. V: fermions. Sec. VI: PEPS correlation decay.
- Output form: a size-independent constant log2/β0. It does not natively give a c/n gap that closes with n.
  For OUR target, use §0 directly at one size: we need T(n,n) ≥ 1−7.4e-5 at L = n itself. The bootstrap
  helps only if the system is gapped at a fixed physical scale (then a gap at scale 1/n is implied).
- Open adaptation questions (OFFEN): (a) Hermitian spatial transfer matrix for lattice YM. Wilson action
  reflection positivity (Osterwalder–Seiler 1978, EXTERN) gives positive transfer matrices in every
  lattice direction of the Euclidean theory. So use Euclidean Wilson LGT, not Trotterized Kogut–Susskind.
  (b) Infinite local dimension (compact SU(2) links): certified Z at L0 needs rigorous truncation tails.
  (c) The seed threshold for d=3 is 1 − 1/450, needing L0 ≫ correlation length in lattice units.
  At weak coupling this is out of reach for certified small-box computation.

## 2. Relative (multiplicative) form bounds around a solvable gapped reference — perturbative stability

2a. Bravyi–Hastings–Michalakis 2010, arXiv:1001.0344 (ZITAT, Thm 1 and Sec. 1.2/3.1–3.2 read).
- Hyp.: H0 is a sum of commuting, frustration-free, geometrically local projectors with local gap ≥ 1,
  satisfying TQO-1 and TQO-2 (TQO-1 is automatic if the ground state is unique). V is a sum of
  bounded interactions decaying like J e^{−μr}, with J ≤ J0(μ,D). Finite local dimension.
- Concl.: spec(H0+V) ⊂ ∪_k [k(1−c1J)−δ, k(1+c1J)+δ], δ = poly(L)e^{−c2 L^{3/8}}. The gap is ≥ 1/2
  uniformly in L. Mechanism: block-diagonal W is relatively bounded, ‖Wψ‖ ≤ b‖H0ψ‖. Plus a
  flow-equation unitary with Lieb–Robinson locality control.
- Intensive: YES (multiplicative 1±c1J). Exact GS: only of H0. Non-FF H = H0+V: YES. Circular: no.
  Limitation: perturbative around a gapped solvable point.
2b. Yarotsky 2004, math-ph/0412040 (ZITAT, Thm 1–2 and proof read). Also Kennedy–Tasaki 1992
  (EXTERN) and Datta–Fernández–Fröhlich (EXTERN).
- Hyp.: H0 = Σ h_x is "classical" (diagonal in a product partition of unity) with a unique product GS,
  and h_x ≥ 1 off it. Local spaces may be infinite-dimensional. Φ = Σ φ_x is form-relatively bounded:
  |φ_x(v,v)| ≤ α‖h_x^{1/2}v‖² + β‖v‖², α,β small (Thm 1). Thm 2 allows any α<1 with β ≤ δ(1−α)^{κ(ν+1)}.
- Concl.: unique GS, gap γ > 0 independent of Λ, exponential clustering, analyticity.
- Intensive: YES. Proof is Euclidean. ln⟨Ω0, e^{−Nt0H}Ω0⟩ = a1 + a2N + O(e^{−a3N}) with a3 independent
  of Λ, by polymer expansion. The extensive a2 (= −t0E_Λ) is never needed numerically; only a3 matters.
- Relevance: Hamiltonian SU(2) LGT at STRONG coupling (H0 = (g²/2)ΣE_l², unique trivial-rep GS,
  magnetic term bounded) fits Thm 1 (OFFEN, cf. YM-T003 in ../). Does not reach weak coupling.
General principle (OFFEN, follows from BHM Lemma 3.1 as summarized there): K' ≥ 0 with K'Ω0 = 0 and
(1−b)K' ⪯ H − c ⪯ (1+b)K' with ONE common c ⇒ gap(H) ≥ (1−b)·gap(K'). This is the only comparison form
that escapes our K ⪯ H obstruction. A two-sided, multiplicative bound pins E0(H) = c exactly.
It forces the perturbation to vanish on Ω0 (block-diagonal), hence the need for SW/flow conjugation first.

## 3. Methods checked and rejected for our target (with reasons)

| Method | Hyp./concl. (short) | Error | Exact GS? | non-FF? | Circular? | Source, label |
|---|---|---|---|---|---|---|
| Temple | ρ ≤ E1, η = ⟨H⟩ < ρ ⇒ E0 ≥ η − σ²/(ρ−η) | σ² = Var_ψ H ∝ N ⇒ extensive | no | yes | needs a lower bound ρ on E1 (the gap itself) | EXTERN (textbook) |
| Weinstein / Kato | eigenvalue within σ (or σ²/d) of η | σ ~ √N; ≥ O(1/n) unless the trial is near-exact | no | yes | Kato needs a gap d | EXTERN |
| Lehmann–Goerisch (+homotopy, Plum) | base problem with known spectrum ⪯ H; Ritz plus a dual bound | many-body base spectra and homotopy in 2^N/∞-dim space; no intensive version known | no | yes | needs a spectral separation ρ | EXTERN |
| Comparison K ⪯ H | E_j(K) ≤ E_j(H) | gap needs U − E0 small ⇒ extensive | — | yes | — | our theorem (OFFEN) |
| Schrieffer–Wolff, BDL 2011 | m-th order H_eff reproduces E0 within c_m N\|ε\|^{m+1}; full series radius ~1/N² | EXTENSIVE (explicitly "linear in N") | needs P0 product | yes | needs gap Δ of H0 | arXiv:1105.0675, ZITAT (Thm 1, Thm 3, Sec. 4.4) |
| BDL Lemma 4.1 | block-diagonal V, 2^{k+2}J < Δ ⇒ a GS stays in P0 | says nothing on the gap; authors expect closing at strength 1/N | — | — | — | ZITAT |
| Knabe; Gosset–Mozgunov | FF, TI, projector terms: ε_m ≥ (5/6)(n²+n)/(n²−4)·(ε_n − 6/(n(n+1))) (1D); 2D: ε ≥ (3/4)(ε_P − 8/n²) | intensive | FF ground space (E0 = 0 exactly) | NO | no | arXiv:1512.00088, ZITAT. Paper states frustrated local thresholds are an OPEN question |
| Lemm–Mozgunov, Lemm–Xiang, Anshu; SDP hierarchy Rai et al. 2411.03680 | improved FF finite-size criteria | intensive | FF | NO | no | EXTERN (2112.07756, 2411.03680 abstracts only) |
| Nachtergaele martingale | FF, ground-space projector overlap condition ⇒ gap | intensive | FF | NO | no | EXTERN (cited in 1512.00088) |
| Detectability lemma / gap amplification | k-QSAT projectors in g commuting layers: some layer violated with probability ≥ Δ²(0)/8 | intensive | n/a | lemma general; gap uses go through FF | no | arXiv:0811.3412, ZITAT (Lemma 4.1, 5.1) |
| Kitaev geometric lemma | P,Q ≥ 0 with null spaces: P+Q ≥ min(Δ(P),Δ(Q))(1−cos α) | intensive | null spaces = FF | NO | no | ZITAT (stated in 0811.3412 Lemma 6.1) |
| Clustering ⇒ gap (Kastoryano–Lucia) | FF plus uniform local clustering of GS ⇒ gap | intensive | FF | NO | assumes clustering | EXTERN |
| Gap ⇒ clustering (Hastings–Koma, Nachtergaele–Sims) | wrong direction | — | — | yes | — | EXTERN |
| Classical SSM ⇔ Glauber gap (Martinelli–Olivieri, Stroock–Zegarlinski) | gap of a Markov generator, not of H | intensive | — | n/a | assumes mixing | EXTERN |
| Ground-state transform + Bakry–Émery | H−E0 ≅ Dirichlet form of \|Ω\|²; κ-convex −log\|Ω\|² ⇒ gap ≥ κ, dimension-free | intensive | YES (needs convexity of the exact Ω) | yes | circular in Ω | EXTERN |
| Feynman–Bijl / single-mode, moment ratios (Stringari) | ω_min ≤ f-sum/S(q) etc. | — | — | — | UPPER bounds only; no general lower-bound version | EXTERN |
| LSM / Hastings | gaplessness or degeneracy (upper bounds) | — | — | — | wrong direction | EXTERN |
| Bulk-gap SDP (Xu et al. 2026) | convergent certified UPPER bounds on Δ_bulk; lower bounds uncomputable in general (RE-complete) | — | no | yes | — | arXiv:2606.03836, ZITAT |
| IMSRG, EOM-CC, linear response | size-intensive excitation energies by construction | truncation error unbounded | no | yes | — | not rigorous; EXTERN |
| Lüscher / van Baal small-volume zero-mode H_eff | gap ~ g^{2/3}/L from the zero-mode quartic potential | asymptotic, not certified | no | yes | — | EXTERN; the right *physics* for a gap ~ c/n at weak coupling |

## 4. Controls (method must FAIL for free massless field / 4D U(1) weak coupling, and 2D XY low T)

All listed rigorous methods are sound, so on true data they cannot certify a false gap. Free field:
lowest mode 2π/n < 9.5/n, and e^{−2π}·(multiplicity ≥ 6) ≫ 7.4e-5. So T(n,n) < 1−7.4e-5 and §1/§0 fail
correctly. The relevant control is whether a method's HYPOTHESES can be met in the control and not in YM:
- §1 purity bootstrap: hypotheses (Hermitian transfer) hold for the free field, U(1) Wilson and XY
  (all reflection positive, EXTERN). The seed test fails because the data are gapless. PASSES control.
  No mechanism distinguishes YM from the controls except the data themselves. Good, it is not
  structure-blind, but it gives no proof strategy at weak coupling.
- §2 BHM/Yarotsky: free field and U(1) weak coupling have no gapped solvable reference (hypothesis
  fails). XY low T: no gapped classical H0 (fails). PASSES control, but equally fails for YM weak coupling.
- FF family: inapplicable to all three controls and to YM (none is FF). Neutral.
- Extensive-error methods (Temple, SW/BDL, comparison): cannot certify anything at this precision.

## 5. Verdict

Hypothesis H1: "a rigorous intensive-error, no-exact-vacuum, non-circular gap method exists for non-FF
lattice systems". H0: none exists. Verdict: **CONFIRMED (H1)**, confidence 0.85. Direct evidence:
Grover 2611.07400 ZITAT (theorem plus proof read), Lean verification 2611.39275 ZITAT.
Residual unknowns: the OpenAI original not read; Grover's 2D/dD proof read only through App. A2.
Hypothesis H2: "such a method certifies our YM target (gap ≥ 9.5/n at weak coupling, N ~ n³)".
Verdict: **INCONCLUSIVE, lean negative (0.25 that §1 can be made to work)**.
Missing check: whether a certified seed T(L0,β0) / Q(L0,β0) is attainable for SU(2) Wilson LGT at the
coupling of interest with L0 within certified-compute reach.
Prior: at weak coupling ξ ≫ 1 lattice unit, so L0 ≫ ξ is needed (negative). Strong coupling: yes.

Ranked list (max 3), methods that could satisfy "intensive error, no exact vacuum, not circular":
1. **Purity bootstrap** (OpenAI 2026 / Grover arXiv:2611.07400 / Lean: Richards-Smith arXiv:2611.39275).
   It meets all three criteria and is non-FF. Our target is literally T(n,n) ≥ 1−7.4e-5 (§0).
   Next probe: check Wilson-SU(2) spatial transfer Hermiticity, then estimate T(L,β) = Z(L,2β)/Z(L,β)²
   numerically (non-certified) at small L to see whether the seed threshold is even plausible.
2. **Relative-bound / Euclidean polymer stability** (BHM 1001.0344; Yarotsky math-ph/0412040).
   Intensive and rigorous, exact vacuum only of a solvable reference. Restricted to the strong-coupling
   side of LGT.
3. **Smooth Feshbach–Schur reduction onto zero modes + §2 on non-zero modes** (Bach–Fröhlich–Sigal type,
   EXTERN; combination OFFEN, no prior work found, search not done). This is the only candidate aimed at a
   c/n gap at weak coupling (Lüscher regime). The extensive zero-point energy enters as a c-number common
   to all P-sector states. Unproven that the remainder is intensive in operator norm.

Honest statement: no existing rigorous method was found that certifies a gap of order 1/n with error
O(1/n) for a non-frustration-free lattice gauge theory at WEAK coupling in d = 3+1. The intensive-error
tools are either FF-only (Knabe family), perturbative around a gapped solvable point (BHM, Yarotsky,
cluster expansions), or data-driven and need an effectively gapped seed (purity bootstrap). Frustrated
finite-size gap thresholds were explicitly open in 2015 (Gosset–Mozgunov, ZITAT). The purity bootstrap
(2026) is the first non-FF finite-size criterion found. Lower bounds on bulk gaps are uncomputable in
general (Xu et al. 2606.03836, ZITAT); this does not forbid model-specific certificates.

## Provenance / reproduce
Read via alphaXiv answer_pdf_queries on 2026-12-12: 1512.00088, 1105.0675, 0811.3412, math-ph/0412040,
1001.0344, 2606.03836, 2611.39275, 2611.07400. Search log: one discover_papers query, "frustrated
local gap threshold / finite-size criterion", 2026-12-12. Not searched: Feshbach–Schur on lattices;
2611.06528 (gap stability of macroscopic matter, listed, unread); OpenAI original manuscript.
