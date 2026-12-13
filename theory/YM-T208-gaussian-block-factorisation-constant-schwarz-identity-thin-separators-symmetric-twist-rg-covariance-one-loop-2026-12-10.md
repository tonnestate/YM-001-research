# YM-T208 — Gaussian block-factorisation constant K_BF (Schwarz identity, thin separators), symmetric twist family: RG covariance and one-loop steps

Date: 2026-12-10. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, EXTERN, ZITAT, EMPIRISCH.
Code: `solver/ym_kbf/main.rs` (binary `kbf`), `solver/ym_wilson_hessian/{main,neutral}.rs` with `SYM=1`.
Results: `results/ym_kbf_*.txt`, `results/ym_wilson_hessian_sym.txt`.

## 0. Summary

| Item | Status |
|---|---|
| Bałaban primaries (supplied scispace addresses) | attempted, not readable (202 empty / CloudFront 403); Springer download refused by session policy → EXTERN |
| Satz 242: thick separators fail at ℓ=4; thin separators give exact column independence and cover every link | BEWIESEN |
| Lemma 243: Gaussian (BF) on all L² = (BF) on linear functionals | BEWIESEN (proof step 4 replaced, see Nachtrag) |
| Lemma 244: Gaussian K_BF = additive-Schwarz constant of E(v)=‖curl v‖² on V=(ker L)+G, V_i=(ker L∩{v|S_i=0})+G | BEWIESEN |
| K_BF numbers ℓ=4, 8 (16 see §3.4) | EMPIRISCH (Lanczos, Rayleigh-checked) |
| Satz 245: K_BF ≤ 2(1+κ√(72P_ℓ))² + 32Θ_r R² C_Ψ P_ℓ | BEDINGT (existence of χ, Ψ); uniformity additionally needs (P) and R²C_ΨΘ_r = O(ℓ⁻²) (OFFEN) |
| (P): P_ℓ = 1/(4 sin²(π/2ℓ)), volume-independent | EMPIRISCH (ℓ=4,8; N≤8); lower half BEWIESEN, upper half OFFEN |
| Satz 246: SF boundary data of the symmetric family are RG-covariant; F_L = F^{eff}_{L/2} exactly | BEWIESEN |
| Lemma 247: F″_sym = ½(F_bb − F_ab), F″_asym − F″_sym = ½∂_b∂_{θ0}F | BEWIESEN |
| One-loop symmetric steps 0.2886 … 0.2701 (ℓ=4…16→32), all > 0.1717 | EMPIRISCH (exact lattice determinant, floating point) |
| T206 anomaly (MC 0.324 vs one-loop 0.168) | step mismatch with T205 is accounted for by the family difference; MC consistent at β=4,8 with estimator-matched one-loop 0.2846 (prototype); large-β absolute-R tension open |
| (BF) for the interacting measure; R1, R2, S0′ uniform | OFFEN |

## 1. Bałaban primary sources

- Supplied addresses: `scispace.com/pdf/renormalization-group-approach-to-lattice-gauge-field-3ygai0vxt1.pdf` and `.../large-field-renormalization-ii-localization-exponentiation-h8b7ih93xo.pdf`.
  - WebFetch: HTTP 202, empty body (both).
  - curl: HTTP 403 (CloudFront "Request blocked"). Same for `scispace.com/papers/...` and `typeset.io/pdf/...`.
- Crossref identifies the papers:
  - CMP 116, 1–22, doi 10.1007/BF01239022 ("Renormalization group approach to lattice gauge field theories");
  - CMP 122, 355–392, doi 10.1007/BF01238433 ("Large field renormalization II");
  - CMP 122, 175–202, doi 10.1007/BF01257412 ("Large field renormalization I");
  - CMP 102, 255–275, doi 10.1007/BF01229380 ("UV stability of three-dimensional lattice pure gauge field theories").
- A Springer PDF download attempt was refused by the session's permission policy. It was not circumvented.
- No theorem text was read, so nothing is cited as ZITAT. All Bałaban inputs stay EXTERN.
- Consequence for task 3: no estimate was "recovered". Everything below is our own mathematics or computation.

