#!/usr/bin/env python3
"""Merge two complete, separately replayed R46 angular shards."""
from pathlib import Path
from fractions import Fraction as Q
import argparse,json,hashlib
from r43_verify import structure,extent,interval,req

def merge(folder,slab,out):
    parts=[];D=extent(interval(slab)[0])
    for j in (0,1):
        p=folder/f'r46-{slab}-{j}'
        c=p/'r46-cover.json';v=p/'r46-replay.json'
        if not c.exists() or not v.exists():return False
        d=json.loads(c.read_text());e=json.loads(v.read_text())
        if not d['complete'] or not e['complete']:return False
        req(d==e,'shard replay mismatch')
        req(d['method']=='R46' and d['slab']==slab and Q(d['target'])==Q(263,500) and Q(d['R'])==Q(263,250),'identity')
        req(d['grid']==4096 and d['hessian'] is False and d['channels']==5 and d['step_denom']==400 and d['h_parts']==2 and d['h_part']==j,'configuration')
        req(tuple(map(Q,d['nearest_interval']))==interval(slab),'interval')
        req(d['root']==[927*j//2,927*(j+1)//2,0,D],'shard root')
        req(not d['open'] and not d['pending'],'open shard')
        structure(d['root'],d['tree'])
        parts.append(d)
    a,b=parts;req(a['energy_bounds']==b['energy_bounds'],'energy identity')
    d=dict(a);root=[0,927,0,D]
    d.update(root=root,h_parts=1,h_part=0,tree=[['s',root,0,463]]+a['tree']+b['tree'],
             outer_nodes=1+a['outer_nodes']+b['outer_nodes'],
             inner_evaluations=a['inner_evaluations']+b['inner_evaluations'])
    stats={}
    for p in parts:
        for k,n in p['terminal_types'].items():stats[k]=stats.get(k,0)+n
    d['terminal_types']=stats
    margins=[Q(p['minimum_relative_margin']) for p in parts if p['minimum_relative_margin']!='None']
    d['minimum_relative_margin']=str(min(margins)) if margins else 'None'
    req(d['outer_nodes']==len(d['tree']),'merged nodes')
    structure(root,d['tree'])
    dest=out/f'r46-slab-{slab}';dest.mkdir(parents=True,exist_ok=True)
    for name in ('cover','replay'):(dest/f'r46-{name}.json').write_text(json.dumps(d,separators=(',',':')))
    return True
def main():
    p=argparse.ArgumentParser();p.add_argument('--parts',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    a.output.mkdir(parents=True,exist_ok=True);rows=[]
    for i in (3,5,6,7,8,10,11,12):
        ok=merge(a.parts,i,a.output);rows.append({'slab':i,'complete':ok})
    (a.output/'r46-summary.json').write_text(json.dumps(rows,indent=2))
    print('R46 MERGED',rows,flush=True)
if __name__=='__main__':main()
