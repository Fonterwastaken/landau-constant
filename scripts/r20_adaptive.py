#!/usr/bin/env python3
"""R20 adaptive exact stage and subbox refinement of the R19 global cover."""
import argparse,json,runpy,multiprocessing as mp,hashlib
from pathlib import Path
from fractions import Fraction as F
S=runpy.run_path(str(Path(__file__).with_name('r19_stage.py')))['main'].__globals__
B=S['B'];R=S['R'];M=S['M'];N=S['N'];A=S['A'];req=S['req'];G=None
PINS=['9ce895774a0be5752e4095c641c4d1307b457521f0a056f4d302d52a18638de3','c16f802b3b1c2a9c533400ba6ce2b23151842d803393cf668c7ddaa838f7a17c']
DEN=B['DEN'];BASE=PRIOR=STAGE=TARGET=DEPTH=BUDGET=None
def load_base(a):
 x,y=[M['load'](p,h) for p,h in zip([a.r19,a.stage],PINS)]
 rows={r['id']:r for r in x['leaves']}
 req(len(x['leaves'])==len(rows)==444 and set(rows)==set(range(444)) and x['scalar_new_witnesses']==307,'R19 cover')
 req(F(min(r['bound'] for r in rows.values()),DEN)==F(x['minimum'])==F(67569100397786466534123,131072000000000000000000),'R19 min')
 stage={r['id']:r for r in y['rows']}
 req(len(stage)==len(y['rows'])==16 and y['count']==16 and y['improved_over_fixed']==15,'stage pilot')
 v={i:max(r['bound'],stage[i]['optimized_stop'] if i in stage else 0) for i,r in rows.items()}
 return v,rows,stage
def setup(a):
 global G,BASE,PRIOR,STAGE,TARGET,DEPTH,BUDGET
 R['setup'](a);G=R['G'];S['G']=G
 BASE,PRIOR,STAGE=load_base(a);TARGET=int(F(a.goal)*DEN);DEPTH=a.depth;BUDGET=a.budget
 prior=B['base'](a);req(all(BASE[i]>=prior[i] for i in BASE),'prior monotone')
 print('R20 BASE',len(BASE),'weak',sum(v<TARGET for v in BASE.values()),flush=True)
def start(task):
 i,b,seed=task;old,root,_=M['root_data'](i);raw=root
 prev=PRIOR[i]['tree']
 w=prev['direct'] if prev else None
 if i in STAGE and STAGE[i]['optimized_stop']>PRIOR[i]['bound']:w=STAGE[i]['witness']
 if w:
  raw=M['apply_changes'](root,w['changes']);seed=w['shifts']
 return i,b,old,root,raw,seed
def work(task):
 i,b,old,root,raw,seed=start(task);calls=full=0
 def walk(box,raw,sh,base,depth):
  nonlocal calls,full
  node={'box':list(box),'direct':None};best=base
  if best<TARGET and calls<BUDGET:
   v,w=R['direct'](box,raw,sh);calls+=1
   if v>best:
    best=v;w['changes']=[[j,k] for j,k in enumerate(raw) if k!=root[j]];node['direct']=w
    sh=w['shifts']
   # On weak roots, use all common prefixes once, with the most
   # recent exact center. The selected prefix is replayed separately.
   if best<TARGET and depth==0:
    P,_=S['prefixes'](box,raw);full+=1
    safe,stops=S['select'](P,sh,N['choose_normals'](P[-1],sh))
    z,w=S['optimize'](P,sh,N['choose_normals'](safe,sh))
    if z>best:
     best=z;w['changes']=[[j,k] for j,k in enumerate(raw) if k!=root[j]];node['direct']=w
     sh=w['shifts']
   if best<TARGET and calls<BUDGET:
    p=M['choose'](box,raw,old)
    if p!=raw:
     z,w=R['direct'](box,p,sh);calls+=1
     if z>best:
      best=z;raw=p;sh=w['shifts'];w['changes']=[[j,k] for j,k in enumerate(raw) if k!=root[j]];node['direct']=w
  if best<TARGET and depth<DEPTH and calls<BUDGET:
   axes=[j for j in range(3) if box[2*j+1]-box[2*j]>1]
   if axes:
    j=max(axes,key=lambda j:box[2*j+1]-box[2*j]);mid=(box[2*j]+box[2*j+1])//2
    children=[];bounds=[]
    for child in A['split'](box,j,mid):
     cb=A['contract'](child)
     if cb is None:children.append({'kind':'impossible'});continue
     z=walk(cb,raw,M['interpolate'](box,sh,cb),best,depth+1)
     children.append(z);bounds.append(z['bound'])
    node['split']={'axis':j,'mid':mid,'children':children};best=max(best,min(bounds,default=DEN))
  node['bound']=best;return node
 tree=walk(b,raw,seed,BASE[i],0) if BASE[i]<TARGET else None
 return {'id':i,'base':BASE[i],'bound':tree['bound'] if tree else BASE[i],'tree':tree,'evaluations':calls,'full_prefix_evaluations':full}
