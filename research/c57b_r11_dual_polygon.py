#!/usr/bin/env python3
"""R11: combine variable-source polygons with exact moment dual support
and independent center optimization. Local certificates only."""
import argparse,json
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
from c57b_r11_polygon import *
from c57b_r8 import D,K,T,fl,cut
from c57b_r8_adaptive import solve,Hdual
from c57b_r6_dual import tangent_rows,lower_dual
I=[False]+[bool(i%2==0) for i in range(1,len(K))]
R=Q(13,25)
RADII=[Q(k,100) for k in range(54,73,2)]
M=32
CENTERS=[C(Q(x,100),Q(y,100)) for x,y in [(0,0),(2,0),(-2,0),(0,2),(0,-2),(0,4),(0,-4),(2,4),(2,-4)]]
def geometry(b):
 box=[(Q(int(l),D),Q(int(h),D)) for l,h in b];u,zz,B=make_geometry(K,I,RADII,M)
 tails=[tail_exact(K,box,r) for r in RADII];best=(-np.inf,None)
 for c in CENTERS:
  scores,v=edge_scores(zz,B,K,box,RADII,c,tails);score,path=max_cycle(scores)
  if score>best[0]:best=(score,(c,path,[unit(tuple(v[a,path[a],path[(a+1)%len(u)]])) for a in range(len(u))]))
 return box,best
def check(b,rows,path,normals,c,weights=None,propose=False):
 box=[(Q(int(l),D),Q(int(h),D)) for l,h in b];u=list(points(M));A=len(u)
 assert len(path)==len(normals)==A
 z=[scale(t,RADII[i]) for t,i in zip(u,path)]
 assert all(a[0]*b[1]-a[1]*b[0]>0 for a,b in zip(z,z[1:]+z[:1]))
 B=[complex_basis(t,K,I) for t in z];tails={r:tail_exact(K,box,r) for r in set(RADII[i] for i in path)}
 out=[];old=[];saved={};attempted=0
 for a in range(A):
  v=normals[a];assert sq(v)==1
  j=(a+1)%A;r=max(RADII[path[a]],RADII[path[j]])
  gap=tails[r]+curvature(K,box,r)*sq(sub(z[a],z[j]))/8
  lower=[];base=[]
  for k in (a,j):
   wq=[dot(v,basis) for basis in B[k]]
   raw=dot(v,z[k])+sum(min(l*t,h*t) for (l,h),t in zip(box,wq))-gap
   best=raw;key=str(a)+':'+str(k)
   if (propose and raw-dot(v,c)<R+Q(6,1000)) or (weights is not None and key in weights):
    w=[fl(T*x) for x in wq]
    assert all(abs(l)<=2 and abs(h)<=2 for l,h in box)
    # Exact error of floor quantizing the support coefficients.
    err=2*len(K)*Q(1,T)
    if propose:
     attempted+=1;_,ans=solve(b,w,rows)
     m=ans[1] if ans else None
    else:m=weights[key]
    if m is not None:
     val=dot(v,z[k])+Q(lower_dual(b,w,rows,m,Hdual),D*T)-err-gap
     if val>best:best=val;saved[key]=m
   lower.append(best);base.append(raw)
  out.append(min(lower));old.append(min(base))
 return out,old,saved,attempted
def center_opt(normals,a,c):
 # Floating LP proposes a center; every accepted margin below is exact.
 res=linprog([0,0,-1],A_ub=[[float(x),float(y),1] for x,y in normals],b_ub=list(map(float,a)),bounds=[(-.1,.1),(-.1,.1),(None,None)],method='highs')
 d=tuple(Q(round(float(x)*10**6),10**6) for x in res.x[:2]) if res.success else c
 def val(t):return min(x-dot(v,t) for x,v in zip(a,normals))
 return (d,val(d)) if val(d)>val(c) else (c,val(c))
def main():
 p=argparse.ArgumentParser();p.add_argument('frontier');p.add_argument('psd');p.add_argument('output');p.add_argument('--count',type=int,default=24);a=p.parse_args()
 d=json.loads(Path(a.frontier).read_text());stored=json.loads(Path(a.psd).read_text())
 assert all(cut(Q(s),v,w)==(row,B) for row,B,s,v,w in stored)
 fixed=[(row,B) for row,B,s,v,w in stored]
 cases=sorted((r for r in d['cases'] if not r['variable']['accepted']),key=lambda r:r['variable']['proposal'],reverse=True)[:a.count];out=[]
 for r in cases:
  b=np.array(r['box'],dtype=np.int64);rows=tangent_rows(b,D,K)+fixed;box,(prop,(c,path,normals))=geometry(b)
  vals,base,weights,n=check(b,rows,path,normals,c,propose=True)
  c0,old=center_opt(normals,base,c);c1,new=center_opt(normals,vals,c)
  assert new>=min(x-dot(v,c) for x,v in zip(vals,normals))
  ok=new>=R and sq(c1)<R*R
  rec={'id':r['id'],'proposal':prop,'baseline_center_optimized':float(old),'dual_center_optimized':float(new),'accepted':ok,'dual_calls':n}
  if ok:
   replay,_,_,_=check(b,rows,path,normals,c1,weights=weights)
   assert min(x-dot(v,c1) for x,v in zip(replay,normals))==new
   rec.update({'box':r['box'],'path':path,'normals':[list(map(str,v)) for v in normals],'center':list(map(str,c1)),'weights':weights,'lower_floor':str(Q((new*S).numerator//(new*S).denominator,S))})
  out.append(rec);print('DUAL POLYGON',r['id'],float(old),float(new),ok,n,flush=True)
 result={'tested':len(out),'center_only':sum(v['baseline_center_optimized']>=float(R) for v in out),'dual_certified':sum(v['accepted'] for v in out),'dual_calls':sum(v['dual_calls'] for v in out),'results':out,'scope':'local exact support only; not a global lower bound'}
 Path(a.output).write_text(json.dumps(result,indent=2));print('DUAL POLYGON SUMMARY',{k:v for k,v in result.items() if k!='results'},flush=True)
if __name__=='__main__':main()
