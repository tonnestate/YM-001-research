# YM-T050 — Three proposed energy sources (overlap, transport, continuation): exact forms and G5/G8 analysis

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, OFFEN, ZITAT. No numerics.
Source: owner proposal (2026-12-03, three alternative routes). Claude verified the criteria and added §1 (exact
identity), §2.2, §3.2 and §4.2. The adversarial referee is **pending**.
Direction control: every item below is a criterion or a reduction. None is progress on q_G under the acceptance rule.

## 1. Exact identity behind routes 1 and 2 (BEWIESEN; standard ground-state transform)

**Identity.** Kogut–Susskind Hamiltonian H = (g²/2a)Σ_e(−Δ_e) + V(U), with ground state Ω > 0 and ν = Ω²dU. Then
  ⟨fΩ, (H − E₀)fΩ⟩ = (g²/2a) Σ_e ∫|∇_e f|² dν.

**Consequences.**
- **Gap identity:** Δ_KS = (g²/2a)·λ_P(ν), where λ_P(ν) is the Poincaré constant of ν. This is an equivalence (G2).
- **Frustration-free form:** H − E₀ = Σ_e L_e, with L_e = (g²/2a)∇_e*∇_e (adjoint in L²(ν)) ≥ 0 and L_eΩ = 0. So
  H − E₀ *is* exactly a sum of local positive terms that all annihilate the vacuum.
- **Catch:** each term depends on ν, which is not Gibbs and not explicitly known.
- **Scaling (G5):** along β(a) the gap identity forces λ_P(ν) = 2am/g² → 0 (≈ e^{−1/(2b₀g²)} up to powers of g;
  heuristic, asymptotic scaling).

## 2. Route 1 — weighted overlap graph (owner)

### 2.1 Criterion (BEWIESEN)
Let h_i = I − P_i, M = Σh_i, and assume h_ih_j + h_jh_i ≥ −η_ij(h_i + h_j) with r = sup_i Σ_{j≠i} η_ij < 1.
- M² = M + Σ_{i<j}{h_i, h_j} ≥ M − Σ_i(Σ_j η_ij)h_i ≥ (1 − r)M.
- Hence σ(M) ⊆ {0} ∪ [1 − r, ∞).
- If moreover H − E₀ ≥ γM with ker M = ℂΩ, then m ≥ γ(1 − r).
- For two projections η can be taken as the cosine of the Friedrichs angle (ZITAT: Kitaev; Fannes–Nachtergaele–Werner).

### 2.2 Realisation and limits (BEWIESEN reductions, heuristic scaling)

**Natural choice.** Take P_e = E_ν[· | F_{e^c}]. Then L_e ≥ λ_e h_e, where λ_e is the single-link conditional Poincaré
constant of ν. M is then the heat-bath generator of ν, and r is a Dobrushin-type overlap.

**Bounded-range local terms fail G5.** Uniform r < 1 would give λ_P(ν) ≥ c min λ_e. At weak coupling the single-link
conditional has width ~ g, so λ_e ≳ 1, giving m ≳ g²/a → ∞. This contradicts §1's scaling. So r → 1 necessarily as
a → 0.

**Blocks of physical size b.** Finite-size criteria (ZITAT: Knabe; Gosset–Mozgunov; Lemm–Mozgunov) then need local block
gaps of the conditional measure ν(· | exterior). These are T041 (A)-type block heat-bath gaps of ν, the collared form of
OBL-ACYL-w (T045) for the vacuum measure.

**Mismatch (G6, OFFEN).** The small-box Yang–Mills spectrum (perturbatively accessible for bΛ ≪ 1; ZITAT Lüscher 1982,
van Baal) is a periodic-box theory. It is not the conditional block gap of the infinite-volume ν. Bridging the two would
be the genuinely new energy source of route 1.

## 3. Route 2 — transport from Haar (owner)

### 3.1 Criterion (BEWIESEN)
If Φ_*μ_Haar = ν with Lip(Φ) ≤ L_Φ, then Var_ν f ≤ (L_Φ²/C_G)∫|∇f|²dν. With §1 this gives
m ≥ g²C_G/(2aL_Φ²).

### 3.2 Limits (heuristic / ZITAT)
- §1 forces L_Φ² ~ g²/(am) ~ e^{1/(2b₀g²)} in lattice units. The map must degenerate exactly at the
  dimensional-transmutation rate.
- A Lipschitz push-forward of a log-Sobolev measure also gives a uniform log-Sobolev inequality for ν. So the transport
  route is *strictly stronger* than the gap.
- Known constructions (Caffarelli; Kim–Milman heat flow; Brownian transport, Mikulincer–Shenfeld; ZITAT) need curvature
  or convexity. T043 §3 shows that pointwise curvature fails at weak coupling (gauge obstruction).
- OFFEN.

## 4. Route 3 — continuation of the strong-coupling gap (owner)

### 4.1 Criterion (BEWIESEN, on differentiable isolated branches)
Feynman–Hellmann plus Grönwall: Δ′ ≥ −cΔ implies Δ(t) ≥ Δ(0)exp(−∫c).

