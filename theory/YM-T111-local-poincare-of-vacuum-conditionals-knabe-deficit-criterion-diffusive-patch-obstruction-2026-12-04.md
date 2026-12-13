# YM-T111 — Local Poincaré inequality for vacuum conditionals; Knabe criterion with deficit; diffusive patch obstruction

Date: 2026-12-04. Inputs:
- owner: OBL-MIX, Var_{Ω²} ≤ C★𝒟;
- owner: "Deep Research – neuer Ansatz für OBL-MIX", Knabe with deficit D_J.

T079–T110 are kept unchanged.

Lean: `formal/YM001/LocalPoincareKnabe.lean`. Theorems: patch_deficit, knabe_deficit, deficit_le, mixture_ratio, holley_stroock,
gauss_ratio, compose, schur_test, two_proj, free_gap_vanishes. All 10 compile with standard axioms only.

Conventions:
- Kogut–Susskind (KS) Hamiltonian, as in T013: H = κΣ_e(−Δ_e) + (1/(g²a))Σ_p(2 − tr U_p), with κ = g²/(2a), and K = H − E₀.
- 𝒟(f) = E_{Ω²}|∇f|². By the ground-state transform, ⟨fΩ, KfΩ⟩ = κ𝒟(f).

## 1. Normalisation of the OBL-MIX target (BEWIESEN / BEDINGT)

**Prop 1.1 (BEWIESEN).** The following two statements are equivalent:
- Var_{Ω²}(f) ≤ C★𝒟(f) for every gauge-invariant f;
- gap(K|Ω⊥ ∩ ℋ_inv) ≥ κ/C★.

This is exactly T013 Prop 15.1, since the ground-state transform is unitary. With 𝒟 the full Dirichlet form, the target is therefore the
mass gap itself. It cannot serve as an intermediate step.

**Cor 1.2 (BEDINGT on a finite continuum gap Δ).**
- An a-uniform C★ would force Δ_phys ≥ g²(a)/(2aC★) → ∞.
- The correct scaling is C★(a) = κ(a)/Δ → ∞. This is the same mechanism as T013 eq. (18).
- The only non-circular version of OBL-MIX is the factorised form:
  - block tensorization Var_{Ω²} f ≤ C_BP Σ_R E Var(f | outside R), with C_BP dimensionless and uniform in a and L at a fixed physical
    block size;
  - combined with a local Poincaré inequality, see §2–§3.

## 2. Local Poincaré inequality for Ω² conditionals (genuine estimate, BEWIESEN)

**Thm 2.1.** Data:
- R is a finite set of n_R links. N_R is the number of plaquettes meeting R.
- M_R := 4N_R/(g²a) bounds the plaquette potential touching R.
- h(t) := sup p_t / inf p_t is the ratio of the SU(2) heat kernel at time t, with normalisation −Δ = 4j(j+1) on spin j.
- t > 0 is arbitrary.

Put Γ_R(t) := exp(2tM_R/κ) · h(t)^{2n_R}, where M_R/κ = 8N_R/g⁴.

Claims:
- (a) Every one of the following conditional laws of U_R(0) under the stationary Feynman–Kac path measure P has a density ρ with respect
  to Haar satisfying sup ρ / inf ρ ≤ Γ_R(t):
  - given all paths outside R, ω_out;
  - given U_{Rᶜ}(0) only.
- (b) For every f and every boundary configuration:

      Var(f | ·) ≤ (Γ_R/3) E(|∇_R f|² | ·).

  Hence ℰ_loc(R) ≥ 3κ/Γ_R.
- (c) Uniformity and scope:
  - uniform in the volume L and in the boundary configuration;
  - valid in all sectors (electric flux and magnetic twist), because no sector projection is used;
  - no clustering assumption.

Proof:
- Set τ = t/κ.
- P is Markov in time. Condition additionally on U_R(±τ).
  - The density of U_R(0) is then ∝ k(x₋, x)·k(x, x₊).
  - k is the Feynman–Kac kernel with the time-dependent potential V_R(·, ω_out(s)).
