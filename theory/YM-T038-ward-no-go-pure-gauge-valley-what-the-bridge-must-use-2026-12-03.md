# YM-T038 — Bridge no-go results: lattice Ward identity, pure-gauge Cartan valley, what a 4D mechanism must use

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT. No numerics used as proof.
Source: MISSION-YM-CONTINUUM-001 wave 5 (routes ward, block4d, cartan3d; separate adversarial referees; corrections
applied), checked by Claude. This file decides how OBL-GLOBAL and OBL-BRIDGE relate to 4D Yang–Mills.

## 1. Lattice Ward identity: no local Cartan mass (BEWIESEN)

**Thm 1.1.** Let K be a translation-invariant quadratic kernel on Cartan link variables with K ∈ ℓ¹ (summable), and let
the quadratic form be invariant under a ↦ a + dλ. Then K̂(q)n(q) = 0 with n_μ = e^{iq_μ} − 1, hence K̂(0) = 0: no mass term for long-wavelength Cartan modes. (Correction T041 §5: the rate ‖K̂(q)‖ ≤ C|q|
needs Σ|x||K(x)| < ∞; from ℓ¹ alone it is WIDERLEGT.) (Polarisation gives K dλ = 0; λ = δ₀; continuity.)
- **Consequence for the block model (BEWIESEN).** The T031/T032 Hamiltonian is not invariant under any lattice Cartan
  gauge action: (D1) it gives the pure-gauge longitudinal direction stiffness 2κ(1 − cos q), already in the abelian
  control; (D2) its photon factor is an on-site mass K̂(0) ≥ λ_min(A)/g² > 0 (the diamagnetic term). The missing
  ingredients are parallel transport, the Gauss law and the paramagnetic term that cancels the diamagnetic one (f-sum
  rule). **The T031–T037 block-model results are valid model mathematics but are not 4D statements; a block-model gap
  (OBL-GLOBAL) would not imply a 4D gap.** (T031/T032 never claimed otherwise; T030 §6 had proposed the block model as
  the smallest model containing the obstruction — that proposal is hereby WIDERLEGT as a bridge model.)
- Finite lattice: E₀ is invariant under Cartan background shifts and E₀'' = diamagnetic − paramagnetic (BEWIESEN);
  its q → 0 limit vanishes if the infinite-volume Hessian kernel is ℓ¹ (BEDINGT).
- Heuristic negative control (ZITAT from memory, not used as proof): 4D Georgi–Glashow in the Coulomb phase has the same
  conditional on-site Cartan precision and small-ball structure, and its photon is massless to all orders.

## 2. The flat Cartan valley is pure gauge on contractible blocks (BEWIESEN)

- **Lemma 2.1 (lattice de Rham).** On a contractible cubical complex D, every flat Cartan configuration U_e = exp(θ_e),
  θ_e ∈ 𝔥, U_p = 1, is a gauge transform of the trivial one: dθ takes values in Γ = ker exp|_𝔥, H²(D; ℤ) = 0 and
  H¹(D; ℝ) = 0. On T³ the obstruction is exactly the toron class (𝔥/Γ)³.
- **Cor 2.2.** No gauge-invariant lower bound H_block ≥ Φ(U) − C for a block embedded in the lattice (open, or Dirichlet
  data continuing the background) can grow along the flat Cartan valley: block Hamiltonians at flat Cartan backgrounds
  are unitarily equivalent to the one at the trivial background. The Simon/Lüscher/T016/T031 valley lift exists only for
  torus holonomies (compact, periodic, vanishing on the |Z(G)|³ central flat connections, scaling like 1/L).
- **Cor 2.3.** In infinite volume the only gauge-invariant content of slow Cartan modes is the Cartan field strength F^H.
  A lift quadratic in F^H only renormalises the coupling (ω = (g/g′)|k|, gapless). The quadratic W-fibre over constant
  F^H has a negative direction (Nielsen–Olesen; ZITAT from memory).
- Kept (BEWIESEN): fibre lemmas (Gaussian; rotor −(ε/2)∂² + λ(1 − cos) ≥ min(√(ελ/8), λ/2)); for the Lie-algebra
  zero-mode model, H₀ ≥ (g²/4ℓ)ΣΔ + (1/2ℓ)Σσ_𝔤(X_j), σ_𝔤(Y) = Σ_{α>0}|α(Y)| (per-root constant corrected by the referee:
  the fibre bound lies in [1/2, √3/2]·|α(H)|/ℓ, below the harmonic lift).

