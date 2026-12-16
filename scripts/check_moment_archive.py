#!/usr/bin/env python3
"""Verify the Lean rank-one data matches the frozen R27 source exactly.

This check is not a trusted step in the mathematical proof. Lean independently
checks the logarithmic bounds, exact rational dual margins, and their transfer
to the real moment inequality. This script checks provenance.
"""
from pathlib import Path
from fractions import Fraction as Q
import ast, re, sys

root = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(root / "research"))
from r27_moment_caps import DATA, TARGET

logs = (root / "Landau/MomentLogBounds.lean").read_text()
bounds = {int(s):int(b) for s,b in re.findall(
    r"theorem neglog_(\d+) : -Real\.log \(1 - \(\d+ / 1000 : ℝ\)\^2\) ≤ \((\d+) / 1000000 : ℝ\)", logs)}
lean = (root / "Landau/ArchivedMoments.lean").read_text()

def require(c, m):
    if not c:
        raise ValueError(m)

require(set(bounds) == {si for rows in DATA.values() for si,*_ in rows}, "log radii")
for n in (3,4,5):
    m = re.search(rf"def rows{n} : Fin 16 → Row := !\[(.*?)\n\]", lean, re.S)
    require(m is not None, f"rows{n}")
    actual = [(int(si),int(w),ast.literal_eval(v),int(b)) for si,w,v,b in
              re.findall(r"⟨(\d+), (\d+), (\[[^\]]+\]), (\d+)⟩",m[1])]
    expected = [(si,w,h+[sg*t for t in h[-2::-1]],bounds[si])
                for si,w,sg,h in DATA[str(n)]]
    require(actual == expected and len(actual)==16, f"frozen rows{n}")
    residual = [Q(-1)]+[Q(0)]*15
    rhs=Q(0)
    for si,wi,v,bi in actual:
        s=Q(si,1000); w=Q(wi,10**10)
        norm=sum(t*t for t in v)
        require(0<s<1 and w>=0 and norm>0, "valid row")
        rhs += w*Q(bi,10**6)
        for j in range(1,17):
            corr=sum(x*y for x,y in zip(v,v[j:]))
            residual[j-1] += w*s**(n*j)*Q(corr,norm)
    gap=rhs+22*sum(map(abs,residual))
    require(gap<TARGET[n], f"dual gap {n}")
    # Output an outward upper bound, not an approximate floating result.
    ceiling=-(-gap.numerator*10**9//gap.denominator)
    print(f"R90 degree {n}: exact gap <= {ceiling}/1000000000 < {TARGET[n]}")
print("R90 all 48 original rank-one rows match exactly")