- Bounds on k:
  - 0 ≤ V_R ≤ M_R gives e^{−τM_R} p_t ≤ k ≤ p_t, with p_t the product heat kernel.
  - Therefore k(x₋, x)/k(x₋, x′) ≤ e^{τM_R} h(t)^{n_R}, and likewise for k(x, x₊).
- Mixing back:
  - Both conditionals in (a) are mixtures of these densities, with weights that do not depend on x (tower property;
    σ(U_{Rᶜ}(0)) ⊂ σ(ω_out)).
  - A mixture keeps the pointwise ratio bound (Lean `mixture_ratio`).
- (b) follows from Holley–Stroock (Lean `holley_stroock`), using the Haar Poincaré constant 1/3 on SU(2)^{n_R}:
  - the first Casimir eigenvalue is 3;
  - the constant tensorizes over links.

Explicit heat-kernel bound:

    |p_t − 1| ≤ ε(t) := Σ_{n≥2} n² e^{−(n²−1)t},   h(t) ≤ (1+ε)/(1−ε).

At t = 1: ε ≤ 0.2023, so h(1) ≤ 1.51.

**Limits.** Optimising over t gives log Γ_R = O(√(N_R n_R)/g²) as g → 0.
- For fixed lattice-size R, the bound is 3κe^{−O(1/g²)}.
- For a region of fixed physical size, |R| ∝ a⁻³, so the bound tends to 0.
- inf_{a,L} ℰ_loc > 0 at fixed physical size therefore does **not** follow from this estimate. That part stays OFFEN; it needs an
  a-uniform multiscale analysis.

## 3. Composition (BEWIESEN) and Maxwell control

**Prop 3.1.** Suppose:
- Var_{Ω²} f ≤ C_BP Σ_R E Var(f | U_{Rᶜ}(0));
- every link lies in at most m regions.

Then gap(K) ≥ 3κ/(C_BP · m · max_R Γ_R) on the whole of Ω⊥ (Lean `compose`). This is the boxed form λ_{r+1} ≥ c★ℰ_loc with
c★ = 1/(C_BP m), and it holds for every r.

Consequences for the G₂ certificate:
- It follows with any V.
- It is BEDINGT on C_BP.

**Maxwell / compact U(1).**
- §2 holds verbatim for U(1): compact group, bounded potential.
- In the massless phase, gap_L → 0. This is ZITAT, for weak coupling (Guth; Fröhlich–Spencer), not re-read.
- Hence C_BP^{U(1)}(L) ≥ 3κ/(mΓ·gap_L) → ∞.

The local step is therefore abelian-blind. The entire gap content of OBL-MIX sits in C_BP. This agrees with T108 §2 and T110 (iv).

## 4. Owner's Knabe criterion with deficit

Setting: Euclidean Wilson measure μ, h_B = I − E_μ[·|U_{Bᶜ}], S = Σh_B, S_J = Σ_{B∈J} h_B, D_J = (δS_J − S_J²)₊.

**Prop 4.1 (BEWIESEN).** On a periodic block lattice:

    S² ⪰ (δ − 4RD/m)S − m⁻⁴Σ_J D_J.

Proof:
- Blocks that are not neighbours have commuting h's: the Markov property with range R gives E_B E_{B′} = E_{B′} E_B. For such pairs
  {h, h′} = 2hh′ ⪰ 0.
- Every h_B lies in exactly m⁴ patches, so Σ_J S_J = m⁴S.
- A non-commuting pair lies in n ≥ (m − R)⁴ patches, and m⁴ − n ≤ 4Rm³ (Lean `patch_deficit`).
- For non-commuting pairs, {h, h′} ⪰ −(h + h′).
- Use S_J² ⪰ δS_J − D_J and sum; the closing algebra is Lean `knabe_deficit`.