## 3. Consequences for OBL-BRIDGE and the energetic blow-up (T035 §3)

- **WIDERLEGT as a bridge mechanism:** any lower bound built from local commutator energy ‖[X, ·]‖² of block variables
  (energetic blow-up, per-block Casimir lift, on-site photon factor) for the long-wavelength Cartan sector — for flat
  modes by §2, at quadratic level for non-flat modes by Cor 2.3 and Thm 1.1.
- **What a 4D mechanism must use (BEWIESEN as logic, content OFFEN).** A gauge-invariant Cartan mass requires a
  **non-summable** (Schwinger-pole type) effective kernel, i.e. non-perturbative disorder of the compact Cartan/centre
  sector (monopoles, centre vortices). ZITAT from memory: 3D compact U(1) is massive at all β (Göpfert–Mack), 4D compact
  U(1) has a massless phase at weak coupling (Guth, Fröhlich–Spencer), strong-coupling gap for every compact G
  (Osterwalder–Seiler). So compactness alone does not suffice in 4D; the non-abelian structure must produce the disorder.
- **Surviving positive pointer (BEWIESEN algebraically, su(2)):** λ_min(A) > 0 ⇔ the transverse components do not
  commute ⇔ non-zero non-abelian field strength. The open 4D route: damp correlations of the abelian-projected Cartan
  field strength F^H by the non-abelian magnetic field of the blocks (OFFEN).
- **Spectral reduction kept (BEWIESEN, T033):** uniform exponential decay for every gauge-invariant F with m independent
  of L, a gives ‖T̂^{⌈ℓ/a⌉}(1 − Π₀)‖ ≤ e^{−mℓ}. What is missing: leaving the 4D Coulomb-type regime at scale ℓ uniformly
  and UV control.

## 4. 3D block model (route cartan3d; model mathematics, BEDINGT/BEWIESEN)

- 3D lattice of blocks: photon factor 12κg²/(12κg² + λ_min(A)); abelian walk sum ≡ 1 (exactly marginal).
- Marginal small ball is not sufficient (fully correlated counterexample: polynomial decay) — the conditional small ball
  H_SB^cond, which the block model proves via its Gaussian Markov structure, is needed.
- Under H_SB^cond and tail hypotheses: E Π_S q ≤ Ce^{−c|S|^{3/8}} (distinct sites), walks sup E W_d ≤ Ce^{−cd^γ} uniform in
  L ≥ 2d + 1, repeated visits included (BEDINGT; 3D exponent uses Faber–Krahn, ZITAT). Range tail corrected:
  P(R_d ≤ r+1) ≤ (23/24)^{⌊(d−1)/(6(2r+1)²)⌋} on ℤ³.
- **Ceiling (BEDINGT on a lower bound for valley regions):** E W_d ≥ exp(−Cd^{3/5}log d) in 3D, exp(−Cd^{1/3}log d) in 1D;
  geometric annealed decay is WIDERLEGT under this hypothesis. The bottleneck is Lifshitz-type rare large valley regions,
  not percolation. Consistent with T037 (polynomial bounds via AM–GM).

## 5. Status

| item | label |
|---|---|
| lattice Ward identity: summable gauge-invariant Cartan kernel has K̂(0) = 0 | BEWIESEN (linear rate needs first moment, T041 §5) |
| block model has no Cartan gauge symmetry; its photon mass is an on-site diamagnetic artefact | BEWIESEN |
| block model as a bridge model for 4D (T030 §6 proposal) | WIDERLEGT |
| flat Cartan configurations on contractible blocks are pure gauge; no valley lift for embedded blocks | BEWIESEN |
| local commutator-energy (energetic blow-up) lower bound for long-wavelength Cartan modes | WIDERLEGT (flat; quadratic level) |
| 4D gap needs non-summable kernel / non-perturbative Cartan-centre disorder | BEWIESEN as logic; content OFFEN |
| damping abelian-projected F^H by the non-abelian magnetic field | OFFEN |

Verification: three adversarial referees. Ward route: C2 OK; C3–C8 overclaims reduced (GG control heuristic; toron 1/L
cited; spectral reduction kept as T033). block4d: B2-3 OK, B2-4/B2-5 gaps closed by unitary equivalence, B2-2 constant
corrected. cartan3d: nothing refuted; B3-6 constant corrected; B3-7/B3-10 relabelled BEDINGT. Claude checked §1 Thm 1.1
and Lemma 2.1 directly.
