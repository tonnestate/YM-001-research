# YM-T113 — Crossing saturation of block Friedrichs angles: the Schur criterion fails for every box and box-shell cover

Date: 2026-12-04.

Task (owner):
- alternating separated chains;
- separated cube-shell geometries with the adjoint screening of T100;
- ‖K_{XY|W}‖ ≤ 1 − ε, ρ(X₀, X_k) ≤ (1−ε)^k, and sup_B Σ_C c_BC < 1.

T079–T112 are kept unchanged.

Lean: `formal/YM001/CrossingSaturation.lean`. Theorems: re_mul_star, trace_cs, adjoint_from_fund, abs_re_le_norm, markov,
saturated_sum. All 6 compile with standard axioms only.

Notation, as in T112:
- c_BC = ess sup_W ρ(X, Y | W), with X = C∖B, Y = B∖C, W = U_{(B∪C)ᶜ};
- ε_β = (2 log β + 18.5)/β (T112 Lemma 2.1);
- blocks are link sets: a link belongs to a block if both endpoints lie in the closed region.

## 1. Representation-uniform correlation bound (BEWIESEN)

**Lemma 1.1.** Let ρ be a nontrivial irreducible real orthogonal representation of dimension d. Complex or quaternionic representations
are used through their realification. Let f, h be End(V)-valued random variables with:
- E f = 0;
- ‖f‖²_HS = ‖h‖²_HS = d.

Then for every σ-algebra pair, ρ_max(f, h) ≥ |E⟨f, h⟩_HS| / d.

Proof:
- Apply the definition of ρ_max coordinatewise: |Cov(f_i, h_i)| ≤ ρ_max √(Var f_i Var h_i).
- Sum and use Cauchy–Schwarz (Lean `trace_cs`): |tr Γ| ≤ ρ_max √(tr Σ_f tr Σ_h) ≤ ρ_max d.

Remarks:
- No isotropy and no Schur lemma are needed.
- This replaces the SO(4)-Schur argument of T112 Thm 2.2 and covers every channel:
  - fundamental, adjoint, any faithful irreducible representation of any compact G, including centerless SO(3);
  - for SU(2): 1 − χ_adj/3 ≤ (8/3)(1 − χ_f/2) (Lean `adjoint_from_fund`).

## 2. Crossing configuration (BEWIESEN)

**Def.** (B, C) has a *crossing* if there is a vertex v and a coordinate plane (i, j) such that the plaquette p = (v, v+e_i, v+e_i−e_j,
v−e_j) satisfies:
- the link v→v+e_i lies in X;
- the link v−e_j→v lies in Y;
- the other two links lie in W;
- every link incident to v lies in X ∪ Y ∪ Z, with Z = B∩C.

**Thm 2.1 (crossing saturation).** If (B, C) has a crossing, then for every faithful irreducible ρ:

    c_BC ≥ E_μ[χ_ρ(U_p)]/d_ρ ≥ 1 − C_ρ ε_β.

For SU(2): C_f = 1 and C_adj = 8/3.

Proof:
- The gauge transformation at v is a symmetry of μ(·|W), because v carries no W link.
- It acts by left multiplication with ρ(g_v) on f = ρ(U_{v→v+e_i}) and on h = ρ((w·U_{v−e_j→v})⁻¹)^T, where w is the fixed W path.
- Hence E[f|W] = 0, and ⟨f, h⟩_HS = χ_ρ(U_p). Lean `re_mul_star` is the quaternion case.
- Lemma 1.1 gives ρ(X, Y | W) ≥ |E[χ(U_p)|W]|/d.
- Take the ess-sup over W, bound it below by the expectation over W, and use T112 Lemma 2.1. All plaquettes have the same law by
  translation invariance.
- Twist sectors: the bound changes by O(L⁻²), as in T112.

No Markov separation is involved. X and Y interact **directly** through p, whose two other links are frozen by W.

## 3. Every box cover and every box-shell cover has ≥ 24 crossings (BEWIESEN)

**Thm 3.1.** Cover setting:
- B = Π[0, b_i] (lattice box);
- translation lattice Λ = ⊕ s_i ℤ e_i with 1 ≤ s_i ≤ b_i; s_i ≤ b_i is needed to cover;
- the same holds for box shells Π[−R_i, R_i] ∖ Π(−r_i, r_i) with outer corners away from the hole.

Then the 24 neighbours C = B ± s_i e_i ± s_j e_j (i < j) each have a crossing.

