#!/usr/bin/env python3
"""Compare exact R36 geometry with/without Hessian information on known hard cells.
Local benchmark, not a global higher-bound proof.
"""
from pathlib import Path
from fractions import Fraction as Q
import argparse,json,time
import r38_solver as H

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--cover',type=Path,required=True)
    p.add_argument('--target',default='.526')
    p.add_argument('--hessian',action='store_true')
    p.add_argument('--disks',action='store_true')
    p.add_argument('--output',type=Path,required=True)
    a=p.parse_args()
    prior=json.loads(a.cover.read_text())
    H.req(Q(prior['target'])==Q(21,40) and prior['slab'] in (0,2) and prior['step_denom']==400,'source')
    if a.disks:
        import r38_disks
        r38_disks.install(H)
    elif a.hessian:
        import r36_hessian
        r36_hessian.install(H)
    H.setup(a.target,5,prior['slab'],400)
    roots=[tuple(b) for b in prior['open']]
    H.req(len(roots)==(10 if prior['slab']==0 else 16),'fixed roots')
    rows=[]
    out={'target':str(Q(a.target)),'slab':prior['slab'],'hessian':a.hessian or a.disks,'disks':a.disks,'roots':len(roots),'scope':'local roots only','rows':rows}
    for b in roots:
        start=time.monotonic();z=None;n=0;rec=None
        if H.infeasible(b):rec=['i']
        else:
            z=H.maxscore(H.pair(b))
            if z>0:rec=['p']
            else:
                z=None
                for i,s in [(12,1),(13,1),(14,1),(15,1),(16,1),(17,1),(20,1),(21,1),(22,1),(13,-1),(15,-1)]:
                    ok,c,m=H.single_replay(b,i,s,budget=1500);n+=c
                    if ok:rec=['v',i,s];z=m;break
                if rec is None:
                    center,c,m=H.adaptive_center(b);n+=c
                    if center is not None:rec=['c',str(center[0]),str(center[1])];z=m
                if rec is None:
                    for i in [0,1,2,12,13,14,15]:
                        ok,kind,c,m=H.check_probe(b,i,joint_budget=5000);n+=c
                        if ok:rec=['w',i,kind];z=m;break
        if rec is not None:
            # Fresh exact replay of the selected terminal.
            if rec[0]=='i':H.req(H.infeasible(b),'infeasible replay')
            elif rec[0]=='p':H.req(H.maxscore(H.pair(b))>0,'pair replay')
            elif rec[0]=='v':H.req(H.single_replay(b,rec[1],rec[2])[0],'single replay')
            elif rec[0]=='c':H.req(H.single_replay(b,(Q(rec[1]),Q(rec[2])),1)[0],'center replay')
            elif rec[0]=='w':H.req(H.check_probe(b,rec[1])[0],'joint replay')
        row={'box':list(b),'complete':rec is not None,'terminal':rec,'evaluations':n,
             'minimum_relative_margin':str(z),'seconds':round(time.monotonic()-start,3)}
        rows.append(row)
        print('R36 LOCAL',row,flush=True)
        a.output.write_text(json.dumps(out,separators=(',',':')))
    out['complete']=all(r['complete'] for r in rows)
    out['closed']=sum(r['complete'] for r in rows)
    out['evaluations']=sum(r['evaluations'] for r in rows)
    a.output.write_text(json.dumps(out,separators=(',',':')))
    print('R38 LOCAL TOTAL',{k:v for k,v in out.items() if k!='rows'},flush=True)
    print('R38 TELEMETRY',H.DISK_TELEMETRY,flush=True)
if __name__=='__main__':main()
