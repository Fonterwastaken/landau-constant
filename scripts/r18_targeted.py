#!/usr/bin/env python3
"""R18: targeted free-normal refinement of the pinned, fully replayed R16 cover.
Search only weak roots, reuse already certified R14 tree nodes, retain all
inherited bounds. Replay every new witness using exact scalar arithmetic.
"""
import argparse,json,runpy,multiprocessing as mp,hashlib
from fractions import Fraction as F
from pathlib import Path
from math import ceil
ROOT=Path(__file__).resolve().parent
N=runpy.run_path(str(ROOT/'r14_free_normals.py'))['main'].__globals__
M=N['M'];A=M['A'];req=M['req'];G=None
H=['cb632ed61e97a6582c026186746c4224c7cf1d2f53ccb1edbe0ba6a869cc6ded','a4e99836e40a72333e6d162e0fa0dce4799594a4fbd15f3f66c7e66a8d8b80e3','b31259ed8d783924ab75bd75c449a72dfef38b494b9f5555f8d88c49b7f0c85e','2f67d9b8563d98ba4664accb08b1272ef9a52bc3f7c4115fd3b2d795781af7bf']
X=Y=BASE=TARGET=DEPTH=BUDGET=None
def setup(a):
 global G,X,Y,BASE,TARGET,DEPTH,BUDGET
 M['setup'](a);G=M['G'];TARGET=M['TARGET'];DEPTH=a.depth;BUDGET=a.budget
 N['G'],N['A'],N['TARGET']=G,A,TARGET
 x,y,r,s=[M['load'](p,d) for p,d in zip([a.search,a.free,a.search_replay,a.free_replay],H)]
 req(r['certificate_sha256']==H[0] and r['verified_leaves']==444 and r['minimum']==x['summary']['minimum'],'R14 search provenance')
 req(s['minimum']==y['minimum'] and s['verified_free_normal_witnesses']==48,'R14 free provenance')
 req(x['digests']==y['digests']==M['DIGESTS'],'same cover')
 X={v['id']:v for v in x['leaves']};Y={v['id']:v for v in y['leaves']}
 req(len(x['leaves'])==len(y['leaves'])==len(X)==len(Y)==444 and set(X)==set(Y)==set(range(444)),'root IDs')
 BASE={i:max(X[i]['bound'],Y[i]['bound']) for i in X}
 req(F(min(BASE.values()),G['DEN'])==F(67551313482972157735971,131072000000000000000000),'R16 minimum')
 print('R18 BASE PASS',len(BASE),'weak',sum(v<TARGET for v in BASE.values()),flush=True)
def direct(box,raw,seed):
 safe,stops=N['radial'](box,raw,seed)
 normals=N['choose_normals'](safe,seed);sh=seed
 v=N['clearance'](safe,normals,sh)
 for _ in range(3):
  c=N['propose_centers'](safe,normals,sh)
  ns=N['choose_normals'](safe,c);w=N['clearance'](safe,ns,c)
  if w<=v:break
  v,sh,normals=w,c,ns
 return v,{'value':v,'stops':stops,'normals':normals,'shifts':sh}
def worker(task):
 i,b,seed=task;old,root,_=M['root_data'](i);calls=0
 def walk(box,raw,sh,prev,inherited,depth):
  nonlocal calls
  v=inherited
  if prev:
   req(prev['box']==list(box),'archived box')
   v=max(v,prev['bound'])
   if prev['direct']:
    raw=M['apply_changes'](root,prev['direct']['changes']);sh=prev['direct']['shifts']
  node={'box':list(box),'direct':None}
  if v<TARGET and calls<BUDGET:
   cand=M['choose'](box,raw,old)
   for p in (raw,cand) if cand!=raw else (raw,):
    if calls>=BUDGET:break
    z,w=direct(box,p,sh);calls+=1
    if z>v:
     v=z;raw=p;sh=w['shifts'];w['changes']=[[j,k] for j,k in enumerate(p) if k!=root[j]];node['direct']=w
    if v>=TARGET:break
  if v<TARGET and calls<BUDGET and depth<DEPTH:
   axes=[j for j in range(3) if box[2*j+1]-box[2*j]>1]
   if prev and 'split' in prev:
    sp=prev['split'];j,m=sp['axis'],sp['mid']
   elif axes:
    j=max(axes,key=lambda j:box[2*j+1]-box[2*j]);m=(box[2*j]+box[2*j+1])//2
   else:j=None
   if j is not None:
    children=[];bounds=[]
    for k,c in enumerate(A['split'](box,j,m)):
     cb=A['contract'](c)
     if cb is None:children.append({'kind':'impossible'});continue
     p=prev['split']['children'][k] if prev and 'split' in prev else None
     z=walk(cb,raw,M['interpolate'](box,sh,cb),p,v,depth+1)
     children.append(z);bounds.append(z['bound'])
    node['split']={'axis':j,'mid':m,'children':children}
    v=max(v,min(bounds,default=G['DEN']))
  node['bound']=v;return node
 tree=walk(b,root,seed,X[i]['tree'],BASE[i],0) if BASE[i]<TARGET else None
 return {'id':i,'base':BASE[i],'bound':tree['bound'] if tree else BASE[i],'tree':tree,'evaluations':calls}
