# YM-RECON-001 — Consolidated proof reconstruction (2026-12-11)

**Status line.** THEOREM A: NOT ESTABLISHED. This document reconstructs the proof from the corpus and from the four external sources. It carries out the derivations that can be carried out (D1–D6). It names every step that is genuinely missing (§5). No obligation is removed.

**Labels.** BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, EXTERN, ZITAT, EMPIRISCH.
- ZITAT is used only for passages read in the primary text this session.
- Liu, elvin40 and hexagonmath are unrefereed (Liu and elvin are AI-assisted). Their results are EXTERN even where quoted.
- Bałaban CMP 109 was **not** read. Its equation (0.31) is known here only through quotes in Liu and elvin, so it is EXTERN.

**Sources (local, read-only).**
- Liu, Zenodo 23970218: `scratchpad/ext/liu2/cf.txt`.
- Liu, Zenodo 24126866: `scratchpad/ext/liu/liu.txt`.
- elvin40/yang-mills (CC-BY-4.0): `scratchpad/ext/elvin/repo`, chiefly `notes/THEOREM2_PROOF_v4.md` and `TRUST_LEDGER.md`.
- hexagonmath 2610.00341v7: `scratchpad/ext/hex/h.txt`, p.111.
- Internal corpus: `theory/YM-T041…T078`, `T184…T208`, and `manuscript/YM-FINAL-PROOF.md` (M). PNP-001 `theory/T74, T76, T198, T220, T222, T303, T346–T350` were used read-only.

---

## 1. External results: what each source actually provides

| Source | Statement (as read) | Status | What it gives YM-001 |
|---|---|---|---|
| Liu 23970218, Thm 3.1 | Recursion g_{j+1}^{-2} = g_j^{-2} − β_{j+1}. (H1) continuity. (H2) \|β_{j+1} − β^{(1)}_{j+1}\| ≤ C1·max_{i≤j} g_i. If \|f_k − bk\| ≤ C_P, with f_k = Σ_{j<k} β^{(1)}_{j+1}, then g^{-2} + (b/2)log(L^jε)^{-1} − 2C_P ≤ g_j^{-2} ≤ g^{-2} + (3b/2)log(…) + 2C_P. | ZITAT, EXTERN | Cumulative bound with slope b/2. |
| Liu 23970218, Cor 3.2 | If β^{(1)}_{j+1} → b, then (0.31) holds with β = b0/4 and β′ = 3b0/2 + 2C_P/log L. | ZITAT, EXTERN | Literal (0.31) with slope b0/4. |
| Liu 23970218, Cor 7.19 | SU(2): b0 = 11/(3π²) = 0.371511, and f_{k+1} − f_k converges. Chain: Thm 8.3 (R3), Thm 7.1, Prop 3.3, Lemma 3.4 (H2′), Thm 3.7/Prop 3.8 under (Loc). Remark 7.20: Hypothesis (A) fails for [7,(0.12)]. | ZITAT, EXTERN | Per-step one-loop limit (D1′). |
| Bałaban CMP 109 (0.31) | 1/g² + β log(L^kε)^{-1} ≤ 1/g_k² ≤ 1/g² + β′ log(L^kε)^{-1}. Proof never published. L odd > 11. | EXTERN, secondhand | Cumulative two-sided bound. |
| elvin40, Theorem 2w (L=13) | u_n + β(n−m) − D′ ≤ u_m ≤ u_n + B′(n−m). Conditional on (B2) ⇐ (H2). (H2) is certified at L=13 by interval arithmetic plus Lean `H2Box` (native_decide). elvin itself says: "Theorems K and B bound window sums, not single increments. Eventual positivity follows from the convergence route (§7), which is open." | ZITAT, EXTERN | Cumulative bound with a slope smaller than b. |
| Liu 24126866, Prop 3.1 | Telescoping identity E_{μK}[F(V_m)] − E_{ν^R_m}[F] = Z^{-1} Σ_k ∫ F_k(σ_k − Rσ_k) dV. The cancellation condition (S) is open. (C2) is only the one-sided upper bound of (0.31). | ZITAT, EXTERN | No R1 input; structurally the same as PNP T198 (§4). |
| hexagon 2610.00341v7, Prop 212 (p.111) | \|β_k − b log(1/a_k)\| ≤ M, with h = b log 2 ∈ [0.2575118, 0.2575119]. First-order per-scale losses c/β_k^{(j)}: the product tends to 0. Second-order losses c/β²: bounded below. The paper requires accounting for "the first-order effect of every scale" exactly. | ZITAT, EXTERN | Shows that cumulative comparisons must include the two-loop term (D3). |

**Normalisation check (BEWIESEN, arithmetic).** Liu's b0 = 11/(3π²) = 0.371511 equals the coefficient of our stiffness H per unit log in β = 4/g² units, since the one-loop step (11/(3π²))·ln 2 = 0.2575118 matches T205/T208. The thresholds below are therefore directly comparable: φb·ln 2 = 0.1716745 (κ=2, φ=2/3) and 0.1287559 (κ=4, φ=1/2).

---

## 2. Internal mathematics recovered

The status of each result is the one the source note gives after its refuter Nachträge. Line references are to the theory files.

**A. Abstract reduction layer (BEWIESEN, group-independent).**
- T041:40. E Var(f|Y) = ⟨f, (I − P²)f⟩_ν. Hence E Var ≥ δ·Var ⇔ ‖K(1−Π₀)‖² ≤ 1 − δ.
- T041:47–70 and T045:52 (collared form). (A) ∧ (B) ⇒ δ ≥ c/(rC).
- T046:8–23, the two-scale theorem. (UV) ∧ (IR) ⇒ H ≥ m on Ω⊥, with m = δ/(δK + (√ℓ + √K)²). Lean `two_scale_T046`. Converse at T046:31.
- T047:21–25. Scale-wise Poincaré ⇒ (UV) without log loss.
- T056:57. (AT) ∧ (LP) ⇒ m_G ≥ 1/(r·C_AT·C_loc).
- T062:13. Two-block form: C_AT ≤ 1/(1 − c_AB), with c_AB = ‖P_A P_B‖. Gauge-invariant cover condition per the refuter note.
- T064:9. C_{k+1} ≤ C_k(1 + 1/m_k)/(1 − c_k). Refuter: a two-colour split suffices, so Σc_k < ∞ is not necessary.
- T058:88–117 (Haynsworth/Feshbach–Schur, K_eff = R*KR) and T063:15. S_K ⪰ μN ⇒ Δ ≥ μd/(μ + d), with the intrinsic ceiling Δ ≤ λ_min(D).

**B. Wilson-specific identities at fixed a (BEWIESEN).**
- T050/T059. Ω^{-1}(H − E₀)Ω = (g²/2a)·L_ν.
- T058:79. Γ(F,G) = (g²/2a) Σ ∇F̄·∇G.
- T054. Mandelstam pencil: K ⪰ mG on all finite families ⇔ Δ_phys ≥ m.
- T055/T057. Commutator determinants and uniform minorisation: (LP) uniform in L at fixed a.
- T060. Electric Schur bound per link.
- T044. Column Doeblin bound. Volume-independent, but degenerates like e^{−6β(b/a)³}.
- T061. λ_min(Δ_U) → 0. The covariant-Laplacian route is WIDERLEGT.

**C. Centre sectors (T073–T078, BEWIESEN where marked).**
- The hidden data of the adjoint layer is dz ∈ B² ⊕ H¹(Λ; Z₂). This is a non-split extension (T073 refuter, T074:80).
- T075:26. A sharp flip costs ≥ 16(1 − C′g²)/(g²a).
- T075:37, XOR pencil. Rayleigh–Ritz only.
- T078:14, Gershgorin. 8γ(1 − u² − 6u)/λ_max(G) ≤ Δ_flip ≤ 8γ(1 + 6u)/λ_max(G), for C′g² < (√10 − 3)².
- Owner identity: A_b(zU) = (−1)^{⟨z,γ_b⟩} A_b(U) for dz = 0 (BEWIESEN, T208 Nachtrag 2).

**D. Final-chain layer, Satz 184–247.** The complete status table is in the extraction (T191–T208). The items the chain uses:
- 214/215. RP scale transfer and closure (S0) ∧ (V) ⇒ E₁ > μ. Lean `scale_transfer_closure`. BEWIESEN given RP/TM EXTERN.
- 219. Δ(2b) ≤ 256Δ² for Δ ≤ 1/512. Lean `rect_doubling_4d`. BEWIESEN.
- 220. V(L) from (S0′). BEWIESEN given (S0′).
- 216. O1a thermal clause from uniform (S0′). BEDINGT.
- 211. Doubling criterion. BEDINGT.
- 212. E-cmp ⇒ gap uniform in a. BEWIESEN as an implication.
- 222. AVG_G measure clause for finite-volume Wilson measures with ≥ D private paths. BEWIESEN, sufficient only.
- 226. Var J = E S″ − F″. Identity.
- 232. A_ℓ ≥ H_ℓ. Confirmed.
- 236. R2 ⇒ R1. Prototype, conditional.
- 237/241. BF ⇒ sweep contraction 1 − 1/(10 K_BF). Confirmed.
- 231. Toron obstruction: S0′ fails at fixed lattice size at weak coupling. BEDINGT on (L′).
- 242–245 (T208). Gaussian K_BF; Satz 245 is BEDINGT.
- 246. RG covariance F_L(ε) = F^{eff}_{L/2}(2ε). This is a definition; it needs a delta kernel on the boundary links.
- 247. F″_asym − F″_sym = ½ ∂_b ∂_{θ0} F.

**E. PNP-001 identities (read-only, transfer judged in §4 D6).**
- T74/T76 compatibility law. T induces a map on quotients ⇔ T*(O_Y) ⊆ O_X. dim Q = rank(VᵀU).
- T198. Antisymmetric flux cancellation, plus LP duality to locally consistent pseudo-distributions.
- T220/T222. Thomson–Dirichlet duality: 2I_Q − Σf²/T ≤ Q ≤ E_T(u).
- T303. SDP weak duality (Lean).
- T348 `echo_deriv`. ∂Z/∂t = marginal.
- T346/T347 (F₂ characters), T349, T350. Combinatorial; they do not transfer.

---

## 3. Obligation table

Key to the columns:
- (a) where the statement sits;
- (b) status;
- (c) established dependencies;
- (d) constructive certificates;
- (e) what is missing after this reconstruction.

| Obl. | (a) Statement | (b) | (c) Dependencies | (d) Certificates | (e) Missing |
|---|---|---|---|---|---|
| **R1** | M:274. H_ℓ − H_{2ℓ} > φ·b·ln 2, with κ=2 φ>2/3 (step > 0.1716745), or κ=4 φ=1/2 plus a strict saving | OFFEN | Satz 226, 232, 236, 237/241, 246/247 | One-loop symmetric steps 0.2886…0.2701 > 0.1717 (T208, EMPIRISCH); MC at β=4,8 consistent (EMPIRISCH) | D1–D3: UV part BEDINGT on items 1–3 of §5; crossover OFFEN (§5 item 4) |
| **R2 / E-cmp** | M:243, ε_K ≤ C n w³ L^{−κK}; T197:60 | OFFEN | Satz 212, 236, 239 | none | Bałaban comparison at SF/fixed boxes; zero-free disc too small by ≈βℓ² (Satz 239) |
| **R3** | M:260 | dyadic: BEWIESEN given (S0′) (Satz 219); M not updated | (S0′) | Lean `rect_doubling_4d`, `rect_iterate`; ym_rect_doubling4d | non-dyadic interpolation; (S0′) |
| **S0′** | T200 §6, Δ_a(n₀) ≤ 1/512 uniformly along the AF trajectory | OFFEN | contains R1, R2, UV_Q, BF | ym_transfer_rank, ym_haar_exact (cannot certify it, Satz 221) | §5 item 4 (necessarily lies in the crossover, D5) |
| **V(L)** | T200 §6 | BEWIESEN given (S0′) | Satz 220 | Lean `vacuum_defect_bound` | none beyond S0′. The M:304 wording "of mass-gap strength" is stale (T200 §7) |
| **BF** | M:84 | OFFEN (Wilson); Gaussian: Satz 242–245 | ⇒ ρ_fib (Thm 4.4), ⇒ sweep contraction (241) | Gaussian K_BF ℓ=4/8/16 (T208, EMPIRISCH) | interacting BF uniformly in a |
| **ρ_fib** | M:160 | OFFEN | Thm 4.1 → Cor 4.2 → (UV) | Maxwell κ ≥ 0.476 (Lean); the M:185 table still shows the conservative 0.368 | ρ* < 1 ∧ BF for Wilson |
| **UV_Q** | M:46 | OFFEN | ⇐ ρ_fib | Maxwell only | as ρ_fib |
| **IR_Q** | M:159 | OFFEN ("carries the mass") | Thm 3.1 | strong coupling β < 0.0556 only (Satz 208) | Satz 210 missing lemma; the RP route avoids it |
| **O1/O1a** | M:161 | norm clause BEWIESEN for loops; trace clause OFFEN | thermal clause ⇐ (S0′) (Satz 216, T202 §4) | Lean `lemma53a/b/d` | (S0′); joint sup_{a,L} (T207) |
| **E1′** | M:145 | EXTERN | Thm 6.1 | none local | rebuild OS/phase structure |
| **AVG_G** | M:169 | measure clause BEWIESEN (Satz 222, sufficient); M still says OPEN | Q-route only | none | dynamical estimates for general G |
| **General G** | M:152 | RP route: 214–220 group-independent | — | — | (S0′) per G; centre structure per G (G₂ control, T077) |

---

## 4. Derivations carried out

### D1 — Cumulative running-coupling bounds versus strict stepwise bounds (BEWIESEN)

Let (u_j) be real numbers and s_j := u_j − u_{j+1} the per-step decrease (for Bałaban, u_j = g_j^{-2} and s_j = β_{j+1}). For window length w, set θ_w := w·θ, with θ the strict per-step target (θ = φ·b·log(block factor)).

**Lemma D1.** Suppose (C_{β,D}) holds: Σ_{j=m}^{n−1} s_j ≥ β(n − m) − D for all m < n.
- (a) If β > θ, every window of length w ≥ w* := ⌈D/(β − θ)⌉ satisfies Σ_{window} s_j ≥ θ_w. Strictness holds once w > D/(β − θ).
- (b) Sharpness. If β ≤ θ, the sequence s_j ≡ β satisfies (C_{β,0}) and every upper bound with B′ ≥ β, yet Σ_{window} s_j = βw ≤ θ_w for every w. The strict stepwise inequality therefore fails for every window length.

*Proof.* (a) βw − D ≥ θw ⇔ w ≥ D/(β − θ). (b) Direct substitution. ∎

**Application.**
- Liu Thm 3.1 has slope b/2, Cor 3.2 has b0/4, and elvin's β is below b. Measured against θ = φb: for κ=2, φ > 2/3 > 1/2, so b/2 fails. For κ=4, φ = 1/2 needs a strict saving, and b/2 = φb is the equality case, which (b) excludes.
- **Therefore none of the published cumulative bounds can imply R1, however they are regrouped.** This settles the question "can the cumulative bounds be strengthened to strict stepwise bounds": not from the cumulative statements alone. This confirms prediction P1.
- Regrouping in (a) also changes the step factor from L to L^w, which brings in the factor bridge (§5 item 2).

### D1′ — Per-step bound from Liu's convergence (BEDINGT on EXTERN Cor 7.19 and (H2))

**Lemma.** If f_{k+1} − f_k converges and |f_k − bk| ≤ C_P (Liu (7)), then lim(f_{k+1} − f_k) = b.

*Proof.* If the limit ℓ′ ≠ b, then |f_k − bk| ≥ |ℓ′ − b|·k − O(1), so it would be unbounded. ∎

Hence β^{(1)}_{j+1} → b, the per-step one-loop coefficient in units of log L. Fix η > 0 and choose j₀(η) with |β^{(1)}_{j+1} − b| ≤ η for j ≥ j₀. By (H2),

  β_{j+1} ≥ b − η − C1·max_{i≤j} g_i > φb  whenever j ≥ j₀ and max_{i≤j} g_i < g_* := ((1 − φ)b − η)/C1.

**Status.**
- BEDINGT on Cor 7.19 and (H2). Both are EXTERN; elvin rates the convergence route as open.
- j₀ has no rate: Cor 7.19 gives convergence without a modulus. The first j₀ steps must be covered separately, by one-loop lattice numbers plus O(g²) (T205/T208 values, EMPIRISCH, no interval certificate).
- The validity region is bounded above in coupling (g ≤ g_*). This confirms prediction P2.
- D1′ is a statement about **Bałaban's torus coupling**, not about H_ℓ.

### D2 — Bridge from Bałaban's coupling to SF stiffness, without assuming equivalence (~~BEWIESEN as an identity~~ → first-order decomposition, research; see Nachtrag)

**Assumption (SF-RG).** There is a blocking T_L that keeps the SF boundary links exact (delta kernel, as Satz 246 requires). After k steps it maps the SF box of side ℓ = L^k·ℓ₀·a to an ℓ₀-box with effective action

  E^{(k)} = g_k^{-2}·A_W + B_k + R_k,

where B_k is the boundary term (dimension 4 on the 3D boundary, coefficient c_t(g_k)), R_k collects the irrelevant and large-field parts, and the normalisation is independent of the twist.

Let Φ[E] be the normalised twist curvature of the ℓ₀-box free energy (normalised as in M:274, so Φ[g^{-2}A_W] = g^{-2} + φ₀(ℓ₀) + O(g²)).

**Identity.** At fixed a, with ℓ and Lℓ both blocked onto the **same** ℓ₀-box,

  step_SF(k) := H_ℓ − H_{Lℓ} = β_{k+1} + Δ_bdry,k + Δ_irr,k + Δ_fin,k,

where:
- β_{k+1} := g_k^{-2} − g_{k+1}^{-2};
- Δ_bdry := Φ_B[B_k] − Φ_B[B_{k+1}];
- Δ_irr := Φ_R[R_k] − Φ_R[R_{k+1}];
- Δ_fin is the difference of the O(g²) remainders of Φ.

The one-loop final-box constant φ₀(ℓ₀) **cancels exactly**, because both sides use the same final box. This is the mechanism behind Satz 246, generalised from factor 2 to factor L.

*Proof.* Insert F_ℓ = F^{eff}_{ℓ₀}[E^{(k)}] and F_{Lℓ} = F^{eff}_{ℓ₀}[E^{(k+1)}] (definition of (SF-RG)), and expand Φ to first order in B and R. ∎

**Consequence (BEDINGT).** R1 holds at step k with factor L, i.e. step_SF(k) > φ·b·log L, if

  β_{k+1} − |Δ_bdry| − |Δ_irr| − |Δ_fin| > φ·b·log L.

Under D1′ this follows for g_k ≤ g_** if |Δ_*| ≤ C·g_k². For Δ_bdry the expected size is (c_t(g_k) − c_t(g_{k+1}))/ℓ₀ = O(g⁴). Neither the bound |Δ_irr| ≤ Cg_k² nor (SF-RG) itself is available (§5 items 1 and 3).

No equivalence g_k ≡ g_SF is used: the scheme difference appears explicitly as Δ_bdry + Δ_irr + Δ_fin.

### D2-T — Tree-level SF blocking identity: the residual vanishes identically (BEWIESEN, 2026-12-11)

**Question.** The refuter (Nachtrag) suspected a tree-level residual β_{k+1}·O(ℓ₀⁻²) in Δ_irr, because the blocked classical action is A^{(k)}_cl and not A_W, and the twist rescales ε → L^kε.

**Satz D2-T.** Assume:
- an SF box ℓ³ × T with spatial boundary links fixed at θ0 ∓ ε/2 (the symmetric family);
- L^k | ℓ and L^k | T;
- (H-stab): the kernel of the Hessian at the background is the gauge orbit only, i.e. there are no off-diagonal flat moduli. Refuter: flat connections with these boundary data are gauge-unique, but this is not proved here;
- a blocking map B that is surjective onto the coarse free links and builds the coarse boundary links only from fine boundary links (delta kernel on the boundary).

Then the tree-level twist curvature satisfies:
- (i) c_ℓ,T := ∂_ε² S_min|₀ = 3β ℓ³/T, with S = β Σ_p (1 − ½ Re Tr U_p);
- (ii) Wilson covariance: c_W(ℓ/L, T/L) at twist Lε equals c_ℓ,T exactly;
- (iii) for the exactly blocked classical action A_cl^{(k)}(V) := min{S(U) : B^k U = V}, its curvature at twist L^kε equals c_ℓ,T for every k.

Consequently the tree-level part of Φ[E^{(k)}] equals g₀⁻² (= g_k⁻² at tree level) exactly, under either bookkeeping (A^{(k)}_cl or A_W). The residual β_{k+1}·O(ℓ₀⁻²) is **identically zero** for all admissible sizes, and **no tree-level contribution to Δ_irr exists**.

*Proof.*
1. **Reduction to the abelian sector.** At ε = 0 the background is the diagonal constant link θ0. The plaquette angles are zero there, so the 1 − cos expansion is exact to second order.
   - The global τ₃ rotation fixes the background family, and the off-diagonal components carry charge ±1.
   - Hence the ε-derivative of the gradient, v = ∂_ε∇S, has no off-diagonal part, and the Hessian M has no diagonal–off-diagonal block.
   - In c = ∂_ε²S_bg − vᵀM⁺v only the τ₃ sector enters, i.e. the quadratic form (β/2) Σ α_p².
2. **(i), lower bound.** Fix a direction k and a transverse position, i.e. a k-line of ℓ sites. Sum the time–space plaquette angles α = A₀(x,t) + A_k(x,t+1) − A₀(x+k,t) − A_k(x,t) over the line and over t = 0…T−1.
   - The time links cancel telescopically along the periodic line.
   - The spatial links contribute Σ_x [A_k(x,T) − A_k(x,0)] = ℓε.
   - Cauchy–Schwarz over the ℓT terms gives Σ α² ≥ ℓε²/T per line.
   - There are 3ℓ² lines, so Σ α² ≥ 3ℓ³ε²/T.
3. **(i), equality.** The bound is attained by A₀ = 0, A_k(x,t) = θ0 + ε(t/T − ½): all time–space angles equal ε/T and all space–space angles are 0. Hence S_min = (3β/2)ℓ³ε²/T and c = 3βℓ³/T.
4. **(ii).** 3β(ℓ/L)³(Lε)²/(T/L) = 3βℓ³ε²/T.
5. **(iii).** min_V A^{(k)}_cl(V) = min_V min_{B^kU=V} S(U) = min_U S(U), because B^k is surjective onto the coarse free variables and the boundary data are mapped exactly. Coarse boundary angle = L^k(θ0 ∓ ε/2), consistent with Satz 246. The curvatures in ε therefore coincide. ∎

**Executed check (Rust; deterministic, n = 1, no noise).**
- Setup: `solver/ym_sf_block_tree/main.rs` (sha256 39447ba3…bc20). Exact τ₃ quadratic form, ℓ = T = 4 → 2.
- Blocking: straight path-product, with exact boundary links.
- Elimination: Schur complement over the non-pivot fine variables (pivoted Cholesky on the PSD gauge-degenerate block, as in T058/PNP T76 R/(R∩O^⊥) elimination). Output in `results/ym_sf_block_tree.txt`.
- Fine c_ℓ = 47.999999999998. Analytic value: 48.
- Wilson c_W(2) at ε′ = 2ε: 48.000000000000.
- Blocked c_eff = 47.999999999999.
- Residual (c_eff − c_ℓ)/c_ℓ = 2.2·10⁻¹⁴.
- Gauge ranks: 639/832 (null = interior gauge), coarse 31/40, z-block 608/792.
- Non-triviality control: ‖M_eff − M_W‖_F/‖M_W‖_F = 0.678. The blocked action differs from Wilson by 68% as a quadratic form, yet its twist curvature is the same.
- The effective linear (twist) term equals Wilson's exactly: |l_eff − l_W| = 0. In the symmetric family the coarse twist response is y* = 0 at T′ = 2.

**Refuter (2026-12-11): confirmed, 0.88.**
- (iii) is an exact identity by construction (an invertible change of variables).
- At T′ = 2 the coarse minimiser is y* = 0, so M_eff does not enter. The ℓ = 4 run is therefore only a consistency check of (i)/(ii), and the "68% control" there is vacuous.
- **Non-trivial run ℓ = T = 6 → 3** (main.rs generalised to arguments, sha256 7a3c552542f5…; `./sfbt 6 6`, `results/ym_sf_block_tree_l6.txt`; ℓ = 4 output unchanged):
  - c_ℓ = 108.000000000043 (analytic 3ℓ³/T = 108);
  - c_W(3) at 2ε: 108.000000000000;
  - blocked c_eff = 108.000000000181, i.e. (c_eff − c_ℓ)/c_ℓ = 1.3·10⁻¹²;
  - the blocked form differs from Wilson: ‖M_eff − M_W‖_F/‖M_W‖_F = 0.663;
  - the twist couplings differ too: |l_eff − l_W| = 5.087;
  - the coarse response is non-zero;
  - so M_eff and l_eff enter the curvature, and it still equals c_W.
  - The printed y* values (±2) and y*-forms are gauge-dependent (y-rank 188/243) and carry no meaning.

**What survives.** A^{(k)}_cl ≠ A_W as a quadratic form, so the **fluctuation operators** differ. That enters only at one loop:
- the final-box constant φ₀ becomes φ₀^{(k)}, which depends on k;
- the one-loop part of Δ_irr.

Both are O(g⁰) terms in step_SF. Bounding them is §5 item 3, now **with no tree-level part**.

### D7 — Factor bridge on the RP side: Satz 219_M and 220_M for every blocking factor M ≥ 2 (BEWIESEN given RP/TM EXTERN, as for Satz 219: T ≥ 0 trace class for every integer period, including odd multiples. Refuter 0.90–0.93. Existence of δ_M, K_M is BEWIESEN; the table values are EMPIRISCH — f64, relative margin 10⁻⁹, no interval arithmetic, no Lean for M ≠ 2)

**Definitions** (they generalise T200 §2 from M = 2 to general M):
- p_i(b) := M log Z(b) − log Z(b^i), where b^i is b with direction i multiplied by M;
- Δ_M(b) := M⁴ log Z(b) − log Z(Mb);
- s_n := Σ_{i≥1}(λ_i/λ_0)^n, the excited trace in direction i.

**Lemmas** (each is a direct computation):
- (I1_M) Δ_M(b) = M³p_{σ1}(b) + M²p_{σ2}(b^{σ1}) + M p_{σ3}(b^{σ1σ2}) + p_{σ4}(b^{σ1σ2σ3}). Telescoping. Each p_i ≥ 0 because Tr T^{Mn} ≤ (Tr T^n)^M for T ≥ 0.
- (I2_M) p_i(C^j) = M p_i(C) − M p_j(C) + p_j(C^i) ≤ M p_i(C) + p_j(C^i). Iterated: p_i(C^{jk}) ≤ M²p_i(C) + M p_j(C^i) + p_k(C^{ij}), and correspondingly for three exchanges.
- (Sq_M) p = M log(1+s_n) − log(1+s_{Mn}) ≥ (M−1)·log(1+s_n), using s_{Mn} ≤ s_n. Hence s_n ≤ e^{p/(M−1)} − 1. Also p_i(b^i) ≤ M log(1+s_{Mn}) ≤ M s_{Mn} ≤ M s_n^M, using Σr^{Mn} ≤ (Σr^n)^M. Together: **p_i(b^i) ≤ Q(p) := M(e^{p/(M−1)} − 1)^M**, valid for all p. For M = 2 this is T200 §3.

**Satz 219_M.** Let Δ := Δ_M(b). Set
- a₁ ≤ Q(Δ);
- x_m ≤ M^{m−1}Δ + Σ_{i<m} M^{m−1−i}a_i;
- a_m ≤ Q(x_m).

Then Δ_M(Mb) ≤ Σ_{m=1}^4 M^{4−m}a_m =: B_M(Δ). This is the T200 §4 scheme with 2 → M.

B_M is a power series in Δ with nonnegative coefficients, all of order ≥ M. So B_M(Δ)/Δ^M increases with Δ, and for Δ ≤ δ_M we get Δ_M(Mb) ≤ K_M Δ^M, with K_M := B_M(δ_M)/δ_M^M and K_M δ_M^{M−1} = ½.

Iteration: u_k := Δ_M(M^k b₀)/δ_M ≤ 2^{−(M^k−1)/(M−1)}.

Values (f64, `solver/ym_rect_blockL/main.rs`, sha256 ccdf9c285853…, `results/ym_rect_blockL.txt`):

| M | δ_M | K_M |
|---|---|---|
| 2 | 2.020·10⁻³ | 247.5 (control: Satz 219 ≤ 256 at 1/512; this run gives 247.2) |
| 3 | 7.240·10⁻³ | 9.54·10³ |
| 5 | 6.665·10⁻³ | 2.53·10⁸ |
| 7 | 4.863·10⁻³ | 3.78·10¹³ |
| 9 | 3.599·10⁻³ | 1.78·10¹⁹ |
| 11 | 2.749·10⁻³ | 2.03·10²⁵ |
| **13** | **2.161·10⁻³** | 4.81·10³¹ |
| 15 | 1.742·10⁻³ | 2.11·10³⁸ |

**Mass readout.** p₀(b_k) ≤ Δ_k/M³ by (I1_M) with time first, and (λ₁/λ₀)^{n_k} ≤ s_{n_k} ≤ e^{p₀/(M−1)} − 1. Hence

  E₁ ≥ (1/n_k)·ln(1/(e^{δ_M u_k/(M³(M−1))} − 1)) ≥ (ln 2)(M^k − 1)/((M−1)M^k n₀) + (1/n_k)·ln(M³(M−1)/(1.01 δ_M)).

This is bounded below uniformly in k.

**Satz 220_M.** Let V_M(ℓ) := E₀(Mℓ) − M³E₀(ℓ). The exact identity (T198 §3.2 with 2 → M) is

  Mℓ·V_M(ℓ) = Δ_M(ℓ⁴) − M⁴ log(1 + S_ℓ(ℓ)) + log(1 + S_{Mℓ}(Mℓ)) ≤ Δ_k + e^{Δ_{k+1}/(M³(M−1))} − 1.

So V_M(L_k) ≤ (δ_M u_k + 2δ_M u_{k+1}/(M³(M−1)))/(M L_k), whose **upper bound** decays super-exponentially along L_k = M^k L₀.

**Consequence.** On the RP route the dyadic restriction is gone: (S0′) can be stated as (S0′_M), Δ_M(b₀) ≤ δ_M, for Bałaban's factor M = L = 13 with δ₁₃ = 2.161·10⁻³. §5 item 2 is **closed on the RP side** (Satz 214/215/219/220/216 chain).

What still depends on the factor is the R1 threshold. R1 must be stated as the step H_ℓ − H_{Mℓ} > φ·b·ln M. The R1 ⇒ (S0) link (Satz 213/236) is prototype and conditional, and its restatement per M is part of R1 (item 4), not of the bridge. **Group-independent**, like Satz 219.

### D8 — One loop: the φ₀^{(k)} difference is not an independent unknown (~~BEWIESEN~~ → BEDINGT, refuter prototype 0.65)

**Hypotheses.**
- (a) The blocking B of the fluctuation fields is independent of ε. Bałaban's covariant averaging depends on U(ε); the Jacobian then contributes an extra term.
- (b) The Faddeev–Popov determinant det(D†D) (T205:19) is blocked as well. It composes by the same Schur identity, giving a ghost term σ_j^{FP} in the sum.
- The statement is nearly tautological: the content is only that no additional unknown arises.
- One-loop steps are measured for M = 2 only. The M = 13 step has not been computed.

Take the gauge-fixed quadratic fluctuation form M(ε) at the SF background and an exact linear blocking (z = fine variables in ker B, y = coarse). By Schur/Haynsworth (T058 §7),

  det M = det M_zz · det(M/M_zz), with M/M_zz = M_eff^{(1)}, the blocked one-loop form.

Iterating gives F^{(1)}_ℓ(ε) = ½Σ_{j<k} log det M^{(j)}_zz(ε) + ½ log det M_eff^{(k)}(ε). This is exact for every k.

Hence φ₀^{(k)} := ∂_ε² ½ log det M_eff^{(k)} / c_ℓ = H^{(1)}_ℓ − Σ_{j<k} σ_j, with σ_j the twist curvature of the conditional fluctuation determinant. The one-loop step H^{(1)}_ℓ − H^{(1)}_{Mℓ} therefore needs no knowledge of φ₀^{(k)}. It is the lattice one-loop step itself (computed dyadically in T205/T208: 0.2886…0.2701 for ℓ = 4…16, EMPIRISCH).

What remains of §5 item 3 at one loop is the **uniformity in ℓ**:
- the Symanzik asymptotics step = b ln M + O((a/ℓ) ln(ℓ/a)), which is EXTERN (standard SF lattice perturbation theory, not read here);
- the two-loop sign (b₁ > 0, EXTERN, T205:83).

Nonperturbatively, D2 needs (SF-RG) (§5 item 1).

### D9 — (S0′_M) is equivalent to a single-scale thermal trace bound (BEWIESEN given RP/TM, like D7)

**Notation.** b = (n₀, n₁, n₂, n₃) is a periodic box. T_i is the transfer matrix in direction i on the cross-section b_{−i}. Z(b) = Tr T_i^{n_i} = λ₀^{n_i}(1 + σ(b,i)), with

  σ(b,i) := Tr_{Ω⊥}(T_i/λ₀)^{n_i} = Tr_{Ω⊥} e^{−n_i a (H_{a,b_{−i}} − E₀)}.

This is exactly the (O1a) quantity z_L of M §5 for cross-section b_{−i} and time n_i a.

**Two-sided bound for each term (from Sq_M).**

  (M−1)·log(1 + σ(c,i)) ≤ p_i(c) ≤ M·log(1 + σ(c,i)) ≤ M·σ(c,i).

The lower bound uses σ(c^i, i) ≤ σ(c, i), the upper bound uses σ ≥ 0.

**Satz D9.** Fix an ordering σ = (σ₁, …, σ₄) and the boxes c₁ = b, c₂ = b^{σ₁}, c₃ = b^{σ₁σ₂}, c₄ = b^{σ₁σ₂σ₃}. Each has side lengths in {n, Mn}. Then:
- (⇐) Δ_M(b) ≤ M·(M³ + M² + M + 1)·τ_σ(b), where τ_σ(b) := max_m σ(c_m, σ_m).
- (⇒) σ(c_m, σ_m) ≤ exp(Δ_M(b)/(M^{4−m}(M−1))) − 1 for every m and every ordering σ.

**Corollary (single-scale reduction of the RP route).** Let b₀ = (n₀)⁴ with n₀ = L₀/a. Then
- (S0′_M) ⇐ (T*_M): sup_{a≤a₀} τ_σ(b₀) ≤ τ_M := δ_M/(M(M³ + M² + M + 1));
- (S0′_M) ⇒ the same trace bound with threshold e^{δ_M/(M−1)} − 1.

Numerically:
- M = 2: τ₂ = 6.7·10⁻⁵ for δ₂ = 2.02·10⁻³.
- M = 13: τ₁₃ = 2.161·10⁻³/30940 = 6.98·10⁻⁸.

Together with D7 (Satz 219_M/220_M) and Satz 214–216, the **entire RP route reduces to the single-scale statement (T*_M)**:
- (T*_M) ⇒ a gap ≥ ln 2/((M−1)L₀) in every M-adic volume, V_M, and the O1a thermal clause along L_k;
- conversely, (S0′_M) implies (T*) with a weaker threshold.
- ~~(S0′_M) and the trace clause of (O1a) at one scale are therefore the same obligation up to constants. Neither can be weaker than the other.~~ Refuter (kill, 0.85): (S0′_M) ⟺ (T*_M) holds up to constants. (T*_M) ⇒ O1a only along the M-adic L_k (via D7/Satz 216). The converse O1a ⇒ (T*) is not established, because O1a does not cover the rectangular cross-sections.

*Proof.* Insert the two-sided bound into (I1_M), Δ_M(b) = Σ_m M^{4−m} p_{σ_m}(c_m), using M^{4−m} ≥ 1. For (⇒), each nonnegative term is ≤ Δ_M(b). ∎

**Decomposition of (T*) (BEWIESEN, spectral calculus; refuter 0.9).** It involves **two scales**, L₀ and ML₀. Gap and N(s′) are needed on all four cross-section shapes n³, (Mn,n,n), (Mn,Mn,n) and (Mn)³, at time n. On (ML₀)³ log N grows by roughly 3 log M. Suppose
- gap(H_{a,C}) ≥ m for every cross-section C of the box, and
- N(s′) := sup_a Tr_{Ω⊥} e^{−s′(H_{a,C} − E₀)} < ∞ for some s′ < L₀.

Then σ ≤ e^{−m(L₀ − s′)}·N(s′). So (T*_M) ⇐ (Gap-L₀) ∧ (N-s′) whenever m(L₀ − s′) ≥ log(N(s′)/τ_M). Conversely, (T*) ⇒ gap ≥ −log(τ_M)/L₀ on these cross-sections.

**Precise content of the remaining obstruction.** (T*) needs two things, uniformly in a:
- (Gap-L₀): a gap in one fixed physical volume ~L₀³, with m·L₀ ≳ 16.5 + log N for M = 13;
- (N-s′): uniform trace-class finiteness of the excited heat trace at one physical time. This is a UV statement, of Weyl-law type.

**Necessary condition (BEWIESEN from (⇒)).** E₁(L₀)·L₀ ≳ ln(M³(M−1)/δ_M) ≈ 16.3 for M = 13.

In small volume the gap scales like m ~ g^{2/3}/L₀ (Lüscher, EXTERN, perturbative; ~~g²/L₀~~ refuter correction), so E₁L₀ → 0 and (T*) fails there, consistent with Satz 231. Whether this forces L₀ ≳ ξ depends on E₁(L)L < 16 holding throughout the crossover, which is unproven. **D5 remains a Vermutung**, now with the sharpened necessary condition E₁(L₀)L₀ ≳ 16.3.

### D3 — Margins versus summability: where Prop 212 bites (BEWIESEN, structural)

- R1 is a **per-step** condition. It needs only sup_k (|Δ_bdry| + |Δ_irr| + |Δ_fin| + |β_{k+1} − b log L|) < (1 − φ)·b·log L. First-order errors O(g_k²) ~ 1/(bk) tend to 0, so they are eventually below any margin. Non-summability Σ g_k² = ∞ is irrelevant for R1. This confirms prediction P3.
- A **cumulative** comparison of g_k with a target (for example, fixing g(ℓ₀) independently of a) accumulates Σ_{j≤k} c·g_j² ≈ (c/b)·log k. That is exactly the two-loop term (b1/b)·log log in g^{-2}. Prop 212's non-summable first-order loss is therefore this universal two-loop term. It is not a removable error, so it must be accounted for exactly, as hexagonmath requires.
- Sign: b1 = (34/3)N²/(16π²)² > 0 (T205:83, EXTERN). The two-loop contribution increases each step, so it consumes no R1 budget. This is a perturbative statement only.

### D4 — Centre sectors in the reconstructed chain (BEWIESEN for the parts marked)

The hidden data of the coarse (adjoint) layer is dz ∈ B² ⊕ H¹ (T073/T074).
- **H¹ (flat, dz = 0).** By the owner identity, the block variables transform by (−1)^{⟨z,γ_b⟩}. Flat Z₂ sectors are therefore measurable for Q = E[·|𝔅_avg], and they cannot be a light state hidden from (IR_Q) or (S0′). BEWIESEN.
- **B² (dz ≠ 0, sharp).** Cost ≥ 16(1 − C′g²)/(g²a) (T075; 8(…) for open boxes). These states are UV-heavy, which helps the gap. BEWIESEN for C′g² small.
- **Remaining.** Smoothed (thick) vortex superpositions. T078 gives two-sided Gershgorin bounds through λ_max(G) = 4·λ_max(Cov_π(b)), and OBL-XOR-NORM is OFFEN. This is the physical confinement sector. It falls inside (S0′)/crossover (§5 item 4) and is not an independent extra obligation.
- The G₂ control (T077) shows that the centre mechanism is not universal. For general G, (S0′) must be proved without centre input.

### D5 — Where the start condition lives (~~BEWIESEN~~ → BEDINGT on Satz 231/(L′), and the bullet on g(L₀) is a Vermutung; see Nachtrag)

- By Satz 231 (BEDINGT on (L′)), S0′ fails at every fixed lattice size n₀ at weak coupling: Δ = (45/2) log β + O_b(1). So the box b₀ satisfying S0′ uniformly in a must have L₀/a → ∞ and **fixed physical size** L₀.
- At that size the running coupling g(L₀) is O(1): neither small enough for D1′/D2 nor large enough for the strong-coupling certificates (Satz 208 needs β < 0.0556, i.e. g² > 71.93 in β = 4/g² units).
- Hence the reconstructed chain has the form

  UV regime (R1 via D1′–D2, conditional) → **crossover** → (S0′) at L₀ → Satz 219/220/215 → gap in every volume → O1 thermal (216) → Thm 6.1 (E1′).

- The crossover is not covered by any result, certificate or EXTERN source in the corpus or the four external texts. This confirms prediction P4.

### D6 — Transfer of the PNP identities (checked against the extraction; status per item)

1. **T74 compatibility law ⇒ the exact content of (SF-RG) (BEWIESEN, finite dimension).**
   - Let O_out = span{∂_ε^r log Z : r ≤ 2} be the twist observables and T the block map.
   - Satz 246 holds ⇔ T*(O_out) ⊆ O_in, the observable algebra of the coarse SF box. This requires the boundary links to be kept exactly, i.e. the delta kernel.
   - So "SF-compatible blocking" is precisely the T74 compatibility condition for the boundary algebra. A smeared boundary kernel violates it, and F_L(ε) ≠ F^{eff}(2ε).
   - This identifies the missing step but does not supply Bałaban's estimates under that constraint.
2. **T198 flux cancellation ↔ Liu Prop 3.1 telescoping (structural identity).** Both cancel Σ_k(σ_k − Rσ_k) in pairs.
   - T198's LP duality says the best local certificate equals the minimum over locally consistent pseudo-distributions.
   - T198 §2 shows that this can be strictly weaker than the global minimum (the 1/3 point).
   - So a local-certificate proof of (S) is not available for free. No progress on (S).
3. **T220/T303 weak duality ⇒ certificates for K_BF (Gaussian).** A decomposition Σ_i P_i^E − λI = Σ PSD certifies K_BF ≤ 1/λ. Applied to the ℓ=4 Gaussian case this would only repeat completed Gaussian calculations, which the task forbids. NOT EXECUTED, by design. The interacting BF is not reached by this route.
4. **T348 `echo_deriv`.** ∂_t log Z = marginal is the identity behind Satz 226 (Var J = E S″ − F″). Already used.
5. **T346–T350.** These are tied to F₂ or to combinatorial search. No transfer.

---

## 5. Genuinely missing proof steps (complete list after reconstruction)

1. **(SF-RG).** A Bałaban-type multiscale construction with exact SF boundary links (T74 compatibility), giving E^{(k)} = g_k^{-2}A_W + B_k + R_k with twist-independent normalisation. Bałaban works on tori. [R1, R2]
2. ~~**Factor bridge L ↔ 2.**~~ **Closed on the RP side by D7 (Satz 219_M/220_M).** It remains only as part of R1 (threshold φ b ln M; the restatement of Satz 236 per M is prototype). Original wording: Bałaban needs L odd > 11, while Satz 219 (Δ(2b) ≤ 256Δ²) and M:274 are dyadic. One of two things is needed: an L-fold version of Satz 219 with an explicit constant, or a doubling-step bound derived from L-steps. Neither is derived. [R1, R3, S0′]
3. **Δ_irr, Δ_bdry ≤ C·g_k² per step** (tree-level part = 0 by Satz D2-T. Refuter: at one loop φ₀^{(k)} − φ₀^{(k+1)} is O(g⁰), so "≤ C g²" is not coherent for it. By D8 the one-loop step must be bounded directly against (1−φ)·b·ln M; it is the lattice one-loop step itself: EMPIRISCH for ℓ ≤ 16, uniformity in ℓ EXTERN (Symanzik). Nonperturbatively it is item 1) under (SF-RG), together with a rate for Cor 7.19 (j₀) or certified lattice steps for j < j₀. Cor 7.19 and (H2) are themselves EXTERN and are rated open by elvin. [R1, UV part]
4. **Crossover (core).** R1, or directly (S0′), at couplings between g_* and the strong-coupling threshold, uniformly in a. Necessarily nonperturbative (D5). This contains IR_Q/ρ_fib/BF for the interacting measure and the thick-vortex sector (D4). [S0′, R1, BF, ρ_fib, IR_Q, UV_Q]
5. **R2 / E-cmp** at fixed boxes (zero-free disc too small by ≈βℓ², Satz 239). [R2]
6. **O1 trace clause**, joint sup_{a,L} (T207). Reduces to (S0′) via Satz 216.
7. **E1′.** OS/phase structure; EXTERN, not rebuilt.
8. **General G.** (S0′) per G; AVG_G dynamics on the Q-route only.

**Applicability check (actual Wilson measure, continuum trajectory).**
- D1, D3, D4 (H¹, sharp B²) and D6.1 are exact statements about the interacting Wilson measure or abstract statements.
- D1′ and D2 concern the Wilson measure along β(a) only through Bałaban/Liu (EXTERN) and (SF-RG) (missing).
- Gaussian results (T045, T046:63, T049, T208 K_BF) are controls only and are not used as links.
- The strong-coupling results (Satz 208) are valid only for β < 0.0556, which is not on the continuum trajectory.

---

## 6. Stale points in M found during reconstruction (to correct in M)

- M:304 "(V) is of mass-gap strength (refuter)". Superseded by T200 §7 (WIDERLEGT) and Satz 220 (V from S0′).
- M does not cite T199–T203 and does not mention (S0′). R3 (dyadic, given S0′) is BEWIESEN by Satz 219.
- M:169 AVG_G still says "OPEN". The measure clause is BEWIESEN, sufficient condition only (Satz 222).
- M:185 shows κ ≥ 0.368, while M:73 states the valid route gives κ ≥ 0.476. The table is conservative but inconsistent.

## Reproduce

All results are derivations; no new computation was run.
- Liu b0 check: `grep -n "b0 = 11/(3π" scratchpad/ext/liu2/cf.txt` (lines 19, 64, 688, 768).
- Arithmetic: 11/(3π²)·ln 2 = 0.2575118; ×2/3 = 0.1716745; ×1/2 = 0.1287559.
- Corpus line references are as given in §2–§3. Date: 2026-12-11. No commit.
- D13/D14/D15 controls (2026-12-11; rustc single-file `-O`, `export PATH=$HOME/.cargo/bin:$PATH`):
  - Additive recursion: `cd solver/ym_rect_additive && rustc -O main.rs -o radd && ./radd 1.0 4 9 18 37 75 150; ./radd 1.5 5 10 21 43 86; ./radd 0.7 4 8 17 35 70 140; ./radd 0.05 4 9 18 37 75`.
    - main.rs sha256 prefix 792573cc5660bf3a.
    - Output `results/ym_rect_additive.txt`, sha256 prefix 15916dcf89b69f21.
  - Interpolation and trace bound: `cd solver/ym_interp_check && rustc -O main.rs -o ic && ./ic 1.0; ./ic 0.5; ./ic 0.05`.
    - main.rs sha256 prefix 0cb0aad0c2816bf0.
    - Output `results/ym_interp_check.txt`, sha256 prefix 3747d949b2ddd46e.
- D23 Casimir control: `cd solver/ym_casimir_check && rustc -O main.rs -o cc && for m in 1 0.5 0.2; do ./cc $m; done`.
  - main.rs sha256 prefix cff2872494728ca9.
  - Output `results/ym_casimir_check.txt`, sha256 prefix 25d23f52bbfd388c.
  - Lean: `cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean <abs>/formal/YM001/CasimirSplit.lean` (sha256 prefix 57b30fcd83e17462).
- D25 anchor: `cd solver/ym_anchor_check && rustc -O main.rs -o ac && ./ac`.
  - main.rs sha256 prefix f7803c0201d20dd8.
  - Output `results/ym_anchor_check.txt`, sha256 prefix 378a4e9f72625025.
  - Lean `formal/YM001/AnchorBound.lean`.
  - Graph: `python3 graph/build.py && python3 -I graph/export_kg.py && python3 -I graph/load_rustedduck.py` (RustedDuck eae42d8c).

---

## Nachtrag (refuter, 2026-12-11) — corrections applied

- **D1: confirmed (0.88).**
  - Units corrected: the per-step slopes are b/2 (Liu Thm 3.1) and b/4 (Cor 3.2), with b = b0·log L. Both are ≤ φb for both κ options.
  - The proof of Cor 3.2 itself contains the per-step bound β_{j+1} ≥ b/2 for j ≥ j0, which is also ≤ φb.
- **D1′: prototype (0.75).**
  - The lemma is Cesàro; read "−o(k)" in place of "−O(1)".
  - Cor 7.19 uses **(H2′)** (Liu line 212: the bound holds along trajectories), not (H2). Region: j ≥ j₀ and g_j < g_*. The max form needs the stronger (H2).
  - The error is O(g), not O(g²).
  - The first j₀ steps need Bałaban's torus coefficient β^{(1)}_{j+1} > φb at factor L. The T205/T208 values are dyadic SF steps, a different object, and do **not** cover them.
- **D2: research (0.7). "Exact cancellation" is withdrawn.** *Update 2026-12-11: the tree-level part is settled by Satz D2-T. The suspected residual β·O(ℓ₀⁻²) is identically 0. The O(L^{-2k}) and φ₀^{(k)} issues remain at one loop only.*
  - The classical part of E^{(k)} is g_k^{-2}·A^{(k)}_cl (the blocked minimiser), not A_W.
  - The twist rescales ε → L^k ε, so the normalisation is c_ℓ = L^{2k} c^{(k)}.
  - Corrected: Δ_irr = O(ℓ₀^{-2})·β_{k+1} + O(g_k²). φ₀ cancels only up to O(L^{-2k}) (a lattice artifact). The decomposition holds to first order in (B, R).
  - The tree-level term β_{k+1}·O(ℓ₀^{-2}) does not vanish as g → 0. It must be absorbed into the threshold by choosing ℓ₀ large, which tightens §5 item 3.
  - Next probe (Rust, exact SF blocking at tree level, Gaussian): compute c^{(k)} for one exact-SF blocking step and check whether the residual is β·O(ℓ₀^{-2}) or 0. Not executed: it would be a new Gaussian computation and needs owner approval.
- **D3: first bullet confirmed (0.85). The identification in the second bullet is withdrawn (0.75).**
  - Prop 212 concerns multiplicative losses c/β with arbitrary c, in a correlation ratio.
  - What remains is a heuristic: the same log log k growth as the two-loop term, with no identification (c = b1/b is not shown).
- **D4: prototype (0.65).**
  - The energy lower bounds show only that the trial states T_bΩ are **not counter-witnesses**. ~~"help the gap"~~ is withdrawn.
  - The bounds are stated for the Kogut–Susskind Hamiltonian (3D). The transfer to the Wilson transfer matrix must be stated explicitly.
- **D5: research (0.7).**
  - Satz 231 is BEDINGT (L′, research 0.7). Corrected: Δ = (45/2) log β.
  - "g(L₀) = O(1)" does **not** follow from Satz 231. It needs "S0′ forces L₀ ≳ ξ", which is a Vermutung. The crossover claim in §5 item 4 is therefore a Vermutung about the location of the core, not a derivation.
  - The Satz 208 conversion is correct: g² > 71.93.
- **§5 unchanged in content.** The list of missing steps stays. Item 3 is tightened by the ℓ₀^{-2} tree-level term. Item 4 is marked as a Vermutung about its location.

---

## 7. Final consolidation: the precise remaining obstruction (2026-12-11)

**Established in RECON-001** (each after its refuter review):
- D1: cumulative coupling bounds cannot imply R1, sharp.
- D2-T: no tree-level residual (6→3 non-trivial check).
- D7: Satz 219_M/220_M for every M, so the dyadic restriction is gone.
- D9: (S0′_M) ⟺ (T*_M) up to constants, and (T*) ⇐ (Gap-L₀) ∧ (N-s′).

**Reduced chain for SU(2), and likewise for every compact simple G, because D7 and D9 are group-independent:**

  (T*_M) at one physical scale L₀, uniformly in a
    ⇒ [D9] (S0′_M)
    ⇒ [D7 Satz 219_M, 220_M; Satz 214/215] gap ≥ ln2/((M−1)L₀) in all M-adic volumes, and V_M
    ⇒ [Satz 216] O1a thermal clause
    ⇒ [M §5 → (UC_m^T) (OPEN for the RP route); O1 norm clause; Thm 6.1 + (E1′) EXTERN] Theorem A.

### D10 — The RP route supplies (M_W) and (O1a) on the M-adic family (BEDINGT on (T*_M); combination of D7, D9, M §5)

Assume (T*_M) uniformly in a ≤ a₀. Then for every k ≥ 1 and every a:
- **(M_W)|_{M-adic}.** gap(H_{a,(L_k)³}) ≥ m := ln 2/(2(M−1)L₀) on Ω⊥. Source: D7 mass readout, with (M^k − 1)/M^k ≥ 1/2 and a positive log term.
- **(O1a)|_{M-adic}.** z_{L_k} = Tr_{Ω⊥}e^{−L_kH_{a,(L_k)³}} = σ(b_k, 0) ≤ exp(δ_M u_k/(M³(M−1))) − 1 → 0, super-exponentially and uniformly in a. Source: D9 (⇒) at b_k = (L_k)⁴ together with D7.

Refuter (0.85): both bullets confirmed. Write e^{−L_k(H−E₀)}; the decay is super-exponential in k and exponential in L_k; a ranges over {L₀/n}. ~~or (M-sep)~~: Lemma 5.3/(M-sep) gives only the pointwise-in-t variant (M:138–144), not (UC_m^T). Lemma 164's remainder is only qualitative in T188; it is made explicit for operator-bounded observables in D11. Hence Lemmas 5.1/5.2 yield (UC_m^T) **along the volume sequence L_k = M^kL₀**, provided the O1 norm clause holds. Whether (E1)/Thm 6.1 accept an M-adic volume sequence in place of "uniformly in L" is a property of (E1), which is EXTERN. This replaces open link 2 by "(E1) along an M-adic sequence (EXTERN)".

### D11 — Explicit Lemma 164 remainder; (UC^T) for operator-bounded observables (Wilson loops) from (T*_M) (BEWIESEN given (T*_M) and RP/TM)

Set E₀ = 0, z_s := Tr_{Ω⊥}e^{−sH}, Z_L = 1 + z_L, and let F be bounded with ‖F‖_op ≤ 1. ~~Wilson loops qualify~~ → equal-time spatial Wilson loops (1/N)tr U, i.e. multiplication operators on one time slice, qualify. Unnormalised loops give a factor N². Time-extended loops and slab words are treated in D11′ (refuter 0.88). Write V(t) = ⟨Ω, F*e^{−tH}FΩ⟩ and ⟨·⟩_T for the torus state of time extent L.

**Lemma D11.1.** For 0 ≤ t ≤ L/2:
- (a) |Tr(e^{−(L−t)H}F*e^{−tH}F) − V(t)| ≤ ‖F‖²·z_{L−t}, because ⟨n|F*e^{−tH}F|n⟩ = ‖e^{−tH/2}Fn‖² ≤ ‖F‖².
- (b) |⟨θ(τ_tF)F⟩_T − V(t)| ≤ ‖F‖²(z_{L−t} + z_L).
- (c) |⟨F⟩_T − ⟨Ω,FΩ⟩| ≤ 2‖F‖z_L.
- (d) For the truncated correlators: |C^T_conn(t) − V_conn(t)| ≤ ‖F‖²(z_{L−t} + 5z_L) ≤ 6‖F‖²·z_{L/2}, since z_s decreases in s.

*Proof.* (a) Spectral sum over n ≠ 0. (b) Divide by Z_L, using |V| ≤ ‖F‖² and 1 − 1/Z_L ≤ z_L. (c) Same argument with a single F. (d) |a² − b²| ≤ 2‖F‖·|a − b|. ∎

**Lemma D11.2 (trace along L_k).** On the cross-section (L_k)³, z_{L_k/2} ≤ z_{L_{k−1}} = σ((n_{k−1}, n_k, n_k, n_k), 0) ≤ exp(Δ_M(b_{k−1})/(M−1)) − 1. This is D9 (⇒) with the ordering (1,2,3,0) at m = 4, together with L_k/2 ≥ L_{k−1}. It is ≤ exp(δ_M u_{k−1}/(M−1)) − 1 ≤ C_M·2^{−M^{k−1}/(M−1)}.

**Satz D11.** Assume (T*_M) uniformly in a. Then for every operator-bounded F with ‖F‖_op ≤ 1, every k ≥ 1, every a and every t ≤ L_k/2:

  |C^T_conn(t)| ≤ e^{ma}e^{−mt} + 6C_M·e^{−m_* t},

with m = ln2/(2(M−1)L₀) (D10, Lemma 5.1 with ‖ψ_F‖ ≤ 1) and m_* = min(m, 2ln2/(M(M−1)L₀)). The second term follows from 2^{−M^{k−1}/(M−1)} ≤ e^{−m_* L_k/2} ≤ e^{−m_* t}. This is **uniform torus clustering (UC^T) for the Wilson-loop family along L_k, with no O1 norm clause needed**: ‖ψ_F‖ ≤ ‖F‖_op ≤ 1.

**Scope.**
- Curvature tokens, which are unbounded, are not covered. For them the O1 norm clause stays CONDITIONAL (T207 Satz 240).
- Whether Thm 6.1/(E1′) needs more than the Wilson-loop family is a property of (E1′), which is EXTERN.
- Restricted to the M-adic volume sequence.

### D11′ — Slab version (BEWIESEN given (T*_M) and RP/TM; M ≥ 3, s ∈ aℕ, β ≥ 0; refuter 0.80)

Let F be a function of the links in a time slab of thickness s, with ‖F‖_∞ ≤ 1, for example a time-extended Wilson loop or any bounded slab word. Define G by the kernel G(x,y) = ∫ F·Π(transfer kernels across the slab)/λ₀^{s/a}.

- **Norm bound.** The Wilson transfer kernels are positive, so |G(x,y)| ≤ ‖F‖_∞·K_s(x,y) with K_s the kernel of (T/λ₀)^{s/a}. Hence |⟨f,Gg⟩| ≤ ⟨|f|, K_s|g|⟩ ≤ ‖F‖_∞·‖(T/λ₀)^{s/a}‖ = ‖F‖_∞.
- **Reflection.** By RP (EXTERN, as throughout), θF is represented by G*.
- **Bound.** D11.1 holds with t → t − s, L − t → L − t − s and F → G:

  |C^T_conn(t)| ≤ ‖G‖²( e^{ma}e^{−m(t−s)} + 6·z_{L/2−s} ) for s ≤ t ≤ L/2.

- **Along L_k.** For M ≥ 3 and L_k(½ − 1/M) ≥ s we have L_k/2 − s ≥ L_{k−1}, so Lemma D11.2 applies. The bound is uniform in a and k (for k ≥ k₀(s)), with the same m, m_* and shift e^{m_* s}.

This covers all **bounded** slab observables. The O1 norm clause sup‖ψ_F‖ < ∞ holds automatically for them, since ‖ψ_F‖ ≤ ‖G‖ ≤ ‖F‖_∞. This is automatic only for bounded observables, which are **not** the (O1) family (M:186: normalised Wilson loops are "trivially bounded"). O1 for the curvature tokens is unaffected and stays CONDITIONAL (M:186, T207 Satz 240).

### D12 — ~~(E1) admits the M-adic volume sequence~~ (KILLED by refuter 0.90; corrected below)

M:144 quotes (E1) (`YangMills.jointExistence`) as follows: "for every simple G there is a Wilson family with regularity, and **for all volume sequences** there is a refinement and a hierarchy with the stated properties."

**Correction (primary Lean source).** ChallengeSpec.lean:186–188 reads `∃ C, WilsonRegularity C ∧ ∀ p : ℕ → ℕ, StrictMono p → ∃ q, StrictMono q ∧ ∃ T, T.Properties (p ∘ q)`.
- p is an index subsequence of the existential period sequence `C.period : ℕ → ℕ+` (PublicWilson.lean:36). The volumes are C.period(p k), in integer physical units.
- The witness is `Independent.fundedRun … := (constructionRun hG hb).choose` (ConstructionRun.lean:30). The period sequence is therefore non-constructive and not controlled.
- M-adic volumes are admissible only if C.period contains infinitely many values M^kL₀, and nothing guarantees that.
- Hence **link 6 (interpolation from the M-adic L_k to the periods of C) stays OPEN.**
- (β-C) remains a risk inside link 1, with β = β(N, p) and an arbitrary slope.

**Check of a band interpolation (executed, negative).** D7 with a variable start n₀′ ∈ [n₀, Mn₀] and mixed factors M_j ∈ {2,3,…} reaches only volumes of the form n₀′·Π M_j. Prime lattice sides n > Mn₀ are not reachable. So even (T*) on a whole band does not reach arbitrary periods of C. Closing link 6 needs either a volume-monotonicity of the gap, which nothing in the corpus provides, or periods in the (E1) family that can be controlled, which is not the case because the witness is chosen with .choose.

~~Because the volume sequence is universally quantified, it may be chosen as L_k = M^kL₀.~~ Hence:
- open link 2 reduces to the input of D10/D11, (T*_M) along the family;
- link 6 (interpolation to non-M-adic volumes) is **not needed** on this route.

**Commensurability.** The family's spacings a are existential, so set n₀(a) := ⌈L₀/a⌉ and L₀(a) := n₀(a)a ∈ [L₀, L₀ + a]. Then (T*_M) is to be read with sup over the family for these boxes, and L_k(a) = M^kL₀(a) → M^kL₀. Whether "volume sequence" in (E1) allows such a-dependent sizes is a detail of the EXTERN Lean statement and was not checked.

The uniformity of (T*_M) along the family's β(a) is exactly (β-C) (M:171). It is part of open link 1 and not a separate premise.

### D13 — Additive recursion: uniform gap in **every** volume from a band start (~~BEWIESEN~~ → superseded by D14, not refereed; numerical control consistent after a precision fix)

**Path.** Fix n* and any lattice side n ≥ 2n*. Let K := ⌊log₂(n/n*)⌋ and m_k := ⌊n/2^{K−k}⌋. Then m₀ ∈ [n*, 2n*), m_K = n, and m_{k+1} ∈ {2m_k, 2m_k+1}.
- Level-k boxes have all four sides in {m_k, m_k+1}.
- A level-(k+1) side Y ∈ {2m_k, 2m_k+1, 2m_k+2} splits canonically as Y = y + y′ with y, y′ ∈ {m_k, m_k+1}.
- Define Δ(B) := Σ_{16 pieces} log Z(piece) − log Z(B), and E_k := max over the 16 level-k shapes of Δ(B).

**Lemmas** (additive forms of T200 §2–3; each is a direct computation):
- (q ≥ 0, Sq_add) Let q_i(c; y, y′) := log Z(c|_{i=y}) + log Z(c|_{i=y′}) − log Z(c|_{i=y+y′}). Then λ₀ cancels (same cross-section) and q = log(1+s_y) + log(1+s_{y′}) − log(1+s_{y+y′}).
  - Since s_{y+y′} ≤ min(s_y, s_{y′}) (r ≤ 1), we get q ≥ log(1 + max(s_y, s_{y′})), so max(s_y, s_{y′}) ≤ e^q − 1.
  - Since s_{y+y′} ≤ s_y s_{y′} (r^{y+y′} ≤ r^y·s_{y′}), we get q(Y, Y′) ≤ s_Y + s_{Y′} ≤ s_{y₁}s_{y₂} + s_{y₃}s_{y₄} ≤ 2(e^{q_max} − 1)². This is the same Q as for M = 2.
- (I1_add) For every ordering, Δ(B) = Σ_{8} q_{σ₁} + Σ_{4} q_{σ₂} + Σ_{2} q_{σ₃} + q_{σ₄}. The pieces now differ, so these are sums of distinct nonnegative terms, each ≤ Δ(B).
- (I2_add) Let A(x, y) := log Z with sides x in direction i and y in direction j. Then

  q_i(j = y+y′) = q_i(j = y) + q_i(j = y′) + q_j(i = n+m) − q_j(i = n) − q_j(i = m) ≤ q_i(y) + q_i(y′) + q_j(i merged).

  Here 2p_i(C) ↦ q_i(y) + q_i(y′) ≤ 2·max; the structure is identical to T200 (I2).

**Satz D13.** E_{k+1} ≤ B₂(E_k), with B₂ the M = 2 function from D7. In particular E_{k+1} ≤ 247.5·E_k² for E_k ≤ δ₂ = 2.02·10⁻³.
- *Proof.* This is the T200 §4 chain with every "2Δ" replaced by a sum of two defects, each a telescoping term of some level-k box defect and hence ≤ E_k. For example:
  - a₁: the 8 time-merge terms of a level-(k+1) box. Each is ≤ Q(E_k) by Sq_add, because s_y on a level-k cross-section is bounded by the σ₄ = 0 term of a level-k box.
  - x₂ ≤ 2E_k + a₁ by (I2_add) with j = 0. Both q₁ pieces are σ₄ = 1 terms of level-k boxes, and q₀ is an a₁-term. Likewise x₃ and x₄. ∎
- Iteration: E₁ ≤ δ₂ ⇒ E_k ≤ δ₂·2^{−(2^{k−1}−1)}.

**Mass readout for an arbitrary side n.** The cube n⁴ is a level-K shape. Its time term gives z_{n/2}(C_n) ≤ s_{m_{K−1}}(C_n) ≤ e^{E_K} − 1, because m_{K−1} ≤ n/2. Since 2^K > n/(2n*),

  gap(H_{a,C_n}) ≥ (1/n)·[(2^{K−1} − 1) ln 2 + ln(1/(1.01δ₂))] ≥ ln 2/(4n*)   (lattice units).

For n ∈ [n*, 2n*) the bound follows directly from the start condition. Hence the **physical gap is ≥ ln 2/(4L*) in every periodic cube of side ≥ L***, not only M-adic ones. O1a (z_L → 0) and Lemma D11.2 likewise hold for every L.

**Start condition (T*_band).** E₁ ≤ 30·τ (D9 (⇐) with 15 terms, each ≤ 2τ), where τ is the maximal excited trace σ(c, i) over all boxes with sides in [n*, 4n* + 2] and all directions. So (T*_band): τ ≤ τ₂ = δ₂/30 = 6.7·10⁻⁵, uniformly in a, on the physical band [L*, 4L* + 2a].

**Consequence.** Link 6 (interpolation to the periods of C) is **closed by reduction**: (T*_band) ⇒ gap, O1a and (UC^T) at every period C.period(p), for every p. Link 1 becomes (T*_band). This is still the nonperturbative core, now on a band of scales instead of a single scale. D12's arithmetic problem disappears.

**Status note D13 (2026-12-11).**
- The first Gaussian control showed an apparent violation at m=1, 37→75: E = 4.9·10⁻⁷ > B₂ = 2.2·10⁻⁸.
- This was **f64 cancellation** in naive log Z sums of about 3·10⁷ terms.
- With the stable closed form q = −Σ[ln(1−e^{−yθ}) + ln(1−e^{−y′θ}) − ln(1−e^{−(y+y′)θ})], every massive path passes: m = 1, 1.5, 0.7, up to side 150. The naive and stable values agree on the small boxes. The negative control m = 0.05 does not contract.
- Output: `results/ym_rect_additive.txt`, code: `solver/ym_rect_additive/main.rs`.
- The D13 proof was **not refuter-checked**, and D14 makes it unnecessary for link 6.

### D14 — Interpolation to every period by monotone free energy (owner proposal 2026-12-11, checked; BEWIESEN given (T*_M) and RP/TM (T > 0 at all periods, Lüscher EXTERN), after refuter correction of the constant; refuter prototype 0.85)

Notation: B(n) := log Z_a(n,n,n,n), f(n) := B(n)/n⁴, Δ_M(n) := M⁴B(n) − B(Mn) (cube case of D7).

**(L1) Monotonicity.**
- Let T ≥ 0 be the transfer matrix in direction i, with the cross-section fixed. Then (Tr T^s)^{1/s} = ‖λ‖_{ℓ^s} is nonincreasing in s, so log Z/(side_i) is nonincreasing in side_i.
- Enlarge the four sides one at a time; each step uses a transfer matrix with a fixed but arbitrary integer cross-section, which is the RP/TM EXTERN hypothesis of D7. This gives f(n′) ≤ f(n) for n′ ≥ n, and more generally the free-energy density of every box is ≥ that of every box containing it side by side.
- f is bounded below (compact group, |log Z| ≤ C·vol), so f_∞ := lim f exists and E(n) := B(n) − n⁴f_∞ ≥ 0.

**(L2) Telescoping.** f(M^j n) − f(M^{j+1}n) = Δ_M(M^j n)/(M^{4(j+1)}n⁴), so E(n) = Σ_{j≥0} Δ_M(M^j n)/M^{4(j+1)} (exact).

**(L3) Interpolation.** For n_k ≤ n < Mn_k: E(n) = n⁴(f(n) − f_∞) ≤ n⁴(f(n_k) − f_∞) = (n/n_k)⁴E(n_k) ≤ M⁴E(n_k). This holds for **every integer n**, primes included.

**(L4) Trace bound.**
- Let x_i := (λ_i/λ₀)ⁿ for the time transfer matrix on the spatial torus n³, and z_n := Σ_{i≥1} x_i = Tr_{Ω⊥}(T/λ₀)ⁿ.
- Then 2B(n) − B(n,n,n,2n) = log[(1+z_n)²/(1+Σx_i²)].
- Because 0 ≤ x_i ≤ 1, Σx_i² ≤ z_n, so this quantity is ≥ log(1+z_n).
- By (L1), B(n,n,n,2n) ≥ 2n⁴f_∞, so it is ≤ 2E(n).
- Hence **z_n ≤ e^{2E(n)} − 1**. This needs neither λ₀ nondegenerate nor a gap a priori: small E rules out degeneracy.

**Satz D14 (corrected after refuter 2026-12-11, prototype 0.85).**
- Assume (T*_M) at L₀, equivalently (S0′_M) by D9: Δ₀ ≤ δ_M, uniformly in a ≤ a₀, with n₀ = L₀/a ∈ ℕ. D7 gives Δ_k := Δ_M(M^kn₀) ≤ δ_M·2^{−(M^k−1)/(M−1)}.
- ~~c₀ := ln(1/(K_MΔ₀)) > 0~~ is withdrawn: it is false for M ≥ 3. K₃δ₃ ≈ 69 and K₁₃δ₁₃ ≈ 10²⁹; only M = 2 has K₂δ₂ = 0.5.
- By (L2), E(n_k) ≤ C_M·Δ_k/M⁴ (C_M from D15; C₂ = 1.032; ~~1.01~~ is corrected). By (L3) and (L4), for every integer n with n_k ≤ n < Mn_k:

  z_n ≤ e^{2.07Δ_k} − 1 ≤ 2.1Δ_k, and hence gap(H_{a,n}) ≥ (1/n)·[(M^k−1)ln2/(M−1) + ln(1/(2.1δ_M))] ≥ ln2/(M(M−1)n₀) − O(1/n).

- In physical units: **gap ≥ ln2/(M(M−1)L₀) − O(a/n) in every periodic cube from L₀ onward**. For M = 2 this is ≈ 0.35/L₀; for M = 13 it is ≈ 0.0044/L₀.
- O1a (z_L → 0) and D11/D11′ hold at **every** period. Link 6 is closed given (T*_M), at single-scale start, with no band.
- **EXTERN:** T > 0 at **odd** periods is Lüscher 1977, not read. Site RP alone covers only even periods. This is the same RP/TM-EXTERN as in D7.

**Controls (`solver/ym_interp_check/main.rs`, `results/ym_interp_check.txt`) — tests only the generic T ≥ 0 inequalities L1/L3/L4 (refuter), not D7, M ≠ 2 or gauge positivity.**
- Free massive 4D lattice scalar, m ∈ {1, 0.5, 0.05}, n = 2…40; E computed with compensated summation.
- z_n ≤ e^{2E}−1, 0 ≤ 2B−B_rect ≤ 2E, and E(n) ≤ 16E(n_k) (M=2) hold in **every** resolved case: ALL_OK = true for all three masses.
- 28 points at m=1, n ≥ 20, fall below the f64 floor 10⁻¹²n⁴ and are marked unresolved, not counted.
- Before compensated summation, negative E appeared there. This is impossible, since E ≥ 0 is a theorem, so it was a precision artifact.
- m = 0.05 (near-Maxwell) gives no small z, as expected: the bound is satisfied but carries no information.

**Not changed by D14.**
- The start (T*_M) remains link 1.
- (β-C) remains.
- The O1 norm clause for curvature tokens remains.
- (E1′) remains EXTERN.
- D12's statement "nothing in the corpus provides volume monotonicity of the gap" stays true. D14 does not need it: monotonicity of the *free energy* (L1), which follows from T ≥ 0, suffices.

### D15 — The start condition as one scalar: the excess free energy of the L₀ torus (identity and ⇐ BEWIESEN given RP/TM; ⇒ BEWIESEN given D7, whose δ_M, K_M are EMPIRISCH; refuter prototype 0.80)

**Identity.** Δ_M(n) = M⁴B(n) − B(Mn) = M⁴E(n) − E(Mn) exactly, because the f_∞ terms cancel.

**Satz D15.** With n₀ = L₀/a:
- (⇐) E(n₀) ≤ δ_M/M⁴ ⇒ Δ_M(n₀) ≤ M⁴E(n₀) ≤ δ_M, which is (S0′_M). This uses E(Mn₀) ≥ 0 from (L1).
- (⇒) (S0′_M) ⇒ E(n₀) = Σ_j Δ_M(M^jn₀)/M^{4(j+1)} ≤ C_M·δ_M/M⁴, by (L2) and D7 u_j ≤ 2^{−(M^j−1)/(M−1)}. Here C_M := Σ_j 2^{−(M^j−1)/(M−1)}M^{−4j}: C₂ = 1.032, C₃ = 1.0062, C₁₃ = 1.00002. (~~1.01~~ was false for M = 2.)

So (S0′_M) ⟺ (F_M) up to the factor C_M, where

  (F_M): sup_{a≤a₀} E_a(L₀/a) ≤ δ_M/M⁴, E_a(n) := log Z_a(n⁴) − n⁴f_{a,∞}.

**Meaning (corrected after refuter).**
- E is the total excess free energy of the periodic L₀⁴ torus over the infinite-volume density. **Only the extensive term cancels, by construction.**
- That E_a(L₀/a) is finite uniformly in a is a **Vermutung**. On the flat torus, lattice-artefact terms are expected to fall like e^{−cL/a}.
- Centre-sector and torelon states (electric flux, energy ≈ σL) make E small only if the theory is confined at L₀. If the centre symmetry is broken, E ≳ log 2 and (F_M) fails. This is part of link 1, not something that holds automatically.
- ~~"one scalar at one scale"~~: (F_M) is **one scalar, but it contains f_∞, i.e. all scales**. By (L2), E(n₀) is the whole M-adic tail. Δ_M(n₀), with two finite scales, remains the finite, checkable form.
- D15 is therefore a correct reformulation that is **not circular, but gives no traction on link 1**. Link 1 = (F_M) ⟺ (S0′_M) uniformly in a is still the nonperturbative core.

**Free-scalar orientation (EMPIRISCH).**
- At m=1 (lattice units), E(n) ≤ δ₂/16 = 1.26·10⁻⁴ first holds at n = 13: E(12) = 1.58·10⁻⁴, E(13) = 6.64·10⁻⁵.
- The comparison value is the M = 2 condition ln(8/δ₂) ≈ 8.3, ~~not 16.3 (M = 13)~~.
- The M = 13 threshold 7.6·10⁻⁸ would be crossed at about n = 21, which is below the f64 floor: **unresolved**.

### D16 — Interpolation theorem in explicit exponential form, cubes and rectangular volumes (link 6 closed given H_start and (β-C); BEWIESEN given RP/TM (T > 0 at all periods, Lüscher 1977 EXTERN) and H_start; refuter confirmed 0.87; supersedes the constants of D14)

**Status of the numbers.** C′_M and the check 2C′_Me^{2C′_M} < 1 rest on D7's EMPIRISCH δ_M and K_M (f64, no interval arithmetic). Analytically only C′_M ≤ 2δ_M·M⁴/(M⁴−1) is used, so any δ_M ≤ 0.1 suffices.

**Separating the theorem from its input.**
- The **interpolation theorem** (D16.1–D16.5) is unconditional given RP/TM. It maps a start value Δ_M(n₀) to bounds at **every** volume.
- The **dynamical input** is H_start: sup_{a≤a₀} Δ_{M,a}(n₀(a)) ≤ δ_M, with n₀(a) := ⌈L₀/a⌉ and L₀(a) := an₀(a) ∈ [L₀, L₀+a] (as in D12), along the actual coupling β = C.beta N p. This is **unproved** (link 1). No volume-gap monotonicity and no M-adic restriction is used.

**D16.1 (coordinatewise monotonicity).**
- Let T ≥ 0 be trace class with spectrum {λ_i ≥ 0}. Then φ(s) := log Σλ_iˢ satisfies φ(s)/s = log‖λ‖_{ℓˢ}, which is nonincreasing in s > 0 (ℓᵖ norms decrease in p).
- With Z(b) = Tr T_i^{n_i}(b_{−i}), where T_i is the Wilson transfer matrix in direction i on cross-section b_{−i}, the map n_i ↦ log Z(b)/n_i is nonincreasing, so the density f(b) := log Z(b)/|b| is nonincreasing in each side.
- Iterating over directions: b ⊆ b′ side by side ⇒ f(b′) ≤ f(b).
- |log Z(b)| ≤ c_β|b| (bounded action, normalised Haar), so f is bounded and f_∞ := lim_n f(n⁴) = inf_b f(b) exists. Every box satisfies E(b) := log Z(b) − |b|f_∞ ≥ 0.
- Extensive constants in the normalisation of Z cancel in E and Δ_M.

**D16.2 (telescoping).** E(n) = Σ_{j≥0} Δ_M(M^jn)/M^{4(j+1)}, exact, with E(n) := E(n⁴) and Δ_M(n) = M⁴B(n) − B(Mn) = M⁴E(n) − E(Mn).

**D16.3 (D7 in q form).**
- Satz 219_M gives Δ_M(Mb) ≤ K_MΔ_M(b)^M for Δ_M(b) ≤ δ_M.
- Let q := K_M^{1/(M−1)}Δ_M(n₀) and u_k := K_M^{1/(M−1)}Δ_M(M^kn₀). Then u_{k+1} ≤ u_k^M.
- If q < 1, Δ_k decreases (Δ₁ ≤ Δ₀q^{M−1}), so it stays ≤ δ_M, and

  Δ_M(M^kn₀) ≤ K_M^{−1/(M−1)} q^{M^k}.

- Under H_start, q ≤ q*_M := K_M^{1/(M−1)}δ_M = 2^{−1/(M−1)}, since D7 fixes δ_M by K_Mδ_M^{M−1} = ½: q*₂ = 0.5, q*₃ = 0.7071, q*₁₃ = 0.94387. So q < 1 automatically, uniformly in a.

**D16.4 (cubes, every integer n ≥ n₀).**
- Let n_k := M^kn₀ ≤ n < n_{k+1}.
- D16.1 gives E(n) ≤ (n/n_k)⁴E(n_k) ≤ M⁴E(n_k).
- D16.2 and D16.3 give E(n_k) ≤ K_M^{−1/(M−1)}Σ_j q^{M^{k+j}}M^{−4(j+1)} ≤ K_M^{−1/(M−1)}q^{M^k}/(M⁴−1).
- Since M^k = n_k/n₀ > n/(Mn₀) and q < 1:

  **E(n) ≤ C′_M·q^{n/(Mn₀)}, C′_M := M⁴K_M^{−1/(M−1)}/(M⁴−1)**

  Numerically: C₂ = 4.31·10⁻³, C₃ = 1.037·10⁻², C₁₃ = 2.290·10⁻³.

**D16.5 (trace bound and rate).**
- Let x_i := (λ_i/λ₀)ⁿ ∈ [0,1] for the time transfer matrix on the spatial torus n³, and z_n := Σ_{i≥1}x_i.
- Then log(1+z_n) ≤ 2B(n) − B(n,n,n,2n) = 2E(n) − E(n,n,n,2n) ≤ 2E(n), using Σx_i² ≤ z_n and D16.1.
- Hence **z_n ≤ e^{2E(n)} − 1 ≤ 2C′_Me^{2C′_M}·q^{n/(Mn₀)}**.
- 2C′_Me^{2C′_M} ≤ 2.2·10⁻² < 1 for M ∈ {2, 3, 13}. So z_n ≤ q^{n/(Mn₀)} and e^{−na·gap} ≤ x₁ ≤ z_n, giving for **every** spatial torus side L = na ≥ L₀(a) (no O(1/L) loss; here L₀ stands for L₀(a)):

  **gap(H_{a,L}) ≥ μ := −log q/(Man₀) = log(1/q)/(ML₀) ≥ log(1/q*_M)/(ML₀) = ln 2/(M(M−1)L₀)**

  Numerically: μL₀ ≥ 0.3466 (M = 2), 0.1155 (M = 3), 0.00444 (M = 13).
- The thermal trace decays exponentially: Tr_{Ω⊥}e^{−tH_{a,L}} ≤ e^{−(t−L)μ}z_{L/a} ≤ e^{−(t−L)μ}q^{L/(ML₀)} for t ≥ L.

**D16.6 (rectangular volumes).**
- Let b = (n₀′, n₁, n₂, n₃) with N := min_i n_i ≥ n₀ and aspect factor A(b) := |b|/N⁴.
- By D16.1, f(b) ≤ f(N⁴), so E(b) ≤ A(b)E(N) ≤ A(b)C′_Mq^{N/(Mn₀)}.
- The doubling argument of D16.5 in any direction i gives z_i(b) := Tr_{Ω⊥}(T_i/λ₀)^{n_i} ≤ e^{2E(b)} − 1.
- For the Hamiltonian on a spatial box c = (n₁, n₂, n₃) with N_c := min n_j ≥ n₀, choose time extent N_c, so A = A_c := n₁n₂n₃/N_c³. Whenever E ≤ ½:

  gap(H_{a,c}) ≥ μ − log⁺(6A_cC′_M)/(N_ca)

- The gap is uniform for bounded aspect ratio, and positive in the limit whenever log A_c = o(N_c).
- Pure time elongation costs nothing: z(t) is nonincreasing in t.
- The aspect factor is a genuine loss of this method. It does not come from the theorem's hypotheses.

**Consequences.**
- O1a (z_L → 0 exponentially) holds at **every** period of C.
- D11/D11′ ((UC^T) for bounded slab observables) holds at every period.
- Link 2 ((UC_m^T) along C.period) is available given H_start.
- D12's problem (existential periods chosen by .choose) is closed **given H_start and (β-C)**: the arithmetic of the periods no longer matters. Periods of C below L₀(a) are not covered; they are irrelevant for p → ∞ because the period is strictly increasing.
- **Not closed:** H_start itself (link 1), uniformly in a along C.beta N p (link 4, β-C).

### D17 — O1 field clause: vacuum norm and torus clustering in the actual iterated limit order (BEWIESEN given H_start^it, RP/TM and (E1-tok); the joint sup_{a,L} form remains OPEN and is shown not to be consumed)

**Facts from the source** (OpenAI-YM-20261028 @3456e5e, PublicWilson.lean, read directly):
- `Site l := Axis → ZMod l`: the lattice is a **cubic** 4D torus with period l = period p · denominator N in all directions, mesh a_N = 1/denominator N, and coupling **β = C.beta N p**, which depends on volume and mesh.
- `Converges` (PublicWilson.lean, end): for **every** n, every token word v : Fin n → Token, and every test function t on `separated n` (pairwise distinct points), with suitable t:
  - lim_N smear(N,p,v,t) = row p, at fixed p;
  - then lim_k row(volumeOrder k) = ∫ t·unselected v.
- This is iterated, **not joint**. Products of tokens at distinct points (words) are covered directly, so "closure under time-separated products" holds by definition of `Converges`. Closure under θ-conjugation is not: that is (E1-tok) below.

**Hypotheses.**
- (E1-tok): for every token word F, the reflected-conjugated word θF is again a word of the token family. This is part of (E1′), and its status is in the E1′ audit, §D19.
- (H_start^it): there are L₀ and p₀ such that for every p ≥ p₀ there is N₀(p) with Δ_{M,(N,p)}(⌈L₀/a_N⌉) ≤ δ_M at β = C.beta N p, for all N ≥ N₀(p).
- By D16 (cube case), for these (N,p) and since L_p ≥ L₀(a), uniformly:
  - gap(H_{N,p}) ≥ μ := ln 2/(M(M−1)L₀(a));
  - z_{L_p} ≤ q*^{L_p/(ML₀(a))}.

**D17.1 (OS vacuum-norm inequality, exact).**
- Let F be a word smeared with support in the time slab [ε, s], with 0 < ε and s < L_p/2. Let G be its transfer-matrix representative (insertions interleaved with e^{−τH}), and ψ_F := GΩ.
- Then Z_L⟨θF·F⟩_L = Tr(e^{−(L−2s)H}G*G) ≥ ⟨Ω, G*GΩ⟩ = ‖ψ_F‖², because G*G ≥ 0, the trace dominates every diagonal entry, and E₀ = 0.
- Hence ‖ψ_F‖²_{N,p} ≤ (1 + z_{L_p})·⟨θF·F⟩_{N,p}.
- θF·F is a word at pairwise distinct points (time gap ≥ 2ε). So by `Converges` and (E1-tok):

  limsup_p limsup_N ‖ψ_F‖²_{N,p} ≤ lim_p lim_N (1+z)⟨θF·F⟩_{N,p} = S^{mix}(θF·F) < ∞.

**D17.2 (clustering in the iterated limit, for all t ≥ t₀, with decay).**
- Let C_{N,p}(t) := ⟨θ(τ_tF)F⟩_{N,p} and let V_conn be the vacuum-connected function.
- Lemma 5.3(b),(c) give |Z_LC_L(t) − V(t)| ≤ z_LZ_LC_L(t) + √(z_LZ_LM_{4,L}) and |Z_L⟨F⟩_L − ⟨Ω,FΩ⟩| ≤ √(z_LZ_LM_{2,L}).
- C, M₄ and M₂ are moments of words at distinct points, so they converge iteratively and their iterated limsups are finite. Also limsup_N z_{L_p} ≤ q*^{L_p/(ML₀)} → 0 as p → ∞.
- So both differences vanish in the iterated limit.
- Lemma 5.3(d) with gap ≥ μ: V_conn(t) ≤ e^{−μ(t−t₀)}V_conn(t₀), and by D17.1, V_conn(t₀) ≤ ‖ψ_F‖². Together:

  |S^{mix}_trunc(t)| = lim_p lim_N |C^{trunc}_{N,p}(t)| ≤ e^{−μ(t−t₀)}·S^{mix}(θF·F)   for every t ≥ t₀ > 0.

**Refuter corrections D17 (confirmed 0.80), applied.**
- (a) Every lim_p means the limit along the `volumeOrder` of `Converges`. H_start^it's "p ≥ p₀" refers to the same order.
- (b) Lemma 5.3(d) is used for t ∈ a_Nℤ. For general t, absorb the sub-mesh shift into the test function of F (smeared words), or use continuity of the limit in t (`smooth`, ChallengeSpec).
- (c) μ is written with fixed L₀; L₀(a) → L₀ as a → 0 in the iterated limit. The ε of the slab support and the ε of Lemma 5.3 are different symbols: the second is ε′.

**D17.3 (what Satz 166 consumes).**
- In Satz 166 (T188 §3), (UC_m^T) enters only by **passing to the limit**: Task 1, "passes to the limit for t ≥ t₀", and Task 4, clustering of the limit.
- The iterated bound D17.2 delivers exactly the limit statement, with constant C_F = S^{mix}(θF·F)e^{μt₀}, uniform in t. So the M:144 gap ("pointwise-in-t, no decay") is closed: the decay holds for every t with one constant.
- **Not proved and not consumed:** the joint form sup_{a,L}‖ψ_F‖ < ∞ of (O1). `Converges` gives, for each p, boundedness in N only beyond an N₀(p) that is not uniform in p. This clause stays in the obligation table as stated, **OPEN**, marked "not consumed by the chain D16 → D17 → Satz 166".

**Status of (O1) after D17.**
- Trace part (O1a): BEWIESEN given H_start^it (D16).
- Vacuum-norm clause: BEWIESEN in iterated form for the full renormalised token family, given H_start^it ∧ (E1-tok). It holds for the curvature tokens too, because only `Converges` is used and no operator norm.
- Joint form: OPEN, not consumed.
- Theorem B consumes (O1) only through §5 → Theorem 6.1. So **(O1) is discharged given H_start^it ∧ (E1-tok)**.

### D18 — Dynamical input: explicit coupling accounting and an exact representation of H_start (identity BEWIESEN; strong-coupling segment EXTERN-classical; core OPEN)

**Coupling.**
- H_start must hold at β = C.beta N p, which depends on N **and** p, in the iterated form H_start^it.
- The start box is L₀(a_N) **physical**. It does not grow with p, but its coupling does, through p.
- The public Lean spec fixes the slope of β against log(1/a) only existentially. The source's own C fixes the slope at 2·b₀ (HierarchyBridge.lean:17–22; refuter D18, confirmed 0.88), but the o(log(1/a)) remainder stays free, so the physical box L₀ can drift. The β-C risk therefore remains. H_start^it at arbitrary slope is a statement about **every** β-trajectory that C may choose. If C's slope deviates from asymptotic freedom, n₀ = L₀/a is no longer the right physical box. This is the β-C risk, made explicit as a hypothesis of D16/D17.

**D18.1 (FTC identity, BEWIESEN).**
- At β = 0 the measure is Haar, so Z = 1 and Δ_M = 0. Also ∂_β log Z(b) = −⟨wilsonEnergy⟩_b = −6|b|·e_b(β), with e_b the plaquette energy density in box b. Hence

  Δ_M(n;β) = 6(Mn)⁴ ∫₀^β [e_{Mn}(β′) − e_n(β′)] dβ′.

- So H_start is an **integrated finite-size shift of the plaquette energy along the whole coupling path [0, C.beta N p]**, with prefactor (Mn)⁴ = (ML₀/a)⁴.
- The identity is group-independent (only bounded action and Haar).

**D18.2 (segment split).**
- [0, β_sc] with β_sc < 0.0556: by Satz 208 (volume-uniform strong-coupling gap, all G) together with the classical cluster expansion, |e_{Mn} − e_n| ≤ C e^{−c(β_sc)n}. Osterwalder–Seiler finite-size estimate: EXTERN, not read. Since n = L₀/a → ∞, this segment contributes ≤ 6(Mn)⁴β_scCe^{−cn} → 0 uniformly in the iterated limit.
- [β_sc, C.beta N p]: the crossover and the weak-coupling region. **OPEN.**
  - A bootstrap in β′ is ruled out: Δ > 0 genuinely, and dΔ/dβ′ has no sign, since it is a difference of convex functions.
  - Heuristically (Vermutung) the integral is dominated by β′ near β, with ξ(β′) ≈ n, and equals F(mL₀)e^{−mL₀}. That is the physical mass along the trajectory again, which is circular with the gap.

**Inventory of existing routes to the core, none closing it.**
- R1/R2 via (SF-RG) (Satz 213 architecture balance; Satz 236 R2⇒R1 with nonperturbative zero-free disc, Satz 239): OPEN/EXTERN.
- D5 (BEDINGT on Satz 231/(L′)).
- D9, D15 equivalent reformulations.
- The Q route (IR_Q, ρ_fib, BF, UV_Q, AVG_G dynamics) as an alternative to H_start: OPEN.
- PNP-001: no transferable result for this estimate (read-only, nothing adopted).
- **H_start^it remains the single nonperturbative obligation of the RP route.** It is not proved here.

### D19 — E1′ audit at commit 3456e5e and transfer of the gap to the selected theory (audit: EXTERN-checked; Satz D19 BEDINGT on the D17 hypotheses and EXTERN source correctness; (B-ch) located in the source; refuter prototype 0.60 before (B-ch) was located)

Full audit: `theory/YM-RECON-001-E1prime-audit-3456e5e-2026-12-11.md`.
- Kernel and axiom status is taken from the source's recorded logs and assessment §9.1: EXTERN, not rebuilt.
- Definitions and chains were read directly; continuity and full support were checked by me in Vacuum.lean:40–80 and Extension.lean:67.
- Assessment (Yang–Mills group, 2026-11-10), abstract: a Wightman QFT as the scaling limit of Wilson lattices for every simple compact G; **"does not prove that the infinite-volume limit is unique or that there is a mass gap."**

**E1′ clauses established by the source** (Lean, axioms {propext, Classical.choice, Quot.sound}; EXTERN logs):

| Clause | Status in the source |
|---|---|
| Continuum limit at fixed volume | BEWIESEN, but weaker: along C's own sequences; tokens are **not** tied to curvature polynomials in the public spec (ChallengeSpec.lean:12–22) |
| Infinite-volume limit | BEWIESEN subsequentially (∀ volume order ∃ refinement); uniqueness absent |
| Continuum limit measure | absent |
| Reflection positivity | BEWIESEN internally (Euclid/Words.lean:122–148), not in the public target |
| Conjugation/adjoint | BEWIESEN at continuum level (PublicTheory.lean:136); **lattice-level token closure under conjugation is absent from the public spec** → (E1-tok) OPEN |
| Totality/cyclicity | BEWIESEN (FieldCore.total, cyclicVacuum) |
| Phase decomposition | BEWIESEN (Mixture.lean:65–117; public `mixture`) |
| Unique vacuum in **every** phase | BEWIESEN (`every`, EveryPhase/Vacuum.lean:146; `all_plant` l.115; `boundary_zero_energy` l.158), via extends_decay (heat decay only **M/s², polynomial**) |
| OS→Wightman (W0–W3) | BEWIESEN for the selected phase (PublicTheory.lean:255–318) |
| Mixed = selected | **not shown**; the selected w is an arbitrary point with the a.e. properties (Trace/Revel.lean:124) |
| Mass gap | **absent** (Damping.lean:8–9: no gap assumed) |

Source facts used below: continuity i ↦ W_i(n,v,g) of the phase correlations (`depends`, Extension.lean:67); μ IsOpenPosMeasure (full support, `univ_of_closed`, Vacuum.lean:40); Converges links the lattice moments to the **mixture** (`unselected`).

**Satz D19 (phase collapse and gap for the selected theory).**
- Assume:
  - H_start^it and (E1-tok), so that D17.2 holds;
  - compactness of the character space X: provided by the source as the field `[compact : CompactSpace X]` (Phase/Mixture.lean:70) of the constructed structure.
- Then:
  - (i) **for every character i ∈ X, the phase Schwinger functions equal those of the mixture; in particular the selected phase w equals the mixture;**
  - (ii) the OS Hamiltonian of the selected theory satisfies spec(H) ⊆ {0} ∪ [μ, ∞), with μ = ln 2/(M(M−1)L₀) from D16;
  - (iii) the Wightman theory of the source (W0–W3, Poincaré covariant) has **mass gap ≥ μ**.

*Proof.*
- (i) Let F be a positive-time word, and set A_i := ⟨F⟩_i and S^mix = ∫S_i dμ.
  - By `every`/`cluster_zero`, S_i(θF·τ_tF) → |A_i|² for each i.
  - The phase correlations are continuous on compact X, hence bounded, so dominated convergence gives S^mix(θF·τ_tF) → ∫|A_i|²dμ.
  - D17.2 (mixture clustering) gives the limit |∫A_i dμ|².
  - So Var_μ(A) = 0, and A_i is constant μ-a.e.
  - {i : A_i = c} is closed (continuity, `depends`) and has full measure; by full support (`univ_of_closed`) it is all of X.
  - Applying this to all words, all test functions (n-point functions as one-point values of words) and their conjugates gives the claim.
- (ii) By (i) and Converges, the selected theory's Schwinger functions are the iterated limits of the torus moments. D17.2 gives |⟨ψ_F,e^{−tH}ψ_F⟩_conn| ≤ C_Fe^{−μt} for all t ≥ t₀.
  - The spectral measure of ψ_F − ⟨Ω,ψ_F⟩Ω therefore lies in [μ, ∞).
  - Totality (FieldCore.total) of the positive-time words gives the claim on Ω⊥.
- (iii) The OS reconstruction is unique up to unitary equivalence. P⁰ ≥ μ on Ω⊥. Lorentz covariance (W2) moves every one-particle mass m′ < μ to rest, where P⁰ = m′ < μ, a contradiction. ∎

**Refuter corrections D19 (prototype 0.60), applied.**
1. Citations corrected:
   - `cluster_zero` is a Wightman-side statement (P₀x = ⟨Ω,x⟩Ω).
   - Per-phase Euclidean clustering comes from `every` (chamber UniqueHeat) together with the spectral theorem, or from `heat` (Extension.lean:59–63).
   - The continuity needed is the public `characterContinuity` (ChallengeSpec.lean, structure field), pointwise on `separated n`. `depends` refers to Wightman functions.
   - `mixture` and `fullSupport` are also public fields.
2. Dominated convergence: the majorant is |S_i(θF·τ_tF)| ≤ S_i(θF·F) (Cauchy–Schwarz in phase i's OS space), uniform in t. It is integrable, with ∫ = S^mix(θF·F) by `mixture`.
3. **Bridge (B-ch)**, OPEN at the time of the refuter, resolved below: the chamber-i semigroup matrix elements on positive-time word vectors equal `correlation (some i)`(θF·τ_tF). Without (B-ch), D19(i) is not established.
   - For the selected phase, `root` (ChallengeSpec) ties the Wightman continuation to `correlation (some selected)`. The per-character link is not referenced.
   - Probe executed (2026-12-11):
     - `Almanac.chambers i : Chamber (F.α.ensemble i) timeAxis` (EveryPhase/Pack.lean:117ff.) builds the chamber of character i from the table `ensemble i`, with GNS inner products of words (`Z.GNS.by_bud`, Pack.lean:99).
     - The Almanac field `at_words` (Extension.lean) gives ∫(ensemble i).expect v dμ = S.expect v for distinct words.
     - So (B-ch) holds **internally**, at the level of `ensemble i`, plausibly by construction.
     - **Resolved (2026-12-11, in the source; EXTERN kernel logs):**
       - The public `correlation s v x := S.useAt (spectator F s) x v` (HierarchyBridge.lean:37).
       - `spectator (some i) = U.α.ensemble i` and `spectator none = S` (OPE/Eye/Views.lean:26). So `correlation none` is the target of `wilsonLimit`/`Converges` (HierarchyBridge.lean:43–54).
       - `useAt T x (classTokens∘v) = T.read x v` on distinct points (`at_project`, Euclid/Lift.lean:72). Its hypotheses come from `Certificate.states i : (ensemble i).Hierarchy` (laws : Basic ⇒ Symmetric; Words.lean:141) and `Certificate.retains i : null = S.null` (⇒ `respects`, Lift.lean:20; Phase/Mixture.lean:141).
       - The chamber side: `Chamber.GNS : Schwinger (ensemble i)` = Gram of `gram a x y = expect(reflect x ++ y)` (OS/Schwinger.lean:80, Euclid/Words.lean:119), and `flow.E t (plant v) = plant (travel v t)` (`atBirth`, OS/Dynamics.lean).
       - Hence ⟨plant F, E_t plant F⟩_{chamber i} = (ensemble i).expect(reflect F ++ travel F t) = correlation (some i)(θF·τ_tF).
       - **(B-ch) holds in the source** (refuter confirmed 0.80). `at_project` needs distinct points: F is supported at strictly positive times, so θF·τ_tF lies in `conf`.
4. Label: BEDINGT. Remark: (i) together with the bijectivity of `onto` forces X to be a single point, which is a consistency check.

**Meaning.**
- The phase/selection problem of T188 §3a (counterexample to (E1) alone) is **resolved by D17 + D19, given H_start^it and (E1-tok)**; (B-ch) holds in the source: mixture clustering together with source continuity and full support forces collapse.
- This is not a reproof of the source; it uses only `every`, `depends`, `univ_of_closed` and `Converges`.
- **Still OPEN or EXTERN** (not removed):
  - ~~(B-ch)~~: located in the source (see point 3);
  - (E1-tok);
  - (Tok-YM): the tokens of C are the renormalised curvature/gauge fields. The public spec leaves insertions abstract, and the assessment §9 mentions the reviewers' stronger target, not in the repo. **Without (Tok-YM) the gap is proved for the source's Wightman theory, whose identification with Yang–Mills is the source's EXTERN claim.**
  - Uniqueness of the infinite-volume limit: not needed, since every limit point carries the statement;
  - H_start^it.

### D20 — RP/TM for every compact G: the Wilson transfer matrix is ≥ 0 and trace class at every period, odd periods included (BEWIESEN, self-contained; removes the EXTERN dependency on Lüscher 1977 from D7/D14/D16)

**Setting.**
- G is compact with normalised Haar measure, π: G → U(n+1) is the representation of the source (`g.image`), and χ(U) := tr π(U).
- The Wilson weight per plaquette is w(U) = e^{−β(1 − Re χ(U)/(n+1))}, as in the source's `wilsonEnergy`.

**Lemma D20.1.** w = Σ_ρ c_ρχ_ρ with c_ρ ≥ 0 (ρ irreducible) and Σ_ρ c_ρd_ρ = w(e) < ∞.
- *Proof.* (Re χ)^k = 2^{−k}(χ + χ̄)^k is the character of ⊕ π^{⊗a} ⊗ π̄^{⊗b}, a nonnegative integer combination of irreducible characters.
- e^{βRe χ/(n+1)} = Σ_k (β/(n+1))^k(Re χ)^k/k! converges absolutely and uniformly. Multiply by e^{−β} > 0.
- Evaluating at e: Σ c_ρd_ρ = w(e). ∎

**Lemma D20.2.** The convolution operator (K_wψ)(U) = ∫ w(UV⁻¹)ψ(V)dV on L²(G) is ≥ 0 and trace class.
- *Proof.* By Peter–Weyl, K_w acts on the ρ-isotypic block with eigenvalue c_ρ/d_ρ ≥ 0 and multiplicity d_ρ². So K_w ≥ 0 and Tr K_w = Σ c_ρd_ρ = w(e) < ∞. ∎

**Satz D20.**
- For every direction i and every cross-section b_{−i}, take temporal gauge in direction i on all but one slice. The integral over the remaining i-links of that slice is the gauge projection P (onto gauge-invariant functions, commuting with everything below). Then

  Z(b) = Tr_{L²(G^{links(b_{−i})})}(P·T₀)^{n_i}, with T₀ := M^{1/2}(⊗_{links ℓ ⊥ i} K_w)M^{1/2}.

- Here M is multiplication by Π_{plaquettes in the slice} w > 0, split half and half between neighbouring slices. The time-like plaquettes become w(U_ℓ(t+1)U_ℓ(t)⁻¹), which is the convolution kernel of K_w per spatial link.
- ⊗K_w is ≥ 0 and trace class (D20.2, finite tensor product), and M^{1/2} is bounded and positive. So T₀ ≥ 0 and trace class, and T := PT₀P = PT₀ ≥ 0, trace class, **for every n_i ∈ ℕ**.
- The cross-section is the same in all four directions and the lattice is periodic, so the statement holds in every direction. ∎

**Refuter corrections D20 (confirmed 0.82), applied.**
- **β ≥ 0** is a hypothesis: it is needed for c_ρ ≥ 0. In the source it holds through `Conv.band` (RG/History.lean:218, β ∈ [hatBeta/2, 2·hatBeta]) under `Selected`.
- For a positive trace-class operator with continuous kernel, the trace equals the integral of the diagonal. This makes Z = Tr(PT₀)^n literally the Wilson integral.

**Consequence.**
- The hypothesis "RP/TM (T ≥ 0 trace class at every period)" in D7 (Satz 219_M/220_M), D9, D14, D16 and D17 is **BEWIESEN for every compact G with the source's Wilson action**.
- The refuters' residual "T > 0 at odd periods (Lüscher 1977, not read)" is settled. This agrees with Lüscher 1977 and Osterwalder–Seiler 1978, which were not read (no ZITAT status).
- Only ≥ 0 is used. Strict positivity is not needed (D14 L4 needs x_i ∈ [0,1]).

### D21 — Joint (O1): what can be proved, and the precise obstruction (fixed-N part BEWIESEN; non-derivability from the source interface BEWIESEN; joint form OPEN)

**D21.1 (every fixed mesh, uniformly in volume).**
- ~~`Makes.priced`/`supBounds` gives a sup bound uniform in p~~ is wrong. Per the refuter, `supBounds` (RG/Masks.lean:164) bounds only derivatives on `Healthy` configurations.
- Correct derivation (refuter D21.1, prototype 0.75):
  - O = a_N^{−d}·Σ_i threshold_N^{−g_i}(terminal⁻¹v)_i·places(e_i) (Source/Insertion.lean `initial`/`cylinder`).
  - places(e_i) is a polynomial on a fixed stencil, independent of p and continuous on the compact space (Source/Local.lean `continuous_evaluate`).
  - coeffSize(terminal⁻¹v) ≤ Π_{m=ref+1}^{N} columns(m)·coeffSize(v), by `Based.back` + `reads` + `bare_coord`, which is independent of p.
  - So |C.insertion N p v x U| ≤ c_N(v) uniformly in p, **at least** for N ≥ C.ref d.
- Hence |⟨θF·F⟩_{N,p}| ≤ ‖t‖_{L¹-Riemann}·c_N(v)², and with D17.1, ‖ψ_F‖²_{N,p} ≤ (1+z)·that.
- So sup_p ‖ψ_F‖_{N,p} ≤ K_N(F) < ∞ holds **at least for N ≥ N_ref(F) := max_d C.ref d** over the token degrees occurring in F.
- D17.1 is used **one-sidedly**: ‖ψ_F‖² ≤ (1+z)⟨θF·F⟩. The reverse bound would need ‖G‖_op and is not claimed.
- Therefore joint (O1) ⟸ (J) ∧ (J₀), a sufficient condition (the converse is not claimed):
  - (J): ∃N* with sup_{N≥N*, p}⟨θF·F⟩_{N,p} < ∞ (fine meshes, uniformly in volume);
  - (J₀): sup_p‖ψ_F‖_{N,p} < ∞ for the finitely many N < N_ref (coarse meshes before the reference scale, where `priced` gives nothing).

**D21.2 (not implied by `Ordered`/`Converges`; refuter: confirmed in this narrower scope, 0.85).**
- The source exports only `Ordered` (Extraction/Limits.lean:32): f.limits = lim_N at fixed p, then lim along the volume order.
- The double sequence a_{N,p} = p·1[N < p] + r satisfies these iterated limits (for each p it is eventually r; the rows are constant r), yet sup_{N,p} a_{N,p} = ∞.
- So (J), and with it joint (O1), **is not implied by `Converges`/`Ordered` alone**.
- Whether the rest of the source interface (`Makes`, `Selected`/`Conv`, `remBound`) implies it is **not decided**; no model of the whole interface has been given. The next probe would be the volume uniformity of `remBound`/`Conv` in p.
- Since D17.3 shows the chain to Satz 166 does not consume the joint form, joint (O1) stays **OPEN, not consumed, and precisely localised at (J) ∧ (J₀)**.

### D22 — (E1-tok) and (Tok-YM) resolved against the source (E1-tok BEWIESEN after repair; Tok-YM-labels BEWIESEN; Tok-YM BEDINGT/EXTERN; refuter 0.70/research before repair)

Audit: `theory/YM-RECON-001-token-audit-3456e5e-2026-12-11.md`. Everything holds under `C.Makes`, which the source instantiates in the proof of `jointExistence` (MergeProof/Summit.lean:32 `xanadu`; EXTERN kernel logs), and for N ≥ C.ref d.

**(E1-tok).**
- Source lemmas:
  - `Family.reality`: O(star x) = star(O x) (Source/Construction.lean:74);
  - `Family.oriented`: numeric(move s∘v)(affine s t∘x) = numeric v x (Extraction/LatticeFamily.lean:74);
  - `Family.real_eval`: numeric(conjugate∘v) x = star(numeric v x) (LatticeFamily.lean:93);
  - `token_adjoint`: move(mirror a)∘conjugate = reflectedToken a, by rfl (Euclid/Register.lean:95).
- Combined, by hand, not compiled:

  numeric(reflectedToken a∘v)(affine(mirror a) t∘x) = numeric(move(mirror a)∘(conjugate∘v))(affine(mirror a) t∘x) = numeric(conjugate∘v)(x) = star(numeric v x).

- **Transfer-matrix derivation (repair of refuter D22, prototype 0.70).**
  - Choose a **site plane** at time 0 for the reflection: θ: τ ↦ −τ, with temporal links U_{x,0}(τ) ↦ U_{x,0}(−τ−1)⁻¹. The link-plane case is not needed because D17 needs only one plane.
  - Let F be a word whose insertion stencils (radius r, temporal links included) lie in the times [ε, s] with ε ≥ (r+1)a. This eventually holds in the iterated limit for fixed physical ε.
  - In temporal gauge (D20), F defines the operator G_F from L²(slice s) to L²(slice ε): the kernel is the integral over the interior slices of F × the transfer kernels. Set G := G_F·T^{ε/a}.
  - The reflected-conjugate word has insertion functions conj(F∘θ). Pointwise in U this follows from `reality` (Construction.lean:74) and `rotated` (:88), whose scalar form is the 3-line composition above.
  - The transfer kernels are real and symmetric: w is real and w(g⁻¹) = w(g) because Re tr is inverse-invariant, and M > 0 is a real multiplication. So the kernel of the reflected slab is the transpose, and with complex conjugation of F it gives G_{θ̄F} = G*.
  - Hence Z⟨θ̄F·F⟩ = Tr(T^{(L−2s)/a}G*G) exactly, which is D17.1. ∎
  - Residual EXTERN: the pointwise reading of `rotated` as stated, not compiled.
- D17.1 (⟨θF·F⟩ = Z⁻¹Tr(T^{L−2s}G*G)) therefore holds with D20's T ≥ 0 for all N ≥ N_ref. Lattice RP is not needed from the source, because D20 provides it.
- In the iterated limit only N ≥ N₀ matters. **(E1-tok): BEWIESEN** (source lemmas + 3-line composition + D20 + the transfer-matrix derivation above; source lemmas EXTERN-kernel).

**(Tok-YM).**
- Source content: Label G d = complex polynomials, invariant under global Ad, in the Taylor coefficients of A in **radial (Fock–Schwinger) gauge** x^μA_μ = 0, with weighted dimension ≤ d (Labels/Polynomial.lean:51–112, Labels/Jet.lean:18–39). Tokens span Label G d by definition: Frames is a real basis and Coeff ≅ Label (Labels/Basis.lean:50–57, Reference.lean:17–20).
- **Lemma D22.1 (classical, proved here).** In radial gauge, A_μ(x) = ∫₀¹ t x^ν F_{νμ}(tx) dt.
  - Along rays x·∂ = x·D, since x·A = 0. So F(tx) = Σ_k (t^k/k!) (x·D)^k F(0), and

    A_μ(x) = Σ_k x^ν x^{α₁}⋯x^{α_k} D_{α₁}⋯D_{α_k}F_{νμ}(0)/(k!(k+2)).

  - The radial jets of A therefore correspond linearly and bijectively to the symmetrised jets (x·D)^kF(0), with matching weights (dimension of D^kF = k+2).
  - The residual gauge freedom of radial gauge is exactly global Ad at the origin.
  - *Proof.* x^μA_μ = 0 gives ∂_t(tA_μ(tx)) = t x^νF_{νμ}(tx). Integrate. ∎
- **Completion of the bijection and residual gauge (repair of refuter D22, research).**
  - (a) A ↦ (D^kF(0))_k: by the formula, the degree-(k+1) radial Taylor coefficient of A is a linear function of the symmetrised tensor x^νx^{α₁}⋯x^{α_k}(D^kF)_{νμ}(0).
  - (b) Conversely, F = dA + [A,A] and D = ∂ + [A,·]. So every D^kF(0) is a polynomial in the Taylor coefficients of A up to order k+1.
  - Hence the **polynomial algebras** generated by the radial jets of A and by the jets of D^kF(0) coincide on radial-gauge jet space.
  - (c) Residual gauge: if g preserves x·A = 0, then x·∂g = 0 along rays, so g is constant along every ray. Continuity at 0 makes g constant, i.e. global.
  - (d) An Ad-invariant polynomial in D^kF(0) is gauge invariant, because D^kF transforms by Ad. A gauge-invariant local polynomial, evaluated in radial gauge, is Ad-invariant. ∎
- So Ad-invariant polynomials in radial jets = gauge-invariant local polynomials in D^kF(0), modulo Bianchi. There is no quotient by the equations of motion, so the family is larger, not smaller.
- tr F_{μν}F^{μν} ∈ Label G 4: degree 2, weight 2 + 2 = 4.
- **(Tok-YM-labels): BEWIESEN.** The **label space** consists exactly of the local gauge-invariant curvature polynomials, graded by dimension.
- **(Tok-YM): BEDINGT/EXTERN.** That the lattice tokens are the renormalised versions of these fields rests on `Sound.projects` and `Makes.calibrated`, which are source hypotheses instantiated by `xanadu` (EXTERN). Refuter: overclaim corrected.
- **Remaining EXTERN, not open:** the renormalisation (`Makes.calibrated`, `Based`, `projects`) is a hypothesis of the source's construction, instantiated by `xanadu`, so it is source-correctness EXTERN. `normalized` reads out v only at the reference scale, as its docstring says.
- The completeness statement in the spec (`covers`/`represents`) concerns the solver's own carrier. D22.1 supplies the missing mathematical identification with curvature fields.

Open links (refuter correction: not "three"):
1. **(T*_M), equivalently (Gap-L₀) ∧ (N-s′), equivalently (D15, up to C_M) the scalar (F_M): excess free energy E_a(L₀/a) ≤ δ_M/M⁴, uniformly in a (contains f_∞; no gain in traction).**
   - This is the nonperturbative core: a finite-volume gap at L₀ ≳ ξ together with UV trace control.
   - No result, certificate or EXTERN source in the corpus or in the four external texts proves it.
   - Strong-coupling results (Satz 208) are not on the continuum trajectory. The perturbative results (D1′, D2) cover only L₀ ≪ ξ, where (T*) fails by D9.
   - R1/R2 (via (SF-RG), §5 items 1, 3, 5) remain the designated route from the UV to (T*). Every link of that route is OFFEN or EXTERN.
2. **(UC_m^T)** for Thm 6.1. By D10/D11 the RP route supplies it along L_k = M^kL₀. (E1) quantifies only over subsequences of its own existential periods (D12, corrected), so the transfer to C.period required link 6; by D14 it is available at every period given (T*_M).
3. **O1 norm clause** sup_{a,L}‖ψ_F‖_Ω < ∞. **Update D17:** the iterated form is BEWIESEN given H_start^it ∧ (E1-tok) for the whole token family including curvature tokens, and it is all Satz 166 consumes. The joint form stays OPEN, not consumed. Earlier text: Automatic for bounded slab observables (D11/D11′). That family is not the (O1) family, so the clause is **unchanged OPEN for curvature tokens** (M:186). For curvature tokens it is CONDITIONAL (M:194, T207 Satz 240). The alternative (M-sep) + closure of the token family is EXTERN. The pointwise-in-t link to Satz 166 is OPEN (M:144).
4. **(β-C)**: uniformity in a along the existential family C of (E1). Bookkeeping: it sits inside link 1 ((T*_M) along C, with β = β(N,p) and an arbitrary slope). The risk remains (D12 corrected).
5. **(E1′)**: audited against 3456e5e (D19). In the source: phase decomposition, unique vacuum in every phase, OS→Wightman, totality and conjugation (continuum) are BEWIESEN (EXTERN logs). The gap is absent. Mixed = selected follows (D19, BEDINGT) given H_start^it ∧ (E1-tok); (B-ch) holds in the source; X is compact by the source (Mixture.lean:70). (E1-tok) BEWIESEN (D22); (Tok-YM-labels) BEWIESEN (D22.1); (Tok-YM) BEDINGT/EXTERN on the source's renormalisation hypotheses. Earlier text: EXTERN, not rebuilt. It contains the continuum limit, the existence of the limit measure and OS/Wightman reconstruction.
6. ~~**Non-M-adic volumes**: interpolation OFFEN.~~ **Closed analytically (D14/D16)**: H_start ⇒ gap(H_{a,L}) ≥ μ = log(1/q)/(ML₀) ≥ ln2/(M(M−1)L₀) on every cubic torus L ≥ L₀, and gap ≥ μ − log⁺(6A_cC_M)/L_min on rectangular tori. (D13 superseded.)

**Not removed, still required on the Q-route:** IR_Q, ρ_fib, BF, UV_Q, AVG_G-dynamics. These are alternatives to (T*), not additional premises of the RP route.

THEOREM A: NOT ESTABLISHED. All justified derivations from the existing corpus have been executed. The obstruction is (T*_M).

---

### D23 — Casimir split of the start excess; H_start^it ⟹ finite-volume gap + electric-flux confinement at L₀ (D23.1/D23.2 BEWIESEN, refuter confirmed 0.82; D23.3 BEDINGT on D15(⇒)/D7 with EMPIRISCH constants, a sharpening of D14 (L4)/D16.5; D23.5 EXTERN)

**Provenance.**
- Prove2Me environment, local only (no API, no upload).
- Cross-reference corpus: 4Y-M (anaxia-research, MIT), "Proof of the Yang–Mills Gap from a Finite-Volume Bound", local copy at `scratchpad/4ym`, 86 modules, axioms.txt: 2499 theorems on the standard axioms.
- Read (ZITAT of Lean statements):
  - `RefinementCompare.comparison_insufficient`, `refine_of_small`, `small_forces_gap`;
  - `OrbitLimits.bounded_orbit`;
  - the `ClosureConjecture` header (R.3 open across the crossover; R.11 `z2_no_closure`).
- Their paper-level claims ((P) ⟹ gap, FixedBox, TwistedBox) are EXTERN and not verified here.
- Their open input (P)/(A)/Conjecture R.3 is structurally our H_start^it. D23 makes the relation exact.

**D23.1 (BEWIESEN).** On the cubic torus n⁴, let λ₀ ≥ λ₁ ≥ … be the eigenvalues of the spatial-n³ transfer matrix T_n (D20: T_n ≥ 0, trace class; w > 0 pointwise ⟹ positivity improving for every β ≥ 0). Then

E(n) = X(n) + C(n),  X(n) = log Σ_i (λ_i/λ₀)ⁿ ≥ 0,  C(n) = n·(log λ₀(n) − n³ f_∞) ≥ 0.

Proof:
1. B(n) = log Tr T_nⁿ = n log λ₀ + X(n). This gives the identity.
2. Per-axis trace step: Tr A^{km} ≤ (Tr A^m)^k for A ≥ 0 (Schatten ‖·‖_k ≤ ‖·‖₁; finite core `pow_sum_le`).
   - Apply it along the axis-i transfer matrix (D20 with axis i as time; the Wilson action is axis-symmetric) for i = 1, 2, 3.
   - Result: B(jn,jn,jn,jn) ≤ j³ B(n,n,n,jn).
3. Hence B(n,n,n,jn)/(jn·n³) ≥ f(jn) ≥ f_∞ (E ≥ 0, D14).
4. j → ∞: λ₀^T ≤ Tr T^T ≤ λ₀^{T−1} Tr T, so (1/T) log Tr T_n^T → log λ₀(n). Hence log λ₀(n) ≥ n³f_∞, i.e. C ≥ 0. ∎

(Refuter: steps 2–3 can be shortened. D16.1 gives f_∞ = inf_b f(b), applied to the box (n,n,n,T).)

Lean finite core: `formal/YM001/CasimirSplit.lean` (`pow_sum_le`, `excess_ge_pressure`, `start_forces_flux`); `#print axioms` gives only propext, Classical.choice, Quot.sound.

**D23.2 (BEWIESEN; Z(G) ≠ 1).**
- Setup:
  - For z ∈ Z(G) and a spatial axis i, Ω_i(z) multiplies every i-link crossing a fixed plane x_i = c by z.
  - Ω_i(z) commutes with gauge transformations and with T_n: every plaquette crossing the plane contains such links twice, with opposite orientation, so z·z⁻¹ = 1; the temporal kernel Tr(U V⁻¹) is likewise invariant.
  - Electric-flux sectors are the joint eigenspaces H_e, e ∈ Ẑ(G)³.
  - Each H_e ≠ 0: for a winding Wilson line W_i in a representation with central character e_i, Ω_i(z) W_i = e_i(z) W_i.
  - λ_e ≥ 0 is the top eigenvalue of T_n|H_e. If λ_e = 0, then ε_e = ∞ and the bound holds trivially. Strict positivity is not needed: D20 gives only c_ρ ≥ 0.
  - Perron–Frobenius: the vacuum lies in H_0. The kernel is > 0 pointwise (w > 0, so PT₀P is positivity improving), the top eigenfunction is > 0, Ω ψ₀ = cψ₀ with c > 0 and |c| = 1, hence c = 1.
- Statement: with ε_e = log(λ₀/λ_e) (electric-flux energy, lattice units) and S = {top of H_e : e ≠ 0}, D23.1 and `start_forces_flux` give

E(n) ≤ η  ⟹  Σ_{e ∈ Ẑ³∖0} e^{−n ε_e(n)} ≤ e^η − 1,  in particular n·ε_e(n) ≥ log 1/(e^η − 1) for every e ≠ 0.

**D23.3 Consequences (BEDINGT on D15(⇒) ⇐ D7; numerical η_M EMPIRISCH, since δ_M and K_M are f64).** Let η_M = C_M δ_M/M⁴ (D15). Then H_start^it implies, uniformly along β = C.beta N p, at n₀ = ⌈L₀/a⌉. The physical box is L₀(a) = a·n₀ ∈ [L₀, L₀+a], and the bounds below are non-trivial only for η_M < log 2:
- (i) X(n₀) ≤ η_M, i.e. the (P)-type pressure bound of 4Y-M at physical size L₀. In particular L₀·Δ_{L₀} ≥ log 1/(e^{η_M} − 1): a uniform finite-volume gap.
- (ii) For Z(G) ≠ 1, electric-flux confinement at L₀: L₀·E_e(L₀) ≥ log 1/(e^{η_M} − 1) for all e ≠ 0.

This necessity was already contained in D14 (L4)/D16.5 (z_{n₀} ≤ e^{2E} − 1, whose sum includes all flux tops). D23 sharpens e^{2η} to e^{η} and identifies the 't Hooft flux sectors explicitly (refuter correction 4). The converse fails at the level of the split: (P) alone does not control C.

**D23.4 Controls.**
- Free scalar, `solver/ym_casimir_check`, m ∈ {1, 0.5, 0.2}, n = 2..40: C ≥ 0 and 0 ≤ X ≤ E at every resolved point, ALL_OK.
  - Points with |E| < 1e-12·n⁴ are marked unresolved (f64 floor), not counted as passes (refuter correction 6).
  - The scalar has no centre, so D23.2 has no numerical control.
  - Empirically C/X ≈ 3.0 (EMPIRISCH, hypercubic heuristic E ≈ 4X). This is not used.
- Maxwell, compact U(1), Coulomb phase (heuristic, EXTERN-classical; U(1) is outside the simple-𝔤 scope; the photon tower alone already violates small X): the flux labels are ℤ³ and nε_e ≈ g²|e|²/2, bounded in L. So Σ_e e^{−nε_e} ~ (2π/g²)^{3/2} ≫ 1, and D23.2 forbids H_start^it at every L₀. ✓ Correct: no gap.
- G₂ (Z = 1): D23.2 is vacuous, and D23.1(i) still requires a finite-volume gap. ✓ It does not wrongly exclude a confining theory without a centre.
- SU(N) strong coupling (heuristic): nε_e ≈ σ_lat n², so the condition is satisfied. ✓

**D23.5 Imported obstructions (EXTERN; Lean statements read).** Any proof of H_start^it must avoid the following:
- (a) A fixed lattice start. 4Y-M FixedBox (paper) together with `bounded_orbit`: at fixed n the pressure tends to log 2 (SU(2)) as β → ∞, so boundedly many rungs cost a rise ≥ 0.6931. Consistent with D23.2, since the flux sectors degenerate at fixed n (TwistedBox). So n₀ must scale like L₀/a, as in our formulation.
- (b) Same-physics comparison plus monotonicity in the box size (`comparison_insufficient`, Lean). This is the exact analogue of our D15 non-traction.
- (c) Abelian/centre-blind telescoping. Z₂: refinement budgets < 2.07 cannot telescope (R.11). D23.2 explains why: the flux sum must be small, and that fails in the deconfined and Coulomb phases.
- (d) Arguments that are also valid in the free field. Free gluons violate (P) (FreePressure, Lean), and by D23.1 also H_start^it.

**Status of the obligation.**
- H_start^it remains OFFEN. It is not weakened, not closed, and not replaced.
- Already contained in D14 (L4)/D16.5: H_start^it implies a finite-volume gap and the flux bound at L₀(a). D23 sharpens the constant (e^{η} instead of e^{2η}) and names the flux sectors explicitly.
- No method that is valid for the free field, for Maxwell, at fixed lattice size, or centre-blind can deliver it (D23.4/D23.5).
- Provenance: D23.1 Casimir sign for RP periodic systems is known in physics (periodic boson Casimir energy < 0), unsearched as a theorem; the flux-sector argument is 't Hooft 1979 (EXTERN-classical); no prior art found in the 4Y-M corpus; literature unsearched. Candidates to check: Borgs–Seiler 1983 and Tomboulis–Yaffe 1985 (CMP 100, 313), and RP subadditivity for C ≥ 0.
- Lean scope: `CasimirSplit.lean` covers only the finite-sum algebra, with C ≥ 0 as a hypothesis. D20 positivity, PF, centre commutation and the infinite-dimensional trace passage are paper proofs.

### D24 — Twist form of D23.2: H_start^it forces every temporal 't Hooft twist ratio to be close to 1 (BEWIESEN given D20 and PF; Lean finite core; Fourier reformulation of the flux part, constants as in D23.3)

- **Exact identities (lattice).** Let Ω(k), k ∈ Z(G)³, be the centre transformations of D23.2.
  - Z_k := Tr(Ω(k) T_nⁿ) is the partition function with temporal twist n_{0i} = k_i ('t Hooft 1979; EXTERN-classical, exact on the lattice).
  - Fourier on Z(G)³: Z_{e=0} = |Z(G)|⁻³ Σ_k Z_k.
  - |Z_k| ≤ Z: T ≥ 0 and Ω unitary commute, so they diagonalise jointly.
- **Step.** PF on the gauge-invariant subspace (PKP is positivity improving) puts the vacuum in e = 0, so λ₀ⁿ ≤ Z_{e=0}. Hence

X(n) ≥ log(Z/Z_{e=0}) = −log avg_k r_k,  r_k = Z_k/Z.

- **Consequence (Lean `formal/YM001/TwistAverage.lean`: `avg_of_pressure`, `each_defect_small`; standard axioms).** E(n₀) ≤ η_M implies avg Re r_k ≥ e^{−η_M}. Hence, for every k,

1 − Re r_k ≤ |Z(G)|³(1 − e^{−η_M}),

i.e. temporal vortex free energies F_k(L₀) ≲ |Z(G)|³η_M, uniformly in a.
- **Reading.**
  - H_start^it contains the 't Hooft/Tomboulis–Yaffe confinement criterion (vortex free energy → 0) at physical size L₀.
  - The converse route (vortex free energy small ⟹ confinement) is the Tomboulis programme: claimed for all couplings in 2007 and not accepted (EXTERN, OPEN).
  - D24 does not give the e = 0 glueball part of X or the Casimir part C.
- **Status.** Necessity only. H_start^it remains OFFEN.
- **Provenance (2026-12-11, primary source read).**
  - The Fourier identity Z_e = Σ_k e^{−2πi e·k/N} Z_k / Σ_k Z_k and Z_e = ⟨P(x)P†(x+Le)⟩ in the twist-averaged ensemble are ZITAT: de Forcrand–von Smekal, hep-lat/0107018, eqs. (5), (10), (16). They go back to 't Hooft, NPB 153 (1979) 141 (not read, EXTERN).
  - The same paper gives Monte Carlo evidence that Z_k → 1 and Z_e(e≠0) → 0 exponentially in L for T < T_c (SU(2), N_t = 4) (EXTERN, EMPIRISCH; finite temperature, not our setting).
  - Borgs–Seiler, CMP 91 (1983) 329: abstract only (inequalities between the Wilson, Polyakov and 't Hooft string tensions); full text not accessible (Project Euclid blocks automated access). EXTERN.
  - Tomboulis–Yaffe, CMP 100 (1985) 313: abstract only. EXTERN.
  - C ≥ 0 (D23.1): related prior art is Bachas, quant-ph/0611082 (RP ⟹ attractive Casimir force between mirror pairs), together with chessboard estimates on periodic tori (Friedli–Velenik ch. 10; Biskup review). These were found by search and not read in detail (EXTERN). The torus form here is a direct RP consequence; no claim of novelty.
  - Consequence: the identity in D24 is **known**. Our only addition is the coupling X ≥ −log avg r_k ⟸ E (D23.1), a direct combination with no new depth.

### D25 — Owner anchor (decoupled anisotropic model) verified; mixed-plaquette control analysed against Shen/Misumi/Meurice/PNP (D25.1–D25.2 BEWIESEN; D25.3 EXTERN window; D25.4 no-go BEDINGT; H_start^it OFFEN)

**Sources read (2026-12-11; ZITAT for the passages read).**
- Shen, arXiv:2611.39042, Thm 1.1/1.2 and §§2–5:
  - n = 4: β₁₂, β₃₄ arbitrary and N²β_r ≤ b*(4) for the four mixed orientations ⟹ |Cov(W_p, W_p′)| ≤ C N² e^{−(½ log 2) d(p,p′)}, uniformly in Λ and in β₁₂, β₃₄.
  - Mechanism: replica switching. A mark on a mixed plaquette has probability H_r/(1+H_r) ≤ 1 − e^{−4N²β_r}. Exact Haar elimination along a dual spanning tree in each paired layer (eq. 3.2). Replica exchange on the box component of p makes the covariance integrand vanish on p ↮ p′.
  - Remark 4 (author): "does not seem to apply to the case that all β_p are large".
  - Constants (§5): D₄ = 2(16·6)²(3⁴·6)² = 4.354·10⁹, q* = 1/(2D₄) = 1.148·10⁻¹⁰, b*(4) = −¼ log(1 − q*) = 2.87·10⁻¹¹.
  - Normalisation: Shen's weight is exp(Nβ_S Re Tr Q), Wilson's is exp((β/2) Tr U) for SU(2); hence β = 4β_S, and Shen's window is β_mixed ≤ b*(4) = 2.87·10⁻¹¹ in Wilson units.
- Misumi, arXiv:2612.00849, §§IV–V:
  - Setting: R² × T² with 't Hooft flux, fixed N compact sites, g₀ → 0; "not a continuum limit at fixed physical L" (§II C).
  - Global action bound (Lemma 1/2): |q_e|² ≤ cN⁴(S_e + S_x + S_x′), quadratic margin λ₀ = c*N⁻⁴. The margin degenerates for N = L/a → ∞, so it is not uniform along the trajectory. Gap in lattice units → ω₀ = 2 arsinh sin(π/(2N)), so L·m → π as N → ∞ (heuristic). EXTERN.
- Meurice, arXiv:2612.06189: roadmap without theorems (TRG, transfer matrix, Fisher-zero criterion). Numerically, SU(2) zeros stay ≥ 0.15 from the real axis (EXTERN, EMPIRISCH).
- Bhattacharjee et al., preprints.org 202611.1282: identical to the 4Y-M corpus (D23); the Lean repository is the source used.
- Amos-type bound (PMC4047631): the page blocks automated access. The bound used, I_{ν+1}(x)/I_ν(x) ≤ x/(ν + ½ + √(x² + (ν+½)²)), is Amos (1974), Math. Comp. 28 (EXTERN, not read). Monotonicity of I_{ν+1}/I_ν in ν is EXTERN-classical. Both were checked numerically (D25.1).

**D25.1 (BEWIESEN, given the two EXTERN Bessel facts; Lean `AnchorBound.lean`; Rust `ym_anchor_check`).**
- Model: only the (01) and (23) orientations, at β; mixed γ = 0.
  - Every 0- and 1-link lies in exactly one (01)-torus; every 2- and 3-link in exactly one (23)-torus. Hence Z factorises into 2n² independent 2D tori with n² plaquettes each.
  - 2D SU(2) torus (genus 1, Peter–Weyl): Z_2D(A) = c₀^A S(A), with S(A) = Σ_j (I_{2j+1}/I₁)^A.
  - Therefore Z = c₀^{2n⁴} S(n²)^{2n²}, and the bulk term cancels in Δ_M:

Δ_M^dec(n) = 2M⁴n² ln S(n²) − 2M²n² ln S(M²n²).

- Bounds:
  - 0 ≤ Δ_M^dec, since L = ln S ≥ 0 is antitone (`delta_nonneg`).
  - r_{k/2} = Π_{m=1}^{k} I_{m+1}/I_m ≤ (I₂/I₁)^k ≤ q^k, with q = exp(−arsinh(3/(2β))) = β/(3/2 + √(β² + 9/4)) (Amos at ν = 1).
  - Hence ln S(A) ≤ −ln(1 − q^A) (`tail_le`, `log_le`) and

0 ≤ Δ_M^dec(n) ≤ 2M⁴n² ln 1/(1 − q^{n²}).

- Rust `solver/ym_anchor_check` (exact ratios by backward recurrence; β = 0.5..64; n = 2..400; M = 2):
  - P1 (ρ₁ ≤ q, ρ_m antitone) holds.
  - P2 (0 ≤ Δ_exact ≤ bound) holds.
  - n* with Δ ≤ δ₂ = 2.02·10⁻³: 3, 3, 4, 6, 9, 13, 19, 27 for β = 0.5, …, 64, i.e. ~ √(β log β).
  - Along the physical trajectory β = ln(n)/2.69 the bound is 1.9·10⁻¹⁰ already at n = 4, then decreases monotonically.
- Reading: the decoupled model satisfies H_start along every β = O(log n). Its scale is n ~ √β (2D area law), not n ~ e^{2.69β}.

**D25.2 Interpolation identity in the mixed coupling (BEWIESEN, FTC).**
- Let B(n; β, γ) carry the mixed orientations at γ, and let e_L(γ) = ⟨½ tr U_p⟩ be the mixed-plaquette energy on L⁴. Then

Δ_M(n; β, β) = Δ_M^dec(n; β) + 4M⁴n⁴ ∫₀^β [e_n(γ) − e_{Mn}(γ)] dγ.

- The extensive terms cancel exactly. The anchor is the γ = 0 boundary value.
- H_start^it is therefore equivalent to the bound |4M⁴n₀⁴ ∫₀^β (e_{n₀} − e_{Mn₀}) dγ| ≤ δ_M − Δ^dec.
- This is a finite-size estimate of the mixed energy on the whole segment γ ∈ [0, β]. At γ near β it is exactly the isotropic problem.

**D25.3 What Shen's mechanism delivers (EXTERN window, torus version OFFEN).**
- For γ ≤ γ_S := b*(4) = 2.87·10⁻¹¹ (Wilson units), uniformly in β: clustering at rate ½ log 2 (Thm 1.2, free boxes; §6 local limits on tori).
- A finite-size bound for |e_n − e_{Mn}| on periodic tori needs the replica exchange with non-contractible circuits in the 2D layers. Hypothesis H-SHEN-TORUS: OFFEN, not in the source.
- Even with H-SHEN-TORUS, only ∫₀^{γ_S} is controlled. The segment [γ_S, β] is the whole problem.
- At γ = β Shen's mark bound is q_S = 1 − e^{−4β} → 1 (t = N²β_S = β in Wilson units for N = 2; equivalently 1 − e^{−16β_S}). [Refuter correction 1: previously written wrongly as 1 − e^{−16β}.] The bound gives nothing and the chain sum diverges (remark 4). That the marks actually percolate is a heuristic, not a statement (refuter correction 2).

**D25.4 No-go for group-blind transfer (BEDINGT on the U(1) Coulomb control).**
- (i) The anchor holds equally for compact U(1): 2D U(1) torus Z = Σ_k (I_k/I₀)^A, same structure, q_{U(1)} < 1.
- (ii) Shen's mechanism uses only Haar invariance, planar tree elimination and replica exchange (it appears to extend to U(1); unchecked).
- (iii) Compact U(1) at weak coupling: the finite-volume photon level gives n·Δ_n ≤ 2π(1 + o(1)) (Coulomb phase; Guth 1980, Fröhlich–Spencer 1982 for infinite volume; finite-volume level EXTERN-classical). Hence X(n) ≥ ln(1 + 6e^{−2π}) = 0.0111.
- (iv) H_start would force X(n₀) ≤ η₂ = 1.30·10⁻⁴ (D23.3 with D15). In particular L₀Δ ≥ log 1/(e^η − 1) = 8.95 > 2π; with 12-fold photon degeneracy, L₀Δ ≥ ln(12/(e^η−1)) ≈ 11.4 (refuter correction 3/4: one direction only).
- So for U(1) at β > β_c(U(1)), n ≥ max(n*(β), n_ph): Δ_M(n; β, β) > δ₂ ≥ Δ_M^dec(n; β). H-MONO (∂_γΔ_M ≤ 0 on [0,β]) therefore fails for compact U(1). No argument valid uniformly over compact G (with the same δ_M) can derive H_start^it from the anchor; it must use a property U(1) lacks (non-abelian structure, finite centre, asymptotic freedom). [Refuter correction 6]
- Refuter corrections 4/5/7 (2026-12-11):
  - The more robust no-go comes from the electric-flux/holonomy tower (nε_e ≈ g²|e|²/2, X ≳ ½ ln β); no photon level is needed.
  - D7 (lines 246–326) uses only RP/TM (D20, every compact G) and E ≥ 0; probe `grep` finds no SU/simple/centre/Casimir. So the group independence of D7/D15(⇒) holds, and D25.4 is BEDINGT only on the U(1) finite-volume spectrum (Guth/Fröhlich–Spencer are Villain infinite-volume results; the Wilson transfer is unchecked).
  - Shen is formulated only for SU(N); it is not used in the no-go.
- Refuter corrections 8–10:
  - The proven n* column is the bound-based one: 3, 4, 5, 7, 9, 13, 19, 27. The exact column (3, 3, 4, 6, 9, 13, 19, 27) is EMPIRISCH.
  - "P4 monotone" includes f64 underflow zeros (n ≥ 56) and the clamp β ≥ 0.5.
  - The genus-1/Peter–Weyl formula and the factorisation are EXTERN-classical (not in Lean). Lean covers only the finite-K tail, log_le and delta_nonneg.
  - The anchor carries no information about the isotropic theory: its correlation scale is √β ≪ e^{2.69β}.
  - Refuter verdict on D25: confirmed with corrections. Confidence: 0.93 (D25.1), 0.90 (D25.2), 0.85 (D25.3), 0.70 → BEDINGT (D25.4).
- Consequence: control of the mixed segment [γ_S, β] must use non-abelian structure. Neither the anchor nor Shen's mechanism contains any. This is the same objection Ito–Seiler raised against Migdal–Kadanoff decimation (cited in Meurice ref. 71; EXTERN).

**D25.5 PNP-001 (read-only; agent scan).**
- T244 (residual time compression, x_T = A^T x₀ + Σ A^{T−1−t}E_t): base = decoupled model, residual = mixed orientations. Premise "sparse residual" fails: 4 of 6 orientations, γ up to β; extensive with no small parameter (T244:30, 34).
- T183 Cor 183.4 (compression invariance): re-representing the mixed term (character expansion, gauge fixing, Haar elimination) does not change the residual. A no-go analogue.
- T366/T344: F₂ algebra; no transfer.
- Verdict: no constructive mechanism.

**Status.** Anchor BEWIESEN (EXTERN Bessel inputs). H_start^it OFFEN. The precise obstruction is now the non-abelian finite-size control of the mixed energy on γ ∈ [2.87·10⁻¹¹, β]. Every original obligation stays active.

### D26 — Residual compensation in the mixed coupling t: exact cumulants κ₁–κ₄, the first surviving order of the volume defect, and the structure of higher orders (D26.1–D26.4 BEWIESEN modulo EXTERN-classical 2D character calculus; D26.5 hypothesis OFFEN; D26.6 EMPIRISCH)

**Setting.**
- B(n; β, t) = log Z on the n⁴ torus, with (01)/(23) coupling β and mixed coupling t.
- V = Σ_{p∈P_mix} w_p, where w_p = ½tr U_p and P_mix has 4n⁴ plaquettes of orientations 02, 03, 12, 13.
- E₀ is the decoupled measure (t = 0): 2n² independent 2D SU(2) tori (D25.1).
- Then B(n; β, t) = B(n; β, 0) + Σ_{k≥1} t^k κ_k(n)/k! with κ_k = k-th cumulant of V under E₀.
- The volume defect is Δ_M(n; t) = Δ_M^dec + Σ_k (t^k/k!)[M⁴κ_k(n) − κ_k(Mn)].

**D26.0 Layer gauge symmetry (lemma).**
- E₀ is invariant under two independent gauge groups at every site x: g_x acts only on the 0/1 links (the (01)-plane through x), h_x only on the 2/3 links.
- Each corner of a mixed plaquette meets exactly one 0/1 link and one 2/3 link. So every corner of w_p carries a g_x and an h_x fundamental index, and they do not cancel.
- Consequence (selection rule): E₀[∏ χ_{j_i}(U_{p_i})] = 0 unless at every site the tensor product of the incident representations contains an invariant. In particular:
  - (a) every site that is a corner of exactly one support plaquette (nontrivial j) gives 0;
  - (b) for half-integer j the number of incidences per site must be even (centre −1).
- (c) [Refuter correction 2] 2D centre symmetry: flipping the sign of a 0-link column in one (01)-plane (and likewise for the other planes) leaves E₀ invariant. Support surfaces that use a flipped column an odd number of times give 0. This, not the corner enumeration, kills the triple strips at n = 3, the single strips at n = 4, and the k = 5 sets at n = 3 and 5.
- The four links of a mixed plaquette lie in four different planes (for n ≥ 2). Each link marginal is Haar (gauge invariance), and links from different planes are independent. So U_p is Haar-distributed.

**D26.1 κ₁ = 0, κ₂ = n⁴ (owner claim, confirmed; also holds for n = 2).**
- E₀ w_p = 0 by (a).
- E₀ w_p² = ∫ cos²θ dHaar = ¼.
- For p ≠ q, E₀ w_p w_q = 0. No set of 2 distinct mixed plaquettes has even corners for n ≥ 3 (enumeration, k = 2: 0).
- For n = 2, (0,2)@x and (0,2)@x+e₀ have the same corners. Integrating the shared 2-links gives E = (½)^4 ⟨tr P⟩⟨tr P′⟩ with 2D Polyakov loops, which vanishes by the centre symmetry of the 2D torus. The same holds for the other two n = 2 same-corner partners (+e₂, +e₀+e₂) (refuter correction 3, verified by enumeration).
- Hence κ₂ = 4n⁴·¼ = n⁴, and M⁴κ₂(n) − κ₂(Mn) = 0. So Δ′(0) = Δ″(0) = 0 exactly. ✓

**D26.2 κ₃ = 0, hence Δ‴(0) = 0 (extension).**
- Distinct triples: no even configuration exists (enumeration, k = 3: 0).
- Multisets {p,p,q}: q has corners covered once, so 0 by (a).
- {p,p,p}: E w³ = 0 (Haar, odd).

**D26.3 κ₄ exactly (n ≥ 3; refuter correction 1: at n = 2, 5 additional double-strip 4-sets per plaquette survive, of order ρ_½⁴ — this is D26.5(β1) at n = 2).**
- κ₄(V; n) = n⁴ ( −¼ + (3/2)·r₁(n²)² ), with r₁(A) = ⟨½tr U⟩ of a 2D SU(2) torus with A plaquettes.
- Proof by classes:
  - (i) {p,p,p,p}: E w⁴ − 3(E w²)² = ⅛ − 3/16 = −1/16; times 4n⁴ gives −n⁴/4.
  - (ii) {p,p,q,q}, p ≠ q: w² = ¼(1+χ₁) and E χ₁(U_p)χ₁(U_q) = 0 by (a) (p, q share at most 2 corners). So the cumulant is 0.
  - (iii) {p,p,p,q} and {p,p,q,r}: 0 by (a).
  - (iv) 4 distinct plaquettes: the only even configurations are the tubes, i.e. the lateral surface of a 3-cube around a link. Enumeration k = 4 gives exactly 4 per plaquette, in the two tube classes. There are 4n⁴ tubes.
- Tube around a 0-link:
  - The four 0-links lie in four different (01)-planes, so they are independent Haar.
  - Integrating them with ∫tr(UX)tr(U†Y) = ½tr(XY) (three times) and ∫tr(UXU†Y) = ½trX trY (once) gives E₀[∏w] = tr L_x tr L_{x+e₀}/256.
  - L_x and L_{x+e₀} are the (23)-end-cap plaquettes in two different (23)-planes. With independence, E₀[∏w] = r₁²/64.
  - The pair terms vanish (D26.1), so the cumulant is r₁²/64, and 4! orderings give the contribution 4n⁴·24·r₁²/64 = (3/2)n⁴r₁².
- Checks:
  - The Rust MC of the Haar contraction for fixed 2/3-links gives z = 0.46, 1.08, 0.13 (`results/ym_tube_haar.txt`).
  - Haar E w⁴ = 0.12506.

**D26.4 First surviving order in the volume defect (n ≥ 3): t⁴, exponentially small in n² once n² ≫ 1/(1−q_β) ~ β (refuter correction 5; at β = 64 the excess falls only like 1/A, 5.2·10⁻⁵ at A = 100).**
- Formula: Δ_M(n;t) − Δ_M^dec = (t⁴/16)·M⁴n⁴·[r₁(n²)² − r₁(M²n²)²] + O(t⁶).
- The −¼ part cancels extensively.
- Finite-size identity (from Z_A = c₀^A S(A), D25.1): r₁(A) = r₁(∞) + A⁻¹∂_β log S(A) with ∂_β log S(A) = A·Σ_{j≥½} ρ_j^{A−1} ρ_j′ / S(A).
- r₁(A) − r₁(∞) = Σ_{j≥½}ρ_j^{A−1}ρ_j′/S(A) > 0. Monotonicity in A does not follow from ρ′ > 0 alone, since S(A) also decreases (refuter correction 4). Comonotonicity argument: dr₁/dA ∝ Σc_j a_j l_j + ½Σa_j a_k(c_j−c_k)(l_j−l_k) < 0, with c_j = ∂_β ln ρ_j increasing in j and l_j = ln ρ_j decreasing in j (EXTERN: I_{m+1}/I_m increasing in β). Numerically: 0 violations for β ∈ {0.5…64}, n = 1…40. Therefore:
  - 0 ≤ r₁(n²)² − r₁(M²n²)² ≤ 2Σ_{j≥½} ρ_j^{n²−1} ρ_j′ ≤ 2 q_β^{n²−1}·sup_j ρ_j′/(1 − q_β^{n²−1});
  - 0 ≤ Δ^{(4)} ≤ (t⁴/8) M⁴ n⁴ q_β^{n²−1} C_{β,n}, with C_{β,n} = sup_j ρ_j′/(1−q_β^{n²−1}).
- The coefficient is not extensive; it is suppressed like the anchor itself (q_β^{n²}).
- Sign: Δ^{(4)} ≥ 0, i.e. it increases the defect.

**D26.5 Structure of all orders, and the convergence question (OFFEN).**
- From (a)/(b), every nonzero cumulant contribution is a closed mixed-plaquette surface S with character labels. Its value is a product of 2D Wilson-loop correlations in the cut planes.
- Two kinds of size dependence remain:
  - (α) Contractible S: the 2D correlations on the A = n² torus differ from the plane by O(q_β^{n²}). The term is suppressed like D26.4.
  - (β) Winding S, whose 2D boundaries are Polyakov loops:
    - Fundamental single strips vanish (2D centre symmetry).
    - The first survivors are, in order, (β1) parallel double strips at distance d: order t^{2n}, magnitude ≲ (t/4)^{2n}·ρ_{½}^{2nd}; (β2) wrapping tubes: 4n plaquettes, value 2^{−8n}∏(1+⟨χ₁(P)⟩), i.e. ≲ (t/4)^{4n}·const; (β3) adjoint double strips: 4^{−n}3^{−n}⟨χ₁(P)⟩² with ⟨χ₁(P)⟩ = Σ_{j≥½}ρ_j^{n²}/S(n²).
    - These enter Δ_M with weight M⁴ n³ poly(n) and are absent in volume Mn up to order t^{2Mn}.
- **Hypothesis H-ANISO-CE (OFFEN).** There are t₀ > 0 and C, uniform in β ∈ [0, ∞), such that for t ≤ t₀ the series converges and |Δ_M(n;β,t) − Δ_M^dec(n;β)| ≤ C M⁴ n⁴ [ t⁴ q_β^{n²−1} + (t/t₀)^{2n} ].
  - Combined with D25.1, this would give H_start^aniso for t ≤ t₀/2 and all β. That is far beyond Shen's window (t, β ≤ 2.87·10⁻¹¹).
  - It is still not H_start^it.
  - Missing proof step: a Kotecký–Preiss bound for the surface polymers. Activity per mixed plaquette is ≤ e^{t}−1 times dimension factors, and the area factors are ≤ 1. The bound must hold despite the long-range 2D correlations at large β (σ ≈ 3/(2β) → 0). The candidate argument is that 2D loops in disjoint regions are exactly independent in the plane, and on the torus only via q^{n²}.
- **The route's limit.** The isotropic target sits at t = β. By D25.2, Δ(β, β) = Δ(β, t₀) + 4M⁴n⁴∫_{t₀}^{β}(e_n − e_{Mn})dt. The second term is exactly the open finite-size control. D26 does not close it; it only moves the start of the integral from 0 to t₀.

**D26.6 Where the t-path crosses at large β (EMPIRISCH, β → ∞ limit model).**
- At β = ∞ the layers are flat: U₀ = g g†, U₂ = h h†. With V = g†h, the model becomes S = t Σ_mix ½tr(V_{b+μ}V†_{b+μ+ν}V_{b+ν}V_b†), with planar subsystem symmetry V → c_P† V d_Q.
- Rust Metropolis (`solver/ym_layer_limit`, L = 4): ⟨w⟩ rises from 0.14 at t = 0.5 to 0.62 at t = 1.0 (the small-t series gives t/4 = 0.125 at t = 0.5). There is no hot/cold hysteresis on the coarse grid.
- Finite-size scan (200 thermalisation + 40×5 measurement sweeps per t, hot ↑ / cold ↓; `results/ym_layer_limit_fine_L{4,6,8}.txt`):
  - L = 4: smooth crossover around t ≈ 0.75 with large sd (0.05); no hysteresis.
  - L = 6: jump from 0.30 to 0.46 at t = 0.88–0.90 on both branches. At t = 0.89 the hot start is bimodal: a plateau at w ≈ 0.35 for ≈ 300 sweeps, then a jump to ≈ 0.47 (`results/ym_layer_limit_ts_L6_t0.89.txt`).
  - L = 8: hysteresis. Hot/cold ⟨w⟩ = 0.312/0.370 at t = 0.93, 0.341/0.494 at 0.95, 0.398/0.520 at 0.97, 0.545/0.539 at 1.00.
  - The pseudo-critical point moves 0.75 → 0.89 → ≈ 0.94 with shrinking steps; the jump is Δw ≈ 0.15–0.2.
  - Per the prediction table: H-LAYER is supported (EMPIRISCH, prior 0.4 → about 0.75; residual: Metropolis with short runs, no reweighting/Binder analysis, L ≤ 8).
- **D26.7 Consequence (elementary lemma, BEWIESEN under hypothesis H-LAYER-β).**
  - Suppose that at (β, t_c(β)) both volumes have two-phase coexistence: B(m) = m⁴f + log(e^{m⁴s₁+a₁(m)} + e^{m⁴s₂+a₂(m)}) with a_i(m) → 0, and that t_c(β) is the same for n and Mn (s₁ = s₂).
  - With g(s) = M⁴log(1+e^{s}) − log(1+e^{M⁴s}), we get Δ_M(n; β, t_c) = g(0) + o(1) = (M⁴−1)log 2 + o(1) ≫ δ₂ (= 10.4 for M = 2).
  - Then H_start^aniso fails at the transition. The t-path (β, 0) → (β, β) is not monotone: Δ goes from ≈ 0 (anchor) to ≈ (M⁴−1)log 2 and back to the hoped-for ≤ δ₂ at t = β.
  - So any bound of the form |e_n − e_{Mn}| ≤ ε on [t₀, β] is impossible at large β. The interpolation integral D25.2 must contain an exact cancellation of an O(1) excursion.
  - This is the second no-go for H-MONO, now for SU(2) itself (D25.4 was U(1)).
  - Consequence for the route: if the line t_c(β) ends at a critical point (β_e, t_e), the only admissible paths from the anchor to the isotropic point go around it: (β, 0) → (β′ < β_e, 0) → … → diagonal. The diagonal part is again the isotropic β-interpolation (D14/D16), which remains open.
  - Hypothesis H-LAYER-β (OFFEN): the first-order line extends from (∞, t_c ≈ 0.95) to finite β and stays below the diagonal.
- **D26.8 Test 4: dynamical layers (EMPIRISCH; `solver/ym_aniso_mc`, link Metropolis, L = 6, 200 + 200 sweeps per t, hot ↑ / cold ↓, t ∈ [0.7, 1.5]).**
  - Positive control: β = 2, t = 0 gives w_layer = 0.4285 (2D value I₂/I₁(2) = 0.4331 at A → ∞, finite A = 16) and w_mix = −0.002.
  - β = 8: w_mix rises smoothly from 0.186 to 0.579. It is steepest at t ≈ 1.2–1.4 (≈ 0.07 per 0.05). Hot and cold agree within ≤ 0.015 (single point t = 1.40); no jump.
  - β = 4: smooth from 0.180 to 0.443; hot = cold within 0.004.
  - By the outcome table, H-LAYER-β is not supported at β ≤ 8 on L = 6. At the same L the β = ∞ model does jump (Δw ≈ 0.15 at t ≈ 0.89). So either the line ends at β_e > 8, or for finite β it shows up only at larger L (the shift of the steepest point from 0.9 at β = ∞ to ≈ 1.3 at β = 8 is consistent with an endpoint).
  - D26.7 is therefore EMPIRISCH-relevant only for β > 8. On the physical trajectory β ≈ 0.372 ln n₀ that corresponds to n₀ ≳ e^{21}.
  - In the scanned range β ≤ 8 (t ≤ 1.5) the t-path shows no excursion. This does not prove the finite-size control on [t₀, β]; it only removes the D26.7 obstruction for β ≤ 8 at the resolution L = 6.
  - Residual: L = 8 at β = 8 and 16; t ≥ 1.5 up to t = β is not scanned.
- Interpretation rule (fixed beforehand):
  - A first-order point t_c(∞) would carry finite-volume coexistence: B ≈ n⁴f + log 2, so Δ_M ≈ (M⁴−1)log 2 ≫ δ₂ at (β ≫ 1, t_c). Every t-path at large β would then cross a point where H_start^aniso fails. H-MONO would be false for SU(2) as well (not only U(1)), and the path to the isotropic point would have to go around the line.
  - A crossover gives no such no-go, and t₀ is bounded only by the convergence radius (≲ 0.5 at β = ∞).

**Refuter (2026-12-11).** Verdicts and confidence:
- D26.0 confirmed 0.90; D26.1 0.88; D26.2 0.85; D26.3 0.82 (n ≥ 3); D26.4 0.78 (n ≥ 3).
- D26.3 at n = 2: kill.
- D26.5: research.
- Enumerator: it enumerates only minimal even sets; unions of even pieces (k ≥ 8) are documented as not enumerated. p0 is now reduced mod L. The k ≤ 6 results at L = 6 are unaffected.

**Status.**
- The owner identities are confirmed (BEWIESEN modulo EXTERN-classical Haar/2D character calculus) and extended through κ₄.
- The first surviving order is t⁴ with a coefficient ~ q_β^{n²}.
- H-ANISO-CE is OFFEN.
- H_start^it is OFFEN. Theorem A is NOT ESTABLISHED.
- Reproduce:
  - `export PATH=$HOME/.cargo/bin:$PATH; rustc -O solver/ym_cumulant_enum/main.rs -o /tmp/cenum && /tmp/cenum` (sha256 main.rs 4e21a2671cb60880…, results b546147f1163dd69…)
  - `rustc -O solver/ym_tube_haar/main.rs -o /tmp/tube && /tmp/tube` (main.rs 2b36b63f3beaef4b…, results 8d5a39eb34dd0080…)
  - `rustc -O solver/ym_layer_limit/main.rs -o /tmp/layer && /tmp/layer 4; /tmp/layer L 0.6 1.0 16` for L = 4, 6, 8
  - Date: 2026-12-11.


### D27 — Shen's layer elimination recovered (ZITAT), carried over to the torus defect (prototype); Barvinok continuation along the t-path (PNP-001 T6) as a conditional reduction (research)

**D27.1 Shen's method (ZITAT, arXiv 2611.39042v1 §§2–5, read 2026-12-11).**
- Replicas: Q¹ and Q² are independent with law μ, and 2Cov(F,G) = E_{μ⊗μ}[(F¹−F²)(G¹−G²)] (2.1).
- Marks: every non-paired ("vertical") plaquette r is marked with P(R ⊇ S) ≤ ∏_{r∈S}(1 − e^{−4t_r}), t_r = N²β_r.
- Given R = S, the density is ∝ ∏_{r∈S}H_r · ∏_{f in layers} e^{t_f(X¹_f+X²_f)} (2.5).
- Layer elimination (§3, §5 item 2):
  - In each paired layer, protect the edges Γ used by R ∪ {p,p′}. Integrate the exterior along a dual spanning tree rooted at ∂.
  - Each integrated edge occurs only in its own face weight, so (3.2) ∫e^{Nβ ReTr(Ag^{±1}B)}dH(g) is a constant **independent of β_layer**. These constants cancel in the conditional expectation.
  - Every face that survives is enclosed by a circuit γ ⊆ Γ. That circuit comes from a single vertex-connected component A, so its support lies in the box B(A).
- Exchange: if the box components of p and p′ are disconnected, swapping replicas on the component of p flips the sign of the integrand. Hence |Cov| ≤ 2P(p ↔ p′).
- Counting: box diameter ≤ |A|, at most D_n^ℓ chains, D₄ = 2(16·6)²(3⁴·6)² = 4.354·10⁹, q* = 1/(2D_n), b* = −¼log(1−q*).
- §6 (Gibbs uniqueness/periodic boxes): the boundary term needs a constant plaquette with probability δ = e^{−4N²β_layer}. **This is the only β_layer-dependent step**, and it gives C L⁴(1−δ)^L.
- Relation to D26: D26.0(a)–(c) is the "R = S, observable" version of this elimination. Shen's box B(A) solves the filling interaction that is open in D26.5: the enclosed area lies in B(A), and components interact only when their boxes intersect, at most (3^n·C(n,2))^{s+u} anchors.

**D27.2 Carried over to the volume defect (BEDINGT: proof sketch with one named gap).**
- By D25.2, Δ_M(n;β,t) − Δ^dec = 4M⁴n⁴ ∫₀^t (e_n(s) − e_{Mn}(s)) ds, with e_m = ⟨w_mix⟩ on the m⁴ torus.
- For s ≤ b*(4) and **every β**: |e_n(s) − e_{Mn}(s)| ≤ 2·[ 4q*^{−4} Σ_{ℓ ≥ n/8} 2^{−ℓ} + Λ_layer(n, β) ].
  - The first term is Shen's chain count from (6.4); the box Λ_{2L} with L = n/2 − 1 embeds in both tori.
  - Λ_layer is the error of the exterior integration on the torus layer.
- Shen's crude estimate is Λ_layer ≤ C n⁴(1 − e^{−16β})^{n/4}. That is useless on n ~ e^{2.69β}.
- **Improvement G1 (closed by the exact 2D gluing formula; BEDINGT on writing it out).** Shen's δ-step (constant plaquette in the exterior component D) is replaced by exact integration of D.
  - The Wilson action in 2D can be glued exactly: a layer surface D of genus g with b + 1 boundary circles and |D| faces gives Z_D(h) = c₀^{|D|} Σ_j d_j^{2−2g−(b+1)} ρ_j^{|D|} ∏ χ_j(h_i) (EXTERN-classical; Peter–Weyl/Migdal, exact on the lattice).
  - The j = 0 term is constant (decoupling, exactly Shen's situation). Since |χ_j| ≤ d_j, the rest is |ε_D| ≤ Σ_{j≥½} d_j² ρ_j^{|D|} ≤ 4q_β^{|D|}/(1−q_β^{|D|})³.
  - This holds for the box Λ_{2L} with exterior ξ (genus 0) and for the torus (genus 1) alike.
  - Outside the chain event (all components smaller than L/8), |D| ≥ 15L² per affected layer. At most 4|R∪K| layers are affected.
  - So Λ_layer ≤ C|K| q_β^{15L²} instead of C L⁴(1−e^{−16β})^L. It is negligible as soon as L² ≫ β/15 (with 1 − q_β ≈ 3/(2β)), the same scale √β as the anchor (D25.1).
  - DLR comparison (Shen Thm 6.1): |e_m − μ(w)| ≤ sup_{ξ,ξ′}|γ^ξ_I − γ^{ξ′}_I| for 2L + 1 ≤ m. Hence |e_n − e_{Mn}| ≤ 2·[4q*^{−|K|}Σ_{ℓ≥L/4}2^{−ℓ} + C q_β^{15L²}] with L = ⌊(n−1)/2⌋.
- **Consequence (BEDINGT: sketch combining Shen Thm 6.1 (EXTERN) with the gluing formula (EXTERN-classical); not independently checked).** For t ≤ b*(4) = 2.87·10⁻¹¹ and every β: Δ_M(n;β,t) − Δ^dec ≤ 8M⁴n⁴ t [16 q*^{−4}2^{−n/8} + C q_β^{3n²}]. So H_start^aniso holds for n ≥ n_S ≈ 8·log₂(2^{11}M⁴n⁴t q*^{−4}/δ₂) (≈ 1.3·10³ for M = 2: log₂ q*^{−4} ≈ 132, t ≤ b* gives −35, M⁴n⁴ ≈ 50, 1/δ₂ ≈ 9), **uniformly in β**.
- This is the β-uniform anisotropic theorem (H-ANISO-CE restricted to t ≤ b*). It is still not H_start^it.

**D27.3 Barvinok continuation (method from PNP-001 T6 Z3, read-only; lemma EXTERN: Barvinok, Combinatorics and Complexity of Partition Functions, Lemma 2.2.3).**
- Suppose (ZF_δ): for m ∈ {n, Mn}, Z_m(β,·) has no zeros on U_δ = {t ∈ ℂ: dist(t,[0,β]) < δ}.
- Then there is a polynomial φ of degree N_δ = e^{O(β/δ)} with φ(0) = 0, φ(1) = β, mapping the disc |z| < ρ, ρ = 1 + e^{−O(β/δ)}, into U_δ.
- G(z) = Δ_M(n;β,φ(z)) − Δ^dec is analytic for |z| < ρ, and G(z) = Σ b_k z^k. Each b_k is a finite linear combination of defect coefficients M⁴κ_j(n) − κ_j(Mn) with j ≤ k·N_δ.
- Jensen/Hadamard (order 1, log|Z_m| ≤ 4m⁴|t|): the tail is |Σ_{k>K} b_k| ≤ C M⁴n⁴ (β+δ) ρ^{−K}/(ρ−1).
- Head: for K·N_δ < 2n there are no winding surfaces (D26.5β). Then |b_k| ≤ (CN_δ)^{kN_δ} M⁴n⁴ q_β^{3n²/4}: contractible clusters with area ≤ (kN_δ/4)² ≤ n²/4.
- **Result (BEDINGT on ZF_δ and the D26.5 cluster bound).**
  - Δ_M(n;β,β) ≤ Δ^dec + C M⁴n⁴[e^{O(n log N_δ)} q_β^{3n²/4} + e^{−(n/N_δ) e^{−O(β/δ)}}].
  - Hence H_start^it holds for n ≥ n_B(β,δ) = e^{O(β/δ)}·polylog.
  - Along the physical trajectory n₀ ~ e^{2.69β}, this needs **δ(β) ≥ c₀ > 0 uniformly in β** (c₀ fixed by the O-constants).
- In words: the exact compensation of D26 extends to isotropic coupling **if and only if** the zero-free width of the mixed coupling along [0,β] stays bounded below uniformly in β. The "only if" holds within this method.

**Refuter D27 (2026-12-11).** Verdict on D27.2 as originally written: **kill, 0.90**. Corrected mechanism: prototype, 0.60. D27.3: research, 0.65. All corrections are binding and override the text above:
1. Shen's Λ_j = [−j,j]^n, so the embedding condition is 4L + 3 ≤ m and L = ⌊(n−3)/4⌋. The chain term becomes 2^{−n/16}, and n_S roughly doubles (≈ 2.6·10³).
2. Drop q_β^{3n²} and |D| ≥ 15L². What is proven: every exterior component has ≥ L faces. A large |D| needs an explicitly written area event (all components < L/8, enclosed area bounded) — OFFEN. The layer term is C L⁴ q_β^{c·min|D|}.
3. **"Uniformly in β" withdrawn.** Correct: n ≥ max(n_S, C√(β log n)), because q_β^{cn²} → 1 as β → ∞ at fixed n. This is harmless on n₀ ~ e^{2.69β}.
4. Use q*^{−1} (one observable plaquette) and layer count C L⁴ (|R| is random).
5. Gluing formula confirmed. Dangling protected trees are slit boundaries with holonomy 1, so the bound still holds. The exchange stays valid since Φ_R ≥ 0, with error ≤ 4‖F‖ε/(1−ε).
6. D27.3:
   - b_k depends on a_j for j ≤ k only (φ(0) = 0), times |[z^k]φ^j| ≤ C_φ^k. The head condition is K < 2n.
   - Replace Jensen/Hadamard with Borel–Carathéodory on Re log Z ≤ 4m⁴|t| + log Z(0); this costs a factor e^{O(β/δ)}, which is absorbed.
   - The head bound q_β^{3n²/4} is BEDINGT on D26.5(α) (OFFEN). Only up to t⁴ (q^{n²}) is proven.
7. "Iff δ ≥ c₀" withdrawn. Correct: *sufficient within this method if δ ≥ C_*/2.69 (C_* unknown), with ZF_δ uniform in n up to n_B(δ)*. Under H-LAYER (jump at β = ∞), Lee–Yang zeros pinch the real axis and δ → 0 at large β.

**D27.4 Test of the condition ZF_δ (EMPIRISCH, `solver/ym_aniso_mc`, link Metropolis, 200 + 200 sweeps per t).**
- Coarse scan (L = 8, hot, Δt = 0.1): the maximum of d⟨w⟩/dt is 0.45, 0.74, 0.89, 0.97 at t_peak ≈ 1.55, 1.35, 1.2, 1.15 for β = 4, 8, 16, 32. It rises toward the β = ∞ jump (t ≈ 0.95, D26.6). The variance-based χ (40 measurements) is too noisy and is not used.
- Fine scan, hot ↑ / cold ↓, Δt = 0.025 (`results/ym_aniso_fine_L*_b*.txt`):
  - β = 32: maximum hot/cold gap 0.04 at L = 6 (t = 1.075) versus 0.083 at L = 8 (t = 1.10; 0.412 vs 0.494).
  - β = 64, L = 8: gap ≈ 0.1 over t ∈ [1.0, 1.2].
  - Hysteresis that grows with L means a first-order line t_c(β) ≈ 1.1 at finite β, with endpoint β_e ∈ (8, 32]. EMPIRISCH ≈ 0.7; residual: Metropolis dynamics, L ≤ 8, no histogram reweighting.
  - Bracketing:
    - β = 16, L = 8: maximum gap 0.031 at a single point, otherwise ≤ 0.011.
    - β = 32, L = 10: maximum gap 0.066, i.e. **no** growth relative to L = 8 (0.083). The prediction "> 0.083" is falsified.
    - H-LAYER-β is therefore lowered to INCONCLUSIVE (≈ 0.5).
  - Scaling reading (hypothesis H-ROUND, OFFEN):
    - The β = ∞ jump is visible only while L ≲ ℓ_β ≈ √(2β/3), the layer confinement length (σ ≈ 3/(2β), σℓ² ≈ 1).
    - The gaps sorted by L/√β agree: β = 32 gives 0.083 at L/√β = 1.4 and 0.066 at 1.8; β = 16 gives 0.031 at 2.0; β = 8 is smooth at 2.1–2.8.
    - For n ≫ ℓ_β the transition would then be rounded (β_e = ∞, crossover). The crossover width would be δ(β) ~ 1/(Δw·ℓ_β⁴) ~ β^{−2}.
  - Maximum slopes d⟨w⟩/dt (Δt = 0.025, hot): 1.42 (β = 16, L = 8), 1.94 / 1.57 (β = 32, L = 8 / 10), 1.59 (β = 64, L = 8). Compare 0.25 at t = 0.
  - Histogram test at t = 1.10, 300 + 1500 sweeps (`results/ym_aniso_ts_*.txt`):
    - β = 32, L = 10 (L/√β = 1.8): hot drifts continuously 0.376 → 0.43, cold drifts 0.506 → 0.43. Both relax to **one** state, with no jumps. This is slow relaxation (crossover), not coexistence.
    - β = 64, L = 8 (L/√β = 1.0): two separate stable states over the last 500 sweeps, hot 0.418–0.430 and cold 0.527–0.536 (gap ≈ 0.1). This is coexistence in the limit-model regime.
    - Verdict: H-ROUND supported (EMPIRISCH ≈ 0.65). H-LAYER-β with finite β_e lowered (≈ 0.3).
    - Residual: L/√β ≥ 3 at β ≥ 32 (L ≥ 17) is not reachable here, and there is no reweighting.
- **Robust consequence, independent of first order versus crossover:** in both scenarios the zero-free width shrinks to 0 as β → ∞.
  - (i) A line at finite β_e: δ = 0 for β > β_e.
  - (ii) Rounding on scale ℓ_β: δ(β) ≲ C/β² (H-ROUND), because the limit model jumps at β = ∞ (D26.6).
  - D27.3 needs δ ≥ C_*/2.69 uniformly in β. So the Barvinok continuation fails for large β in both scenarios: n_B ~ e^{Cβ/δ} ≥ e^{Cβ³} ≫ e^{2.69β}.
  - Residual: the scaling δ ~ β^{−2} is heuristic; only δ(β) → 0 is supported, via the slopes 0.45 → 1.4–1.9.
- Scenario (i) in detail: for β > β_e the segment [0, β] contains t_c(β). Lee–Yang zeros pinch the real axis as V → ∞, so δ_n(β) → 0 and n_B(β, δ_n) → ∞. D27.3 does not apply for β > β_e. In addition, D26.7 gives Δ_M(n; β, t_c) ≈ (M⁴−1)log 2 ≫ δ₂ there.

**D27.5 Exhaustion of the anisotropic route (in scenario (i) BEDINGT on H-LAYER-β; in scenario (ii) BEDINGT on δ(β) → 0, EMPIRISCH; within the method D27.3).**
- Scenario (ii) (crossover): there is no line, but every analytic continuation along [0, β] needs n ≥ e^{Cβ/δ(β)}. That exceeds n₀ ~ e^{2.69β} once δ(β) < C/2.69, so this route fails for large β too.
- Controlled region: the anchor (D25.1) for t = 0, every β; Shen/D27.2 for t ≤ b*; the exact compensation of D26 up to t⁴; and Barvinok (D27.3) only inside zero-free domains of the (β, t) plane connected to the anchor.
- The H_start iteration (OBL-HSTART) needs H_start^it along β → ∞, i.e. at isotropic points (β, β) with β > β_e.
- The first-order line {(β, t_c(β)) : β > β_e} with t_c ≈ 1.0–1.1 < β separates, in the real quarter-plane, the anchor line {t = 0, β > β_e} from the diagonal {t = β > β_e}. There are two kinds of paths:
  - (i) Paths that cross the line: crossing destroys every step-wise bound (Δ ≈ (M⁴−1)log 2 at the crossing point, D26.7), and Barvinok continuation across the line reaches the metastable branch.
  - (ii) Paths around the endpoint: they run through β_layer ≤ β_e. From there to (β, β) with β → ∞ they must run entirely in the region t > t_c(β_layer). That region has strong couplings in all directions. There the anchor, Shen and D26 provide no control, and the remaining step is exactly the large-β interpolation of the isotropic route (D14/D16, OBL-HSTART), which is OFFEN.
- **Result (narrowed 2026-12-11, see D28).** The straight mixed-coupling path at large β_layer fails within method D27.3. This is not a universal obstruction; the isotropic path D28 and detour paths remain open.
- What it does provide is proven or EMPIRISCH information on the region it controls: exact compensation to t³; first surviving order t⁴ ~ q^{n²}; Shen-type control for t ≤ b*, with n ≳ √(β log n); and the location of the first-order line t_c(β) ≈ 1.0–1.1 for β ≥ 32.
- All original obligations (OBL-HSTART, OBL-MIXED-FS, H-ANISO-CE, D26.5) stay active. Nothing is marked closed.


### D28 — Isotropic Lee–Yang/Barvinok route: exact compensation to order n−1, reduction of H_start^it to a zero-free domain in complex β, and the sharp Wick criterion (D28.1–D28.3 BEWIESEN; D28.4 Vermutung; provenance: method PNP-001 T6 Z3 read-only, Barvinok Lemma 2.2.3 EXTERN; connection to H_start not found in the YM corpus, `grep barvinok|lee.yang|fisher zero|zero-free`)

**Setting.**
- Isotropic Wilson model, any compact G, m⁴ torus.
- F_m(β) = log Z_m(β), with Z_m(β) = ∫ e^{β S} dHaar, S = Σ_p w_p, w_p = Re tr U_p / d_fund, |w_p| ≤ 1, P_m = 6m⁴ plaquettes, Z_m(0) = 1.
- Δ_M(n; β) = M⁴F_n(β) − F_{Mn}(β), and G(β) := Δ_M(n; β).

**D28.1 Exact compensation to order n − 1 (BEWIESEN, elementary).**
- Statement: G^{(k)}(0) = 0 for all 0 ≤ k ≤ n − 1.
- Proof:
  - F_m^{(k)}(0) = κ_k(S) = Σ_{(p_1..p_k)} κ(w_{p_1},…,w_{p_k}) (joint cumulants under the Haar product measure on links).
  - A joint cumulant vanishes as soon as the tuple splits into two groups with disjoint link sets (independence).
  - So only link-connected tuples contribute. Their underlying set has ≤ k plaquettes, and each adjacency step moves each coordinate by ≤ 1.
  - For k < m, no adjacency cycle can wind around the torus (winding needs ≥ m steps), and the coordinate diameter is ≤ k < m.
  - So the tuple lifts uniquely (up to translation) and injectively to ℤ⁴, with the same incidence structure. Hence it has the same joint law of the links involved and the same cumulant. Conversely, every ℤ⁴ tuple projects.
  - Therefore κ_k(m) = m⁴·c_k with a volume-independent c_k for k < m. Then M⁴κ_k(n) − κ_k(Mn) = M⁴n⁴c_k − (Mn)⁴c_k = 0 for k < n ≤ Mn. ∎
- Remarks:
  - This holds for any G, including U(1).
  - For SU(2) the first non-vanishing order is probably ≥ 4n (smallest closed wrapping surface: a tube); this is not needed.
  - This is the isotropic all-order version of the owner identities Δ′ = Δ″ = 0 (D26.1), and it needs no anchor.

**D28.2 Transfer by a zero-free domain (BEWIESEN modulo classical complex analysis: Riemann mapping, Faà di Bruno, Borel–Carathéodory).**
- Assumptions:
  - D ⊂ ℂ is simply connected and contains [0, β].
  - Z_n and Z_{Mn} have no zeros on D.
  - ψ: 𝔻 → D is conformal with ψ(0) = 0. Let r_β := |ψ^{−1}(β)| and ε := 1 − r_β.
- Then F_m ∘ ψ is analytic on 𝔻 with F_m(0) = 0.
- Upper bound: |Z_m(t)| ≤ Z_m(Re t) ≤ e^{P_m|Re t|}, so Re F_m ≤ 6m⁴ R_D with R_D := sup_{t∈D}|Re t|.
- Borel–Carathéodory on the radii r′ = 1 − ε/2 < r″ = 1 − ε/4 gives |F_m ∘ ψ| ≤ (8/ε)·6m⁴R_D on |z| = r′.
- By D28.1 and Faà di Bruno (ψ(0) = 0), the Taylor coefficients b_k of G ∘ ψ vanish for k < n. Cauchy on |z| = r′ gives |b_k| ≤ sup|G∘ψ|·r′^{−k}.
- Result:
  - |Δ_M(n; β)| ≤ Σ_{k≥n}|b_k| r_β^k ≤ (8/ε)·12M⁴n⁴R_D·(1 − ε/2)^n·(2/ε) ≤ 192 M⁴n⁴ R_D ε^{−2} e^{−nε/2}.
  - Hence H_start^it holds at (n, β), via D15, as soon as n·ε ≥ 2[log(192 M⁴n⁴R_D/(C_Mδ_M/M⁴)) + 2 log(1/ε)].
  - Equivalently: n·g_D(β, 0) ≳ log(V/(g_D δ)), with g_D the Green's function (ε ≈ g_D for small g).

**D28.3 Sharpness of the criterion within the method (BEWIESEN).**
- The method uses only (i) b_k = 0 for k < n, (ii) |G∘ψ| ≤ K := 96M⁴n⁴R_D/ε on |z| < r′, and (iii) the geometry.
- The extremal function G₀(z) = K(z/r′)^n satisfies (i)–(iii) and has |G₀(r_β)| = K(r_β/r′)^n ≈ K e^{−nε/2}.
- So, up to constants, no bound better than D28.2 can be derived from this information. The condition n·ε ≳ log(K/δ) is necessary within the method.

**D28.4 Where the criterion lies relative to the physical start (Vermutung; heuristic analysis).**
- One-/two-loop: a(β) ∝ Λ^{−1}e^{−(3π²/11)β}β^{51/121} (G = SU(2), g² = 4/β). The start is n₀ = ⌈L₀/a⌉.
- In the scaling limit, Z_m(β) = e^{−m⁴f_bulk(β)}·𝒵(m a(β)Λ), with f_bulk analytic. The bulk cancels exactly in Δ, so the zeros in D come from the universal function 𝒵(z).
- Shifting β → β + iy rotates z by the angle −(3π²/11)y (plus the two-loop correction +(51/121)·arg(β+iy), since a ∝ β^{+51/121}; hence the Wick height is y = δ*(1 + 0.157/β + …)).
- Free field (exact): 𝒵 = ∏_k(k² + m²)^{−1/2} with k = 2πj/L. The zeros lie exactly at arg(mL) = ±π/2, i.e. at Wick rotation.
- For a gapped theory, the zeros lie at |arg z| ≈ π/2 − O(log N_states/|z|), so slightly inside the Wick line.
- The zero-free domain along the weak-coupling segment is therefore at most a strip of half-width δ(β′) = δ*·(1 + O(1/β′)) with δ* = π/(2·3π²/11) = **11/(6π) ≈ 0.584**.
- A strip of half-width δ has Green's-function decay e^{−πℓ/(2δ)}. With δ = δ*: ε ≈ C_g·e^{−(3π²/11)β}·β^{51/121}. The two-loop corrections match a(β) exactly, so n₀·ε ≈ C_g L₀Λ = const.
- Criterion D28.2 requires n₀ε ≳ log n₀ ≈ (3π²/11)β, so it **fails by a factor log n₀** (≈ β).
- Conclusion (Vermutung, conditional on "zeros of 𝒵 near the Wick line"): the isotropic straight β-path is marginal.
  - It succeeds iff 𝒵 is zero-free in a cone |arg z| ≤ π/2 + η beyond the Wick line (then ε ≫ 1/n₀ exponentially). That is hypothesis H-WICK, OFFEN; free-field evidence speaks against it.
  - Otherwise it needs information beyond D28.3(i)–(iii), e.g. a non-extensive bound |G| ≤ C·n^{o(1)} on a part of D.
- This sharpens OBL-HSTART into the precise analytic form: H_start^it ⟸ [H-WICK] or [D28.2 with an improved a priori bound on G in complex β].
- Consistency checks:
  - U(1) has a transition at β ≈ 1.01. Zeros pinch the real axis there, so D is cut, matching the no-go D25.4. ✓
  - D27 (anisotropic t-path at large β_layer) fails by more: δ → 0 versus δ* here. So the isotropic path is the better continuation path.

**Refuter D28 (2026-12-11).** Verdicts: D28.1 confirmed 0.92 (exact 2D U(1) check: first non-zero defect order n², e.g. Δ₉ = 1/64 at n = 3); D28.2 confirmed 0.88; D28.3 only in weakened form 0.75; D28.4 research 0.6. Corrections, binding:
1. D28.2 sharpened: the maximum principle applied to G∘ψ/(z/r′)^n gives |Δ| ≤ K((1−ε)/(1−ε/2))^n ≤ 96M⁴n⁴R_D ε^{−1} e^{−nε/2}.
2. D28.3 corrected: "sharp up to constants" is withdrawn. In the class "Re F ≤ A on 𝔻" the extremal is −2A M⁴ z^n/(1−z^n), giving e^{−nε}. Only the necessary shape nε ≳ log(K/δ) holds, and only for the extensive information K.
3. Free field: the points arg(mL) = ±π/2, |mL| = 2π|j|, are branch points of 𝒵 (det^{−1/2}), not zeros. They block D in the same way. They are discrete, so the "strip" is an idealisation.
4. **The log loss in D28.4 is an artefact** of the extensive bound K ∝ n⁴R_D and of the 1/ε factors; it is not an obstruction of the path. Withdrawn: "the isotropic route fails by log n₀". The escape "n^{o(1)}" is also withdrawn: an O(1) bound is needed.
5. Near the crossover β ≈ 2.2, SU(2) Fisher zeros with Im β ≈ 0.1–0.2 are reported (Denbleyker et al. 2008; EXTERN, from memory, unverified). They narrow D there, which costs only a constant factor in ε.

**D28.5 Amplification theorem (BEWIESEN, Schwarz lemma).**
- Statement (refuter corr. 1–2: D ≠ ℂ simply connected, 0 ∈ D, Z_n and Z_{Mn} zero-free on D, branch of G with G(0) = 0; sharp form |Δ| ≤ C₀e^{−n·g_D(0,β)}, g_D Green function = −log r_β): if G = Δ_M(n; ·) is analytic on such a D ⊃ [0, β] with |G| ≤ C₀ on D, then |Δ_M(n; β)| ≤ C₀ r_β^n ≤ C₀ e^{−nε}.
- Proof: G∘ψ has a zero of order ≥ n at 0 (D28.1) and |G∘ψ| ≤ C₀ on 𝔻. The generalised Schwarz lemma gives |G∘ψ(z)| ≤ C₀|z|^n. ∎
- **Consequence.** H_start^it at (n₀, β) ⟸ (OBL-ZF-B): there is a D with |M⁴F_{n₀} − F_{Mn₀}| ≤ C₀ on D and n₀ε_D ≥ log(C₀M⁴/(C_Mδ_M)).
  - An O(1) bound in the complex domain is amplified to the exponentially small real bound. This is the exact strengthening of the owner's residual compensation: all orders < n, isotropic.
- [Superseded by D28.7 (refuter corr. 3); kept for the record.] Heuristic (Vermutung): D is the Wick-line strip with a gap η(β′) toward the Wick line.
  - Finite-size corrections of a gapped theory are ~ |z|³e^{−m|z|cos θ}. They stay O(1) if η(β′) ≳ 3 log|z(β′)|/(2.69 m|z(β′)|), with |z(β′)| ≈ L₀Λe^{2.69(β−β′)}.
  - η is integrable: ∫η dβ′ = O(log(L₀Λ)/(L₀Λ)). So n₀ε_D ≈ C_g L₀Λ·e^{−O(log(L₀Λ)/(L₀Λ))}, and the criterion holds for large L₀ uniformly in β, **provided** f_∞ is analytic on D (no singularities of the infinite-volume free energy within ≈ δ* of the weak-coupling axis) and the finite-size corrections of the complexified scaling function behave as for a gapped theory up to the Wick angle.
  - That is hypothesis H-WICK-B (OFFEN; it replaces H-WICK).

**D28.6 Exact 2D U(1) test of the zero locus (EMPIRISCH, exact formula + argument principle).**
- Model: S_m(β) = Σ_{r∈ℤ} I_r(β)^{A}, A = m².
- Code and results: `solver/ym_zeros_2d/main.rs` (sha 86a67385…), `results/ym_zeros_2d{,_count,_curve}.txt`.
- Method: zeros counted by the argument principle on sector boundaries (integer counts); grid minima verified by winding number 1.
- Logged prediction ("no zero below 0.4π for m ≥ 4") is **partly falsified**:
  - Zeros appear in arg β ∈ [0.5, 0.6]·π/2, |β| ∈ [0.5, 6], for m ≥ 4. Counts 1, 1, 1, 2, 3, 5 for m = 4, 6, 8, 10, 12, 16 (∝ A only roughly, from m ≥ 10; corr. 7).
  - The smallest *grid* argument is 0.582·π/2 at |β| = 2.47 (m = 6); the grid is incomplete (it missed zeros below 0.6·π/2 for m = 4, 8, 10), and the argument-principle counts are authoritative (corr. 5).
- What holds:
  - There are **no zeros at arg β < π/4** for m ∈ {2,4,6,8,10,12,16}, 0.5 ≤ |β| ≤ 20 (|β| < 0.5 not counted; refuter corr. 6).
  - Weak-coupling zeros (|β| ∈ [6, 20]) lie at arg ∈ [0.7, 1]·π/2; zeros in [0.7, 0.8]·π/2 exist for m = 8, 12, 16 (refuter corr. 4).
- Mechanism (positive control):
  - The edge zeros satisfy |ρ₁|^A ≈ 0.50–0.54 with phase ≈ π, i.e. 1 + 2ρ₁^A = 0. These are **exchanges of the dominant sector** (r = 0 ↔ ±1).
  - The edge of the zero set coincides with the curve |I₁/I₀| = 1 (first crossing 0.598·π/2 at |β| = 2.5).
  - The remaining zeros are exchanges between other sector pairs. This matches the Beraha–Kahane–Weiss accumulation theorem (stated for finite sums; here an infinite sum along A = m², so tail control is used; corr. 9): zeros of Σα_kλ_k^A accumulate where two dominant |λ_k| are equal (EXTERN, not re-read).
- Exact consequence (BEWIESEN, elementary):
  - Let D_∞ = {β : I₀(β) ≠ 0, |ρ_r(β)| < 1 for all r ≠ 0} (cut by islands around zeros of I₀). On compact, simply connected K ⊂ D_∞ with 0 ∈ K (same branch of log I₀; q = sup_{K,r≥1}|ρ_r| < 1 is attained at finitely many r because I_r ~ (β/2)^r/r!, and Σ|ρ_r|^A ≤ C_K q^{A−1}; corr. 8), S_m/I₀^A = 1 + O(sup_K|ρ|^A).
  - Hence S_m is zero-free on K for large m, and G = M² log S_m − log S_{Mm} = O(sup_K|ρ|^A). This is the 2D realisation of D28.5 with domain D_∞.

**D28.7 Flux-sector zeros in 4D: correction to H-WICK-B (heuristic derivation, Vermutung H-FLUX).**
- **Electric flux sectors exist.** *Cross-reference (overlooked connection): YM-T040 §4 (BEWIESEN structure, 2026-12-03): the periodic measure Tr(T^{L_t}P_Gauss) sums all e ∈ ℤ₂³; e = 0 needs the centre projector over temporal twists. D28.7 uses exactly this structure, and D28.8 is T040's alternative "restrict to e = 0".* The periodic 4D torus contains the electric flux sectors e ∈ ℤ₂³ ('t Hooft: Z(k = 0) = Σ_e Z(e, 0)). For e ≠ 0, Z(e, 0)/Z(0, 0) ≈ exp(−σ a² n²) on the symmetric torus of side n, up to prefactors.
- **Where the zeros sit.** By the D28.6 mechanism, zeros of Z_n appear where e^{−σa²n²} and 1 exchange dominance, i.e. where Re(σa²n²) ≈ log 3 with a phase of π (leading multiplicity 3: only |e| = 1 has weight e^{−σLT}; corr. 10).
  - Assumption: σa² continues to complex β as Λ²a² ∝ e^{−2cβ}β^{2b} (c = 3π²/11, two-loop b).
  - Then for fixed n the zeros form a comb Im β_k = arg(log 3 + (2k+1)iπ)/(2c) < π/(4c), → π/(4c) = δ*/2 ≈ 0.292 as k → ∞ (toward strong coupling); the binding k = 0 zero is at ≈ 0.229. The comb exists for Re β ≲ β_phys(n) + O(1) in the scaling window. Zero-free half-width ≤ δ*/2 (corr. 11–12).
  - The glueball line from the Wick argument (Re(m a) = 0, |Im β| → δ*) lies outside it.
- **Consequence for OBL-ZF-B.** Assumptions: H-FLUX, and a domain D ⊃ [0, β] avoiding these zeros.
  - The strip of half-width h(β′) ≤ δ*/2 · (1 + O(1/β′)) gives a harmonic measure of ε_D ≲ C·e^{−2cβ}β^{2b} ≍ (aΛ)².
  - Hence n₀ε_D ≲ C L₀Λ · aΛ → 0 as β → ∞ for fixed L₀.
  - So **no strip domain around the real β-axis anchored at β = 0 satisfies OBL-ZF-B uniformly in β**, if H-FLUX holds.
- **H-WICK-B overlooked the flux sectors.** It counted only gapped finite-size terms e^{−m|z|}; the flux terms are e^{−σ̂z²} with doubled phase. H-WICK-B is therefore **contradicted by H-FLUX** (heuristically, not proven).
- **Scope:**
  - This concerns only the isotropic β-path via Schwarz amplification on the periodic torus. It is not an obstruction to H_start (cf. the owner directive).
  - Status: H-FLUX = Vermutung. The assumptions are named: RG continuation of σ(β); flux sectors with leading multiplicity 3; no cancellation in M⁴F_n − F_{Mn}, since the zeros of Z_n and Z_{Mn} lie at different positions.

**D28.8 New route R-ETWIST (derived from D28.7; OFFEN).**
- **Projected partition function.** Replace Z_n by the projection onto e = 0: Z_n^{(0)} = 2^{−3}Σ_k Z_n(k_temporal twist). Each Z_n(k) is entire in β.
- **Expected zero-free width.** Without flux sectors, the leading competing sector is the glueball (Re(m a n) ≈ log multiplicity). The expected zero-free half-width is then δ*(1 + O(1/β)), which is exactly the H-WICK-B scenario with n₀ε ≈ C L₀Λ.
- **Transfer back to the periodic torus (corr. 13).** Z(e) ≥ 0 (reflection positivity), so with ρ_m = max_{e≠0} Z_m(e)/Z_m(0): −log(1 + 7ρ_{Mn}) ≤ Δ_M^{per} − Δ_M^{(0)} ≤ M⁴ log(1 + 7ρ_n). OBL-FLUX is needed at both n and Mn.
  - This requires a lower bound on the electric flux free energy: **OBL-FLUX** (existing node from T040: E(e) − E(0) ≥ m uniformly in L ≥ L₀, here needed as L₀·ΔE(e) ≥ log 3 + O(1)), a single-scale quantitative confinement bound F_e(L₀) ≥ log(7M⁴/δ) (cf. Tomboulis–Yaffe electric/vortex free-energy relations, EXTERN, unread; corr. 14). It is OFFEN.
- **Cross-reference D23.3/D24 (overlooked connection).**
  - H_start^it already *implies* electric-flux confinement L₀E_e ≥ log 1/(e^{η_M} − 1) (D23.3, BEDINGT on D15/D7). It also implies the twist form 1 − Re(Z_k/Z) ≤ |Z(G)|³(1 − e^{−η}) (D24, Lean `TwistAverage.lean`).
  - So OBL-FLUX is **necessary** for H_start^it in any case. R-ETWIST adds no obligation beyond what H_start^it already forces; it only separates it out.
  - Expected structure (OFFEN): H_start^it ⟺ H_start^{(0)} ∧ OBL-FLUX, up to constants.
  - Vanishing-order sketch for Z^{(0)}:
    - On a non-wrapping connected polymer the twist is locally exact (a coboundary), so it can be removed by a change of link variables. Hence the non-wrapping cumulants of Z(k) and Z(0) agree.
    - Z(k)/Z(0) − 1 starts at polymers that detect the twist. For temporal twists these are at least tubes of length n, so Δ^{(0)} also vanishes to order ≥ n.
    - **Upgraded to BEWIESEN (elementary; refuter corr. 15, independently checked).** Lift a connected support of < m plaquettes to the cover ℤ⁴ (bijection, D28.1). There the twist 2-cocycle is exact, = δs. The centre substitution U_ℓ → s_ℓU_ℓ is Haar-invariant, so the cluster coefficients of log Z_m(k) and log Z_m agree below order m. Hence log Z^{(0)}_m − log Z_m = log(2^{−3}Σ_k Z_m(k)/Z_m) = O(β^m), and Δ^{(0)} vanishes to order ≥ n.
: OBL-ZF-B^{(0)} (for Z^{(0)}) and OBL-FLUX. Both are OFFEN. D28.1 (vanishing order n) must be rechecked for twisted Z_n(k): twist plaquettes on a coclosed surface wrap the torus, so they contribute only at order ≥ n. Plausible, but not verified (OFFEN).

**D28.9 2D control of R-ETWIST (EMPIRISCH, exact formula + argument principle; prediction CONFIRMED).**
- Setup: ℤ₂ temporal-twist projection Z^{(0)} = ½(S + S^{tw}) = Σ_{r even} I_r^A (`YM_EVEN=1 z2d count`).
  - Output: `results/ym_zeros_2d_count_even.txt` (sha 701aaed4…); main.rs sha eba1aa72….
- Zero counts, Z^{(0)} vs S:
  - arg < 0.6·π/2, |β| ∈ [0.5, 6]: **0 for all m ∈ {2,…,16}** (S: 1–5).
  - arg < 0.7·π/2: 0 for m ≥ 4 (S: 2–26).
  - Weak band |β| ∈ [6, 20], arg < 0.8·π/2: 0 (S: 2, 1, 1 for m = 8, 12, 16).
- Reading: removing the odd flux sectors removes the binding r = 0 ↔ ±1 exchange zeros. The zero-free domain widens to the next exchange curve.
- This is a positive control of the D28.7 mechanism and of the R-ETWIST premise **in 2D**. It does not test the 4D glueball line.

- Refuter D28.5–D28.8 (2026-12-11): D28.5 confirmed 0.93; D28.6 confirmed 0.85 after corr. 4–9; D28.7 research 0.6 (constants corrected, mechanism sound); D28.8 prototype 0.7. Corrections 1–15 applied in place.

**D29 — Wrapping structure of the finite-volume defect (Landscape slice 1, 2026-12-11).**

*Setting.* Compact G, D ≥ 3, Wilson-type class-function action. Character expansion e^{βS(U)} = c₀[1 + Σ_{j≠0} d_j u_j χ_j(U)]; polymer gas over connected plaquette sets; log Z by Ursell clusters. "Degree" means the total number of plaquettes, i.e. the degree as a formal power series in (u_j).

**Lemma D29.0 (slab lemma, BEWIESEN).** Let X be a polymer, or the union of a cluster of polymers, whose support crosses the μ-slab {k ≤ x_μ ≤ k+1}. Then X contains ≥ 4 (μ,·)-plaquettes in that slab. *Hypotheses (refuter corr. 1):* every transverse side length is ≥ 4; on anisotropic tori a cycle can have length min(4, L_⊥). Polymers are link-connected, compatible iff link-disjoint, and have nonzero activity.
- If X does not wrap direction μ, it additionally contains ≥ 1 non-(μ,·) plaquette at each end.
- *Proof.*
  - A plaquette crossing the slab is of type (μ,ν) and contains two μ-links of the slab.
  - Every link of a polymer lies in ≥ 2 of its plaquettes, because ∫χ_j dU = 0 for j ≠ 0. Within the slab the only plaquettes containing a μ-link are of type (μ,·).
  - So the transverse graph — vertices are μ-links, edges are (μ,ν)-plaquettes — has minimum degree ≥ 2 and therefore contains a cycle. In the (D−1)-dimensional cubic torus, cycles have length ≥ 4.
  - The end cap: the transverse link at the end hyperplane must lie in a second plaquette, which cannot be of type (μ,·) on the far side. ∎

**Theorem D29.1 (leading wrapping term, BEWIESEN as a formal series; all compact G).** For D ≥ 3, n ≥ 5 and M ≥ 2:

  Δ_M(n) = D·C(D−1,2)·M^D n^{D−1} · Σ_{j≠0} u_j^{4n} + (terms of degree ≥ 4n+1).

All terms of degree < 4n vanish. For D = 4 the prefactor is 12M⁴n³.
- *Proof.*
  - (i) Clusters whose lift to ℤ^D crosses ≤ n−1 slabs in every direction project injectively with the same incidence graph, so they cancel exactly between M^D·log Z_n and log Z_{Mn}. This is the counting argument of D28.1, extended beyond k < n (refuter corr. 2).
  - (ii) The remaining terms are of three kinds: clusters that wrap on Λ_n; clusters that wrap on Λ_{Mn}; and clusters that embed in Λ_{Mn} but not in Λ_n, which have extent ≥ n in some direction.
  - (iii) By D29.0 the last kind has degree ≥ 4n+2, and clusters wrapping Λ_{Mn} have degree ≥ 4Mn. A wrapping cluster on Λ_n has degree ≥ 4n, with equality only if every slab carries exactly 4 (μ,·)-plaquettes forming a unit square (a non-contractible transverse cycle has length ≥ n ≥ 5 > 4) and no other plaquettes.
  - (iv) The link-multiplicity condition then forces consecutive squares to coincide, giving a straight tube. Clusters of ≥ 2 polymers pay ≥ 2 end caps each, so they have degree ≥ 4n+4.
  - (v) Every tube link lies in exactly 2 plaquettes, so the reps are j and j̄ on an oriented surface. The Haar integral gives d_j^{χ(tube)} = d_j^0 = 1, so the weight is u_j^{4n} (u_{j̄} = u_j for real β).
  - (vi) Count: D axes × C(D−1,2) cross-section planes × n^{D−1} positions. ∎
- **Corollary D29.2 (sharpening of D28.1).**
  - For SU(N) the β-Taylor coefficients of Δ_M(n;β) vanish below order **4n**, not just below order n.
  - For SU(2), with S = ½Tr U and fixed n ≥ 5: Δ_M(n;β) = 12M⁴n³(β/4)^{4n}(1 + O_n(β²)), using u_{1/2} = I₂/I₁ = β/4 + O(β³). The O_n constant grows at least linearly in n (boxes, tube decorations). So Δ > 0 only for β < β₀(n), and u^{4n} = e^{−n·m_sc} is leading order only. Higher j enter at β-order ≥ 8n, since u_j = O(β^{2j}) (refuter corr. 3).
- **Corollary D29.3.** The Schwarz amplification D28.5 holds with order 4n: |Δ| ≤ C₀e^{−4n·g_D(0,β)}. This is a constant factor in the exponent; the conditional verdict of D28.7 (n₀ε → 0 under H-FLUX) is unchanged.
- **Corollary D29.4 (sector structure).**
  - Tubes are contractible transversally, so the twist can be moved off them by a gauge change. The leading defect therefore lies entirely in the **e = 0 sector**: it is glueball winding, with u^{4n} = e^{−n·m_sc}, m_sc = −4 log u, the strong-coupling glueball mass. The prefactor 12n³ = n³ positions × 3 polarisations (cross-section planes) × 4 Euclidean axes.
  - Flux sheets (degree n²) carry N-ality phases under twists. Whether half-integer sheets cancel exactly in the projected log Z beyond linear order is OFFEN (refuter corr. 4); see also D30.3 (temporal projection covers only 3 of 6 planes).
- **Non-abelian deviation (BEWIESEN by example, not enumerated).** For non-abelian G there are degree-(4n+1) wrapping polymers: a tube plus one cap, with reps (j, j, j′) and j ⊗ j ⊗ j′ ∋ 0 — for SU(2), for instance, j = j′ = 1. For ℤ₂ they are forbidden. The subleading structure is therefore group-dependent; only the leading term is universal.

**D29.5 Exact verification (EMPIRISCH-exact: exact integer/rational computation, no truncation error below K).**
- Model: D = 3 ℤ₂ gauge theory. W = Σ_{closed 2-chains} t^{|S|} = ½Σ_{twists} Σ_{dual Ising} t^{#unsat}; transfer along z; u128 polynomials; exact rational log series.
- Code: `solver/ym_wrap_z2/main.rs`.
- One-directional version of D29.1: Δ_z = 2log W(a,b,n) − log W(a,b,2n) = 2(b t^{an} + a t^{bn}) + 2ab t^{4n} − 2abn t^{4n+2} + decorations.
- (3,3,5), K = 23 (`results/ym_wrap_z2_3x3x5.txt`):
  - All coefficients < 15 are **0**.
  - t^15 = **12**, t^20 = **18** and t^22 = **−90** are exactly as predicted.
  - Decorations: t^19 = 360, which equals 2 × 6 sheets × 30 bump positions; also t^21 = 600 and t^23 = 9000.
- (3,4,7), K = 31 (`results/ym_wrap_z2_3x4x7.txt`), second independent prediction: all coefficients < 21 are **0**; t^21 = **8**, t^28 = **30** (6 sheets + 24 tubes) and t^30 = **−168**, exactly as predicted. Decorations: t^25 = 336, t^27 = 672, t^29 = 11760, t^31 = 36960. Refuter checks (corr. 5):
  - The code was checked against brute-force enumeration of 2^24 gauge configurations on 2×2×2; every coefficient is identical.
  - 3×3×6: t^18 = 12 and t^22 = 432 as predicted; odd orders are 0. t^24 = 810 mixes tubes (18) with decorations (792).
  - 3×3×4: t^16 = 306 = 18 + 288.
  - Scope: transverse side 3 lies outside the hypotheses of D29.0. The model checks the one-directional mechanism, not isotropic D29.1. The isotropic check (n ≥ 5, 2^25 states) is OFFEN.
- Refuter D29: D29.0 0.85, D29.1 0.85, D29.2 0.8, D29.4 0.85 (sheet sentence 0.5), D29.5 0.92. Corrections 1–5 applied.

**D30 — Zero compensation in R_M = Z_n^{M^D}/Z_{Mn} (owner addendum, 2026-12-11).**

*Owner's identity (BEWIESEN, elementary).* A common zero β* is removable in R_M iff M^D·ord_{β*}Z_n = ord_{β*}Z_{Mn}. If R_M is holomorphic and zero-free on a simply connected D, then Δ = log R_M is holomorphic on D even when Z_n and Z_{Mn} have zeros there.

**Theorem D30.0 (no global compensation; BEWIESEN, conditional on D29.1; refuter 0.80).** For every nontrivial compact G whose action S has a character with nonzero linear u_j, and for D ≥ 3, n ≥ 5, R_M has at least one uncompensated zero or pole in ℂ. The same holds for Z^{(0)} and Z^{(00)}, since tubes are twist-invariant (corr. 1a, 1c).
- *Proof.*
  - |Z_m(β)| ≤ e^{|β|P_m max|S|}, so Z_m is entire of order ≤ 1.
  - If R_M had no zeros or poles, it would be entire and zero-free. Its order is ≤ 1, because T(r, g/h) ≤ T(r,g) + T(r,h) + O(1).
  - By Hadamard, R_M = e^{a+bβ}, hence Δ is affine.
  - This contradicts Δ = D·C(D−1,2)·M^D n^{D−1}Σ_j u_j^{4n} + … (D29.1/D29.2; corr. 1b), whose β^{4n} coefficient is nonzero. Tubes are twist-invariant (D29.4), so the same holds for Δ^{(0)} and Δ^{(00)}. ∎
- So the owner's compensation can at most hold **locally on D**, never globally.

**Theorem D30.1 (algebraic absorption of the extensive factors; BEWIESEN).**
- Write Z_m = c₀(β)^{P_m}·W_m(u(β)), where c₀ is the single-plaquette normalisation. M^D P_n = P_{Mn} gives exact cancellation: R_M = W_n^{M^D}/W_{Mn}.
- Hence every zero of c₀ that is a zero of Z, which is extensive with order ∝ P_m, is compensated exactly in the owner's sense. *Correction 2 (refuter):* zeros of c₀ are zeros of Z only if W∘u has no compensating pole there. For ℤ₂ the zeros of cosh are **not** zeros of Z: W(tanh β) has a pole of order P, so Z(iπ/2) = 2^L i^P ≠ 0. Example:
  - 2D U(1), complete zero-charge projection (all U(1) twists, keep r = 0): Z^{(full)} = I₀^A. Then R_M ≡ 1 and Δ ≡ 0. All zeros, which are the zeros of I₀ with order A resp. M²A, are compensated exactly. But this projection deletes all dynamics, since 2D has no glueballs.
- **Distinction from the ℤ₂ projection** Σ_{r even}: the ℤ₂ projection keeps the r = 0 ↔ ±2 sector-exchange zeros (D28.9). These are **not extensive** and are not compensated (D30.4b).

**D30.4 Exact data on common zeros across scales.**
- **(a) 3D ℤ₂, exact over F_p** (p = 2^61 − 1). *One-directional doubling only:* W(a,b,n)² versus W(a,b,2n), not the isotropic R_M with exponent M³. All n ≤ 4, which is below the n ≥ 5 hypothesis; sides 1 and 2 are degenerate (corr. 3a, 3e). Leading coefficients of W are 1, so gcd = 1 over F_p implies gcd = 1 over ℚ.
  - Code and data: `solver/ym_zero_comp/main.rs`, `results/ym_zero_comp_z2.txt`.
  - **Tori 2×2×{2,3,4} and 2×3×2** (n versus 2n): gcd(W_n, W_{2n}) = 1, and both are squarefree. There is **no common zero at all**; the sector zeros are never compensated. The prediction is confirmed.
  - **Tori 3×3×{1,2} and 2×3×1** have frustration factors (2×2×3 and 2×3×2 do not, so it is not simply odd side lengths; corr. 3d):
    - (1+t): since 1 + tanh β = e^β/cosh β, this is **never a zero of Z** (corr. 3c).
    - (1+t²): zeros of Z at the finite, purely imaginary points β = ±iπ/4 mod iπ, at distance π/4 from the real axis (corr. 3b).
  - Their compensation is irregular:
    - 3×3, n = 2: ord_{1+t} is 2 and 4. Formally M·ord = ord, but this is physically void, since it is not a zero of Z. ord_{1+t²} is 2 and 0, so it is **not** compensated.
    - 3×3, n = 1: ord_{1+t} is 7 and 2; not compensated.
  - After removing these factors the remainders are coprime across scales in every case. Refuter: the numbers are confirmed by brute-force F₂ cycle-space enumeration and exact ℚ gcds (0.92). The isotropic test gcd(W(2,2,2)⁸, W(4,4,4)) is OFFEN.
- **(b) 2D U(1), Newton-refined zeros of S_m (m = 3…6):** |S_{2m}/I₀^{4A}| is between 0.79 and 2.9 at all of them. There are no common zeros, both with the ℤ₂ projection and without (`results/ym_zero_common_u1{,_even}.txt`; grid incomplete).
- **Status:** EMPIRISCH-exact for (a) on the listed tori, EMPIRISCH for (b). Pointwise compensation of the sector zeros does **not** occur in any tested case.

**Theorem D30.2 (zero-tolerant amplification; BEWIESEN, given D23.1 and D29.1).** Assumptions:
- φ is holomorphic on a simply connected D ∋ 0, β_* (β_* > 0), with φ(0) = 0 and φ = f_∞ on [0, β_*] (analytic continuation of the infinite-volume free energy per site).
- Y_m := Z_m e^{−m^D φ} and H := Y_n^{M^D} − Y_{Mn}.

Then:
- H is holomorphic on D. Zeros of Z_n and Z_{Mn} in D are **allowed**.
- H vanishes to order ≥ 4n at 0, because H = e^{−(Mn)^Dφ}Z_{Mn}(e^{Δ} − 1) and Δ = O(β^{4n}).
- With C₁ := sup_D(|Y_n|^{M^D} + |Y_{Mn}|): |H(β_*)| ≤ C₁e^{−4n g_D(0,β_*)}.
- By D23.1 (E = X + C ≥ 0), Y_{Mn}(β_*) = e^{E(Mn)} ≥ 1. Hence |Δ_M(n;β_*)| ≤ 2C₁e^{−4n g_D(0,β_*)} whenever C₁e^{−4n g_D(0,β_*)} ≤ 1/2. ∎ *Further assumptions (corr. 4a, 4b):* D is hyperbolic with a Green function (bounded or regular, D ≠ ℂ); C₁ < ∞; β_* ≥ 0 lies in the range of D20/D23.1. Refuter 0.82. *Lean:* the real final step (|log(A/B)| ≤ 2|A−B| for B ≥ 1, |A−B| ≤ ½) and the prefactors 12 and 3 are certified in `formal/YM001/ZeroTolerant.lean` (Lean 4.35 + Mathlib, no `sorry`). The Schwarz/Green-function part is not formalised.
- **Consequence.** H_start^it ⟸ **OBL-AN** ∧ **OBL-UB**:
  - OBL-AN: f_∞ continues holomorphically to D.
  - OBL-UB: an **upper** bound sup_D(|Y_{n₀}|^{M⁴} + |Y_{Mn₀}|) ≤ C₁ with C₁e^{−4n₀g_D} ≤ min(1/2, C_Mδ_M/(2M⁴)). Then |Δ| ≤ C_Mδ_M/M⁴ (corr. 4d).
  - OBL-AN is false for 4D U(1) beyond its phase transition and doubtful for SU(N ≥ 5) bulk transitions. Its scope is SU(2), SU(3) on D (corr. 4c).
- Compared with OBL-ZF-B, no lower bound (zero-freeness) is needed, only non-extensive growth of the normalised partition functions. This is the quantitative form of the owner's absorption idea: the entire function H absorbs every zero, without pointwise compensation. OBL-ZF-B is kept; OBL-UB is an alternative sufficient obligation.

**D30.3 Correction to D28.8: temporal projection is insufficient in 4D (BEWIESEN, topological).**
- A temporal twist k_{0i} weights a closed sheet S with z^{I(dual(0i), S)}, where I is the intersection number in T⁴. The dual of (0,i) is the (j,l)-plane, which meets only (0,i)-sheets.
- So Z^{(0)} = 2^{−3}Σ_k Z(k) removes only the half-integer sheets in the **3 temporal planes**. The **3 spatial planes** keep their sheets of weight e^{−σL²}, and with them the flux-comb zeros of D28.7.
- The 2D test D28.9 could not see this, since 2D has only one plane.
- **Correct object: the full centre projection Z^{(00)} = 2^{−6}Σ_{k,m}Z(k,m) = 2^{−3}Σ_m Z(e=0, m).** It removes all half-integer sheets in all 6 planes; tubes and integer-j sheets remain.
- The vanishing order ≥ 4n carries over (cover-lift argument of D28.8 applied to all twists).
- **Transfer back to the periodic Z (corrected OBL-FLUX):**
  - log Z − log Z^{(00)} = log[Σ_e Z(e,0)/Z(0,0)] − log[2^{−3}Σ_m Z(0,m)/Z(0,0)].
  - It needs **OBL-FLUX-E** (electric: F_e large) and **OBL-FLUX-M** (magnetic: F_m small), each at n and Mn.
  - Convention: Z(e,m) = N^{−3}Σ_k ω^{e·k}Z(k,m), with N in place of 2 for SU(N). OBL-FLUX-E is necessary (BEDINGT, D23.3). OBL-FLUX-M is necessary only for its pure-m components (D24 + axis symmetry). Its full form needs the mixed Z(k,m) contained in Z(0,m) and is **OFFEN** (refuter corr. 5; D30.3 prototype 0.75).
  - Expected structure (Vermutung): H_start^it ⟺ H_start^{(00)} ∧ OBL-FLUX-E ∧ OBL-FLUX-M, up to constants.

**H-WICK-UB^{(00)} (Vermutung, replaces H-WICK-B for the corrected object).**
- For Z^{(00)} the competing terms are glueball windings.
- On the Wick domain, shrunk by an integrable gap η(β′) = O(log(L₀Λ)/(L₀Λ)), with Re(T_phys) ≥ κ/m: |Y^{(00)}| ≤ exp(M⁴·O(1)). This is the "thermal" bound Y ≈ Tr e^{−(H−E₀)T} at complex T.
- Then n₀g_D ≈ C_g L₀Λ, and OBL-UB^{(00)} is satisfiable for large L₀.
- On the periodic torus, by contrast, the sheets give |Y| ≲ exp(3e^{σL₀²}) on the Wick domain, so OBL-UB fails for large L₀ (consistent with D28.7).
- Status: Vermutung (refuter 0.8). Named assumptions:
  - OBL-AN on the Wick domain.
  - The thermal bound at complex T, although the complex-β transfer matrix is non-normal, so |Tr e^{−HT}| ≤ Tr e^{−Re(H)T} is not available (corr. 6a).
  - The match between the E₀T normalisation and m^Dφ, i.e. the Casimir term at complex β (corr. 6c).
  - "OBL-UB fails on the periodic torus" is itself Vermutung (corr. 6b).

**D30.5 — Isotropic zero compensation W(2,2,2)⁸ versus W(4,4,4) (3D ℤ₂, M = 2, D = 3; 2026-12-11).**
- **Computation.**
  - Solver: `solver/ym_iso_comp` (orbit-reduced exact trace over F_p, p = 2⁶¹−1, under twisted translations U_x, U_y and the global flip F).
  - Orbit counts: 2108 for the untwisted sector, 2068 for each twisted sector.
  - Factorised transfer application with no dense matrix; 73.5 min wall time, 4 threads.
  - Outputs: `results/ym_iso_W444.txt` (degree 192) and `results/ym_iso_comp_gcd.txt`.
- **Controls.**
  - W(2,2,2) matches brute force.
  - W(4,4,4)(1) ≡ 2⁶⁶ (mod p), where 2⁶⁶ = |Z₂(T³₄; ℤ₂)|, since dim Z₂ = rank ∂₃ + b₂ = 63 + 3.
  - W(4,4,4)(−1) ≡ 2⁶⁶.
  - W(4,4,4) is palindromic and all odd coefficients vanish.
- **Result (BEWIESEN, exact).** gcd(W(2,2,2), W(4,4,4)) = 1 over F_p, and both polynomials are squarefree mod p.
  - Both are monic integer polynomials whose degree is preserved mod p. A common factor over ℚ would reduce (Gauss) to a common factor mod p, and a repeated factor to a vanishing discriminant mod p.
  - Hence **gcd = 1 over ℚ, and W(4,4,4) and W(2,2,2) are squarefree over ℚ.**
  - Also W(±1) ≠ 0, so every zero t* of W gives a zero of Z at β = artanh t*.
  - Consequently R₂ = Z₂⁸/Z₄ has 24 distinct zeros of order 8 and 192 simple poles. **There is no compensation at all; the compensation condition 8·ord = ord fails at every zero.**
  - The prediction (gcd = 1, prior 0.8; W(4,4,4) squarefree, prior 0.85) is CONFIRMED. D30.4 extends from one-directional doubling to isotropic doubling.
- **Scope (owner correction 2026-12-11).** D30.5 proves coprimality for **exactly this computed pair**: 3D ℤ₂, n = 2 → 4, M = 2. It is **not** a universal impossibility of cancellation across all scales (n, M), dimensions or groups. Compensation at larger n, other M, in 4D, or for SU(2)/SU(3) remains **OFFEN**. Together with D30.4, the ℤ₂ data merely show that compensation is not generic in this control. OBL-ZF-B^(0) and the compensation route both stay open in general.

**D31 — Exact coefficient laws of the flux-sheet sector (symbolic regression on exact data, 2026-12-11).**
- **Data.** Exact rational series of Δ_z for 3D ℤ₂, slice 3×3, n = 3…8 (`results/ym_wrap_z2_3x3_scan.txt`, solver `ym_wrap_z2`). c_k denotes the coefficient of t^{3n+k}.
- **Method.** Polynomial ansatz in n, fitted on two n (n = 6 tube-subtracted where it collides; refuter corr. 3) and tested on the remaining n (held-out). At collisions with tube or box terms (4n, 4n+2), the D29 terms are subtracted first.

| law | fit | held-out check | derivation |
|---|---|---|---|
| c₀ = 12 | – | n = 3…8 ✓ | 2 × 6 flat sheets (D29.5) |
| c₄ = 72n | n = 5, 6 | n = 7, 8 ✓; n = 4: 306 − 18 (tubes) ✓ | single bump on either side: 2A per sheet, A = 3n; × 12 |
| c₆ = 12n(n+5) | n = 5, 6 (n = 6: 810 − 18) | n = 7, 8 ✓; n = 4: 432 − 72 (box) = 360 ✓ | step pairs 12n(n−1) + [two-plaquette bumps 4A − cube Ursell 2A] = 72n ✓ (fully derived) |
| c₈ = 360n² | n = 5, 6 (n = 6: 12852 + 108 box) | n = 7, 8 ✓ (n = 8: 23058 − 18) | two single bumps give 18n² per sheet unit (2A²); **12n² per unit unexplained (OFFEN)** |
| c₉ = 4n(n−1)(n+4) | n = 6, 8 | n = 7: 1722 + 126 (box) = 1848 ✓ | helical sheets (3 unit steps, y-size 3) 4n(n−1)(n−2) ✓; residual 24n(n−1) OFFEN |

- **Status.** The laws are EMPIRISCH-exact for n = 4…9: exact data and exact held-out hits, but not proved for all n. c₄ and c₆ are derived by hand enumeration (bumps 2A; step pairs n(n−1); domino bumps 4A; cube Ursell −2A, incompatibility = shared plaquette). The data match for n = 4…9, but completeness of the enumeration is not machine-checked: **BEDINGT** (refuter corr. 4). c₈ and c₉ are only partly derived.
- **Held-out n = 9 (refuter, predictions fixed before the run, `wrap 3 3 9 36`).** Predicted and observed: t²⁷ = 12, t³¹ = 648, t³³ = 1512, t³⁵ = 29160, t³⁶ = 3744 + 18 (tube) = 3762, and no further terms; 5/5 hits. Also collision-free: c₉(n = 4) = 384 ✓.
- **Deviations at small n (recorded, not hidden).**
  - n = 3: c₆ = 360 (law 288), c₈ = 3456 (law 3240), c₉ = −390 (law 168). The laws hold only from n = 4 on.
  - n = 5: c₉ = 1260 against 720 from the law. This is a collision with an unnamed (4n+4) term with residual 540. Candidate 72n+180 fits n = 4, 5 (Hypothese, untested).
- **Hypothese for the 12n² residual in c₈.** Step pairs with one kinked step line: winding paths of length 5 in the period-3 direction, 6 variants per line position, giving 2·6·n(n−1) per sheet. Probe: enumerate the t^{A+8} surfaces on the 3×n sheet.
- **Meaning.** Δ's sheet part = 2Σ_{sheets} t^{A}(1 + 2A t⁴ + (A·… ) t⁶ + …) is the surface-tension expansion of the electric-flux free energy: F_e = −A log t − 2A t⁴ − … This is the strong-coupling side of OBL-FLUX-E. Helical sheets (odd orders) are flux sheets winding in the transverse direction, a topological correction specific to the transverse size.
- **Negative control for OBL-AN.** 3D ℤ₂ has a genuine phase transition on the real t-axis. OBL-AN therefore *must* fail there for domains crossing t_c. Any method that "proves" OBL-AN without using non-abelian structure is refuted by 3D ℤ₂ (cf. Maxwell/U(1) controls). Recorded as a constraint on proof routes.

**D32 — Holomorphic (bilinear) versus Hermitian bounds for OBL-UB (2026-12-11).**
- **D32.1 (EMPIRISCH, exact transfer, f64; corrected after refuter KILL of the first version).** The first solver version applied VK instead of the symmetric T, so it computed Tr[(VK)ⁿ(KV)ⁿ] and not Z₂ₙ. ~~κ = 0.00306, 0.0118, 0.0251, 0.0841, 0.194; κ ≈ 1.9 (Im t)²~~ — withdrawn. The corrected solver uses T = V^{1/2}KV^{1/2}; control `YM_CHK=1`: Σ(Tⁿ)²_{xy} = Tr T²ⁿ agrees to 10 digits. Setup: 3D ℤ₂ (dual Ising, untwisted sector), complex t, factorised application of T. Compare Z_{2n} = Σ_{x,y}(Tⁿ)_{xy}² (holomorphic) with Z_{n,n}(t,t̄) = Σ|Tⁿ_{xy}|² ≥ |Z_{2n}| (RP).
  - log R/(ab) is **independent of n** (n = 4, 6 agree to ≤ 1e-6 relative on 3×3 and 3×4).
  - It converges in the slice: 3×3 → 3×4 changes κ by 4e-3 relative at arg 0.1 and < 2e-3 otherwise. Width-2 slices deviate by 10–20 %.
  - |t| = 0.4, slice 3×4: κ = 1.779e-3, 1.134e-2, 1.494e-2, 1.103e-3 at arg t = 0.1, 0.3, 0.6, 1.0. Refuter 3×3: 6.25e-3 at arg 0.2.
  - So κ ≈ 1.1 (Im t)² for small arg, and κ is **not monotone** in arg: there is a maximum near arg ≈ 0.6 and it is small again at arg 1.0.
  - Data: `results/ym_petermann_sym.txt` (corrected); `results/ym_petermann.txt` is superseded (VK version).
  - Reading: R is the squared Petermann factor (ψ₀^†ψ₀)² of the vacuum, with bilinear normalisation ψ₀ᵀψ₀ = 1. It is extensive in the *spatial* volume.
- **D32.2 (BEWIESEN for the free field).** Take a mode whose ground-state quadratic form is β·Ω with real, β-independent Ω (kinetic and potential terms both scale with β; refuter corr. 6), and ψ_β = (β/π)^{1/4}e^{−βq²/2} (holomorphic, ∫ψ_β² = 1). Then ∫|ψ_β|² = (cos arg β)^{−1/2}. Hence log R = −N_modes·log cos(arg β) ≈ N_modes (arg β)²/2.
  - **Vermutung (BEDINGT, Gaussian only; refuter corr. 7):** for 4D SU(N) at weak coupling, N_modes ≈ 2(N²−1)L³ physical modes (L = spatial side). The Cauchy–Schwarz comparison Z_{n,n} ≥ |Z₂ₙ| would then give OBL-UB only on |arg β| ≲ L^{−3/2}. Compactness, zero modes/torons, gauge projection and interactions are ignored, and this concerns only that comparison, not every RP bound.
  - Minimal obstruction structure: OBL-UB needs the holomorphic structure; this confirms the owner's instruction to use bilinear squares.
- **D32.3 (BEWIESEN; Lidskii).** Facts:
  - The Wilson transfer matrix T(β) = V^{1/2}K_βV^{1/2}P is trace class for every complex β. K_β is diagonal in the Peter–Weyl basis with per-link eigenvalues ĉ_j(β) that decay super-exponentially, so Σd_j²|ĉ_j| < ∞. V^{±1/2} and P are bounded.
  - Lidskii then gives **Z_n(β) = Σ_k λ_k(β)ⁿ exactly, without normality.**
  - On D with a dominant λ₀ ≠ 0, this yields the holomorphic split Y_n = e^{C(n;β)}·Σ_k(λ_k/λ₀)ⁿ, with C(n;β) = n(log λ₀ − n³f) the holomorphic Casimir term (continuation of D23.1, E = X + C).
  - Consequence: **OBL-UB ⟸ OBL-UB-spec**, which has two parts:
    - (i) Re C(n;β) ≤ c₁ on D (complex Casimir bound);
    - (ii) Σ_k|λ_k(β)/λ₀(β)|^{n} ≤ c₂ on D, a **complex mass gap with counting** at spatial size L₀.
    - Both are needed at n = n₀ **and** n = Mn₀ (OBL-UB bounds |Y_{n₀}|^{M⁴} + |Y_{Mn₀}|), with e^{M⁴c₁}c₂^{M⁴} + e^{c₁′}c₂′ ≤ C₁ (refuter corr. 10).
    - Extra hypotheses for holomorphy of C (corr. 9): f continues holomorphically on D, D is simply connected, and λ₀ is simple and nonzero on D.
    - Scope (corr. 12): periodic Z_n contains all electric-flux sectors (P projects onto periodic gauge transformations) and only m = 0.
  - The identity Z_n = Σλ_kⁿ is a theorem and needs no normality. The open content moves to (i) and (ii); (ii) is the modulus form of the thermal bound (refuter D30 corr. 6a; D32 corr. 11).
  - **Heuristic analogy only (corr. 13):** zeros of Z_n where the dominance of |λ_k| changes (Beraha–Kahane–Weiss). BKW needs a fixed T and time → ∞; the zeros of D28.6/D30.4 are on cubic tori where T changes with n.
- **Status.** D32.1 EMPIRISCH (corrected). D32.2: the Gaussian identity is BEWIESEN; its 4D consequence is a Vermutung. D32.3: the Lidskii identity is BEWIESEN; the split is BEDINGT on the hypotheses of corr. 9. OBL-UB-spec (i) and (ii) are OFFEN; they refine OBL-UB, which is kept.

**D33 — Non-normality and eigenvalue conditioning of the complex transfer matrix (2026-12-11).**
- **Solver.** `solver/ym_spec_ns` builds the dense symmetric T = V^{1/2}KV^{1/2} (3D ℤ₂, dual Ising, slice up to 3×3; optional twist / flip-parity blocks via `YM_TW`). It computes the full complex spectrum with Householder–Hessenberg and Wilkinson-shifted QR, eigenvectors by inverse iteration, and Petermann factors K_k = (ψ^†ψ)²/|ψᵀψ|².
  - Control: Σλ = Tr T and Σλ² = Tr T² agree to ≤ 3e-12 relative.
  - Control: the even and odd parity blocks together give the full spectrum.
  - Data: `results/ym_spec_ns_3x3.txt`, `results/ym_spec_weyl.txt`.
- **D33.1 (BEWIESEN, elementary; the O(ρⁿ) constant carries Petermann-type factors that are exponential in ab).** Let T be complex symmetric and diagonalizable with ψ_kᵀψ_k = 1. Then:
  - Tⁿ = Σλ_kⁿψ_kψ_kᵀ;
  - Z_{n,n} = ‖Tⁿ‖_F² = Σ_{j,k}(λ_jλ̄_k)ⁿ|ψ_k^†ψ_j|²;
  - the diagonal terms are |λ_k|^{2n}K_k.
  - Suppose the two dominant eigenvalues lie in different sectors of a real orthogonal symmetry F commuting with T, so the cross term vanishes. Then Z_{n,n}/|Z_{2n}| = (K₀ + K₁|λ₁/λ₀|^{2n})/|1 + (λ₁/λ₀)^{2n}| + O(ρⁿ).
- **D33.2 (EMPIRISCH, confirms D32.1 structurally).** On the 3×3 slice at |t| = 0.4, ln((K₀+K₁)/2) equals 9κ from D32.1:
  - arg 0.1: 0.016070 vs 0.016076;
  - arg 0.3: 0.10214 vs 0.10214;
  - arg 0.6: 0.13451 vs 0.13451;
  - arg 1.0: 0.009946 vs 0.009946.
  - **Refuter D33 corr. 2–3: this is a consistency check, not independent confirmation.** Given D33.1, R(n) = (K₀+K₁|r|^{2n})/|1+r^{2n}| identically. The finite-n κ equals ln K̄/(ab) with K̄ = (K₀+K₁)/2; ln K₀ and ln K₁ differ by 4 % at arg 0.1. Only for n ≫ 1/(1−|r|) ≈ 2700 does κ → ln K₀/(ab).
  - Content that stands: **the Hermitian/RP loss is the doublet-averaged squared condition number of the vacuum eigenvalues, ≈ e^{ab·κ}, i.e. non-normality exponential in the spatial volume.**
  - The vacuum is a flip doublet: |λ₁/λ₀| = 0.9996 on 3×3, the tunnelling splitting of the dual-ordered (confined) phase. K₀ ≈ K₁.
- **D33.3 (BEWIESEN; Weyl majorant, EMPIRISCH loss).** Weyl's inequality gives |Z_n| ≤ Σ|λ_k|ⁿ ≤ Σσ_k(T)ⁿ = Tr|T|ⁿ, a positive-operator bound for OBL-UB.
  - Its loss ln(σ₀/|λ₀|) is paid **per time slice**. It is extensive in ab: on 3×3 at |t| = 0.4, ln(σ₀/|λ₀|)/(ab) = 8.7e-4, 5.6e-3, 7.7e-3 at arg 0.1, 0.3, 0.6, and 2×3 gives 5.7e-3 at arg 0.3.
  - So the total loss is e^{n·ab·η}, a space-time volume loss.
  - **Ranking of routes to OBL-UB.**
    - The Weyl/Schatten majorant loses e^{η·vol₄}: unusable.
    - Cauchy–Schwarz/RP loses e^{κ·vol₃}: usable only for |arg β| ≲ L^{−3/2}.
    - The Lidskii sum Σ|λ_k|ⁿ (D32.3) has **no conditioning loss**.
  - Hence OBL-UB-spec (ii) is the only loss-free route. It needs eigenvalue *moduli* only (complex mass gap with counting), not eigenvectors.
- **D33.4 (EMPIRISCH, OBL-UB-spec (ii) on small slices).** On 3×3 at |t| = 0.4, S_n = Σ|λ_k/λ₀|ⁿ ∈ [1.990, 1.999] for n = 4, 16 and all arg tested.
  - The value 2 is the flip doublet. In W (gauge-invariant partition function) only the flip-even block enters, W = Σ_{hx,hy}Tr(T_hⁿP_even) (D35), so in the *untwisted* even block S_n ≈ 1 + O(t^{4n}). The twisted blocks of W add ≈ 6|t|^{3n} (refuter corr. 4).
  - The complex gap above the doublet is |λ₂/λ₀| ≈ 0.024–0.028.

**D34 — Structure theorem for the flux-sheet coefficients (replaces the manual counting of D31; 2026-12-11).**
- **Exhaustive data.** `wrap 3 3 n K` is an exact transfer-matrix enumeration, extended to n = 3…17 (`results/ym_wrap_z2_3x3_scan_ext*.txt`). A rerun with overflow checks (`-C overflow-checks=on`) is in `results/ym_wrap_z2_3x3_certified.txt`.
  - All D31 laws hit at n = 10…17: c₄, c₆, c₈, c₉ at 8 new n each; n = 17 entered no fit, and 7/7 coefficients hit exactly.
- **New laws (EMPIRISCH-exact, then lifted below).**
  - c₁₀ = 72n(n+15)(n−2): fitted on n = 11, 12, 13; hits held-out n = 7, 9, 14, 15, 16, 17; n = 8 and 10 hit after the box (−18n) and tube (18) subtractions.
  - c₁₁ = 72n²(n+1): fitted on 6, 8, 10, 12; hits 11 (tube), 9 (box −162), 13…17.
  - c₁₂ = 3n⁴ + 1362n³ + 225n² − 5934n: fitted on 11, 13…16; hits 7, 9, 10 (box), 12 (tube), 17.
  - Collision residues, recorded: (4n+4)-term at n = 4…8 = 468, 540, 702, 882, 1080; c₁₀(5) has +72 at t^{4n+5}; (4n+6)-term at n = 4 is −648 and at n = 6 is −2880.
- **D34.1 (spectral lemma; BEWIESEN after refuter corr. 6–8).** Elementary proof for real t ∈ (0,1):
  - K = ⊗(1+tX) is positive definite with ‖K‖ = (1+t)^{ab}, so 0 ≤ T ≤ (1+t)^{ab}V and, by Courant–Fischer, λ_k(T) ≤ (1+t)^{ab}λ_k(V) on each block.
  - λ₀ ≥ ⟨e|T|e⟩ ≥ 1 for the even uniform state e.
  - Hence the non-wall twisted eigenvalues are ≤ 1.9t⁵, the non-vacuum untwisted ones ≤ 1.9t⁴, and the (1,1)-block eigenvalues ≤ 1.9t⁶.
  - The remainder Tr(T_hⁿP_even)/λ₀ⁿ − t^{3n}Σ_pρ_pⁿ is analytic at 0 (λ₀ and ρ_p are simple isolated eigenvalues at t = 0) and O(t^{4n}) on (0,ε), so its Taylor coefficients below 4n vanish.
  - The range k < n is sharp: the tube term 18 appears exactly at k = n.
  - Half powers are moot: intra is odd for every state in the hx = 1 block and even in the others.
  - Earlier formulation, kept for reference:
  - W(n) = Σ_{hx,hy}Tr(T_hⁿP_even) (dual Ising, transfer along z).
  - In the hx = 1 (hy = 1) even block, the minimal-intra states are the 3 domain-wall positions, intra = 3 = wall length.
  - t^{−3}VK_h is polynomial in t and equals the rank-3 wall projector at t = 0. VK is similar to T and has the same spectrum, with integer powers of t.
  - The twisted translation has order 3 on the even block (U³ = F = +1). Each ℤ₃ momentum sector therefore contains a *simple* eigenvalue 1 of t^{−3}VK_h at t = 0, hence an analytic branch ρ_p(t), ρ_p(0) = 1.
  - All other eigenvalues: untwisted excited states have intra ≥ 4, so (λ/λ₀)ⁿ = O(t^{4n}). Excited wall states are O(t^{4n}). The (1,1) block has intra ≥ 6.
  - The rest of the trace is O(t^{4n}) by a Cauchy estimate on the analytic complement projection. Cross terms in log are O(t^{6n}), and the W(2n) part contributes only from t^{6n}.
  - **Hence, for k < n: c_k(n) = 2Σ_{orient}Σ_{p∈ℤ₃}[t^k]ρ_p(t)ⁿ exactly.** With ρ_p = e^{B_p}, [t^k]e^{nB} = Σ_j nʲ/j![t^k]Bʲ is a polynomial in n of degree ≤ k/ord(B).
- **D34.2 (ord B = 3, from data plus reality; uses ρ₁ = ρ₂ real for real t, by real symmetric T and reflection, refuter corr. 9).**
  - c₂ ≡ 0 gives Σb₁ = 0 and Σb₁² = 0; for real t, T is real symmetric, so the b's are real and b₁ ≡ 0.
  - The proven c₄ law (degree ≤ 4, determined by n = 5…17) has no n² term, so Σb₂² = 0 and b₂ ≡ 0.
- **D34.3 (laws lifted; BEDINGT on D34.1 and the certified enumeration).** By D34.1 and D34.2, c_k(n) for n > k is a polynomial of degree ≤ k/3. The exact data at n = k+1…17 determine it uniquely:
  - c₉ needs 3 points, 8 available. c₁₂ needs 4 (the n⁰ term vanishes), with n = 13…17 available: one overdetermined check (refuter corr. 10).
  - c₁₂ was originally also fitted with n = 11 (n ≤ k); this is harmless because the residue there is 0. The theorem range is n = 13…17.
  - Unrecorded residue: c₁₁(5) = −1980.
  - So c₀ … c₁₂ are **theorems for n > k**, conditional on D34.1 being refuter-clean and on the overflow-checked rerun reproducing the data.
- **Certification (done).** `wrap_chk` (`-C overflow-checks=on`, n = 5…17, `results/ym_wrap_z2_3x3_certified.txt`) ran without panic. All 109 coefficients are identical to the unchecked runs. In the range k < n, 72 of 72 law checks are exact, with no collisions (collisions need k ≥ n). The certification condition of D34.3 is met; D34.3 now rests only on D34.1.
- **D34.4 (effective ℤ₃ interface band; exact identification).** Write B_p(t) = Σ_m(α_m + β_m·2cos(2πp/3))t^m, the complete ℤ₃ basis given reflection symmetry. Solving order by order from the laws (`solver/ym_wrap_z2/eff_band_fit.py`, exact rationals) gives:
  - B_p = 2c t³ + 6t⁴ + 12c t⁵ + (5+c)t⁶ + 12c t⁷ + 0·t⁸ + (−4/3 − 66c)t⁹ + (−180 + 2cβ₁₀)t¹⁰ + (2cβ₁₁)t¹¹ + (−989/2 + 2cβ₁₂)t¹², with c = cos(2πp/3).
  - **β₁₀, β₁₁ and β₁₂ are not determined by c₀…c₁₂** (refuter corr. 11; `eff_band_fit.py` leaves them at 0). Spectral estimate at p = 0 (refuter, EMPIRISCH): 2β₁₀ ≈ −24, 2β₁₁ ≈ −398. β₃ = 1: magnitude from c₆n², sign from Perron–Frobenius.
  - Reading: the interface hops with amplitude t³ (a step costs one wall of length 3); bumps give 6t⁴.
  - **Overdetermination: 5 independent coefficients are predicted and hit** — c₉n³ = 4, c₁₀n³ = 72, c₁₁n³ = 72, c₁₂n⁴ = 3, c₁₂n³ = 1362.
  - **Independent spectral check:** the top eigenvalue of the twisted even block divided by λ₀ gives log(ρ₀/t³) − B₀(t). The residual is −6.9e-9 at t = 0.1, −1.9e-10 at t = 0.07 and −4.2e-13 at t = 0.04 (refuter), scaling as **t¹⁰**: it is the undetermined β₁₀ term. Orders t³…t⁹ are confirmed spectrally; before the correction of b₇ the residual was O(t⁷).
  - Reading (refuter corr. 12): given D34.1 and reflection symmetry, any (B₀, B₁ = B₂) can be written as α + 2βc. The 5 hits test the exponential structure of D34.1 with multiplicities 1 + 2, not a separate band physics. The term 'effective interface band' is descriptive only.
- **Meaning for OBL-FLUX-E.** The sheet (electric-flux) part of the defect is *exactly* the trace of the n-th power of a finite effective interface transfer matrix. The electric-flux free energy is −log of its top eigenvalue: σ(t) = −(1/b)log(t^bρ₀(t)) per unit wall. This is the D35 object.
- **Status.**
  - D34.1 BEDINGT: standard Kato and Cauchy arguments, not yet refuted. D34.2 BEWIESEN given D34.1. D34.3 BEDINGT on D34.1 and certification. D34.4 EMPIRISCH-exact. D31's manual-count status is superseded.
  - Provenance: the identification of flux sheets with twisted-sector transfer eigenvalues is standard (interface tension from transfer matrices, e.g. Ising interface/'t Hooft-loop literature; not re-read here, EXTERN). The polynomial-degree theorem and the effective ℤ₃ band fit: no prior source searched (ungesucht).

**D35 — Flux sectors as transfer-matrix blocks; BKW zero loci in the slab; complex interface tension (2026-12-11).**
- **D35.0 (BEWIESEN, exact bookkeeping).** Dual Ising with twists h = (hx, hy, hz) and transfer along z gives:
  - W(a,b,n) = ½Σ_hΣ_σ = Σ_{hx,hy}Tr(T_hⁿP_even), where P_even = (1+F)/2 and F is the global flip.
  - By the 't Hooft Fourier relation between dual twists and gauge flux sectors:
    - the electric fluxes e_x, e_y are the twisted blocks T_h (sheets parallel to z);
    - the insertion of F weights the c_xy sheet class (sheets perpendicular to z), the Fourier conjugate of m_z. ~~e_z~~ is a mislabel: with z as time there is no e_z sector (refuter corr. 13);
    - the magnetic flux m_z is the flip-*odd* block: Z(m_z = 1) ∝ Σ_hTr(T_hⁿP_odd).
  - So OBL-FLUX-E and OBL-FLUX-M are statements about eigenvalue *ratios* of explicit finite blocks: (max_{all momenta}|λ_tw|/λ₀)ⁿ and (λ_odd/λ_even)ⁿ.
  - The wrapping tubes of D29.1 are the glueball branches (λ_g/λ₀)ⁿ of the untwisted even block. The 1×1 tube is the smallest glueball, ratio ∝ t⁴ (D34.1).
- **D35.1 (BKW in the slab; theorem plus EMPIRISCH map).** For a *fixed* slice a×b and n → ∞, T_h is fixed, so Beraha–Kahane–Weiss applies (EXTERN; for algebraic eigenvalue branches use the Sokal-type local version away from branch points). The zeros of W(a,b,n) accumulate exactly on the curves where the two largest *distinct* eigenvalues of ⋃_h even blocks are equimodular, and on isolated points where the dominant amplitude vanishes.
  - Dominance map (`spec` with `YM_BKW`, symmetry degeneracies merged; `results/ym_bkw_slab_{2x2,2x3,3x3}.txt`).
  - The untwisted vacuum dominates for **all arg t ∈ [0, π/2] at |t| ≤ 0.55 (2×2, 2×3) and |t| ≤ 0.55 (3×3, coarse grid)**. The first takeover by twisted sectors is at |t| = 0.575 (2×2, 2×3) and 0.60 (3×3), near arg 0.2–0.4.
  - So slab zeros are absent, asymptotically in n, from a disc of radius ≈ 0.55: a coarse-grid statement (Δr = 0.05) on 3 slices, not an established fact (refuter corr. 14).
  - Within the untwisted block the map *does* resolve the vacuum dominance. On the grid |t| ≤ 0.55, max |λ₂|/|λ₁| over all distinct eigenvalues of all even blocks is 0.77 (2×2), 0.84 (2×3) and 0.51 (3×3). So the vacuum is strictly isolated there. Near-ties inside the untwisted block occur only at |t| ≥ 0.65 near arg π/2.
  - Limitation: the map detects sector switches only. Crossings inside the untwisted block (λ₀ against an excited state) are not resolved by the grid.
- **D35.2 (complex interface tension; EMPIRISCH). ~~momentum-0 definition~~ KILLED by refuter (corr. 15).** For complex t the p = ±1 (or momentum-π) sector dominates when Re t^b < 0: at 3×3, |λ_{±1}/λ₀| = 1.37 at (0.4, 0.6). Verified against the dense spectrum: the correct σ is 0.9356, not the scan's 1.0410. The first scan mixed sectors uncontrollably.
  - **Corrected definition:** σ(t) = −(1/b)log(max_{all momenta}λ^{tw}/λ₀), computed with `sigma2` from a random flip-symmetric start vector (`YM_P0=1` restores momentum 0). It agrees with the dense spectrum to 10 digits.
  - **4×5 probe** (2²⁰ states, `results/ym_sigma_4x5.txt`, arg 0.1; momentum 0 is dominant there because arg < π/(2b) = 0.31). Re σ = 0.241, 0.154, 0.057, −0.028 at |t| = 0.56, 0.58, 0.60, 0.62, against 4×4: 0.224, 0.136, 0.037, −0.043. Zero ≈ 0.614 (4×5) vs 0.609 (4×4). Re σ *increases* with the slice: the radius does not shrink, which supports H-SIGMA (EMPIRISCH, weak: 4 slices).
  - **Rescan done** (`results/ym_sigma_scan2.txt`, all momenta, 504 points, 4 unconverged). 49 points change, all at arg ≥ 0.3: Re σ is smaller there, but **no sign change**. All zero locations of Re σ in the table below, and the minimum radius **0.592 (3×3), 0.605 (3×4), 0.609 (4×4)**, are unchanged under the corrected definition and therefore stand.
  - Old definition: σ(t) = −(1/b)log(λ₀^{tw}/λ₀) in the ℤ₃/ℤ_L momentum-0 sector. Solver `solver/ym_sigma` uses factorised power iteration, slices up to 4×4 (65 536 states). Its check against D34.4 at t = 0.1 agrees to 8 digits. Data: `results/ym_sigma_scan.txt`.
  - Full scan, 504 points, 3 unconverged. The minimum over arg of the first zero of Re σ is **0.592 (3×3), 0.605 (3×4), 0.609 (4×4)**: it does not shrink with slice size.
  - Per arg (3×3 / 3×4 / 4×4):
    - arg 0.1: >0.80 / >0.80 / 0.609;
    - arg 0.2: 0.592 / 0.605 / 0.616;
    - arg 0.3: 0.611 / 0.605 / 0.653;
    - arg 0.4: 0.645 / 0.611 / 0.618;
    - arg 0.6: 0.649 / 0.641 / >0.80;
    - arg 0.8: 0.708 / 0.718 / >0.80.
  - On the real axis, Re σ(0.6) > 0 for all slices. The bulk real transition is t_c = tanh 0.7613 = 0.642.
  - **Hypothese H-SIGMA.** The zero-free (flux-suppressed) region converges, as the slice grows, to {t : Re σ_∞(t) > 0}. Its boundary pinches the real axis at t_c, and it contains a disc |t| < r₀ with r₀ ≈ 0.55–0.58 uniformly in the slice size.
    - H0: r₀(L) → 0 as L grows.
    - Probe: σ on 4×5 and 5×5 (2²⁰ and 2²⁵ states, factorised) along arg 0.1–0.3.
  - Rigorous part: for |t| below the cluster-expansion radius, Re σ ≥ −log|t| − C|t| > 0 uniformly in L (standard strong-coupling expansion, EXTERN). The data suggest a much larger domain.
- **D35.3 (magnetic flux m_z; EMPIRISCH).** f_m(t) = −log(λ_odd/λ_even) per slice, computed with `sigma` and `YM_MAG=1` (flip-odd translation-invariant start vector). It agrees with the dense spectrum at 3×3, arg 0.1, to 7 digits. Data: `results/ym_mag_scan.txt`, slices 3×3 and 3×4, |t| = 0.2…0.8, arg 0…1.4, 208 points, all converged.
  - |f_m| is of order 2|t|^{ab} but exceeds it by up to 1.7× (3×3) and 2.4× (3×4); the entropy factor grows with ab (refuter corr. 16). Example: at |t| = 0.4, 3×3 gives 2–9e-4 against 2|t|⁹ = 5.2e-4, and 3×4 gives 1–8e-5 against 3.4e-5. These are tunnelling sheets perpendicular to z.
  - **Re f_m changes sign** roughly like cos(ab·arg t): negative bands at arg 0.2 and 0.4 (3×3), 0.2 and 0.8 (3×4). So the vortex free energy is *not* positive for complex coupling, and |Z(m_z)/Z(0)| can exceed 1.
  - **Hypothese (not shown for large L):** |f_m| ≤ C·e^{−τ_dual·ab} uniformly on the complex domain. Then |Z(m_z)/Z(0) − 1| ≤ n|f_m|e^{n|f_m|} → 0 along n = L, ab = L². The start vector of `YM_MAG` is momentum-0; the same sector caveat as D35.2 applies at larger |t|.
  - **So in the 3D ℤ₂ control the pure-m_z part of OBL-FLUX-M is harmless *if* that hypothesis holds (magnitude, not sign). The content sits in OBL-FLUX-E (Re σ > 0, D35.2).** This is consistent with D30.3, which found OBL-FLUX-E necessary.
- **D35.4 (complex mass gap on the tested finite domain; EMPIRISCH, no certified enclosure; owner scope correction: 'uniform' means only across the 3 tested slices and the 20-point grid, not a proof of uniformity in L or between grid points).** Method: `sigma` with `YM_GAP=1`, i.e. bilinearly deflated power iteration from a random flip-even start (all momenta); it agrees with the dense even block at 3×3 to 7 digits. Grid: |t| ∈ {0.3, 0.4, 0.5, 0.55} × arg ∈ {0, 0.3, 0.6, 1.0, 1.4}, slices 3×3, 3×4, 4×4, 60 points, all converged. Data: `results/ym_gap_scan.txt`.
  - max_arg|λ₁/λ₀| per slice (3×3 / 3×4 / 4×4):
    - |t| = 0.3: 0.0092 / 0.0092 / 0.0093;
    - |t| = 0.4: 0.034 / 0.035 / 0.035;
    - |t| = 0.5: 0.109 / 0.110 / 0.110;
    - |t| = 0.55: 0.29 / 0.23 / 0.18.
  - So the complex mass gap is uniform in the slice size, m ≥ −ln 0.29 = 1.24 on the grid with |t| ≤ 0.55, and it *grows* with the slice at |t| = 0.55.
  - This is the ℤ₂-control analogue of OBL-UB-spec (ii) without counting. With counting, S_n − 1 ≤ ab·max ratioⁿ plus the twisted contributions.
- **Scope rule (owner 2026-12-11).** No statement from D33–D35 (3D ℤ₂) is transferred to 4D SU(2)/SU(3) without its own mathematical justification. They serve only as control and as a source of hypotheses.
- **Meaning for OBL-FLUX-E / OBL-FLUX-M / OBL-AN (3D ℤ₂ control, not the 4D target).**
  - OBL-FLUX-E on a complex domain D is equivalent to Re σ_L ≥ c > 0 (all momenta) on D uniformly in L. OBL-FLUX-M needs only n|f_m| → 0 (D35.3), not |λ_odd/λ_even| ≤ 1, which fails in bands.
  - The 3D ℤ₂ control *suggests*, on slices ≤ 4×4 and pending the corrected σ scan, that both can hold on a complex disc reaching about 85 % of t_c, but no further: the control has a real transition. For SU(2)/SU(3) in 4D the corresponding statement is OBL-AN plus OBL-FLUX and remains OFFEN.

**D36 — Route classification for OBL-UB (4D, model-general; 2026-12-11).**

*Setting.* Zero-tolerant amplification (D30.2) needs C₁ with C₁e^{−4n₀g_D(0,β*)} ≤ min(1/2, C_Mδ_M/(2M⁴)), so **log C₁ ≤ 4n₀·g_D(0,β*) − O(1)** (necessary condition, BEWIESEN by rearrangement). Equivalently, **limsup log C₁/n₀ < 4g_D(0,β*)**. Here g_D is the Green function of the domain D, which is small when D is narrow. So an admissible bound on sup_D(|Y_{n₀}|^{M⁴}+|Y_{Mn₀}|) must satisfy that limsup condition. Any bound that grows extensively (∝ n₀⁴) or with the surface (∝ n₀³) is useless for large n₀.

- **D36.1 (trivial/modulus route fails, BEDINGT on OBL-AN and φ'' > 0).**
  - We have |Z_n(β)| ≤ Z_n(Re β), hence |Y_n(β)| ≤ exp(n⁴·Δ(β)), with Δ(β) = φ(Re β) − Re φ(β).
  - Since φ is real-analytic with φ''(x) > 0 (the action variance), Δ ≥ 0 in general, and Δ(x+iy) = y²φ''(x)/2 + O(y⁴) > 0 for 0 < |y| < y₀(x) (refuter: restricted to small y).
  - The bound is therefore extensive on every non-degenerate D: **the route fails**.
  - Every route that bounds |Z| by real quantities (Hermitian/positivity, Weyl majorant D33) loses e^{Θ(n⁴)} or e^{Θ(n³)} in the same way. D33 measured this loss empirically in the 3D control model; it does not transfer to 4D. This part is a structural argument, not a theorem for every conceivable real majorant.
- **D36.2 (polymer route suffices, BEWIESEN given its hypothesis).**
  - Hypothesis: log Z_n = n⁴φ(β) + R_n(β) on D with sup_D|R_n| ≤ C n⁴ e^{−bn}, b > 0, uniformly in n.
  - Then |Y_n| ≤ exp(C n⁴e^{−bn}), so log C₁ → log 2 (C₁ is a sum of two terms) and OBL-UB holds for all large n₀.
  - OBL-AN also follows, as a locally uniform limit of holomorphic n^{−4}log Z_n.
  - This route uses **no spectral-gap estimate**. It requires a convergent cluster/RG representation of log Z at complex β, uniform in the volume.
- **D36.3 (the hard part, OFFEN).**
  - For H_start^it at a physical β* one needs D36.2 on a domain D that contains β* and connects to strong coupling.
  - In 4D non-Abelian theory, the only known candidate is a multiscale RG representation (Bałaban; EXTERN, not checked here).
  - The Lidskii/spectral route (D32/D33) is the alternative. D32.2 remains a Vermutung.
  - No 3D ℤ₂ result is used here (scope rule D35).

**D37 — Certified Kotecký–Preiss disc for 4D SU(2) Wilson theory (2026-12-11).**

*Character expansion.* e^{(β/2)tr U} = c₀(β)[1 + f(U)], with
- f = Σ_{j≥1/2} d_j a_j χ_j,
- a_j = I_{2j+1}(β)/I_1(β),
- c₀ = 2I_1(β)/β.

*Polymer gas.*
- Expanding Π_p(1+f(U_p)) and integrating over links with the Haar measure gives Z_Λ = c₀^{|P|} Σ (link-disjoint families of polymers) Π w(X).
- A polymer X is a link-connected set of plaquettes, with w(X) = ∫Π_{p∈X} f(U_p) dU. It factorises because disjoint link sets carry independent Haar variables.
- Since |χ_j| ≤ d_j, we get |w(X)| ≤ ε(β)^{|X|} with ε(β) = Σ_{k≥1}(k+1)²|I_{k+1}(β)/I_1(β)|.

*KP condition (BEWIESEN, using the EXTERN Kotecký–Preiss theorem, CMP 103 (1986)).* Decay weight: apply KP to w̃(X) = w(X)e^{b|X|}; since Φ is multilinear, Φ̃(C) = Φ(C)e^{b|C|} (cf. Friedli–Velenik Thm 5.4, EXTERN).
- Lattice counts: a plaquette has 4 links; each link lies in 6 plaquettes; there are 20 link-adjacent plaquettes; connected sets of size m containing p number ≤ (20e)^{m−1}.
- Hence Σ_{Y≁X}|w(Y)|e^{(a+b)|Y|} ≤ 24|X|·x/(1−20e x), with x = εe^{a+b}.
- KP holds with a(X) = a|X| and decay weight b|X| whenever **ε(β) ≤ e^{−b}·a/(e^a(24+20e·a))**.
- The maximum over a is ε* ≥ 5.9289·10⁻³, at a = 0.48 (certified by outward rounding).

*Certified evaluation.*
- Tool: `solver/ym_su2_char/main.rs`, using interval arithmetic with next_up/next_down.
- I_ν(z) = (z/2)^ν·J_ν(z), where J_ν is a normalised entire series: 40 terms plus a geometric tail bound.
- The ε series is cut at k = 30, with an explicit factorial tail.
- Result: ε(β) ≤ ε* for **every |β| ≤ 0.00591**. Coverage: 64 annular sectors of [0, π] × radial steps of 10⁻⁵. Each sector is enclosed in a full box (corners, plus axis points where the sector contains an axis direction). The lower half-plane follows from ε(β̄) = ε(β) (results/ym_su2_kp_disc.txt).
- Sample values: ε(0.0059) ≤ 5.9131·10⁻³; ε(0.003 + 0.003i) ≤ 4.2494·10⁻³ (decimals rounded outward; the printed radius 0.00591 is a grid value, and D_KP uses 0.0059).

*Consequence (BEDINGT on the EXTERN KP theorem).* On D_KP = {|β| < 0.0059}, for the 4D torus Λ = (ℤ/n)⁴ with |P| = 6n⁴:
- c₀ ≠ 0 (certified via the J_1 enclosure), and Z_Λ ≠ 0.
- log Z_Λ = |P| log c₀ + Σ_C Φ(C), a convergent cluster expansion.
- A cluster that wraps the torus has a support of ≥ n plaquettes, because each plaquette advances at most one unit in each direction.
- Hence |log Y_n| ≤ 2|P|·a·e^{−bn} = 12a·n⁴e^{−bn}.
- For example, at |β| ≤ 0.003: b ≈ 0.68, a = 0.48. At |β| ≤ 0.001: b ≈ 1.78. These b values are floating-point and not certified. All torus statements need n ≥ 3.
- Therefore **OBL-AN and OBL-UB hold on D_KP**, i.e. for β* ∈ D_KP only (D36.2 with C = 12a).

*Scope.*
- This is a restricted re-derivation of the classical strong-coupling analyticity (Osterwalder–Seiler 1978, EXTERN).
- The radius 0.0059 is far from every physically relevant β. It does **not** close OBL-UB/OBL-AN for β*, and gives no information on weak coupling or the continuum.
- What it adds: (i) explicit certified constants; (ii) D36.2 shown to be non-empty for 4D SU(2), so OBL-UB has a non-spectral proof route there.
- OBL-UB, OBL-AN and H_start^it remain **OFFEN**.

**D37.1 — Closed-polymer refinement (2026-12-11).**

*Haar vanishing.*
- Suppose a link ℓ of X lies in exactly one plaquette p ∈ X. Then the integral over U_ℓ is ∫χ_j(U_ℓV)dU_ℓ = 0 for j ≥ 1/2, so w(X) = 0.
- Hence only **closed** link-connected sets contribute, i.e. sets in which every link of X lies in at least 2 plaquettes of X. The smallest has |X| ≥ 6 (boundary of an elementary 3-cube).
- Z_Λ = c₀^{|P|}·Σ (link-disjoint families of closed polymers) Π w(X). The factorisation is exact.

*KP condition.* 24·(20e)⁵x⁶/(1−20e x) ≤ a, with x = εe^a.

*Certified results* (`YM_CLOSED=1 su2char map 64`, results/ym_su2_kp_disc_closed.txt):
- ε* ≥ 1.0918·10⁻², at a = 0.12.
- The KP disc is the open disc **|β| < 0.01087**, up from 0.00591. Again 64 full sector boxes plus conjugation. Uniform decay b > 0 holds on compact sub-discs.
- A single plaquette is not a closed polymer, so KP is applied with X = the elementary cube through p. This gives Σ_{C∋p} ≤ 6a, hence **C = 72a**, not 12a (refuter).

*Remaining limits.*
- The gain is bounded, because the entropy (20e)^m limits ε* < 1/(20e) ≈ 0.0184.
- Larger radii need a blocked expansion or a better count of closed sets. OFFEN.
- The scope of D37 is unchanged: strong coupling only.
- Minimal closed set |X| ≥ 6 (BEWIESEN, by hand, not formally checked):
  - Two distinct plaquettes share at most one link, so m ≥ 5.
  - m = 5 forces four plaquettes, one on each link of p, that pairwise share links.
  - The plaquettes on two opposite links of p lie in disjoint half-spaces, so they cannot share a link. Hence m ≥ 6.

**D38 — Flux sectors at strong coupling: OBL-FLUX-E and OBL-FLUX-M (full, mixed form) on D_KP, 4D SU(2), complex β (2026-12-11).**

*Setting.*
- Z(k,m) is the 't Hooft-twisted partition function: centre twist k ∈ ℤ₂³ in the temporal planes, m ∈ ℤ₂³ in the spatial planes (convention of D28/D30.3).
- It is realised by a ℤ₂-valued plaquette 2-cocycle τ_{k,m}, which replaces a_j by (−1)^{2j}a_j on its support.
- We can choose |supp τ_{k,m}| ≤ 6n², with n² plaquettes per twisted plane.

*Lemma D38.1 (cohomological locality, BEWIESEN).*
- Let K be a plaquette subcomplex with ι_K*[τ] = 0 in H²(K;𝔽₂). Then τ|_K = δλ for a link cochain λ.
- The centre gauge change U_ℓ → (−1)^{λ_ℓ}U_ℓ is a Haar-measure-preserving change of variables. It maps the twisted activities on K to the untwisted ones.
- Hence every cluster C with supp C ⊂ K has Φ_τ(C) = Φ_0(C).
- Over 𝔽₂, H²(K;𝔽₂) = Hom(H₂(K;𝔽₂),𝔽₂). So ι_K*[τ] ≠ 0 forces a 𝔽₂ 2-cycle c ⊂ K with ⟨c,τ⟩ = 1.
- Such a c has ⟨c,τ_P⟩ = 1 for some twisted plane P. Translates of τ_P are pairwise disjoint and cohomologous; there are n² of them, and each meets c.
- So **c contains ≥ n² plaquettes of orientation P**.

*Theorem D38.2 (BEDINGT on the EXTERN KP theorem, with D37/D37.1).*
- Assume β ∈ D_KP(b), i.e. the KP condition with decay b|X| holds. The twisted gas satisfies the same bounds, because |±1| = 1.
- Clusters with Φ_τ ≠ Φ_0 meet supp τ and have |supp| ≥ n².
- Hence
  |log Z(k,m) − log Z(0,0)| ≤ 2·|supp τ|·a·e^{−bn²} ≤ **η_n := 12a·n²e^{−bn²}** (open-polymer gas of D37; in the closed gas of D37.1 the constant is 72a)
  for all (k,m) and all n.
- Consequences, via Fourier transforms in k and m:
  - (i) **OBL-FLUX-E:** |Z(e,0)/Z(0,0)| ≤ (e^{η_n}−1)/(1−(e^{η_n}−1)) for e ≠ 0. So F_e ≥ bn² − log(2C n²) − o(1) with C = 12a (open gas, D37) or C = 72a (closed gas, D37.1/D39), i.e. F_e/n² ≥ b − O(log n/n²). This is 't Hooft's electric confinement criterion, in the form F_e/n² ≥ b − O(log n/n²).
  - (ii) **OBL-FLUX-M, full form including the mixed Z(k,m) inside Z(0,m):** |Z(0,m)/Z(0,0) − 1| ≤ 2(e^{η_n}−1)/(1−(e^{η_n}−1)).
  - (iii) log Z − log Z^{(00)} = O(η_n), at n and at Mn.

*Status and scope.*
- This settles the open "full form" of OBL-FLUX-M (refuter corr. 5) **only on D_KP**, i.e. |β| ≲ 0.011, with b > 0 smaller there.
- The real-β analogue is classical (strong-coupling confinement, EXTERN: Osterwalder–Seiler 1978; Mack–Petkova). Provenance: complex β, the mixed sectors and the explicit constants were not searched for prior work.
- Notation (refuter): in the η bound, Z(0,0) means the untwisted (k,m) = (0,0); in (i)/(ii) it means the flux sector (e,m) = (0,0). The bounds hold for both readings.
- No 3D input is used.
- OBL-FLUX-E and OBL-FLUX-M at physical β* remain **OFFEN**. On D_KP, the flux obligations reduce to the same o(n) cluster bound as D36.2. All three (OBL-UB, OBL-FLUX-E, OBL-FLUX-M) follow from one uniform convergent expansion: one mechanism, not three.
- Structural finding (Vermutung for β*): a multiscale expansion that is convergent at complex β and has decay of at least area type for homologically nontrivial clusters would discharge OBL-UB, OBL-AN, OBL-FLUX-E and OBL-FLUX-M at once. H_start^it would then reduce to H_start^{(00)} (cf. D30.3).

**D39 — Group-general KP disc via Finner's inequality; SU(3) (2026-12-11).**

*Activity bound (BEDINGT on EXTERN Finner 1992: generalised Hölder for product measures).*
- In a polymer X ⊂ 4D lattice, every link lies in ≤ 6 plaquettes of X.
- U_p is Haar-distributed under the product Haar measure of its 4 links.
- Hence |w(X)| ≤ ‖f‖_{L⁶(G)}^{|X|}, with f = e^{βs}/c₀ − 1, s = Re tr U/N, c₀ = E e^{βs}.
- No character expansion is needed.
- **Haar vanishing holds for every G:** a link in only one plaquette integrates f to E f = 0, by the definition of c₀. So D37.1 (closed polymers, |X| ≥ 6, ε* ≥ 1.0918·10⁻² at a = 0.12) applies verbatim.

*Analytic bound (BEWIESEN, elementary).* Let |β| ≤ r and δ = r²e^r/2. Then |e^{βs} − 1 − βs| ≤ δ and |c₀ − 1| ≤ δ, since E s = 0 for N ≥ 2. By Minkowski, **‖f‖₆ ≤ (r‖s‖₆ + 2δ)/(1 − δ)**.

*Exact moments.*
- SU(2): E[(tr U)⁶] = 5 (Catalan number).
- SU(3): E[(Re tr U)⁶] = 2⁻⁶[E χ⁶ + C(6,3)E|χ|⁶ + E χ̄⁶] = (5 + 20·6 + 5)/64 = **130/64**.
  - E χ⁶ = 5 (standard Young tableaux of shape (2,2,2)); E|χ|⁶ = 3! = 6 (N ≥ 3).
  - Cross-check only: Weyl-torus quadrature (64², plain f64, not certified) reproduces 5.000000000000 and 2.031250000000. The moments themselves are proven by hand.

*Certified radii* (outward rounding; `YM_CLOSED=1 su2char group`; results/ym_finner_group_radius.txt):
- **SU(2)** (action (β/2)tr U): |β| < 0.016285.
  - An independent certified quadrature of ‖f‖₆ over 64 sector boxes (`YM_CLOSED=1 YM_L6=1 su2char map 64`, results/ym_su2_kp_disc_l6.txt) gives 0.01628. The two methods agree.
  - Overall: up from 0.00591 (D37) and 0.01087 (D37.1).
- **SU(3)** (action (β/3)Re tr U): **|β| < 0.027087**. This is the first SU(3) statement in this line.

*Consequences on these discs (BEDINGT on EXTERN KP and Finner):*
- OBL-UB and OBL-AN hold (D36.2, C = 72a; the D38 flux bounds also use 72a).
- D38 carries over to SU(3) with centre ℤ₃: H²(K;𝔽₃) = Hom(H₂(K;𝔽₃),𝔽₃), translates of τ_P are cohomologous over ℤ₃, and f(ωU) has the same L⁶ norm. So OBL-FLUX-E and OBL-FLUX-M (full mixed form) also hold for SU(3) on its disc.

*Scope.* Strong coupling only. The physical β* is far outside. OBL-UB, OBL-AN, OBL-FLUX-E, OBL-FLUX-M and H_start^it at β* remain **OFFEN**.

*Remaining limit.* The radius is capped by the polymer entropy, ε* < 1/(20e). Further gains need blocking or exact counts of closed sets, not better single-plaquette norms. OFFEN.

**D40 — Exact elementary-cube activity and the intrinsic obstruction of the unresummed polymer expansion (2026-12-11).**

*Setting.* The closed-polymer gas is that of D37.1/D39, with f = Σ_{λ≠0} d_λ r_λ χ_λ, r_λ = E_β[χ̄_λ]/d_λ, and E_β the probability measure ∝ e^{βs(U)}dU.
- SU(2): r_j = I_{2j+1}(β)/I_1(β).
- U(1): r_n = I_n(β)/I_0(β).

*Lemma D40.0 (disc convolution, BEWIESEN; exact Haar contraction).*
- For g = Σd_λ c_λχ_λ and h = Σd_λ e_λχ_λ we have ∫g(UV)h(V⁻¹W)dV = Σ d_λ c_λ e_λ χ_λ(UW). This uses ∫χ_λ(UV)χ_μ(V⁻¹W)dV = δ_{λμ}χ_λ(UW)/d_λ.
- Integrating the interior links of a plaquette disc with F faces therefore gives Σ_{λ≠0} d_λ r_λ^F χ_λ(W), where W is the boundary holonomy.
- The trivial representation never appears, because a convolution of mean-zero functions has mean zero.

*Theorem D40.1 (exact cube activity, BEWIESEN).*
- Write the boundary of an elementary 3-cube C as a 5-face disc glued to 1 face along a common boundary circle. The circle carries the two orientations, and W is Haar after its 4 links are integrated.
- This gives **w(C) = ζ_β := Σ_{λ≠0} d_λ² r_λ(β)⁶**. For SU(2): ζ_β = Σ_{j>0}(2j+1)²[I_{2j+1}(β)/I_1(β)]⁶.
- The identity holds for complex β, with no conjugation, because ∫χ_λ(W)χ_μ(W⁻¹) = δ_{λμ}. So ζ_β is holomorphic wherever all r_λ are and the series in λ converges locally uniformly.
- It agrees with the genus-0 formula Σ d_λ^{2−2g} r_λ^F of 2D Yang–Mills (EXTERN, Migdal/Witten), here with g = 0 and F = 6.

*Theorem D40.2 (divergence, BEWIESEN, elementary; every compact connected G with infinitely many irreducible representations, in particular SU(N) and U(1)).*
- For SU(N), s(U) = Re tr U/N attains its maximum 1 only at U = 1.
- Laplace concentration: E_β[h] → h(1) for continuous h as β → +∞. The mass outside a neighbourhood N of 1 is ≤ e^{−β·gap/2}/Haar(N_{gap/2}). Here s is defined through a faithful representation, which is needed for the maximum to be unique (refuter).
- Hence r_λ(β) → χ̄_λ(1)/d_λ = 1 for every λ.
- Since all terms are positive for real β, liminf ζ_β ≥ Σ_{λ∈F, λ≠0} d_λ² for every finite set F of representations. So **ζ_β → ∞**.
- For U(1) the maximum is again unique (θ = 0), and the same argument applies.

*Computation* (`solver/ym_cube_act`, Bessel series in double precision; results/ym_cube_act_table.txt; EMPIRISCH, not interval-certified).

| β | ζ_SU(2) | ζ_U(1) |
|---|---|---|
| 1 | 7.68·10⁻⁴ | 1.58·10⁻² |
| 2.5 | 6.85·10⁻² | 0.408 |
| 3 | 0.136 | 0.584 |
| 6 | 0.921 | 1.40 |
| 10 | 2.45 | 2.16 |
| 40 | 21.9 | 5.43 |
| 80 | 61.9 | 8.13 |

- **ζ = 1 at β₁ = 6.2368 (SU(2)) and β₁ = 4.3665 (U(1)).**
- Growth (derived heuristically from r_n ≈ e^{−(n²−1)/(2β)}; table-supported):
  - ζ_SU(2) ≈ (√π/4)(β/3)^{3/2}. The ratio is 0.4492 at β = 80; the limit is predicted to be 0.443.
  - ζ_U(1) ≈ √(πβ/3) − 1, which gives 8.15 at β = 80 against a measured 8.13.
  - General Vermutung, via the heat kernel: ζ_β ≍ β^{dim G/2}.

*SU(3) (EMPIRISCH; `solver/ym_cube_act/su3.rs`, Weyl-torus quadrature 160², representations p+q ≤ 24; results/ym_cube_zeta_su3.txt).*
- Action (β/3)Re tr U. Control: r_fund(1) = 0.0601, matching the strong-coupling series β/18 + β²/216 = 0.0602.
- ζ_SU(3) = 0.078 at β = 5.7, 0.104 at 6.0, 0.161 at 6.5, 0.455 at 8, 1.19 at 10, so **β₁(SU(3)) ∈ (8, 10)**.
- Physical SU(3) window β ≈ 5.7–6.5: ζ ≈ 0.08–0.16 < 1, the same picture as for SU(2).
- Truncation p+q ≤ 24 is not checked for β ≥ 15.

*Theorem D40.3 (intrinsic obstruction, BEWIESEN; φ^T convention EXTERN from FP (2.4). For K_{n+1}, Σ_{conn. spanning G}(−1)^{|E|} = (−1)^n n! is the classical Ursell identity).*
- For the elementary cube C, the cluster of n+1 copies of C has |φ^T(C,…,C)| = n!, because its incompatibility graph is complete (Fernández–Procacci (2.4), EXTERN, primary source read).
- Hence the pinned majorant series satisfies Π_C(|w|) ≥ Σ_n ζ_β^n, which is **= ∞ for ζ_β ≥ 1**.
- Every absolute-convergence criterion bounds ρ_CΠ_C(ρ) ≤ μ_C < ∞. This covers Kotecký–Preiss, Dobrushin, Fernández–Procacci (3.2) and Gruber–Kunz. FP directly: ρ_C Ξ_{N*_C}(μ) ≥ ζ(1+μ_C) > μ_C.
- So no such criterion can hold for the unresummed (trivial-reference) polymer gas at real β ≥ β₁. This holds **independently of polymer entropy**: the single cube alone kills it.
- **Thresholds per criterion (refuter).** KP needs ζe^{a_C} ≤ a_C (C is incompatible with itself), hence ζ ≤ 1/e: this fails from β = 4.117 (SU(2)) and β = 2.389 (U(1)). Dobrushin and FP need ζ < μ/(1+μ) < 1. The majorant itself diverges at ζ ≥ 1 (β₁).

*Scope and meaning.*
- In the SU(2) scaling window β ≈ 2.3–3, ζ ≈ 0.05–0.14 < 1. There the bare expansion is **not certified by present entropy bounds** (D37 needs ε ≤ 0.011). That is a statement about a sufficient criterion, not a proof of divergence.
- The ζ obstruction becomes binding at β ≥ 6.24, i.e. on the way to the continuum, β → ∞. That is where H_start^it and the iteration must still operate.
- The obstruction is **group-blind**: U(1) has it too, at an even smaller β₁. It therefore carries no confinement information (see D42, Ito–Seiler).

**D40.4 — Ursell convention and resummed form (owner remark, 2026-12-11).**
- For n copies of the same polymer, |φ^T(C,…,C)| = (n−1)!. D40.3 counts n+1 copies, giving n!; that is the same identity.
- The 2026-12-11 report wrongly said "n copies → n!". The theory text was correct.
- With the prefactor 1/n!, the single-cube contribution is exactly Σ_{n≥1}(−1)^{n−1}ζⁿ/n = log(1+ζ).
- The absolute series diverges for ζ ≥ 1, but **log(1+ζ) exists for all real ζ ≥ 0**. For real β, the divergence is an artefact of the unresummed series, not a singularity of the resummed local partition function. For complex β, log(1+ζ_β) has branch points where ζ_β = −1 (relevant for D28). "Artefact" does not mean that the full resummed expansion converges.

**D40.5 — Exact asymptotics of the cube activity (owner derivation; BEDINGT on EXTERN Bessel bounds; numerically confirmed).**

ζ_β = Σ_{k≥2} k²(I_k(β)/I_1(β))⁶ with k = 2j+1.

- (a) Pointwise limit: I_k(β)/I_1(β) → e^{−x²/2} for k/√β → x (uniform Debye asymptotics, EXTERN).
- (b) Majorant: from ρ_m = I_{m+1}/I_m < x/(m+√(m²+x²)) (Amos-type bound, EXTERN) we get log(I_k/I_1) ≤ −Σ_{m<k} asinh(m/β). Hence I_k/I_1 ≤ C·exp[−c·min(k²/β, k)].
- Dominated convergence of the Riemann sum then gives **lim_{β→∞} ζ_β/β^{3/2} = ∫_0^∞ x²e^{−3x²}dx = √π/(4·3^{3/2}) ≈ 0.085277**, i.e. ζ_β ∼ (√π/4)(β/3)^{3/2}.
- Check (`solver/ym_cube_act/asym.rs`, stable Miller ratios, controlled against the D40 table at β = 10). ζ/β^{3/2}:

| β | 100 | 300 | 1000 | 3000 |
|---|---|---|---|---|
| ζ/β^{3/2} | 0.086318 | 0.085758 | 0.085447 | 0.085338 |

  The values converge to 0.085277 (results/ym_cube_asym.txt).
- The earlier "D40 asymptotics heuristic" is hereby replaced. Residual: the two Bessel inputs were not re-read in the primary sources.

**D41 — Exact overlapping two-cube activities with representation multiplicities (SU(2), 2026-12-11).**

Take two elementary cubes A and B sharing a face Q. Their union carries 11 plaquettes and 20 links; the 4 links of ∂Q lie in 3 plaquettes each. The closed subcomplexes are ∅, A, B, the 10-face box (A ∪ B without Q), and A ∪ B.

*Theorem D41.1 (BEWIESEN, from D40.0).*
- Reduce the two 5-face hemispheres and Q to discs on the common circle ∂Q. Then integrate W over three characters.
- w(box) = Σ_{λ≠0} d_λ² r_λ^{10}.
- **w(A∪B) = Σ_{λ,μ,ν≠0} N_{λμν} d_λd_μd_ν r_λ⁵ r_μ⁵ r_ν**, where N_{λμν} = dim Hom(1, λ⊗μ⊗ν). For SU(2), N = 1 iff the triangle condition holds and the spins sum to an integer.
- The exact local partition function is Z_loc(A∪B) = ∫Π_{11}(1+f) = 1 + 2ζ + w(box) + w(A∪B) = Σ_{all λ,μ,ν}N d d d r⁵r⁵r (trivial representation included).

*Computation* (EMPIRISCH).

| β | w(box) | w(A∪B) | ζ |
|---|---|---|---|
| 3 | 0.0140 | 0.0111 | 0.136 |
| 6 | 0.274 | 0.657 | 0.921 |
| 7 | 0.423 | 1.31 | 1.27 |
| 10 | 0.972 | 5.41 | 2.45 |

- The overlapping activity w(A∪B), which involves the 3-valent multiplicities, exceeds ζ at β ≈ 7. The relevant competitor in the cluster expansion, however, is the Ursell term φ^T(A,B) = −ζ²: at β = 7, ζ² = 1.60 > w(A∪B) = 1.31. "Dominance" is therefore **not** established (refuter).
- Vermutung: overlap terms are not subleading at weak coupling.
- Vermutung: a blocking that drops the 3-valent junctions (Migdal–Kadanoff bond moving) discards terms of leading size. This is not shown.

*MC check.* Direct Haar integration on the cube and the box agrees with the formulas: cube to 1%, box to 10–16%. The shared-face MC (relative error 37–57%) has **no** discriminating power. In its place, the refuter checked w(A∪B) by quadrature of ∫g₅²g₁ dHaar: 0.6569680 against 0.6569680 at β = 6. That is a check of the triangle/CG step, not of the disc reduction. The brute-force subcomplex list {6, 6, 10, 11} is confirmed.

**D41.2 — Asymptotics of the overlapping double cube (owner derivation; BEDINGT on the same EXTERN Bessel bounds as D40.5; numerically confirmed).**
- The parity rule restricts d₃ to every other value. The inner sum over d₃ ∈ [|d₁−d₂|+1, d₁+d₂−1] becomes (1/2)∫_{|x−y|}^{x+y} z e^{−z²/2}dz = (1/2)e^{−(x²+y²)/2}(e^{xy} − e^{−xy}).
- Hence w(A∪B)/β³ → (1/2)∫∫ xy e^{−3(x²+y²)}(e^{xy} − e^{−xy}) dx dy = **π/(2·35^{3/2}) ≈ 0.0075861**. A 2000² quadrature gives 0.007586087, identical to 9 digits.
- **lim w(A∪B)/ζ_β² = 216/35^{3/2} ≈ 1.043162.** Numerics:

| β | 30 | 100 | 300 | 1000 | 3000 |
|---|---|---|---|---|---|
| w(A∪B)/ζ² | 1.0123 | 1.0375 | 1.0419 | 1.0429 | 1.04309 |

- Side result: w(box)/ζ → (3/5)^{3/2} = 0.4648; measured 0.4650 at β = 3000.
- **Decision for D41 (replaces the "Vermutung" from the refuter round).**
  - The connected correction of the pair, w(A∪B) + w(box) − ζ², is asymptotically **+4.32 % of ζ²**.
  - The resummed pair interaction log[Z_loc(A∪B)/(1+ζ)²] = log[1 + (w(box) + w(A∪B) − ζ²)/(1+ζ)²] → **log(216/35^{3/2}) ≈ 0.04225**. It is bounded, but it does **not** vanish.
- **Consequence.**
  - Single cubes can be resummed exactly, to log(1+ζ).
  - The pair interaction between overlapping cubes does not vanish asymptotically (Z_loc ≠ (1+ζ)²; limit 0.042) and must be carried along. Whether an expansion around the resummed single-cube measure with pair corrections ≈ 0.04 converges is OFFEN; that is not excluded (refuter: prototype).
  - The asymptotics give **no** global convergence bound. All five obligations at β* remain **OFFEN**.

**D42 — Blocking: Ito–Seiler obstruction, U(1) negative control, residual compensation (2026-12-11).**

*D42.1 (EXTERN; primary source read: Ito–Seiler, arXiv:0901.4246).*
- In 4D, plain Migdal–Kadanoff decimation (r = 1) flows to strong coupling for SU(N) **and** U(1) (Ito 1985). Tomboulis's MKT variant (raise f to the power 2^{D−2}, raise c_j to the power 4r) with r < 1 instead shows a transition: at r = 0.9 the flow bifurcates between β = 4.79 and 4.80 and goes to the weak-coupling fixed point at weak coupling (Ito–Seiler §4(a); correction of a misquote).
- 4D U(1) deconfines at weak coupling (Guth 1980; Fröhlich–Spencer 1982; EXTERN). Hence any comparison argument that does not use the non-abelian structure proves a false statement for U(1).
- Tomboulis's common interpolation parameter α*(n) relies on an implicit-function argument that does not extend from λ = 0 to λ = 1 (Kanazawa counterexample: Ψ = e^{−t} − 1 + 2λ).

*D42.2 (U(1) negative control: methodological rule, research; refuter downgrade from BEWIESEN).* "Group-blind" is not formally defined, since r_λ depends on the group. The statement below is a working rule, not a theorem. For U(1), D38 needs a chosen ℤ_N subgroup of the centre.
- Suppose a proof route for OBL-FLUX-E, or for OBL-AN on a domain that connects strong coupling to β*, uses only group-blind data: r_λ, d_λ, Haar locality, cluster criteria (KP/FP/GK), and 𝔽_N cohomological locality (D38). Then the same route proves the corresponding statement for U(1).
- That statement is false for U(1) at weak coupling: F_e stays bounded in the Coulomb phase (EXTERN, Guth / Fröhlich–Spencer; not read here), and the phase transition at β_c ≈ 1.01 (EXTERN, numerical) breaks OBL-AN along the real axis.
- Therefore **every successful route to these obligations at β* must contain a non-abelian-specific input**.
- D37–D40 are group-blind (D40: β₁(U(1)) = 4.37). They are correct only because they stay at strong coupling, where U(1) also confines.
- **Mandatory control for future blocks:** every proposed bound at β* must state where it fails for U(1).

*D42.3 (exact blocking: what is exact and what is not).*
- **In 2D, blocking is exact.** By D40.0, an L×L disc gives r_λ → r_λ^{L²}. For the heat-kernel action this is exactly β → β/L².
- **In 4D, exact integration of the block interior** produces:
  - (i) closed block surfaces with activities of type Σd²r^{6L²};
  - (ii) junction terms with representation multiplicities N_{λμν}, and higher 6j-type contractions for links of valence ≥ 4;
  - (iii) interactions that couple different block plaquettes, i.e. nonlocal terms.
- D41: the junction terms (ii) exceed ζ for β ≳ 7, but not ζ² (see D41). Whether they are leading is a Vermutung.
- Vermutung: Migdal–Kadanoff bond moving discards exactly (ii) and (iii). By D42.1 this would explain the loss of the abelian/non-abelian distinction.
- Quantitative bounds on the exact 4D blocked activities at physical β*: **OFFEN**. The program needs them for every closed 2-complex inside a block.
- What is available:
  - exact formulas for the elementary 2-complexes (cube, box, two cubes sharing a face);
  - positivity for real β > 0 when the links of valence 3 form disjoint circles, as in D41 (then only products of d, r > 0 and N ≥ 0 occur).
- For general junction graphs, including trivalent networks with vertices, the contraction evaluates a spin network (6j symbols), and signs are possible. OFFEN.

*D42.4 (residual compensation; PNP-001 transfer, read-only).*
- PNP-001's exact syzygy compensation decomposes 1 = Σ_i p_i + P, with p_i = q_iΠ_{h<i}(1+q_h) (the first violated defect) and P = Π(1+q_h).
- Gauge-theory analogue: q_p is the large-field indicator of plaquette p (θ_p > δ, with θ_p the class angle; equivalently 2 sin(θ_p/2) > 2 sin(δ/2)). Then Π_p[(1−q_p) + q_p] = Σ over large-field sets, each attributed uniquely, as in the first-violation ordering.
- This is the Bałaban small-field/large-field decomposition (EXTERN, not checked here).
- Its relevance to D40: on the large-field set, activities are suppressed with a single-plaquette weight. For SU(2) under e^{β cos θ}sin²θ:
  P(θ > δ) ≤ π·e^{−β(cos(δ/2) − cos δ)} / ∫_0^{δ/2} sin²θ dθ   (BEWIESEN, elementary).
  This becomes small as β grows, the opposite behaviour to ζ_β. Vermutung: on the small-field set the reference measure is no longer the trivial one (the Gaussian of the weak-coupling expansion), and the ζ obstruction does not arise there. (The constant π in the bound can be improved to π/2.)
- **Proof connection (Vermutung; Prove2Me sketch format, local only; nothing uploaded):**
  - H_start^it(β*) ⟸ [L1 large-field suppression (single plaquette BEWIESEN; polymer version OFFEN)] ∧ [L2 small-field Gaussian/RG control with complex β (OFFEN, Bałaban EXTERN)] ∧ [L3 non-abelian input per D42.2 (OFFEN)] ∧ [L4 flux-sector locality D38 at block scale (structure BEWIESEN, constants OFFEN)].
- All obligations remain **OFFEN**. No obligation is removed.

**D43 — Certified SU(2) character truncation and the volume-defect error (2026-12-11; derivation owner-supplied, checked here; Rust `solver/ym_trunc_cert/main.rs`, output `results/ym_trunc_cert.txt`).**

*Setting.* w(U) = e^{β·½tr U} = e^{β cos θ} = (2/β) Σ_{k≥1} k I_k(β) χ_{(k−1)/2}(U). Let w_K be the sum truncated at k ≤ K. Define ε_K := sup_U |w_K(U) − w(U)| / w(U).

*D43.1 (BEWIESEN, real β > 0).*
- Bound: ε_K ≤ (2/β) e^{β(1+cosh s)} Σ_{k>K} k² e^{−ks} for every s > 0.
- Proof:
  - |χ_j| ≤ 2j+1 = k.
  - I_k(β) = (1/π)∫_0^π e^{β cos t} cos kt dt − (sin kπ/π)∫…; for integer k, shift the contour t → t + is. This gives |I_k(β)| ≤ e^{β cosh s − ks}.
  - w(U) ≥ e^{−β}.
  - The tail Σ_{k>K} k² r^k has the closed form used in `tail(K, r)`.
- The bound holds uniformly on SU(2), so it also holds at −U. It therefore covers every centre-twisted plaquette weight.

*D43.2 (BEWIESEN, volume-defect error).*
- Statement: on the periodic n⁴ torus with P = 6n⁴ plaquettes and 0 ≤ ε < 1,
  - P log(1−ε) ≤ log Z_K − log Z ≤ P log(1+ε). The integrand is a product of P factors w_K = w(1+η) with |η| ≤ ε, and the Haar measure is positive.
  - Hence |Δ_M − Δ_{M,K}| ≤ 6(Mn)⁴ log((1+ε)/(1−ε)), using M⁴P_n = P_{Mn}.
  - For any twist sector (k,m), |log Z_K(k,m)/Z_K − log Z(k,m)/Z| ≤ 6n⁴ log((1+ε)/(1−ε)). Each Z is sandwiched separately, so the bound holds for independent exact contractions as well. Joint contraction over a shared environment (Lemoine Thm 1.4) is a computational, not a logical, requirement.
- Sufficient condition: ε ≤ min(½, δ/(24(Mn)⁴)), because log((1+ε)/(1−ε)) ≤ 4ε for ε ≤ ½.
- *K = O(log n):* fix s. Then K ≥ s^{−1}[4 log(Mn) + log(1/δ) + β(1+cosh s) + log(48/(β(1−e^{−s})³)) + O(log K)] suffices. Along β(n) = β₀ + b₀ log n this is still O(log n).

Numerics (EMPIRISCH; exact interval control not needed because the bound is analytic):

*Tightness, certified bound versus measured sup error:*

| β | K | certified bound | measured sup error |
|---|---|---|---|
| 2.5 | 12 | 5.54e−5 | 4.87e−6 |
| 2.5 | 20 | 1.21e−13 | 9.2e−15 |
| 6 | 20 | 2.53e−4 | 1.59e−5 |

- The bound is loose by a factor of roughly 10–20.
- For K ≤ 12 at β = 6 the bound exceeds 1 and is useless.
- "Measured" means the direct tail sum. Evaluating w − w_K directly is roundoff-limited below about 1e−11; an earlier entry 6.55e−12 at K = 20 was such f64 noise and was corrected after the refuter check.

*K needed for δ = 0.01, M = 2:*

| n | β = 2.5 fixed | β(n) = 2.5 + 0.3715 ln n (one-loop SU(2)) | U(1), β = 2.5 |
|---|---|---|---|
| 2 | 14 | 15 | 12 |
| 8 | 16 | 19 | 14 |
| 32 | 19 | 22 | 17 |
| 128 | 21 | 26 | 19 |
| 10³ | 24 | 32 | 22 |
| 10⁴ | 27 | 38 | 25 |
| 10⁶ | 33 | 50 | 31 |
| 10⁹ | 41 | 69 | 39 |

The growth is logarithmic, as D43.2 predicts.

*D43.3 (BEWIESEN limitation; complex β).*
- The pointwise bound still holds with prefactor (2/|β|)e^{|Re β| + |β|cosh s}:
  - ε₁₂ = 7.06e−5 at β = 2.5+0.5i;
  - ε₁₂ = 1.20e−3 at β = 2.5+2i;
  - ε₁₂ = 1.67e2 at β = 6+i.
- At the Z level only |Z_K(β) − Z(β)| ≤ ((1+ε)^P − 1) Z(Re β) follows, i.e. the error is relative to Z(Re β), not to |Z(β)|.
- Relative control of Z(β) therefore needs ε ≲ e^{−PΔ(β)} with Δ(β) = P^{−1} log(Z(Re β)/|Z(β)|).
  - Δ(β) ≥ 0 is a zero-freeness quantity (OBL-ZF-B type). Upper-bound obligations (OBL-UB) only see the additive error ((1+ε)^P − 1)Z(Re β) and need no lower bound on |Z(β)|.
  - Bounding Δ is circular with zero-freeness.
- With Δ(β) > 0, this sup-norm estimate needs K ~ n⁴Δ/s, not log n. This is not a lower bound on the K actually needed.
- **Consequence:** D43 closes the truncation step for real β, i.e. for the Δ_M defect itself and for the real flux ratios. For complex β it supplies only additive errors. It does not by itself reach any of OBL-UB/OBL-AN/OBL-FLUX-E/OBL-FLUX-M/H_start^it. These stay OFFEN.

*D43.4 (U(1) negative control).* The same estimate with I_k(β) and |χ| = 1 gives ε ≤ 2e^{β(1+cosh s)} r^{K+1}/(1−r), r = e^{−s}. The K values are comparable (table). Truncation control is therefore group-blind: it cannot be where the non-abelian gap comes from (methodological rule from D42.2, applied).

*D43.5 (literature recovery, ZITAT for the parts read):*
- **Lemoine, arXiv 2604.16252:** U(N) only. Thm 1.3/1.4: spin-foam/channel expansion, with the defect ratio Z^{(L)}/Z^{(0)} contracted over a shared bulk; §3.3 edgewise Haar projections. For SU(N) the channels need ε-tensor/determinant sectors (App. A.1, only a sketch). Using it for SU(2) is therefore EXTERN/unchecked beyond the U(N) statement.
- **Liu–Meurice et al., arXiv 1307.6543:** exact TRG blocking with character/Haar contraction. Index sets grow under blocking. MK appears as the bond-moving approximation that discards them (§V.D).
- **Eriksson, ARR-2026-1KD8YWD6KE8SKTHQ v2:** not peer reviewed. Thm 3.2 gives large-field suppression via chessboard/Ginibre (U(1), SU(N_c)), entropy D_G(d−1)ln β, and a conditioning obstruction at frustrated boundaries. It does not claim a 4D gap (EXTERN, partly read).

**D44 — Exact Haar link projectors and the blocked 4D interaction (2026-12-11; Rust `solver/ym_trunc_cert/linkmult.rs`, output `results/ym_link_mult.txt`).**

*D44.1 (BEWIESEN, exact integer computation).*
- In 4D each link lies in 6 plaquettes. After the character expansion of every plaquette, the Haar integral over U_ℓ of Π_{p∋ℓ} D^{j_p}(U_ℓ^{±1}) is the orthogonal projector onto Inv(⊗V_{j_p}^{(*)}), after transposing the indices of the inverse factors (U ↦ D(U⁻¹) is an anti-homomorphism). Via the ε-isomorphism V_j^* ≅ V_j its rank is m(j₁..j₆). Tensor entries pick up signs (−1)^{j−m}, so orientation affects entries, not counts.
- Its rank m(j₁..j₆) comes from iterated Clebsch–Gordan fusion. The channels per link at cutoff K (2j ≤ K−1) are C(K) = Σ_j m(j):

| K | C(K) | log₂C | max m | dense Σ_j Π d_j² |
|---|---|---|---|---|
| 2 | 51 | 5.67 | 5 | 1.6e4 |
| 3 | 977 | 9.93 | 15 | 7.5e6 |
| 4 | 9145 | 13.16 | 34 | 7.3e8 |
| 5 | 55031 | 15.75 | 65 | 2.8e10 |
| 6 | 245963 | 17.91 | 111 | 5.7e11 |
| 7 | 888324 | 19.76 | 175 | 7.5e12 |

- About half of all label configurations are admissible (parity constraint).
- Control by hand at K = 2: 1 + 15·1 + 15·2 + 1·5 = 51 (Catalan numbers C₁, C₂, C₃) ✓.
- Every channel is kept with its multiplicity. Nothing is merged or dropped, so the representation and channel bookkeeping the directive requires is exact.
- Centre sector: m vanishes unless Σ2j_p is even. Since −1 acts by (−1)^{Σ2j}, this is the local form of the 𝔽₂ centre bookkeeping of D38: a centre twist multiplies each channel by a sign, and the twist sectors stay channel-diagonal.

*D44.2 (local BEWIESEN; global corrected after refuter).*
- **Local cutoff control:** the per-link channel space has dimension C(K) ≤ K¹¹ (m ≤ d₁⋯d₅; the fitted local exponent is about 8.3). With K = O(log n) (D43), C(K) is polylogarithmic in n.
- **Global interface rank (time cut only):**
  - Every exact method that carries a single interface vector across a time slice needs dimension ≥ 2^{L³/4}.
  - This is YM-T201 Satz 221, stated for Taylor-truncated weights and graded PROTOTYPE by its refuter. Its proof carries over to character truncation because kI_k(β) > 0 for all k.
  - Other cuts are OFFEN.
- **Withdrawn:** ~~"no lossless global compression with subexponential bond dimension"~~. Spread over ~L³ cut bonds, 2^{L³/4} forces a per-bond dimension of only ≥ 2^{1/4}. The exact link-projector network itself is lossless with polynomial bond dimension.
- So the obstruction concerns contracting through a single interface, not the bond dimension of the network. Local truncation error (D43) and interface rank are still kept distinct.

*D44.3 (blocked interactions; structure BEWIESEN, bounds partial).*
- The exact 2⁴ blocking (Liu–Meurice construction with Haar link projectors) produces:
  - (a) the single-cube resummed term log(1+ζ) (D40.4);
  - (b) pair junction terms log(1 + w(A∪B)/(1+ζ)²)-type, through the shared-face fusion sum of D41. Asymptotically this is log 1.0432 ≈ 0.0423, nonvanishing (D41.2, BEDINGT);
  - (c) higher junctions indexed by connected cube clusters, each with a fusion-multiplicity sum over the link projectors of D44.1.
- Quantitative status at the physical coupling β* ∈ [2.3, 2.6]:
  - ζ(β*) exceeds the KP threshold 1/e (D40.3), so the unresummed cluster series is not usable;
  - (b) is computed exactly (D41 table);
  - a convergent bound for the sum over (c) around the resummed measure is **OFFEN**.
- The minimal missing estimate is a Dobrushin–Kotecký–Preiss condition for the junction activities relative to Π(1+ζ). It requires a bound on the triple-junction fusion sums that is not computed here.

**D45 — Compression-gap lemma: absolute-value certification of label-space errors is exponentially expensive (2026-12-11).**

*D45.1 (BEDINGT on the Finner bound of D39).*
- Setting: a compression acts on channel labels, i.e. it perturbs each channel configuration α with |η(α)| ≤ ε Π_p c_{j_p}, where c_j = (2/β)kI_k(β) and k = 2j+1.
- Using |∫Πχ| ≤ Πd, the total error is bounded by ε Σ_α Π c d = ε Π_p w(1) = ε e^{βP}, the value of the absolute-value network.
- Relative to Z this is ε e^{P(β − f)} with f = P^{−1}log Z. By the Finner bound (D39) f ≤ f_up(β) = (1/6)ln(2I₁(6β)/(6β)), so g(β) := β − f_up(β) > 0.
- Hence *this certification* reaches relative accuracy δ only if ε ≤ δ e^{−g(β)·6n⁴}: exponentially small in the volume. This is a sufficient condition from the absolute-value bound, not a proven lower bound on the cost. The worst-case error is ε Σ_α Πc|A(α)|, and whether that exceeds Z exponentially is OFFEN (next probe: compute Z_abs/Z on 2⁴ at K = 2).

*D45.2 (EMPIRISCH, values of g; rigorous lower bounds, since f_up is an upper bound):*

| β | 1 | 2.5 | 6 | 20 |
|---|---|---|---|---|
| SU(2) | 0.497 | 0.719 | 0.935 | 1.235 |
| U(1) | 0.299 | 0.377 | 0.451 | 0.552 |

*D45.3 (consequence).*
- Pointwise-in-U truncation (D43) avoids the factor because its error is relative to w(U) at every U.
- Channel-space compressions (SVD/TRG truncations of the label tensors, MK bond moving) do *not* avoid it unless the error is certified relative to the actual signed contraction. That requires sign information which the absolute-value bound discards.
- g > 0 for U(1) as well, so the obstruction is group-blind (negative control passes: it says nothing about the gap).
- Along the trajectory β(n) = O(log n) the cost worsens: g(β) = (1/4)ln(6β) + O(1) for SU(2) and (1/12)ln(12πβ) + o(1) for U(1), from the Bessel asymptotics of f_up (EXTERN Debye/Amos).
- **With the absolute-value bound and time-cut exact contraction, global compression errors along the physical trajectory are certifiable only for pointwise truncation (D43) or for lossless contraction (interface rank ≥ 2^{L³/4}, D44.2).** Signed error control is the missing tool.
- All five obligations remain OFFEN.


**D46 — Sign structure of the spin-½ character expansion (2026-12-11; closed by owner decision; Rust `solver/ym_sign/main.rs`, `results/ym_sign_selftest.txt`).**

- **Formula (BEWIESEN; derivation plus exact control).** For faces carrying spin ½,
  A(α) = ∫Π_f χ_{1/2}(U_f) = Σ_π Π_ℓ W_{n_ℓ} · Π_{components C of Σ'_π} ν^{k(C)} 2^{χ(C)−F(C)},
  where:
  - π runs over perfect pairings of the n_ℓ strands at each link;
  - W_n = 4^{n/2}/Π_{m≤n/2}(2m+2), the ratio of S³ moments to independent pairs (W_2 = 1, W_4 = 2/3, W_6 = 1/3);
  - Σ'_π is the surface glued from the faces along the paired sides;
  - ν = −1 is the Frobenius–Schur indicator of spin ½, and k is the crosscap number (0 if C is orientable).
- **Control.** 11/11 abstract words agree with exact quadrature over 2I (600-cell, spherical 11-design), with differences ≤ 2e−14. The words include RP² (−1), the Klein bottle (½), and 4- and 6-strand mixtures with negative values (−2/9, −1/2, −2/3).
- **Consequence.** Negative α-weights arise only through odd crosscap numbers of glued surfaces. This is a non-abelian property (ν = −1). For U(1), A ≥ 0.
- **Not pursued further (owner, 2026-12-11).** Z_abs/Z depends on the chosen representation. The Wilson weight is positive for real β, so this sign problem belongs to the representation, not to the model. The polymer identity Z_abs/Z = Z_{|ρ|}/Z_ρ (factorisation over link-disjoint components) and the evaluator are kept as tools only.
- **Triple-junction formula (Vermutung; derivation only, no independent evaluation).** Take three facets C₁, C₂, C₃ of a 4-cube around a common link. Vertex amplitudes give two tetrahedra (6j symbols) and otherwise thetas. This yields
  Ξ_{ABC} = Σ Π_i d_{λi} r_{λi}⁴ · Π_{i<j} d_{σij} r_{σij} · {λ1 λ2 σ12; σ23 σ13 λ3}².
  - Consistency checks: with all labels 0 it gives 1, and with a single cube it gives ζ.
  - An independent check by the strand evaluator (λ = ½, σ = 1) is still open.

**D47 — Doubling residual R: verification, equivalence, decomposition (owner derivation 2026-12-11, checked; Rust `solver/ym_wedge/main.rs`, `results/ym_wedge_control.txt`).**

*D47.1 (BEWIESEN; owner identities checked).*
- Setting: T is the positive self-adjoint Wilson transfer matrix (Osterwalder–Seiler reflection positivity, ZITAT/EXTERN), with eigenvalues t_0 > t_1 ≥ …, and A = T^{n/2}.
- Identities:
  - Z(n)² − Z(2n) = 2‖∧²A‖²_HS = 2Σ_{i<j}λ_i²λ_j²;
  - R = 1 − Z(2n)/Z(n)²;
  - d = 2 log Z(n) − log Z(2n) = −log(1−R);
  - Δ_2 = 8d₁ + 4d₂ + 2d₃ + d₄, via the telescope over the four anisotropic doublings.
- A sufficient condition is R_i < 1 − e^{−1/7680} = 1.30200e−4 (OFFEN). Each d_i ≥ 0 holds in every direction and on every torus shape: T = V^{½}KV^{½} with K ≥ 0, because I_{2j+1}(β) > 0.
- Rank-one form: R ≤ 2η² − η⁴, so η < 0.8069 % suffices.
- Truncation (owner §5, checked):
  - |A_K − A| ≤ ((1+ε)^P − 1)A holds pointwise on the kernel, because the integrand is positive;
  - hence δ_A ≤ e^{Pε} − 1;
  - and η_A ≤ δ_A + (1+δ_A)η_K by the triangle inequality.
  - The truncation part is therefore closed by D43, for real β.
- Numerical control: the identity and the bounds were checked on 20 random positive kernels. Where R ≥ 1e−8 the agreement is exact to rounding. Deviations ≤ 1e−2 occur only at R ~ 1e−14 (f64 cancellation).

*D47.2 (BEWIESEN, equivalence).*
- Define ρ := Σ_{i≥1}(t_i/t_0)^n = Z(n)/t_0^n − 1. Then 2ρ/(1+ρ)² ≤ R ≤ 2ρ.
- The criterion is therefore *equivalent* to ρ_i ≲ 6.52e−5 per geometry. It is not weaker. Temporal gauge is harmless: Z = Tr(TⁿP_G), P_G commutes with T, and the projected kernel is continuous and positive, so the operator is trace class and Jentzsch applies.
- Markov form: P = Ψ₀⁻¹TΨ₀/t₀ is the Doob transform (Ψ₀ > 0 by Jentzsch/Perron–Frobenius for the positive kernel). Then ρ = Tr Pⁿ − 1 = E_π[χ²(P^{n/2}(x,·) ‖ π)], with π = Ψ₀².
- **The target is χ²-mixing of the ground-state slice chain within half the box length, to 6.5e−5, uniformly in a.**
- Uniform (Doeblin/Birkhoff) minorisation gives R ≤ ½(κ−1)², with κ the supremal cross-ratio of the kernel. κ is controlled by worst-case boundary configurations and is not expected to stay bounded as the spatial lattice volume grows (OFFEN, heuristic). Only an L²/spectral route remains.

*D47.3 (BEWIESEN, flux decomposition).*
- Z(n) = Σ_{e∈ℤ₂³} Z_e, with Z_e obtained from twisted partition functions by the 't Hooft Fourier transform (EXTERN, standard).
- Hence ρ = ρ_{e=0} + (1+ρ_{e=0}) Σ_{e≠0} Z_e/Z_{e=0}.
- The R criterion forces Σ_{e≠0} Z_e/Z_0 < 6.5e−5. This is a quantitative form of OBL-FLUX-E.
- The rest, ρ_{e=0} < 6.5e−5, is the gap with multiplicities in the flux-free sector.

*D47.4 (controls).*
- **Maxwell:** 12 single-photon states with |k| = 2π/L (2 polarisations × 6 momenta), and lattice energy 2 sin(π/L) ≤ 2π/L. This gives ρ ≥ 12e^{−2π} = 2.24e−2 and R ≥ 4.29e−2. Maxwell is rejected for every L, about 330 times above the threshold. The owner's single-mode bound 1.864e−3 is conservative.
- **Necessary box size for SU(2) (EMPIRISCH, using EXTERN lattice spectroscopy):** the condition needs n₀E_min ≥ 9.64 + ln(multiplicity).
  - Flux states E ≈ σn₀ − π/(3n₀), 3 single flux sectors: n₀√σ ≳ 3.4.
  - 0⁺⁺ glueball (m ≈ 3.7√σ): n₀√σ ≳ 2.6.
  - Small boxes: by Lüscher 1983 and Koller–van Baal 1988 (EXTERN), n₀E → 0 through the zero-mode dynamics, so the condition is violated there, just as for Maxwell.
  - The Lüscher term is used at n₀√σ ≈ 3.4, at the edge of its validity (EMPIRISCH).
- **The starting condition is attainable only in boxes of at least ≈ 3.4/√σ (≈ 1.5 fm).** That is the confining, non-perturbative regime.

*D47.6 (owner Doeblin bound, checked 2026-12-11).*
- **Claim checked (BEWIESEN):** the electric kernel satisfies e^{−βN_e} ≤ K ≤ e^{βN_e} (N_e = 3n³), and these bounds survive the gauge projection. Doeblin then gives λ₁/λ₀ ≤ 1 − e^{−2βN_e}.
  - At β = 2.5 on 4⁴: 2βN_e = 960, contraction e^{−960} ≈ 10^{-416.9}.
  - Valid but useless. This is the volume-extensive behaviour of uniform minorisation predicted in D47.2.
- **Correction to the necessary ratio:** with one non-degenerate excited state, R = 2ρ/(1+ρ)² and ρ = (λ₁/λ₀)ⁿ.
  - R < 1.302e−4 therefore requires ρ < 6.51e−5. On 4⁴ (n = 4) that means λ₁/λ₀ < (6.51e−5)^{1/4} = 0.0898.
  - The owner's value 0.1068 = (1.302e−4)^{1/4} sets R ≈ ρ and is too generous by a factor of 2 in ρ.
  - Multiplicity m tightens this further, to (6.51e−5/m)^{1/4}.
- **Consequence:** any useful route must control the spectral gap in L² (ground-state measure). Uniform (sup/inf) kernel bounds necessarily scale with N_e.

*D47.7 (owner error budget, checked 2026-12-11; no new obligation).*
- **Decomposition (BEWIESEN):** Z₀ = λ₀ⁿ(1+x) and Z = Z₀(1+y), so ρ = x + y + xy exactly.
- **Budget (BEWIESEN, with the right inequality):**
  - Since Σp_i² ≥ p₀² = (1+ρ)^{−2}, we have d = −log(1−R) ≤ 2 log(1+ρ) = 2 log(1+x) + 2 log(1+y).
  - So x_i, y_i ≤ c := e^{1/30720} − 1 = 3.2553e−5 gives d_i ≤ 1/7680 and Δ₂ ≤ 1/512 (equality at the boundary, so strict < is needed for strict <).
  - The coarser bound R ≤ 2ρ would *not* suffice here: 2((1+c)² − 1) = 1.302126e−4 > 1.301999e−4.
- **y is an existing obligation, not a new one (BEWIESEN, given the EXTERN 't Hooft Fourier transform):**
  - Z_e = 2^{−3}Σ_k(−1)^{e·k}Z[k], where Z[k] = Tr(TⁿΩ_kP_G) is the partition function with temporal twist k ∈ ℤ₂³. Z[k] > 0 because the twisted Wilson weight is positive, so z_k := Z[k]/Z[0] ∈ (0,1].
  - Then 1 + y = Z[0]/Z₀ = 8/(1 + Σ_{k≠0} z_k), hence
    y ≤ c ⇔ Σ_{k≠0} (1 − Z[k]/Z[0]) ≤ 8c/(1+c) = 2.6041e−4.
  - That is exactly the twist-ratio statement of OBL-FLUX/OBL-FLUX-M (twist free energies F_k ≈ 0, i.e. centre-vortex free energies vanish), now with a number.
  - On the isotropic n⁴ box (geometry 1), temporal twists (0,i) are lattice-symmetric to spatial plane twists. Mixed k (two or three components) are not lattice-equivalent and are counted separately (7 terms).
- **x is the finite-volume gap content of OBL-HSTART.**
- **OBL-RHO is therefore a reformulation of the H_start^it target with exact constants, not an additional obligation.** Its two halves are:
  - y: quantitative OBL-FLUX-M, the centre-vortex free energy;
  - x: the neutral finite-volume gap.
- **Group specificity (control):** for U(1) there is no discrete twist. Electric flux states have n₀E ~ g²/2, so y = O(1) and the criterion fails. The y half needs the centre ℤ_N, which U(1) lacks.
- **Box size (owner correction):** n₀√σ ≳ 3.4 from D47.4 uses non-rigorous spectroscopy (σ, Lüscher term). It is *not* a proof input, only an orientation for where the mechanism must act.

*D47.5 (assessment of mechanisms; all OFFEN).*
- (M1) **Centre flux tension:** a non-abelian ℤ₂ structure; U(1) has no discrete flux gap. It addresses ρ_flux. It needs σn₀² − π/3 ≥ 10.74 uniformly, i.e. σn₀² ≳ 11.8. That is OBL-FLUX-E with a number attached.
- (M2) **Group curvature (Bakry–Émery):** Ric_{SU(N)} > 0 while U(1) is flat. The curvature is O(1), but the Hessian of the action is O(β), so this distinguishes SU(N) from U(1) only where it dominates (strong coupling). Known windows are strong coupling only (EXTERN, not checked here). At the scale n₀√σ ≈ 3.4 the effective coupling is not small, so the circularity with H_start^it remains.
- (M3) **∧²/replica-swap form:** 1 − R = Z(2n)/Z(n)² is the swap-defect ratio of two replicas. This is a useful representation-free formulation, but it is not a mechanism.
- **Conclusion:** R is the correct representation-independent target. R itself mixes finite-box and mass-gap effects; its flux decomposition (D47.3) separates them. It reduces H_start^it to two quantitative sub-goals:
  - (i) Σ_{e≠0} Z_e/Z_0 < 6.5e−5;
  - (ii) ρ_{e=0} < 6.5e−5;
  both in all four doubling geometries, uniformly in a, at n₀√σ ≳ 3.4. No constructive mechanism for either is available yet. All five obligations remain OFFEN.


**D48 — Brown–Weisberger (BW) backgrounds: verification and range (owner proposal 2026-12-11; literature EXTERN, not re-read here).**

*D48.1 (BEWIESEN, owner computation reproduced).*
- Setting: [T_a,T_b] = ε_{abc}T_c, ‖T_a‖ = 1, A₀ = ΩT₃, A_z = εT₁ constant.
- Field strength and derivatives:
  - F_{0z} = [A₀,A_z] = Ωε T₂, so E = Ωε;
  - D₀F_{0z} = −Ω²ε T₁;
  - D_zF_{0z} = Ωε² T₃.
- Hence ‖D₀F‖² + ‖D_zF‖² = E²(Ω²+ε²) ≥ 2|E|³ (AM–GM).
- The source-free equations fail: D_μF^{μz} ∝ T₁ ≠ 0 and D_μF^{μ0} ∝ T₃ ≠ 0. External or self-generated currents are therefore required (consistent with Pereira–Vachaspati §VII, EXTERN).

*D48.2 (BEWIESEN, range of the bound).*
- (a) The bound holds on the BW family only. The same pointwise field strength E T₂ is also generated by the abelian embedding A₀ = 0, A_z = +tE T₂, for which D_μF = 0 (everything ∝ T₂). Hence inf ‖DF‖² over all potentials with that F is 0. ‖DF‖² is gauge-invariant but not a function of F, so the bound is not a lower bound in terms of F (or flux) alone.
- (b) ‖DF‖² is not a term of the Yang–Mills Hamiltonian (that is ½(E²+B²)). An energy statement can only come from the fluctuation operator (Hessian) around the background, not from ‖DF‖².
- (c) (direction BEWIESEN; flux-energy bullet heuristic/OFFEN) **Direction:** OBL-FLUX-M/y needs *high* energies of the flux sectors (Z_e/Z₀ small). A flux configuration that is stable against Schwinger decay and has low energy *increases* Z_e. Protection from dissipation therefore works against y.
  - Classically, the minimal energy of a homogeneous flux Φ in a box of side L is Φ²/(2L) → 0. This is the classical abelian analogue only. It does not transfer to ℤ₂ centre flux, which is a quantum label. Known behaviour (Koller–van Baal, EXTERN, from memory): exponentially small (tunnelling) at small L, σL at large L. Neither is Coulomb-like.
  - Flux suppression (σL) is a quantum effect that classical or semiclassical BW backgrounds do not deliver.

*D48.3 (rigorous core of the "fluctuations generate the stabiliser" idea; neutral sector).*
- An analogous algebraic mechanism, F = [A,A] ≠ 0 only for non-abelian groups, appears in the zero-mode quantum mechanics of the small torus: H = −½Δ + ¼Σ_{i<j}‖[X_i,X_j]‖².
  - In the non-compact truncation the potential has flat valleys (commuting X), yet the spectrum is discrete (B. Simon, Ann. Phys. 146 (1983) 209; Lüscher, Nucl. Phys. B219 (1983) 233; EXTERN, from memory).
  - Mechanism: transverse zero-point energy ∝ |X| along the valleys (Born–Oppenheimer). This is analogous to J_quantum (heuristic); Simon proves discreteness of the spectrum, not a current equation.
  - U(1): there is no commutator term. On the torus the constant modes are compact (large gauge transformations), so the zero-mode spectrum is discrete only through compactness, with n₀ΔE = O(g²). The criterion fails by magnitude, not by continuity.
- **Quantitative:** by scaling, the gap ΔE = E₁ − E₀ satisfies ΔE·L = κ g^{2/3} + O(g^{4/3}) with a group constant κ (EXTERN, not computed here). The criterion x ≤ 3.26e−5 needs n₀E ≥ ln(1/x) = 10.33 + ln(multiplicity), i.e. κ g^{2/3} ≳ 10.3.
  - In the regime where the zero-mode reduction is controlled (g small) this fails, and it fails more strongly as g decreases. That is the small-box failure of D47.4.
  - The mechanism gives positivity but not the required magnitude. Bridging to g = O(1) is the same non-perturbative gap.
*D48.5 (holonomy rotor; owner proposal 2026-12-11; Vachaspati 2022 §V and Ali, PLB 2026, EXTERN, not re-read).*
- **Arithmetic (BEWIESEN):**
  - H = ℓ²/(2I) gives Δ = 1/(2I).
  - With the δ shift, (n−δ)²/(2I) for δ = ⅓: E = 1/(18I) and 4/(18I), so Δ = 1/(6I). For δ = 0, Δ = 1/(2I).
  - With I = ε²V, Δ → 0 as V → ∞.
- **Identification (BEWIESEN, classical reduction):**
  - The gauge-invariant rotor coordinates on the torus are the Cartan holonomies. These are exactly the flat valleys (commuting zero modes) of the commutator QM of D48.3.
  - For SU(2) with A_i = (θ_i/L)T₃ (g restored), the kinetic term is (L/2g²)θ̇_i², so the classical I = L/g². The conjugate momentum is the electric flux. Quantum mechanically, the valley potential (Lüscher / Koller–van Baal, EXTERN) localises the holonomies near the centre elements, and the centre-flux energy is a tunnelling splitting, not g²/(2L).
  - ℓ odd ↔ centre flux e ≠ 0, which belongs to y. ℓ even (after the Weyl identification ℓ ~ −ℓ) lies in e = 0, which belongs to x.
- **U(1) control (BEWIESEN):**
  - Maxwell on the torus has the same compact holonomy rotor, I = L/g², Δ = g²/(2L), with Δ·L = g²/2 independent of L.
  - A quantised rotor with finite inertia is therefore group-blind. It yields a finite-volume gap but not a mass gap, and it is rejected by the criterion (n₀Δ ≥ 10.33 would need g² ≳ 20.7).
  - The non-abelian content can only lie in the L-scaling of I_eff, through the commutator confinement of the transverse modes and the fluctuation-induced valley potential (Lüscher / Koller–van Baal, EXTERN).
- **What a proof would need (OFFEN, three precise gaps):**
  - (i) **Lower bound instead of a reduced model.** A rotor gap of a truncated or variational model gives no lower bound for H by min–max; only upper bounds. Needed is an operator inequality H − E₀ ≥ c(1 − Π₀) on the relevant sector. With a coupling between rotor and the remaining degrees of freedom this does not follow from the rotor spectrum.
  - (ii) **Uniform inertia.** I_eff ≤ I* uniformly in L and a. For the flux sector, n₀Δ ≥ 10.4 means flux energy bounded below. That is the confinement statement OBL-FLUX-M again (circular).
  - (iii) **Local to global.**
    - Knabe / Nachtergaele (martingale) theorems need a frustration-free Hamiltonian. Kogut–Susskind is frustrated (electric versus magnetic terms).
    - The alternative is a Poincaré inequality for π = Ψ₀² (D47.2) via local gap plus strong spatial mixing (Martinelli–Olivieri, Stroock–Zegarlinski; EXTERN). Strong spatial mixing is itself decay of correlations, i.e. the mass gap.
- **Assessment:** the rotor is the correct reduced dynamics (zero-mode valleys with centre sectors), but none of (i)–(iii) is closed. Priority if pursued: (iii), because there both halves x and y run through the same Poincaré inequality.

*D48.6 (exact abelian rotor control; owner formula, checked 2026-12-11).*
- **Setting:** free compact Maxwell, I = L/g², E_e = g²|e|²/(2L), e ∈ ℤ³, with L_t = L. Parity sectors play the role of the centre sectors.
- **Formula:** 1 + y = [Σ_{k∈ℤ} e^{−g²k²/2} / Σ_{k∈2ℤ} e^{−g²k²/2}]³.
  - Poisson summation gives y → 7 as g → 0.
  - Numerically: y = 7.000 at g = 0.5, 1.05 at g = 2, 6.8e−2 at g = 3, 2.0e−3 at g = 4, 3.17e−5 at g = 4.93.
- **Consequence:**
  - The y half rejects Maxwell only at weak coupling; at g ≳ 4.93, y ≤ 3.26e−5 would be satisfied.
  - The *combined* criterion rejects Maxwell for every g, through the photons in x (ρ ≥ 12e^{−2π}, D47.4).
  - The rejection is therefore dynamical (massless photons), not structural (group or rotor).
- **Mixed fluxes:** the Fourier identity of D47.7 covers only the magnetic sector m = 0 of the periodic Z(n). The full mixed flux obligation (OBL-FLUX-M with m ≠ 0, OBL-FLUX) is kept unchanged.

- *D48.4 (assessment).*
  - Assessment (not a theorem): BW/commutator is a plausible group-specific structure. The U(1) control discriminates by magnitude.
  - Neither half follows from it:
    - y needs quantum confinement, against which classical BW works;
    - x needs the magnitude of the commutator gap at strong effective coupling.
  - The self-consistency equation D_νF^{νμ} = J^μ_quantum[A] has only a heuristic Born–Oppenheimer analogue in the zero-mode truncation. In the full Wilson measure it is OFFEN.
  - All five obligations remain OFFEN.


**D49 — Zero-mode commutator model: owner operator inequality checked, explicit gap, quantitative range (2026-12-11; Rust `solver/ym_zeromode/main.rs`, `results/ym_zeromode.txt`).**

*D49.1 (BEWIESEN, owner derivation checked).*
- **Model:** H₀ = −½Σ_iΔ_{x_i} + ½Σ_{i<j}|x_i×x_j|² on L²(ℝ⁹), with the gauge sector = SO(3)-invariant functions (diagonal colour rotation).
- **Single-pair bound:** |x_i×x_j|² = |x_i|²|x_j^⊥|², and −½Δ_{x_j} ≥ −½Δ_⊥. This gives a 2D oscillator with ω = |x_i|, so −½Δ_{x_j} + ½|x_i×x_j|² ≥ |x_i|.
- **Splitting:** write −½Δ_j = 2·(−(a/2)Δ_j) − (r/2)Δ_j with 2a + r = 1, and halve each pair term. Each ordered pair then gives √(a/2)|x_i|. With r = ½ (a = ¼):
  **H₀ ≥ K := −¼Δ_{ℝ⁹} + 2^{−1/2}Σ_i|x_i|.**
- **Gauge projection:** both operators commute with SO(3), so the inequality and min–max hold on the invariant subspace.
- **Consequences:** K has compact resolvent, so the spectrum of H₀ is discrete.
- **Ground-state bound:** E₀ ≤ (9/4)(2^{1/3} + 2^{−2/3}) = 4.25223, from the Gaussian trial ψ = e^{−α|x|²/2} with α = 2^{1/3}. Check: E(α) = 9α/4 + 9/(4α²).
- **Trace bound:** Tr e^{−sH₀} ≤ Tr e^{−sK} ≤ (πs)^{−9/2}(8π·2^{3/2}/s³)³ (Golden–Thompson plus heat kernel), correct.
  - Limitation: it decays only like s^{−13.5} and does not capture e^{−sE₀}. It is useless for x, because x is a ratio to the ground-state weight.
- Provenance: Lüscher 1983 (Nucl. Phys. B219) and Simon 1983 (EXTERN, from memory) contain the discreteness. The explicit constant K here is the owner's derivation, checked.

*D49.2 (BEDINGT on the uncertified ODE value ε_{1,1} > 3.213; λ₂ itself is exact via Airy zeros; new: explicit gap in the gauge sector).*
- **Exact spectrum of K:**
  - K = Σ_i k(x_i) with k = −¼Δ₃ + 2^{−1/2}|x|.
  - Scaling gives k-levels ½ε_{n,l}, where −u'' + (l(l+1)/r² + r)u = εu.
  - Controls: ε_{1,0} = 2.33811 and ε_{2,0} = 4.08795 (Airy zeros) are reproduced.
- **Invariant sector:** SO(3) invariants exist in V_{l₁}⊗V_{l₂}⊗V_{l₃} iff the triangle condition holds (multiplicity 1).
  - λ₁(K|inv) = 3.50716;
  - λ₂ = 4.38208 (threefold: one radial excitation; exact via Airy zeros);
  - λ₅ = 4.53031 (l = 1,1,0; ODE).
- **Result:** 3.50716 ≤ E₀(H₀|inv) ≤ 4.25223, and **E₁ − E₀ ≥ λ₂(K|inv) − E₀^{up} = 0.1298** (dimensionless).
- **Numerical accuracy:** RK4 shooting with h = 1e−3 on [0, 18], 60 bisection steps. The Airy controls agree to 5 digits. Certified (interval) ODE bounds are not done.

*D49.3 (EMPIRISCH plus analytic scaling; quantitative range).*
- **Scaling:** H^{(0)}_phys = (g^{2/3}/L)H₀. With L_t = L the weight in the trace is e^{−τH₀}, τ = g^{2/3}.
- **Bound on x:** x_red ≤ Σ_{k≥2} e^{−τ(λ_k(K|inv) − E₀^{up})}. The spectrum is complete below 6.233 (lowest omitted single-coordinate level plus two ground levels). The tail above it is bounded by e^{τE₀^{up} − (τ−1)·6.233}·Tr e^{−K}, using the trace bound of D49.1 at s = 1; at τ ≥ 50 it is ≤ 1e−37.
- **Values:**

| τ | 10 | 50 | 80 | 100 | 150 |
|---|---|---|---|---|---|
| x_red ≤ (incl. tail) | 1.0 | 4.5e−3 | 9.2e−5 | 6.9e−6 | 1.0e−8 |

- **Requirement:** x ≤ 3.2553e−5 needs τ·gap ≥ 10.33 + ln 3 = 11.43 (the gap level is threefold).
  - With the rigorous gap 0.1298: τ ≳ 88, i.e. g ≳ 830. (Earlier "τ ≳ 80, g ≳ 710" omitted ln 3 and contradicted the table; corrected after the refuter check.)
  - Even with an assumed true gap of O(1) (not computed): g^{2/3} ≳ 11, i.e. g ≳ 35.
  - The zero-mode reduction is controlled only at small g (Lüscher). **The mechanism is proved and explicitly quantified, but in its region of validity it is short of the criterion by orders of magnitude.**
- **U(1) remark:** in the ℝ⁹ (non-compact) truncation there is no commutator, H is free and the spectrum is continuous. On the true torus the zero modes are compact and the spectrum is discrete with gap O(g²) (D48.3, corrected).
- **Owner correction on inertia:** what matters is the *upper* bound I_eff ≤ I*. D48.5 already uses it in this form. Agreed.

*D49.4 (OFFEN, next step on the owner's route).* Extend the oscillator lower bound to the full gauge-projected field Hamiltonian.
- The non-zero modes (k ≠ 0) have kinetic gaps ≳ (2π/L)|k| in the harmonic part, plus commutator couplings to the zero modes.
- Wanted is an operator inequality H_KS ≥ c₁K_{zero} + c₂N_{k≠0} − C, with constants uniform in a. That needs control of the UV modes, which is the Bałaban regime (EXTERN).
- Even if successful, D49.3 suggests (zero-mode sector only) that the bound would become effective only for g ≳ 35–830, outside the controlled regime.


**D50 — Acceleration audit and certification of the open numerical input of D49.2 (2026-12-11; directive "Native Parallel Mathematical Acceleration").**

*D50.1 (Temple lower bound for ε_{1,1}; BEDINGT only on floating-point quadrature; Rust `solver/ym_temple/main.rs`, `results/ym_temple.txt`).*
- **Bound used:** Temple's inequality ε₁ ≥ E − σ²/(β−E). Here β = a₂ = 4.087949444130970 ≤ ε_{2,0} ≤ ε_{2,1}: adding 2/r² ≥ 0 raises every eigenvalue by min–max, so this is rigorous.
- **Trial:** u = r²(1 + p₁r + p₂r² + p₃r³)e^{−cr^{3/2}−dr²} with d ≥ 0, so u lies in the domain.
- **Result:** E = 3.361258557 and σ² = 6.6e−5, hence **ε_{1,1} ≥ 3.361167**. The value is stable to 1e−12 under panel doubling 200 → 1600 (32-point Gauss–Legendre on graded panels).
- Together with the Rayleigh value: ε_{1,1} ∈ [3.361167, 3.361259]. The shooting value 3.36125 lies inside.
- **D49.2:** the ordering condition ε_{1,1} > 3.2130 holds with margin 0.148. The gap bound E₁ − E₀ ≥ 0.1298 therefore no longer depends on the shooting value, only on floating-point quadrature in the Temple integrals (not interval arithmetic).

*D50.2 (audit; EMPIRISCH).*
- **Hardware:** 8 cores, Intel Broadwell, AVX2/FMA, *no AVX-512, no GPU*. AVX-512 kernels and PTX/SASS specialisation cannot run on this host.
- **Solver timings:** 45 YM solvers built with `rustc -O -C target-cpu=native`; runs capped at 30 s.
  - The great majority finish in < 1 s.
  - ym_cumulant_enum takes 11 s.
  - Over 30 s: ym_feshbach_cert (2+1D L = 1 toy model), ym_coercive_probe (probe) and ym_final_viz (visualisation).
- **Finding:** no open obligation (OBL-UB, OBL-AN, OBL-FLUX-E, OBL-FLUX-M, H_start^it) is limited by compute time.
  - They are uniformity statements in a and volume (D47–D49), which no finite computation reaches without a prior mathematical reduction to finitely many checks.
  - Such a reduction (e.g. RG induction with a finite block check) does not currently exist.
- **Consequence:** handwritten AVX2 kernels and parallel reductions or scans would shorten seconds-long runs, but they would close no obligation.
  - Per the directive ("elimination of unnecessary operations before physical acceleration", "no speculative architectural extensions") they are **not** implemented.
  - The criterion for doing so later: a certification whose size is limited by compute and whose result would discharge an obligation.
- **External sources:** used as references only, no code taken over.
  - Licences: OxiCUDA Apache-2.0, CuPBoP Apache-2.0, LIBXSMM BSD-3.
  - CCCL, cuda-tile, OpenCUDA and OpenPTXas show NOASSERTION on GitHub and are therefore REFERENCE_ONLY.
  - The usable patterns (segmented reduction, scan, tiled GEMM) are textbook algorithms.
- **D49 provenance:** D49 is the quantitative instance of the older obligations OBL-VALLEY and OBL-WINDOW (block-model gap for λ = κg^{2/3}). T038 notes that a block-model gap does not transfer to 4D.

**D51 — Voraussetzungs-Audit der vorhandenen Uniformitätssätze gegen das volle SU(2)-Wilson-Maß entlang β(a) (2026-12-11, Owner-Auftrag „Wiederverwendung statt Neuformulierung“).**

| Satz | Objekt (wörtlich aus der Datei) | Voraussetzung | Status für SU(2)-Wilson entlang β(a) |
|---|---|---|---|
| T004 Kor. 3.3 | Wilson-Transferoperator, jedes endliche Γ | \|β\| ≤ 1/(400 D (b+1)), D = max_e Σ_{p∋e}\|∂p\| (3D-Schnitt: D = 16, also \|β\| ≤ 7,8·10⁻⁵ in T004-Normierung) | nur starke Kopplung = grobstes Gitter; Lücke in Gittereinheiten. Für β → ∞ verletzt. **Basisfall-Kandidat, kein Uniformitätssatz.** b hängt über k von β ab; das echte Fenster ist noch kleiner. |
| T020–T029 | „SU(2) chain“, X_i ∈ ℝ³, g = 1 (T018 Z. 4, T020 §1) | Pfaddarstellung (T027 BEWIESEN); OBL-INFL (T028 §5), volumenfreie Tensorisierung/OBL-MIX (T029 §3) | **anderes Objekt** (reduziertes Kettenmodell, nicht Wilson-Maß); dazu intern OFFEN |
| T062–T064 | abstraktes Martinelli/BCC-Schema | c_k < 1, Σ c_k < ∞, Σ 1/m_k < ∞, gleichmäßig in Blöcken, Randbedingung ξ und entlang β(a) (T062 §3, T064 §1) | Schema BEWIESEN (ZITAT); Σc_k < ∞ hinreichend nur für dyadische Rekursion, alternativ fester δ bei Zwei-Farben-Split + Intra-Farben-Tensorisierung (T062 §7); Objekt ist das KS-Grundzustands-Schnittmaß ν bei festem a (T062 Z. 9); Eingabe für SU(2) OFFEN; Sup-Norm-Kriterium WIDERLEGT nur für nicht-kompakte Spins, für SU(2) OFFEN (T064 §6) |
| D47 | thermische Spur Z(n) | x, y < e^{1/30720} − 1 = 3,2553·10⁻⁵ | hinreichend, OFFEN (OBL-HSTART, OBL-FLUX-M) |

**D51.1 (Audit-Befund, belegt durch die Zeilen oben).** Kein Satz der Liste hat für SU(2)-Wilson bei mittlerem β (Übergangsbereich) verifizierte Voraussetzungen. Jede Anwendungslücke ist dieselbe Größe: eine Mischungs- bzw. Korrelationsschranke, gleichmäßig entlang β(a), im Übergangsbereich. Die Zeile „T026–T027 uniforme physikalische Zeitlokalisierung“ betrifft das Kettenmodell, nicht Wilson; die Zeile „T004 volumenuniform“ gilt nur bei starker Kopplung.

**D51.2 (Unterscheidung zweier Rekursionen; BEWIESEN als Feststellung).** T062–T064 rekurrieren über die **räumliche Blockgröße ℓ_k bei festem a** (Box → unendliches Volumen). Die Owner-Rekursion m_{n+1} ≥ (1−ε_n) m_n läuft über die **Auflösung n** (a_n → a_n/2, Renormierungsgruppe). Die zweite Rekursion kommt unter unseren bewiesenen Sätzen nicht vor; vorhanden ist nur ihr möglicher Basisfall (T004, grobes Gitter). Gebraucht werden beide: Auflösungsrekursion für a → 0, räumliche für L → ∞.

**D51.3 (Präzisionsanforderung an den Induktionsschritt; BEWIESEN, elementar, gegeben die Trajektorienwahl).**
(i) Für ε_n ∈ [0,1): Π(1−ε_n) > 0 ⇔ Σ ε_n < ∞ (Standard: log(1−ε) ≍ −ε).
(ii) Die Trajektorie werde durch β_n := 4/g_n² mit der Zwei-Schleifen-Laufkopplung bei a_{n+1} = a_n/2 festgelegt (Definition, keine Behauptung); dann g_n² = 1/(2 b₀ n ln 2) + O(log n / n²), b₀ = 11/(24π²) für SU(2).
(iii) Folgerung: Ein Schrittfehler ε_n ≥ c·g_n² (c > 0) gibt Σ ε_n = ∞, das Produkt ist 0 und die Rekursion liefert nichts. Der Induktionsschritt muss summierbar sein, z. B. O(g_n⁴) ≍ 1/n² oder O(a_n²).
(iv) Deutung (Vermutung, Störungstheorie, nicht bewiesen): Der echte Schrittfehler ist die Differenz m(1 + c g_{n+1}² + …)/m(1 + c g_n² + …) − 1 = O(g_n⁴) + O(a_n²) (Symanzik). Er teleskopiert. Ein Einschrittargument, das nur „|m_{n+1}/m_n − 1| ≲ g_n²“ kennt, schließt daher grundsätzlich nicht. Nötig ist eine Zwei-Schleifen-genaue Schrittkontrolle mit rigorosem Rest (Bałaban-Typ). Im Übergangsbereich ist g_n² nicht klein, also gibt es dort keine Störungsentwicklung. Dort bleibt nur ein endlicher, zertifiziert gerechneter Abschnitt der Trajektorie.

**D51.4 (Owner-Präzisierungen, übernommen).** Eine uniforme Lücke gibt keine uniforme TV-Mischzeit: Die Schranke t_mix(ε) ≤ log(1/(ε π_min))/γ* (Levin–Peres Thm 12.4, diskrete Zeit: absolute Lücke) ist nur eine obere Schranke. Auf SU(2)^E (Haar, kontinuierlich) gibt es kein positives π_min; die Schranke ist dort leer. Clay verlangt nur die Lücke (Masse), nicht die TV-Mischzeit. D47 (thermische Spur) ist hinreichend. **Unabhängigkeit von Lücke und Spur (BEWIESEN, Owner-Gegenbeispiel, nachgerechnet):** Sei P_N = e^{−m a_N} I + (1 − e^{−m a_N}) Π_N auf N Zuständen, Π_N die Projektion auf die Konstanten. Die Eigenwerte sind 1 (einfach) und e^{−m a_N} ((N−1)-fach). Daraus folgen: physikalische Lücke = m für alle N; TV-Abstand nach physikalischer Zeit t gleich (1 − 1/N)e^{−mt}, also gleichmäßig beschränkte Mischzeit. Die Spur ist aber ρ_N(L) = Tr P_N^{L/a_N} − 1 = (N − 1)e^{−mL} → ∞. Uniforme Lücke plus uniforme Mischzeit implizieren also keine uniforme Spurkontrolle. Dass YM die Spur im festen Box-Kontinuum trotzdem beschränkt hält (endliche Zustandssumme bei L > 0), ist Vermutung.

**D51.5 (Kompensation der führenden g²-Beiträge; Owner-Vorschlag, eingeordnet).**
(i) **Telescoping (BEWIESEN, trivial).** Π_{n<N} m_{n+1}/m_n = m_N/m_1. „Exakte Kompensation“ der nicht summierbaren Teile heißt: log m_n = −log h(g_n) + summierbar, mit h beschränkt in [h₋, h₊] ⊂ (0, ∞). Ohne explizit gegebenes h ist das gleichbedeutend mit 0 < inf m_n ≤ sup m_n < ∞, also sogar etwas stärker als das Ziel (nur die untere Schranke), und damit kein Fortschritt. Wirksam wird es nur mit einem **explizitem h**, zum Beispiel aus der Zwei-Schleifen-Skalensetzung mit rigorosem Rest. Dann ist der Restschritt O(g_n⁴) summierbar (Bałaban-Typ).
(ii) **Endlich viele Übergangsschritte (BEWIESEN, elementar).** Der Übergangsbereich g² ~ 1 umfasst bei dyadischer Verfeinerung nur endlich viele Schritte, unabhängig von N. Endlich viele Faktoren (1 − ε_n) mit ε_n < 1 haben ein positives Produkt. Dort ist keine Summierbarkeit nötig. ε_n < 1 ist dort aber gleichbedeutend mit einer volumenuniformen Gitterlücke bei endlich vielen festen β, und die ist OFFEN (D52.3). Im Übergangsbereich muss die Trajektorie gesondert definiert werden; die Zwei-Schleifen-Formel hat dort keine Bedeutung.
(iii) **Folge.** Die Lücke zerfällt in zwei Teile:
 - (A) eine zertifizierte, volumenuniforme Gitterlücke bei endlich vielen β im Übergangsbereich;
 - (B) eine summierbare schwache Rekursion mit explizitem h bis zu einer Anschlusskopplung ū, mit Überlappung von (A) und (B).

 Die Überlappung ist quantitativ: ū muss klein genug für (B) und β = 4/ū klein genug für eine endliche Zertifizierung von (A) sein. Das ist **keine neue Verpflichtung**: (A) und (B) zusammen sind OBL-IR (gleichmäßig in a ≤ a₀ und L) für das Wilson-Maß. OBL-WINDOW betrifft das Blockmodell und überträgt sich nach T038 nicht auf 4D. (A) ist die offene 4D-Gitterlücke bei festem mittlerem β. Eine endliche Zertifizierung setzt ein Endlich-Volumen-Kriterium voraus (Eingabe T062–T064 OFFEN). Kirk hat genau diese Architektur; seine Teil-(A)-Stufe ist der Schritt, der an der U(1)-Kontrolle hängt (D52.1).

**Konsequenz (keine neue Verpflichtung).** Die einzige offene Größe bleibt die aus D47.7/OBL-IR. Dieser Eintrag ordnet die vorhandenen Sätze nur ihr zu: T004 = Basis grob, T062–T064 = räumliche Rekursion mit offener Eingabe, T020–T029 = Kettenmodell. Die Auflösungsrekursion fehlt im Übergangsbereich.

**D52 — Prüfung der neu genannten Quellen (2026-12-11, Owner-Recherche; Primärquellen gelesen, soweit angegeben).**

**D52.1 Kirk, Zenodo 21765806 v4 (2026-08-02, 118 S., Preprint ohne Begutachtung).** Gelesen wurden der pdftotext-Auszug von §6–§8 und die Abstract-Grenzen (§12).
- **Aufbau.** Der Weg verläuft schwach bis zur ersten Kreuzung u = ū (Lemma 6.1/Thm 6.4, b⋆ = 11C_A log 2/(24π²)). Danach folgt eine kompakte Matching-Stufe:
  - Doeblin-Minorisierung je Pivot (Kor. 6.11: „only strict positivity … is consumed“);
  - Haar-Pivot-Kontraktion θ⋆^N (Lemma 6.20: „group-generic“);
  - Lokalitätsrest Δ_R(u), Gl. (48). Er fällt über die Lokalitätskonstanten der Wirkungsfaktoren bedingt auf alle Nicht-Pivot-Links η, nicht über Kovarianzzerfall;
  - danach BKAR/Polymer (Thm 6.39, 6.43), „No massless retained reference“ (Lemma 7.5) und Cluster (Thm 8.9).
- **U(1)-Negativkontrolle (Refuter bestätigt, Konfidenz 0,80).** In §6.3–§8 wird keine nichtabelsche Eingabe verbraucht. b⋆ dient nur dem Erreichen von I⋆. Dieselbe Kompaktstufe ergäbe für die 4D-kompakte U(1) bei kleiner Kopplung exponentielles Clustering lokaler eichinvarianter Observablen. Das widerspricht der masselosen Coulomb-Phase (Guth 1980; Fröhlich–Spencer 1982; EXTERN, nicht neu gelesen).
- **Urteil (korrigiert nach Owner-Einwand, 2026-12-11):** **Lücke identifiziert, Widerlegung BEDINGT.** Die Bedingung: U(1)-Wilson bei kleinem u ∈ I⋆ erfüllt die Eingaben (44)–(46) der Kompaktstufe. Formal liegt U(1) nicht in C⋆, weil Φ = uP_YM + R⋆(u) + ϱ und ū über b⋆ > 0 (Gl. 38) definiert sind. Gestützt wird die Bedingung durch den Spielraum in (45) (Kirk Z. 3853; ω₀ = ½ − 3ϵ, Prop. 4.32, Z. 2579). Der nichtgaußsche U(1)-Rest ist im Kleinfeldbereich O(u) pro Plakette. Ob er in der C^{2s}_G-Norm mit Gewicht e^{a_reg|A|} und mit der Großfeld-Aufteilung (46) dieselbe Ordnung hat, ist nicht geprüft (Refuter: prototype, Konfidenz 0,60). Nicht geprüft: ob P_YM/R⋆ eine nichtabelsche Struktur in die Konstanten m_ref, a_reg, a_irr tragen. Fazit: entweder ist die Kompaktstufe fehlerhaft, oder sie hat eine dort nicht ausgewiesene nichtabelsche Eingabe.
- **Wahrscheinlich fehlerhafter Schritt:** Thm 6.39 → 6.43 mit Lemma 7.5. Die masselose Gauß-Präzision (Gl. 44, Größe C(u⁻¹+1)) wird als lokale Aktivität verbucht und von der Pivot-Kontraktion „bezahlt“. Bedingte Schranken gleichmäßig in η entkoppeln die η-Marginale nicht, und dort sitzt die Fernkorrelation. θ⋆^N ist Umfangsgesetz-Verhalten; es gilt auch für U(1).
- **Restunsicherheit:** Die Beweise von Gl. (101) und §3 (Def. 3.22, Lemma 3.25, Thm 3.31) wurden nicht Zeile für Zeile gelesen.
- **Nächste Probe:** Beweis von (101) und die „scalar incidence reserve“ (86/97/98) auf eine Eigenschaft prüfen, die U(1)-Charaktere nicht haben.
- **Konsequenz:** Kirk ist kein Eingang für OBL-*. Der Mechanismus „Haar-Pivot-Minorisierung“ ist gruppenblind wie BW/Rotor (D48) und fällt unter dieselbe DO-NOT-RE-ATTACK-Regel.

**D52.2 Piazza–Shen, arXiv:2610.35286.** LSI für 2D SU(N) Wilson bei allen β, volumenuniform (Abstract gelesen).
- Die Faltungsidentität ∫w(AuB)w(Cu⁻¹D)du = w^{*2}(BADC) ist korrekt; nach Konjugation gilt w^{*2}(DCBA) = w^{*2}(BADC) für Klassenfunktionen.
- Sie ist aber nur exakt, wenn jeder Link in genau zwei Plaketten liegt (2D). In 4D liegt jeder Link in sechs.
- Bei uns ist sie bereits verwendet (D44 Haar-Link-Projektoren, D46 2D-Flächenwert).
- **Kein 4D-Eingang.**

**D52.3 Shen, arXiv:2611.39042.** Anisotropes 3D-Modell (Abstract gelesen): Gap bei beliebiger Kopplung in einer Plakettenrichtung, wenn die beiden anderen klein sind. Das ist starke Kopplung in zwei Richtungen, also kein Übergangsbereich der isotropen Theorie. Das Abstract selbst nennt den Gitter-Gap in d ≥ 3 bei beliebigem β ausdrücklich offen. Shen–Zhu–Zhu: |β| < 1/(16(d−1)) für SU(N), starke Kopplung (wie T004).

**D52.4 Ramanujan-Poincaré (PNP).**
- Arithmetik korrekt: λ₂(A) ≤ 2√3 für 4-regulär, also Laplace-Lücke ≥ 4 − 2√3, normiert ≥ 1 − √3/2 ≈ 0,134.
- **Nicht übertragbar:** ℤ⁴ ist kein Expander, die Graph-Laplace-Lücke ist ~ 1/L². Der freie Gauß/Maxwell auf demselben Graphen hat keine Lücke (Negativkontrolle).
- Eine YM-Lücke müsste vom Maß kommen, nicht vom Graphen.

**D52.5 Perelman.**
- Die Formel dF/dt = 2∫|Ric + ∇²f|²e^{−f} ist korrekt (Perelman 2002, §1). Der Bezug Ricci-Fluss ↔ RG des 2D-σ-Modells ist bekannt (Friedan).
- Monotonie eines Funktionals entlang des Flusses ist eine c-/a-Theorem-artige Aussage. Sie gibt keine Lückenschranke und keine Uniformität im Übergangsbereich.
- Eine Übertragung wäre neue Architektur (Owner-Verbot). **Nicht verfolgt.**

**Ergebnis.** Keine der fünf Quellen liefert die uniforme Ungleichung aus D47.7/D51 im Übergangsbereich. Alle fünf Verpflichtungen bleiben OFFEN.

**D53 — Repräsentationswechsel „Prozessorverifikation / Hamilton-Zertifikate“ (2026-12-11, Owner-Vorschlag; Primärquellen: Rao arXiv:2510.08427 Abstract+Einleitung, Xu–Schötz–Wang–Magron–Klep–Fawzi–Renou arXiv:2606.03836 Abstract gelesen).**

**D53.1 (∧²-Zertifikat, BEWIESEN, elementar).** Sei H selbstadjungiert mit diskretem unteren Spektrum E₀ ≤ E₁ ≤ … (mit Vielfachheit). Für H⁽²⁾ := (H⊗I + I⊗H)|_{∧²} gilt E_min(H⁽²⁾) = E₀ + E₁, gegeben durch ψ₀∧ψ₁. Aus A ≤ E_min(H⁽²⁾) und B ≥ E₀ folgt E₁ − E₀ ≥ A − 2B.
- Das ist die Hamilton-Form (Grenzfall n → ∞) der ∧²-Identität aus D47.1: R = 2‖∧²T^{n/2}‖²/‖T^{n/2}‖⁴.
- Neu ist es nicht; neu ist nur die Zertifikatsform nach Rao.
- Rao: NPA-Hierarchie für su(2ⁿ) plus ∧²-Nebenbedingungen, Qubit-Hamiltonoperatoren, nicht frustrationsfrei. Konvergenz spätestens auf Stufe n. Andere SDP-Hierarchien brauchen mit n wachsenden Grad. Raos ∧²-Hierarchie zertifiziert dagegen für −ΣZ_i optimal schon auf Stufe 2. Für transversales XY auf d-regulären Graphen liefert sie die n-unabhängige Schranke 2h − dJ (nicht frustrationsfrei). Volumenuniformität bei fester Stufe ist also für Spinmodelle möglich. **Einordnung (Vermutung):** Die Schranke 2h − dJ ist ein Störungsregime. Ein kommutierender Hauptterm mit Lücke 2h dominiert die Wechselwirkung mit Norm dJ pro Platz. Das YM-Analogon ist der dominante elektrische Term g²C₂/2, also starke Kopplung (T004-Regime), nicht der Übergangsbereich. Für KS/YM ist Volumenuniformität offen.

**D53.2 (Extensivitäts-Hindernis, BEWIESEN als Größenordnungsaussage).** A und 2B sind extensiv; die gesuchte Differenz ist O(1).
- Rechnung in fester physikalischer Box mit n Gitterpunkten pro Seite (KS-Hamilton, Gittereinheiten): |E₀| ~ c·n³, Lücke ~ m·a ~ 1/n.
- A − 2B > 0 verlangt eine Absolutgenauigkeit < 1/n, also eine relative Genauigkeit ~ n⁻⁴.
- Eine Relaxation fester Stufe braucht einen Gesamtfehler < Lücke, also einen Fehler pro Term o(n⁻⁴); praktisch heißt das exakte lokale Zertifikate. Das ist möglich (Rao), aber für KS/YM unbelegt.
- Dasselbe Muster zeigte die volumenextensive Doeblin-Schranke (D47.6).
- Ein uniformes ∧²-Zertifikat verlangt praktisch exakte lokale Kompensation, zum Beispiel über eine eichinvariante Zerlegung H − E₀ = Σ_x Q_x*Q_x mit Q_xψ₀ = 0. Das ist Frustrationsfreiheit in einer neuen Basis (Grundzustandstransformation T013/T014). Für diese Form ist die Lücke genau die Poincaré-Konstante von Ω², also wieder der T062–T064-Eingang.

**D53.3 (Unentscheidbarkeit, EXTERN, Abstract gelesen).** Xu et al. 2606.03836: Schon für translationsinvariante Ketten fester lokaler Dimension ist die Bulk-Lücke unentscheidbar. Es gibt keinen allgemeinen Algorithmus mit konvergenten unteren Schranken; obere Schranken sind zertifizierbar.
- Folgerung: Es gibt keinen für alle Hamiltonoperatoren konvergenten Unterschranken-Zertifizierer. Ein generisches Verfahren kann auf YM dennoch Erfolg haben; die Konvergenz dort muss YM-spezifisch begründet werden.

**D53.4 (Abbildung der Prozessor-Analogie).**
- Burch–Dill, IC3 und Arons–Pnueli beweisen qualitative Eigenschaften endlicher bzw. parametrisierter Systeme über induktive Invarianten. Hier ist die Invariante eine quantitative analytische Ungleichung, gleichmäßig im Parameter a.
- Refinement-Map zwischen Abstraktionsebenen = Blockabbildung a → 2a. Induktive Invariante = RG-Schrittungleichung (D51.2/D51.5).
- Die Übersetzung erzeugt keinen neuen Eingang. Sie benennt dieselbe fehlende Invariante.

**D53.5 (Eigene Werkzeuge, lokal geprüft).**
- Vorhanden: RustedDuck src/observable.rs, src/basis.rs, src/composition.rs; PNP-001 T76, T198.
- Nicht unter dem genannten Pfad gefunden: graph/krylov.rs.
- Alle arbeiten auf endlichen expliziten Matrizen und eignen sich damit für Teil (A) in endlicher Box, nicht für Uniformität.
- Die eichinvariante Basis (Raychowdhury–Stryker LSH) und die zertifizierte Trunkierung (Ciavarella–Burbano–Bauer) entsprechen unseren D44-Projektoren und dem D43-Trunkierungszertifikat.

**Ergebnis.** Der Repräsentationswechsel ist sinnvoll für Teil (A), endliche Boxen bei festem β mit exakter Arithmetik. Raos Hierarchie zeigt, dass volumenuniforme ∧²-Zertifikate fester Stufe grundsätzlich existieren können. Bekannt sind sie nur im Störungsregime (Analogon: starke Kopplung). Die Uniformität im Übergangsbereich verschwindet durch den Wechsel nicht. Alle fünf Verpflichtungen bleiben OFFEN.

**D54 — Ozawa-Typ-Zertifikate für den KS-Hamiltonoperator (2026-12-11, Owner-Herleitung; Prüfung).**

**D54.1 (Casimir-SOS, BEWIESEN).**
- Mit Q_ab = ½{J_a, J_b} − δ_ab C/3 gilt Σ_ab Q_ab² = (2/3)C² − ½C, also C² − (3/4)C = (3/2) Σ Q_ab².
- Handrechnung: Σ J_aJ_bJ_aJ_b = C² − C und Σ ε_abc J_aJ_bJ_c = iC, daraus Σ S_ab² = C² − C/2. Numerisch geprüft für j = ½ … 3, Fehler ≤ 1,4·10⁻¹⁴ (`results/ym_ozawa_casimir.txt`).
- Kantensumme: C_Λ² − (3/4)C_Λ = (3/2) Σ_e Σ Q_{e,ab}² + 2 Σ_{e<f} Σ_ab (J_{e,a}J_{f,b})² ⪰ 0. Korrekt; die Faktoren verschiedener Kanten kommutieren.
- Inhaltlich ist das die bekannte elektrische Lücke spec C_e = {j(j+1)}. Eichinvariant ist die kleinste Anregung eine j = ½-Plakettenschleife mit 4 · 3/4 = 3; das Zertifikat ist dort also nicht scharf.

**D54.2 (Kreuzterm, BEWIESEN für G = SU(2), L ≥ 2, in der Normierung V = κ Σ_p (1 − ½ tr U_p); für SU(N) steht C_F = (N²−1)/(2N) statt 3/4).**
- {C_e, V} = 2 Σ_a J_{e,a} V J_{e,a} + Σ_a [J_{e,a}, [J_{e,a}, V]].
- Für den Fundamentalcharakter gilt Σ_a [J_a, [J_a, tr U]] = (3/4) tr U, mit vier Links pro Plakette.
- Daraus folgt {tC_Λ, V} = 2t Σ J V J + 3tV − 3tκN_p wie angegeben. Der Term 2t Σ JVJ ist ⪰ 0, weil V ⪰ 0.

**D54.3 (Warum das Ozawa-Prinzip hier nicht direkt greift).**
(i) **Uniformität über Darstellungen ≠ Uniformität über eine Familie von Elementen.** Ozawa und Netzer–Thom kontrollieren ein festes Element Δ der Gruppenalgebra in allen unitären Darstellungen (Eigenschaft (T)). Hier gilt das Umgekehrte:
 - Das Gitter-Kanonikpaar (C(G^E) ⋊ G^E) hat nach Mackey-Imprimitivität (C(G^E)⋊G^E ≅ K(L²(G^E))) bis auf Äquivalenz genau eine irreduzible Darstellung L²(G^E); jede kovariante Darstellung ist ein Vielfaches davon.
 - Gebraucht wird Uniformität über die wechselnden Elemente H_{Λ,g}. Die Darstellungsunabhängigkeit bringt dafür nichts.
(ii) **Bekannter Kern.** Bei Ozawa ist der Kern von Δ (invariante Vektoren) exakt bekannt. Bei YM sind E₀ und Ω unbekannt und extensiv, und (H − E₀)² ist nicht lokal. Eine Zerlegung (H − E₀)² − m(H − E₀) = Σ A_i*A_i mit lokalen, translationsinvarianten A_i ist ein Knabe-/Lokal-Lücken-Zertifikat. Lokale Patch-Zertifikate dieser Form (Knabe, Gosset–Mozgunov, Lemm–Mozgunov, Anshu) sind nur für frustrationsfreie H bekannt. Lückenbeweise für nicht-frustrationsfreie H (Yarotsky 2006, Bravyi–Hastings–Michalakis 2010, Michalakis–Zwolak 2013; aus dem Gedächtnis, ungelesen) laufen über Störungs- und Stabilitätsargumente, nicht über ein SOS-Zertifikat für (H − E₀)²; auch sie arbeiten im Störungsregime.
(iii) **Folge.** Der Weg führt naheliegend auf eine frustrationsfreie Darstellung H − E₀ = Σ Q_x*Q_x mit Q_xΩ = 0. Das ist die Grundzustandstransformation T013/T014. Ein Ozawa-Zertifikat für deren Generator L ist dann genau die Poincaré-Ungleichung für Ω² (T062–T064-Eingang, OBL-IR).
(iv) **Regime (Vermutung).** Das elektrische Zertifikat (D54.1) plus der positive Kreuzterm reichen, solange tC_Λ dominiert. Das ist starke Kopplung (wie T004 und Raos 2h − dJ). Die Rest-Terme −3tκN_p und V² sind extensiv und wachsen bei schwacher Kopplung relativ zu t.

**D54.4 (Determinanten-Gegenbeispiel, BEWIESEN, nachgerechnet).** B_n = I − 2S_n, M_n = B_nᵀB_n hat det 1 und ‖M_n‖ ≤ 9. Für v = (2^{n−1}, …, 1) gilt B_nv = e_n, also λ_min(M_n) ≤ 3/(4ⁿ − 1). Modulare Invertierbarkeit gibt also keine quantitative Lücke.

**Ergebnis.** Die Identitäten stimmen. Der verbleibende Schritt (H − E₀)² − m(H − E₀) = SOS ist dieselbe offene Ungleichung in Operatorform. Keine neue Verpflichtung; alle fünf bleiben OFFEN.

**D55 — T060 auf Spektralunterräume erweitert; Trunkierungs-Lückenvergleich (2026-12-11, Owner-Herleitung; Prüfung).**

**D55.1 (= T060 §7 C3, BEWIESEN, erneut geprüft; keine neue Aussage).**
- Wähle als Versuchszustand den Grundzustand von H_{S^c} ⊗ (konstant in U_e) mit j_e = 0, eichinvariant nach T060 §2.
- Für p ∋ e gilt dann E[tr(U_e X)] = 0 unter Haar, also ⟨V_p⟩ = κ = J_p/2.
- Daraus folgen E₀ ≤ E_{S^c} + J_S/2 und Q_s(H − E₀ − z)Q_s ⪰ δ'_s Q_s mit δ'_s(z) = t s(s+1) − J_e/2 − z.
- Der Faktor J_e/(2δ'_s) = J_e/(2ts(s+1) − J_e − 2z) entspricht der Owner-Formel.
- Bei t s₀(s₀+1) ≥ z + (3/2)J_e ist er ≤ ½. Mit dem ursprünglichen T060-δ wäre er nur ≤ 1.

**D55.2 (Unterraumversion, BEWIESEN, Gegenprüfung).** Sei P = 1_{[E₀, E₀+z]}(H). Dann gilt die Sylvester-Gleichung (Q_sHQ_s)X − X(PHP) = −Q_sW_eP_{s−½}P für X = Q_sP. Die Spektren liegen auf beiden Seiten einer Lücke δ'_s. Beweis der Konstante: X = ∫₀^∞ e^{−t(A−c)}Ye^{t(B−c)}dt, also ‖X‖ ≤ ‖Y‖/δ′; dabei ist PHP = HP, und T060 C2 verlangt vier verschiedene Links pro Plakette. Es folgt
- ‖Q_sP‖ ≤ (J_e/2δ'_s)‖P_{s−½}P‖, iteriert ‖Q_{s₀+k/2}P‖ ≤ 2^{−k};
- über die Links summiert ‖(1 − P_trunc)P‖² ≤ Σ_e‖Q^e P‖² ≤ N·4^{−k}.

Das kontrolliert alle niederenergetischen Superpositionen, nicht nur Eigenzustände (Erweiterung von T060 §3).

**D55.3 (Lückenvergleich, BEWIESEN in schwächerer Form; Refuter-Herleitung).** Δ_voll ≥ min{z, (1−ε²)Δ_trunc − ‖V‖ε} mit ε = ‖(1−P_trunc)1_{[E₀,E₀+z]}(H)‖ ≤ √N·2^{−k} < 1 und ‖V‖ = Σ_p J_p. Herleitung: Angenommen E₁ < E₀ + z, sei M = span(ψ₀, ψ₁). Dann gilt ⟨Πφ,(H−E₀)Πφ⟩ ≤ ⟨φ,(H−E₀)φ⟩ + 2Re⟨(1−Π)φ,(V−‖V‖/2)Πφ⟩, denn Π vertauscht mit H_el und ⟨(1−Π)φ,(H−E₀)(1−Π)φ⟩ ≥ 0. Daraus folgen Min-Max auf ΠM und E₀^trunc ≥ E₀ (Interlacing). Die Owner-Form mit √(1−ε²) und B = ‖V‖/2 ist nicht hergeleitet (prototype).
- ‖V‖ ist extensiv (~ N_p κ). Es genügt k ≳ (3/2)log₂N + log₂(‖V‖/(Nη)).
- Entlang β(a) gilt s₀ ~ 1/g² ~ log(1/a), also j_max = O(log(1/a)), wie vom Owner angegeben.

**D55.4 (Reichweite).**
(i) **Lokaler Raum wird endlich, die Gesamtdimension nicht.** Mit N ~ (L/a)³ Links und j_max ~ log(1/a) wächst die Dimension wie (log(1/a))^{O(N)}. Exakte PSD-Prüfung (PNP-T304, RustedDuck) geht damit nur für kleine Boxen bei festem β, also für Teil (A).
(ii) **T060 §5 (U(1)-Routenausschluss) gilt unverändert.** D55.1–D55.3 nutzen nur (i)–(iii) sowie (iv) ⟨V_p⟩_Haar = J_p/2; alle gelten für U(1). Der Ausschluss ist BEDINGT wie T060 §5 und auf g < g_c eingeschränkt (T060 C6). Die Reduktion „voll → trunkiert“ ist korrekt, liefert aber keine Uniformität in a: Δ_trunc muss für die trunkierte Theorie selbst gleichmäßig in a beschränkt werden.
(iii) **Zu „korrigiert D54“.** D55 zeigt nur, dass man für die *Trunkierung* E₀ nicht kennen muss. Ein Zertifikat für die uniforme Lücke von H_trunc trifft dieselbe Lage wie D54: extensives H, nicht frustrationsfrei, E₀ unbekannt. D54.3 bleibt daher bestehen und gilt nun für H_trunc.

**Ergebnis.** Brauchbarer Fortschritt für Teil (A): endliche, fehlerkontrollierte Hamiltonoperatoren in endlicher Box mit explizitem j_max. Für die Uniformität gibt es keinen Fortschritt. Alle fünf Verpflichtungen bleiben OFFEN.

**D56 — Integrale Quaternionenform des KS-Hamiltonoperators (2026-12-11, Owner-Herleitung; Prüfung).**

**D56.1 (Identitäten, BEWIESEN, nachgerechnet).**
(i) Für die Haar-Momente auf S³ ⊂ ℝ⁴ gilt E Π x_i^{2k_i} = Π(2k_i−1)!!/(4·6⋯(2s+2)) = Π(2k_i−1)!!/(2^s (s+1)!). Das ist die Standardformel für S^{n−1} mit n = 4.
(ii) 4C = D(D+2) − |x|²Δ_{ℝ⁴} = −Δ_{S³}. Auf harmonischen Polynomen vom Grad ℓ ist das ℓ(ℓ+2) = 4j(j+1) mit j = ℓ/2 (Peter–Weyl). Die Koeffizienten sind ganzzahlig.
(iii) Für g² = u/v und V_p = (2/(g²a))(1 − W_p) mit W_p = ½ tr U_p = Re(q₁q₂q̄₃q̄₄) gilt 8uv·aH = u²Σ_e 4C_e + 16v²Σ_p(1 − W_p). Das ist ein ganzzahliger Differentialoperator auf ℤ[x], konsistent mit J_p = 4/(g²a) aus T060.

**D56.2 (Was Integralität nicht leistet).**
(i) **Integralität kontrolliert keine Eigenwertgröße (BEWIESEN, D54.4).** Unimodulare ganzzahlige M_n mit ‖M_n‖ ≤ 9 können λ_min ≤ 3/(4ⁿ−1) haben.
(ii) **Arithmetische Untergrenzen sind dimensionsexponentiell (Refuter-korrigiert).**
 - Eigenwerte sind algebraische ganze Zahlen; ein von 0 verschiedener Eigenwertabstand erfüllt nur ≥ (2dH)^{−d(d−1)} (Normschranke).
 - Das trunkierte Objekt ist ein rationales Büschel (A, G), weil die Haar-Projektion auf Grad ≤ n rational ist. Seine Höhe H wächst mit u², v², j_max und E.
 - Mit d ~ (j_max)^{O(N)} wird die Schranke doppelt exponentiell klein. In 8uv·a-Einheiten ist die physikalische Lücke 8uv·(am), also nur polynomiell klein.
(iii) **T230 skaliert in d.** K ≤ d + ⌊d log₂(√d H)⌋ begrenzt Erweiterungsketten in ℤ^d. Bei d exponentiell in N gibt das keine Uniformität.
(iv) **U(1)-Negativkontrolle.** Kompakte U(1) hat dieselbe integrale Form: Laurentpolynome ℤ[z^{±1}], C = −∂_θ² mit Eigenwerten n², Plakettenterm 1 − Re(z₁z₂z̄₃z̄₄). Eine Schranke, die nur Integralität, Höhe oder Rang nutzt, kann deshalb die gaplose Coulomb-Phase nicht von SU(2) unterscheiden. Das widerlegt nur volumenuniforme Schranken der Form f(d, H): U(1) hat im endlichen Torus eine Lücke ~ 2π/L. Die Coulomb-Phase ist angenommen wie in T060 §5.

**D56.3 (Nutzen).** Für Teil (A) ist die Form brauchbar: exakte rationale Arithmetik ohne Clebsch–Gordan-Wurzeln, Haar-Momente rational, exakte PSD-/Gram-Zertifikate (PNP-T304) für trunkierte Operatoren (D55) in kleinen Boxen bei festem rationalem β. Ein Kandidat für ein globales uniformes Objekt ist sie nicht. Eine Rang-, Höhen- oder Positivitätsschranke müsste eine nichtabelsche Eigenschaft nutzen, die U(1) nicht hat. Keine neue Verpflichtung; alle fünf bleiben OFFEN.

**D58 — Kommutator-Interferenzmoment statt Haar-Anteil: Verschärfung von T181 (2026-12-11, Owner-Herleitung; geprüft).**

**D58.1 (Identitäten, BEWIESEN).** Für Einheitsquaternionen A = (a₀, a⃗) und B = (b₀, b⃗) mit C = ABA⁻¹B⁻¹ gilt W(C) = ½ tr C = 1 − 2|a⃗×b⃗|². Mit X = |a⃗×b⃗|² folgt I(C) = 1 − W² = sin²θ_C = 4X(1−X). Rust-Probe: 2·10⁵ Zufallspaare, Fehler ≤ 1,1·10⁻¹⁵ (`solver/ym_commutator_contraction.rs`, `results/ym_commutator_contraction.txt`).

**D58.2 (Darstellungsuniforme Charakterschranke, BEWIESEN).** Für alle d ≥ 2 und alle θ gilt |χ_d(θ)|/d ≤ max(|cos θ|, |4cos²θ − 1|/3) ≤ 1 − ½ sin²θ.
- Beweis: χ_d = Σ_k e^{i(d−1−2k)θ}. Wegen d = 2p + 3q (d ≥ 2) zerfällt die Summe in Paare vom Betrag 2|cos θ| und Tripel vom Betrag |1 + 2cos 2θ| = |4cos²θ − 1|. Daraus folgt die Konvexkombination.
- Die zweite Ungleichung: |c| ≤ ½(1 + c²) ⇔ (1 − |c|)² ≥ 0, und |4c² − 1|/3 ≤ ½(1 + c²) ⇔ 5c² ≤ 5 bzw. 11c² ≥ −1.
- Gitterprobe: d ≤ 2000, 2·10⁴ θ-Punkte, Überschreitung ≤ 1,1·10⁻¹⁶ (Rundung; Gleichheit bei θ → π, d = 2).

**D58.3 (Kontraktion ohne Haar-Dichte, BEWIESEN).** Sei ν konjugationsinvariant auf SU(2) und η = E_ν[1 − W(C)²]. Nach Schur ist ∫R_d dν = (∫χ_d/d dν)·I, also ‖∫R_d dν‖ ≤ 1 − η/2 für alle nichttrivialen R_d.
- Ist das gemeinsame Gesetz von (A, B) invariant unter simultaner Konjugation (Eichtransformation), so ist das Gesetz von C konjugationsinvariant. Dazu müssen A und B Schleifen mit gemeinsamem Basispunkt sein; ein Kommutator zweier nackter Links ist nicht eichkovariant. „45°“ ist der Quaternionen-Halbwinkel, also eine 90°-Drehung in SO(3).
- Beispiel mit 45° und orthogonalen Achsen: X = ¼, W = ½, I = ¾, θ = 60°, sup_d |χ_d|/d = ½. Das Gesetz ist auf eine Klasse konzentriert und hat keine Haar-Dichte.
- **Verallgemeinerung von T181 (schwächere Voraussetzung, schwächere Konstante):** Statt eines Haar-Anteils ε genügt das Interferenzmoment η. Aus ε folgt η ≥ ¾ε; D58 liefert dann 1 − 3ε/8 statt T181s 1 − ¾ε. Gewinn: Es braucht keine Haar-Dichte, und die Schranke ist gleichmäßig in d (statt q_R < 1 aus Satz 141).

**D58.4 (U(1)-Test: bestanden).** Für abelsches G ist C ≡ I, also η ≡ 0. Das Kriterium ist strukturell nichtabelsch. Unter den Blöcken D51–D56 und D58 (D57 steht nur im Log) ist es der erste, der den Test besteht. Das Haar-Anteil-Kriterium aus T181 (U(1): Schranke 1) besteht ihn ebenfalls.

**D58.5 (Was offen ist, ohne neue Verpflichtung).**
(i) **Skala (Vermutung, Störungstheorie).** Für an einem gemeinsamen Punkt basierte Plaketten-/Schleifenholonomien gilt |a⃗|, |b⃗| ~ g, also X ~ g⁴ und η_link ~ g⁴ → 0 entlang β(a). Das Moment muss daher für **Block-Holonomien physikalischer Größe** gleichmäßig in a, L und ξ positiv sein. Physikalisch erwartet man das (große Schleifen sind ungeordnet). Beweisen müsste man es als Aussage über Holonomien auf der Skala n₀√σ ≳ 3,4.
(ii) **Ankopplung an die Lücke (T181 gelesen).** D58.3 ersetzt in T181 die Eingabe q_R < 1 aus Satz 141 durch die darstellungsuniforme Schranke q_R ≤ 1 − η/2. Das ist Fortschritt an der Eingabe, nicht an der Kette. Die nackte Kommutator-Faltung Q_C fixiert Ω nicht und scheidet aus (T181 Prop. 144, BEDINGT für räumliche Dimension ≥ 2). Gebraucht wird (V): ⟨f,(I−Tⁿ)f⟩ ≥ κ⟨f,(I−Q)f⟩ mit Ω-angepasstem Q (Doob/Metropolis), angewandt auf bedingte Blockholonomien (T181 F5). Daraus folgt dann ‖Tⁿ − P‖ ≤ 1 − κγ_Q (Satz 143). Offen bleiben κ und γ_Q gleichmäßig in a, L, ξ; dabei geht η in γ_Q ein.
(iii) Alles zusammen ist OBL-IR, spezialisiert auf eine nichtabelsche, den U(1)-Test bestehende Größe: inf_{a,L,ξ} E[1 − W(C_block)²] > 0.

**D59 — Interferenzmoment zweier unabhängiger Holonomien (2026-12-12, Owner-Rechnung; geprüft).**
- **Rechnung (BEWIESEN, von Hand).** A = (cos α, sin α·n) und B = (cos β, sin β·m) seien unabhängig und konjugationsinvariant. Dann ist X = sin²α sin²β(1 − t²) mit t = n·m gleichverteilt auf [−1, 1]; es gilt E(1 − t²) = 2/3 und E(1 − t²)² = 8/15.
- Daraus folgt η = 4EX − 4EX² = (8/3)q_Aq_B − (32/15)E[s_A²]E[s_B²] mit s = 1 − W² = sin² und q = E s.
- Wegen s ≤ 1 gilt E s² ≤ q, also η ≥ (8/15)q_Aq_B. Mit D58 folgt die Kontraktion ≤ 1 − (4/15)q_Aq_B.
- **Haar-Fall.** q = 3/4, E s² = 5/8, η = 3/2 − 5/6 = 2/3. Daraus garantiert D58 den Faktor 2/3.
 - Der exakte Wert ist schärfer: E R_d(C) = I/d² (T181 Lemma 118), also 1/4 für d = 2.
 - MC-Probe mit 4·10⁶ Paaren: η = 0,66669; E χ₂/2 = 0,2496; E χ₃/3 = 0,1111 (`solver/ym_commutator_haar_mc.rs`, `results/ym_commutator_haar_mc.txt`).
 - Die D58-Schranke ist also im Haar-Fall verlustbehaftet (2/3 statt 1/4).
- **Abschwächung ohne Unabhängigkeit (Owner, BEWIESEN, nachgerechnet).** Es genügt, dass die relative Achse t = n·m **bedingt auf (α, β)** gleichverteilt ist.
 - Dann gelten E[X|α, β] = (2/3)r_Ar_B und E[X²|α, β] = (8/15)r_A²r_B², mit r = 1 − W² = sin².
 - Wegen r_Ar_B ≤ 1 folgt η ≥ (8/15)E[r_Ar_B].
 - Wegen (1 − r_A)(1 − r_B) ≥ 0 ist r_Ar_B ≥ r_A + r_B − 1, also η ≥ (8/15)(q_A + q_B − 1), bei beliebiger Korrelation der Winkel.
 - Bei q_A = q_B = 3/4 folgt η ≥ 4/15 und eine Kontraktion ≤ 13/15.
 - Bedingung: q_A + q_B > 1, also im Mittel E[W²] < ½ (stark ungeordnete Blockschleifen).
 - Eichinvarianz (simultane Konjugation) erhält den relativen Winkel und liefert die Achsen-Gleichverteilung **nicht**. ~~Für die echte Dynamik genügt auch eine untere Schranke E[1 − t² | α, β] ≥ c > 0 statt exakter Gleichverteilung; die Konstanten ändern sich entsprechend.~~ **WIDERLEGT (Owner-Gegenbeispiel, 2026-12-12), siehe D59.1.**
- **Offen (Owner richtig benannt, keine neue Verpflichtung).** Die Unabhängigkeit bzw. Entkopplung der relativen Orientierung ist für die echten Blockholonomien unbewiesen. Bei voller Kopplung (B Funktion von A, gleiche Achse) gilt η = 0. Gebraucht wird eine untere Schranke für q_A, q_B **und** die Orientierungsentkopplung bedingt auf die Umgebung ξ, gleichmäßig in a und L. Das ist die D58.5-Form von OBL-IR.

**D59.1 — Korrektur der Achsenbedingung (Owner 2026-12-12; von Hand nachgerechnet, BEWIESEN).**
- Setze p = r_A·r_B ∈ [0, 1] und t = n·m. Dann ist X = p(1 − t²), und die exakte Intensität lautet η = 4E[p(1 − t²)(1 − p + p t²)].
- **Gegenbeispiel zur gestrichenen Bedingung.** Nimm α = β = π/2 (also r = 1) und senkrechte Achsen (t = 0). Dann gilt q_A = q_B = 1 und E[1 − t²] = 1, aber X = 1, W = −1 und η = 0.
 - Zwei rein imaginäre, senkrechte Quaternionen antikommutieren, also ist der Kommutator gleich −I (zentral).
 - Eine untere Schranke für E[1 − t²] allein genügt deshalb nicht.
- **Exakte Zerlegung.** Es gilt 1 − p + p t² − t² = (1 − p)(1 − t²). Daraus folgt
  η = 4E[p t²(1 − t²)] + 4E[p(1 − p)(1 − t²)²]. Beide Summanden sind ≥ 0.
 - Die Owner-Schranke η ≥ 4E[p t²(1 − t²)] ist der erste Summand. Sie ist hinreichend, aber nicht notwendig: Bei t = 0 und p < 1 trägt der zweite Summand.
- **Dunkelmenge.** η = 0 genau dann, wenn fast sicher p(1 − t²) = 0 gilt (abelsch: Winkel 0 oder parallele Achsen) oder p = 1 und t = 0 (C = −I, nichtabelsch, aber zentral).
 - Der D59-Satz unter bedingter Gleichverteilung der Achse, η ≥ (8/15)(q_A + q_B − 1), bleibt richtig. Gleichverteilung schließt t ≡ 0 aus.
- **Konsequenz.** Gebraucht wird eine gleichmäßige (a, L, ξ) untere Schranke für das gemischte Moment 4E[p(1 − t²)(1 − p + p t²)]. Sie muss abelsche **und** zentrale (ℤ₂) Ausrichtung ausschließen, nicht nur Unordnung messen.
 - In D58 sind zentrale Kommutatoren ebenfalls blind: |χ_d(−I)|/d = 1.
 - Keine neue Verpflichtung; das ist eine Präzisierung der D58.5-Form von OBL-IR.

**Re-examination of D27.5 (correction 2026-12-11, owner directive).**
- D27.5 shows only: *the straight t-path at large β_layer fails within method D27.3* (EMPIRISCH-conditional, δ(β) → 0).
- It does not show a universal obstruction. Detour paths and the isotropic path D28 are not covered by it.
- The sentence "it does not provide an independent closure" is withdrawn as a general claim.

## 8. Final state after the autonomous execution directive (2026-12-11)

**The complete chain of the RP route.** It is group-independent: for every compact G with simple 𝔤.
1. D20 (BEWIESEN for β ≥ 0): T ≥ 0 and trace class at every period.
2. D7/Satz 219_M (BEWIESEN given D20; δ_M, K_M EMPIRISCH f64): recursion of the cube defect.
3. D16 (BEWIESEN given 1–2 and **H_start^it**): uniform gap μ = log(1/q)/(ML₀) and exponential trace bound on **every** cubic torus L ≥ L₀. Volume interpolation, D12 and link 6 are closed.
4. D17 (BEWIESEN given 3 and (E1-tok)): O1 trace part, vacuum norm and clustering for all t ≥ t₀, in the iterated limit order of `Converges`.
5. D22 (E1-tok BEWIESEN from source lemmas + D20; Tok-YM at field-content level via the Fock–Schwinger identity; renormalisation EXTERN source).
6. D19 + (B-ch) located in the source: phase collapse, so the selected = mixed theory, spec(H) ⊆ {0} ∪ [μ,∞), and the Wightman mass gap is ≥ μ. EXTERN: kernel correctness of the source (axioms propext/choice/Quot.sound, recorded logs).
7. Satz 166/Theorem 6.1: continuum statement.

**Status of every original obligation**

| Obligation | Status |
|---|---|
| **H_start^it** (= (T*_M) = (S0′_M) ≈ (F_M), uniform in a along β = C.beta N p) | **OPEN — the single remaining nonperturbative obligation of the RP route** |
| β-C | Contained in H_start^it: the source's C has slope 2b₀, the o(log) remainder is free (D18); no separate premise |
| E1-tok | BEWIESEN (D22) |
| B-ch | Holds in the source (D19.3) |
| Tok-YM | Labels BEWIESEN (D22.1); tokens = renormalised fields BEDINGT/EXTERN (`Sound.projects`, `Makes.calibrated`) |
| O1 (as used) | BEWIESEN given H_start^it (D16/D17/D22) |
| Joint O1 | OPEN; not implied by `Ordered`/`Converges` (D21.2); the full interface is undecided; localised at (J) ∧ (J₀); not consumed |
| E1′ | Source clauses audited (D19). Gap absent in the source; supplied by D19 given H_start^it |
| RP/TM | BEWIESEN for every G (D20); was EXTERN before |
| V(L) | Satz 220 along L_k given (S0′); every L is covered by D16's defect bounds |
| R1, R2 (SF-RG route to H_start) | OPEN/EXTERN (Satz 213 architecture, Satz 236 + zero-free disc, Satz 239) — unchanged |
| BF, ρ_fib, IR_Q, UV_Q, AVG_G dynamics (Q route, alternative to H_start) | OPEN — unchanged; AVG_G measure clause BEWIESEN (Satz 222) |
| General G | RP route fully G-independent (D7, D16, D17, D19, D20, D22.1); open only through H_start^it(G) |

**Why H_start^it remains: the precisely demonstrated obstruction.**
- (a) Equivalent forms (D9, D15) are reformulations. None is easier: each contains a finite-volume gap at L₀ ≳ ξ together with UV trace control, or f_∞.
- (b) D18.1: exact representation as an integrated finite-size plaquette shift along [0, C.beta N p].
  - The strong-coupling segment is controlled (Satz 208 + cluster expansion, EXTERN-classical).
  - The crossover and weak-coupling segment is not. A β′ bootstrap is ruled out: Δ > 0 and dΔ/dβ′ has no sign.
- (c) The perturbative results (D1′, D2, D2-T) cover only L₀ ≪ ξ, where (T*) provably fails (D9, D5).
- (d) Source search:
  - The source contains no gap (Damping.lean:8–9; assessment abstract).
  - It has no free-energy control (grep).
  - Its spectral information is inverse-square heat decay M/s² (`heat`, `extends_decay`), which is polynomial and cannot yield an exponential trace bound.
- (e) R1/R2 and the Q route are open in every link (§5, §7 open links 1). PNP-001 contains no transferable estimate (read-only check).
- (f) Every link of the chain except H_start^it is now BEWIESEN, located in the source, or EXTERN source correctness.
- (g) **D23 (sharpening of D14 (L4)/D16.5):** H_start^it ⟹ X(n₀) ≤ η_M (finite-volume gap at L₀(a)) and, for Z(G) ≠ 1, electric-flux confinement at L₀. Methods valid for the free field, Maxwell, fixed lattice size or centre-blind telescoping are excluded (D23.4/D23.5).
- Proving H_start^it means proving a uniform finite-volume mass gap of 4D Yang–Mills at physical size L₀ along the continuum trajectory. That is the nonperturbative core of the Clay problem itself, and no available method closes it.

**THEOREM A: NOT ESTABLISHED.** The obstruction is exactly H_start^it. Every other obligation is established, located in the source, EXTERN, or shown not to be consumed.

## 9. Execution round after the repeated directive (2026-12-11, late)

- **Graph and manuscript reconciliation.**
  - Status comparison graph ↔ theory headings ↔ manuscript, run inline with python3 (one-off; no script was saved); all RECON nodes checked.
  - Semantic deviations: none. "BEWIESEN given H_start" = BEDINGT in the graph; D12 KILLED = WIDERLEGT; D13 superseded = UEBERHOLT.
  - The manuscript was missing D3–D6, D8, D10, D12 and D13. Added a status table generated from the registry (`graph/recon_table.py`, single source).
- **Constructive leads examined:**
  - H-SEED (PNP scan): only certifies the level-0 link. H-W remains open in its remaining parts (S) and margin (T146), and so do the crossover step bounds. Not a route to H_start^it without equivalent premises; no computation started.
  - D23/D24: necessity only. The identity is known (de Forcrand–von Smekal eq. 10; 't Hooft 1979). C ≥ 0 has RP prior art.
  - 4Y-M: the same obstruction (Conjecture R.3 open across the crossover). Four method classes are excluded (D23.5).
  - D18 representation: E(n₀;β) = 6n₀⁴∫₀^β(e_{n₀} − e_∞)dβ′. Every estimate of the integrand at β′ near β requires decay of finite-size effects on the scale ξ(β′) ≤ ξ(β), i.e. a gap at every β′ ≤ β (circular).
- **State according to the termination criterion (2).** Every route available in the YM corpus, in PNP-001 (read only), in 4Y-M and in the sources consulted here ends at the same obstruction: a uniform finite-volume gap at physical size L₀ beyond the crossover. Proved components of that obstruction: D14 (L4)/D16.5, D23, D24.
  - H_start^it OFFEN. All original obligations remain active.
  - **THEOREM A: NOT ESTABLISHED.**

### §9 correction (2026-12-11, after the owner objection)
- The termination statement in §9 (criterion (2)) was premature: it did not treat the anisotropic Shen route. That route has now been taken up in D25/D26:
  - exact compensation up to t³;
  - first surviving order t⁴ ~ q^{n²};
  - higher-order structure;
  - β = ∞ first-order signal;
  - smooth up to t = 1.5 at β ≤ 8.
- Still open: H-ANISO-CE (convergence radius uniform in β), OBL-MIXED-FS ([t₀, β]), H-LAYER-β (β > 8), H_start^it.
- No termination is claimed.