**Prop 4.2 (BEWIESEN; structure of the deficit).**
- (i) D_J = f(S_J) with f(s) = (δs − s²)₊ ≤ δs (Lean `deficit_le`). So m⁻⁴ΣD_J ⪯ δS holds for free; ε = δ is trivial.
- (ii) S_J commutes with functions of U outside the patch, so S_J = ∫⊕ S_J^ω and D_J = ∫⊕ f(S_J^ω).
  - Pointwise in ω: D_J ⪯ εS_J ⇔ spec(S_J^ω) ∩ (0, δ − ε) = ∅. This is the boundary-uniform patch gap.
  - The averaged form m⁻⁴ΣD_J ⪯ εS is equivalent to Σ_J⟨F, D_J F⟩ ≤ εΣ_J⟨F, S_J F⟩. It is genuinely weaker: a single bad patch costs
    only m⁻⁴.

**Thm 4.3 (rigorous obstruction: diffusive patch deficit).** Let μ be a Gaussian with precision Q = −Δ_lattice, i.e. the scalar
analogue of the Maxwell control. Take blocks of side b, overlap K, and a patch of side M = mb with Dirichlet data.

Then the patch gap satisfies

    δ_m ≤ Kλ₀/λ_B ≤ K(π²/4)((b+1)/(M+1))² = O(m⁻²),

where λ₀ is the lowest Dirichlet eigenvalue of the patch and λ_B ≥ 4d/(b+1)² the lowest Dirichlet eigenvalue of a block.

Proof:
- On a linear functional ℓ = ⟨c, φ⟩:
  - Var ℓ = cᵀQ⁻¹c;
  - ⟨ℓ, h_B ℓ⟩ = c_BᵀQ_BB⁻¹c_B.
- Take c = Qd with d the lowest Dirichlet mode, and use ‖Q_BB⁻¹‖ ≤ 1/λ_B (Lean `gauss_ratio`).
- The conditional covariance of a Gaussian does not depend on the boundary values. So every fibre S_J^ω has the same spectrum, and the
  averaged deficit equals the pointwise deficit.

Consequences:
- (a) For m > K π² /(16RD) · O(1) we get δ_m < 4RD/m, and the deficit cannot help, because every boundary is equally bad. The Maxwell
  control fails, as it must.
- (b) Deficit weighting only removes **rare** bad boundaries (large fields, T107 trap). It cannot remove the bulk diffusive deficit,
  which is present for every ω.
- (c) Consequently any proof of δ_m − ε > 4RD/m along the continuum trajectory must break the diffusive scaling δ_m ∼ m⁻² inside one
  patch.
  - This requires nonperturbative mass generation at the patch scale mb ≳ ξ.
  - In a perturbative (asymptotically free) regime, the conditional law of a patch of physical size ≪ ξ is near-Gaussian; this part is
    heuristic, not proved for YM.
  - T108 (abelian blindness), T109 (the Ω-average) and T110 (upper bounds only) supply no lower bound on spec(S_J^ω).
  - Separator contraction on slabs is equivalent to the gap (OBLIGATIONS, operator-norm note).
  - So the weighted deficit estimate is **not** derivable from T108–T110 plus separator contraction. Its required input is a
    finite-volume gap at scale ≥ ξ. That input is OFFEN.

## 5. Status

| part | status |
|---|---|
| Var_{Ω²} ≤ C★𝒟 ⇔ gap ≥ κ/C★; a-uniform C★ ⇒ Δ_phys → ∞ | BEWIESEN / BEDINGT (finite Δ) |
| local Poincaré for Ω² conditionals, Γ_R explicit, L-uniform, all sectors | BEWIESEN |
| composition gap ≥ 3κ/(C_BP m Γ); G₂ completion given C_BP | BEWIESEN / BEDINGT (C_BP) |
| C_BP^{U(1)} → ∞ (abelian-blind local step) | BEDINGT (ZITAT massless U(1) phase) |
| Knabe with deficit S² ⪰ (δ−4RD/m)S − m⁻⁴ΣD_J | BEWIESEN |
| D_J fibre structure; averaged ≠ pointwise | BEWIESEN |
| Gaussian patch gap O(m⁻²) < 4RD/m; weighting cannot remove the bulk deficit | BEWIESEN |
| m⁻⁴ΣD_J ⪯ εS with c★ > 0 uniform; inf_{a,L} ℰ_loc > 0 at physical scale; C_BP; OBL-BRIDGE | OFFEN |

