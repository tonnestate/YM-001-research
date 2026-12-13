# YM-T138: Certified spectral truncation of the Kogut–Susskind Hamiltonian

Date: 2026-12-05.

**Labels and method.** Labels BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, EXTERN, ZITAT. Scientific method as in `/root/.claude/CLAUDE.md`.

**Input.** Owner directive "Certified Quantum Filtering of the Complete Physical Spectrum" (2026-12-05):
- Verify ‖Q_nP_δ‖ ≤ J/((κ/4)n(n+2) − J − δ)·‖Q_{n−1}P_δ‖.
- Verify the factorial bound.
- Build a filter.
- Run SU(2)/SU(3)/G₂ with a Maxwell control.
- Check whether the result implies a continuum gap.

## 1. Setting

**Hamiltonian.** H = κΣ_e C_e − γΣ_p W_p on L²(G^E)^{gauge}, with W_p = Re χ_F(U_p).
- SU(2): F = ½, so C = j(j+1) = n(n+2)/4 with n = 2j.
- U(1): C = n².

**Projectors.** For a fixed edge e:
- Q_{≥n} = projector onto d(λ_e) ≥ n, where d is the depth in the fusion graph of F, F̄. For SU(2), d = 2j.
- P_δ = spectral projector of H onto (−∞, E₀+δ]. No gap is assumed anywhere.

**Splitting.** H = A + V_e with V_e = −γΣ_{p∋e} W_p. A commutes with all Q_{·,e}.
- J := ‖V_e‖ ≤ γ N_p(e) d_F.
- 2D square lattice: J = 4γ (SU(2)). 3D cubic: J = 8γ.

## 2. The local bound (BEWIESEN)

**Lemma A (selection; Clebsch–Gordan / fusion).** W_p changes λ_e by tensoring with F or F̄. Hence d_e changes by at most ±1, and Q_{≥n} V_e Q_{≤n−2} = 0.
- For SU(2) this is exactly j ⊗ ½ = (j+½) ⊕ (j−½).
- For general G the depth d is a graph metric, so tensoring changes it by at most 1.

**Lemma B (local ground-state comparison; diamagnetic).**
- *Definition.* Let A′ = A − κC_e, i.e. H without C_e and without the plaquettes through e. Let E′(n) = inf spec A′ on the sector λ_e with d = n. Then
  E′(n) ≥ E′(0) ≥ E₀.
- *Proof.*
  - (i) Peter–Weyl in U_e: the sector λ_e consists of gauge-covariant functions G^{E∖e} → V_λ ⊗ V_λ*, i.e. static charges at the ends of e.
  - (ii) A′ acts componentwise as a scalar Schrödinger operator: the Laplacian on G^{E∖e} plus the real potential −γΣRe χ_F.
  - (iii) e^{−tA′} has a positive kernel (Feynman–Kac / heat kernel × positive factor). Therefore |e^{−tA′}f| ≤ e^{−tA′}|f| pointwise (Kato). This gives inf spec on the covariant sector ≥ inf spec on scalar functions. The scalar ground state is gauge-invariant, so that infimum = E′(0).
  - (iv) E₀ ≤ ⟨ψ′₀, Hψ′₀⟩ = E′(0), because C_e = 0 on the n = 0 sector and ⟨V_e⟩ = 0 there (V_e shifts n). ∎
- Steps (iii)/(iv) are standard functional analysis. Positivity of the heat kernel on compact G is EXTERN-standard, not re-derived.

**Lemma C (Sylvester, one-sided separation).**
- *Statement.* Let S ≥ a and T ≤ b with a > b, both self-adjoint. Then the solution of SX − XT = Y satisfies ‖X‖ ≤ ‖Y‖/(a − b).
- *Proof.* X = ∫₀^∞ e^{−tS} Y e^{tT} dt, so ‖X‖ ≤ ∫ e^{−t(a−b)} dt ‖Y‖. ∎

**Satz 17 (BEWIESEN).** With c(n) = min{C(λ) : d(λ) ≥ n}:

  ‖Q_{≥n}P_δ‖ ≤ J/(κ c(n) − δ) · ‖Q_{≥n−1}P_δ‖, whenever κ c(n) > δ.

