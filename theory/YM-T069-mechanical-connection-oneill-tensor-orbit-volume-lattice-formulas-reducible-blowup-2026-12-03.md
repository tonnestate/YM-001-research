# YM-T069 — Mechanical connection on the KS link space: O'Neill tensor, orbit volume, blow-up at reducible configurations

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, heuristic. No numerics.
Source: owner derivation (2026-12-03, "mechanische Zusammenhangsform"), checked by Claude. Adversarial referee: pending.
Direction control: finite-lattice geometric identities (tools for T066/T067, branch "quotient Bakry–Émery"). Under the
acceptance rule not a result; §4 is a conditional exclusion of a concrete route, §5 a new local fact.

Setting: spatial lattice, degree 6, links U_e ∈ SU(2), gauge action U_e ↦ g_xU_eg_y⁻¹, right trivialisation
δU_e = X_eU_e, bi-invariant metric (Ric = ½, T066). (D_Uφ)_e = φ_x − Ad(U_e)φ_y, L_U = D_U*D_U,
(S_Uφ)_e = φ_x + Ad(U_e)φ_y. Regular stratum: ker L_U = 0 (no covariantly constant φ).

## 1. Projection and connection form (BEWIESEN; owner)

Vertical = Ran D_U, horizontal = ker D_U*, P_hor = I − D_UL_U^†D_U*. The mechanical connection is ω = L_U^†D_U*
(Lie-algebra valued at the vertices), ω|_hor = 0.

## 2. O'Neill tensor (BEWIESEN up to sign convention; owner, Claude re-derived)

For X, Y horizontal at U: A_XY = ½𝒱[X̃,Ỹ] = −½D_U dω(X,Y), and at U the terms d(L^†) ∧ D* vanish (D*X = D*Y = 0).
With constant right-trivialised extensions: X(D*Y) − Y(D*X) = 2Σ_{e→y}Ad(U_e⁻¹)[X_e,Y_e], and the bracket of
right-invariant fields is −[X,Y] edgewise. Summing: dω(X,Y) = L^†S_U*[X,Y], so
  A_XY = ∓½D_UL_U^†S_U*[X,Y], ‖A_XY‖² = ¼⟨b, L_U^†b⟩, b = S_U*[X,Y]
(L^†LL^† = L^†). The overall sign depends on the bracket convention; norms do not.

## 3. Bounds (BEWIESEN)

- ‖D_Uφ‖² ≤ 2Σ_e(|φ_x|² + |φ_y|²) = 12‖φ‖², so 0 ⪯ L_U ⪯ 12I and ‖A_XY‖² ≥ ‖P_{Ran L}b‖²/48 (on the regular
  stratum Ran L = everything). With an orthonormal horizontal basis Y_i: 2Σ_i‖A_XY_i‖² ≥ χ_U(X)/24,
  χ_U(X) = Σ_i‖S_U*[X,Y_i]‖² = ‖S_U* ad_X P_hor‖²_HS.
- U(1): ad = 0, so A ≡ 0 (G4 correct).
- Caveat: S_U* has a large kernel (9N → 3N), so [X,Y] ≠ 0 does not give b ≠ 0. χ_U(X) > 0 for all horizontal X ≠ 0
  is OFFEN.
- Scale: for unit X, χ_U(X) = O(1) in lattice-metric units; the bound with λ_max = 12 keeps only the UV end of L_U.

## 4. Orbit volume and the Lott identity — no double counting (BEWIESEN / ZITAT)

- The orbit map φ ↦ D_Uφ gives orbit volume J(U) = c·√det L_U on the regular stratum; the pushed-forward vacuum
  measure has F_phys = F − ½log det L_U (owner). For U(1), L_U is the U-independent graph Laplacian, so J is constant.
- (log J)″ = ½Tr(L⁻¹L″) − ½Tr((L⁻¹L′)²) along a horizontal geodesic (owner); this alone has either sign.
- **Correction (Claude).** In O'Neill's formula for Ric^B the mean-curvature term of the fibres is −Hess-type in log J.
  For the weighted quotient it combines with Hess(−log J) (ZITAT Lott, Comment. Math. Helv. 78 (2003)):
    Ric^B + Hess^B F_phys = (Ric + Hess F)|_hor + 2|A_X|² + Σ_j|T_{V_j}X|².
  So the orbit-volume term is not a third independent contribution. It is already inside R^B (T066 §7), and the net
  quotient correction is ≥ 0. This is the precise form of the owner's "nicht doppelt zählen".

**Conditional exclusion (BEDINGT, extends T066 §7).** The extra terms are O(1) in lattice-metric units. A pointwise
bound R^B ≥ ρ > 0 with fixed ρ gives Δ_phys ≥ κρ = ρg²/(2a) (T066 §2 min formula on the quotient). Along β(a),
a·m_phys ~ e^{−1/(2b₀g²)} ≪ g², so no fixed pointwise quotient bound can hold uniformly (same G5 argument as T066).
The O'Neill terms cannot rescue a pointwise route. They can enter only through integrated or relative bounds (T067 §5).
Rigorous version: a gauge-invariant valley test function with Δ_phys ≤ Cg/(aN) for 1 ≪ N ≪ 1/(aΛ) (valley levels O(g/L), T068 §8); this contradicts Δ ≥ ρg²/(2a) once N > 2C/(ρg) (OBL-VALLEY-UB,
OFFEN; candidate f = N⁻² Σ tr P_x (spatial Polyakov loops); needs liminf Var f > 0 in that window).

