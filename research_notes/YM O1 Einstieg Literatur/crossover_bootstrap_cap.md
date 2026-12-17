# Certifiable control of 4D lattice Yang–Mills at intermediate coupling / fixed physical scale (2000–2026)

Researched 2026-12-17. Labels: BEWIESEN (proof published and the relevant theorem was read in the primary source), BEHAUPTET (the primary source claims it; I read the claim but did not check the proof), HEURISTIK (my inference or a physics-level argument), EXTERN (from search snippets or memory only; primary source not opened in this session).
Search log: alphaXiv discover x4 (bootstrap LGT; computer-assisted cluster expansions; finite-volume criteria / strong-coupling mass gap; area-law regimes). Primary PDFs read via alphaXiv: 2203.11360, 2404.16925, 2502.14421, 2601.04316, 2204.12737, 2611.39042. WebSearch x4 (computer-assisted cluster expansion for gauge theory; Balaban; Dobrushin–Shlosman for gauge theories; Schrödinger functional rigor).

## (1) Positivity/bootstrap bounds: rigorous two-sided bounds at any β? How tight at β≈2.3–3 for SU(2)? Do they scale as β→∞?

### Takeaway
Loop-equation + positivity bootstraps (Anderson–Kruczenski 2016; Kazakov–Zheng 2022/2024; Guo–Li–Yang–Zhu 2025 for SU(3)) give two-sided bounds on the **infinite-volume plaquette and small Wilson loops** at every β. Mathematically they are valid bounds, but no computer-assisted certificate exists: the numbers come from floating-point MOSEK SDPs. For 4D SU(2) the reported precision is about 0.1% on u_P "in the physically relevant range". The upper bound tracks perturbation theory at weak coupling; the lower bound is loose there. The method cannot reach a fixed physical scale as β→∞, because the operator basis would have to contain loops of length ∝ ℓ₀/a, and their number grows like ~7^L in 4D. It also bounds only expectations of finitely many local loops, not covariances or clustering, so on its own it cannot certify a decay or defect condition.

