# YM-T066 — The "change space": Witten/Bochner on the KS vacuum measure, R_F = Ric + Hess F

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, heuristic, conjecture, G9 labels.
Source: owner derivation (2026-12-03, "Veränderung des Vakuums als Zustand"), checked by Claude. Referee: see §7.
Direction control: this is route B5 / OBL-WITTEN (T043) transposed from the Euclidean Wilson measure e^{−S} to the KS
time-zero vacuum ν = e^{−F}. §2 is an exact (equivalent) reformulation; §4 is the sufficient pointwise form, strictly
stronger than the gap (T043 §4). No result of type (1).

## 1. Setting
κ = g²/2a, ν = Ω²dU = e^{−F}dU on SU(2)^E (bi-invariant product metric), ψ = fΩ, L_0 = κ(−Δ + ∇F·∇) on L²(ν)^G
(ground-state transform, T059). L_1 = κ(∇*_ν∇ + Ric + Hess F) on 1-forms (weighted Hodge/Witten Laplacian).

## 2. Exact identities (BEWIESEN; owner, standard)
- Intertwining dL_0 = L_1 d (Bochner–Weitzenböck with weight; ZITAT Bakry–Émery, Helffer–Sjöstrand).
- Weighted Bochner: ∫(L_0f/κ)²dν = ∫(|∇²f|² + R_F(df,df))dν, R_F = Ric + Hess F.
- Spectral theorem on mean-zero f: ∫(Lf)²/∫fLf ≥ λ_1 with equality at the bottom, so
  **Δ_phys = κ inf_{f gauge-inv., non-const} ∫(|∇²f|² + R_F(df,df))dν / ∫|df|²dν** (owner's formula; exact, as an
  infimum, approached by the bottom of the spectrum). Equivalently: the non-zero spectrum of L_0 = spectrum of L_1 on
  exact gauge-invariant 1-forms. G8: equivalent reformulation.
- For gauge-invariant f, df is horizontal (annihilates gauge Killing fields), so only R_F on horizontal directions
  enters; the T043 §3 vertical-form obstruction (which came from link-dependent weights) does not arise here.

## 3. Maxwell calibration (BEWIESEN; owner)
Canonical mode: Ω ∝ e^{−ω q²/2} ⇒ F = ωq² + c, Ric = 0, F″ = 2ω, κ = ½ (kinetic −½∂²) ⇒ Δ_k = ω_k → 0. The exact formula
reproduces the photon; the pointwise form (§4) gives inf R_F = 2ω_min → 0 — fails as required (G4).

## 4. Pointwise Bakry–Émery form (sufficient; strictly stronger; assessment)
- R_F ≥ ρ on horizontal directions, ν-a.e. ⇒ Δ_phys ≥ κρ (drop |∇²f|²). Strictly stronger than the gap (T043 §4).
- Ric(SU(2)^E) is a positive constant per link (O(1) in the KS metric), so κ·Ric ~ g²/a: a lattice-scale (Casimir-type)
  bound. G5 (heuristic, DIRECTION-CONTROL scaling check): along β(a), aΔ ~ e^{−1/(2b₀g²)} ≪ g², so if the pointwise form
  held with ρ ≳ Ric it would contradict asymptotic-freedom scaling. Hence at weak coupling Hess F must be ≲ −Ric in some
  horizontal directions on a set of positive ν-measure (non-convex F), and the pointwise route fails there. Consistent
  with T043 §3 (indefinite Hess S of order √β at typical configurations). Label: INCOMPLETE_METHOD at weak coupling.
- Strong coupling: prior art for the Euclidean Wilson measure — Bakry–Émery with Ric(SU(N)) dominating Hess S gives
  LSI and exponential decay for small β (ZITAT, from memory: Shen–Zhu–Zhu, CMP 2023, "A stochastic analysis approach to
  lattice Yang–Mills at strong coupling"). Owner-cited geometric approaches: Moncrief–Marini–Maitra 2018 (orbit-space
  curvature as a source of mass), Mondal 2023 — unchecked here.

## 5. What is new relative to T043 and what remains
- New: the exact infimum identity on the KS vacuum (§2) and the horizontality observation (no vertical obstruction for
  gauge-invariant f). The |∇²f|² term is the only lever beyond pointwise R_F: on compact SU(2)^E there are no
  non-zero parallel gradient fields, so ∇²f ≢ 0 for non-constant f — but quantitatively this is Bochner again (circular
  unless estimated independently).
- OFFEN: an integrated (non-pointwise) lower bound — R_F ≥ ρ − W with W controlled in an averaged/Kato sense on
  horizontal directions, uniform in L and along β(a); Maxwell must fail (W cannot be compensated when Ric = 0).
- Owner hypothesis (conjecture): the mass is the energetic impossibility of changing the non-abelian structure
  arbitrarily slowly and coherently — operationally: inf of the §2 quotient over collective f.

## 6. Status
| item | label |
|---|---|
| dL_0 = L_1d; weighted Bochner; exact infimum formula for Δ_phys | BEWIESEN (equivalent reformulation) |
| only horizontal R_F enters for gauge-invariant f | BEWIESEN |
| Maxwell: Δ_k = ω_k → 0 | BEWIESEN |
| pointwise R_F ≥ ρ ⇒ Δ ≥ κρ | BEWIESEN (sufficient, strictly stronger) |
| pointwise route at weak coupling | heuristic failure (G5) — INCOMPLETE_METHOD |
| integrated/Kato-type R_F bound uniform in L, a | OFFEN |

Verification: Claude re-derived §2–§3, added horizontality, G5 assessment and the T043 relation. Referee: pending.
