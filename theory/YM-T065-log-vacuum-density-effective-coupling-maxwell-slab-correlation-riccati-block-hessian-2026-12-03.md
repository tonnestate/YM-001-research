# YM-T065 — Log-vacuum density, effective coupling under elimination, Maxwell slab correlation, Riccati link, block-Hessian criterion

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, heuristic, conjecture, G9 labels.
Source: owner derivation (2026-12-03, "Umrechnungsformeln zwischen Vakuumlayern"), checked by Claude. Referee: see §8.
Direction control: §4 is a type-(2) calibration (Maxwell defeats the summable-c_k route for slab splits). §2–§3, §5 are
exact identities (tools). §6 restates the owner's conjecture (non-abelian screening) — not a result. §7 replaces the
sup-diameter criterion (inherits T64-W1) by an L²/Hessian criterion.

## 1. Setting
ν_ℓ = |Ω_ℓ|²dU = e^{−F_ℓ}dU on the configuration manifold of layer ℓ (Haar/Riemannian volume; Ω_ℓ > 0 by
Perron–Frobenius, T060 §7). F_ℓ is statistical, not an energy. J_XY := ∇_X∇_Y F (mixed Hessian) for disjoint X, Y.

## 2. Effective coupling after eliminating W (BEWIESEN; owner)
F_eff(x,y) = −log∫e^{−F(x,w,y)}dw. Then ∇_X F_eff = E[∇_X F | x,y] and, using ∂_y E[g|x,y] = E[∂_y g|x,y] − Cov(g, ∂_y F|x,y):
**J^eff_XY = E[J_XY | x,y] − Cov(∇_X F, ∇_Y F | x,y).** New couplings appear when J_XY = 0 (mediated term); direct and
mediated terms can cancel.

## 3. Gaussian layer (BEWIESEN; owner)
F = ½uᵀQu: Q^eff = Q_{XY-block} − Q_{·W}Q_WW⁻¹Q_{W·} (Schur; same algebra as T058 and the PNP contraction).
For Q_eff = [[A, C],[Cᵀ, B]]: maximal correlation c_XY = ‖A^{−1/2}CB^{−1/2}‖ (equals the top canonical correlation of
Σ = Q_eff⁻¹). Example checked: Q = [[2,.7,0],[.7,1,.7],[0,.7,2]] ⇒ Q_eff = [[1.51,−.49],[−.49,1.51]], c = .49/1.51 =
0.3245, two-block C_AT = 1/(1−c) = 1.4804 (exact by T062 §7).

## 4. Maxwell: macroscopic slab correlation does not vanish (BEWIESEN for free non-compact Maxwell; owner, Claude re-checked)
- Canonical transverse modes: Var q_k = 1/(2ω_k), B_k = k×q_k ⇒ Var B_k = ω_k/2 (ω = |k| in the continuum limit of
  the lattice dispersion at fixed n, L → ∞).
- Observables ∫f(x₁/L)B dx, ∫h(x₁/L)B dx (smeared over the other two directions; transverse polarisation): normalised
  correlation → ρ_∞ = Σ_{n≠0}|n| f̂_n* ĥ_n / (Σ|n||f̂_n|² Σ|n||ĥ_n|²)^{1/2}.
- Σ_{n≠0}|n|e^{2πint} = −1/(2 sin²(πt)) for t ∉ ℤ (from Σ_{n≥1} n cos nθ = −1/(4 sin²(θ/2))). For f, h ≥ 0, ≠ 0 with
  disjoint supports, the numerator = ∫∫f(x)h(y)(−1/(2 sin²π(x−y))) < 0. Hence **liminf_L c_XY(L) ≥ |ρ_∞| > 0** for
  the T062 slab split (X = A^c, Y = B^c, unconditional maximal correlation ≥ correlation of these two observables).
- Consequence: the dyadic route with summable c_k (T064 §1) fails for Maxwell with proportional slab geometry, as G4
  requires. This settles the massless half of the T064 §3 calibration (σ_1 ≥ |ρ_∞| > 0) for this geometry.
