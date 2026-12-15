import gzip,json,numpy as np
from pathlib import Path
from c57b_r3 import l2_tail_sq
from fractions import Fraction as Q
p=Path(__file__).parent
with gzip.open(p/'c57b_r4_log_frontier.json.gz','rt') as f:d=json.load(f)
a=np.array(d['pending'])/d['D']; mid=a.mean(axis=2);wid=(a[:,:,1]-a[:,:,0])/2
K=np.array(d['K']); t=np.arange(128)*2*np.pi/128
for r in [.55,.58,.60,.62,.65,.68,.70,.72,.75,.80]:
 V=np.array([r**k*(np.cos((k-1)*t) if i==0 or i%2 else -np.sin((k-1)*t)) for i,k in enumerate(K)])
 e=min(float(l2_tail_sq(8,Q(str(r)),Q(str(s))))**.5 for s in np.linspace(r+.01,.99,30))
 lo=r+mid@V-wid@abs(V)-e
 print(r,lo.min(axis=1).max(),(lo.min(axis=1)>.52).sum(),flush=True)
