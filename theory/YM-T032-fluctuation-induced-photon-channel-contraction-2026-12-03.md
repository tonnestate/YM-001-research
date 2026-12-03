# YM-T032 — Block model: uniform coercivity, linear small-ball bound for λ_min(A), stretched-exponential photon-factor products

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, NUMERISCH. No numerics used.
Source: owner derivation (routes A + B of MISSION-YM-BLOCKGRAD-001), independently re-derived here by Claude;
adversarial referee: see §6.

Model (T031): H_n = −(g²/2)Σ_iΔ_{X_i} + (1/(2g²))Σ_iΣ_{a<b}|X_i^a × X_i^b|² + κΣ_{i∼j}|X_i − X_j|², with g, κ > 0
fixed. 𝓔(F) = (g²/2)E|∇F|², so that ⟨FΩ,(H−E₀)FΩ⟩ = 𝓔(F). All constants depend on (g, κ) only.

## 1. Uniform extension energy (BEWIESEN)

**Insertion step.** Insert a Gaussian copy Y = X_j + ξ of block j, with ξ | X ~ N(0, (2a)⁻¹I₉) and
a = √(1+|X_j|²). The trial state is Ω_n(X)φ(Y | X_j).
- **Gradient cost.**
  - E_ξ|X_j − Y|² = 9/(2a), and E_ξ|Y − X_{j+1}|² = |X_j − X_{j+1}|² + 9/(2a).
  - So the old bond term is preserved, plus 9κ/a ≤ 9κ.
- **Commutator cost.** The cross terms that are odd in ξ vanish. E|ξ×x|² = 2σ²|x|² = |x|²/a, and for independent
  ξ^b, ξ^c one has E|ξ^b × ξ^c|² = 9σ⁴ − 3σ⁴ = 3/(2a²). Hence
  E_ξΣ_{b<c}|Y^b × Y^c|² = Σ_{b<c}|X_j^b × X_j^c|² + 2|X_j|²/a + 9/(2a²).
  This is a copy of the commutator energy of block j, plus O(1 + |X_j|).
- **Kinetic cost.**
  - The cross term vanishes, since ∫φ∇_{X_j}φ dY = ½∇∫φ² = 0, as in T017 Prop 3.1.
  - (g²/2)∫|∇_Yφ|² = (9/4)g²a.
  - (g²/2)∫|∇_{X_j}φ|² is the centre derivative (again (9/4)g²a) plus a width derivative bounded by C·|∇a|²/a² ≤ C.
  - All of this is O(g²(1 + |X_j|)).
- **Choice of j.** H is a sum of nonnegative local terms, and a product trial state gives E_n ≤ Cn. So the average over
  j of ⟨kinetic_j + V_j + gradient⟩ is ≤ C. By T031 Prop 2.1, ⟨|X_j|⟩ ≤ 2⟨½kinetic_j + V_j⟩.
  Choose j with local energy at most the average.
- **Thm 1.1.** sup_n(E_{n+1} − E_n) < ∞. ∎

## 2. Uniform local coercivity and stretched-exponential moments (BEWIESEN)

- **End site.** H_n ⪰ H_{n−1} ⊗ 1 + ½|X_end|: drop the end bond and half of the end kinetic term, then use T031 Prop 2.1.
  For any F, ⟨FΩ,(H_n − E_n)FΩ⟩ ≥ ½E|X_end|F² − (E_n − E_{n−1})‖F‖². Hence
  ½E|X_end|F² ≤ d_n‖F‖² + 𝓔(F), with d_n bounded by Thm 1.1.
- **End moments.** The same moment recursion as in T018/T022 gives all end moments uniformly.
- **Gluing.** Glue two chains through a block centred at 0. The extra cost is
  κ(E|X_end,l|² + E|X_start,r|²) + O(1), so the boundary energy E_n − E_l − E_r ≤ D is bounded.
- **Interior site.** H_n ⪰ H_l ⊗ 1 + 1 ⊗ H_r + ½|X_i|. So for all F:
  ½E|X_i|F² ≤ D_{g,κ}‖F‖² + 𝓔(F), uniformly in n and i (the periodic case is treated by gluing the two ends).
- **Moments.** As in T022-P2.1, applying the coercivity to truncated exponentials in the form domain: sup_{n,i}E e^{c|X_i|^{3/2}} < ∞ for some c = c_{g,κ} > 0, and stationarity in t.
∎

## 3. Linear small-ball bound (BEWIESEN)

**3.1 Matrix bound.** For A = (|x|² + |y|²)I − xxᵀ − yyᵀ (the matrix seen by the third component a), let μ₊ ≥ μ₋ be
the nonzero eigenvalues of xxᵀ + yyᵀ, with μ₊μ₋ = |x × y|². Then
λ_min(A) = μ₋ = |x × y|²/μ₊ ≥ |x × y|²/(|x|² + |y|²).
If |x| ≥ |y|, this is ≥ ½|proj_{x⊥}y|². Symmetrically for |y| ≥ |x|. Hence
{λ_min(A) < η} ⊂ {|proj_{x⊥}y|² < 2η} ∪ {|proj_{y⊥}x|² < 2η}.

