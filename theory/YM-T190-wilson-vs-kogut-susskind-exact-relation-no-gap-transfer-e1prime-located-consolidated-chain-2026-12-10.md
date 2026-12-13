# YM-T190 — YM-FINAL (O2/O1/E1′): exact relation between the Wilson transfer generator and Kogut–Susskind; scope of the estimates; vacuum-first; E1′ located; consolidated chain

Date: 2026-12-10. Reuses T033, T057, T084, T158, T184 (Satz 147), T186 (Lemma 154), T187, T188, T189, FINAL-PROOF-01.
Status: Satz 171 BEWIESEN (factorisation ZITAT); Lemma 172 BEWIESEN; Kor. 173 BEWIESEN; Prop 174 BEWIESEN (non-transfer, precise); Satz 175 BEWIESEN (scope classification); §4 E1′ located in Lean (EXTERN, unbuilt); O1 remains. Refuter: see the end.

## 1. Satz 171 (exact relation) — BEWIESEN, with the factorisation EXTERN (Lüscher 1977 / Osterwalder–Seiler 1978, primary sources not read; T033 §1)
Setting:
- G = SU(2), isotropic Wilson action S = β Σ_p (1 − ½tr U_p), β = 4/g²;
- temporal gauge, gauge-invariant space ℋ = L²_inv(G^{E_s}).

Then
T̂_W = e^{−aV/2} e^{−aH_E^W} e^{−aV/2},    H_W := −a⁻¹ log T̂_W (up to a constant),
where:
- V = a⁻¹β Σ_{p spatial}(1 − ½tr U_p) is identical to the KS magnetic term (KS: (2/(g²a))Σ(2 − tr U_p) = a⁻¹βΣ(1 − ½tr U_p));
- H_E^W = a⁻¹ Σ_l h_β(j_l), defined by functional calculus of the link Casimirs, with h_β(j) := −log(I_{2j+1}(β)/I_1(β)).

*Proof of the symbol.* The temporal-plaquette factor e^{(β/2)tr(U V⁻¹)} is a central convolution. Its normalised character coefficient in spin j is I_{2j+1}(β)/I_1(β) (T184 §2; checked by the refuter). ∎

KS: H_KS = H_E^KS + V with H_E^KS = (g²/(2a))Σ_l C_2(j_l) = (2/(aβ))Σ_l j_l(j_l+1).

**Lemma 172 (two-sided electric bound, analytic) — BEWIESEN.** For k ≥ 1 and x > 0, with r_k = I_{k+1}/I_k:
arsinh((k+½)/x) < log(1/r_k(x)) < arsinh((k+1)/x).

*Proof.*
- **Upper bound on r_k:** T186 Lemma 154. The identity log(1/R) = arsinh(c/x) holds for R = x/(c+√(x²+c²)).
- **Lower bound on r_k:** R⁻ := x/(c+√(x²+c²)) with c = k+1 is the positive root of 1 − (2c/x)R − R² = 0.
  - In the Riccati equation, F(R⁻) = 1 − ((2k+1)/x)R⁻ − (R⁻)² = R⁻/x.
  - R⁻′ = (c + c²/s)/(c+s)² < 1/(c+s) = R⁻/x, where s = √(x²+c²), because c² < s².
  - So at a touching point r′ = R⁻/x > R⁻′, and r_k cannot cross R⁻ from above.
  - As x → 0: r_k = (x/(2c))(1 − x²/(4c(c+1)) + …) > (x/(2c))(1 − x²/(4c²) + …) = R⁻.
- Taking logarithms gives the claim. ∎

Hence h_β(j) = Σ_{k=1}^{2j} log(1/r_k(β)) lies strictly between Σ_k arsinh((k+½)/β) and Σ_k arsinh((k+1)/β). (Spot-checked with mpmath for β ∈ {1,…,100} and j ≤ 20: no violations. This is a sanity check only; the proof is analytic.)

