#!/usr/bin/env python3
"""Exact R4 projected branch-and-bound. No universal new bound."""
from fractions import Fraction as Q
from math import isqrt
from collections import Counter
from heapq import heappush,heappop
from c57b_r3 import C,Z,l2_tail_sq,mul,scale,sq,dtail,error,l1,winding
import json, time
N=8; D=15*2**14; S=10**14
K=[3]+[k for k in range(4,N+1) for _ in range(2)]
root=((0,D//3),)+((-7*D//5,7*D//5),)*(len(K)-1)
for k in range(4,N+1):
    assert Q(k+1,2*k)**2*Q(k+1,k-1)**(k-1)<Q(7,5)**2

def floor(x):return x.numerator//x.denominator
def ceilq(x):return -floor(-x)
def loabs(ab):
    a,b=ab;return 0 if a<=0<=b else min(abs(a),abs(b))
def hiabs(ab):return max(map(abs,ab))
def volume(box):
    v=1
    for a,b in box:v*=b-a
    return v
ROOTVOL=volume(root)
energy=[]
for s in map(Q,['.10','.20','.30','.40','.50','.60','.70','.80','.90']):
    energy.append(([floor(S*k*k*s**(2*k-2)) for k in K],ceilq(S*D*D*(1/(1-s*s)**2-1))))
rows=[]
for a,b,c in [(4,0,4),(0,4,4),(-4,0,4),(0,-4,4),(3,4,5),(-3,4,5),(3,-4,5),(-3,-4,5),(6,0,6),(0,6,6),(-6,0,6),(0,-6,6)]:
    z=C(Q(a,10),Q(b,10));t=Q(c,10);powers=[C(1)]
    for i in range(1,N):powers.append(mul(powers[-1],z))
    vec=[scale(powers[2],3)]
    for k in range(4,N+1):
        a,b=scale(powers[k-1],k);vec.extend([(a,b),(-b,a)])
    assert sq(z)==t*t
    for j in range(2):
        for sign in (-1,1):
            v=[sign*a[j] for a in vec];constant=sign if j==0 else 0
            w=[floor(S*a) for a in v]
            rhs=ceilq(S*D*(1/(1-t*t)+dtail(N,t)-constant))+sum(hiabs(ab) for ab in root)
            rows.append((w,rhs))
geom=[]
for r in map(Q,['.58','.60','.62','.64','.66','.68','.70']):
    e2=min(l2_tail_sq(N,r,r+(1-r)*Q(i,20)) for i in range(1,20))
    v=isqrt(ceilq(e2*S*S))+1
    geom.append(([ceilq(S*r**k) for k in range(3,N+1)],floor(D*(S*(r-Q(13,25))-v))))

def reject(box,pointwise):
    lows=[loabs(ab)**2 for ab in box]
    for w,rhs in energy:
        if sum(a*b for a,b in zip(w,lows))>rhs:return 'energy'
    if pointwise:
        for w,rhs in rows:
            if sum(a*(b[0] if a>=0 else b[1]) for a,b in zip(w,box))>rhs:return 'pointwise'
    return None

def certify(box):
    h=[hiabs(ab) for ab in box]
    mags=[h[0]]+[isqrt(h[i]**2+h[i+1]**2)+1 for i in range(1,len(h),2)]
    return any(sum(a*b for a,b in zip(w,mags))<rhs for w,rhs in geom)

def split(box):
    i=max(range(len(K)),key=lambda i:(box[i][1]-box[i][0])*7**K[i]*10**(N-K[i]))
    a,b=box[i];m=(a+b)//2
    if m==a:return None
    return box[:i]+((a,m),)+box[i+1:],box[:i]+((m,b),)+box[i+1:]

def run_boxes(budget,pointwise):
    central=None
    for i in range(1,101):
        q=Q(i,100);candidate=tuple((ceilq(q*a),floor(q*b)) for a,b in root)
        if certify(candidate):central=candidate
        else:break
    assert central is not None
    rest=[];current=list(root)
    for j,(a,b) in enumerate(central):
        x,y=current[j]
        if x<a:
            child=current.copy();child[j]=(x,a);rest.append(tuple(child));current[j]=(a,y)
        if b<y:
            child=current.copy();child[j]=(b,y);rest.append(tuple(child));current[j]=(current[j][0],b)
    assert tuple(current)==central
    totals=Counter(certified=volume(central));counts=Counter(certified=1)
    heap=[];serial=0
    for b in rest:heappush(heap,(-volume(b),serial,b));serial+=1
    assert sum(-x[0] for x in heap)+totals['certified']==ROOTVOL
    for _ in range(budget):
        if not heap:break
        neg,_,b=heappop(heap);v=-neg
        reason=reject(b,pointwise)
        if reason:counts[reason]+=1;totals[reason]+=v;continue
        if certify(b):counts['certified']+=1;totals['certified']+=v;continue
        children=split(b)
        if children is None:counts['terminal']+=1;totals['terminal']+=v;continue
        counts['split']+=1
        for c in children:heappush(heap,(-volume(c),serial,c));serial+=1
    totals['pending']=sum(-x[0] for x in heap);counts['pending']=len(heap)
    assert sum(totals.values())==ROOTVOL
    return dict(counts=counts,volume_percent={k:float(Q(v*100,ROOTVOL)) for k,v in totals.items()},central=[[str(Q(a,D)),str(Q(b,D))] for a,b in central],exact_volume_units=dict(totals),root_volume=ROOTVOL)

if __name__=='__main__':
    import argparse,pathlib
    ap=argparse.ArgumentParser();ap.add_argument('--budget',type=int,default=30000);args=ap.parse_args()
    t=time.monotonic();a=run_boxes(args.budget,False);b=run_boxes(args.budget,True)
    for name,v in [('energy',a),('combined',b)]:print(name,json.dumps(v),flush=True)
    print('box elapsed:',time.monotonic()-t,flush=True)
    pathlib.Path(__file__).with_name('c57b_r4_results.json').write_text(json.dumps({'budget':args.budget,'energy':a,'combined':b},indent=2))
