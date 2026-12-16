#!/usr/bin/env python3
"""R21 continuation of pinned R20 leaf trees. Every old terminal stays covered.
Search uses priority by certified clearance and shallow depth, then scalar replay.
"""
import argparse,json,runpy,multiprocessing as mp
from pathlib import Path
from fractions import Fraction as F
from math import ceil
T=runpy.run_path(str(Path(__file__).with_name('r20_adaptive.py')))['main'].__globals__
R=T['R'];S=T['S'];M=T['M'];N=T['N'];A=T['A'];req=T['req'];DEN=T['DEN']
PIN='a0e6c4e08296c3a6eda3152d58144c2f35dbdc03c58665e4218c8a0dcad9f6e3'
FOCUS='917756fec4ff2c70dffcca2b0ab2a119d128ea1c8f3b0b2fa891900ea34c3dd2'
G=BASE=OLD=GOAL=BUDGET=DEPTH=None
def load(a):
 x=M['load'](a.r20,PIN);y=M['load'](a.focus,FOCUS)
 rows={r['id']:r for r in x['leaves']}
 req(len(x['leaves'])==len(rows)==444 and set(rows)==set(range(444)) and x['scalar_witnesses']==299,'prior cover')
 req(F(min(r['bound'] for r in rows.values()),DEN)==F(x['minimum']),'prior minimum')
 req(y['root']==429 and y['scalar_new_witnesses']==5,'focus replay')
 v={i:r['bound'] for i,r in rows.items()}
 z=F(y['root_bound'])*DEN;req(z.denominator==1 and z>=v[429],'focus value')
 v[429]=int(z)
 req(F(min(v.values()),DEN)==F(67582489376021233801421,131072000000000000000000),'R20 merged minimum')
 return v,rows
def setup(a):
 global G,BASE,OLD,GOAL,BUDGET,DEPTH
 T['setup'](a);G=T['G'];BASE,OLD=load(a);GOAL=ceil(F(a.goal)*DEN);BUDGET=a.budget;DEPTH=a.depth
 req(BUDGET>0 and 0<=DEPTH<=8,'limits')
 print('R21 BASE',len(BASE),'weak',sum(v<GOAL for v in BASE.values()),flush=True)
def terminals(task):
 i,b,old,root,raw,seed=T['start'](task)
 out=[]
 def walk(box,node,path,raw,sh,base):
  if node is None:
   out.append((path,box,raw,sh,base));return
  req(node['box']==list(box),'old box')
  base=max(base,node['bound']) # valid for the entire old node, from pinned replay
  if node['direct']:
   w=node['direct'];raw=M['apply_changes'](root,w['changes']);sh=w['shifts']
  if 'split' not in node:
   out.append((path,box,raw,sh,base));return
  s=node['split'];req(len(s['children'])==2,'old split')
  for k,(c,child) in enumerate(zip(A['split'](box,s['axis'],s['mid']),s['children'])):
   cb=A['contract'](c)
   if cb is None:req(child=={'kind':'impossible'},'old impossible')
   else:walk(cb,child,path+str(k),raw,M['interpolate'](box,sh,cb),base)
 walk(b,OLD[i]['tree'],'',raw,seed,BASE[i])
 req(bool(out) and len({t[0] for t in out})==len(out),'old terminal IDs')
 return i,old,root,out
def work(task):
 i=task[0]
 if BASE[i]>=GOAL:return {'id':i,'base':BASE[i],'bound':BASE[i],'terminals':None,'evaluations':0}
 i,old,root,ts=terminals(task);records=[];queue=[];calls=0
 for path,box,raw,sh,base in ts:
  node={'box':list(box),'direct':None,'base':base}
  records.append({'path':path,'tree':node})
  if base<GOAL:queue.append((node,box,raw,sh,base,0))
 while queue and calls<BUDGET:
  queue.sort(key=lambda t:(t[4],t[5]))
  node,box,raw,sh,best,depth=queue.pop(0)
  v,w=R['direct'](box,raw,sh);calls+=1
  if v>best:
   best=v;w['changes']=[[j,k] for j,k in enumerate(raw) if k!=root[j]];node['direct']=w;sh=w['shifts']
  if best<GOAL and calls<BUDGET:
   cand=M['choose'](box,raw,old)
   if cand!=raw:
    v,w=R['direct'](box,cand,sh);calls+=1
    if v>best:
     best=v;raw=cand;w['changes']=[[j,k] for j,k in enumerate(raw) if k!=root[j]];node['direct']=w;sh=w['shifts']
  if best<GOAL and depth<DEPTH and calls<BUDGET:
   axes=[j for j in range(3) if box[2*j+1]-box[2*j]>1]
   if axes:
    j=max(axes,key=lambda j:box[2*j+1]-box[2*j]);mid=(box[2*j]+box[2*j+1])//2;children=[]
    for c in A['split'](box,j,mid):
     cb=A['contract'](c)
     if cb is None:children.append({'kind':'impossible'});continue
     child={'box':list(cb),'base':best,'direct':None};children.append(child);queue.append((child,cb,raw,M['interpolate'](box,sh,cb),best,depth+1))
    node['split']={'axis':j,'mid':mid,'children':children}
 def finish(n):
  v=n['direct']['value'] if n['direct'] else n['base']
  if 'split' in n:v=max(v,min((finish(c) for c in n['split']['children'] if c.get('kind')!='impossible'),default=DEN))
  n['bound']=v;return v
 bound=max(BASE[i],min(finish(r['tree']) for r in records))
 return {'id':i,'base':BASE[i],'bound':bound,'terminals':records,'evaluations':calls}
