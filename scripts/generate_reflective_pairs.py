#!/usr/bin/env python3
"""Materialize exported pair scores as Lean data and exact check theorems.

Only the rational arithmetic is certified by these generated theorems.
No statement about an actual energy integral is generated automatically.
"""
import argparse,json
from pathlib import Path
from fractions import Fraction as Q

def rat(x):
    q=Q(x)
    return f'(({q.numerator} : ℚ) / {q.denominator})'

def arr(xs):
    return '#['+','.join(str(int(x)) for x in xs)+']'

def generate(data,limit):
    out=['import Landau.ReflectiveScore','open scoped BigOperators',
         'namespace Landau.ExportedPairScores','open ReflectiveScore',
         'set_option maxHeartbeats 0','set_option maxRecDepth 100000']
    used={r['solver'] for r in data['records'][:limit]}
    for kind in sorted(used):
        d=data[kind]
        for j,group in enumerate(d['four'],1):
            for name,a in zip(('cl','cu','sl','su'),group,strict=True):
                out.append(f'def {kind}_{j}_{name} : Array Int := {arr(a)}')
    for rec in data['records'][:limit]:
        name=f"r_{rec['index']}"
        d=data[rec['solver']];s=rec['score'];kind=rec['solver'];j=s['j']
        T,BS,FS,base=d['T'],d['BS'],d['FS'],d['base']
        v=[x for n,x in s['profile'] for _ in range(n)]
        assert len(v)==T and all(x>=0 for x in v)
        out.append(f'def {name}_v : Array Nat := {arr(v)}')
        if j==0:
            trig=['0']*4
            check='checkWeighted'
        else:
            trig=[f'(({kind}_{j}_{nm}[i.val]! : ℤ) : ℚ)/{j*FS}' for nm in ('cl','cu','sl','su')]
            check='ReflectiveScore.check'
        out.append(f'def {name} : Score {T} := ⟨fun i => ⟨({name}_v[i.val]! : ℚ)/{BS}, '
            +f'{rat(Q(base,T*FS))}, '+', '.join(trig)+f'⟩, {rat(s["root"])}, {rat(s["cap"])}⟩')
        out.append(f'theorem {name}_checked : {check} {name} = true := by decide')
    out.append('end Landau.ExportedPairScores')
    return '\n'.join(out)+'\n'

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--input',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--limit',type=int,default=None)
    a=p.parse_args()
    d=json.loads(a.input.read_text())
    limit=len(d['records']) if a.limit is None else a.limit
    if not d['records']:raise ValueError('no exported records')
    a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text(generate(d,limit))

if __name__=='__main__':main()
