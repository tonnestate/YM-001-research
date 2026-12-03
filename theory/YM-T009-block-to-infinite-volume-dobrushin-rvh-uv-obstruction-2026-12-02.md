# YM-T009 — Block-to-infinite-volume transfer: Dobrushin–Shlosman / Rebeschini–van Handel, the UV obstruction, and the Maxwell test

Date: 2026-12-02. Priority: OBL-1. Labels: ZITAT, BEWIESEN, BEDINGT, OFFEN, EXTERN BEHAUPTET.

## 0. Question

Is there an exact, cutoff-independent contraction of boundary-condition influences between
Yang–Mills blocks of fixed physical size ℓ (lattice side L = ℓ/a), along an asymptotically free
trajectory β(a) → ∞? The test object is the block influence matrix
C_ij = sup{ d_{η_i}(γ^i_x, γ^i_z) / η_j(x_j,z_j) : x = z off block j }
and the Dobrushin-type contraction sup_i Σ_j C_ij ≤ q < 1.

## 1. Rebeschini–van Handel, arXiv:1308.4117 (read on theorem level, TeX source)

**ZITAT (RvH Def. 2.1/2.2, Thm 2.4 "main").** I countable, S = Π S^i, η_i a measurable metric on S^i
(arbitrary — *not* only TV). 𝒥 a cover of I, local update rule (γ^J) with ρ γ^J-invariant
(e.g. γ^J_x = ρ(dz^J | x^{I∖J})); couplings Q^J_{x,z} of (γ^J_x, γ^J_z) for x,z differing at one
site, Q̂^J_x of (γ^J_x, γ̃^J_x). With weights w_J:
W_ij = 1_{i=j} Σ_{J∋i} w_J,  R_ij = sup_{x=z off j} η_j(x_j,z_j)^{-1} Σ_{J∋i} w_J Q^J_{x,z} η_i,
a_j = Σ_{J∋j} w_J ∫* ρ̃(dx) Q̂^J_x η_j.
If γ^J are quasilocal, W_ii ≤ 1 and lim_n Σ_j (I−W+R)^n_ij (ρ⊗ρ̃)η_j = 0, then
|ρf − ρ̃f| ≤ Σ_{i,j} δ_i f · D_ij · W_jj^{-1} a_j, with D = Σ_n (W^{-1}R)^n.

**ZITAT (RvH Cor. 2.6).** For tempered ρ, ρ̃ the hypothesis may be replaced by any of:
(1) |I|<∞, D<∞; (2) |I|<∞, ‖(W^{-1}R)^n‖<1 for some matrix norm, n; (3) sup W_ii<∞, ‖W^{-1}R‖_∞<1
("influence on a site", Weitz Thm 2.5); (4) ‖(RW^{-1})^n‖_∞<1; (5),(6) ‖RW^{-1}‖_1<1 plus summability or
subexponential growth ("influence of a site", strengthening of Dobrushin–Shlosman 1985 / Weitz Thm 2.7).
Uniqueness is necessary for the conclusion (RvH §2.2).

**ZITAT (RvH Remark after Cor. 2.6).** Their influence-of-a-site condition puts the sum over i
*outside* the sup over (x,z); the DS/Weitz form puts it inside and is slightly weaker; the authors
sketch a nonlinear comparison theorem for the finer form but do not develop it.

**ZITAT (RvH Thm 2.9).** One-sided version (sites carry a time index, kernels condition on past and
present only); same bound under the extra summability (2.3). This is the form adapted to a transfer
matrix in the time direction.

The user's TV block condition is the special case η_i = 1_{x≠z}, 𝒥 = disjoint blocks, w ≡ 1,
condition (3).

## 2. What the condition gives (no new gap criterion)

**Prop 2.1 (BEWIESEN, standard).** Under (3) with q := ‖R‖_∞ < 1, block range r (R_ij = 0 for block
distance > r), and bounded η: for bounded quasilocal f, g with g supported in block k,
|Cov_ρ(f,g)| ≤ 2 diam(η)^{-1}‖g‖_∞ Σ_i δ_i f · q^{⌈d(i,k)/r⌉}/(1−q) · (const).
Proof: ρ̃ = ρ(1+εg)/ρ(1+εg) changes the update rule only in blocks J ∩ supp g ≠ ∅, so a_j = O(ε) is
supported near k; (W^{-1}R)^n_ij = 0 for n < d(i,j)/r; divide by ε → 0. ∎
Consequently the infinite-volume decay rate is ≥ −log q /(rℓ). Through YM-T004 Lemma 1.1 this bounds
the transfer gap. This is only a *sufficient* criterion; it is recorded, not re-derived further.