def verify(pair):
 task,rec=pair;i,b,seed=task;old,root,_=M['root_data'](i);n=0
 req(rec['id']==i and rec['base']==BASE[i],'root identity')
 def walk(box,node,prev,inherited,depth):
  nonlocal n
  req(depth<=DEPTH and node['box']==list(box),'box/depth')
  v=inherited
  if prev:
   req(prev['box']==list(box),'prior box');v=max(v,prev['bound'])
  w=node['direct']
  if w:
   raw=M['apply_changes'](root,w['changes'])
   safe,stops=N['radial'](box,raw,seed,w['stops'])
   z=N['clearance'](safe,w['normals'],w['shifts']);n+=1
   req(z==w['value'] and z>v,'new scalar value');v=z
  if 'split' in node:
   sp=node['split'];req(depth<DEPTH and len(sp['children'])==2,'split')
   if prev and 'split' in prev:
    req((sp['axis'],sp['mid'])==(prev['split']['axis'],prev['split']['mid']),'archived split')
   bs=[]
   for k,(c,child) in enumerate(zip(A['split'](box,sp['axis'],sp['mid']),sp['children'])):
    cb=A['contract'](c)
    if cb is None:req(child=={'kind':'impossible'},'impossible child')
    else:
     p=prev['split']['children'][k] if prev and 'split' in prev else None
     bs.append(walk(cb,child,p,v,depth+1))
   v=max(v,min(bs,default=G['DEN']))
  req(v==node['bound'],'node bound');return v
 v=BASE[i] if rec['tree'] is None else walk(b,rec['tree'],X[i]['tree'],BASE[i],0)
 req(v==rec['bound'],'root bound');return i,v,n
def summary(rows):
 den=G['DEN'];m=min(r['bound'] for r in rows)
 req(m>=min(BASE.values()),'monotonicity')
 return {'minimum':str(F(m,den)),'minimum_decimal':float(F(m,den)),'target_met':m>=TARGET,
 'roots':len(rows),'improved':sum(r['bound']>r['base'] for r in rows),
 'below':{t:sum(F(r['bound'],den)<F(t) for r in rows) for t in ['.5154','.5155','.516','.520']},
 'worst':[[r['id'],str(F(r['bound'],den))] for r in sorted(rows,key=lambda x:x['bound'])[:12]]}
def main():
 p=argparse.ArgumentParser()
 for k in ('source','bank','r11','r13','r10','search','free','search_replay','free_replay','output'):p.add_argument(k)
 p.add_argument('--target',default='.5154');p.add_argument('--depth',type=int,default=4);p.add_argument('--budget',type=int,default=20);p.add_argument('--verify');a=p.parse_args()
 setup(a);tasks=sorted(M['TASKS'],key=lambda t:BASE[t[0]])
 if a.verify:
  d=A['load_json'](Path(a.verify));req(d['hashes']==H and d['digests']==M['DIGESTS'] and F(d['target'])==F(a.target) and d['depth']==DEPTH,'header')
  rows=d['leaves'];by={r['id']:r for r in rows};req(len(rows)==len(by)==444 and set(by)==set(BASE),'cover')
  with mp.get_context('fork').Pool(8) as pool:out=list(pool.imap_unordered(verify,[(t,by[t[0]]) for t in tasks],chunksize=1))
  req(len(out)==444 and F(summary(rows)['minimum'])==F(d['summary']['minimum']),'full replay')
  report=summary(rows);report['scalar_new_witnesses']=sum(z[2] for z in out);report['certificate_sha256']=hashlib.sha256(Path(a.verify).read_bytes()).hexdigest()
  print('R18 REPLAY PASS',report,flush=True);Path(a.output).write_text(json.dumps(report,indent=2));return
 rows=[]
 with mp.get_context('fork').Pool(8) as pool:
  for r in pool.imap_unordered(worker,tasks,chunksize=1):
   rows.append(r)
   if r['tree'] is not None:print('R18 root',r['id'],float(F(r['base'],G['DEN'])),float(F(r['bound'],G['DEN'])),r['evaluations'],flush=True)
 req(len(rows)==444,'full cover');rows.sort(key=lambda r:r['id']);report=summary(rows)
 out={'hashes':H,'digests':M['DIGESTS'],'target':str(F(a.target)),'depth':DEPTH,'summary':report,'leaves':rows,'scope':'conditional on upstream analytic proof and pinned prior replay; new exact scalar witnesses'}
 Path(a.output).write_text(json.dumps(out,indent=2));print('R18 SEARCH COMPLETE',report,flush=True)
if __name__=='__main__':main()
