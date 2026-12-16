#!/usr/bin/env python3
"""R21 pilot: joint convex stage mixtures and moving-center LP.
Float LP proposes weights only; exact integer replay accepts witnesses.
"""
import argparse,json,runpy,multiprocessing as mp
from pathlib import Path
from fractions import Fraction as F
from math import floor
C=runpy.run_path(str(Path(__file__).with_name('r21_continue.py')))['main'].__globals__
T=C['T'];S=C['S'];R=C['R'];N=C['N'];M=C['M'];req=C['req'];DEN=C['DEN']
W=10**7;G=None
def mix(P,weights):
 B=G['BINS'];req(len(weights)==B,'weight bins')
 out=[]
 for j,row in enumerate(weights):
  req(len(row)>0 and len({s for s,w in row})==len(row) and all(type(s)==type(w)==int and 0<=s<len(P) and w>0 for s,w in row) and sum(w for s,w in row)==W,'convex weights')
  out.append([sum(w*P[s][j][e] for s,w in row)//W for e in range(8)])
 return out
def candidates(P,j):
 rows=[tuple(p[j]) for p in P];keep=[]
 for s,r in enumerate(rows):
  if any(all(a<=b for a,b in zip(r,q)) and (r!=q or t<s) for t,q in enumerate(rows) if t!=s):continue
  keep.append(s)
 req(bool(keep),'stage frontier')
 return keep
def lp(P,normal,prior):
 import numpy as np
 from scipy.sparse import coo_matrix
 from scipy.optimize import linprog
 B,sc=G['BINS'],G['S'];st=[candidates(P,j) for j in range(B)];offset=[17]
 for row in st:offset.append(offset[-1]+len(row))
 n=offset[-1];rr=[];cc=[];vv=[];er=[];ec=[];ev=[];i=0
 for j,row in enumerate(st):
  k,c,s=N['geom'](j,normal[j])
  for pos,u in enumerate(row):er.append(j);ec.append(offset[j]+pos);ev.append(1.)
  for e in range(8):
   coeff=[-float(F(k*P[u][j][e]//sc,DEN)) for u in row]
   for x in (c.lo,c.hi):
    for y in (s.lo,s.hi):
     rr.extend([i]*(3+len(row)));cc.extend([0,1+2*e,2+2*e,*range(offset[j],offset[j+1])]);vv.extend([1.,x/sc,y/sc,*coeff]);i+=1
 mat=coo_matrix((vv,(rr,cc)),shape=(i,n)).tocsr()
 eq=coo_matrix((ev,(er,ec)),shape=(B,n)).tocsr()
 obj=np.zeros(n);obj[0]=-1
 ans=linprog(obj,A_ub=mat,b_ub=np.zeros(i),A_eq=eq,b_eq=np.ones(B),bounds=[(None,None)]+[(-.25,.25)]*16+[(0,1)]*(n-17),method='highs',options={'dual_feasibility_tolerance':1e-8,'primal_feasibility_tolerance':1e-8})
 if not ans.success:return None
 sh=[[round(float(ans.x[1+2*e])*W),round(float(ans.x[2+2*e])*W)] for e in range(8)]
 if any(sum(x*x for x in p)>=5_000_000**2 for p in sh):return None
 weights=[]
 for j,row in enumerate(st):
  v=[max(0.,float(x)) for x in ans.x[offset[j]:offset[j+1]]]
  total=sum(v)
  if total<=0:return None
  q=[floor(x/total*W) for x in v];q[max(range(len(v)),key=lambda i:v[i])]+=W-sum(q)
  if min(q)<0:return None
  weights.append([[s,z] for s,z in zip(row,q) if z])
 return sh,weights
def work(task):
 i,old,root,ts=C['terminals'](task)
 path,box,raw,seed,base=min(ts,key=lambda t:t[4])
 P,_=S['prefixes'](box,raw)
 normal=N['choose_normals'](P[-1],seed);safe,stops=S['select'](P,seed,normal)
 discrete,dw=S['optimize'](P,seed,N['choose_normals'](safe,seed))
 req(dw is not None,'discrete witness')
 best=discrete;sh=dw['shifts'];normal=dw['normals'];weights=[[[s,W]] for s in dw['stops']]
 selected=mix(P,weights);req(N['clearance'](selected,normal,sh)==discrete,'one-hot baseline')
 for _ in range(3):
  sol=lp(P,normal,sh)
  if sol is None:break
  c,ws=sol;safe=mix(P,ws);ns=N['choose_normals'](safe,c)
  v=N['clearance'](safe,ns,c)
  if v<=best:break
  best,sh,normal,weights=v,c,ns,ws
 # Fresh scalar reconstruction of every used common prefix, with one
 # selected stage per bin per call. Only used stage numbers are needed.
 used=sorted({s for row in weights for s,w in row});exact=[None]*len(P)
 for s in used:
  exact[s],ss=N['radial'](box,raw,seed,[s]*G['BINS'])
  req(exact[s]==P[s] and ss==[s]*G['BINS'],'independent scalar prefix')
 req(N['clearance'](mix(exact,weights),normal,sh)==best,'exact mixture')
 return {'id':i,'path':path,'box':list(box),'inherited':base,'discrete':discrete,'mixture':best,'mixed_bins':sum(len(row)>1 for row in weights),'used_stages':used,'weights':weights,'normals':normal,'shifts':sh,'changes':[[j,k] for j,k in enumerate(raw) if k!=root[j]]}
def main():
 global G
 p=argparse.ArgumentParser()
 for k in ('r18','r18_replay','r19','stage','r20','focus','output'):p.add_argument(k)
 for k in ('source','bank','r11','r13','r10','search','free','search_replay','free_replay'):p.add_argument('--'+k,required=True)
 p.add_argument('--target',default='.518');p.add_argument('--goal',default='.516');p.add_argument('--depth',type=int,default=0);p.add_argument('--budget',type=int,default=1);p.add_argument('--count',type=int,default=6)
 a=p.parse_args();C['setup'](a);G=C['G'];tasks=sorted(M['TASKS'],key=lambda t:C['BASE'][t[0]])[:a.count];rows=[]
 with mp.get_context('fork').Pool(min(6,a.count)) as pool:
  for row in pool.imap_unordered(work,tasks,chunksize=1):
   rows.append(row);print('MIXTURE EXACT',row['id'],row['path'],float(F(row['discrete'],DEN)),float(F(row['mixture'],DEN)),row['mixed_bins'],flush=True)
 req(len(rows)==a.count,'pilot count')
 out={'count':len(rows),'improved_over_discrete':sum(r['mixture']>r['discrete'] for r in rows),'minimum_discrete':str(F(min(r['discrete'] for r in rows),DEN)),'minimum_mixture':str(F(min(r['mixture'] for r in rows),DEN)),'total_mixed_bins':sum(r['mixed_bins'] for r in rows),'scope':'local pilot of old terminal boxes, no universal claim; exact integer convex stage combinations','rows':sorted(rows,key=lambda r:r['id'])}
 print('R21 MIXTURE PILOT PASS',{k:v for k,v in out.items() if k!='rows'},flush=True);Path(a.output).write_text(json.dumps(out,indent=2))
if __name__=='__main__':main()