## 3. Mandatory negative example: Maxwell

**Prop 3.1 (BEWIESEN).** For non-compact lattice Maxwell theory in d = 4 (Gaussian, any gauge
fixing; gauge-invariant observables), *no* choice of finite-range block cover, weights and tempered
metrics η_i for which the plaquette field F_p has δ_i F_p < ∞ satisfies any of RvH (1)–(6) or the
main hypothesis uniformly in volume.
Proof: by Prop 2.1 the conclusion would be exponential clustering of ⟨F_p F_{p'}⟩; in the Gaussian
theory this correlation is an explicit Fourier integral decaying like |p−p'|^{-4}. ∎
For compact U(1) at large β the same holds with Fröhlich–Spencer 1982 (massless phase) in place of
the Gaussian computation (ZITAT, not re-read today).
Hence: a proof of the block condition for SU(N) must use an input that is false for U(1). The
transfer theorem itself need not be non-abelian (owner's correction, accepted). A centre-only
input is not enough either, since G2, F4, E8 have trivial centre.

## 4. The UV obstruction (main result)

Setting: massive lattice Gaussian free field on aℤ^d, Hamiltonian ½Σ_{⟨uv⟩}(φ_u−φ_v)² + ½(ma)²Σφ_u²
(lattice units), m > 0 fixed. This is a gapped, reflection-positive theory whose continuum limit
exists. Cubic disjoint blocks of side L = ℓ/a; the block conditional law is Gaussian N(h_x, C_B), with
C_B independent of the boundary and h_x(u) = E_u[x(X_τ); τ < κ] (walk killed at rate
κ = (ma)²/(2d+(ma)²), τ = exit time).

**Prop 4.1 (BEWIESEN).** Use full block variables with the ℓ^∞ metric η_i(x,z) = max_{u∈B_i}|x_u−z_u|.
Then for each face-neighbour j of i:
R_ij = sup_{u∈B_i} P_u(X exits B_i through the face toward B_j before killing) ≥ 1 − ε(L, mℓ),
with ε → 0 as L → ∞ at fixed mℓ.
Proof: by linearity and same covariance, the optimal coupling is the shift, and for any coupling
E max|Y−Y'| ≥ max|E(Y−Y')|, so d_η = ‖h_x−h_z‖_∞ and R_ij is the ∞→∞ norm of the harmonic-measure
map, which equals the sup of the face exit probability. For u at distance 1 from the centre of the face:
the normal coordinate hits the face before the opposite side with probability ≥ 1 − 1/L (gambler's
ruin); it does so within cL² steps except with probability O(1/(L√c)); the transverse coordinates
leave a ball of radius L/2 within cL² steps with probability ≤ 4(d−1)e^{−1/(8c)} (Azuma); killing
before τ has probability ≤ κ·E_u τ ≤ (ma)²·dL/(2d) = m²aℓ/2. Choose c = 1/log L. ∎
Exact linear-algebra check (d = 2, mℓ = 2): R = 0.50, 0.71, 0.84, 0.92, 0.95 for L = 4, 8, 16, 32, 48
(`checks/ym_t009_gff_block_influence.py`).

**Cor 4.2 (BEWIESEN).** For L ≥ L0(d, mℓ): Σ_j R_ij ≥ 2d(1−ε) > 1, R ≥ (1−ε)·Adj, so ‖R^n‖ grows like
(2d(1−ε))^n. Conditions (1)–(6) and the main hypothesis of RvH all fail. This holds for every m > 0,
although the conclusion (exponential clustering at rate m) is true.

**Prop 4.3 (BEWIESEN).** The same holds for ℓ^p block metrics, 1 ≤ p < ∞, even more strongly:
R_ij → ∞. Test with δ = 1 on the layer of B_j adjacent to B_i (K = L^{d−1} sites): the response is
≥ 1/2 on ≈ K·cL sites of B_i (c small, killing O(m²aℓ)), so R_ij ≥ ‖Aδ‖_p/‖δ‖_p ≥ (cL)^{1/p}/2.
Jensen gives E‖Y−Y'‖_p ≥ ‖E(Y−Y')‖_p.
TV on full block variables is worse still: for non-compact spins, sup TV = 1 already for one site.

