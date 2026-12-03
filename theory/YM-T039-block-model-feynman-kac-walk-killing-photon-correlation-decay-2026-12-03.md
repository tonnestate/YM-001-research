# YM-T039 — Block model: Feynman–Kac walk representation, annealed killing, decay of the full photon correlations

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT. No numerics used as proof.
Source: MISSION-YM-BLOCKGRAD-001 wave 4 (routes G fkdom, H visits, I κ-scaling; separate adversarial referees: nothing
refuted, constants corrected), checked by Claude. **Scope (T038):** block-model mathematics; contributes to OBL-GLOBAL,
not to 4D (the block model has no Cartan gauge symmetry).

## 1. Matrix → scalar domination for the full multi-site operator (BEWIESEN; G1, H1)

Conditional on all components b ≠ a, the a-field has precision 𝒫 = g⁻²[−d² + 2κg²L⊗I₃ + A] (L graph Laplacian), no linear
term. With w_j = λ_min(A_j): ‖[𝒫⁻¹]_ij(t, s)‖ ≤ 𝒢^w_ij(t, s) := [g²(−d² + 2κg²L + w)⁻¹]_ij(t, s) pointwise (semigroup
domination: e^{−τH₀} = positive scalar kernel ⊗ I₃, ‖e^{−sA}‖ = e^{−sλ_min}, Trotter on Dirichlet windows; T monotone).

## 2. Exact Feynman–Kac walk representation (BEWIESEN; G2, H0)

𝒢^w_ij(t, s)ds = g²∫₀^∞dτ E_{(i,t)}[exp(−∫₀^τ w_{J_r}(B_r)dr); J_τ = j, B_τ ∈ ds], B Brownian in Euclidean time
(generator d²), J an independent continuous-time SRW on sites (rate 2κg² per bond). Expanding in the jumps of J
reproduces the Neumann series including all repeated visits. Combinatorial balance: each step has mass ≤ 1, exactly 1 in
the abelian control (the 2^d walk count is cancelled by the coefficient 1/2); all contraction comes from the killing.
One-directional compositions are ≤ 2^{−d} even for U(1) and prove nothing (G8).

## 3. Space–time small ball and annealed killing (BEWIESEN; G3, G4, H3, H4)

- **Multi-point small ball.** For space–time points with points at the same site ≥ 1 apart in time (adjacent sites and
  equal times allowed): P({w_k < η ∀k ∈ T} ∩ {max B_k ≤ R}) ≤ 2^{|T|}(Rη)^{|T|/2} — sequential Gaussian conditioning,
  majority type per site, no independence. Strengthens T032 Thm 4.1 (no non-adjacency needed).
- **Annealed killing.** E_{J,B}E_field exp(−∫₀^τ w(J_r, B_r)dr) ≤ Ce^{−cτ^{1/5}}, uniformly in n.
- **Walk sums (H).** E(K_s^d1)_i(t) ≤ Ce^{−cd^{3/19}} uniformly in n, ring and open chain: Brownian motion crosses ~d^{1/2}
  time levels, so repeated sites at separated times act like distinct sites. Hence E|(K^dX^a)_i(t)| is summable in d.
  (Independent of and consistent with T037's polynomial route.)

## 4. Decay of the full-measure photon correlations (BEWIESEN; G5–G7)

- Σ_j E Φ_ij(t) ≤ C and E Φ_{i,i+d}(t) ≤ Ce^{−cd^{1/5}} (walk-summed row sums), uniformly in n, i, t.
- **Time decay.** Σ_j ∫_{|s−t|≥D} ‖Cov(X_i^a(t), X_j^a(s))‖ds ≤ Ce^{−cD^{1/3}} under the full ground-state path measure
  (law of total covariance with Dirichlet bridges 𝒞_T; boundary term via the matrix Feynman–Kac cocycle ‖U‖ ≤ e^{−∫w}).
- **Spectral corollary.** For every linear vector Φ = Σ_j c_j(e·X_j^a)Ω: spectral weight of H − E₀ in (0, ε] is
  ≤ Cεe^{−cε^{−1/3}}‖Φ‖², uniformly in n. Linear (photon-channel) observables have no gapless spectral weight beyond this
  super-polynomially small amount. Abelian control: everything fails (A = 0).

## 5. κ-dependence (BEWIESEN; route I, constants corrected)

- H(g, κ) ≅ g^{2/3}H̃(k), k = κg^{2/3}; physical k ~ g^{−4/3} → ∞. Moment exponent c₀/g with c₀ = 2√2/3, κ-independent;
  D̃(k) ≤ C(1+k)³; product bound E Πq ≤ C(k)exp(−c₁min{d, (d/l(k))^{3/7}}) (exponent improved to 3/7), C(k) ≤ e^{C(1+k)^{9/2}}.
- Every zero-momentum internal-symmetry sector: inf_n Gap_n(k) ≤ 4k^{−1/4}(1 + ln k)^{1/2} for k ≳ 70 (constant/domain
  corrected). So no gap uniform in both n and κ (consistent with T036 §3).

## 6. What this gives for OBL-GLOBAL, and what is missing (OFFEN)

- Proved: the photon channel (linear observables of each component) is controlled, annealed, uniformly in n.
- Missing (G9/H6): (a) quenched / operator-norm control (sup over t inside E; inf_t w = 0 a.s.); (b) mean map →
  conditional laws → gap for **nonlinear** observables and the coupling between the three component fields
  (data-augmentation contraction over the components); (c) stretched-exponential rather than geometric rates are
  consistent with a gap only if (b) supplies it; Lifshitz-type rare valley regions bound annealed rates (T038 §4).

| item | label |
|---|---|
| multi-site matrix → scalar Green domination; exact walk representation incl. revisits | BEWIESEN |
| space–time small ball without non-adjacency; annealed killing e^{−cτ^{1/5}}; walk sums e^{−cd^{3/19}} | BEWIESEN |
| time decay of full photon correlations e^{−cD^{1/3}}; spectral weight in (0, ε] ≤ Cεe^{−cε^{−1/3}} (linear observables) | BEWIESEN |
| κ scaling; no gap uniform in n and κ | BEWIESEN |
| quenched control; nonlinear observables; component mixing; full block-model gap (OBL-GLOBAL) | OFFEN |
| transfer to 4D | WIDERLEGT for this model (T038) |
