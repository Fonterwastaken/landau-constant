#!/usr/bin/env python3
"""Direct GLOBAL linear log-moment functional: outer SDP via exact rank-one dual cuts.
No boxes; this is a bound on an integrated log derivative, not Landau's constant.
"""
from fractions import Fraction as Q
from pathlib import Path
import numpy as np
from scipy.optimize import linprog
import json,time
P=Path(__file__).parent
RADII=list(map(Q,['.15','.30','.45','.55','.65','.75','.85','.92','.97']))
def log_upper(s):
 x=s*s
 return sum(x**j/j for j in range(1,161))+x**161/(161*(1-x))

def solve(N,r,iterations=100):
 js=list(range(2,N+1));b=[log_upper(s) for s in RADII]
 caps=[min(2*q/s**j for s,q in zip(RADII,b)) for j in js];caps[0]=min(caps[0],Q(1))
 objective=[r**(j+1)*c/(j+1) for j,c in zip(js,caps)]
 w=np.array(objective,float);cp=np.array(caps,float);rows=[];rhs=[];records=[]
 for iteration in range(iterations):
  res=linprog(w,A_ub=np.array(rows,float) if rows else None,b_ub=np.array(rhs,float) if rows else None,bounds=[(-1,1)]*len(js),method='highs')
  assert res.success
  x=res.x*cp;new=0;worst=0
  for s,q in zip(RADII,b):
   mat=np.eye(N+1)*float(q)
   for j,c in zip(js,x):
    z=np.arange(N+1-j);mat[z+j,z]=-c*float(s**j)/2;mat[z,z+j]=mat[z+j,z]
   ev,vec=np.linalg.eigh(mat);worst=min(worst,float(ev[0]))
   for ind in np.flatnonzero(ev< -1e-8)[:3]:
    v=[int(round(float(a)*100000)) for a in vec[:,ind]];norm=sum(a*a for a in v);assert norm>0
    row=[s**j*c*Q(sum(v[t+j]*v[t] for t in range(N+1-j)),norm) for j,c in zip(js,caps)]
    rows.append(row);rhs.append(q);records.append({'s':str(s),'v':v});new+=1
  if iteration%20==0 or new==0:print(N,iteration,len(rows),float(res.fun),worst,flush=True)
  if new==0:break
 res=linprog(w,A_ub=np.array(rows,float),b_ub=np.array(rhs,float),bounds=[(-1,1)]*len(js),method='highs');assert res.success
 weights=[Q(max(0,round(float(-v)*10**12)),10**12) for v in res.ineqlin.marginals]
 active=[i for i,v in enumerate(weights) if v]
 combined=[c+sum(weights[i]*rows[i][j] for i in active) for j,c in enumerate(objective)]
 exact=-sum(abs(x) for x in combined)-sum(weights[i]*rhs[i] for i in active)
 tail=min(2*q*r*(r/s)**(N+1)/((N+2)*(1-r/s)) for s,q in zip(RADII,b) if s>r)
 lower=exact-tail
 rec={'degree':N,'r':str(r),'cuts':len(rows),'iterations':iteration+1,'active':len(active),'truncated_exact_lower':float(exact),'tail_upper':float(tail),'full_integral_lower':float(lower),'float_lp_objective':float(res.fun),'lower_exact':str(lower),'witnesses':[dict(records[i],weight=str(weights[i])) for i in active]}
 replay(N,r,rec);return rec

def replay(N,r,rec):
 js=list(range(2,N+1));b=[log_upper(s) for s in RADII];caps=[min(2*q/s**j for s,q in zip(RADII,b)) for j in js];caps[0]=min(caps[0],Q(1));obj=[r**(j+1)*c/(j+1) for j,c in zip(js,caps)];B=Q(0)
 for w in rec['witnesses']:
  s=Q(w['s']);v=w['v'];lam=Q(w['weight']);norm=sum(a*a for a in v);assert lam>=0 and norm>0 and len(v)==N+1
  for i,(j,c) in enumerate(zip(js,caps)):obj[i]+=lam*s**j*c*Q(sum(v[t+j]*v[t] for t in range(N+1-j)),norm)
  B+=lam*log_upper(s)
 tail=min(2*q*r*(r/s)**(N+1)/((N+2)*(1-r/s)) for s,q in zip(RADII,b) if s>r)
 assert -sum(abs(x) for x in obj)-B-tail==Q(rec['lower_exact'])
if __name__=='__main__':
 t=time.monotonic();out=[]
 for n in [8,16,32]:
  rec=solve(n,Q(7,10));out.append(rec);print({k:v for k,v in rec.items() if k not in ('lower_exact','witnesses')},flush=True)
 (P/'c57b_r9_global_moments_results.json').write_text(json.dumps({'results':out,'seconds':time.monotonic()-t,'note':'global integrated real log bound; not a Landau lower bound'},indent=2))
