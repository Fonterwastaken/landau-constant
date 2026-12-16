#!/usr/bin/env python3
"""Aggregate only fully replayed R25 strata. All expected intervals required."""
from pathlib import Path
from fractions import Fraction as Q
import argparse,json,hashlib
def req(b,m):
 if not b:raise ValueError(m)
def main():
 p=argparse.ArgumentParser();p.add_argument('directory');p.add_argument('output');p.add_argument('--target',default='.524');a=p.parse_args()
 R=2*Q(a.target);end=R*10**6;req(end.denominator==1,'radius grid')
 grid=list(range(1000000,int(end),6000))+[int(end)]
 rows=[];missing=[]
 for lo,hi in zip(grid,grid[1:]):
  path=Path(a.directory)/f'r25-{lo}'/'r25-cover.json'
  replay=path.with_name('r25-replay.json')
  if not path.exists():missing.append([lo,hi,'missing']);continue
  b=json.loads(path.read_text())
  req(b['target']==str(Q(a.target)) and b['root'][4:]==[lo,hi],'stratum identity')
  if not b['complete'] or not replay.exists():
   missing.append([lo,hi,'incomplete']);continue
  c=json.loads(replay.read_text())
  for k in ('target','R','channels','root','complete','energy_bounds','outer_nodes','terminal_types','open','pending','minimum_relative_margin','tree'):
   req(b[k]==c[k],'replay mismatch '+k)
  req(c['complete'] and not c['open'] and not c['pending'],'open')
  rows.append({'lo':lo,'hi':hi,'nodes':b['outer_nodes'],'terminal_types':b['terminal_types'],'search_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'replay_sha256':hashlib.sha256(replay.read_bytes()).hexdigest()})
 out={'target':str(Q(a.target)),'complete':not missing,'strata':rows,'missing':missing,'scope':'conditional on Gu normalization and cusp lemma, R24 spectral proof, R25 radius stratification'}
 Path(a.output).write_text(json.dumps(out,indent=2));print('R25 GLOBAL',out,flush=True)
if __name__=='__main__':main()
