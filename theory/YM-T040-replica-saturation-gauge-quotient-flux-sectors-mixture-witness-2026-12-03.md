# YM-T040 — Replica defect saturation (gauge artefact), gauge-quotiented block weights, mixture witness, electric-flux sectors

Date: 2026-12-03. Labels: BEWIESEN, BEDINGT, WIDERLEGT, OFFEN, ZITAT, EXTERN BEHAUPTET. No numerics used.
Source: two owner derivations (2026-12-03: "gauge-quotiented energetic blow-up" and "adversarial collective zero-mode
attack"), re-derived by Claude; adversarial referee: see §6.
Direction control (protocol/DIRECTION-CONTROL.md): §1–§2 serve node B1 of OBL-BRIDGE; §3–§4 serve N1 and F1.

Setting: periodic 4D lattice, SU(2), v(U) = 1 − ½Re tr U, w(U_p) = e^{−βv(U_p)} (up to a constant), two independent
replicas U⁰, U¹ ~ μ_β. T035 §1: W_p(b) = w(U_p^{(b)})·w(U_p^{(1−b)}), δ_p = log W_p(0) − min_b log W_p(b),
P(p ∈ 𝒟 | fields) = 1 − e^{−δ_p}.

## 1. Microscopic replica defects saturate (BEWIESEN)

**Lemma 1.1 (mixed plaquette is Haar).** Swap exactly one link e ∈ ∂p, and let M be the mixed plaquette (e taken
from U¹, the other links from U⁰). Then M is Haar distributed, even conditionally on U⁰ and on the gauge-invariant
σ-field of U¹.
- Proof: gauge-transform U¹ at an endpoint x of e by an independent Haar g. The joint law is unchanged and the
  gauge invariants of U¹ are unchanged. The other p-link at x comes from U⁰, so M based at x becomes g·X, which is
  Haar given (U⁰, U¹). ∎
- Caveats (referee):
  - This is the single plaquette M. The complementary plaquette M′ (e taken from U⁰) moves under the same g, so
    (M, M′) is not proved to be jointly Haar.
  - The conditioning must not include invariants that mix U⁰ and U¹.

**Lemma 1.2.** Under Haar, P(v(U) ≤ ε) ≤ Cε^{3/2}, since the density of θ is (2/π)sin²θ and v = 1 − cos θ.

**Lemma 1.3 (volume-uniform plaquette energy).** E_β v(U_p) ≤ C log β/β for β ≥ β₀, uniformly in the volume.
- Normalise Z = ∫e^{−βΣv_p} ≤ 1.
- By convexity, E_s v is decreasing in s. Integrating over [β/2, β] gives E_β v ≤ 2(−log Z)/(β|P|).
- Restricting to links within β^{−1/2} of 1 gives −log Z ≤ |E|((3/2)log β + C) + C|P|.
- Translation invariance suffices, since each orientation class is 1/6 of the plaquettes. Anisotropic tori are
  included.

**Thm 1.4.** P(p ∉ 𝒟) ≤ C(log β/β)^{3/5}.
- δ_p ≥ β[v(M) + v(M′) − v(U⁰_p) − v(U¹_p)] ≥ β[v(M) − v⁰ − v¹].
- The bad events are:
  - v(M) ≤ 2ε, with probability ≤ Cε^{3/2} by 1.1 and 1.2;
  - v⁰ + v¹ ≥ ε, with probability ≤ C log β/(βε) by Markov and 1.3.
- Otherwise e^{−δ_p} ≤ e^{−βε}. Choose ε = (log β/β)^{2/5}. ∎

This proves the T035 heuristic "microscopic defects percolate" at the level of marginals.

**Interpretation (owner, accepted).** Saturation is a consequence of the independent gauge redundancy of the two
replicas, not a mass mechanism.

**Correction (referee).** Marginals tending to 1 do not by themselves imply P(A ↔ B) → 1 uniformly in distance.
"The T035 covariance bound becomes trivial" needs a Peierls bound P(every plaquette of a separating set S is
inactive) ≤ η^{|S|}. Candidate tools are chessboard estimates for the v⁰, v¹ part and joint Haar from independent g's
at distinct vertices for the mixed part. This is **OFFEN**.

## 2. Gauge quotient before replica switching (OBL-POSBLOCK, partial)

**Prop 2.1 (BEWIESEN, conditional implication).** Take a deterministic, fixed interface that separates block
interiors. Integrating out the interiors gives W_eff(U_∂) = W_∂(U_∂)·Π_B W_B(U_∂B), with
W_B = ∫W_B(U_int, U_∂B)dU_int > 0.
- Suppose a joint bound P(B₁, …, B_k all active) ≤ Cρ^k holds along self-avoiding paths of *-adjacent blocks, with:
  - ρ uniform in the boundary data;
  - activity not depending on the interface links (or with those links absorbed into the bound);
  - Dρ < 1, where D is the number of *-neighbours (80 in 4D).
- Then P(A ↔ B) ≤ C′(Dρ)^{dist(A,B)}.
- Random interfaces would need a stopping-set argument.
- By Thm 1.4, ρ → 1 for single-plaquette defects, so the hypothesis can only hold for renormalised blocks.

**What is open (OFFEN).**
- A gauge-compatible XOR.
- Swapping a gauge-variant variable between independent replicas reproduces the mechanism of 1.1. A general
  statement ("every gauge-variant swap saturates") is **not proved**.
- A relative gauge fixing of the two replicas is needed:
  - Landau-type relative gauges have Gribov copies.
  - Maximal-tree or axial gauges have no Gribov copies, but they are nonlocal, keep torus/Polyakov holonomies, and
    link fluctuations accumulate along the tree, so mixed plaquettes are not small even at weak coupling.
- G4 (negative control): the mechanism must fail for compact U(1) in the Coulomb phase.

## 3. Mixture witness (BEWIESEN)

μ_n = ½N(0, I_n) + ½N(0, 2I_n), F = (1/n)ΣX_i².
- Var F = ¼ + 5/n: ¼ between the two components, (2 + 8)/(2n) within them.
- 𝓔(F) = ½E|∇F|² = 3/n.
- 𝓔/Var = 12/(n + 20) → 0.

Local moments, linear correlations and one-site conditional variances all stay bounded. This is an instance of the
T033 mixture criterion (T33-P3): a collective "phase label" variable that local controls cannot see.

## 4. Gauge instance: 't Hooft electric-flux sectors (BEWIESEN structure; YM energies EXTERN BEHAUPTET)

**Structure (BEWIESEN, referee-sharpened).**
- The periodic Euclidean measure equals Tr(T^{L_t} P_Gauss). The temporal links project only onto periodic gauge
  invariance.
- Centre-twisted transformations are symmetries, not constraints. So all sectors e ∈ ℤ₂³ are summed, and selecting
  e = 0 needs the centre projector (a sum over temporal twists).
- The kernel is positive, so by Perron–Frobenius the ground state is positive and therefore lies in e = 0.
- Local gauge-invariant observables commute with the twists. So with L_t → ∞ first, clustering of local observables
  sees only the e = 0 gap.
- On the isotropic torus (L_t = L) the sector weights e^{−LΔE(e)} stay O(1) when ΔE ~ 1/L. The result is exactly the
  mixture term of §3 (differences of sector means), plus the gaps inside each sector.

**Abelian control (BEWIESEN).** Compact U(1) in the Coulomb phase: E(e) = g²e²/(2L) → 0.

**For Yang–Mills.** E(e) ≳ σL (confinement) is **EXTERN BEHAUPTET**, unproved.

**Consequence for OBL-BRIDGE (node F1).** "Uniform in L on the full periodic Hilbert space" needs E(e) − E(0) ≥ m.
Otherwise OBL-BRIDGE must be stated in the e = 0 sector, or with L_t → ∞ taken first.

## 5. Status

| item | label |
|---|---|
| mixed plaquette Haar (single swap, conditional) | BEWIESEN |
| E_β v ≤ C log β/β, volume-uniform | BEWIESEN |
| P(p ∉ 𝒟) ≤ C(log β/β)^{3/5} | BEWIESEN |
| microscopic saturation makes T035 connectivity bound trivial (Peierls level) | OFFEN |
| every gauge-variant replica swap saturates | OFFEN |
| block factorisation W_eff > 0; Dρ < 1 ⇒ exponential connectivity decay | BEWIESEN (conditional) |
| gauge-compatible XOR with joint bound Dρ < 1, constants uniform in a | OFFEN |
| mixture witness 12/(n + 20) | BEWIESEN |
| flux sectors in the periodic measure; ground state in e = 0; U(1) E(e) → 0 | BEWIESEN |
| YM flux energy E(e) ≥ m uniformly in L ≥ L₀ | OFFEN (EXTERN BEHAUPTET: σL) |

## 6. Verification

Claude re-derived §1–§4. The adversarial referee (2026-12-03) checked C1–C8.
- Nothing was refuted.
- Fixes, all incorporated above:
  - the (M, M′) caveat;
  - translation invariance suffices;
  - path-level saturation needs a Peierls bound;
  - Gribov copies apply only to Landau-type relative gauges;
  - deterministic interfaces and *-adjacency (D = 80);
  - the sharpened flux-sector statement.
