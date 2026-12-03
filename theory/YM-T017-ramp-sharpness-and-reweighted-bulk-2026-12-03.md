# YM-T017 — Ramp counterexample, o(√n) bound (sharp), reweighted bulk ⇒ OBL-C2 ⇔ end small-ball

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, NUMERISCH. No numerics used as proof.
Notation as in T014/T015: open chain, g = 1, d_n = E_0(n) − E_0(n−2), ν_n = law of the end site X_end
under μ_n = Ω_n², m_n = E|X_end|, M_n = E|X_end|², b_n = n e∞ − E_0(n) ≥ 0 (superadditivity),
B_n = max_{k≤n} b_k = o(n).

## 1. Owner's abstract counterexample (verified)

L_j = 4^j, p_j = L_j², f_j(x) = x − (x − p_j + L_j)_+² on [0, p_j], extended periodically;
b(n) = Σ a_j f_j(n mod p_j), E(n) = n − b(n).

**Prop 1.1 (BEWIESEN).** For any a_j ≥ 0 with Σ a_j ≤ 9/32 and a_j → 0:
- (i) b is subadditive, so E is superadditive;
- (ii) b(n) = o(n);
- (iii) d_n − d_{n−2} ≤ 8Σa_j ≤ 9/4;
- (iv) d_{p_j} ≥ 4a_j√p_j − 1.

Proof.
- (i) f_j is concave on [0, p_j] with f_j(0) = f_j(p_j) = 0, so it is subadditive there. If x + y = p_j + r
  with x, y ≤ p_j, majorisation gives f(x) + f(y) ≥ f(r) + f(p_j) = f(r). Nonnegative sums preserve this.
- (ii) b(n) ≤ n Σ_{p_j>n} a_j + Σ_{p_j≤n} a_j p_j. The second sum is ≤ (16/15) a_J n with J = ⌊log₁₆ n⌋,
  because p_j is geometric.
- (iii) d_n − d_{n−2} = −(b_n − 2b_{n−2} + b_{n−4}). In the ramp, the second difference of f_j at step 2
  is −8. At a wrap, the second difference is positive, which only lowers d.
- (iv) Take n = p_j. Then f_j(n) − f_j(n−2) = −(4L_j − 6). For i < j we have p_i | p_j, so these terms
  also sit at the end of their ramps (slope ≤ 0, which helps). For i > j the slope is 1, so each such
  term costs at most 2a_i. ∎

With a_j = 2^{−j}/8 this is exactly the owner's example: sup d = ∞. A truncated exact-rational check
(J = 3) shows no subadditivity violation; the maximal step is 0.875.
**Conclusion (BEWIESEN):** superadditivity + energy density + step bound do not imply OBL-C2.

## 2. Owner's bound, sharpened constant, and sharpness

**Thm 2.1 (BEWIESEN).** For n ≥ n₀(B):
(d_n − 2e∞)_+² ≤ (9/2) B_n.
Hence d_n = 2e∞ + o(√n), and by T014 10.2, M_n = o(n).

Proof.
- Write D = (d_n − 2e∞)_+. By the step bound, d_{n−2i} ≥ d_n − 9i/4.
- Summing over i < m:
  m d_n − (9/8)m(m−1) ≤ E_0(n) − E_0(n−2m) = 2m e∞ − b_n + b_{n−2m} ≤ 2m e∞ + B_n.
- So g(m) := mD − (9/8)m(m−1) ≤ B_n for all m ≤ n/2.
- Choose m as the integer nearest to m* = 4D/9 + ½. Then g(m) ≥ g(m*) − 9/32, which gives
  2D²/9 + D/2 ≤ B_n.
- Admissibility: if D ≥ 9n/16, then m = ⌊n/2⌋ gives g ≳ n²·9/64. That contradicts B_n = o(n) for
  n ≥ n₀. So m* ≤ n/4 + 1 ≤ n/2. ∎

The owner's constant is 9; the constant here is 9/2.

**Prop 2.2 (BEWIESEN, sharpness in the abstract class).** By 1.1(iv) with p_j = 16^j:
d_n ≥ 4a_{log₁₆n}√n − 1 along n = p_j, for every summable a_j ≤ 9/32.
So o(√n) cannot be improved by any rate g(n)√n with Σ_j g(16^j) = ∞ (for example a_j ~ 1/j²) using only
these three properties. Any improvement needs Hamiltonian input.

## 3. Reweighted bulk: explicit f and the exact reduction

Ansatz (owner): Ψ_n = Ω_{n−2}(x) f(Z) φ_Z(Y), with Z = end site of the (n−2)-chain and φ_Z the aligned
two-site state of T015 Prop 2.3.

