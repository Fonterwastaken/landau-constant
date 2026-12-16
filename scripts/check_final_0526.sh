#!/usr/bin/env bash
# Release gate: this must FAIL until a complete theorem with the exact
# statement is present. Never interpret a partial module build as this gate.
set -euo pipefail
cd "$(dirname "$0")/.."
python3 scripts/audit_lean.py
lake build Landau
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cat > "$tmp/Final0526.lean" <<'LEAN'
import Landau
example : Landau.SupLowerBound (263 / 500 : ℝ) :=
  Landau.landau_ge_0526
#print axioms Landau.landau_ge_0526
LEAN
lake env lean -DwarningAsError=true "$tmp/Final0526.lean" | tee "$tmp/axioms.log"
python3 - "$tmp/axioms.log" <<'PY'
import re,sys
s=open(sys.argv[1]).read()
m=re.search(r"'Landau\.landau_ge_0526' depends on axioms: \[([^\]]*)\]",s)
if m is None:
    assert "'Landau.landau_ge_0526' does not depend on any axioms" in s
else:
    assert set(x.strip() for x in m[1].split(',')) <= {'propext','Classical.choice','Quot.sound'}, m[1]
print('FINAL 0526 EXACT STATEMENT AND AXIOM GATE PASS')
PY
