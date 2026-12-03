# YM-T052 — Unbranched loop channels: exact single-loop Rayleigh quotient; energy–distinguishability form of the gap

Date: 2026-12-03. Labels: BEWIESEN, OFFEN, heuristic. No numerics.
Source: owner derivation (2026-12-03). Claude verified §1–§3 and added §2.3 (direction of the bound) and §4 (G4
heuristic). The adversarial referee is **pending**.
Direction control:
- G8/G9: §3 is an equivalent reformulation, kept because it opens information-theoretic tools.
- §2 gives single-channel *upper* bounds on the gap, usable as counter-witness tests (N1), not as proofs.

## 1. Information without branching (BEWIESEN)

- An open path without boundary data is pure gauge: every edge can be gauged to 1.
- A closed path keeps F = Tr(U₁⋯U_N), which is gauge-invariant. This is the maximal-tree picture: independent loops
  carry the physical variables.
- On an unbranched cycle every vertex has degree 2. An invariant intertwiner j ⊗ j′ → 0 forces j = j′, so
  E_el(j) = (Ng²/2a) j(j+1).

## 2. Single-loop channel (BEWIESEN)

**2.1 Identity.** Let W = U₁⋯U_N and let ν_C be the vacuum law of W. Translations are isometries of the bi-invariant
metric, so for each edge e, |∇_e(f∘W)|² = |∇f|²(W). With the ground-state transform (T050 §1; Ω real and positive):
  𝓔_C(f) = (Ng²/2a) ∫|∇f|² dν_C.

**2.2 Rayleigh quotient.**
  m_C = (Ng²/2a) inf_{f non-constant} ∫|∇f|²dν_C / Var_{ν_C} f.

**2.3 Direction (Claude).** {f(W)Ω} is a subspace, not an invariant one. So m_C ≥ Δ:
- each loop channel gives an *upper* bound on the gap;
- m_C → 0 for some family of loops would refute a uniform gap;
- a lower bound on m_C alone proves nothing about Δ.

## 3. Energy–distinguishability form (BEWIESEN)

**Mixture.** ψ_ε = √(1 − ε²)Ω + εφ with φ ⊥ Ω gives E(ψ_ε) − E₀ = ε²(E(φ) − E₀). The trace distance is
D(ψ_ε, Ω) = √(1 − |⟨Ω, ψ_ε⟩|²) = ε. Low mean energy therefore comes with low distinguishability.

**Equivalence.** The gap is equivalent to
  ⟨ψ, (H − E₀)ψ⟩ ≥ m D(ψ, Ω)² for all normalised ψ,
since D² = ‖(I − Π₀)ψ‖².

Possible tools (G9, UNRESOLVED): Bures/Fubini–Study geometry and Mandelstam–Tamm-type speed limits.

## 4. G4 heuristic: single loops are G4-blind; soft modes live in superpositions (Claude)

**Large single loops are expensive in both theories.**
- SU(2) (area law): ⟨χ_j(W)⟩ → 0, so ν_C → Haar and m_C ~ (Ng²/2a)·λ_Haar, which grows with N.
- U(1) Coulomb (perimeter law): the flux variance grows with the perimeter, so ν_C again approaches Haar and m_C grows
  as well.
- Single loops therefore do not separate SU(2) from U(1).

**The massless photon is a coherent superposition**, for example Σ_x e^{ikx}(plaquette observable) with |k| → 0.
- Low energy lives in interference among many closed channels, not in any one channel.
- This supports the owner's focus on coherent superpositions of closed graphs: whether closed channels cancel or
  stabilise each other energetically is exactly the open question (UNRESOLVED, collective; cf. OBL-NAUNC).

| item | label |
|---|---|
| open path pure gauge; closed holonomy invariant; Gauss law on cycle forces equal j | BEWIESEN |
| single-loop identity 𝓔_C = (Ng²/2a)∫\|∇f\|²dν_C | BEWIESEN |
| m_C ≥ Δ (upper bound only) | BEWIESEN |
| E − E₀ ≥ mD² ⇔ gap | BEWIESEN (equivalence) |
| single loops G4-blind; soft modes are superpositions | heuristic |
| energy bound for coherent superpositions of closed channels | OFFEN |

