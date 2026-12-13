# YM-T085 — Poincaré–Fisher reconstruction: proof, Wilson score, Fisher-decay obligation, large fields

Date: 2026-12-03. Input: owner/ChatGPT Poincaré–Fisher theorem. Builds on T083 and T084 (two-scale theorem). T080–T084 are unchanged.
Convention β_W = 4/g² (isotropic Wilson, SU(2)).

## 1. Theorem PF (BEWIESEN; own proof, sharp for Gaussians)

**Setting.**
- Fix block data b. On the fiber F_b, X ~ μ_b satisfies a Poincaré inequality Var_{μ_b}(h) ≤ C_P E_{μ_b}|∇_F h|² for all b.
- The gradient is taken upstairs on gauge-invariant functions; singular strata have measure zero, and Poincaré is used in L² only.
- Y | X has kernel k(x,·) with fiber score s(x,y) = ∇_{F,x} log k(x,y). Then E[s | X] = 0.
- Define J := sup_{x,b} ‖Cov(s | X = x)‖_op. **This is the operator norm, not the trace; with the trace it would be extensive.**

**Claim.** E Var(f(X) | Y, B) ≥ E Var(f(X) | B)/(1 + C_P J).

*Proof (fibrewise, b suppressed).*
1. Let K be the conditional expectation onto σ(Y) and A = K*K, the Markov operator on functions of X. Let a be the top eigenvalue of
   A on centred functions, with eigenfunction f. (In general use approximate eigenfunctions: Weyl sequence, A compact on the finite
   lattice.)
2. Because E[s|X] = 0, ∇(Af)(x) = E[((Kf)(Y) − (Af)(x)) s | X=x].
3. Cauchy–Schwarz in each direction gives |∇Af(x)|² ≤ J · E[(Kf(Y) − Af(X))² | X=x].
4. Take expectations: a² E|∇f|² ≤ J(‖Kf‖² − ‖Af‖²) = J(a − a²)‖f‖².
5. Poincaré, ‖f‖² ≤ C_P E|∇f|², then gives a ≤ C_P J(1−a), i.e. a ≤ C_P J/(1 + C_P J).
6. Finally, E Var(f|Y) = (1 − a_f)‖f‖² with a_f ≤ a. ∎

Sharpness: for X ~ N(0,σ²) and Y = X + N(0,ν), C_P = σ², J = 1/ν, and the explained fraction is σ²/(σ²+ν) = C_P J/(1+C_P J), so
equality holds.

Consequence (the T084 §4 route, with factor 2 from I − R^{2r} ⪯ 2(I − R^r)):

    q(f) ≥ ‖Qf‖² / (2τ(1+M*)),   m_phys ≥ m_IR / [1 + 2ℓ*(1+M*) m_IR],   M* := C_P J_{ℓ*}.

The owner's formula is correct. Gaussian check: M* ≤ 1/(2√c) ≤ ½ (T084), so the bound reproduces m_IR/(1 + 3ℓ* m_IR).

## 2. Wilson one-step score (BEWIESEN)

**Score.**
- Temporal gauge: the time-like plaquettes give W_time(x,y) = Σ_e ½ Re tr(x_e y_e^{-1}).
- Ground-state-transformed kernel: k(x,y) = Ω(y) T(x,y)/(λ Ω(x)).
- The terms depending only on x drop out after centring: s_a = κ_W[∇_F W_time − E(∇_F W_time | X)]. Correct.

**Mixed derivative.**
- Per link, M_ab = ∂_x^a ∂_y^b ½ Re tr(x y^{-1}) = −½ Re tr(T^a g T^b) with g = x y^{-1} ∈ SU(2) and |T^a| = ½.
- |v^a w^b tr(T^a g T^b)| ≤ 2 · (|v|/2)(|w|/2), so ‖M‖_op ≤ ¼. Correct.
- M is block diagonal over links, so the bound holds for the whole operator.

**One-step bound.**
- With C₁ the Poincaré constant of Y | X: J_a ≤ κ_W² C₁ sup_{|v|=1} |M^T v|² ≤ κ_W² C₁/16. Correct.

**Markov.**
- k_n(x,y) = ∫ k(x,z) k_{n−1}(z,y) dz gives s_{na} = E[s_a | X, Y_n].
- Conditional expectation contracts the covariance, so J_{na} ≤ J_a. Correct.

## 3. The obligation M* is NOT reachable through J_ℓ* ≤ J_a (rigorous scaling obstruction)

