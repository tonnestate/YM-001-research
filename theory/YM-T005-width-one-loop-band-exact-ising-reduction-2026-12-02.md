# YM-T005 — The cheap-direction loop band: exact reduction of the width-1 sector to an Ising chain (2026-12-02)

Labels: BEWIESEN / BEDINGT BEWIESEN / WIDERLEGT / OFFEN. Check: `python3 -I checks/ym_t005_strip_check.py` (exact diagonalisation, L <= 10).

Question (owner): can arbitrarily long cheap loop segments in direction 1 be summed exactly without losing their
coupling to the expensive direction 3? Context: YM-T004 Prop 5.3 (no beta-expansion is uniform in γ1/γ3).

## 1. Exact reduction for G = Z2 on the strip

Setting: Γ = 1 × L strip of plaquettes p_1..p_L (free boundary), G = Z2, edge gaps γ1 (direction 1), γ3 (direction 3),
T_beta = e^{beta W/2} K e^{beta W/2} on the gauge-invariant space, W = Σ_i w_{p_i}.

**Proposition 1.1 (BEWIESEN).** The gauge-invariant space is ℓ²({0,1}^L) with basis χ_S = ∏_{i∈S} w_{p_i}, and
- K χ_S = exp(-γ3·#walls(S) - 2γ1·|S|) χ_S, where #walls counts the positions i = 0..L with 1_S(i) ≠ 1_S(i+1), 1_S(0) = 1_S(L+1) = 0;
- w_{p_i} χ_S = χ_{S Δ {i}}.
So T_beta is the symmetric row transfer matrix of the two-dimensional Ising model on a strip of width L with
horizontal coupling J = γ3/2, dual vertical coupling K* = beta, magnetic field h = γ1 per spin (relative to the
'+' state S = ∅) and '+' boundary spins at both ends.

*Proof.* Tree gauge leaves the L plaquette holonomies as free Z2 variables (b1 = L); their characters are the χ_S.
χ_S is the Wilson loop product whose support is ∂S mod 2: the direction-3 edges between i and i+1 with exactly one
of them in S (including both ends), and 2|S| direction-1 edges. K is diagonal with one factor e^{-γ} per supporting
edge (YM-T002 Thm 3.4). e^{beta w} = cosh beta + w sinh beta ∝ exp(K_v ττ') with tanh beta = e^{-2K_v}. ∎

**Theorem 1.2 (BEDINGT BEWIESEN on Onsager/Kaufman, cited from memory; numerically consistent for L <= 10).**
For γ1 = 0 and |beta| < γ3/2: m(beta) >= 2γ3 - 4|beta| for every L, and m(beta) -> 2γ3 - 4|beta| as L -> ∞.

*Derivation.* For h = 0 the transfer matrix is a free-fermion operator with one-particle energies
cosh ε(q) = cosh γ3 cosh 2beta - sinh γ3 sinh 2beta cos q, minimum ε(0) = γ3 - 2|beta|. With '+' boundaries the
excitations above the ground state are states with an even number of kinks; the lowest have two, with energy
>= 2ε(0). The part "no boundary bound state below the two-kink continuum for the finite strip" is not proved here;
the check finds none (m decreases to the bound from above). ∎

**Consequences.**
1. At γ1 = 0, m0 = 2γ3 and m(beta) = m0 - 4|beta|: exactly linear and not analytic at beta = 0, even in beta
   (YM-T003 Thm 4a.3). This is the limit of YM-T004 Prop 5.3 (curvature beta²/γ1 -> ∞).
2. In this model OBL-9c holds with a sharp constant: |beta| <= ε m0 gives m >= (1 - 2ε) m0, uniformly in L.
   The loop band does not close the gap; it costs at most its band width.
3. The cheap direction is summed exactly: the two direction-3 edges of a width-1 loop are two kinks, each a free
   particle with dispersion ε(q). The coupling to direction 3 is kept in γ3; the loop length never enters as a cost.
4. No low-energy boundary state appears with free boundary (which is the '+' boundary in the dual chain).

**Conjecture 1.3 (OFFEN; holds in the check for γ1 ∈ {0.01, 0.1, 0.5}, L <= 10).** For γ1 > 0: m(beta) >= m0 - 4|beta|.
The field γ1 confines the two kinks (linear potential 2γ1 per unit length), which should only raise the levels.
A proof needs monotonicity of the gap in the field, which is not established.

## 2. What is not covered

- SU(2), width 1: the j = 1/2 loop sector has the same two-kink structure with hopping amplitude a = 1/4
  (YM-T004 Prop 5.3), which predicts m ≈ m0 - |beta| for γ1 << |beta| << γ3. But w_p also creates higher
  representations and width-2 networks; these cost energies of order γ3 and are not exactly solvable. OFFEN.
- Width >= 2: loops of larger height interact; the kink picture becomes a string picture. OFFEN.
- A uniform statement for all γ1/γ3 needs (i) the exact two-kink solution and (ii) a stability estimate for the
  remaining sectors relative to γ3. Step (ii) is of the type proved in YM-T004 but on the kink Fock space.

## 3. Relation to Shen's theorem (BEDINGT on [Sh26] as read)

With time in direction 2: γ1 small ⇔ β12 large; γ3 large ⇔ β23 small; magnetic coupling = β13. Shen's theorem
(n = 3, β12 arbitrary, β13 and β23 small, constants independent of β12) therefore gives a positive gap uniformly
in γ1 -> 0 in the corner "γ3 large, β13 small". His exact integration of the 12-sector is the gauge-theory form of
summing the cheap direction. Whether his rate is comparable to m0 = 2γ1 + 2γ3 was not checked (his §4–§7 unread).
The region "γ1 << γ3, γ3 not large" (β12 and β23 both large) is outside his matching condition and is where the
kink reduction above is needed.

## 4. Remarks on the owner's points

- inf E_n/((2n+2) m0) = 0 is correct: no expansion may charge each edge an anisotropy-independent multiple of m0.
- Block boundaries: in the dual chain a free boundary is a fixed '+' boundary and creates no edge mode. A cut that
  leaves a *free* dual boundary (unfixed flux through the cut) would create a degenerate second ground state, the
  analogue of the SSH edge mode. So blocks must be cut with fixed flux sectors, summed over afterwards.
  This matches the boundary-representation bookkeeping described for [Donnelly] (unread).

## 5. Axial gauge and the extreme anisotropic limit (owner's proposal, checked the same day)

Setting: Γ = planar grid, free boundary, any compact G; vertical edge variables V_{x,y} (direction 3) joining
row y to row y+1; horizontal edges h = (x,y) joining (x,y) to (x+1,y).

**Proposition 5.1 (BEWIESEN; the owner's statements are correct).**
1. The horizontal edges form a forest (one path per row). Restriction to {U_h = 1} is an isometry from the
   gauge-invariant space onto the functions of V invariant under the residual group ∏_y G,
   V_{x,y} ↦ g_{y+1} V_{x,y} g_y^{-1} (YM-T001 Thm 1.6/3.8).
2. In this picture W_{x,y} = Re χ_ρ(V_{x+1,y} V_{x,y}^{-1})/d_ρ: a two-site term inside the row strip y.
3. The horizontal electric factor becomes K_h = ∫ k_1(g) R_h(g) dg, where R_h(g) rotates all V_{x',y} (x' > x)
   by right multiplication with g^{-1} and all V_{x',y-1} (x' > x) by left multiplication with g.
   R_h(g) commutes with every W_p whose two vertical edges lie on the same side of x, so
   ||[W, R_h(g)]|| <= 4, independent of length, volume and anisotropy.
4. K_3 (convolution with a class function on each V) commutes with all R_h(g), hence with K_1 = ∏_h K_h.

*Proof.* 1: tree gauge. 2: the plaquette holonomy with U_h = 1. 3: convolution in U_h followed by the gauge
transformation that restores U_h = 1 (constant g on the vertices (x',y), x' > x); χ_ρ(V'g^{-1} g V^{-1}) and
χ_ρ(gV'V^{-1}g^{-1}) are unchanged; only the two plaquettes containing h are affected and ||W_p|| <= 1. 4: class
functions are bi-invariant under conjugation and convolution with them commutes with left and right translations. ∎

**Theorem 5.2 (extreme anisotropic limit; BEWIESEN).** Let T_lim := K_3^{1/2} e^{beta W} K_3^{1/2} (the case K_1 = I).
Then T_lim = ⊗_y T_y, where T_y is the same operator on the chain (V_{x,y})_x, and
gap(T_lim) = min_y gap(T_y) on the full space. By YM-T004 Cor 3.3 applied to the chain (D = 4):

m_lim(beta) >= log(5/4)/b for |beta| <= 1/(1600 (b+1)), b = 1 + ⌈log⁺(4(k_3(1) - 1))/γ3⌉,

for every L_x, L_y and every compact G, on the full space and on the residually invariant (physical) subspace.
In particular m_lim >= c min{γ3,1}/ℓ_3 for |beta| <= ε min{γ3,1}/ℓ_3, ℓ_3 = 1 + log⁺(4(k_3(1) - 1)), absolute c, ε.

*Proof.* W = Σ_y W_y with W_y acting on chain y only, and K_3 is a product over vertical edges, so the operator
factorises. T_y >= 0 with simple top eigenvalue, so the second eigenvalue of the product is attained by exciting one
chain. T_y has the same non-zero spectrum as e^{beta W_y/2} K e^{beta W_y/2}, which is the setting of YM-T004 §0 with
E = sites of the chain and two-site "plaquettes". The physical subspace is invariant and contains the top
eigenvector. ∎

**Meaning.**
- At γ1 = 0 the loop gap is m0 = 2γ3 and the bound is c·min{m0,1}/ℓ_3 for all widths and all groups: OBL-9c holds
  at the limit point up to the logarithm, absolute constants and the cap min{·,1} (for γ3 > 1 the admitted range is
  |beta| <= ε, not ε·m0). The small edge gap γ1 no longer enters, in contrast to YM-T004 applied without axial gauge.
- T_y is the row transfer matrix of the two-dimensional principal chiral model for G (for Z2: the Ising chain in the
  disordered variables, dual to §1). §1 is thereby extended from width 1 to every width at γ1 = 0.
- The full-space gap of T_y is about γ3 (one excited vertical edge); the physical gap is about 2γ3. The loss from
  ignoring the residual constraint is a factor 2, not a factor γ1/γ3.

**What remains for γ1 > 0 (OFFEN).** T_beta has the non-zero spectrum of K_1^{1/2} T_lim K_1^{1/2} with 0 <= K_1 <= I.
Min-max gives lambda_j(T_beta) <= lambda_j(T_lim) for every j, but lambda_0 also decreases, by an amount extensive
in the volume, because the ground state of T_lim is not invariant under the partial rotations R_h(g). The commutator
bound of 5.1.3 says each K_h disturbs only two plaquette terms. Needed: a volume-uniform estimate of
lambda_1/lambda_0 for K_1^{1/2} T_lim K_1^{1/2}, uniform as k_1 -> δ. The replica cut of YM-T004 does not apply as it
stands: K_1 is not a product over sites in the V-picture, and in the original picture the block length for the
horizontal lines diverges like 1/γ1.

**Remarks.** (i) Prop 1.1 is exact: it uses the plaquette holonomies of the width-1 strip as variables, not a
high-temperature loop expansion, so degree-4 vertices do not arise. (ii) Nothing in YM-T001–T005 claims that exact
integration destroys reflection positivity or that non-local effective actions are uncontrollable.
(iii) Orland's papers on anisotropic Yang–Mills and axial gauge are unread; nothing here relies on them.
