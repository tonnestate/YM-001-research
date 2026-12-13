# YM-T186 — Physical IR reconstruction: sharp and T171-smeared observables are rigorously obstructed; analytic Bessel bound; Schur and commutators

Date: 2026-12-10. Owner mission YM-T186. Reuses T171 (Satz 112/113/115/117), T184 (Satz 147, Prop 148/149), T185 (Satz 151, Beispiel 153), T084 §1, T085, T159 Satz 87/91.
Status: Lemma 154 BEWIESEN. Satz 155 and Satz 157 are BEDINGT on β(a) = o((ℓ★/a)/log(ℓ★/a)), which the perturbative β ~ log(1/a) satisfies but which is not proved; the bound itself is BEWIESEN for every a. Kor. 156 BEWIESEN; it proves the qualitative content of T184 Prop 149, not its KS constant. Prop 158 BEWIESEN, as an abstract non-implication. R_smear for spatially averaging observables OFFEN (= d_*). Refuter 2026-12-10: confirmed 0.82; relabels incorporated.

Setting as in T184 §0:
- SU(2), isotropic Wilson transfer matrix T = e^{−aH} ≥ 0 (reflection positivity).
- Ground-state representation L²(ν_slice); the vacuum is 1.
- P_s = 1_{[0,m)}(H) − |1⟩⟨1|.
- Π_c = E[·|sharp coarse holonomies (x_e)_{e∈E}]. Physical volume fixed, so |E| = O((L/ℓ★)³) is independent of a.

## 1. Lemma 154 (analytic Bessel bound; replaces the numerical check in T184) — BEWIESEN
For k ≥ 1 and x > 0:
r_k(x) := I_{k+1}(x)/I_k(x) < R_k(x) := x/(k+½ + √(x²+(k+½)²)).
Consequently:
- ρ := sup_{l} ‖f̂_l(½)‖ ≤ R_1(6β) ≤ 1 − 3/(12β+6);
- ρ_j ≤ ρ^{2j}.

*Proof.*
1. From I_k′ = I_{k+1} + (k/x)I_k and I_{k+1}′ = I_k − ((k+1)/x)I_{k+1} one gets the Riccati equation r_k′ = 1 − ((2k+1)/x)r_k − r_k².
2. R_k is the positive zero of the right-hand side. R_k′ > 0, since its numerator is (k+½)+(k+½)²/√(x²+(k+½)²) > 0.
3. As x → 0, r_k ~ x/(2k+2) < x/(2k+1) ~ R_k.
4. Let x₀ be a first point where r_k = R_k. Then r_k′(x₀) = 0 < R_k′(x₀), so r_k cannot reach R_k from below. Contradiction.
5. For the bound 1 − R_1(κ) ≥ (3/2)/(3/2+κ+3/2), use s := √(κ²+9/4) ≥ κ in the numerator and s ≤ κ+3/2 in the denominator.
6. For a link with concentration κ_l ≤ κ_max = 6β: ‖f̂_l(½)‖ = r_1(κ_l) < R_1(κ_l) ≤ R_1(κ_max).
7. For spin j: I_{2j+1}/I_1 = Π_{k=1}^{2j} r_k ≤ Π R_k ≤ R_1^{2j}, because R_k decreases in k. ∎

