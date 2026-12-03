# YM-T006 — Commutator bounds, half-chain twists and the limit of positive cuts for OBL-9d (2026-12-02)

Labels: BEWIESEN / BEDINGT BEWIESEN / WIDERLEGT / OFFEN. No numerics in this file.
Setting as YM-T005 §5: planar grid, free boundary, axial gauge U_h = 1 on horizontal edges, vertical variables
V_{x,y} (row y to row y+1), W_{x,y} = Re χ_ρ(V_{x+1,y}V_{x,y}^{-1})/d_ρ, K_h = ∫k_1(g)R_h(g)dg, k_1 >= 0 a class
function with ∫k_1 = 1 and k_1 = Σ_λ d_λ r_λ χ_λ. For SU(2), ρ = fundamental, r := r_{1/2} = e^{-γ1}.

## 1. Local commutator bounds (owner's estimates verified and sharpened)

**Proposition 1.1 (BEWIESEN).** Let φ_g be the substitution induced by R_h(g), h = (x,y). Then
1. [W, R_h(g)] = (W - W∘φ_g) R_h(g), and W - W∘φ_g involves only the plaquettes (x,y) and (x,y-1);
2. ||[W, R_h(g)]|| = Σ_{straddling p} sup_B |Re χ_ρ(B) - Re χ_ρ(Bg^{-1})|/d_ρ <= 2||ρ(g) - I||_op, with equality
   for SU(2), ρ fundamental, and an interior row (sup attained at B diagonal with g);
3. [W,[W,R_h(g)]] = (W - W∘φ_g)² R_h(g), so ||[W,[W,R_h(g)]]|| <= 4||ρ(g) - I||²_op.

*Proof.* W is a multiplication operator and R_h(g) f = f∘φ_g, hence R_h(g)(W f) = (W∘φ_g) R_h(g) f and
W R - R W = (W - W∘φ_g)R. Plaquettes not straddling x see V_{x+1}g^{-1}(V_x g^{-1})^{-1} or g V_{x+1}V_x^{-1}g^{-1};
their traces are unchanged. For a straddling plaquette the change is χ(Bg^{-1}) - χ(B), B = V_x^{-1}V_{x+1}, and
|tr ρ(B)(ρ(g^{-1}) - I)| <= ||ρ(B)||_1 ||ρ(g) - I||_op = d_ρ||ρ(g) - I||_op. The two straddling plaquettes depend on
disjoint variables, so the sup of the sum is the sum of the sups. 3 follows from 1 by expanding. ∎

**Corollary 1.2 (BEWIESEN).** Since k_1 >= 0 and ∫k_1 = 1, Cauchy–Schwarz gives
||[W,K_h]|| <= 2(∫k_1 ||ρ-I||²_op)^{1/2}, ||[W,[W,K_h]]|| <= 4∫k_1 ||ρ-I||²_op,
and ∫k_1 ||ρ(g)-I||²_HS = 2d_ρ(1 - r_ρ) (orthogonality of characters).
- General ρ (using ||·||_op <= ||·||_HS): ||[W,K_h]|| <= 2(2d_ρ(1-r_ρ))^{1/2}, ||[W,[W,K_h]]|| <= 8d_ρ(1-r_ρ).
  For SU(2) fundamental these are the owner's bounds 4(1-r)^{1/2} and 16(1-r). Correct.
- SU(2) fundamental, sharper: both eigenvalues of ρ(g) - I have the same modulus, so ||·||²_op = ||·||²_HS/2 and
  ||[W,K_h]|| <= 2√2 (1-e^{-γ1})^{1/2} <= 2√2 √γ1, ||[W,[W,K_h]]|| <= 8(1-e^{-γ1}) <= 8γ1.

**Remark 1.3.** The bounds are per edge. K_1 = ∏_h K_h gives ||[W,K_1]|| <= Σ_h ||[W,K_h]||, which is extensive.
Volume uniformity therefore needs a connected expansion; local smallness alone does not give it.

## 2. The owner's band statements (verified)

**Proposition 2.1 (BEWIESEN).** SU(2), 1 × L strip, band B = span{|i,j> : 0 <= i < j <= L} of connected fundamental
loops with vertical edges at i and j.
1. P_B W P_B = ¼ A_B, A_B the adjacency matrix of single endpoint moves preserving i < j. (Amplitude 1/4 from the
   convolution identity and the normalisation 1/2 of W_p, YM-T004 §5; shrinking has the same amplitude by
   self-adjointness; a plaquette in the interior of the loop leaves B.)
2. A_B is the two-fermion restriction of the free hopping on L+1 sites (the hard-core condition i < j is exactly the
   antisymmetry in one dimension), so ||P_B W P_B|| = ½[cos(π/(L+2)) + cos(2π/(L+2))] < 1, -> 1 as L -> ∞.
3. P_B H_0 P_B >= m0 with m0 = 2γ1 + 2γ3, hence P_B(H_0 - βW)P_B >= (m0 - |β|) on B.
4. ||Q_B W P_B|| >= ½√(L-3) for L >= 4 (the L-3 plaquettes not touching an elementary loop create orthogonal
   two-loop states of norm 1/2).
These statements concern the band alone; they give no bound for the full operator.

## 3. Exact form of K_1: averaged half-chain symmetry twists

