# YM-T149 — Audit of the Odusanya programme (yangmills.dev): coupling direction, overlap, mass variation

Date: 2026-12-05. Sources (EXTERN, text read): all 24 PDFs from https://yangmills.dev/sitemap.xml (O. Odusanya, April 2026), extracted with `pdftotext -layout` to `/tmp/claude-0/s/621659582771/scratchpad/ymdev/txt/`. Line numbers below refer to those text files. "P-I" means `yang_mills_mass_gap.txt` and "P-III" means `paper_iii_continuum_limit.txt`.

## 1. The running coupling has the wrong sign: WIDERLEGT (internal contradiction)
- **P-III:1051 (27).** g²_{k+1} = g²_k + b0 g⁴_k ln L + …, with b0 = 11/(24π²) > 0. The coupling therefore **grows** with k, and the step k → k+1 coarse-grains.
- **P-III:1085.** The proof of Lemma 6.11 gives the correct consequence, 1/g²_{k+1} = 1/g²_k − b0 ln L + O(g²).
- **P-III:1090, 1127; Cor. 3.4 at P-III:265.** Here the sign is flipped to 1/g²_{k+1} = 1/g²_k **+** b0 ln L, and the claim is g²_k ≤ 1/(b0 k ln L).
- **Disproof.** Summing the correct recursion gives 1/g²_K = 1/g0² − b0 K ln L + O(Σg²). This falls below b0 K ln L once K > 1/(2 b0 g0² ln L), and the coupling becomes O(1) at K* ≈ 1/(b0 g0² ln L).
- **Rust check** (`compute/ym_barrier/src/bin/odusanya_flow.rs`, recursion (27) at one loop, L = 2, stopped at g² = 1):

| g0² | K* | first violation of Lemma 6.11 | Σ_{k<K*} g⁴_k |
|---|---|---|---|
| 0.5 | 32 | 32 | 15.78 |
| 0.1 | 282 | 156 | 28.07 |
| 0.01 | 3081 | 1554 | 31.57 |

- **Exact sum (BEWIESEN, one-loop recursion).** Σ_{k<K} g⁴_k = (g²_K − g0²)/(b0 ln L) + O(g⁶ terms) → g*²/(b0 ln L) ≈ 31 g*². The sum is **independent of β0**.
- **REFUTE correction (2026-12-05).** Lemma 3.3 says "each RG step corresponds to β → β + b0 ln L". Read that way, k is a ladder of bare couplings running toward the UV: 1/g²_k = 1/g0² + k b0 ln L. On this β-ladder, g²_k ≤ 1/(b0 k ln L) holds and the tail Σ_{k≥k(β0)} g⁴_k is small and β0-dependent. Cor 3.4 mis-cites Lemma 6.11, which is in coarse-graining variables, but its summability survives under this charitable reading. What stays WIDERLEGT is P-II Prop 3.2 and P-III Lemma 6.11/6.12. The core defect of Cor. 3.4 moves to Lemma 3.3 Steps 1–2 (§4).
- **Former consequence for Cor. 3.4 (P-III:254–276; applies only to the coarse-graining reading).** The step "choose β0 large so that C_mass Σ g⁴ < m0/2" fails. Raising β0 lengthens the tower but does not shrink the sum.
- **Physical reading.** This is RG invariance. The coarse-graining tower always ends at O(1) coupling.

## 2. Lemma 3.2, the "exact" decay exponent (P-III:159–210)
- **The equality (4) does not follow.** The cluster upper bound G2 ≤ C e^{−μ_K|x|/(L^K a)} gives only m_phys ≥ μ_K/(L^K a). The transfer-matrix lower bound gives decay rate ≤ m(β)/a.
- **What is true.** The proof's final equality m_phys = m(β)/a, the decay rate equalling the gap, is a spectral tautology, but only when c1 ≠ 0 for the lowest state. The relation to μ_K is an **inequality**. This confirms the owner's objection.
- **Hidden premise.** The bound needs the hypothesis H(K) (KP convergence with μ_K = c1/g²_K) at the final scale K = k(β), where L^K a is a physical length. By §1, g_K is O(1) there, not small. H(K) is therefore unproved, and it is the core of the IR problem.
- **Repair (BEWIESEN, standard).** Drop the equality. A uniform exponential-clustering bound for **all** local gauge-invariant observables gives a spectral gap ≥ that rate (OS reconstruction plus clustering on a dense set). Neither the equality nor a particular overlap is needed. The repaired lemma is m_phys ≥ μ_K/(L^K a), still BEDINGT on H(K) at O(1) coupling, which is OFFEN.

