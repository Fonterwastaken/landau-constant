#!/usr/bin/env python3
"""R13: strict scalar replay of the archived R10 witness.
Independent tree traversal and rational contraction arithmetic. Uses upstream
scalar_leaf and analytic interval helpers, not its packed evaluator or search.
"""
import argparse,copy,hashlib,json,math,multiprocessing as mp,runpy
from pathlib import Path
from fractions import Fraction as F
EXPECTED='85efdfb995aa74acb793cf9fece1ee810b6e8664bf1cf0daa140dbdb6b6b905f'
TARGET=F(5153,10000)
RESULT=F(135082879847074993075447,262144000000000000000000)
BASE=F(67536072992928323810021,131072000000000000000000)
G=CUTS=RAW=RECORDS=None

def require(x,msg):
 if not x:raise ValueError(msg)
def integer(x):return type(x) is int
def load_json(p):
 def pairs(items):
  out={}
  for k,v in items:
   require(k not in out,'duplicate JSON key');out[k]=v
  return out
 def bad(s):raise ValueError('noninteger JSON number: '+s)
 # R10 metadata has a decimal display field; parse it as an exact decimal.
 return json.loads(p.read_text(),object_pairs_hook=pairs,parse_float=F,parse_constant=bad)
def center_check(sh):
 require(isinstance(sh,list) and len(sh)==8,'center count')
 for c in sh:
  require(isinstance(c,list) and len(c)==2 and all(integer(x) for x in c),'center type')
  require(sum(x*x for x in c)<5_000_000**2,'center norm')
def contract(b):
 # Independently express the original outward contractions as rational
 # halfspace bounds. Deliberately retain its conservative one-grid slack.
 b=list(b);grid=G['GRID']
 for _ in range(2):
  require(0<=b[0]<=b[1]<=grid,'a bounds')
  b[3]=min(b[3],math.isqrt(32*(grid-b[0])*grid)+1)
  if b[2]>b[3]:return None
  for a,p,v,rhs in CUTS:
   c=(a,p,v)
   mins=[min(x*b[2*j],x*b[2*j+1]) for j,x in enumerate(c)]
   total=sum(mins)
   if total>rhs:return None
   for j,x in enumerate(c):
    if x==0:continue
    q=math.floor(F(rhs-total+mins[j],x))
    if x>0:b[2*j+1]=min(b[2*j+1],q+1)
    else:b[2*j]=max(b[2*j],q-1)
   if any(b[j]>b[j+1] for j in (0,2,4)):return None
 return tuple(b)
def split(b,j,m):
 require(integer(j) and integer(m) and 0<=j<3 and b[2*j]<m<b[2*j+1],'invalid split')
 l=list(b);r=list(b);l[2*j+1]=m;r[2*j]=m
 return tuple(l),tuple(r)
def base_cover(tree):
 nodes=tree['nodes'];grid=G['GRID'];block=G['BINS']*len(G['BANDS'])
 stack=[(0,(0,grid,0,3*grid,0,3*grid))];seen=set();ids=set();tasks=[]
 while stack:
  i,b=stack.pop()
  require(integer(i) and 0<=i<len(nodes) and i not in seen,'node index or cycle')
  seen.add(i);n=nodes[i];b=contract(b)
  if b is None:require(n is None,'unnecessary node');continue
  require(isinstance(n,list),'uncovered root')
  if len(n)==3:
   j,m,k=n;l,r=split(b,j,m);require(integer(k),'child index')
   stack.extend([(k,l),(k+1,r)])
  else:
   require(len(n)==2,'leaf shape');k,sh=n
   require(integer(k) and 0<=k<444 and k not in ids,'leaf ID')
   center_check(sh);ids.add(k);tasks.append((k,b,sh))
 require(len(seen)==len(nodes) and ids==set(range(444)) and len(RAW)==444*block,'root coverage')
 return tasks
def node_shape(b,node,depth=0):
 require(depth<=4 and isinstance(node,dict),'tree depth or node shape')
 kind=node.get('kind')
 if kind=='terminal':
  require(integer(node.get('bound')),'terminal bound type');return
 require(kind=='split' and depth<4,'unknown node kind')
 l,r=split(b,node.get('axis'),node.get('mid'))
 children=node.get('children');require(isinstance(children,list) and len(children)==2,'two children required')
 for child,n in zip((l,r),children):
  cb=contract(child)
  if cb is None:
   require(n=={'kind':'impossible'},'false impossible branch');continue
  require(isinstance(n,dict) and n.get('kind')=='contract','missing contracted child')
  require(isinstance(n.get('box'),list) and all(integer(x) for x in n['box']) and tuple(n['box'])==cb,'contracted box')
  center_check(n.get('shifts'));require(integer(n.get('direct')),'direct bound type')
  node_shape(cb,n.get('tree'),depth+1)
def header(d,tasks):
 require(d.get('source_sha256')==EXPECTED,'source hash')
 require(d.get('denominator')==G['DEN'] and d.get('depth')==4,'scale/depth')
 require(F(d['target'])==TARGET and F(d['refined_global'])==RESULT and F(d['original_global'])==BASE,'fixed claim')
 rec=d['leaves'];require(isinstance(rec,list) and len(rec)==444,'record count')
 out={}
 for r in rec:
  k=r.get('id');require(integer(k) and k not in out,'duplicate/noninteger leaf ID')
  require(integer(r.get('original')) and integer(r.get('improved')),'bound type')
  require(r['improved']>=r['original'],'nonmonotone record')
  out[k]=r
 require(set(out)=={x[0] for x in tasks},'missing or extra leaves')
 for k,b,sh in tasks:
  r=out[k]
  if r['tree'] is None:require(r['original']==r['improved'],'unwitnessed gain')
  else:node_shape(b,r['tree'])
 return out
