# YM-T046 — Two-scale spectral splitting: UV reconstruction + IR contraction ⇒ gap; converse; Gaussian control

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT. No numerics.
Source: owner derivation (2026-12-03, "Zwei-Skalen-Satz"), checked by Claude. Adversarial referee: see §6.
Direction control: under the acceptance rule this is a reduction, not a result. It is recorded as a new OR-branch B6 of
OBL-BRIDGE. Reason: the split loses (almost) nothing against the gap (§2), unlike the sharp column form (T045).

## 1. Two-scale theorem (BEWIESEN; owner)

**Setting.**
- H ≥ 0 is self-adjoint and Π₀ is the projector on ker H, spanned by the vacuum Ω.
- Q is an orthogonal projector with QΠ₀ = Π₀Q.
- D_ℓ = I − e^{−ℓH}.

**Hypotheses.** For all ψ ⊥ Ω in the form domain, with E = ⟨ψ, Hψ⟩:
- (UV) ‖(I−Q)ψ‖² ≤ K·E;
- (IR) ⟨Qψ, D_ℓQψ⟩ ≥ δ‖Qψ‖².

**Conclusion.** H ≥ m on Ω⊥ with
  m = δ / (δK + (√ℓ + √K)²).

**Proof.**
1. Qψ ⊥ Ω, because the projectors commute.
2. D_ℓ ≤ ℓH and D_ℓ ≤ I hold by the spectral theorem. Hence
   √δ‖Qψ‖ ≤ ‖D^{1/2}ψ‖ + ‖D^{1/2}(I−Q)ψ‖ ≤ (√ℓ + √K)√E.
3. Add the (UV) bound: ‖ψ‖² = ‖Qψ‖² + ‖(I−Q)ψ‖². ∎

No estimate of the mixed coarse/fine blocks is needed. But (IR) concerns the full e^{−ℓH} compressed to Ran Q, so the
coarse/fine coupling sits inside δ. There is no separate coarse dynamics.

## 2. Converse (BEWIESEN; referee-sharpened)

If H ≥ m on Ω⊥, then every such Q satisfies K ≤ 1/m and δ ≥ 1 − e^{−ℓm}.
- Feeding these back into §1 with ℓ = 1/m gives m′ ≈ 0.14·m, a universal constant. With ℓ fixed and m → 0 the round
  trip loses a power of m: m′ ~ ℓm².
- So the split is equivalent to the gap up to constants only when ℓ ≍ 1/m.
- The converse also holds for Q = 0 and Q = I. It therefore says nothing about whether a *useful* Q exists, one whose K
  does not depend on m.

## 3. Probabilistic form (BEWIESEN, under the standard hypotheses)

**Hypotheses.**
- Reflection-positive lattice gauge theory with a positive transfer operator, as for the Wilson action (ZITAT Lüscher).
- ℓ and s are integers in lattice-time units.
- The vacuum is unique.
- ψ = fΩ in the ground-state representation, with ν = Ω²dU the slice measure.
- Q = E_ν[·|G] for a sub-σ-algebra G of slice variables. G must be gauge-invariant, or Q must preserve the
  gauge-invariant subspace.

**Statements.**
- Q is an orthogonal projector in L²(ν) and commutes with Π₀.
- **(IR) for 2ℓ ⇔ E Var(F(X₀) | X_ℓ) ≥ δ Var F for all G-measurable F.** This is the slab form of T041, restricted to
  coarse observables. Equivalently, coarse observables cluster at time distance 2ℓ.
- **(UV) ⇐ E_ν Var(f | G) ≤ K″ E Var(f(X₀) | X_s)**, with K = 2sK″.

**Choice of G.**
- G must be strictly smaller than the full σ-algebra.
- 3D spatial gradient flow at finite flow time is a diffeomorphism of the slice configuration space. With all links
  kept it gives G = everything, so Q = I.
- 4D-flowed variables are not slice-measurable.
- So one needs decimated block variables: gauge-invariant functions of the block-lattice transporters at scale b.

## 4. Gaussian control (BEWIESEN; d ≥ 2 spatial dimensions)

**Setting.**
- Free scalar field of mass m ≥ 0, m = 0 included, in 3+1 dimensions.
- G = σ(block averages over cubes of side b at time 0).

**Proof.**
1. One-particle vectors ψ = φ(g)Ω. Then ‖ψ‖² = ⟨g, (2ω)⁻¹g⟩ and E = ‖g‖²/2.
2. Q acts as the C-orthogonal projection onto span{χ_B}, with C = (2ω)⁻¹. Let h be g minus its block-average
   projection, so h has zero block means.
