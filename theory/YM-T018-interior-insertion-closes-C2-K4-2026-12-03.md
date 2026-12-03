# YM-T018 — Interior insertion (owner): OBL-C2, B < ∞, OBL-K4 closed

Date: 2026-12-03. Labels as before. This is an independent check of the owner's derivation, with constants
sharpened. All statements concern the SU(2) chain (g = 1; for general g, energies scale as g^{2/3} and
lengths as g^{−1/3}). They are not statements about 4D Yang–Mills.
Symbolic check of the Gaussian identities: sympy (exact integrals), reproduced in the log entry.

Notation:
- r_i = |X_i|.
- e∞ = sup E_0(n)/n ≤ (9/8)2^{1/3} = 1.417411.
- m_n = E|X_end|, M_n = E|X_end|².
- C := 5e∞ + 107/32 ≤ 10.4309.
- K := 5/2 + (5/2)C + 27/32 ≤ 29.421.

## 1. Uniform extension energy (owner's Steps A–C) — BEWIESEN

**Lemma 1.1.**
- T_{i+1} + V_{i,i+1} ≥ r_i: the transverse 2D oscillator with frequency r_i.
- Applying this forward (using T_2..T_m) and backward (using T_1..T_{m−1}), then averaging:
  H_m ≥ ½Σ_{i=1}^{m−1}(r_i + r_{i+1}).
- So some j has E(r_j + r_{j+1}) ≤ 2E_0(m)/(m−1) ≤ 4e∞ for m ≥ 2.

**Lemma 1.2 (Gaussian insertion; checked exactly).**
- Setup: φ_a has variance 1/(2a) per coordinate, with a = √(1+r²) depending on the neighbour X with
  |X| = r.
- ⟨T⟩ = 3a/4 and ⟨V(X,·)⟩ = r²/(2a). The sum is ≤ (5/4)(1+r), since √(1+r²) ≤ 1+r and
  r²/√(1+r²) ≤ r.
- Fisher term: ½‖∇_Xφ_a‖² = (3/16)|∇log a|² = (3/16)(r/(1+r²))² ≤ 3/64.
- Coupling of two inserted Gaussians: ⟨V(Y,Z)⟩ = 3/(4ab) ≤ 3/4.
- The ground-state identity for Ω_m·φ_a(Y)φ_b(Z) has no cross terms, because both factors are normalised
  for every X.

**Thm 1.3.** Insert Y, Z between X_j and X_{j+1}. The removed bond is ≥ 0, so
d_{m+2} = E_0(m+2) − E_0(m) ≤ 5e∞ + 107/32 = C ≤ 10.4309 for all m ≥ 2.
The owner's 10.43075 uses e∞ = 1.4174 rounded down; the safe value is 10.4309.

This construction lies outside the frozen-bulk class of T015 (end extension). T014 10.5 and T015 2.2 are
therefore not contradicted.

## 2. Consequences — BEWIESEN

**Cor 2.1 (OBL-C2).** For n ≥ 4, M_n ≤ max(d_n, d_n²) + 1/8 ≤ 108.93 (T014 10.2).
For n = 2, 3 the first moments satisfy m_2 ≤ E_0(2) and m_3 ≤ E_0(3), from H_n ≥ H_{n−2} + |X_n|.
Also m_n ≤ d_n ≤ C for n ≥ 4, so OBL-SB (T017) holds as well.

**Thm 2.2 (boundary energy, sharper than the owner's M²/3 route).**
- Gluing step: join two ground states of lengths n, m ≥ 2 with two inserted Gaussians. Using m_k ≤ C for
  all k ≥ 2, this gives E_0(n+m+2) ≤ E_0(n) + E_0(m) + K.
- G(k) := E_0(k−2) + K is subadditive on k ≥ 4. Fekete gives G(k)/k ≥ e∞, hence
  B = sup_n(n e∞ − E_0(n)) ≤ K − 2e∞ ≤ 26.59.
- The owner's route, E_0(n+m) ≤ E_0(n) + E_0(m) + M_nM_m/3 (independent isotropic ends,
  E|a×b|² = (2/3)E|a|²E|b|²), is also correct. It gives B ≤ M*²/3, but needs M_2, M_3 and has a worse
  constant.

**Thm 2.3 (local coercivity at every site).**
- Remove sites i, i+1 from the open chain of length n, leaving lengths l + r = n − 2.
  Then H_n ≥ H_l + H_r + |X_i|.
- The ground-state identity with Ω_n f(X_i) gives, for all f in the form domain:
  E(|X_i| − D_i)f² ≤ ½E|∇f|², with D_i = E_0(n) − E_0(l) − E_0(r).
- Bounds on D_i:
  - D_i ≤ K if l, r ∈ {0} ∪ [2, ∞) (gluing, or d_n);
  - D_i ≤ 3e∞ + B otherwise;
  - so D* := sup D_i ≤ 30.85.
- Periodic chain: closing an open chain of length n−2 with two Gaussians gives
  E_per(n) − E_open(n−2) ≤ K = 29.421 (owner's 29.42 confirmed). The same coercivity holds at every site.

**Cor 2.4 (moments; recursion T014 10.2 with d → D*).**
- E r^{2α+1} ≤ D*E r^{2α} + (α²/2)E r^{2α−2}.
- Open chain: E r ≤ 30.85, E r² ≤ 952, E r³ ≤ 2.94·10⁴, E r⁴ ≤ 9.1·10⁵, uniformly in n and i.
- Periodic chain (D ≤ 29.43): E r⁴ ≤ 7.5·10⁵.
- f = e^{λr} additionally gives uniform exponential moments: E(r − D* − λ²/2)e^{2λr} ≤ 0.

**Cor 2.5 (OBL-K4, open and periodic).** By Cauchy–Schwarz,
E(X_j·X_{j+1})² ≤ E|X_j|²|X_{j+1}|² ≤ sup E r⁴ < ∞, uniformly in n and j.
Consequence for T016 2.3: nematic long-range order is excluded, upgraded from BEDINGT to BEWIESEN.
- The double commutator of a bond with rotations is a polynomial of bidegree (2,2).
- So κ ≤ c·sup E|X_j|²|X_{j+1}|² with a finite c. c is not computed explicitly.

## 3. Status

| obligation | status |
|---|---|
| uniform extension energy, d_n ≤ 10.4309 | BEWIESEN |
| OBL-C2, M_n ≤ 108.93 (n ≥ 4) | BEWIESEN |
| OBL-SB (T017) | BEWIESEN (consequence) |
| B ≤ 26.59 | BEWIESEN |
| local coercivity, all polynomial and exponential moments | BEWIESEN |
| OBL-K4, open and periodic | BEWIESEN |
| T016 2.3, no nematic LRO | BEWIESEN (c qualitative) |
| OBL-ANG | OFFEN |
| uniform spectral gap | OFFEN |
