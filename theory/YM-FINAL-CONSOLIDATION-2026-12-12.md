# YM-001 — Final mathematical consolidation and mass-gap certification (2026-12-12)

## Outcome
The complete proof was **not** obtained.

~~Everything below reduces the Clay mass-gap statement … to **one** named implication.~~ (Refuter C4a, 2026-12-12: over-claim.)

Corrected: the **lattice-uniform operator certificate** reduces, given RP/TM (EXTERN), to one named, quantified implication: the initialization (H_start^it) of §8. The continuum and Clay statement additionally need D17/D19 (gap transfer, BEDINGT), `jointExistence` (EXTERN) and nontriviality (OFFEN), see §8.4.

All other steps of the certification chain are proven:
- some by hand (BEWIESEN);
- some formally in Lean 4: `formal/YM001/SpectralCertificate.lean` (new) and `formal/YM001/FinalChain.lean` (existing; `rect_doubling_4d`, `rect_iterate`).

Both Lean files contain no `sorry`. `#print axioms` shows only `propext`, `Classical.choice` and `Quot.sound`.

Build command:
`cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean <repo>/formal/YM001/SpectralCertificate.lean`

### Labels
| Label | Meaning |
|---|---|
| BEWIESEN | proven here or in a cited ledger entry |
| BEWIESEN-Lean | Lean core, no sorry |
| EXTERN | external input, not re-proven |
| OFFEN | open |

Ledger references (D7, D16, D17, D23, D30, D61, D66, D67) are to `theory/YM-RECON-001-consolidated-proof-reconstruction-2026-12-11.md` and `protocol/RESEARCH-LOG.md`.

---

## 1. Spectral representation and the D66 obstruction

**Setting.**
- H ≥ 0 is self-adjoint on the physical (gauge-invariant) Hilbert space 𝓗, with HΩ = 0.
- For a local observable O with ψ_O = (O − ⟨O⟩)Ω, set ρ_O(B) := ⟨ψ_O, E_H(B) ψ_O⟩, where E_H is the spectral measure.
- Then C_O(t) = ∫_{[0,∞)} e^{−tE} dρ_O(E). This is the spectral theorem.

**1.1 (BEWIESEN; Lean: `variance_nonneg`).**
- m_eff(t) = −∂_t log C_O(t) = ⟨E⟩_t, the mean under the normalised measure e^{−tE}dρ_O / C_O(t).
- ∂_t m_eff = −(⟨E²⟩_t − ⟨E⟩_t²) = −Var_t(E) ≤ 0.
- Differentiation under the integral is legitimate for t > 0, because E^k e^{−tE} is bounded on [0,∞).
- The Lean core is the Cauchy–Schwarz inequality (Σw)(ΣwE²) ≥ (ΣwE)² for finite atomic measures.

**1.2 (BEWIESEN).** lim_{t→∞} m_eff(t) = inf supp ρ_O =: e_O, for ρ_O ≠ 0.
- Proof: m_eff ≥ e_O always.
- For ε > 0 split the integral at e_O + ε. The mass above e_O + 2ε is suppressed relative to [e_O, e_O + ε) by a factor e^{−εt}.
- Hence limsup m_eff ≤ e_O + 2ε.

**1.3 (BEWIESEN).** Let 𝒪 be a family with span{ψ_O : O ∈ 𝒪} dense in Ω^⊥ (a cyclic family). Then
  Δ := inf σ(H|_{Ω^⊥}) = inf_{O∈𝒪} e_O,   where e_O := +∞ if ρ_O = 0.
- "≤": supp ρ_O ⊂ σ(H|_{Ω^⊥}).
- "≥": E_H([0, inf_O e_O)) annihilates every ψ_O and their span. By density it annihilates Ω^⊥.
- Note: supp ρ_{ψ+φ} ⊂ supp ρ_ψ ∪ supp ρ_φ, since E_H(B)ψ = E_H(B)φ = 0 implies E_H(B)(ψ+φ) = 0.

**1.4 (D66, BEWIESEN; Lean: `d66_perturbation`).** Finite-precision correlation data cannot certify a lower edge.
- For every ε > 0, T < ∞ and η > 0, the measure ρ' = ρ + ε δ_η satisfies sup_{t∈[0,T]} |C' − C| ≤ ε, while inf supp ρ' ≤ η.
- By 1.1, every finite-t effective mass is an **upper** bound for e_O.

---

## 2. The positive operator certificate (final certification target)

**Setting.** H ≥ 0 is self-adjoint with domain D(H). Inequalities between unbounded operators are meant as quadratic forms on the form domain Q(H) = D(H^{1/2}). H² is the form ⟨Hψ, Hψ⟩ on D(H).

**2.1 (BEWIESEN; Lean: `spec_point_iff`, `diag_form_iff`).** For m > 0:
  σ(H) ⊆ {0} ∪ [m, ∞)  ⇔  H² − mH ≥ 0 on D(H).
- By functional calculus, ⟨ψ, (H² − mH)ψ⟩ = ∫ (λ² − mλ) d⟨ψ, E_H ψ⟩.
- For λ ≥ 0, the integrand is ≥ 0 exactly when λ ∈ {0} ∪ [m, ∞).
- "⇐": if σ(H) met (0, m), choose ψ in the range of E_H((α, β)) with [α, β] ⊂ (0, m). Then the form is < 0.
- No vacuum uniqueness is needed here.

**2.2 (BEWIESEN; Lean: `diag_gap_form`).** Assume HΩ = 0 and ker H = ℂΩ (vacuum uniqueness). Then
  σ(H) ⊆ {0} ∪ [m, ∞)  ⇔  H ≥ m(I − P_Ω) as forms on Q(H).
- Uniqueness is **necessary** for "⇒". Counterexample: H = 0 on ℂ²; then 2.1 holds and 2.2 fails.
- "⇐" holds without uniqueness: H ≥ m on Ω^⊥ ∩ Q(H). Hence it is also a uniqueness certificate.

**2.3 Target.** H_YM ≥ m_*(I − P_Ω) with m_* > 0, for the continuum theory. Equivalently, by 2.2, the target is 2.1 together with vacuum uniqueness.

---

## 3. Thermal purity

**Setting.** H_L ≥ 0 with trace-class e^{−βH_L}, Z(β) = Tr e^{−βH_L}, P(β) = Z(2β)/Z(β)², and p_i = e^{−βE_i}/Z(β) with E_0 = 0 ≤ E_1 ≤ ….

**3.1 (BEWIESEN; Lean: `purity_le_max`, `gap_of_purity`).**
- P = Σ p_i² ≤ max p_i = p_0.
- p_1 ≤ 1 − p_0 ≤ 1 − P.
- e^{−βΔ} = p_1/p_0 ≤ (1 − P)/P.
- Hence, for P > ½: **Δ ≥ β⁻¹ log(P/(1 − P))**. The bound also certifies a unique ground state, because p_1 < p_0.

**3.2 Certificate (BEWIESEN; Lean: `purity_certificate`, `log_odds_mono`).**
- Assume Z(2β) ≥ A ≥ 0 and 0 < Z(β) ≤ B.
- Then P ≥ A/B², and the map P ↦ log(P/(1−P)) is monotone.
- So, whenever A/B² > ½: Δ ≥ β⁻¹ log(A/(B² − A)).

