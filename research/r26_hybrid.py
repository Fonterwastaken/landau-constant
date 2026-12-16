#!/usr/bin/env python3
"""R24: multi-radius spectral inequalities, two-sector and joint witnesses.
Exact fixed-point interval geometry. Floating point never accepts a bound.
Uses Gu's minimum-density normalization and cusp comparison, with
independently derived j=0..3 energy bounds. Full proof in R24_SPECTRAL.md.
"""
import argparse,json,runpy,time
from pathlib import Path
from fractions import Fraction as Q
from math import isqrt
from r26_moment_caps import limits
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
 (900,250,0),(900,270,0),(0,260,500),(900,230,500)]]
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
  for n in range(k+2,7):
   for j in range(4):
    w=Q(1)-Q(n*n,M)
    if j:
     w+=(abs(M-n*(n+j))+(abs(M-n*(n-j)) if n-j>=k+2 else 0))/Q(2*M)
    E[j]+=max(w,Q(0))*r**(2*n)*pw[n]**2/k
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
def setup(target,count,slab):
 global R,D,CHANNELS,IX,CL,FOUR,WEIGHTS,A0,A1
 R=2*Q(target);req(Q(104,100)<=R<=Q(105,100),'target range')
 c=1-SEP**2/2;req((1-c)/(1+c)<KAP,'cosine pair cap')
 A0=1+Q(slab,1000)*5;A1=min(R,A0+Q(5,1000))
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
  r=ratio*A0;req(r<A0 and Q(int(r*RS),RS)==r,'exact scaled radius')
  try:K,lim,cap=caps(r,M)
  except ValueError as exc:
   if str(exc)!='positive monotone clipped cusp':raise
   print('SKIP INVALID ENERGY',str(r),M,flush=True);continue
  bt=[]
  for i in range(DS+1):
   if i==DS:bt.append(0);continue
   dist=cv(max(Q(i,DS),(A0-r)**2)).sqrt()
   H=dist*(1-log(dist));q=-log(H)-K*(1/H**2-1)
   bt.append(max(0,min(lower(q,BS),int(cap*BS))))
  a=np.array(bt,dtype=np.int64)
  req(T*int(a.max())*max(int(np.abs(w).max()) for row in FOUR for w in row)<2**63,'dot range')
  req(T*int(a.max())*max(int(w.max()) for j,w in WEIGHTS)<2**63,'weight range')
  req(2*2000000*1000000*CS<2**63 and (2000000+1000000)**2*DS+RS**2<2**63,'distance range')
  CHANNELS.append((r,M,K,lim,a))
  print('ENERGY',str(r),M,[float(x) for x in lim],float(cap),flush=True)
 req(bool(CHANNELS),'no valid energy channels')
 for a,b,c in BANK:
  req(a*a*Q(D,RS)**2+(b+c*(B['PI_HI']/2-SEP/2+2*B['PI_HI']/T))**2<R*R,'probe inside disk')
