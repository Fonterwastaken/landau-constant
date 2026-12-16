#!/usr/bin/env python3
"""R40 exact weighted tail absorption and finite quadratic optimization."""
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache

def solve(mat,rhs):
    n=len(rhs);a=[list(row)+[v] for row,v in zip(mat,rhs)]
    for i in range(n):
        pivot=next((k for k in range(i,n) if a[k][i]),None)
        if pivot is None:return None
        a[i],a[pivot]=a[pivot],a[i];d=a[i][i];a[i]=[x/d for x in a[i]]
        for k in range(n):
            if k!=i:
                d=a[k][i];a[k]=[x-d*y for x,y in zip(a[k],a[i])]
    return [row[-1] for row in a]

def quad_box(C,b):
    # At a maximizer with maximal number of active bounds, the free
    # Hessian is nonsingular (otherwise move on its null line to a bound).
    n=len(b);best=Q(0)
    for st in product(range(3),repeat=n):
        x=[b[i] if z==1 else Q(0) for i,z in enumerate(st)]
        free=[i for i,z in enumerate(st) if z==2]
        if free:
            v=solve([[C[i][j] for j in free] for i in free],
                [-sum((C[i][j]*x[j] for j in range(n) if j not in free),Q(0)) for i in free])
            if v is None or any(t<0 or t>b[i] for i,t in zip(free,v)):continue
            for i,t in zip(free,v):x[i]=t
        best=max(best,sum((C[i][j]*x[i]*x[j] for i in range(n) for j in range(n)),Q(0)))
    return best

@lru_cache(maxsize=256)
def remainder(r,M):
    assert 0<r<1 and 0<M<=28
    p=[Q(0),Q(1,2),Q(0),Q(1,24),Q(2893,64000),
       (Q(7,30)+Q(3966,5000))/32,(Q(5,12)*Q(2893,1000)+Q(4721,6000))/64]
    pw=[Q(1)]+[Q(0)]*6;E=[Q(0)]*4;F=[Q(0)]*4
    for k in range(1,5):
        pw=[sum((p[i]*pw[n-i] for i in range(n+1)),Q(0)) for n in range(7)]
        ns=list(range(k+2,7));b={n:r**n*pw[n] for n in ns}
        for j in range(4):
            arr=[]
            for unequal in (False,True):
                diag={n:1-Q(n*n,M) for n in ns}
                if j:
                    for n in ns:
                        m=n+j;w=abs(1-Q(n*m,M))/2
                        if m>6:diag[n]+=w
                        elif b[n] and b[m]:
                            t=b[m]/b[n] if unequal else Q(1)
                            diag[n]+=w*t;diag[m]+=w/t
                arr.append(sum((max(diag[n],Q(0))*b[n]**2 for n in ns),Q(0)))
            E[j]+=min(arr)/k
            C=[[Q(0) for m in ns] for n in ns]
            for i,n in enumerate(ns):
                C[i][i]=1-Q(n*n,M)
                if j:
                    m=n+j;w=abs(1-Q(n*m,M))/2
                    if m>6:C[i][i]+=w*Q(n,m)
                    else:C[i][ns.index(m)]=C[ns.index(m)][i]=w
            F[j]+=quad_box(C,[b[n] for n in ns])/k
    assert all(f<=e for e,f in zip(E,F))
    return E,F

def install(H):
    orig=H.caps
    def caps(r,M):
        K,lim,clip=orig(r,M)
        E,F=remainder(r,M)
        delta=[Q(H.TAU.l,H.S)*(e-f) for e,f in zip(E,F)]
        lim=[a-b for a,b in zip(lim,delta)]
        H.req(all(t>0 for t in lim),'positive optimized caps')
        print('R40 TAIL REDUCTION',str(r),M,[float(d) for d in delta],flush=True)
        return K,lim,clip
    H.caps=caps

if __name__=='__main__':
    for r,M in [(Q(9,10),18),(Q(23,25),24),(Q(23,25),26),(Q(9,10),22),(Q(93,100),28)]:
        E,F=remainder(r,M)
        print('R40 EXACT REMAINDERS',str(r),M,[str(e-f) for e,f in zip(E,F)])