**3.3 Extensive obstruction (BEWIESEN; Lean: `product_purity_to_zero`).**
- For N independent two-level systems: P_N(β) = ((1 + e^{−2βm})/(1 + e^{−βm})²)^N → 0, while Δ_N = m.
- So global purity at **fixed** β is not a volume-uniform certificate. Section 4 avoids this obstruction by scaling β together with L.

---

## 4. Spacetime (purity) bootstrap: hypotheses, proof, d = 3

**Sources.**
- Grover, arXiv 2611.07400, §II–III. Read → ZITAT.
- Lu, arXiv 2611.11049. Header only → EXTERN.
- OpenAI, *The periodic spin-one Haldane gap* (2026-09-24). Not read → EXTERN.

**4.1 Hypothesis (TM).**
- There are D = d + 1 directions, i = 0 (Euclidean time) and i = 1…d (space).
- For every direction i and every admissible point x ∈ (2ℕ)^D there are numbers μ^{(i)}_a(x_{−i}) ≥ 0. They do **not** depend on x_i.
- They satisfy Z(x) = Σ_a μ^{(i)}_a(x_{−i})^{x_i}, with a convergent sum.

For lattice Yang–Mills with Wilson action on the torus x = (n, L_1, L_2, L_3):
- μ^{(i)} are the eigenvalues of the transfer matrix T_i ≥ 0 in direction i.
- T_i ≥ 0 is trace class, by reflection positivity across every lattice hyperplane (Osterwalder–Seiler 1978, Lüscher 1977; **EXTERN**, the same input as "RP/TM" in D7/D16).
- Z(x) = Tr_{𝓗_phys} T_0^{n} on the gauge-invariant space. This holds for every compact gauge group G.
- The spatial transfer operators act on slices that contain the Euclidean time direction. They are **not** the physical Hamiltonian. Only the time direction gives H = −a⁻¹ log T_0. The other directions enter only as identities between values of Z (4.2).

**4.2 Identities (BEWIESEN, direct computation).** Let D_i double coordinate i, and P_i(x) := Z(D_i x)/Z(x)².
- P_i(x) = Σ_a w_a², with w_a ∝ μ_a^{x_i}. Hence 0 < P_i ≤ 1.
- **The doubling step squares the distribution.** P_i(D_i x) is the purity of the normalised square w²/Σw².
- **Telescoping.** For any order σ of the D directions, log Z(D_{σ(D)}⋯D_{σ(1)}x) = 2^D log Z(x) + Σ_{k=1}^{D} 2^{D−k} log I_k. Here I_k := P_{σ(k)}(D_{σ(k−1)}⋯D_{σ(1)}x) are the **chain purities**.
- Consequently Q(x) := Z(2x)/Z(x)^{2^D} = Π_k I_k^{2^{D−k}} ≤ min_k I_k.

**4.3 Squaring lemma (BEWIESEN; Lean: `moment_square_ineq`).**
- If Σw = 1, w ≥ 0 and Σw² = 1 − u, then the normalised square has purity 1 − u' with u' ≤ u²/(2(1 − u)²).
- Proof: u = 2Σ_{a<b} w_a w_b, and 1 − Σw⁴/(Σw²)² = 2Σ_{a<b} w_a² w_b²/(Σw²)².
- The numerator bound 2Σ_{a<b} w_a²w_b² ≤ ½u² is the inequality 2(s₂² − s₄) ≤ (s₁² − s₂)². This is also the owner's second transfer-moment inequality.
- The owner's other two inequalities:
  - Z(2n) ≤ Z(n)²: Lean `sq_sum_le`.
  - Z(kp) ≤ Z(p)^k for integer k: Lean `pow_sum_le` in `CasimirSplit.lean`.
  - Both hold for nonnegative μ. The general real-exponent form Z(q) ≤ Z(p)^{q/p} is the ℓ^p-norm monotonicity ‖x‖_q ≤ ‖x‖_p. It is not needed.

**4.4 Doubling step in D = d + 1 directions (BEWIESEN by hand, own derivation, 2026-12-12; agrees with Grover §III.d).**

Let a := 2^D − 1 and u ≤ 1/(2a²). If all chain purities at x satisfy I_k(x) ≥ 1 − u, then all chain purities at 2x satisfy J_k := I_k(2x) ≥ 1 − a²u².

*Proof.*
1. J_k = P_{σ(k)}(z_k), where z_k has the coordinates σ(j<k) at ×4 and σ(j≥k) at ×2. By 4.2 it is the squared-distribution purity of the point y_k, which equals z_k with coordinate σ(k) reset to ×1.
2. By 4.3 it suffices to show K_k := P_{σ(k)}(y_k) ≥ 1 − au. Then u' ≤ a²u²/(2(1 − au)²) ≤ a²u², using au ≤ 1/(2a) ≤ 1/6.
3. Expand log Z(D_{σ(k)}y_k) and log Z(y_k) along chains from x, using 4.2. The exact result is
   K_k = M_k^{2^{k−1}} · Π_{j<k} (J_j / J''_j²)^{2^{k−1−j}}.
   Here:
   - M_k := P_{σ(k)}(r_k), with r_k = 2x except for coordinate σ(k) at ×1;
   - J''_j are purities at auxiliary points, each ≤ 1.
4. In the same way, M_k = Π_{m≥k} I_m^{2^{D−m}} · Π_{m>k} I'_m^{−2^{D+1−m}}, with auxiliary purities I'_m ≤ 1. So M_k ≥ Π_{m≥k} I_m^{2^{D−m}}.
5. Hence 1 − K_k ≤ (2^D − 2^{k−1})u + Σ_{j<k} 2^{k−1−j}(1 − J_j).
6. Induction on k:
   - If 1 − J_j ≤ u for all j < k, then 1 − K_k ≤ (2^D − 1)u = au.
   - Then 1 − J_k ≤ a²u² ≤ u, by step 2 and u ≤ 1/(2a²). ∎

**4.5 Iteration and readout (BEWIESEN; Lean: `squaring_iterate`, `gap_along_doubling`).**
- Start from u_0 ≤ 1/(2a²).
- The step gives u_{j+1} ≤ a²u_j², so a²u_j ≤ 2^{−2^j}.
- The time-direction chain purity (σ(D) = 0) is the thermal purity at the point (β_j, 2L_j, …). Section 3.1 gives
  Δ(2L_j) ≥ β_j⁻¹ log((1 − u_j)/u_j) ≥ log 2/β_0,   with β_j = 2^j β_0.
- **Single finite initialization:** Q(L_0, β_0) ≥ 1 − 1/(2a²), because Q ≤ min_k I_k.
- For d = 3: a = 15 and the threshold is 1 − 1/450.
- Lengths between doublings are covered by Grover App. A (ZITAT, not re-derived). The dyadic sequence suffices for the liminf in §8.

**4.6 Distinction (owner item 4).**
- *Temporal transfer moments* Z(β) = Σ e^{−βE} carry spectral meaning through 3.1.
- *Spatial ratios* P_i, i ≥ 1, are only bookkeeping identities from 4.1. They never enter the readout. Their only physical content is that the excited weights of the spatial transfer operators are small.
- No one-dimensional gluing identity is used. Every step is a Z-value identity from 4.1 in its own direction.

