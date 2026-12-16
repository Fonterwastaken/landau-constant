#!/usr/bin/env python3
"""Independent rational verification of the frozen R27 moment rows.
All inequalities use Fraction. Logarithms use a different reduction to [1,2]
and 48 atanh terms; no call to the original R27 logarithm verifier.
"""
from fractions import Fraction as Q
from functools import lru_cache
from pathlib import Path
import argparse,json
from r27_moment_caps import DATA,TARGET

def require(c,m):
    if not c:raise ValueError(m)
def log_bounds(x):
    require(1<=x<=2,'log range');t=(x-1)/(x+1)
    z=2*sum((t**(2*k+1)/(2*k+1) for k in range(48)),Q(0))
    return z,z+2*t**97/(97*(1-t*t))
L2,U2=log_bounds(Q(2))
@lru_cache(None)
def neglog_upper(x):
    require(0<x<=1,'negative log domain');k=0
    while x<1:x*=2;k+=1
    l,_=log_bounds(x);return k*U2-l

def audit(n):
    s=Q(99,100);coarse=2*neglog_upper(1-s*s)/s**(16*n)
    require(coarse<22,'coarse Fourier coefficient bound')
    rhs=Q(0);C=[Q(0)]*16
    for si,mi,sg,h in DATA[str(n)]:
        require(type(si) is int and 0<si<1000 and type(mi) is int and mi>=0 and sg in (-1,1) and len(h)==9 and all(type(t) is int for t in h),'row')
        require(sg==1 or h[-1]==0,'antisymmetric center')
        v=list(h)+[sg*x for x in h[-2::-1]];norm=sum(x*x for x in v)
        require(norm>0,'nonzero vector');s=Q(si,1000);w=Q(mi,10**10)
        rhs+=w*neglog_upper(1-s*s)
        for k in range(1,17):C[k-1]+=w*s**(n*k)*Q(sum(v[j]*v[j+k] for j in range(17-k)),norm)
    residue=sum(abs(c-(1 if j==0 else 0)) for j,c in enumerate(C));bound=rhs+22*residue
    require(bound<TARGET[n],'unsafe moment cap')
    # Decimal output is for display only. All acceptance tests above are exact.
    return dict(n=n,rows=len(DATA[str(n)]),coarse_bound=float(coarse),bound=float(bound),target=str(TARGET[n]),slack=float(TARGET[n]-bound))
def main():
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    rows=[audit(n) for n in (3,4,5)];d=dict(rows=rows,complete=True,inequalities=sum(r['rows'] for r in rows))
    a.output.write_text(json.dumps(d,indent=2));print('R82 MOMENT AUDIT PASS',d)
if __name__=='__main__':main()
