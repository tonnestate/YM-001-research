# Entry point for external collaborators (ChatGPT and other agents)

This repository is the shared research state of **YM-001**: Yang–Mills existence and mass gap, studied
through a reduced SU(2) quantum chain model. **Target status: OFFEN.** Nothing here claims a solution of
the 4D Clay problem.

## How to read it, in this order

1. `knowledge-graph/GRAPH.md` — every result with its status, dependencies and source file. It starts with
   the open obligations.
2. `knowledge-graph/graph.json` — the same as machine-readable nodes and `depends_on` edges.
3. `theory/YM-T0NN-*.md` — the proofs (T001–T208, RECON-001); since 2026-12-12 the work is logged as D-entries in `protocol/RESEARCH-LOG.md`.
4. `protocol/RESEARCH-LOG.md` — a dated one-line log per step.
5. `REGISTER.md` and `proofbook.jsonl` — the obligation register and the hash-chained proof book.

## Labels (strict)

| label | meaning |
|---|---|
| BEWIESEN | proved |
| BEDINGT | proved under a stated hypothesis |
| WIDERLEGT | refuted |
| OFFEN | open |
| ZITAT / CITED | literature |
| NUMERISCH | finite computation, never a proof |
| EXTERN BEHAUPTET | external claim, not checked |

## Current state (2026-12-13, consolidated through D259) — read this first

Target status: **OFFEN**. Theorem A (mass gap) is **not** claimed. Relative closures are conditional, never proofs of A.
Status words in the registry: BEWIESEN = PROVED, BEDINGT = CONDITIONALLY PROVED (named assumptions), WIDERLEGT = REFUTED,
OFFEN = OPEN, UEBERHOLT = superseded intermediate state (kept for history), EMPIRISCH = Rust computation (never a proof).

Relative closures (all BEDINGT, assumptions in `ledger/registry.json`):
- **R2** (D148-R2 → D154): closed relative to EXTERN manuscript lemmas. FROZEN.
- **R1-b**: FROZEN.
- **R1-a** (D251-R1A): closed relative to manuscript lemmas 11.12–11.14 (steps 4/6/7/8 modified per D250/D251), 12.3, 13.4–13.6. Refuter prototype 0.72.
- **R-C, R-M** (D251-RC, D251-RM): closed relative to 11.13/Step 4/Step 7/§13 Step 2 and 13.4/13.5(c)/13.11/11.14(i). r_join = h_loc·B is an admissible choice (BEWIESEN).
- **Cutoff-uniform UV bound** (D248-UV): B_UV ≤ 32c⁴(16/e)⁸Γ⁻⁴e^{−Γ/2}/(1−e^{−Γ(√3−1)/2}), c = 20(2B₀+3), L_p = cΓ, uniform in N. BEDINGT on (P) [proved D249], the h_loc reading (h_loc = 12), (S), (C′), D216, D_m ≥ 3^m, reading (a), G1, Astra (EXTERN), manuscript lemmas (EXTERN). Refuter prototype 0.65. FROZEN (factor 32).
- Exact locality reconstruction line: D219–D220 (equivariant coordinate continuation, partition of unity K_N = 1), D222–D224, Astra source (SRC-ASTRA-2026-12-13, D240–D243).

Open (R3 = the infrared core): limsup D₄ < ln(450/449), D₄ = 16 log Z_L − log Z_{2L}.
- D252-R3 (R3-0 identity BEDINGT, spectral two-sided bound BEWIESEN, flux condition R3-F necessary), D253 O-ext / **O-cross** (no controlled block step in the O(1) coupling window), D255 (R3-X)/(W0), D256-RES, D257 (H-hol), D258 corridor h > h*, D259 W2 (origin of a 4D logarithm; bilinear scores) and G1–G6.
- Owner 2026-12-13: D256–D259 are **not** excluded; only failed individual constructions are documented (`protocol/R3-EXCLUSIONS.md`).

Lean: all 47 files in `formal/YM001/` re-verified 2026-12-13 (Lean 4.35.0 + Mathlib): exit 0, no `sorry`, axioms ⊆ {propext, Classical.choice, Quot.sound}. They certify finite/abstract statements only.
Missing historical log entries: D221, D229, D230, D234 (never recorded; not reconstructed).

## Current state of the chain model (2026-12-03, through T078)

Proved:
- T018: uniform extension energy d_n <= 10.4309; OBL-C2, OBL-SB, OBL-K4; B <= 26.59; local coercivity;
  all moments.
- T020: every non-trivial Z2^n sign-flip sector has a gap >= 1.92e-4; full gap <=> even-sector gap.
- T021: virial sum rule (the mixture-score claim of T021 Sec.3 is corrected in T021 Sec.5).
- T022: even Gaussian Poincare (s/2); covariance tails E exp(s^3/4) < inf; no uniform covariance bound;
  weighted tensorisation OBL-TENS-w => uniform chain gap.
- T023: OBL-SCORE closed (score = conditional expectation of Gaussian scores, chi_s <= 3); dilation test
  vectors are not counter-witnesses.

Refuted:
- radial reduction ([H, L_i^2] != 0);
- "local properties imply a gap" (Gaussian mixture);
- "the score detects the mixture's scale mode".

- T024: conditional OU / data-augmentation operator M(t); OBL-MIX => uniform chain gap.

Refuted (T024): OBL-TENS-w (weighted tensorisation), via a single-site tail observable.

Open (current focus):
- **OBL-MIX** — uniform contraction of M(t) on the even sector; needs drift/Lyapunov, not local gaps;
  its t = inf version is path-form OBL-ANG;