**Interpretation (BEWIESEN as stated).** The obstruction is not a property of the physics (the
model has a gap); it comes from the lattice-scale boundary layer. Variables adjacent to an interface
respond O(1) to worst-case changes of the variables across it, because the interface coupling is the
bare, UV coupling. Fixed physical block size does not help: the interface always has lattice
resolution. The full-block sup-type contraction therefore cannot be cutoff-independent, even for a
free massive field.

**Prop 4.4 (OFFEN, mechanism stated).** For SU(N) Wilson action along β(a) → ∞ the same failure is
expected: R_ij(TV or any ℓ^p-type metric on full blocks) → 1 or → ∞. Mechanism: in a block-local
axial gauge the interface links are coupled with strength β(a) → ∞, and the conditional interface
response is, to leading order, the Gaussian harmonic extension of §4. A rigorous transfer needs
concentration of the conditional block measures near the interface, uniform over boundary
conditions. Not proved here; Prop 4.1 is not a lemma for SU(N).

## 5. Does an exact gauge-invariant interface reduction remove the obstruction?

**Prop 5.1 (BEWIESEN).** No — not by itself. The GFF of §4 has no gauge redundancy and exhibits the
obstruction. Any reduction that only quotients gauge orbits, while keeping the interface variables at
lattice resolution, leaves the boundary layer of Prop 4.1 intact.
(Gauge redundancy is an additional, separate defect of full link variables: a boundary gauge rotation
at an interface vertex changes γ^i by a push-forward, so TV-influence is non-zero for physically
identical boundaries. A quotient metric removes this part, but the interface vertex groups are shared
between blocks, so S/G is not a product over blocks. RvH requires a product space.)

**What does remove it in the model (OFFEN, Gaussian computation not executed).** Coarse variables:
block averages φ̄_i of the massive GFF. Their law is Gaussian with a quasilocal (infinite-range)
precision matrix P. With η = |·| on ℝ, R_ij = |P_ij|/P_ii exactly. The expected adjacent correlation
ratio is O(1/(mℓ)), which would give Σ_j R_ij < 1 for mℓ ≥ c_d, uniformly in a, since the block
averages converge in d = 4. Two caveats:
(i) the input is mℓ large, i.e. the mass at scale ℓ; for YM that is the gap being sought (circular
unless supplied by a finite-scale argument);
(ii) for YM the coarse gauge-invariant variables (block Wilson loops / Balaban block fields) have a
specification whose quasilocality, uniform in a, is the content of Balaban's RG (EXTERN BEHAUPTET for
the full 4D infinite-volume statement). RG images can even be non-Gibbsian (van Enter–Fernández–Sokal
1993, ZITAT from memory).

## 6. Chatterjee 2021

EXTERN BEHAUPTET (abstract could not be fetched today, arXiv:2006.16229 timed out): the direction is
mass gap (plus nontrivial centre / unbroken centre symmetry) ⇒ confinement. It presupposes the gap
and relies on the centre, so it is not an input for OBL-1, and it does not cover G2, F4, E8.

## 7. Status

- OBL-1: OFFEN.
- New sub-obligation **OBL-1a** (precise form of the remaining route): find variables (coarse,
  gauge-invariant) and metrics η such that (a) the induced specification is quasilocal uniformly in a,
  (b) RvH condition (3)/(4) holds with q < 1 uniformly in a, (c) the input to (b) is false for U(1).
  Full block link variables at lattice resolution are excluded by Cor 4.2 / Prop 4.3 in the Gaussian
  model, and expectedly (Prop 4.4) for SU(N).
- Not excluded: the DS/Weitz "sum-inside-sup" form, or RvH's nonlinear variant. In the GFF the
  sum-inside-sup ℓ^∞ coefficient is sup_u P_u(exit before killing) → 1⁻, so q → 1 there as well.
  Cutoff-independence fails in that form too; it only fails by less.
