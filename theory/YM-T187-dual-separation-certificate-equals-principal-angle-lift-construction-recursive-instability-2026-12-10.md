# YM-T187 — Dual separation certificate (C, L): optimal = principal angle; physical construction = measure-preserving lift; recursive composition is not uniform

Date: 2026-12-10. Owner mission YM-T187. Reuses T058, T084, T085, T159 (Satz 87/88/91), T160 (Satz 92/93), T185 (Satz 151), T186, and from PNP-001 (read only) T220, T271.4, T303–T305, T364–T367.
Status: Satz 159 BEWIESEN. Satz 160 BEWIESEN on compact submersions with connected fibres; BEDINGT for the lattice block map (T160). Prop 161 weakened to 'the product bound is lossy' (research). Bem. 162 verified by reading. ε_G > 0 for the interacting form OFFEN. The C_P·J route is WIDERLEGT by T159 Satz 90. Refuter 2026-12-10: prototype 0.80; corrections incorporated.

## 0. Setting
- Hilbert spaces H_u, H_v, E. X: H_u → E, Y: H_v → E, q(u,v) = |Xu+Yv|².
- Physical case (T158/T160):
  - M = block space G^{E_b}, Φ: M → N the block map, μ the vacuum or Wilson measure;
  - E = L²(μ; TM) (gauge-invariant sector);
  - u ∈ ker Π (fine), Xu = ∇u;
  - v = p, a coarse function, Yp = ∇(p∘Φ).
- Then inf_u q = s(p) (T084/T159).

## 1. Satz 159 (certificate ⇔ principal angle, sharp) — BEWIESEN
Let P^⊥ be the orthogonal projection onto (ran X)^⊥ (closure) and sin θ := inf_{Yv≠0} |P^⊥Yv|/|Yv|.

(a) Any certificate with CX = 0, LCY = Y, |C| ≤ M, |L| ≤ K satisfies sin θ ≥ 1/(MK).

(b) Conversely, C := P^⊥ (M = 1) and L := (P^⊥|_{ran Y})⁻¹ ⊕ 0 (K = 1/sin θ) form a certificate.

So sup over certificates of (MK)⁻² = sin²θ = inf_v s/|Yv|². Equality holds exactly.

*Proof.*
- (a) Let u_n be a minimising sequence. Then Xu_n + Yv → P^⊥Yv. C is continuous and CX = 0, so CP^⊥Yv = lim C(Xu_n+Yv) = CYv. Hence |Yv| = |LCYv| = |LCP^⊥Yv| ≤ MK|P^⊥Yv|.
- (b) This is a direct check. ∎

**Consequence.** The certificate is a lossless, exact reformulation of the energy angle (K1′, T159 Satz 87: sin²θ = 1/(1+‖B‖²) in the Gaussian case). No choice of (C, L) can beat sin θ. Constructing a certificate is the same as bounding θ, nothing more.
- Thomson/Dirichlet duality (PNP T220) is the same statement in flow form: inf_u q = sup_{X*f=0}(2⟨f,Yv⟩ − |f|²).

## 2. Satz 160 (physical certificate = measure-preserving lift) — BEWIESEN on compact submersions with connected fibres; BEDINGT for the lattice block map
For a coarse direction ξ, let V_ξ be a lift with dΦV_ξ = ξ∘Φ. Choose V_ξ minimal: V_ξ = X_ξ^h + ∇_yφ_ξ, where φ_ξ solves the fibre Poisson equation for div_μ X_ξ^h (T160 Satz 93(b)). Then div_μV_ξ ∈ σ(Φ).

Define:
- (Cw)(x)·ξ := E_x⟨w, V_ξ⟩;
- L := dΦᵀ (pullback dp ↦ ∇(p∘Φ)). This equals the horizontal lift only when G = I.

Then:
1. CX = 0. By T160 Satz 93(a), E_x⟨∇u, V_ξ⟩ = ξ(E[u|Φ]) − Cov_x(u, div_μV_ξ) = 0 for u ∈ ker Π, because div_μV_ξ is coarse.
2. LCY = Y: E_x⟨∇(p∘Φ), V_ξ⟩ = ξp, and the horizontal lift of dp is ∇(p∘Φ).
3. |L| ≤ sup‖G‖^{1/2}, which is 1 for a Riemannian submersion.
4. |C|² ≤ sup_x sup_{|ξ|=1} E_x|V_ξ|² = sup ξᵀG⁻¹ξ + C₋₁.

