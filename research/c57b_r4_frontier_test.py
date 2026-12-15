#!/usr/bin/env python3
"""Probe selected actual unresolved projected boxes. Heuristic search, exact acceptance."""
import gzip,json,pathlib,numpy as np
from fractions import Fraction as Q
from math import isqrt
from c57b_r3 import C,Z,l2_tail_sq,tail
from c57b_r4_local import verify
p=pathlib.Path(__file__).parent
with gzip.open(p/'c57b_r4_log_frontier.json.gz','rt') as f:data=json.load(f)
D=data['D'];boxes=data['pending']; K=np.array(data['K']);a=np.asarray(boxes,dtype=float)/D
score=((a[:,:,1]-a[:,:,0])/2*.6**K).sum(axis=1)
ids=np.argsort(score,kind='stable')[:128];results=[];best=-1
for idx in ids:
    box=boxes[int(idx)];mid=[Q(x+y,2*D) for x,y in box];wid=[Q(y-x,2*D) for x,y in box]
    p0=[Z,C(1),Z,C(mid[0])]+[C(mid[i],mid[i+1]) for i in range(1,len(mid),2)]
    eps=[Q(0)]*3+[wid[0]]+[wid[i]+wid[i+1] for i in range(1,len(mid),2)]
    coeff=np.array([complex(float(x),float(y)) for x,y in p0]);candidates=[]
    for r in map(Q,['.56','.60','.64','.68','.72','.76']):
        n=len(p0)-1;e2=min(l2_tail_sq(n,r,r+(1-r)*Q(i,20)) for i in range(1,20)); E=min(float(tail(n,r)),float(e2)**.5)+sum(float(eps[k]*r**k) for k in range(3,n+1))
        z=float(r)*np.exp(2j*np.pi*np.arange(256)/256);f=np.polynomial.polynomial.polyval(z,coeff)
        for i in range(-4,5):
            for j in range(-4,5):
                c=complex(i,j)*.05;v=f-c
                if np.min(np.abs(v))<1e-10:continue
                if np.angle(np.roll(v,-1)/v).sum()/(2*np.pi)<.5:continue
                m=float(np.min(np.abs(v)))-E
                best=max(best,m)
                if m>.52:candidates.append((m,r,C(Q(i,20),Q(j,20))))
    for m,r,c in sorted(candidates,reverse=True)[:3]:
        if verify(p0,eps,r,c,Q(13,25),256):results.append({'index':int(idx),'r':str(r),'c':[str(x) for x in c]});break
out={'selected':len(ids),'certified':len(results),'best_heuristic_clearance':best,'results':results,'note':'No inference from failure; only exact successful verify calls certify.'}
print(out);(p/'c57b_r4_frontier_test.json').write_text(json.dumps(out,indent=2))
