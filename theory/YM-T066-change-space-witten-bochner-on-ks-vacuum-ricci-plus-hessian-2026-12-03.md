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

Verification: Claude re-derived §2–§3, added horizontality, G5 assessment and the T043 relation. Referee: §7.

## 7. Referee corrections (2026-12-03; one wrongful weakening, rest OK/IMPRECISE)
- **§2.** Finite volume: Ω smooth positive, L_0 compact resolvent ⇒ the infimum is a **minimum**, attained at the first
  non-zero eigenfunction (f ∈ H², f ∉ ker). In limits: equality with inf σ(L|ker⊥). "Equivalently": L_1 on the closure of
  d(D(L_0)^G). F gauge-invariant since Ω unique and positive.
- **§2 horizontality — wrongful weakening (G9), corrected.** df is horizontal, but |∇²f|² has vertical and mixed parts
  (∇²f(X,X) = ½⟨∇|X|²,∇f⟩; mixed part = O'Neill A-tensor). On the quotient B (free action), L²(ν)^G ≅
  L²(B, e^{−F}vol(orbit)dvol_B) with Bakry–Émery tensor **R^B = R_F|_hor + 2|A|² + |T|² ≥ R_F|_hor** (Besse 9.36; −log
  vol(orbit) absorbs mean curvature). The exact formula is the same on M and B, but the pointwise route must be stated
  on B with R^B — the product-manifold version discards exactly the positive orbit-space curvature (Moncrief–Marini–
  Maitra, Mondal). Orbifold singularities at reducible configurations: OFFEN.
- **§3.** Non-compact ℝ^E, transverse modes; the pointwise bound κ·2ω is sharp (Gaussian saturates); "fails" = gives
  ω_min → 0 correctly. Compact U(1) has no Gaussian vacuum.
- **§4 normalisation.** −Δ = ΣE² (eigenvalues j(j+1)) ⇔ SU(2) = S³ of radius 2 ⇒ Ric = ½ g per link ⇒ κ·Ric = g²/(4a)
  (strong-coupling gap 3κ ≥ κ/2: consistent).
- **§4 caveats.** The G5 inference is conditional on asymptotic-freedom scaling (unproven) and needs L ≳ 1/g²; F smooth ⇒
  the failure set is open, hence of positive ν-measure. The T043 §3 cross-reference is not the relevant check (vertical,
  Euclidean S). Sharper: perturbative (Gaussian) F has Hess F ≥ 0 on transverse modes (Christoffel corrections O(g²)),
  which would give Δ ≥ g²/(4a), contradicting perturbative gluons ~2π/(La) once L > 8π/g². So **Hess F ≲ −Ric on
  horizontal directions is a non-perturbative prediction** (testable). The same scaling argument rules out a uniform
  pointwise bound on R^B: both pointwise routes INCOMPLETE_METHOD (not WIDERLEGT).
- **References (ZITAT, verified; heuristic papers marked).** Shen–Zhu–Zhu, CMP 400 (2023) 805–851, arXiv:2204.12737
  (strong coupling, LSI/PI and mass gap for small β, 't Hooft scaling; uniqueness via Kendall–Cranston coupling).
  Moncrief–Marini–Maitra, arXiv:1809.06318, Ann. Math. Sci. Appl. (2019) — heuristic; abelian factor of orbit space
  flat. Mondal, JHEP 12 (2023) 191, arXiv:2301.06996 — heuristic (assumes quantised theory; scale from glueball input).
