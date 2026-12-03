# YM-T055 — Commutator determinant of the local energy matrix; pointwise vs averaged null spaces; plaquette bound and G4

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, OFFEN, heuristic, analogy. Numerics: only floating-point checks of the
identities (2000 random SU(2) pairs; max errors 1e-15; Haar E m₀² = 0.2500), not used as proof.
Source: owner derivation (2026-12-03, "quantitative test of the non-abelian superposition hypothesis"), checked by
Claude. Adversarial referee: pending.
Direction control: §1 is a new exact identity (non-abelian local ingredient). §2–§4 locate exactly what it can and
cannot control (G4, G8). No progress on the gap is claimed.

Notation: K_e(U) is the pointwise local energy matrix at edge e (the owner's "G_e"); G stays the covariance of T054.

## 1. Commutator determinant (BEWIESEN; owner)

For holonomies A = a₀ + i a·σ, B = b₀ + i b·σ based at the shared edge, same orientation (T054 §1):
- K_e(U) = ¼ [[|a|², a·b], [a·b, |b|²]], det K_e = |a × b|²/16.
- W(ABA⁻¹B⁻¹) = 1 − 2|a × b|² (direct quaternion computation).
- Hence **det K_e = [1 − W(ABA⁻¹B⁻¹)]/32**, and, since tr K_e ≤ ½,
  **λ_min(K_e) ≥ det/tr ≥ [1 − W(ABA⁻¹B⁻¹)]/16.**
- U(1)/Cartan: a ∥ b, the commutator loop is trivial, det K_e = 0. The bound is non-abelian only.

## 2. Pointwise vs averaged: what the determinant controls (BEWIESEN; correction)

For a superposition F = Σ c_i W_i with **configuration-independent** c, the energy is
E_ν[Σ_e c†K_e(U)c]. Two consequences:
- **Valid averaged bound (new, non-abelian):** for two channels sharing e,
  E_ν[c†K_e c] ≥ E_ν[λ_min K_e]|c|² ≥ (1/16)·⟨1 − W(ABA⁻¹B⁻¹)⟩_ν |c|².
  The lower bound is the expectation of a single (non-simple) loop: the commutator word, which runs over e four times.
- **Correction to "U(1): complete local cancellation possible".** det K_e(U) = 0 gives a null direction c ⟂ v(U) that
  depends on U. For fixed c the averaged matrix E_ν[K_e] = E_ν[v vᵀ] is non-degenerate whenever the gradient vectors
  are not a.s. proportional. So U(1) does **not** allow complete cancellation for fixed-coefficient superpositions;
  the U(1) value 0 of the bound is a weakness of the bound, not a cancellation. Configuration-dependent coefficients
  c(U) are not linear superpositions: their gradients contain ∇c, and the formula changes.
- **Exact kernel of the averaged energy:** ker E_ν[K] = {c : D_e(U)c = 0 for all e and ν-a.e. U}, i.e. the
  intersection also runs over configurations. For plaquette families it is trivial in **both** groups (the functions
  sin(θ_p/2), resp. the components of m_p, are linearly independent). The owner's ker K(U) = ∩_e ker D_e(U) is right
  pointwise, but the exact-kernel question is G4-blind. The gap question is quantitative: near-kernels of K relative
  to G.

## 3. Rank count at an edge (BEWIESEN, with scope)

In 3 spatial dimensions an edge lies in 4 plaquettes, and ∇_eW ∈ ℝ³, so rank K_e(U) ≤ 3 and a pointwise null
direction always exists for 4 channels. By §2 this null direction is configuration-dependent and does not by itself
produce a low-energy fixed-coefficient state. Whether the bound of §1 extends to 3 spanning channels is OFFEN (§7); it does not extend to the full plaquette star.

## 4. Plaquette-span bound and its G4 status (BEDINGT; G4 FAILS)

- Haar facts (BEWIESEN): ∫|∇_eW(U_p)|²dU = (1 − E m₀²)/4 = 3/16, since E_Haar m₀² = ¼ on S³. For p ≠ q sharing only e,
  E_Haar[∇_eW_p·∇_eW_q] = E[W(PQ⁻¹) − W(U_ePU_eQ)]/8 = 0 (P, Q, U_e independent Haar).
- Owner's bound (BEDINGT on the minorisation): if the joint ν-law of the 13 links of the plaquette star of each e has
  density ≥ ε_{a,g} w.r.t. Haar, then 𝓔(F) ≥ (g²/2a)·4·(3/16)·ε Σ|c_p|² = (3g²ε/8a) Σ|c_p|². The minorisation is
  plausible at finite a via Feynman–Kac with positive heat kernels and bounded magnetic terms (not checked here);
  ε_{a,g} degenerates at weak coupling.
- **G4.** The same argument works for compact U(1) (bounded local interaction, Haar-minorisation). Completed by a
  variance bound Var F ≤ C Σ|c_p|² (summable plaquette covariances), it gives a positive lower bound on the Rayleigh
  quotient over the plaquette span. In the 4D U(1) Coulomb phase the equal-time plaquette covariance decays like
  r^{−8} (free approximation; heuristic), which is summable. So the completed bound would **hold in a massless
  theory**: it is a bound on a non-total family, and by T052 §2.3 / T054 §3 such bounds give no lower bound on Δ.
- Where U(1) softness actually lives: C-odd linear observables (sin θ_p, single photons; absent in SU(2), T053
  Lemma 3.1), and C-even composites only through large loops (E ~ 1/R, heuristic) or multi-loop products. Softness is
  a collective, long-range effect in G, not an exact kernel of the local K.

## 5. Relation to the PNP graph algebra (analogy, G9)

The owner's table (colouring kernel ↔ local null space, rank ↔ independent energy channels, overlap ↔ shared gradient
edges, XOR/re-linking ↔ holonomy composition, global consistency ↔ soft collective mode) is kept as an analogy. By §2
the exact-kernel version is trivial in both groups, so an exact (discrete) compatibility algebra answers a G4-blind
question. It becomes relevant only if it produces **quantitative** near-kernel bounds (K relative to G, uniformly in
a, L): status INCOMPLETE_METHOD. PNP colours, 0x16 and GF(3) are not identified with gauge variables.

