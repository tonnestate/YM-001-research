# YM-T015 — Aligned extension (YM-A01–A04) and algebraic invariant correlations

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, NUMERISCH.
Check script: `checks/ym_t015_aligned_extension_and_angles.py` (exact identities and closed formulas; it
is not a substitute for a proof).
Setting as in T014 §10: open SU(2) chain, g = 1, H_n = −½ΣΔ_i + ½Σ_{i<n}|X_i×X_{i+1}|², μ_n = Ω_n²,
d_n = E_0(n) − E_0(n−2), m_n = E_{μ_n}|X_n|, M_n = E_{μ_n}|X_n|².

## 0. Owner corrections (accepted)

- T014 10.5 proves failure only for the **product** extension, not for all local extensions. §2–§3
  replace it with a statement about a precisely defined larger class.
- CCA values in T014 §9 are lower bounds on ρ. T014 §9 (iv) already states this, and no upper bound is
  claimed.
- Certified E_0(n) intervals can refute finite growth claims, not an asymptotic unbounded M_n.

## 1. The owner's abstract counterexample

**1.1 (BEWIESEN, checked).** E(n) = n − s₂(n) is superadditive, E(n)/n → 1, and d_{2^k} = k. So
superadditivity plus finite energy density does not imply sup d < ∞.
**1.2 (BEWIESEN).** The example has unbounded steps: d_{2^k} − d_{2^k−2} = k − 1. The chain does not
allow this, because d_n − d_{n−2} ≤ 9/4 (Cor 2.4). So the example refutes the abstract route but is not
a chain-compatible energy sequence.

## 2. Aligned extension, fully algebraised (YM-A01, YM-A02)

**Definition (frozen-bulk class 𝔉).** Test states Ψ = Ω_{n−2}(x)·φ_Z(Y₁,Y₂), where Z = x_{n−2},
(Y₁, Y₂) = (X_{n−1}, X_n), φ_Z is real, and ∫φ_Z² dY = 1 for every Z. φ may depend on Z arbitrarily.
This class strictly contains the product tests of T014 10.5.

**Prop 2.1 (BEWIESEN, exact energy identity).**
⟨Ψ,H_nΨ⟩ = E_0(n−2) + E_{μ_{n−2}}[ ⟨φ_Z, h_Z φ_Z⟩ + ½‖∇_Z φ_Z‖² ],
where h_Z = −½Δ_{Y₁} − ½Δ_{Y₂} + ½|Z×Y₁|² + ½|Y₁×Y₂|².
Proof: H_n = H_{n−2} + h_Z, where h_Z contains the new bond (n−2, n−1). The ground-state identity
⟨Ωf,(H_{n−2}−E_0)Ωf⟩ = ½∫Ω²|∇_x f|², applied with f = φ_Z(Y) and Y as a parameter, gives the rotation
term; only ∇_{x_{n−2}} = ∇_Z acts. ∎

**Prop 2.2 (BEWIESEN, lower bound of the class).** Every Ψ ∈ 𝔉 has energy
≥ E_0(n−2) + m_{n−2}.
Proof: h_Z ≥ −½Δ_{Y₁⊥} + ½|Z|²|Y₁⊥|² ≥ |Z|. This is the 2D oscillator transverse to Z; the other terms
are ≥ 0. ∎
So 𝔉 can never prove anything better than d_n ≤ m_{n−2} + const.

**Prop 2.3 (BEWIESEN, aligned test).** d_n ≤ m_{n−2} + 9/4.
Construction. With e = Z/|Z| and z = |Z|, write Y₁ = y e + w with w ⊥ e. Take three independent Gaussian
factors:
- y with variance a = ½;
- w with variance s(z) = 1/(2 max(z,1)) per coordinate;
- Y₂ isotropic with variance b = ½ per coordinate.
φ_Z is axially symmetric about e, so it is well defined. For z < 1 it is isotropic and independent of Z.
Exact energy split:
- transverse: 1/(4s) + z²s = z for z ≥ 1, and = z + ½(1−z)² ≤ z + ½ for z < 1. This is the Casimir part
  and equals the lower bound of 2.2 for z ≥ 1.