**Kor. 173 (operator comparison of the electric parts) — BEWIESEN.**
- (a) 0 ≤ H_E^W ≤ (4/3)·H_E^KS. Use arsinh y ≤ y, Σ_k(k+1) = 2j²+3j ≤ (8/3)j(j+1) for j ≥ ½, and the fact that all operators are functions of the commuting Casimirs.
- (b) On spins with j ≤ εβ: h_β(j) ≥ (2/β)C_2(j) − Σ_{k≤2j}((k+½)/β)³/6. Using Σ_{k≤2j}(k+½)³ ≤ 2j(2j+½)³ and (2j+½)/(j+1) ≤ 2, the relative loss is ≤ (2j+½)²/(3β²) ≤ (2ε + 1/(2β))²/3. So H_E^W ≥ (1 − (2ε+1/(2β))²/3)·H_E^KS on these spins.
- (a′) The constant 4/3 is not sharp: the numerical supremum of h/h_KS is ≈ 1.116.
- (c) **No reverse bound.** For fixed β and j → ∞, h_β(j) ~ 2j log(2j/β), while (2/β)C_2 ~ 2j²/β. So inf_j h_β(j)/((2/β)C_2(j)) = 0.

## 2. Prop 174 (no gap transfer between H_W and H_KS) — BEWIESEN, as a precise obstruction
- (i) **Product, not sum.** T̂_W = e^{−aV/2}e^{−aH_E^W}e^{−aV/2} ≠ e^{−a(H_E^W+V)}. The BCH corrections contain a²[H_E^W, V]. Their size is controlled only on low spins and small fields, not uniformly; there is no small parameter at isotropic a_t = a.
- (ii) **Exactly available is log-majorisation** (Araki–Lieb–Thirring, ZITAT): the eigenvalues satisfy λ(e^{−a(H_E^W+V)}) ≺_log λ(T̂_W). This gives Σ_{i≤k}E_i(H_W) ≤ Σ_{i≤k}E_i(H_E^W+V) for every k. It bounds **sums of the lowest levels**; a gap E_1 − E_0 needs bounds in both directions and does not follow.
- (iii) Kor. 173 compares only the electric parts, and only one way (W ≤ (4/3)KS). Even for the sum operator, the one-sided order gives no gap order: gaps are not monotone under form order.
- (iv) KS is the **anisotropic** limit: a_t → 0 with β_t = βξ gives H_E^{W,a_t} → H_E^KS (Lemma 172, β_t → ∞ at fixed j). Trotter–Kato (V bounded at fixed a, L) gives (T̂_{a_t})^{t/a_t} → e^{−tH_KS} (ZITAT Kato/Chernoff).
  - The external family is **isotropic** (PublicWilson: Site = Fin 4 → ZMod l, the same l in every direction). So KS does not belong to the continuum construction.

**Consequence.** Energy estimates for H_KS cannot be transferred **by operator comparison or ALT**. Structure-specific routes are not excluded by this, but see §7. (ALT compares with H_E^W + V, not with H_KS. In infinite dimensions it needs a trace-class remark: T̂ is trace class at fixed a, L.) The K estimates must be proved for T̂_W directly.

## 3. Satz 175 (scope of existing results under O2) — BEWIESEN by inspection of their hypotheses
For q we use the Wilson energy form E_a(f) = a⁻¹⟨f, (1−T̂_W)f⟩ in the ground-state representation, a jump Dirichlet form. Exactly: gap(H_W) ≥ m ⇔ E_a ≥ a⁻¹(1−e^{−am})·Var. Since a⁻¹(1−e^{−am}) → m, the loss is only O(am).

| Result | Uses | Valid for T̂_W? |
|---|---|---|
| T033 P1–P3, T044 P5, T171, T184 Satz 147, T186 Satz 155/157 | T̂_W directly | yes (already formulated for it) |
| T084 two-scale theorem, T185 Satz 151, T187 Satz 159 | abstract Hilbert space, any closed form q | yes, verbatim with q := E_a |
| T159 Satz 87 (Schur) | flat ℝⁿ, chain rule (T159:33–41) | **no** as stated (refuter correction) |
| T057 (KS minorisation, Feynman–Kac Brownian motion) | KS | no; Wilson analogue = T184 Satz 147 (slice conditionals) |
| T158 M1 (Bochner–Kato), Bakry–Émery ρ_hor/ρ_geo, T163, T165, T167 | diffusion (carré du champ, Γ₂) | **no**; E_a is a jump form |
| T159 Satz 91, T160 Satz 92/93, T189 Satz 167 | gradient/divergence structure | **no** as stated; a jump analogue (discrete transport) is OFFEN |
| P14 (T140/T141, KS strong coupling) | KS | no; the Wilson strong-coupling gap is classical (Osterwalder–Seiler 1978, EXTERN) |

