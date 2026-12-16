#!/usr/bin/env python3
"""Independent exact arithmetic replay of the twenty R36 slab-20 energy caps.

This checks the numerical upper expression in PROOF_0526, not its
analytic derivation. It intentionally does not import the original solver.
The coarser log tail is exactly the one in ReflectiveProfile.logHiQ,
and the pi upper endpoint is the Mathlib d20 bound.
"""
import hashlib
import json
from fractions import Fraction as Q
from pathlib import Path

PACKAGE=Path(__file__).resolve().parents[1]/'certificates'/'r47_0526'
PIN='23694a46a7bb5c46f2c8e518392b9c38738a55d5f54ce0de0e4ec81331887eee'
P=[Q(0),Q(1,2),Q(0),Q(1,24),Q(2893,64000),Q(7699,240000),Q(7969,256000)]
PI=Q('3.14159265358979323847')

def require(c,msg):
    if not c:raise ValueError(msg)

def remainder(r,M):
    E=[Q(0)]*4;pw=[Q(1)]+[Q(0)]*6
    for k in range(1,5):
        pw=[sum(P[i]*pw[n-i] for i in range(n+1)) for n in range(7)]
        ns=list(range(k+2,7));b={n:r**n*pw[n] for n in ns}
        for j in range(4):
            diag={n:1-Q(n*n,M) for n in ns}
            old=sum(max(Q(0),diag[n]+(Q(abs(M-n*(n+j))+
                    (abs(M-n*(n-j)) if n-j>=k+2 else 0),2*M)
                    if j else 0))*b[n]**2 for n in ns)
            if j:
                for n in ns:
                    m=n+j;w=Q(abs(M-n*m),2*M)
                    if m>6:diag[n]+=w
                    elif b[n] and b[m]:
                        diag[n]+=w*b[m]/b[n];diag[m]+=w*b[n]/b[m]
            new=sum(max(Q(0),diag[n])*b[n]**2 for n in ns)
            E[j]+=min(old,new)/k
    return E

def upper_log(x,n=24):
    require(0<x<=1,'log domain')
    z=(1-x)/(1+x)
    return 2*sum(z**(2*i+1)/(2*i+1) for i in range(n))+2*z**(2*n+1)/(1-z*z)

def audit(rows):
    margins=[]
    require(len(rows)==5,'five channels')
    for rs,M,caps in rows:
        r=Q(rs);x=r*r/4;u=1-x;K=x/M
        require(0<r<1 and 0<M<=28 and len(caps)==4,'channel domain')
        base=upper_log(u)-K*(u**-2-1)
        E=remainder(r,M)
        for j in range(4):
            Sj=x/u-(x*(1+x)/u**3+j*x/u**2)/M
            bound=base+E[j]+(r**j*P[j+1]*(j+1+2*abs(Sj)) if j>=2 else 0)
            require(bound>=0,'nonnegative expression for upper pi multiplication')
            margin=Q(caps[j])-2*PI*bound
            require(margin>=0,('cap exceeded',rs,M,j))
            margins.append(margin)
    require(len(margins)==20,'twenty caps')
    return margins

def main():
    raw=(PACKAGE/'GLOBAL.json').read_bytes()
    require(hashlib.sha256(raw).hexdigest()==PIN,'manifest hash')
    row=json.loads(raw)['slabs'][20]
    require(row['method']=='r36','R36 slab')
    raw=(PACKAGE/'slab-20'/'cover.json').read_bytes()
    require(hashlib.sha256(raw).hexdigest()==row['cover_sha256'],'cover hash')
    margins=audit(json.loads(raw)['energy_bounds'])
    print('SLAB20 EXACT NUMERICAL CAPS PASS 20/20')
    print('Minimum exact positive margin >= 1/10^16:',min(margins)>Q(1,10**16))
    print('This is not a kernel proof of the analytic energy inequality.')
if __name__=='__main__':main()
