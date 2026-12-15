#!/usr/bin/env python3
"""R6: exact outer contraction and shifted directional certificates. No global proof.
Run on the original R5 focus frontier. Floating-point center search is proposal only.
"""
from c57b_r5 import Q, P, T, ce, fl, setup, exact_cert, vol, tail2
from math import isqrt
import numpy as np, gzip, json, hashlib, argparse
from functools import lru_cache
_setup=lru_cache(None)(lambda n,K,r,M: __import__("c57b_r5").setup(n,list(K),r,M))
def setup(n,K,r,M): return _setup(n,tuple(K),r,M)
from scipy.optimize import linprog
from c57b_r3 import C,mul,dtail

def canonical(x):
 return hashlib.sha256(json.dumps(x,sort_keys=True,separators=(',',':')).encode()).hexdigest()

def constraints(D,K):
 S=10**5; energies=[]; rows=[]
 for s in map(Q,['.4','.5','.6','.7','.8','.85','.9']):
  energies.append(([fl(S*k*k*s**(2*k-2)) for k in K],ce(S*D*D*((1-s*s)**-2-1))))
 for s in map(Q,['.55','.65','.75','.85','.9']):
  y=s*s;b=sum(y**j/j for j in range(1,81))+y**81/(81*(1-y))
  energies.append(([fl(S*9*s**4),fl(S*16*s**6),fl(S*16*s**6)]+[0]*8,ce(S*D*D*4*b*b)))
 S=10**8
 for t in map(Q,['.4','.6']):
  e2=min(((1-s*s)**-2-1)*(t/s)**16/(1-(t/s)**2) for s in [t+(1-t)*Q(i,20) for i in range(1,20)])
  e=min(dtail(8,t),Q(isqrt(ce(e2*S*S))+1,S))
  for x,y in directions(1):
   z=(t*x,t*y);powers=[C(1)]
   for _ in range(7):powers.append(mul(powers[-1],z))
   for dx,dy in [(Q(1),Q(0)),(Q(-1),Q(0)),(Q(0),Q(1)),(Q(0),Q(-1)),(Q(3,5),Q(4,5)),(Q(-3,5),Q(4,5)),(Q(3,5),Q(-4,5)),(Q(-3,5),Q(-4,5))]:
    w=[]
    for i,k in enumerate(K):
     a,b=powers[k-1];a,b=(-b,a) if i and i%2==0 else (a,b)
     w.append(fl(S*k*(dx*a+dy*b)))
    rows.append((w,ce(S*D*(1/(1-t*t)+e-dx))+2*D*len(K)))
 return energies,rows

def directions(M):
 for q in range(4):
  for j in range(M):
   v=Q(j,M);x=(1-v*v)/(1+v*v);y=2*v/(1+v*v)
   yield [(x,y),(-y,x),(-x,-y),(y,-x)][q]

