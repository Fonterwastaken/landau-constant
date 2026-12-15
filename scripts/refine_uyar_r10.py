#!/usr/bin/env python3
"""Targeted refinement of the published Uyar tree, preserving its analytic premises.
Every accepted child bound comes from the same hash-pinned exact verifier.
No change to the original moment rows, analytic lemmas or turning costs.
"""
import argparse,runpy,json,hashlib,multiprocessing as mp,itertools
from pathlib import Path
from fractions import Fraction as Q
EXPECTED='85efdfb995aa74acb793cf9fece1ee810b6e8664bf1cf0daa140dbdb6b6b905f'
G=CUTS=TARGET=DEPTH=None

def interpolate(parent, shifts, child):
 # The centers may be arbitrary valid choices. Trilinear interpolation of
 # the parent choices is a deterministic proposal; the upstream verifier
 # itself checks the radius of every proposed center.
 out=[]
 for p in itertools.product(*zip(child[::2],child[1::2])):
  t=[Q(x-l,h-l) if h!=l else Q(0) for x,l,h in zip(p,parent[::2],parent[1::2])]
  v=[Q(0),Q(0)]
  for bits,c in zip(itertools.product([0,1],repeat=3),shifts):
   w=Q(1)
   for bit,u in zip(bits,t):w*=u if bit else 1-u
   for j in range(2):v[j]+=w*c[j]
  c=[round(x) for x in v]
  if sum(x*x for x in c)>=5_000_000**2:c=[0,0]
  out.append(c)
 return out

def split_box(box,j):
 l,h=box[2*j:2*j+2];m=(l+h)//2
 assert l<m<h
 a=list(box);b=list(box);a[2*j+1]=m;b[2*j]=m
 return a,b,m

def worker(task):
 i,box,shifts=task;den=G['DEN'];block=G['BINS']*len(G['BANDS']);raw=G['RAW'][i*block:(i+1)*block]
 original=G['packed_leaf'](box,shifts,raw)
 if original>=TARGET:return {'id':i,'original':original,'improved':original,'evaluations':1,'tree':None}
 count=1
 def walk(b,c,inherited,depth):
  nonlocal count
  if inherited>=TARGET or depth==DEPTH:return inherited,{'kind':'terminal','bound':inherited}
  # Width in the original normalized coordinate units. Largest first,
  # rotate on ties; no dependence of soundness on heuristic selection.
  choices=[j for j in range(3) if b[2*j+1]-b[2*j]>1]
  if not choices:return inherited,{'kind':'terminal','bound':inherited}
  j=max(choices,key=lambda k:(b[2*k+1]-b[2*k],-k))
  left,right,m=split_box(b,j);vals=[];children=[]
  for child in (left,right):
   cb=G['contract'](tuple(child),CUTS)
   if cb is None:
    children.append({'kind':'impossible'});continue
   sh=interpolate(b,c,cb);new=G['packed_leaf'](cb,sh,raw);count+=1
   # Exact center search on the two R9.6 bottlenecks. The proposals
   # are arbitrary integer centers, accepted only by packed_leaf.
   if i in (378,379) and (depth==1 or (depth==DEPTH-1 and max(inherited,new)<TARGET)):
    for num,div in ((0,1),(9,10),(11,10)):
     proposal=[[round(Q(x*num,div)),round(Q(y*num,div))] for x,y in sh]
     if proposal==sh or any(x*x+y*y>=5_000_000**2 for x,y in proposal):continue
     value=G['packed_leaf'](cb,proposal,raw);count+=1
     if value>new:sh,new=proposal,value
   best=max(inherited,new)
   v,t=walk(cb,sh,best,depth+1)
   vals.append(v);children.append({'kind':'contract','box':list(cb),'shifts':sh,'direct':new,'tree':t})
  # Empty descendants mean this branch is impossible; the inherited
  # bound remains a conservative numerical marker.
  return min(vals,default=den),{'kind':'split','axis':j,'mid':m,'children':children}
 improved,tree=walk(tuple(box),shifts,original,0)
 assert improved>=original
 # Exact replay of the tree using saved splits, including contractions,
 # and every new local evaluation. Inherited bounds remain valid on children.
 def replay(b,base,node):
  nonlocal count
  if node['kind']=='terminal':
   assert node['bound']==base;return base
  assert node['kind']=='split'
  l,r,m=split_box(b,node['axis']);assert m==node['mid'];out=[]
  for child,n in zip((l,r),node['children']):
   cb=G['contract'](tuple(child),CUTS)
   if n['kind']=='impossible':assert cb is None;continue
   assert n['kind']=='contract' and list(cb)==n['box']
   v=G['packed_leaf'](cb,n['shifts'],raw);count+=1;assert v==n['direct']
   out.append(replay(cb,max(base,v),n['tree']))
  return min(out,default=den)
 assert replay(tuple(box),original,tree)==improved
 return {'id':i,'original':original,'improved':improved,'evaluations':count,'tree':tree}

def main():
 global G,CUTS,TARGET,DEPTH
 p=argparse.ArgumentParser();p.add_argument('source');p.add_argument('output');p.add_argument('--target',default='.5153');p.add_argument('--depth',type=int,default=4);args=p.parse_args()
 src=Path(args.source);assert hashlib.sha256(src.read_bytes()).hexdigest()==EXPECTED
 G=runpy.run_path(str(src))['main'].__globals__;data,tree,raw=G['decode_certificate']()
 G['EDGES'],G['BANDS']=G['build_bands'](data);G['BINS']=tree['bins'];G['RAW']=raw;G['SCALAR']=False
 CUTS=G['cap_constraints'](G['coefficient_caps'](data['caps']))
 tasks=G['all_leaves'](tree,CUTS,raw);assert len(tasks)==444
 tasks.sort(key=lambda t:G['scale_box'](t[1]));den=G['DEN'];q=Q(args.target);TARGET=-((-q*den).numerator//(-q*den).denominator);DEPTH=args.depth
 with mp.get_context('fork').Pool(8) as pool:
  vals=[]
  for v in pool.imap_unordered(worker,tasks,chunksize=1):
   vals.append(v)
   if v['tree'] is not None:print('refined',v['id'],float(Q(v['original'],den)),float(Q(v['improved'],den)),v['evaluations'],flush=True)
 vals.sort(key=lambda x:x['improved'])
 old=Q(min(v['original'] for v in vals),den);new=Q(vals[0]['improved'],den)
 assert old==Q(67536072992928323810021,131072000000000000000000)
 assert len({v['id'] for v in vals})==444
 result={'source_sha256':EXPECTED,'target':str(q),'depth':DEPTH,'denominator':den,'original_global':str(old),'refined_global':str(new),'refined_global_decimal':float(new),'old_below_target':sum(v['original']<TARGET for v in vals),'new_below_target':sum(v['improved']<TARGET for v in vals),'strictly_improved_leaves':sum(v['improved']>v['original'] for v in vals),'evaluations':sum(v['evaluations'] for v in vals),'leaves':vals,'scope':'R10 exact refinement of published analytic proof; not an independent formal proof'}
 Path(args.output).write_text(json.dumps(result,indent=2));print({k:v for k,v in result.items() if k!='leaves'},flush=True)
 print('Worst ten refined leaves:',[(v['id'],float(Q(v['improved'],den))) for v in vals[:10]],flush=True)
if __name__=='__main__':main()