- longitudinal: 1/(8a) + 3/(8b) + ab + 2sb. The bond expectation is exact:
  |Y₁×Y₂|² = y²|Y₂⊥|² + |w×Y₂|² + 2y(e×Y₂)·(w×Y₂). The cross term has mean 0, and E|w×Y₂|² = 4sb.
- rotation (z ≥ 1 only):
  - radial part: ½‖∂_zφ‖² = 1/(8z²), from the Fisher information of a 2D Gaussian with s′/s = −1/z;
  - angular part: ½z^{−2}Σ_{a⊥e}‖L_aφ‖² = (½−s)²/(2sz²), using ⟨L²⟩ = (v₁−v₂)²/(4v₁v₂) for a Gaussian
    amplitude. The radial and angular derivatives of φ_Z enter only through these two terms.
Sum minus z: the supremum over z is 9/4, attained at z = 0 (checked on a grid z ∈ [0, 200] and
analytically at z = 0). Then 2.1 and the variational principle give the claim. ∎

**Cor 2.4 (BEWIESEN).** Combined with T014 10.2 (m_n ≤ d_n, M_n ≤ max(d_n, d_n²) + 1/8):
- (a) m_n ≤ d_n ≤ m_{n−2} + 9/4. The end first moment grows at most linearly.
- (b) d_n − d_{n−2} ≤ 9/4 (step bound).
- (c) d_n ≤ √M_{n−2} + 9/4, hence M_n ≤ (√M_{n−2} + 9/4)² + 1/8 + …, so M_n = O(n²).
  This is the first pointwise bound on M_n for the open chain; before this only liminf and density
  statements existed.
Within 𝔉 the amplification factor is exactly 1 (2.2 + 2.3). The marginal case of T014 10.5 is now proved
with constant 9/4, not just sketched.

## 3. Uniform contraction factor inside 𝔉 (YM-A03)

Owner target: d_n ≤ α√M_{n−2} + β with α < 1. Together with T014 10.2 and Young's inequality this closes
OBL-C2. Accepted, checked.

**Prop 3.1 (BEWIESEN, exact reduction within 𝔉).** The target is provable with tests from 𝔉 iff the end
radius is anti-concentrated:
**(AC)** m_{n−2} ≤ α√M_{n−2} + β′ for some α < 1.
Proof: (⇐) 2.3. (⇒) 2.2: any 𝔉-bound is ≥ m_{n−2}. ∎
Equivalent form: m² = M − Var|X_end|. So (AC) holds whenever Var|X_end| ≥ c·M_{n−2} − C for large M.

**Not obtainable from the uncertainty principle (BEWIESEN, negative).** Radial Heisenberg with
⟨p_r²⟩ ≤ 2⟨T_end⟩ gives Var|X_end| ≥ 1/(8⟨T_end⟩). That is a constant scale, not one proportional to M,
so it does not yield (AC).
**Status YM-A03:** neither proved nor refuted. Inside 𝔉 the uniform factor is *exactly equivalent to*
(AC) (new obligation **OBL-AC**). Outside 𝔉 (the bulk is modified as well) the class contains the exact
ground state, so no obstruction can be stated there.

## 4. Non-local control (YM-A04)

**Thm 4.1 (BEWIESEN).** OBL-C2 ⇔ sup_n d_n < ∞.
Proof: (⇒) 2.4(c). (⇐) T014 10.2. ∎
**Prop 4.2 (BEWIESEN, sharpened boundary-energy bound).** Let x = d_N − 2e_∞ > 0 and C = 9/4. If
N ≥ 2x/C + 1, then B ≥ (x/C − 1)·x/2, so x ≤ (C + √(C² + 8CB))/2.
Proof:
- By 2.4(b), d_{N−2j} ≥ d_N − jC.
- Summing b_N − b_{N−2J} = Σ_{j<J}(d_{N−2j} − 2e_∞) with J = ⌊x/C⌋ gives ≥ J·x/2.
- Use b_N ≤ 0. ∎
So sup d ≤ 2e_∞ + O(√B), improving T014 10.4 (O(B)).
**Remark (BEWIESEN, abstract).** The converse fails. b_n = −√n gives a superadditive E with bounded steps
and bounded d, but B = ∞. So OBL-C2 is strictly weaker than B < ∞, and B < ∞ need not be proved.

