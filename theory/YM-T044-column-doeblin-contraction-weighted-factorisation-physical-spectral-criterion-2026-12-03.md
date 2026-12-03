# YM-T044 — Column Doeblin contraction (fixed a), weighted column factorisation, physical spectral criterion OBL-PHYS

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT. No numerics.
Source: two owner derivations (2026-12-03: "combined proof synthesis" and "observational spectral quotient"), checked by
Claude; adversarial referee: see §5.
Direction control: §1 closes OBL-BCYL **at fixed a only**. §3 replaces the top node OBL-BRIDGE by OBL-PHYS and keeps
OBL-BRIDGE as one sufficient route. Under the acceptance rule this file is a partial closure and a sharpening, not
progress on q_G.

## 1. Column contraction at fixed lattice spacing (BEWIESEN)

**Setting.** Condition on the full link σ-algebra outside a column. Do not use a gauge-invariant exterior σ-algebra:
it is non-local and the factorisation below would be lost.
- The column is a Markov chain in time, nearest-neighbour. Plaquettes that touch exterior links enter only the
  one-slice and two-slice factors.
- J is the oscillation of all plaquettes between two slices that contain a column link, mixed ones included.

**Prop 1.1.**
- P_x(dy) ≥ e^{−2J}μ_{t+1}(dy), with μ_{t+1} the actual conditional marginal of the next slice. Write ε = e^{−2J}.
- Then P = εΠ + (1 − ε)R with μ_tR = μ_{t+1}, and ‖P‖_{L²₀} ≤ 1 − ε.
- Over k steps the bound is (1 − ε)^k; time homogeneity is not needed. The backward chain satisfies the same bound.
- The conditional column law is unique (Doeblin; ZITAT Georgii, Ch. 8).
- Hence c_BCYL ≥ 1 − (1 − e^{−2J})^{2k}, with k = ℓ/a.
- On a periodic time torus, take T = ∞ first, or add the second arc: (1 − ε)^k + (1 − ε)^{T/a − k}.

**Prop 1.2.** Take columns of one colour class that share no plaquette (site distance ≥ 2).
- Given the exterior they are independent.
- Maximal correlation tensorises as a maximum (ZITAT Witsenhausen 1975), so c_BCYL is independent of the volume.

**Scope (BEWIESEN as a statement about the bound).** For a physical cross-section b, J_a ≈ 6β(b/a)³ with β ~ log(1/a).
So c_bound ≈ 2(ℓ/a)e^{−2J_a} → 0 faster than any e^{−C/a}. The worst-case Doeblin bound is useless in the continuum.
It says nothing about the true (B_cyl) constant.

## 2. Weighted column factorisation and collective counter-witnesses (BEWIESEN)

**Prop 2.1 (owner).** Suppose Var F ≤ C* Σ_j E[c_j(ξ)Var(F | F_j)], where c_j(ξ) = 1 − ρ_j(ξ)² is the conditional
(B_cyl) constant (measurable in ξ). Then δ ≥ 1/(rC*).
- The uniform pair (A_cyl), (B_cyl) implies it with C* = C/c, so this hypothesis is weaker.
- This is now the precise form of the open core of branch B4 (**OFFEN**).

**Negative controls.**
- For Gaussian fields c_j does not depend on ξ, so the weighted form gives no extra test there.
- The sharp control is 4D compact U(1) at large β (Coulomb phase, massless). Its spins are compact, so §1 gives
  (B_cyl) at fixed a. Therefore (A_cyl) and the weighted form must fail there.
- **The whole mass content of B4 sits in the spatial factorisation.**

**Prop 2.2 (owner).** A Z with Var Z > 0 that is measurable with respect to every exterior F_j refutes (A_cyl).
- Example: in a non-extremal (mixed-phase) μ, the phase label is a limit of spatial ergodic averages over cyl_j^c.
  So (A_cyl) forces extremality.
- Electric-flux sectors (T040 §4) are eigenvalues of the twist operator, not multiplication operators. They are not
  configuration variables and do not give such a Z.

## 3. Physical spectral criterion OBL-PHYS (BEWIESEN as a reduction; referee-sharpened)

**Prop 3.1.** Suppose ψ_a → ψ in the sense that all transfer moments ⟨ψ_a, T_a^nψ_a⟩ converge (n ≥ 0), and
‖1_{[0,m′)}(H_a)ψ_a‖ → 0 for every m′ < m.
- Then the continuum spectral measure of ψ has no weight in [0, m). This follows from Hausdorff moments and the
  portmanteau theorem on the relatively open set (e^{−ℓm}, 1]. The vacuum component drops out.
- For a **total** family the conclusion is σ(H) ⊆ {0} ∪ [m, ∞) on its closed span.
- On the whole space it additionally needs a unique vacuum (extremal clustering after L → ∞).
- Constants may depend on ψ.

**OBL-PHYS (new top node, OFFEN).** In the fixed limit order, the connected correlations of a total family of local
gauge-invariant observables decay at rate ≥ m > 0 in the continuum, with a unique vacuum.
- By T33-P2 this is the continuum gap on that span.
- OBL-BRIDGE ⇒ OBL-PHYS, given that the moments converge. The converse fails abstractly (lattice low-energy modes whose
  physical overlaps vanish). No SU(2) Wilson instance is proved.
- **Caveat.** OBL-PHYS is weaker, but it gives no lattice handle by itself. The column machinery produces BRIDGE-type
  operator bounds. Moment convergence for all n is the existence of the continuum limit (node E1), an open obligation
  in its own right.

## 4. What remains (exactly one inequality, route-independent)

Per the acceptance rule, the decisive open statement is a uniform physical contraction:
- in route B4: C* < ∞ for renormalised (block-scale) column coefficients c_j(ξ) bounded below along β(a);
- equivalently at the top node: a decay rate m > 0 for a total physical family, uniform along the continuum
  trajectory.

The microscopic contraction exists at every fixed a (§1). It does not survive the passage to physical scale. That
passage (Bałaban UV control → controlled block-scale contraction) is the open core. ZITAT: it is open in the literature.

## 5. Status and verification

| item | label |
|---|---|
| column Doeblin contraction, volume-independent, fixed a | BEWIESEN |
| Doeblin bound degenerates super-exponentially as a → 0 | BEWIESEN (bound only) |
| weighted factorisation ⇒ δ ≥ 1/(rC*); weaker than uniform | BEWIESEN |
| compact U(1) Coulomb: (A_cyl) / weighted form must fail | BEWIESEN (contraposition) |
| exterior-measurable Z refutes (A_cyl); flux sectors are not such Z | BEWIESEN |
| spectral criterion (portmanteau, total family, unique vacuum) | BEWIESEN (reduction) |
| OBL-PHYS | OFFEN (top node) |
| C* < ∞ uniformly in a, L for renormalised coefficients | OFFEN — the open core |

Verification: Claude re-derived §1–§3. The adversarial referee (2026-12-03) checked F1–F6. All hold. It supplied:
- the periodic-time fix, the plaquette-count fix and the separation fix (site distance ≥ 2);
- the compact-U(1) control;
- the mixed-phase example;
- the portmanteau fixes (m′ < m, total family, per-ψ constants, unique vacuum);
- the strictness caveat.