## 3. The overlap with the lowest excitation: P-I Prop. 4.5(ii) is WIDERLEGT
- **The claim.** P-I:620–648 claims ⟨χ1(U_{e1}), O12 Ω⟩ = −1/4, where O12 Ω = χ_{1/2}(g1 g2 g3⁻¹ g4⁻¹).
- **Disproof (BEWIESEN).** Fix g1, g3, g4. Haar invariance gives ∫ χ_{1/2}(g1 g2 g3⁻¹ g4⁻¹) dg2 = ∫ χ_{1/2} = 0. By Fubini the overlap is **0**. This is the same argument the paper itself uses for part (i).
- **A second defect.** χ1(U_{e1}) is not gauge-invariant, so it is not a vector of H_inv. The paper also concedes (P-I:648–649) that the overlap would not identify the lowest state.
- **Repair.** The overlap is not needed: §2's repair derives the gap from clustering of all observables. The only trivially true statement is that O_P Ω − ⟨O_P⟩Ω ≠ 0, so O_P overlaps with **some** excited state, not necessarily the lowest. Therefore Lemma 3.2's lower-bound branch has no certified premise.
- **REFUTE addition.** Lemma 3.2's upper bound treats locality of the effective action at scale K as correlation decay; the scales above K are never integrated out. Read literally, μ_K = c1/g_K² at a small physical scale R would give m ≥ c1/(g*(R)²R) → ∞ as R → 0. As used, H(K) is implausible, not merely unproved.

## 4. Lemma 3.3, the mass-variation bound (P-III:212–252)
- **Step 1** (P-III:221–230). It claims a relative change |δS2|/S2 ≤ C′g⁴_k **uniform in x**.
  - Such a bound would make the decay rate **exactly invariant**, since lim −ln S2/|x| does not change. The lemma would then prove δm = 0, not O(g⁴).
  - Generic cluster-derivative bounds give |δ ln S2(0,x)| ≤ C ε (1+|x|). That is an absolute shift δ(m a_k) ≤ Cε in lattice units of scale k, not a relative bound.
  - Status: unproved; the claim as stated is overstrong.
- **Step 2.** "The spectral gap is uniformly positive by Paper I" is **circular**. Paper I certifies only finite volume, L ≤ 2, at fixed β. Uniformity in β and |Λ| is the theorem being proved.
- **Constant C_KP.** It comes from KP sensitivity (P-II.e Prop 6.3) and needs KP convergence at **every** scale of the tower, including the last O(1)-coupling steps (§1).
- **What is plausible** (Vermutung, consistent with asymptotic scaling). In the perturbative part of the tower the per-step **relative** variation of m/a_{2-loop} is O(g⁴_k), matching d(g²)/dk. The last O(1) steps carry O(1) variation; that is where the gap is generated.

## 5. Corollary 3.4, positivity
- **Three defects.**
  - (a) [withdrawn under the β-ladder reading, see §1 REFUTE] The sum is ≈ g*²/(b0 ln L) only along the coarse-graining tower.
  - (b) m0 = m_phys(β0) at the *chosen, large* β0 is called "certified by Paper I", but Paper I certifies only β = 2.30, L = 2. The argument is **circular**: β0 is chosen as a function of m0(β0).
  - (c) The absolute form Σ|δm| < m0/2 is unnecessarily weak.
- **Repair of the logic (BEWIESEN).** If Lemma 3.3 held in its **relative** form, |δm|/m ≤ C g⁴_k, then multiplying gives
  m_phys(β′) ≥ m_phys(β)·exp(−2C Σ g⁴_k) > 0 (using 1−x ≥ e^{−2x} for x ≤ ½).
  This product form is already the paper's own, in Lemma 3.3 Step 3; it is not a new repair. On the β-ladder the exponent is small. A per-step relative O(g⁴) bound relative to the two-loop convention a(β) **is** the asymptotic-scaling statement itself.
  No smallness of the sum relative to m0 is needed. This removes the owner's objection to Cor. 3.4.
- **What remains.** The whole burden is Lemma 3.3 in relative form, uniform through the O(1)-coupling end of the tower. That is equivalent to the non-perturbative IR problem: OFFEN, and not bypassed.

## 6. The winding-sector certificate (P-I:93–97, 651–662)
- **The upper bound needs no completeness.** If the 12 winding-loop vectors w_i ⊥ Ω (they carry nontrivial Z2 centre charge) and the 12×12 problem is the exact **generalized** Rayleigh–Ritz problem ⟨w_i,Tw_j⟩c = μ⟨w_i,w_j⟩c, then μ_max ≤ λ1 by min–max. This gives m·a ≤ −ln μ_max = 0.9284.
  - Status: BEDINGT on the Gram matrix being used. The text says "12 × 12 transfer matrix", and whether Gram normalization was applied is not stated.