3. Combine ω ≥ c|k|, interpolation, and the Poincaré inequality for block-mean-zero functions:
   ⟨h, Ch⟩ ≲ b‖h‖² ≤ b‖g‖².
4. Hence (UV) holds with K ≤ c·b, uniformly in a.
5. Fock space. Q is the second quantisation of the one-particle projection p. From 1 − p ≤ Kω on one-particle vectors,
   1 − p^{⊗n} ≤ Σᵢ(1 − p)ᵢ ≤ K·dΓ(ω) = KH on the n-particle sector.

Caveat: in 1+1 dimensions with m = 0 the block averages do not exist (logarithmic IR divergence).

**Consequence (G4).**
- (UV) needs no mass: it holds for the massless field and is a pure UV statement.
- **The mass sits entirely in (IR).** For m = 0, (IR) fails on coarse states (massless modes at k → 0), as required.

## 5. Corrections to T044 (owner; accepted)

- T044 §2 says "the whole mass content of B4 sits in the spatial factorisation". This holds only at fixed a. In the
  continuum the temporal constant (B_cyl) can degenerate as well, and the Doeblin bound does not exclude that.
- T044 §4 says "c_j(ξ) bounded below along β(a)". This is too strong. The weighted form needs only C* < ∞; it requires
  no uniform lower bound on every c_j, and that is its advantage.

## 6. Open obligations and status

**Open obligations.**
- **OBL-IR(Q_b) (OFFEN, carries the mass).** Clustering of all gauge-invariant block observables at time distance 2ℓ,
  uniform in a ≤ a₀ and L. This is the confinement core: the same difficulty as H2a (wave 7) and as OBL-PHYS restricted
  to the block family. It is now formulated without loss against the gap (§2, with ℓ ≍ 1/m).
- **OBL-UV(Q_b) (OFFEN, mass-free).** E Var(f | G_b) ≤ K″ E Var(f(X₀) | X_s), uniform in a. Bałaban's UV control is
  the natural source; it does not imply this directly (owner).

**Combination with T045.**
- (IR) is needed only for coarse F, so the T045 face-sheet counter-witness, which uses fine observables at cube faces,
  does not apply.
- Whether sharp column factorisation then holds uniformly in a for coarse observables is OFFEN.

**PNP quantum graph.** It is not used. §1 is generic Hilbert-space mathematics. As a construction idea for Q it remains
an analogy (not a result). PNP colours, 0x16 and GF(3) are not identified with gauge variables.

| item | label |
|---|---|
| two-scale theorem m ≥ δ/(δK + (√ℓ+√K)²) | BEWIESEN |
| converse (K ≤ 1/m, δ ≥ 1 − e^{−ℓm}); equivalence up to constants for ℓ ≍ 1/m | BEWIESEN |
| probabilistic form with Q = E_ν[·\|G] | BEWIESEN |
| spatial flow with all links gives Q = I | BEWIESEN |
| Gaussian (UV) with K ≤ cb, uniform in a, m ≥ 0, d ≥ 2 | BEWIESEN |
| OBL-UV(Q_b) for 4D SU(2) Wilson | OFFEN |
| OBL-IR(Q_b) for 4D SU(2) Wilson | OFFEN — the mass |

Verification:
- Claude re-derived §1–§3 and proposed the converse, the conditional-expectation Q and the Gaussian control.
- The adversarial referee (2026-12-03) checked C1–C6. C1, C3 and C6 are OK. C2 is OK with the ℓ ≍ 1/m caveat.
  C4 is OK for spatial flow; the 4D-flow case is not slice-measurable. C5 is rigorous, including the Fock extension,
  for d ≥ 2.

## 7. Owner assessment (2026-12-03, accepted)

**Contrapositive (BEWIESEN).** Without a gap there are normalised ψ_ε ⊥ Ω with ⟨ψ_ε, Hψ_ε⟩ ≤ ε. Then:
- (UV) gives ‖Qψ_ε‖² ≥ 1 − Kε;
- §1 gives ‖D_ℓ^{1/2}Qψ_ε‖² ≤ (√ℓ + √K)²ε;
- so δ ≤ (√ℓ + √K)²ε/(1 − Kε) → 0.

**Consequences.**
- With §2 this makes the split equivalent to the gap. It is a useful decomposition but not an independent route.
- The algebraic decomposition gives no energetic advantage. Unitary re-encodings preserve σ(H), and information content
  (what must be kept to reconstruct) is not energy content (what the kept channels cost).
- No theorem connects the two. In particular the PNP quantum graph gives no lower bound on energy.
- B6 is re-labelled in the tree as an equivalent reformulation. T047 inherits this status.
