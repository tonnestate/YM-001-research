# YM-T203 — R1 via dual variance certificates: gauge vanishing, exact value for deterministic profiles (no ln ℓ), twist identity, and the one-loop target

Date: 2026-12-10. Setting:
- 4D Wilson lattice gauge theory, G = SU(2), pinned boundary links of a block of side ℓ as in R1 (YM-FINAL-PROOF §12).
- D_u is the left-translation field U_l ↦ e^{ε u_l}U_l, for a deterministic Lie-algebra-valued link profile u.
- J(A) := D_A S is the current paired with A. A need not vanish on the pinned links.

Labels: BEWIESEN, EXTERN, OFFEN.

## 1. Unweighted scores vanish for gauge-invariant observables (Lemma 1, BEWIESEN)

- Let F be gauge-invariant and D^a_l the left-invariant derivative of a single unpinned link l = (x, x+μ).
- A gauge transformation g_x at the start site, with x unpinned, maps D^a_l S to Ad(g_x)^a_b D^b_l S and leaves F
  and ν invariant.
- Hence b^a := Cov(F, D^a_l S) satisfies b = Ad(g)b for all g ∈ SU(2). The adjoint representation has no nonzero
  invariant vector, so b = 0.
- Consequently every certificate built from unweighted single-link derivatives gives 0 for gauge-invariant F. The
  owner's suspicion is confirmed.

## 2. The O3 site-rotation family is trivial in gauge theory (Lemma 2, BEWIESEN)

- The O3 test fields rotate the site variables by a profile u_x that vanishes on the pinned boundary.
- Their gauge analogue, rotating at sites, is an infinitesimal gauge transformation, under which S is invariant.
- So D_uS ≡ 0 for u vanishing on the boundary, and the certificate vanishes identically.
- The non-trivial gauge analogue lives on links, D_u with u_l. Its score is the current J(u).

## 3. Deterministic link profiles: exact value of the certificate (Satz 225, BEWIESEN)

Let 𝒰 be the space of deterministic profiles vanishing on the pinned links.

Haar integration by parts gives E[D_uF] = E[F·D_uS] for u ∈ 𝒰.

Left translations satisfy [D_u, D_A] = ±D_{[u,A]}, with the pointwise bracket. Since [u, A] vanishes wherever u
does, E[D_{[u,A]}S] = 0. Therefore:

    b(u) = Cov(J(A), J(u)) = E[D_u D_A S] = Q(A, u),
    M(u, u′) = Cov(J(u), J(u′)) = Q(u, u′),
    where Q(x, y) := E[S″_sym(x, y)], the expected symmetric second variation of S.

Q(u, u) = E[(D_uS)²] ≥ 0 on 𝒰. Hence the supremum over all finite deterministic families is

    sup b^T M⁺ b = ‖P_𝒰 A‖²_Q = sup_{u∈𝒰} Q(A,u)² / Q(u,u),

the Q-orthogonal projection of A onto 𝒰. This is an exact formula. It contains only expectations of local
plaquette functions: S″ is a sum over plaquettes of β times polynomials in A, u and the plaquette matrices.

Consequence for R1:
- At weak coupling the expectations of single plaquettes have one-loop values ⟨½tr U_p⟩ = 1 − O(g²). Their
  deviations near the pinned boundary decay with the distance.
- So Q = β(1 − O(g²))·K + (boundary-local corrections), where K is the classical curl-curl form. The certificate
  carries mean-field (tadpole) renormalisation only and **no ln ℓ term at one loop**.
- Status of the last statement: perturbative, it rests on the absence of a log in one-loop single-plaquette
  expectations; the formula itself is exact.
- Hence **no family of deterministic link profiles can deliver R1** (φ = 0 at one loop).
- The ln ℓ must come from configuration-dependent (covariant, weighted) fields. In [O3] these are the random arrays
  Y_i built from currents, paired via the non-abelian term ½(u_x + u_y)×s_e, which costs the factor 1/2.

## 4. The target is attainable at one loop: twist identity (Satz 226, BEWIESEN; one-loop coefficient EXTERN)

- Let F_A(ε) := −log Z(ε), where Z(ε) is the partition function with the pinned links twisted by e^{εA}.
- Cumulant expansion gives exactly F_A″(0) = E[S″(A,A)] − Var J(A). That is:

      Var J(A) = E[S″(A,A)] − F_A″(0).

