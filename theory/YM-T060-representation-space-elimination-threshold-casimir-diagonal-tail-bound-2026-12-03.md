# YM-T060 — Representation-space elimination threshold: Casimir-diagonal splitting, tail bound, G4

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, G9 labels. No numerics beyond §2 arithmetic.
Source: owner derivation (2026-12-03, "automatische Elimination hoher Darstellungsenergien"), checked by Claude.
Adversarial referee: see §6.
Direction control: under the acceptance rule this is a tool (admissibility of Feshbach elimination), not a result of
type (1). §5 is the only type-(2) content: a route exclusion, BEDINGT on the U(1) Coulomb phase being gapless.

## 0. Setting and convention
- KS SU(2) on a finite spatial lattice: H = (g²/2a)Σ_e C_e + V, C_e = j_e(j_e+1) (left = right Casimir),
  V = (1/(g²a))Σ_p (2 − tr U_p), each plaquette term in [0, 4/(g²a)] (T057 §10 convention, J_p = 4/(g²a)).
- For a link set S: V_S = plaquettes touching S, J_S = Σ_{p touches S} J_p; H_{S^c} = electric terms on S^c plus
  plaquettes not touching S; H_{el,S} = (g²/2a)Σ_{e∈S} C_e. So H = H_{S^c} + H_{el,S} + V_S, 0 ≤ V_S ≤ J_S.

## 1. Correction of T059 KOMBINATIONEN (owner; accepted)
- E^a_{L,e}, E^a_{R,e} generate left/right translations on link e. Each Peter–Weyl sector V_j ⊗ V_j* is invariant
  under both, so they mix (m, m′) but **preserve j**; C_e is diagonal in j.
- Coupling between j-sectors comes **only** from the magnetic term: multiplication by D^{1/2}(U_e) maps sector j to
  j ± ½ (Clebsch–Gordan V_j ⊗ V_½ = V_{j−½} ⊕ V_{j+½}); a plaquette contains each of its links once.
- Claude's T059 statement "high-j elimination couples non-trivially because E_x, E_y are not diagonal" was WRONG as
  stated: the j-coupling is magnetic, and U(1) has the same structure (e^{iθ} shifts n by ±1, Casimir n²).

## 2. Vacuum-relative operator inequality (BEWIESEN; owner)
- H ≥ H_{S^c} + H_{el,S} ≥ E_{S^c} (ground energy of H_{S^c}, j = 0 on S), using V_S ≥ 0.
- Trial state |j=0 on S⟩ ⊗ Ω_{S^c}: gauge-invariant (Ω_{S^c} unique and positive; the plaquettes of H_{S^c} are closed
  loops in S^c, so partial gauge transformations at vertices touching S are symmetries). Hence E_0 ≤ E_{S^c} + J_S.
- Therefore **H − E_0 ⪰ H_{el,S} − J_S**, independent of the total volume.
- Compression: Q_s = 1{j_e ≥ s} for one link e ∈ S commutes with H_{el,S}, so
  Q_s(H − E_0 − z)Q_s ⪰ δ_s(z)Q_s, δ_s(z) = (g²/2a)s(s+1) − J_S − z. For δ_s(z) > 0 the Feshbach map eliminating Ran Q_s
  is well defined at spectral parameter E_0 + z, and Ran Q_s carries no independent spectrum below E_0 + z.
- Widget arithmetic checked: g² = 1, aJ_S = 4, az = ½ ⇒ need s(s+1) > 9 ⇒ s = 3 (12 > 9; s = 5/2 gives 8.75).

## 3. Tail bound for eigenstates (BEWIESEN, with precise projectors)
Take S = {e}, J_e = Σ_{p ∋ e} J_p, Hψ = (E_0 + z)ψ, δ_s(z) > 0. Write V_e = J_e/2 + W_e with ‖W_e‖ ≤ J_e/2 (centring).
Only W_e changes j_e, by ±½. With Q_s the **tail** projector and P_{s−½} the sharp projector on j_e = s − ½:
- Q_s H (1 − Q_s) = Q_s W_e P_{s−½} (only the step s − ½ → s crosses the cut).
- Projected eigen-equation: Q_s(H − E_0 − z)Q_s ψ = −Q_s W_e P_{s−½}ψ; invert using §2.
- **‖Q_sψ‖ ≤ (J_e / 2δ_s(z)) ‖P_{s−½}ψ‖ ≤ (J_e / 2δ_s(z)) ‖Q_{s−½}ψ‖.**
- Iterating over s, s+½, … gives ‖Q_sψ‖ ≤ Π_k (J_e/2δ_{s_k}) with δ ~ (g²/2a)s², i.e. decay like C^{2s}/((2s)!)²:
  faster than any exponential in s, per link, at fixed a.
- ZITAT (to be checked by referee): electric-basis truncation bounds of this type for KS low-energy states appear in
  Tong–Albert–McClean–Preskill–Su, "Provably accurate simulation of gauge theories and bosonic systems" (Quantum 2022).

## 4. Scope (BEWIESEN as statements about the bounds)
- Per link, fixed a, any volume. Simultaneous truncation of all N links: Σ_e‖Q^e_sψ‖² ≤ N·ε_s² (union bound) — the
  global error is extensive; the single-link bound does not control it uniformly in L.
- G5: with J_p = 4/(g²a), δ_s > 0 needs s ≳ √(8 n_p)/g²; along β(a) (g → 0) the retained window grows like 1/g².
  The elimination never becomes cheaper in the continuum.
- G8: the threshold is a **local Casimir cost** minus a magnetic bound — a statement about where low-energy eigenstates
  live, not an excitation threshold above E_0. It does not exclude the low-energy sequence ψ_ε (§2a of DIRECTION-CONTROL).

## 5. G4 — route exclusion (BEDINGT; type (2))
The three structural inputs used here — (i) Casimir diagonal in the sector label, (ii) magnetic term shifts one label
by one unit per link, (iii) 0 ≤ V ≤ J — hold verbatim for compact U(1) (labels n ∈ ℤ, C = n²).
- Consequence: no argument using only (i)–(iii) plus §2–§3 can yield a gap uniform in a and L, **provided** KS U(1) in
  the 3+1D Coulomb phase is gapless (gap_L → 0; same hypothesis as T057, BEDINGT).
- What remains specifically non-abelian in this picture (OFFEN, not a result): the vertex Gauss law is a triangle /
  intertwiner condition on (j_e) with multiplicities, versus the linear constraint Σ±n_e = 0 for U(1); and the shift
  amplitudes are Clebsch–Gordan coefficients depending on (j, m), versus 1 for U(1).

## 6. Status
| item | label |
|---|---|
| E^a preserve j; j-coupling only magnetic (j → j ± ½) | BEWIESEN |
| H − E_0 ⪰ H_{el,S} − J_S, volume-independent | BEWIESEN |
| Feshbach admissibility for δ_s(z) > 0 | BEWIESEN |
| eigenstate tail bound ‖Q_sψ‖ ≤ (J_e/2δ_s)‖P_{s−½}ψ‖, super-exponential decay | BEWIESEN (fixed a, per link) |
| global simultaneous elimination uniform in L | OFFEN |
| elimination structure separates SU(2) from U(1) | WIDERLEGT for (i)–(iii) alone, BEDINGT on gapless U(1) |
| Gauss-law intertwiner / CG-amplitude content as mass source | OFFEN / UNRESOLVED |

Verification: Claude re-derived §2–§3 (sharpened the projectors: tail Q_s, sharp P_{s−½}) and §5. Referee: pending.
