#!/usr/bin/env python3
"""Guard against common proof placeholders; not a substitute for kernel checking."""
import pathlib,re
root=pathlib.Path(__file__).resolve().parents[1]
files=[root/'Landau.lean', *sorted((root/'Landau').rglob('*.lean'))]
for f in files:
    code=re.sub(r'/\-.*?\-/', '', f.read_text(), flags=re.S)
    code=re.sub(r'--[^\n]*', '', code)
    if re.search(r'\b(sorry|admit|axiom|unsafe|native_decide|run_tac)\b', code):
        raise SystemExit(f'Forbidden proof construct: {f}')
print(f'Proof-source audit passed for {len(files)} Lean files.')
