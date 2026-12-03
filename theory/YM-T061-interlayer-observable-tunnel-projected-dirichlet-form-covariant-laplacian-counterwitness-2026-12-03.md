# YM-T061 — Interlayer tunnel via observables (projected Dirichlet form); covariant-Laplacian bottom spectrum refuted

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, G9 labels.
Source: owner derivation (2026-12-03), checked by Claude. Adversarial referee: see §7.
Direction control: §3 is type (2) (counter-witness against a concrete route). §5 is a tool; by §6 it can only produce
counter-witnesses (upper bounds on the gap), never a gap, unless the observable family is total (= OBL-PHYS).

## 1. Corrections to Claude's previous message (owner; accepted)
- Horizontal connectivity (parallel transport inside one theory) ≠ vertical connectivity (comparison between theories:
  Maxwell vacuum, classical vacuum, interacting YM vacuum). The multilayer architecture is not reduced to T055.
- "Sheaf incompatibility = magnetic term V" was IMPRECISE/WRONG as stated. The Dirichlet form of Δ_U acts on sections
  f, V acts on connections; they measure different incompatibilities.
- **Counter-witness (BEWIESEN):** U_e = −I on chosen links: Ad(−I) = I, so the adjoint connection sheaf is unfrustrated,
  while plaquettes with U_p = −I carry maximal magnetic energy. (In the fundamental representation −I is seen; there
  the two are still different objects.) Bandeira–Singer–Spielman 2013 relate frustration to the connection-Laplacian
  spectrum; they do not identify it with a YM Hamiltonian.

## 2. Setting
Spatial lattice, spacing a, side L. Δ_U = unnormalised covariant Laplacian in a representation ρ:
⟨f, Δ_U f⟩ = a^{−2} Σ_{e=(x,y)} ‖f_x − ρ(U_e) f_y‖². ν = Ω²dU (KS ground-state measure, fixed a, g).

## 3. Bottom spectrum of Δ_U vanishes at fixed a (BEWIESEN, given T057)
**Claim.** λ_min(Δ_U) → 0 in ν_L-probability as L → ∞, and E_{ν_L} λ_min(Δ_U) → 0.
1. Cube Q of side R (lattice units). A_{R,ε} = {‖U_e − I‖ ≤ ε on all interior links}. T057: the conditional density of
   the cube links given everything outside is ≥ e^{−2tJ_S} r^{2|S|} × Haar, uniformly in the exterior and L. Hence
   P(A_{R,ε} | exterior) ≥ p_{R,ε} > 0, independent of L.
2. N ~ (L/R)^3 disjoint cubes: condition successively on all other links; P(no good cube) ≤ (1 − p_{R,ε})^N → 0. No
   independence needed.
3. On a good cube: f = φ(x)v, φ a bump with Dirichlet boundary, ‖v‖ = 1. ‖f_x − ρ(U_e)f_y‖ ≤ |φ(x) − φ(y)| +
   ‖I − ρ(U_e)‖ φ(y), so λ_min ≤ C₁/(a²R²) + C₂ε²/a².
4. Choose R large, ε small, then L → ∞: convergence in probability. ‖Δ_U‖ ≤ 4d/a² (d spatial dimension), so dominated
   convergence gives the expectation.
**Consequences.**
- The route "λ_min(Δ_U) ≥ c > 0 with probability → 1 (or in mean) as a mass carrier" is **WIDERLEGT** at fixed a, for
  SU(2) and U(1) alike (G4-blind).
- G9 scope: only this statement is refuted. Low modes come from rare near-flat regions (Lifshitz-tail mechanism). The
  low-mode **density** (integrated density of states near 0) and its localisation remain UNRESOLVED; they are compatible
  with the localized low modes seen numerically (ZITAT, from memory: Greensite–Olejník–Polikarpov–Syritsyn–Zakharov 2005).
- Δ_U and H act on different spaces; §3 does not contradict a YM gap.

## 4. Averaging first (BEWIESEN)
For links between distinct vertices and nontrivial irreducible ρ: ν is gauge-invariant (Ω is), so averaging over the
gauge transformation at one endpoint gives E_ν ρ(U_e) = ∫ρ(g)dg = 0. Hence E_ν Δ_U = (2d/a²) I. Large lower bound, but
identical for U(1): an artefact of averaging. Both orders of evaluation (§3, §4) are excluded as gap carriers.

