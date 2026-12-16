#!/usr/bin/env python3
"""Independent stable replay of R61/R63/R65/R66 local proposals.
This audit cannot establish a full stratum: it checks individual records.
"""
from pathlib import Path
from fractions import Fraction as Q
import argparse,json
from r43_verify import load_solver,terminal,req
from r51_union import contains
import r58_conditional,r62_direct
def main():
 p=argparse.ArgumentParser();p.add_argument('--slab',type=int,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
 req(0<=a.slab<=6,'slab')
 d=json.loads(Path(__file__).with_name('r65-proposals.json').read_text())
 req(Q(d['target'])==Q(263,500) and d['grid']==4096 and d['channels']==5,'proposal identity')
 H=load_solver('r41',a.slab);root=[0,927,0,H.D];rows=[]
 for kind in ('direct','conditional'):
  for b in d[kind].get(str(a.slab),[]):
   req(contains(root,b) and b[0]<b[1] and b[2]<b[3],'box')
   first,ss=r62_direct.centers(H,b)
   r=r62_direct.terminal_record(b,first,ss) if kind=='direct' else r58_conditional.record(b,first,ss)
   req(terminal(H,r),'failed exact replay '+str(r));rows.append(r)
 out={'target':'263/500','slab':a.slab,'root':root,'records':rows,'all_records_replayed':True}
 a.output.write_text(json.dumps(out,separators=(',',':')))
 print('R65 LOCAL AUDIT PASS',a.slab,len(rows),flush=True)
if __name__=='__main__':main()
