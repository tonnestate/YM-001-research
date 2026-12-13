# YM-T084 — Two-scale reconstruction, Gaussian conditional-variance bound: referee, gauge identification, Bałaban scope

Date: 2026-12-03. Input: owner/ChatGPT two-scale theorem and Gaussian two-time variance estimate. Builds on T082/T083.
T080 is closed and not reopened.

## 1. Two-scale theorem (BEWIESEN)

**Setting.**
- Ground-state representation L²(μ): the vacuum is 1, and q is the vacuum-subtracted energy form (Hamiltonian, or q_a for the Wilson
  transfer operator).
- P = E[· | 𝔅_{ℓ*}], the exact conditional expectation onto the σ-algebra of block variables at the physical scale ℓ*. Q = I − P.

**Theorem.** Assume
- q(f) ≥ d_* ‖Qf‖² for all f, and
- s(p) := inf_{u∈Ran Q} q(p+u) ≥ m_IR ‖p‖² for centred p ∈ Ran P.

Then for centred f, q(f) ≥ max(s(Pf), d_*‖Qf‖²) and ‖f‖² = ‖Pf‖² + ‖Qf‖². Hence

    m_phys ≥ [1/m_IR + 1/d_*]⁻¹.

**Correctness notes.**
- P1 = 1 and E[Pf] = E[f], so a centred f has a centred Pf. No vacuum factor appears: T083's ¼ came from the non-orthogonal LDL
  decomposition, and here P and Q are orthogonal.
- G4: for Maxwell, d_* holds (§2) and m_IR = 0, so the bound is 0, as required.

**G2 caveat.** The intermediate scales are not removed. They move into the hypothesis q ≥ d_*‖Qf‖² for the interacting theory, uniformly
as a → 0. Proving that is itself a statement about all UV scales below ℓ* simultaneously. The two-scale form simplifies the bookkeeping,
not the UV analysis.

## 2. Gaussian two-time conditional variance (BEWIESEN, with corrections and an improvement)

**Setting.**
- Physical space: the transverse subspace 𝒯, with ω = √(−Δ)|_𝒯. The vector Laplacian commutes with Π_T, and zero modes are treated
  separately.
- B_ℓ is the componentwise block average on vector fields.
- **Gauge-invariant fluctuation space: F = 𝒯 ∩ ker B_ℓ.** Conditioning X ∈ 𝒯 on B_ℓX makes the conditional fluctuation space exactly F.

**(a) Neumann floor.** This is not the T082 shell bound but the block Poincaré inequality.
- For every g, ‖g − B_ℓ g‖² ≤ (ℓ²/c) ⟨g, −Δ g⟩. Here c = n²a²·λ₂(Neumann lattice block of n = ℓ/a sites) ≥ 4, because
  λ₂(path) = 4sin²(π/2n)/a² ≥ 4/(na)².
- Inside 𝒯: write g = Π_T B g + Π_T (g − Bg), where Π_T B g ⊥ F. Hence ‖P_F g‖ ≤ ‖g − Bg‖, and so −Δ|_𝒯 ⪰ (c/ℓ²) P_F on all of 𝒯.
- The square root is operator monotone and √(αP) = √α P, so

      ω ⪰ (√c/ℓ) P_F,   J_F = P_F 2ω P_F ⪰ (2√c/ℓ) P_F,   √c ≥ 2.

- This answers the owner's proviso ("sofern die Blockschranke gilt"): with the Poincaré form it holds, and with c = 4 instead of 2.

**(b) Observation precision.**
- J_obs = e^{−τω} Σ_ξ^{-1} e^{−τω} = 2ω/(e^{2τω} − 1) ⪯ I/τ.
- Conditioning on B_ℓX = b reduces this to its compression on F (X = m(b) + Z, Z ∈ F). The bound is preserved.

**(c) Maximal correlation.**
- For Gaussians, the maximal correlation over all L² functions equals the canonical correlation (Gebelein/Lancaster).
- With J_obs ⪯ κ J_F and κ = ℓ/(2√c τ): 1 − ρ² ≥ 1/(1+κ), uniformly in b, because Gaussian conditional covariances do not depend on b.

