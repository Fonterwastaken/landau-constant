#!/usr/bin/env python3
"""Replay an external R9/R10 tree without running its search algorithm."""
import argparse,runpy,json,hashlib
from fractions import Fraction as Q
from pathlib import Path
EXPECTED='85efdfb995aa74acb793cf9fece1ee810b6e8664bf1cf0daa140dbdb6b6b905f'
def main():
 p=argparse.ArgumentParser();p.add_argument('source');p.add_argument('certificate');a=p.parse_args()
 src=Path(a.source);assert hashlib.sha256(src.read_bytes()).hexdigest()==EXPECTED
 d=json.loads(Path(a.certificate).read_text());assert d['source_sha256']==EXPECTED
 g=runpy.run_path(str(src))['main'].__globals__
 data,tree,raw=g['decode_certificate']()
 g['EDGES'],g['BANDS']=g['build_bands'](data);g['BINS']=tree['bins'];g['RAW']=raw;g['SCALAR']=False
 cuts=g['cap_constraints'](g['coefficient_caps'](data['caps']))
 tasks=g['all_leaves'](tree,cuts,raw);den=g['DEN'];block=g['BINS']*len(g['BANDS'])
 records={r['id']:r for r in d['leaves']}
 assert len(tasks)==len(records)==len(d['leaves'])==444
 assert set(records)=={t[0] for t in tasks} and d['denominator']==den
 def replay(box,base,node,chunk):
  assert type(base)==int
  if node['kind']=='terminal':
   assert node['bound']==base;return base
  assert node['kind']=='split'
  j,m=node['axis'],node['mid'];assert type(j)==type(m)==int and 0<=j<3 and box[2*j]<m<box[2*j+1]
  assert len(node['children'])==2
  left=list(box);right=list(box);left[2*j+1]=m;right[2*j]=m
  out=[]
  for child,n in zip((left,right),node['children']):
   cb=g['contract'](tuple(child),cuts)
   if n['kind']=='impossible':assert cb is None;continue
   assert cb is not None and n['kind']=='contract' and list(cb)==n['box']
   v=g['packed_leaf'](cb,n['shifts'],chunk);assert v==n['direct']
   out.append(replay(cb,max(base,v),n['tree'],chunk))
  return min(out,default=den)
 old=[];new=[]
 for i,box,shifts in tasks:
  rec=records[i];chunk=raw[i*block:(i+1)*block]
  b=g['packed_leaf'](box,shifts,chunk);assert b==rec['original']
  v=b if rec['tree'] is None else replay(box,b,rec['tree'],chunk)
  assert v==rec['improved'];old.append(b);new.append(v)
 assert Q(min(old),den)==Q(d['original_global'])
 assert Q(min(new),den)==Q(d['refined_global'])
 target=Q(d['target'])
 assert sum(Q(v,den)<target for v in new)==d['new_below_target']
 print('INDEPENDENT TREE REPLAY PASS',len(new),'global',str(Q(min(new),den)),float(Q(min(new),den)),'target met',Q(min(new),den)>=target,flush=True)
if __name__=='__main__':main()
