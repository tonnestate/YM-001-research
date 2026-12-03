# YM-T004 — Volume-uniform gap of the discrete-time Wilson transfer operator: replica cut with time blocks (2026-12-02)

Labels: BEWIESEN / BEDINGT BEWIESEN / WIDERLEGT / OFFEN. Check (sanity only): `python3 -I checks/ym_t004_checks.py`.

Owner order: transfer Yarotsky's space-time polymer expansion to the transfer operator; prove a volume-uniform gap
m(beta) >= c min{gamma,1} for |beta| <= eps min{gamma,1}; then improve gamma to the loop gap m0.

Result: the uniform gap is proved by a shorter route (replica exchange + Doeblin cut + path count). No Kotecký–Preiss
expansion and no Hamiltonian is used. The regime is the requested one up to one logarithm. The improvement to m0 is
not obtained; the obstacle is identified in §4.

## 0. Setting

- Gamma: finite complex with edge set E and plaquette set P. D := max_e sum_{p∋e} |∂p| (square grid: D = 8).
- G compact group, Haar probability measure. k: G -> (0,∞) continuous, k(g) = k(g^{-1}), ∫k = 1.
  K_e f(u) = ∫ k(u v^{-1}) f(v) dv, K = ⊗_e K_e on L²(G^E).
- w_p: real continuous, |w_p| <= 1, depending only on the edges of ∂p. W = Σ_p w_p.
- T_beta = e^{beta W/2} K e^{beta W/2}. It is self-adjoint, Hilbert–Schmidt, with strictly positive continuous kernel,
  so its top eigenvalue lambda_0 is simple (Jentzsch). lambda_1 := sup{|lambda| : lambda ∈ σ(T_beta), lambda ≠ lambda_0};
  m(beta) := -log(lambda_1/lambda_0).
- k_b := k^{*b} (b-fold convolution), eta_b := min k_b, M_b := max k_b, p_L(b) := 1 - (eta_b/M_b)².
- The local Hilbert spaces L²(G) are infinite-dimensional; nothing below uses their dimension.

For the Wilson theory in temporal gauge (YM-T001 Thm 2.2, YM-T002 Thm 3.4) K is the electric part, W the magnetic part.
K^{1/2} e^{beta W} K^{1/2} has the same non-zero spectrum.

## 1. Spectrum from end-to-end covariances

μ_n: probability measure on (G^E)^{n+1} with density proportional to
e^{beta W(U^0)/2} ∏_{t<n} ∏_e k(U_e^{t+1}(U_e^t)^{-1}) ∏_{0<t<n} e^{beta W(U^t)} e^{beta W(U^n)/2}.
Cov_n(f,g) := E[f(U^0) g(U^n)] - E[f(U^0)] E[g(U^n)].

**Lemma 1.1 (BEWIESEN).** If for every real continuous f there is C_f (it may depend on the volume) with
Cov_n(f,f) <= C_f ρ^n for all even n, then lambda_1/lambda_0 <= ρ.

*Proof.* E[f(U^0)g(U^n)] = <f,T^n g>/<1,T^n 1>. With an orthonormal eigenbasis φ_i, f_i = <f,φ_i>, c_i = <1,φ_i>:
<f,T^n f><1,T^n 1> - <f,T^n 1>² = ½ Σ_{i,j} lambda_i^n lambda_j^n (f_i c_j - f_j c_i)².
For even n all terms are >= 0, so the sum is >= lambda_0^n |lambda_1|^n (f_0 c_1 - f_1 c_0)², where φ_1 belongs to an
eigenvalue of modulus lambda_1. Also <1,T^n 1> <= lambda_0^n. Hence Cov_n(f,f) >= (lambda_1/lambda_0)^n (f_0c_1 - f_1c_0)².
c_0 > 0 and φ_0, φ_1 are independent, so f ↦ f_0c_1 - f_1c_0 is a non-zero continuous functional on L²; some continuous
f has it non-zero. ∎

## 2. Single-step replica cut

Let beta >= 0 (for beta < 0 replace w_p by -w_p). eta := eta_1, M := M_1.

**Marking.** Write k = eta + (k - eta) on every temporal bond (e; t,t+1) and
e^{beta_t w_p} = e^{-beta_t}[1 + (e^{beta_t(1+w_p)} - 1)] on every plaquette-time (p,t) (beta_t = beta, or beta/2 at t ∈ {0,n}).
All four terms are >= 0. Expanding gives a probability measure **P** on (U, ω), ω ∈ {0,1}^{bonds ∪ plaquette-times},
with U-marginal μ_n. Given U the ω are independent, with
P(ω_bond = 1 | U) = 1 - eta/k <= 1 - eta/M, P(ω_{p,t} = 1 | U) = 1 - e^{-beta_t(1+w_p)} <= 1 - e^{-2 beta}.

