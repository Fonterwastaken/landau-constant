#!/usr/bin/env python3
"""Fine radial replay for a closed coarse rectangle at .526.
Four closed subslabs cover the radial variable. Each subslab recomputes
its own observation radii, analytic caps, and outward tables. No local
PASS flag or stored numeric margin is used.
"""
from functools import lru_cache
from fractions import Fraction as Q
from pathlib import Path
import importlib.util
import r40_tail,r41_probe_catalog
def req(c,m):
    if not c:raise ValueError(m)
@lru_cache(maxsize=1)
def solver(i,j):
    spec=importlib.util.spec_from_file_location('r53_fine_instance',Path(__file__).with_name('r38_solver.py'))
    H=importlib.util.module_from_spec(spec);spec.loader.exec_module(H)
    H.T=H.B['T']=8192;H.DS=H.B['DS']=131072;H.B['cosp'].cache_clear()
    r40_tail.install(H);r41_probe_catalog.install(H)
    H.setup('.526',5,4*i+j,1600)
    H.FAST_SEARCH=False;H.DO_THIRD=True
    return H
def replay(coarse,rec):
    from r43_verify import terminal
    req(rec[0]=='f' and len(rec)==3 and len(rec[2])==4,'fine record')
    req(coarse.T==4096 and coarse.R==Q(263,250),'coarse configuration')
    i=(coarse.A0-1)*400
    req(i.denominator==1 and 0<=i<20 and coarse.A1==coarse.A0+Q(1,400),'coarse stratum')
    i=int(i);l,u,dl,du=rec[1]
    req(0<=l<u<=927 and 0<=dl<du<=coarse.D,'coarse rectangle')
    for j,rows in enumerate(rec[2]):
        H=solver(i,j)
        req(H.A0==coarse.A0+Q(j,1600) and H.A1==coarse.A0+Q(j+1,1600),'fine radial partition')
        if dl>H.D or 2*l>1853:
            req(rows==[],'empty fine intersection');continue
        b=[2*l,min(1853,2*u),dl,min(du,H.D)]
        # A single full rectangle may have zero area after clipping. It
        # must still be replayed, never removed merely by area.
        req(isinstance(rows,list) and len(rows)==1 and rows[0][1]==b,'fine root')
        req(rows[0][0] in ('i','p','w','v','c','z','m','a','d'),'fine terminal')
        if not terminal(H,rows[0]):return False
    return True
def proposals(H,i):
    data={
      1:([28,29,45630,45649],[
          ('10269/250000','218141/1000000','10269/250000','-261859/1000000'),
          ('10269/250000','218141/1000000','10269/250000','-261859/1000000'),
          ('10269/250000','208141/1000000','10269/250000','-251859/1000000'),
          ('10269/250000','208141/1000000','10269/250000','-251859/1000000')]),
      4:([28,29,40713,40759],[('18331/500000','218141/1000000','18331/500000','-261859/1000000')]*4),
      3:([28,29,42070,42088],[('37871/1000000','218141/1000000','37871/1000000','-261859/1000000')]*4),
      5:([42,43,36332,36349],[('16353/500000','207403/1000000','16353/500000','-272597/1000000')]*4),
      6:([42,43,35259,35290],[('31747/1000000','207403/1000000','31747/1000000','-272597/1000000')]*4)}
    if i not in data:return []
    b,pp=data[i];l,u,dl,du=b;rows=[]
    for j,p in enumerate(pp):
        a=1+Q(4*i+j,1600);x=(H.R-a)*H.RS/(1-H.KAP);D=-(-x.numerator//x.denominator)
        rows.append([] if dl>D else [['z',[2*l,min(1853,2*u),dl,min(D,du)],*p]])
    return [['f',b,rows]]
if __name__=='__main__':
    import argparse,json
    from r43_verify import load_solver
    p=argparse.ArgumentParser();p.add_argument('--slab',type=int,choices=(1,3,4,5,6),required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    H=load_solver('r46',a.slab);rows=proposals(H,a.slab);ok=all(replay(H,r) for r in rows)
    d={'target':'263/500','slab':a.slab,'records':rows,'complete':ok}
    a.output.write_text(json.dumps(d,indent=2));print('R53 FINE REPLAY',d,flush=True)
    req(ok,'fine replay failed')