def negative_tests(d,tasks):
 def fail(x):
  try:header(x,tasks)
  except (ValueError,TypeError,KeyError):return
  raise ValueError('mutation accepted')
 x=copy.deepcopy(d);x['leaves'].pop();fail(x)
 x=copy.deepcopy(d);x['leaves'][1]['id']=x['leaves'][0]['id'];fail(x)
 x=copy.deepcopy(d);x['target']='13/25';fail(x)
 x=copy.deepcopy(d);r=next(r for r in x['leaves'] if r['tree'] is None);r['improved']+=1;fail(x)
 x=copy.deepcopy(d);r=next(r for r in x['leaves'] if r['tree'] is not None);r['tree']['children'].pop();fail(x)
 x=copy.deepcopy(d);r=next(r for r in x['leaves'] if r['tree'] is not None);r['tree']['axis']=3;fail(x)
 x=copy.deepcopy(d);r=next(r for r in x['leaves'] if r['tree'] is not None and any(n['kind']=='contract' for n in r['tree']['children']));n=next(n for n in r['tree']['children'] if n['kind']=='contract');n['shifts'][0]=[5_000_000,0];fail(x)
 x=copy.deepcopy(d);r=next(r for r in x['leaves'] if r['tree'] is not None and any(n['kind']=='contract' for n in r['tree']['children']));n=next(n for n in r['tree']['children'] if n['kind']=='contract');n.clear();n['kind']='impossible';fail(x)
 print('NEGATIVE CONTROLS PASS 8',flush=True)
def worker(task):
 i,b,sh=task;rec=RECORDS[i];block=G['BINS']*len(G['BANDS']);raw=RAW[i*block:(i+1)*block]
 count=0
 def evaluate(b,sh):
  nonlocal count
  count+=1
  return G['scalar_leaf'](b,sh,raw)
 def replay(b,base,n):
  if n['kind']=='terminal':
   require(n['bound']==base,'terminal mismatch');return base
  out=[]
  for child,c in zip(split(b,n['axis'],n['mid']),n['children']):
   cb=contract(child)
   if cb is None:continue
   v=evaluate(cb,c['shifts']);require(v==c['direct'],'scalar direct mismatch')
   out.append(replay(cb,max(v,base),c['tree']))
  return min(out,default=G['DEN'])
 old=evaluate(b,sh);require(old==rec['original'],'scalar original mismatch')
 new=old if rec['tree'] is None else replay(b,old,rec['tree'])
 require(new==rec['improved'],'scalar refined mismatch')
 return i,old,new,count
def main():
 global G,CUTS,RAW,RECORDS
 p=argparse.ArgumentParser();p.add_argument('source');p.add_argument('certificate');p.add_argument('output');p.add_argument('--structure-only',action='store_true');a=p.parse_args()
 require(__debug__,'do not disable assertions in upstream')
 src=Path(a.source);require(hashlib.sha256(src.read_bytes()).hexdigest()==EXPECTED,'upstream digest')
 cert=Path(a.certificate);d=load_json(cert)
 G=runpy.run_path(str(src))['main'].__globals__;data,tree,RAW=G['decode_certificate']()
 G['EDGES'],G['BANDS']=G['build_bands'](data);G['BINS']=tree['bins'];G['RAW']=RAW;G['SCALAR']=True
 require(G['BINS']==512 and len(G['BANDS'])==33,'bank dimensions')
 S=G['S'];rat=G['rat']
 require(G['qfun'](rat(4,5)).mul_int(2).hi*5**3<4*S*4**3 and G['qfun'](rat(4,5)).mul_int(2).hi*5**4<5*S*4**4,'rigidity caps')
 CUTS=G['cap_constraints'](G['coefficient_caps'](data['caps']))
 tasks=base_cover(tree);RECORDS=header(d,tasks);negative_tests(d,tasks)
 tasks.sort(key=lambda t:G['scale_box'](t[1]))
 report={'source_sha256':EXPECTED,'certificate_sha256':hashlib.sha256(cert.read_bytes()).hexdigest(),'root_leaves':len(tasks),'root_nodes':len(tree['nodes']),'negative_controls':8,'claim':str(RESULT),'target':str(TARGET),'mode':'structure-only' if a.structure_only else 'full scalar','scope':'independent cover traversal and scalar leaf arithmetic; upstream analytic helpers and mathematical premises remain trusted'}
 print('STRUCTURE PASS',report,flush=True)
 if not a.structure_only:
  rows=[]
  with mp.get_context('fork').Pool(8) as pool:
   for row in pool.imap_unordered(worker,tasks,chunksize=1):
    rows.append(row)
    if len(rows)%50==0:print('scalar replay',len(rows),flush=True)
  den=G['DEN'];require(len(rows)==444,'incomplete replay')
  require(F(min(r[1] for r in rows),den)==BASE,'base minimum')
  require(F(min(r[2] for r in rows),den)==RESULT and RESULT>TARGET,'refined minimum')
  require(sum(r[2]>r[1] for r in rows)==58,'gain count')
  report.update({'verified_minimum':str(RESULT),'slack':str(RESULT-TARGET),'evaluations':sum(r[3] for r in rows),'below_target':0,'leaf_results':sorted(rows)})
  print('FULL SCALAR REPLAY PASS',str(RESULT),'evaluations',report['evaluations'],flush=True)
 Path(a.output).write_text(json.dumps(report,indent=2))
if __name__=='__main__':main()