## 2. Cover geometry (Satz 242, BEWIESEN)

Manuscript correction (a) (T207) uses d+1 = 4 covers with shifts s_i = iℓ/4·(1,1,1) and separator layers of thickness < ℓ/(d+1).

**(i) Thick (site) separators fail at ℓ = 4.**
- With site layers (a link is a separator link if an endpoint lies on x_k ≡ s_i), take the x_1-link (t; x_1,x_2,x_3) = (t;0,2,3) → (t;1,2,3).[corrected after refuter]
- x_1 = 0 excludes i = 0. x_1 = 1 excludes i = 1. x_2 = 2 excludes i = 2. x_3 = 3 excludes i = 3.
- So the link is interior to no cover. The condition "thickness < ℓ/(d+1) = 1" cannot be met.

**(ii) Thin separators.** Let S_i be the links lying inside a hyperplane x_k ≡ s_i (both endpoints on it), k = 1, 2, 3, all times.
- (a) *No plaquette meets two columns.* A plaquette crossing x_k = s spans either [s−1, s] or [s, s+1] in x_k. Its two x_k-links have the same midpoint side. Its transverse link at x_k = s is in S_i. So all its non-separator links lie in one column.
  - Hence, given Z_i = (links in S_i), the columns are exactly conditionally independent for any measure with plaquette interactions. The C-locality caveat of T207 (b)/(c) is unchanged.
- (b) *Every link is non-separator in at least one cover, for all ℓ ∈ 4ℕ.* A link along direction k lies in a hyperplane x_j = s only for j ≠ k. Each transverse coordinate excludes at most one shift.
  - A spatial link has two transverse spatial coordinates, so it is in ≥ 2 covers.
  - A temporal link has three, so it is in ≥ 1 cover.
- Numerically, the maximal cover multiplicity is 3 at ℓ = 4 and 4 at ℓ = 8. This equals λ_max(Σ_i P_i) found in §3.

## 3. Gaussian (BF): exact reduction and numbers

### 3.1 Setting
- Linearised SU(2) at the trivial background gives three independent copies of lattice Maxwell. Each su(2) colour has the same K_BF, so we use U(1).
- Energy: E(v) = ‖curl v‖² on link fields v, with gauge directions G = {∇φ}.
- Coarse variables: C_{c,μ}(v) = Σ_{y∈B_c} Σ_{t<ℓ} v_μ(y + t e_μ). These are box-averaged line integrals of length ℓ over the 4D RG block B_c (the Maxwell limit of §2.3 of the manuscript).
  - They are gauge covariant: C(∇φ) is the coarse gradient of Φ = box average of φ.

### 3.2 Lemma 243 (chaos reduction, BEWIESEN)
For a centred Gaussian field and σ-algebras generated by linear functionals, every conditional expectation is a second quantisation Γ(Π) of an orthogonal projection on the first chaos. Write Var(F|C) as ‖(I−P_C)F‖² as in Satz 241. Then

inf_{F∈L²} Σ_i‖(I−P_i)F‖²/‖(I−P_C)F‖² = inf_{F linear}(same).

**Proof.**
1. Γ(Π) preserves each chaos, so it suffices to work on the n-th chaos.
2. Telescoping gives I − Π^{⊗n} = Σ_k Π^{⊗(k−1)}⊗(I−Π)⊗I^{⊗(n−k)}. Each term is a projection.
3. Hence I − Π^{⊗n} ≥ (I−Π)⊗I^{⊗(n−1)}.
4. Summing over i gives Σ_i(I−Π_i^{⊗n}) ≥ (Σ_i(I−Π_i))⊗I ≥ λ_1 on the C-orthocomplement, by the same argument with Π_C. ∎

- The conditional law given C = c is Gaussian with c-independent covariance. So (BF) "for μ(·|C) and every c" has the same constant.

### 3.3 Lemma 244 (Schwarz identity, BEWIESEN)
For gauge-invariant F, E[F|C] = E[F|σ(C)^{inv}], by gauge invariance of the measure and the tower property. The same holds for (C, Z_i).