- **OBL-SCALE** — Var(sum|X_i|^2) = O(n); necessary for the gap; T025 reduces it to
  **OBL-SCALE-loc** (spatial correlation decay of time-window-local path observables); T026 proves the
  temporal localisation (Green contraction, KL, mutual information) and reduces it to **OBL-SPACE**;
  T027 derives the infinite-time conditional Gaussian specification (no technical premise left) and
  uniform path sensitivity of the covariances;
  T028 proves a Gaussian-fluctuation spectral sum rule and a substochastic radial influence matrix
  (kinetic deficit with all inverse moments; summable expected powers, no independence used); the
  remaining obstruction is the angular influence block (**OBL-INFL**), see T028 Sec.5;
  T029 bounds the mass of ANY test state on large-covariance events energetically and proves the
  one-site update defect E Var_i F <= C E(F)^{1/3}; summing over sites still loses the volume (T029 Sec.3);
  window minorisation vs. localisation error is refuted as a contraction route (T029 Sec.4);
- **OBL-ANG** — uniform block angle.

T030: radial influence contraction is stretched-exponential (e^{-ck^{1/3}}); angular influence is not
deterministically dominated (refuted); joint rotations couple only via W'(t) (relative angles remain).

## Strategy correction (owner, 2026-12-03, accepted; see T030 Sec.6)

The chain is NOT a proved reduction of 4D Yang-Mills and lacks the inter-block gradient coupling that
carries the 4D obstruction (abelian valley / Cartan photons, T013 Sec.27.4/28.2). Priorities now:
1. transfer theorem (gauge-invariant coarse map, Var F = E Var(F|Q) + Var E(F|Q) in physical units);
   first step **OBL-BLOCKGRAD**: Luscher blocks + gradient coupling, abelian control must be gapless;
   T031 (Claude, refereed): linear confinement, deterministic conditional covariance g/(4 sqrt kappa),
   photon-channel mean map = 1 exactly on the abelian valley; reduced to **OBL-BLOCKGRAD-0** (small-ball
   bound for lambda_min(A_i) + windowed expected-product contraction);
   T032 (owner, refereed): uniform coercivity/moments of the block model, P(lambda_min<eta)<=C eta,
   E prod q <= C exp(-c d^{3/8}) for scalar photon factors; open: operator version **OBL-BLOCKGRAD-1**;
2. chain gap only via the queued FruitStack master mission, no new auxiliary obligations;
3. continuum scaling of the stabilisation mechanism; 4. OBL-Omega.

The overall goal remains 4D Yang-Mills; the SU(2) chain is a sub-problem, not a reduction.

## Collaboration rules (agreed 2026-12-03)

- This file is the binding entry point. `ledger/registry.json` is authoritative for proof status.
- New mathematical contributions are separate theory files `theory/YM-T0NN-...md`.
- After independent verification: registry, proof book and knowledge graph are updated and published here
  after every completed, verified step.

## How to contribute

Put proposals in an issue or a pull request that touches **only** `theory/` (a new file
`YM-T0NN-…md`) or `protocol/`. Each claim needs:
- a label;
- an explicit proof, or the exact missing step.

`ledger/registry.json` is the single source of truth. The graph files are regenerated from it:
- `python graph/build.py` (needs duckdb);
- then `python3 -I graph/export_kg.py`.

Never edit the generated files by hand. Numerics may only search for witnesses; they never replace a
proof.

## Direction control (owner, 2026-12-03, binding)

Every task must show its AND/OR path to the final theorem and pass gates G1–G7; see `protocol/DIRECTION-CONTROL.md`.
- The block-gradient model (OBL-GLOBAL, OBL-WINDOW, OBL-CM) is an independent subproblem **off the proof tree** (T38-W1).
- On the tree: OBL-BRIDGE via B1 (gauge-quotiented replica defects, OBL-POSBLOCK) or B2 (Cartan/centre disorder),
  plus the flux-sector node F1 and the necessary exclusion N1 (adversarial counter-witness search).

## Priorities (owner, 2026-12-03, binding): exactly two open targets
1. **OBL-GLOBAL**: Var_{μ_n}(F) ≤ C_{g,κ} 𝓔_n(F) for all vacuum-orthogonal F, uniform in n (block model), including the
   nonlinear coupling of the three component fields. OBL-CM alone is not enough.
2. **OBL-BRIDGE**: ‖T̂_{a,L}^{⌈ℓ/a⌉}(I − Π₀)‖ ≤ q_G < 1 uniformly along the continuum trajectory and in L (4D Wilson theory),
   via the energetic blow-up after gauge quotient, Gauss law and renormalisation. It may be solved independently of the
   block model. T033 supplies the limit transfer and the totality requirements.

No further auxiliary theories without a direct contribution to one of these two inequalities.
Numbering note: the owner's "T035 temporal small-ball amplification" is registered as **T037** (refereed, published);
T035 is the replica/blow-up file.

## T038 (wave 5, refereed) — consequences for the two priorities
- OBL-GLOBAL remains well-posed model mathematics, but by the lattice Ward identity the block model has no Cartan gauge
  symmetry. Its photon mass is an on-site diamagnetic artefact, so a block-model gap does **not** transfer to 4D.
- OBL-BRIDGE: local commutator-energy lower bounds (energetic blow-up, per-block Casimir lift) cannot see the
  long-wavelength Cartan sector. Flat modes are pure gauge on contractible blocks; for non-flat modes, quadratic F^H
  lifts only renormalise the coupling. A 4D mechanism must produce a non-summable effective kernel, i.e. Cartan/centre
  disorder. Surviving pointer: damp abelian-projected F^H by the non-abelian magnetic field.