**Lemma 2.1 (replica cut; BEWIESEN).** Take two independent copies (U,ω), (U',ω'). Join (e,t),(e,t+1) if the bond is
marked in at least one copy; join the edges of ∂p at time t if (p,t) is marked in at least one copy. Then
|Cov_n(f,g)| <= 2 |f|_∞ |g|_∞ · P⊗P(slice 0 is connected to slice n).

*Proof.* Cov_n(f,g) = ½ E⊗E[(f(U^0) - f(U'^0))(g(U^n) - g(U'^n))]. Let A be the union of the components meeting slice 0
and N the event A ∩ slice n = ∅. On N exchange the two copies on all sites outside A and on all bonds and
plaquette-times not contained in A. The graph is symmetric in the copies, so A and N are preserved and the map is an
involution. The joint density is a product of factors, one per bond and plaquette-time and copy. A factor inside A is
unchanged, factors outside A are exchanged in pairs, and a bond or plaquette-time meeting both A and its complement
is unmarked in both copies, where its factors are the constants eta·eta and 1·1. Haar measure is exchange invariant.
So the map preserves the measure on N, fixes f(U^0) - f(U'^0) and reverses g(U^n) - g(U'^n). The contribution of N
vanishes. ∎

**Theorem 2.2 (BEWIESEN).** Let p_t := 1 - (eta/M)², p_s := 1 - e^{-4|beta|}, Δ := max_e Σ_{p∋e}(|∂p| - 1).
If 2 Δ p_s < 1 - sqrt(p_t), then for every finite Gamma with these bounds
lambda_1/lambda_0 <= sqrt(p_t), i.e. m(beta) >= ½ log(1/p_t) > 0.

*Proof.* Given (U,U') the joined indicators are independent with probabilities <= p_t (bond) and <= p_s (plaquette-time).
A connection contains a shortest path; it is self-avoiding and uses every bond and every plaquette-time at most once,
so it is open with probability <= p_t^{a} p_s^{h} (a vertical steps, h hops). A path is an upward run followed by
blocks [hop, run], a run being upward of length >= 0 or downward of length >= 1 (no immediate reversal); a hop has
<= Δ choices. Weighting with e^{θ·height}, e^θ = p_t^{-1/2}, x = sqrt(p_t):
P(0 ↔ n) <= e^{-θ n} |E| (1-x)^{-1} Σ_j (Δ p_s R)^j, R = 1/(1-x) + x³/(1-x³) <= 2/(1-x).
The series converges under the hypothesis, so Cov_n(f,f) <= C x^n. Apply Lemma 1.1. ∎

Theorem 2.2 needs k nearly flat only in the sense eta/M > 0, but its regime |beta| ≲ (eta/M)² is exponentially small
in the temporal coupling. The block version removes this.

## 3. Time blocks

Let n = N b. Cell (e,j): edge e, times jb <= t < (j+1)b (the last cell also contains t = n).

**Marking.** Mark all plaquette-times in both copies as in §2. H(p,j): p is marked in some copy at some time of cell j.
A cell (e,j) is *clean* if no H(p,j), p ∋ e, occurs at a time strictly inside the cell. For a clean cell the
variables U_e^t, U'_e^t at interior times occur only in k-factors (the plaquette factors containing them are the
constant 1 in both copies); integrate them out. This leaves k_b(U_e^{(j+1)b}(U_e^{jb})^{-1}) in each copy. Write
k_b = eta_b + (k_b - eta_b) and mark. L(e,j): the cell is clean and its k_b-factor is marked in some copy.
Graph: L(e,j) joins the two end sites of the cell; in a cell that is not clean all single-step bonds are joined;
a marked plaquette-time joins its edges.

**Lemma 3.1 (BEWIESEN).** |Cov_n(f,g)| <= 2|f|_∞|g|_∞ · P(slice 0 connected to slice n) for this graph.

*Proof.* As Lemma 2.1. Cleanliness is symmetric in the copies. A non-clean cell lies in one component. Elements
meeting A and its complement are unmarked plaquette-times (factors 1·1) and clean cells cut in both copies (factors
eta_b·eta_b). f and g depend only on the slices 0 and n, which are not integrated out. ∎