## 5. Observable tunnel: projected Dirichlet form (BEWIESEN; owner)
Layer ℓ: configuration space X_ℓ, vacuum measure ν_ℓ, Dirichlet form 𝓔_ℓ(F) = (g_ℓ²/2a)∫|∇F|²dν_ℓ (T058 sum rule).
Observable map O_ℓ: X_ℓ → ℝ^k (gauge-invariant, e.g. normalised loops on identical spatial supports).
μ_ℓ = (O_ℓ)_*ν_ℓ, A_ℓ(y) = (g_ℓ²/2a) E_{ν_ℓ}[DO_ℓ DO_ℓ* | O_ℓ = y] (k×k).
- Chain rule + disintegration: **𝓔_ℓ(f∘O_ℓ) = ∫ ∇f(y)* A_ℓ(y) ∇f(y) dμ_ℓ(y).**
- For Wilson loops, DO DO* has entries ∇W_i·∇W_j = [W(C_iC_j⁻¹) − W(C_iC_j)]/8 (T054 gradient identity); ∫A dμ = K of
  T054. The tunnel is the conditional (fibrewise) refinement of the K/G calculus.
- ZITAT (technique): effective dynamics by conditional expectation of the diffusion matrix, Legoll–Lelièvre,
  Nonlinearity 23 (2010).

## 6. What the tunnel can and cannot transfer (BEWIESEN)
- f∘O_ℓ is an admissible test function, so gap(H_ℓ) ≤ (2a/g_ℓ²)-normalised gap of (μ_ℓ, A_ℓ):
  **the projected gap is an upper bound on the true gap.**
- Hence: projected gap → 0 (in L or along β(a)) ⇒ true gap → 0. Useful as G4 calibration (Maxwell must show it).
- A positive projected gap for any finite or non-total family is necessary, not sufficient. A lower bound needs all
  f ∈ L²(ν)^G, i.e. a total family with control uniform over the family — exactly OBL-PHYS (T044).
- Energy difference 𝓔_Y(f) − 𝓔_M(f) for identical f: meaningful (same comparison space), but it orders nothing about
  the gaps without uniformity over f and families. Normalisation (g_M vs g_Y, renormalised loops) must be fixed first.

## 7. Status
| item | label |
|---|---|
| adjoint sheaf blind to centre; Δ_U form ≠ V | BEWIESEN |
| λ_min(Δ_U) → 0 in probability and in mean, fixed a (given T057) | BEWIESEN; route WIDERLEGT (SU(2) and U(1)) |
| low-mode density / localisation of Δ_U as G4 candidate | UNRESOLVED |
| E_ν Δ_U = (2d/a²)I, group-blind | BEWIESEN |
| projected Dirichlet form 𝓔(f∘O) = ∫∇f*A∇f dμ | BEWIESEN |
| projected gap ≥ true gap (one-sided transfer) | BEWIESEN |
| non-abelian energy difference in comparison space as mass source | OFFEN |

Verification: Claude re-derived §3–§6 (added: one-sidedness §6, Lifshitz-tail scope, T054 identification). Referee: pending.

## 8. Maxwell calibration with one collective observable (owner, 2026-12-03; BEWIESEN, Claude re-checked)
- Free non-compact lattice Maxwell, periodic side L. Transverse Fourier mode of B (real/imaginary part), canonically
  normalised: H_k = ½(p_k² + ω_k²q_k²), ω_k² = Σ_i (2/a)² sin²(k_i a/2), k_min = 2π/L ⇒ ω_min = (2/a) sin(πa/L).
- Vacuum: Var_ν(q_k) = 1/(2ω_k); Dirichlet form (coefficient ½ in canonical units) 𝓔(q_k) = ½. Rayleigh quotient
  𝓔(q_k)/Var(q_k) = ω_k (q_kΩ is the exact one-photon eigenvector). Hence Δ_proj ≤ ω_min → 0 as L → ∞.
- So **one** gauge-invariant collective observable suffices for the G4 calibration (§6 direction: projected → 0 ⇒ true
  gap → 0). No large family needed for counter-witnesses.
- Compact U(1) lattice theory: needs a separate transfer (spin-wave / Coulomb phase; Guth, Fröhlich–Spencer are
  Euclidean) — BEDINGT.
- YM analogue (OFFEN): the collective non-abelian observable (e.g. Fourier sum of gauge-invariant plaquette/loop
  functionals) whose projected quotient would have to stay ≥ m — a necessary condition only.

**Correction (owner).** Claude's chat remark "near-flat regions are equally likely for SU(2) and U(1)" was WRONG: T057
gives positive lower bounds for both, not equal distributions. The difference in these probabilities may matter for
Lifshitz tails and centre effects (UNRESOLVED).