---

## 5. Unification with T200 / Satz 219 ("T210")

**5.1 Identity (BEWIESEN, definitional).** The YM-001 start excess with blocking factor M = 2 on the hypercubic 4D torus is

  Δ_2(b) := 16 log Z(b) − log Z(2b) = −log Q(b)   (D7, with D = 4).

So T200/Satz 219 and the bootstrap control **the same quantity**. The D7 chain purities p_i(·) are −log of the chain purities I_k of 4.2. Identity (I1_M) of D7 is the telescoping in 4.2.

**5.2 Recursions.**

| | T200 / Satz 219 (ledger, Lean `rect_doubling_4d`, `rect_iterate`) | Bootstrap 4.4 |
|---|---|---|
| variable | Δ_2 = −log Q (sum of chain defects) | chain-purity defects u = max_k (1 − I_k) |
| step | Δ_2(2b) ≤ 256 Δ_2(b)² | u' ≤ 225 u² |
| start | Δ_2(b_0) ≤ 1/512 (= 1.953·10⁻³) | Q ≥ 1 − 1/450 ⇔ Δ_2 ≤ ln(450/449) = 2.225·10⁻³ |
| solution | Δ_2(2^k b_0) ≤ 2^{−2^k}/256 | a²u_j ≤ 2^{−2^j} |
| readout | E_1 ≥ (ln 2)(1 − 2^{−k})/n_0 + … (D7) | Δ ≥ log 2/β_0 |

- Both are instances of one lemma: Kx_{j+1} ≤ (Kx_j)² with Kx_0 ≤ ½ (Lean `squaring_iterate`).
- Both rest on the same positive transfer-operator hypothesis 4.1 = RP/TM.
- Both use the same squaring mechanism: Σ r^{2n} ≤ (Σ r^n)², sharpened to 4.3.
- The ledger version (D7) extends the step to every factor M ≥ 2 (δ_M, K_M; f64 table EMPIRISCH, existence BEWIESEN).

**5.3 Physical relation.**
- The readout concerns T_0 = e^{−aH_{a,L}}. In lattice units, gap(−log T_0) ≥ log 2/n_0, where n_0 is the initial time extent.
- In physical units, along the dyadic sequence: gap(H_{a,L}) ≥ log 2/(a n_0) = log 2/L_0, if the initial box has physical side L_0 = a n_0. The ledger D16 states the all-L version with the more conservative constant ln 2/(M(M−1)L_0) = ln 2/(2L_0) for M = 2; §8 uses the D16 constant.

---

## 6. Audit of the existing YM-001 results against the open initialization

**Question:** does an existing result supply the initialization, the spatial gluing, or the operator certificate?

| Result (ledger) | Supplies | Does not supply |
|---|---|---|
| RP/TM, gauge-invariant projection (EXTERN, D7/D16) | hypothesis 4.1; Z = Tr T_0^n on 𝓗_phys | — |
| T200/Satz 219/220, D7 (BEWIESEN given RP/TM) | the whole recursion and readout (§5) | initialization |
| D16/D17 (BEWIESEN given H_start^it, E1-tok) | physical gap ln 2/(M(M−1)L_0); clustering; vacuum norm | initialization |
| D23 Casimir split (Lean) | E = X + C ≥ 0, so Y_{Mn} ≥ 1 | initialization |
| D30.2 zero-tolerant amplification (BEWIESEN) | H_start^it ⟸ OBL-AN ∧ OBL-UB | proof of OBL-AN, OBL-UB |
| D58 character contraction \|χ_d\|/d ≤ 1 − ½(1 − W²); \|∫R_d dν\| ≤ 1 − η/2 (BEWIESEN) | contraction of single holonomy averages, given a moment η | a bound on Z-ratios of whole tori. η must itself be uniform in (a, L), which is OBL-IR (D58.5/D59.1). It does not supply the initialization. |
| Commutator/Casimir identities, Ozawa SOS (D54), ∧²-certificate (D53) | algebraic identities | local certificates only; group-blind or perturbative (D53/D54) |
| Strong-coupling gap results (cluster expansion; T004: \|β\| ≤ 7.8·10⁻⁵) | Q → 1 as β_g → 0 (Q = 1 at β_g = 0) | the intermediate or weak-coupling β_g required by §8 |
| Multiscale / Gaussian-complement estimates (T084, T087) | two-scale and doubling recursions (Lean) | a nonperturbative small Δ_2 |
| Counterexamples: gap ≠ trace (D51.4), U(1) Coulomb, product purity (3.3), D66 | they delimit what can certify | — |

**Verdict.** No existing result supplies the initialization. The recursion, readout and operator certificate are complete given RP/TM.

---

## 7. Physical spectral theories

Their mathematical content is exactly as follows.
- **Källén–Lehmann / spectral representation:** §1.
- **Wigner thresholds and edge singularities:** they describe ρ_O near e_O, given that e_O exists. They are channel-wise; by 1.3 a gap needs the infimum over a cyclic family.
- **Positive operator decomposition:** §2.1. The H² − ΔH ⪰ 0 certificate of the frustration-free literature is exactly 2.1.
- **Stieltjes/Hankel (BEWIESEN; Lean: `hankel_necessity`).**
  - If supp ρ ⊂ [m, ∞), then N − mM ⪰ 0 with M_ij = s_{i+j} and N_ij = s_{i+j+1}.
  - Proof: c^T(N − mM)c = ∫ (E − m)(Σ_i c_i E^i)² dρ ≥ 0.
  - Finite truncations are **necessary conditions only**. By 1.4 / D61, finitely many moments never certify a lower edge.
- **Intrinsic vacuum correlations (ETH):** these are the anticommutator part of the Wightman function, carrying the same ρ (D64). A gap implies exponential spacelike clustering (D17, Fredenhagen; EXTERN).
- **NASA, CERN and ETH data:** physical consistency only (D64/D65). None is an axiom of this proof.

---

## 8. Volume and continuum uniformity — the residual obligation

**8.1 Construction.**
- The lattice: the Wilson action on the 4D hypercubic torus of side l = p·N in lattice units, spacing a_N = 1/N.
- The coupling follows the asymptotic-freedom trajectory β_g = C.beta(N, p) of the public Lean specification (ledger D17/D18).
- The Hamiltonian: H_{a,L} := −a⁻¹ log T_0 on 𝓗_phys (gauge-invariant), vacuum-normalised so that E_0 = 0.
- Boundary conditions are periodic, so there are no boundary terms. The flux sectors are inside 𝓗_phys and are covered by the readout, because it bounds all of σ(H) \ {0}.

**8.2 Conditional theorem (BEWIESEN given RP/TM EXTERN; chain §4–§5 = D7 + D16).**

Assume:

