#!/usr/bin/env python3
"""R17.3-5: exact forced-point gap envelopes on a continuous angular cover.

All acceptance arithmetic is rational or signed int64 with explicit range
bounds. NumPy only accelerates integer operations; floats are for display.
The metric baseline .51537 is conditional on the R16 analytic argument.
A cover of angle boxes is not a universal proof unless every box passes.
"""
from fractions import Fraction as Q
from pathlib import Path
from functools import lru_cache
import argparse, json, hashlib
import numpy as np
from c57b_r17_disk import cos_bounds, bessel
from c57b_r15_pde import I,S,cv,log,exp

C=Q(51537,100000); R=1/(2*C); TARGET=Q(13,25)
S0=10**6; B0=10**9; T=2880; D=8192
PROBES=[Q(x,20) for x in (11,10,9,8,12,7,6)]
PAIRS=[(Q(a,20),Q(b,20)) for a,b in [(5,9),(7,9),(9,11),(6,8),(6,10)]]
# name: minimum distance, inner disk radius, log cap, single and double
# witness caps for all secondary angular gaps, in degrees.
CASES={
 'general':(Q(1687,2000),Q(7,10),Q(2,5),125,128),
 '95':(Q(19,20),Q(3,4),Q(1,2),130,138),
 '99':(Q(99,100),Q(3,4),Q(1,2),135,143),
 'contact':(Q(1),Q(3,4),Q(1,2),140,143),
}
def ceil(a,b):return -((-a)//b)
def req(test,msg):
 if not test:raise ValueError(msg)
def range_guards():
 # Every rho is <=1.6, every r<=.75, every trig integer <=1e6.
 # Products of two/three int64 factors and quadrature sums cannot wrap.
 req(2*1_600_001*750_000*S0<2**63,'dot product range')
 req(((1_600_001+750_000)**2+2)*D+S0*S0<2**63,'distance range')
 req(T*B0<2**63,'sum range')
 req(R*R<2,'clipped lookup tail zero')
@lru_cache(None)
def exactcos(i):
 req(type(i)==int and 0<=i<=T//2,'cos tick')
 return cos_bounds(Q(i,T//2)) if i<=T//4 else -cos_bounds(Q(T//2-i,T//2))
def table_cos():
 a=[exactcos(i) for i in range(T//2+1)]
 return (np.array([max(-S0,v.l*S0//S) for v in a],dtype=np.int64),
         np.array([min(S0,ceil(v.h*S0,S)) for v in a],dtype=np.int64))
@lru_cache(None)
def table_b(V):
 # Monotone clipped cusp at squared distance i/D.
 lo=[];hi=[]
 for i in range(2*D+1):
  if Q(i,D)>=R*R:lo.append(0);hi.append(0);continue
  if i==0:lo.append(int(V*B0));hi.append(int(V*B0));continue
  x=cv(Q(i,D)).sqrt();l=log(cv(R)/x);w=l-log(1+l)
  lo.append(max(0,min(int(V*B0),w.l*B0//S)))
  hi.append(max(0,min(int(V*B0),ceil(w.h*B0,S))))
 return np.array(lo,dtype=np.int64),np.array(hi,dtype=np.int64)
@lru_cache(None)
def rho_table(t,d0):
 req(0<t<1,'probe radius')
 out=[]
 for i in range(0,T//2,2):
  c=exactcos(i)
  rr=t*c+(1-t*t+t*t*c*c).sqrt()
  upper=min(ceil(rr.h*S0,S),ceil((1+t).numerator*S0,(1+t).denominator))
  req(upper<=1_600_001,'rho range')
  # If even the upper radial endpoint is too small, the entire
  # angle cell is impossible. Otherwise keep its conservative envelope.
  if Q(upper,S0)>=d0:out.append((i,upper))
 req(bool(out),'nonempty angles')
 return np.array(out,dtype=np.int64)
def indices(r,rho,cos,upper=True):
 rr=int(r*S0);p=np.asarray(rho,dtype=np.int64)
 req(Q(rr,S0)==r,'exact radius')
 prod=2*p*rr*cos
 a=p*p+rr*rr-(prod//S0 if upper else -((-prod)//S0))
 return np.clip((a*D+(S0*S0-1 if upper else 0))//(S0*S0),0,2*D)
def J(g,r,cos,bt):
 req(type(g)==int and g%2==0 and 0<=g<=T//2,'gap integration')
 a=np.arange(0,g//2,1,dtype=np.int64);b=a+1
 return Q(int(np.sum(2*bt[indices(r,S0,cos[b])])),T*B0)
@lru_cache(None)
def K_for(V):
 A=4*C*C
 return Q((A*(exp(cv(2*V))-1)/V).h,S)
def zbound(B,r,V):
 A=4*C*C;K=K_for(V)
 v=(cv(B)+A/K)/bessel(K,r)-A/K
 return C*Q(exp(cv(max(Q(0),Q(v.l,S)))).l,S)
def bump(g,r,t,d0,cos,bt):
 # Full actual gap may be larger than g. The common subarc is
 # [-g/2,g/2]. The endpoint-only surrogate on this subarc is bounded
 # ABOVE using the smallest possible gap, g, and the closest angle.
 cl,ch=cos;bl,bh=bt;half=g//2
 lo=np.arange(-half,half,1,dtype=np.int64);hi=lo+1
 bmax=bh[indices(r,S0,ch[half-np.maximum(np.abs(lo),np.abs(hi))],False)]
 rr=rho_table(t,d0);p=rr[:,0,None];rho=rr[:,1,None]
 # All four endpoint combinations; if |theta-phi| can reach/exceed
 # pi, use -1 conservatively. Otherwise cosine decreases on [0,pi].
 mx=np.maximum(np.abs(lo[None,:]-(p+2)),np.abs(hi[None,:]-p))
 mx=np.maximum(mx,np.maximum(np.abs(lo[None,:]-p),np.abs(hi[None,:]-(p+2))))
 cc=cl[np.minimum(mx,T//2)]
 lower=bl[indices(r,rho,cc)]
 return np.maximum(0,lower-bmax[None,:]),rr[:,0]
def single(g,r,t,d0,cos,bt):
 a,phis=bump(g,r,t,d0,cos,bt)
 totals=a.sum(axis=1);i=int(totals.argmin())
 return Q(int(totals[i]),T*B0),int(phis[i]),int(len(totals))
def pair(g,r,t,u,d0,cos,bt):
 # Reflection permits p1 >= 0. p2 must be considered on BOTH sides,
 # including possibly the same physical point as p1.
 a,phis=bump(g,r,t,d0,cos,bt)
 b,psis=bump(g,r,u,d0,cos,bt)
 b=np.concatenate([b,b[:,::-1]],axis=0);psis=np.concatenate([psis,-psis-2])
 sa=a.sum(axis=1);sb=b.sum(axis=1)
 i=int(sa.argmin());j=int(sb.argmin())
 best=int(np.maximum(a[i],b[j]).sum());ij=(i,j);n=1
 # 'best' is an upper bound on the minimum of the finite table
 # of LOWER bounds, not an upper bound on the true metric.
 # A row's own sum is a lower bound for all its pair sums.
 for i in np.argsort(sa):
  if int(sa[i])>=best:break
  ids=np.flatnonzero(sb<best)
  if not len(ids):break
  vals=np.maximum(a[i],b[ids]).sum(axis=1);n+=len(ids)
  j=int(vals.argmin());v=int(vals[j])
  if v<best:best=v;ij=(int(i),int(ids[j]))
 return Q(best,T*B0),[int(phis[ij[0]]),int(psis[ij[1]])],int(n)
def scalar_oracle(g,r,t,d0,cos,bt):
 # Independent Python integer evaluation of a deterministic sample of
 # angle rows, against the vectorized implementation. Not a second full
 # implementation of the transcendental interval routines.
 a,phis=bump(g,r,t,d0,cos,bt);cl,ch=cos;bl,bh=bt
 r0=int(r*S0);half=g//2;rr=rho_table(t,d0);n=0
 def idx(p,c,up):
  num=2*p*r0*c
  z=p*p+r0*r0-(num//S0 if up else ceil(num,S0))
  return max(0,min(2*D,ceil(z*D,S0*S0) if up else z*D//(S0*S0)))
 for j in sorted(set([0,len(rr)//3,2*len(rr)//3,len(rr)-1])):
  p,rad=map(int,rr[j])
  for k,theta in enumerate(range(-half,half)):
   base=int(bh[idx(S0,int(ch[half-max(abs(theta),abs(theta+1))]),False)])
   dist=min(T//2,max(abs(theta-p),abs(theta+1-p),abs(theta-p-2),abs(theta+1-p-2)))
   z=max(0,int(bl[idx(rad,int(cl[dist]),True)])-base)
   req(z==int(a[j,k]),'scalar/vector disagreement');n+=1
 return n
def make_row(g,d0,r,V,cos,bt,old=None):
 base=J(g,r,cos[0],bt[0])
 if old is None:
  single_w=max((single(g,r,t,d0,cos,bt)[0],t) for t in PROBES)
  pair_w=max((pair(g,r,t,u,d0,cos,bt)[0],t,u) for t,u in PAIRS)
  t=single_w[1];p,q=pair_w[1:]
 else:
  req(old['gap_ticks']==[g,g+4],'stored gap interval')
  t=Q(old['single_probe']);p,q=map(Q,old['pair_probes'])
  req(t in PROBES and (p,q) in PAIRS,'stored probe choice')
 s,sp,sn=single(g,r,t,d0,cos,bt)
 z,zp,zn=pair(g,r,p,q,d0,cos,bt)
 v=max(s,z)
 row={'gap_ticks':[g,g+4],'base':str(base),'single_probe':str(t),
      'single_gain':str(s),'single_min_angle_tick':sp,'single_cells':sn,
      'pair_probes':[str(p),str(q)],'pair_gain':str(z),
      'pair_min_angle_ticks':zp,'pair_evaluated':zn,
      'gain':str(v),'mean_lower':str(base+v)}
 if old is not None:req(row==old,'stored gap certificate disagrees')
 return row
def summary(rows,r,V,cap1,cap2,cos,bt):
 def j(g):return J(g,r,cos[0],bt[0])
 def value(row,cap,field):
  g,h=row['gap_ticks'];remaining=T-h-cap*8
  req(0<=remaining<=cap*8 and T-g<=2*cap*8,'secondary gap relaxation')
  return zbound(Q(row['base'])+(Q(row[field]) if field else 0)+j(cap*8)+j(remaining),r,V)
 a=[value(x,cap1,'single_gain') for x in rows]
 b=[value(x,cap2,'gain') for x in rows]
 old=[value(x,cap2,None) for x in rows]
 req(min(a)>=TARGET and min(b)>=TARGET,'advertised class target')
 # Both large gaps: ordered by lower endpoint to avoid duplication.
 # Remaining gaps have total <=60 degrees; concavity permits merging.
 cells=[];max_cert=Q(0)
 for i,x in enumerate(rows):
  for k,y in enumerate(rows[:i+1]):
   rem=max(0,T-x['gap_ticks'][1]-y['gap_ticks'][1])
   z=zbound(Q(x['mean_lower'])+Q(y['mean_lower'])+j(rem),r,V)
   cells.append([i,k,str(z),z>=TARGET])
   if z>=TARGET:max_cert=max(max_cert,Q(x['gap_ticks'][1],8),Q(y['gap_ticks'][1],8))
 req(len(cells)==1830,'complete two-gap grid')
 # largest equal cap for both gaps such that EVERY box through the cap passes
 cap_bins=0
 for n in range(1,61):
  if all(v for i,k,z,v in cells if i<n and k<n):cap_bins=n
  else:break
 return {'single_secondary_cap_deg':cap1,'single_minimum':str(min(a)),
 'single_minimum_decimal':float(min(a)),'joint_secondary_cap_deg':cap2,
 'joint_minimum':str(min(b)),'joint_minimum_decimal':float(min(b)),
 'single_gap_boxes':len(rows),'single_gap_boxes_closed_with_joint':sum(v>=TARGET for v in b),
 'endpoint_only_boxes_closed_at_joint_cap':sum(v>=TARGET for v in old),
 'two_gap_boxes':len(cells),'two_gap_boxes_closed':sum(v for _,_,_,v in cells),
 'two_gap_boxes_open':sum(not v for _,_,_,v in cells),
 'two_gap_all_box_cap_deg':str(Q(150)+Q(cap_bins,2)),
 'two_gap_max_certified_endpoint_deg':str(max_cert),
 'antipodal_pair_bound':cells[-1][2],
 'two_gap_cells':cells}
def main():
 p=argparse.ArgumentParser();p.add_argument('--case',choices=CASES,required=True)
 p.add_argument('--output',required=True);p.add_argument('--verify');a=p.parse_args()
 req(__debug__,'assertions in R15/R17 interval helpers required');range_guards()
 d0,r,V,cap1,cap2=CASES[a.case];cos=table_cos();bt=table_b(V)
 old=json.loads(Path(a.verify).read_text()) if a.verify else None
 if old:
  req(old['case']==a.case and len(old['rows'])==60,'certificate header')
 rows=[];checks=0
 for i,g in enumerate(range(150*8,180*8,4)):
  row=make_row(g,d0,r,V,cos,bt,old['rows'][i] if old else None)
  rows.append(row)
  if i in (0,15,30,45,59):
   checks+=scalar_oracle(g,r,Q(row['single_probe']),d0,cos,bt)
  if (i+1)%10==0:print(a.case,'gap intervals',i+1,'/ 60',flush=True)
 result=summary(rows,r,V,cap1,cap2,cos,bt)
 out={'case':a.case,'baseline':str(C),'minimum_puncture_distance':str(d0),
 'inner_radius':str(r),'boundary_log_cap':str(V),'target':str(TARGET),
 'ticks_per_turn':T,'distance_squared_lookup_scale':D,'scalar_oracle_checks':checks,
 'summary':result,'rows':rows,
 'scope':'continuous selected-angle configurations, conditional on R16; not a universal Landau bound'}
 if old:req(old==out,'replay report differs')
 Path(a.output).write_text(json.dumps(out,indent=2))
 print('R17 FORCED GAP '+('REPLAY PASS' if old else 'SEARCH PASS'),a.case,
       {k:v for k,v in result.items() if k!='two_gap_cells'},'scalar_oracle_checks',checks,flush=True)
if __name__=='__main__':main()
