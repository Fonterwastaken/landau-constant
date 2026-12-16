#!/usr/bin/env python3
"""R26 exact independent rank-one moment coefficient caps.
No scipy or floating-point acceptance; all dual weights nonnegative.
"""
from fractions import Fraction as Q
from c57b_r15_pde import cv,log,S
from functools import lru_cache
import json,argparse
from pathlib import Path
N=16
V=[(j+1)*(N+1-j) for j in range(N+1)]
norm=sum(v*v for v in V)
corr=[Q(sum(x*y for x,y in zip(V,V[k:])),norm) for k in range(1,N+1)]
W={
3:[[495,10000,77878622705],[765,4500,4717678002],[855,0,951239978],[900,-2500,334930480],[930,-4500,169555157],[945,-5500,113573079],[945,8000,25157436],[960,-6750,5857907],[960,7750,13081297],[975,-7500,46464389],[975,-7250,46707827],[990,-9000,36744041],[990,9250,9538865]],
4:[[675,10000,39843454295],[810,6250,4368036783],[825,5750,3588427243],[885,1750,1723200272],[900,500,339394467],[915,-750,101016589],[930,-2000,714759416],[960,-4750,134710866],[960,-4500,230326984],[975,-7000,226168486],[975,9000,19989484],[990,-9000,34572914],[990,-8750,36696539]],
5:[[780,10000,23963819545],[840,7500,1847887538],[855,6750,8840421914],[900,3250,1557014445],[915,2000,1546989946],[930,250,125659182],[945,-1250,1002471800],[960,-3750,447673382],[975,-5250,294958159],[975,-5000,520331],[990,-9000,60859978],[990,-8750,39234829],[990,-7250,181719932],[990,9250,11308758]]}
TARGET={3:Q(2902,1000),4:Q(3979,1000),5:Q(4742,1000)}
def req(c,m):
 if not c:raise ValueError(m)
def row(n,si,ci):
 s=Q(si,1000);c=Q(ci,10000);terms=[Q(1),c]
 for k in range(2,N+1):terms.append(2*c*terms[-1]-terms[-2])
 return [corr[k-1]*s**(n*k)*terms[k] for k in range(1,N+1)]
@lru_cache(None)
def verify(n):
 req(n in W and __debug__,'degree')
 req((-2*log(cv(1-Q(99,100)**2))/Q(99,100)**(n*N)).h<22*S,'universal coarse coefficient cap')
 v=[Q(-1)]+[Q(0)]*(N-1);rhs=Q(0)
 for si,ci,m in W[n]:
  req(all(type(x) is int for x in (si,ci,m)) and 0<si<1000 and abs(ci)<=10000 and m>=0,'dual row')
  z=Q(m,10**10);rhs+=z*Q((-log(cv(1-Q(si,1000)**2))).h,S)
  v=[x+z*y for x,y in zip(v,row(n,si,ci))]
 ans=rhs+22*sum(map(abs,v))
 req(ans<TARGET[n],'strict cap')
 return ans
@lru_cache(None)
def limits():
 out={n:verify(n) for n in (3,4,5)}
 print('R26 MOMENT CAPS PASS',[(n,float(v),len(W[n])) for n,v in out.items()],flush=True)
 return TARGET[3],TARGET[4],TARGET[5]
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--output',required=True);a=p.parse_args()
 limits()
 out=[{'n':n,'exact_upper':str(verify(n)),'decimal':float(verify(n)),'safe_upper':str(TARGET[n]),'rows':len(W[n])} for n in W]
 Path(a.output).write_text(json.dumps(out,indent=2))