**Precise obstruction O2.** The curvature- and transport-based core of the K programme (K1 via M1/Bakry–Émery, K1′ via H⁻¹ transport) lives on the KS diffusion structure. The continuum construction uses T̂_W, a jump generator. No operator compatibility can carry a gap across (Prop 174). So K1, K1′ and K2 must be **re-posed** for E_a. Only the abstract parts survive unchanged.

## 4. E1′: the missing phase-specific structures in the Lean development — located (EXTERN, unbuilt)
In the local clone (commit 3456e5e) the following internal theorems are present. None is exported by `JointExistence`, and none is built:
- **Per-phase reconstruction:** `YM/EveryPhase/Extension.lean:51–80`, `theorem all_characters : ∃ L, Completed F L`. For every character i it provides:
  - a realised theory (`isTheory`);
  - `mink`: the zero-energy space equals ℂ·vacuum, i.e. a **unique vacuum per phase**;
  - `heat`: 0 ≤ ⟨x, (e^{−sH_i} − P)x⟩ ≤ M s^{−2};
  - `commutant`: irreducibility;
  - `depends`: continuity in i;
  - `at_words`: the mixture identity, with the lattice book.
  - It is used in `YM/FullVolume/EveryPhase.lean:13`, `uv_and_every_phase`: "the same actual Wilson family …".
- **Word reflection:** `YM/Euclid/Words.lean:66–75` (`reflect`, distinctness preserved) and `YM/OS/Schwinger.lean:34` (`reflect_twice`).
- **Lattice reflection positivity:** `YM/Slice/Reflection.lean:98` (`reflected_positive`, β ≥ 0). The transfer structure is in `YM/Slice/Hamilton.lean`.
- **Also needed:** full support (`YM/Phase/Mixture.lean:82`, `support : R.μ.IsOpenPosMeasure`); `isTheory`/`euclid`/`into_onto`, which identify ⟨x, bHeat x⟩ with the phase Schwinger functions; uniformity of M in i, for dominated convergence; density of the word vectors in the OS space.
- "Unbuilt" refers to this clone only: Solution.lean → Construction.lean:19 and HierarchyBridge.lean:79 consume `EveryPhase.Completed`, so these items are compiled along with the main theorem. They are still not exported.

**Using it.** With per-phase vacuum uniqueness, every phase clusters in time (`mink` + `heat`: e^{−sH_i} → P). Exponential clustering of the mixture (from (UC_m^T)) then forces, through `depends` and full support, all phase expectations to be equal. That removes the refuter counterexample of T188 §3a, which used a non-positive phase.
- Status: **BEDINGT on these internal Lean theorems (EXTERN, unbuilt, not exported)**.
- Making them usable requires exporting them into the public statement and running the build, neither of which can be done here.

## 5. Vacuum-first reconstruction (O1)
- **Vacuum-first means:** continuum limits of the lattice vacuum states Ω_{a,L} (time extent ∞), for which (M_W) gives clustering directly (T188 Lemma 163).
- **What is missing:** UV compactness and convergence for these states. The external construction (E1) and its internal development cover only the symmetric periodic tori `period p · denominator N` in all four directions. The Lean statement gives no convergence for slab or infinite-time states.
- **Thermal route:** this is still the Z_⊥ obligation of T188 Lemma 164 (ε(a,L) = Z_⊥/(1+Z_⊥) → 0 in the iterated limit). The gap does not imply it (T188 Prop 165).
- **Result: no valid vacuum-first construction from the available material. O1 remains**, in one of two forms:
  - (O1a) uniform thermal suppression;
  - (O1b) an external construction for slab/infinite-time states.
  - Both are OFFEN.

