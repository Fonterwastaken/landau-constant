#!/usr/bin/env python3
"""R163: exact positive Young witnesses for the frozen energy caps, slabs 7--20.

Search is untrusted. A certificate consists only of positive rational weights.
Recompute every diagonal and edge from r,M,k,j and the fixed polynomial,
then evaluate the exact Young upper bound. No claim about analytic semantics.
"""
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
import hashlib
import json

PACKAGE = Path(__file__).resolve().parents[1] / "certificates" / "r47_0526"
PIN = "23694a46a7bb5c46f2c8e518392b9c38738a55d5f54ce0de0e4ec81331887eee"
PI = Q("3.14159265358979323847")
P = [Q(0), Q(1,2), Q(0), Q(1,24), Q(2893,64000), Q(7699,240000), Q(7969,256000)]

def require(c, message):
    if not c:
        raise ValueError(message)

def solve(A, b):
    a = [list(row)+[v] for row,v in zip(A,b,strict=True)]
    n = len(b)
    for i in range(n):
        p = next((k for k in range(i,n) if a[k][i]), None)
        if p is None:
            return None
        a[i],a[p] = a[p],a[i]
        v = a[i][i]
        a[i] = [x/v for x in a[i]]
        for k in range(n):
            if k != i:
                v = a[k][i]
                a[k] = [x-v*y for x,y in zip(a[k],a[i],strict=True)]
    return [row[-1] for row in a]

def check_young(C,b,v):
    """The verifier does not need to know how v was found."""
    n = len(b)
    require(len(C)==len(v)==n and all(len(row)==n for row in C),"dimensions")
    require(all(t>0 for t in v) and all(t>=0 for t in b),"positive weights")
    require(all(C[i][j]==C[j][i] and (i==j or C[i][j]>=0)
                for i in range(n) for j in range(n)),"symmetric nonnegative edges")
    d = [sum(C[i][j]*v[j] for j in range(n))/v[i] for i in range(n)]
    return sum(max(Q(0),d[i])*b[i]**2 for i in range(n))

def find_young(C,b):
    n=len(b)
    todo=set(range(n))
    out=[Q(0)]*n
    while todo:
        comp=[min(todo)]
        todo.remove(comp[0])
        for i in comp:
            for j in sorted(todo):
                if C[i][j]>0:
                    comp.append(j)
                    todo.remove(j)
        A=[[C[i][j] for j in comp] for i in comp]
        B=[b[i] for i in comp]
        d=len(B); I=list(range(d)); candidates=[]
        def add(v):
            if v is not None and all(x>0 for x in v):
                candidates.append((check_young(A,B,v),v))
        add(solve(A,[-Q(1)]*d))
        for k in range(1,d+1):
            for fixed in combinations(I,k):
                free=[i for i in I if i not in fixed]
                v=B[:]
                y=solve([[A[i][j] for j in free] for i in free],
                        [-sum(A[i][j]*B[j] for j in fixed) for i in free])
                if y is not None:
                    for i,t in zip(free,y,strict=True): v[i]=t
                    add(v)
        for anchor in I:
            free=[i for i in I if i!=anchor]
            y=solve([[A[i][j] for j in free] for i in free],
                    [-A[i][anchor] for i in free])
            if y is not None:
                v=[Q(1)]*d
                for i,t in zip(free,y,strict=True): v[i]=t
                add(v)
        require(bool(candidates),"no positive witness")
        _,v=min(candidates,key=lambda t:t[0])
        for i,t in zip(comp,v,strict=True): out[i]=t
    return out

def forms(r,M):
    require(0<r<1 and 0<M<=28,"channel")
    pw=[Q(1)]+[Q(0)]*6
    for k in range(1,5):
        pw=[sum(P[i]*pw[n-i] for i in range(n+1)) for n in range(7)]
        ns=list(range(k+2,7))
        b=[r**n*pw[n] for n in ns]
        for j in range(4):
            C=[[1-Q(n*n,M) if n==m else Q(0) for m in ns] for n in ns]
            if j:
                for i,n in enumerate(ns):
                    m=n+j; w=abs(1-Q(n*m,M))/2
                    if m>6: C[i][i]+=w*Q(n,m)
                    else: C[i][i+j]=C[i+j][i]=w
            yield k,j,C,b

