# YM-T078 — Single-link-flip family: volume-uniform energy matrix, norm matrix = parity covariance, mixture witness

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, OFFEN, ZITAT, heuristic.
Source: owner derivation "energetische Rückwirkung" (2026-12-03), re-derived by Claude. Enumeration re-run for
L = 3, 4, 5 (scratch t78.py): 6|E| coupled pairs, ≤ 1 shared plaquette, 12 partners per edge. Referee: §6.
Direction control:
- Every bound here concerns the Rayleigh–Ritz floor Δ_flip of the family span{T_eΩ}, never Δ itself (G10).
- The lower bound on Δ_flip rigorously excludes small superpositions as counter-witnesses (type 2, narrow).
- The upper bound states the condition a counter-witness must meet.

Setting: periodic 3D lattice, L ≥ 3. KS units, γ = 2/(g²a), u = √C′·g with C′ from T067 §3. ψ_e = T_eΩ − s_eΩ, where
s_e = ⟨Ω,T_eΩ⟩.

## 1. Energy matrix (BEWIESEN; owner, overlap step written out by Claude)

- K_{ef} = 2γΣ_{p∋e,f}⟨T_{e+f}Ω, W_pΩ⟩ (T075 §3). The vacuum subtraction does not change K.
- Two distinct edges share at most one plaquette, and each edge has 12 partners (L ≥ 3).
- Diagonal: K_ee ≥ 8γ(1−u²).
- Off-diagonal:
  - Pick q ∈ supp d(e+f); this set is nonempty for e ≠ f, and q ≠ p.
  - Split ∫Ω(sU)W_p(U)Ω(U)dU at W_q = 0.
  - On {W_q ≥ 0}, W_q(sU) ≤ 0. Cauchy–Schwarz with Markov, ν(W_q ≤ 0) ≤ C′g², gives ≤ u on each part.
  - Hence |K_ef| ≤ 4γu.
- Schur/Gershgorin row bound, valid as an operator bound uniformly in L:
  8γ(1−u²−6u)·I ⪯ K ⪯ 8γ(1+6u)·I. The lower bound is positive for u < √10 − 3.

## 2. Two-sided floor of the family (BEWIESEN)

  8γ(1−u²−6u)/λ_max(G) ≤ Δ_flip ≤ 8γ(1+6u)/λ_max(G)

The upper bound uses c = the top eigenvector of G. Within this family, the question is exactly the growth of λ_max(G).

**Norm matrix.** T_e = (−1)^{b_e} on spin networks, so G_ef = Cov_π(σ_e,σ_f) = 4Cov_π(b_e,b_f), with σ = (−1)^b and π
the vacuum parity law on B₁. By translation invariance G is block-diagonal in momentum, with 3×3 blocks (the three
orientations), and λ_max(G) = 4·sup_k λ_max(Ŝ(k)), Ŝ the parity structure factor.

**Correction (Claude).** |G_ef| ≤ |⟨Ω,T_{e+f}Ω⟩| + s_es_f ≤ 2u + 4u², not 2u. For c supported on m edges:

  Δ_flip(m) ≥ 16(1−u²−6u) / (g²a[1 + (m−1)(2u+4u²)]).

A physical-unit counter-witness in this family needs a·g³·m → ∞ (owner). **Scope (Claude):** this condition is weak.
A superposition over a physical region of size ℓ has m ~ (ℓ/a)³ ≫ 1/(ag³). So the bound excludes only sub-physical,
near-lattice-scale superpositions. It is not a constraint on physically extended candidates.

## 3. Consequence of a gap (BEWIESEN; necessary condition, Claude)

Δ ≤ Δ_flip, so a gap m_phys implies λ_max(G) ≤ 8γ(1+6u)/(a·m_phys) in lattice units. Equivalently: the parity
structure factor may grow at most like 1/(g²a·m_phys). This is a testable necessary condition of type N1. It is not a
gap route (G8: it is a consequence).

