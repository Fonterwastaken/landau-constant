#!/usr/bin/env python3
"""R14 alternative geometry on the SAME complete log-coordinate cover.
For each image sector choose a common arbitrary normal, not its ray axis.
Exact scalar radial envelopes, exact outward support arithmetic.
The previously verified R10/R11 guarantees are never discarded.
"""
import argparse,hashlib,itertools,json,multiprocessing as mp,runpy
from pathlib import Path
from fractions import Fraction as F
from functools import lru_cache
M=runpy.run_path(str(Path(__file__).with_name('r14_solver.py')))['main'].__globals__
req=M['req']
G=A=TARGET=None
OFFSETS=(0,-16,16,-32,32,-64,64,-128,128,-256,256,-512,512,-768,768,-1024,1024,-1536,1536,-2048,2048,-3072,3072,-4096,4096)
def radial(box,raw,seed,stops=None):
 """Reconstruct a common finite stage prefix for each bin. For each corner
 take the minimum over all its stage bounds plus the next turning budget.
 This is a lower affine bound on the actual escape length, before projection."""
 B,den=G['BINS'],G['DEN'];corners=list(itertools.product(*zip(box[::2],box[1::2])))
 windows=G['original_windows'](*G['scale_box'](box));dots=G['projections'](seed)
 indices=[]
 for k in range(len(G['BANDS'])):
  terms=[G['affine_controls'](k,j,i) for j,i in enumerate(raw[k*B:(k+1)*B])]
  indices.append([[G['range_index']([a+b*x+d*y+f*z for a,b,d,f in (t[c] for t in terms)],min) for x,y,z in corners] for c in range(4)])
 if stops is not None:req(len(stops)==B and all(type(s)==int and 0<=s<len(G['LEVELS']) for s in stops),'stage list')
 chosen=[None]*B;safe=[[den]*8 for _ in range(B)];pending=list(range(B))
 for stage in range(len(G['LEVELS'])):
  nxt=[]
  for j in pending:
   totals=[den//2]*8
   for k,controls in enumerate(indices):
    lo,hi=G['selected_bounds'](windows,stage,k,j)
    sums=[sum(G['interval_min'](control[e],lo,hi,min) for control in controls) for e in range(8)]
    slope,offset=G['band_line'](k,sum(sums));totals=[x+slope*y+offset for x,y in zip(totals,sums)]
   stop=(stage==stops[j]) if stops is not None else (min(x-y for x,y in zip(totals,dots[j]))>=TARGET or stage+1==len(G['LEVELS']))
   budget=0 if stop else G['LEVELS'][stage+1]*(den//100000)
   safe[j]=[min(x,y+budget) for x,y in zip(safe[j],totals)]
   if stop:chosen[j]=stage
   else:nxt.append(j)
  pending=nxt
  if not pending:break
 req(not pending and all(s is not None for s in chosen),'incomplete stages')
 return safe,chosen
@lru_cache(None)
def geom(j,alpha):
 B,T,S=G['BINS'],G['TURN'],G['S'];a=j*T//B;b=(j+1)*T//B
 req(type(alpha)==int and 0<=alpha<T,'normal tick')
 k=G['sin_range'](a-alpha+T//4,b-alpha+T//4).lo
 req(0<=k<=S,'normal must point forward for whole image bin')
 c,s=G['sin_tick'](alpha+T//4),G['sin_tick'](alpha)
 return k,c,s
def local(safe,j,alpha,sh):
 k,c,s=geom(j,alpha);S,den=G['S'],G['DEN']
 return min(k*r//S-G['updiv']((max(x*c.lo,x*c.hi)+max(y*s.lo,y*s.hi))*den,10**7*S) for r,(x,y) in zip(safe[j],sh))
def clearance(safe,normals,sh):
 A['center_check'](sh);req(len(normals)==G['BINS'],'normal count')
 return min(local(safe,j,a,sh) for j,a in enumerate(normals))
def choose_normals(safe,sh):
 B,T=G['BINS'],G['TURN'];step=T//B
 return [max(((j*step+step//2+d)%T for d in OFFSETS),key=lambda a:local(safe,j,a,sh)) for j in range(B)]
def propose_centers(safe,normals,prior):
 import numpy as np
 from scipy.optimize import linprog
 S,den=G['S'],G['DEN'];mat=[];rhs=[]
 for j,a in enumerate(normals):
  k,c,s=geom(j,a)
  mat.extend([x/S,y/S,1.] for x in (c.lo,c.hi) for y in (s.lo,s.hi))
  rhs.append([k*r//S for r in safe[j]])
 mat=np.asarray(mat);rhs=np.asarray(rhs,dtype=float)/den;out=[]
 for e,pr in enumerate(prior):
  ans=linprog([0.,0.,-1.],A_ub=mat,b_ub=np.repeat(rhs[:,e],4),bounds=[(-.25,.25),(-.25,.25),(None,None)],method='highs')
  c=[round(float(t)*10**7) for t in ans.x[:2]] if ans.success else pr
  out.append(c if sum(x*x for x in c)<5_000_000**2 else pr)
 return out
def worker(task):
 i,b,sh=task;old,raw,base=M['root_data'](i);rec={'id':i,'merged':base,'bound':base,'witness':None}
 if base>=TARGET:return rec
 safe,stops=radial(b,raw,sh)
 # Baseline on exactly this radial envelope, at the standard bin axis
 # (using the upstream rectangle support, not a sampled midpoint).
 axis=min(x-y for s,d in zip(safe,G['projections'](sh)) for x,y in zip(s,d))
 normals=choose_normals(safe,sh);first=clearance(safe,normals,sh);best=first;bestsh=sh;bestn=normals
 for _ in range(3):
  c=propose_centers(safe,bestn,bestsh);ns=choose_normals(safe,c);v=clearance(safe,ns,c)
  if v<=best:break
  best,bestsh,bestn=v,c,ns
 rec.update({'axis_same_envelope':axis,'free_initial':first,'free_optimized':best})
 if best>base:
  rec['witness']={'stops':stops,'normals':bestn,'shifts':bestsh,'value':best}
  rec['bound']=best
  # Replay the chosen stage prefix without making any search decision.
  exact,chosen=radial(b,raw,sh,stops)
  req(chosen==stops and clearance(exact,bestn,bestsh)==best,'scalar free-normal replay')
 return rec
def verify(pair):
 task,rec=pair;i,b,sh=task;old,raw,base=M['root_data'](i)
 req(rec['id']==i and rec['merged']==base,'root identity')
 w=rec['witness']
 if w is None:v=base
 else:
  safe,stops=radial(b,raw,sh,w['stops'])
  v=clearance(safe,w['normals'],w['shifts'])
  req(v==w['value'] and v>base,'replay value')
 req(v==rec['bound'],'record bound')
 return i,v
def main():
 global G,A,TARGET
 p=argparse.ArgumentParser()
 for k in ('source','bank','r11','r13','r10','output'):p.add_argument(k)
 p.add_argument('--target',default='.51535');p.add_argument('--verify');a=p.parse_args()
 a.depth=0;a.budget=0;M['setup'](a);G=M['G'];A=M['A'];TARGET=M['TARGET']
 tasks=sorted(M['TASKS'],key=lambda t:M['root_data'](t[0])[2]);den=G['DEN']
 if a.verify:
  d=A['load_json'](Path(a.verify));req(d['digests']==M['DIGESTS'] and F(d['target'])==F(a.target),'input manifest')
  rows=d['leaves'];by={r['id']:r for r in rows};req(len(rows)==len(by)==444 and set(by)=={t[0] for t in tasks},'root IDs')
  with mp.get_context('fork').Pool(8) as pool:
   result=list(pool.imap_unordered(verify,[(t,by[t[0]]) for t in tasks],chunksize=1))
  req(len(result)==444 and F(min(v for _,v in result),den)==F(d['minimum']),'minimum')
  report={'minimum':d['minimum'],'verified_free_normal_witnesses':sum(r['witness'] is not None for r in rows),'scope':'new free-normal witnesses replayed; inherited R10/R11 values from pinned prior reports'}
  print('R14 FREE NORMAL REPLAY PASS',report,flush=True);Path(a.output).write_text(json.dumps(report,indent=2));return
 rows=[]
 with mp.get_context('fork').Pool(8) as pool:
  for r in pool.imap_unordered(worker,tasks,chunksize=1):
   rows.append(r)
   if 'free_optimized' in r:print('FREE NORMAL',r['id'],*[float(F(r[k],den)) for k in ('merged','axis_same_envelope','free_initial','free_optimized','bound')],flush=True)
 req(len(rows)==444,'complete cover');rows.sort(key=lambda r:r['id'])
 m=min(r['bound'] for r in rows);req(m>=min(r['merged'] for r in rows),'monotone minimum')
 report={'digests':M['DIGESTS'],'target':str(F(a.target)),'minimum':str(F(m,den)),'minimum_decimal':float(F(m,den)),'target_met':m>=TARGET,
  'tested':sum('free_optimized' in r for r in rows),'improved':sum(r['bound']>r['merged'] for r in rows),
  'below':{t:sum(F(r['bound'],den)<F(t) for r in rows) for t in ['.51531','.51532','.51535','.5154','.5155','.516']},
  'scope':'exact scalar free-normal root witnesses with pinned earlier R10/R11 guarantees; analytic premises conditional; no universal Lean theorem'}
 print('R14 FREE NORMAL COMPLETE',report,flush=True)
 report['leaves']=rows;Path(a.output).write_text(json.dumps(report,indent=2))
if __name__=='__main__':main()