def cap_bound(r,M,E,j):
    x=r*r/4; u=1-x; z=(1-u)/(1+u)
    log=2*sum(z**(2*i+1)/(2*i+1) for i in range(24))+2*z**49/(1-z*z)
    S=x/u-(x*(1+x)/u**3+j*x/u**2)/M
    m=log-x/M*(u**-2-1)+E[j]
    if j>=2: m+=r**j*P[j+1]*(j+1+2*abs(S))
    require(m>=0,"nonnegative pi multiplication")
    return 2*PI*m

def audit(rows):
    require(len(rows)==5,"five channels")
    margins=[]; data=[]
    for rs,M,caps in rows:
        r=Q(rs); E=[Q(0)]*4; witnesses=[]
        for k,j,C,b in forms(r,M):
            v=find_young(C,b)
            bound=check_young(C,b,v)
            E[j]+=bound/k
            witnesses.append(dict(k=k,j=j,weights=list(map(str,v)),upper=str(bound)))
        for j in range(4):
            margin=Q(caps[j])-cap_bound(r,M,E,j)
            require(margin>=0,("archive cap exceeded",rs,M,j))
            margins.append(margin)
        data.append(dict(r=rs,M=M,witnesses=witnesses))
    return margins,data

def replay(rows,data):
    """Independent data-only replay. This function never calls the search."""
    require(len(rows)==len(data)==5,"channel count")
    margins=[]
    for (rs,M,caps),ch in zip(rows,data,strict=True):
        require(ch["r"]==rs and ch["M"]==M,"channel identity")
        r=Q(rs); E=[Q(0)]*4
        require(len(ch["witnesses"])==16,"all sixteen forms")
        for (k,j,C,b),w in zip(forms(r,M),ch["witnesses"],strict=True):
            require(w["k"]==k and w["j"]==j,"form identity")
            v=list(map(Q,w["weights"]))
            bound=check_young(C,b,v)
            require(bound==Q(w["upper"]),"forged finite upper")
            E[j]+=bound/k
        for j in range(4):
            margin=Q(caps[j])-cap_bound(r,M,E,j)
            require(margin>=0,("archive cap exceeded",rs,M,j))
            margins.append(margin)
    return margins

def archive():
    raw=(PACKAGE/"GLOBAL.json").read_bytes()
    require(hashlib.sha256(raw).hexdigest()==PIN,"manifest hash")
    manifest=json.loads(raw)
    for i in range(7,21):
        row=manifest["slabs"][i]
        require(row["slab"]==i,"slab order")
        raw=(PACKAGE/f"slab-{i}"/"cover.json").read_bytes()
        require(hashlib.sha256(raw).hexdigest()==row["cover_sha256"],"cover hash")
        yield i,json.loads(raw)["energy_bounds"]

def main():
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument("--output",type=Path)
    parser.add_argument("--verify",type=Path)
    args=parser.parse_args()
    require(not (args.output and args.verify),"choose generation or replay")
    all_margins=[]; data=[]
    source=json.loads(args.verify.read_text()) if args.verify else None
    if source is not None:
        require(len(source)==14,"all slabs")
    for i,rows in archive():
        if source is None:
            margins,witnesses=audit(rows)
            checked=replay(rows,witnesses)
            require(checked==margins,"generation and replay disagree")
            data.append(dict(slab=i,channels=witnesses))
        else:
            entry=source[i-7]
            require(entry["slab"]==i,"slab identity")
            margins=replay(rows,entry["channels"])
        all_margins.extend(margins)
        print(f"SLAB {i}: {len(margins)}/20 exact caps PASS")
    require(len(all_margins)==280,"all caps")
    require(min(all_margins)>Q(1,10**16),"positive minimum")
    print("R163: 280/280 exact caps PASS; 1120 finite forms")
    print("Minimum margin > 10^-16. Analytic soundness remains separate.")
    if args.output:
        args.output.write_text(json.dumps(data,separators=(",",":"))+"\n")

if __name__=="__main__":
    main()