Gaussian control: J_a = 2ω/(e^{2aω} − 1) ≈ 1/a for ω ≪ 1/a, while C_P ≈ ℓ*/(2√c). Hence C_P J_a ≈ ℓ*/(2√c a) → ∞ as a → 0.

**The Markov contraction J_{na} ≤ J_a can never give M* uniformly in a.** M* < ∞ requires the **decay** J_{ℓ*} ≤ K/ℓ* in physical time.
In the Gaussian case this is exact (J_τ ⪯ 1/τ). For the interacting case it has to be proved; it is not assumed here.

**Route (proposal, not proved): discrete Bismut–Elworthy–Li.**
- Write the chain as Z_j = Φ(Z_{j−1}, ξ_j) with a quasi-invariant innovation (group translations of y).
- Spreading the shift of the initial point over all n steps (Cameron–Martin/Girsanov per step) gives

      J_{na} ≲ (1/n) · sup ‖D_x Z_j‖²_{op, F} · J_a^{(innov)} + (terms with ∇_F V along the bridge).

- Needed: (i) non-expansion of the fiber dynamics, sup ‖D_x Z_j‖ ≤ 1 + o(1); (ii) control of ∇_F V (the magnetic potential) along
  the shift.
- Gaussian: D_x Z_j = e^{−jaω} ≤ 1, giving exactly 1/τ.
- Interacting small fields: on the fiber, the conditional Neumann floor gives an effective Hessian ≳ c/ℓ*², hence contraction.
  T067 (ambient pointwise Bakry–Émery refuted at weak coupling) does not apply to the fiber, which is conditioned on block data.
  Still OFFEN.

## 4. Large fields and the gauge quotient (rigorous constraints)

- (a) **The sup in J is necessary for the proof in §1** (pointwise Cauchy–Schwarz in x). An averaged J needs a weighted Poincaré with
  weight J(X); Hölder fails because V(x) = E[(Kf − Af)²|X=x] is not bounded.
- (b) For large x, C₁(x) (Poincaré of Y|X=x with density ∝ e^{κ Re tr(x y^{-1}) − V(y)/2}) can grow exponentially in β because of the
  many minima of V (gauge copies, centre vortices). Then sup_x J_a(x), and with it J, is **not** uniformly bounded as β → ∞.
  Consequence: PF must be applied on a small-field event, with a separate large-field estimate (Bałaban-type decomposition). The
  theorem has to be extended to this splitting, with the conditional variance taken on the small-field set plus a large-field remainder.
  OFFEN.
- (c) Block variables: covariant block averaging in axial (tree) gauge inside each block is globally defined. The SU(2) average needs
  log/exp and is defined only in small fields, near −1 it is singular. In large fields the fiber structure itself is missing, so it must
  be handled by the same splitting as (b).
- (d) Singular strata (reducible connections): measure zero. Gradients on gauge-invariant functions upstairs are horizontal, so the
  Poincaré inequalities are unaffected. Not an obstruction.

## 5. Bałaban: candidate ingredients (abstract level; theorems not read, OBL-8)

- C_P in small fields: the fiber measure is an analytic perturbation of the Gaussian with the covariant block propagator, so a
  Brascamp–Lieb-type bound C_P ≲ ‖G_fiber‖ ≈ ℓ*²-scaled. Candidate source: Bałaban's propagator papers
  ("Propagators and renormalization transformations for lattice gauge theories I/II", CMP 1984/85). These have to be read at theorem
  level.
- J decay: Bałaban gives exponential decay of the fluctuation propagators at the respective scale, in all four Euclidean directions
  including time. That is the natural input for (i) in §3. A statement on temporal **Fisher** contraction does not exist there; it would
  have to be derived. Static effective-density bounds alone are not enough (owner counter-witness, T084 §3).
- Large fields: Bałaban's large-field suppression is a probability bound and does not control sup_x J (§4b). A splitting version of PF
  is required.

## 6. Status

| part | status |
|---|---|
| Theorem PF (operator-norm J), sharp | BEWIESEN |
| two-scale bound m ≥ m_IR/[1+2ℓ*(1+M*)m_IR] | BEWIESEN (given M*) |
| Wilson score, ¼ bound, J_a ≤ κ_W²C₁/16, J_na ≤ J_a | BEWIESEN |
| M* via J_ℓ* ≤ J_a | WIDERLEGT as a route (C_P J_a ~ ℓ*/a) |
| Fisher decay J_ℓ* ≤ K/ℓ* (Bismut route) | OFFEN |
| small-/large-field splitting of PF; covariant blocks | OFFEN |
| nonabelian IR gap m_IR / m_B | OFFEN (core) |
