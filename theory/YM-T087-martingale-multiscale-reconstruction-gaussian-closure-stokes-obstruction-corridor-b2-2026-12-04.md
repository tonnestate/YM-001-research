# YM-T087 — Martingale multiscale reconstruction (MS): referee, Gaussian closure; B2: Stokes obstruction under corridor conditioning; AT reduction

Date: 2026-12-04. Input: owner/ChatGPT martingale reconstruction and the B2 distinction. Builds on T084–T086. T079–T086 are unchanged.

Sources: owner-reported reading of CMP 109 (1987) p. 259, Thms 1–2, and CMP 122 (1989) Thm 1, (1.7)–(1.9). The scispace PDFs returned
CloudFront 403 to this host on 2026-12-04. Nothing below uses a Bałaban statement as proved.

## 1. MS: martingale reconstruction (BEWIESEN, with a weaker hypothesis)

**Setting.**
- P₀ = I ⪰ P₁ ⪰ … ⪰ P_N are nested conditional expectations, P_j = E[· | B_j(X)].
- g_j = (P_j − P_{j+1})f, h_j = f − P_{j+1}f, F_j = ‖h_j‖² = Σ_{i≤j}‖g_i‖² (martingale orthogonality).
- K_j = E[· | Y_j, B_{j+1}], where Y_j is the full configuration at time τ_j = 2^j a.
- D_j(f) = ‖f − K_j f‖².

**Step 1: D_j(f) ≤ 2τ_j q_a(f).**
- E Var(f | Y_j) = ⟨f, (I − R^{2n})f⟩, with n = τ_j/a.
- R ⪰ 0 (Wilson, T084 §5), so I − R^{2n} ⪯ 2n(I − R). Additional conditioning on B_{j+1} only lowers the variance. Correct.

**Step 2: the key inequality (own proof).**
- P_{j+1}f is B_{j+1}-measurable, so K_j P_{j+1}f = P_{j+1}f and D_j(f) = ‖h_j − K_j h_j‖².
- P_j h_j = g_j, so ‖g_j‖² = ⟨g_j, h_j⟩ = ⟨g_j, h_j − K_j h_j⟩ + ⟨K_j g_j, h_j⟩ ≤ ‖g_j‖√D_j + ρ_j‖g_j‖√F_j.
- Hence ‖g_j‖ ≤ √D_j + ρ_j√F_j. Correct.

**Step 3: the recursion.**
- Owner (ρ² ≤ 1/8): F_j ≤ (4/3)F_{j−1} + (16/3)τ_j q_a, and the geometric sum gives ‖(I−P_N)f‖² ≤ 16 τ_{N−1} q_a. Correct.

**Generalisation (BEWIESEN).** For t > 0,
- ‖g_j‖² ≤ (1+t)D_j + (1+1/t)ρ²F_j, so F_j ≤ γF_{j−1} + 2γ(1+t)τ_j q_a with γ = [1 − (1+1/t)ρ²]⁻¹.
- τ_j doubles with j, so the sum converges iff γ < 2. That is possible for some t **iff ρ² < 1/2**.
- Result: ‖(I−P_N)f‖² ≤ C(ρ) τ_{N−1} q_a, with C(ρ) = 2γ(1+t)/(1 − γ/2).

**Gaussian closure (BEWIESEN).**
- Data processing: ρ(B_jX; Y_j | B_{j+1}X) ≤ ρ(X; Y_j | B_{j+1}X).
- T084 §2(c): ρ² ≤ κ/(1+κ), κ = ℓ_{j+1}/(2√c τ_j). With ℓ_{j+1} = 2^{j+1}a and c = 4, κ = 1/2, so ρ_j² ≤ 1/3 for every j.
  - This does **not** meet the owner's 1/8.
  - It does meet ρ² < 1/2. With t = 4: γ = 12/7, C = 120.
- Hence, Gaussian (abelian, transverse), uniformly in a, L and the number of scales:

      ‖(I − P_N)f‖² ≤ 120 ℓ* q_a(f),   d* ≥ 1/(120 ℓ*).

- The bound is global. It needs neither corridors nor AT.
- G4: Maxwell satisfies it too. It is a UV statement only, and the IR stays in P_N f.

**Interacting per-scale correlation (OFFEN).**
- Via PF (T085), applied on the scale-j fibre: ρ_j² ≤ M_j/(1+M_j), with M_j = C_P^{(j)} J^{(j)}(τ_j). Need M_j ≤ 1 − δ, uniformly in j.
- C_P^{(j)} ≲ ℓ_{j+1}²/c needs a lower bound on the fibre Hessian. The positive gauge-fixed quadratic fluctuation bound
  (owner-reported CMP 122 (1.7)–(1.9)) gives this only on small fields. Brascamp–Lieb needs a global convexity that the fibre does
  not have (T085 §4b).
- J^{(j)}(τ_j) ≲ 1/τ_j is the T085 Fisher-decay obligation, now over one scale window. It is not new and not proved.
- The coupling-trajectory hypothesis of CMP 109 (small g_k on all scales) covers only the UV scales j with g_j ≤ ε_B. For scales up
  to ℓ*, where g = O(1), it is not available (T082 Obstruction B).

## 2. B2: posterior vs unconditional suppression

**Owner's distinction (BEWIESEN).**
- If L ∈ σ(Y) up to null sets, then ν(L | Y) = 1_L, whatever ν(L) is.
- Local escape (T086 §2) needs the posterior form inf_y ν(G | Y=y, …), not ν(L). Agreed.

