# YM-T042 — Abelian projection: kinematic disorder does not give decay; OBL-DIS as a necessary condition

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT (cited from memory where marked). No numerics.
Source: MISSION-YM-CONTINUUM-001 wave 6, route bridge (prover plus separate adversarial referee), checked by Claude.
Direction control: this file serves branch B2 of OBL-BRIDGE. It closes the kinematic sub-route as WIDERLEGT (G4).

Setting: 4D SU(2) Wilson theory; n is an adjoint unit field that transforms covariantly; ang_l(n) is the angle between
n(x) and Ad(U_xy)n(y).

## 1. Non-commutativity forces misalignment (BEWIESEN)

**Prop 1.1.** For every loop γ based at x:
2|sin(θ_γ/2)| sin∠(n(x), m_γ) ≤ Σ_{l∈γ} ang_l.
- For two loops whose rotation axes meet at line-angle φ, the larger of the two misalignment sums is ≥ 2|sin(θ/2)|sin(φ/2).
- The bound holds for every n, so for every Gribov copy.
- Abelian control: φ = 0, and the bound is empty.
- At lattice scale θ_γ = O(a²F), so the forced misalignment is only O(a²) per elementary loop.

## 2. Projected flux and the monopole dichotomy (BEWIESEN; the block-scale consequence was overclaimed and is dropped)

- Let H_l = S_l R_l, where S_l is the minimal rotation taking R_l n(y) to n(x).
  - The projected flux θ^H_p is gauge-invariant and independent of the base point.
  - |θ^H_p| ≤ |θ_p| + Σ_{l∈∂p} ang_l.
  - Over a 3-cube, Σ ±θ^H_p = 2πm(c).
- If m(c) ≠ 0, some face has |θ^H_p| ≥ π/3, so it has a large plaquette angle or an O(1) misalignment.

## 3. Kinematic disorder is not a mechanism (WIDERLEGT as a route)

**Prop 3.1 (BEWIESEN, constant corrected by the referee).** Compact U(1), any β, uniformly in L and in the boundary
data: P(m(c) ≠ 0 | outside) ≥ e^{−144β}·|O| > 0, where O is open with positive Haar measure.
- Yet compact U(1) at large β is massless (Coulomb phase; ZITAT from memory: Guth 1980; Fröhlich–Spencer 1982).
- So "a volume-uniform monopole density implies decay" is **WIDERLEGT**.

**Prop 3.2 (BEWIESEN, Gaussian control).** In the g = 0 limit (U(1)³ Maxwell), almost surely:
- colour field strengths in different planes do not commute;
- λ_min(A) > 0;
- misalignment is forced.

Yet for f = |F₁₂^{(ℓ)}|, Mehler's formula gives Cov(f(0), f(x)) ≥ ‖P₂f‖²r(x)², and r is not exponentially decaying.
- So "configuration-level non-commutativity implies decay of the projected Cartan field" is **WIDERLEGT**.

**Prop 3.3 (BEDINGT; perturbative masslessness of the Georgi–Glashow Coulomb photon is cited from memory).**
Commutator energy together with a Higgs-pinned n does not give a Cartan mass either.
- This constrains mechanisms, not OBL-DIS directly, because the projection is a different one.

**Consequence.** Any surviving version of B2 must use the Boltzmann weight itself: running coupling, compactness and
non-summability.

**Correction (referee to the prover; also sharpens T038 §3).** A non-summable gauge-invariant Cartan kernel can also
come from a Higgs-type mechanism of the charged W fields (charge 2 under the residual U(1)). "Only compact flux (monopole
or vortex disorder)" does not follow.

## 4. OBL-DIS (necessary condition; BEWIESEN as an implication)

- Take Θ^H(S), the projected flux of scale-ℓ block plaquettes S at time 0. Its projection field n must be built at time
  zero, either from spatial plaquettes or by 3D spatial flow. A 4D-flow-built n is not a state.
- Define Ψ_k = Σ_S e^{ik·x_S}(e^{iΘ^H(S)} − ⟨e^{iΘ^H(S)}⟩).
- **OBL-DIS:** sup_k ⟨Ψ_k, T̂^{2N}Ψ_k⟩ ≤ q_H²‖Ψ_k‖², with q_H < 1 uniform in a ≤ a₀ and in L.
- OBL-BRIDGE implies OBL-DIS with q_H = q_G (BEWIESEN). The converse is not claimed. Whether OBL-DIS is strictly
  weaker is OFFEN.
- Role: a necessary test channel. It is the Cartan instance of the T041 slab form, restricted to one observable family.

## 5. Status

| item | label |
|---|---|
| misalignment forced by non-commutativity (all Gribov copies) | BEWIESEN |
| gauge-invariant projected flux; monopole dichotomy | BEWIESEN |
| monopole density uniform ⇒ decay | WIDERLEGT (compact U(1) control) |
| configuration-level non-commutativity ⇒ projected Cartan decay | WIDERLEGT (U(1)³ Gaussian control) |
| commutator energy + pinned n ⇒ Cartan mass | WIDERLEGT, BEDINGT on a citation (Georgi–Glashow) |
| OBL-BRIDGE ⇒ OBL-DIS | BEWIESEN |
| OBL-DIS itself | OFFEN |

Verification: the referee checked C1–C7. C1, C5 and C6 were OK. The C2 and C3 overclaims and the C4 constant were
corrected. Claude rechecked the Mehler step and the necessity argument.

Wave 6, route global (block model): off the proof tree (G6, T38-W1). Its results are logged in protocol/RESEARCH-LOG.md
only.