def verify(pair):
 task,rec=pair;i,b,old,root,raw,seed=start(task);n=0
 req(rec['id']==i and rec['base']==BASE[i],'identity')
 def check(box,node,base,depth):
  nonlocal n
  req(depth<=DEPTH and node['box']==list(box),'box/depth');v=base;w=node['direct']
  if w:
   raw=M['apply_changes'](root,w['changes']);safe,stops=N['radial'](box,raw,seed,w['stops'])
   z=N['clearance'](safe,w['normals'],w['shifts']);n+=1
   req(z==w['value'] and z>v,'scalar direct');v=z
  if 'split' in node:
   sp=node['split'];req(depth<DEPTH and len(sp['children'])==2,'split')
   vals=[]
   for child,s in zip(A['split'](box,sp['axis'],sp['mid']),sp['children']):
    cb=A['contract'](child)
    if cb is None:req(s=={'kind':'impossible'},'impossible')
    else:vals.append(check(cb,s,v,depth+1))
   v=max(v,min(vals,default=DEN))
  req(v==node['bound'],'node bound');return v
 v=BASE[i] if rec['tree'] is None else check(b,rec['tree'],BASE[i],0)
 req(v==rec['bound'],'root bound');return i,v,n
def aggregate(a):
 base,_,_=load_base(a);rows=[];new=0
 for i in range(a.shards):
  p=Path(a.aggregate)/('r20-shard-'+str(i))/('r20-shard-'+str(i)+'.json')
  d=json.loads(p.read_text());req(d['shard']==i and d['shards']==a.shards and d['pins']==PINS and F(d['goal'])==F(a.goal) and d['replay_pass'] is True,'shard')
  ids={r['id'] for r in d['leaves']};req(len(ids)==len(d['leaves']) and ids=={j for j in base if j%a.shards==i},'shard IDs')
  for r in d['leaves']:req(r['base']==base[r['id']] and type(r['bound']) is int and r['bound']>=r['base'],'root')
  rows.extend(d['leaves']);new+=d['scalar_witnesses']
 req(len(rows)==444 and {r['id'] for r in rows}==set(base),'full cover')
 rows.sort(key=lambda r:r['id']);m=min(r['bound'] for r in rows)
 out={'minimum':str(F(m,DEN)),'minimum_decimal':float(F(m,DEN)),'target_met':F(m,DEN)>=F(a.goal),'roots':444,'improved':sum(r['bound']>r['base'] for r in rows),'scalar_witnesses':new,'below':{t:sum(F(r['bound'],DEN)<F(t) for r in rows) for t in ['.5156','.5157','.5158','.5159','.516','.5162','.5165','.517','.518','.520']},'worst':[[r['id'],str(F(r['bound'],DEN))] for r in sorted(rows,key=lambda x:x['bound'])[:16]],'scope':'conditional upstream proof; exact scalar replay of new witnesses'}
 print('R20 GLOBAL REPLAY PASS',out,flush=True);out['leaves']=rows;Path(a.output).write_text(json.dumps(out,indent=2))
def main():
 p=argparse.ArgumentParser()
 for k in ('r18','r18_replay','r19','stage','output'):p.add_argument(k)
 for k in ('source','bank','r11','r13','r10','search','free','search_replay','free_replay'):p.add_argument('--'+k)
 p.add_argument('--target',default='.518');p.add_argument('--goal',default='.516');p.add_argument('--depth',type=int,default=2);p.add_argument('--budget',type=int,default=7)
 p.add_argument('--shard',type=int,default=0);p.add_argument('--shards',type=int,default=8);p.add_argument('--aggregate');a=p.parse_args()
 if a.aggregate:return aggregate(a)
 setup(a);tasks=sorted((t for t in M['TASKS'] if t[0]%a.shards==a.shard),key=lambda t:BASE[t[0]])
 rows=[]
 with mp.get_context('fork').Pool(8) as pool:
  for r in pool.imap_unordered(work,tasks,chunksize=1):
   rows.append(r)
   if r['tree'] is not None:print('R20 root',r['id'],float(F(r['base'],DEN)),float(F(r['bound'],DEN)),r['evaluations'],r['full_prefix_evaluations'],flush=True)
 rows.sort(key=lambda r:r['id']);by={r['id']:r for r in rows};req(len(rows)==len(by)==len(tasks),'shard cover')
 with mp.get_context('fork').Pool(8) as pool:checked=list(pool.imap_unordered(verify,[(t,by[t[0]]) for t in tasks],chunksize=1))
 req(len(checked)==len(rows) and all(by[i]['bound']==v for i,v,n in checked),'replay')
 out={'shard':a.shard,'shards':a.shards,'pins':PINS,'goal':str(F(a.goal)),'replay_pass':True,'scalar_witnesses':sum(n for i,v,n in checked),'leaves':rows}
 Path(a.output).write_text(json.dumps(out,indent=2));print('R20 SHARD REPLAY PASS',a.shard,len(rows),out['scalar_witnesses'],flush=True)
if __name__=='__main__':main()
