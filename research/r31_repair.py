#!/usr/bin/env python3
"""R31 local repair: refine only the genuine minimum-size open R28 leaves.
Every accepted leaf is rechecked with exact geometry; no global claim.
"""
from fractions import Fraction as Q
import argparse,json,time
from pathlib import Path
import r30_center as H

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--cover',type=Path,required=True)
    p.add_argument('--sub',type=int,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--fourth',action='store_true')
    p.add_argument('--fifth',action='store_true')
    p.add_argument('--cached-center',action='store_true')
    p.add_argument('--coarse',action='store_true')
    a=p.parse_args()
    if a.cached_center:
        import r35_probe_cache
        r35_probe_cache.install()
    prior=json.loads(a.cover.read_text())
    H.req(Q(prior['target'])==Q(21,40) and prior['step_denom']==400 and prior['h_parts']==1,'source')
    H.req(prior['slab'] in (0,2) and 0<=a.sub<4,'stratum')
    H.req(not prior['complete'] and bool(prior['open']),'no open leaves')
    # The same outward formulas, now with twice the angular and distance resolution.
    oldT=H.T
    H.req(oldT==4096 and H.DS==65536,'old grids')
    H.req(not (a.fourth and a.fifth),'choose one harmonic extension')
    if a.fifth:
        import r34_fifth
        r34_fifth.install()
    elif a.fourth:
        import r32_fourth
        r32_fourth.install()
    if a.coarse:
        H.req(a.sub==0,'coarse stratum')
        mult=1
        H.setup('.525',5,prior['slab'],400)
    else:
        mult=2
        H.T=H.B['T']=8192
        H.DS=H.B['DS']=131072
        H.B['cosp'].cache_clear()
        H.setup('.525',5,4*prior['slab']+a.sub,1600)
    hh=H.ceil(Q(((H.PI/2-H.SEP/2)/H.TAU*H.T).h,H.S))
    roots=[]
    for l,u,dl,du in prior['open']:
        if dl>H.D or mult*l>hh:continue
        roots.append((mult*l,min(hh,mult*u),dl,min(H.D,du)))
    rows=[];start=time.time()
    for box in roots:
        stack=[box];tree=[];n=0;worst=None;openb=[]
        while stack and len(tree)<3000 and n<150000:
            b=stack.pop();z=None;rec=None
            if H.infeasible(b):rec=['i',list(b)]
            else:
                z=H.maxscore(H.pair(b))
                if z>0:rec=['p',list(b),str(z)]
                else:
                    z=None
                    for i,s in [(12,1),(13,1),(14,1),(15,1),(16,1),(17,1),(20,1),(21,1),(22,1),(13,-1),(15,-1)]:
                        ok,c,m=H.single_replay(b,i,s,budget=1500);n+=c
                        if ok:rec=['v',list(b),i,s,str(m)];z=m;break
                    if rec is None:
                        center,c,m=H.adaptive_center(b);n+=c
                        if center is not None:
                            rec=['c',list(b),str(center[0]),str(center[1]),str(m)];z=m
                    if rec is None:
                        for i in [0,1,2,12,13,14,15]:
                            ok,kind,c,m=H.check_probe(b,i,joint_budget=5000);n+=c
                            if ok:rec=['w',list(b),i,kind,str(m)];z=m;break
            if rec is None:
                sp=H.split(b)
                if sp is None:rec=['o',list(b)];openb.append(list(b))
                else:
                    j,m,l,u=sp;rec=['s',list(b),j,m];stack.extend([u,l])
            if z is not None and z>0:worst=z if worst is None else min(worst,z)
            tree.append(rec)
        complete=not stack and not openb
        # Independently reconstruct the chosen proof tree, never trusting margins.
        if complete:
            todo=[box]
            for rec in tree:
                H.req(bool(todo),'tree overrun')
                b=todo.pop();H.req(rec[1]==list(b),'tree identity')
                if rec[0]=='s':
                    l,u=H.children(b,rec[2],rec[3]);todo.extend([u,l]);continue
                if rec[0]=='i':H.req(H.infeasible(b),'infeasible replay')
                elif rec[0]=='p':H.req(H.maxscore(H.pair(b))>0,'pair replay')
                elif rec[0]=='v':H.req(H.single_replay(b,rec[2],rec[3])[0],'single replay')
                elif rec[0]=='c':H.req(H.single_replay(b,(Q(rec[2]),Q(rec[3])),1)[0],'center replay')
                elif rec[0]=='w':H.req(H.check_probe(b,rec[2],joint_budget=5000)[0],'joint replay')
                else:raise ValueError('open leaf in completed tree')
            H.req(not todo,'short tree')
        row={'root':list(box),'complete':complete,'nodes':len(tree),'evaluations':n,
             'open':openb,'pending':[list(b) for b in stack],'minimum_relative_margin':str(worst),'tree':tree}
        rows.append(row)
        print('R31 LOCAL', {k:v for k,v in row.items() if k!='tree'},flush=True)
        a.output.write_text(json.dumps({'target':'21/40','source_slab':prior['slab'],
             'sub':a.sub,'nearest_interval':[str(H.A0),str(H.A1)],
             'angular_grid':H.T,'distance_grid':H.DS,'fourth_harmonic':a.fourth or a.fifth,'fifth_harmonic':a.fifth,'cached_center':a.cached_center,'roots':len(roots),
             'complete':len(rows)==len(roots) and all(x['complete'] for x in rows),
             'scope':'previously open leaves only; NOT a global proof','rows':rows},separators=(',',':')))
        if time.time()-start>1200:break
    if not roots:
        a.output.write_text(json.dumps({'target':'21/40','source_slab':prior['slab'],'sub':a.sub,
            'nearest_interval':[str(H.A0),str(H.A1)],'roots':0,'complete':True,
            'scope':'no feasible previously open roots in this subslab','rows':[]}))
if __name__=='__main__':main()
