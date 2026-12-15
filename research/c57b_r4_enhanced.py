#!/usr/bin/env python3
"""R4 second pruning pass: tighter derivative-tail energy, rational directions,
weighted central box and checkpoint. All decisions exact; no universal bound."""
import c57b_r4 as m
from fractions import Fraction as Q
from math import isqrt
import json,gzip,pathlib,time
from c57b_r3 import C,mul,scale,sq,dtail,l2_tail_sq
N,D,S,K=m.N,m.D,m.S,m.K
newrows=[]
pts=[(4,0,4),(0,4,4),(-4,0,4),(0,-4,4),(3,4,5),(-3,4,5),(3,-4,5),(-3,-4,5),(6,0,6),(0,6,6),(-6,0,6),(0,-6,6),(3,0,3),(-3,0,3),(0,3,3),(0,-3,3)]
dirs=[(Q(1),Q(0)),(Q(-1),Q(0)),(Q(0),Q(1)),(Q(0),Q(-1))]+[(Q(x,5),Q(y,5)) for x,y in [(3,4),(-3,4),(3,-4),(-3,-4),(4,3),(-4,3),(4,-3),(-4,-3)]]
for a,b,c in pts:
    z=C(Q(a,10),Q(b,10));t=Q(c,10);powers=[C(1)]
    for i in range(1,N):powers.append(mul(powers[-1],z))
    vec=[scale(powers[2],3)]
    for k in range(4,N+1):
        x,y=scale(powers[k-1],k);vec.extend([(x,y),(-y,x)])
    assert sq(z)==t*t
    e2=min((1/(1-s*s)**2-1)*(t/s)**(2*N)/(1-(t/s)**2) for s in [t+(1-t)*Q(i,20) for i in range(1,20)])
    tail=min(dtail(N,t),Q(isqrt(m.ceilq(e2*S*S))+1,S))
    for dx,dy in dirs:
        assert dx*dx+dy*dy==1
        v=[dx*x+dy*y for x,y in vec]
        w=[m.floor(S*x) for x in v]
        rhs=m.ceilq(S*D*(1/(1-t*t)+tail-dx))+sum(m.hiabs(ab) for ab in m.root)
        newrows.append((w,rhs))
m.rows=newrows
best=None
for r in map(Q,['.55','.56','.57','.58','.59','.60','.61','.62','.63','.64','.65','.66','.67','.68','.69','.70']):
    e2=min(l2_tail_sq(N,r,r+(1-r)*Q(i,20)) for i in range(1,20))
    e=Q(isqrt(m.ceilq(e2*S*S))+1,S)
    budget=r-Q(13,25)-e
    if budget<=0:continue
    for kappa in map(Q,['.80','.90','.95','.98','.99']):
        b0=min(D//3,m.floor(kappa*budget*D/(11*r**3)))
        h=[min(7*D//5,m.floor(kappa*budget*2*D/(11*Q(283,200)*r**k))) for k in range(4,N+1)]
        box=((0,b0),)+tuple((-x,x) for x in h for _ in range(2))
        if m.certify(box) and (best is None or m.volume(box)>m.volume(best)):best=box
assert best and m.certify(best)
from collections import Counter
from heapq import heappush,heappop
current=list(m.root);heap=[];serial=0
for j,(a,b) in enumerate(best):
    x,y=current[j]
    if x<a:
        child=current.copy();child[j]=(x,a);heappush(heap,(-m.volume(child),serial,tuple(child)));serial+=1;current[j]=(a,y)
    if b<y:
        child=current.copy();child[j]=(b,y);heappush(heap,(-m.volume(child),serial,tuple(child)));serial+=1;current[j]=(current[j][0],b)
assert tuple(current)==best
counts=Counter(certified=1);totals=Counter(certified=m.volume(best))
assert sum(-x[0] for x in heap)+totals['certified']==m.ROOTVOL
import argparse
ap=argparse.ArgumentParser();ap.add_argument('--budget',type=int,default=30000);ap.add_argument('--log-moments',action='store_true');args=ap.parse_args()
logrows=[]; moment4=[]
for s in map(Q,['.60','.65','.70','.75','.80','.85']):
    x=s*s
    b0=sum(x**j/j for j in range(1,81))+x**81/(81*(1-x))
    b=Q(m.ceilq(b0*10**8),10**8)
    logrows.append((m.floor(S*9*s**4),m.floor(S*16*s**6),m.ceilq(S*D*D*4*b*b)))
    shift=Q(9,2)*(1/b-1)
    cap=2*b/s**4
    moment4.append((shift,cap,Q(9,2)/b))
def log_reject(box):
    a=m.loabs(box[0])**2;v=m.loabs(box[1])**2+m.loabs(box[2])**2
    for w1,w2,rhs in logrows:
        if w1*a+w2*v>rhs:return True
    a0=Q(a,D*D);a1=Q(m.hiabs(box[0])**2,D*D)
    for shift,cap,c in moment4:
        low=Q(5*box[3][0],D)+min(shift*a0,shift*a1)
        high=Q(5*box[3][1],D)+max(shift*a0,shift*a1)
        re=0 if low<=0<=high else min(abs(low),abs(high))
        im=Q(5*m.loabs(box[4]),D)
        upper=cap-c*a0
        if upper<0 or re*re+im*im>upper*upper:return True
    return False
t0=time.monotonic()
for _ in range(args.budget):
    if not heap:break
    neg,_,b=heappop(heap);v=-neg
    why=('log_moment' if args.log_moments and log_reject(b) else m.reject(b,True))
    if why:counts[why]+=1;totals[why]+=v;continue
    if m.certify(b):counts['certified']+=1;totals['certified']+=v;continue
    children=m.split(b)
    if children is None:counts['terminal']+=1;totals['terminal']+=v;continue
    counts['split']+=1
    for c in children:heappush(heap,(-m.volume(c),serial,c));serial+=1
counts['pending']=len(heap);totals['pending']=sum(-x[0] for x in heap)
assert sum(totals.values())==m.ROOTVOL
result={'budget':args.budget,'rows':len(newrows),'log_moments':args.log_moments,'counts':dict(counts),'volume_percent':{k:float(Q(v*100,m.ROOTVOL)) for k,v in totals.items()},'exact_volume_units':dict(totals),'root_volume':m.ROOTVOL,'central':[[str(Q(a,D)),str(Q(b,D))] for a,b in best],'seconds':time.monotonic()-t0}
print(json.dumps(result),flush=True)
p=pathlib.Path(__file__).parent
(p/('c57b_r4_log_results.json' if args.log_moments else 'c57b_r4_enhanced_results.json')).write_text(json.dumps(result,indent=2))
with gzip.open(p/('c57b_r4_log_frontier.json.gz' if args.log_moments else 'c57b_r4_frontier.json.gz'),'wt') as f:json.dump({'D':D,'K':K,'result':result,'pending':[b for _,_,b in heap]},f)