**Proposition 3.1 (BEWIESEN).** In axial gauge, T_lim = ⊗_y T_y (YM-T005 Thm 5.2), chain y = (V_{x,y})_x.
1. Each T_y commutes with the global actions L^{(y)}_a: V_{x,y} -> aV_{x,y} and R^{(y)}_b: V_{x,y} -> V_{x,y}b^{-1}.
2. For h = (x,y): R_h(g) = R^{(y)}_{>x}(g) L^{(y-1)}_{>x}(g), the half-chain right action on chain y and the half-chain
   left action on chain y-1 (sites x' > x).
3. R^{(y)}_{>x}(g) T_y R^{(y)}_{>x}(g)^{-1} = T_y with the single bond (x, x+1) twisted by g.
4. The physical space is the subspace invariant under R^{(y)}_g L^{(y-1)}_g (full chains) for every y.
So K_1 = ∏_h ∫k_1(g) R^{(y)}_{>x}(g) L^{(y-1)}_{>x}(g) dg is an average of products of *disorder operators* (half-chain
symmetry operations) of the row chains. Prop 1.1 is the statement that a disorder operator differs from a symmetry
only at one bond.

*Proof.* 1: W_y(aVb^{-1}) = W_y(V) by cyclicity of the trace; convolution with a class function commutes with left
and right translations. 2: definition of R_h (YM-T005 Prop 5.1.3). 3: the bonds of chain y with both ends right of x
are invariant by 1; the bond (x,x+1) becomes χ(V_{x+1}g^{-1}V_x^{-1}). 4: residual gauge group of the axial gauge. ∎

## 4. Limit of positive (replica/FK) cuts for OBL-9d

The cut of YM-T004 needs separating sets between slices 0 and n. In axial or temporal gauge every horizontal row is
one forest component, and a separating set must either
(a) cut horizontal lines: the Doeblin ratio of k_1^{*b} requires b >= c ℓ_1/γ1; the cleanliness probability of the two
    straddling plaquettes then enters the method's bound through p_H = 1 - e^{-4|β|(b+1)}, which tends to 1 when
    |β| >> γ1/ℓ_1; or
(b) keep rows whole: then the boundary of the exchanged region runs along a full row and needs O(L_x) unmarked
    plaquettes or marked cells, whose probability is not bounded below uniformly in volume.
So the method gives γ1-uniform bounds only for |β| <= ε γ1/ℓ_1 (YM-T004 Cor 3.3) and at γ1 = 0 (YM-T005 Thm 5.2).
The window 0 < γ1 <~ |β| ℓ_1 is not reached. This is a statement about the method, not about the operator.
It is the regime where the fundamental band of §2 is resonant.

## 5. Z2, width 1: uniformity in γ1 from GHS (partial answer to YM-T005 Conj. 1.3)

**Proposition 5.1 (BEDINGT BEWIESEN on the GHS inequality, cited).** Z2, 1 × L strip, β > 0 (β < 0 by YM-T003
Thm 4a.3). With e the all-ones vector in the flux basis χ_S and τ_i = ±1 the flux of plaquette i:
⟨τ_i(1); τ_j(n)⟩ := <τ_i e, T^n τ_j e>/<e,T^n e> - (…)(…) is non-increasing in γ1 >= 0.
Hence its decay rate in n is at least m(β, γ1 = 0) >= 2γ3 - 4|β| (YM-T005 Thm 1.2) for every γ1 >= 0 and every L.

*Proof.* In the flux basis T^n is the transfer matrix of a ferromagnetic 2D Ising model on {1..L} × {1..n} with
couplings γ3/2 (space) and K(β) > 0 (time), field γ1 on every spin and + boundary in space (YM-T005 Prop 1.1);
e^{βW/2} e ∝ e, so the time ends are free. GHS: ∂⟨τ_i;τ_j⟩/∂h_z <= 0 for all h >= 0; integrate along h_z = γ1. ∎

**What is missing for the gap itself.** Lemma 1.1 of YM-T004 converts the decay of ⟨f;f⟩ into a gap bound only if the
first excited eigenvector has a non-zero component f_0e_1 - f_1e_0 for some admissible f; GHS covers only
f = Σ c_i τ_i e with c_i >= 0. Without this visibility the statement is about flux correlations, not about m. OFFEN.
For width >= 2, γ1 is an inter-row Ising coupling, not a field, and GHS gives no monotonicity. OFFEN.

## 6. Result and remaining obligation

Proved: the owner's local bounds (sharper constants 2√2√γ1 and 8γ1), the band statements, the exact disorder-operator
form of K_1, the method limit §4, flux-correlation uniformity for Z2 width 1.
Not proved: a volume-uniform bound on λ1/λ0 for γ1 > 0 that does not degenerate as γ1 -> 0 (OBL-9d).

**OBL-9e (OFFEN; proposed sufficient ingredient, sufficiency not proved).** Quasi-locality of disorder operators:
in the regime of YM-T005 Thm 5.2, for each chain ground state Ω_y there are operators O_{x,g,r} supported within
distance r of bond x with ||R_{>x}(g)Ω_y - O_{x,g,r}Ω_y|| <= C e^{-κ r}||ρ(g) - I||_op, C, κ independent of the chain
length. At β = 0 it holds with O = I. It is the gauge-theory form of a non-vanishing disorder parameter in the
disordered phase of the chain. With it, K_1 acts on the low-energy sector as a product of quasi-local operators, and a
connected expansion of the type requested by the owner becomes possible in principle.
