# YM-T090 — S3a: block-influence finite-size criterion; S3b: what the Wilson measure gives and where it fails

Date: 2026-12-04. Formal file: `formal/YM001/FiniteSize.lean`. It compiles with standard axioms only. T079–T089 and the earlier Lean
files are unchanged.

## 1. S3a: criterion (BEWIESEN, with one classical external theorem)

**Notation.**
- Blocks i of the Euclidean lattice, of time extent τ₀.
- μ is the Wilson measure in finite volume with arbitrary boundary conditions.
- c_ij = sup TV(μ_i(·|x), μ_i(·|y)), taken over x, y that differ only on block j.

**Chain.**
1. `influence_pow` (formal). If C ≥ 0 and every row sum is ≤ κ, then ‖Cⁿ‖_∞ ≤ κⁿ.
2. `influence_pow_range`, `influence_tail` (formal). With nearest-neighbour block range, (Cⁿ)_ij = 0 for n < dist(i,j). The total
   influence at distance ≥ d satisfies Σ_n Σ_{dist ≥ d}(Cⁿ)_ij ≤ κ^d/(1−κ), uniformly in the volume.
3. **EXTERN (classical; not formalised): the Dobrushin/Föllmer comparison theorem**, block version Rebeschini–van Handel,
   arXiv:1308.4117 (not re-read in this session). For bounded local f, g:

       |Cov(f,g)| ≤ ¼ Σ_{ij} δ_i(f) D_ij δ_j(g),   D = Σ_n Cⁿ,

   where δ_i is the oscillation in block i.
4. **Transfer step.**
   - Let ψ be a real, bounded, local, gauge-invariant time-slice observable.
   - Reflection positivity gives ‖T^{n}ψ‖² = ⟨ψ, T^{2n}ψ⟩ = Cov(ψ_0, ψ_{2n}).
   - The block distance between the two time slices is ≥ 2n·a/τ₀. With (2) and (3) this gives ‖Tⁿψ‖ ≤ K_ψ κ^{n a/τ₀}.
5. `eigen_le_of_decay` (formal). Let T be symmetric with T v = λv, and ψ a test vector with ⟨v,ψ⟩ ≠ 0 whose iterates decay at rate
   κ. Then |λ| ≤ κ.
   - Local gauge-invariant ψ are dense in the physical L², and replacing ψ by ψ − ⟨ψ⟩ does not change ⟨v,ψ⟩ for v ⊥ Ω. So every
     eigenvector v ⊥ Ω meets some ψ.
   - In finite volume T is Hilbert–Schmidt (bounded kernel on a compact group), so its spectrum below the top consists of
     eigenvalues.
6. `mass_ge_of_eigen` (formal). **m_phys ≥ −log κ / τ₀**, uniformly in the volume.

Classification:
- The hypothesis (block Dobrushin condition) is **strictly stronger** than a gap: it is a uniqueness/mixing condition with worst-case
  boundary conditions. It is not an equivalent restatement (G2/G8 passed).
- Maxwell: for U(1) at weak coupling the condition must fail, and it does, by §2(b). At strong coupling U(1) is gapped and the
  condition holds. Consistent.

## 2. S3b: the block estimate for the actual Wilson measure

**(a) Strong bare coupling (BEWIESEN; lattice scale only, not continuum).** Take single links as blocks.
- With densities ∝ e^{h} and e^{h′}, TV ≤ 1 − e^{−osc(h−h′)} ≤ osc(h−h′).
  - Proof: p′/p ≥ e^{−osc} after normalisation.
- A neighbouring link shares exactly one plaquette with e. So osc ≤ β·osc(x_p − x_p′) ≤ 4β, i.e. c_ij ≤ 4β.
- In 4D each link has 6·3 = 18 such neighbours, so κ ≤ 72β.
- Hence **m ≥ −log(72β)/a for β_W < 1/72**, i.e. g² > 288. This is the Osterwalder–Seiler regime. It certifies that the criterion is
  not vacuous; it is not the continuum statement.

**(b) Raw-link block influence at weak coupling (WIDERLEGT, BEWIESEN via the Laplace principle on a compact finite-dimensional
integral).**
- Let s be an interface site between blocks i and j, and y = g·x on the j-links at s with g = −1 (central, a pure gauge change of the
  boundary).
- Take an open i-path from s to another interface site s″ that closes through fixed boundary links. Its holonomy U_path is invariant
  under interior gauge transformations.
- As β → ∞, μ_i(·|x) concentrates on the minimiser set.
  - For flat x this set consists of the flat fillings, where U_path = P₀ is fixed by the boundary path.
  - Under y the boundary path picks up the factor −1, so U_path = −P₀ there.
- The limits are disjoint, so c_ij → 1. Each block has ≥ 2 such neighbours, so the row sums tend to a value ≥ 2. The same holds for
  U(1), since −1 ∈ U(1).

**(c) Weighted block metrics do not repair this (BEWIESEN, `weight_obstruction`).**
- For a symmetric pair with c_ij c_ji ≥ c², every weight w gives max(c_ij w, c_ji/w) ≥ c.
- Since c → 1, no weighting brings both rows below 1.

**(d) Gauge-invariant comparison is necessary.**
- (b) shows the boundary sup must be taken modulo gauge. The comparison has to be on the σ-algebra of block-i functions invariant
  under the gauge transformations of block i, interface sites included, with boundary data identified mod gauge.
- **Stokes (T087 Thm 2.1):** arbitrary physical boundary data can force curvature ≥ |1 − hol(γ)|/A into the block. Under the
  sup over boundaries this may again drive c^{inv}_ij → 1 at weak effective coupling.
  - A proof requires the minimiser sets for boundary data with different face holonomies to be separated by an internal invariant.
  - This was not established: the forced flux may sit on straddling plaquettes. OFFEN.

## 3. The exact remaining nonabelian block estimate

**(B-inv).** There must be a physical scale ℓ and κ < 1 such that, for the effective gauge measure at scale ℓ (blocks of side ℓ,
time extent τ₀ = ℓ), uniformly in a and volume,

    sup_i Σ_j c^{inv}_ij(ℓ) ≤ κ,

where c^{inv} is the TV on gauge-invariant block σ-algebras, with arbitrary boundary data mod gauge.

Status of (B-inv):
- At ℓ = a and strong bare coupling, (B-inv) holds by §2(a).
- At weak effective coupling the raw version fails (§2(b)). The invariant version is threatened by Stokes (§2(d)).
- (B-inv) can therefore only hold at a scale where the effective coupling is strong. Proving that such a scale exists with a
  controlled effective measure is the crossover (T082 Obstruction B).
- It must use f^{abc} ≠ 0 (T082 Obstruction A): for U(1), (B-inv) has to fail at every scale in the Coulomb phase.
- Status: **OFFEN**. This is the concrete nonabelian estimate that closes S3b, and with it, via §1, the IR gap.

## 4. Status

| part | status |
|---|---|
| ‖Cⁿ‖_∞ ≤ κⁿ, finite range, tail κ^d/(1−κ) | BEWIESEN (Lean) |
| eigenvalue bound from decay, m ≥ −log κ/τ₀ | BEWIESEN (Lean) |
| Dobrushin/RvH covariance comparison | EXTERN (classical) |
| S3a criterion | BEWIESEN modulo EXTERN classical theorem |
| strong bare coupling: m ≥ −log(72β)/a | BEWIESEN (lattice scale) |
| raw-link block Dobrushin at weak coupling | WIDERLEGT |
| weighted metrics | WIDERLEGT (Lean `weight_obstruction`) |
| gauge-invariant (B-inv) at a fixed physical scale | OFFEN (principal) |
