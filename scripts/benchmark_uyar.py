#!/usr/bin/env python3
"""Diagnostic per-leaf replay of the published Uyar verifier (not an independent proof).
The upstream script is hash-pinned and executed separately without modifications first.
This script records its per-leaf clearances and identifies bottlenecks for new research.
"""
import argparse,runpy,json,hashlib,multiprocessing as mp
from pathlib import Path
from fractions import Fraction as Q

EXPECTED='85efdfb995aa74acb793cf9fece1ee810b6e8664bf1cf0daa140dbdb6b6b905f'
G=None
def worker(task):
 i,box,shifts=task
 return {'id':i,'box':list(box),'shifts':shifts,'clearance':G['check_task'](task)}

def main():
 global G
 p=argparse.ArgumentParser();p.add_argument('source');p.add_argument('output');a=p.parse_args()
 src=Path(a.source);assert hashlib.sha256(src.read_bytes()).hexdigest()==EXPECTED
 ns=runpy.run_path(str(src));G=ns['main'].__globals__
 data,tree,raw=G['decode_certificate']()
 G['EDGES'],G['BANDS']=G['build_bands'](data);G['BINS']=tree['bins'];G['RAW']=raw;G['SCALAR']=False
 cuts=G['cap_constraints'](G['coefficient_caps'](data['caps']))
 tasks=G['all_leaves'](tree,cuts,raw)
 assert len(tasks)==444
 tasks.sort(key=lambda t:G['scale_box'](t[1]))
 with mp.get_context('fork').Pool(4) as pool:
  values=list(pool.imap(worker,tasks,chunksize=8))
 values.sort(key=lambda x:x['clearance'])
 den=G['DEN'];lowest=Q(values[0]['clearance'],den)
 assert lowest==Q(67536072992928323810021,131072000000000000000000)
 thresholds={str(t):sum(Q(v['clearance'],den)<Q(t) for v in values) for t in ['.5153','.5155','.516','.518','.520']}
 out={'source_sha256':EXPECTED,'denominator':den,'leaf_count':len(values),'lowest':str(lowest),'lowest_decimal':float(lowest),'below_threshold_counts':thresholds,'leaves':values,'scope':'replay of upstream certificate, not a new bound'}
 Path(a.output).write_text(json.dumps(out,indent=2))
 print({k:v for k,v in out.items() if k!='leaves'},flush=True)
 print('Weakest ten leaf IDs:',[v['id'] for v in values[:10]],flush=True)
if __name__=='__main__':main()
