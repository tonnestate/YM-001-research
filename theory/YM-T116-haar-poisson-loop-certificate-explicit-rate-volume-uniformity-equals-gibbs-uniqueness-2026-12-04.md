# YM-T116 — Haar–Poisson loop certificate: explicit rate ε_F ≤ C_F·r_N(z); volume uniformity ⇔ quantitative Gibbs uniqueness

Date: 2026-12-04.

Task (owner):
- w_N = Σ_{k≤N}(−βA)^k/k!, c_N, the Haar–Poisson equation Δ₀u_N = w_N(F − c_N), and B_e = e^{βA}D_eu_N;
- a certified residual for every admissible functional;
- an explicit schedule, and whether PNP contraction removes the volume dependence.

T079–T115 are kept unchanged.

Lean: `formal/YM001/HaarPoissonCertificate.lean`. Theorems: trunc_exp_defect, gradient_identity, tail_decay, lagrange3, functional_cs.
All 5 compile with standard axioms only.

Setting:
- 4D torus with n = |E| = 4(L/a)⁴ links and |P| = 3n/2 plaquettes;
- Haar measure dU, A = Σ_p(1 − Re U_p) ∈ [0, 2|P|];
- z := X := 2β|P| = 3βn, and r_N(z) = e^z z^{N+1}/(N+1)!;
- F is a gauge-invariant link polynomial with f = ‖F‖_∞, support S_F, per-link spin ≤ j_F;
- κ_F := Π_{e∈S_F} Σ_{j≤j_F} (2j+1)².

**Admissibility (H1′, H2).**
- H1′: ℓ is normalised (ℓ(1) = 1) and gauge invariant, and ℓ(q²) ≥ 0 for every link polynomial q (via gauge averaging, i.e. Gram
  matrices of open Wilson lines), modulo the group relations |U_e|² = 1.
- H2: ℓ annihilates Σ_{e,a}(D_eB − βBD_eA) for the B_e used below.

## 1. Exact construction (BEWIESEN)

- (i) **Polynomial B.** For a polynomial g, Σ_e[D_e(g(βA)D_eu) − βg(βA)D_eA·D_eu] = g(βA)Δ₀u + β(g′ − g)(βA)∇A·∇u
  (Lean `gradient_identity`). The exponential is the only g with g′ = g. With g = T_M := Σ_{k≤M} x^k/k!, the defect is
  g′ − g = −x^M/M! (Lean `trunc_exp_defect`).
  - Therefore B_e := T_M(βA)D_eu_N is the polynomial approximation of e^{βA}D_eu_N.
- (ii) **Haar–Poisson inversion is exact.**
  - Δ₀ is diagonal on the Peter–Weyl basis, with eigenvalue Σ_e 4j_e(j_e + 1) ≥ 3 off the constants.
  - c_N makes the right-hand side Haar-mean-zero. So u_N is a polynomial of the same per-link degree, gauge invariant (Δ₀ commutes
    with gauge transformations).
  - ‖∇u_N‖² = ⟨−Δ₀u_N, u_N⟩ ≤ ‖Δ₀u_N‖²/3.
- (iii) **Residual.** With M = N + 1 and x = βA:

      R := F − c_N − Σ_e(D_eB_e − βB_eD_eA) = (F − c_N)(1 − T_{N+1}(x)w_N(x)) + β(x^{N+1}/(N+1)!)∇A·∇u_N,

  and ℓ(F) − c_N = ℓ(R) for every admissible ℓ.

## 2. Moment bounds from positivity and group relations (BEWIESEN under H1′)

- **(M1) Bounded energy.** 1 − Re U_p = |U_p − 1|²/2 and 1 + Re U_p = |U_p + 1|²/2, using |U|² = 1. Hence x and X − x are SOS.
  - Lukács (ZITAT, classical): a univariate h with |h| ≤ s on [0, X] satisfies s² − h² = σ₀ + xσ₁ + (X − x)σ₂, with σ_i SOS in x.
  - Therefore ℓ(h(x)²) ≤ sup_{[0,X]} h².
- **(M2) Kernel bound.** Let V be a tensor Peter–Weyl space with an orthonormal basis φ_i. Then Σ_i φ_i² = dim V identically, because
  of the addition theorem Σ_{mn}|D^j_{mn}(U)|² = 2j+1, which uses unitarity only.
  - The Lagrange identity (Lean `lagrange3`) gives dim V·‖G‖²_{L²(Haar)} − G² = Σ_{i<j}(G_iφ_j − G_jφ_i)², which is SOS.
  - Hence ℓ(G²) ≤ dim V·‖G‖²_{L²}.
  - For G supported on S_F: dim V = κ_F, independent of the volume.
