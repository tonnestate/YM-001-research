# YM-T207 — O1 vacuum-norm clause, correction of Satz 233, block residual elimination under (BF), Bałaban source status

Date 2026-12-10. Labels: BEWIESEN / BEDINGT / EMPIRISCH / OFFEN / EXTERN. Theorem A: NOT ESTABLISHED. No obligation removed.

## 1. O1 vacuum-norm clause (Satz 240)
**Setting.**
- Lattice torus with time extent L and transfer matrix T = e^{−H} ≥ 0, with H ≥ 0 and HΩ = 0. Z_L = Tr e^{−LH} = 1 + z_L.
- F is a gauge-invariant observable supported in the time interval [0, s] with 2s < L.
- F̂ is its OS/transfer-matrix operator, with ψ_F = (F̂ − ⟨Ω,F̂Ω⟩)Ω. For s = 0, F̂ is the multiplication operator.

**(a) BEWIESEN (owner derivation, checked).**
‖ψ_F‖² ≤ ‖(F̂ − c)Ω‖² for every c ∈ ℂ, and for every c:
‖(F̂ − c)Ω‖² ≤ Tr(e^{−(L−2s)H}(F̂ − c)†(F̂ − c)) = Z_L·⟨θ(F − c)·(F − c)⟩_L.

The middle step holds because all terms of the spectral sum are ≥ 0 and the Ω term has weight e⁰. Choosing c = ⟨F⟩_L gives
‖ψ_F‖² ≤ (1 + z_L)·⟨θF_c, F_c⟩_L (reflected torus two-point function).
For s = 0 this is (1 + z_L)·Var_L(F).

**(b) BEWIESEN.** For a normalised Wilson loop W_γ = ½tr(hol γ) in a time slice, the multiplication operator has norm ≤ 1. So ‖ψ_W‖ ≤ 1 uniformly in β, a, L and γ. The clause sup‖ψ_F‖ < ∞ is therefore **discharged for the Wilson-loop family**.

**(c) Scope — the actual O1 family.**
- The family of (O1) is the token family of the external construction (E1): gauge-invariant polynomials in the curvature (T130 l.31). These are unbounded, renormalised fields, not Wilson loops.
- For tokens, (a) reduces the clause to sup_{a,L} (1 + z_L)·⟨θF_c, F_c⟩_L < ∞.
- (1 + z_L) is bounded by the trace clause (O1a), since z_L = Tr_{Ω⊥}e^{−LH} → 0.
- ⟨θF_c, F_c⟩_L is a reflected two-point torus moment with **positive time separation** (s > 0 smearing). It is the 2-point case of (M-sep). By Lemma 5.3 l.137 it follows from (E1), conditional on the token family being closed under time reflection. That closure is part of (E1′).
- Hence (BEDINGT): (O1a trace clause) ∧ (E1′) ∧ [(E1) gives uniform-in-(a, L) bounds on time-separated token 2-point functions — EXTERN, not verified] ⇒ the O1 vacuum-norm clause holds for tokens.
- For equal-time (s = 0) unsmeared tokens the bound is useless (coincident-point divergence); Lemma 5.3 already avoids t = 0.
- **Status.** The O1 norm clause is BEWIESEN for Wilson loops and BEDINGT for tokens. The O1 trace clause (O1a) is unchanged and OFFEN. (O1) remains an obligation.

## 2. Correction of Satz 233 (owner, accepted)
- The statement "½CBx and the gradient minimiser differ by a μ-divergence-free field" holds only for the Gaussian measure μ_G.
- For the interacting Wilson measure, Y_{½CBx} ≠ J_c in general. The difference Y_{W*} − Y_{½CBx} = J_c − Y_{½CBx} is exactly the nonperturbative residual, ρ_l(½CBx) = ‖J_c − Y_{½CBx}‖²/c_l.
- Satz 233 (W* = ∇(−L⁻¹J_c), ρ(W*) = 0) itself is unaffected.

## 3. Block residual elimination under (BF) (Satz 241, BEWIESEN)
**Setting.**
- Covers 𝒞_1, …, 𝒞_m (m = d + 1 = 5). Each cover is a union of disjoint blocks with no shared plaquettes.
- P_i := E[· | C, all links outside the blocks of 𝒞_i], an orthogonal projection on L²(μ(·|C)). Blocks of one cover are conditionally independent, so P_i is the cover-wise block heat bath.
- Elimination as in T206 Satz 237: r_0 = F − E[F|C], h_i = (I − P_i)r_{i−1}, r_i = P_i r_{i−1}. The same local score construction applies, with the Laplacian replaced by the block Laplacian (solved on the block, not by Casimir).

**Lemma.** For a sweep g_0 = f, g_i = P_i g_{i−1} (i ≤ m):
‖f‖² − ‖g_m‖² = Σ_i a_i², with a_i = ‖(I − P_i)g_{i−1}‖, and Σ_i ‖(I − P_i)f‖² ≤ (m(m+1)/2)·Σ_i a_i².

**Proof.**
1. f − g_{i−1} = Σ_{j<i}(I − P_j)g_{j−1}.
2. So ‖(I − P_i)f‖ ≤ ‖(I − P_i)(f − g_{i−1})‖ + a_i ≤ Σ_{j≤i} a_j.
3. By Cauchy–Schwarz, (Σ_{j≤i} a_j)² ≤ i·Σ_{j≤i} a_j². Summing over i gives the constant m(m+1)/2. ∎

**Satz 241.** Assume (BF): Var(F|C) ≤ K_BF Σ_i E Var(F|C, Z^{(i)}) = K_BF Σ_i ‖(I − P_i)F‖². Then, for every centred f,
‖P_m⋯P_1 f‖² ≤ (1 − 2/(m(m+1)K_BF))·‖f‖² = (1 − 1/(15K_BF))‖f‖²  (m = 5).

