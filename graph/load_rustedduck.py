"""Load ledger/registry.json into a RustedDuck database (graph/research_graph.rustedduck.db) via its SQL CLI.
Run after graph/build.py: python3 -I graph/load_rustedduck.py [path-to-rustedduck-binary]"""
import json, subprocess, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent
BIN = sys.argv[1] if len(sys.argv) > 1 else "/root/RustedDuck/target/release/rustedduck"
db = ROOT / "graph/research_graph.rustedduck.db"
for f in (db, Path(str(db) + ".pages"), Path(str(db) + ".wal")):
    f.unlink(missing_ok=True)
q = lambda s: "'" + str(s).replace("'", "''").replace("\n", " ") + "'"
nodes = json.loads((ROOT / "ledger/registry.json").read_text())["nodes"]
sql = ["CREATE TABLE nodes(id VARCHAR, type VARCHAR, status VARCHAR, label VARCHAR, statement VARCHAR, file VARCHAR);",
       "CREATE TABLE edges(src VARCHAR, dst VARCHAR);"]
sql += [f"INSERT INTO nodes VALUES ({q(n['id'])},{q(n.get('type',''))},{q(n['status'])},{q(n.get('label',''))},{q(n.get('statement',''))},{q(n.get('file',''))});" for n in nodes]
sql += [f"INSERT INTO edges VALUES ({q(d)},{q(n['id'])});" for n in nodes for d in n.get("deps", [])]
sql += ["SELECT status, COUNT(*) FROM nodes GROUP BY status ORDER BY status;",
        "SELECT COUNT(*) FROM edges;",
        "SELECT dst FROM edges WHERE src = 'OBL-HSTART';"]
out = subprocess.run([BIN, str(db)], input="\n".join(sql) + "\n", capture_output=True, text=True, timeout=600)
print("\n".join(l for l in out.stdout.splitlines() if not l.startswith("OK ")) or out.stderr[-2000:])