def verify(pair):
 task,rec=pair;i=task[0];req(rec['id']==i and rec['base']==BASE[i],'root identity');n=0
 if rec['terminals'] is None:
  req(rec['bound']==BASE[i],'unchanged');return i,rec['bound'],n
 i,old,root,ts=terminals(task);by={r['path']:r['tree'] for r in rec['terminals']}
 req(len(by)==len(rec['terminals'])==len(ts) and set(by)=={t[0] for t in ts},'old terminal cover')
 def check(box,node,base,sh,depth):
  nonlocal n
  req(depth<=DEPTH and node['box']==list(box) and node['base']==base,'new box/base')
  w=node['direct'];v=base
  if w:
   raw=M['apply_changes'](root,w['changes']);safe,stops=N['radial'](box,raw,sh,w['stops']);z=N['clearance'](safe,w['normals'],w['shifts']);n+=1
   req(z==w['value'] and z>v,'scalar direct');v=z
  if 'split' in node:
   sp=node['split'];req(depth<DEPTH and len(sp['children'])==2,'new split');vals=[]
   for child,s in zip(A['split'](box,sp['axis'],sp['mid']),sp['children']):
    cb=A['contract'](child)
    if cb is None:req(s=={'kind':'impossible'},'new impossible')
    else:vals.append(check(cb,s,v,sh,depth+1))
   v=max(v,min(vals,default=DEN))
  req(v==node['bound'],'new node bound');return v
 v=max(BASE[i],min(check(box,by[path],base,sh,0) for path,box,raw,sh,base in ts))
 req(v==rec['bound'],'new root bound');return i,v,n
def aggregate(a):
 v,_=load(a);rows=[];new=0
 for i in range(a.shards):
  d=json.loads((Path(a.aggregate)/('r21-shard-'+str(i))/('r21-shard-'+str(i)+'.json')).read_text())
  req(d['shard']==i and d['shards']==a.shards and d['pins']==[PIN,FOCUS] and F(d['goal'])==F(a.goal) and d['replay_pass'] is True,'shard')
  ids={r['id'] for r in d['leaves']};req(len(ids)==len(d['leaves']) and ids=={j for j in v if j%a.shards==i},'shard IDs')
  for r in d['leaves']:req(r['base']==v[r['id']] and type(r['bound']) is int and r['bound']>=r['base'],'root')
  rows.extend(d['leaves']);new+=d['scalar_witnesses']
 req(len(rows)==444 and {r['id'] for r in rows}==set(v),'complete cover')
 rows.sort(key=lambda r:r['id']);m=min(r['bound'] for r in rows)
 out={'minimum':str(F(m,DEN)),'minimum_decimal':float(F(m,DEN)),'target_met':F(m,DEN)>=F(a.goal),'roots':444,'improved':sum(r['bound']>r['base'] for r in rows),'scalar_witnesses':new,'evaluations':sum(r['evaluations'] for r in rows),'below':{t:sum(F(r['bound'],DEN)<F(t) for r in rows) for t in ['.5157','.5158','.5159','.516','.5162','.5165','.517','.518','.520']},'worst':[[r['id'],str(F(r['bound'],DEN))] for r in sorted(rows,key=lambda x:x['bound'])[:16]],'scope':'conditional upstream proof; exact scalar replay of new witnesses on inherited pinned R20 terminal cover'}
 print('R21 GLOBAL REPLAY PASS',out,flush=True);out['leaves']=rows;Path(a.output).write_text(json.dumps(out,indent=2))
def main():
 p=argparse.ArgumentParser()
 for k in ('r18','r18_replay','r19','stage','r20','focus','output'):p.add_argument(k)
 for k in ('source','bank','r11','r13','r10','search','free','search_replay','free_replay'):p.add_argument('--'+k)
 p.add_argument('--target',default='.518');p.add_argument('--goal',default='.516');p.add_argument('--depth',type=int,default=3);p.add_argument('--budget',type=int,default=12)
 p.add_argument('--shard',type=int,default=0);p.add_argument('--shards',type=int,default=8);p.add_argument('--aggregate');a=p.parse_args()
 if a.aggregate:return aggregate(a)
 setup(a);tasks=sorted((t for t in M['TASKS'] if t[0]%a.shards==a.shard),key=lambda t:BASE[t[0]])
 rows=[]
 with mp.get_context('fork').Pool(8) as pool:
  for row in pool.imap_unordered(work,tasks,chunksize=1):
   rows.append(row)
   if row['terminals'] is not None:print('R21 ROOT',row['id'],float(F(row['base'],DEN)),float(F(row['bound'],DEN)),row['evaluations'],flush=True)
 rows.sort(key=lambda r:r['id']);by={r['id']:r for r in rows};req(len(rows)==len(by)==len(tasks),'shard cover')
 with mp.get_context('fork').Pool(8) as pool:checked=list(pool.imap_unordered(verify,[(t,by[t[0]]) for t in tasks],chunksize=1))
 req(len(checked)==len(rows) and all(by[i]['bound']==v for i,v,n in checked),'scalar replay')
 out={'shard':a.shard,'shards':a.shards,'pins':[PIN,FOCUS],'goal':str(F(a.goal)),'replay_pass':True,'scalar_witnesses':sum(n for i,v,n in checked),'leaves':rows}
 Path(a.output).write_text(json.dumps(out,indent=2));print('R21 SHARD REPLAY PASS',a.shard,len(rows),out['scalar_witnesses'],flush=True)
if __name__=='__main__':main()