> **(H_start^it)** There are L_0 > 0 (physical) and p_0 such that for every p ≥ p_0 there is N_0(p) with
>   Δ_2(⌈L_0/a_N⌉) ≤ δ_2   at β_g = C.beta(N, p), for all N ≥ N_0(p).
>
> Here Δ_2(n) = 16 log Z(n⁴) − log Z((2n)⁴), and δ_2 = 1/512 (Lean chain `rect_iterate`; D7 allows up to 2.020·10⁻³).
>
> ~~or ln(450/449) (Grover threshold)~~ (Refuter C4c): ln(450/449) = 2.225·10⁻³ > δ_2 = 2.020·10⁻³, so the D7/D16 constants do not hold there. The Grover-threshold route needs, in addition, the 4D between-doubling readout (Grover App. A3; 2D in the source, not yet re-derived in 4D): OFFEN.

Then, for all these (N, p):
- H_{a,L} ≥ m_*(I − P_Ω), with m_* = ln 2/(2(L_0 + a_0)) in physical units (D16 with M = 2; L_0(a) = a⌈L_0/a⌉ ≤ L_0 + a_0 for a ≤ a_0 — Refuter C4b correction), uniformly in a ≤ a_0 and L;
- vacuum uniqueness holds.

Hence liminf_{a→0, L→∞} Δ_phys(a, L) ≥ ln 2/(2L_0) > 0 in the iterated limit order of `Converges` (D17).

**8.3 The precise residual implication.**
- **(H_start^it) itself is OFFEN.** It is the only unproven step between RP/TM and the lattice-uniform operator certificate.
- *Content:* the excited weights of the four transfer operators in a hypercube of fixed physical side L_0 are small, uniformly in the mesh a, along the asymptotic-freedom trajectory.
- *Why it is the whole difficulty:*
  - It is a finite-volume statement at the confinement scale (L_0 Λ ≫ 1). It is uniform in a, so it requires nonperturbative control of the continuum limit in a box of size about several/Λ.
  - At strong coupling it holds trivially (Q → 1). At weak coupling with L_0 Λ ≪ 1 it fails, because small boxes have light states (the "(A)/(B) crossover").
  - U(1) check: for U(1) the statement is false (Coulomb phase), so any proof must use the non-abelian structure.
- *Ledger sufficient routes (all OFFEN):*
  - H_start^it ⟸ OBL-AN ∧ OBL-UB (D30.2);
  - with the corrected centre projection: H_start^it ⟸ H_start^{(00)} ∧ OBL-FLUX-E ∧ OBL-FLUX-M (D30.3; the converse is Vermutung).
- *A finite computation cannot replace it.* By §4 a certified value of Q at **one** lattice gives a volume-uniform gap at **that** β_g (part (A), D67). Uniformity in a needs the statement along the whole trajectory, which is part (B), OBL-IR.

**8.4 Remaining items for the Clay statement, beyond the gap. All are conditional or OFFEN, as recorded in the ledger:**
- existence of the continuum limit and the OS axioms: EXTERN source `jointExistence` and the public Lean spec; (E1-tok) BEWIESEN in D22; O1 discharged given H_start^it ∧ (E1-tok) (D17);
- nontriviality;
- arbitrary compact simple G: RP/TM and §4–§5 are group-independent (D7). H_start^it must hold per group; OBL-AN is restricted to SU(2), SU(3) (D30.2).

---

## 9. Reconciliation of the five obligations (ledger state, 2026-12-12)

| Obligation | Role in this architecture | Status |
|---|---|---|
| H_start^it | the single residual implication (8.2/8.3) | **OFFEN** |
| OBL-AN | sufficient route to H_start^it (with OBL-UB) | OFFEN |
| OBL-UB | sufficient route to H_start^it (with OBL-AN) | OFFEN |
| OBL-FLUX-E | needed to transfer from Z^{(00)} to periodic Z | OFFEN (necessary, BEDINGT D23.3) |
| OBL-FLUX-M | as above, magnetic | OFFEN |

- Nothing is reclassified.
- D66 is incorporated as 1.4.
- New since D67: H_start^it is identified as exactly the bootstrap initialization Q ≥ 1 − 1/(2a²), with Δ_2 = −log Q, imposed uniformly along the trajectory.

**Formal verification (new, `formal/YM001/SpectralCertificate.lean`, no sorry):**
`spec_point_iff`, `diag_form_iff`, `diag_gap_form`, `purity_le_max`, `gap_of_purity`, `purity_certificate`, `log_odds_mono`, `product_purity_to_zero`, `sq_sum_le`, `moment_square_ineq`, `squaring_iterate`, `gap_along_doubling`, `hankel_necessity`, `variance_nonneg`, `d66_perturbation`.

**Not formalized:**
- the D-direction chain bookkeeping of 4.4 (proved by hand; the 4D arithmetic core is `rect_doubling_4d`);
- the operator-level functional calculus of 2.1/2.2 (only diagonal cores are formalized);
- RP/TM (EXTERN).

No new numerical computation was required. Rust: none run.


## 10. Certified four-dimensional partition-function bootstrap (D69, 2026-12-12)

**10.1 Transfer representation (EXTERN Lüscher 1977, OS 1978; structure checked).**
- Z_{n⁴} = Tr(T^n P_G) with T ≥ 0 trace class on L²(SU(2)^{links of a time slice}), P_G the Gauss projector.
- By hypercubic symmetry the same holds in each of the 4 directions.
- Electric flux sectors are included: centre transformations are global symmetries and are not projected out.
- So the hypothesis of §4 (Hermitian, positive transfer operator in every direction) holds on every periodic n⁴ torus.

**10.2 Partition-function bound (BEWIESEN by hand; Hoeffding/McDiarmid = EXTERN standard).**
- log Z_{n⁴}(β) = log E_Haar exp(β Σ_p ½Tr U_p).
- Lower bound: E_Haar ½Tr U_p = 0 and Jensen give log Z ≥ 0.
- Upper bound: one link enters 6 plaquettes, each with |½Tr U| ≤ 1, so it has bounded difference c = 12. With 4n⁴ links, McDiarmid's lemma gives log Z ≤ β² Σc²/8 = 72n⁴β².
- Hence D_4 := 16 log Z_{n⁴} − log Z_{(2n)⁴} ≤ 1152 n⁴β². In Lean this is `d4_hoeffding`, with the bound taken as a hypothesis.

**10.3 Certified intervals (Rust exact u128).**
- Source: `solver/ym_d4_strong_cert/main.rs`, sha256 714600e3740a5152…; output: `results/ym_d4_strong_cert.txt`.
- Each β_max = p/10⁹ is the largest integer p with 1152·den·n⁴p² ≤ 10¹⁸ (asserted in code).

| n | β_max, Grover threshold 1/450 | β_max, Lean chain 1/512 | gap ≥ ln2/n (lattice) |
|---|---|---|---|
| 4 | 8.6805·10⁻⁵ | 8.1380·10⁻⁵ | 0.1733 |
| 8 | 2.1701·10⁻⁵ | 2.0345·10⁻⁵ | 0.0866 |
| 20 | 3.472·10⁻⁶ | 3.255·10⁻⁶ | 0.0347 |
| 32 | 1.356·10⁻⁶ | 1.271·10⁻⁶ | 0.0217 |

- Reference point n = 4, β = 1/12000:
  - D_4 ≤ 0.002048 ≤ 1/450 ≤ ln(450/449). Lean: `ref_point_grover`, `log_threshold`.
  - **But 0.002048 > 1/512**, so the point is outside the Lean chain start. Lean: `ref_point_not_lean_start`.
  - It is also above D7's δ_2 = 2.020·10⁻³. It therefore needs the Grover route of §8.2, which is OFFEN in 4D.