In the precision (primal) picture:
- the conditional variance of a·X given linear data is sup over v in the annihilator of (a·v)²/E(v);
- the annihilator of the invariant content of C is V = ker C + G;
- the annihilator of the invariant content of (C, Z_i) is V_i = (ker C ∩ {v|_{S_i} = 0}) + G. The proof is direct: v ⊥ inv(C, Z_i) ⇔ ∃φ with (Cv, v|_S) = (C∇φ, ∇φ|_S).

By the additive-Schwarz (Lions) lemma — Cauchy–Schwarz equality Σ_i sup_{v_i} (a·v_i)²/E(v_i) = sup_{(v_i)} (a·Σv_i)²/ΣE(v_i):

K_BF^{Gauss} = 1/λ_min(Σ_i P_i^E | V) = sup_{v∈V} inf_{v=Σv_i, v_i∈V_i} Σ_i E(v_i)/E(v).

Here P_i^E is the E-orthogonal projection onto V_i/G, computed as argmin over ker C ∩ {w|S_i = 0} of E(v − w).

### 3.4 Computation (EMPIRISCH)

**Method.**
- Bloch reduction: the structure is ℓ-periodic in all four directions. Sectors θ ∈ {0,π}⁴ are realised on one ℓ⁴ cell with sign-twisted wraps; together they form the exact (2ℓ)⁴ torus.
- Spatial permutation symmetry leaves 8 classes.
- Lanczos runs in F = curl v space with the Euclidean product, which equals E. Preimages are kept.
- Each step removes G + H (Coulomb projection, constants) and V^⊥_E. V^⊥_E is spanned by curl K⁺r_k (constraint rows), which are zero modes of Σ P_i on the full space.
- Every reported value is the Rayleigh quotient of the explicit Ritz vector, re-applied independently. Checks:
  - Ritz value = Rayleigh quotient to ≥ 6 digits;
  - E-orthogonality of the projections to 1e-10, and idempotence;
  - the identity cover gives λ = 1.

**Results.** λ_min and K = 1/λ_min (m = 80–100 Lanczos steps; converged from m ≈ 25):

| sector (s0; s1 s2 s3) | ℓ=4 K | ℓ=8 K |
|---|---|---|
| +; + + + | 2.5393 | 1.3921 |
| +; − + + | **4.8364** | **2.8904** |
| +; − − + | 3.7809 | 1.9610 |
| +; − − − | 3.6330 | 1.6706 |
| −; + + + | 1.5857 | 1.3642 |
| −; − + + | 1.3654 | 1.1539 |
| −; − − + | 1.5817 | 1.1475 |
| −; − − − | 1.6699 | 1.1289 |

- K_BF((2ℓ)⁴ torus) = max over sectors = 4.836 (ℓ = 4) and 2.890 (ℓ = 8).
- ℓ = 16, sector (+;−++) (worst at ℓ = 4, 8): K = 2.4680 (λ_min = 0.405191, Rayleigh-checked, stable from m = 20). Sector (+;+++): K = 1.1841 (Rayleigh-checked). All other ℓ = 16 sectors are not computed, so 2.468 is a lower bound for the ℓ = 16 torus value.
- Trend in the worst sector: 4.836 → 2.890 → 2.468, i.e. a change of −14.6% for 8→16. The prediction "< 20%" is CONFIRMED.

**Volume control (ℓ = 4, N cells along x_1, θ = 0).**

| N | 1 | 2 | 4 | 8 |
|---|---|---|---|---|
| with C | 2.539 | 4.836 | 4.836 | (not run) |
| without C (negative control) | 1.70 | 3.50 | 11.48 | 43.66 |

- Without C the constant grows ∝ N². This is the massless obstruction (T112 Thm 3.1, Maxwell version).
- With C it saturates at the θ_1 = π value.
- The prediction "N-independent with C" is CONFIRMED (N = 2, 4).

**Prediction check (protocol, written before the run).**
- "2 ≤ K ≤ 12": CONFIRMED.
- "8→16 change < 20%": pending ℓ = 16.
- "ℓ = 4 anomalous" (prior 0.15): observed. K drops from 4.84 to 2.89 between ℓ = 4 and 8; at ℓ = 4 the four shifts hit every residue.

