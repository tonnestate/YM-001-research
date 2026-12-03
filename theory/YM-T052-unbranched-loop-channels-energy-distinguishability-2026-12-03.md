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
