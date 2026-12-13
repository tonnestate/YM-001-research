# YM-T115 — Truncated loop-moment sets: width → 0 at fixed spacing, diagonal schedule, finite-size lower bound, certificate complexity

Date: 2026-12-04.

Task (owner): ε_F(a,N) = sup_{μ,ν∈𝓜_{a,N}} |μ(F) − ν(F)|. Find a certified schedule N(a) with ε_F(a, N(a)) → 0 for a dense algebra of
renormalized observables. Compressed versus exhaustive certificates. T079–T114 are kept unchanged.

Lean: `formal/YM001/TruncationSchedule.lean`. Theorems: width_mono, width_lower, diagonal_schedule. All 3 compile with standard axioms
only.

**Definition.** 𝓜_{a,N} is the set of real assignments to trace polynomials of loops of length ≤ N that satisfy:
- (H1) positivity of the Gram matrices of all products in the truncation (Hermitian and RP), together with |W_C| ≤ 2;
- (H2) the SD equations up to length N, which include E[ℒB] = 0 for B in the truncation;
- the imposed lattice symmetries.

Here ℒ = Σ_e(Δ_e − β∇_eS·∇_e) is the gauge-invariant Langevin generator, reversible for μ_a.

## 1. Exact limit at fixed spacing (BEWIESEN under H1, H2 and classical theorems marked ZITAT)

**Thm 1.1.** Consider a torus of side L/a (finite volume, any twist sector). For every loop polynomial F:

    ε_F(a, N) ↓ 0   as N → ∞.

Proof:
- (i) Monotonicity: the projections of 𝓜_{a,N+1} lie inside 𝓜_{a,N} (Lean `width_mono`).
- (ii) Compactness: every assignment lies in [−2, 2]^{loops}, which is compact in the product topology, and F is continuous. Hence
  ε_F(a,N) ↓ the width over ∩_N 𝓜_{a,N}.
- (iii) Points of the intersection are measures:
  - an element is a positive functional on the gauge-invariant polynomial algebra;
  - loops generate this algebra and separate gauge orbits (Giles 1981, ZITAT), so it is dense in C(X/G);
  - with H1 (Archimedean; Putinar/Riesz, ZITAT) the functional is a probability measure on X/G, lifted to a gauge-invariant measure
    on X.
- (iv) The measure is unique:
  - E_ν[ℒB] = 0 holds on the polynomial algebra, which ℒ preserves and which is a core;
  - so ν is ℒ-invariant (Echeverría / Ethier–Kurtz, ZITAT);
  - ℒ is an elliptic diffusion on a compact connected manifold, so its invariant measure is unique: ν = μ_{a,L}.

**Cor 1.2 (schedule).** For any countable family of renormalized observables {F_{j,a}}, each a loop polynomial at every a, a schedule
N(a) exists with ε_{F_{j,a}}(a, N(a)) → 0 for every j (Lean `diagonal_schedule`).

The schedule is **certifiable**: ε_F(a,N) is an SDP value, so the search "increase N until the dual certificate gives width ≤ δ"
terminates. This is semi-decidable; no rate is given.

**Infinite volume.** ∩_N 𝓜_{a,N} equals the set of ℒ-stationary measures with the imposed symmetries. These are the
translation-invariant (RP) Gibbs states (Holley–Stroock type, ZITAT). Hence:

    ε_F(a, ∞) = 0 for all F  ⟺  uniqueness of that Gibbs state.

This is proved at small β (Dobrushin) and is OFFEN at large β.

## 2. Assessment (the theorem is correct but contains no gap information)

- ε → 0 only says that the SDP reproduces μ_a(F). It makes no statement about convergence of μ_a(F) as a → 0, about the continuum limit,
  or about the spectrum.
- The schedule N(a) is not quantitative: there is no bound on N(a) in terms of a.
- Toward OBL-BRIDGE it is therefore an exact reformulation of "lattice expectations are well defined" and gives no progress on the
  bridge.

## 3. Finite-size lower bound (BEWIESEN)

**Prop 3.1.** For every N and every pair of tori of sides P, P′ > N (any RP-compatible twist):

    ε_F(a, N) ≥ |μ_{a,P}(F) − μ_{a,P′}(F)|.

Torus measures are feasible:
- loops of length ≤ N do not wrap;
- the SD equations are local;
- RP and translation invariance hold.

(Lean `width_lower`.)

**Consequence.** Let F be an observable of physical size ℓ_F. A schedule with ε_F → 0 must satisfy N(a)·a ≥ the physical scale beyond
which the volume dependence of F falls below the target.
- For a theory with a mass gap this scale is ≳ ξ; without one it is unbounded (power law). This step is BEDINGT on the size of
  finite-volume effects, which is not proved.
- So the **genuine certificate complexity** is bounded below by the *physical diameter* N(a)·a ≳ max(ℓ_F, ξ): every dual certificate
  must reach that far.
- The **exhaustive basis** is ≥ 4^{N}/(2N+1) (T114).
- A compressed certificate (SD chains plus SOS terms along a corridor) needs at least ∝ N(a) terms; that lower bound is trivial. A
  polynomial certificate size versus the exponential basis is OFFEN. No upper bound for compressed certificates is proved.

## 4. Status

| part | status |
|---|---|
| ε_F(a,N) ↓ 0 at fixed a, finite volume, every loop polynomial | BEWIESEN (H1, H2; Giles/Putinar/Echeverría ZITAT) |
| diagonal certified schedule N(a), ε → 0 for countable dense family | BEWIESEN (non-quantitative) |
| infinite volume: ε(a,∞)=0 ⇔ uniqueness of the RP translation-invariant Gibbs state | BEWIESEN / uniqueness OFFEN at large β |
| ε_F(a,N) ≥ torus finite-size sensitivity at size N | BEWIESEN |
| N(a)a ≳ max(ℓ_F, ξ) needed | BEDINGT (size of finite-volume effects) |
| quantitative ε_F(a,N); polynomial compressed certificates; any gap information | OFFEN |
