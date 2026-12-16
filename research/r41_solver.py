#!/usr/bin/env python3
"""R41: asymmetric rational probe catalogs with exact weighted energy caps.
All accepted leaves use outward rational/integer arithmetic; replay disables hints.
"""
import argparse,json,runpy,time
from pathlib import Path
from fractions import Fraction as Q
from math import isqrt,cos,sin,pi,hypot
from r27_moment_caps import limits
from r28_fast_table import table as fast_table
from functools import lru_cache
import numpy as np
B=runpy.run_path(str(Path(__file__).with_name('r21_gu_cover.py')))['main'].__globals__
I=B['I'];S=B['S'];cv=B['cv'];hull=B['hull'];log=B['log'];ceil=B['ceil'];req=B['req']
PI=B['PI'];TAU=B['TAU'];T=B['T'];DS=B['DS'];RS=B['RS'];CS=B['CS'];FS=B['FS'];BS=B['BS']
lower=B['lower'];upper=B['upper']
SEP=Q(3,10);KAP=Q(231,10000)
SPECS=[(Q(9,10),18),(Q(92,100),24),(Q(92,100),26),(Q(9,10),22),
       (Q(93,100),28),(Q(925,1000),27),(Q(89,100),20),(Q(9,10),26)]
BANK=[(Q(a,1000),Q(b,1000),Q(c,1000)) for a,b,c in [
 (900,250,500),(900,260,500),(900,240,500),(900,220,500),
 (600,270,500),(900,280,500),(900,300,500),(600,240,400),
 (900,250,0),(900,270,0),(0,260,500),(900,230,500),
 (800,0,-500),(900,180,500),(900,160,400),(900,120,200),
 (900,100,0),(700,150,300),(900,200,580),(700,220,500),
 (900,0,-700),(1000,0,-350),(600,0,-500),(700,100,100)]]
R=D=CHANNELS=IX=CL=FOUR=WEIGHTS=A0=A1=None
def conv(p,q):
 return [sum((p[i]*q[n-i] for i in range(n+1)),Q(0)) for n in range(7)]
def caps(r,M):
 # Gu's log-cover Fourier coefficient bounds at specified radii.
 L3,L4,L5=limits()
 p=[Q(0),Q(1,2),Q(0),Q(1,24),L3/64,(Q(7,30)+L4/5)/32,(Q(5,12)*L3+L5/6)/64]
 pw=[Q(1)]+[Q(0)]*6;E=[Q(0)]*4
 req(7*(7-3)>=M,'negative tail row sums')
 for k in range(1,5):
  pw=conv(p,pw)
  ns=list(range(k+2,7))
  b={n:r**n*pw[n] for n in ns}
  for j in range(4):
   old=Q(0)
   diag={n:Q(1)-Q(n*n,M) for n in ns}
   for n in ns:
    w=diag[n]
    if j:
     w+=(abs(M-n*(n+j))+(abs(M-n*(n-j)) if n-j>=k+2 else 0))/Q(2*M)
    old+=max(w,Q(0))*b[n]**2
   if j:
    for n in ns:
     m=n+j;w=abs(1-Q(n*m,M))/2
     if m>6:
      diag[n]+=w
     elif b[n] and b[m]:
      # Unequal Young inequality, exact even when the caps differ greatly.
      diag[n]+=w*b[m]/b[n]
      diag[m]+=w*b[n]/b[m]
   new=sum((max(diag[n],Q(0))*b[n]**2 for n in ns),Q(0))
   E[j]+=min(old,new)/k
 K=r*r/(4*M);x=r*r/4;U=1-x
 base=-log(cv(U))-K*(U**-2-1)
 bounds=[]
 for j in range(4):
  c=base+E[j]
  if j in (2,3):
   Sj=x/U-(x*(1+x)/U**3+j*x/U**2)/M
   cj=p[j+1]
   c+=r**j*((j+1)*cj+2*cj*abs(Sj))
  bounds.append(Q((TAU*c).h,S))
 top=2*A0/(A0*A0-r*r);cap=log(cv(top))-K*(top*top-1)
 Hmin=(A0-r)*(1-log(cv(A0-r)))
 req(cap.l>0 and (2*K/Hmin**2).h<S,'positive monotone clipped cusp')
 return K,bounds,Q(cap.l,S)
