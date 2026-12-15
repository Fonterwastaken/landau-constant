#!/usr/bin/env python3
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'research'))
from c57b_r6_dual import *
with gzip.open(P/'c57b_r5_focus_frontier.json.gz','rt') as f:d=json.load(f)
D,K=d['D'],d['K'];orig=np.array(d['pending'],dtype=np.int64);a,alive,_,_=contract(orig,D,K,1)
certs=json.loads((P/'c57b_r6_certificates.json').read_text());dual=json.loads((P/'c57b_r6_dual_witnesses.json').read_text());seen=set()
for v in certs:
 i=v['id'];assert alive[i] and i not in seen;seen.add(i)
 assert shifted_check(a[i],D,K,Q(v['r']),tuple(map(Q,v['center'])))
for v in dual:
 i=v['id'];assert alive[i] and i not in seen;seen.add(i)
 r=Q(v['r']);cx,cy=map(Q,v['center']);M=48;w,gap=setup(max(K),K,r,M);rows=tangent_rows(a[i],D,K)
 threshold=ce((Q(13,25)-r+gap+(abs(cx)+abs(cy))/(2*M*M))*D*T)+2*D*len(K)
 assert len(v['multipliers'])==4*M
 for row,m,(x,y) in zip(w.T.tolist(),v['multipliers'],directions(M)):
  assert lower_dual(a[i],row,rows,m,10**12)>threshold+ce(D*T*(cx*x+cy*y))
assert len(seen)==1908
reject=sum(map(vol,orig[~alive]));cv=sum(vol(orig[i]) for i in seen);pv=sum(map(vol,orig))-reject-cv
print('Replayed',len(certs),'directional and',len(dual),'dual certificates')
print('Pending cells:',int(alive.sum())-len(seen),'remaining original box volume percent:',float(Q(pv*100,d['result']['root_volume'])))
