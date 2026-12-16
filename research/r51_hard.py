#!/usr/bin/env python3
"""Replay the exact slab-1 hard rectangle on four radial subintervals.
Seed centers were found and independently replayed locally in R51.
This production test uses the standard R39 fine verifier configuration.
"""
from fractions import Fraction as Q
from pathlib import Path
import argparse,json
import r38_solver as H
import r40_tail,r41_probe_catalog as A

def main():
    p=argparse.ArgumentParser();p.add_argument('--slab',type=int,choices=(1,4),default=1);p.add_argument('--sub',type=int,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    H.req(0<=a.sub<4,'sub')
    H.T=H.B['T']=8192;H.DS=H.B['DS']=131072;H.B['cosp'].cache_clear()
    r40_tail.install(H);A.install(H);H.setup('.526',5,4*a.slab+a.sub,1600)
    H.FAST_SEARCH=False;H.DO_THIRD=True
    dl,du=(45630,45649) if a.slab==1 else (40713,40759)
    b=(56,58,dl,min(du,H.D))
    pp=[((Q(10269,250000),Q(218141,1000000)),(Q(10269,250000),Q(-261859,1000000))),
        ((Q(10269,250000),Q(208141,1000000)),(Q(10269,250000),Q(-251859,1000000)))]
    if a.slab==4:pp=[((Q(18331,500000),Q(218141,1000000)),(Q(18331,500000),Q(-261859,1000000)))]*2
    result={'target':'263/500','slab':a.slab,'sub':a.sub,'nearest_interval':[str(H.A0),str(H.A1)],
            'grid':8192,'distance_grid':131072,'root':list(b),'complete':False}
    if H.D<dl:result.update(complete=True,geometry=True)
    else:
        for cs in (pp[a.sub//2],pp[1-a.sub//2]):
            rec=A.record(b,cs);ok,m=A.replay(H,b,rec)
            if ok:result.update(complete=True,record=rec,margin=str(m));break
        if not result['complete']:
            # Fine angular split, preserving both children. No success is
            # recorded unless both exact leaf replays pass.
            rows=[]
            for l,u in ((56,57),(57,58)):
                box=(l,u,b[2],b[3]);rec=None
                for cs in pp:
                    rr=A.record(box,cs);ok,m=A.replay(H,box,rr)
                    if ok:rec=rr;break
                if rec is None:break
                rows.append(rec)
            if len(rows)==2:result.update(complete=True,records=rows)
    a.output.write_text(json.dumps(result,indent=2));print('R51 HARD',result,flush=True)
    H.req(result['complete'],'hard rectangle not closed')
if __name__=='__main__':main()
