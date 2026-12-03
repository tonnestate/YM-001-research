# YM-T058 — Carré-du-champ compiler: exact translation information → energy; closure on loop functionals; LMI form; Hamiltonian bootstrap

Date: 2026-12-03. Labels: BEWIESEN, OFFEN, ZITAT, heuristic, INCOMPLETE_METHOD. No numerics.
Source: owner proposal (2026-12-03, "information–energy compiler" with Γ(F,G) = ½[F*,[H,G]]), checked by Claude.
Adversarial referee: pending.
Direction control: §1–§4 make the owner's compiler exact and identify its limits. §5 turns the gap on any finite
family into a linear matrix inequality in one unknown functional ω and connects it to the bootstrap literature
(OBL-BOOT). No progress on the gap is claimed.

## 1. The translation function (BEWIESEN; owner)

For multiplication observables F, G on L²(G^E) and the KS Hamiltonian H = (g²/2a)Σ_e(−Δ_e) + V(U):
- [V, G] = 0, and [−Δ, G]ψ = −(ΔG)ψ − 2∇G·∇ψ, so ½[F*, [H, G]] = (g²/2a)Σ_e ∇_eF̄·∇_eG =: Γ(F, G)
  (a multiplication operator; the magnetic term enters only through Ω).
- **Sum rule (double commutator, "f-sum rule").** Since H is real and HΩ = E₀Ω:
  ⟨Ω, Γ(F, G)Ω⟩ = ⟨FΩ, (H − E₀)GΩ⟩. Hence K_ij = ⟨Γ(F_i, F_j)⟩_ν is exactly the energy matrix of T054 §2; the
  compiler reproduces it without any manual weight.

## 2. Leibniz rule and its scope (BEWIESEN; correction)

- Γ(FG, J) = FΓ(G, J) + GΓ(F, J) holds because ∇ is a derivation (diffusion generator). Products of loops are
  therefore compiled automatically from the T054 gradient identity (per traversal, so non-simple loops are covered).
- **Correction:** the Euclidean check (Wilson transfer matrix T̂, T054 §3) has a non-local, jump-type Dirichlet form,
  Γ^W(F, G)(U) = ½∫(F(U) − F(V))‾(G(U) − G(V))T̂(U, dV). Leibniz fails there (an extra term
  ∫(F(U)−F(V))(G(U)−G(V))(J(U)−J(V)) appears). The automatic product rule holds on the Hamiltonian side only; the
  Euclidean side needs its own compilation.

## 3. Closure on loop expectations (BEWIESEN)

Let ω(Π_k W(C_k)) := ⟨Π_k W(C_k)⟩_ν be the multi-loop expectation functional.
- By Leibniz, the T054 gradient identity and Mandelstam, every Γ(F_i, F_j) for multi-loop products is a finite
  linear combination of multi-loop products. So K = 𝒦(ω) is **linear** in ω, the second moments M_ij = ω(F̄_iF_j) are
  linear in ω, and Cov = M − μμ† with μ_i = ω(F_i).
- ~~Schur bordering gives an LMI linear in ω~~ **WRONG (withdrawn, §9):** the bordered Schur complement is
  K − mM − mμμ†, not K − m·Cov = K − mM + mμμ†. Cov is matrix-concave in ω, so {ω : K ⪰ m·Cov} is in general
  non-convex. For each fixed c the violation set is convex (a refutation for fixed c is an SDP).
- On a total family (T054 §7), Δ_phys ≥ m ⇔ the true ω satisfies K ⪰ m·Cov for every finite multi-loop family.
  G8: still an equivalent reformulation; its value is that everything is reduced to one unknown functional.

## 4. The four graph operations (BEWIESEN, with one open step)

| operation | exact effect on (G, K) |
|---|---|
| re-sorting | congruence P†GP, P†KP; spectrum of K c = λGc unchanged |
| re-linking | new entries via Mandelstam / T054 gradient identity (exact) |
| extending | bordering; by Cauchy interlacing the lowest generalised eigenvalue can only decrease |
| contracting (restriction) | Rayleigh–Ritz on a subspace: lowest value can only increase; still ≥ Δ, no lower bound on Δ |
| contracting (conditioning, F ↦ E_ν[F\|𝒢]) | Γ does not commute with conditional expectation; controlling the defect is exactly T047 (P_j) / OBL-UV — OFFEN |

The inverse direction {c : c†Kc ≤ εc†Gc} is the spectral subspace below ε (counting function N(ε), T056 §2). As the
owner notes, it is not a reconstruction: the common algebraic source must be kept.

