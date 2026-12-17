# Rigorous RG for 4D lattice Yang–Mills (Balaban, Dimock, MRS, Federbush, 2015–2026 follow-ups) — what is proven and where it stops, relative to obligation O-1

Date of research: 2026-12-17. Labels: BEWIESEN (proven theorem, source read), BEHAUPTET (claimed by authors or reported, proof not checked here), HEURISTIK (heuristic or conjectural), EXTERN (statement taken from a secondary source; primary source not read here).
Reading log: primary texts actually read (excerpts) were Dimock arXiv:1108.1335 (RG according to Balaban I), Dimock arXiv:2009.01156 (UV stability for QED3), Chatterjee arXiv:1803.01950, the Jaffe–Witten Clay description (PDF), the Douglas 2004 status report (PDF), the MRS preprint mp_arc 92-38 (TeX, read through a summarizer), Meurice arXiv:2612.06189, the one-page status sheet "YM-Mass-Gap-Status 2026-11-30" (nLab) and the GitHub informalization of the OpenAI 2026 Lean construction (README, statement.md, summary.md, read through a summarizer). **No Balaban CMP paper was read in the original.** All statements about Balaban's own theorem numbers are therefore EXTERN.

## Q1. What do Balaban's theorems state, and up to which physical scale do they hold?

### Takeaway
Balaban's 4D programme (CMP 1984–1989) is an ultraviolet-stability result. On a fixed torus, block-spin RG steps run from lattice spacing a up to a "unit" scale, and every estimate needs the running coupling g_k to stay small at every step. So the unit scale is, by construction, a scale where ḡ is small. Balaban never runs the RG above that scale, and no result controls the theory where ḡ² = O(1). Confidence that no Balaban-type result reaches ḡ² = O(1): **0.93**.