**3.2 Covariance lower bound.** Condition on all paths and on y outside (t−1, t+1). This is a Markov bridge: the
non-Gaussian endpoint factors Ω(X(±T)) are thereby conditioned away, and the triangle test function has support
inside the window.
- y(t) is Gaussian with covariance G(t,t), and e·G(t,t)e = sup_f (f(t)·e)²/⟨f, Pf⟩.
- Take the triangle f = (1 − |s − t|)₊e. Then ⟨f,Pf⟩ ≤ B_i := 2/g² + 8κ + (1/g²)∫_{t−1}^{t+1}Σ_{b≠c}|X_i^b|²,
  so G(t,t) ⪰ B_i⁻¹I. (The exact cost is 2/g² + 8κ/3 + (1/g²)∫eᵀAe, so 8κ is a loose bound.)
- Any 2D marginal density is therefore ≤ B_i/(2π), regardless of the conditional mean.
- So P(|proj_{x⊥}y|² < 2η | rest) ≤ B_iη, and likewise with the roles of x and y swapped.

**Thm 3.3.** sup_{n,i,t}P(λ_min(A_i(t)) < η) ≤ 2η·sup E B_i ≤ C_{g,κ}η. The exponent is β = 1. ∎

## 4. Products of scalar photon factors (BEWIESEN)

Take distinct sites i₁,…,i_d with deterministic times t_k. Set q_k = 4κg²/(4κg² + λ_min(A_{i_k}(t_k))), and choose
R = d^{1/2}, η = d^{−5/8}.
- **Tails.** ‖B‖_p ≤ Cp^{4/3} (from §2), so P(max_k B_{i_k} > R) ≤ Cd·e^{−cd^{3/8}}.
- **Bad event and selection.** On {#{k: λ_k < η} ≥ d/2} (on a ring, drop one site if the first and last
  chosen sites are adjacent):
  - choose ≥ d/4 bad sites that are pairwise non-adjacent;
  - for each, the projection event of type x or y (3.1);
  - so some subset S with |S| = m ≥ d/8 and a type assignment τ have all their events occurring.
- **Conditional independence.** Given all paths except the chosen components y_k (k ∈ S), these are independent
  Gaussians. Non-adjacent blocks are not coupled directly, and B_k does not depend on y_k.
  So P(all events in (S,τ), max B ≤ R) ≤ (Rη)^m = d^{−m/8}.
- **Union bound** over at most 2^d·2^m pairs (S,τ): P(bad, max B ≤ R) ≤ (2^9 d^{−1/8})^{d/8} ≤ Ce^{−cd log d}.
- **Good event.** At least d/2 factors satisfy q_k ≤ (1 + η/(4κg²))⁻¹, so Πq_k ≤ e^{−cdη} = e^{−cd^{3/8}}.

**Thm 4.1.** (C is astronomically large: the union bound only decays for d > 2^{72}; this is formally harmless.)
E Π_{k=1}^d q_k ≤ C_{g,κ}e^{−c_{g,κ}d^{3/8}}, without independence assumptions.
By Fubini the same holds for products of time averages ∫q_k(t)dν_k(t). ∎

## 5. What is not yet proved (OFFEN)

- **Scalar factors only.** The products are scalar, pointwise-in-time factors at distinct sites. They do not bound the
  matrix-valued, time-dependent mean-map operator P⁻¹·2κ of T031 §4 (L² path norm), and they do not handle repeated
  visits of the same site.
- **Operator comparison.** The next step is to dominate the matrix-valued Green operator (Feynman–Kac / random-walk
  representation) by scalar absorption factors.
- **Remaining links.** Mean-map contraction → conditional laws → gap, as in T028 §5 (b)(c).
- **Constants.** These hold for fixed (g, κ). Along a physical trajectory κ ~ g^{−4/3} relative to the block scale
  (T013 §28.2), so the constants must be tracked separately (wave 2, route F).
- **Status of OBL-BLOCKGRAD-0.** The small-ball part is closed (β = 1). The expected-product part is closed for scalar
  factors with rate e^{−cd^{3/8}} (summable, not geometric). The operator part is OFFEN (**OBL-BLOCKGRAD-1**).

## 6. Status and verification

| item | label |
|---|---|
| sup(E_{n+1} − E_n) < ∞ (Gaussian-copy insertion) | BEWIESEN |
| local coercivity ½E|X_i|F² ≤ D‖F‖² + 𝓔(F); E e^{c|X|^{3/2}} uniform | BEWIESEN |
| P(λ_min(A_i(t)) < η) ≤ Cη | BEWIESEN |
| E Π q_k ≤ Ce^{−cd^{3/8}} (scalar, distinct sites, no independence) | BEWIESEN |
| matrix-valued photon operator contraction (OBL-BLOCKGRAD-1) | OFFEN |
| fluctuation-induced photon mass; uniform gap | OFFEN |

Verification: Claude checked all computations independently (details above, with the case split in 3.1 and the
(S, τ) counting in §4 made explicit). Adversarial referee (2026-12-03): nothing refuted and no constant errors that matter. The minor gaps (tensor
notation, truncation, Markov-bridge conditioning, ring adjacency, size of C) are fixed above.
