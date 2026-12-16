#!/usr/bin/env python3
"""R23: adaptive existential probe, universal witness angle certificate.
Uses Gu's two weighted integral inequalities and R22 exact quadrature.
All acceptance arithmetic is exact. A finite probe bank is a search
heuristic, not a restriction on the omitted set.
"""
import argparse,json,runpy,time,hashlib
from pathlib import Path
from fractions import Fraction as Q
import numpy as np
B=runpy.run_path(str(Path(__file__).with_name('r21_gu_cover.py')))['main'].__globals__
I=B['I'];S=B['S'];cv=B['cv'];hull=B['hull'];ceil=B['ceil'];req=B['req']
T=B['T'];RS=B['RS'];PI=B['PI'];TAU=B['TAU'];r=B['r'];T1=B['T1'];T2=B['T2']
# Each probe is (a,b,c) in y=(a*d,b-c*h). The same coefficients
# apply after reflection, which changes d to -d. Both signs MUST pass.
BANK=[tuple(Q(x,1000) for x in t) for t in [
 (900,244,560),(800,260,560),(750,270,560),(650,280,560),
 (800,250,500),(700,260,500),(600,280,400),(500,270,500),
 (800,240,400),(700,260,400),(900,270,400),(1000,200,400),
 (1000,150,250),(800,120,100),(800,800//10,0),
 (750,255,300),(650,265,300),(650,275,200),(900,260,200),
 (500,255,0),(750,265,0),(900,280,0),(600,250,0),
 (1000,230,0),(1100,220,0),(500,300,600),(700,300,750)
]]
R=KAP=SEP=D=TAB=None
def setup(L):
 global R,KAP,SEP,D,TAB
 R=2*Q(L);req(Q(1036,1000)<=R<=Q(105,100),'range')
 SEP=Q(3,10);KAP=Q(231,10000)
 c=1-SEP**2/2;req((1-c)/(1+c)<KAP,'cosine pair cap')
 D=ceil((R-1)/(1-KAP)*RS)
 req(D<=52000,'radial extent')
 TAB=B['tables']()
 for a,b,c in BANK:
  req(a*a*Q(D,RS)**2+max(b*b,(b-c*PI_HI/2)**2)<R*R,'probe inside disk')
def pair(box):
 hl,hh,dl,dh=box
 m=R+KAP*Q(dh,RS)
 p=ceil((m+Q(dh,RS))*RS);q=ceil((m-Q(dl,RS))*RS)
 return np.maximum(B['profile'](p,-hh,-hl,TAB),B['profile'](q,T//2+hl,T//2+hh,TAB))
def score(v):
 x,y=B['clearance'](v,TAB)
 return max(x/T1,y/T2)-1
def infeasible(box):
 hl,hh,dl,dh=box
 return 1+Q(dl,RS)>R+KAP*Q(dh,RS)
def witness(box,sgn,tl,th,probe):
 hl,hh,dl,dh=box;a,b,c=BANK[probe]
 if sgn==-1:dl,dh=-dh,-dl
 h=TAU*hull(Q(hl,T),Q(hh,T));d=hull(Q(dl,RS),Q(dh,RS))
 da=max(-d.l,d.h);dm=max(0,d.l,-d.h)
 x=a*d;y=b-c*h
 cs=B['cosint'](tl,th);sn=B['cosint'](tl-T//4,th-T//4);proj=x*cs+y*sn
 z=proj+(R*R-x**2-y**2+proj**2).sqrt();Z=Q(z.h,S)
 dmin=Q(d.l,S);dmax=Q(d.h,S);mmax=R+KAP*Q(da,S);mmin=1+Q(dm,S)
 if Z<mmin+dmin or min(mmax,Z-dmin)<mmin:return 'i',None
 p=min(mmax+dmax,Z);q=min(mmax-dmin,Z-2*dmin)
 if min(p,q,Z)<1:return 'i',None
 radii=[ceil(t*RS) for t in (p,q,Z)]
 req(max(radii)<=1400000,'radial bound')
 p,q,v=radii
 vv=np.maximum(np.maximum(B['profile'](p,-hh,-hl,TAB),B['profile'](q,T//2+hl,T//2+hh,TAB)),B['profile'](v,tl,th,TAB))
 margin=score(vv)
 return ('c' if margin>0 else 'o'),margin
def inner(box,sgn,probe,budget,old=None):
 stack=[(-T//4,T//4)];tree=[];n=0;worst=None
 while stack and n<budget:
  tl,th=stack.pop()
  if old is not None:
   req(n<len(old),'short inner tree');rec=old[n];req(rec[1:3]==[tl,th],'inner interval')
   if rec[0]=='s':
    mid=rec[3];req(tl<mid<th,'inner split');tree.append(rec);stack.extend([(mid,th),(tl,mid)]);n+=1;continue
  n+=1;status,margin=witness(box,sgn,tl,th,probe)
  if old is not None:req(rec==[status,tl,th] and status in ('i','c'),'inner replay')
  if status in ('i','c'):
   tree.append([status,tl,th])
   if margin is not None:worst=margin if worst is None else min(worst,margin)
  elif th-tl<=1:return False,n,[],None
  else:
   mid=(tl+th)//2;tree.append(['s',tl,th,mid]);stack.extend([(mid,th),(tl,mid)])
 if stack:return False,n,[],None
 if old is not None:req(len(old)==n,'inner count')
 return True,n,tree,worst
def split(box):
 hl,hh,dl,dh=box
 if hh-hl<=1 and dh-dl<=1:return None
 j=0 if hh-hl>1 and (dh-dl<=1 or Q(hh-hl,T)*Q(6284,1000)>=Q(dh-dl,RS)) else 2
 mid=(box[j]+box[j+1])//2
 return j,mid,*children(box,j,mid)
def children(box,j,mid):
 req(j in (0,2) and box[j]<mid<box[j+1],'outer split')
 a=list(box);b=list(box);a[j+1]=mid;b[j]=mid;return tuple(a),tuple(b)
def priority(box):
 # Fixed, deterministic proposals. Small h benefits from a slightly
 # higher probe and smaller horizontal shift; large h uses Gu's probe.
 h=(box[0]+box[1])*3.141592653589793/T
 order=[0,1,2,4,3,5,6,9,10,7,8,15,16,17,18,19,20,21,22,23,24,25,26,11,12,13,14]
 if h<.12:order=[1,4,5,2,15,20,22,0]+[j for j in order if j not in [1,4,5,2,15,20,22,0]]
 return order
def main():
 p=argparse.ArgumentParser();p.add_argument('--target',default='.520');p.add_argument('--output',required=True);p.add_argument('--budget',type=int,default=2000000);p.add_argument('--verify');a=p.parse_args()
 req(__debug__,'assertions')
 setup(a.target);start=time.time()
 # h=pi/2-gamma, gamma>=SEP/2.  Rounded root includes every actual
 # configuration. Reflection makes d>=0 without restricting the domain.
 hh=ceil(Q(((PI/2-SEP/2)/TAU*T).h,S))
 root=(0,hh,0,D);stack=[root];tree=[];n=inner_n=cert=pair_n=inf=0;openb=[];margin=None;used={}
 old=json.loads(Path(a.verify).read_text()) if a.verify else None
 if old:req(old['complete'] and old['root']==list(root) and old['target']==str(Q(a.target)),'prior cover')
 while stack and inner_n+n<a.budget:
  box=stack.pop()
  if old:
   req(n<len(old['tree']),'outer tree short');record=old['tree'][n];req(record[1]==list(box),'outer box')
   if record[0]=='s':
    j,m=record[2:];l,u=children(box,j,m);stack.extend([u,l]);tree.append(record);n+=1;continue
  n+=1
  if infeasible(box):
   rec=['i',list(box)];inf+=1
  else:
   v=score(pair(box))
   if v>0:
    rec=['p',list(box)];pair_n+=1;margin=v if margin is None else min(v,margin)
   else:
    rec=None
    # q minimal angular separation must be retained for v to be q-eligible
    # on the reflected half-circle. Otherwise use only the two-point test.
    if (PI/2-TAU*Q(box[1],T)).l>cv(SEP).h:
     # Broad boxes are cheaper to split than to test every probe.
     width=max(Q(box[1]-box[0],T)*Q(6284,1000),Q(box[3]-box[2],RS))
     choices=([record[2]] if old and record[0]=='w' else (priority(box) if width<=Q(1,100) else priority(box)[:3] if width<=Q(3,100) else []))
     for i in choices:
      ok,n1,t1,m1=inner(box,1,i,4000,record[3] if old else None);inner_n+=n1
      if not ok:continue
      ok,n2,t2,m2=inner(box,-1,i,4000,record[4] if old else None);inner_n+=n2
      if not ok:continue
      rec=['w',list(box),i,t1,t2];cert+=1;used[i]=used.get(i,0)+1
      ms=[x for x in (m1,m2,margin) if x is not None];margin=min(ms) if ms else None
      break
    if rec is None:
     sp=split(box)
     if sp is None:rec=['o',list(box)];openb.append(list(box))
     else:
      j,m,l,u=sp;rec=['s',list(box),j,m];stack.extend([u,l])
  if old:req(record==rec and rec[0]!='o','outer replay')
  tree.append(rec)
  if n%500==0:print('R23 COVER',a.target,n,inner_n,cert,pair_n,inf,len(stack),len(openb),round(time.time()-start,1),flush=True)
 complete=not stack and not openb
 req(not complete or n==2*(cert+pair_n+inf)-1,'outer cover count')
 if old:req(len(old['tree'])==n and complete,'replay complete')
 out={'target':str(Q(a.target)),'R':str(R),'root':list(root),'complete':complete,'outer_nodes':n,'inner_evaluations':inner_n,'witness_cells':cert,'pair_cells':pair_n,'infeasible_cells':inf,'open':openb,'pending':[list(b) for b in stack],'minimum_relative_margin':str(margin),'probe_counts':used,'scope':'conditional on Gu weighted-integral and cusp lemmas; exact universal geometry','tree':tree}
 if old:
  # Search may have evaluated rejected proposals, which replay omits.
  for key in ('target','R','root','complete','outer_nodes','witness_cells','pair_cells','infeasible_cells','open','pending','minimum_relative_margin','tree'):
   req(old[key]==out[key],'replay mismatch '+key)
 Path(a.output).write_text(json.dumps(out,separators=(',',':')))
 print('R23 DIRECT COVER', {k:v for k,v in out.items() if k not in ('tree','open','pending')},'seconds',time.time()-start,flush=True)
if __name__=='__main__':
 PI_HI=B['PI_HI'];main()
