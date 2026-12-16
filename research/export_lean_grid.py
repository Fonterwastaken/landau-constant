#!/usr/bin/env python3
"""Export the actual archived first-quadrant cosine bounds, not a new grid.

4096 is a subset of 8192. The 2049 unique nonnegative reduced arguments
suffice for both. The 10^6 geometry endpoints are outward from the
10^9 Fourier endpoints. Each emitted theorem is checked by Lean;
Python only proposes data and proofs.
"""
import argparse
from fractions import Fraction as Q
from math import factorial
from pathlib import Path
from c57b_r17_disk import cos_bounds
from c57b_r15_pde import S

P=Q(3141592653589793238465,10**21)
E=Q(1,10**15)

def up(a,b):return -((-a)//b)
def bounds(q,scale):
    c=cos_bounds(q)
    return Q(max(-scale,c.l*scale//S),scale),Q(min(scale,up(c.h*scale,S)),scale)
def rat(x):
    x=Q(x)
    return f'(({x.numerator}:ℚ)/{x.denominator})'

def generate(start,end):
    lines=['import Landau.ArchiveGrid','namespace Landau.GeneratedArchiveGrid',
           'open ArchiveGrid','set_option maxHeartbeats 0','set_option maxRecDepth 100000']
    names=[]
    for k in range(start,end):
        q=Q(k,4096); l,h=bounds(q,10**9); L,H=bounds(q,10**6)
        assert L<=l<=h<=H
        name=f'cos_{k}';names.append(name)
        statement=f'({rat(l)}:ℝ) ≤ Real.cos (Real.pi*({rat(q)}:ℝ)) ∧ Real.cos (Real.pi*({rat(q)}:ℝ)) ≤ ({rat(h)}:ℝ)'
        if k in (0,2048):
            assert l<=(1 if k==0 else 0)<=h
            lines.append(f'theorem {name} : {statement} := by')
            lines.append('  norm_num [show Real.pi*(0:ℝ)=0 by ring]' if k==0 else
                         '  push_cast; rw [show Real.pi*(1/2:ℝ)=Real.pi/2 by ring, Real.cos_pi_div_two]; norm_num')
        else:
            v=sum(((-1)**j*(P*q)**(2*j)/factorial(2*j) for j in range(12)),Q(0))
            assert l<=v-E<=v+E<=h,(k,q,l,h)
            lines.append(f'theorem {name} : {statement} :=')
            lines.append(f'  cosine {rat(q)} {rat(l)} {rat(h)} (by norm_num [CheckCos, TrigReflection.cosQ, TrigReflection.piQ, TrigReflection.eps, Finset.sum_range_succ])')
        lines.append(f'theorem geom_{k} : ({rat(L)}:ℝ) ≤ Real.cos (Real.pi*({rat(q)}:ℝ)) ∧ Real.cos (Real.pi*({rat(q)}:ℝ)) ≤ ({rat(H)}:ℝ) := by')
        lines.append(f'  exact ⟨(by norm_num : ({rat(L)}:ℝ) ≤ ({rat(l)}:ℝ)).trans {name}.1, {name}.2.trans (by norm_num)⟩')
    for n in names:lines.append(f'#print axioms {n}')
    for k in range(start,end):lines.append(f'#print axioms geom_{k}')
    lines.append('end Landau.GeneratedArchiveGrid')
    return '\n'.join(lines)+'\n'

def main():
    a=argparse.ArgumentParser()
    a.add_argument('--output',type=Path,required=True)
    a.add_argument('--start',type=int,default=0)
    a.add_argument('--end',type=int,default=2049)
    p=a.parse_args()
    assert 0<=p.start<p.end<=2049
    p.output.write_text(generate(p.start,p.end))
    print('R143 EXACT GRID DATA',p.start,p.end,flush=True)
if __name__=='__main__':main()
