#!/usr/bin/env python3
"""R40 exact asymmetric probe pair test. Floating proposals never accept."""
from fractions import Fraction as Q
import argparse,json
from pathlib import Path
import r38_solver as H
import r40_tail
import r38_disks

def install():
    orig=H.radius_bound
    def radius(box,side,probe,l,u):
        # A pair of constant rational centers, one for each witness.
        if isinstance(probe,tuple) and len(probe)==2 and isinstance(probe[0],tuple):
            probe=probe[0] if side==1 else probe[1]
        return orig(box,side,probe,l,u)
    H.radius_bound=radius

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--cover',required=True,type=Path)
    p.add_argument('--output',required=True,type=Path)
    p.add_argument('--target',default='.526')
    p.add_argument('--variant',choices=['base','tail','full'],default='full')
    p.add_argument('--fine',action='store_true')
    a=p.parse_args()
    prior=json.loads(a.cover.read_text())
    H.req(Q(prior['target'])==Q(21,40) and prior['slab'] in (0,2),'source')
    if a.fine:
        H.T=H.B['T']=8192;H.DS=H.B['DS']=131072;H.B['cosp'].cache_clear()
    if a.variant in ('tail','full'):r40_tail.install(H)
    if a.variant=='full':r38_disks.install(H)
    install()
    H.setup(a.target,5,prior['slab'],400)
    H.FAST_SEARCH=False;H.DO_THIRD=False
    roots=[tuple(b) for b in prior['open']]
    H.req(len(roots)==(10 if prior['slab']==0 else 16),'roots')
    if a.fine:roots=[(2*l,2*u,dl,du) for l,u,dl,du in roots]
    def center(x,y):return Q(x,1000),Q(y,1000)
    # Candidates from a coarse numerical minimax search, rationalized.
    bank=[(center(25,200),center(35,200)),(center(25,195),center(35,205)),
          (center(25,205),center(35,195)),(center(20,200),center(40,200)),
          (center(20,195),center(40,205)),(center(30,195),center(40,205))]
    rows=[];out={'target':str(Q(a.target)),'slab':prior['slab'],'variant':a.variant,'fine':a.fine,'rows':rows}
    # Neighboring micrometer-width boxes may be handled by ONE larger
    # rectangle if it closes; prove containment before using that result.
    groups={}
    for b in roots:groups.setdefault(b[:2],[]).append(b)
    for (l,u),bs in groups.items():
        merged=(l,u,min(b[2] for b in bs),max(b[3] for b in bs))
        def attempt(box):
            n=0
            for pp in bank:
                ok,kind,c,m=H.check_probe(box,pp,joint_budget=5000);n+=c
                if ok:
                    # Fresh full replay, not an accepted numerical score.
                    ok2,kind2,c2,m2=H.check_probe(box,pp,joint_budget=5000)
                    H.req(ok2,'asymmetric replay')
                    return {'box':list(box),'complete':True,'probes':[[str(x),str(y)] for x,y in pp],
                            'kind':kind2,'evaluations':n,'replay_evaluations':c2,'margin':str(m2)}
            return {'box':list(box),'complete':False,'evaluations':n}
        row=attempt(merged)
        row['covered_roots']=[list(b) for b in bs] if row['complete'] else []
        rows.append(row);print('R40 ASYMMETRIC',row,flush=True)
        a.output.write_text(json.dumps(out,separators=(',',':')))
        if not row['complete']:
            for b in bs:
                rr=attempt(b);rr['covered_roots']=[list(b)] if rr['complete'] else []
                rows.append(rr);print('R40 ASYMMETRIC',rr,flush=True)
                a.output.write_text(json.dumps(out,separators=(',',':')))
    closed={tuple(b) for x in rows if x['complete'] for b in x['covered_roots']}
    out.update(roots=len(roots),closed=len(closed),complete=closed==set(roots),evaluations=sum(x['evaluations'] for x in rows))
    a.output.write_text(json.dumps(out,separators=(',',':')))
    print('R40 LOCAL TOTAL',{k:v for k,v in out.items() if k!='rows'},flush=True)

if __name__=='__main__':main()