- G9 scope: |ρ_∞| < 1, so it does **not** refute c ≤ 1 − δ; the global two-colour route (T062 §7) must fail for Maxwell
  elsewhere (intra-colour tensorisation) — OFFEN. Compact U(1): BEDINGT (Coulomb phase).

## 5. Riccati link between energy and vacuum structure (BEWIESEN; standard)
Ω = e^{−F/2}, HΩ = E_0Ω with H = −(g²/2a)Δ + V ⇒ **V − E_0 = (g²/2a)(¼|∇F|² − ½ΔF)** (ground-state / Riccati equation;
Δ Laplace–Beltrami). Holds for every layer (G4-neutral by itself). It determines F from V implicitly; no explicit F.

## 6. Owner conjecture (conjecture; not a result)
Non-abelian interactions weaken the propagation of collective correlations under recursive block contraction
("global screening"), i.e. E[J|x,y] and Cov(∇_XF, ∇_YF|x,y) compensate systematically in SU(2) but not in U(1).

## 7. Sufficient criterion via mixed Hessian (BEWIESEN as inequality; G5/G9 assessment by Claude)
- Owner: |D(x,x′,y,y′)| ≤ d(x,x′)d(y,y′) sup‖J^eff_XY‖ (integrate the mixed derivative along geodesics, connected
  Riemannian manifolds) ⇒ ε_k ≤ D_X D_Y sup‖J^eff‖, and with T064 §2: c_k ≤ (e^ε − 1)/2. Correct.
- Assessment: this is a sup-norm four-point criterion and inherits T64-W1 (massive Gaussian: diameters ∞, J constant ≠ 0
  — fails despite a gap). For compact blocks the product-metric diameters grow like (ℓ/a)^{3/2} each, so one would need
  sup‖J^eff‖ ≲ 2^{−αk}(a/ℓ)³: far stronger than mixing (G5).
- Calibrated replacement (ZITAT, from memory: Otto–Reznikoff, JFA 243 (2007); Bakry–Émery; Helffer–Sjöstrand
  covariance representation): if on blocks i, Ric_i + Hess_i F ≥ κ_i and ‖J_ij‖ ≤ κ_ij, and the matrix
  (κ_iδ_ij − κ_ij) ⪰ ρ > 0 uniformly in the number of blocks, then ν satisfies PI/LSI with constant ~ρ. This normalises
  the coupling by the block curvature, exactly as c = ‖A^{−1/2}CB^{−1/2}‖ does in §3. G4: for massless Maxwell the
  matrix's bottom eigenvalue → 0 as L → ∞ (fails as required); massive Gaussian passes.
- For YM the block curvature comes from Ric(SU(2)) > 0 plus Hess F — whose control is tied to §5 (differentiate the
  Riccati equation: Γ₂/Bakry–Émery). OFFEN.

## 8. Status
| item | label |
|---|---|
| J^eff = E[J|x,y] − Cov(∇_XF, ∇_YF|x,y) | BEWIESEN |
| Gaussian Schur elimination; c = ‖A^{−1/2}CB^{−1/2}‖; example | BEWIESEN |
| Maxwell slab correlation liminf c ≥ |ρ_∞| > 0 (non-compact) | BEWIESEN; summable-c_k route fails for Maxwell (G4 ok) |
| Riccati V − E_0 = (g²/2a)(¼|∇F|² − ½ΔF) | BEWIESEN |
| sup-diameter criterion | BEWIESEN as inequality; not a viable target (T64-W1, G5) |
| block-Hessian (Otto–Reznikoff-type) criterion for YM, uniform in L and a | OFFEN |
| non-abelian screening | conjecture |

Verification: Claude re-derived §2–§5 and §7 (geodesic bound), added the G5/G9 assessment and the Hessian criterion. Referee: §9.