## 5. What the compiler needs: ω under dynamical constraints (Hamiltonian bootstrap)

ω is not free. Exact constraints, all from the actual dynamics or group algebra:
- positivity: M(ω) ⪰ 0 on every finite family (ν is a probability measure);
- group algebra: Mandelstam relations (linear in ω; **not** SU(2)-specific: for real U(1) loops W = cos θ it is the
  cosine addition formula, §9);
- stationarity: ⟨Ω, [H, O]Ω⟩ = 0 and ground-state positivity ⟨Ω, O†(H − E₀)OΩ⟩ ≥ 0 for all O. For multiplication O
  the first is trivial; non-trivial constraints need electric operators O = Σ F_e·E_e, which bring in electric
  moments. **The node set of the hypergraph must therefore include electric observables, not only Wilson loops.**

This is the bootstrap programme: ZITAT Han–Hartnoll–Kruthoff, PRL 125 (2020) 041601 (Hamiltonian matrix QM);
Anderson–Kruczenski, Nucl. Phys. B 921 (2017) (lattice loop equations + positivity); Kazakov–Zheng (2022, lattice
Yang–Mills bootstrap). It resolves the T054 §5 mismatch: stationarity constraints are formulated for ν_KS itself.

**OBL-BOOT (new, OFFEN / INCOMPLETE_METHOD).** A dual (sum-of-squares) certificate showing that every functional ω
satisfying positivity, Mandelstam and Hamiltonian stationarity up to a finite truncation also satisfies the gap LMI
of §3 with m > 0 — uniformly in truncation, L and a. G4: the U(1) feasible set contains gapless functionals in the
Coulomb phase, so a certificate must use a constraint absent for U(1) (Mandelstam, or the non-abelian stationarity
terms). G5: uniformity is the core difficulty; finite truncations give rigorous bounds only at fixed truncation, and
the gap LMI also needs E₀ (only bounds available). G8: an independent energy source in principle (constraints come
from H and the group algebra, not from the gap).

## 6. Status

| item | label |
|---|---|
| Γ(F,G) = ½[F*,[H,G]] = (g²/2a)Σ∇F̄·∇G; ⟨Γ⟩_ν = ⟨FΩ,(H−E₀)GΩ⟩ | BEWIESEN |
| Leibniz on the Hamiltonian side; fails for the Euclidean transfer Dirichlet form | BEWIESEN |
| closure: K linear, M linear, Cov quadratic via μ | BEWIESEN |
| gap on a family ⇔ LMI linear in ω | WIDERLEGT (sign; non-convex, §9) |
| re-sorting / re-linking / extending / restriction effects | BEWIESEN |
| conditioning-type contraction | OFFEN (= T047 (P_j)) |
| hypergraph needs electric nodes for non-trivial dynamical constraints | BEWIESEN |
| OBL-BOOT (uniform dual certificate) | OFFEN / INCOMPLETE_METHOD |

## 7. Joint spectral contraction: Schur complement of the pencil (BEWIESEN; owner, 2026-12-03)

For a finite linearly independent family (G ≻ 0) split into retained R and eliminated S nodes, M(z) = K − zG.
- If M_SS(z) is invertible, Haynsworth inertia additivity (ZITAT Haynsworth 1968) gives
  n₋(M(z)) = n₋(M_SS(z)) + n₋(M_eff(z)), M_eff(z) = M_RR − M_RS M_SS⁻¹ M_SR.
- By Sylvester, n₋(K − zG) = number of generalised eigenvalues (Ritz energies) below z = N_fam(z). So the contraction
  preserves the count exactly, provided eliminated negative directions are counted.
- Isospectrality: z is a Ritz energy iff M_eff(z) is singular (when M_SS(z) is invertible). M_eff is a **rational
  function of z**, not of the form K_eff − zG_eff: the contracted hypergraph is z-dependent. This is the
  Feshbach–Schur (Löwdin) map; iterated over scales it is the isospectral renormalisation group (ZITAT
  Bach–Fröhlich–Sigal, Adv. Math. 137 (1998)).
- **Two-scale form.** Take S = fine (UV) nodes, R = coarse nodes. If M_SS(z) ≻ 0 for all z ≤ m (eliminated nodes have
  no Ritz energy below m relative to their own information), then N_fam(z) = n₋(M_eff(z)): every low-energy direction
  is carried by the coarse nodes. This is T046 (UV/IR) in exact pencil form: the UV condition is M_SS(z) ≻ 0, the IR
  condition is n₋(M_eff(z)) = 0. It creates no mass (owner); G8: equivalent reformulation.