## 4. Mixture witness: T067 alone does not bound λ_max(G) (BEWIESEN; owner, interpretation by Claude)

- φ: gauge-invariant, normalised, supported on {all W_p > 1−δ}. Ω̃ ∝ √(1−η)φ + √η·1.
- T_bφ ⊥ φ for db ≠ 0 (disjoint supports), so every nontrivial flip has the same overlap s.
- Hence G = (1−s)I + (s−s²)J with λ_max = 1 − s + m(s−s²) ~ m. Meanwhile E_ν̃(1−W_p) ≲ δ + η + (cross term, which is
  exponentially small in volume).
- Ω̃ is not shown to be a KS ground state. It refutes only the inference "T067 concentration ⇒ norm bound".

**Interpretation (Claude).** λ_max(G) ~ m is long-range order of the parity variables. Ω̃ is a two-component mixture
(concentrated plus uniform). This is exactly the non-clustering situation of T033's mixture criterion (N1). So
"λ_max(G) bounded uniformly in L" is the parity instance of the unique-vacuum/clustering requirement. Proving it
directly requires decay of the equal-time connected correlations of the centre-electric operators σ_e. Deriving that
decay from a gap would be circular (G8; owner §9 notes this).

## 5. Status

| item | label |
|---|---|
| ≤ 1 shared plaquette, 12 partners, 6\|E\| pairs (L ≥ 3, periodic) | BEWIESEN (+ enumeration L = 3..5) |
| 8γ(1−u²−6u) ⪯ K ⪯ 8γ(1+6u), uniform in L | BEWIESEN |
| two-sided floor of Δ_flip via λ_max(G) | BEWIESEN (family floor only; G10) |
| G = 4Cov_π(b), momentum blocks 3×3 | BEWIESEN |
| Δ_flip(m) lower bound with 2u+4u²; excludes small superpositions only | BEWIESEN |
| gap ⇒ λ_max(G) ≲ 1/(g²a·m_phys) | BEWIESEN (necessary condition) |
| T067 alone does not bound λ_max(G) (mixture witness) | BEWIESEN |
| OBL-XOR-NORM: λ_max(G) vs 1/(g²a) along β(a), non-circularly | OFFEN (heuristic, T077 §7: π near-uniform ⇒ G ≈ I, so the family floor ~ 1/(g²a)) |

## 6. Referee corrections (adversarial referee, 2026-12-03)

The core mathematics (§1, §2, the §4 computation) is OK. Corrections:

- **Hypothesis made explicit.** All bounds need g small enough that C′g² < (√10−3)² ≈ 0.026. Also |s_e| ≤ 2u, by the
  same split. Translation invariance of G uses the unique vacuum at finite L (Perron–Frobenius).
- **Free consequence.** For u < √10−3, K ≻ 0 forces G ≻ 0, since Gc = 0 implies ψ_c = 0. So G cannot be singular.
- **§3 units: WRONG as written.** Correct form: λ_max(G) ≤ 8γ(1+6u)/m_phys = 16(1+6u)/(g²a·m_phys). The extra factor 1/a
  was wrong; the "equivalently" sentence was right.
- **§2 wording.** "a·g³·m → ∞" is the condition for Δ_flip/m_phys → 0. For Δ_flip = O(m_phys) the condition is only
  a·g³·m ≳ 1/m_phys.
- **§4 interpretation relabelled heuristic.** The link to T033 is not exact:
  - T033 concerns temporal clustering of an infinite-volume limit state.
  - Ω̃ is a finite-volume superposition, a mixture in the σ-variables only up to a cross term ~√η⟨φ,1⟩.
  - The KS vacuum is unique at every L.
  - "Equal-time long-range order of σ ⇔ non-unique limit vacuum" is plausible but unproven.
  - What the bound needs is sup_k Ŝ(k) < ∞; summable decay is sufficient, not necessary.
- **§4 computation.** Matching T067 needs η ≲ C′g². Then λ_max ~ m·g², which is still unbounded, so the conclusion
  stands.