def contract(box,D,K,passes=2):
 # Real coordinates: outward lower floor / upper ceil.
 a=box.copy(); alive=np.ones(len(a),dtype=bool); energies,rows=constraints(D,K)
 assert np.max(np.abs(a))<=2*D
 limit=2**62
 for w,B in energies:
  assert (2*D)**2*sum(w)+abs(B)<limit
 for w,B in rows:
  assert 2*D*sum(map(abs,w))+abs(B)<limit
 for _ in range(passes):
  for w,B in energies:
   w=np.asarray(w,dtype=np.int64)
   low,hi=a[:,:,0],a[:,:,1];m=np.maximum(np.maximum(low,-hi),0);terms=m*m*w;total=terms.sum(axis=1)
   alive &= total<=B
   for j,q in enumerate(w):
    if not q:continue
    v=np.maximum(B-total+terms[:,j],0)//q
    cap=np.sqrt(v).astype(np.int64)+1
    assert np.all(cap*cap>=v+1)
    a[:,j,0]=np.maximum(a[:,j,0],-cap);a[:,j,1]=np.minimum(a[:,j,1],cap)
   alive &= np.all(a[:,:,0]<=a[:,:,1],axis=1);a[~alive]=0
  for w,B in rows:
   w=np.asarray(w,dtype=np.int64);low,hi=a[:,:,0],a[:,:,1]
   terms=np.where(w>=0,low,hi)*w;total=terms.sum(axis=1);alive &= total<=B
   residual=B-total[:,None]+terms
   pos=w>0;neg=w<0
   a[:,pos,1]=np.minimum(a[:,pos,1],-((-residual[:,pos])//w[pos]))
   a[:,neg,0]=np.maximum(a[:,neg,0],residual[:,neg]//w[neg])
   alive &= np.all(a[:,:,0]<=a[:,:,1],axis=1);a[~alive]=0
 return a,alive,len(energies),len(rows)

def shifted_check(box,D,K,r,c,M=48,target=Q(13,25)):
 w,gap=setup(max(K),K,r,M); cx,cy=c
 gap+=(abs(cx)+abs(cy))/(2*M*M)
 threshold=ce((target-r+gap)*D*T)+2*D*len(K)
 for row,(x,y) in zip(w.T.tolist(),directions(M)):
  support=sum((int(lo) if v>=0 else int(hi))*v for (lo,hi),v in zip(box,row))
  if support<=threshold+ce(D*T*(cx*x+cy*y)):return False
 return True

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--focus',type=int,default=128);ap.add_argument('--passes',type=int,default=1);args=ap.parse_args()
 with gzip.open(P/'c57b_r5_focus_frontier.json.gz','rt') as f:d=json.load(f)
 D,K=d['D'],d['K'];orig=np.array(d['pending'],dtype=np.int64);root=d['result']['root_volume'];old=sum(map(vol,orig))
 assert D==245760 and K==[3,4,4,5,5,6,6,7,7,8,8] and old==d['result']['pending_volume']
 a,alive,ne,nl=contract(orig,D,K,args.passes);ids=np.flatnonzero(alive);reject=sum(map(vol,orig[~alive]));contracted=sum(map(vol,a[alive]));changed=int(np.any(a[alive]!=orig[alive],axis=(1,2)).sum())
 print('contract:',len(orig),len(ids),changed,'rejected pct root',float(Q(100*reject,root)),flush=True)
 found=np.zeros(len(orig),bool);cert=[];scores=np.full(len(orig),-np.inf);choice=np.zeros(len(orig),int);rs=list(map(Q,['.58','.60','.62']))
 for ri,r in enumerate(rs):
  w,gap=setup(max(K),K,r,48); W=w[:,::4].astype(float)/T;threshold=float(Q(13,25)-r+gap)
  for start in range(0,len(ids),4096):
   ix=ids[start:start+4096];b=a[ix];x=b[:,:,0]/D;y=b[:,:,1]/D
   sc=(x@np.maximum(W,0)+y@np.minimum(W,0)).min(axis=1)-threshold
   better=sc>scores[ix];scores[ix[better]]=sc[better];choice[ix[better]]=ri
   j=ix[(sc>0)&(~found[ix])]
   if len(j):
    good=j[exact_cert(a[j],D,r,w,gap)];found[good]=True;cert.extend({'id':int(i),'r':str(r),'center':['0','0']} for i in good)
 centered=int(found.sum());print('centered',centered,flush=True)
 remain=ids[~found[ids]];selected=remain[np.argsort(scores[remain],kind='stable')[-args.focus:]] if args.focus else []
 setups={r:setup(max(K),K,r,48) for r in rs};uv=np.array([(float(x),float(y)) for x,y in directions(48)])
 for i in selected:
  r=rs[choice[i]];w,gap=setups[r];b=a[i];W=w.astype(float)/T;lo=(b[:,0]/D)@np.maximum(W,0)+(b[:,1]/D)@np.minimum(W,0)+float(r-gap)
  res=linprog([0,0,-1],A_ub=np.column_stack((uv,np.ones(len(uv)))),b_ub=lo,bounds=[(-1,1),(-1,1),(None,None)],method='highs')
  if res.success and res.x[2]>.52:
   c=tuple(Q(round(float(v)*10**6),10**6) for v in res.x[:2]);
   if shifted_check(b,D,K,r,c):found[i]=True;cert.append({'id':int(i),'r':str(r),'center':list(map(str,c))})
 cv=sum(map(vol,orig[found]));pending=alive&~found;pv=sum(map(vol,orig[pending]));assert pv+reject+cv==old
 result={'input_pending':len(orig),'input_sha256':canonical(sorted(d['pending'])),'energy_constraints':ne,'linear_constraints':nl,'passes':args.passes,'rejected':int((~alive).sum()),'contracted_survivors':changed,'centered_certified':centered,'shifted_tested':len(selected),'shifted_certified':int(found.sum())-centered,'pending':int(pending.sum()),'old_volume':old,'rejected_volume':reject,'certified_volume':cv,'pending_volume':pv,'root_volume':root,'rejected_pct_root':float(Q(100*reject,root)),'certified_pct_root':float(Q(100*cv,root)),'pending_pct_root':float(Q(100*pv,root)),'contracted_outer_volume_pct_root':float(Q(100*contracted,root)),'best_sampled_clearance':float(.52+scores[ids].max()),'note':'original cell volume accounting; contraction is an outer enclosure, not a proof of admissibility. No global bound.'}
 (P/'c57b_r6_results.json').write_text(json.dumps(result,indent=2));(P/'c57b_r6_certificates.json').write_text(json.dumps(cert));print(json.dumps(result,indent=2))
if __name__=='__main__':main()
