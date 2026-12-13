# YM-001 — Phase A: abstraction (2026-12-12)

Owner strategy A–F (RESEARCH-LOG D76). This file states the problem without the vocabulary of the current proof architecture. The five obligations of consolidation §9/§14 are **not** assumed necessary.

## A.1 The problem, label-free

There is a family of probability measures on fields over ever finer grids. Each measure is built only from local, symmetric, positive weights, and the family carries one tuning parameter: the grid spacing a, with the coupling β(a) slaved to it. Required:

1. **Existence of a limit.** Correlations of local symmetric observables converge as a → 0, and the limit is non-trivial (not a free field).
2. **Scale.** In the limit, all connected correlations decay at least like e^{−m·distance} with m > 0, although the construction contains no length scale. The scale must arise from the tuning itself (dimensional transmutation).
3. **Reconstruction.** Via positivity (reflection positivity), (1)+(2) yield a Hilbert space with Hamiltonian H ≥ m(I − P_Ω).

Status: no existing proof is assumed.

## A.2 Structural features every solution must use (necessary conditions, not a route)

| Feature | Why necessary | Counter-model that a route must FAIL on |
|---|---|---|
| Non-abelian (curved) symmetry group | 4D U(1) has a massless photon | 4D compact U(1), weak coupling (Coulomb phase) |
| Four dimensions, marginal coupling | In d < 4 the coupling is super-renormalisable; in d = 4 it only runs logarithmically | — (dimension consistency) |
| Asymptotic freedom (weak at short distances) | Must be used in the UV; must not be needed in the IR | — |
| No local order parameter (gauge symmetry) | Elitzur: no spontaneous breaking of a local symmetry | 4D Z_q gauge theory for β > β_sd: proven topological transition (D75) |
| Continuous group | Finite groups freeze at weak coupling | 4D Z_q, Z₂ |

## A.3 Benchmark set (controls for every candidate mechanism, Phase F)

- **Positive controls.** Mass generation is proven, or at least constructed; verify in Phase C.
  - 2D Gross–Neveu at large but finite N, with UV regulator (Kopper–Magnen–Rivasseau 1995; asymptotically free; constructive): EXTERN.
  - 3D compact U(1) (gap via monopole plasma): EXTERN.
  - AKLT chain (gap proven): EXTERN.
  - Strong-coupling lattice YM (cluster expansion; Osterwalder–Seiler): ZITAT in ledger.
- **Negative controls.** These are gapless, so a route must fail on them.
  - 4D U(1) at weak coupling.
  - 2D XY at low temperature (Fröhlich–Spencer, BKT).
  - 4D Z_q above β_sd.
  - Free fields.
- **Open analogues** (the meta-question at full strength, unsolved; Vermutung):
  - 2D O(N ≥ 3) sigma model (asymptotically free; rigorous mass gap open);
  - spin-1 Heisenberg chain (Haldane gap).

  **Consequence (gate):** a route that never uses 4D-YM-specific structure must also solve these open analogues. This is not a refutation, but it is a strong over-claim warning sign, and must be checked in every Phase-F report.

## A.4 Meta-questions (owner, 2026-12-12) with formal core

| # | Meta-question | Formal core without YM labels |
|---|---|---|
| Q1 | Why does a smallest positive excitation exist? | Spectral gap of a positive transfer operator; certification of the gap from finite sub-systems |
| Q2 | When does a system lose its dependence on boundary conditions? | Uniqueness/mixing of Gibbs measures; exponential decay of boundary influence; interface/twist free energies |
| Q3 | Which processes suppress all deviations from equilibrium? | Contraction, Poincaré/log-Sobolev inequalities, curvature criteria, coupling |
| Q4 | How can the totality of unknown states be bounded quantitatively? | Entropy/counting bounds, dual certificates, computer-assisted proofs with error control |
| Q5 | Which properties survive arbitrary refinement? | Renormalisation group, fixed points, universality; uniform bounds under refinement |
| Q6 | When do local interactions erase global topological differences? | Defect condensation; topological sectors; twist free energies |
| Q7 | How does an absolute scale arise in a scale-free system? | Dimensional transmutation in marginally coupled systems (Kondo, BCS, asymptotically free models) |

## A.5 Phase-B order (breadth, by phenomenon, not by YM terms)

- **B1 (Q1, Q3):** gap certification from finite subsystems; curvature/contraction criteria. Fields: quantum many-body, Markov chains, functional inequalities.
- **B2 (Q7):** rigorous scale generation in marginal systems. Fields: condensed matter, impurity models, superconductivity, 2D field theories, turbulence/cosmology.
- **B3 (Q2, Q6):** boundary-condition independence and topology erasure. Fields: interfaces, helicity modulus, Casimir effect, vortex condensation in superconductors/superfluids, metrology.
- **B4 (Q5):** uniformity under refinement. Fields: rigorous RG, numerical analysis, step scaling, turbulence numerics.
- **B5 (Q4):** certified bounds on unknowns. Fields: computer-assisted proofs (RG fixed points, chaos), control theory (Lyapunov/SOS), information theory, metrology.

Every finding carries a status label. Every mechanism is checked against A.2 and A.3 before Phase E.