## 5. Invariant maximal correlation as an operator norm (owner's second assignment)

μ = μ_n; G = SO(3) acts diagonally; P_A = E[·|σ(X_A)]; P_G = group averaging; I_A = invariant σ-algebra
of block A.

**5.1 (BEWIESEN; Hirschfeld–Gebelein–Rényi, ZITAT, proof one line).**
ρ(𝒜,ℬ) = ‖P_𝒜P_ℬ − P_{𝒜∧ℬ}‖ for sub-σ-algebras, where P_{𝒜∧ℬ} is the projection onto
L²(𝒜) ∩ L²(ℬ) = L²(𝒜∩ℬ) (mod null sets). Then:
- P_{I_A} = P_AP_G = P_GP_A, since μ is G-invariant and G acts blockwise.
- Hence ρ_inv(A,B) is the norm of P_AP_B − P_0 on the spin-0 isotypic component.
- ρ_full = max_ℓ ρ_ℓ ≥ ρ_inv, because P_AP_B commutes with G and preserves the isotypic components.

**5.2 (BEWIESEN, shared information of overlapping blocks).** C = A∩B. Since μ has a positive density
w.r.t. Lebesgue measure (Ω > 0, Perron–Frobenius), I_A ∩ I_B = I_C mod μ.
Proof: a(x_A) = b(x_B) a.e. on a product-dominated measure forces dependence on x_C only, and invariance
is inherited. ∎
So the correct overlapping quantity is ρ_inv^{ov} = ‖P_{I_A}P_{I_B} − P_{I_C}‖. Without the I_C-term it
is 1, as the owner noted.

**5.3 (BEWIESEN, invariant conditioning = full conditioning).** For invariant f and any block c:
E[f|I_c] = E[f|σ(X_c)] and Var(f|I_c) = Var(f|σ(X_c)).
Proof: invariance of μ makes x_c ↦ E[f|X_c = x_c] invariant, hence I_c-measurable. ∎
This legitimises the invariant σ-algebras in T014 Lemma 2.1: the block terms there equal the
fixed-exterior block variances.

**5.4 Factorization (owner item 4).** This is already T014 Lemma 2.1 (Friedrichs angle; BEWIESEN) and is
not repeated. **Correction (BEWIESEN):** a uniform two-block bound ρ ≤ 1−ε does *not* suffice for a uniform
gap.
- (i) The multi-scale recursion multiplies (1−ρ_k)^{−1} over log n scales, so Σρ_k < ∞ is needed
  (T014 §2).
- (ii) A single even/odd split needs the odd blocks to be conditionally independent given the even blocks.
  μ_n = Ω² is not Markov: already in the Gaussian chain the precision 2K^{1/2} is non-local. So
  Var(f|G_even) is a non-product, size-n variance.
- Usable uniform target (OFFEN, **OBL-ANG**): the global angle ρ_eo = ρ_inv(G_even, G_odd) ≤ 1−ε, plus a
  substitute for conditional independence (a uniform Poincaré constant for the odd field given the even
  field).

**5.5 Gaussian reference (owner item 6; BEWIESEN, exact; formula checked against direct linear algebra
for n = 16, 32, 64).**
- Quantum harmonic chain ω(k) = √(m² + 4sin²(k/2)), Ω² Gaussian with covariance symbol 1/(2ω).
- Sublattice Fourier decomposition, Kolmogorov–Rozanov (max correlation of Gaussians = top canonical
  correlation, ZITAT) and independence across momenta give
  ρ_eo = max_k (ω(k+π) − ω(k))/(ω(k+π) + ω(k)) = (√(m²+4) − m)/(√(m²+4) + m),
  attained at k = 0 and independent of n (n even).