- For periodic or unpinned systems, Haar invariance gives F_A ≡ 0. Then Var J(A) = E[S″(A,A)] carries no
  stiffness information. This is why R1 must be pinned.
- With pinning, F_A″(0) is a twist stiffness of Schrödinger-functional type. Its one-loop ln ℓ coefficient is the
  universal b_0, giving 11/(3π²) per e-fold in β for SU(2). This is EXTERN: universality of the one-loop
  coefficient for the SF coupling; source not read here.
- E[S″] is local, as in §3. Hence at one loop the ln ℓ coefficient of Var J(A) itself is 11/(3π²)·c(A), i.e.
  **φ = 1 for the variance**. R1 requires φ > 2/3 (κ = 2) or > 1/2 (κ = 4).
- The [O3]-type loss to φ = 1/2 is a property of the certificate (the Ward coefficient 1/2), not of the variance.
  A 4D certificate must lose at most a factor 2/3.

## 5. Tensor-contraction remark (owner's point 3)

- Exponential interface rank does not imply exponential contraction complexity for all algorithms (T76: EQ_n has
  a small circuit but unfolding rank 2^{n/2}).
- T201/T202 therefore bound only exact time-cut contraction.
- A bound for arbitrary contraction trees would need a cut-rank bound ≥ 2^{c|∂A|} for every balanced region A,
  combined with isoperimetry |∂A| ≥ cL³. OFFEN (refuter's next probe).

## 6. Next step on R1 (specific)

Construct the 4D analogue of the [O3] random arrays Y_i:
- currents J(u_i) weighted by covariant link functions, e.g. W_l = Ad(U_l)·(staple-adjoint);
- with the divergence correction div_Haar W in the score.

Then compute at one loop the ln ℓ coefficient of (Σ E[∂_iJ(A) Y_i])² / Σ E[Y_i Y_j] with the 4D transverse
projector (Σ|k|⁻⁴(δ − k̂k̂) = (3/4)·T_4·δ, T_4 = (8π²)⁻¹ ln ℓ). φ_cert > 2/3 is the success condition.

Not executed in this note.

## 7. Status

| Item | Status |
|---|---|
| Lemma 1 (gauge vanishing of unweighted scores) | BEWIESEN |
| Lemma 2 (site rotations = gauge transformations, certificate 0) | BEWIESEN |
| Satz 225 (deterministic certificate = Q-projection, exact) | BEWIESEN; "no ln ℓ at one loop": perturbative |
| Satz 226 (Var J = E S″ − F″, φ = 1 at one loop for the variance) | identity BEWIESEN; coefficient EXTERN |
| R1 (uniform, non-perturbative), R2, IR_Q, UV_Q, ρ_fib, BF, O1 ψ_F, E1′, (S0′) | OFFEN |

THEOREM A: NOT ESTABLISHED.

## Refuter (2026-12-10) — verdict prototype; corrections (override the text above)
- Lemma 1: holds for links whose start site is interior, i.e. touches no pinned link. Naming: U ↦ e^{εX}U generates
  right-invariant fields. Links at boundary sites vanish only if the pinned data has a full SU(2) stabiliser.
- Lemma 2: correct but tautological. In [O3] the site rotations localise a global symmetry; "analogue" is an
  interpretation.
- Satz 225: the exact formula stands (sup = L²-projection of J(A) onto span{J(u)}).
  - **KILLED:** "Q = β(1−O(g²))K, K the curl-curl form". By Lemma 1, E[D_lS·D_{l′}S] = 0 whenever l and l′ have
    different start sites and l's start site is interior. So Q is site-local (block-diagonal by start site), with
    closed-loop expectations as coefficients. Curl-curl holds only for U(1).
  - The conclusion "deterministic families carry no ln ℓ" therefore holds exactly, not only perturbatively. b(u) ≠ 0
    only for u on links that start at boundary sites.
- Satz 226: the identity stands; F ≡ 0 without pinning stands. Var J(A) is site-local for A on interior links, so the
  log can only come from twists on pinned links.
  - **Downgrade:** "SF type with universal b_0", "coefficient EXTERN" and φ = 1 → OFFEN (perturbative heuristic).
    The SF renormalisability results cover two Dirichlet time slices with periodic space, not a hypercube pinned on
    every face (edges and corners). The twist must carry field strength. c(A) is not normalised against R1.
- Next probes:
  - one-loop F_A″(0) on a fully pinned SU(2) hypercube, ℓ = 4, 8, 16, testing for edge and corner logs;
  - the R1 certificate needs gauge-covariant Y_i.