- Status: BEWIESEN, for (A) only, at these couplings: a volume-uniform gap at fixed deep strong coupling.
- No limit statement, because β_max ∝ n⁻² → 0 along n → ∞.

**10.4 Thermodynamic integration (identity, BEWIESEN).**
- d/db log Z_{n⁴} = 6n⁴u_n(b), with u_n the mean plaquette.
- Hence D_4(β) = 96n⁴ ∫_0^β (u_n − u_{2n}) db, using D_4(0) = 0.
- A certificate along this route needs |∫(u_n − u_{2n})| ≤ ln(450/449)/(96n⁴), which is 1.4·10⁻¹⁰ at n = 20.

**10.5 Deficit at continuum couplings (quantitative; the residual inequality).**
- The inequality required is (H_start^it):
  D_4(n(a), β(a)) ≤ 1/512 along n(a)·a → L_0 with β(a) → ∞ (asymptotic freedom).
- At SU(2), β ≈ 2.4 and n ≈ 20 (L_0 ≈ 1–2 fm), the available bounds compare to the target ~2·10⁻³ as follows:

| available bound | value | factor over target |
|---|---|---|
| Hoeffding | 1152·20⁴·2.4² ≈ 1.06·10⁹ | ~5·10¹¹ |
| Jensen/Jarzynski E_A W (§11) | ≈ 2·10⁶ | ~10⁹ |

- The true D_4 is small only by exact cancellation of extensive terms, ~e^{−m L_0} physically.
- No currently available bound sees this cancellation uniformly in a.
- **Deficit:** a factor ~10⁹–10¹² in the start inequality; equivalently, control of u_n − u_{2n} to ~10⁻¹⁰ relative precision, uniformly along the trajectory.

## 11. Rényi-2 / Jarzynski reformulation (D69)

**11.1 Identities (all BEWIESEN, exact).**
- S_2 := −log P_τ = 2 log Z(β) − log Z(2β).
- D_4 = 8S₂⁽¹⁾ + 4S₂⁽²⁾ + 2S₂⁽³⁾ + S₂⁽⁴⁾. This is (I1_2) of D7.
- S_2(T) = (2/T) ∫_{T/2}^T S(t) dt, hence S(T/2) ≤ S_2 ≤ S(T), because S is monotone in T.

**11.2 Jarzynski.**
- Setup: A is 16 disjoint n⁴ tori; B is one (2n)⁴ torus. Both have the same links and plaquettes. W := S_B − S_A.
- Exact: D_4 = −log E_A e^{−W}.
- Bounds: E_B W ≤ D_4 ≤ E_A W. The upper bound is Lean `jarzynski_upper`.
- Interpolation: D_4 = ∫_0^1 E_λ W dλ, with d/dλ E_λ W = −Var_λ W ≤ 0. So N-point Riemann sums bound D_4 with width (E_0W − E_1W)/N.

**11.3 Evaluation (BEWIESEN by hand).**
- W differs only on the 192n³ plaquettes that cross the block cuts (4 directions × 2 cuts per direction × 3 plaquette planes × (2n)³ sites = 192n³).
- Under A, a cross-cut plaquette is an open path, so by the gauge argument its expectation is 0.
- Hence E_A W = 192n³ β u_n, and similarly E_B W = −192n³ β u_{2n}.
- Both Jensen bounds therefore scale with the area n³ (≈ 2·10⁶ at n = 20, β = 2.4), while the target is ~2·10⁻³.
- The Riemann route would need N ~ 10⁹ certified intervals of relative precision ~10⁻¹⁰.
- **Conclusion:** the reformulation is exact but brings no information gain for the uniform start; the cancellation problem is unchanged.
- Thermodynamic datasets (Borsányi 2012, Caselle et al.) are statistical estimates, EXTERN, not certificates.
- Holographic arguments (Hawking–Page, Witten 1998) are not proof inputs.

## 12. Refuter record (2026-12-12, scientific-method:refuter on §1–§9)
- C1 (general-D doubling step, §4.4): confirmed, 0.88. Step 5 needs Bernoulli plus the Weierstrass product inequality Π(1−a_i)^{c_i} ≥ 1 − Σc_i a_i; this is stated here as an addition.
- C2 (§5.1): confirmed, 0.93.
- C3 (§2): confirmed, 0.92.
- C5 (§3.1): confirmed, 0.95.
- C4 (§8): prototype, 0.60. Corrections (a), (b) and (c) are applied above (Outcome, m_*, threshold).

## 13. Cross-disciplinary prior art for the start inequality (D70, 2026-12-12)

The question is reduced to its core. Required: uniform control of the free-energy difference D_4(n, β) = 96n⁴∫_0^β(u_n − u_{2n})db, which is an interface/finite-size free energy, as the discretization is refined at fixed physical size. Needed: a plaquette difference averaged over b of ≤ 6·10⁻¹¹ (Grover threshold) or ≤ 5.3·10⁻¹¹ (Lean-chain threshold 1/512), at n = 20, β ≈ 2.4.

**13.1 Positivity bootstrap (primary sources read: ZITAT).**
- Kazakov–Zheng, arXiv 2404.16925v3:
  - SU(2), D = 2, 3, 4; Makeenko–Migdal loop equations plus Hermitian and reflection positivity plus SDP (MOSEK); L_max ≤ 24.
  - Width about 0.1 % "in the physically relevant range of couplings".
  - In 4D at Λ = 3 there are only 3 pairs of bounds, with "slight lack of numerical precision in the lower bounds".
  - Explicitly: "our analysis remains confined to a local region of the infinite lattice"; "the convergence … is non-conclusive".
- Guo–Li–Yang–Zhu, arXiv 2502.14421v2:
  - SU(3) extension on the infinite lattice Γ^d = aℤ^d.
  - MOSEK precision 10⁻⁵ (floating point; no verified dual certificate).
  - 4D: upper bound accurate for λ < 1, lower bound good for λ > 2.