*Proof.*
- Let X = Q_{≥n}P_δ. Then A X − X (HP_δ) = −Q_{≥n} V_e P_δ = −Q_{≥n} V_e Q_{≥n−1} P_δ (Lemma A).
- On Ran Q_{≥n}: A ≥ κc(n) + E′(≥n) ≥ κc(n) + E₀ (Lemma B).
- On Ran P_δ: HP_δ ≤ E₀ + δ.
- Lemma C gives the claim. ∎

**Comparison with the proposed estimate.**
- The proposed denominator (κ/4)n(n+2) − J − δ is **correct but weaker**: it follows a fortiori.
- −J is unnecessary for the Sylvester bound. It is needed for the **Feshbach invertibility**: Q̄HQ̄ = Q̄AQ̄ + Q̄V_eQ̄ ≥ E₀ + κc(N) − J, so the single-edge Feshbach map is isospectral for z ≤ E₀ + δ when κc(N) − J − δ > 0.
- Both denominators therefore have a precise role.
- The Q_n version of the proposal (an exact level) follows from Q_n ≤ Q_{≥n}.

**Factorial bound (BEWIESEN, SU(2)).**
- If δ ≤ κN(N+2)/8, then κc(m) − δ ≥ κm²/8 for m ≥ N. Iterating with ‖Q_{≥N−1}P‖ ≤ 1 gives
  ‖Q_{≥n}P_δ‖ ≤ Π_{m=N}^n 8J/(κm²) = (8J/κ)^{n−N+1} ((N−1)!/n!)².
- This is the proposed bound, valid with the improved denominator.

**General G (BEWIESEN).**
- c(n) ≥ α_G n², with α_G = inf C(λ)/d(λ)² > 0: the Casimir is a positive quadratic form, and d ≤ Σ m_i a_i is linear (Cartan components).
- Normalisations C(F): SU(2) 3/4, SU(3) 4/3, G₂ 12.

| G | α_G | α_G/C(F) | Source |
|---|---|---|---|
| U(1) | 1 | 1 | C = n² |
| SU(2) | 1/4 | 1/3 | n(n+2)/4 |
| SU(3) | 1/4 (inf, p = q → ∞) | 3/16 | d = p+q exactly (BFS, `casimir_depth`); C = (p²+q²+pq+3p+3q)/3 |
| G₂ | ≥ 3/2 | ≥ 1/8 | d ≤ a+2b; C = 2a²+6ab+6b²+10a+18b; numerical inf on the grid 1.5224 → 3/2 |

## 3. Numerical verification (empirical evidence, f64; margins ≥ factor 2–10 over roundoff 1e−13)

**Code.**
- `compute/ym_barrier/src/bin/ks_ladder.rs`: exact gauge-invariant spin-network basis of an SU(2) ladder with 3-valent vertices. W_p is a product of four 6j vertex factors (Racah formula).
- Validation:
  - |W − Wᵀ| = 1.6e−15.
  - [W₁, W₂] = 2.4e−15 away from the cutoff.
  - P = 1 gives W|j⟩ = |j+½⟩ + |j−½⟩ exactly.
  - Householder/QL matches Jacobi to 2e−12.
- U(1) ladder in plaquette variables.
- `ks_plaquette.rs`: single plaquette for U(1), SU(2), SU(3), G₂. Exact fusion via Racah–Speiser; Weyl dimension check 0 deviation.

**Satz 17, SU(2) ladder (P = 2, nmax = 14, dim 932).**
- Runs: γ ∈ {1, 3, 6}; edges: end rung, rail, middle rung (N_p = 2); δ up to 12, dim P_δ up to 9.
- No violation in 60+ (n, γ, e) points.
- Measured ratio / bound ≈ 0.1–0.3. Example: γ = 6, middle rung, n = 10 gives 0.131 vs 1.33.

**Lemma B, measured.** E′(n) − E′(0) > 0 at every point, growing like κc(n). Example: middle rung, exactly 2c(n), with values 12, 22.5, 36, 52.5. E′(0) − E₀ ≥ 0 everywhere.

**General G (single plaquette).** No violation for (κ, γ, δ) ∈ {(1,1,0), (1,10,5), (1,40,20)} for SU(2), SU(3), G₂ and U(1). The one apparent violation, SU(3) at d ≥ 13, occurred at ‖QP‖ = 1.1e−15, which is the roundoff floor.

## 4. The filter: certified Rayleigh–Ritz enclosure for the global spin cutoff