- This complements §4: "contracting" now has three exact meanings — restriction (Rayleigh–Ritz), Feshbach–Schur
  elimination (count-preserving, z-dependent), and conditioning (OFFEN, T047).
- Open: uniform control of M_SS(z)⁻¹ along the family limit (totality, L → ∞, a → 0); finite-family statements give
  lower bounds on Δ only on a total family (T054 §3).

## 8. Reconstruction operator and automatic recovery of both forms after contraction (BEWIESEN; owner, 2026-12-03)

Finite pencil M(z) = K − zG (G ≻ 0), z real, M_SS(z) invertible, R(z) = (I; −M_SS⁻¹M_SR).
- M_eff = R*MR, and MR = (M_eff; 0) (the eliminated block equation holds).
- R′(z) has zero top block, so R′*MR = 0 and R*MR′ = (MR)*R′ = 0. Hence M_eff′ = R*M′R = −R*GR.
- Therefore **G_eff(z) := −M_eff′(z) = R*GR** and **K_eff(z) := M_eff − zM_eff′ = R*KR**: exactly the information and
  energy forms of the reconstructed states Rφ. (Standard Löwdin/Feshbach normalisation identity; ZITAT e.g.
  Bach–Chen–Fröhlich–Sigal, "smooth Feshbach map", J. Funct. Anal. 203 (2003).)
- Consequences (BEWIESEN):
  - G_eff(z) ≻ 0 (R injective), so every eigenvalue branch μ_k(z) of M_eff(z) is strictly decreasing between poles,
    dμ_k/dz = −φ_k*G_eff φ_k < 0; zero crossings are exactly the Ritz energies carried by R.
  - Information and energy held by the eliminated components: ΔG(z) = R*GR − G_RR, ΔK(z) = R*KR − K_RR (explicit;
    not sign-definite in general).
  - If M_eff(z)φ = 0 then Rφ is an exact Ritz eigenvector of the full pencil with energy z.
  - Recursive elimination is order-independent (Crabtree–Haynsworth quotient formula, ZITAT), with Haynsworth counting
    of eliminated negative directions at each step (§7); singular blocks (poles of M_eff) must be treated separately.
- Owner's correction to T057 §5 accepted: on the Cartan subgroup the two- and three-channel **determinants** vanish;
  the single-channel energy |∇W|² = [1 − W(A²)]/8 does not.
- Status: a finite-dimensional spectral compiler (contraction + reconstruction preserving both quadratic forms). It
  creates no mass; the open parts are infinitely many channels, the dense G, uniform control of M_SS(z)⁻¹ and the
  continuum limit. Verification: Claude re-derived the identities; the §1–§7 referee does not cover §8.

## 9. Referee corrections to §1–§7 (adversarial referee, 2026-12-03; accepted)

Γ formula, linearity of K and M, re-sort/extend/restrict, the need for electric nodes, Haynsworth/Sylvester,
isospectrality and BFS hold.
- **§1.** The sum rule needs H real *and* Ω real (Ω > 0, T050). F, G need not be real; shorter proof: polarise the
  ground-state identity of T050.
- **§2.** Leibniz with the conjugate-linear first slot: Γ(FG, J) = F̄Γ(G, J) + ḠΓ(F, J). The jump-form extra term is
  −½∫δFδGδJ, and the Markov kernel is the ground-state (Doob) transform Ω(V)T(U,V)/(λΩ(U)) on the Wilson vacuum.
- **§3 (WRONG, withdrawn).** "Gap on a family ⇔ one LMI linear in ω" is false (sign error; non-convex set).
- **§4.** "Conditioning = T047 (P_j)" is a heuristic identification.
- **§5 Mandelstam (WRONG, corrected).** It holds for real U(1) loops (U(1) ⊂ SU(2) diagonally), consistent with T054
  §4. Remaining SU(2)-specific candidates: non-abelian stationarity/commutator terms (m × n, e.g. the T055/T057
  determinants) and Haar structure. Cleaner proof that multiplication data carry no dynamics: every smooth Ω > 0 is
  the ground state of V = E₀ + (g²/2a)ΔΩ/Ω.
- **Citations.** Anderson–Kruczenski NPB 921 (2017) 702; Kazakov–Zheng PRD 107 (2023) L051501 (arXiv 2203.11360).
  Both bootstrap the Euclidean Wilson measure; only HHK-type constraints are formulated for ν_KS. The claim that §5
  resolves the T054 §5 mismatch is overstated.