Hence

    sup_B Σ_C c_BC ≥ 24(1 − ε_β) ≥ 1   as soon as ε_β ≤ 23/24.

This holds for every β above a fixed value, at every block scale b, uniformly in L, in all sectors and for all G, centerless included
(Lean `saturated_sum`).

Proof, for t = s_i e_i + s_j e_j and v = (b_i at coordinate i, s_j at coordinate j, interior elsewhere); the other sign patterns follow by
reflection:
- v→v+e_i lies in C but not in B, so it is in X.
- v−e_j→v lies in B but not in C, so it is in Y.
- The two remaining links of p have an endpoint with x_i = b_i+1 and x_j = s_j − 1, so they are in W.
- Links incident to v:
  - v−e_i→v is in Y if s_i = b_i, otherwise in Z;
  - v→v+e_j and the links in the other two directions are in Z.
- Shells: near the outer corner the local picture is identical, because the hole is at distance ≥ R − r.

**Cor 3.2 (consequence for the owner programme).**
- The Schur pair-angle criterion fails at weak coupling for **every** box or box-shell cover.
- The reason is ultraviolet. The frame at the crossing vertex is shared, and E χ(U_p)/d → 1. This is independent of the
  block scale, so neither cube-shell separation nor adjoint screening can help.
- Even a perfect separated factor ‖K_{XY|W}‖ ≤ 1 − ε for single-direction or shell-separated pairs leaves the 24 crossing neighbours
  saturated.
- The criterion was written as an ess-sup over W, but the obstruction is not a rare-W effect. By Markov's inequality the typical W
  already gives ρ ≥ 1 − √(C ε_β) (T112 Cor 2.3), so weighting (T111 §4) does not help either.
- Scope:
  - The obstruction concerns the **certificate class**, i.e. pair angles plus the Schur sum. It says nothing about the gap of S: the
    near-parallel pair is a single-plaquette UV mode, whose Rayleigh quotient for S is O(1) (heuristic, not proved).
  - It also holds for compact U(1). It is a gauge-frame effect, not a nonabelian one.

## 4. The separated cube-shell factor (owner's boxed bound)

- **Chain inequality (BEWIESEN).** For a valid Markov chain X₀ – X₁ – … – X_k (each X_{i+1} separates X_i from X_{i+2}, given W):
  ρ(X₀, X_k | W) ≤ Π_i ρ(X_i, X_{i+1} | W). This is T112 §1 applied iteratively.
  - A uniform factor 1 − ε gives (1−ε)^k.
  - With fixed physical separation and k unbounded, this is exponential decay of the conditional maximal correlation, a statement at
    least as strong as clustering.
  - Inside a block of bounded size ℓ, k ≤ ℓ/d stays bounded.
- **‖K_{XY|W}‖ ≤ 1 − ε uniformly in a for a fixed physical shell geometry: OFFEN.**
  - It needs a-uniform control of the conditional law in a bounded physical region, i.e. the continuum limit in a box with boundary.
  - The T100 adjoint screening (s → 3/4) is heuristic and gives no a-uniform bound on ρ.
  - Massless Gaussian check: the factor depends only on the scale-free ratios, so it is < 1 uniformly in a. A bound at fixed
    physical separation d across radii r → ∞ cannot be uniform, because the factor depends on d/r.
- By Cor 3.2 this factor no longer decides sup Σc: the 24 crossing neighbours already make the sum ≥ 1.

## 5. What remains viable

A certificate has to treat crossing pairs **inside** a patch instead of pairwise:
- the Knabe/deficit form of T111, which however carries the diffusive threshold;
- or non-projective, smoothed block operators.

In both cases the input is again a patch gap at scale ≳ ξ (OFFEN). Pair-angle certificates are excluded at weak coupling.

## 6. Status

| part | status |
|---|---|
| ρ_max ≥ \|E⟨f,h⟩_HS\|/d for all representation channels (centerless included) | BEWIESEN |
| crossing saturation c_BC ≥ 1 − C_ρ ε_β | BEWIESEN |
| every box or box-shell cover: 24 crossings, sup Σc ≥ 24(1−ε_β) | BEWIESEN (obstruction) |
| Markov chain inequality ρ(X₀,X_k) ≤ Πρ | BEWIESEN |
| separated shell factor ≤ 1 − ε uniform in a | OFFEN (no longer decisive) |
| sup_B Σ c_BC < 1 along the trajectory | WIDERLEGT for box/shell covers at β with ε_β ≤ 23/24 |
