"""Export ledger/registry.json as a plain-text knowledge graph for external readers (ChatGPT, GitHub).

Writes knowledge-graph/graph.json (nodes + dependency edges) and knowledge-graph/GRAPH.md.
Run after graph/build.py: python3 -I graph/export_kg.py
"""
import json
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
reg = json.loads((ROOT / "ledger/registry.json").read_text())
nodes = reg["nodes"]
ids = {n["id"] for n in nodes}
edges = [{"from": d, "to": n["id"], "type": "depends_on"} for n in nodes for d in n.get("deps", [])]
dangling = sorted({e["from"] for e in edges} - ids)

out = ROOT / "knowledge-graph"
out.mkdir(exist_ok=True)
(out / "graph.json").write_text(json.dumps(
    {"problem": reg.get("problem"), "nodes": nodes, "edges": edges, "dangling_deps": dangling},
    indent=1, ensure_ascii=False) + "\n")

open_ids = [n for n in nodes if n["status"] == "OFFEN"]
lines = ["# YM-001 knowledge graph (generated from ledger/registry.json — do not edit by hand)", "",
         f"{len(nodes)} nodes, {len(edges)} dependency edges. Status counts: "
         + ", ".join(f"{k} {v}" for k, v in Counter(n['status'] for n in nodes).most_common()), "",
         "## Open obligations", ""]
lines += [f"- **{n['id']}** — {n['statement']}  (deps: {', '.join(n.get('deps', [])) or '—'})" for n in open_ids]
lines += ["", "## Dependency graph of the last theory files (T017–T021) and all obligations", "", "```mermaid", "graph LR"]
sel = {n["id"] for n in nodes if n["id"].startswith(("T17", "T18", "T19", "T20", "T21", "OBL-C2", "OBL-SB", "OBL-K4",
                                                       "OBL-ANG", "OBL-TENS", "OBL-SCORE"))}
safe = lambda s: s.replace("-", "_").replace(".", "_")
for n in nodes:
    if n["id"] in sel:
        lines.append(f'  {safe(n["id"])}["{n["id"]}<br/>{n["status"]}"]')
for e in edges:
    if e["to"] in sel and e["from"] in ids:
        lines.append(f'  {safe(e["from"])} --> {safe(e["to"])}')
lines += ["```", "", "## All nodes", "", "| id | type | status | statement | deps | file |", "|---|---|---|---|---|---|"]
for n in nodes:
    st = n["statement"].replace("|", "\\|")
    lines.append(f"| {n['id']} | {n['type']} | {n['status']} | {st} | {', '.join(n.get('deps', []))} | {n.get('file', '')} |")
(out / "GRAPH.md").write_text("\n".join(lines) + "\n")
print(f"exported {len(nodes)} nodes, {len(edges)} edges, {len(dangling)} dangling deps")
