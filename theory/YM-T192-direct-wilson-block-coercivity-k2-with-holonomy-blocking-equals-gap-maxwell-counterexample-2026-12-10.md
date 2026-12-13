# YM-T192 — Direct Wilson block coercivity: K2 with holonomy blocking is equivalent to the gap (proved), the Maxwell control refutes it, and the open core is located

Date: 2026-12-10. Owner mission "YM-T191 Direct Wilson Block Coercivity". The note is numbered T192 because T191 is already taken.
Reuses: T033 (Markov property), T084 (two-scale theorem, Gaussian d_*, (f)), T171 (Satz 115/116), T184 §2, T186 (Lemma 154, Satz 155/157, Kor. 156), T189 (K2_loc), T190 (Lemma 176), T191.

Status overview:
- Satz 185 BEWIESEN.
- Satz 186 BEWIESEN. Its SU(2) instance carries the BEDINGT of T186 on the β(a) schedule.
- Satz 187 (Maxwell counterexample) BEWIESEN.
- Prop 188 (open core) OFFEN.
- Refuter: see the end.

Notation:
- T̂ = e^{−aH} ≥ 0 is the isotropic Wilson transfer operator in the ground-state representation L²(ν), with vacuum 1 (RP, T033).
- q_W(F) = a⁻¹⟨F,(I−T̂)F⟩ = (2a)⁻¹∫|F(U)−F(V)|²dπ_W(U,V) (T191 Lemma 183).
- Π is a conditional expectation onto a σ-algebra 𝔅 of gauge-invariant block variables at scale ℓ = ℓ★.
- K2(Π,c) means: q_W(F) ≥ (c/ℓ)‖(I−Π)F‖² for all F.

## 1. Satz 185 (Löwner transfer: q_W versus H) — BEWIESEN
Let Q be an orthogonal projection and d > 0.
- (a) q_W ≥ dQ implies H ≥ dQ.
- (b) H ≥ dQ implies q_W ≥ ((1−e^{−ad})/(2a))·Q, and (1−e^{−ad})/(2a) ≥ (d/2)(1−ad/2).

*Proof.*
- (a) Pointwise 1−e^{−x} ≤ x gives q_W ≤ ⟨·,H·⟩.
- (b) h(x) := dx/(x+d) is operator monotone on [0,∞), so h(H) ≥ h(dQ) = (d/2)Q.
  - f(x) := a⁻¹(1−e^{−ax}) is concave with f(0) = 0. For x ≤ d, f(x) ≥ (x/d)f(d) ≥ f(d)·x/(x+d). For x ≥ d, f(x) ≥ f(d) ≥ f(d)·x/(x+d).
  - So f ≥ (f(d)/d)·h. Hence q_W = f(H) ≥ (f(d)/d)(d/2)Q. ∎

Consequence: working "directly with q_W" changes K2 only by the factor 2(1+O(ad)). The nonlocality of q_W neither helps nor hurts. K2 for q_W and K2 for H are the same problem.

## 2. Satz 186 (K2 with holonomy blocking is equivalent to the gap) — BEWIESEN
Let P_m := 1_{[0,m)}(H) − |1⟩⟨1| and ε(m) := ‖ΠP_m‖. Then:
- (a) K2(Π,c) implies inf spec(H|_{1⊥}) ≥ (c/ℓ)(1 − ε(c/ℓ)²).
- (b) inf spec(H|_{1⊥}) ≥ μ implies K2(Π,c) with c/ℓ = a⁻¹(1−e^{−aμ}), for **every** conditional expectation Π.

*Proof.*
- (a) Suppose E < c/ℓ lies in the spectrum on 1⊥. Take ψ ∈ Ran 1_{[0,E+δ]}(H)⊖1 with E+δ < c/ℓ. Then:
  - (E+δ)‖ψ‖² ≥ ⟨ψ,Hψ⟩ ≥ q_W(ψ);
  - q_W(ψ) ≥ (c/ℓ)‖(I−Π)ψ‖² ≥ (c/ℓ)(1−ε²)‖ψ‖².
  - Letting δ → 0 gives the claim.