## 6. Consolidated proof chain (single consistent version)
1. **(K_W)** K1 ∧ K1′ ∧ K2, re-posed for the Wilson energy form E_a (§3). OFFEN.
2. (K_W) ⇒ (M_W): gap(H_W) ≥ m uniformly in a and L. This uses the abstract two-scale theorem (T084 / P7, valid for E_a). BEWIESEN as an implication.
3. (M_W) ∧ (O1) ⇒ (UC_m^T) on the tori of the external family, for t ≤ L_p/2 (T188 Lemma 163/164). BEWIESEN as an implication; O1 OFFEN.
4. (UC_m^T) ∧ (E1′) ⇒ for every limit point: one phase, a unique vacuum, spec(H) ⊆ {0} ∪ [m, ∞), Wightman mass gap ≥ m, nontrivial (TraceTest), every compact G with simple 𝔤 (T188 Satz 166 + §4 here). BEWIESEN as an implication; E1′ EXTERN (internal Lean, unbuilt).
- Premise check: (M_W) must hold for the **existential** family C of the construction (isotropic, β/log(1/a) → some slope, β̄ large).
- **KS-based results are not links in this chain** (§3).
- **Final status: UNRESOLVED.** The open links are (K_W), O1 and the build/export of E1′.

## 7. Owner request "Resolve O2": transfer through a uniform quadratic-form comparison — precise obstruction
**Setting (stated explicitly).**
- Both operators act on the **same** physical space ℋ = L²_inv(G^{E_s}): temporal gauge, Gauss law = gauge-invariant functions, the same spatial lattice Λ_{a,L}, β = 4/g², and the same V (§1).
- Normalisation: T̂ := T̂_W/‖T̂_W‖, so 0 < T̂ ≤ 1 with T̂Ω_W = Ω_W, and H_W := −a⁻¹ log T̂ ≥ 0, H_W Ω_W = 0.
- KS: H_KS − E₀^KS ≥ 0 with ground state Ω_KS.
- The vacua differ, and so do the ground-state representations L²(|Ω_W|²) and L²(|Ω_KS|²).

**Lemma 176 (exact) — BEWIESEN.**
- H_W ≥ A := a⁻¹(I − T̂), by functional calculus and −log x ≥ 1 − x on (0,1].
- Both have the same eigenvectors, and gap(A) = a⁻¹(1 − e^{−a·gap(H_W)}). So gap(H_W) ≥ gap(A), and gap(A) ≥ m(1 − am/2) whenever gap(H_W) ≥ m.
- So it suffices to bound A from below. A is a bounded operator: 0 ≤ A ≤ a⁻¹.

**Refuter correction to §7 (2026-12-10, research 0.75).** Props 177(b), 178 and 179 are corrected below. The originals are kept underneath, struck out in substance.

**Prop 177 (corrected).**
- (a) BEWIESEN but a strawman: it only excludes comparing a bounded A with an unbounded H_KS. The natural comparison between two bounded operators, I − T̂ ≥ c(I − e^{−aH̃_KS}) + d, is handled by Prop 178′.
- (b) The step "T̂_W ≥ e^{−a‖V‖}e^{−aH_E^W}" is **WIDERLEGT**: false for non-commuting operators (rank-one counterexample; U(1) one-link numerics by the refuter).
  - Repair via ALT (Prop 174(ii)): H_W ≥ cH_KS + d would give Σ_{i≤k}E_i(H_E^KS) ≤ c⁻¹[Σ_{i≤k}E_i(H_E^W) + k(‖V‖ + const − d)]. That contradicts eigenvalue counting, since the Wilson electric term grows like j log j against j² for KS.
  - BEDINGT on writing out that counting lemma.

**Prop 178′ (gap transfer is bounded by the vacuum overlap) — BEWIESEN.**
- Normalise λ₀(X) = λ₀(Y) = 0 and suppose X ≥ cY + d.
- Then 0 = ⟨Ω_X, XΩ_X⟩ ≥ c⟨Ω_X, YΩ_X⟩ + d ≥ c·gap(Y)(1 − |⟨Ω_X,Ω_Y⟩|²) + d.
- The gap obtained from this comparison is therefore at most c·gap(Y)·|⟨Ω_W,Ω_KS⟩|² (min-max plus this bound on d).
- Both vacua are positive (Perron–Frobenius), so the overlap is the Hellinger affinity of ν_W and ν_KS.
- A volume-uniform transfer needs inf_L ⟨Ω_W,Ω_KS⟩ > 0. (The earlier min-max bracket with λ₁ was wrong, and the frustration-free/local-sum step was heuristic. Both are replaced by this.)

**Prop 179 (corrected) — BEDINGT** on ν_W ≠ ν_KS, ergodicity of both, and an argument that singular infinite-volume limits force the finite-volume affinity to 0. (The finite-volume measures are not restrictions of the infinite-volume ones.) Holley–Stroock is only one route.
- Expected (Vermutung, Anderson-orthogonality type): ⟨Ω_W,Ω_KS⟩_L ≤ e^{−c|Λ_L|}.
- Then Prop 178′ rules out every form-comparison transfer uniformly in volume.

