# Probabilistic / stochastic-analysis results on mass gap, correlation decay and Wilson loops for lattice Yang–Mills (2015–2026)

Compiled 2026-12-17 (YM-001, O1 literature entry). Labels: **BEWIESEN** = theorem statement read in the primary source (proof not re-checked line by line; it is the author's theorem, so "BEWIESEN (Autor)" means the statement was read in the primary, not that we verified the proof independently); **BEHAUPTET** = claimed in a primary source, unrefereed and/or not independently verified; **HEURISTIK** = heuristic or our inference; **EXTERN** = known only from secondary sources or memory, primary not read in this session.

**Normalization used throughout.** The standard Wilson action is S = β_W Σ_p (1 − (1/N) Re Tr U_p). The probabilists in the 't Hooft regime (SZZ, CNS, Nissim, Shen) use exp(Nβ Σ Re Tr Q_p). Matching gives **β_W = N²·β**. For U(N), CNS-"expanded" uses exp(2β Re Tr U_p), so β_W = 2Nβ there. The physical scaling window used in practice is roughly β_W ≈ 2.3–3.0 for SU(2) and ≈ 5.7–6.5+ for SU(3) (HEURISTIK: standard lattice-QCD practice, no source fetched in this session).

---

## Q1. Results theorem by theorem: group, dimension, β-range, and what decays

### Takeaway
Every proven exponential-clustering, mass-gap or area-law result for **isotropic 4D SU(N)** with the Wilson action is a strong-coupling result. The best explicit thresholds are β_W < N²/48 (SZZ: LSI, mass gap) and β_W < N²/24 (CNS-dynamical: area law) in d = 4. For SU(3) that is β_W < 0.1875 and β_W < 0.375. For SU(2) it is β_W < 0.083 and β_W < 0.167. That is about 15–35 times below the scaling window. The only rigorous results at large β are for finite gauge groups, anisotropic couplings with small couplings in some plane orientations, 2D, or a small physical volume (unrefereed).

### Cited findings

**Shen–Zhu–Zhu, "A stochastic analysis approach to lattice Yang–Mills at strong coupling" (CMP 400 (2023) 805–851; arXiv 2204.12737)**
- **BEWIESEN (Autor).** Assumption 1.1: K_S = (N+2)/2 − 1 − 8N|β|(d−1) > 0 for SU(N), i.e. |β| < 1/(16(d−1)). For SO(N): |β| < 1/(32(d−1)) − 1/(16N(d−1)). Action is Nβ Σ Re Tr Q_p. Valid in any d ≥ 2 and uniform in N. — [arXiv 2204.12737, §1.2](https://arxiv.org/abs/2204.12737)
- **BEWIESEN (Autor).** Under these assumptions:
  - Thm 1.2: the infinite-volume Langevin invariant measure is unique, finite-volume measures converge to it, and the dynamics is exponentially ergodic in a weighted W₂ distance with rate K̃_S.
  - Thm 1.4: log-Sobolev and Poincaré inequalities hold with constant 2/K_S, resp. 1/K_S.
  - Cor 1.5: large-N factorization, with Var(W_ℓ/N) ≤ 4n(n−3)/(K_S N).
  - Cor 1.6 ("mass gap"): |Cov(f,g)| ≤ c₁ e^{−c_N d(Λ_f,Λ_g)}(…), where c_N depends on K_S, N, d. — [arXiv 2204.12737, Thm 1.2, 1.4, Cor 1.5, 1.6](https://arxiv.org/abs/2204.12737)
- **BEWIESEN (Autor).** Mechanism: Bakry–Émery, Ric − Hess S ≥ K_S. Ric_{SU(N)} = (N+2)/2 − 1 is a fixed constant, and the bound |Hess S(v,v)| ≤ 8(d−1)N|β||v|² (Lemma 4.1) grows linearly in β. — [arXiv 2204.12737, Lemma 4.1, Thm 4.2](https://arxiv.org/abs/2204.12737)
- **BEWIESEN (Autor).** The spatial decay in Cor 1.6 is obtained from the Poincaré inequality plus locality of the generator, following the Guionnet–Zegarlinski §8.3 argument (Cor 4.11). The paper's Remark 4.12 notes that the rate c_N obtained this way decays with N (as quoted in CNS-dynamical, footnote 1). — [arXiv 2204.12737, Cor 4.11](https://arxiv.org/abs/2204.12737); [arXiv 2509.04688 fn. 1](https://arxiv.org/abs/2509.04688)
- In Wilson normalization, d = 4: β_W < N²/48, so SU(2) < 0.083 and SU(3) < 0.1875. (Arithmetic from the stated condition.)

**Cao–Nissim–Sheffield, "Dynamical approach to area law for lattice Yang–Mills" (arXiv 2509.04688, Sept 2025; preprint)**
- **BEWIESEN (Autor), preprint.** Thm 1.6: for G ∈ {U(N), SU(N), SO(2(N−1))}, d ≥ 2, N ≥ 2 and β < β*_G, with β*_{SU(N)} = β*_{U(N)} = 1/(8(d−1)), the area law |⟨W_ℓ⟩| ≤ C e^{−c·area(ℓ)} holds for rectangular loops. The threshold is twice SZZ's because Bakry–Émery is applied to a vertex σ-model rather than an edge model. — [arXiv 2509.04688, Def 1.4, Thm 1.6, Rem 1.5](https://arxiv.org/abs/2509.04688)
- **BEWIESEN (Autor).** Route: Durhuus–Fröhlich (CMP 75, 1980). If the (d−1)-dimensional σ-model in each slab, conditioned on the top and bottom boundary fields A, B, has exponentially decaying correlations uniformly in A, B, and the center is nontrivial, then the area law follows. The uniform σ-model gap is checked by Bakry–Émery with K = (N+2)/2 − 1 − 4Nβ(d−1). — [arXiv 2509.04688, Thm 2.3, Prop 3.2](https://arxiv.org/abs/2509.04688)
- In Wilson normalization, d = 4: β_W < N²/24, so SU(2) < 0.167 and SU(3) < 0.375.

**Cao–Nissim–Sheffield, "Expanded regimes of area law for lattice Yang–Mills theories" (arXiv 2505.16585, May 2025; preprint)**
- **BEWIESEN (Autor), preprint.** Thm 1.1: for U(N) with action 2β Re Tr U_p and all d ≥ 2, there is β₀(d) > 0 such that for all β ≤ β₀(d) and all N ≥ 1, |⟨W_ℓ⟩| ≤ C_{1,d} C_N^{|ℓ|} exp(−C_{2,d}·area(ℓ)). Osterwalder–Seiler requires β ≲ c(d)/N, so this improves on it only for large N. — [arXiv 2505.16585, Thm 1.1, Fig. 1, Rem 1.2](https://arxiv.org/abs/2505.16585)
- **BEWIESEN (Autor).** The threshold is tiny: β₀(d) = min(10^{−10d} d^{−1}, min_{N ≤ 10^{10d} d^{10}} β₀^{OS}(d,N)). Method: master loop equation solved as a contraction, with a truncated model to control the merger term. — [arXiv 2505.16585, proof of Thm 1.1, §4](https://arxiv.org/abs/2505.16585)
- **BEHAUPTET (Autoren-Einschätzung).** Rem 1.7: extending to β ~ c_d N, and further, "new ideas are needed". Signed surface weights nearly cancel, and the absolute-value method cannot capture this. "Treating small N and large β … is of particular interest" and open (Fig. 1 caption). — [arXiv 2505.16585, Rem 1.7](https://arxiv.org/abs/2505.16585)
- **BEWIESEN (Autor) / literature statement.** "As far as we are aware, the only result showing area law in dimension four in some regime of β is the classical result of Osterwalder–Seiler", which is strong coupling. — [arXiv 2505.16585, §1](https://arxiv.org/abs/2505.16585)

**Nissim, "U(N) lattice Yang–Mills in the 't Hooft regime" (arXiv 2510.22788, Oct 2025; preprint)**
- **BEWIESEN (Autor), preprint.** Thm 1.1: for d ≥ 2, N ≥ 2 and β < β̃(d) ≤ β*(d) = 10^{−6d}, U(N) has a mass gap (covariance decay) and a unique infinite-volume limit. The proof writes U(N) as U(1) × SU(N): a cluster expansion in the U(1) part, then SZZ Langevin on the SU(N) marginal. Lemma 4.1 also covers plaquette-dependent β_p with sup β_p < β̃. — [arXiv 2510.22788, Thm 1.1, Lemma 4.1](https://arxiv.org/abs/2510.22788)
- **BEWIESEN (Autor) / literature statement.** Osterwalder–Seiler's condition reduces to β < c_d/N² in this scaling, and "the existing results always involve a strong coupling (small β) assumption". — [arXiv 2510.22788, §1](https://arxiv.org/abs/2510.22788)

**Shen, "Anisotropic lattice Yang–Mills: mass gap at semi-strong couplings" (arXiv 2611.39042, 28 Nov 2026; preprint; AI-assisted per the paper's AI statement)**
- **BEWIESEN (Autor), preprint.** Thm 1.1 (d = 3): for SU(N), N ≥ 2, β₁₂ < ∞ arbitrary and N² max(β₁₃, β₂₃) ≤ b* (absolute constant), |Cov(W_p, W_p′)| ≤ C N² e^{−m d(p,p′)} with **m = ½ log 2**. The bound is uniform in N, β₁₂ and Λ. — [arXiv 2611.39042, Thm 1.1](https://arxiv.org/abs/2611.39042)
- **BEWIESEN (Autor), preprint.** Thm 1.2 (d ≥ 4): β₁₂, β₃₄, … (disjoint coordinate pairs) arbitrary; all other orientations N²β_r ≤ b*(n). The decay rate m = ½ log 2 is the same. Thm 6.1 gives Gibbs uniqueness. Thm 1.3 (3D, staggered pattern) allows half of the vertical couplings to be arbitrary. — [arXiv 2611.39042, Thm 1.2, 1.3, 6.1](https://arxiv.org/abs/2611.39042)
- **BEHAUPTET (Autor).** "Our method does not seem to apply to the case that all β_p are large." Opening sentence: "The mass gap problem … at any inverse couplings β is so far an open problem. For dimensions three or higher, it was proved only in the strong coupling regime." Method: replica marking plus a switching argument, with layers integrated by 2D solvability. — [arXiv 2611.39042, Abstract, Remark 4 §1](https://arxiv.org/abs/2611.39042)
- **BEWIESEN (Autor).** The smallness condition N²β_r ≤ b* is in Wilson normalization (β_W,r ≤ b*), so it does not scale favourably with N. — [arXiv 2611.39042, Remark 2 §1](https://arxiv.org/abs/2611.39042)

**Piazza–Shen, "Log-Sobolev inequality for 2D SU(N) lattice gauge theory at all couplings" (arXiv 2610.35286, Oct 2026; preprint)**
- **BEWIESEN (Autor), preprint.** Thm 1.1: in d = 2, for every N ≥ 2 and every β ∈ ℝ there is C_{N,β} such that the LSI holds uniformly in L. Proof: two-scale disintegration. Block integrals are exact convolutions w^{*n} of the plaquette weight, which flattens the Hessian; Bakry–Émery is then applied to the block-boundary marginal and Holley–Stroock to the conditionals. — [arXiv 2610.35286, Thm 1.1, §2–6](https://arxiv.org/abs/2610.35286)
- **BEWIESEN (Autor).** §7: C_{N,β} → ∞ as β → ∞. For SU(4) (and N a multiple of 4), a non-minimizing critical point with vanishing Hessian forces C_LS ≥ c β^{1/3}. "We do not expect, in general, that the LSI holds with a constant uniform in β." — [arXiv 2610.35286, §7](https://arxiv.org/abs/2610.35286)
- **BEHAUPTET (Autor).** In higher dimensions, conditional integrations "would naturally produce nonlocal, larger Wilson loops, which would be much more difficult to analyze". — [arXiv 2610.35286, §1](https://arxiv.org/abs/2610.35286)

**Adhikari–Cao, "Correlation decay for finite lattice gauge theories at weak coupling" (Ann. Probab. 53 (2025) 140–174; arXiv 2202.10375)**
- **BEWIESEN (Autor).** Thm 1.1: d = 4, finite (possibly non-abelian) G, β ≥ (114 + 4 log|G|)/Δ_G with Δ_G = min_{g≠1} Re(χ(1) − χ(g)). For conjugation-invariant functions of Wilson loops in boxes at ℓ∞-distance L, |Cov| ≤ 4(4·10²⁴|G|²)^{|B₁|+|B₂|} ‖f₁‖‖f₂‖ e^{−(β/2)Δ_G(L−1)}. Method: swapping argument with a "knot" decomposition of defects; the abelian cluster expansion fails here because Borromean-type linking gives multi-body interactions. — [arXiv 2202.10375, Thm 1.1, §1.2](https://arxiv.org/abs/2202.10375)
- **BEWIESEN (Autor).** The decay rate (β/2)Δ_G *increases* with β, which is the frozen low-temperature regime of a discrete group. For a continuous group Δ_G → 0, so the threshold degenerates. — [arXiv 2202.10375, Thm 1.1](https://arxiv.org/abs/2202.10375)

**Chatterjee, "A probabilistic mechanism for quark confinement" (CMP 385 (2021) 1007–1039; arXiv 2006.16229)**
- **BEWIESEN (Autor).** Thm 2.2: unbroken center symmetry on slabs (Def. 2.1) implies a confinement bound |⟨W_ℓ⟩| ≤ e^{−V(R)T} with V(R) → ∞. Thm 2.4: exponential decay of correlations under *arbitrary boundary conditions*, uniform over cubes (Def. 2.3), implies unbroken center symmetry and the full area law for representations acting nontrivially on the center. — [arXiv 2006.16229, Thm 2.2, 2.4, Def. 2.3](https://arxiv.org/abs/2006.16229)
- **BEWIESEN (Autor) / statement.** The hypothesis of Def. 2.3 "can be shown to hold … when β is small enough, using the methods of Dobrushin and Shlosman". Whether the large-β mass-gap conjecture "includes the strong version stated above" is "not clear". Lemma 12.3 proves the perimeter law unconditionally. — [arXiv 2006.16229, §2.4, Lemma 12.3](https://arxiv.org/abs/2006.16229)

**Large-N / surface-sum line (Chatterjee 2019, Jafarov 2016, Basu–Ganguly 2018, Chatterjee–Jafarov 2016)**
- **EXTERN** (cited in primaries read; originals not read here). Results on Wilson-loop expectations, factorization and 1/N expansion for SO(N)/SU(N) at small β in the 't Hooft scaling, on N-dependent volumes. — cited in [arXiv 2204.12737 §1](https://arxiv.org/abs/2204.12737) and [arXiv 2509.04688 refs](https://arxiv.org/abs/2509.04688); Jafarov [arXiv 1610.03821](https://arxiv.org/abs/1610.03821)

**Abelian / finite-abelian / 2D / stochastic-quantization line**
- **EXTERN.** Chatterjee, Wilson loops in Ising (Z₂) LGT, CMP 377 (2020), and Forsström–Lenells–Viklund (finite abelian, [arXiv 2001.07453](https://arxiv.org/abs/2001.07453)) compute Wilson-loop asymptotics at *large* β. These are perimeter-type, deconfined regimes for discrete groups. Garban–Sepúlveda give an improved spin-wave estimate for U(1) ([arXiv 2107.04021](https://arxiv.org/abs/2107.04021), IMRN 2023). — cited in [arXiv 2202.10375 §1.1](https://arxiv.org/abs/2202.10375)
- **EXTERN.** Chevyrev (2D YM measure as a distribution, CMP 372 (2019)), Chandra–Chevyrev–Hairer–Shen (2D/3D stochastic YM; local solutions, gauge covariance) and Chevyrev–Shen (2D Langevin invariant measure, [arXiv 2302.12160](https://arxiv.org/abs/2302.12160); CPAM 79 (2026)). These construct dynamics or measures in d ≤ 3. They contain no mass-gap or clustering statement at large β in 4D. — cited in [arXiv 2505.16585 refs](https://arxiv.org/abs/2505.16585), [arXiv 2610.35286 refs](https://arxiv.org/abs/2610.35286)
- **EXTERN.** Gross–King–Sengupta (1989): 2D continuum YM via stochastic parallel transport. In 2D the mass gap is "essentially trivial" (Piazza–Shen §1). — [arXiv 2610.35286 §1](https://arxiv.org/abs/2610.35286)
- **EXTERN.** 3D U(1): Göpfert–Mack (1981) prove area law at all couplings (Villain). arXiv 2611.38488 (Nov 2026) claims the same for the Wilson action; this is abelian 3D, not read. — [arXiv 2505.16585 §1](https://arxiv.org/abs/2505.16585); [alphaXiv 2611.38488](https://www.alphaxiv.org/abs/2611.38488)
- **EXTERN.** 4D U(1) has *no* area law at large β (Guth; Fröhlich–Spencer 1982). Non-abelianness is therefore necessary. — [arXiv 2505.16585 §1](https://arxiv.org/abs/2505.16585)

### Inferences
- **HEURISTIK.** In isotropic 4D SU(2) and SU(3), the proven clustering window (β_W ≲ 0.08–0.4, depending on statement and group) and the continuum scaling window (β_W ≳ 2.3 or ≳ 5.7) are separated by more than an order of magnitude in β_W.
- **HEURISTIK.** Every proven decay rate is either a β-independent constant (Shen: m = ½ log 2; SZZ: c_N(K_S)) or *increasing* in β (Adhikari–Cao). A physical mass gap at fixed physical scale needs m_lat(β) ≈ a(β)·m_phys → 0. The existing theorems are structurally of the wrong type: they show the lattice is disordered at the lattice scale, not that clustering holds at a fixed physical scale.

### Gaps
- Exact numerical Osterwalder–Seiler thresholds for SU(2)/SU(3) in d = 4 were not extracted (OS78 not read; only "β < c_d/N²" via Nissim).
- Chandra–Chevyrev–Hairer–Shen 3D papers not read. The statement that they contain no large-β clustering result is EXTERN.

---

## Q2. Is any result uniform in β, or valid above every threshold? Dynamical gap vs transfer-matrix gap

### Takeaway
No result for isotropic SU(N) in d ≥ 3 is uniform in β or valid at large β. Bakry–Émery or log-Sobolev gives a spectral gap of the Langevin generator (L²(μ) Poincaré constant). Spatial exponential clustering follows only through an extra locality argument. Through reflection positivity, spatial or temporal clustering for a dense set of local states then gives a transfer-matrix gap **in lattice units**. Bakry–Émery fails at large β for structural reasons (Hessian ∝ β against fixed Ricci curvature). Even the 2D all-β LSI has a constant that blows up in β.

### Cited findings
- **BEWIESEN (Autor).** In SZZ, K_S is the L²(μ) spectral-gap lower bound of the Langevin semigroup: ‖P_t f − μ(f)‖ ≤ e^{−tK_S}‖f‖ (Remark 4.6). The spatial covariance decay comes from Var(P_t f) ≤ e^{−2tK_S}‖f‖² together with locality bounds on P_t(fg) − P_t f P_t g for t ~ c·dist (Cor 4.11, after GZ03 §8.3). — [arXiv 2204.12737, Rem 4.6, Cor 4.11](https://arxiv.org/abs/2204.12737)
- **BEWIESEN (Autor).** Remark 4.6 adds that the Poincaré inequality "does not imply the uniqueness of the invariant measure"; uniqueness needs the separate coupling argument of Thm 1.2. — [arXiv 2204.12737, Rem 4.6](https://arxiv.org/abs/2204.12737)
- **BEWIESEN (Autor).** The Bakry–Émery threshold ∝ 1/(d−1) gets *worse* with dimension. The Hessian bound counts the 2(d−1) plaquettes per edge. — [arXiv 2204.12737, Lemma 4.1, (4.28)](https://arxiv.org/abs/2204.12737); [arXiv 2509.04688, (3.1)](https://arxiv.org/abs/2509.04688)
- **BEWIESEN (Autor).** In 2D, LSI holds at all β, but C_LS ≥ cβ^{1/3} for SU(4k), and uniformity in β is not expected. — [arXiv 2610.35286, Thm 1.1, §7](https://arxiv.org/abs/2610.35286)
- **BEWIESEN (Autor, unrefereed).** Clustering implies a transfer-matrix gap: with reflection positivity, ⟨ψ_F|Tⁿ|ψ_F⟩ = ∫ tⁿ dρ_F(t) ≤ c_F e^{−μ*n} for a dense set of vacuum-subtracted local states, which gives ‖Tψ‖ ≤ e^{−μ*}‖ψ‖ on Ω^⊥. This is a standard argument, written out in Misumi §V.C. — [arXiv 2612.00849, eq. (79)](https://arxiv.org/abs/2612.00849)

### Inferences
- **HEURISTIK (confidence 0.9 for the implication chain, standard).** The chain is: Langevin L²-gap + locality ⇒ spatial clustering at rate c(K_S, N, d) ⇒ (via OS/RP) transfer-matrix gap m_lat ≥ c > 0 in lattice units. The converse (transfer-matrix gap ⇒ Langevin gap) is not known in general and is not needed. The Langevin time scale has no physical-unit meaning. The dynamical gap therefore matters only as a *tool* for spatial clustering.
- **HEURISTIK.** A Bakry–Émery-type argument at large β would need a coarse-grained (renormalized) measure whose effective Hessian is β-independent. That is what Piazza–Shen do in 2D, using exact convolution of plaquette weights. For d ≥ 3 the authors themselves name the obstacle: nonlocal large Wilson loops after conditional integration. This is the precise point where "a defect/cluster condition at a fixed physical scale" would have to enter. No such multiscale LSI exists for 4D.
- **HEURISTIK.** The Chatterjee and Durhuus–Fröhlich routes need decay *uniform in boundary conditions*. At large β that is stronger than the bare mass-gap conjecture (Chatterjee says so explicitly).

### Gaps
- No primary source found that relates the stochastic-quantization (Langevin) gap to the transfer-matrix gap quantitatively, beyond the one-way chain above. No paper bounding K_S from below by m_lat or vice versa was found (alphaXiv search 2026-12-17).

---

## Q3. Does any technique's β-range grow with dimension, or could it be pushed toward β → ∞?

### Takeaway
No. All the techniques have ranges that shrink with dimension or are dimension-independent constants. Each has a named structural ceiling:
- Bakry–Émery: Hessian ∝ β.
- Cluster expansion: polymer activity small.
- Master loop contraction: needs signed cancellations.
- Replica marking/swapping: needs small couplings in enough orientations.
- Durhuus–Fröhlich / Chatterjee: need boundary-uniform decay, which is itself the open problem.

The only "large-β" handles are partial: anisotropy (some plane orientations arbitrary), 2D exact solvability, finite groups, and a small physical volume.

### Cited findings
- **BEWIESEN (Autor).** SZZ: β < 1/(16(d−1)). CNS-dyn: β < 1/(8(d−1)). Both decrease in d. — [arXiv 2204.12737](https://arxiv.org/abs/2204.12737); [arXiv 2509.04688](https://arxiv.org/abs/2509.04688)
- **BEWIESEN (Autor).** Shen anisotropic: in d dimensions, couplings in ⌊d/2⌋ disjoint plane pairs may be arbitrary. The remaining ones must satisfy N²β ≤ b*(n), where b*(n) comes from D_n = 2(16·C(n,2))²(3ⁿ·C(n,2))², which also shrinks with n. — [arXiv 2611.39042, §5](https://arxiv.org/abs/2611.39042)
- **BEHAUPTET (Autor).** Shen: "It is not clear yet if the method can be used to prove the result with β₁₂, β₂₃ arbitrary and only β₁₃ small in 3D." — [arXiv 2611.39042, Remark 4 §1](https://arxiv.org/abs/2611.39042)
- **BEHAUPTET (Autoren).** CNS: pushing to β ~ c_d N needs control of near-cancelling signed surface sums. — [arXiv 2505.16585, Rem 1.7](https://arxiv.org/abs/2505.16585)
- **BEHAUPTET (Autor), unrefereed, AI-assisted (GPT-6.2 Astra per disclosure).** Misumi, "Glueball bound state and mass gap at weak coupling in SU(2) lattice gauge theory on R²×T² with 't Hooft flux" (arXiv 2612.00849, 1 Dec 2026). SU(2) Wilson action on R² × T², with the T² of fixed N sites and one unit of magnetic 't Hooft flux, as g₀ → 0:
  - a reflection-positive vacuum, exponential clustering at a rate μ* independent of g₀, and an area-law bound in the noncompact plane (Thm 1);
  - a gap am_gap → ω₀ = 2 arcsinh sin(π/2N) (Thm 2);
  - a glueball bound state (Thm 4).
  
  The author stresses that "the limit g₀ → 0 at fixed N … is not the continuum limit at fixed physical L". The gap is a Kaluza–Klein/twist effect: the flux removes adjoint zero modes. — [arXiv 2612.00849, Abstract, §I, §II.C](https://arxiv.org/abs/2612.00849)

### Inferences
- **HEURISTIK.** Misumi is the only claimed rigorous *weak-coupling* clustering result for a non-abelian 4D Wilson theory found. Its geometry sends LΛ_YM → 0 (box shrinks in physical units), so it is the opposite of the needed limit (fixed physical scale, a → 0). It is still relevant as a technique: twisted boundary conditions plus a global action bound plus a convergent large-field expansion give weak-coupling control in a small box. Small-volume inputs of this kind are typically what multiscale/Bałaban-type programmes need at the UV end. Status: BEHAUPTET; independent review requested by the author himself.
- **HEURISTIK (confidence 0.95).** Probabilistic techniques published up to 2026-12-17 offer no route to a small-defect/cluster condition at a fixed physical scale that is uniform as β → ∞ along a(β) → 0 for 4D SU(N). The β-ranges of all known methods are at best O(1) in Wilson units and non-increasing in d. Derivation: the four independent technique families above each come with an author-stated ceiling, and the Nov 2026 expert assessment (Q4) states the mass gap is open. Residual 0.05 covers unread 2026 preprints that the alphaXiv search did not surface.

### Gaps
- Bałaban's RG programme (UV stability in 4D, 1980s) and its recent continuations were not examined here; it is outside this note's "probabilistic" scope. It is the natural candidate for "fixed physical scale" control, and the OpenAI construction reportedly builds on it (Q4).

---

## Q4. 2023–2026 claims of a 4D mass gap proof: list and status

### Takeaway
No accepted proof exists. An expert working group (Gross, Douglas, Jaffe, Klebanov, Nekrasov), in a status note dated 2026-11-30, states that OpenAI's Lean-verified construction of 4D pure Yang–Mills (Oct/Nov 2026) makes **no mass-gap claim** and gives "no evidence for or against a mass gap". Faizal–Shabir (June 2026, plus 4 IJGMMP parts) claim a full solution; no independent support was found. Several other claims are retracted or fringe.

### Cited findings
- **EXTERN (secondary: nLab-hosted status PDF, read in full via text extraction).** "Is the Yang–Mills Millennium Problem solved? No. The mass gap is not claimed."
  - OpenAI's Lean theorem: for each compact simple G, choices of lattice family, volume subsequence and phase ξ give a 4D Wightman QFT with YM field content, asymptotic freedom and a non-free stress trace.
  - "4. Mass gap: NOT CLAIMED … the construction gives no evidence for or against a mass gap."
  - Uniqueness and universality are not shown, and perturbation-theory/OPE matching is "under review".
  - The construction builds on Wilson (1974) and Bałaban's RG.
  
  — [YM-Mass-Gap-Status 2026-11-30 (nLab file)](https://ncatlab.org/nlab/files/YM-Mass-Gap-Status_2026-11-30.pdf)
- **BEHAUPTET.** Faizal & Shabir, "Reflection-Positive Construction of a Four-Dimensional SU(N) Yang–Mills Theory with Mass Gap and Confinement" (arXiv 2606.19362, hep-lat, 9 Jun 2026), with details "published as a series of four papers" in Int. J. Geom. Meth. Mod. Phys. (2026) 2650111–2650114. Claims: a strong-coupling transfer-matrix gap, then an FRD-based RG with "interlacing inequalities" λ₂(T_{k+1}) ≤ λ₂(T_k) + ε_k, Σε_k < ∞, giving gap persistence, the continuum OS axioms, universality and entry into weak coupling. The paper says "the response to the Clay problem is complete". — [arXiv 2606.19362, Abstract, §1, Part 2 Prop 11.4, Part 4 §1](https://arxiv.org/abs/2606.19362)
  - **Refutation attempt (HEURISTIK).** Two problems found:
    1. The load-bearing step is the summable-defect interlacing along the RG flow *starting from strong coupling*. Coarsening from strong coupling moves further into strong coupling, not toward the continuum. "Entry from weak coupling" is asserted via a contraction in "a small ball of polymer activities", which is exactly the unsolved large-field/IR problem.
    2. Part 3 places all continuum claims in a "subsequential scope (U1)" and states: "Throughout, we assume the standing multiscale inputs (S1)–(S3) from the companion work." The main theorem is therefore conditional on its inputs.
    
    The 30 Nov 2026 expert status note, written after this paper, treats the mass gap as open. Confidence that 2606.19362 is a valid solution: **≤ 0.03**. This rests on prior odds for unvetted Clay claims combined with the Nov 2026 expert assessment, the conditional (S1)–(S3) structure, and the absence of any community uptake found. Not checked line by line.
- **BEHAUPTET / retracted.** Cambridge Open Engage preprints claiming a proof of the SU(N) mass gap are marked "RETRACTED" (2025). — [Cambridge Engage (retracted)](https://client.prod.orp.cambridge.org/engage/coe/article-details/67cb65676dde43c908f9dab6)
- **BEHAUPTET (fringe).** Zenodo "Invalidation and Proof of the Mass Gap … on a Discrete Spacetime". No authors shown in the search result; it argues that the Clay formulation is invalid in the continuum. — [Zenodo 8237457](https://zenodo.org/record/8237457)
- **BEHAUPTET (unread, alphaXiv AI-track-type listings, Nov/Dec 2026).**
  - "SU(2) Yang–Mills: Spectral Bounds, Vacuum Concentration, and Criteria for the Continuum Limit" (2611.11534) offers criteria, not a proof claim, per its abstract snippet.
  - "Uniform Conditional Haar Mixing in Wilson Lattice Gauge Theory … Limits of Spatial-Shift Mass Diagnostics" (2612.wilson-gauge-haar-mixing).
  
  Not assessed. — [alphaXiv 2611.11534](https://www.alphaxiv.org/abs/2611.11534); [alphaXiv 2612.wilson-gauge-haar-mixing](https://www.alphaxiv.org/abs/2612.wilson-gauge-haar-mixing)
- **BEWIESEN (literature statement in refereed and expert primaries).** Shen (Nov 2026): the mass gap at arbitrary β in d ≥ 3 is "so far an open problem". Nissim (Oct 2025): "existing results always involve a strong coupling (small β) assumption". — [arXiv 2611.39042](https://arxiv.org/abs/2611.39042); [arXiv 2510.22788](https://arxiv.org/abs/2510.22788)

### Inferences
- **HEURISTIK (confidence 0.95).** As of 2026-12-17 there is no refereed or expert-accepted proof of exponential clustering or a mass gap for 4D SU(N) Wilson lattice YM at any β above the strong-coupling regime, let alone uniformly along the asymptotic-freedom trajectory. Evidence: three independent primary author statements from 2025–2026 (CNS, Nissim, Shen) plus the expert status note.

### Gaps
- No primary source found for any community response to Faizal–Shabir. The web search did not surface any (searched 2026-12-17, query "Faizal Shabir Yang-Mills mass gap claim criticism").
- The OpenAI announcement and working-group assessments [A1]/[A2] were not read directly, only via the status PDF (EXTERN).

---

## Consequence for the YM-001 obligation (cluster condition at a fixed physical scale, uniform as β → ∞)

- **HEURISTIK.** Known probabilistic results can serve at most as **base estimates at the lattice scale in strong coupling**, or as **conditional reductions**:
  - Durhuus–Fröhlich: a uniform σ-model gap implies the area law.
  - Chatterjee: boundary-uniform decay implies center symmetry and the area law.
  - SZZ: a Poincaré inequality plus locality implies clustering.
  
  Each reduction transfers "cluster condition ⇒ conclusion" but supplies the cluster condition only for β_W = O(N²/(d−1)·const).
- **HEURISTIK.** For the obligation the relevant structural lesson is Piazza–Shen's: a large-β functional inequality needs coarse-graining that makes the effective Hessian β-independent. In 4D that requires a controlled RG (Bałaban-type), not single-scale stochastic analysis. Anisotropic results (Shen 2026) show that full integrability in some plane orientations can replace smallness. That is a possible *model* for "defect" conditions, but the remaining orientations must still be at strong coupling.
- DO-NOT-RE-ATTACK (for the ledger):
  - Single-scale Bakry–Émery for 4D at large β is ruled out by Hessian ∝ β against fixed Ricci curvature, plus the Piazza–Shen §7 lower bound C_LS ≥ cβ^{1/3} (2D, SU(4k)).
  - Finite-group weak-coupling clustering (Adhikari–Cao) does not transfer, because Δ_G → 0.

## Reproduce
- Sources: alphaXiv answer_pdf_queries on 2204.12737, 2509.04688, 2505.16585, 2611.39042, 2612.00849, 2606.19362, 2610.35286, 2202.10375, 2006.16229 and 2510.22788; alphaXiv discover_papers, 2026-12-17. WebSearch "Faizal Shabir Yang-Mills mass gap claim criticism". Status PDF extracted with `pdftotext` to /tmp/claude-0/s/621659582771/scratchpad/nlab/out.txt.
- Normalization arithmetic: β_W = N²β (SZZ/CNS-dyn/Nissim/Shen scaling exp(Nβ ReTr)). d = 4: 1/(16·3)·N² and 1/(8·3)·N².