- Hence m/(1+m) ≤ 1 − ρ_eo ≤ m. **In the Gaussian model the global angle is gap-equivalent**:
  - massive: uniform (m = 1 gives ρ_eo = 0.382);
  - massless: ρ_eo → 1.
- Invariant sector (3 components): ρ_inv = ρ_lin² (T014 Prop 9.1).
- The uniform-sum family f_E = Σ_{even} φ_i, f_O = Σ_{odd} φ_i attains ρ_eo exactly (§5.6 with
  χ = σ(0), χ_st = σ(π)).

**5.6 Counter-hypothesis construction (owner item 5; BEWIESEN, exact identity).** Take h invariant and
Lipschitz, f_E = Σ_{i even} h(X_i), f_O = Σ_{i odd} h(X_i), and translation symmetry
(Var f_E = Var f_O). Then
1 − Corr(f_E, f_O) = 2χ_st/(χ_h + χ_st),
with χ_h = Var(f_E+f_O)/n and χ_st = Var(f_E−f_O)/n. Hence:
- 1 − ρ_eo ≤ 2χ_st/(χ_h + χ_st).
- A family with Corr → 1 exists **iff** χ_h/χ_st → ∞ along some h: a divergent uniform susceptibility
  relative to the staggered one.
- This is the precise form of the H₋ witness in the correlation language. It is compatible with T014 8.5
  (Δ^{inv} ≤ 1/(2χ_h)).
- No claim about its existence for the chain (OFFEN). The existing PIMC data were not evaluated (YM-A05
  not executed, per the owner's latest directive).

**5.7 Non-abelian property (owner item 7).**
- BEWIESEN: in the Gaussian/Maxwell model the failure comes exactly from the k = 0 mode, ω(0) = m → 0,
  i.e. the shift symmetry φ ↦ φ + c.
- BEWIESEN: in the chain the abelian reduction (commuting X_i) has V ≡ 0 and is free, not gapped.
- BEWIESEN: the chain's only continuous symmetry is global SO(3). It is unbroken (Ω is unique and
  invariant) and acts trivially on the invariant sector, so there is no Goldstone/shift zero mode.
- OFFEN: that this absence forces OBL-ANG. Gapless systems without any continuous symmetry exist, and
  operator lower bounds alone cannot transfer the property (T014 Lemma 6.1).
- So the candidate property is "valley lifting without a symmetry-protected soft mode". It is a necessary
  condition, not a mechanism.

**YM-A06 (certificates):** not pursued beyond T014 10.6(c). Lemma 6.1 excludes plain lower bounds.

## 6. Status

| item | result | label |
|---|---|---|
| A01/A02 | exact energy identity, class bound d ≥ m_{n−2}, aligned test d ≤ m_{n−2} + 9/4 | BEWIESEN |
| new | step bound d_n − d_{n−2} ≤ 9/4; M_n = O(n²) pointwise | BEWIESEN |
| A03 | in 𝔉: α < 1 ⇔ anti-concentration (OBL-AC) | BEWIESEN (reduction); AC OFFEN |
| A04 | OBL-C2 ⇔ sup d < ∞; sup d ≤ 2e_∞ + O(√B); B < ∞ not necessary | BEWIESEN |
| 5.1–5.3 | operator-norm form, overlap = I_C, invariant = full conditioning | BEWIESEN |
| 5.4 | two-block 1−ε insufficient; OBL-ANG formulated | BEWIESEN / OFFEN |
| 5.5 | Gaussian: 1−ρ_eo ∈ [m/(1+m), m], n-independent | BEWIESEN |
| 5.6 | Corr → 1 ⇔ χ_h/χ_st → ∞ | BEWIESEN (identity); existence OFFEN |
| gap | uniform spectral gap | OFFEN |
