#!/usr/bin/env python3
"""R49: exact structural consolidation of existing .526 proof trees.

Numerical terminals from partial sources are proposals, not new proof claims.
Full source/replay pairs are recorded separately. No angular or radial
region can disappear when an incomplete tree is reconstructed.
"""
from pathlib import Path
from fractions import Fraction as Q
import argparse,hashlib,json
TARGET=Q(263,500);R=2*TARGET
def req(c,m):
    if not c:raise ValueError(m)
def extent(i):
    d=(R-1-Q(i,400))*10**6/(1-Q(231,10000))
    return -(-d.numerator//d.denominator)
def area(b):return (b[1]-b[0])*(b[3]-b[2])
def children(b,j,m):
    req(j in (0,2) and b[j]<m<b[j+1],'invalid split')
    l=list(b);u=list(b);l[j+1]=m;u[j]=m
    return tuple(l),tuple(u)
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def scan(path):
    d=json.loads(path.read_text());i=d['slab'];D=extent(i)
    req(0<=i<21 and Q(d['target'])==TARGET and Q(d['R'])==R,'target')
    req(list(map(Q,d['nearest_interval']))==[1+Q(i,400),min(R,1+Q(i+1,400))],'stratum')
    req(d['grid']==4096 and d['step_denom']==400 and d['channels']==5,'configuration')
    n,j=d['h_parts'],d['h_part'];root=(927*j//n,927*(j+1)//n,0,D)
    req(1<=n<=927 and 0<=j<n and d['root']==list(root),'root')
    method=d.get('method','R36')
    req(method in ('R36','R41','R46') and d['hessian'] is (method=='R36'),'method')
    todo=[root];opens=[];leaves=[];splits=[]
    for rec in d['tree']:
        req(bool(todo),'tree overrun');b=todo.pop();req(rec[1]==list(b),'tree order')
        tag=rec[0]
        if tag=='s':
            l,u=children(b,*rec[2:]);todo.extend([u,l]);splits.append(rec)
        elif tag=='o':opens.append(b)
        else:
            req(tag in ('i','p','w','v','c','z','m','q'),'leaf')
            if method=='R36':
                req(tag in ('i','p','w','v','c'),'old leaf')
                rec=['q',list(b),rec]
            if tag=='q':req(method=='R46' and rec[2][1]==list(b),'mixed identity')
            leaves.append(rec)
    req([list(b) for b in todo]==d['pending'] and [list(b) for b in opens]==d['open'],'frontier identity')
    req(sum(area(x[1]) for x in leaves)+sum(area(b) for b in todo+opens)==area(root),'area')
    req(d['complete'] is (not todo and not opens),'complete flag')
    replay=path.with_name(path.name.replace('-cover.json','-replay.json'))
    full=False
    if d['complete'] and n==1 and replay.exists():
        v=json.loads(replay.read_text())
        full=v['complete'] is True and not v['open'] and not v['pending'] and all(d[k]==v[k] for k in d if k not in ('inner_evaluations','minimum_relative_margin'))
    return {'path':str(path),'sha256':digest(path),'slab':i,'method':method,'root':list(root),'leaves':leaves,'splits':splits,'remaining':[list(b) for b in opens+todo],'full_pair':full,'nodes':len(d['tree'])}
def main():
    p=argparse.ArgumentParser();p.add_argument('--sources',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    all_sources=[];errors=[]
    for f in sorted(a.sources.rglob('*-cover.json')):
        try:all_sources.append(scan(f))
        except (ValueError,KeyError,IndexError,TypeError) as e:errors.append({'path':str(f),'error':str(e)})
    rows=[]
    for i in range(21):
        ss=[s for s in all_sources if s['slab']==i]
        full=[s for s in ss if s['full_pair']]
        base=next((s for s in ss if s['method']=='R36' and Path(s['path']).name=='r36-cover.json' and s['root']==[0,927,0,extent(i)]),None)
        req(base is not None,'missing R36 source '+str(i))
        rows.append({'slab':i,'complete':bool(full),'full_sources':[s['path'] for s in full],
                     'base':base['path'],'base_hash':base['sha256'],
                     'stored_leaves':len(base['leaves']),'remaining':[] if full else base['remaining'],
                     'uncovered_area':0 if full else sum(map(area,base['remaining'])),
                     'alternative_sources':[s['path'] for s in ss if s is not base]})
    out={'target':str(TARGET),'complete':all(x['complete'] for x in rows),'slabs':rows,'errors':errors}
    a.output.parent.mkdir(exist_ok=True,parents=True);a.output.write_text(json.dumps(out,indent=2))
    print('R49 STRUCTURE',sum(x['complete'] for x in rows),'/21',
          'remaining roots',sum(len(x['remaining']) for x in rows),'source errors',errors,flush=True)
if __name__=='__main__':main()