## 9. Referee corrections (2026-12-03; numerics checked; nothing WRONG in the core, several IMPRECISE)
- **§2.** F ∈ C² (Ω > 0 smooth, finite volume) justifies differentiation under the integral; on the product manifold the
  mixed Hessian is the plain mixed partial.
- **§3.** Stronger: the **whole** canonical-correlation spectrum of Σ = Q_eff⁻¹ equals the singular values of
  M = A^{−1/2}CB^{−1/2} (Σ′ blocks give −M). Gaussian maximal correlation = top canonical correlation (Gebelein/Lancaster).
- **§4 fixes (core OK).** (a) Var B_k = ω_k/2 holds exactly on the lattice. (b) Smearing over x₂, x₃ keeps k_⊥ = 0,
  where B₁ ≡ 0: use a transverse component B₂ or B₃. (c) Kernel identity in the Abel/distributional sense; pointwise use
  needs dist(supp f, supp h) > 0 (slab geometry provides it). (d) **Essential:** f, h ∈ H^{1/2} (Σ|n||f̂_n|² < ∞); sharp
  slab indicators give ρ ~ 1/log L → 0. Convergence ρ_L → ρ_∞ for H^{1/2} data: dominate by 2|sin(πn/L)| ≤ 2π|n|/L plus
  an aliasing bound for sampled f(x/L) (to be written out). (e) Compute on the quotient: k = 0 modes / holonomies removed
  (ν otherwise not normalisable; B does not see them). (f) B is gauge-invariant and measurable inside A^c, so the bound
  holds for c^G (the T062 §7 target). (g) The bound is for the unconditional top-level split; T064's c_k are conditional
  sup_ξ quantities — still no uniform summable sequence exists (top level has c ≥ |ρ_∞| for every L). (h) "|ρ_∞| < 1 so
  c ≤ 1 − δ is not refuted" is IMPRECISE: |ρ_∞| < 1 for one pair is no upper bound on c; whether c^G → 1 is OFFEN.
- **§5.** State the normalisation E² = −Δ (Casimir) for the chosen metric; Ω > 0, C².
- **§7 diameter requirement too strong (G9).** Moving each link along its own geodesic: |D| ≤ diam(SU(2))²·Σ_{i∈X,j∈Y}
  sup‖J_ij‖ — interface-local J scales with area (ℓ/a)², not (ℓ/a)³. G5 verdict stands with the ℓ¹ block-coupling norm.
- **§7 Otto–Reznikoff corrected.** JFA 243 (2007) 121–157 Thm 1 (Menz arXiv:1309.0862; GOVW AIHP 2009 Thm 3): product
  of **Euclidean** spaces; (i) conditionals μ(dx_i|x̄_i) satisfy LSI(ϱ_i) uniformly; (ii) |∇_i∇_jH| ≤ κ_ij uniformly;
  (iii) (ϱ_iδ_ij − κ_ij) ⪰ ϱ ⇒ LSI(ϱ); PI analogue (Otto–Menz). **No convexity required**: replace "Ric_i + Hess_i F ≥
  κ_i" by "uniform conditional LSI/PI(ϱ_i)". Compact Riemannian blocks (SU(2)): extension plausible, **BEDINGT**.
  (ii) is still a sup over configurations (no diameter factor).
- **§7 G4 reason corrected.** Non-compact Maxwell link blocks: ϱ_i = 4 (3D), κ_ij = 1 for links sharing a plaquette;
  Q = 4I + K has gauge zero modes, so (4I − |K|) is not positive at **every** finite L (not "→ 0 as L → ∞"; that belongs
  to a gauge-fixed transverse sector). Massive scalar, single sites: matrix = m² + 2d − adjacency ⪰ m²: passes.
- OBL-BLOCKHESS restated: single-link (or block) conditional LSI/PI uniform along β(a) + uniform κ_ij matrix condition,
  on compact blocks (BEDINGT extension); G5 risk from Hess F ~ 1/g².
