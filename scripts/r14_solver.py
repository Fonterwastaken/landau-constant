#!/usr/bin/env python3
"""R14 integrated branch-and-bound on the COMPLETE Uyar log-coordinate cover.
Search uses packed integer evaluation and float LP only to propose centers.
Replay uses scalar evaluation, independent R13 cover, and pinned R13 results.
No polygon certificate from another parameter space is assumed compatible.
"""
import argparse,hashlib,itertools,json,multiprocessing as mp,runpy
from fractions import Fraction as F
from pathlib import Path
from math import ceil
ROOT=Path(__file__).resolve().parent
A=runpy.run_path(str(ROOT/'r13_scalar_audit.py'))['main'].__globals__
req=A['require']
SOURCE=A['EXPECTED']
DIGESTS={'bank':'0a47baefeae7b1a2edd239d9d536c230d284a6725212ee1e959af24c43eda47b',
 'r11':'84e7f51eb9802c5b793b488b6d58eff84cbce0b3f6f5dd324cf0f9e48501bf00',
 'r13':'fba6a5d48f9f6553099603c917e2f6ce6758e01318edeb0c65936bcb15d1241f',
 'r10':'63229bdf3ef30d65868932739c608581820151357f6dede79ed4571e203c2c86'}
G=RAW=NEW=R10=R11=R13=TASKS=TARGET=DEPTH=BUDGET=None
def load(path,digest):
 b=Path(path).read_bytes();req(hashlib.sha256(b).hexdigest()==digest,'input digest '+str(path))
 return A['load_json'](Path(path))
