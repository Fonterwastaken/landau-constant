#!/usr/bin/env python3
"""Independent integer replay of R7 witnesses (conditional on R6 soundness)."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'research'))
from c57b_r7 import *
from collections import defaultdict

def main():
 d,old,ids,b=load();D,K=d['D'],d['K'];b,alive,_,_=contract(b,D,K,3);ix=np.flatnonzero(alive);alive[ix]&=~schur(b[ix],D)
 witnesses=json.loads((P/'c57b_r7_certificates.json').read_text());groups=defaultdict(list);seen=set()
 for v in witnesses:
  i=int(np.searchsorted(ids,v['id']));assert ids[i]==v['id'] and alive[i] and i not in seen;seen.add(i);groups[(Q(v['r']),v['M'])].append((i,v['center']))
 for (r,M),group in groups.items():
  w,gap=setup(max(K),K,r,M);rows=w.T.tolist();uv=list(directions(M));threshold=ce((Q(13,25)-r+gap)*D*T)+2*D*len(K)
  for i,center in group:
   x,y=map(Q,center);extra=ce((abs(x)+abs(y))*D*T/(2*M*M));box=b[i].tolist()
   for row,(u,v) in zip(rows,uv):
    lower=sum(min(l*a,h*a) for (l,h),a in zip(box,row));assert lower>threshold+extra+ce(D*T*(x*u+y*v))
  print(r,len(group),'passed',flush=True)
 stats=json.loads((P/'c57b_r7_results.json').read_text());assert len(seen)==stats['certified']==6798
 assert int(alive.sum())-len(seen)==stats['pending']==119952
 assert int((~alive).sum())==stats['rejected']==11868
 print('R7 exact integer replay passed for all',len(seen),'certificates.')
if __name__=='__main__':main()
