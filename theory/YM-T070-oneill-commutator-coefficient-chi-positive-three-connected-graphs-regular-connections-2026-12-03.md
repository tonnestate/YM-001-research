# YM-T070 — The O'Neill commutator coefficient χ_U(X) is strictly positive on regular connections of 3-connected graphs

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, EXTERN BEHAUPTET. Numerics: owner's runs and
Claude's checks (scratch scripts, not part of the proof).
Source: owner (2026-12-03: Q₈ enumeration, continuous runs, exact rational counter-witness, theorem with proof sketch),
checked by Claude. Adversarial referee: §6.
Direction control: lemma for the quotient-curvature branch (T066 §7, T069). Under the acceptance rule not a result:
a pointwise O(1) O'Neill term cannot carry the gap (T069 §4/§7, CONDITIONAL). It matters only inside integrated or
relative bounds, and only with constants uniform in the lattice size.

Notation as T069: χ_U(X) = Σ_i‖S_U*[X,Y_i]‖² over an orthonormal basis of H_U = ker D_U*; 2Σ_i‖A_XY_i‖² ≥ χ_U(X)/24.

## 1. Numerics (owner, EXTERN BEHAUPTET; partially reproduced)

- Q₈ cube, 930 regular gauge classes: min χ ≈ 1.0593 (exact rational check). Continuous SU(2): random min ≈ 0.8925,
  near identity ≈ 0.4489, near Cartan ≈ 0.6100; exact rational witness χ/‖X‖² ≈ 0.6698 < 1.