**Satz 18 (BEWIESEN).**
- *Setting.* Π = projector onto {d_e ≤ N for all e}. P_k = projector onto the lowest k eigenvectors (E_{k−1} − E₀ = d_k).
- *Quantities.* η = ‖(1−Π)P_k‖ ≤ Σ_e ‖Q_{>N,e}P_k‖, and ε_e = ‖Q_{>N,e}P_k‖. If η < 1:

  λ_i(H) ≤ λ_i(ΠHΠ) ≤ E₀ + [d_k(1+η) + 2γ Σ_e N_p(e) d_F/2 · ε_e]/(1 − η²) for i < k.

*Proof.*
- Lower side: Cauchy interlacing (compression).
- Upper side: min–max on ΠRan P_k, which has dimension k because η < 1. For ψ ∈ Ran P_k:
  ⟨ψ, ΠKΠψ⟩ = ⟨ψ, Kψ⟩ − ⟨Π̄ψ, Kψ⟩ − ⟨Πψ, HΠ̄ψ⟩, with K = H − E₀.
  - ‖Kψ‖ ≤ d_k.
  - ΠHΠ̄ involves only plaquettes with an edge at level N+1.
  - Hence |⟨Πψ, HΠ̄ψ⟩| ≤ Σ_p γ‖W_p‖ Σ_{e∈p} ε_e.
- The ε_e are bounded a priori by Satz 17, so the filter is certified without knowing H's eigenvectors. ∎

**Numerics (`ks_ladder rr`, SU(2), P = 2, reference nmax = 14).**
- Interlacing holds everywhere.
- The actual error is ≈ η², the bound is ∝ η (conservative):
  - γ = 1: N = 4 gives 3.5e−7 vs bound 3.8e−3; N = 6 gives 1.5e−12 vs 8.0e−6.
  - γ = 6: N = 6 gives 3.2e−4 vs 0.15; N = 10 gives 4.6e−11 vs 5.0e−5.
- **No state is lost.** For every i < k the eigenvalue is enclosed, and dim ΠRan P_k = k.
- The quadratic sharpening (error ∝ η²) is OFFEN as a theorem.

**Single-edge Feshbach–Schur (BEWIESEN).** For κc(N) − J − δ > 0 the Schur complement on Q_{<N,e} is exactly isospectral in the window (§2).
- Iterating over all edges needs Lemma B for the nonlocal effective operator. Its positivity is **OFFEN**.
- Satz 18 replaces this step without that assumption.

**Status of the tools named in the directive.**
- RustedDuck exact arithmetic was not used. f64 is sufficient here: margins ≥ 2× and residual 1e−13. Interval certification is OFFEN.
- PNP algebraic contraction was not needed. The filter is exact linear algebra on the spin-network basis.

## 5. Volume, continuum, gap: what the compression can and cannot do

**Volume (BEWIESEN from Satz 17/18).**
- The bound per edge is volume-independent: J and c(n) are local, and dim P_δ is arbitrary.
- The global error grows like |E|·ε_N.
- Since ε_N decays factorially, N ~ log|E|/log log|E| suffices for a fixed error.
- The local Hilbert space therefore grows only logarithmically. The total dimension stays exponential in |E|, so this gives no scalable brute-force method.

**Continuum (BEWIESEN, given the standard KS normalisation κ = g²/2a, γ = 1/(g²a), EXTERN).**
- J/κ = 2N_p d_F/g⁴. The bound becomes effective from n* ≈ √(2N_p d_F/α_G)/g².
- With asymptotic freedom (g² ~ 1/log(1/aΛ), EXTERN), n* ~ log(1/aΛ).
- The truncation is **not uniform** in a, but it grows only logarithmically.
- This is a pure UV statement about the local electric flux. It has the same role as `large_contraction` (T136 Satz 9).

**Gap (central finding).**
- *Satz 19 (BEWIESEN, Maxwell control).*
  - Satz 17 and Satz 18 hold for U(1) with α = 1 and the same J: verified numerically in §3.
  - 3+1-dimensional compact U(1) at weak coupling has a massless photon phase (Guth 1980, Fröhlich–Spencer 1982; EXTERN, not read).
  - So no argument that uses only Satz 17/18 (local Casimir growth + CG selection + Sylvester) can give a volume- and a-uniform gap. Such an argument would also apply to U(1).