Here sup_{|ξ|=1} runs over **all collective directions** of T_xN, which has dimension (number of coarse links)·dim G. This is the operator norm, not the trace (T085).

Gauge: μ is invariant, so the minimal lift is unique and equivariant. C and L preserve the gauge-invariant sector, the physical norm and Schur reconstruction (Π is exact).

So ε_G = (M_GK_G)⁻² = 1/(1+C₋₁) for a Riemannian submersion. That is T159 Satz 91 / T160 Satz 93, 1/(1+C₋₁) ≤ sin²θ. Equality, i.e. optimality of the lift, is proved only in the Gaussian case.

**Quantitative form of C₋₁ (available bound):**
‖ξ·s‖²_{−1,x} ≤ C_P(x)·Var_x(ξ·s) ≤ C_P(x)·‖Cov(s|x)‖_op,
so ε_G ≥ 1/(1+M*), with M* = sup_x C_P(x)J(x) (T085). **This route is WIDERLEGT:** it is T159 Satz 89's C = sup‖J‖/d_y, and T159 Satz 90 proves C(ℓ) ≥ (4/π²)ln ℓ − π²/4 → ∞ already in the massless Gaussian control. DO-NOT-RE-ATTACK. Only the H⁻¹ form C₋₁ remains.

## 3. Prop 161 (the product bound of recursive elimination is lossy) — research; weakened by the refuter. Only the product estimate is excluded. The composite operator can have a much smaller norm. On the lattice c_j is not exactly level-independent: c_j → c_* > 0 is plausible but unproved. The perturbative remark is dropped.
Composing level certificates (C_k⋯C_1, L_1⋯L_k) gives M_G K_G ≤ Π_j M_jK_j, so ε_G ≥ Π_j(1+c_j)⁻¹ with k = log_b(ℓ★/a) levels.
- In the massless Gaussian control, scale invariance makes the per-level constant c_j = ‖B_1‖² =: c > 0 the same at every level.
- The product bound is then (1+c)^{−k} = (a/ℓ★)^{log_b(1+c)} → 0.
- The true two-scale angle is uniformly bounded: T159 Satz 88 gives C₋₁ ≤ (π²/4)³−1 for every ℓ.
- So the recursive product is lossy by a power of a. A uniform certificate must be built **directly at scale ℓ★** (T084 two-scale) and not by multiplying level certificates.
- For an interacting recursion, uniformity needs Σ_j c_j < ∞. Even perturbatively, c_j ~ g_j² ~ 1/j gives Σ = ∞. So the recursive form is ruled out, BEDINGT on c_j ≳ g_j².

## 4. Bem. 162 (scope of the PNP tools) — verified by reading
- T271.4 (separator identity), T364 (selection identity, Φ), T365 (Exact-One fast-forwarding), T366/T367 (principal-kernel, Cauchy–Binet and matroid compression) and the T303–T305 certificates are exact statements over F₂/ℤ, or about finite matrices: kernels, ranks, nonvanishing tests.
- They decide whether ran X ∩ ran Y = {0}, i.e. whether θ > 0 at fixed dimension. They give no dimension-uniform lower singular-value bound.
- At fixed a and L, θ > 0 already follows from compactness (T057, finite volume). That is exactly the confusion the owner warned against: rank preservation is not uniform coercivity.
- Their contribution to T187 is the exact elimination of ker X (Satz 160 uses the exact Π), not the constant.
- T220's Thomson duality is used in §1.

## 5. Result
- The certificate is constructed (Satz 160; BEDINGT for the lattice block map): K_G = sup‖G‖^{1/2} (1 for a Riemannian submersion) and M_G² = 1 + C₋₁.
- **ε_G > 0 uniformly is not proved.** The first missing inequality is sup_x sup_{|ξ|=1}‖ξ·s‖²_{−1,μ_x} < ∞ uniformly in a, L, |E_b|, with the sup over collective ξ.
  - The variance route C_P·‖Cov(s|x)‖_op diverges logarithmically already for Gaussians (T159 Satz 90): WIDERLEGT. What remains is the H⁻¹ form via constructed fibre transport (T160 Satz 92). OFFEN. K1′ is not closed.
- The recursive product estimate is excluded (Prop 161). The direct two-scale certificate is preferred.