def setup(a):
 global G,RAW,NEW,R10,R11,R13,TASKS,TARGET,DEPTH,BUDGET
 req(__debug__,'assertions required')
 src=Path(a.source);req(hashlib.sha256(src.read_bytes()).hexdigest()==SOURCE,'source digest')
 bank=load(a.bank,DIGESTS['bank']);r11=load(a.r11,DIGESTS['r11'])
 r13=load(a.r13,DIGESTS['r13']);r10=load(a.r10,DIGESTS['r10'])
 G=runpy.run_path(str(src))['main'].__globals__;data,tree,RAW=G['decode_certificate']()
 G['EDGES'],G['BANDS']=G['build_bands'](data);G['BINS']=tree['bins'];G['RAW']=RAW
 req(G['BINS']==512 and len(G['BANDS'])==33,'dimensions')
 cuts=G['cap_constraints'](G['coefficient_caps'](data['caps']))
 A['G'],A['CUTS'],A['RAW']=G,cuts,RAW
 TASKS=A['base_cover'](tree);R10=A['header'](r10,TASKS)
 den=G['DEN'];S,Q,rat=G['S'],G['Q'],G['rat']
 req(bank['source_sha256']==r11['source_sha256']==r13['source_sha256']==SOURCE,'provenance')
 req(r11['denominator']==bank['denominator']==den and F(r11['stop'])==F('.516'),'scales')
 req(r13['certificate_sha256']==DIGESTS['r10'] and r13['mode']=='full scalar','R13 certificate')
 R13={i:(old,new) for i,old,new,n in r13['leaf_results']}
 req(len(R13)==len(r13['leaf_results'])==444 and set(R13)==set(R10),'R13 ids')
 req(all(R13[i]==(r['original'],r['improved']) for i,r in R10.items()),'R13 agreement')
 req(F(min(v[1] for v in R13.values()),den)==A['RESULT'],'R13 minimum')
 R11={r['id']:r for r in r11['leaves']}
 req(len(R11)==len(r11['leaves'])==444 and set(R11)==set(R10),'R11 ids')
 req(F(min(r['best'] for r in R11.values()),den)==F(r11['new_global']),'R11 minimum')
 req(G['qfun'](rat(4,5)).mul_int(2).hi*5**3<4*S*4**3 and G['qfun'](rat(4,5)).mul_int(2).hi*5**4<5*S*4**4,'rigidity caps')
 # Reconstruct the new bank without an LP solver. The integer rank-one
 # vectors are witnesses; residual_plane charges all rounding errors.
 degree=120;req(bank['degree']==degree,'degree')
 req((G['qfun'](rat(997,1000)).mul_int(2)/rat(997,1000)**degree).hi<16*S,'degree 120 cap')
 specs=next(b[2] for b in data['banks'] if b[1]==0);req(specs==bank['specs'],'original specs')
 rows=[G['moment_row'](spec,degree,False) for spec in specs]
 for w in bank['adaptive_specs']:
  si,v=w['radius'],w['vector'];req(type(si)==int and 0<si<1000 and len(v)==degree+1 and all(type(z)==int for z in v),'rank one')
  norm=sum(z*z for z in v);req(norm>0,'nonzero vector')
  pw=G['powers'](si,degree);rr=[];err=0
  for j in range(2,degree+1):
   t=pw[j]*rat(sum(x*y for x,y in zip(v,v[j:])),norm);rr.append(t.lo);err+=t.hi-t.lo
  rows.append((G['qfun'](rat(si,1000)).hi+16*err,rr))
 NEW={};edges=G['EDGES']
 for p in bank['new_profiles']:
  k,idx=p['band'],p['index'];req(type(k)==type(idx)==int and 0<=k<len(edges)-1 and idx==len(G['BANDS'][k]),'profile index')
  lo,hi=edges[k:k+2];controls=G['hermite_controls'](lo,hi,degree)
  err=G['updiv'](((rat(hi-lo,1000)**4/(G['ONE']-rat(hi,1000))**5).hi+G['target_tail'](hi,degree).hi)*Q,S)
  req(len(p['duals'])==4,'dual count')
  planes=[G['residual_plane'](rows,d,ob,False,err) for d,ob in zip(p['duals'],controls)]
  req([list(t) for t in planes]==p['planes'],'plane replay')
  G['BANDS'][k].append(planes);NEW.setdefault(k,[]).append(idx)
 c=G['method_ceiling']();req([c.lo,c.hi]==bank['expanded_ceiling'],'bank ceiling')
 req(G['GRID']==65536 and 64*G['BIAS']<G['DIGIT'] and 8*G['BIAS']<1<<(G['LANE']-1),'lane guards')
 req(G['log_interval'](rat(G['TANGENT_SCALE'])).hi<17*S and G['log_interval'](rat(21)).hi<17*S,'log limits')
 req(2*den+1000*21*G['TANGENT_SCALE']*(4*G['BIAS']+4*Q*G['GRID']*19)<1<<(G['WIDE']-1),'wide range')
 req(all(G['widen'](1<<(i*G['LANE']+j))==1<<(i*G['WIDE']+j) for i in range(8) for j in range(G['LANE'])),'widen')
 TARGET=ceil(F(a.target)*den);DEPTH=a.depth;BUDGET=a.budget
 req(0<=DEPTH<=8 and BUDGET>=0 and F(a.target)>=F('.5153'),'search limits')
 print('INPUT AND BANK REPLAY PASS',len(TASKS),len(bank['adaptive_specs']),sum(map(len,NEW.values())),flush=True)
