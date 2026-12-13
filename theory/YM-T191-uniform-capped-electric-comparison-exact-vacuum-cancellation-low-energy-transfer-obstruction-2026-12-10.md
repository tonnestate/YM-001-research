# YM-T191 — Uniform low-energy operator transfer: capped electric comparison (proved), exact vacuum cancellation (proved), interacting transfer J (obstruction)

Date: 2026-12-10. Owner mission "YM-T190 Uniform Low-Energy Operator Transfer". Reuses T033, T184, T186 (Lemma 154), T190 (Satz 171, Lemma 172, Prop 178′/179).
Status: Satz 180, Kor. 181, Kor. 182 and Lemma 183 BEWIESEN. Prop 184: obstruction to the specified J mechanism, BEDINGT where marked. Refuter: see the end.

Setting:
- G = SU(2), β = 4/g², ℋ = L²_inv(G^{E_s}).
- T_W = MKM with M = e^{−aV/2} (multiplication, 0 < M ≤ 1) and K = ⊗_e r_{j_e}(β), where r_j = I_{2j+1}/I_1.
- C_e is the link Casimir j_e(j_e+1). λ₀ = ‖T_W‖, with Perron–Frobenius vector Ω = Ω_W > 0.

## 1. Satz 180 (uniform electric bound per link) — BEWIESEN
For all β > 0 and j ∈ ½ℕ:
c₁·min{C_2(j)/β, 1} ≤ 1 − r_j(β) ≤ C₁·min{C_2(j)/β, 1},
with c₁ = (1 − e⁻¹)·arsinh(1) ≈ 0.557 and C₁ = 8/3.

*Proof.* Let L := −log r_j = Σ_{k=1}^{2j} log(1/r_k(β)) and y_k := (k+½)/β. By T190 Lemma 172, Σ arsinh(y_k) < L < Σ arsinh((k+1)/β).
- **Lower bound.**
  - If all y_k ≤ 1: arsinh is concave with arsinh(y) ≥ y·arsinh(1) on [0,1], so L ≥ arsinh(1)Σy_k = arsinh(1)·2C_2/β.
  - Otherwise L ≥ arsinh(1).
  - In both cases min(L,1) ≥ arsinh(1)·min(2C_2/β, 1) ≥ arsinh(1)·min(C_2/β, 1).
  - Finally 1 − e^{−L} ≥ (1−e⁻¹)·min(L,1).
- **Upper bound.** arsinh y ≤ y gives L ≤ Σ(k+1)/β = (2j²+3j)/β ≤ (8/3)C_2/β for j ≥ ½. Then 1 − e^{−L} ≤ min(L,1) ≤ (8/3)·min(C_2/β, 1). ∎

This replaces the DLMF asymptotics: 2j log j is only the large-j regime, and the bound above holds uniformly.

## 2. Kor. 181 (tensorisation, independent of the number of links) — BEWIESEN
As commuting operators on ℋ:
c₀·min{β⁻¹Σ_eC_e, I} ≤ I − K ≤ C₁·min{β⁻¹Σ_eC_e, I},   c₀ = (1−e⁻¹)c₁ ≈ 0.352.

*Proof.* Joint eigenvalues: 1 − Π_e r_e with r_e ∈ (0,1].
- **Upper:** 1 − Πr_e ≤ min(Σ(1−r_e), 1) ≤ min(C₁Σ C_e/β, 1) ≤ C₁·min(ΣC_e/β, 1).
- **Lower:** r ≤ e^{−(1−r)}, so 1 − Πr_e ≥ 1 − e^{−Σ(1−r_e)} ≥ (1−e⁻¹)·min(Σ(1−r_e), 1).
  - Σ(1−r_e) ≥ c₁Σ min(C_e/β, 1) ≥ c₁·min(ΣC_e/β, 1).
- The gauge-invariant subspace is invariant under all these operators. ∎

## 3. Kor. 182 (free electric low-energy transfer) — BEWIESEN
Let E* < c₀/a. On Ran 1_{[0,E*]}(a⁻¹(I−K)):
H_E^KS = (2/(aβ))ΣC_e ≤ (2/c₀)·a⁻¹(I−K) ≈ 5.68·a⁻¹(I−K).

*Proof.* By functional calculus of commuting operators, on this subspace c₀·min(ΣC/β, 1) ≤ aE* < c₀, so ΣC/β < 1. Hence ΣC/β ≤ c₀⁻¹(I−K). ∎