So after k sweeps the R1 residual satisfies
ρ_l(W_k) = ‖r_{km}‖²/c_l ≤ (1 − 1/(15K_BF))^k · Var(J|C)/c_l.
A residual ≤ δ needs k ≥ 15K_BF·ln(Var(J|C)/(c_l δ)).

With the T206 empirical scaling Var J/c_l ≈ (0.24–0.36)βℓ (EMPIRISCH, 2 points), the needed depth grows only like ln(βℓ) **if K_BF is uniform**.

**Consequences.**
- (BF) uniform ⇒ block residual elimination converges uniformly along the trajectory, with explicit rate. This answers "quantitative convergence along the continuum trajectory" exactly as far as (BF) is known.
- The converse (uniform elimination ⇒ (BF)) is not proved.
- (BF) stays OFFEN. Elimination still does not evaluate A_l independently: A_l(W_k) = H_l + ρ_l(W_k), see T206 Satz 237.
- Single-link elimination corresponds to blocks of one link. There K_BF is expected to degrade like ℓ² at weak coupling. That is why the block version is required.

## 4. Bałaban primary sources (status, no secondary reliance)
- **Attempted:** CMP 109 (1987) 249–301; CMP 116 (1988) 1–22; CMP 122 (1989) 175–202 and 355–392.
- **Result:** Project Euclid pages render client-side; the fetcher received empty bodies for search, issue and article pages. The Springer DOI requires login. **No primary text was read.**
- **Locally available:** only secondary works (Odusanya, "Toward constructive Yang–Mills mass gap via Balaban's RG on Z⁴", and a "Balaban lemma audit", in the session scratchpad). Per owner instruction they are not used as sources for Bałaban's theorems.
- **Status:** every Bałaban-dependent statement remains EXTERN (not ZITAT): UV stability for finite-volume tori, small/large-field decomposition, large-field suppression.
- **Needed to proceed:** the four PDFs (or the exact Project Euclid article URLs). This is an access matter, not a mathematical one.

## 5. Obligation ledger (unchanged set)
| Obligation | Status after T207 |
|---|---|
| O1 | Norm clause: BEWIESEN (Wilson loops); BEDINGT (tokens: O1a ∧ E1′ ∧ uniform separated 2-point bounds). Trace clause (O1a): OFFEN. |
| R1 | OFFEN. Twist family must be fixed (T206). Residual elimination ⇒ uniform if (BF) (Satz 241). |
| BF | OFFEN. Now quantitatively equivalent to an elimination rate, one direction proved. |
| ρ_fib | OFFEN (⇐ ρ* < 1 ∧ BF). |
| R2, S0′, UV_Q, IR_Q, E1′, AVG_G | OFFEN / EXTERN as before. S0′ fixed-lattice obstruction (T205 Satz 231). |

## Nachtrag — refuter verdict (fresh context, 2026-12-10)
| Item | Verdict | Confidence |
|---|---|---|
| Satz 240(a) | prototype; repaired below | 0.8 |
| Satz 240(b) | confirmed; trivial and not the (O1) family | |
| Satz 240(c) | research | |
| §2 | confirmed | |
| Satz 241 | confirmed (mathematics); text corrected below | 0.92 |
| §4 | confirmed as honest | 0.9 |

**Satz 240(a), repair.**
- For s > 0, the OS operator of a constant c on [0, s] is c·e^{−sH}, not c·I. The identity as written fails, because the |c|² term gives Tr e^{−(L−2s)H} ≠ Z_L.
- Corrected argument: (F̂ − c)Ω = (F̂ − c e^{−sH})Ω, since e^{−sH}Ω = Ω. The trace bound applied to F̂ − c e^{−sH} gives ‖ψ_F‖² ≤ Z_L⟨θF_c, F_c⟩_L.
- At fixed a, F̂ is bounded and T is trace class, so no further conditions are needed.
- For s = 0, the owner's form ‖ψ_F‖² ≤ (1 + z_L)Var_L(F) is correct as stated.

**Satz 240(c), correction.**
- For supp F ⊂ [0, s], θF and F share the slice t = 0. This is **not** a positive time separation. For dimension-4 tokens the coincident singularity |x|⁻⁸ is not integrable in 4D.
- Required: supp F ⊂ [ε, s] with ε > 0.
- (E1) gives iterated subsequence limits (a → 0, then L → ∞), not a joint sup_{a,L} bound. The link to uniform 2-point bounds is EXTERN and is part of the hypothesis.
- The token clause stays BEDINGT on the trace part of (O1a), (E1′) and uniform separated 2-point bounds for supp ⊂ [ε, s].

**Satz 241, corrections.**
- **Cover count:** the manuscript uses d + 1 = 4 covers (d = 3 spatial; l.84, 91, 175–176). So m = 4, the contraction is 1 − 2/(20K_BF) = 1 − 1/(10K_BF), and the depth is k ≥ 10K_BF·ln(Var(J|C)/(c_l δ)). The earlier m = 5, giving 15, was false; it is only conservatively valid.
- The P_i must condition on the split variables C′ (manuscript correction (b)).
- Conditional independence of the blocks within a cover needs C to be block-local for all covers. This is OPEN (manuscript correction (c)) and is not asserted. Satz 241 does not use it; only the "heat-bath" reading does.
- The iteration requires (BF) for **all** centred gauge-invariant L²(μ(·|C′)) functions, not for J alone.
- E Var(F|C, Z^{(i)}) = ‖(I − P_i)F‖² holds when blocks and separator layers partition the links.