- **Rigour status:** the bounds are numerical SDP optima without rounding-error control, so they are EMPIRISCH, not certificates. Converting them into certificates requires a rational dual certificate with exact PSD verification. This is a known technique (cf. Goluskin's rigorous SDP bounds, cited by KZ as [52]); it has not been applied to this problem.

**13.2 No-go for the plaquette difference (BEWIESEN, own derivation; elementary).**

*Proposition.* Let S_Λ be the feasible set of a loop-equation/positivity bootstrap whose loops all have length ℓ ≤ L_max. Let n > L_max.
1. The Schwinger–Dyson equations are local: each one involves link derivatives, the adjacent plaquettes, and splittings at self-intersections. No loop of length ≤ L_max wraps the torus. Hermitian and reflection positivity hold on the torus (OS 1978). Hence the expectation vectors of T_n⁴, T_(2n)⁴ and ℤ⁴ all lie in the same set S_Λ.
2. The joint feasible set for (u_n, u_{2n}) is the product S_Λ × S_Λ: no identity couples two different volumes.

*Proof of 2.* Every constraint involves only one measure. ∎

*Consequence.* With [lo_Λ, hi_Λ] the bootstrap interval:
- sup_{joint} (u_n − u_{2n}) = hi_Λ − lo_Λ, so a joint optimization brings **no** gain over separate bounds;
- the certifiable bound is D_4 ≤ 96n⁴β(hi_Λ − lo_Λ).

*Deficit.*
- Available width ≈ 10⁻³ · u ≈ 6·10⁻⁴, against the required 6·10⁻¹¹: a factor of about 10⁷.
- Moreover, any n-independent truncation requires width → 0 like n⁻⁴. So L_max must grow with n (≥ n, so that winding/Polyakov loops enter); that is, the SDP must grow along the whole trajectory.

**13.3 Torus bootstrap with winding loops.**
- Search (alphaXiv, 2023–2026, keywords: positivity bootstrap, Polyakov loop, finite volume, torus): **no prior art found**.
- This is the only bootstrap variant that can "see" u_n − u_{2n}. It is OFFEN and unexplored.

**13.4 Statistical mechanics: control uniform in the cutoff (ZITAT, arXiv 2006.15933v2, Chandra–Gunaratnam–Weber).**
- Result: a surface-order large deviation for low-temperature φ⁴₃, with the UV cutoff removed.
- Method: free-energy bounds −log Z that are uniform in the cutoff and extensive (Boué–Dupuis / Barashkov–Gubinelli), chessboard estimates (RP), and Peierls contours e^{−C_P√β|B|}.
- Structural transfer to YM-001:
  - chessboard plus RP corresponds to our purity bootstrap (same mechanism);
  - the extensive bounds uniform in the cutoff correspond to Bałaban's UV stability (OBL-UB).
- The **small parameter** that makes contours cost e^{−C√β} per block is a parameter of the model (well depth β → ∞), not of the trajectory.
- Pure YM has no such parameter at the confinement scale (dimensional transmutation). The transfer therefore yields exactly the existing reduction (A) + OBL-UB, not H_start^it.
- U(1) check: the method needs coexisting phases or a deep well; it is neutral with respect to the gap, so it passes the check trivially.

**13.5 Step scaling (Dalla Brida–Ramos 2019; SU(2) 2014).** Numerical continuum extrapolations (EMPIRISCH/EXTERN); no uniform bounds. Not a proof input (as the owner already noted).

**13.6 Small-box side: Misumi, arXiv 2612.00849v1 (read, ZITAT; mathematics AI-assisted per the author's disclosure, not independently verified → EXTERN).**

*Setting.* SU(2) Wilson theory on ℝ²×T²_N with one unit of magnetic 't Hooft flux.

*Results.*
- Thm 1: an RP vacuum with clustering; the rate μ* is independent of base volume and of small g₀.
- Thm 2: lim_{g₀→0} a·m_gap = ω₀ = 2 arcsinh sin(π/2N).

*Range of validity.* **Fixed N**, g₀ → 0. The author states explicitly (§III C) that the continuum at fixed L requires N → ∞ and "a separate extension uniform in N" (a Bałaban-type RG, conjectured).

*Mechanism worth porting.* The twist removes all adjoint zero modes. This gives a kinematical gap ~π/L in the small box, exactly where periodic boxes have light states (§8.3, the (A)/(B) crossover).

*Reading for YM-001.*
- This is a candidate for a **twisted start box**: the purity bootstrap on tori with 't Hooft flux instead of periodic tori.
- Required, both OFFEN, no prior art:
  - (i) the purity bootstrap §4 for twisted tori: RP and TM per direction, with the twist in one plane;
  - (ii) uniformity in N (the same open point as H_start^it, now at small L Λ).
- U(1) check: the twist argument also holds for U(1) with flux (the KK gap is kinematic). So it cannot carry the large-volume gap on its own; it can only carry the start.

**13.7 Status.** H_start^it remains OFFEN. The positivity bootstrap is the closest instrument, but:
- (i) it is floating-point, not certified;
- (ii) it is provably blind to finite-size differences for n > L_max (§13.2);
- (iii) its deficit is about 10⁷ even before point (ii).

The remaining difference is a bootstrap with winding loops and L_max ≳ 2n, certified dually and uniform along the trajectory. No prior art exists for it.

## 14. Final continuum-uniform certificate — result: precise obstruction (D74, 2026-12-12)

**Verdict.** The consolidated certificate for all five obligations **cannot be issued**. There is no certified start inequality on any continuum trajectory. Every downstream link — recursion, readout, gap, vacuum uniqueness — is BEWIESEN in Lean only *conditional* on that start inequality. Theorem A is not claimed. All five obligations remain OFFEN.

### 14.1 The exact unproved inequality

Let a·n(a) → ℓ* with β(a) on the asymptotic-freedom trajectory. Write φ(L) = −log Z(L⁴)/L⁴, so that D₄(n,β) = 16·log Z(n⁴) − log Z((2n)⁴) = (2n)⁴[φ(2n) − φ(n)].

> **(S)** sup_{a ≤ a₀} D₄(n(a), β(a)) ≤ 1/512, equivalently φ(2n) − φ(n) ≤ 1/(8192 n⁴) (= 7.63·10⁻¹⁰ at n = 20). The two-sided |·| form is sufficient, not equivalent, because D₄ ≥ 0 is not established.

Two facts about (S):

- (S) suffices for both chains. In the Lean chain it feeds `rect_iterate` with T200 Δ' ≤ 256Δ². In the Grover chain it gives the start u = 1 − Q₄ ≤ 1/450, by `lean_start_implies_grover_start` in D4Bootstrap.lean.
- The weaker Grover form D₄ ≤ ln(450/449) is not enough on its own. It additionally needs the 4D between-doubling readout (Grover App. A3), which is OFFEN.

### 14.2 Certified region and certified deficit

**Certified region (BEDINGT on the McDiarmid/Hoeffding bound: hand proof in §10.2, McDiarmid EXTERN standard, Lean `d4_hoeffding` takes it as a hypothesis; arithmetic exact via u128 and Lean).**

- D₄ ≤ 1152 n⁴β².
- (S) is certified on the sufficient region β ≤ 1/(768 n²) (SU(2) normalisation), because 512·1152 = 768².
- The Grover start is certified on the sufficient region β ≤ 1/(720 n²), because 450·1152 = 720².

**Deficit on the trajectory.** The ratio β(a)/β_max(n(a)) = 768 n(a)² β(a) → ∞ as a → 0. At the representative point n = 20, β = 2.4:

- the ratio is 7.37·10⁵;
- the certified bound exceeds 1/512 by a factor of 5.44·10¹¹.

**The deficit is a property of the bound, not of (S).** At n = 20, β = 2.4 the available bound D₄ ≤ 1152n⁴β² = 1 061 683 200 exceeds 1/512 by the exact factor 543 581 798 400. This shows only that the Hoeffding bound is useless on the continuum trajectory. It does not refute (S): the true doubling defect may be far smaller. Status of (S): OFFEN, not WIDERLEGT. The divergence of the bound is structural. Any bound with no cancellation of the extensive bulk term scales like n⁴, while (S) needs φ(2n) − φ(n) = O(n⁻⁴).

### 14.3 The missing hypothesis

**H_miss** is a cutoff-uniform finite-size estimate for the SU(N) free-energy density on L⁴ tori:

> |φ_β(L) − φ_β(∞)| ≤ C·L⁻⁴·e^{−μL}, with C·(e^{−μn} + 2⁻⁴e^{−2μn}) ≤ 1/8192,
> uniformly along (n(a), β(a)), with μ·n(a) bounded below.

On the trajectory μn → mℓ* stays finite, so the condition is effectively a largeness condition mℓ* ≳ ln(8192·C), not an asymptotic one; C absorbs the polynomial prefactor ~(μL)^{(d+1)/2}, which is admissible only because μn stays bounded. Every known proof of exponential finite-size corrections assumes a gap or clustering. Watanabe 1803.06558 was read this turn (ZITAT): its assumption (ii) is a "non-zero excitation gap and the uniqueness of the ground state", and its twist is a U(1) twist, not a centre twist. Using it here would be circular, so it is excluded.

Each route to H_miss fails at a named point:

| Route | Failure |
|---|---|
| Positivity bootstrap (D70) | Blind for n > L_max (no-go BEWIESEN) |
| Hoeffding / Jarzynski (D69) | No bulk cancellation (deficit in §14.2) |
| Tensor network (PTEP 2024, unread, EXTERN) | Finite numerics at ~10⁻¹⁰ relative error per lattice; no limit statement |
| Strong-coupling cluster expansion (D38) | Holds only on D_KP; β(a) leaves D_KP |

### 14.4 The twist routes (Grover §IV / §V.3, read from the original)

Grover §IV.A removes the twist by summing over spatial twists at a fixed symmetry sector, which gives a Hermitian transfer in every direction. For YM, summing over all 't Hooft twists at e = 0 is exactly Z^{(00)} = 2⁻⁶Σ_{k,m} Z(k,m) (SU(2); equals 2⁻³Σ_m Z(e=0,m); for SU(N) the prefactor is N⁻⁶), the D30.3 route. Grover's mechanism therefore reproduces the ledger route and does not shorten it. The open requirements are:

- **(i) Reflection positivity of the twist-summed theory in all four directions.** Plausible via an SO(3)/ℤ_N plaquette representation; not verified here (OFFEN).
- **(ii) Ordering in each electric sector: E₀(e,0) ≤ E₀(e,m) for all e and m.**
  - RP (Kanazawa) gives only Z_tw ≤ Z_per, which implies the ordering for the total spectrum, not for each sector.
  - Grover's App. B proof (sign flip of off-diagonal entries of a fixed stoquastic two-site matrix, plus the |ψ| argument) is not known to transfer. In the link basis a YM centre twist reweights a positive kernel by exp(β Re tr(zU_p)) rather than flipping signs. In the character basis it does act as a sign flip (χ_r(z)/d_r = (−1)^{2j} for SU(2)), but the gauge-invariant transfer matrix in the spin-network basis is not known to be stoquastic (recoupling signs). So no basis is known in which the |ψ| comparison applies.
  - Status: OFFEN.
- **(iii) The e ≠ 0 sectors**, which Z^{(00)} omits. This is OBL-FLUX-E.
- **(iv) Z^{(00)} versus Z_per.** This is OBL-FLUX-M, i.e. Σ_k(1 − Z[k]/Z[0]) ≤ 2.604·10⁻⁴ (D47.7). The single-twist form is F_v ≤ 1.4·10⁻⁴ (D73).
- **(v) The start (S) for Z^{(00)}**, which carries the same bulk-cancellation deficit as §14.2.

Grover §V.3: in the fermion case 0 < Z_P/Z_A ≤ 1. The YM analogue Z(k)/Z(0) ≤ 1 already holds by RP (D73). It does not bound the deficit 1 − Z(k)/Z(0) from above, and an upper bound on that deficit is exactly what (iv) requires.

### 14.5 H_start^it: the two recursions, without identifying their variables

There are two defect variables: Δ (T200 / Satz 219, Lean `rect_iterate`) and u = 1 − Q (Grover). The relation between them is BEWIESEN in Lean, file D4Bootstrap.lean, with axioms limited to propext, Classical.choice and Quot.sound:

- `u_le_delta`: u = 1 − e^{−Δ} ≤ Δ.
- `lean_start_implies_grover_start`: Δ ≤ 1/512 implies u ≤ 1/450.
- `grover_start_not_lean_start`: the converse fails (Δ = 1/460).
- `t200_to_u`: Δ' ≤ 256Δ² implies u' ≤ 256Δ².

The identification u = 1 − Q₄ with Q₄ = e^{−D₄} = Z_{(2n)⁴}/Z_{n⁴}¹⁶ is definitional and not formalised; Lean proves only the real inequalities. Grover's u' ≤ 225u² is a separate statement about Grover's purity variable. Neither recursion is substituted into the other.

Downstream of the start, the following are BEDINGT on (S) together with the directional transfer representation: the excited-trace bound, vacuum uniqueness and the absence of omitted sectors. The periodic route itself needs (S); the Z^{(00)} route needs §14.4 (i)–(v).

### 14.6 Gap constant, continuum, other groups

- **Gap constant.** If (S) holds, the readout gives m_* = ln2/(2(L₀ + a₀)) (D16, refuter correction C4b), with liminf ln2/(2L₀). The owner's value ln2/ℓ* from Grover Eq. 14 holds for the dyadic readout only, and only under Grover's hypotheses; for YM it is BEDINGT on (S) and the A3 readout.
- **H_{a,L} − E₀ ≥ m_*(I − P_Ω), uniformly in the regulator:** BEDINGT on (S).
- **H_YM ≥ m_*(I − P_Ω) in the continuum:** additionally needs jointExistence (EXTERN) and nontriviality (OFFEN).
- **All compact simple groups:** each group needs its own (S); none is certified.

### 14.7 Status of the five obligations

| Obligation | Status | Certified part | Missing |
|---|---|---|---|
| H_start^it | OFFEN | β ≤ 1/(768 n²); start/recursion relation (Lean) | (S) on the trajectory = H_miss |
| OBL-UB | OFFEN | Hoeffding 0 ≤ log Z ≤ 72n⁴β² | Upper bound with bulk cancellation on a complex domain, uniform in a |
| OBL-AN | OFFEN | D₄ = 96n⁴∫(u_n − u_{2n}) (identity) | Analytic control of u_n − u_{2n} at ~10⁻¹⁰, uniform in a |
| OBL-FLUX-E | OFFEN | Fourier formula (identity); Z_tw ≤ Z_per (RP) | e ≠ 0 sectors beyond D_KP |
| OBL-FLUX-M | OFFEN | RP sign; reduction to Σ(1 − Z[k]/Z[0]) ≤ 2.604e-4 | Upper bound on the vortex free-energy deficit, uniform in a; §14.4 (ii) |

**Reproduce.**
- Lean: `cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean /root/fruits/research/YM-001/formal/YM001/D4Bootstrap.lean` (exit 0, 2026-12-12).
- Rust: `rustc -O solver/ym_d4_strong_cert/main.rs` → results/ym_d4_strong_cert.txt (asserts pass).

**Refuter (2026-12-12, scientific-method:refuter):** §14 confirmed as an obstruction report, confidence 0.85. Corrections C1a, C1b, C2, C3 and C4 have been applied; there is no overclaim of Theorem A.

## 15. Reduced main chain (owner, 2026-12-12; D77) — supersedes the five-obligation architecture for the main proof

### 15.1 Chain

**(P) Transfer positivity.** For the Wilson action on a periodic hypercubic lattice, each lattice direction has a positive, self-adjoint transfer operator T_μ on the gauge-invariant Hilbert space of the transverse 3-torus. Hence Z(L₁,…,L₄) = Tr T_μ^{L_μ} with spectrum λ ≥ 0.
- Sources: Lüscher 1977; Osterwalder–Seiler 1978.
- Status: EXTERN (classical; not re-read here). By hypercubic symmetry, (P) holds in all four directions.

**(A) Start condition, condition A.** Q(n,β) := Z((2n)⁴,β)/Z(n⁴,β)¹⁶ ≥ 449/450 = 1 − 1/(2a²), with a = 2⁴ − 1 = 15, at n = n(a), β = β(a), a·n(a) = ℓ*.
- Status: OFFEN.

**(G) Lattice gap, uniform in volume and spacing.** (P) ∧ (A) ⇒ the gap of H_{a,ℓ} = −a⁻¹ log T on every spatial ℓ³ torus with ℓ ≥ n(a) satisfies
H_{a,ℓ} − E₀ ≥ (ln2/ℓ*)(I − P_Ω),
with a unique vacuum, for every integer ℓ ≥ n(a). Unlike Grover, odd ℓ are also allowed, because (P) gives λ ≥ 0. The bound covers the whole periodic gauge-invariant trace, including all electric-flux (centre) sectors. Magnetic twist sectors are not part of Z_periodic. For a sequence a_j, (G) needs (A) for all large j, e.g. via limsup_j D₄(n_j, β_j) < ln(450/449) with strict inequality.
- Source: Grover 2611.07400, Eq. (14) and App. A1–A3, read in the original (ZITAT). The paper states the A3 readout explicitly only for d = 2.
- The d = 3 readout was checked by hand on 2026-12-12 (calculation below in this section). Status: BEDINGT on (P) (hand proof, no Lean). Refuter check on 2026-12-12: confirmed, 0.88.
- The iteration u_{j+1} ≤ a²u_j² is consolidation §4.4 (refuter 0.88).

The d = 3 readout calculation:

- Notation: in the readout, β_j := 2^j·n denotes the number of time slices (Grover's β), and the Wilson coupling β(a) is held fixed. P_G denotes the Gibbs purity, not the transfer operator T_μ.
- Choose j with L_j ≤ ℓ ≤ 2L_j.
- (P) together with Σx^q ≤ (Σx^p)^{q/p}, applied in each of the 3 spatial directions, gives
  - Z(ℓ³, β_j) ≤ Z(L_j³, β_j)^{(ℓ/L_j)³};
  - Z(ℓ³, 2β_j) ≥ Z((2L_j)³, 2β_j)^{(ℓ/2L_j)³}.
- Hence the Gibbs purity satisfies P_G(ℓ, β_j) ≥ Q(L_j, β_j)^{(ℓ/2L_j)³} ≥ (1 − u_j)^a ≥ 1 − a·u_j.
- The Gibbs-weight argument then gives
  Δ_ℓ ≥ β_j⁻¹ log((1 − a·u_j)/(a·u_j)) ≥ β_j⁻¹ · 2^j ln2 = ln2/β₀.
  This uses a·u_j/(1 − a·u_j) ≤ a²·u_j ≤ 2^{−2^j}, which follows from a²·u₀ ≤ 1/2 and a²·u_{j+1} ≤ (a²·u_j)², with u_j ≤ 1/(2a²) preserved at each step. The first inequality holds because a·u_j ≤ 1 − 1/a.
- In lattice units β₀ = n(a), so physically Δ ≥ ln2/(a·n(a)) = ln2/ℓ*.

Correction to §14.6: for this route the constant is ln2/ℓ*, as the owner stated. ln2/(2(L₀ + a₀)) remains the constant of the older D16 readout. The Grover start 449/450 suffices; 1/512 is not needed.

**(B) Continuum, condition B.** All of the following are OFFEN:
- existence of the limit of the lattice Schwinger functions along the same trajectory (β(a), a);
- the OS axioms, including restoration of full Euclidean invariance;
- non-triviality;
- G arbitrary compact simple.

**(T) Transfer to the continuum.** The lattice spectral inequality ⟨θF, T^t(1 − P)F⟩ ≤ e^{−m*·t}⟨θF, (1 − P)F⟩ (t physical time, m* = ln2/ℓ*) carries over to the limit if the Schwinger functions converge. This gives H_YM ≥ (ln2/ℓ*)(I − P_Ω).
- Status: BEDINGT on (B); a standard OS argument.

### 15.2 Effect on the five obligations

| Obligation | Status in the main chain |
|---|---|
| OBL-FLUX-E | Not needed: (G) covers the full trace |
| OBL-FLUX-M | Not needed: periodic Z, no twist removal |
| OBL-AN, OBL-UB | Not needed as separate steps; they were only means for certifying (A) |
| H_start^it | Identical to (A) in Grover form |

None of the five obligations is proven as a result. They are simply dropped as necessary steps.

### 15.3 Quantitative status of (A)

- **Certified region** (BEDINGT on McDiarmid/Hoeffding; exact u128 arithmetic): β ≤ 1/(720 n²), SU(2) normalisation.
- **Deficit at n = 20, β = 2.4:** the bound 1152 n⁴β² exceeds ln(450/449) by a factor of about 4.8·10¹¹, and β exceeds β_max = 3.47·10⁻⁶ by a factor of about 6.9·10⁵.
- **What (A) needs:** cancellation of the extensive bulk free energy, i.e. φ(2n) − φ(n) ≤ ln(450/449)/(16 n⁴) along the trajectory. No method with a limit statement exists for this (§14.3).

## 16. Admission criterion for proof approaches (owner, 2026-12-12; D79)

The criterion is derived from the Duncan–Schweinhart finding (D75). A new approach is admitted only if it does all five of the following:

1. It names the property that separates the target from its gapless control and carries its bound. For 4D pure gauge theory this property must be non-abelian, because 4D U(1) is gapless. This is target-specific: the 2D Schwinger model is abelian and gapped (D81).
2. It explains why the same argument would not also prove a gap for the gapless Maxwell system (4D U(1), weak coupling).
3. It passes the negative controls of the discrete gauge models (4D Z_q above β_sd), whenever its hypotheses also apply to those models.
4. It does not presuppose a gap or clustering.
5. It holds uniformly in the continuum limit.

A group-blind approach is admissible only if additional hypotheses provably exclude the relevant gapless control systems.

**Open point within the current chain.** For ℓ(a) = a·n(a) → ℓ* > 0 the required bound is

sup_{0<a<a₀} 16ℓ(a)⁴ [p_a^phys(ℓ(a)) − p_a^phys(2ℓ(a))] ≤ 1/512,

or the weaker bound ln(450/449), which suffices for the §15 main chain. It is the central open point of *this* chain. That it is the only possible route to the YM problem as a whole is not established.
