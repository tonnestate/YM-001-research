# YM-T195 — Data-augmentation fibre operator (owner construction): verification and consequence propagation across all open obligations

Date: 2026-12-10. Owner input: the two-step conditional sampling Y ~ P_τ(X,·), X′ ~ 𝓛(X | Y, C). The owner asked not for another isolated work order but for the consequences across **all** obligations. This note does exactly that: K1′ (T189), K2 (T084/T192–T194), Lyapunov (T193), tensorisation (T194), retention (T192).

Notation:
- ν is the vacuum slice measure, π_τ the two-time law, and T̂ = e^{−aH} ≥ 0 (RP).
- τ = na, C = C(X) is the covariant averaging variable (T193 Lemma 189), and μ_c = ν(·|C=c).
- Π = E[·|C], so ‖(I−Π)F‖² = E Var(F|C).

## 1. Satz 199 (owner construction) — BEWIESEN
Let R_cF(x) := E[E[F(X)|Y,C]|X=x] under Q_c(dx,dy) = μ_c(dx)P_τ(x,dy). Then:
- (a) R_c = A*A with AF := E[F|Y,C=c]. So R_c is self-adjoint, **positive** and μ_c-reversible. No return density appears.
- (b) ⟨F,(I−R_c)F⟩_{μ_c} = E[Var(F(X)|Y,C) | C=c] (exact).
- (c) q_W(F) ≥ (1/τ)⟨F,(I−T̂^n)F⟩ ≥ (1/2τ)E[Var(F(X)|Y)] ≥ (1/2τ)E[Var(F(X)|Y,C)].
- (d) gap(R_c) = 1 − ρ_c², where ρ_c is the maximal correlation of (X,Y) under Q_c.

*Proof.*
- (a), (b): definition, and E F² − E(E[F|Y,C])² = E Var(F|Y,C).
- (c):
  - First inequality: 1−x^n ≤ n(1−x) on spec T̂ ⊂ [0,1].
  - Second: ⟨F,(I−T̂^n)F⟩ = ½E|F(X)−F(Y)|² and E|F(X)−E[F(X)|Y]|² ≤ E|F(X)−F(Y)|².
  - Third: more conditioning lowers the expected conditional variance.
- (d): ‖A*A|_{1⊥}‖ = ρ_c² (data augmentation, Liu–Wong–Kong 1994, EXTERN). ∎

Provenance: the kernel type is Tanner–Wong data augmentation (EXTERN). Its use as a fibre operator for K2 was not searched for (owner note: not checked against the original works).

## 2. Consequences

**Kor. 200 (K2 reduced, sufficient) — BEWIESEN.**
If inf_c gap(R_c) ≥ κ, then:
- q_W(F) ≥ (κ/2τ)·E Var(F|C) = (κ/2τ)‖(I−Π_avg)F‖²;
- this is K2 with c_G = κℓ★/(2τ). For τ = ℓ★: c_G = κ/2.

So K2 ⇐ a **uniform conditional maximal correlation** sup_c ρ(X, X_τ | C=c) < 1. This is a sufficient condition, not a reformulation of K2: the converse does not hold, because (c) is lossy.

**Kor. 201 (Maxwell positive control) — BEWIESEN, resting on T084 §2.**
- For the Gaussian, (X,Y)|C is jointly Gaussian with covariance independent of c. By Gebelein, ρ_c equals the linear canonical correlation.
- In the one-particle space h with K = e^{−τω} and S² = 1−K², one computes
  1 − ρ_c² = inf_{u⊥R, ‖u‖=1} inf_{r∈R} ⟨u−r, S²(u−r)⟩
  (projection of (u,0) onto {(r+Kv, Sv)}, minimised over v, using K²+S² = I).
- T084 gives ω ≥ d_*(I−P_R) on h. Arguing as in T192 Satz 185 (concavity plus the operator-monotone x/(x+d)):
  S² ≥ ((1−e^{−2τd_*})/2)(I−P_R).
  Since (I−P_R)(u−r) = u, this yields
  **gap(R_c) ≥ (1−e^{−2τd_*})/2 ≥ (1−e^{−4/3})/2 = 0.368** for τ = ℓ★ and a ≤ ℓ★, with d_* ≥ 2/(ℓ+2a).
- So the construction passes the positive control **uniformly in a, volume and c**. Holonomy blocking does not (T192).

**Kor. 202 (retention, consistency with T192) — BEWIESEN.**
- A uniform gap(R_c) ≥ κ implies K2 (Kor. 200), and with Satz 186(a) this gives m_W ≥ (κ/2τ)(1−ε²).
- For holonomy-C (ε → 0, BEDINGT on β(a)), a uniform ρ_c < 1 is therefore equivalent to the gap. ρ_c < 1 uniformly is a UV statement **only for averaging C**. This is consistent with Kor. 201.