## 5. Referee corrections (adversarial referee, 2026-12-03; accepted)

Nothing was found WRONG. Gaps and fixes:
- **§1.** (Ng²/2a)j(j+1) is the *electric* energy E_el only; H also contains the magnetic term. "Equal j" is the SU(2)
  statement (SU(N): conjugate representation according to orientation).
- **§2.1.** The identity needs a simple loop (each edge traversed once) and smooth f. A doubly traversed edge adds two
  coherent terms and the factor N fails. Reversed edges are fine (inversion is an isometry).
- **§2.2–2.3 (main gap, fixed).** The infimum must run over **class functions** f(gWg⁻¹) = f(W). Otherwise fΩ leaves the
  Gauss-law sector and only m_C ≥ Δ_full follows, which would break the test "m_C → 0 refutes the gap". ν_C is
  conjugation-invariant, so the restriction is consistent. The variational statement needs a nondegenerate Ω > 0 at
  finite volume; the infinite-volume version needs a limit argument (OFFEN).
- **§3.** The equivalence is the spectral theorem (G8: no independent content). Mandelstam–Tamm uses the energy
  variance ΔH, not ⟨H−E₀⟩; that combination is withdrawn.
- **§4.** ν_C → Haar holds only weakly, and Poincaré constants are not weakly continuous, so m_C ≈ N·λ_Haar is
  unproved. U(1), free approximation (σ² ∝ g²N): for g²N ≪ 1, m_C ≈ const/a, not growing; growth starts at N ≳ 1/g².
  Physical loops in the continuum have Ng² → ∞, so the heuristic survives with this crossover.
- **G9 (wrongly excluded, fixed).** Superpositions are not outside the channel framework. They are its multi-loop case.

## 6. Multi-loop channels: exact Gram-weighted Rayleigh quotient (BEWIESEN)

Let C₁,…,C_k be simple loops, each traversing each of its edges at most once, n_ie ∈ {0, ±1} the signed incidence,
and F = f(W₁,…,W_k) a smooth function, conjugation-invariant in each argument.
- By the chain rule of §2.1, a variation along X at edge e moves W_i along Ad(h_ie)X for every loop i ∋ e
  (h_ie fixed by the position of e in C_i). Summing over an orthonormal basis of 𝔤:
  𝓔(F) = (g²/2a) ∫ Σ_e |Σ_i n_ie Ad(h_ie)ᵀ∇_i f|² dν_{C₁…C_k}.
- **U(1) (exact, configuration-independent):** 𝓔(F) = (g²/2a) ∫ ⟨∇f, Γ∇f⟩ dν, with the loop Gram matrix
  Γ_ij = Σ_e n_ie n_je (signed shared-edge count). For plaquettes, Γ = d₁d₁* restricted to the chosen plaquettes (d₁ maps link angles to plaquette angles).
- Any superposition Σ_x c_x f_x(W_x) is such an F, so OBL-SUPERPOS is now a concrete inequality:
  **OBL-SUPERPOS (restated, OFFEN).** For gauge-invariant F of finitely many simple loops,
  (g²/2a) ∫ Σ_e |Σ_i n_ie Ad(h_ie)ᵀ∇_i f|² dν ≥ Δ_phys · Var_ν F, uniformly in a, L.
- G4 (U(1)): the plaquette Gram matrix d₁d₁* has spectrum ~|k|² on exact plaquette modes, accumulating at 0 as L → ∞ (k → 0 in infinite
  volume, so the restated OBL-SUPERPOS fails for U(1), as it must. In SU(2) the factors Ad(h_ie) depend on the
  configuration and can destroy the coherent cancellation. Whether they do, uniformly in a, is precisely the open
  question (it is OBL-NAUNC in channel form).

| item | label |
|---|---|
| §2.3 with class functions; m_C ≥ Δ_phys | BEWIESEN (finite volume) |
| §1 energy formula | BEWIESEN, electric part only |
| multi-loop identity (Gram form; exact Γ for U(1)) | BEWIESEN |
| OBL-SUPERPOS as the Gram-weighted inequality | OFFEN |
| E ≥ mD² + Mandelstam–Tamm | withdrawn (wrong energy functional) |
| U(1) single-loop crossover N ≳ 1/g² | heuristic (free approximation) |