**Theorem 2.1 (Stokes obstruction, BEWIESEN).** Uniform posterior suppression conditional on **frozen corridors** is false.
- Let γ be a closed loop in the corridor C at time 0 that bounds a plaquette disc Δ in the cell interior at time 0, with area
  A = |Δ| plaquettes. (In the block version: block-lattice plaquettes and a corridor one scale-j block thick, so that z_C determines
  the block holonomy.)
- Non-abelian lattice Stokes for a disc: hol(γ) = Π_i h_i U_{p_i} h_i⁻¹ (lasso ordering).
- For SU(2), |1 − gh| ≤ |1−g| + |1−h| and the norm is conjugation invariant. Hence on G_c = {|1 − U_p| ≤ δ for all p in the cell}:

      |1 − hol(γ)| ≤ A δ.

- So ν(G_c | z_C) = 0 whenever |1 − hol_{z_C}(γ)| > Aδ.
- The holonomy of a fixed loop has a law with positive density on SU(2). For a scale-localised cell (T086 §4), A = (2R)² is fixed
  while δ_j → 0 with g_j. So {z_C : |1 − hol| > Aδ_j} has positive probability, and

      ess sup_{z_C} ν(L_c | z_C, b, y) = 1   in exactly the UV regime where T086 §4 needed ε_k → 1.

**Consequences.**
- (a) Under corridor conditioning, L must be defined **relative to the background field** fixed by (b, z_C): the fluctuation around
  the action minimiser with the given data, which is Bałaban's background-field setting.
  - The forced curvature per scale-j block is ≤ 2√2/(2R)².
  - So the background class must allow curvature ~ R⁻², uniformly in j: a g-independent regularity threshold for the background and a
    g_j-dependent threshold for the fluctuation.
  - Whether Bałaban's propagator theorems (CMP 99, 1985, unread) cover exactly that class is OBL-8, EXTERN.
- (b) Rough corridors remain. Witsenhausen (T086 Lemma 3.2) refines to ⟨g, S′g⟩ ≤ Σ_A min_{c∈A} ρ_c(z)² ‖g_A‖², which needs
  non-concentration E_z ‖Π_{bad(z)} g‖² ≤ θ‖g‖².
  - This **fails**: g = 1{corridor near x rough at time 0} · h(X_x) is admissible, because time-0 corridor links are part of X, and it
    concentrates on bad cells.
  - So frozen-corridor localisation cannot handle large fields by itself. Corridors and large-field polymers must be handled together
    (cluster expansion of the conditioning), not sequentially.

## 3. AT as a uniform conditional mixing estimate (reduction BEWIESEN, estimate OFFEN)

Section 1 needs ‖K_j g‖ ≤ ρ‖g‖ on Ran(P_j − P_{j+1}). Corridor conditioning enlarges the σ-algebra, so for any of n corridor
systems i:

    ‖K_j g‖² ≤ ‖E[g | B_{j+1}, Z_{C_i}]‖² + ρ_loc² ‖g‖²     (ρ_loc from Witsenhausen, T086 Lemma 3.2).

Taking the minimum over i, which is at most the average, gives the sufficient condition

    (CNP)  ‖ n⁻¹ Σ_i Π_i ‖ ≤ θ  on Ran(P_j − P_{j+1}),   Π_i = E[· | B_{j+1}, Z_{C_i}] − E[· | B_{j+1}],   θ + ρ_loc² < 1/2.

What is known about (CNP):
- **Product sanity check.** With cells of R scale-(j+1) blocks and shifts by multiples of ℓ_{j+1}, a link lies in at most 6 of the
  n = R corridor systems (3 spatial directions, 2 endpoints). So θ ≤ 6/R.
- **Gaussian reduction (BEWIESEN).** E[· | σ(H′)] = Γ(Π_{H′}) (second quantisation), and Π^{⊗m} ⪯ Π ⊗ I^{⊗(m−1)}. Together these give
  ‖avg Γ(Π_i)‖ on chaos m ≥ 1 ≤ ‖avg Π_i‖ on the linear Gaussian space. So for Gaussian measures (CNP) is a **linear** statement.
- **Linear estimate (OFFEN).** The corridor at all times also contains far-time variables, which are not massive; the block
  constraint is a time-0 constraint only. The decay of the time-0-fibre/corridor covariance in spacetime has to be shown.
- **Interacting (CNP).** Fails in the frozen-corridor form for the same reason as §2(b). It has to be posed after the joint
  large-field/corridor expansion. OFFEN.
- In the Gaussian case §1 already closes MS globally, so AT is needed **only** for the interacting localisation.

## 4. Status

| part | status |
|---|---|
| MS martingale mechanism (owner, ρ² ≤ 1/8), d* ≥ 1/(16ℓ*) | BEWIESEN (given ρ) |
| generalisation to ρ² < 1/2 | BEWIESEN |
| Gaussian MS globally: ρ_j² ≤ 1/3, d* ≥ 1/(120ℓ*), uniform in a, L, N | BEWIESEN |
| interacting ρ_j (fibre Poincaré + one-window Fisher decay) | OFFEN; small-field input EXTERN (CMP 122 (1.7)–(1.9), owner-read) |
| B2: unconditional ≠ posterior | BEWIESEN |
| B2 uniform over frozen corridors | WIDERLEGT (Stokes, Thm 2.1) |
| background-relative B2 + joint corridor/large-field expansion | OFFEN; needs CMP 99 (EXTERN) |
| AT ⇐ (CNP); Gaussian reduction to linear | BEWIESEN (reduction) |
| (CNP) linear and interacting | OFFEN |
| nonabelian IR gap | OFFEN (core, untouched) |