- **(M3) Cauchy–Schwarz.** |ℓ(hG)|² ≤ ℓ(h²)ℓ(G²) (Lean `functional_cs`).
- **(M4) Taylor bounds.** On [0, X]: |w_N − e^{−x}| ≤ X^{N+1}/(N+1)! = e^{−z}r_N(z) and |T_M − e^x| ≤ r_M(z).
  - Z = ∫e^{−βA} ≥ e^{−X}. If r_N(z) ≤ 1/4 then ∫w_N ≥ (3/4)Z.
  - Consequently |c_N − μ(F)| ≤ (8/3)f·r_N(z), |c_N| ≤ (5/3)f, and ‖w_N‖_∞ ≤ 2.

## 3. Main estimate (BEWIESEN under H1′, H2; Lukács ZITAT)

**Thm 3.1.** If r_N(z) ≤ 1/4, then every admissible ℓ satisfies |ℓ(F) − μ_{a,L}(F)| ≤ C_F(a,L,N)·r_N(z), hence

    ε_F(a,L,N) ≤ 2C_F(a,L,N)·r_N(z),
    C_F(a,L,N) = f·[ 8√κ_F + 8/3 + 19β√n·e^{−z}(N + 2j_F + 4)^{3n/2} ].

Proof:
- Term 1: sup|1 − T_{N+1}w_N| ≤ e^z|w_N − e^{−x}| + |T_{N+1} − e^x|·‖w_N‖_∞ ≤ 3r_N. Combine with M1 and M2 on S_F, where
  ‖F − c_N‖_∞ ≤ (8/3)f.
- Term 2:
  - M1 gives ℓ(h₂²) ≤ (βe^{−z}r_N)².
  - M2 applies on all links. The per-link spin is ≤ (N+1)/2 + j_F + ½, so dim V ≤ (N + 2j_F + 4)^{3n}.
  - Also ‖∇A·∇u_N‖_{L²} ≤ 6√n·‖w_N(F − c_N)‖/√3 ≤ 19f√n, since |∇_eA| ≤ 6.
- Constants are not optimised.

**Explicit rate and schedule.** r_N(z) ≤ e^z(ez/(N+1))^{N+1}. If N + 1 ≥ e³z, then r_N(z) ≤ e^{z−2(N+1)} (Lean `tail_decay`).

Sufficient condition for ε_F ≤ δ:

    N + 1 ≥ max{ e³z,  (3n/2)·log(N + 2j_F + 4) + z + ½log κ_F + log(60βf√n/δ) }.

The minimal such N(a, L, δ) satisfies

    N = O( β(a)(L/a)⁴ + (L/a)⁴ log(L/a) + |S_F| log j_F + log(Z_F(a)/δ) ).

Inputs:
- renormalisation enters only through β(a) and the renormalisation factor f ∝ Z_F(a), logarithmically;
- smeared observables enter through |S_F| ∝ (ℓ_F/a)⁴.

No Langevin gap, clustering or mass gap is used.

## 4. Volume dependence: can PNP contraction remove it? (BEWIESEN — reduction / obstruction)

**Prop 4.1.** Let the truncation contain only non-wrapping loops of length ≤ N. Then 𝓜_{a,L,N} = 𝓜_{a,∞,N} for every L > N:
- the constraints are local;
- RP and translation invariance are the same.

Hence ε_F(a, L, N) = ε_F(a, ∞, N) for L > N. The true width does not depend on the volume. Only the Poisson certificate does, because
it uses global polynomials (degree ∝ n), which wrap the torus.

**Cor 4.2.** The following are equivalent:
- (A) a bound ε_F(a,L,N) ≤ η_F(a,N) → 0 (N → ∞), uniform in L;
- (B) ε_F(a,∞,N) ≤ η_F(a,N).

(B) implies:
- (i) uniqueness of the RP translation-invariant Gibbs state at β(a) (T115 §1);
- (ii) quantitative finite-size control |μ_{a,P}(F) − μ_{a,P′}(F)| ≤ η_F(a,N) for all P, P′ > N (T115 Prop 3.1).

Statement (ii) is a quantitative weak-mixing property. It is open at large β, and it would follow from clustering.

**Consequence.**
- Exact contraction (elimination of intermediate loops) leaves the feasible set unchanged (T114 §2). It cannot alter ε, so it **cannot**
  remove the volume dependence of any certificate without proving (i)–(ii).
- A volume-free explicit rate without mixing input is equivalent to proving quantitative Gibbs uniqueness at all β(a). That is not a
  technical gap of this construction; it is the mixing problem itself.
- At small β, Dobrushin gives (i)–(ii), and a local certificate is possible there.

## 5. Status

| part | status |
|---|---|
| exact identity, polynomial B, exact Haar–Poisson inversion | BEWIESEN |
| moment bounds M1–M4 from positivity and group relations | BEWIESEN (H1′; Lukács ZITAT) |
| ε_F(a,L,N) ≤ 2C_F r_N(z), explicit C_F, explicit schedule N(a) | BEWIESEN (finite physical volume) |
| true width volume-independent for L > N | BEWIESEN |
| volume-uniform rate ⇔ quantitative Gibbs uniqueness and finite-size control | BEWIESEN (reduction); the target is OFFEN at large β |
| any gap / continuum information | none (as in T115) |
