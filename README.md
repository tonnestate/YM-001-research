# YM-001 — Yang–Mills existence and mass gap

Opened 2026-12-02 by owner order "YM-001 / YM-T001". Responsible: Claude. Target: the Clay problem (Jaffe–Witten). **Target status: OFFEN.** Consolidated through D259 (2026-12-13); see `CHATGPT.md` → "Current state".

Layout:
- `theory/` — theory files (English). First: `YM-T001-gauge-invariant-graph-representation-2026-12-02.md`.
- `ledger/registry.json` — single source of truth for definitions, theorems, counterexamples, obligations, sources and their dependencies.
- `graph/build.py` — rebuilds `graph/research_graph.duckdb` (nodes, edges, hyperedges, obligation register), appends to `proofbook.jsonl` (hash-chained), regenerates `REGISTER.md`. Run: `/opt/fruitstack/venv-host/bin/python graph/build.py`.
- `checks/` — bounded sanity checks (`python3 -I checks/ym_t001_checks.py`). Finite checks never replace proofs.
- `literature/SOURCES.md` — source list with verification state.
- `protocol/RESEARCH-LOG.md` — dated log (T-entries, then D-entries D1–D259 with refuter blocks; D221/D229/D230/D234 missing).
- `protocol/R3-EXCLUSIONS.md` — R3 prefilters and DO-NOT-RE-ATTACK list; `protocol/DIRECTION-CONTROL.md` — direction gates.
- `formal/YM001/` — 47 Lean 4 files (Lean 4.35.0 + Mathlib; build: `cd /opt/lean-mathlib && lake env lean <file>`), all verified 2026-12-13.
- `solver/`, `compute/ym_barrier/`, `code/` — Rust checks (sources only; binaries and `target/` are git-ignored). `results/` — their outputs.
- `manuscript/` — YM-FINAL-{PROOF,DEPENDENCIES,VERIFICATION}.md and drafts. `literature/` — sources (ASTRA reply verbatim).

Rules: labels BEWIESEN / BEDINGT BEWIESEN / WIDERLEGT / OFFEN; no paid resources; no large simulations; no extra database systems; a structural analogy is not a proof.

External readers: start with `CHATGPT.md` and `knowledge-graph/GRAPH.md`.
