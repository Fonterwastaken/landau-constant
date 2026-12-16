#!/usr/bin/env python3
"""Generate kernel-checked integer blocks for actual exported pair scores.

The exporter may propose arbitrary integers. Every block sum is checked
by kernel reduction; the combination uses totals_append. No native_decide
or external checker result is trusted. The resulting theorem certifies
arithmetic only, not the physical interpretation of the panel bounds.
"""
import argparse,json
from pathlib import Path
from fractions import Fraction

def rat(x):
    q=Fraction(x)
    return f'(({q.numerator}:ℚ)/{q.denominator})'

def fmt_total(t):
    return '⟨'+','.join(str(x) for x in t)+'⟩'

def generate(data,limit,block_size):
    out=['import Landau.FixedPointScore','namespace Landau.ExportedFixedScores',
         'open FixedPointScore','set_option maxHeartbeats 0','set_option maxRecDepth 100000']
    for rec in data['records'][:limit]:
        name=f"r_{rec['index']}"; d=data[rec['solver']]; s=rec['score']; j=s['j']
        T,BS,FS,base=d['T'],d['BS'],d['FS'],d['base']
        v=[int(x) for n,x in s['profile'] for _ in range(n)]
        assert len(v)==T and all(x>=0 for x in v)
        trig=d['four'][j-1] if j else [[0]*T for _ in range(4)]
        rows=[(v[i],base,*(int(a[i]) for a in trig)) for i in range(T)]
        nodes=[]
        for i in range(0,T,block_size):
            block=rows[i:i+block_size]
            key=f'{name}_b{i//block_size}'
            sums=tuple(sum(row[0]*row[k] for row in block) for k in range(1,6))
            out.append(f'def {key} : List Row := ['+','.join(fmt_total(row) for row in block)+']')
            out.append(f'theorem {key}_total : totals {key} = {fmt_total(sums)} := by decide')
            nodes.append((key,sums))
        level=0
        while len(nodes)>1:
            nxt=[]
            for i in range(0,len(nodes),2):
                if i+1==len(nodes):
                    nxt.append(nodes[i]);continue
                a,x=nodes[i];b,y=nodes[i+1]
                key=f'{name}_l{level}_{i//2}';z=tuple(u+v for u,v in zip(x,y))
                out.append(f'def {key} : List Row := {a} ++ {b}')
                out.append(f'theorem {key}_total : totals {key} = {fmt_total(z)} := by\n'
                           f'  rw [{key}, totals_append, {a}_total, {b}_total]\n  decide')
                nxt.append((key,z))
            nodes=nxt;level+=1
        key,sums=nodes[0]
        out.append(f'def {name}_scale : Scale := ⟨{BS},{T*FS},{max(1,j)*FS},{rat(s["root"])},{rat(s["cap"])}⟩')
        out.append(f'theorem {name}_checked : ReflectiveScore.check (score {key} {name}_scale) = true :=\n'
                   f'  checked {key} {name}_scale {fmt_total(sums)} {key}_total (by unfold checkTotals arithmetic; norm_num [{name}_scale, evalZ, evalCL, evalCU, evalSL, evalSU, ReflectiveScore.amin])')
    out.append('end Landau.ExportedFixedScores')
    return '\n'.join(out)+'\n'

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--input',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--limit',type=int,default=1)
    p.add_argument('--start',type=int,default=0)
    p.add_argument('--block-size',type=int,default=32)
    a=p.parse_args()
    d=json.loads(a.input.read_text())
    assert d['records'] and a.block_size>0
    a.output.parent.mkdir(parents=True,exist_ok=True)
    assert 0<=a.start<len(d['records'])
    d['records']=d['records'][a.start:a.start+a.limit]
    a.output.write_text(generate(d,a.limit,a.block_size))

if __name__=='__main__':main()