### Cited Findings
- **Paper list (EXTERN, bibliographic).** The 4D series is: Propagators and RG transformations I/II, CMP 95 (1984) 17–40 and CMP 96 (1984) 223–250; Averaging operators, CMP 98 (1985) 17–51; Propagators in a background field, CMP 99 (1985) 389–434; UV stability of 3D lattice pure gauge theories, CMP 102 (1985) 255–275; Variational problem and background field, CMP 102 (1985) 277–309; RG approach to lattice gauge field theories I ("generation of effective actions in a small field approximation and a coupling constant renormalization in four dimensions"), CMP 109 (1987) 249–301; RG approach II (cluster expansions), CMP 116 (1988) 1–22; Convergent renormalization expansions, CMP 119 (1988) 243–285; Large field renormalization I/II, CMP 122 (1989) 175–202 and 355–392. — [Dimock 2011, refs 6–16](https://arxiv.org/abs/1108.1335); [Chatterjee 2018, refs 1–14](https://arxiv.org/abs/1803.01950)
- **CMP 119 abstract (EXTERN, from a search snippet).** It gives an inductive description of the complete effective densities, including large-field domains, and shows that the RG transformations preserve their form. It "completes the RG analysis for superrenormalizable models" (3D), with convergent expansions there. — [Springer BF01217741](https://link.springer.com/doi/10.1007/BF01217741)
- **CMP 122-I abstract (EXTERN, from a search snippet).** It constructs the renormalization operation R for large-field regions. The abstract names this as the obstacle to proving UV stability in 4D gauge theories, and the full proof is deferred to part II. — [doi 10.1007/BF01257412](https://doi.org/10.1007/BF01257412)
- **Jaffe–Witten (ZITAT, Clay PDF read).** In 3D, Balaban "studied renormalization transformations … and established many interesting properties of the effective action they produce. These estimates are uniform in the lattice spacing." This is "an important step toward establishing the existence of the continuum limit on a compactified space-time. These results need to be extended to the study of expectations of gauge-invariant functions of the fields." The extension to 4D was "a qualitative breakthrough … includes an analysis of asymptotic freedom to control the RG flow as well as … effects arising from large values of the gauge field." — [Jaffe–Witten, Clay problem description](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf)
- **Chatterjee (ZITAT).** "Ultraviolet stability of three- and four-dimensional non-Abelian lattice gauge theories by phase cell renormalization … was famously established by Balaban." UV stability means existence of a subsequential limit (compactness) of the macroscopic effective theory as ε→0. The RG is iterated "until the lattice spacing L^kε attains macroscopic size." — [Chatterjee 2018, §6](https://arxiv.org/abs/1803.01950)
- **Structure of the method: small/large-field split (BEWIESEN in the exposition read; for Balaban's own YM: EXTERN).** After each RG step the domain is split into small-field regions (perturbative effective action, renormalization) and large-field regions (treated crudely, small by stability). One then sums over all splittings. — [Dimock I §1.1](https://arxiv.org/abs/1108.1335)
- **Smallness of the running coupling is a hypothesis at every step (BEWIESEN in the analogues read).**
  - In φ⁴₃, Dimock I, Thm 14 assumes "λ_k sufficiently small" at each step. The flow (Thm 24) is solved only up to k = K = N − Δ, with "λ_K = L^{−Δ}λ sufficiently small".
  - In QED₃, Dimock's Thm 1/Prop. 1 assumes "e (hence e_k) sufficiently small". Remark 2: for larger e "we can still carry out our analysis as long as e_k … is small. We would just have to stop the iteration sooner."
  - Small-field cutoffs are p_k = (−log g_k)^p. These are meaningful only when g_k ≪ 1.
  — [Dimock I](https://arxiv.org/abs/1108.1335); [Dimock QED3](https://arxiv.org/abs/2009.01156)
- **Volume dependence (BEWIESEN in the analogues).** The stability bounds have the form e^{−c Vol} ≤ Z/Z₀ ≤ e^{c Vol} (φ⁴₃, Dimock I Thm 1), or 1/2 ≤ |Z/Z₀| ≤ 3/2 on the unit torus (QED₃ Thm 2). Dimock's QED Remark 1 says the result extends to larger fixed volume, "but controlling the infinite volume limit … is a difficult problem." — [Dimock I](https://arxiv.org/abs/1108.1335); [Dimock QED3 §4.3](https://arxiv.org/abs/2009.01156)
- **Douglas 2004 (ZITAT).** "The state of the art remains the works of Balaban and of Magnen, Rivasseau and Sénéor cited in the problem description." — [Douglas status report](https://ncatlab.org/nlab/files/Douglas-StatusOfYMMillenniumProb.pdf)

### Inferences
- **(HEURISTIK, high confidence.)** In Balaban-type RG the "unit scale" at which iteration stops is *defined* by the running coupling still being small there. The flow is asymptotically free: g_k⁻² ≈ g_0⁻² − b₀ k log L.
  - A physical box ℓ₀ where ḡ²(ℓ₀) = O(1) therefore lies *above* the last controlled RG scale.
  - The effective theory at the unit scale is a lattice gauge theory with small coupling plus controlled, a-uniform corrections. That is what Balaban provides.
  - Going from the unit scale to ℓ₀ is a finite but large number of further block steps in which g grows to O(1). No Balaban estimate covers those steps.
- **What Balaban does give for O-1.** Uniformity in a up to the unit scale. Concretely: an ℓ₀-box observable equals an observable of a fixed, a-uniformly controlled effective lattice model on (ℓ₀/unit)⁴ sites at small coupling. This holds only modulo the extension to observables (next question).
- **What remains open for O-1.** Whether that effective model satisfies a small-defect or cluster condition at ℓ₀ is a genuinely non-perturbative finite-volume question. Balaban's methods do not answer it.

### Gaps
- Balaban's 4D theorem statements and numbers (CMP 109, 116, 119, 122) were not read in the original. Paywall: the Springer pages redirect to a login. Next probe: Project Euclid PDFs of CMP 109/122, e.g. projecteuclid.org euclid.cmp/1104116842 (the fetch returned an empty page).
- It is unconfirmed whether Balaban ever stated a single final 4D theorem "Z/Z₀ bounded uniformly in a on a fixed torus". Several secondary sources (Chatterjee, Jaffe–Witten) say UV stability was established, but the final assembly in 4D is often described as spread over CMP 119/122. Label: BEHAUPTET/EXTERN.

## Q2. Does any Balaban, Dimock or MRS result control correlations, effective actions or partition-function ratios where ḡ² = O(1)? What exactly is missing?

### Takeaway
No. Every constructive 4D YM result (Balaban, MRS, and the 2026 OpenAI/Lean construction built on Balaban) stops at a scale where the effective coupling is small. Larger volumes are reached only by compactness (chessboard/RP bounds, subsequences), not by RG control. The missing step is the classical "infrared problem": controlling RG steps where ḡ grows to O(1), together with clustering or a mass gap at a fixed physical scale uniformly in a. Confidence: **0.92**.

### Cited Findings
- **Jaffe–Witten (ZITAT).** "New ideas are needed to prove the existence of a mass gap that is uniform in the volume of space-time." They also exclude "weak-existence (compactness)" as a solution "unless one also uses other techniques to establish properties of the limit." — [Clay PDF](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf)
- **Jaffe–Witten (ZITAT).** Balaban's results "need to be extended to the study of expectations of gauge-invariant functions of the fields." So correlations were not covered by Balaban. — [Clay PDF](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf)
- **Chatterjee (ZITAT).** "There is yet no construction of a continuum limit of a lattice gauge theory in any dimension higher than two where Wilson loop variables have been shown to have nontrivial behavior" (as of 2018). — [Chatterjee 2018 §6](https://arxiv.org/abs/1803.01950)
- **MRS (ZITAT via summarizer).** The authors "do not try to lift the infrared cutoff, since this would lead to large values of the coupling constant, and presumably to so called non-perturbative effects corresponding to confinement." These problems "are for the moment still out of the realm of our constructive methods." — [MRS preprint mp_arc 92-38](https://web.ma.utexas.edu/mp_arc/e/92-38.tex)
- **2026 OpenAI Lean construction, status per the working group (BEHAUPTET; the Lean proof is not checked here).**
  - Wilson lattice theory on a 4-torus of side L_p. The a→0 limit is taken at fixed volume. "L_p → ∞ by compactness, only along a subsequence; limit not shown unique."
  - "Mass gap: NOT CLAIMED … the construction gives no evidence for or against a mass gap."
  — [YM-Mass-Gap-Status 2026-11-30 (nLab)](https://ncatlab.org/nlab/files/YM-Mass-Gap-Status_2026-11-30.pdf)
- **Where the 2026 construction's RG stops (BEHAUPTET, from the informalization).**
  - The bare coupling is chosen so that the "effective coupling at level 0 is one fixed number β̄, the same for all N and p." β̄ is chosen *large*, i.e. weak coupling.
  - "No RG step is taken above the unit scale; infinite volume is reached by compactness."
  - Uniformity in volume comes from chessboard bounds, not from the RG.
  - Not claimed: "No mass gap is proved; the available spectral bounds in every phase are polynomial"; "The mixed state is not shown to cluster."
  — [Armstrong et al., yang-mills-informalization, summary.md](https://github.com/scottnarmstrong/yang-mills-informalization/blob/main/summary.md); [statement.md](https://github.com/scottnarmstrong/yang-mills-informalization/blob/main/statement.md)
- **Meurice, Dec 2026 (ZITAT of the group's assessment).** "the submission proves that a relativistic QFT satisfying the Wightman axioms can be constructed as a scaling limit of four-dimensional Wilson lattice gauge theory … It does not prove that the infinite-volume limit is unique, nor that there is a mass gap." The OpenAI work "makes use of the work of Balaban … to deal with the continuum limit." Meurice adds that "Showing that the gap is maintained at arbitrarily small coupling and infinite volume … is a more difficult task." — [Meurice arXiv:2612.06189](https://arxiv.org/abs/2612.06189)

### Inferences
- **(HEURISTIK, high confidence.)** The precise missing step for O-1 is to control the effective measure on the scale band [unit scale, ℓ₀], where ḡ² runs from small to O(1). One needs either
  - a non-perturbative a-uniform estimate, such as a cluster or defect bound for the ℓ₀-blocked theory, or
  - a finite-size criterion verifiable at ℓ₀ (Dobrushin–Shlosman / finite-size-condition type) for the a-uniform effective model.
- The literature contains neither. The 2026 construction deliberately sidesteps this: the "unit" is placed at weak coupling, and volumes above it are handled by compactness only.
- **Refutation attempt.** I looked for any claim that Balaban, Dimock or the 2026 construction reaches g = O(1). None found: Dimock explicitly stops "sooner" for larger couplings, MRS explicitly refuses, and the 2026 summary says β̄ must be large. The inverse hypothesis ("someone controls ḡ² = O(1)") has no supporting source.

### Gaps
- The Yang–Mills working-group validation PDF (10 Nov 2026) and the Lean repository were not read directly. Secondary sources only, so EXTERN/BEHAUPTET. Next probe: fetch the yang-mills-group/OpenAI-YM-20261028 repository and the group's assessment A1/A2.
- The informalization's `PROOF-STATUS.md` lists estimates "whose written proofs are still to be supplied". Not inspected.

## Q3. Do blocked/effective measures keep reflection positivity? Are the block maps exact (mass-preserving) and gauge invariant?

### Takeaway
- **Normalization.** Balaban-style block transformations preserve the partition function exactly. They use a δ-function or Gaussian-smeared constraint on block averages plus axial gauge fixing inside blocks.
- **Gauge invariance.** The effective polymer activities are gauge invariant. The averaging and gauge fixing themselves are gauge-covariant constructions.
- **Reflection positivity.** No source shows that RP survives the RG. The 2026 construction states explicitly that RP is used only for the original Wilson measure, not for any effective action.

Confidence that RP of effective measures is *not* established in this literature: **0.80**. It is not directly refuted by a source; the evidence is absence plus the explicit 2026 statement.

### Cited Findings
- **Dimock QED₃ (BEWIESEN in the source read).** The RG step is ρ̃_{k+1} = ∫ δ_G(Ψ_{k+1} − Q(Ã)Ψ_k) δ(A_{k+1} − QA_k) δ(τA_k) ρ_k. The resulting densities "yield the same partition function". The polymer functions E_k(X, A, ψ) "are gauge invariant, invariant under lattice symmetries, and analytic" (Thm 1). Axial gauge is "preferred for stability", Landau gauge for "good ultraviolet properties". — [Dimock arXiv:2009.01156, eq. (4), Thm 1](https://arxiv.org/abs/2009.01156)
- **Jaffe–Witten (ZITAT).** In Balaban's work gauges are chosen "in phase cells: The choices vary locally in space-time, as well as on different length scales … from gauges suitable for local regularity (ultraviolet gauges) to those suitable for macroscopic distances (infrared gauges)." — [Clay PDF](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf)
- **2026 construction (BEHAUPTET).**
  - The block step is an "exactly normalized, gauge-covariant probability kernel", and "∫ρ_m equals the Wilson partition function at every level".
  - Reflection positivity is "proved … for the original lattice measure, not for an effective action". It "enters only afterwards, through the chessboard inequality".
  - The block map is randomized (a configuration-dependent tag, a chosen gauge frame).
  — [informalization summary.md](https://github.com/scottnarmstrong/yang-mills-informalization/blob/main/summary.md)
- **MRS (ZITAT via summarizer).** OS positivity is not proven. It "could be shown to hold with some additional work". Gauge invariance is replaced by non-perturbative Slavnov identities, and the axial gauge used "is not Euclidean invariant". — [MRS mp_arc 92-38](https://web.ma.utexas.edu/mp_arc/e/92-38.tex)

### Inferences
- **(HEURISTIK.)** Axial gauge fixing in blocks, background-field-dependent averaging and the small/large-field characteristic functions all break reflection symmetry across block boundaries. This is why RP is not available at the effective level.
- For O-1 this means any RP-based argument (chessboard, transfer matrix) must be run on the *original* Wilson measure, with RG bounds transported into it. That is the 2026 design; it is not a property of the blocked measure.

### Gaps
- No source found that states and proves "the Balaban effective measure is not RP", or the opposite. Next probe: search for "reflection positivity" together with "block spin" and "gauge" (e.g., Seiler 1982 LNP 159; Fröhlich–Seiler).

## Q4. What did MRS prove in a finite small physical box, and how does the box size relate to the coupling?

### Takeaway
MRS (CMP 155 (1993) 325–383) construct the UV limit of SU(2) YM₄ Schwinger functions with a *fixed* infrared cutoff (e.g. the torus ℝ⁴/ℤ⁴ with the zero mode removed), in the trivial topological sector, using a regularized axial gauge. They prove non-perturbative Slavnov identities. The IR cutoff is kept precisely because the coupling at the IR scale must remain small: lifting it "would lead to large values of the coupling constant". OS axioms (in particular OS positivity) are not proven. Confidence that MRS stays at small coupling: **0.85**. The explicit smallness condition was not located verbatim; it is implicit in their parameter choices.

### Cited Findings
- **Abstract (ZITAT via search/MaRDI).** Pure SU(2) Schwinger functions in 4D, "fixed infrared cutoff but no ultraviolet cutoff, in a regularized axial gauge". Axial gauge for large fields (positivity), a different gauge for small fields. Slavnov identities hold non-perturbatively. — [mp_arc 92-38](https://web.ma.utexas.edu/mp_arc-bin/mpa?yn=92-38); [MaRDI record](https://portal.mardi4nfdi.de/wiki/Publication:1308471)
- **Main theorem (end of §VIII, ZITAT via summarizer).** "The ultraviolet limit as ρ → ∞ of the Schwinger functions which are the moments of the measure (II.77) exists; furthermore these functions in the ultraviolet limit satisfy the Slavnov identities (VIII.6)." The conditions are in the stability lemma: "for a sufficiently wide ultraviolet cutoff …" and "choose the parameter η … sufficiently …". — [MRS TeX](https://web.ma.utexas.edu/mp_arc/e/92-38.tex)
- **Box and coupling (ZITAT via summarizer).**
  - The example is the torus Λ = ℝ⁴/ℤ⁴ with "the constant fields or the zero mode … deleted".
  - The bare coupling follows the asymptotic-freedom ansatz (II.11). The renormalized coupling is hoped to be "finite and arbitrarily small as C becomes arbitrarily large". The summarizer marks this as conditional on the perturbative RG being correct.
  - The authors state they do not claim full proofs "in every detail".
  — [MRS TeX](https://web.ma.utexas.edu/mp_arc/e/92-38.tex)
- **Chatterjee (ZITAT).** MRS regularize "by introducing a quadratic term … The problem with this regularization is that it breaks gauge invariance," and they restore it in a limit. — [Chatterjee 2018](https://arxiv.org/abs/1803.01950)

### Inferences
- **(HEURISTIK.)** The MRS box is "small" in physical units: its size is set where ḡ is still perturbatively small. It is therefore not an ℓ₀ with ḡ² = O(1). MRS does not discharge O-1.

### Gaps
- The exact quantifier structure (for which g, η, C the theorem holds) was not extracted verbatim. Next probe: read §II (eqs. II.11–II.12) and §VI of the TeX file directly with grep.

## Q5. Federbush, and 2015–2026 work extending, completing or formalizing Balaban

### Takeaway
- **Federbush.** The phase-cell series (CMP 1986–1990, six parts) is a parallel UV programme. It was never completed to a full 4D result. EXTERN.
- **Dimock.** His expository series (2011–2014, φ⁴₃) and his QED₃ series (2015–2021) rework Balaban's method, in 3D only. The 2021 QED₃ paper gets UV stability at weak coupling in fixed finite volume.
- **2026 OpenAI Lean construction.** This is the first claimed complete construction of a 4D YM Wightman QFT. It is built on a Balaban-type fixed-volume RG and has been assessed by a working group (Gross, Douglas, Jaffe, Klebanov, Nekrasov). It explicitly stops at a weak-coupling unit scale and gives no mass gap or clustering. BEHAUPTET.
- Nothing found extends Balaban-type control into the ḡ² = O(1) regime.

### Cited Findings
- **Federbush (EXTERN).** A phase cell approach to Yang–Mills theory I–VI: CMP 107 (1986), JMP 28 (1987, with Williamson), CMP 110 (1987), CMP 114 (1988), CMP 127 (1990), AIHP 47 (1987). — [Chatterjee 2018 refs 36–41](https://arxiv.org/abs/1803.01950)
- **Dimock expositions (BEWIESEN for φ⁴₃).** RG according to Balaban I–III: Rev. Math. Phys. 25 (2013), J. Math. Phys. 54 (2013), AHP 15 (2014). They prove the φ⁴₃ stability bound by Balaban's method. — [Dimock I](https://arxiv.org/abs/1108.1335); [Dimock II](https://arxiv.org/abs/1212.5562); [Dimock III](https://arxiv.org/abs/1304.0705)
- **Dimock QED₃ (BEWIESEN in the source read, Thm 2).** For e sufficiently small, 1/2 ≤ |Z(N,e)/Z(N,0)| ≤ 3/2 for all N, on the unit torus. Remark 3: correlation functions and the continuum limit "should be possible", but this is not done. — [arXiv:1512.04373](https://arxiv.org/abs/1512.04373); [arXiv:1712.10029](https://arxiv.org/abs/1712.10029); [arXiv:2009.01156](https://arxiv.org/abs/2009.01156)
- **Other Balaban-method adaptation (EXTERN, title/abstract only).** Variational problem / background field for 2D non-linear sigma models. — [arXiv:2204.08252](https://arxiv.org/abs/2204.08252)
- **2026 status (BEHAUPTET).**
  - Status by requirement: QFT axioms SHOWN (per phase ξ), local fields SHOWN, asymptotic freedom SHOWN, perturbation-theory/OPE UNDER REVIEW, mass gap NOT CLAIMED, uniqueness/universality NOT SHOWN.
  - "Builds on Wilson (1974) and Balaban's RG (1980s)."
  - The group says: "We do not claim to fully understand the proof yet."
  — [YM-Mass-Gap-Status 2026-11-30](https://ncatlab.org/nlab/files/YM-Mass-Gap-Status_2026-11-30.pdf)
- **Meurice (Dec 2026).** Proposes the tensor RG as an alternative route to the gap. He cites Douglas, Nature Rev. Phys. 8, 86 (2026): "Conceivably, the Tensor Renormalization Group will be adequate". This is a roadmap with no new theorems (HEURISTIK). — [arXiv:2612.06189](https://arxiv.org/abs/2612.06189)
- **Note on source quality.** The status sheet's authorship is given in the sheet as "according to the code and the assessments of the Yang–Mills working group". Its provenance was not independently verified. A news blog ([Woit](https://www.math.columbia.edu/~woit/wordpress/?p=15948)) and aggregators also discuss it. Treat it as EXTERN until the group's own documents are read.

### Inferences
- **(Inference, confidence 0.85.)** For O-1 the strongest available tool is the 2026 fixed-volume Balaban-type RG (if correct). It gives a-uniform control of the theory up to a weak-coupling unit scale, plus RP/chessboard bounds on the original Wilson measure that are uniform in volume. O-1's requirement, a defect or cluster condition at ℓ₀ where ḡ² = O(1), lies strictly beyond it.
- **Natural reduction (HEURISTIK).** O-1 is equivalent to a non-perturbative statement about a *fixed* effective lattice gauge model: coupling β̄ plus irrelevant corrections, on ≈(ℓ₀/unit)⁴ sites. The a-uniformity would then be inherited from the RG. The open content is purely the finite-volume, O(1)-coupling estimate.
- **Confidence derivation for the headline "no rigorous control at ḡ² = O(1) exists".**
  - Three independent primary or near-primary sources state the stop explicitly: Dimock QED Remark 2, MRS, and the 2026 summary. Jaffe–Witten and Chatterjee state it generally.
  - A contradicting source would have been expected to show up in the alphaXiv and web searches (likelihood ratio ≈ 10:1 for absence given non-existence).
  - Starting from a prior of about 0.6, this gives about 0.93.
  - Residual unknown: Balaban's CMP 122 papers and the 2026 Lean code were not read directly.

### Gaps
- No search was made for 2015–2026 work by Bauerschmidt–Brydges–Slade-style RG on non-abelian 4D gauge theory. None surfaced in the searches; this is unverified, so treat it as "ungesucht" (not searched).
- Douglas, Nature Rev. Phys. 8 (2026) 86 was not read.
- The 2026 Lean code's handling of the large-field/R-operation (Balaban CMP 122 analogue) was not inspected.
