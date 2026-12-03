# YM-T008 — Vacuum excitation by a single half-chain twist (owner's estimates checked) (2026-12-02)

Labels: BEWIESEN / BEDINGT BEWIESEN / WIDERLEGT / OFFEN. Setting: YM-T005 §5, YM-T006 §3. T_0 := K_3^{1/2} e^{βW} K_3^{1/2}
(= T_lim), normalised so that λ0(T_0) = 1, ground state Ω_0, R := R_e(g) for a horizontal edge e, δ_g := |β| ||RWR* - W||.

**Proposition 1 (relative operator order; BEWIESEN — owner's claim correct).** δ_g <= 2|β| ||ρ(g) - I||_op and
e^{-δ_g} T_0 <= R T_0 R* <= e^{δ_g} T_0.
*Proof.* R commutes with K_3 (convolution with a class function commutes with left and right translations), so
R T_0 R* = K_3^{1/2} e^{β RWR*} K_3^{1/2}. RWR* and W are commuting multiplication operators differing by at most two
plaquette terms (YM-T006 Prop 1.1), so e^{-δ_g} e^{βW} <= e^{βRWR*} <= e^{δ_g} e^{βW} pointwise. Conjugation by K_3^{1/2}
preserves operator order. ∎

**Proposition 2 (vacuum excitation; BEWIESEN — owner's claim correct, with one precision).** Let m be the gap of T_0
on the space on which R acts. Then ||P_{Ω_0^⊥} R Ω_0|| <= (e^{δ_g} - 1)/(1 - e^{-m}).
*Proof.* Put A = T_0, A' = R T_0 R*, E = A' - A, ψ = RΩ_0 (unit, A'ψ = ψ). By Prop 1 and 0 <= A <= I:
-(1 - e^{-δ})A <= E <= (e^δ - 1)A, so ||E|| <= e^δ - 1. P⊥ commutes with A, and
(I - A)P⊥ψ = P⊥(I - A)ψ = P⊥ Eψ. On Ω_0^⊥, I - A >= 1 - e^{-m}. Hence (1 - e^{-m})||P⊥ψ|| <= ||E||. ∎
(The variational argument via <ψ, A ψ> >= e^{-δ} only gives ||P⊥ψ||² <= (1 - e^{-δ})/(1 - e^{-m}); the linear bound
needs the eigenvector equation, as above.)
*Precision.* A single R_e(g) does not preserve the physical (row-gauge-invariant) space: it intertwines the residual
gauge with g -> a^{-1} g a. Only the average K_e = ∫k_1 R_e(g) dg does. So m must be the gap of T_0 on the full
space L²(G^{vertical edges}), i.e. the single-chain gap (≈ γ3 at small β by YM-T005 Thm 5.2 and YM-T004 Cor 3.3),
not the physical gap 2γ3.

**Corollary 3 (average over the electric kernel; BEWIESEN).** For SU(2), ρ fundamental, |β| arbitrary:
∫k_1(g) ||P⊥ R_e(g)Ω_0||² dg <= 8 e^{8|β|} β² (1 - e^{-γ1}) / (1 - e^{-m})²,
and therefore ||P⊥ K_e Ω_0|| <= 2√2 e^{4|β|} |β| (1 - e^{-γ1})^{1/2} / (1 - e^{-m}).
*Proof.* e^δ - 1 <= δ e^δ, δ_g <= 2|β| ||ρ(g)-I||_op <= 4|β|, and ∫k_1 ||ρ(g)-I||²_op = 2(1 - r_{1/2}) for SU(2)
(both eigenvalues of ρ(g) - I have equal modulus; YM-T006 Cor 1.2). The owner's constant 16 e^{8|β|}β²γ1 follows with
the Hilbert–Schmidt norm. Second claim: K_e Ω_0 = ∫k_1 RΩ_0 and Jensen. ∎

**What this does not give (OFFEN).**
1. Localisation: the bound controls the norm of the excitation P⊥RΩ_0, not its support. The state-quasi-locality form
   of OBL-9e (owner's precision; the operator form is false in general, since R changes observables arbitrarily far
   away) is still open: RΩ_0 = O_{e,g,r}Ω_0 + error with O supported within r of e.
2. Summation: K_1 = ∏_e K_e has O(volume) factors; Cor 3 bounds each, the product needs either localisation plus a
   cluster expansion, or a relative bound in which the extensive vacuum factor cancels between λ0 and λ1.
3. OBL-9d and OBL-1 remain OFFEN.

**Literature (checked at listing level only).** Bachmann–Michalakis–Nachtergaele–Sims, CMP 309 (2012), automorphic
equivalence (quasi-local spectral flow) — known to us, not re-read. Bachmann–Nachtergaele: boundary symmetry
representations as invariants of gapped phases (secondary citation only). Ogata's index for on-site symmetries of
unique gapped ground states in spin chains: the half-chain restriction of a symmetry acts on the ground state up to a
unitary near the cut, with the H² (projective) class as obstruction — this is the closest template for OBL-9e, but for
finite groups / finite-dimensional sites and assuming a gap and the split property. De Roeck–Schütz 2015 and
Naaijkens–Ogata 2022: not verified today. None applies directly: compact Lie group, infinite-dimensional local spaces,
transfer operator instead of Hamiltonian.