## 5. Blow-up at the reducible stratum (BEWIESEN; Claude)

At a reducible U₀ (all U_e in one Cartan U(1)), φ₀ ≡ T₃ is covariantly constant, so λ_min(L_U) → 0 as U → U₀. With
φ_min the corresponding unit eigenvector:
  ‖A_XY‖² ≥ ¼|⟨φ_min, b⟩|²/λ_min(L_U).
At U₀, S_U₀φ₀ = 2T₃ on every edge, so ⟨φ₀, S*[X,Y]⟩ = 2Σ_e⟨T₃,[X_e,Y_e]⟩ = 2Σ_e⟨[T₃,X_e],Y_e⟩. This is non-zero for
horizontal X, Y with off-Cartan components. By continuity **‖A_XY‖² → ∞ as U approaches the reducible stratum**,
while J = c√det L → 0 (quotient measure suppressed). For U(1), b ≡ 0.

Consequence (heuristic): the commuting van Baal valleys (T068 §5) are exactly where the quotient curvature diverges
positively and the quotient measure vanishes, so they are geometrically repelling, not a low-energy channel. A rigorous
statement needs the singular stratum treated separately (owner) and fails to transfer as stated to infinite volume,
where reducible connections have infinite codimension.

## 6. Status

| item | label |
|---|---|
| P_hor, mechanical connection ω = L^†D* | BEWIESEN |
| A_XY = ∓½DL^†S*[X,Y], ‖A_XY‖² = ¼⟨b,L^†b⟩ | BEWIESEN |
| L ⪯ 12I, ‖A‖² ≥ ‖b‖²/48, 2Σ‖A_XY_i‖² ≥ χ/24; A = 0 for U(1) | BEWIESEN |
| χ_U(X) > 0 for all horizontal X | OFFEN |
| J = c√det L, F_phys = F − ½log det L, (log J)″ formula | BEWIESEN (regular stratum) |
| log J is not a separate contribution (Besse 9.36c + orbit mean curvature) | BEWIESEN (§7) |
| fixed pointwise quotient BE bound uniform along β(a) | CONDITIONAL (AF) / INCOMPLETE_METHOD; REFUTED via OBL-VALLEY-UB (§7) |
| ‖A‖² ≥ ¼\|⟨φ_min,b⟩\|²/λ_min → ∞ at the reducible stratum | BEWIESEN |
| valleys repelling | WRONG (§7); valleys UNRESOLVED as channel |

Verification: Claude re-derived §1–§5. Referee: §7.

## 7. Referee corrections (adversarial referee, 2026-12-03)

§1–§3 confirmed (independent re-derivation of dω = L^†S*[X,Y], factor ½, ‖A‖² = ¼⟨b,L^†b⟩, 1/48, 1/24). §2 holds on the
regular stratum only (L^† smooth there). Corrections:
- **§4 identity: BEWIESEN** (not only ZITAT). Besse 9.36c: Ric^M(X,X) = Ric^B − 2|A_X|² − Σ_j|T_{V_j}X|² + ⟨∇_XN,X⟩;
  for orbits of an isometric action N = −∇^hor log J, so the last term is −Hess log J and log J cancels exactly.
  Requires F gauge-invariant and X horizontal. Lott 2003 cited only for the weighted-quotient statement.
- **§4 exclusion.** "Extra terms O(1)" is false near the reducible stratum (§5); the argument does not need it: the gap
  scaling excludes any pointwise R^B ≥ ρ whatever the O'Neill terms are. Labels: pointwise route CONDITIONAL (AF),
  method INCOMPLETE_METHOD; the quotient-curvature mechanism itself is not excluded. Volume requirement L ≳ 1/(a m_phys)
  or the valley window. The valley version excludes any ρ(g) ≫ 1/(gN), and is robust if levels are g^{2/3}/L.
- **OBL-VALLEY-UB criterion.** Needed is a Rayleigh-quotient bound κ∫|df|²dν ≤ (Cg/(aN))·Var_ν f for centred f, not
  just liminf Var f > 0. Once proven: REFUTED for the pointwise route without AF.
- **§5 continuity gap.** At U₀ the horizontal space is one dimension larger; X, Y must also be orthogonal to the limit
  of D_Uφ_min/|D_Uφ_min| (approach-dependent; generically possible). λ_min must be simple (stabiliser exactly U(1));
  at central/trivial U₀ the kernel is 3-dimensional. Existence at U₀: ad_{T₃} preserves ker D*_{U₀}, so Y = [T₃,X] is
  horizontal. Rate ‖A‖² ~ 1/λ_min ~ dist⁻².
- **§5 "valleys repelling": WRONG (wrongful exclusion, G9).** The divergence of R^B and J → 0 are a codimension /
  Jacobian effect of polar coordinates with no dynamical content (harmonic oscillator on su(2)²/SU(2): same blow-up,
  ground state concentrated there). It also contradicts §4 and T068 §8, where valley states are the low-energy channel.
  Replaced by: R^B → +∞ near the reducible stratum; no dynamical conclusion; valleys UNRESOLVED as a channel.
