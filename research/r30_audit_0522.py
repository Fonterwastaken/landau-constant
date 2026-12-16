#!/usr/bin/env python3
"""R30: scalar interval-table cross-check and structural/replay audit of R28 .522."""
import argparse,hashlib,json
from pathlib import Path
from fractions import Fraction as Q
import numpy as np
import r28_hybrid as H
import r27_hybrid as G

def require(c,m):
    if not c:raise ValueError(m)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--slab',type=int,required=True)
    p.add_argument('--cover',type=Path,required=True)
    p.add_argument('--replay',type=Path,required=True)
    p.add_argument('--manifest',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    a=p.parse_args()
    require(0<=a.slab<9,'slab')
    manifest=json.loads(a.manifest.read_text())
    row=manifest['.522']['slabs'][a.slab]
    require(manifest['.522']['complete'] and row['slab']==a.slab and row['complete'],'original global gate')
    require(sha(a.cover)==row['cover_sha256'] and sha(a.replay)==row['replay_sha256'],'pinned hash')
    d=json.loads(a.cover.read_text());e=json.loads(a.replay.read_text())
    require(all(d[k]==e[k] for k in d if k!='inner_evaluations'),'replay metadata')
    require(d['complete'] is True and not d['open'] and not d['pending'],'open leaves')
    require(Q(d['target'])==Q(261,500) and d['slab']==a.slab and d['step_denom']==200,'target')
    H.setup('.522',5,a.slab,200)
    require(list(map(Q,d['nearest_interval']))==[H.A0,H.A1],'radius interval')
    require(d['root']==[0,927,0,H.D] and d['h_parts']==1 and d['h_part']==0,'root')
    require(d['energy_bounds']==[[str(c[0]),c[1],[str(v) for v in c[3]]] for c in H.CHANNELS],'energy identity')
    scalar=[];checked=0;worst_gap=0
    for r,M,K,lim,fast in H.CHANNELS:
        # Independent slower interval arithmetic, with 10^18 scale
        # and a different logarithm range reduction from the fast table.
        _,bounds,cap=H.caps(r,M)
        require(lim==bounds,'cap identity')
        vals=[]
        for i in range(H.DS+1):
            if i==H.DS:vals.append(0);continue
            base,penalty=H.radial_terms(max(Q(i,H.DS),(H.A0-r)**2))
            v=base-K*penalty
            vals.append(max(0,min(H.lower(v,H.BS),int(cap*H.BS))))
        exact=np.array(vals,dtype=np.int64)
        require(bool(np.all(fast<=exact)),'fast table exceeds independently enclosed scalar table')
        checked+=len(exact);worst_gap=max(worst_gap,int((exact-fast).max()))
        scalar.append((r,M,K,lim,exact))
    # Reconstruct the binary tree and use the earlier R27 geometry
    # search with scalar tables. A different successful proof of the
    # same leaf is acceptable; never trust a stored acceptance margin.
    for key in ('R','D','A0','A1','IX','CL','FOUR','WEIGHTS'):
        setattr(G,key,getattr(H,key))
    G.CHANNELS=scalar
    G.angle_min.cache_clear();G.thresholds.cache_clear()
    stack=[tuple(d['root'])];leaves=nodes=0;worst=None
    for rec in d['tree']:
        require(bool(stack),'overlong tree')
        box=stack.pop();nodes+=1
        require(rec[1]==list(box),'tree order')
        kind=rec[0]
        if kind=='s':
            l,u=G.children(box,rec[2],rec[3]);stack.extend([u,l]);continue
        margin=None
        if kind=='i':require(G.infeasible(box),'infeasible leaf')
        elif kind=='p':
            margin=G.maxscore(G.pair(box));require(margin>0,'pair leaf')
        elif kind=='w':
            ok,_,_,margin=G.check_probe(box,rec[2],joint_budget=20000)
            require(ok,'R27 independent joint leaf')
        elif kind=='v':
            ok,_,margin=H.single_replay(box,rec[2],rec[3])
            require(ok,'single leaf')
        else:raise ValueError('unsupported terminal '+str(kind))
        if margin is not None:
            require(margin>0,'margin')
            worst=margin if worst is None else min(worst,margin)
        leaves+=1
    require(not stack and nodes==2*leaves-1 and nodes==d['outer_nodes'],'complete binary cover')
    require(worst is not None and worst>0,'positive margin')
    out={'slab':a.slab,'target':'261/500','complete':True,'nodes':nodes,'leaves':leaves,
         'scalar_table_entries':checked,'maximum_table_gap_ticks':worst_gap,
         'minimum_relative_margin':str(worst),'cover_sha256':sha(a.cover),'replay_sha256':sha(a.replay)}
    a.output.write_text(json.dumps(out,indent=2))
    print('R30 SCALAR AUDIT PASS',out,flush=True)
if __name__=='__main__':main()