def prof(ch,rad,lo,hi):
 r,M,K,lim,bt=ch
 req(rad>=A0*RS,'radius')
 if Q(rad,RS)>=1+r:return np.zeros(T,dtype=np.int64)
 req(rad<=2000000,'radius range')
 cs=B['angular_min'](IX,CL,lo,hi);rr=int(r*RS)
 d=rad*rad+rr*rr-(2*rad*rr*cs)//CS
 idx=np.clip((d*DS+RS**2-1)//RS**2,0,DS)
 return bt[idx]
def score(ch,v):
 lim=ch[3];J0=int(v.sum())*lower(TAU,FS)//T;scale=BS*FS
 best=Q(J0,scale)/lim[0]-1
 for j,(a,b,c,d) in enumerate(FOUR,1):
  re=max(0,int(v@a),-int(v@b));im=max(0,int(v@c),-int(v@d))
  z=Q(J0+isqrt(re*re+im*im)//j,scale)/lim[j]-1
  best=max(best,z)
 return best
def profiles(box,p,q,v=None):
 hl,hh,dl,dh=box
 out=[]
 for ch in CHANNELS:
  z=np.maximum(prof(ch,p,-hh,-hl),prof(ch,q,T//2+hl,T//2+hh))
  if v is not None:z=np.maximum(z,prof(ch,*v))
  out.append(z)
 return out
def maxscore(vs):
 # Early exit on success; report the tested positive margin.
 best=None
 for ch,v in zip(CHANNELS,vs):
  z=score(ch,v);best=z if best is None else max(best,z)
  if z>0:return z
 return best
def infeasible(box):
 return A0+Q(box[2],RS)>R+KAP*Q(box[3],RS)
def pair(box):
 hl,hh,dl,dh=box;m=min(R+KAP*Q(dh,RS),A1+Q(dh,RS))
 return profiles(box,ceil((m+Q(dh,RS))*RS),ceil(min(A1,m-Q(dl,RS))*RS))
def point(box,side,probe,tl,th):
 hl,hh,dl,dh=box;a,b,c=BANK[probe]
 h=TAU*hull(Q(hl,T),Q(hh,T));d=hull(Q(dl,RS),Q(dh,RS))
 x=a*d;y=side*b-c*h
 cs=B['cosint'](tl,th);sn=B['cosint'](tl-T//4,th-T//4);p=x*cs+y*sn
 Z=min(2*R,Q((p+(R*R-x**2-y**2+p**2).sqrt()).h,S))
 # q is the nearer endpoint at pi+h. A point outside its SEP cone
 # must have radius >=m+d by the choice of the other endpoint.
 eps=ceil(Q((cv(SEP)/TAU*T).h,S));lo=tl-(T//2+hh);hi=th-(T//2+hl)
 near=any(lo<=k*T+eps and hi>=k*T-eps for k in range(-2,3))
 mmin=A0+Q(dl,RS);mmax=min(R+KAP*Q(dh,RS),A1+Q(dh,RS))
 if Z<A0:return None
 if near:
  if Z<mmin-Q(dh,RS):return None
  p=min(mmax+Q(dh,RS),Z+2*Q(dh,RS));q=min(mmax-Q(dl,RS),Z)
 else:
  if Z<mmin+Q(dl,RS):return None
  p=min(mmax+Q(dh,RS),Z);q=min(mmax-Q(dl,RS),Z-2*Q(dl,RS))
 q=min(q,A1)
 if min(p,q,Z)<A0:return None
 return profiles(box,ceil(p*RS),ceil(q*RS),(ceil(Z*RS),tl,th))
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
def check_probe(box,probe,angle_width=8,joint_budget=5000):
 # The angle partitions are reconstructed in replay, not trusted.
 # For each of the two probes all possible witnesses are covered.
 count=0;single=0;inf=0;wmin=None;survivors=[]
 for side in (1,-1):
  stack=[(-T//2,T//2)];A=[]
  while stack:
   l,u=stack.pop();count+=1;v=point(box,side,probe,l,u)
   if v is None:inf+=1;continue
   z=maxscore(v)
   if z>0:
    single+=1;wmin=z if wmin is None else min(wmin,z);continue
   if u-l<=angle_width:A.append((l,u,v))
   else:
    m=(l+u)//2;stack.extend([(m,u),(l,m)])
  if not A:return True,'single',count,wmin
  survivors.append(A)
 A,C=survivors
 z=half_test(A,C)
 if z is not None:return True,'halves',count,z if wmin is None else min(z,wmin)
 # Joint consistency: V dominates the maximum of the two separate
 # lower envelopes, including both conditional bounds on p,q.
 # Test every surviving pair, with further exact angular splitting.
 if len(A)*len(C)>joint_budget:return False,'budget',count,None
 stack=[(a,b) for a in A for b in C];n=0
 while stack:
  a,b=stack.pop();n+=1
  if n>joint_budget:return False,'budget',count+n,None
  z=maxscore([np.maximum(x,y) for x,y in zip(a[2],b[2])])
  if z>0:
   wmin=z if wmin is None else min(wmin,z);continue
  if max(a[1]-a[0],b[1]-b[0])<=1:return False,'angle',count+n,None
  side=1 if a[1]-a[0]>=b[1]-b[0] else -1
  t=a if side==1 else b;l,u=t[:2];m=(l+u)//2
  for x,y in ((l,m),(m,u)):
   v=point(box,side,probe,x,y)
   if v is None:continue
   z=maxscore(v)
   if z>0:
    wmin=z if wmin is None else min(wmin,z);continue
   stack.append(((x,y,v),b) if side==1 else (a,(x,y,v)))
 return True,'joint',count+n,wmin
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
 p=argparse.ArgumentParser();p.add_argument('--target',default='.524');p.add_argument('--slab',type=int,required=True);p.add_argument('--channels',type=int,default=3);p.add_argument('--budget',type=int,default=3000000);p.add_argument('--output',required=True);p.add_argument('--verify');a=p.parse_args()
 req(__debug__ and 1<=a.channels<=len(SPECS),'setup')
 setup(a.target,a.channels,a.slab);start=time.time()
 hh=ceil(Q(((PI/2-SEP/2)/TAU*T).h,S));root=(0,hh,0,D)
 stack=[root];tree=[];n=inner=0;stats={};margin=None;openb=[]
 old=json.loads(Path(a.verify).read_text()) if a.verify else None
 if old:req(old['complete'] and old['root']==list(root) and old['target']==str(Q(a.target)) and old['channels']==a.channels and old['slab']==a.slab,'prior')
 while stack and inner+n<a.budget:
  box=stack.pop()
  if old:
   req(n<len(old['tree']),'short tree');record=old['tree'][n];req(record[1]==list(box),'old box')
   if record[0]=='s':
    j,m=record[2:];l,u=children(box,j,m);stack.extend([u,l]);tree.append(record);n+=1;continue
  n+=1;rec=None;z=None
  if infeasible(box):rec=['i',list(box)]
  else:
   z=maxscore(pair(box))
   if z>0:rec=['p',list(box)]
   else:
    z=None
    width=max(Q(box[1]-box[0],T)*Q(6284,1000),Q(box[3]-box[2],RS))
    if old and record[0]=='w':choices=[record[2]]
    elif width<=Q(1,100):choices=list(range(len(BANK)))
    elif width<=Q(3,100):choices=[0,1,2]
    else:choices=[]
    for i in choices:
     ok,kind,c,m=check_probe(box,i);inner+=c
     if ok:
      rec=['w',list(box),i,kind];z=m;break
     if inner+n>=a.budget:break
  if rec is None:
   sp=split(box)
   if sp is None:rec=['o',list(box)];openb.append(list(box))
   else:
    j,m,l,u=sp;rec=['s',list(box),j,m];stack.extend([u,l])
  else:
   key=rec[3] if rec[0]=='w' else rec[0];stats[key]=stats.get(key,0)+1
   if z is not None:margin=z if margin is None else min(margin,z)
  if old:req(record==rec and rec[0]!='o','replay terminal')
  tree.append(rec)
  if n%100==0:print('R26 COVER',a.target,n,inner,stats,len(stack),len(openb),round(time.time()-start,1),flush=True)
 complete=not stack and not openb
 req(not complete or n==2*sum(stats.values())-1,'complete tree count')
 if old:req(len(old['tree'])==n and complete,'replay complete')
 out={'slab':a.slab,'nearest_interval':[str(A0),str(A1)],'target':str(Q(a.target)),'R':str(R),'channels':a.channels,'energy_bounds':[[str(ch[0]),ch[1],[str(x) for x in ch[3]]] for ch in CHANNELS],'root':list(root),'complete':complete,'outer_nodes':n,'inner_evaluations':inner,'terminal_types':stats,'open':openb,'pending':[list(b) for b in stack],'minimum_relative_margin':str(margin),'scope':'conditional on Gu normalization and cusp lemma; independently derived spectral upper bounds; exact joint geometry','tree':tree}
 if old:
  for key in ('slab','nearest_interval','target','R','channels','energy_bounds','root','complete','outer_nodes','terminal_types','open','pending','minimum_relative_margin','tree'):
   req(old[key]==out[key],'replay mismatch '+key)
 Path(a.output).write_text(json.dumps(out,separators=(',',':')))
 print('R26 SLAB COVER',{k:v for k,v in out.items() if k not in ('tree','open','pending')},'seconds',time.time()-start,flush=True)
if __name__=='__main__':main()
