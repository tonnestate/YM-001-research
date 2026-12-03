# YM-T019 — ℤ₂ⁿ (XOR) sector decomposition of H_n

Date: 2026-12-03. Labels as before. Chain as in T016/T018. This is an exact reduction. It is **not** a
proof of the gap.

**1.1 (BEWIESEN) Sector decomposition.**
- (U_aψ)(X) = ψ((−1)^{a_1}X_1, …, (−1)^{a_n}X_n), with a ∈ 𝔽₂ⁿ. Then U_aU_b = U_{a⊕b} and [U_a, H] = 0:
  Δ is invariant, and |X×Y|² = trP_X·trP_Y − tr(P_XP_Y) is invariant.
- Characters χ_s(a) = (−1)^{s·a} give H = ⊕_{s∈𝔽₂ⁿ} H_s, with projectors Π_s = 2^{−n}Σ_a χ_s(a)U_a.
- Exact intertwining: Π_sH = HΠ_s. The owner's CH = H_red·C holds with C = Π_0 and H_red = H|_{Π_0}.

**1.2 (BEWIESEN) Kinetic energy on the quotient.**
- Expand in partial waves of X_i, with the other variables as parameters. Y_ℓ(−x̂) = (−1)^ℓY_ℓ(x̂), so:
  s_i = 0 ⇔ only even ℓ_i at site i; s_i = 1 ⇔ only odd ℓ_i.
- H_0 is therefore the operator on (cone over ℝP²)ⁿ: radial part plus the angular Laplacian on ℝP², whose
  spectrum is ℓ(ℓ+1) with ℓ even.
- The potential, written in P_i = X_iX_iᵀ, carries over unchanged. The kinetic energy carries over only in
  this partial-wave form.

**1.3 (BEWIESEN) Gap decomposition.** Ω ∈ Ran Π_0, because Ω > 0. Then
Δ_n = min( Δ_n^{(0)}, min_{s≠0}(E_s − E_0) ),
where Δ^{(0)} is the gap inside H_0 and E_s = inf spec H_s.

**1.4 (BEWIESEN) Upper bound for a single-site odd sector.**
- Test state g = X_i·e times Ω; it lies in sector e_i. Ω is an SO(3) singlet, so E(X_i·e)² = E|X_i|²/3.
- Hence E_{e_i} − E_0 ≤ 3/(2E|X_i|²).
- By T018 2.4 the right-hand side is ≥ 3/(2·952), so this does not refute a gap.
- The lower bound on E_{e_i} − E_0 is OFFEN.
- Physical picture: valley line X_i ∥ X_{i±1}, a sign change along the line through 0, with no potential
  barrier on the line.

**1.5 OFFEN.**
- The coercivity H_0 − E_0 ≥ δ(I − Π_Ω).
- The odd sectors.
- The nematic witness F_Q (T016 4.2) lies entirely in sector 0, so the quotient does not remove it.
- Whether the flips are gauge after reduction is OFFEN. Single flips have det −1, so they are not adjoint
  SU(2) actions.