**Theorem 3.2 (BEWIESEN).** Let p_L := p_L(b), p_H := 1 - e^{-4|beta|(b+1)}, x := sqrt(p_L). If
4 D p_H < x(1-x)/2, then for every finite Gamma with Σ_{p∋e}|∂p| <= D:
lambda_1/lambda_0 <= x^{1/b}, i.e. m(beta) >= (1/(2b)) log(1/p_L).

*Proof.* Coarse vertices (e,j), j = 0..N. A connection of slice 0 to slice n projects to a coarse path whose steps are
L(e,j) (vertical, ±1) or H(p,j) (from (e,j) or (e,j+1) to (e',j) or (e',j+1), e,e' ∈ ∂p): a non-clean cell implies some
H(p,j) with p ∋ e, which is counted as an H-step. A shortest coarse path uses each L and each H once.
Given all U, the plaquette marks are independent, so P(H(p,j) | U) <= p_H (total weight in a cell <= beta(b+1), two copies).
Given the plaquette marks and the remaining U, the k_b-marks are independent with probability <= p_L. Hence a
specified path is open with probability <= p_L^{#L} p_H^{#H}. From a vertex an H-step has <= 2·2·D choices and height
change in {-1,0,1}. With e^θ = 1/x the L-runs give R <= 2/(1-x) as before and each H-step at most 4 D p_H e^θ.
The hypothesis makes 4 D p_H e^θ R < 1, so P <= C|E| x^N and Cov_{Nb}(f,f) <= C x^N. Lemma 1.1 (even N) gives
lambda_1/lambda_0 <= x^{1/b}. ∎

**Corollary 3.3 (explicit regime; BEWIESEN).** Let k be a class function of positive type, k = Σ_λ d_λ r_λ χ_λ, r_λ >= 0,
r := max_{λ≠0} r_λ, gamma := log(1/r), M = k(1). Then |k_b - 1| <= Σ_{λ≠0} d_λ² r_λ^b <= (M-1) e^{-gamma(b-1)}.
Choose b := 1 + ⌈log⁺(4(M-1))/gamma⌉. Then eta_b/M_b >= 3/5, p_L <= 16/25, x <= 4/5, and

m(beta) >= log(5/4)/b whenever |beta| <= 1/(400 D (b+1)),

for every finite Gamma, on L²(G^E) and on every T-invariant subspace containing the top eigenvector, in particular
on the gauge-invariant subspace (the top eigenvector is gauge invariant by simplicity).
With ℓ := 1 + log⁺(4(M-1)): b <= 1 + ℓ/gamma, so

m(beta) >= c · min{gamma,1}/ℓ for |beta| <= ε · min{gamma,1}/ℓ, c, ε depending only on D.

*Proof of the regime.* x(1-x)/2 is used at p_L = 16/25 monotonically: the hypothesis of 3.2 holds if 4Dp_H <= 2/25,
and p_H <= 4|beta|(b+1). (If p_L is smaller, run the proof of 3.2 with x = 4/5 as an upper bound for sqrt(p_L).) ∎

This is the requested statement m(beta) >= c min{gamma,1} for |beta| <= ε min{gamma,1}, up to the factor
ℓ = 1 + log⁺(4(k(1)-1)). For the heat kernel on SU(2) at small time, ℓ ~ log(1/gamma). The logarithm comes from
passing from the L² rate gamma to a pointwise (Doeblin) bound. Whether it can be removed is OFFEN.

**Scope.** The proof holds for every compact group, including U(1) and finite groups. It contains no non-abelian input.
It settles Obstacle A of YM-T003 (transfer operator instead of Hamiltonian, infinite-dimensional local spaces).

Relation to the owner's local estimates ||R_e^b|| <= e^{-b gamma_e}, ||A_S|| <= (e^{b|beta|}-1)^{|S|}: both are correct;
they are the operator-norm counterparts of p_L and p_H. They are not needed here because positivity of the weights
permits a probabilistic cut instead of a signed polymer expansion.

## 4. From the edge gap gamma to the loop gap m0: concrete obstacle (OFFEN)

1. Theorems 2.2 and 3.2 bound the decay of Cov_n(f,f) for *all* continuous f on G^E. At beta = 0 the exact rate on
   that class is min_e gamma_e. So no argument that works for all f can give more than the edge gap.
2. The cut is a pointwise minorisation k_b >= eta_b on one edge line. It is not a gauge-invariant event, and a
   gauge-invariant function is not affected by cutting fewer than a full loop of edge lines in a controlled way.
3. To see m0 = girth · gamma one must expand k in characters and use that gauge-invariant states carry closed
   flux lines. Character coefficients r_λ are positive, but the expansion terms d_λ χ_λ are signed functions.
   A probabilistic marking is then unavailable and the exchange argument of Lemma 2.1 has no measure to act on.
4. Therefore the m0-sharp statement requires a signed (operator-norm) polymer expansion on the spin-network basis,
   with Kotecký–Preiss convergence. This is where the owner's estimates of ||R_e^b|| and ||A_S|| enter, restricted to
   the gauge-invariant subspace, where R_e alone is not gauge covariant and must be replaced by flux-loop projections.

Open, precisely: OBL-9c (rate m0 instead of gamma) and the second-order form |m(beta) - m0| <= C beta²/m0.

## 5. Addendum (same day): block contraction, boundary conditions, anisotropy

**Corollary 5.1 (block contraction; BEWIESEN).** With T̂ := T/lambda_0 and b as in Corollary 3.3,
||T̂^b P_{Ω^⊥}|| = (lambda_1/lambda_0)^b <= 4/5 for |beta| <= 1/(400 D (b+1)), uniformly in the volume
(spectral theorem; T̂ is self-adjoint). So the requested single block estimate holds relative to the edge gap
(b ∝ ℓ/gamma). Relative to m0 (b ∝ 1/m0) it is OFFEN (= OBL-9c).

**Remark 5.2 (boundary conditions; clarification of YM-T003 Prop 3.1).** The general formula of Prop 3.1 (minimum
over admissible labellings) holds for every finite Γ. The value m0 = 2γ1 + 2γ3 is for the planar grid with free
boundary, as fixed in YM-T003 §0 and §4a. On the periodic grid L1 × L3 a winding loop is admissible, and
m0 = min(2γ1 + 2γ3, L1 γ1, L3 γ3). No statement of YM-T003 was made for periodic boundary; none needs correction.

**Proposition 5.3 (second order is governed by 2γ1, not by m0).** Planar grid, free boundary, at least two plaquettes
adjacent in direction 1, edge gaps γ1 <= γ3 for the lowest non-trivial representation, γ3 fixed. Let a be the matrix
element <χ_rect, w_p χ_plaq> between a unit loop and the 2×1 loop obtained by adding the neighbour p. Then for the
two-plaquette strip
m(beta) = m0 - beta² (a²/γ1)(1 + o(1)) + O(beta⁴) as γ1 -> 0.
- G = Z2: a = 1. BEWIESEN (exact 4×4 transfer matrix; `checks/ym_t004_anisotropy_check.py` gives (m0 - m)γ1/beta² -> 1).
- G = SU(2): a = 1/4 (convolution identity, YM-T001), hence m0 - m ≈ beta²/(16 γ1). Derived from the same formula; not checked numerically.

*Proof.* T'(0) = ½(WK + KW), P1 T'(0) P1 = 0 (YM-T003 Prop 4a.2). The second-order operator on E1 is
P1 (T''(0)/2) P1 + ¼ Σ_φ (lambda_φ + lambda*)²/(lambda* - lambda_φ) P1 W|φ><φ|W P1. For φ the 2×1 loop,
lambda_φ = lambda* e^{-2γ1}, so the term is (lambda*/(2γ1))(1+o(1)) P1W|φ><φ|WP1, and P1W|φ> = a(ψ1 + ψ2). All other
intermediate states reached by W from E1 differ from lambda* by a factor bounded away from 1 when γ3 is fixed
(extra direction-3 edges, a higher representation on a direction-3 edge, the vacuum, or a second disjoint loop),
and the vacuum shift has denominators 1 - lambda*. The top eigenvalue of a²|ψ1+ψ2><ψ1+ψ2| is 2a², which gives the relative shift 2a²/(2γ1) = a²/γ1. ∎

**Consequences.**
1. WIDERLEGT: the form |m(beta) - m0| <= C beta²/m0 with C independent of the anisotropy γ1/γ3. The correct
   second-order scale is beta²/γ_min. For equal edge gaps (OBL-9a) 2γ = m0/2 and the form is unaffected.
2. Correction of an earlier remark (report on YM-T003 §4a): the energy denominators are differences between
   spin networks. They are not bounded below by the loop gap; extending a loop by one plaquette costs only 2γ1.
3. Obstacle for OBL-9c: for γ1 << |beta| <= ε m0 the loops of width 1 and any length in direction 1 form a
   near-degenerate band, and the perturbation acts on it at first order (hopping amplitude a·beta). So m(beta)
   is not controlled by any expansion in beta that converges uniformly in γ1/γ3. OBL-9c may still be true
   (band width O(beta) <= O(ε m0)), but its proof must treat the direction-1 band non-perturbatively, e.g. by
   an exact solution of the width-1 loop sector, before expanding in the rest. OFFEN.