- (b) For F, (I−Π)F = (I−Π)(F−EF), and q_W(F) = q_W(F−EF) ≥ f(μ)‖F−EF‖² ≥ f(μ)‖(I−Π)F‖². ∎

**SU(2) instance.**
- For Π_c (sharp coarse holonomies, T184/T186) and Π_sm (T171 heat-kernel smoothing, T186 Satz 157): ε(m) ≤ e^{am}η_a/√(1−η_a), where η_a ≤ 2[(1+δ_a)^{|E|}−1] and δ_a ≤ Cβ³e^{−(ℓ/a−3)/(4β+2)}.
- This bound is BEWIESEN for every a. It tends to 0 BEDINGT on β(a) = o((ℓ/a)/log(ℓ/a)) (T186).
- So with the operators already in the programme, **K2(Π,c) is equivalent to the mass gap ≥ (c/ℓ)(1−o(1))**. It is not a UV statement, and proving it directly is circular with respect to the target.
- This sharpens T186 Kor. 156: the retained space of these blockings contains no low-energy information. So K2 for them must carry the entire IR content.

## 3. Satz 187 (Maxwell control: K2 with holonomy blocking is false) — BEWIESEN
Setting:
- Non-compact lattice Maxwell on the spatial torus (ℤ/L)³, with lattice units a = 1 and coupling g > 0.
- Gaussian vacuum on the transverse, zero-mode-free sector, with covariance g²/(2ω) and ω² ≤ 12. Time step 1, T̂ = e^{−H}.
- Blocking scale ℓ = n, coarse torus with K = L/n.
- Π_c := E[·|σ(e^{iΦ_z}: z ∈ B₁^{coarse}(ℤ))], the phases of all contractible coarse loops, which is the gauge-invariant analogue of T184.

Claim: for every c > 0, every g > 0 and K := ⌈4π/c⌉+1, there is n₀ such that K2(Π_c,c) fails for all n ≥ n₀. So no constant is uniform in a at fixed physical volume Kℓ.

*Proof.*
1. **Conditional law.** Given slice t = ω, slice t+1 is Gaussian (OU dynamics) with mean depending on ω and ω-independent covariance g²(1−e^{−2ω})/(2ω).
   - Choose a ℤ-basis b₁,…,b_r of B₁(ℤ). For k ∈ ℤ^r∖0, the fine current J_k of z = Σk_ib_i is divergence-free, so transverse, and carries no constant mode. Also ‖J_k‖² = nΣ_e z_e².
   - Since (1−e^{−2x})/(2x) decreases in x: Var(Σk_iΦ_{b_i}|ω) ≥ κg²n‖z‖², with κ = (1−e^{−2√12})/(2√12) = 0.1442.
2. **Fourier bound on the wrapped Gaussian.**
   - |(2π)^r p_ω − 1| ≤ Σ_{k≠0}e^{−k^TΣk/2} ≤ Σ_{z∈ℤ^{N_e}∖0}e^{−s‖z‖²}, using that k ↦ z is injective.
   - This is θ(s)^{N_e} − 1, with s = κg²n/2, θ(s) ≤ 1 + 2e^{−s}/(1−e^{−s}) and N_e = 3K³.
   - So δ_n := (1+2e^{−s}/(1−e^{−s}))^{3K³} − 1 → 0 as n → ∞.
3. **T186 Satz 155 transfers.** Its proof uses only the Markov property, T̂ = e^{−H} and the density bound. Hence ε(m) ≤ e^{m}·2δ_n/√(1−2δ_n).
4. **Contradiction.**
   - The one-photon state with |k| = 2π/L is gauge-invariant and orthogonal to the vacuum. Its energy is 2sin(π/L) ≤ 2π/(Kn) < (c/n)/2.
   - By Satz 186(a), K2(Π_c,c) would force this energy to be ≥ (c/n)(1−ε²) ≥ (c/n)/2 as soon as ε² ≤ ½. That holds for n ≥ n₀ by step 3. ∎

