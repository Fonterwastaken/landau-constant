#!/usr/bin/env python3
"""R11: exact free-normal star-polygon certificates, with floating graph search only.
A certificate covers a coefficient box, not merely its midpoint. No universal
bound follows until every admissible box is covered.
"""
from fractions import Fraction as Q
from math import isqrt
from pathlib import Path
import argparse, ast, json, time
import numpy as np
from c57b_r3 import C,Z,add,sub,mul,scale,sq,l1
from c57b_r7_contour import points,unit,dot
P=Path(__file__).parent
S=10**9
def ceil(x):return -((-x.numerator)//x.denominator)
def sqrtup(x):
 assert x>=0
 y=ceil(x*S*S);z=isqrt(y)
 return Q(z+(z*z<y),S)
def tail_exact(K,box,r):
 # Parseval for f' and Cauchy-Schwarz, with complex coefficients
 # represented by real/imaginary coordinate intervals.
 N=max(K);best=Q(2)*r**(N+1)/(1-r)
 for s in map(Q,['.65','.70','.75','.80','.85','.90','.94','.97']):
  if s<=r:continue
  rem=(1-s*s)**-2-1-sum(k*k*max(l,-h,Q(0))**2*s**(2*k-2) for k,(l,h) in zip(K,box))
  if rem<0:continue # no need to use infeasibility in this certificate
  q=(r/s)**2;M=max(50,N+8)
  fac=s*s*(sum(q**k/Q(k*k) for k in range(N+1,M+1))+q**(M+1)/((M+1)**2*(1-q)))
  best=min(best,sqrtup(rem*fac))
 return best
def complex_basis(z,K,I):
 out=[]
 for k,imag in zip(K,I):
  p=C(1)
  for _ in range(k):p=mul(p,z)
  out.append((-p[1],p[0]) if imag else p)
 return out
def make_geometry(K,I,radii,M):
 u=list(points(M));z=np.array([complex(float(x),float(y)) for x,y in u])[:,None]*np.array(radii,float)[None,:]
 B=z[:,:,None]**np.array(K)[None,None,:]*np.array([1j if i else 1 for i in I])[None,None,:]
 B=np.stack((B.real,B.imag),axis=-1);zz=np.stack((z.real,z.imag),axis=-1)
 return u,zz,B
def curvature(K,box,r):
 return sum(k*(k-1)*max(abs(l),abs(h))*r**(k-2) for k,(l,h) in zip(K,box))
def edge_scores(zz,B,K,box,radii,c,tails):
 x=np.array([float((l+h)/2) for l,h in box]);w=np.array([float((h-l)/2) for l,h in box])
 g=zz+np.einsum('alkd,k->ald',B,x)-np.array(c,float)
 a=g[:,:,None,:];b=np.roll(g,-1,axis=0)[:,None,:,:];d=b-a
 t=np.clip(-np.sum(a*d,axis=-1)/np.maximum(np.sum(d*d,axis=-1),1e-30),0,1)
 v=a+t[...,None]*d;v=v/np.maximum(np.linalg.norm(v,axis=-1)[...,None],1e-30)
 wa=np.einsum('aijd,aikd->aijk',v,B)
 wb=np.einsum('aijd,ajkd->aijk',v,np.roll(B,-1,axis=0))
 lo=np.minimum(np.sum(v*a,axis=-1)-np.abs(wa)@w,np.sum(v*b,axis=-1)-np.abs(wb)@w)
 delta=np.roll(zz,-1,axis=0)[:,None,:,:]-zz[:,:,None,:]
 L=len(radii);idx=np.maximum.outer(np.arange(L),np.arange(L))
 cur=np.array([float(curvature(K,box,r)) for r in radii])
 gap=np.array(tails,float)[idx]+cur[idx]*np.sum(delta*delta,axis=-1)/8
 out=lo-gap
 # Adjacent rays, with only local radial jumps; constant radii are included.
 out[:,np.abs(np.arange(L)[:,None]-np.arange(L)[None,:])>2]=-np.inf
 return out,v
def max_cycle(scores):
 A,L,_=scores.shape;dp=np.full((L,L),-np.inf);np.fill_diagonal(dp,np.inf);prev=[]
 for a in range(A):
  q=np.minimum(dp[:,:,None],scores[a][None,:,:]);prev.append(q.argmax(axis=1));dp=q.max(axis=1)
 start=int(np.argmax(np.diag(dp)));cur=start;path=[cur]
 for a in range(A-1,-1,-1):
  cur=int(prev[a][start,cur]);path.append(cur)
 assert cur==start
 return float(dp[start,start]),list(reversed(path))[:-1]
def verify(K,I,box,radii,M,c,path,normals):
 u=list(points(M));A=len(u)
 assert len(path)==len(normals)==A and all(type(i)==int and 0<=i<len(radii) for i in path)
 assert all(0<r<1 for r in radii) and len(box)==len(K)==len(I)
 assert all(l<=h for l,h in box)
 z=[scale(t,radii[i]) for t,i in zip(u,path)]
 # Consecutive rays form positive oriented triangles (0,z_i,z_(i+1)).
 # They tile a simple star-shaped polygon with 0 in its interior.
 assert all(a[0]*b[1]-a[1]*b[0]>0 for a,b in zip(z,z[1:]+z[:1]))
 B=[complex_basis(t,K,I) for t in z];tails={r:tail_exact(K,box,r) for r in set(radii[i] for i in path)}
 best=None
 for a in range(A):
  b=(a+1)%A;v=normals[a];assert sq(v)==1
  r=max(radii[path[a]],radii[path[b]])
  gap=tails[r]+curvature(K,box,r)*sq(sub(z[a],z[b]))/8
  # The straight-segment interpolation remainder of P is <= ||P''|| L²/8.
  # The omitted holomorphic tail is uniformly bounded on the entire chord.
  for k in (a,b):
   w=[dot(v,basis) for basis in B[k]]
   lo=dot(v,sub(z[k],c))+sum(min(l*t,h*t) for (l,h),t in zip(box,w))-gap
   best=lo if best is None else min(best,lo)
 assert best is not None
 # The known image point 0 lies in B(c,best). No winding assumption.
 assert best>0 and sq(c)<best*best
 return best
def search(K,I,box,radii,M,centers,target):
 u,zz,B=make_geometry(K,I,radii,M);tails=[tail_exact(K,box,r) for r in radii];A=len(u)
 fixed=(-np.inf,None);free=(-np.inf,None)
 for c in centers:
  if sq(c)>=target*target:continue
  scores,v=edge_scores(zz,B,K,box,radii,c,tails)
  fs=np.diagonal(scores,axis1=1,axis2=2).min(axis=0);j=int(fs.argmax());val=float(fs[j])
  if val>fixed[0]:fixed=(val,(c,[j]*A,[unit(tuple(v[a,j,j])) for a in range(A)]))
  val,path=max_cycle(scores)
  if val>free[0]:free=(val,(c,path,[unit(tuple(v[a,path[a],path[(a+1)%A]])) for a in range(A)]))
 def accept(which):
  val,w=which
  if val<float(target)-1e-7:return {'proposal':val,'accepted':False}
  c,path,normals=w
  try:margin=verify(K,I,box,radii,M,c,path,normals)
  except AssertionError:return {'proposal':val,'accepted':False,'replay':'failed'}
  record={'proposal':val,'accepted':margin>=target,'lower':str(Q((margin*S).numerator//(margin*S).denominator,S)),'center':list(map(str,c)),'path':path,'normals':[list(map(str,v)) for v in normals]}
  assert verify(K,I,box,radii,M,tuple(map(Q,record['center'])),record['path'],[tuple(map(Q,v)) for v in record['normals']])==margin
  return record
 return {'fixed':accept(fixed),'variable':accept(free)}
def obstruction():
 # Exact Taylor coefficients for the Uyar axial obstruction, plus a small
 # full complex coefficient neighborhood. Conditional on normalized Bloch class.
 tree=ast.parse((P/'c57b_obstruction_certificate.py').read_text())
 ns=next(ast.literal_eval(x.value) for x in tree.body if isinstance(x,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='ns' for t in x.targets))
 N=96;log=[Q(0)]*73
 for k,n in enumerate(ns,1):log[2*k]=Q(997*n,10**10)
 a=[Q(1)]
 for k in range(1,N):a.append(sum(j*log[j]*a[k-j] for j in range(1,min(k,72)+1))/k)
 K=[];I=[];box=[];eps=Q(1,100000)
 for k in range(3,N+1):
  p=Q(round(a[k-1]/k*10**12),10**12)
  for imag in (False,True):
   m=Q(0) if imag else p;K.append(k);I.append(imag);box.append((m-eps,m+eps))
 radii=[Q(k,1000) for k in range(780,861,10)]
 centers=[C(0,Q(k,1000)) for k in range(165,176,2)]
 out=search(K,I,box,radii,64,centers,Q(13,25))
 assert out['variable']['accepted']
 print('OBSTRUCTION NEIGHBORHOOD', {x:{k:v for k,v in y.items() if k not in ('path','normals')} for x,y in out.items()},flush=True)
 return {'degree':N,'epsilon':str(eps),'radii':list(map(str,radii)),'M':64,'result':out}
def frontier(path,count):
 from c57b_r8 import D,K
 I=[False]+[bool(i%2==0) for i in range(1,len(K))]
 data=np.load(path);ids=data['ids'];boxes=data['boxes'];radii=[Q(k,100) for k in range(54,73,2)]
 # Screening only: rank the whole checkpoint by optimistic per-ray support.
 # The chosen sample is deliberately biased, not a population success rate.
 u,zz,B=make_geometry(K,I,radii,8);flat=B.reshape(-1,len(K),2)
 fixed_all=[];gain_all=[]
 for start in range(0,len(ids),512):
  b=boxes[start:start+512];mid=b.mean(axis=2)/D;wid=(b[:,:,1]-b[:,:,0])/(2*D)
  f=zz.reshape(-1,2)[None,:,:]+np.einsum('nk,pkd->npd',mid,flat)
  norm=np.maximum(np.linalg.norm(f,axis=-1),1e-30);v=f/norm[:,:,None]
  w=np.einsum('npd,pkd->npk',v,flat)
  from c57b_r8 import residual_tail,U
  e=np.stack([residual_tail(b,r)/U for r in radii],axis=1)
  lo=(norm-np.einsum('npk,nk->np',abs(w),wid)).reshape(len(b),len(u),len(radii))-e[:,None,:]
  fixed=lo.min(axis=1).max(axis=1);free=lo.max(axis=2).min(axis=1)
  fixed_all.extend(fixed.tolist());gain_all.extend((free-fixed).tolist())
 order=np.argsort(np.asarray(fixed_all)+np.asarray(gain_all),kind='stable')
 selected=order[-min(count,len(ids)):]
 centers=[C(x,y) for x,y in [(0,0),(.02,0),(-.02,0),(0,.02),(0,-.02),(0,.04),(0,-.04),(.02,.04),(.02,-.04)]]
 centers=[tuple(Q(str(float(t))) for t in c) for c in centers]
 out=[]
 for i in selected[::-1]:
  box=[(Q(int(l),D),Q(int(h),D)) for l,h in boxes[i]]
  res=search(K,I,box,radii,32,centers,Q(13,25))
  rec={'id':int(ids[i]),'box':boxes[i].tolist(),**res};out.append(rec)
  print('frontier',rec['id'],res['fixed']['proposal'],res['variable']['proposal'],res['fixed']['accepted'],res['variable']['accepted'],flush=True)
  # Release large temporary exact fractions between cases.
 summary={'frontier_input':len(ids),'tested':len(out),'fixed_certified':sum(v['fixed']['accepted'] for v in out),'variable_certified':sum(v['variable']['accepted'] for v in out),'variable_only':sum(v['variable']['accepted'] and not v['fixed']['accepted'] for v in out)}
 print('FRONTIER SUMMARY',summary,flush=True)
 return {**summary,'M':32,'radii':list(map(str,radii)),'cases':out}
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--frontier');p.add_argument('--count',type=int,default=64);p.add_argument('--output',required=True);a=p.parse_args()
 t=time.monotonic();out=frontier(a.frontier,a.count) if a.frontier else obstruction()
 out['seconds']=time.monotonic()-t;out['scope']='local coefficient family certificates only; no universal Landau bound'
 Path(a.output).write_text(json.dumps(out,indent=2));print('R11 replay complete',out['seconds'],flush=True)