**Kor. 203 (T193/T194 updated) — BEWIESEN.**
- T193 Satz 190 and Lemma 191 now apply directly to R_c on L²(μ_c), positive and reversible. **T194 Satz 197 (return density) is obsolete.**
- The T193 obstruction (δ ≤ μ(U)/μ(U^c) and Satz 192) does not depend on the kernel, so it remains in force for R_c: a small-field Lyapunov split with one-shot blocking still cannot give uniform constants.

**Kor. 204 (exact tensorisation for R_c) — BEWIESEN. The remainder is located.**
Let Z be the Euclidean configuration on **space-time separator layers** (the full link layer at the block hyperplanes, at all times; T194 correction 1). Let C be block-local.
- Given (Z,C), the block columns are exactly conditionally independent (4D Markov property; T041 column factorisation). So the pairs (X_B,Y_B) are independent across columns.
- Witsenhausen then gives:
  q_W(F) ≥ (1/2τ)E Var(F|Y,C,Z) ≥ ((1−ρ*²)/2τ)·E Var(F|C,Z),  with ρ* := sup_{B,Z,c} ρ(X_B,Y_B | Z,C).
- **Remainder:** E Var(F|C,Z) ≤ E Var(F|C). The separator fine fields have to be recovered. This needs a **block factorisation of variance** for the coarse-conditioned measure over two shifted covers:
  Var(F|C) ≤ K·Σ_{i=1,2}E Var(F|C,Z^{(i)}).
  - The averaging variables C must be compatible with both covers.
  - This is the place where inter-block dependence enters: through spatial mixing of the conditional measure (Martinelli–Olivieri type, EXTERN), not through sup-influence (T194).

## 3. Consolidated state (one list for all obligations)
| obligation | state after T195 |
|---|---|
| K2 (T084 d_*) | ⇐ (ρ* < 1 uniform) ∧ (BF): block factorisation of variance with constant K. Maxwell: ρ-route uniform (Kor. 201). |
| ρ* < 1, column-local, sup over Z, c | OFFEN. Large-field Z are part of the supremum; T194 Satz 198 does not apply, since this is a correlation and not an influence. |
| (BF) block factorisation | OFFEN (inter-block dependence, cover compatibility of C). |
| K1′ (T189) | ⇐ K2_loc ∧ (S) ∧ (L) (T189). K2_loc is now **exactly** the column statement ρ* < 1 plus (BF) on the block. |
| T193 Lyapunov split | still obstructed for small-field U (kernel-independent). |
| T194 return density | **closed** by Satz 199 (obsolete). |
| retention (T192) | averaging C required. Maxwell passes (Kor. 201). |
| O1/E1′ (T188) | unaffected. |

## Refuter 2026-12-10 (fresh context): **research, 0.82**. Mathematics correct; corrections binding:
1. **Prior art:** Satz 199, Kor. 200 and Kor. 201 essentially restate T084 §2(c)/(d) (E Var(f|Y), extra conditioning, maximal correlation) in operator form; T084(c)/(d) is the prior art. New: the reversible fibre operator retires T194 Satz 197, and Kor. 204 locates the remainder (BF).
2. **Kor. 201, evidence chain:** T084's d_* is a full-space form bound. What is needed is T084(a), ω ⪰ (√c/ℓ)P_F in field coordinates, transported to the whitened inner product.
   - Closed by the refuter via Cauchy–Schwarz: ⟨h,ωg⟩² ≤ (ℓ/√c)⟨h,ωh⟩⟨g,ω²g⟩ ⇒ d = √c/ℓ ≥ 2/ℓ.
   - Dispersion: the lattice transfer has ω̃ = (2/a)arsinh(aω/2) ≥ 0.88ω for aω ≤ 2.
   - 0.368 stays valid (conservative). Numerical check (refuter): 1D Dirichlet Gaussian chain, N = 48, blocks 2/4/6/8, formula agrees with the direct 1−ρ² to 5 digits (scratchpad/k201.py).
3. **Kor. 202:** "equivalent" is withdrawn. Only uniform ρ_c < 1 ⇒ gap (BEDINGT) is shown; the converse is not.
4. **Table:** "K2_loc is now **exactly** …" is replaced by "⇐ (sufficient)". "T194 Satz 198 does not apply" is non-applicability only, not evidence for ρ* < 1.
5. **Kor. 204:** Z contains X's own separator links at time 0. (BF) must recover these with K_BF uniform in a. Next test: (BF) on Gaussian Maxwell for several a; if K_BF grows as a → 0, the route dies.
