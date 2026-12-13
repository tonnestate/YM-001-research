# Prove2Me sketch (local only, never uploaded): H_start^it and the five obligations, status 2026-12-11 after D43–D45

The format follows the Prove2Me workspace convention: claim tree with parents and children, plus a status per node. The source theory is `theory/YM-RECON-001-consolidated-proof-reconstruction-2026-12-11.md`.

## Root
- **H_start^it** — OFFEN (Vermutung). It follows from L1 ∧ L2 ∧ L3 ∧ L4 (D42.4 sketch).

## Children
- **L1, local truncation, real β** — BEWIESEN (D43.1–D43.2).
  - ε_K ≤ (2/β)e^{β(1+cosh s)}Σ_{k>K}k²e^{−ks}.
  - |Δ_M−Δ_{M,K}| ≤ 6(Mn)⁴log((1+ε)/(1−ε)).
  - K = O(log n) along β(n) = O(log n).
- **L1c, local truncation, complex β** — BEWIESEN only relative to Z(Re β) (D43.3).
  - The needed relative version is equivalent to controlling Δ(β) = P⁻¹log(Z(Re β)/|Z(β)|).
  - Δ is a zero-freeness (OBL-ZF-B-type) quantity, so the relative version is OFFEN. OBL-UB only sees the additive error.
- **L2, exact Haar link contraction** — BEWIESEN (D44.1).
  - Projector onto Inv(⊗⁶V_j), channel counts C(K) exact.
  - Centre parity is channel-diagonal.
- **L3, blocked interaction bound at β\*** — OFFEN (D44.3).
  - Single-cube term and pair term are exact; pair junction ≈ log 1.0432 at large β (BEDINGT).
  - Missing: a KP/Dobrushin bound for the higher junctions relative to Π(1+ζ), which needs triple-junction fusion sums.
- **L4, global compression with certified error** — OFFEN.
  - Lossless contraction through one time interface: dimension ≥ 2^{L³/4} (T201 Satz 221, PROTOTYPE). The exact projector network itself is lossless with polynomial bond dimension.
  - Label-space lossy under the absolute-value bound: sufficient ε ≤ δe^{−g·6n⁴} (D45.1, BEDINGT). Whether this is a true cost is OFFEN; the probe is Z_abs/Z.
  - Only pointwise truncation is certifiable. A route around L4 needs signed (non-absolute) error control.

## Obligations
All are OFFEN; none is removed.

| Obligation | What it depends on | Advance from D43–D45 |
|---|---|---|
| OBL-UB | L1c, L3 | none |
| OBL-AN | L1c, L3 | none |
| OBL-FLUX-E (registry: OBL-FLUX) | L1 (real flux ratios, D43.2), L3 | real-β truncation of the flux ratio is closed; the ratio bound itself is OFFEN |
| OBL-FLUX-M | same as OBL-FLUX-E | same as OBL-FLUX-E |
| H_start^it | root above | none |

## U(1) negative control
- L1, L2 and L4 hold verbatim for U(1); they are group-blind.
- Only L3 can carry non-abelian information.

## Update D46–D47 (2026-12-11, owner reformulation)
- **H_start^it ⟸ OBL-RHO**: ρ_i < 6.51e−5 for i = 1..4 (Δ_2 = 8d₁+4d₂+2d₃+d₄, d_i = −log(1−R_i), R_i ≤ 2ρ_i). BEWIESEN as an implication. OBL-RHO is OFFEN.
- **OBL-RHO ⟸ RHO-FLUX ∧ RHO-0**: RHO-FLUX: Σ_{e≠0}Z_e/Z₀ < 6.5e−5 (quantitative OBL-FLUX-E); RHO-0: e = 0 excitation weight < 6.5e−5. Up to the factor (1+ρ₀), BEWIESEN as a decomposition.
- **Truncation:** δ_A ≤ e^{Pε} − 1 via D43. Closed for real β.
- **Necessary condition:** n₀√σ ≳ 3.4 (EMPIRISCH/EXTERN). Small boxes fail.
- **Mechanism candidates:** centre flux tension (M1), group curvature (M2). Both OFFEN. U(1) is rejected by the criterion (R ≥ 4.29e−2).

## Update D47.7 (owner budget)
- ρ = x + y + xy. Sufficient: x, y ≤ e^{1/30720} − 1 = 3.2553e−5. This works via d ≤ 2 log(1+ρ); the bound R ≤ 2ρ does not suffice.
- y ≤ c ⇔ Σ_{k≠0}(1 − Z[k]/Z[0]) ≤ 2.604e−4. This is OBL-FLUX-M (centre-vortex free energy), not a new node.
- x is the neutral gap in OBL-HSTART.
- OBL-RHO is only a reformulation of the existing target. Both mechanisms are OFFEN:
  - for y, vortex condensation (needs ℤ_N, so U(1) is excluded);
  - for x, the neutral gap.

## Update D48 (BW candidate)
- **BW commutator bound:** valid on the BW family only. It is not a flux energy bound: the abelian embedding has DF = 0.
- **Direction:** protection from Schwinger decay acts against y.
- **Neutral sector x:** the rigorous core is the zero-mode commutator quantum mechanics (Simon/Lüscher). It has a discrete spectrum, but E·L ~ κg^{2/3}, which is too small where it is controlled.
- **Self-consistency D_νF^{νμ} = J_quantum:** OFFEN.

## Update D49 (zero-mode commutator model)
- **ZM1:** H₀ ≥ K, discrete spectrum and E₀ ∈ [3.507, 4.252] are BEWIESEN. The gauge-sector gap ≥ 0.1298 (dimensionless) is BEDINGT on an uncertified ε_{1,1}.
- **ZM2 (EMPIRISCH plus scaling):** x_red ≤ 3.26e−5 needs g^{2/3}·gap ≳ 10.3. With the rigorous gap this means τ ≳ 88, i.e. g ≳ 830, far outside the controlled regime.
- **ZM3 (OFFEN):** H_KS ≥ c₁K_zero + c₂N_{k≠0} − C, uniformly in a (needs UV/Bałaban control).