## 6. Owner's proposal "Spiral bounds / certificate discovery": S² − δS = Σc_νW_ν*W_ν + E

**Prop 6.1 (BEWIESEN; the owner's implication is correct).** Suppose:
- E = Σ_{B,C} h_B X_{BC} h_C with X_{BC}* = X_{CB};
- sup_B Σ_C ‖X_{BC}‖ ≤ ε.

Then |⟨ψ, Eψ⟩| ≤ Σ‖X_{BC}‖ ‖h_Bψ‖ ‖h_Cψ‖ ≤ εΣ_B‖h_Bψ‖² = ε⟨ψ, Sψ⟩. This is the Schur test, Lean `schur_test`. Hence S² ⪰ (δ − ε)S.

**Thm 6.2 (rigorous obstruction: universal certificates are impossible).** Let a certificate use only:
- the universal relations h_B² = h_B and h_B ≥ 0;
- commutation of non-neighbouring blocks.

Then it certifies δ − ε ≤ 0.

Proof:
- The certificate is an identity in the free algebra modulo these relations, so it holds for every family of projections with the same
  commutation graph.
- That includes two projections at an arbitrary angle θ. On the corresponding 2-dimensional sector, h₁ + h₂ has eigenvalue 1 − cos θ,
  which can be arbitrarily small (Lean `free_gap_vanishes`).

Consequently, "the complete noncommutative projector algebra" alone cannot discover a certificate. Every useful certificate needs
**model-specific relations** from μ.

**Prop 6.3 (BEWIESEN; minimal model-specific input).** Let c_{BC} := ‖E_B E_C − E_{B∪C}‖. This is the Friedrichs cosine, i.e. the
ess-sup over the boundary of the conditional maximal correlation between U_{B∖C} and U_{C∖B}.

- Then (h_B + h_C)² ⪰ (1 − c_{BC})(h_B + h_C). Proof via the 2×2 sector decomposition of two projections (Lean `two_proj`).
- Equivalently {h_B, h_C} ⪰ −c_{BC}(h_B + h_C). Prop 6.1 then gives

      S² ⪰ (1 − D·max c_{BC}) S,

  i.e. δ = 1, ε = D·c with X_{BC} = local terms.
- So the Schur certificate needs D·c < 1: a block-pair maximal correlation uniformly below 1/D.

**Cor 6.4 (status of the input).**
- c_{BC} is a separator contraction across the overlap B ∩ C. In the operator-norm note (OBLIGATIONS) the slab version is exactly
  ρ = e^{−wΔ}.
- D·c < 1 therefore requires an overlap width w ≳ log D/Δ, i.e. knowledge of the gap at the overlap scale. Gaussian control: for a
  massless field, c → 1 as w/b and the patch grow (cf. §4, O(m⁻²)).
- Deeper SDP hierarchy levels (ZITAT; owner reference Rai et al., Quantum 2026, not read by me) replace the pair angles with
  Gram matrices of longer words. These are again numerical matrix elements of μ.

**Method constraint (rule conflict, not a mathematical result).**
- Coefficient discovery by regression or SDP needs numerical Gram data of μ, i.e. numerical experiments. That conflicts with the standing
  YM rule.
- scikit-learn is Python; the rule is Rust only.
- I therefore did not train or compute anything.
- Without data, the only certificates that can be derived exactly are those of Props 6.1–6.3. Their input c < 1/D is OFFEN.

| part | status |
|---|---|
| Schur test ⇒ S² ⪰ (δ − ε)S | BEWIESEN |
| universal (free-projection) certificates give δ − ε ≤ 0 | BEWIESEN (obstruction) |
| pair-angle certificate S² ⪰ (1 − D·max c)S | BEWIESEN |
| D·c < 1 uniformly in a, L | OFFEN (≡ separator contraction at overlap scale) |