**Result (corrected).** No transfer by form comparison. This is BEWIESEN up to the volume behaviour of the vacuum overlap, which is BEDINGT/Vermutung.
- §7 does **not** rule out structural routes:
  - following the gap along the anisotropic family from ξ = ∞ to 1;
  - automorphic equivalence or stability.
- Both would need the gap along the whole path, and the difference is not small at a_t = a. Rescaling the coupling does not help (j log j against j²).

**Original text (superseded):**
**Prop 177 (no global form comparison in either direction) — BEWIESEN, at every fixed a, L, for every c > 0 and d ∈ ℝ.**
- (a) **A ≥ c(H_KS − E₀^KS) + d is impossible**, because A ≤ a⁻¹ while H_KS is unbounded above.
- (b) **H_W ≥ c·H_KS + d is impossible.**
  - T̂_W ≥ e^{−a‖V‖}e^{−aH_E^W}, since V is bounded at fixed volume.
  - log is operator-monotone, so H_W ≤ ‖V‖ + H_E^W + const.
  - For f_j = χ_j(U_l), a spin-j character on one link: ⟨f_j, H_W f_j⟩ ≤ ‖V‖ + a⁻¹h_β(j) + const = O(j log j) (Kor. 173(c)).
  - On the other hand ⟨f_j, H_KS f_j⟩ ≥ (g²/2a)C_2(j) ~ j². Let j → ∞.
- (c) The reverse direction (KS ≥ c·H_W + d) is not needed for a transfer: it would give an upper bound on the Wilson gap.

**Prop 178 (form order does not carry a gap without vacuum-tight matching) — BEWIESEN.**
- If X ≥ cY + d on a subspace containing both ground states, then min-max gives
  gap(X) ≥ c·gap(Y) − [λ₁(X) − cλ₁(Y) − d],
  and the bracket is ≥ 0.
- The trivial example X = diag(1,1) ≥ Y = diag(0,1) has gap(X) = 0 while gap(Y) = 1.
- A uniform transfer therefore needs ⟨Ω_Y, (X − cY − d)Ω_Y⟩ ≤ η < c·gap(Y), **uniformly in the volume**.
- X − cY − d is a sum of local nonnegative terms R_x. Volume uniformity then forces Σ_x⟨Ω_Y, R_xΩ_Y⟩ ≤ η: almost every local term must almost annihilate Ω_Y. This is a frustration-free matching of the two vacua. For A vs H_KS (or H_W vs H_KS), with different electric terms (Kor. 173) and a product vs a sum (Prop 174), it fails at every site.
- Restricting to a low-energy window does not help: choosing the window already presupposes the spectral information (the gap) that is supposed to be transferred.

**Prop 179 (measures: Dirichlet-form transfer is not uniform in volume) — BEDINGT on ν_W ≠ ν_KS.**
- The K estimates are formulated as forms in L²(ν_KS), ν_KS = |Ω_KS|² (T158, T057).
- Transferring them to L²(ν_W) needs sup_L ‖dν_W^L/dν_KS^L‖_{∞} < ∞ and the reverse (Holley–Stroock type).
- Uniform density bounds pass to the infinite-volume limit as mutual absolute continuity.
- Two **distinct** translation-invariant ergodic states are mutually singular (ergodic theorem; ZITAT). So uniform constants exist only if ν_W = ν_KS in infinite volume, which there is no reason to expect at any a.

**Result (acceptance criterion not met; precise obstruction).**
- Exactly available: H_W ≥ a⁻¹(I − T̂_W), which costs only O(am) in the gap (Lemma 176).
- **No uniform quadratic-form comparison carries the KS mechanism to the Wilson operator:**
  - globally impossible in both directions (Prop 177);
  - even when it exists, it carries no gap without volume-uniform, vacuum-tight matching (Prop 178);
  - the vacuum measures are not comparable uniformly in volume (Prop 179).
- **Consequence:** K1, K1′ and K2 must be proved directly for A = a⁻¹(I − T̂_W) on L²(ν_W) (§3: only the abstract parts survive), not transferred from KS.
- Nothing small-field-only was used here; Prop 177(b) uses high spins at fixed volume.