- **Only the lower end 0.9283 needs completeness.** A certified lower bound needs Temple/Lehmann–Kato bounds with a truncation tail; our T138/T139 machinery (diamagnetic Sylvester plus certified Rayleigh–Ritz) is designed for exactly this.
- **Priority: low.** The programme's anchor is anyway the 10⁻⁹⁶ bound at finite L = 2. A finite-volume enclosure says nothing about uniformity in L.

## 7. Verdict and connection to YM-001
- **The real gap in the programme.** It hides the IR problem in one sign error (§1). Every step that is uniform "by asymptotic freedom" runs the coupling the wrong way along the coarse-graining tower. The O(1)-coupling end, where polymer expansions are not available, is never treated.
- **The direct mass-variation route does not bypass the IR problem.**
  - In multiplicative form (§5) it is sound logic.
  - Its per-step bound is the UV tower's version of our T146 ratio route.
  - The final O(1) steps need a non-perturbative certificate. That is exactly the level-0 problem of T147/T148 (positive route, purity bootstrap).
- **Reusable pieces**, provided the parallel audit of IIa–IIe confirms them: the multiplicative telescoping form; the clustering ⇒ gap repair; and the Rayleigh–Ritz upper-bound logic.

| Item | Status |
|---|---|
| g²_k ≤ 1/(b0 k ln L) along coarse-graining | WIDERLEGT (P-III's own (27); Rust) |
| Σ g⁴ small for large β0 | indexing ambiguous: true on the β-ladder; ≈ g*²/(b0 ln L) along the coarse-graining tower |
| Lemma 3.2 equality | WIDERLEGT as derived; inequality BEDINGT on H(K) at O(1) coupling |
| P-I Prop 4.5(ii) overlap −1/4 | WIDERLEGT (= 0 by Haar invariance; test vector not gauge-invariant) |
| Lemma 3.3 | Step 1 WIDERLEGT (a uniform-in-x relative bound forces δm=0, contradicting scaling violations); Step 2 circular; OFFEN = the IR problem |
| Cor 3.4 | WIDERLEGT as stated (circular m0: Paper I only covers β=2.30, L=2); the summability holds on the β-ladder; the burden is Lemma 3.3 Steps 1–2, i.e. IR sensitivity uniform through the O(1)-coupling region |
| winding upper bound 0.9284 | BEDINGT (generalized RR, Gram); completeness only needed for the lower end |

Reproduce: `cd compute/ym_barrier && cargo build --release --bin odusanya_flow && ./target/release/odusanya_flow` (2026-12-05); PDFs per `curl https://yangmills.dev/sitemap.xml`.

## 8. Papers II.a / II.b (covariance decay, Fredholm determinants)
Fresh-context audit, 2026-12-05. Key counterexample re-checked by hand. A = `paper_iia_covariance_decay.txt`, B = `paper_iib_fredholm_determinants.txt`.

- **Wrong operator (WIDERLEGT as a Bałaban closure, 0.95).**
  - All results concern (D_A*D_A + m_k²)⁻¹ on 0-forms, with a mass m_k ~ g_k put in by hand (A:42, 811, 828).
  - Bałaban's fluctuation covariance lives on gauge-fixed 1-forms. Its decay comes from the block constraint a·Q_k*Q_k (P-II:154): O(1) per block, independent of g_k.
  - II.a's rate m_k²/(16e) → 0 and its prefactor C₃ ~ g⁻² → ∞ (conceded in A_proofs:8488–8540).
  - The claimed closure of Lemmas 2a, 2c–2h, 7a–7d (A:861–882, B:604–631) is therefore unsupported.
- **Thm 2.6/4.8 is false for large m (WIDERLEGT).**
  - Counterexample: A = 0, m = 1000, |x−y|₁ = 1. The n = 1 Neumann term alone gives ≥ (m²+8)⁻² ≈ 1e−12. The claim is 2m⁻²e^{−m/(16e)} ≈ 2e−16. Checked by hand.
  - Failing step: A:519–530.
  - Correct global form (BEWIESEN, walk expansion with unitary hopping): ‖C(x,y)‖ ≤ m⁻²(1+m²/8)^{−|x−y|₁}.
- **Further defects.**
  - Analyticity radius: the proof needs m²/32, not the stated m²/16 (A:785 vs 812, 820).
  - The general log-det inequality of B Prop 2.5 is false. Counterexample: T = −(1−10⁻⁶)P with P rank one gives |log det| = 13.8 > 3.72.
  - det(1+C_A−C₀) is not the physical determinant. The correct object is det(1+VC₀).
  - Cor 5.4 (cluster convergence) is unproven: only pairwise errors are controlled.
  - Uniformity in g fails (B7).
- **Reusable (BEWIESEN, standard).**
  - A-uniform Combes–Thomas / walk-expansion bounds.
  - Finite-rank trace bound ‖C_A V C₀‖₁ ≤ rank·‖C_A‖‖V‖‖C₀‖.
  - Interpolation bound |log det H_A − log det H_{A′}| ≤ m⁻²·rank·‖V−V′‖ (repairs Thm 4.2).
  - Factorization det(1+T₁+T₂) = det(1+T₁)det(1+T₂+E).
  - None of these goes beyond what our T146 Satz 39/39′ already uses.
- **No machine proofs** of any analytic content. The only computation is IEEE interval checks of constants.

## 9. Papers II, IIc–IIe and the Bałaban lemma audit
Fresh-context audit, 2026-12-05. I re-checked the direction claim at the source myself.

- **RG direction reversed (WIDERLEGT, 0.95; source re-checked).**
  - In P-II:141–157, k counts **coarse-graining** steps: a = L^{−N}, and Q_k maps scale L^{−(N−k)} to L^{−(N−k−1)}.
  - P-II Lemma 3.1 (6) states g²_{k+1} = g²_k **−** b0 g⁴_k. Prop 3.2 then concludes "monotone decreasing, g_k → 0".
  - The error has a source. The IId companion (proofs:8196–8217) integrates the UV law µ du/dµ = −(11/12π²)u² over the step µ ↦ Lµ, which goes toward the UV, while a block step goes µ ↦ µ/L.
  - P-III (27) has the correct sign. So the programme is inconsistent across papers.
  - This one sign carries every IR convergence claim:
    - the IId "contraction" α_k is just the ratio g²_{k+1}/g²_k;
    - K_k = C0 g²_k → 0;
    - µ_k = c1/g²_k → ∞;
    - large-field suppression e^{−c/g²_k}.
  - P-II:631 says "Σ g²_k converges (g²_k ∼ 1/k)", but the harmonic series diverges.
- **H(k), the polymer activity bound with µ_k = c1/g²_k, is asserted, not derived.** This is conceded in `balaban_lemma_audit_proofs.txt:8848–8857`. H(k) is the actual mass-gap input of Lemma 3.2.
- **IId large-field bound.** At the paper's threshold p_k = c0 g²_k|ln g_k|, plaquettes exceed p_k with probability → 1. This is conceded by IIe proofs:1939–1975.
- **IIe Lemma 5d / Thm 8.1, counterterm summability, is tautological.** δg²_k is the coupling increment, so Σ|δg²_k| telescopes. It gives no counterterm control.
- **IIc.** The algebra is correct. The hypothesis C_V p_k < c_P/(2|B|) requires p_k ≲ L^{−4k}, which is incompatible with the paper's p_k, so the lemma is vacuous for large k.
- **Bałaban audit tally (own table, `balaban_lemma_audit.txt:1180–1188`).**
  - 3 PROVEN: partition-of-unity lemmas 8a–8c.
  - 5 CARRY.
  - 14 COND.
  - 19 OPEN.
  - No Bałaban lemma is proved for Z⁴ beyond elementary facts.
- **Reusable (BEWIESEN, standard).**
  - KP combinatorics: threshold K ≤ (113e)⁻¹, with volume-independent constants.
  - DLR infinite-volume construction with local-event transfer (IIe Thm 4b).
  - Exact one-plaquette SU(2) large-field law (IIe companion Lemma 2.12).
  - Finite-block Fredholm inequality (IIc), read in its own variables.
- **DO-NOT-RE-ATTACK.** Do not mine the Odusanya programme for IR or Bałaban closures. Its asymptotic-freedom input has the wrong sign along the coarse-graining tower. Only the standard tools listed above are usable.


REFUTE 2026-12-05 (fresh context): §1 sign error confirmed 0.95; extension to Cor 3.4 downgraded (β-ladder reading); §2 confirmed 0.85 (needs dense set, T≥0, infinite-volume OS space); §3 confirmed 0.97; §4 confirmed 0.9; §5 confirmed 0.8 with constant fix; §6 confirmed 0.85 (BEDINGT on Gram). All corrections applied inline above.