### 3.5 Satz 245 (analytic upper bound; BEDINGT on existence of χ, Ψ)
Let P_ℓ := sup_{v∈V} ‖v_C‖²/E(v), where v_C is the Coulomb (minimal-norm) representative of v + G + H.

Let χ_i be link functions with χ_i ≥ 0, Σ_i χ_i = 1, χ_i|_{S_i} = 0, and |χ_i(b) − χ_i(b′)| ≤ κ for b, b′ in a common plaquette.

Let Ψ^{(i,i+1)} be linear maps from coarse defect vectors to fields supported in mask_i ∩ mask_{i+1}, with C∘Ψ = id. Let C_Ψ bound E(Ψe) ≤ C_Ψ|e|². Let R² = max_k ‖r_k‖² and Θ_r = max number of row supports containing a link. Then

K_BF^{Gauss} ≤ 2(1 + κ√(72 P_ℓ))² + 32 Θ_r R² C_Ψ P_ℓ.

**Proof.**
1. Decompose v = Σ_i v_i with v_i = χ_i v_C − c_i. Here c_i = Ψ^{(i,i+1)}(e_i) − Ψ^{(i−1,i)}(e_{i−1}), with e_i = Π_inv Σ_{j≤i} C(χ_j v_C), e_0 = e_4 = 0. Here Π_inv is the orthogonal projection onto the complement of the coarse gradients. Σ_j C(χ_j v_C) = C v_C is a coarse gradient, so e_4 = 0. Ψ acts on invariant defects.
2. This gives:
   - c_i ∈ mask_i;
   - Σ_i c_i = Ψ^{(4,5)}(e_4) − Ψ^{(0,1)}(e_0) = 0, by telescoping;
   - C v_i = C(χ_i v_C) − (e_i − e_{i−1}) is a coarse gradient (its invariant part vanishes), and v_i|_{S_i} = 0, so v_i ∈ V_i.
3. Per plaquette: curl(χ_i v)_p = χ_i(b_p) curl v_p + Σ_{b∈p} ±(χ_i(b) − χ_i(b_p)) v_b.
4. Use (x+y)² ≤ (1+η)x² + (1+1/η)y², Σ_i χ_i(b_p)² ≤ 1, Cauchy–Schwarz over the ≤ 3 differences, 6 plaquettes per link and ≤ 4 covers. This gives

   Σ_i E(χ_i v) ≤ (1+η)E + 72(1+1/η)κ²‖v_C‖².

   Optimising η gives (1 + κ√(72P))² E.
5. The corrections satisfy E(c_i) ≤ 2C_Ψ(|e_i|² + |e_{i−1}|²) and |e_i|² ≤ Σ_k |r_k·(X_i v_C)|² ≤ Θ_r R²‖v_C‖², with X_i = Σ_{j≤i}χ_j ∈ [0,1]. So Σ_i E(c_i) ≤ 12 C_Ψ Θ_r R²‖v_C‖² ≤ 16(…).
6. Finally ΣE(v_i) ≤ 2ΣE(χ_i v) + 2ΣE(c_i). ∎