### 4.2 Virial-sign lemma (BEWIESEN) and scaling counter-witness (BEDINGT)
Set t = log g², so H(t) = e^tA + e^{−t}B and H′ = H_E − H_B. Write ΔE_el = ⟨H_E⟩_{ψ₁} − ⟨H_E⟩_Ω and ΔE_B likewise.
Then Δ = ΔE_el + ΔE_B and Δ′ = ΔE_el − ΔE_B.

**Lemma (BEWIESEN).** If ΔE_el ≥ 0 and ΔE_B ≥ 0, then |Δ′| ≤ Δ. Hence aΔ(g²) ≥ aΔ(g₀²)·g²/g₀²: a lattice-unit gap
bounded below by a power of g².

**Scaling counter-witness (BEDINGT on asymptotic scaling aΔ ~ e^{−1/(2b₀g²)}).** A power-law lower bound is
incompatible with asymptotic scaling. So along the weak-coupling trajectory the two energy differences cannot both stay
non-negative.
- More generally, any Grönwall rate with c(t) = O(1) fails.
- c must track the β-function, ∫c ≈ 1/(2b₀g²), with non-perturbative precision.
- No level-closing (no phase transition) is exactly the open content (ZITAT: Ünsal–Yaffe, adiabatic continuity on
  ℝ³ × S¹, a separate open problem).

## 5. G8 summary

| route | energy source named | status |
|---|---|---|
| 1 overlap | conditional block gaps of ν (physical size) | equivalent to T041 (A) for ν; bounded range impossible (G5); bridge to the small-box spectrum OFFEN |
| 2 transport | curvature/convexity of ν | strictly stronger than the gap; curvature fails (T043) |
| 3 continuation | strong-coupling gap + control of Δ′/Δ | needs β-function-precise c(t); virial-sign route excluded (BEDINGT) |

The new, potentially non-circular input identified is the small-box Yang–Mills spectrum at bΛ ≪ 1, which is
perturbatively controlled. Route 1 could use it if conditional block gaps of ν can be compared with periodic small-box
gaps (OFFEN, G6).

## 6. Referee corrections (2026-12-03; nothing WRONG, two GAPs fixed, labels adjusted)

- **§1.**
  - λ_P(ν) must be taken over **gauge-invariant** f ⊥ 1. Over all of L²(ν) it is the minimum of the physical gap and
    the charged-sector (static-source) excitation.
  - Ω > 0 holds at finite volume (Perron–Frobenius).
  - L_e is local only after conjugation by Ω. On the original Hilbert space it is Ω⁻¹(−Δ_e + Δ_eΩ/Ω)Ω, which is
    non-local. Drop "local positive terms" and read "frustration-free after the ground-state transform".
- **§2.2.**
  - The bound reads L_e ≥ (g²/2a)λ_e h_e.
  - For a near-Gaussian vacuum λ_e ~ 1/g², so uniform r < 1 would give m ≳ (1 − r)/a. The contradiction is stronger.
  - Label: **BEDINGT** (asymptotic scaling plus the width heuristic), not BEWIESEN.
  - r may exceed 1; it need not tend to 1.
  - For fixed blocks, restrict to gauge-invariant functions (interior gauge zero modes).
- **§3.2.**
  - Corrected: L_Φ² ≳ g²C_G/(2am).
  - "Strictly stronger than the gap" is unsupported; for massive Gaussians the LSI and Poincaré constants coincide.
    Read: **at least as strong** (it implies a uniform LSI).
- **§4.1.** Use one-sided Dini derivatives at level crossings; Δ is Lipschitz.
- **§4.2.**
  - At degenerate levels the sign hypotheses must hold for every state in the eigenspace.
  - The counter-witness needs the lemma uniformly in L, a strong-coupling gap uniform in L, and Δ_∞ ≥ liminf Δ_L. At
    finite L, small-box gaps are themselves power-law, so there is no contradiction there.
  - Conclusion: the signs fail **for some** g² ∈ (0, g₀²], not "along the trajectory". BEDINGT.
- The G8 table (§5) stands with these corrections.

## 7. G9 status (owner, 2026-12-03)

None of the three routes is excluded:
- **Overlap:** only *fixed microscopic range* is CONDITIONAL-excluded. Scale-dependent or recursive overlap structures
  are UNRESOLVED.
- **Transport:** INCOMPLETE_METHOD. Known constructions need convexity. Other transport maps are not excluded.
- **Continuation:** only the *both-signs-non-negative* sub-route is CONDITIONAL-excluded. Non-monotone but strictly
  positive evolutions are UNRESOLVED.
- **OBL-SMALLBOX:** UNRESOLVED and pursued, not the only admissible route.

## Note (2026-12-03, from T056 §8)

§2.2 wording corrected: the "local block gaps of the conditional measure ν(· | exterior)" are local Poincaré
inequalities (LP in T056 §5). The collared OBL-ACYL-w analogue for the vacuum measure is the block heat-bath
factorisation (AT), i.e. OBL-ATENS. Both are needed in T056's composition lemma.
