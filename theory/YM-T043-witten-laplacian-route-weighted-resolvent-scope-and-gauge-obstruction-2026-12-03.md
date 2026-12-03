# YM-T043 — Witten-Laplacian route (D): weighted resolvent decay, corrected normalisation, gauge obstruction, scope

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT. No numerics used.
Source: owner proposal (route D, 2026-12-03), checked by Claude; adversarial referee: see §5.
Direction control: route D is a sufficient-type sub-route of OBL-BRIDGE (G2: strictly stronger than the gap, §4).

Setting: 4D SU(2) Wilson measure dμ = Z⁻¹e^{−S}dU on G^E, S = βΣ_p v(U_p), bi-invariant product metric.

## 1. Helffer–Sjöstrand representation (BEWIESEN; ZITAT for the method)

- A = ∇*_μ∇ + Ric + Hess S on 1-forms. ∇*_μ∇ is the μ-weighted rough Laplacian −tr∇² + ∇_{∇S}, not the flat one.
- By Bochner, A = dd*_μ + d*_μd ≥ 0. Its kernel is H¹(SU(2)^E) = 0, so A is invertible in finite volume.
- On exact forms, A⁻¹dG = d L⁻¹G with L = d*_μd. Hence Cov(F, G) = ⟨dF, A⁻¹dG⟩_μ.
- For gauge-invariant G, A⁻¹dG is horizontal.
- For U(1), H¹(torus) ≠ 0 and A has harmonic zero modes.

## 2. Weighted conjugation (BEWIESEN, owner; with the sign and normalisation corrected)

- W = e^{−θd(e,A)} acts componentwise, with d the plaquette-graph distance, truncated (1-Lipschitz).
- ∇*_μ∇, the drift and Ric preserve the e-splitting, because each T*_e is a parallel subbundle of the product metric.
- Only the off-diagonal Hessian blocks change. The sinh part is skew, and the cosh part is ≤ J(cosh θ − 1) by Schur,
  where J = sup_e Σ_{e′} sup_U‖H_{ee′}‖. So Re⟨v, WAW⁻¹v⟩ ≥ ⟨v, Av⟩ − J(cosh θ − 1)‖v‖².

**Prop 2.1.** If A ≥ α on **all** 1-forms (WdG is not exact) and J(cosh θ − 1) = α/2, then
|Cov(F, G)| ≤ (2/α)e^{−θd(A,B)}‖dF‖‖dG‖.
- θ = arcosh(1 + α/(2J)) ≈ √(α/J).
- The owner's form 2e^{−θd}√(Var F·Var G) does **not** follow (WIDERLEGT as stated): Poincaré gives
  ‖dF‖² ≥ α·Var F, which points the wrong way.
- A physical decay rate requires α/J ≳ a² (owner). Within this method that is also necessary.
- Gaussian check: α = βa²m², J = 2dβ, θ ≈ am/√(2d).

## 3. Gauge obstruction (OFFEN, genuine)

- The link-dependent weight W destroys horizontality: WdG has vertical components. B = WAW⁻¹ must therefore be
  coercive on vertical forms too.
- There, Hess S(X, X) = ½⟨∇|X|², ∇S⟩ for gauge Killing fields X. This is indefinite and of order √β at typical
  configurations (plaquette angles ~β^{−1/2}), while the needed α is ~βa²m².
- Pointwise Bakry–Émery (Ric + Hess S ≥ α) therefore fails at weak coupling. This is plausible, not proved; the
  O(1) Ricci term loses.
- Possible repairs, all OFFEN:
  - a gauge-covariant weight, constant on site stars (incompatible with varying weights);
  - working on the gauge quotient (O'Neill terms, orbifold singularities at reducible configurations);
  - direct operator-level coercivity on vertical forms.
- Maxwell control: on ℝ^E, Hess S has exact gauge zero modes, so α = 0. After gauge fixing, α = β(2π/L)² → 0.
  Route D fails for Maxwell, as required.

## 4. Scope (G2, G6)

- A ≥ α implies a Poincaré (Langevin) gap ≥ α. By Hodge, spec A = (spec L ∖ {0}) ∪ (the 2-form Witten gap on exact
  2-forms), so A ≥ α is strictly more than Poincaré.
- **Not necessary:** a transfer-matrix gap does not imply a reversible Langevin gap. Example (ZITAT, Thomas; Martinelli):
  low-temperature Ising has exponential decay in the + phase, yet the torus Glauber gap is exponentially small.
  Topological/flux sectors (T040) are the gauge analogue.
- **Relation to OBL-ACYL (heuristic only):**
  - A uniform gap over all boundary conditions is equivalent to strong spatial mixing for finite range at fixed scale
    (ZITAT: Martinelli–Olivieri; Stroock–Zegarlinski).
  - Route D concerns one periodic measure and gives decay in Dirichlet norms, i.e. weak mixing. So route D ⇒ OBL-ACYL
    does **not** follow; "same difficulty" is heuristic.
- **Route C (weighted Dobrushin on the block effective action)** gives strong spatial mixing for block variables, since
  the condition is hereditary and uniform in the boundary conditions (Gross; Künsch). The implication to OBL-ACYL
  additionally needs:
  - existence and decay of the effective action (OFFEN; possibly non-Gibbsian, van Enter–Fernández–Sokal);
  - control of the intra-block conditional measures;
  - a gauge-invariant formulation.

## 5. Status and verification

| item | label |
|---|---|
| HS representation; A invertible (H¹ = 0); horizontal for invariant G | BEWIESEN |
| weighted conjugation; Cov ≤ (2/α)e^{−θd}‖dF‖‖dG‖, θ ≈ √(α/J) | BEWIESEN (on coercivity on all 1-forms) |
| variance form 2e^{−θd}√(Var·Var) | WIDERLEGT as stated |
| coercivity α/J ≳ a² on vertical forms at weak coupling | OFFEN (gauge obstruction) |
| route D necessary for the gap | WIDERLEGT (strictly stronger; Ising analogue) |
| route C ⇒ SSM of block variables | BEWIESEN as an implication, given its hypotheses |

Verification: Claude derived §2 independently; the adversarial referee (2026-12-03) checked E1–E7, supplying the
weighted-Laplacian fix, the sign of W, the horizontality break, the Hodge statement and the Ising example.