- *Distinguishing limits of the estimate from limits of the theory.* This is a limit of **this estimate**, demonstrated by the control. It is not a statement about Yang–Mills.
- *Finite volume (BEWIESEN, trivial).*
  - The positive kernel of e^{−tH} makes the ground state simple (Perron–Frobenius). The resolvent is compact (C_e → ∞).
  - Hence E₁ − E₀ > 0 in **every** finite volume, for **every** G, U(1) included.
  - A finite-volume certification of a positive threshold is therefore not evidence for a mass gap.
- *What the continuum gap requires (OFFEN).*
  - A lower bound on E₁ − E₀ in physical units, uniform in L/a → ∞ and a → 0.
  - It must use a genuinely nonabelian input that fails for U(1): nonabelian Casimir structure on **loops** (6j recoupling, i.e. the confinement mechanism), not on single edges.
  - This is exactly T046 (IR) for the level-0 theory.
- *Next probe.* Compare the 6j recoupling signs vs U(1) in E′(n) − E′(0) as a function of loop length (string tension at strong coupling, κc·length). Test whether E′(n) − E′(0) ≥ σ·dist holds uniformly in γ. For U(1) it must fail at weak coupling in 3+1D (2+1D is gapped by Polyakov, EXTERN, and is therefore not a control).

## 6. Verdict

- **Proposed local estimate: CONFIRMED** (BEWIESEN) in a sharper form, with denominator κc(n) − δ. The −J term belongs to the Feshbach invertibility.
- **Factorial bound: CONFIRMED** (BEWIESEN) for SU(2), with the stated δ condition. Generalised to all compact G via α_G.
- **Filter: CONFIRMED.** Rayleigh–Ritz enclosure with certified a-priori error (Satz 18), numerically checked, no states lost. Iterated Feshbach is OFFEN.
- **Gap from compression: FALSIFIED as a strategy on its own** (Satz 19, Maxwell control).
  - Confidence 0.9. Residual unknown: whether a loop variant of Lemma B (static-charge energy ≥ σ·dist) can be derived from the same positivity. That is the next research step.
  - The continuum gap remains OFFEN.

## 7. Reproduce

- `cd compute/ym_barrier`
- `~/.cargo/bin/cargo build --release --bin ks_ladder --bin ks_plaquette --bin casimir_depth`
- `target/release/ks_ladder` runs the validation.
- `target/release/ks_ladder su2 2 14 1 <γ> <δ> <edge>`, for edges 2, 4, 5.
- `target/release/ks_ladder u1 2 14 1 <γ> <δ> 2`
- `target/release/ks_ladder rr 2 14 1 <γ> 3`
- `target/release/ks_plaquette <κ> <γ> <δ>`
- `target/release/casimir_depth`
- No git commit. Date: 2026-12-05.

## 8. REFUTE corrections (independent refuter, 2026-12-05; these override the text above)

**Overall verdict: prototype.** The core theorems (Lemma A/B, Satz 17, factorial bound, α_G) are confirmed.

**Independent checks run by the refuter:**
- Vacuum Haar moments ⟨0|ΠW_p^{a}|0⟩ = products of Catalan numbers, exact for 7 sequences. This confirms the 6j vertex factors and the shared-rung recoupling.
- Weyl dimension check deviation 0.
- Satz 17 rerun: 0 violations.

| Item | Verdict | Correction |
|---|---|---|
| ~~"Q_n version follows from Q_n ≤ Q_{≥n}"~~ (§2) | kill → **OFFEN** | ‖Q_{n−1}P‖ ≤ ‖Q_{≥n−1}P‖ points the wrong way on the right-hand side, and Q_nV_e also couples to n+1. Numerically not violated (n = 10, 11: 0.049/0.041 vs 0.80/0.58). The literal form of the owner's estimate (with Q_n) is therefore unproven. The Q_{≥n} form is BEWIESEN. |
| §3 Lemma B "measured" on the middle rung | degenerate | Without both plaquettes A′ is purely electric (exact multiples of c(n)). Only the end-rung and rail data carry evidence. |
| §3 "60+ points" for Satz 17 | qualified | Only points with bound < 1 are a test: 183 of 339 in the refuter's rerun. ~~Example 0.131 vs 1.33~~ is vacuous. Informative example: γ = 1, middle rung, n = 10, 0.024 vs 0.22. |
| Satz 18 "certified without knowing H" | prototype → closed by bootstrap below | — |
| Satz 18 "every eigenvalue enclosed" | corrected | Enclosure for E_i only with k = i+1. The code tests k−1. |
| §5 KS normalisation | factor 2 | For SU(N) with Re tr: γ = 2/(g²a), so J/κ = 4N_p d_F/g⁴. n* ~ log(1/aΛ) unchanged. EXTERN. |
| Satz 19 | BEWIESEN → **BEDINGT** | The massless U(1) phase (Guth, Fröhlich–Spencer) is EXTERN and not read. The precise meaning of "uses only Satz 17/18" is: any proof whose hypotheses are local Casimir growth c(n) ≥ αn², fusion selection, real-valued plaquettes and positivity, i.e. all hypotheses also satisfied by U(1). Confidence 0.75. |
| Volume | confirmed | η ≤ Σε_e is a union bound. dim P_δ grows with volume (harmless: the bound is in operator norm). |

