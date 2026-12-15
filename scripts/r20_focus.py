#!/usr/bin/env python3
"""R20 focus: replayed subdivision of the previously unvisited child of 429.
Breadth-first priority on lowest-bound live leaves, so a sibling is never
forgotten. Inherits pinned R20 shard-5 certificates and R19 cover.
"""
import argparse,json,runpy,hashlib
from pathlib import Path
from fractions import Fraction as F
T=runpy.run_path(str(Path(__file__).with_name('r20_adaptive.py')))['main'].__globals__
R=T['R'];S=T['S'];M=T['M'];N=T['N'];A=T['A'];req=T['req'];DEN=T['DEN']
PIN='e822468b6a63609e402b0b233aff1e8767cd9385a6431a3cd271fdb4e97be99f'
def main():
 p=argparse.ArgumentParser()
 for k in ('r18','r18_replay','r19','stage','shard5','output'):p.add_argument(k)
 for k in ('source','bank','r11','r13','r10','search','free','search_replay','free_replay'):p.add_argument('--'+k,required=True)
 p.add_argument('--target',default='.518');p.add_argument('--goal',default='.5157');p.add_argument('--depth',type=int,default=5);p.add_argument('--budget',type=int,default=32)
 a=p.parse_args();T['setup'](a);G=T['G'];goal=int(F(a.goal)*DEN)
 d=M['load'](a.shard5,PIN);req(d['replay_pass'] is True and d['shard']==5 and d['shards']==8 and d['pins']==T['PINS'],'shard provenance')
 by={r['id']:r for r in d['leaves']};req(len(d['leaves'])==len(by)==55 and set(by)=={i for i in range(444) if i%8==5},'shard IDs')
 base=T['BASE'].copy()
 for i,r in by.items():
  req(r['base']==base[i] and r['bound']>=r['base'],'inherited');base[i]=r['bound']
 task=next(t for t in M['TASKS'] if t[0]==429)
 i,b,old,root,raw,seed=T['start'](task)
 prev=by[i]['tree'];req(prev['box']==list(b) and prev['split']['axis']==1 and prev['split']['mid']==15787,'root partition')
 l,r=[A['contract'](c) for c in A['split'](b,1,15787)]
 req(l is not None and r is not None and prev['split']['children'][0]['box']==list(l) and prev['split']['children'][1]['box']==list(r),'children')
 left=prev['split']['children'][0]['bound'];right=prev['split']['children'][1]['bound']
 req(left>=goal and right==base[i] and prev['split']['children'][1]['direct'] is None,'unvisited sibling')
 tree={'box':list(r),'bound':right,'direct':None}
 queue=[(tree,r,raw,M['interpolate'](b,seed,r),0)];calls=0
 while queue and calls<a.budget:
  # Lower bound then breadth; every retained leaf stays in the tree.
  queue.sort(key=lambda t:(t[0]['bound'],t[4]))
  node,box,raw,sh,depth=queue.pop(0)
  if node['bound']>=goal:continue
  best=node['bound']
  for p0 in (raw,M['choose'](box,raw,old)):
   if calls>=a.budget:break
   v,w=R['direct'](box,p0,sh);calls+=1
   if v>best:
    best=v;raw=p0;sh=w['shifts'];w['changes']=[[j,k] for j,k in enumerate(raw) if k!=root[j]];node['direct']=w
   if best>=goal:break
  if best<goal and depth==0:
   P,_=S['prefixes'](box,raw);safe,stops=S['select'](P,sh,N['choose_normals'](P[-1],sh));v,w=S['optimize'](P,sh,N['choose_normals'](safe,sh))
   if v>best:
    best=v;sh=w['shifts'];w['changes']=[[j,k] for j,k in enumerate(raw) if k!=root[j]];node['direct']=w
  node['bound']=best
  print('FOCUS',depth,box,float(F(best,DEN)),calls,flush=True)
  if best<goal and depth<a.depth and calls<a.budget:
   axes=[j for j in range(3) if box[2*j+1]-box[2*j]>1]
   if axes:
    j=max(axes,key=lambda j:box[2*j+1]-box[2*j]);mid=(box[2*j]+box[2*j+1])//2;children=[]
    for c in A['split'](box,j,mid):
     cb=A['contract'](c)
     if cb is None:children.append({'kind':'impossible'});continue
     child={'box':list(cb),'bound':best,'direct':None};children.append(child);queue.append((child,cb,raw,M['interpolate'](box,sh,cb),depth+1))
    node['split']={'axis':j,'mid':mid,'children':children}
 # Independent recursive scalar replay, reconstructing all partitions.
 n=0
 def verify(box,node,base,depth):
  nonlocal n
  req(depth<=a.depth and node['box']==list(box),'box');v=base;w=node['direct']
  if w:
   raw=M['apply_changes'](root,w['changes']);safe,stops=N['radial'](box,raw,seed,w['stops']);z=N['clearance'](safe,w['normals'],w['shifts']);n+=1
   req(z==w['value'] and z>v,'scalar direct');v=z
  req(node['bound']==v,'direct bound')
  if 'split' in node:
   sp=node['split'];req(depth<a.depth and len(sp['children'])==2,'split');vals=[]
   for child,s in zip(A['split'](box,sp['axis'],sp['mid']),sp['children']):
    cb=A['contract'](child)
    if cb is None:req(s=={'kind':'impossible'},'impossible')
    else:vals.append(verify(cb,s,v,depth+1))
   v=max(v,min(vals,default=DEN))
  return v
 v=verify(r,tree,right,0);base[i]=max(base[i],min(left,v));m=min(base.values())
 out={'pin':PIN,'root':i,'root_bound':str(F(base[i],DEN)),'right_bound':str(F(v,DEN)),'global_minimum_using_shard5':str(F(m,DEN)),'global_minimum_decimal':float(F(m,DEN)),'scalar_new_witnesses':n,'evaluations':calls,'below':{t:sum(F(z,DEN)<F(t) for z in base.values()) for t in ['.5156','.5157','.516']},'scope':'conditional on pinned R19 and R20 shard-5 replay; other R20 shards not used','tree':tree}
 print('R20 FOCUS REPLAY PASS',{k:v for k,v in out.items() if k!='tree'},flush=True);Path(a.output).write_text(json.dumps(out,indent=2))
if __name__=='__main__':main()
