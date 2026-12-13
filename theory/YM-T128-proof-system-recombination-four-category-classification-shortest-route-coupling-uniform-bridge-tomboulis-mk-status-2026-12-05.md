# YM-T128 — T001–T127 as one proof system: classification, shortest route, the single open implication

Date: 2026-12-05. Labels: BEWIESEN, WIDERLEGT, BEDINGT, OFFEN, ZITAT, EXTERN.

Sources read for this note:
- `formal/OBLIGATIONS.md` (dependency tree);
- T080, T084–T088, T125–T127;
- Tomboulis arXiv:0707.2179 v1: verbatim up to §3.1, the rest only as a summary;
- Ito–Seiler arXiv:0711.4930: full text (sub-agent read, 2026-12-05).

## 1. Four categories

The owner asked to keep these strictly apart.

**(D) Disproven mathematical statements (WIDERLEGT).**
- (H3) of T079 (T080 §1).
- χ ≥ ‖X‖² on the continuous configuration space (T070).
- Ambient pointwise BE at weak coupling (T067 §4).
- "Diameter ⇒ magnetic energy" (T051).
- Branching as a mass source (T125 §2).
- KN as a stand-alone continuum mass (T126 §2).

Each of these is a false *statement*. None of them refutes a *direction*.

**(F) Failed proof techniques (obstructions, not falsity of the goal).**
- Lossy Feshbach recursion (T082 Thm 2).
- Commutator mixing alone (T089).
- Lattice-scale BE (T013 §3).
- IR-BE at a fixed physical scale (T104).
- Continuity in the bare Wilson coupling as a G-uniform route (T127).
- Pure MK decimation bounds (§3 below).

**(H) Unverified hypotheses (OFFEN or BEDINGT).**
- The T126 (M) crossover.
- Bałaban H_traj (EXTERN; the proof is unpublished in part).
- Tomboulis inequality (3.5) of Ito–Seiler.
- Complete analyticity at weak coupling for the gauge Gibbs measure.

**(U) Unexplored consequences of established mathematics.** See §2.2.

## 2. Shortest valid route

**2.1 The chain (all links BEWIESEN except the two marked).**

    gap  ⇐  two_scale (Lean)  ⇐  { hUV [⇐ U1–U3 ⇐ Bałaban, EXTERN],  hIR [OPEN] }
    hIR  ⟺  gap  (T088 §1: separation, not reduction)

So the route is two_scale + Bałaban + hIR. hIR is not a reduction of the problem; it is equivalent to it at scale ℓ_UV.

**2.2 What the other ingredients can contribute to hIR. Exact status:**

- **Exact duality (T125).**
  - Contributes: the U(1) flux is conserved and the nonabelian one is not. That is a necessary condition for the gap.
  - Does not contribute: an estimate.
  - (U): its only quantitative output is a grading. No inequality follows from it without dynamics. BEWIESEN as a statement
    about its scope.
- **Electric Casimir spectrum (T080, T126).**
  - Contributes: a volume-uniform gap where g_eff⁴ > 18160.
  - (U): the bound applies verbatim to any block Hamiltonian whose electric part dominates with ratio > 18160^{1/2}. It
    needs no Wilson form, only the KS structure electric + bounded magnetic. This is an unexplored *consequence*: T080
    applies to effective theories, not only to bare ones (T127 §2c).
- **Renormalisation (T084–T088, Bałaban).**
  - Contributes: control while g_eff is small.
  - Hard limit: H_traj needs g_eff ≤ g_B ≪ 1.
- **Spectral reconstruction (T084, T110).**
  - Contributes: transport of a gap between scales, without loss of the vacuum factor.

**2.3 The single open implication, stated precisely (the overlap problem).**

Let g_B be the largest effective coupling at which an RG step is controlled, and g_S = 18160^{1/4} ≈ 11.6 the smallest at
which T080 controls the block theory.

- The flow g_eff(ℓ) must cross [g_B, g_S].
- None of the tools in 2.2 controls a block Hamiltonian with g_eff inside that interval.
- **hIR is therefore equivalent (BEWIESEN, by T088 §1 together with the scope statements above) to a bound that is
  uniform in coupling over [g_B, g_S].** No mechanism enters this formulation (owner, 2026-12-05).

## 3. The only literature attempt at a coupling-uniform bridge: Tomboulis (status)

**ZITAT, read as stated above.**
- Tomboulis brackets Z between MK-decimated upper and lower bounds. Lower bound by RP: (2.13). MK exponent ζ = b^{d−2} = 4
  for d = 4 (2.30). He interpolates in (α, t) and uses the Z₂ vortex free energy Z⁻/Z (2.7–2.9).
- Ito–Seiler (§3): the existence of t* with α(t*) = α⁺(t*) reduces to A(α) > A⁺(α) (3.5), where
  A = (log F₀(1)|Λ^{(1)}|)^{-1}∂_α log Z₁. Their words: "this is not proved in the paper".
- Ito 1985 (quoted as Thm 2.1 in Ito–Seiler): for D ≤ 4 and G = SU(N) or U(N), the MK flow gives c_j(n) → 0. So the MK
  flow is Maxwell-blind: it confines U(1) in 4D, which is false.

**Consequences (BEWIESEN, by logic).**
- (i) The MK bracket, without an additional input, cannot imply a gap. It would equally imply one for U(1), contradicting
  Guth / Fröhlich–Spencer (G4).
- (ii) So any closure of Tomboulis' gap must place nonabelian content in (3.5), which is exactly Ito–Seiler's point.
- (iii) The route is centre-based (Z₂ twist). It cannot cover G₂ (T077) and is not G-uniform.
- No reply or revision is listed on arXiv (checked 2026-12-05).
- Status: technique (F) for the Clay statement. (3.5) is (H): OFFEN, and must fail for U(1).

## 4. Result

**BEWIESEN, as a statement about the proof system.**
- Within T001–T127 and the cited literature, the shortest valid route to the gap has exactly one open link.
- That link is a coupling-uniform bound over the crossover interval [g_B, g_S] for block Hamiltonians. It must:
  - depend on f^{abc} ≠ 0 (T082 A);
  - annihilate the exact IR vacuum (T083);
  - be centre-free (G₂).
- Every other link is either proved or EXTERN (Bałaban).

**Not obtained.** That bound, and hence the Clay theorem. Continuum existence (OS axioms, infinite volume, all G) depends
on the same Bałaban input plus the same IR bound.
