#!/usr/bin/env python3
"""Compare R41/R42 candidate search on identical historical rectangles.
A candidate is counted as a proof only after a fresh R41 replay.
"""
from pathlib import Path
from fractions import Fraction as Q
import argparse,json,time
import r38_solver as H
import r40_tail
import r41_probe_catalog as A
import r42_probe_catalog as B
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--cover',required=True,type=Path)
    p.add_argument('--output',required=True,type=Path)
    a=p.parse_args()
    prior=json.loads(a.cover.read_text())
    H.req(Q(prior['target'])==Q(21,40) and prior['slab'] in (0,2),'source')
    r40_tail.install(H);A.install(H)
    H.setup('.526',5,prior['slab'],400)
    roots=prior['open'];H.req(len(roots)==(10 if prior['slab']==0 else 16),'roots')
    box=(min(x[0] for x in roots),max(x[1] for x in roots),min(x[2] for x in roots),max(x[3] for x in roots))
    rows=[]
    for width in (0,500,2000):
        b=(box[0],box[1],max(0,box[2]-width),min(H.D,box[3]+width))
        for name,method in [('R41',A),('R42',B)]:
            t=time.monotonic();pair,n,m=method.search(H,b,budget=18000)
            row={'variant':name,'box':list(b),'search_evaluations':n,'seconds':round(time.monotonic()-t,4),'complete':False}
            if pair is not None:
                rec=A.record(b,pair);ok,z=A.replay(H,b,rec)
                H.req(ok,'fresh exact R41 replay')
                row.update(complete=True,record=rec,margin=str(z))
            rows.append(row)
            print('R42 BENCHMARK',row,flush=True)
            a.output.write_text(json.dumps({'target':'263/500','slab':prior['slab'],'rows':rows},indent=2))
if __name__=='__main__':main()
