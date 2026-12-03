# YM-T072 — Division-free horizontal projector; reachable limit projectors at U(1)-stabiliser strata

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, OFFEN, ZITAT. Numerics: Claude's cube check (scratch, discovery only).
Source: owner correction (2026-12-03, polynomial system with P as unknown), checked and extended by Claude.
Adversarial referee: §5.
Direction control: tool for OBL-CHI-INF (T070 §4) and mission YM-QUANTUM-BLOWUP-001 WP2/WP3. Not a result under the
acceptance rule.

## 1. Division-free form (BEWIESEN; owner)

Unknowns q_e (|q_e|² = 1), P, X. Conditions P² = P, P* = P, D_U*P = 0, tr P = 3(|E| − |V|). On the regular stratum
dim ker D_U* = 3|E| − 3|V|, so Ran P ⊆ ker D_U* with equal dimension forces P = P_hor(U), uniquely. Then
χ_U(X) = tr(C_X P C_X*), C_XY = S_U*[X,Y]. All conditions are polynomial. This complements T070 §6 ("rational in U
alone"): lifting P as an unknown removes the division.

## 2. Two additions needed at singular U (BEWIESEN; Claude)

- At a singular U₀ (dim ker L = k > 0) the system admits every orthogonal projector of rank 3(|E|−|V|) inside
  ker D*_{U₀} (a Grassmannian). The direction must then satisfy **PX = X**, not only D*X = 0.
- Only limits of regular configurations count (owner). By the curve selection lemma (ZITAT Milnor, semialgebraic sets)
  every such limit is reached along an analytic arc U(t) → U₀.

## 3. First-order limit projectors at U(1)-stabiliser points (BEWIESEN at first order; numerically confirmed)

Let U₀ have stabiliser exactly U(1): in a Cartan gauge all U_e ∈ exp(ℝT₃) (generic), ker L_{U₀} = span{φ₀ ≡ T₃}. Take
U_e(t) = exp(tξ_e)U_e with ξ ∈ ker D*_{U₀}.
- D_{U(t)}φ₀ = t·D′φ₀ + O(t²), (D′φ₀)_e = −[ξ_e, Ad(U_e)T₃] = [T₃, ξ_e] (Ad(U_e)T₃ = T₃).
- ad_{T₃} preserves ker D*_{U₀} (T069 §7), so w = [T₃, ξ] is horizontal at U₀; it is non-zero iff ξ has an off-Cartan
  component. Then Ran D_{U(t)} → Ran D_{U₀} ⊕ ℝw and
    P′ = P_hor(U₀) − ŵŵ*, ŵ = w/|w|.
- ad_{T₃} acts as a 90° rotation on the off-Cartan part, so **every off-Cartan unit horizontal ŵ occurs**. Reachable
  first-order limits at U₀ = {P_hor(U₀) − ŵŵ* : ŵ off-Cartan, horizontal, unit}, a compact family.
- Limit coefficient for X ∈ Ran P′: χ′(X) = χ_{U₀}(X) − ‖S*[X, ŵ]‖².
- Numerical check (cube, random Cartan U₀, rank P_hor(U₀) = 13, t = 10⁻⁴): ‖P_hor(U(t)) − P′‖ ≈ 3–5·10⁻⁴ (O(t));
  limit χ_min ∈ [1.28, 1.51] versus 1.72 on the full hor(U₀). No zero.

## 4. Open

- Arcs whose off-Cartan part vanishes to first order: the leading off-Cartan term plays the role of ξ (expected, not
  proved).
- Centre/trivial points (k = 3): first-order removed space span{[φ₀, ξ] : φ₀ ∈ su(2)}, generically 3-dimensional; to be
  worked out.
- OBL-CHI-INF at U(1) points reduces to: min over ŵ and unit X ∈ Ran P′ of χ′(X) > 0, a compact finite-dimensional
  problem.

| item | label |
|---|---|
| division-free system determines P_hor on the regular stratum | BEWIESEN |
| at singular U: PX = X required; only arc limits count | BEWIESEN / ZITAT |
| first-order limit projectors at U(1) points: P_hor(U₀) − ŵŵ*, all off-Cartan ŵ | BEWIESEN (first order) |
| χ′ = χ_{U₀} − ‖S*[X,ŵ]‖², positive in cube samples | numerics only |
| higher-order arcs, k = 3 points, OBL-CHI-INF | OFFEN |

Verification: Claude derived §2–§3 and checked §3 numerically. Referee: §5.

## 5. Referee corrections (adversarial referee, 2026-12-03)

Nothing WRONG. Fixes:
- **§1.** X ∈ Ran P is part of the system. "Regular" (det L_U ≠ 0) is an open semialgebraic condition, not an equation.
  rank D_U = 3|V| on the regular stratum; the centre acts trivially under Ad, so there is no stabiliser issue.
- **§2.** Citation: the set {(U,P): …, det L_U > 0} is semialgebraic; curve selection by Bochnak–Coste–Roy Thm 2.5.5
  (continuous Nash arc, analytic after t = s^q) or Milnor Lemma 3.1. For OBL-CHI-INF arcs are not needed: compactness
  of (U,P,X) and continuity of tr(C_X P C_X*) give inf over regular U of χ_min ≥ min over closure points.
- **§3 hypothesis.** Delete "generic": the condition used is k = dim ker L = 1 (holonomy in a torus, not central;
  includes O(2) Ad-stabiliser cases such as all rotations by π).
- **§3 proof (written out).** Degenerate perturbation: λ₁ = 0, λ₂ = ‖P_hor(U₀)[T₃,ξ]‖², φ₁ = −L₀^†D₀*[T₃,ξ], so
  D(t)φ(t)/t → P_hor[T₃,ξ]; the other 3|V|−1 directions converge to Ran D₀ by the spectral gap of L₀ there; U(t) is
  regular for small t ≠ 0 since λ_min ≈ t²|w|². For arbitrary ξ, ŵ ∝ [T₃, P_hor ξ], so ξ ∈ ker D* is w.l.o.g.
- **§3 reachable set.** ker D*_{U₀} = H^C ⊕ H^⊥ (edgewise Cartan projector Π_C); ad_{T₃} kills H^C and is orthogonal
  with J² = −I on H^⊥. First-order reachable set = **unit sphere of H^⊥ = ker D*_{U₀} ∩ (T₃^⊥)^E**; vectors with a
  Cartan component are never reached. χ_{U₀} in χ′ is the trace over the full (3(|E|−|V|)+1)-dimensional H₀.
- **§4.** "Leading term of P_hor(U₀)[T₃,·] applied to the gauge-fixed arc"; a purely vertical off-Cartan first order is
  pure gauge and the effective ŵ comes from second order. Referee numerics (cube) support the conjecture **every arc
  limit at a k = 1 point is P₀ − nn* with n ∈ S(H^⊥)** (OFFEN; hint: Π_C and ad_{T₃} commute with every operator at U₀).
  If proved, OBL-CHI-INF at k = 1 points is exactly: min over n ∈ S(H^⊥), unit X ∈ H₀ ∩ n^⊥ of χ′ > 0.
