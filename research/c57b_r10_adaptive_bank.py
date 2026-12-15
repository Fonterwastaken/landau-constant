#!/usr/bin/env python3
"""Adaptive rank-one degree-120 real-bank profiles from LP dual proposals.
A sample of weak leaves only, not a global certificate. Preserve old profiles.
"""
import argparse,runpy,json,hashlib
from pathlib import Path
from fractions import Fraction as F
import numpy as np
from scipy.optimize import linprog
EXPECTED='85efdfb995aa74acb793cf9fece1ee810b6e8664bf1cf0daa140dbdb6b6b905f'
def main():
 p=argparse.ArgumentParser();p.add_argument('source');p.add_argument('output');p.add_argument('--stride',type=int,default=1);a=p.parse_args()
 src=Path(a.source);assert hashlib.sha256(src.read_bytes()).hexdigest()==EXPECTED
 g=runpy.run_path(str(src))['main'].__globals__
 data,tree,raw=g['decode_certificate']();g['EDGES'],g['BANDS']=g['build_bands'](data);g['BINS']=tree['bins'];g['RAW']=raw;g['SCALAR']=False
 S,Q,den,grid=g['S'],g['Q'],g['DEN'],g['GRID'];rat=g['rat'];degree=120
 # At radius .997, the uniform coefficient cap 16 remains valid at degree 120.
 assert (g['qfun'](rat(997,1000)).mul_int(2)/rat(997,1000)**degree).hi<16*S
 old_ceiling=g['method_ceiling']();print('old finite library ceiling',old_ceiling.lo/S,old_ceiling.hi/S,flush=True)
 specs=next(bank[2] for bank in data['banks'] if bank[1]==0)
 rows=[g['moment_row'](spec,degree,False) for spec in specs]
 A=np.array([row for _,row in rows],dtype=float)/S;rhs=np.array([b for b,_ in rows],dtype=float)/S
 # Real-axis c2=-1, c3=0: optimize each Hermite control over the remaining box.
 # Float LP only proposes nonnegative weights. residual_plane charges all rounding.
 new=[];edges=g['EDGES'];bounds=[(-1,-1),(0,0)]+[(-16,16)]*(degree-3)
 # Shared rank-one PSD separation, not just a larger copy of the old bank.
 # For every real integer v, nonnegativity of q-Re h on |z|=s implies
 # sum c_j s^j sum(v_i*v_(i+j))/||v||² <= q(s).
 adaptive=[];seen=set()
 radii=[400,550,700,800,875,925,960,985,995]
 for ti in [300,450,550,650,750,850]:
  ob=np.array([(ti/1000)**j for j in range(2,degree+1)])
  for it in range(12):
   opt=linprog(ob,A_ub=A,b_ub=rhs,bounds=bounds,method='highs')
   if not opt.success:break
   added=[]
   for si in radii:
    sr=si/1000;mat=np.eye(degree+1)*(-np.log1p(-sr*sr))
    for j,c in enumerate(opt.x,2):
     ii=np.arange(degree+1-j)
     mat[ii+j,ii]=mat[ii,ii+j]=-c*sr**j/2
    ev,vec=np.linalg.eigh(mat)
    for k in np.flatnonzero(ev < -1e-7)[:2]:
     v=[round(float(z)*10**6) for z in vec[:,k]]
     if not any(v):continue
     if next(z for z in v if z)!=abs(next(z for z in v if z)):v=[-z for z in v]
     key=(si,tuple(v))
     if key in seen:continue
     seen.add(key);norm=sum(z*z for z in v);pw=g['powers'](si,degree)
     rr=[];err=0
     for j in range(2,degree+1):
      term=pw[j]*rat(sum(x*y for x,y in zip(v,v[j:])),norm)
      rr.append(term.lo);err+=term.hi-term.lo
     rb=g['qfun'](rat(si,1000)).hi+16*err
     rows.append((rb,rr));added.append((rb,rr));adaptive.append({'radius':si,'vector':v})
   if not added:break
   A=np.vstack((A,np.array([row for _,row in added],dtype=float)/S))
   rhs=np.concatenate((rhs,np.array([b for b,_ in added],dtype=float)/S))
  print('PSD adaptive objective',ti,'total new rank one rows',len(adaptive),flush=True)
 for k,(lo,hi) in enumerate(zip(edges,edges[1:])):
  if k%a.stride!=0:continue
  controls=g['hermite_controls'](lo,hi,degree)
  err=(rat(hi-lo,1000)**4/(g['ONE']-rat(hi,1000))**5).hi+g['target_tail'](hi,degree).hi
  err=g['updiv'](err*Q,S)
  duals=[];planes=[]
  for ob in controls:
   opt=linprog(np.array([x.lo for x in ob],dtype=float)/S,A_ub=A,b_ub=rhs,bounds=bounds,method='highs')
   if not opt.success:break
   dual=[[i,max(0,round(-float(v)*g['MULTIPLIER']))] for i,v in enumerate(opt.ineqlin.marginals) if v<0]
   dual=[x for x in dual if x[1]]
   duals.append(dual);planes.append(g['residual_plane'](rows,dual,ob,False,err))
  if len(planes)!=4:continue
  idx=len(g['BANDS'][k])
  if idx>=256:continue
  g['BANDS'][k].append(planes);new.append({'band':k,'index':idx,'duals':duals,'planes':planes})
  if len(new)%10==0:print('new exact profiles',len(new),flush=True)
 ceil=g['method_ceiling']();print('expanded finite library ceiling',ceil.lo/S,ceil.hi/S,'profiles',len(new),flush=True)
 cuts=g['cap_constraints'](g['coefficient_caps'](data['caps']));tasks=g['all_leaves'](tree,cuts,raw)
 B=g['BINS'];block=B*len(g['BANDS']);results=[]
 for i,box,shifts in tasks:
  if i not in (378,379,341,375,376,424,340,426,343,283):continue
  chunk=list(raw[i*block:(i+1)*block]);base=g['packed_leaf'](box,shifts,chunk)
  for n in new:
   k,idx=n['band'],n['index']
   for j in range(B):
    pos=k*B+j;old=chunk[pos]
    def score(profile):
     terms=g['affine_controls'](k,j,profile)
     return sum(c+sum(v*(box[2*t] if v>=0 else box[2*t+1]) for t,v in enumerate(co)) for c,*co in terms)
    if score(idx)>score(old):chunk[pos]=idx
  # The exact upstream kernel validates the entire proposed profile choice.
  value=g['packed_leaf'](box,shifts,chunk)
  rec={'id':i,'original':base,'candidate':value,'best':max(base,value),'profiles':chunk};results.append(rec)
  print('bank sample',i,float(F(base,den)),float(F(value,den)),flush=True)
 out={'degree':degree,'coefficient_cap_radius':'997/1000','source_sha256':EXPECTED,'specs':specs,'adaptive_specs':adaptive,'new_profiles':new,'old_ceiling':[old_ceiling.lo,old_ceiling.hi],'expanded_ceiling':[ceil.lo,ceil.hi],'interval_scale':S,'denominator':den,'sample':results,'scope':'exact dual profile candidates and sampled leaves; not global coverage or Lean proof'}
 Path(a.output).write_text(json.dumps(out,indent=2));print('BANK PROBE COMPLETE',len(new),len(results),flush=True)
if __name__=='__main__':main()