**Prop 3.1 (BEWIESEN, quotient).**
d_n ≤ [½∫|∇f|²dν + ∫f² e_ext dν] / ∫f²dν, where ν = ν_{n−2} and
e_ext(Z) = ⟨φ_Z, h_Zφ_Z⟩ + ½‖∇_Zφ_Z‖².
Proof: apply the ground-state identity of T015 2.1 to g = fφ_Z. The cross term is
2f∇f·∫φ_Z∇_Zφ_Z dY = f∇f·∇_Z∫φ_Z² dY = 0. ∎

T015 2.2/2.3 give |Z| ≤ e_ext(Z) ≤ |Z| + 9/4. The lower bound is for the aligned φ; the upper bound is
the aligned test.

**Thm 3.2 (BEWIESEN, explicit f = e^{−λ|Z|}).** Let Λ_n(s) = −log E_{ν_n} e^{−s|X_end|}. Then
d_n ≤ 9/4 + inf_{λ>0} [ λ²/2 + Λ_{n−2}(2λ)/(2λ) ].

Proof.
- |∇f| = λf, so ½∫|∇f|²dν / ∫f²dν = λ²/2 exactly.
- The remaining term is ≤ 9/4 + μ(2λ), where μ(s) = E[|Z|e^{−s|Z|}]/E[e^{−s|Z|}] = Λ′(s).
- Λ is concave with Λ(0) = 0 (−log of a Laplace transform), so Λ′(s) ≤ Λ(s)/s. ∎

λ → 0 recovers T015 2.3 (d ≤ m + 9/4), so 3.2 strictly contains the frozen-bulk class.

**Cor 3.3 (BEWIESEN).** With p_n(R) = ν_n(|X_end| ≤ R) and ℓ = log(1/p_{n−2}(R)), using
E e^{−s|Z|} ≥ e^{−sR}p and optimising λ³ = ℓ/2:
d_n ≤ 9/4 + R + (3/2)(ℓ/2)^{2/3}.
The dependence on the small-ball probability is only logarithmic. Consequences:
- p_n(R) ≥ n^{−C} ⇒ d_n = O((log n)^{2/3}) and M_n = O((log n)^{4/3});
- p_n(R) ≥ exp(−o(n^{3/4})) ⇒ d_n = o(√n), which is already known from 2.1. New information therefore
  needs small-ball decay slower than exp(−n^{3/4}).

**Thm 3.4 (BEWIESEN, equivalence).** OBL-C2 ⇔ OBL-SB, where
OBL-SB: there is an R with inf_n P_{μ_n}(|X_end| ≤ R) > 0.
- (⇐) Cor 3.3.
- (⇒) sup d < ∞ ⇒ sup M < ∞ (T014 10.2) ⇒ by Markov, P(|X_end| ≤ 2√(sup M)) ≥ 3/4.

Thm 3.2 is the sought explicit f. The quotient is uniformly bounded **exactly** when the end-site
marginal keeps a uniform mass in a fixed ball. Equivalently, sup_n Λ_n(s) < ∞ for one s > 0.

## 4. What is missing (OFFEN) and why the known bounds do not give it

- Hardy (T014 8.3) bounds small-ball probabilities only from **above**.
- Fisher information of ν_n plus moments cannot give a lower bound: a shell density has bounded Fisher
  information and zero mass at the origin.
- A lower bound must use positivity and the energetics of Ω itself, for example:
  - a Harnack/Feynman–Kac estimate in the end variable that is uniform in n;
  - or a converse inequality "small p_{n−2}(R) ⇒ some d_k large nearby". Combined with the Cesàro bound
    (mean of d = 2e∞), that would give OBL-SB along a density-one subsequence.
- **Next target, OBL-SB-quant:** inf_n p_n(R) ≥ exp(−o(n^{3/4})) is already new. A polynomial lower
  bound gives a polylog bound on d.

## 5. Status

| item | result | label |
|---|---|---|
| owner's ramp counterexample | verified, general a_j | BEWIESEN |
| (d − 2e∞)_+² ≤ (9/2)B_n, d = o(√n), M = o(n) | constant 9/2 | BEWIESEN |
| sharpness of o(√n) in the abstract class | 1.1(iv) | BEWIESEN |
| reweighted quotient | 3.1 | BEWIESEN |
| f = e^{−λ|Z|}: d ≤ 9/4 + inf_λ[λ²/2 + Λ(2λ)/(2λ)] | 3.2 | BEWIESEN |
| OBL-C2 ⇔ OBL-SB | 3.4 | BEWIESEN |
| OBL-SB (uniform end small-ball lower bound) | — | OFFEN |
