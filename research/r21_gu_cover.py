#!/usr/bin/env python3
"""Exact direct angular integral cover extending Gu's weighted-metric lemma.
Outward fixed-point intervals and guarded integer arithmetic.
Conditional on Gu's normalized metric, cusp, convexity and weighted-integral lemmas.
"""
from fractions import Fraction as Q
from pathlib import Path
from math import isqrt
from functools import lru_cache
import argparse,json,hashlib,time
import numpy as np
from c57b_r15_pde import I,S,cv,hull,log
from c57b_r17_disk import PI_LO,PI_HI,cos_bounds
T=4096;DS=65536;RS=10**6;CS=10**6;FS=10**9;BS=10**8
R=Q(259,250);r=Q(23,25);K=r*r/120;M=Q(10367,10000);D=Q(367,10000);k=Q(172,10000)
PI=hull(PI_LO,PI_HI);TAU=2*PI
T1=Q(1491,1000);T2=Q(1127,500)
def req(c,m):
 if not c:raise ValueError(m)
def ceil(x):return -((-x.numerator)//x.denominator)
def lower(x,sc):return x.l*sc//S
def upper(x,sc):return -((-x.h*sc)//S)
@lru_cache(None)
def cosp(t):
 t=t%T;t=min(t,T-t)
 return cos_bounds(Q(2*t,T)) if t<=T//4 else -cos_bounds(Q(2*(T//2-t),T))
def cosint(lo,hi):
 req(lo<=hi,'angle interval')
 a,b=cosp(lo),cosp(hi);l=min(a.l,b.l);h=max(a.h,b.h)
 if (hi-T//2)//T>=-((-(lo-T//2))//T):l=-S
 if hi//T>=-((-lo)//T):h=S
 return I(l,h)
def tables():
 co=[cosp(i) for i in range(T)]
 cl=np.array([max(-CS,lower(x,CS)) for x in co],dtype=np.int64)
 fl=np.array([max(-FS,lower(x,FS)) for x in co],dtype=np.int64)
 fh=np.array([min(FS,upper(x,FS)) for x in co],dtype=np.int64)
 ix=np.arange(T,dtype=np.int64);four=[]
 for j in (1,2):
  a=(j*ix)%T;b=(j*(ix+1))%T
  sa=(a-T//4)%T;sb=(b-T//4)%T
  four.append((fl[sb]-fh[sa],fh[sb]-fl[sa],fl[a]-fh[b],fh[a]-fl[b]))
 lo=[];Hmin=(1-r)*(1-log(cv(1-r)));req((2*K/Hmin**2).h<cv(Q(18,100)).l,'monotonic cusp')
 for i in range(DS+1):
  if i==DS:lo.append(0);continue
  dist=cv(max(Q(i,DS),(1-r)**2)).sqrt();H=dist*(1-log(dist));q=-log(H)-K*(1/H**2-1)
  lo.append(max(0,lower(q,BS)))
 bt=np.array(lo,dtype=np.int64)
 req(int(bt.max())<=2*BS,'profile range')
 req(T*int(bt.max())*max(int(np.abs(x).max()) for row in four for x in row)<2**63,'Fourier dot range')
 req(2*1_400_000*920_000*CS<2**63 and (1_400_000+920_000)**2*DS+RS**2<2**63,'distance range')
 return ix,cl,four,bt
def angular_min(ix,cl,lo,hi):
 a=ix-hi;b=ix+1-lo
 c=np.minimum(cl[a%T],cl[b%T]);return np.where((b-T//2)//T>=-((-(a-T//2))//T),-CS,c)
def profile(rad,lo,hi,tab):
 ix,cl,_,bt=tab;req(RS<=rad<=1_400_000,'point radius')
 c=angular_min(ix,cl,lo,hi);rr=int(r*RS)
 d=rad*rad+rr*rr-(2*rad*rr*c)//CS
 ind=np.clip((d*DS+RS**2-1)//RS**2,0,DS)
 return bt[ind]
def abslo(a,b):return max(0,a,-b)
def clearance(v,tab):
 # For nonnegative step LOWER envelope v, max phase of weighted
 # integral equals J0+|Jj|; monotone since all weights are nonnegative.
 _,_,four,_=tab;scale=BS*FS;J0=int(v.sum())*lower(TAU,FS)//T
 vals=[]
 for j,(a,b,c,d) in enumerate(four,1):
  re=abslo(int(v@a),int(v@b));im=abslo(int(v@c),int(v@d))
  vals.append(Q(J0+isqrt(re*re+im*im)//j,scale))
 return vals
def pair_check(tab):
 c=1-Q(26,100)**2/2;req((1-c)/(1+c)<=k,'pair geometry')
 req((R-1)/(1-k)<D and R+k*D<M,'M,D')
 b0=Q(1043,1000);req((b0-r)**2>(M-r)**2+D**2,'Jensen pair radius')
 ix,cl,_,_=tab;v=profile(int(b0*RS),0,0,tab)
 def ticks(x):return cv(x)/TAU*T
 l=ticks(-Q(11,10));left=ceil(Q(l.h,S));rows=[]
 for gamma,end in [(cv(Q(13,100)),Q(13,100)),(PI/2-Q(45,100),Q(11,10))]:
  g=gamma/TAU*T;lo=g.l//S;hi=ceil(Q(g.h,S));right=ticks(end).l//S
  ids=np.arange(left,right,dtype=np.int64);c=angular_min(ids,cl,lo,hi)
  z=sum(int(a)*int(b) for a,b in zip(v[ids%T],CS+c))
  val=Q(2*z,BS*CS*T)*Q(TAU.l,S)
  req(val>T1,'pair separation lower bound');rows.append(str(val))
 return rows
def radii(box):
 hl,hh,dl,dh,tl,th=box
 h=TAU*hull(Q(hl,T),Q(hh,T));d=hull(Q(dl,RS),Q(dh,RS));da=max(-d.l,d.h);dm=max(0,d.l,-d.h)
 x=Q(9,10)*d;y=Q(244,1000)-Q(56,100)*h
 c=cosint(tl,th);s=cosint(tl-T//4,th-T//4);proj=x*c+y*s
 z=proj+(R*R-x**2-y**2+proj**2).sqrt();Z=Q(z.h,S)
 dmin=Q(d.l,S);dmax=Q(d.h,S);mmax=R+k*Q(da,S);mmin=1+Q(dm,S)
 if Z<mmin+dmin or min(mmax,Z-dmin)<mmin:return None
 p=min(mmax+dmax,Z);q=min(mmax-dmin,Z-2*dmin)
 if min(p,q,Z)<1:return None
 return tuple(ceil(t*RS) for t in (p,q,Z))
def eval_box(box,tab):
 rad=radii(box)
 if rad is None:return 'i',None
 hl,hh,dl,dh,tl,th=box;p,q,v=rad
 b=np.maximum(np.maximum(profile(p,-hh,-hl,tab),profile(q,T//2+hl,T//2+hh,tab)),profile(v,tl,th,tab))
 J=clearance(b,tab);margin=max(J[0]/T1,J[1]/T2)-1
 return ('c' if margin>0 else 'o'),margin
def split(box):
 widths=[Q(box[1]-box[0],T)*Q(6284,1000),Q(box[3]-box[2],RS),Q(box[5]-box[4],T)*Q(6284,1000)]
 axes=[i for i in range(3) if box[2*i+1]-box[2*i]>1]
 if not axes:return None
 j=2*max(axes,key=lambda i:widths[i]);m=(box[j]+box[j+1])//2
 a,b=children(box,j,m);return j,m,a,b
def children(box,j,m):
 req(type(j)==type(m)==int and j in (0,2,4) and box[j]<m<box[j+1],'split')
 a=list(box);b=list(box);a[j+1]=m;b[j]=m;return tuple(a),tuple(b)
def main():
 p=argparse.ArgumentParser();p.add_argument('--output',required=True);p.add_argument('--budget',type=int,default=300000);p.add_argument('--verify');a=p.parse_args();req(__debug__,'assertions')
 start=time.time();tab=tables();pairs=pair_check(tab);print('PAIR PASS',pairs,'table seconds',time.time()-start,flush=True)
 hmax=ceil(Q((cv(Q(45,100))/TAU*T).h,S));dmax=int(D*RS)
 root=(0,hmax,-dmax,dmax,-T//4,T//4);stack=[root];nodes=cert=inf=0;worst=None;openb=[];tree=[]
 old=json.loads(Path(a.verify).read_text()) if a.verify else None
 if old:req(old['complete'] is True and old['root']==list(root) and old['R']==str(R),'prior complete tree')
 while stack and nodes<a.budget:
  box=stack.pop()
  if old:
   req(nodes<len(old['tree']),'truncated tree');record=old['tree'][nodes];req(record[1]==list(box),'tree box')
   if record[0]=='s':
    j,m=record[2:];l,u=children(box,j,m);tree.append(record);stack.extend([u,l]);nodes+=1;continue
  nodes+=1;status,margin=eval_box(box,tab)
  if old:req(record[0]==status and status in ('i','c'),'terminal replay')
  if status=='i':inf+=1;tree.append(['i',list(box)])
  elif status=='c':
   cert+=1;tree.append(['c',list(box)]);worst=margin if worst is None else min(worst,margin)
  else:
   sp=split(box)
   if sp is None:openb.append([list(box),str(margin)]);tree.append(['o',list(box)])
   else:
    j,m,l,u=sp;tree.append(['s',list(box),j,m]);stack.extend([u,l])
  if nodes%5000==0:print('COVER',nodes,cert,inf,len(stack),len(openb),'seconds',round(time.time()-start,2),flush=True)
 complete=not stack and not openb;req(not complete or nodes==2*(cert+inf)-1,'binary cover count')
 out={'R':str(R),'candidate_L':str(R/2),'complete':complete,'pair_lower':pairs,'ticks':T,'distance_scale':DS,'root':list(root),'nodes':nodes,'certified':cert,'infeasible':inf,'open':openb,'pending':[list(x) for x in stack],'minimum_relative_margin':str(worst),'scope':'conditional on Gu weighted-integral and cusp lemmas; exact continuous geometric cover, not end-to-end Lean','tree':tree}
 if old:req(old==out,'complete report replay')
 Path(a.output).write_text(json.dumps(out,separators=(',',':')));print('GU DIRECT COVER', {k:v for k,v in out.items() if k not in ('tree','open','pending')},'seconds',time.time()-start,flush=True)
if __name__=='__main__':main()