**(d) Conversion to energy.**
- E Var(f(X)|Y) = ⟨f, (I − T_{2τ}) f⟩, and conditioning additionally on B_ℓX can only lower it.
- Spectral calculus gives 1 − e^{−2τE} ≤ 2τE, so

      q(f) ≥ (1/2τ) · 2√cτ/(ℓ + 2√cτ) · ‖Qf‖² = √c/(ℓ + 2√cτ) · ‖Qf‖².

- Lattice form q_a: Bernoulli 1 − x^n ≤ n(1−x) with n = 2τ/a gives the same bound.

**(e) Results.**
- Owner (c = 2, τ = ℓ): η = 2√2/(1+2√2) ≈ 0.7388 ≥ 2/3, so q ≥ ‖Qf‖²/(3ℓ). **Correct.**
- Improvement: the factor decreases in τ, so take the smallest admissible τ (τ = a/2 for q_a). Then d_* = √c/(ℓ + √c a) ≥ 2/(ℓ + 2a) → 2/ℓ.
- Consequently m_phys ≥ m_IR/(1 + ℓ* m_IR/2) at the Gaussian level (the owner's 3ℓ* becomes ℓ*/2).

**(f) Nonabelian gauge invariance.** Π_T and componentwise block averaging are abelian constructions. For SU(N) the block variables must
be gauge covariant: Bałaban's axial/Landau-type block averaging with parallel transport. The Poincaré step then needs a covariant block
Neumann floor, which holds only for small fields. Status: OFFEN.

## 3. Bałaban: scope (literature search 2026-12-03, abstracts and expositions only; OBL-8)

**Owner's counter-witness.** For Y = rX + √(1−r²)ξ, Var(X|Y) = 1 − r² → 0 while the single-time marginal is unchanged. This is correct:
the single-time marginal does not control the two-time variance.

**Correction (G9).** Bałaban's gauge-theory RG is a **4D Euclidean** space-time lattice construction: CMP 109 (1987) "RG approach to
lattice gauge field theories I: effective actions in a small field approximation, coupling constant renormalization in four dimensions",
with sequels on large fields. Its effective densities live on space-time blocks, so time correlations are part of the controlled object.
The counter-witness therefore excludes **single-time (static) marginals**, not Bałaban as such.

**What is missing.**
- (i) Bałaban's results are UV-stability bounds for effective actions and partition functions in **finite physical volume**. They are not
  variance or Poincaré inequalities for arbitrary L² observables.
- (ii) The required statement is a **conditional Poincaré inequality** for the measure conditioned on space-time block averages, uniform
  in a, including large fields. It would have to be derived from his small/large-field decomposition.
- (iii) Completeness: a 2025 talk (Dimock, Roma Tre) lists Bałaban's 4D Yang–Mills UV stability as not fully completed. This is
  UNVERIFIED and has to be checked against authoritative sources. Dimock's expositions (arXiv:1108.1335, 1212.5562, 1304.0705) treat φ⁴ in
  d = 3, not gauge theory.
- Status: the interacting two-time variance bound is OFFEN. Bałaban is a plausible source of its small-field part, not a proof.

## 4. Status of OBL-BRIDGE

| part | status |
|---|---|
| two-scale theorem, m ≥ [1/m_IR + 1/d_*]⁻¹, no vacuum factor | BEWIESEN |
| Gaussian d_* ≥ 2/(ℓ+2a) on F = 𝒯 ∩ ker B_ℓ (owner's 1/(3ℓ) also correct) | BEWIESEN |
| covariant (nonabelian) block variables and Neumann floor | OFFEN (small-field: Bałaban-type) |
| interacting d_* uniform in a (conditional Poincaré) | OFFEN |
| nonabelian IR gap m_IR > 0 (Obstructions A/B of T082, kernel constraint of T083) | OFFEN, core |

Sources: arXiv:1108.1335, 1212.5562, 1304.0705; CMP 109 (1987) projecteuclid 1104116842; mat.uniroma2.it/~tanimoto/romatre250505.pdf.

## 5. Owner version 2 (2026-12-03, late): massive regulator, Hermite step, direct two-scale theorem with m_B — referee

**§1–3 (Gaussian, ω = √(−Δ+m²)): BEWIESEN.**
- C₀⁻¹ = P_F 2ω P_F and C₁⁻¹ = P_F 2ω(1 − e^{−2τω})⁻¹ P_F: Gaussian conditioning gives compressions of the precision.
- C₁⁻¹ − C₀⁻¹ ⪯ I/τ.
- With the block floor c: C₀⁻¹ ⪰ (2√c/ℓ_*)P_F, so C₁ ⪰ 2√cτ/(2√cτ + ℓ_*) · C₀.
  - Owner c = 1, τ = ℓ_*: 2/3. Correct.
  - With c = 4 (§2a): 4/5.
- Hermite: the maximal correlation squared is the linear canonical correlation squared, ≤ 1/3. Higher Hermite orders contribute ρ^k ≤ ρ. Correct.

**§4 direct two-scale theorem: BEWIESEN** (transfer operator 0 ⪯ R ⪯ I, positive). Step by step:

1. E Var(f(X)|Y) = ⟨f, (I − R^{2r})f⟩. Because 0 ⪯ R^r ⪯ I, I − R^{2r} = (I − R^r)(I + R^r) ⪯ 2(I − R^r).
   Together with §3 this gives E_τ(f) ≥ ‖Qf‖²/(3ℓ_*) at τ = ℓ_*, and the factor 2 is consistent.
   For the Wilson transfer operator, positivity holds: K ≥ 0, so T = e^{−V/2}Ke^{−V/2} ≥ 0 by reflection positivity.
2. E_τ(g) ≤ ‖g‖²/τ, since I − R^r ⪯ I. With the triangle inequality of the seminorm √E_τ:
   √E_τ(Pf) ≤ √E_τ(f) + ‖Qf‖/√τ ≤ (1 + √3)√E_τ(f).
3. ‖f‖² = ‖Pf‖² + ‖Qf‖² ≤ (3ℓ_* + (1+√3)²/m_B) E_τ(f).
4. The Hamiltonian gap dominates the E_τ gap, because τ⁻¹(1 − e^{−τE}) ≤ E.
   Hence m_phys ≥ (3ℓ_* + 8/m_B)⁻¹. Correct.
   The bound is automatically ≤ 1/(3ℓ_*), which is harmless since m ~ 1/ℓ_*.

**Improvement over T084 §1.** The hypothesis E_τ(Pf) ≥ m_B‖Pf‖² is **weaker** than s(Pf) ≥ m_IR‖Pf‖², because
s(p) = inf_u E(p+u) ≤ E(p). The price is the constant (1+√3)².

**G2/G8 (equivalence).** If m_phys = m > 0, then E_τ(p) ≥ τ⁻¹(1 − e^{−τm})‖p‖² for centred p.
- So m_B ≥ (1 − e^{−ℓ_* m})/ℓ_*, i.e. m_B > 0 ⟺ m_phys > 0, up to constants.
- m_B is exactly a **one-step decorrelation of coarse observables at time ℓ_***: ⟨p, R^r p⟩ ≤ (1 − ℓ_* m_B)‖p‖², uniformly in L.
  This holds for every centred function of the block variables, including arbitrarily long wavelengths.
- G4: for Maxwell, block functions with |k| ≪ 1/ℓ_* have autocorrelation e^{−τ|k|} → 1, so m_B → 0. This is as required.
- Consequence: the UV part is proved at the Gaussian level. The IR obligation m_B > 0 is the **complete** IR problem in its weakest form,
  but not reduced in difficulty. It is not a solution (owner rule: no equivalent reformulations as solutions).

**Remaining (unchanged).**
- Interacting conditional maximal correlation sup_b ρ(X, Y | BX = b)² ≤ 1 − η, uniformly in a.
  Non-Gaussian, so the maximal correlation has to be controlled directly, for example by a conditional hypercontractivity or log-Sobolev
  inequality for the small-field part. Plus covariant block variables.
- m_B > 0 for SU(N): needs nonabelian nonperturbative input (T082 Obstruction A).
