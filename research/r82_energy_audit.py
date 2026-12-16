#!/usr/bin/env python3
"""Independent rational reconstruction of the analytic energy upper caps.
Uses a different log expansion/range, determinant-based exact box maximization,
and rational Machin pi upper bound. Does not replay geometry.
"""
from fractions import Fraction as Q
from itertools import product, permutations
from functools import lru_cache
import argparse,json,contextlib,io
from pathlib import Path
import r41_solver as H
import r40_tail

def require(c,m):
    if not c: raise ValueError(m)
def atan_bounds(t):
    a=sum(((-1)**k*t**(2*k+1)/Q(2*k+1) for k in range(40)),Q(0))
    return a,a+t**81/81
l5,u5=atan_bounds(Q(1,5));l239,u239=atan_bounds(Q(1,239))
PIHI=16*u5-4*l239

def neglog_upper(x):
    require(0<x<=1,'log domain')
    t=(1-x)/(1+x)
    return 2*sum((t**(2*k+1)/Q(2*k+1) for k in range(48)),Q(0))+2*t**97/(97*(1-t*t))

def det(a):
    n=len(a);s=Q(0)
    for p in permutations(range(n)):
        v=Q((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n)))
        for i,j in enumerate(p):v*=a[i][j]
        s+=v
    return s

def boxmax(C,b):
    best=Q(0);n=len(b)
    for flags in product((-1,0,1),repeat=n):
        free=[i for i,f in enumerate(flags) if f==-1]
        v=[b[i] if flags[i]==1 else Q(0) for i in range(n)]
        if free:
            mat=[[C[i][j] for j in free] for i in free];D=det(mat)
            if not D:continue
            rhs=[-sum(C[i][j]*v[j] for j in range(n) if flags[j]==1) for i in free]
            for k,i in enumerate(free):
                v[i]=det([[rhs[a] if b0==k else x for b0,x in enumerate(row)] for a,row in enumerate(mat)])/D
            if any(not 0<=v[i]<=b[i] for i in free):continue
        best=max(best,sum(C[i][j]*v[i]*v[j] for i in range(n) for j in range(n)))
    return best

P={1:Q(1,2),3:Q(1,24),4:Q(2893,64000),5:(Q(7,30)+Q(3966,5000))/32,6:(Q(5,12)*Q(2893,1000)+Q(4721,6000))/64}
@lru_cache(None)
def majorant(k,n):
    return sum((__import__('math').prod(P[i] for i in t) for t in product(P,repeat=k) if sum(t)==n),Q(0))
@lru_cache(None)
def caps(r,M):
    x=r*r/4;K=x/M;U=1-x
    base=neglog_upper(U)-K*(1/U**2-1)
    bounds=[];oldbounds=[]
    for j in range(4):
        lead=base
        if j in (2,3):
            S=x/U-(x*(1+x)/U**3+j*x/U**2)/M
            lead+=r**j*P[j+1]*(j+1+2*abs(S))
        old=Q(0);new=Q(0)
        for k in range(1,5):
            ns=list(range(k+2,7));b=[r**n*majorant(k,n) for n in ns];N=len(ns)
            C=[[Q(0) for _ in ns] for _ in ns];equal=[1-Q(n*n,M) for n in ns];unequal=equal.copy()
            for i,n in enumerate(ns):C[i][i]=equal[i]
            if j:
                for i,n in enumerate(ns):
                    m=n+j;w=abs(1-Q(n*m,M))/2
                    equal[i]+=w
                    if m>=7:
                        unequal[i]+=w;C[i][i]+=w*Q(n,m)
                    else:
                        u=ns.index(m);equal[u]+=w;C[i][u]=C[u][i]=w
                        if b[i] and b[u]:
                            unequal[i]+=w*b[u]/b[i];unequal[u]+=w*b[i]/b[u]
            old+=min(sum(max(Q(0),d)*t*t for d,t in zip(diag,b)) for diag in (equal,unequal))/k
            new+=boxmax(C,b)/k
        oldbounds.append(2*PIHI*(lead+old));bounds.append(2*PIHI*(lead+new))
    return oldbounds,bounds

def main():
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    configs=[(i,400) for i in range(21)]+[(4*i+j,1600) for i in (1,3,4,5,6) for j in range(4)]
    raw=H.caps;r40_tail.install(H);rows=[]
    for i,denom in configs:
        H.A0=1+Q(i,denom);count=0;min_gap=None;max_gap=Q(0)
        for ratio,M in H.SPECS[:5]:
            r=Q(int(ratio*H.A0*10**6),10**6)
            with contextlib.redirect_stdout(io.StringIO()):
                _,O,_=raw(r,M);_,N,_=H.caps(r,M)
            o,n=caps(r,M)
            for mode,actual,independent in [('original',O,o),('tail',N,n)]:
                for j,(aa,bb) in enumerate(zip(actual,independent)):
                    gap=aa-bb;require(gap>=0,f'unsafe cap {i}/{denom} {r} {M} {mode} {j} gap={float(gap)}')
                    min_gap=gap if min_gap is None else min(min_gap,gap);max_gap=max(max_gap,gap);count+=1
        rows.append(dict(index=i,denom=denom,comparisons=count,min_gap=float(min_gap),max_gap=float(max_gap)))
    d=dict(configurations=len(rows),comparisons=sum(z['comparisons'] for z in rows),min_gap=min(z['min_gap'] for z in rows),max_gap=max(z['max_gap'] for z in rows),rows=rows)
    a.output.write_text(json.dumps(d,indent=2));print('R82 ENERGY AUDIT PASS',d['configurations'],d['comparisons'],d['min_gap'],d['max_gap'])
if __name__=='__main__':main()