The constants are uniform in a, L and β. As a → 0 at fixed physical E*, the condition E* < c₀/a holds automatically.

## 4. Lemma 183 (exact vacuum cancellation of the magnetic factor) — BEWIESEN
With w := MΩ > 0:
- (a) λ₀M^{−2} = (Kw)/w pointwise (from MKMΩ = λ₀Ω). So B := λ₀M^{−2} − K satisfies Bw = 0, and B ≥ 0.
- (b) For ψ = Ωf: ⟨ψ, (I − T_W/λ₀)ψ⟩ = λ₀⁻¹⟨wf, B wf⟩ = (2λ₀)⁻¹∫∫(f(U)−f(U′))² w(U)K(U,U′)w(U′) dU dU′.
- (c) Equivalently q_W(f) := a⁻¹⟨ψ,(I−T̂)ψ⟩ = (2a)⁻¹E_{W2}[(f(U_a) − f(U_0))²], where W2 is the two-slice law of the Euclidean Wilson measure (time extent ∞).

*Proof.*
- (a) is the eigenvalue equation divided by w.
- (b) is the Beurling–Deny identity ⟨wf,(D−K)wf⟩ = ½∫∫(f−f′)²wKw for D = Kw/w.
- (c) w(U)K(U,U′)w(U′)/λ₀ is the joint density of (U_0, U_a) (Markov property, T033).

B ≥ 0 because T_W ≤ λ₀. ∎

So the magnetic multiplication does not appear as an extensive factor in the form: it is absorbed exactly into the weight w⊗w of the jump kernel.

## 5. The interacting transfer: Prop 184 (obstruction to the specified J mechanism)
Required: on S := Ran 1_{(0,E*)}(H_W) ⊖ Ω_W, a gauge-compatible J with
- (T1) ‖P_KS^⊥Jψ‖² ≥ c_G‖ψ‖²,
- (T2) q_KS(Jψ) ≤ C_G q_W(ψ),
uniformly in a and L. (P_KS^⊥ is needed so that the KS gap applies.) Then m_W ≥ min{E*, (c_G/C_G)m_KS}, using q_W ≤ ⟨·,H_W·⟩ (T190 Lemma 176). This consequence is correct (BEWIESEN). It presupposes m_KS > 0, which is K1–K2 for KS and OFFEN.

S is spectrally defined and not known. An explicit J must therefore satisfy (T1)/(T2) on a superset that is defined without knowing the Wilson spectrum, for instance on the cone 𝒞 = {ψ ⊥ Ω_W : q_W(ψ) ≤ E*‖ψ‖²}. The two canonical gauge-compatible choices behave as follows.

**(i) J = identity on ℋ** (a physical vector is the same wave function).
- (T2) reads ⟨ψ,(H_KS − E₀^KS)ψ⟩ ≤ C_G q_W(ψ) ≤ C_G E*‖ψ‖².
- In terms of f = ψ/Ω_W, Lemma 183 shows that q_W measures only the increment energy of f relative to the Wilson vacuum. H_KS − E₀^KS, by contrast, also contains the KS energy of the **vacuum factor** Ω_W itself.
- For ψ = Ωf with f local, ⟨ψ,(H_KS−E₀^KS)ψ⟩ = ‖ψ‖²·(δ·|Λ_L| + O(1)), where δ is the KS energy density of the Wilson vacuum above the KS ground-state density.
- **BEDINGT** on δ > 0. δ = 0 would make the infinite-volume Wilson vacuum a KS ground state (variational principle for translation-invariant states, ZITAT Bratteli–Robinson; unbounded continuous spins: EXTERN). It is also BEDINGT on S, or 𝒞, containing such vectors.
- If so, C_G ≥ δ|Λ_L|/E* → ∞. **Not uniform in volume.**
- 𝒞 contains vectors of the form ψ = Ωf with q_W(f) ≤ E*‖f‖²_{ν_W}, i.e. smooth f. This part holds, since 𝒞 is defined by q_W alone.