**Satz 18′ (bootstrap from quantities of ΠHΠ only; BEWIESEN by the following argument, not yet re-checked by a refuter).**
- Let μ_i = λ_i(ΠHΠ), let ε_e(δ) be the a-priori bound from Satz 17 (depending only on κ, J, c(n), δ), and set R(δ) = γ d_F Σ_e N_p(e) ε_e(δ).
1. **k = 1, δ = 0:** μ₀ − R(0)/(1−η₀²) ≤ E₀ ≤ μ₀. Lower side by Satz 18 with d₁ = 0; upper side by interlacing.
2. **δ_k := μ_{k−1} − μ₀ + R(0)/(1−η₀²)** satisfies δ_k ≥ E_{k−1} − E₀, by interlacing and step 1. ‖Q P_k‖ ≤ ‖Q P_{δ_k}‖ (P_k ≤ P_{δ_k}) and the Satz 17 bound is monotone in δ, so ε_e(δ_k) is admissible.
3. **Satz 18 with k = i+1:** E_i ∈ [μ_i − (δ_k η + R(δ_k))/(1−η²) − …, μ_i]. More precisely, μ_i ≤ E₀ + (δ_k(1+η) + R)/(1−η²), with E₀ ≥ step 1.
- Every number is computed from c(n), J, κ, γ, δ and the spectrum of the finite matrix ΠHΠ. The filter is therefore **a-priori certified**, without the untruncated H.
- Implementation in Rust: OFFEN. Exact next step: `ks_ladder rr` with ε_e from Satz 17 instead of the measured value.

**Revised verdict (§6):**
- Local estimate in the Q_{≥n} form: CONFIRMED (BEWIESEN). In the Q_n form: OFFEN.
- Factorial bound and α_G: CONFIRMED.
- Filter: BEWIESEN via Satz 18′. The a-priori implementation is OFFEN.
- Gap from compression alone: FALSIFIED as a strategy, BEDINGT on the EXTERN U(1) massless phase. Confidence 0.75.
- Continuum gap: OFFEN.

**Satz 18′ implemented** (`ks_ladder rrap P nref κ γ N k`). Only κ, γ, c(n) and spec(ΠHΠ) enter. The lower bound comes from inverting Satz 18 with k = i+1:
  E_i ≥ E₀^lo + (μ_i − E₀^lo)(1−η) − R/(1+η).

The reference spectrum (nmax = 14) is used only for comparison. All enclosures hold, to 1e−12.

| γ | N | E₀ enclosure width | E₁ width | E₂ width | E₃ width |
|---|---|---|---|---|---|
| 1 | 8 | 3.4e−3 | 4.0e−2 | 4.2e−2 | 1.2e−1 |
| 1 | 10 | 5.0e−5 | 7.0e−4 | 7.3e−4 | 2.3e−3 |
| 3 | 12 | 2.5e−2 | 0.15 | 0.17 | — |
| 6 | 13 | 1.5 | 6.6 | 7.3 | — |

- At weak coupling (γ = 6) the a-priori certificate needs N ≫ 13. This matches n* ∝ 1/g² (§5).
- As a by-product, the certified finite-volume gap is E₁ − E₀ ≥ 3.354 at γ = 1, N = 10. As shown in §5 this is trivial: finite volume says nothing about the continuum.
- The filter is now **BEWIESEN and implemented**. Interval arithmetic (for roundoff) is OFFEN, with margins ≫ 1e−12.