def apply_changes(raw,changes):
 b=list(raw);seen=set();B=G['BINS']
 for j,x in changes:
  req(type(j)==type(x)==int and 0<=j<len(b) and j not in seen and 0<=x<len(G['BANDS'][j//B]),'selector')
  seen.add(j);b[j]=x
 return b
def root_data(i):
 block=G['BINS']*len(G['BANDS']);old=list(RAW[i*block:(i+1)*block]);rec=R11[i]
 req(rec['best']==max(rec['original'],rec['candidate']),'R11 max')
 req(bool(rec['profile_changes']) or rec['candidate']<=rec['original'] or rec['candidate']==rec['best'],'R11 choices')
 raw=apply_changes(old,rec['profile_changes'])
 return old,raw,max(R13[i][1],rec['best'])
def choose(box,raw,old):
 # All comparisons here are only proposals; the chosen profile array is
 # subsequently evaluated by the exact certificate kernel.
 B=G['BINS'];out=raw[:]
 for k,new in NEW.items():
  for j in range(B):
   pos=k*B+j
   def score(i):
    return sum(c+sum(v*(box[2*t] if v>=0 else box[2*t+1]) for t,v in enumerate(co)) for c,*co in G['affine_controls'](k,j,i))
   out[pos]=max(dict.fromkeys([raw[pos],old[pos],*new]),key=score)
 return out
def interpolate(parent,shifts,child):
 out=[]
 for p in itertools.product(*zip(child[::2],child[1::2])):
  t=[F(x-l,h-l) if h!=l else F(0) for x,l,h in zip(p,parent[::2],parent[1::2])]
  xy=[F(0),F(0)]
  for bits,c in zip(itertools.product([0,1],repeat=3),shifts):
   w=F(1)
   for bit,u in zip(bits,t):w*=u if bit else 1-u
   for j in range(2):xy[j]+=w*c[j]
  c=list(map(round,xy));out.append(c if sum(x*x for x in c)<5_000_000**2 else [0,0])
 return out
def envelope(box,shifts,raw):
 """Propose per-corner radial envelopes for a common stop stage per bin.
 Exact packed calculations reused for speed; final acceptance is separate."""
 B,den,W=G['BINS'],G['DEN'],G['WIDE'];signed=1<<(W-1)
 corners=list(itertools.product(*zip(box[::2],box[1::2])))
 pa,pp,pv=map(G['pack'],zip(*corners));original=G['original_windows'](*G['scale_box'](box));dots=G['projections'](shifts)
 indices=[]
 for k in range(len(G['BANDS'])):
  v=[]
  for j,i in enumerate(raw[k*B:(k+1)*B]):
   a,b,c,d=G['packed_controls'](k,j,i);v.append(a+b*pa+c*pp+d*pv)
  indices.append(G['range_index'](v,G['packed_min']))
 pending=list(range(B));safe=[[den]*8 for _ in pending]
 for stage in range(len(G['LEVELS'])):
  net={j:(signed+den//2)*G['WIDE_REP'] for j in pending}
  for k,index in enumerate(indices):
   for j in pending:
    lo,hi=G['selected_bounds'](original,stage,k,j);value=G['interval_min'](index,lo,hi,G['packed_min'])
    slope,offset=G['band_line'](k,value%G['DIGIT']-32*G['BIAS'])
    if slope:
     w=sum(value>>(q*G['BLOCK']) for q in range(4))&G['MASK8']
     net[j]+=slope*G['widen'](w)+(offset-4*G['BIAS']*slope)*G['WIDE_REP']
  nxt=[]
  for j in pending:
   totals=[((net[j]>>(i*W))&G['WIDE_DIGIT'])-signed for i in range(8)]
   stop=min(x-y for x,y in zip(totals,dots[j]))>=TARGET or stage+1==len(G['LEVELS'])
   budget=0 if stop else G['LEVELS'][stage+1]*(den//100000)
   safe[j]=[min(x,y+budget) for x,y in zip(safe[j],totals)]
   if not stop:nxt.append(j)
  pending=nxt
  if not pending:break
 return safe
def optimize_center(box,shifts,raw):
 import numpy as np
 from scipy.optimize import linprog
 den,S,B=G['DEN'],G['S'],G['BINS'];env=np.asarray(envelope(box,shifts,raw),dtype=float)/den
 # Four corners of each trigonometric rectangle give an upper support bound
 # for every sign of the moving center's two coordinates.
 mat=[]
 for j in range(B):
  c,s=G['axes'](B,j)[4:]
  mat.extend([x/S,y/S,1.] for x in (c.lo,c.hi) for y in (s.lo,s.hi))
 mat=np.asarray(mat);out=[]
 for i,prior in enumerate(shifts):
  ans=linprog([0.,0.,-1.],A_ub=mat,b_ub=np.repeat(env[:,i],4),bounds=[(-.2,.2),(-.2,.2),(None,None)],method='highs')
  c=[round(float(t)*10**7) for t in ans.x[:2]] if ans.success else prior
  out.append(c if sum(x*x for x in c)<5_000_000**2 else prior)
 return out
def worker(task):
 i,b,sh=task;old,root,base=root_data(i);G['STOP']=TARGET
 calls=0
 def ev(b,c,p):
  nonlocal calls
  calls+=1;return G['packed_leaf'](b,c,p)
 def walk(b,c,p,inherited,depth,arc):
  best=inherited;direct=None
  node={'box':list(b),'direct':None}
  if inherited<TARGET and calls<BUDGET:
   # First compare inherited selectors and locally chosen selectors.
   val=ev(b,c,p);chosen=choose(b,p,old)
   if chosen!=p and calls<BUDGET:
    v=ev(b,c,chosen)
    if v>val:p,val=chosen,v
   if val<TARGET and calls<BUDGET:
    proposal=optimize_center(b,c,p)
    if proposal!=c:
     v=ev(b,proposal,p)
     if v>val:c,val=proposal,v
   if val>best:
    best=val;node['direct']={'value':val,'shifts':c,'changes':[[j,x] for j,x in enumerate(p) if x!=root[j]]}
  if best<TARGET and depth<DEPTH and calls<BUDGET:
   axes=[j for j in range(3) if b[2*j+1]-b[2*j]>1]
   if axes:
    j=max(axes,key=lambda j:(b[2*j+1]-b[2*j],-j));m=(b[2*j]+b[2*j+1])//2
    # Prefer an already audited R10 split and its stored center proposals.
    if arc and arc.get('kind')=='split':j,m=arc['axis'],arc['mid']
    children=[];bounds=[]
    for k,child in enumerate(A['split'](b,j,m)):
     cb=A['contract'](child)
     if cb is None:children.append({'kind':'impossible'});continue
     ac=arc['children'][k] if arc and arc.get('kind')=='split' else None
     cs=ac['shifts'] if ac and ac.get('kind')=='contract' else interpolate(b,c,cb)
     sub=walk(cb,cs,p,best,depth+1,ac['tree'] if ac and ac.get('kind')=='contract' else None)
     children.append(sub);bounds.append(sub['bound'])
    node['split']={'axis':j,'mid':m,'children':children}
    best=max(best,min(bounds,default=G['DEN']))
  node['bound']=best;return node
 tree=walk(b,sh,root,base,0,R10[i]['tree']) if base<TARGET and BUDGET else None
 return {'id':i,'r10':R13[i][1],'r11':R11[i]['best'],'merged':base,'tree':tree,'bound':tree['bound'] if tree else base,'evaluations':calls}
def verify_worker(task_record):
 task,r=task_record;i,b,sh=task;old,root,base=root_data(i);den=G['DEN'];n=0
 req(r['id']==i and r['r10']==R13[i][1] and r['r11']==R11[i]['best'] and r['merged']==base,'root values')
 # R10 was fully replayed in the pinned R13 report. Recheck every R11
 # witness that strengthens it, with exactly R11's stopping threshold.
 if R11[i]['best']>R13[i][1]:
  G['STOP']=ceil(F('.516')*den)
  req(G['scalar_leaf'](b,sh,root)==R11[i]['best'],'R11 scalar disagreement');n+=1
 G['STOP']=TARGET
 def check(box,node,base,depth):
  nonlocal n
  req(depth<=DEPTH and node['box']==list(box),'node box')
  direct=node['direct'];v=base
  if direct is not None:
   A['center_check'](direct['shifts']);raw=apply_changes(root,direct['changes'])
   z=G['scalar_leaf'](box,direct['shifts'],raw);n+=1
   req(z==direct['value'] and z>base,'direct scalar bound');v=z
  if 'split' in node:
   sp=node['split'];req(depth<DEPTH and len(sp['children'])==2,'split shape')
   out=[]
   for child,s in zip(A['split'](box,sp['axis'],sp['mid']),sp['children']):
    cb=A['contract'](child)
    if cb is None:req(s=={'kind':'impossible'},'impossible shape')
    else:out.append(check(cb,s,v,depth+1))
   v=max(v,min(out,default=den))
  req(v==node['bound'],'node bound');return v
 v=base if r['tree'] is None else check(b,r['tree'],base,0)
 req(v==r['bound'],'root bound')
 return i,v,n
def summarize(rows):
 den=G['DEN'];m=min(r['bound'] for r in rows);old=min(r['merged'] for r in rows)
 req(m>=old and F(m,den)>=A['RESULT'],'monotone global')
 return {'minimum':str(F(m,den)),'minimum_decimal':float(F(m,den)),'merged_minimum':str(F(old,den)),'target_met':m>=TARGET,
 'improved_over_merge':sum(r['bound']>r['merged'] for r in rows),'below':{t:sum(F(r['bound'],den)<F(t) for r in rows) for t in ['.5153','.51531','.51532','.51535','.5154','.5155','.516']},
 'worst':[[r['id'],str(F(r['bound'],den))] for r in sorted(rows,key=lambda x:x['bound'])[:10]]}
def main():
 p=argparse.ArgumentParser()
 for k in ('source','bank','r11','r13','r10','output'):p.add_argument(k)
 p.add_argument('--target',default='.51532');p.add_argument('--depth',type=int,default=2);p.add_argument('--budget',type=int,default=18);p.add_argument('--verify');a=p.parse_args()
 setup(a);tasks=sorted(TASKS,key=lambda t:root_data(t[0])[2])
 if a.verify:
  d=A['load_json'](Path(a.verify));req(d['digests']==DIGESTS and d['source_sha256']==SOURCE and F(d['target'])==F(a.target) and d['depth']==DEPTH,'certificate header')
  rows=d['leaves'];by={r['id']:r for r in rows};req(len(rows)==len(by)==444 and set(by)==set(R10),'cover ids')
  results=[]
  with mp.get_context('fork').Pool(8) as pool:
   for item in pool.imap_unordered(verify_worker,[(t,by[t[0]]) for t in tasks],chunksize=1):
    results.append(item)
    if len(results)%50==0:print('R14 scalar replay',len(results),flush=True)
  req(len(results)==444,'incomplete replay')
  report=summarize(rows);req(F(report['minimum'])==F(d['summary']['minimum']),'summary mismatch')
  report.update({'scalar_evaluations':sum(x[2] for x in results),'verified_leaves':444,'certificate_sha256':hashlib.sha256(Path(a.verify).read_bytes()).hexdigest(),'scope':'scalar replay of R11 improvements and R14 additions; R10 inherited from pinned full R13 scalar audit; analytic premises remain conditional'})
  print('R14 FULL COMPOSITE REPLAY PASS',report,flush=True)
  Path(a.output).write_text(json.dumps(report,indent=2));return
 rows=[]
 with mp.get_context('fork').Pool(8) as pool:
  for r in pool.imap_unordered(worker,tasks,chunksize=1):
   rows.append(r)
   if r['tree'] is not None:print('R14 root',r['id'],float(F(r['merged'],G['DEN'])),float(F(r['bound'],G['DEN'])),r['evaluations'],flush=True)
 req(len(rows)==444,'incomplete search');rows.sort(key=lambda r:r['id'])
 report=summarize(rows);report['search_evaluations']=sum(r['evaluations'] for r in rows)
 out={'source_sha256':SOURCE,'digests':DIGESTS,'target':str(F(a.target)),'depth':DEPTH,'budget':BUDGET,'summary':report,'leaves':rows,'scope':'packed search candidate; requires independent scalar replay'}
 Path(a.output).write_text(json.dumps(out,indent=2));print('R14 SEARCH COMPLETE',report,flush=True)
if __name__=='__main__':main()
