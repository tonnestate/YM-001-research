# YM-T041 — Centre decomposition limits; slab-variance form of OBL-BRIDGE; reduction to column factorisation; Maxwell control

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, EXTERN BEHAUPTET. No numerics used.
Source: two owner derivations (2026-12-03: "exact topological XOR decomposition" and "4D physical information
contraction"), re-derived by Claude; adversarial referee: see §6. Also corrects T038 Thm 1.1.
Direction control: §1 serves branch B2 of OBL-BRIDGE (G2/G6 check). §2–§4 open a new branch B4, which attacks
OBL-BRIDGE directly.

## 1. Tomboulis SU(2)/ℤ₂ decomposition (ZITAT: Tomboulis; Alexandru–Haymaker) — exactness and limits

**Exactness (BEWIESEN).**
- With a measurable (Borel) section s: SO(3) → SU(2), write U_e = (−1)^{b_e}V_e. Then U_p = (−1)^{(db)_p}V_p, where V_p
  is the ordered product of the sections. In general V_p is not the section of the SO(3) plaquette.
- z = db satisfies dz = 0.
- A continuous section does not exist, because SU(2) → SO(3) is a nontrivial double cover.
- On the torus, z = db covers only the exact cocycles. Closed but non-exact z (the twisted sectors, cf. T040 §4) need
  a separate sum.

**Gauge behaviour (BEWIESEN, referee).**
- A centre gauge transformation g_x = −1 sends b → b + dχ_x and leaves z unchanged.
- A general gauge transformation shifts b by a U-dependent ℤ₂ cochain c, so z → z + dc.
- Hence b is not covariant and z is not gauge-invariant. Only the class [z], vortex linking numbers, and combinations
  such as (−1)^{z_p} tr V_p are gauge-invariant.

**Centre-neutral channels (BEWIESEN).**
- Cov(F, G) = E Cov(F, G | V) + Cov(E[F|V], E[G|V]).
- tr_adj U = |tr U|² − 1 is even under U → −U, so adjoint observables are V-measurable and the first term vanishes.
- So a gap in centre-neutral channels is a property of the V-marginal law. The V-marginal still contains Σ_b exp(…),
  which is how ℤ₂ enters through the marginal. A contraction of the conditional ℤ₂ variables alone cannot give it.
- G2, F₄ and E₈ have trivial centre, so a centre-only mechanism is not universal.
- Consequence for branch B2: centre/vortex disorder can at most be one component. Remains: **OFFEN, hypothesis**.

## 2. Slab-variance form of OBL-BRIDGE (BEWIESEN; equivalence, G2)

**Setting.** K = T̂^{⌈ℓ/a⌉} is Lüscher's positive transfer operator (ZITAT) on gauge-invariant L² of a time slice, at
finite volume. Its ground state Ω > 0 by Perron–Frobenius.
- P f = Ω⁻¹K(Ωf) is reversible with respect to ν = Ω²dU.
- X ~ ν and Y | X ~ P(X, ·) are exactly the slice marginals at times 0 and ℓ of the 4D Wilson Gibbs measure μ.

**Identity.** E Var(f(X) | Y) = ⟨f, (I − P²)f⟩_ν.

**Prop 2.1.**
- "E Var(f(X)|Y) ≥ δ Var_ν f for all f" ⇔ ‖K(1 − Π₀)‖² ≤ 1 − δ.
- This is T033 (T33-P1) with q² = 1 − δ, and it gives Δ ≥ −log(1 − δ)/(2ℓ).
- It is a **reformulation, not a weakening**. All content lies in the inequalities of §3.

## 3. Reduction (A) + (B) ⇒ δ, and its local 4D form (BEWIESEN)

**Prop 3.1 (owner).** Let A₁, …, A_r be colour classes of spatial blocks of fixed size b.
- (A) Var_ν f ≤ C Σ_j E Var(f | X_{A_j^c}).
- (B) E Var(f(X) | Y, X_{A_j^c}) ≥ c E Var(f | X_{A_j^c}).
- Together these give δ ≥ c/(rC). Proof: conditioning on more lowers the expected variance; average (B) over j, then
  insert (A).

Caveats (referee):
- The decomposition has content only when b is fixed independently of L. With a single block, (A) is trivial and
  (B) is δ itself.
- X | (Y, X_{A^c}) is non-local, so blocks of one colour class are not conditionally independent.
- Work on the full link space with Haar measure and gauge-invariant f: σ(X_{A^c}) is not gauge-closed at boundary
  vertices.

**Prop 3.2 (local reformulation, referee; checked by Claude).** Let cyl_j = A_j × ℤ, a column infinite in time, and
let μ be the 4D Wilson Gibbs measure.
- (A_cyl) Var_μ f ≤ C Σ_j E Var_μ(f | F_{cyl_j^c}).
- (B_cyl) E Var(f | F_{cyl_j^c} ∨ X_{ℓ, A_j}) ≥ c E Var(f | F_{cyl_j^c}).
- These imply δ ≥ c/(rC), because Y = X_{ℓ,A_j} ∨ X_{ℓ,A_j^c} and X_{ℓ,A_j^c} ⊂ F_{cyl_j^c}.
- (A_cyl) implies (A).
- Ω is never needed.
- (B_cyl) is a statement about a quasi-one-dimensional column with compact spins and fixed cross-section b. That it
  holds uniformly in the boundary data at fixed β, b, ℓ is **plausible, OFFEN**.
- (A_cyl) is a uniform column factorisation of μ, i.e. spatial strong mixing. **This is where the mass sits** (§4).

## 4. Maxwell negative control (G4)

**Prop 4.1 (BEWIESEN for linear observables of the free massless field, scalar version; Maxwell analogous, referee
confirmed).** For the massless vacuum, (A) fails uniformly:
- Take precision Q = 2|k| and f = ⟨φ, X⟩, with φ L²-normalised at scale R ≫ b. Then Var f = ⟨φ, Q⁻¹φ⟩ ≥ cR.
- Gagliardo form: ⟨g, |k|g⟩ = c∫∫|g(x) − g(y)|²/|x − y|⁴. For g supported in A_j, the complement contains a ball
  of radius ~b at distance ~b from every point, so ⟨g, Qg⟩ ≥ (c/b)‖g‖².
- Hence E Var(f | X_{A_j^c}) = ⟨φ_{A_j}, Q_{A_jA_j}⁻¹φ_{A_j}⟩ ≤ Cb‖φ_{A_j}‖², and the right side of (A) is ≤ Cb.
- Therefore C ≥ cR/b → ∞.
- Additionally, (B) holds with c ~ const only if b ~ ℓ. Then c/C ~ |k|ℓ ~ δ(k) = 1 − e^{−2ℓ|k|} is consistent.
- **The failure therefore sits in (A) / (A_cyl).**

**Massive control (BEWIESEN, Gaussian).** For m > 0, (A) holds for linear observables with C ≤ ‖Q‖/(2m). The b-scale
bump test functions avoid a UV problem at the block boundaries.

**Necessity (OFFEN).**
- A gap gives exponential clustering of ν. But (A) with bounded b is a block heat-bath gap, of strong-spatial-mixing
  type, and weak mixing does not imply it for non-Gibbsian ν.
- So branch B4 is sufficient only, and possibly strictly stronger than the gap (G2).

## 5. Correction to T038 Thm 1.1 (WIDERLEGT in part)

- **What holds:** K ∈ ℓ¹ and hermiticity give K̂(q) = P_⊥(q)K̂(q)P_⊥(q) (purely transverse). Continuity gives
  K̂(0) = 0, so "no local Cartan mass" remains BEWIESEN.
- **The rate claim ‖K̂(q)‖ ≤ C|q| is WIDERLEGT without moments.** Counterexample:
  - K̂(q) = |n(q)|^{1/2}(I − nn*/|n|²) is positive semidefinite and gauge-invariant;
  - K(x) ~ |x|^{−d−1/2} ∈ ℓ¹;
  - yet ‖K̂(q)‖ ~ |q|^{1/2}.
- **Fix:**
  - Σ|x||K(x)| < ∞ gives ≤ C|q|.
  - Σ|x|²|K(x)| < ∞ with reflection symmetry gives ≤ C|q|².
- Source: owner remark; the counterexample is the referee's.

## 6. Status and verification

| item | label |
|---|---|
| Tomboulis decomposition exact; z = db closed; b not covariant, [z] invariant; twisted sectors separate | BEWIESEN |
| centre-neutral channels depend only on the V-marginal; centre-only mechanism not universal (G2, F₄, E₈) | BEWIESEN |
| slab identity; δ-form ⇔ OBL-BRIDGE (q² = 1 − δ) | BEWIESEN (reformulation) |
| (A) + (B) ⇒ δ ≥ c/(rC); (A_cyl) + (B_cyl) ⇒ same, local in μ | BEWIESEN |
| (A) fails for massless field (C ≥ cR/b); holds for massive Gaussian | BEWIESEN (linear observables) |
| (B_cyl) uniform at fixed β, b, ℓ | OFFEN (plausible) |
| (A_cyl) for 4D Wilson, uniform in a and L (spatial strong mixing) | OFFEN — the core of branch B4 |
| gap ⇒ (A) | OFFEN |
| T038: ‖K̂(q)‖ ≤ C|q| from ℓ¹ alone | WIDERLEGT (needs first moment) |

Verification:
- Claude re-derived §1–§4. The Gagliardo bound in Prop 4.1 is Claude's own.
- The adversarial referee (2026-12-03) checked D1–D7:
  - D3 refuted the T038 rate;
  - fixes to D1, D5 and D6 are incorporated above;
  - D7 supplied the local reformulation (Prop 3.2).
