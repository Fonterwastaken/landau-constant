#!/usr/bin/env python3
"""Replay R10 adaptive bank exactly, then evaluate the complete upstream cover.
All new profiles are derived from exact rank-one inequalities. No float proof.
Conditional on the upstream analytic argument, not a Lean theorem.
"""
import argparse,runpy,json,hashlib,multiprocessing as mp
from pathlib import Path
from fractions import Fraction as F
EXPECTED='85efdfb995aa74acb793cf9fece1ee810b6e8664bf1cf0daa140dbdb6b6b905f'
G=NEW=RAW=None
def worker(task):
 i,box,shifts=task;B=G['BINS'];block=B*len(G['BANDS']);old=list(RAW[i*block:(i+1)*block]);chunk=old[:]
 for k,idx in NEW:
  for j in range(B):
   pos=k*B+j;prev=chunk[pos]
   def score(profile):
    terms=G['affine_controls'](k,j,profile)
    return sum(c+sum(v*(box[2*t] if v>=0 else box[2*t+1]) for t,v in enumerate(co)) for c,*co in terms)
   if score(idx)>score(prev):chunk[pos]=idx
 base=G['packed_leaf'](box,shifts,old);v=G['packed_leaf'](box,shifts,chunk)
 if v>base:
  assert G['packed_leaf'](box,shifts,chunk)==v
 return {'id':i,'original':base,'candidate':v,'best':max(base,v),'profile_changes':[[j,x] for j,x in enumerate(chunk) if x!=old[j]] if v>base else []}
def main():
 global G,NEW,RAW
 p=argparse.ArgumentParser();p.add_argument('source');p.add_argument('bank');p.add_argument('output');p.add_argument('--stop',default='.516');a=p.parse_args()
 src=Path(a.source);assert hashlib.sha256(src.read_bytes()).hexdigest()==EXPECTED
 d=json.loads(Path(a.bank).read_text());assert d['source_sha256']==EXPECTED and d['degree']==120
 G=runpy.run_path(str(src))['main'].__globals__;data,tree,RAW=G['decode_certificate']()
 G['EDGES'],G['BANDS']=G['build_bands'](data);G['BINS']=tree['bins'];G['RAW']=RAW;G['SCALAR']=False
 S,Q,den=G['S'],G['Q'],G['DEN'];rat=G['rat'];degree=120
 assert (G['qfun'](rat(997,1000)).mul_int(2)/rat(997,1000)**degree).hi<16*S
 specs=next(bank[2] for bank in data['banks'] if bank[1]==0);assert specs==d['specs']
 rows=[G['moment_row'](spec,degree,False) for spec in specs]
 for w in d['adaptive_specs']:
  si,v=w['radius'],w['vector'];assert type(si)==int and 0<si<1000 and len(v)==degree+1 and all(type(z)==int for z in v)
  norm=sum(z*z for z in v);assert norm>0;pw=G['powers'](si,degree)
  rr=[];err=0
  for j in range(2,degree+1):
   t=pw[j]*rat(sum(x*y for x,y in zip(v,v[j:])),norm);rr.append(t.lo);err+=t.hi-t.lo
  rows.append((G['qfun'](rat(si,1000)).hi+16*err,rr))
 NEW=[];edges=G['EDGES']
 for p in d['new_profiles']:
  k,idx=p['band'],p['index'];assert type(k)==type(idx)==int and 0<=k<len(edges)-1 and idx==len(G['BANDS'][k])
  lo,hi=edges[k:k+2];controls=G['hermite_controls'](lo,hi,degree)
  err=(rat(hi-lo,1000)**4/(G['ONE']-rat(hi,1000))**5).hi+G['target_tail'](hi,degree).hi
  err=G['updiv'](err*Q,S)
  assert len(p['duals'])==4
  planes=[G['residual_plane'](rows,dual,ob,False,err) for dual,ob in zip(p['duals'],controls)]
  assert [list(t) for t in planes]==p['planes']
  G['BANDS'][k].append(planes);NEW.append((k,idx))
 ceil=G['method_ceiling']();assert [ceil.lo,ceil.hi]==d['expanded_ceiling']
 print('EXACT BANK REPLAY PASS',len(d['adaptive_specs']),len(NEW),flush=True)
 cuts=G['cap_constraints'](G['coefficient_caps'](data['caps']));tasks=G['all_leaves'](tree,cuts,RAW);assert len(tasks)==444 and len({t[0] for t in tasks})==444
 # The STOP threshold is a safe early-exit rule, not a proof target.
 # Raising it forces additional levels where the previous search stopped.
 q=F(a.stop)*den;G['STOP']=-((-q.numerator)//q.denominator)
 vals=[]
 with mp.get_context('fork').Pool(8) as pool:
  for v in pool.imap_unordered(worker,tasks,chunksize=1):
   vals.append(v)
   if len(vals)%25==0:print('global bank replay',len(vals),'worst so far',float(F(min(x['best'] for x in vals),den)),flush=True)
 vals.sort(key=lambda v:v['best'])
 result={'source_sha256':EXPECTED,'denominator':den,'stop':a.stop,'leaves':vals,'new_global':str(F(vals[0]['best'],den)),'new_global_decimal':float(F(vals[0]['best'],den)),'improved':sum(v['best']>v['original'] for v in vals),'below':{t:sum(F(v['best'],den)<F(t) for v in vals) for t in ['.5153','.5154','.5155','.516','.518','.520']},'scope':'complete upstream root coverage with exactly reconstructed bank; conditional analytic proof'}
 Path(a.output).write_text(json.dumps(result,indent=2));print({k:v for k,v in result.items() if k!='leaves'},flush=True)
if __name__=='__main__':main()