Numerical check: c = 0.5, g = 1, K = 27. ε = 0.144 at n = 200 and 7·10⁻⁸ at n = 400 (python, this note's reproduction block).

The Gaussian d_* of T084 (linear block averages, d_* ≥ 2/(ℓ+2a)) holds in the same theory. **So K2 depends on the blocking**: it is a UV property for smoothing linear averaging and false for holonomy blocking. The negative control separates the two exactly.

## 4. Prop 188 (where the obstruction sits; the open core) — OFFEN, logically exact
- **Necessary.** By Satz 186(a) and §3, every Π for which K2 is to be a UV statement must retain the low-energy states.
  - Precisely: ‖(I−Π)ψ‖² ≤ (ℓE/c)‖ψ‖² for ψ ∈ Ran 1_{[0,E]}(H)⊖1. This is T185 (R).
  - Sharp and T171-smeared holonomies of path length ℓ/a violate this (Satz 155/157).
- **Remaining candidates.** Spatially averaging, gauge-covariant block variables: Bałaban averaging with parallel transport, or gradient flow (T084 (f); T186 "R_smear OFFEN").
  - For these, the Gaussian part is BEWIESEN (T084).
  - The interacting uniform bound is equivalent to Bałaban's UV stability with large-field control (EXTERN, not completed in 4D according to T084 §(iii)).
- **The requested tools** (exact conditional integration, RP, character expansion, T171 reconstruction) do not touch this core:
  - Exact conditional integration (T171 Satz 112–115) produces exactly the holonomy blockings of Satz 186/187.
  - RP gives T̂ ≥ 0 and Satz 185, but no coercivity.
  - Character/polymer expansions converge in the activities r_j(β). As β(a) → ∞ these tend to 1 (T191 Satz 180), so expansion constants are not uniform in a. This last point is a heuristic about methods, not a theorem.
- **Collective/large-field directions.** In Satz 186/187 they are already covered by the holonomy blocking, through the (1±δ)-Haar property of all coarse variables. For averaging blocks they are the large-field part of Bałaban's problem (OFFEN).

## 5. Result
- **No proof of K2.** A **rigorous obstruction to the specified mechanism** instead:
  - With the existing algebraic reconstruction operators, Direct Wilson K2 is equivalent to the gap (Satz 186).
  - It is false in the Maxwell control (Satz 187).
  - Satz 185 shows that switching to the exact two-time form q_W changes nothing.
- What remains is exactly one object: K2 for **averaging covariant** block variables in the interacting theory (= T084 d_* interacting = Bałaban UV), OFFEN.
- T189's K2_loc must be formulated with averaging blocks. With holonomy blocks it is the gap problem.

## Reproduction
`python3 -c` block in RESEARCH-LOG 2026-12-10 T192 (κ = 0.14420; c = 0.5, g² = 1, K = 27, n ∈ {200, 400}).

## Refuter 2026-12-10 (fresh context): mathematics confirmed 0.85; overall prototype until the relabelling below (done here)
Satz 185, Satz 186(a)/(b) and Satz 187 re-derived, and the numbers reproduce (κ = 0.144196, ε(200) = 0.1436, ε(400) = 7.07e-8). Corrections, binding:
1. **Title/§2:** "equivalent to the gap (proved)" holds **abstractly** (BEWIESEN, loss (1−ε²) and f(μ)/μ). The **SU(2) holonomy instance is BEDINGT on β(a)** (T186). Satz 186 is a **corollary of T186 Satz 155**: incremental, not a new mechanism.
2. **Satz 187, scope:**
   - The control is Hamiltonian Maxwell (continuous time, T̂ = e^{−H}), not the isotropic Euclidean transfer. The argument carries over with a different κ.
   - Zero modes are excluded necessarily (non-normalisable vacuum).
   - Winding loops are excluded, which shrinks Π. Extension OFFEN; sketch: harmonic part ‖P_harm J‖² ≤ |w|²/L versus n‖z‖² ≥ L|w|²/K².
   - Satz 187 is Satz 186(a) applied to a gapless theory plus ε → 0, not an independent refutation.
3. **§3 last paragraph:** "K2 is a UV property for linear averaging" rests on T084 (c)/§2. Whether it applies to transverse lattice Maxwell has not been re-checked here.
4. **Prop 188:** "equivalent to Bałaban's UV stability" is withdrawn. Read instead: **Vermutung — expected to require** Bałaban-type UV/large-field control. "The requested tools do not touch the core" is a methodological statement, OFFEN.
