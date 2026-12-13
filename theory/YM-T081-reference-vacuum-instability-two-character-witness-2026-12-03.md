# YM-T081 — Instability of the T080 reference operator at weak coupling (two-character witness)

Date: 2026-12-03. Input: owner witness. Referee: Claude (hand check). T080 is unchanged.

## 1. Witness (BEWIESEN)

States on one plaquette, both in flux sector S = ∂p:
- ψ₁ = χ_{1/2}(U_p) and ψ₂ = χ₁(U_p), both normalised (∫|χ_j|² = 1).

Matrix elements:
- ⟨ψ₁, H_el ψ₁⟩ = (g²/2a)·4·(3/4) = 3g²/(2a).
- ⟨ψ₂, H_el ψ₂⟩ = (g²/2a)·4·2 = 4g²/a.
- From χ_{1/2}χ₁ = χ_{1/2} + χ_{3/2}: ⟨ψ₁, x_p ψ₂⟩ = ½.
- The diagonal elements of x_p vanish, because χ_{1/2}² = χ₀ + χ₁ and χ_{1/2}χ₁ contain no χ_{1/2} resp. χ₁ component.

Compression of H_D = H_el − βΣ Q x Q:

    K_D = (1/a) [[3g²/2, −β a/2], [−β a/2, 4g²]].

Ledger β = 2/(g²a):
- det K_D · a² = 6g⁴ − 1/g⁴ < 0  ⟺  g⁴ < 1/√6.

Standard KS β = 4/(g²a) (T080 §9, still OPEN):
- det K_D · a² = 6g⁴ − 4/g⁴ < 0  ⟺  g⁸ < 2/3.

In either case H_D has a state with negative energy while H_D Ω₀ = 0.

## 2. Reading

- (a) The instability concerns the **reference operator**, not the physical vacuum. On span{χ_j : j ≥ ½}, H_D is the single-plaquette
  Hamiltonian with only the χ₀ component removed. Its ground state is the magnetic well near U = 1, at energy ≈ −β(1 − O(g)).
  So the real instability threshold is larger than the two-state bound (larger Rayleigh spaces only lower the energy).
- (b) This is consistent with T080 §6 (G5) and with the lower bound λ₁ ≤ 0 for g⁴ ≤ 16/3 (3D, ledger β). The witness shows that the
  failure lies in the operator, not only in the estimate.
- (c) Consequence (G10): any single-scale expansion around the Haar-constant vacuum Ω₀ = 1 is excluded at weak coupling. A weak-coupling
  reference has to be localised near flat connections, and that is scale dependent.

## 3. Next obligation

OBL-RG-REF: a multiscale reference operator whose low-energy dynamics is preserved exactly (Feshbach/Schur per scale, cf. T058/T063)
and whose discarded couplings are controlled. Before any construction, it must pass these gates:
- G4: the same transformation applied to Maxwell and to 4D compact U(1) in the Coulomb phase must NOT produce a gap.
- G8: the energy threshold must have dimensional-transmutation scaling e^{−1/(2b₀g²)}, not O(g²) or O(1/L).
- Prior art: Balaban's lattice-YM renormalisation group (UV stability, small-field/large-field split), Brydges–Dimock–Hurd, and Dimock's
  expositions. Read these at theorem level before building anything of our own (OBL-8, SPARI rule).