- **χ ≥ ‖X‖² is WIDERLEGT on the continuous configuration space** (owner's exact witness). Note: Ad(Q₈) is the Klein
  group of diagonal sign matrices, so all Q₈ holonomies commute in the adjoint; that sample is highly non-generic.
- Claude (cube, cross-product normalisation of su(2)): at U = I the full χ on the 15-dimensional horizontal space has
  minimum 2.5; on a Cartan connection 1.685; for regular U → I the regular minimum decreases (1.44, 1.26, 1.01, 0.93 for
  ε = 0.3, 0.1, 0.03, 0.01) and appears to converge to a positive limit; near Cartan ≈ 1.31. No zero found.

## 2. Algebraic form of χ = 0 (BEWIESEN; owner, simplified)

χ_U(X) = 0 ⇔ S_U* ad_X vanishes on H_U ⇔ ad_X^T S_U maps vertex space into Ran D_U, i.e.
  for every vertex field w there is φ with [ (S_Uw)_e, X_e ] = (D_Uφ)_e for all e  (owner: C_X = TD_U*).
For fixed U, χ_U is a PSD quadratic form in X on H_U. A zero exists iff det(Gram of χ_U on H_U) = 0 — one polynomial
equation in U alone (no unknowns X, T needed).

## 3. Theorem (BEWIESEN; owner, proof completed by Claude)

**Theorem.** Let G be a simple 3-vertex-connected graph and U a regular SU(2) connection (ker L_U = 0). Then
X ∈ ker D_U*, X ≠ 0 ⇒ χ_U(X) > 0.

**Proof.**
1. Take w = w₀δ_v. Then S_Uw is supported on edges at v, so D_Uφ = 0 on edges not at v: φ|_{G−v} is covariantly constant
   on G − v (connected, since G is 3-connected). Let r_v be the dimension of that space. Fixed subspaces of subgroups of
   SO(3) have dimension 0, 1 or 3, so r_v ∈ {0, 1, 3}.
2. Write everything in v's frame: X̃_e = X_e for e out of v, X̃_e = −Ad(U_e⁻¹)X_e for e into v, and c_e for the
   transported value of a covariantly constant ψ₀ at the far end (with the same sign convention). The edge equations
   become [w₀, X̃_e] = φ_v(w₀) − t(w₀)c_e for all e ∼ v, with φ_v, t linear in w₀ and t ≡ 0 if r_v = 0.
3. **r_v ≤ 1.** For e, f ∼ v: ad_{X̃_f − X̃_e}w₀ = t(w₀)(c_e − c_f) has rank ≤ 1. In su(2), ad_Z has rank 2 for Z ≠ 0
   (owner), so X̃_e = X̃_f =: ξ. **Horizontality (step added by Claude):** (D_U*X)_v = Σ_{e∼v}X̃_e = deg(v)·ξ = 0, so
   ξ = 0 and X_e = 0 for all e ∼ v.
4. **No adjacent pair with r_u = r_v = 3.** Gauge G − v to Ad-trivial. G − u flat: for edges (v,a), (v,b) with a,b ≠ u,
   G − {u,v} is connected (3-connectivity), and the loop through it gives Ad(U_{va}) = Ad(U_{vb}). A gauge at v makes
   them all trivial, so only the edge (u,v) carries a rotation R. Its axis n gives the covariantly constant field φ ≡ n
   (R = I: everything flat). Contradiction with ker L_U = 0.
5. Every edge has an endpoint with r ≤ 1, so X_e = 0 for every edge. ∎

Scope: finite simple 3-connected graphs (the cube; periodic cubic tori with side ≥ 3, which are 6-connected; not the
side-2 torus, which has double edges). Uses only the group algebra and regularity: G8-clean, no vacuum measure, no gap.

## 4. What is open

- **OBL-CHI-INF (OFFEN).** inf over regular U of χ_min(U) > 0 on a fixed graph. On the compact SU(2)^E this reduces to
  the singular strata: as U → U₀, P_hor(U) → a subprojection P′ of P_hor(U₀) (along subsequences), and the limit
  coefficient is ‖S*ad_X P′‖²_HS ≤ χ_{U₀}(X). Need: no X ∈ Ran P′ with S*ad_X P′ = 0. Numerics (§1) suggest a positive
  limit at U₀ = I on the cube.
- **OBL-CHI-UNIF (OFFEN, the relevant one).** A lower bound uniform in the lattice size N. Weak coupling concentrates ν
  near flat connections, i.e. near the singular region where χ_min dips (§1). Without N-uniformity the term does not
  survive L → ∞.
- G4: for U(1), χ ≡ 0. Correct.
- Compensation of R₋ (T067) needs both a horizontal R₋ estimate and an integrated, not pointwise, use (T069 §7).

## 5. Status

| item | label |
|---|---|
| χ ≥ ‖X‖² on continuous SU(2) (cube) | WIDERLEGT (owner's exact witness 0.6698) |
| χ = 0 ⇔ C_X = TD*; ⇔ det of χ on H_U vanishes | BEWIESEN |
| χ_U(X) > 0 for X ∈ H_U \ 0, U regular, G simple 3-connected | BEWIESEN |
| inf_U χ_min(U) > 0 on a fixed graph | OFFEN (numerically supported, cube) |
| lower bound uniform in N | OFFEN |
| PNP blow-up / quantum function | not used; the argument is the SU(2) rank-2 fact and graph connectivity |

Verification: Claude re-derived §2–§3 (completed step 3 with D*X = 0, checked step 4 via 3-connectivity) and ran
independent cube checks (§1). Referee: §6.

## 6. Referee corrections (adversarial referee, 2026-12-03)

Theorem BEWIESEN confirmed; nothing WRONG. Fixes:
- **Step 1.** On the regular stratum D_U is injective, so φ is the unique solution of D_Uφ = [S_Uw, X]; hence φ, φ_v
  and t are linear in w₀ (φ_v is not free). Connectedness of G − v needs only 2-connectivity; 3-connectivity is used in
  step 4 (G − {u,v} connected; minimum degree ≥ 3 gives a neighbour a ≠ u).
- **Step 2.** c_e is the transported ψ₀ without sign flip: c_e = Ad(U_e)ψ₀_y (out), Ad(U_e⁻¹)ψ₀_x (in).
- **Step 3** reads "Case r_v ≤ 1 ⇒ X|_{star(v)} = 0". Step 4 needs "simple": parallel (u,v) edges with different axes
  would defeat it.
- **§2.** Correct factorisation: ad_X^T S_U = D_U T (equivalently S_U* ad_X = T*D_U*). The determinant criterion is
  a rational equation in U (polynomial after clearing powers of det L_U), not a polynomial one.
- **§1.** The threshold "χ ≥ ‖X‖²" is normalisation-dependent (owner's convention; Claude's numbers use the
  cross-product su(2)). Claude's near-I values are single-path values, not minima. Referee, 200 samples each
  (cross-product normalisation): cube random 1.11, ε = 0.3: 0.739, ε = 0.03: 0.729; K₄: 0.458 / 0.338 / 0.291;
  K_{2,4} (only 2-connected): 0.453 / 0.277 / 0.281. No zero found.
- **G9.** K_{2,4} suggests 3-connectivity is sufficient, not necessary. No exclusion of other graphs is implied.
