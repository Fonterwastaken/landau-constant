#!/usr/bin/env python3
"""R19 batch root refinements; exact signed scalar replay of each shard.
All previously certified roots are inherited from immutable R18 report.
"""
import argparse,json,runpy,multiprocessing as mp,hashlib
from pathlib import Path
from fractions import Fraction as F
R=runpy.run_path(str(Path(__file__).with_name('r18_targeted.py')))['main'].__globals__
M=R['M'];req=R['req']
PINS=['4cddbac9b4cecc703d16d8294e75f4dff277e7471d0be0081b7a123d3a005a2d','0e3514ffb0b3bca711239ad6ae7372d9f2641066abf41e5bf2acbbac5784199a']
DEN=262144000000000000000000
def base(a):
 x,y=[M['load'](p,h) for p,h in zip([a.r18,a.r18_replay],PINS)]
 req(y['certificate_sha256']==PINS[0] and y['roots']==444 and y['target_met'] is True and y['scalar_new_witnesses']==12,'prior replay')
 v={r['id']:r['bound'] for r in x['leaves']}
 req(len(x['leaves'])==len(v)==444 and set(v)==set(range(444)),'prior IDs')
 req(F(min(v.values()),DEN)==F(y['minimum'])==F(67554514615522158441699,131072000000000000000000),'prior minimum')
 return v
def aggregate(a):
 v=base(a);rows=[];new=0
 for i in range(a.shards):
  p=Path(a.aggregate)/('shard-'+str(i))/('r19-shard-'+str(i)+'.json')
  d=json.loads(p.read_text())
  req(d['shard']==i and d['shards']==a.shards and d['prior_pins']==PINS and F(d['target'])==F(a.target) and d['replay_pass'] is True,'shard header')
  ids={r['id'] for r in d['leaves']}
  req(len(ids)==len(d['leaves']) and ids=={j for j in v if j%a.shards==i},'shard IDs')
  for r in d['leaves']:
   req(r['base']==v[r['id']] and type(r['bound']) is int and r['bound']>=r['base'],'inherited root')
  rows.extend(d['leaves']);new+=d['scalar_new_witnesses']
 req(len(rows)==444 and {r['id'] for r in rows}==set(v),'complete cover')
 rows.sort(key=lambda r:r['id']);m=min(r['bound'] for r in rows)
 result={'minimum':str(F(m,DEN)),'minimum_decimal':float(F(m,DEN)),'target_met':F(m,DEN)>=F(a.target),'roots':444,'improved':sum(r['bound']>r['base'] for r in rows),'scalar_new_witnesses':new,'below':{t:sum(F(r['bound'],DEN)<F(t) for r in rows) for t in ['.5154','.5155','.5156','.5157','.5158','.5159','.516','.518','.520']},'worst':[[r['id'],str(F(r['bound'],DEN))] for r in sorted(rows,key=lambda x:x['bound'])[:16]],'scope':'conditional on upstream analytic proof; inherited pinned replay plus new signed scalar witnesses'}
 print('R19 GLOBAL REPLAY PASS',result,flush=True)
 result['leaves']=rows;Path(a.output).write_text(json.dumps(result,indent=2))
def work(task):return R['worker'](task)
def verify(pair):return R['verify'](pair)
def main():
 p=argparse.ArgumentParser()
 for k in ('r18','r18_replay','output'):p.add_argument(k)
 for k in ('source','bank','r11','r13','r10','search','free','search_replay','free_replay'):p.add_argument('--'+k)
 p.add_argument('--target',default='.516');p.add_argument('--depth',type=int,default=0);p.add_argument('--budget',type=int,default=2)
 p.add_argument('--shard',type=int,default=0);p.add_argument('--shards',type=int,default=8);p.add_argument('--aggregate');a=p.parse_args()
 if a.aggregate:return aggregate(a)
 R['setup'](a);v=base(a);req(all(v[i]>=R['BASE'][i] for i in v),'prior monotone')
 R['BASE']=v;tasks=sorted((t for t in M['TASKS'] if t[0]%a.shards==a.shard),key=lambda t:v[t[0]])
 rows=[]
 with mp.get_context('fork').Pool(8) as pool:
  for row in pool.imap_unordered(work,tasks,chunksize=1):
   rows.append(row)
   if row['tree'] is not None:print('R19 root',row['id'],float(F(row['base'],DEN)),float(F(row['bound'],DEN)),row['evaluations'],flush=True)
 rows.sort(key=lambda r:r['id']);by={r['id']:r for r in rows};req(len(rows)==len(by)==len(tasks),'shard cover')
 with mp.get_context('fork').Pool(8) as pool:
  checked=list(pool.imap_unordered(verify,[(t,by[t[0]]) for t in tasks],chunksize=1))
 req(len(checked)==len(rows) and all(by[i]['bound']==z for i,z,n in checked),'scalar replay')
 result={'shard':a.shard,'shards':a.shards,'prior_pins':PINS,'target':str(F(a.target)),'replay_pass':True,'scalar_new_witnesses':sum(n for i,z,n in checked),'leaves':rows}
 Path(a.output).write_text(json.dumps(result,indent=2));print('R19 SHARD REPLAY PASS',a.shard,len(rows),result['scalar_new_witnesses'],flush=True)
if __name__=='__main__':main()