@lru_cache(maxsize=DS+128)
def radial_terms(d2):
 dist=cv(d2).sqrt();H=dist*(1-log(dist))
 return -log(H),1/H**2-1
@lru_cache(maxsize=512)
def angle_min(lo,hi):
 return B['angular_min'](IX,CL,lo,hi)
@lru_cache(maxsize=64)
def thresholds(lim):
 return tuple((v*BS*FS).numerator//(v*BS*FS).denominator for v in lim)
def setup(target,count,slab,denom=400):
 global R,D,CHANNELS,IX,CL,FOUR,WEIGHTS,A0,A1
 R=2*Q(target);req(Q(104,100)<=R<=Q(106,100),'target range')
 c=1-SEP**2/2;req((1-c)/(1+c)<KAP,'cosine pair cap')
 req(type(denom) is int and denom in (200,400,800,1600),'stratum denominator')
 A0=1+Q(slab,denom);A1=min(R,A0+Q(1,denom))
 radial_terms.cache_clear();angle_min.cache_clear();thresholds.cache_clear();cached_prof.cache_clear()
 req(1<=A0<A1<=R,'nearest-point slab')
 D=ceil((R-A0)/(1-KAP)*RS)
 IX=np.arange(T,dtype=np.int64)
 co=[B['cosp'](i) for i in range(T)]
 CL=np.array([max(-CS,lower(v,CS)) for v in co],dtype=np.int64)
 fl=np.array([max(-FS,lower(v,FS)) for v in co],dtype=np.int64)
 fh=np.array([min(FS,upper(v,FS)) for v in co],dtype=np.int64)
 FOUR=[]
 for j in (1,2,3):
  a=(j*IX)%T;b=(j*(IX+1))%T;sa=(a-T//4)%T;sb=(b-T//4)%T
  FOUR.append((fl[sb]-fh[sa],fh[sb]-fl[sa],fl[a]-fh[b],fh[a]-fl[b]))
 # Exact lower panel integrals for 1, 1+-cos(j u), 1+-sin(j u).
 # Weight integral is nonnegative even if interval enclosure crosses zero.
 base=lower(TAU,FS)//T
 WEIGHTS=[(0,np.full(T,base,dtype=np.int64))]
 for j,(a,b,c,d) in enumerate(FOUR,1):
  for w in (a,-b,c,-d):
   WEIGHTS.append((j,np.maximum(0,base+w//j)))
 CHANNELS=[]
 for ratio,M in SPECS[:count]:
  r=Q(int(ratio*A0*RS),RS);req(0<r<A0,'exact scaled radius')
  try:K,lim,cap=caps(r,M)
  except ValueError as exc:
   if str(exc)!='positive monotone clipped cusp':raise
   print('SKIP INVALID ENERGY',str(r),M,flush=True);continue
  a=fast_table(A0,r,K,cap,DS,BS)
  req(T*int(a.max())*max(int(np.abs(w).max()) for row in FOUR for w in row)<2**63,'dot range')
  req(T*int(a.max())*max(int(w.max()) for j,w in WEIGHTS)<2**63,'weight range')
  req(2*2000000*1000000*CS<2**63 and (2000000+1000000)**2*DS+RS**2<2**63,'distance range')
  CHANNELS.append((r,M,K,lim,a))
  print('ENERGY',str(r),M,[float(x) for x in lim],float(cap),flush=True)
 req(bool(CHANNELS),'no valid energy channels')
 for a,b,c in BANK:
  req(a*a*Q(D,RS)**2+(abs(b)+abs(c)*(B['PI_HI']/2-SEP/2+2*B['PI_HI']/T))**2<R*R,'probe inside disk')
@lru_cache(maxsize=1536)
def cached_prof(idx,rad,lo,hi):
 r,M,K,lim,bt=CHANNELS[idx]
 req(rad>=A0*RS,'radius')
 if Q(rad,RS)>=1+r:return np.zeros(T,dtype=np.int64)
 req(rad<=2000000,'radius range')
 cs=angle_min(lo,hi);rr=int(r*RS)
 d=rad*rad+rr*rr-(2*rad*rr*cs)//CS
 idx=np.clip((d*DS+RS**2-1)//RS**2,0,DS)
 return bt[idx]
def score(ch,v):
 lim=ch[3];J0=int(v.sum())*lower(TAU,FS)//T;scale=BS*FS
 cut=thresholds(tuple(lim))
 if J0>cut[0]:return Q(J0,scale)/lim[0]-1
 for j,(a,b,c,d) in enumerate(FOUR,1):
  re=max(0,int(v@a),-int(v@b));im=max(0,int(v@c),-int(v@d))
  value=J0+isqrt(re*re+im*im)//j
  if value>cut[j]:return Q(value,scale)/lim[j]-1
 return Q(0)
def profiles(box,p,q,v=None):
 hl,hh,dl,dh=box
 for idx in range(len(CHANNELS)):
  z=np.maximum(cached_prof(idx,p,-hh,-hl),cached_prof(idx,q,T//2+hl,T//2+hh))
  if v is not None:z=np.maximum(z,cached_prof(idx,*v))
  yield z
def test_profiles(vs):
 # Only construct the later channels if all earlier ones fail.
 # Joint survivors retain all channels; excluded witnesses need none.
 out=[]
 for ch,v in zip(CHANNELS,vs):
  z=score(ch,v)
  if z>0:return z,None
  out.append(v)
 req(len(out)==len(CHANNELS),'complete profile vector')
 return Q(0),out
def maxscore(vs):
 return test_profiles(vs)[0]
def sharp_m(d):
 # From exact opposite-cone disk, m(m-R)<=KAP*d*(R-d)
 # if m>=R. This upper bound also covers m<R.
 return R+KAP*d*(1-d/R)
def endpoint_caps(box):
 dl,dh=Q(box[2],RS),Q(box[3],RS)
 return min(A1+2*dh,sharp_m(dh)+dh),min(A1,sharp_m(dl)-dl)
GEOM_FILTER=lambda box,p,q,w:False
JOINT_FILTER=lambda box,probe,A,C,vs:False
DISK_TELEMETRY={}
def infeasible(box):
 p,q=endpoint_caps(box)
 return q<A0 or p<A0+2*Q(box[2],RS) or GEOM_FILTER(box,p,q,None)
def pair(box):
 p,q=endpoint_caps(box)
 return profiles(box,ceil(p*RS),ceil(q*RS))
def radius_bound(box,side,probe,tl,th):
 hl,hh,dl,dh=box
 if isinstance(probe,tuple):
  x=cv(probe[0]);y=cv(probe[1])
  req(probe[0]**2+probe[1]**2<R*R,'constant probe inside disk')
 else:
  a,b,c=BANK[probe]
  h=TAU*hull(Q(hl,T),Q(hh,T));d=hull(Q(dl,RS),Q(dh,RS))
  x=a*d;y=side*b-c*h
 cs=B['cosint'](tl,th);sn=B['cosint'](tl-T//4,th-T//4);p=x*cs+y*sn
 # The perpendicular projection removes one dependency loss in the disk root.
 t=-x*sn+y*cs;arg=R*R-t**2
 req(arg.h>=0,'probe projection')
 z2=p+I(arg.h,arg.h).sqrt()
 Z=min(2*R,Q((p+(R*R-x**2-y**2+p**2).sqrt()).h,S),
       Q(z2.h,S),R+Q((x**2+y**2).sqrt().h,S))
 return Z
def envelope_at(box,tl,th,Z):
 hl,hh,dl,dh=box
 # q is the nearer endpoint at pi+h. A point outside its SEP cone
 # must have radius >=m+d by the choice of the other endpoint.
 eps=ceil(Q((cv(SEP)/TAU*T).h,S));lo=tl-(T//2+hh);hi=th-(T//2+hl)
 near=any(lo<=k*T+eps and hi>=k*T-eps for k in range(-2,3))
 mmin=A0+Q(dl,RS);pmax,qmax=endpoint_caps(box)
 if Z<A0:return None
 if near:
  p=min(pmax,Z+2*Q(dh,RS));q=min(qmax,Z)
 else:
  if Z<mmin+Q(dl,RS):return None
  p=min(pmax,Z);q=min(qmax,Z-2*Q(dl,RS))
 if min(p,q,Z)<A0 or GEOM_FILTER(box,p,q,(Z,tl,th)):return None
 return profiles(box,ceil(p*RS),ceil(q*RS),(ceil(Z*RS),tl,th))
def point(box,side,probe,tl,th):
 return envelope_at(box,tl,th,radius_bound(box,side,probe,tl,th))
def single_scan(box,probe,side,budget=10000):
 stack=[(-T//2,T//2)];n=0;worst=None
 while stack:
  if n>=budget:return False,n,None,None
  l,u=stack.pop();n+=1
  v=point(box,side,probe,l,u)
  if v is None:continue
  z=maxscore(v)
  if z>0:
   worst=z if worst is None else min(worst,z);continue
  if u-l<=1:return False,n,None,(l,u)
  m=(l+u)//2;stack.extend([(m,u),(l,m)])
 return True,n,worst,None
def single_replay(box,probe,side,budget=10000):
 return single_scan(box,probe,side,budget)[:3]
def adaptive_center(box,maxiter=12):
 # Float polygon clipping proposes centers ONLY. A leaf is accepted
 # solely by single_scan over its full angle domain with rational x,y.
 poly=[(-.35,-.35),(.35,-.35),(.35,.35),(-.35,.35)]
 h=(box[0]+box[1])*pi/T;d=(box[2]+box[3])/(2*RS)
 x,y=.8*d,.5*h;n=0;seen=set()
 for _ in range(maxiter):
  center=(Q(round(x*1000000),1000000),Q(round(y*1000000),1000000))
  if center in seen or sum(t*t for t in center)>=R*R:break
  seen.add(center)
  ok,c,m,failed=single_scan(box,center,1,budget=1200);n+=c
  if ok:return center,n,m
  if failed is None:break
  l,u=failed
  lo=int(A0*RS)-1;hi=int((R+Q(1,2))*RS)
  for _ in range(13):
   mid=(lo+hi)//2
   v=envelope_at(box,l,u,Q(mid,RS));n+=1
   if v is None or maxscore(v)>0:lo=mid
   else:hi=mid
  t=(l+u)*pi/T;z=lo/RS
  px,py=z*cos(t),z*sin(t)
  nx,ny=px-float(center[0]),py-float(center[1])
  norm=hypot(nx,ny)
  if norm<1e-8:break
  nx/=norm;ny/=norm
  cap=nx*px+ny*py-float(R)-.001
  out=[]
  for a,b in zip(poly,poly[1:]+poly[:1]):
   fa=nx*a[0]+ny*a[1]-cap;fb=nx*b[0]+ny*b[1]-cap
   if fa<=0:out.append(a)
   if (fa<0<fb) or (fb<0<fa):
    v=fa/(fa-fb);out.append((a[0]+v*(b[0]-a[0]),a[1]+v*(b[1]-a[1])))
  poly=out
  if not poly:break
  x=sum(a for a,b in poly)/len(poly);y=sum(b for a,b in poly)/len(poly)
 return None,n,None
def shared_single(box,choices,budget=5000):
 # In an angular interval, increasing Z weakens every conditional
 # endpoint and witness radius bound. An exclusion at Z therefore
 # excludes any probe with a smaller outer disk radius there.
 active={(i,side) for i in choices for side in (1,-1)}
 stack=[(-T//2,T//2,tuple(sorted(active)))];n=0
 while stack and active and n<budget:
  l,u,ids=stack.pop()
  ids=[x for x in ids if x in active]
  if not ids:continue
  rows=sorted((radius_bound(box,s,i,l,u),i,s) for i,s in ids)
  # Binary search largest excluded Z; an accepted exclusion is exact.
  lo=-1;hi=len(rows)
  while hi-lo>1:
   m=(lo+hi)//2;Z,i,s=rows[m]
   v=envelope_at(box,l,u,Z);n+=1
   if v is None or maxscore(v)>0:lo=m
   else:hi=m
  rem=tuple((i,s) for _,i,s in rows[lo+1:])
  if not rem:continue
  if u-l<=1:active.difference_update(rem)
  else:
   m=(l+u)//2;stack.extend([(m,u,rem),(l,m,rem)])
 if stack or not active:return None,n,None
 # Replay the winning probe alone, so the certificate is independent
 # of the shared search and its monotonicity optimization.
 for i,s in sorted(active):
  ok,c,z=single_replay(box,i,s);n+=c
  if ok:return (i,s),n,z
 return None,n,None
def third_witness(box,va,vb,choices,budget=1500):
 # The actual configuration in this joint cell must cover every
 # additional probe. Choose one BEFORE its unknown witness angle.
 # It may coincide with either of the first two witnesses.
 fixed=[np.maximum(x,y) for x,y in zip(va,vb)]
 n=0
 for probe,side in choices:
  stack=[(-T//2,T//2)];worst=None;ok=True
  while stack:
   if n>=budget:return False,n,None
   l,u=stack.pop();n+=1
   v=point(box,side,probe,l,u)
   if v is None:continue
   z=maxscore(np.maximum(x,y) for x,y in zip(fixed,v))
   if z>0:
    worst=z if worst is None else min(worst,z);continue
   if u-l<=1:ok=False;break
   m=(l+u)//2;stack.extend([(m,u),(l,m)])
  if ok:return True,n,worst
 return False,n,None
def half_test(A,C):
 # A and C are complete possible-angle covers after single-point
 # screening. Use independently minimized weighted integrals on
 # disjoint halves; each includes the conditional endpoint bounds.
 scale=BS*FS
 for idx,ch in enumerate(CHANNELS):
  for cut in (0,-T//12,T//12,-T//6,T//6):
   sel=((IX-cut)%T)<T//2
   for j,w in WEIGHTS:
    wa=w[sel];wb=w[~sel]
    a=min(int(v[idx][sel]@wa) for _,_,v in A)
    b=min(int(v[idx][~sel]@wb) for _,_,v in C)
    z=Q(a+b,scale)/ch[3][j]-1
    if z>0:return z
 return None
FAIL_ANGLES={}
FAST_SEARCH=False
DO_THIRD=True
LAST_PROBE=None
def check_probe(box,probe,angle_width=8,joint_budget=5000):
 # The angle partitions are reconstructed in replay, not trusted.
 # For each of the two probes all possible witnesses are covered.
 count=0;single=0;inf=0;wmin=None;survivors=[]
 # Search-only rejection on a previously difficult pair of narrow
 # angular cells. Never accepts a leaf; replay disables this shortcut.
 if FAST_SEARCH and not DO_THIRD and probe in FAIL_ANGLES:
  l,u,s,t=FAIL_ANGLES[probe]
  va=point(box,1,probe,l,u);vb=point(box,-1,probe,s,t);count+=2
  if va is not None and vb is not None:
   a=list(va);b=list(vb)
   if maxscore(np.maximum(x,y) for x,y in zip(a,b))<=0:
    return False,'hint',count,None
 for side in (1,-1):
  stack=[(-T//2,T//2)];A=[]
  while stack:
   l,u=stack.pop();count+=1;v=point(box,side,probe,l,u)
   if v is None:inf+=1;continue
   z,v=test_profiles(v)
   if z>0:
    single+=1;wmin=z if wmin is None else min(wmin,z);continue
   if u-l<=angle_width:A.append((l,u,v))
   else:
    m=(l+u)//2;stack.extend([(m,u),(l,m)])
  if not A:return True,'single',count,wmin
  survivors.append(A)
 A,C=survivors
 # The expensive disjoint-half calculation is a fallback, not the
 # default: the hierarchical maximum is usually much cheaper.
 def half_fallback(kind,n):
  z=half_test(A,C)
  if z is not None:return True,'halves',count+n,z if wmin is None else min(z,wmin)
  return False,kind,count+n,None
 # Hierarchical Cartesian cover: every member of a family dominates its
 # componentwise minimum. An entire rectangle can therefore close at once.
 class Family:
  def __init__(self,items):
   req(bool(items),'nonempty family')
   self.items=items
   self.v=[x.copy() for x in items[0][2]]
   for item in items[1:]:
    for x,y in zip(self.v,item[2]):np.minimum(x,y,out=x)
   self.parts=None
  def rank(self):
   return len(self.items),self.items[-1][1]-self.items[0][0]
  def split(self,side):
   nonlocal wmin,count
   if self.parts is not None:return self.parts
   if len(self.items)>1:
    m=len(self.items)//2;self.parts=[Family(self.items[:m]),Family(self.items[m:])]
   else:
    l,u,_=self.items[0]
    req(u-l>1,'angular split')
    m=(l+u)//2;self.parts=[]
    for x,y in ((l,m),(m,u)):
     count+=1;v=point(box,side,probe,x,y)
     if v is None:continue
     z,v=test_profiles(v)
     if z>0:
      wmin=z if wmin is None else min(wmin,z);continue
     self.parts.append(Family([(x,y,v)]))
   return self.parts
 stack=[(Family(A),Family(C))];n=0
 while stack:
  a,b=stack.pop();n+=1
  if n>joint_budget:return half_fallback('budget',n)
  vs=[np.maximum(x,y) for x,y in zip(a.v,b.v)]
  z=maxscore(iter(vs))
  if z>0:
   wmin=z if wmin is None else min(wmin,z);continue
  if len(a.items)<=2 and len(b.items)<=2 and JOINT_FILTER(box,probe,a.items,b.items,vs):continue
  if max(a.rank(),b.rank())<=(1,1):
   choices=[(12,1),(13,1),(14,1),(15,1),(16,1),(17,1),(20,1),(21,1),(22,1),(23,1),(13,-1),(15,-1)]
   l,u,_=a.items[0];s,t,_=b.items[0]
   FAIL_ANGLES[probe]=(l,u,s,t)
   ok,c,z=third_witness(box,a.v,b.v,choices) if DO_THIRD else (False,0,None)
   count+=c
   if ok:
    if z is not None:wmin=z if wmin is None else min(wmin,z)
    continue
   return half_fallback('angle',n)
  if a.rank()>=b.rank():
   stack.extend((x,b) for x in a.split(1))
  else:
   stack.extend((a,y) for y in b.split(-1))
 return True,'family',count+n,wmin

def children(box,j,m):
 req(j in (0,2) and box[j]<m<box[j+1],'split')
 a=list(box);b=list(box);a[j+1]=m;b[j]=m;return tuple(a),tuple(b)
def split(box):
 widths=[Q(box[1]-box[0],T)*Q(6284,1000),Q(box[3]-box[2],RS)]
 axes=[i for i in (0,1) if box[2*i+1]-box[2*i]>1]
 if not axes:return None
 j=2*max(axes,key=lambda i:widths[i]);m=(box[j]+box[j+1])//2
 return j,m,*children(box,j,m)
def main():
 global FAST_SEARCH,DO_THIRD,T,DS,LAST_PROBE
 p=argparse.ArgumentParser();p.add_argument('--target',default='.525');p.add_argument('--slab',type=int,required=True);p.add_argument('--channels',type=int,default=3);p.add_argument('--budget',type=int,default=3000000);p.add_argument('--output',required=True);p.add_argument('--verify');p.add_argument('--seconds',type=int,default=0);p.add_argument('--step-denom',type=int,default=400);p.add_argument('--shared',action='store_true');p.add_argument('--h-parts',type=int,default=1);p.add_argument('--h-part',type=int,default=0);p.add_argument('--hint');p.add_argument('--seed');p.add_argument('--fast-search',action='store_true');p.add_argument('--grid',type=int,choices=(4096,8192),default=4096);p.add_argument('--hessian',action='store_true');a=p.parse_args()
 req(__debug__ and 1<=a.channels<=len(SPECS),'setup')
 FAST_SEARCH=a.fast_search and not a.verify
 FAIL_ANGLES.clear();LAST_PROBE=None
 if a.grid==8192:
  T=B['T']=8192;DS=B['DS']=131072
  B['cosp'].cache_clear()
 import r40_tail,r41_probe_catalog
 r40_tail.install(__import__(__name__) if __name__!='__main__' else __import__('__main__'))
 r41_probe_catalog.install(__import__(__name__) if __name__!='__main__' else __import__('__main__'))
 if a.hessian:
  import r38_disks
  r38_disks.install(__import__(__name__) if __name__!='__main__' else __import__('__main__'))
 setup(a.target,a.channels,a.slab,a.step_denom);start=time.time()
 hh=ceil(Q(((PI/2-SEP/2)/TAU*T).h,S))
 req(1<=a.h_parts<=hh and 0<=a.h_part<a.h_parts,'angular partition')
 root=(hh*a.h_part//a.h_parts,hh*(a.h_part+1)//a.h_parts,0,D)
 stack=[root];tree=[];n=inner=0;stats={};margin=None;openb=[];last_pair=None
 old=json.loads(Path(a.verify).read_text()) if a.verify else None
 hints={}
 if a.seed:
  req(not a.hint and not old and a.grid==4096 and a.h_parts==1,'seed mode')
  prior=json.loads(Path(a.seed).read_text())
  req(Q(prior['target'])<Q(a.target) and prior['slab']==a.slab and
      list(map(Q,prior['nearest_interval']))==[A0,A1],'seed stratum')
  sr=tuple(prior['root'])
  req(sr[:3]==root[:3] and 0<sr[3]<=root[3],'seed root containment')
  req(prior.get('grid',4096)==4096 and prior.get('h_parts',1)==1 and
      prior.get('h_part',0)==0,'seed grid')
  # Validate the old tree's structure only. NONE of its leaf claims
  # are inherited. Every seed split is checked by children() again.
  todo=[sr]
  for rec in prior['tree']:
   req(bool(todo),'seed tree overrun')
   b=todo.pop();req(list(b)==rec[1],'seed tree order')
   req(rec[0] in ('s','p','i','w','v','c','o'),'seed terminal')
   if rec[0]=='s':
    l,u=children(b,rec[2],rec[3]);todo.extend([u,l])
   hints[b]=rec
  req([list(b) for b in todo]==prior['pending'],'seed frontier')
  if sr[3]<root[3]:
   hints[root]=['s',list(root),2,sr[3]]
  print('R36 SEED',str(Q(prior['target'])),len(prior['tree']),sr,root,flush=True)
 if a.hint:
  prior=json.loads(Path(a.hint).read_text())
  req(Q(prior['target'])==Q(a.target) and prior['slab']==a.slab and prior['root']==list(root),'hint identity')
  hints={tuple(row[1]):row for row in prior['tree']}
 if old:req(old.get('method')=='R41' and old.get('grid',4096)==a.grid and old.get('hessian',False)==a.hessian and old['complete'] and old['root']==list(root) and old['target']==str(Q(a.target)) and old['channels']==a.channels and old['slab']==a.slab and old['step_denom']==a.step_denom and old['h_parts']==a.h_parts and old['h_part']==a.h_part,'prior')
 while stack and inner+n<a.budget and (not a.seconds or time.time()-start<a.seconds):
  box=stack.pop()
  if old:
   req(n<len(old['tree']),'short tree');record=old['tree'][n];req(record[1]==list(box),'old box')
   if record[0]=='s':
    j,m=record[2:];l,u=children(box,j,m);stack.extend([u,l]);tree.append(record);n+=1;continue
  n+=1;rec=None;z=None
  hint=hints.get(box)
  if hint and hint[0]=='s' and not old:
   j,m=hint[2:];l,u=children(box,j,m)
   tree.append(hint);stack.extend([u,l]);continue
  if infeasible(box):rec=['i',list(box)]
  else:
   z=maxscore(pair(box))
   if z>0:rec=['p',list(box)]
   else:
    z=None
    width=max(Q(box[1]-box[0],T)*Q(6284,1000),Q(box[3]-box[2],RS))
    if old and record[0]=='w':choices=[record[2]]
    elif old and record[0] in ('v','c','z'):choices=[]
    elif width<=Q(1,100):choices=[12,13,14,0,1,2,15,16,17,3,4,5,6,7,8,9,10,11,18,19,20,21,22,23]
    elif width<=(Q(15,1000) if FAST_SEARCH else Q(3,100)):choices=[12,13,0,1,2]
    else:choices=[]
    if old and record[0]=='z':
     ok,m=r41_probe_catalog.replay(__import__(__name__) if __name__!='__main__' else __import__('__main__'),box,record)
     req(ok,'asymmetric probe replay');rec=record;z=m
    elif old and record[0]=='c':
     ok,c,m=single_replay(box,(Q(record[2]),Q(record[3])),1);inner+=c
     req(ok,'constant probe replay');rec=record;z=m
    elif old and record[0]=='v':
     ok,c,m=single_replay(box,record[2],record[3]);inner+=c
     req(ok,'single probe replay')
     rec=record;z=m
    elif not old and (choices or hint):
     if width<=Q(15,1000):
      pp,c,m=r41_probe_catalog.search(__import__(__name__) if __name__!='__main__' else __import__('__main__'),box,budget=1800 if width>Q(5,1000) else 6000,preferred=last_pair);inner+=c
      if pp is not None:
       rec=r41_probe_catalog.record(box,pp);z=m;last_pair=pp
     if rec is None and hint and hint[0]=='c':
      ok,c,m=single_replay(box,(Q(hint[2]),Q(hint[3])),1);inner+=c
      if ok:rec=hint;z=m
     if rec is None and hint and hint[0]=='v':
      ok,c,m=single_replay(box,hint[2],hint[3]);inner+=c
      if ok:rec=hint;z=m
     if hint and hint[0]=='w' and rec is None:
      # Old chosen probe is a cheap exact proposal at the NEW target.
      # Disable search-only failure hints; first try two witnesses.
      fast,third=FAST_SEARCH,DO_THIRD
      FAST_SEARCH=False;DO_THIRD=False
      ok,kind,c,m=check_probe(box,hint[2]);inner+=c
      FAST_SEARCH,DO_THIRD=fast,third
      if ok:LAST_PROBE=hint[2];rec=['w',list(box),hint[2],kind];z=m
     # First try a small, close-to-centre existential probe; the
     # expensive two-witness joint search is only a fallback.
     for i in [12,13,14]:
      if rec is not None:break
      if i not in choices:continue
      ok,c,m=single_replay(box,i,1,budget=700);inner+=c
      if ok:
       rec=['v',list(box),i,1];z=m;break
     if rec is None and choices and width<=Q(5,1000):
      center,c,m=adaptive_center(box);inner+=c
      if center is not None:
       rec=['c',list(box),str(center[0]),str(center[1])];z=m
     if rec is None and choices and a.shared:
      w,c,m=shared_single(box,choices);inner+=c
      if w is not None:
       rec=['v',list(box),w[0],w[1]];z=m
    if FAST_SEARCH and LAST_PROBE in choices:
     choices=[LAST_PROBE]+[i for i in choices if i!=LAST_PROBE]
    for i in ([] if rec is not None else choices):
     # Third witnesses are costly. In fast search reserve them for
     # small boxes; replay uses the full search mode if needed.
     DO_THIRD=not FAST_SEARCH or width<=Q(2,1000)
     ok,kind,c,m=check_probe(box,i,joint_budget=1200 if FAST_SEARCH and width>Q(5,1000) else 5000);inner+=c
     if ok:
      LAST_PROBE=i;rec=['w',list(box),i,kind];z=m;break
     if inner+n>=a.budget:break
  if rec is None:
   sp=split(box)
   if sp is None:rec=['o',list(box)];openb.append(list(box))
   else:
    j,m,l,u=sp;rec=['s',list(box),j,m];stack.extend([u,l])
  else:
   key=(record[3] if old else rec[3]) if rec[0]=='w' else rec[0];stats[key]=stats.get(key,0)+1
   if z is not None:margin=z if margin is None else min(margin,z)
  if old:
   # Different search strategy may find a different valid exclusion
   # (e.g. a third witness). Replay the stored leaf tag and chosen probe,
   # and require the leaf to close, not identical search telemetry.
   req(record[0]==rec[0] and rec[0]!='o','replay terminal')
   if rec[0]=='w':req(record[2]==rec[2],'replay probe')
   rec=record
  tree.append(rec)
  if n%100==0:print('R41 COVER',a.target,n,inner,stats,len(stack),len(openb),round(time.time()-start,1),flush=True)
 complete=not stack and not openb
 req(not complete or n==2*sum(stats.values())-1,'complete tree count')
 if old:req(len(old['tree'])==n and complete,'replay complete')
 out={'method':'R41','grid':a.grid,'hessian':a.hessian,'slab':a.slab,'step_denom':a.step_denom,'h_parts':a.h_parts,'h_part':a.h_part,'nearest_interval':[str(A0),str(A1)],'target':str(Q(a.target)),'R':str(R),'channels':a.channels,'energy_bounds':[[str(ch[0]),ch[1],[str(x) for x in ch[3]]] for ch in CHANNELS],'root':list(root),'complete':complete,'outer_nodes':n,'inner_evaluations':inner,'terminal_types':stats,'open':openb,'pending':[list(b) for b in stack],'minimum_relative_margin':str(margin),'scope':'analytic metric reduction, R27 energy, R40 weighted energy tails and R41 asymmetric rational probes','tree':tree}
 if old:
  for key in ('method','grid','hessian','slab','step_denom','h_parts','h_part','nearest_interval','target','R','channels','energy_bounds','root','complete','outer_nodes','terminal_types','open','pending','tree'):
   req(old[key]==out[key],'replay mismatch '+key)
 Path(a.output).write_text(json.dumps(out,separators=(',',':')))
 print('R41 SLAB COVER',{k:v for k,v in out.items() if k not in ('tree','open','pending')},'seconds',time.time()-start,flush=True)
if __name__=='__main__':
 main()
 print('R41 TELEMETRY',DISK_TELEMETRY,flush=True)