### Cited Findings
- **BEHAUPTET.** Kazakov–Zheng (SU(∞), D=2,3,4) combine Makeenko–Migdal loop equations, cut off at L_max, with positivity of Wilson-loop matrices plus three reflection positivities. They state that this gives "rigorous upper and lower bounds on the plaquette average". At D=4, L_max=16, the lower bound sits near MC in the strong-coupling phase and the upper bound near 3-loop PT in the weak-coupling phase — [Kazakov–Zheng 2203.11360](https://www.alphaxiv.org/abs/2203.11360)
- **BEHAUPTET.** SU(∞) 4D, L_max=16, upper bound compared with MC: at λ=0.01, 0.99750 vs 0.9975 (PT 0.997498). At λ=1.442, 0.57886 vs MC 0.52760, a gap of about 0.05 (≈10%) near the transition λ_c≈2.9 in their normalization. The authors say the bound does "not yet" capture the departure from PT in the physically used interval (2.4, 2.8), and each 4D data point costs ~20 CPU-hours. The window of physical scales they can resolve is roughly 2 ≲ l_ph/a ≲ 6 lattice units — [2203.11360, Table II and Discussion](https://www.alphaxiv.org/abs/2203.11360)
- **BEHAUPTET.** For finite N=2 the loop equations are linear and close on single-trace loops, so the SDP is convex and needs no relaxation. Using loops up to length 24, the "exact upper and lower margins" on the free energy per plaquette agree with MC to "within 0.1% for the physically relevant range of couplings" in 3D and 4D. In 4D at Λ=3 (L_max=24) only **three** bound pairs could be computed, and the authors observed "a slight lack of numerical precision in the lower bounds". String tension was extracted only qualitatively, from loops up to 2×3 — [Kazakov–Zheng 2404.16925](https://www.alphaxiv.org/abs/2404.16925)
- **BEHAUPTET.** The authors themselves name the "main bottleneck": "our analysis remains confined to a local region of the infinite lattice". They suggest DMRG-like coarse-graining as a possible future fix — [2404.16925, §5](https://www.alphaxiv.org/abs/2404.16925)
- **BEHAUPTET.** SU(3) bootstrap in 2D, 3D and 4D, described as "rigorous bounds". In 4D SU(3) the upper bound is accurate for λ<1 and the lower bound for λ>2, and the bounds are hard to keep tight across the λ≈1–2 crossover. SDPs were solved by MOSEK to a precision of 1e-5. The largest 4D runs had 40–56k loop variables and needed 33–64 GB of memory and 2–7 h per point — [Guo–Li–Yang–Zhu 2502.14421](https://www.alphaxiv.org/abs/2502.14421)
- **BEHAUPTET.** Number of canonical 4D loops: 29 (L=8), 267 (L=10), 5,323 (L=12), 142,104 (L=14), 4,483,135 (L=16), 138.6M (L=18). Fitted growth is N_loop ~ A·L^{-3}·7^L. The ratio of equations to loops is only 0.137 at L=16 in 4D, compared with 0.78 in 2D, so the constraints are "significantly weaker in 3D and 4D". Indirect equations measurably tighten the bounds for λ≈2–3 — [Liu–Yang 2601.04316](https://www.alphaxiv.org/abs/2601.04316)
- **BEHAUPTET.** The loop equations also hold for every infinite-volume tight limit of the measures (Shen–Zhu–Zhu, Remark 1.1). This is what makes the bootstrap bounds apply to every infinite-volume Gibbs state, not to one particular state — [SZZ 2204.12737](https://www.alphaxiv.org/abs/2204.12737)
- **EXTERN.** Anderson–Kruczenski, Nucl. Phys. B 921 (2017) 702, arXiv:1612.08140 is the origin of the method (cited in all of the above; not opened here).

### Inferences
- **HEURISTIK** (confidence 0.85 that this is correct and unrefuted in the literature):
  - Bootstrap bounds are mathematically valid only modulo SDP numerical error. None of the papers read applies a rigorous rounding or dual-certificate step (exact-rational or interval verification of the dual feasible point). Doing so is standard and cheap in principle: a dual SDP solution rounded to rationals gives a verifiable certificate.
  - Missing step: a certified dual for each reported bound.
- **HEURISTIK.** For a "defect" quantity the relevant object is 1−u_P = O(g²), not u_P. A relative width of 0.1% on u_P near β≈2.3–2.5 (u_P≈0.6–0.65) means an absolute width of ~6e-4, which is ~0.2% of 1−u_P. That is tight at fixed β. As β→∞ the upper bound follows PT, but the lower bound degrades at weak coupling (2502.14421), so the width relative to 1−u_P is not shown to stay bounded.
- **HEURISTIK** (confidence 0.9): uniformity along the physical trajectory is impossible with fixed L_max.
  - A box of physical size ℓ₀ contains ℓ₀/a ~ exp(β/(4N b₀)) lattice units, which is exponential in β.
  - The number of variables grows like 7^{L}, so the cost is double-exponential in β.
  - The bootstrap's own "physical window" is 2–6 lattice units.
- **HEURISTIK.** Positivity matrices built from single-site-rooted Wilson lines constrain one-point functions of loop observables. Bounding connected correlators at distance r would need loops of size ~r, the same obstruction. No paper read bounds a covariance or a mixing coefficient.

### Gaps
- No search turned up a bootstrap paper that bounds a two-point function or connected correlator of separated plaquettes, or any "decay" quantity.
- No certified (exact-arithmetic) lattice-gauge bootstrap was found. Certified SDP relaxations exist for quantum lattice Hamiltonians (Fawzi–Fawzi–Scalet, arXiv:2311.18706, cited in 2404.16925; EXTERN, not read).
- No numeric SU(2) bound widths at specific β (e.g. 2.3, 2.5, 2.7) were extracted, because the figures were not machine-readable. The exact table must be read from the 2404.16925 figures or the authors' data.

## (2) Computer-assisted proofs (interval arithmetic, certified KP/polymer criteria) for lattice gauge theory

### Takeaway
No peer-reviewed computer-assisted proof was found that controls a 4D non-abelian lattice gauge theory: no interval-verified cluster expansion or Kotecký–Preiss check, at any β. The computer-assisted statistical-mechanics tradition (Koch–Wittwer, Eckmann–Koch–Wittwer) covers RG fixed points of hierarchical and scalar models and of dynamical maps, not gauge theories. The only gauge-adjacent item is an unreviewed Lean formalization of a U(1) strong-coupling mass gap.

### Cited Findings
- **EXTERN.** A targeted web search for "computer-assisted proof cluster expansion lattice gauge theory interval arithmetic" returned no such paper. The cluster expansions for Ising lattice gauge theory it found (Forsström–Viklund, IMRN 2025) are analytic and contain no verified numerics — [arXiv 2304.08286](https://arxiv.org/pdf/2304.08286)
- **EXTERN, unverified.** A single-author Zenodo preprint (v3, June 2026) claims a Lean 4/Mathlib machine-checked mass gap for **strong-coupling U(1)** lattice gauge theory via a polymer/character expansion. It is not peer reviewed and was not checked here — [Zenodo 20547755](https://zenodo.org/records/20547755)
- **EXTERN.** A recent computer-assisted *sufficient condition* in lattice spin systems shows that the "finite computation implies infinite-volume statement" pattern is used for spin glasses, not gauge theories — [alphaXiv 2611.edwards-anderson-square-lattice-order](https://www.alphaxiv.org/abs/2611.edwards-anderson-square-lattice-order)
- **EXTERN.** General interval toolchains (CAPD, Arb, MPFI, IntervalArithmetic.jl) are surveyed for PDE computer-assisted proofs — [Gómez-Serrano survey 1810.00745](https://arxiv.org/pdf/1810.00745)

### Inferences
- **HEURISTIK** (0.75): a certified Kotecký–Preiss check for SU(2)/SU(3) Wilson action is technically feasible at strong coupling. Character-expansion coefficients are Bessel-function ratios, which are interval-computable. Its range would still be bounded by the convergence radius of the strong-coupling polymer expansion (β of order 1 or below, in the normalizations of the papers above). That is below the physical scaling window (SU(2) β≈2.3–3, SU(3) β≈5.7–6.5), so it cannot reach intermediate coupling.

### Gaps
- Not searched directly: Koch–Wittwer / Eckmann–Koch–Wittwer primary papers, and any "rigorous numerics" for hierarchical gauge models (Migdal–Kadanoff gauge RG). Next probe: alphaXiv `discover_papers` with keywords ["hierarchical", "gauge", "computer-assisted", "renormalization group fixed point"].

## (3) Lüscher–Weisz–Wolff Schrödinger-functional step scaling: is any part rigorous? Rigorous small-box results?

### Takeaway
The SF coupling ḡ²(L) and its step-scaling function are **defined** non-perturbatively and computed by Monte Carlo with continuum extrapolation. Their renormalizability rests on Symanzik-style perturbative arguments and explicit 1–2-loop lattice computations, not on a constructive proof. The only rigorous β-uniform control of 4D lattice YM in a fixed physical box is Balaban's RG programme (1983–89): ultraviolet stability bounds on the partition function on a finite torus, uniform in the lattice spacing. It gives no control of observables, of the running coupling, or of the infinite-volume limit.

### Cited Findings
- **EXTERN** (abstract via search). Lüscher–Narayanan–Weisz–Wolff (1992) "argue" from Symanzik that the pure-gauge SF has a well-defined continuum limit with no extra counterterms, and carry out the perturbative analysis to 1 loop — [hep-lat/9207009](https://arxiv.org/pdf/hep-lat/9207009)
- **EXTERN.** The SU(2) finite-size running coupling and step-scaling function are computed with MC; continuum extrapolation is "the most important requirement" — [hep-lat/9207010](https://ar5iv.labs.arxiv.org/html/hep-lat/9207010); two-loop SF expansions: [hep-lat/9908044](https://arxiv.org/pdf/hep-lat/9908044)
- **EXTERN.** Balaban, "Large field renormalization I/II", CMP 122 (1989) 175–202 and 355–392. These construct the ℝ-operation that "removes the main obstacle to prove the ultraviolet stability of four-dimensional gauge field theories" — [Springer DOI 10.1007/BF01257412](https://link.springer.com/doi/10.1007/BF01257412)
- **EXTERN.** Dimock's expository series on Balaban's method (small and large fields) works in d=3 φ⁴ and QED models, not 4D YM — [Dimock I 1108.1335](https://www.arxiv.org/pdf/1108.1335), [Dimock II 1212.5562](https://arxiv.org/pdf/1212.5562), [QED d=3 2009.01156](https://arxiv.org/pdf/2009.01156)

### Inferences
- **HEURISTIK** (0.85): there is no theorem of the form "ḡ²(L) is analytic in g₀² near 0 with the 2-loop β-function, uniformly in L/a" for 4D non-abelian lattice gauge theory. Small-box perturbation theory (Lüscher's small-volume expansion, van Baal) is formal or asymptotic.
- **HEURISTIK.** Balaban's framework is the only route that is uniform as β→∞ at fixed physical box size. To serve as a crossover bridge it would need to output an explicit effective action at scale ℓ₀, with quantitative bounds that a downstream certificate could consume. As published, it gives stability bounds, not a finite list of checkable numbers.

### Gaps
- I did not verify whether Balaban's 4D UV-stability result was ever completed or independently checked for observables or correlation functions. Next probe: WebSearch "Balaban effective actions four dimensional Yang-Mills correlation functions completion" and Jaffe–Witten / Chatterjee review citations.

## (4) Finite-volume criteria and weak-to-strong crossover: can a verified finite-box condition imply infinite-volume decay for gauge theories? At what β?

### Takeaway
All rigorous decay or mass-gap results for 4D SU(N) lattice YM found here are strong-coupling results, under an explicit smallness condition. The best explicit isotropic threshold is the Bakry–Émery condition |β| < 1/(16(d−1)) = 1/48 in d=4 (with the action normalized as Nβ Re Tr). The 2026 anisotropic result allows arbitrary β only on disjoint pairs of orientations. No finite-box (Dobrushin–Shlosman / Martinelli–Olivieri-type) criterion for continuous non-abelian gauge groups was found that could be checked numerically at intermediate β. The Bakry–Émery condition is local, a per-edge Hessian-vs-Ricci inequality, so it is "finite-box checkable" in form, but it holds only at strong coupling.

### Cited Findings
- **BEWIESEN (published, CMP 2023).** For SU(N), |β| < 1/(16(d−1)), with action S = Nβ Re Σ Tr Q_p: the infinite-volume measure is unique, satisfies log-Sobolev and Poincaré inequalities, and has exponential decay of correlations (mass gap). The proof verifies the Bakry–Émery condition Ric − Hess S ≥ K_S > 0, using |Hess S| ≤ 8(d−1)N|β| — [Shen–Zhu–Zhu 2204.12737](https://www.alphaxiv.org/abs/2204.12737)
- **BEHAUPTET** (Nov 2026 preprint, theorem statements read).
  - Covariance decay with rate m = ½ log 2, uniform in the volume and in the large couplings, holds for anisotropic 4D lattice YM with β₁₂, β₃₄ arbitrary and N²β_r ≤ b*(n) for the other orientations. Gibbs uniqueness follows.
  - The author states: "The mass gap problem for the lattice Yang–Mills model at any inverse couplings β is so far an open problem. For dimensions three or higher, it was proved only in the strong coupling regime."
  - The author also says "Our method does not seem to apply to the case that all β_p are large."
  - b* is explicit but tiny: q* = (2D_n)^{-1}, where D_n = 2(16·C(n,2))²(3^n·C(n,2))².
  — [Shen 2611.39042](https://www.alphaxiv.org/abs/2611.39042)
- **BEHAUPTET** (read in 2611.39042). "Exponential clustering does not automatically imply Gibbs uniqueness; one must control the influence from the boundary conditions" (citing Borgs 1984 for finite abelian groups) — [2611.39042 §6](https://www.alphaxiv.org/abs/2611.39042)
- **EXTERN.** Other strong-coupling extensions: U(N) in the 't Hooft regime, with mass gap and unique infinite-volume limit (Nissim, [2510.22788](https://www.alphaxiv.org/abs/2510.22788)); expanded area-law regimes (Cao–Nissim–Sheffield, [2505.16585](https://www.alphaxiv.org/abs/2505.16585)); dynamical area law ([2509.04688](https://www.alphaxiv.org/abs/2509.04688)); finite abelian groups at weak coupling (Forsström, [2104.03752](https://www.alphaxiv.org/abs/2104.03752)); 2D SU(N) LSI at all β ([2610.35286](https://www.alphaxiv.org/abs/2610.35286)).
- **EXTERN.** Dobrushin–Shlosman complete analyticity and its finite-size constructive conditions, and the weaker Olivieri–Picco–Martinelli restricted complete analyticity (mixing in cubes of fixed size), are developed for spin systems — [cond-mat/9905434](https://arxiv.org/pdf/cond-mat/9905434). No gauge-theory application to continuous non-abelian groups was found.
- **EXTERN.** Weak-coupling mass gap at unit lattice spacing is known for **abelian Higgs** models (Balaban–Imbrie–Jaffe–Brydges); the Higgs mechanism, not confinement, supplies the gap — [Imbrie notes](https://uva.theopenscholar.com/files/john-imbrie/files/massgaphiggs.pdf), [1811.00422](https://www.alphaxiv.org/abs/1811.00422)

### Inferences
- **HEURISTIK** (0.8): normalization check.
  - SZZ's β multiplies N·Re Tr, so the standard Wilson β_W = 2N·β_SZZ (the Wilson action is (β_W/N) Re Tr).
  - SU(2), d=4: β_SZZ < 1/48 corresponds to β_W < 4/48 ≈ 0.083.
  - The physical scaling window is β_W ≈ 2.3–3, so the gap is a factor of about 30.
  - SU(3): β_W < 6/48 = 0.125, against a scaling window of 5.7–6.5, a factor of about 50.
  - Recheck the factor 2N against SZZ eq. (1.2) before citing; the residual unknown is the exact Re Tr vs Tr+Tr† convention.
- **HEURISTIK.** The architecture the objective asks for is "certify a small-defect / cluster condition on a box of fixed physical size ℓ₀ uniformly as β→∞". It needs three components, and none exists for 4D SU(N):
  - (a) a scale-uniform map from the Wilson action at spacing a to an effective theory at scale ℓ₀. Balaban's RG is the only candidate, and it is incomplete for observables and not explicit.
  - (b) a finite-volume criterion for continuous non-abelian gauge theories at **intermediate** effective coupling g(ℓ₀)=O(1), turning a verified box condition into infinite-volume decay. None exists; all known criteria are perturbative in β (strong coupling).
  - (c) a certified numerical engine that checks (b) on that box. Bootstrap gives one-point bounds only; no certified KP or cluster check is available.
  - The **precise gap to uniformity in β** is (a)+(b): every rigorous non-perturbative tool found has a β-range bounded above by an O(1/d)-small constant, independent of the lattice spacing. The bootstrap's cost grows double-exponentially in β at fixed ℓ₀.
- **HEURISTIK** (refute-first check): the strongest counter-candidate to "nothing exists" is Shen 2026, the first result with some couplings arbitrarily large. It still needs half the orientations at strong coupling, so it does not cover the isotropic physical trajectory. The conclusion survives.

### Gaps
- I did not verify whether Borgs (1984) or any later work gives a finite-size criterion (FSS, à la Dobrushin–Shlosman) for **finite** non-abelian gauge groups such as subgroups of SU(2). That would be the nearest "verified box implies decay" analogue. Next probe: WebSearch "finite group lattice gauge theory Dobrushin Shlosman criterion finite volume mass gap Borgs".
- I did not read Chatterjee's or Adhikari–Cao's correlation-decay papers for finite groups (large β), or Cao–Nissim–Sheffield's explicit thresholds; these remain EXTERN.

## Key conclusions with confidence (derived; see inferences above)
1. Bootstrap bounds are rigorous in principle at every β, but uncertified (floating SDP). They are tight to ~0.1% on u_P at fixed β≈2.3–3 for SU(2) (authors' claim) and do not scale to a fixed physical box as β→∞. **Confidence 0.85.**
2. There is no computer-assisted or interval-verified cluster or KP proof for 4D non-abelian LGT at any β. **Confidence 0.8.** The residual unknown is unsearched hierarchical-model work.
3. Schrödinger-functional step scaling is not rigorous. Balaban's UV stability is the only β-uniform rigorous statement and gives no mass-gap or crossover control. **Confidence 0.8.**
4. There is no finite-volume criterion implying infinite-volume decay for continuous non-abelian 4D gauge theories outside strong coupling (β_W ≲ 0.1). **Confidence 0.85.** The residual is finite-group analogues, which were not checked.
