# YM-T049 — Gauge-covariant low-pass blocking: OBL-AVG holds for linearised Maxwell

Date: 2026-12-03. Labels: BEWIESEN, OFFEN. No numerics.
Source: owner derivation (2026-12-03). Claude checked every step and added the explicit constants (|D_M| ≥ 2/π on the
coarse zone, ω ≥ 2/b on aliases, the low/high split, the coarse-curl step). The adversarial referee is **pending**.
Direction control (G8): the energy source is the Fourier dispersion of the free field. No mass is assumed. This closes
OBL-AVG for the Maxwell control model only, as a UV partial result. It gives no lower bound on the energy of the
retained coarse states (OBL-IR).

## 1. Averaged transporter and gauge covariance (BEWIESEN)

**Definition.** With M = b/a,
  Ā_i(X) = M⁻⁴ Σ_{u∈{0..M−1}³} Σ_{t<M} A_i(X + au + taê_i).

**Gauge covariance.** Under A_i → A_i + ∇_{a,i}λ:
- the t-sum telescopes to (λ(y + bê_i) − λ(y))/a;
- the u-average then gives Ā_i → Ā_i + ∇_{b,i}λ̄, where λ̄ is the cube average of λ.

**Dyadic composition.** Level j+1 is the transverse average of two consecutive level-j averages along i. The operation
is linear, so the composition is exact and the σ-algebras are nested.

## 2. Alias identity (BEWIESEN)

Let D_M(t) = M⁻¹ Σ_{n<M} e^{int}.
- Character orthogonality gives Σ_{l<M} |D_M(t + 2πl/M)|² = 1.
- The filter of Ā_i is B_i(p) = D_M(ap_i) Π_μ D_M(ap_μ), so |B_i|² ≤ |Π_μ D_M(ap_μ)|².
- Hence Σ_{p∼q} |B_i(p)|² ≤ 1. The sum runs over the M³ fine momenta aliased to q.
- Contrast with T048: the thin line had alias weight ~ M², the average has weight ≤ 1.

## 3. Reconstruction bound (BEWIESEN, one-particle and Fock)

Fine modes are transverse Gaussian with σ_p² = 1/(2ω_a(p)).

**Constants.**
- For q in the coarse zone (|q_μ| ≤ π/b): |D_M(aq_μ)| ≥ 2/π, so |B_i(q)| ≥ (2/π)⁴. This is invertible componentwise,
  uniformly.
- For p ∼ q with p ≠ q, some component has |p_μ| ≥ π/b in the fine zone. Hence ω_a(p) ≥ (2/a) sin(πa/2b) ≥ 2/b.
- So the alias contamination of the q channel satisfies Σ_{p≠q} |B_i(p)|²σ_p² ≤ b/4.

**Low part.**
- Take ψ = Â_ε(q)Ω with |q| ≤ ε₀/b. Its norm is ‖ψ‖² = σ_q² and its energy is E = 1/2.
- Reconstruct from Ȳ_i(q)/B_i(q). The error is ≤ (π/2)⁸·b/4 = C₀b·E.
- Gauge invariance: the coarse curl determines the coarse-transverse part of Ȳ. For |q|b ≤ ε₀ we have
  diag(B(q)) = I + O((qb)²) and Â(q) ⊥ q. So the transverse part recovers Â(q) up to a uniformly bounded factor.

**High part.** Modes with |q| > ε₀/b, and all aliases, have ω ≥ c/b. The trivial bound
‖(I − Q)ψ‖² ≤ ‖ψ‖² ≤ (b/c)E applies.

**Splitting.** Use ‖(I − Q)(h_low + h_high)‖² ≤ 2(…) + 2(…). The energies add over orthogonal modes, so
  I − Q_b⁽¹⁾ ≤ C b ω_a on the one-particle space,
with C independent of a, L and M. Harmonic (zero) modes are excluded.

**Fock space.** Second quantisation gives I − p^{⊗n} ≤ Σ_i (I − p)_i (T046 §4, refereed). Hence
  **‖(I − Q_b)ψ‖² ≤ C b ⟨ψ, Hψ⟩** on the transverse Maxwell Fock space.

## 4. Meaning and limits

- This is the first construction in our graph framework that ties lost information to energy:
  E(ψ) ≥ (Cb)⁻¹‖(I − Q_b)ψ‖².
- It is a lower bound on the energy of the *eliminated* part only. Coarse states retained by Q_b get no lower bound.
  For Maxwell they are massless, as G4 requires.
- T048 §3 is closed: averaging works where thin holonomies fail.

**Open (OFFEN).**
- OBL-AVG for SU(2). Here one must parallel-transport to common endpoints, project back to the group, and control the
  curvature and non-abelian corrections. The owner proposes the quantum graph here, for the non-commutative
  corrections to the proved linear low-pass.
- OBL-EXIT.
- OBL-IR (the mass).

| item | label |
|---|---|
| averaged transporter gauge-covariant, dyadically composable | BEWIESEN |
| alias identity Σ\|D_M\|² = 1, alias weight ≤ 1 | BEWIESEN |
| OBL-AVG for linearised Maxwell: ‖(I − Q_b)ψ‖² ≤ Cb⟨ψ, Hψ⟩ | BEWIESEN (refereed, §5) |
| OBL-AVG for SU(2) Wilson | OFFEN |

## 5. Referee corrections (2026-12-03; nothing WRONG, two GAPs fixed)

- **§1, dyadic composition (formula corrected, conclusion unchanged).**
  Ā^{(j+1)}(X) = 2⁻⁴ Σ_{v∈{0,1}³, s∈{0,1}} Ā^{(j)}(X + bv + bsê_i). This is a 2×2 transverse average of a (1,2,1)/4
  combination of three consecutive level-j links, not of two. The §2 filter matches this form. Linearity, and hence
  nesting, holds.
- **§3, coarse-curl step.** D_M(aq_i) carries the link-midpoint phase e^{i(b−a)q_i/2}, so diag B(q) = I + O(qb), not
  I + O((qb)²).
  - Fix: pair B with the coarse longitudinal vector v_i = (e^{iq_ib} − 1)/b. The phases cancel up to O(aq), and the
    common factor Π D_M drops out.
  - The real amplitudes are then 1 + O((qb)²). P_v^⊥ B restricted to q^⊥ is invertible with uniform constants for
    qb ≤ ε₀.
- All other steps are OK: the constants (2/π)⁴ and 2/b, the low/high split, and the Fock extension through Γ(P).
- G7 is closed. Main result: ‖(I − Q_b)ψ‖² ≤ Cb⟨ψ, Hψ⟩ for linearised Maxwell — **BEWIESEN**.