## 6. Status

| item | label |
|---|---|
| det K_e = [1 − W(ABA⁻¹B⁻¹)]/32; λ_min ≥ [1 − W(comm)]/16 | BEWIESEN |
| averaged two-channel bound ≥ ⟨1 − W(comm)⟩_ν\|c\|²/16 | BEWIESEN |
| "U(1) allows complete local cancellation" for fixed c | WIDERLEGT (averaged E[vvᵀ] non-degenerate) |
| exact averaged kernel trivial in both groups (plaquettes) | BEWIESEN |
| rank K_e ≤ 3 at 4-plaquette edges; null direction configuration-dependent | BEWIESEN |
| Haar values 3/16 and vanishing cross terms | BEWIESEN |
| plaquette-span Dirichlet bound (3g²ε/8a)Σ\|c\|² | BEDINGT (minorisation ε_{a,g}) |
| completed plaquette-span quotient bound distinguishes SU(2) from U(1) | heuristic/BEDINGT: fails as G4 test (corrected §7); "no Δ bound" BEWIESEN by non-totality |
| quantitative near-kernel control of K relative to G, uniform in a, L | OFFEN (= OBL-SUPERPOS) |

## 7. Referee corrections (adversarial referee, 2026-12-03; accepted)

§1, the averaged bound, the Haar values (3/16, vanishing cross terms, 13 links, 3g²ε/8a) and the rank count hold.
- **Naming.** MNM⁻¹N⁻¹ is a commutator word traversing e four times, not a figure-eight loop.
- **§2 wording.** The correct condition is: the components of v(U) are linearly independent in L²(ν) (no fixed c ⟂ v(U)
  ν-a.s.). No weak-coupling loophole: the only linear constraint (Bianchi) needs six cube faces, and a four-plaquette
  star contains no closed surface. WIDERLEGT applies only to the exact statement "complete cancellation for fixed c".
  The trivial exact kernel is close to a tautology (Dirichlet kernel = constants). U(1) convention: compact U(1) uses
  W = cos θ_p with gradient sin θ_p; sin(θ_p/2) was the SU(2)-Cartan convention.
- **§3 (GAP).** For three channels det = (m₁·m₂×m₃)²/64 is a triple product, not a commutator; the extension needs
  λ_min ≥ 4det/tr² and a separate identity. Status OFFEN.
- **§4 minorisation (GAP).** At finite volume it is trivial (ν comparable to Haar, T054 §7) but ε ~ min Ω² vanishes as
  L grows. The hypothesis must be uniform in L; it reduces to a lower bound on the joint density of the four
  plaquette angles of the star (cycle rank 4).
- **§4 G4 label (over-labelled, corrected).** Heuristic decay plus an unchecked uniform U(1) minorisation do not give a
  refutation: heuristic/BEDINGT. The conclusion "no lower bound on Δ" follows already from non-totality (T054 §3).
- **§4 "U(1) softness in sin θ_p" (WRONG, corrected).** The same Haar-orthogonality argument bounds the sin-plaquette
  span from below too. Photons are soft only through large-surface flux / large-loop C-odd families, not plaquette
  families.
- **G9 (wrongly excluded, reopened).** Configuration-dependent coefficients c(U)W_p expand into multi-loop products,
  which totality requires anyway (T054 §7). Pointwise null directions may therefore matter for multi-loop families:
  **OFFEN**, not dismissed.

**Pointer (2026-12-03).** The §7 remark "ε ~ min Ω² vanishes as L grows" concerns the joint density on G^E. The
conditional/marginal star law is minorised uniformly in L (T057 §1); the minorisation gap of §4 is closed at fixed a.