**Uniformity.**
- A partition with κ ≤ 5/δ′, δ′ = ⌊ℓ/8⌋ − 1 (ℓ ≥ 16), exists: ψ_i = min(1, dist(b, S_i)/δ′) normalised, with dist the plaquette-adjacency distance of links.
  - A k-link crossing x_k = s is at distance 1 from S_i. So each coordinate (the link's own x_k included) blocks ≤ 1 shift when 2(δ′+1) ≤ ℓ/4. At most 3 shifts are blocked, so Σψ ≥ 1.
  - Lipschitz: |Δχ_i| ≤ |Δψ_i|/Σ + ψ_i|ΔΣ|/Σ² ≤ 5/δ′. For ℓ = 4, 8 no smooth partition of this type exists. The bound is asymptotic in ℓ.
  - So κ√P_ℓ is ℓ-uniform if P_ℓ = O(ℓ²).
- R² C_Ψ = O(ℓ⁻²) for the dyadic family by a scaled fixed profile. This is a sketch only, not checked in detail; status OFFEN in detail.
- The bound is volume-uniform, because all constants are local, if (P) holds uniformly in volume.
- The numerical constant is very loose: about 2(1 + 5·8·√(72/π²))² ≈ 2·10⁴. The computed K is 2.9–4.8.

### 3.6 (P): the fluctuation Poincaré constant
- Computed as 1/λ_min of curl^T curl on V ∩ (G + R_inv)^⊥. Here R_inv = (row span) ∩ G^⊥ is the gauge-invariant content of C. Output: `results/ym_kbf_poincare_l{4,8}.txt`.

| ℓ | sector | P_ℓ | 1/(4 sin²(π/2ℓ)) |
|---|---|---|---|
| 4 | worst (θ_1=π or N≥2) | 1.70711 | 1.70711 |
| 8 | worst | 6.5685 | 6.5685 |

- P_ℓ/ℓ² = 0.1067 and 0.1026, tending to 1/π² = 0.1013.
- With C: identical for N = 1, 2, 4, 8 (ℓ = 4) and N = 1, 2 (ℓ = 8).
- Without C (negative control, ℓ = 4): P = 0.5, 1.71, 6.57, 26.0 for N = 1, 2, 4, 8, i.e. ∝ N².
- Lower half BEWIESEN on tori with an even number of cells in some spatial direction: P_ℓ ≥ 1/(4 sin²(π/2ℓ)).
  - At momentum k = (0, π/ℓ, 0, 0) (θ_1 = π sector), the Coulomb condition forces v_1 = 0. The Laplacian eigenspace for (v_0, v_2, v_3) with both phases is 6-dimensional. Only 3 invariant coarse functionals exist in that sector.
  - So a ≥ 3-dimensional space of admissible Coulomb modes has E = Σ_μ‖∇v_μ‖² = 4 sin²(π/2ℓ)‖v‖².
- Upper half (P_ℓ ≤ 1/(4 sin²(π/2ℓ)) for all volumes and sectors) is EMPIRISCH at ℓ = 4, 8. It is the abelian analogue of Bałaban's fluctuation-propagator bound (EXTERN). Analytic proof OFFEN.
- Remark: on the θ_1 = π sectors the bound is trivial, since every momentum has |k_1| ≥ π/ℓ and E = Σ_μ‖∇v_μ‖² for Coulomb v. The θ ≈ 0 sectors are the real content.

### 3.7 Consequence for residual elimination (Satz 241)
- In the Gaussian control the per-sweep contraction is ≤ 1 − 1/(10K):
  - 1 − 1/48.4 = 0.9793 at ℓ = 4;
  - 1 − 1/28.9 = 0.9654 at ℓ = 8.
- Depth for residual ≤ δ: k ≥ 10K·ln(Var/(c_ℓδ)).
- This is Gaussian only. The interacting (BF) remains OFFEN.
- Named risk (Hypothese, H0: no such F): the interacting K_BF may grow like e^{cβ} if some L² function separates sectors that C does not determine but each Z_i (nearly) does. Candidates are toron or centre-flux sectors on the torus.
  - Probe: compute E Var(F|C, Z_i)/Var(F|C) for F = sign of a spatial Polyakov-loop product, by MC at ℓ = 4, β = 4, 8. This is not run.

## 4. Symmetric twist family as primary R1 construction

### 4.1 Satz 246 (RG covariance, BEWIESEN)
- SF box L = T. Boundary spatial links at x_0 = 0 and T carry angles θ0 − ε/2 and θ0 + ε/2 (symmetric family), with θ0 = π/L and ε = f·π/L.
- Blocking (factor 2) is SF-adapted: coarse boundary links are the line integrals of the fine boundary links inside the boundary plane.
- **Covariance.** The coarse boundary data are the symmetric family at L/2 with θ0′ = 2θ0 = π/(L/2) and ε′ = 2ε = f·π/(L/2). The dimensionless holonomies Lθ0 and Lε are invariant. The asymmetric family is covariant in the same way.
- **Exactness.** For a delta-function blocking kernel, or Bałaban's Gaussian kernel exp(−a d(V, QU)²) (normalised by left-invariance of Haar measure; the normalisation is independent of U and hence of ε):

  F_L^{fine}(β; ε) = F_{L/2}^{eff}(2ε) + const(β, L), with the constant ε-independent.

  - With c_L = (3/4)L², this gives H_L^{fine} = H_{L/2}^{eff}.
- So the R1 statement for the symmetric family is a statement about the flow of the effective actions. It is compatible with the actual RG transformation. No extra boundary term arises.

### 4.2 Lemma 247 (BEWIESEN)
Let F(a,b) be the free energy with boundary angles a at x_0 = 0 and b at T. Time reflection combined with charge conjugation gives F(a,b) = F(b,a). Hence:
- F″_sym(0) = ½(F_bb − F_ab);
- F″_asym(0) = F_bb;
- F″_asym − F″_sym = ½∂_b(∂_a+∂_b)F = ½∂_b∂_{θ0}F.

At tree level, F_ab = −F_bb, so the two families agree. Quantum corrections differ by the θ0-response. Since θ0 = π/L runs with L, the asymmetric family mixes field-strength response with θ0-response.

### 4.3 One-loop steps, symmetric family (exact lattice determinant, θ0 = π/ℓ; EMPIRISCH)
R_total = charged (SYM=1) + neutral. The neutral part is identical for both families, since it depends only on plaquette angles.

| ℓ | 4 | 6 | 8 | 12 | 16 | 24 | 32 |
|---|---|---|---|---|---|---|---|
| R_sym | −1.19231 | −1.36191 | −1.48091 | −1.64610 | −1.76092 | −1.91984 | −2.03098 |

| step | 4→8 | 6→12 | 8→16 | 12→24 | 16→32 |
|---|---|---|---|---|---|
| symmetric | 0.28860 | 0.28419 | 0.28001 | 0.27374 | 0.27006 |
| asymmetric (T205) | 0.16762 | 0.24179 | 0.25939 | 0.26533 | 0.26546 |

- Both tend to (11/(3π²)) ln 2 = 0.25751: symmetric from above, asymmetric from below.
- Symmetric: every step exceeds the strict κ=2 threshold 0.1716745. The margin is ≥ 0.0984 at 16→32. The margin over the κ=4 threshold 0.1287559 is ≥ 0.1413.
- Asymmetric 4→8 = 0.1676 < 0.1717. At one loop the asymmetric family fails the strict threshold at ℓ0 = 4; the symmetric family does not.
- **T206 anomaly.** MC (symmetric) steps 4→8:
  - β = 8: 0.324 ± 0.035 (one-loop 0.2886, 1.0σ);
  - β = 4: 0.283 ± 0.020 (0.3σ);
  - β = 3: 0.340 ± 0.019 (2.7σ, outside the one-loop regime).
  - ~~The anomaly is explained by the family mismatch~~ (refuter): the step mismatch with T205 is accounted for by the family difference (Lemma 247). MC is consistent at β = 4, 8 with the estimator-matched step 0.2846. The deviation at β = 3 and the large-β absolute-R tension are open ledger entries.

### 4.4 Status of R1 / R2 / S0′ (task 3)
- R1 (symmetric family, strict thresholds unchanged):
  - one-loop steps above threshold for ℓ ≥ 4: EMPIRISCH;
  - MC steps at β = 3, 4, 8: EMPIRISCH;
  - nonperturbative uniform-in-a bound: OFFEN.
- R2, S0′: no new estimate. The Bałaban inputs were not read. The toron obstruction (Satz 231) stands. OFFEN.
- Residual elimination: uniform for the Gaussian control if (P) (Satz 245 + 241). Interacting: OFFEN, with the named metastability risk §3.7.
- UV_Q, IR_Q, ρ_fib, O1, E1′: unchanged.
  - ρ_fib ⇐ ρ* < 1 ∧ (BF). The Gaussian part of (BF) is now quantified (§3). (BF) itself is OFFEN.
- Theorem A: NOT ESTABLISHED.

## Nachtrag (refuter, 2026-12-10)

**Verdicts.**
- Satz 242: confirmed (0.90).
- Lemma 243: the statement is confirmed (0.90), but step 4 was invalid (wrong-direction inequality). It is replaced below.
- Lemma 244: confirmed (0.90).
- ℓ=4 numbers: confirmed by an independent dense diagonalisation of all 8 sectors (0.95). ℓ=8 and ℓ=16 remain EMPIRISCH (0.70).
- Satz 245: the inequality is confirmed as BEDINGT (0.85). Uniformity is research.
- (P) lower half: confirmed (0.92).
- Satz 246 and Lemma 247: confirmed (0.90).
- One-loop numbers: confirmed. "Anomaly explained" is downgraded to prototype (0.75).

**Corrections.**
1. **Lemma 243, step 4 (replacement).**
   - Since σ(C) ⊂ σ(C,Z_i), we have Π_C ≤ Π_i. Write Π_i = Π_C + Q_i with Q_i ≤ Q := I − Π_C.
   - Π_i^{⊗n} is block-diagonal over the slot patterns (which slots carry Q).
   - On a block with m ≥ 1 Q-slots, Σ_i Q_i^{⊗m} ≤ (ΣQ_i)⊗Q^{⊗(m−1)} ≤ (N − λ_1)Q^{⊗m}.
   - Hence Σ_i(I − Π_i^{⊗n}) ≥ λ_1(I − Π_C^{⊗n}).
   - Numerical check: 200 random instances, n = 2, 3; no violation.
2. **§3.4 numerics.**
   - `results/ym_kbf_control.txt` is regenerated with the current binary. With C, Rayleigh K = 2.5393, 4.8364, 4.8364, 4.8364 for N = 1, 2, 4, 8. Without C: 1.6986, 3.5017, 11.480, 43.661.
   - The volume dependence "saturates at the θ_1 = π value" (by inclusion). It is not "N-independent".
   - K is reported as 1/Rayleigh. Ritz and Rayleigh agree to 6 digits except in sector (−;−++), where the value is 1.3654.
   - The {0,π}⁴ maximum is exact for the (2ℓ)⁴ torus only.
   - Generic θ, checked by the refuter with complex phases at ℓ = 4 (11 points): maximum 4.80 < 4.836, so θ_1 = π looks like the supremum. This is EMPIRISCH at ℓ = 4 and unchecked at ℓ = 8, 16. Infinite-volume K is not established.
   - The ℓ = 8 Poincaré control (N = 2, with and without C) is not discriminating. Only the ℓ = 4 control is.
3. **Satz 245.**
   - For v_i ∈ V_i one needs φ with ∇φ|_{S_i} = 0 realising the coarse gradient. This exists: C∇φ = ℓ⁴∇Φ, and interior column sites let Φ vary freely.
   - Uniformity needs (P), existence of Ψ, and R²C_ΨΘ_r = O(ℓ⁻²). The last is OFFEN.
   - For ℓ = 4, 8 any partition has κ ≤ 1. The bound still applies there but is ≥ 290.
4. **Lemma 247.** Time reflection alone gives F(a,b) = F(b,a). Charge conjugation is not needed.
5. **Satz 246.**
   - F_L = F^{eff}_{L/2} is the definition of the effective action. The content is the covariance of the boundary data.
   - For a Gaussian kernel the coarse boundary links are smeared. "No extra boundary term" requires a delta kernel on boundary links.
6. **§4.3, MC comparison.**
   - The MC measures the finite-ε0 secant ⟨∂_εS⟩/ε0 at ε0 = π/L. The estimator-matched one-loop values are R(4) = −1.25004 and R(8) = −1.53466, giving step 0.2846.
   - Deviation of MC from 0.2846: β = 8: 1.1σ; β = 4: 0.1σ; β = 3: 2.9σ.
   - Wording: "consistent at β = 4, 8; the step mismatch with T205 is accounted for by the family difference".
   - **Ledger (open anomaly).** The T206 large-β absolute R at ℓ = 4 (−1.342 ± 0.089 at β = 24, −1.368 ± 0.097 at β = 64) is in 1.0–1.9σ tension with the matched one-loop value −1.250.
   - Probe: large-β MC of absolute R at ℓ = 4, 8, symmetric family, ε0 = π/L.

## Nachtrag 2 (owner input, 2026-12-10)

**(a) Omission.** §3.7 should have cited YM-T073–T078 (3 Dec).
- T073: hidden information = vortex content dz ∈ B² ⊕ H¹(Λ;Z₂) flux bits (BEWIESEN).
- T074: cycle-space parity and conserved H₁ sectors.
- T077: XOR energy identity.
- T078: volume-uniform single-flip energy matrix.
- The open items remain OBL-Z2GAP, OBL-XOR-ENERGY and OBL-XOR-NORM.

**(b) Owner identity (checked, BEWIESEN).**
- For z ∈ Z¹(Λ;F₂) (dz = 0) and any two paths γ, γ′ in Γ_b with the same endpoints, γ − γ′ bounds inside the (contractible) tube. Hence ⟨z,γ⟩ = ⟨z,γ′⟩ mod 2.
- So q_b(zU) = (−1)^{⟨z,γ_b⟩}q_b(U), and A_b(zU) = (−1)^{⟨z,γ_b⟩}A_b(U).
  - For z = dw this is the centre gauge covariance w(x̄)A_b w(ȳ).
  - For the H¹ classes the coarse holonomy around each torus cycle changes sign. So C (full SU(2) matrices) detects all four flat Z₂ flux bits once the coarse lattice wraps every cycle.
- Consequence for §3.7: flat centre sectors are **excluded** as the hidden-sector mechanism.
- Not excluded: the vortex content dz ≠ 0 (T073 B² part), which costs plaquette action, and other nonperturbative bottlenecks. The probe in §3.7 is narrowed accordingly.
- No new computation or GF(2) run is needed for the flat case. PNP-001 was not touched.

**(c) Liu, Zenodo 10.5281/zenodo.24126866 (v5, CC-BY-4.0).**
- PDF obtained via Zenodo (md5 af7a8ff6…, matches the record). Text was extracted locally and read in part, so the items below are ZITAT for the passages quoted.
- The landing page dates conflict (Published 2025-11-20 vs created 2026-11-11).
- (C2), as Liu uses it: g_k^{−2} ≤ g^{−2} + β′ log(L^k ε)^{−1} — **one-sided**, citing [5] = CMP 109 (0.31).
  - "Balaban's proof of Theorem 2 of [5] has not been published [9, p. 355]."
  - For SU(2) it "is derived from Balaban's published results in [14, Corollary 7.19]". [14] = Liu, "The one-loop coefficient in Balaban's coupling constant flow…", doi 10.5281/zenodo.23970218 — **not read**.
  - (C1) assumes all 0 < g_k ≤ γ plus the conclusions of [9, Thm 1], i.e. the UV-stability bound (4.1).
- Telescoping (Prop. 3.1): E_{μK}[F(V_m)] − E_{ν^R_m}[F] = Z^{−1}Σ_k ∫F_k(σ_k − Rσ_k)dV, i.e. the R-errors.
- The split into a first-order part (covariances with the centring defects) and a second-order part rests on named hypotheses: (S), (Q), (Q_F), (TC_α), (LF), (SF), (TR_β), (ST), (DLF). (S), the cancellation between renormalised regions, is explicitly open in the paper.
- **Relation to R1 (our assessment):**
  - (0.31) bounds the cumulative running coupling of Bałaban's effective actions. R1 needs a per-step strict lower bound on the SF stiffness H_ℓ.
  - Even the two-sided form gives only an average per-step growth ≥ β log L, not per-step, and only for the RG coupling g_k, not for H_ℓ. Identifying g_k^{−2} with H_ℓ up to controlled errors is a separate, unproven step (OFFEN).
  - So (0.31) cannot replace R1; at best it supplies the averaged lower envelope.
- Next read: [14] (zenodo 23970218), to check whether it gives the lower bound with an explicit β and per-step control.