- **OBL-BOOT (restated).** (a) The target is non-convex: certificates per c, or a non-convex dual. (b) The gap
  condition needs **no** E₀ (K is a pure ν-moment); E₀ = ω(H) enters ground-state positivity, which is quadratic in
  ω — that is the real non-linearity ("needs E₀" was WRONG). (c) Quantifiers: for every finite family there is a
  truncation such that every feasible ω satisfies K ⪰ m·Cov, with m uniform in L and a. (d) Without ground-state
  positivity stationary mixed states are feasible. Status: OFFEN / INCOMPLETE_METHOD.
- **§7.** Only the count lives on R; eigenvectors keep S-components −M_SS⁻¹M_SR c_R. The T046 identification is
  unchecked (heuristic). Haynsworth: LAA 1 (1968) 73–81; counts are strict.
- **Note on §8:** R(z) depends on K and G, hence on ω; G_eff, K_eff are therefore **not** linear in ω.

## 10. Referee corrections to §8 (adversarial referee, 2026-12-03; accepted)

Nothing in §8 is WRONG; the identities M_eff = R*MR, M_eff′ = −R*GR, G_eff = R*GR, K_eff = R*KR, G_eff ≻ 0, the
ΔG/ΔK formulas (ΔG = −G_RS X − X*G_SR + X*G_SS X, X = M_SS⁻¹M_SR, indefinite) and the exact-eigenvector claim (and its
converse) hold.
- The derivative identity needs M_SS(z) invertible on an open interval. Strict decrease of branches holds also at
  degenerate crossings (Rellich: analytic eigenpairs; ordered eigenvalues are Lipschitz and strictly decreasing).
- **"Zero crossings are exactly the Ritz energies" (GAP, qualified):** true away from the S-spectrum. Pencil
  eigenvalues where M_SS is singular are missed; at a singular point of M_SS whose null vector v is annihilated by
  M_RS, M_eff stays finite but (0, v) is a true eigenvector the contraction never sees. The S-pencil spectrum must be
  tracked separately.
- **Order-independence (GAP, qualified):** the Crabtree–Haynsworth quotient formula (Proc. AMS 22 (1969) 364–366)
  needs every intermediate pivot invertible; intermediate steps can create spurious poles that cancel later. The
  total inertia In(M_SS) is order-independent, its split across steps is not.
- **Citations:** Bach–Chen–Fröhlich–Sigal, J. Funct. Anal. 203 (2003) 44–92 treats H − z (G = I); the pencil version
  is better credited to Löwdin partitioning.
- **Cartan remark:** |∇W|² = [1 − W(A²)]/8 holds on all of SU(2) (normalisation X_a = iσ_a/2, W = ½tr).

## 11. Relaxed boundary ("vacuuming the boundary") — z = 0 Schur complement (owner idea 2026-12-03; Claude, elementary)
- Identity (BEWIESEN, standard): for K_SS ≻ 0, inf_v ⟨(u,v), K(u,v)⟩ = ⟨u, K_eff u⟩, K_eff = K_RR − K_RS K_SS⁻¹ K_SR,
  attained at v* = −K_SS⁻¹K_SR u (energy-minimal extension; Dirichlet-to-Neumann map when R is an interface). Work on the
  vacuum-orthogonal subspace, else the constant mode is free.
- **One-sidedness (BEWIESEN).** For block-diagonal G: λ_min(K_eff, G_RR) ≥ λ_min(K, G), because the relaxed energy drops
  ‖v*‖_G². Strict in general: G = I, K = [[1,1],[1,2]] gives K_eff = ½ > (3−√5)/2 ≈ 0.38. So a positive relaxed-boundary
  gap does **not** imply a gap; it can only refute (if it → 0, the true gap → 0).
- Exact version: keep the norm via the pencil, M_eff(z) = M_RR(z) − M_RS(z)M_SS(z)⁻¹M_SR(z) (§7): for M_SS(z) ≻ 0,
  gap ≥ m ⇔ M_eff(z) ⪰ 0 for z < m (Haynsworth). Recursive elimination is isospectral (Bach–Fröhlich–Sigal), so the
  "irreducible residual barrier" after removing all reducible ones **is** the gap: an equivalent reformulation (G8:
  legitimate only if M_eff is estimated independently).
- G4: free Maxwell on a block of side R: the lowest nonzero Steklov/DtN eigenvalue scales ~1/R — the relaxed boundary
  dissolves, as required. For YM the analogous uniform DtN lower bound is an (AT)-type statement: OFFEN.