T184 §2 with this bound (and the refuter's κ³ prefactor): sup|dν(x_e|F)/dHaar − 1| ≤ δ_a := 2(1−ρ)^{−3}ρ^{n−3} ≤ C β³ e^{−(n−3)/(4β+2)}, with n = ℓ★/a.

## 2. Satz 155 (sharp observables are asymptotically orthogonal to the retained space) — BEWIESEN
Define η_a := sup_{ω,x} |p_ω(x) − p̄(x)|, where:
- p_ω is the density with respect to Haar^E of the coarse variables of slice t+a, given slice t = ω;
- p̄ = E_ω p_ω is the density of ν★.

Then η_a ≤ 2[(1+δ_a)^{|E|} − 1] → 0, p̄ ≥ 1 − η_a, and
‖Π_c P_s‖ ≤ e^{am} η_a/√(1−η_a).

*Proof.*
1. Markov property: (Tf)(ω) = E[f(slice t+a)|slice t = ω]. The conditional law given ω is a mixture of the 4D conditionals of T184 §2, so the (1±δ_a) bounds hold per edge and give the product bound over E.
2. Take a coarse h with E_{ν★}h = 0. Then (Th)(ω) = ∫h(p_ω − p̄)dHaar, so ‖Th‖_∞ ≤ η_a‖h‖_{L¹(Haar)} ≤ η_a‖h‖_{L²(ν★)}/√(1−η_a).
3. For ψ ∈ Ran P_s set φ := e^{aH}ψ, so ‖φ‖ ≤ e^{am}‖ψ‖. Π_cψ is centred because ψ ⊥ 1.
4. ‖Π_cψ‖ = sup_h ⟨h,ψ⟩/‖h‖ = sup_h ⟨Th,φ⟩/‖h‖ ≤ e^{am}η_a(1−η_a)^{−1/2}‖ψ‖. ∎

(The owner's formula holds with this definition of η_a.)

**Kor. 156 (T184 Prop 149, now in the isotropic setting) — BEWIESEN.**
- For centred coarse h: ⟨h,Th⟩ ≤ η_a(1−η_a)^{−1/2}‖h‖² =: η′‖h‖².
- the pointwise inequality −log λ ≥ 1−λ on the spectral measure (T ≥ 0, so H = −a⁻¹log T exists) gives q(h) = ⟨h,Hh⟩ ≥ a^{−1}(1−η′)‖h‖² → ∞.
- The local coarse coercivity of sharp blocking is therefore pure lattice-scale energy and contains no mass information.

## 3. Satz 157 (T171-smeared observables inherit the obstruction) — BEWIESEN
In T171 the smeared coarse variables are V_E = W_E·Q_E(U). By Satz 115, the hierarchical composition is again of this form:
- Q_E is the sharp path holonomy of length ℓ★/a;
- W_E is heat-kernel noise, independent of U.

Let Π_sm := E[·|σ(V)] restricted to L²(U). Then ‖Π_sm ψ‖ ≤ ‖Π_c ψ‖ for every ψ ∈ L²(U), so
‖Π_sm P_s‖ ≤ e^{am}η_a/√(1−η_a) → 0.

*Proof.* σ(V) ⊂ σ(Q(U), W), and W is independent of U. So E[ψ|Q,W] = E[ψ|Q]. Conditional expectations contract (tower property): ‖E[ψ|V]‖ ≤ ‖E[ψ|Q,W]‖ = ‖Π_cψ‖. ∎

**Consequence (rigorous obstruction).**
- Fix a physical volume. The reconstruction ‖Π_sm ψ‖² ≥ c_G‖ψ‖² on Ran P_s, with c_G > 0 and a → 0, holds **if and only if Ran P_s = {0}**.
- That means gap(H_L) ≥ m for all sufficiently small a, with m fixed. Fixed volume is more than needed: |E|·δ_a → 0 suffices. So the reconstruction is equivalent to the conclusion: it holds only if the low-energy states have already been excluded.
- Smearing in target space (heat-kernel noise) adds no information. Satz 112 E[Ψ(V)|U] = e^{−tc_Ψ}Ψ(Q(U)) shows this directly.
- **Sharp blocking and T171 smearing are retired as an IR mass mechanism.** (DO-NOT-RE-ATTACK.)

**What remains.** Reconstruction needs observables that average **spatially** over many paths, for example staple/APE averaging or gradient flow. T171 Satz 115 does not cover gradient flow; it is open there.
- For such Π, (R) follows from T084/T085 via d_* ≥ 1/(2ℓ★(1+M*)), with M* = C_P J_{ℓ★} < ∞ uniformly in a.
- Equivalently, ‖Π^⊥e^{−τH}‖ < e^{−τm} with τ ~ ℓ★, which is the interacting two-time conditional variance of T084 §2.
- OFFEN. No proof and no rigorous obstruction. The Gaussian/Maxwell control holds (T084 §2).

## 4. Schur form s(p) and the commutator identities
- **Existing (T159 Satz 87/91, not re-derived):** s(p) ≥ q(p)/(1+C₋₁) on Ran Π. Together with T185 Satz 151 this gives gap ≥ min(m, κ(1−θ)/(1+C₋₁)).
- **Prop 158 (commutator-pair data cannot bound s uniformly) — BEWIESEN.**
  - Take T184 Prop 148 on SU(2)^N, with the trivial fine sector, so that s = q.
  - Every pair law (x_e, x_{e′}) has density in [e^{−4c}, e^{4c}] with respect to Haar⊗Haar. Hence Γ_R ≥ e^{−4c}(1−1/d²), close to the T180 Haar value.
  - Yet s(ψ(m)) = q(ψ(m)) ≤ e^{−c′N}Var ψ(m), with c′ ≈ c²/32.
  - So no lower bound on s(p) that uses only Γ_R or other functionals of the pair law can be volume-uniform.
  - T180 enters s(p) only via Ric/Bakry–Émery (ρ_hor, ρ_geo in T158), and that needs control of Hess S, which minorisation does not provide (T184 §3).
- **Direct link, when it applies:** where a Bakry–Émery lower bound on ρ_hor holds, Ric(X,X) = ¼Σ_i|[X,e_i]|² is the infinitesimal commutator term, and Satz 141 is its global, finite-s analogue (interpretation). A transfer to s needs K1 (ν★-Hessian) and C₋₁. Both are OFFEN.

## 5. Result
- **No reconstruction estimate is delivered.** There is a rigorous obstruction for sharp and T171-smeared observables (Satz 155/157): at fixed physical volume, reconstruction ⇔ Ran P_s = {0}.
- The Bessel bound is now analytic (Lemma 154).
- The energy lower bound for coarse observables is a^{−1}(1−η′) (Kor. 156). It is kinematic.
- No volume-uniform lower bound on s from commutator-pair data exists (Prop 158).
- Remaining single obligation: d_* for spatially averaging observables (T085 M* < ∞). OFFEN.

**Correction 2026-12-10 (T187 refuter).** The route M* = C_P·J < ∞ named here is already WIDERLEGT in the massless Gaussian control: T159 Satz 90 gives C(ℓ) ≥ (4/π²)ln ℓ − π²/4 → ∞. The remaining obligation is d_* or C₋₁ in H⁻¹ form via constructed transport (T160 Satz 92). This is not "M* < ∞".