**(ii) J = vacuum-relative (ground-state) transform**, JΩ_W f := Ω_KS f, so that JΩ_W = Ω_KS.
- (T2) becomes a comparison of a ν_KS gradient form with the W2 increment energy. By Kor. 182, its electric part is controlled **only** where the weight w⊗w can be compared with Ω_KS², i.e. through a vacuum-density comparison.
- (T1) reads E_{ν_KS}|f − E_{ν_KS}f|² ≥ c_G E_{ν_W}|f|² for f ∈ 𝒞/Ω.
- Both need uniform comparability of ν_W and ν_KS on the relevant functions, which is exactly the uniform vacuum-density ratio that the mission forbids assuming.
- It fails for collective f if ν_W and ν_KS are mutually singular in infinite volume (T190 Prop 179, BEDINGT).

**(iii) General J.** Any J with (T1)/(T2) is an approximate intertwiner of the two vacua on 𝒞.
- Its existence with uniform constants implies an inequality on the cone 𝒞 of Wilson low states: q_W ≥ (c_G m_KS/C_G)‖·‖². That is the Wilson gap below E* itself.
- The construction therefore cannot be decoupled from the information that is supposed to be transferred, unless J carries the vacuum mismatch exactly (case ii), which brings back the density comparison.
- **This is a structural observation, not an impossibility theorem.** No J is excluded in general.

## 6. Result
- **Proved, explicit and uniform:** the capped electric comparison (Satz 180, Kor. 181) with c = 0.557, C = 8/3, c₀ = 0.352; the free electric low-energy transfer H_E^KS ≤ 5.68·a⁻¹(I−K) (Kor. 182); the exact vacuum cancellation (Lemma 183).
- **Not proved:** the interacting transfer.
  - The magnetic factor cancels exactly, but only into the weight w⊗w of the Wilson increment form.
  - A uniform J must intertwine this weight with the KS vacuum.
  - J = id carries the extensive vacuum mismatch (C_G ∝ volume, BEDINGT on δ > 0).
  - The vacuum-relative J needs the forbidden uniform density comparison (BEDINGT failure via singularity).
- **Precise obstruction to the specified mechanism:** the intertwining of the Wilson and KS vacua on the low-energy cone. This is the same object as T190 Prop 178′/179 (vacuum overlap/affinity), now localised in (T1)/(T2).
- The target consequence m_W ≥ min{E*, (c/C)m_KS} also presupposes m_KS > 0 (K1–K2 for KS, OFFEN).

## Refuter 2026-12-10 (fresh context): Satz 180 / Kor 181 / Kor 182 / Lemma 183 confirmed (0.90–0.93; numerical scan j ≤ 200, β ∈ [1e-3, 1e4], minimum ratio 0.823 > c₁, maximum 2.000 < C₁). Prop 184 consequence confirmed; (i)–(iii) research (0.65–0.7). Corrections:
- (i) **Example wrong:** lattice-local f has q_W ~ g²/a ≫ E*, so it does not lie in 𝒞. Use collective f = |Λ|^{-1/2}Σ_x O_x instead. The extensive form δ|Λ|+O(1) is **BEDINGT on summable 3-point clustering under ν_W**. Line "𝒞 contains Ωf with local f" is withdrawn. Correct reading is the dichotomy: either 𝒞∩Ω⊥ = {0} (then the target holds trivially) or the mismatch argument applies to collective vectors.
- (iii) is an equivalent reformulation, not a no-go result (as already stated in the note).
- Not examined: anisotropic a_t-interpolation J (Wilson a_t = a → KS) and quasi-adiabatic continuation (EXTERN, needs a uniform gap along the path).
- Lemma 183(c) requires ‖Ω‖₂ = 1 and Ω real. For complex f, read |f−f′|².

## Nachtrag 2026-12-10 (Owner): fixed-lattice exclusion of H_W ≥ cH_KS + d — BEWIESEN
For a fixed finite lattice and α ∈ (½, 1):
- h_β(j) ≤ C_α(1+C₂(j))^α, because h ~ 2j log j = o(j^{2α}). So H_E^W ≤ C_α|E|(1+H_E^KS)^α as commuting functions.
- s_n(MKM) ∈ [‖M⁻¹‖⁻²s_n(K), ‖M‖²s_n(K)], with M boundedly invertible since V is bounded at fixed lattice. V_KS is bounded too.
- Hence E_n^W ≤ C(1+E_n^KS)^α + C₀ and E_n^W/E_n^KS → 0.
- Min-max then excludes H_W ≥ cH_KS + d for every c > 0. This closes the counting part of T190 Prop 177(b).
