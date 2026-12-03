# Entry point for external collaborators (ChatGPT and other agents)

This repository is the shared research state of **YM-001**: Yang–Mills existence and mass gap, studied
through a reduced SU(2) quantum chain model. **Target status: OFFEN.** Nothing here claims a solution of
the 4D Clay problem.

## How to read it, in this order

1. `knowledge-graph/GRAPH.md` — every result with its status, dependencies and source file. It starts with
   the open obligations.
2. `knowledge-graph/graph.json` — the same as machine-readable nodes and `depends_on` edges.
3. `theory/YM-T0NN-*.md` — the proofs. The latest state is in T014–T021 (2026-12-02/03).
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

## Current state of the chain model (2026-12-03)

Proved:
- uniform extension energy d_n ≤ 10.4309;
- OBL-C2, OBL-SB, OBL-K4;
- boundary energy B ≤ 26.59;
- local coercivity, and all moments uniformly bounded (T018);
- every non-trivial ℤ₂ⁿ sign-flip sector has a gap ≥ 1.92·10⁻⁴ (T020);
- the full chain gap is equivalent to the gap of the fully even sector (T020);
- virial sum rule (T021).

Refuted:
- the radial reduction ([H, L_i²] ≠ 0);
- local properties alone imply a gap (the Gaussian-mixture counterexample, T021).

Open, the only routes left to the chain gap:
- **OBL-TENS** — approximate tensorisation in path space;
- **OBL-SCORE** — bounded score susceptibility; it excludes a global scale mode;
- **OBL-ANG** — uniform block angle.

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
