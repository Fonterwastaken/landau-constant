#!/usr/bin/env python3
"""Independent closed-rectangle coverage audit of the .526 package.
Checks manifest hashes, radial ranges, tree syntax and all elementary
open cells using a coordinate-compressed integer difference array.
This audit is separate from the numerical terminal replay in r43_verify.
"""
from pathlib import Path
from fractions import Fraction as Q
import argparse,hashlib,json,collections
import numpy as np
from r43_verify import structure,extent,interval,req
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def audit(p):
    m=json.loads((p/'GLOBAL.json').read_text())
    req(Q(m['target'])==Q(263,500) and m['complete'] is True,'global target')
    req([r['slab'] for r in m['slabs']]==list(range(21)),'slab list')
    rows=[]
    for i,r in enumerate(m['slabs']):
        req(r['complete'] is True and r['method'] in ('r51','r36','r41','r46'),'complete method')
        c=p/f'slab-{i}'/'cover.json';v=c.with_name('replay.json')
        req(sha(c)==r['cover_sha256'] and sha(v)==r['replay_sha256'],'hash')
        d=json.loads(c.read_bytes());e=json.loads(v.read_bytes());root=[0,927,0,extent(interval(i)[0])]
        req(Q(d['target'])==Q(263,500) and Q(d['R'])==Q(263,250),'cover target')
        req(d['root']==root and d['complete'] is True and d['slab']==i,'root')
        req(tuple(map(Q,d['nearest_interval']))==interval(i) and d['grid']==4096 and d['channels']==5,'stratum')
        if r['method']=='r51':
            req(not d['remaining'] and d==e,'union replay identity')
            rec=d['records']
        else:
            structure(root,d['tree']);req(not d['open'] and not d['pending'],'open or pending')
            req(d['tree']==e['tree'] and e['complete'] is True and not e['open'] and not e['pending'],'tree replay identity')
            rec=[a for a in d['tree'] if a[0]!='s']
        xs=sorted({root[0],root[1]}|{x for a in rec for x in a[1][:2]})
        ys=sorted({root[2],root[3]}|{x for a in rec for x in a[1][2:]})
        X={x:j for j,x in enumerate(xs)};Y={y:j for j,y in enumerate(ys)}
        req(0<len(rec)<2**31,'difference array range')
        a=np.zeros((len(xs),len(ys)),dtype=np.int64)
        for t,b,*_ in rec:
            req(len(b)==4 and all(type(x) is int for x in b),'integer rectangle')
            l,u,d,h=b;req(root[0]<=l<u<=root[1] and root[2]<=d<h<=root[3],'bounds')
            l,u,d,h=X[l],X[u],Y[d],Y[h]
            a[l,d]+=1;a[u,d]-=1;a[l,h]-=1;a[u,h]+=1
        a=a.cumsum(0).cumsum(1)[:-1,:-1]
        req(a.min()>=1,'uncovered elementary cell')
        rows.append(dict(slab=i,method=r['method'],records=len(rec),cells=int(a.size),min_cover=int(a.min()),max_cover=int(a.max()),tags=dict(collections.Counter(z[0] for z in rec))))
    return dict(target='263/500',scope='independent structural/hash audit; not a numerical replay',manifest_sha256=sha(p/'GLOBAL.json'),slabs=rows,records=sum(r['records'] for r in rows),cells=sum(r['cells'] for r in rows))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--package',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    d=audit(a.package);a.output.write_text(json.dumps(d,indent=2));print('R81 STRUCTURAL AUDIT PASS',d['records'],d['cells'],flush=True)
