#!/usr/bin/env python3
"""Independent structural gate for the compositional R39 certificate."""
from pathlib import Path
from fractions import Fraction as Q
import argparse,hashlib,json,shutil
from r51_union import check_cover

def req(c,m):
    if not c:raise ValueError(m)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def extent(A):
    d=(Q(263,250)-A)/(1-Q(231,10000))*10**6
    return -(-d.numerator//d.denominator)
def children(b,j,m):
    req(j in (0,2) and b[j]<m<b[j+1],'split')
    a=list(b);c=list(b);a[j+1]=m;c[j]=m
    return a,c
def tree_frontier(root,tree,accepted=None):
    stack=[root];unresolved=[];leaves=0
    for i,rec in enumerate(tree):
        req(bool(stack),'tree overrun');b=stack.pop();req(rec[1]==b,'tree order')
        if rec[0]=='s':
            l,u=children(b,rec[2],rec[3]);stack.extend([u,l]);continue
        leaves+=1
        req(rec[0] in ('i','p','w','v','c','z','m','q','o'),'terminal')
        if accepted is None:
            req(rec[0]!='o','open terminal in complete tree')
        elif i in accepted:req(rec[0]!='o','accepted open terminal')
        else:unresolved.append(b)
    if accepted is None:
        req(not stack and len(tree)==2*leaves-1,'complete tree')
    else:unresolved.extend(stack)
    return unresolved
def complete_pair(dpath,vpath,i):
    if not dpath.exists() or not vpath.exists():return False
    d,v=read(dpath),read(vpath)
    if not d['complete'] or not v['complete']:return False
    req(Q(d['target'])==Q(263,500) and d['slab']==i,'direct identity')
    req(list(map(Q,d['nearest_interval']))==[1+Q(i,400),min(Q(263,250),1+Q(i+1,400))],'direct radial range')
    req(d['root']==[0,927,0,extent(1+Q(i,400))],'direct root')
    req(not d['open'] and not d['pending'] and not v['open'] and not v['pending'],'direct frontier')
    req(all(d[k]==v[k] for k in d if k not in ('inner_evaluations','minimum_relative_margin')),'direct replay')
    req(d['grid']==4096 and d['hessian'] is (d.get('method') not in ('R41','R46')) and d['step_denom']==400 and d['h_parts']==1 and d['h_part']==0,'direct configuration')
    req((d.get('method')=='R46' and v['minimum_relative_margin']=='None') or Q(v['minimum_relative_margin'])>0,'direct margin')
    tree_frontier(d['root'],d['tree'])
    return True
def main():
    p=argparse.ArgumentParser()
    for name in ('current','prior','r41','frontiers','repairs','output'):
        p.add_argument('--'+name,type=Path,required=True)
    p.add_argument('--r44',type=Path,default=Path('r44'))
    p.add_argument('--r46',type=Path,default=Path('r46'))
    p.add_argument('--r51',type=Path,default=Path('r51'))
    a=p.parse_args();a.output.mkdir(exist_ok=True,parents=True);rows=[]
    for i in range(21):
        row={'slab':i,'complete':False}
        try:
            direct=a.current/f'r36-slab-{i}'
            pre='r36'
            alt=a.prior/f'r37-slab-{i}'
            if not complete_pair(direct/'r36-cover.json',direct/'r36-replay.json',i) and complete_pair(alt/'r37-cover.json',alt/'r37-replay.json',i):
                direct=alt;pre='r37'
            alt41=a.r41/f'r41-slab-{i}'
            if not complete_pair(direct/f'{pre}-cover.json',direct/f'{pre}-replay.json',i) and complete_pair(alt41/'r41-cover.json',alt41/'r41-replay.json',i):
                direct=alt41;pre='r41'
            alt44=a.r44/f'r44-slab-{i}'
            if not complete_pair(direct/f'{pre}-cover.json',direct/f'{pre}-replay.json',i) and complete_pair(alt44/'r44-cover.json',alt44/'r44-replay.json',i):
                direct=alt44;pre='r44'
            alt46=a.r46/f'r46-slab-{i}'
            if not complete_pair(direct/f'{pre}-cover.json',direct/f'{pre}-replay.json',i) and complete_pair(alt46/'r46-cover.json',alt46/'r46-replay.json',i):
                direct=alt46;pre='r46'
            dpath=direct/f'{pre}-cover.json';vpath=direct/f'{pre}-replay.json'
            if complete_pair(dpath,vpath,i):
                dest=a.output/f'slab-{i}';dest.mkdir(exist_ok=True)
                shutil.copy2(dpath,dest/'cover.json');shutil.copy2(vpath,dest/'replay.json')
                row.update(complete=True,method='r41' if pre=='r44' else pre,source_workflow=pre,cover_sha256=sha(dpath),replay_sha256=sha(vpath))
            elif (a.r51/f'r51-slab-{i}'/'r51-replay.json').exists():
                p=a.r51/f'r51-slab-{i}'
                dpath=p/'r51-cover.json';vpath=p/'r51-replay.json'
                d,v=read(dpath),read(vpath)
                req(d==v and d['method']=='R51' and d['complete'] is True and not d['remaining'],'union identity')
                req(Q(d['target'])==Q(263,500) and Q(d['R'])==Q(263,250) and d['slab']==i,'union target')
                req(d['grid']==4096 and d['channels']==5 and d['root']==[0,927,0,extent(1+Q(i,400))],'union root')
                req(list(map(Q,d['nearest_interval']))==[1+Q(i,400),min(Q(263,250),1+Q(i+1,400))],'union radial range')
                req(check_cover(d['root'],[r[1] for r in d['records']]),'union coverage')
                dest=a.output/f'slab-{i}';dest.mkdir(exist_ok=True)
                shutil.copy2(dpath,dest/'cover.json');shutil.copy2(vpath,dest/'replay.json')
                row.update(complete=True,method='r51',cover_sha256=sha(dpath),replay_sha256=sha(vpath))
            else:
                front=a.frontiers/f'frontier-{i}';fpath=front/'frontier.json';spath=front/'source.json'
                req(fpath.exists() and spath.exists(),'missing coarse frontier')
                f,d=read(fpath),read(spath)
                req(f['slab']==i and f['coarse_replay_complete'] is True and Q(f['target'])==Q(263,500),'coarse identity')
                root=[0,927,0,extent(1+Q(i,400))]
                req(f['root']==d['root']==root and f['source_sha256']==sha(spath),'coarse source identity')
                req(Q(d['target'])==Q(263,500) and d['slab']==i,'source target')
                req(list(map(Q,d['nearest_interval']))==[1+Q(i,400),min(Q(263,250),1+Q(i+1,400))],'source stratum')
                accepted=set(f['accepted_indices'])
                req(len(accepted)==len(f['accepted_indices']) and all(0<=j<len(d['tree']) and d['tree'][j][0] not in ('s','o') for j in accepted),'accepted indices')
                req(tree_frontier(root,d['tree'],accepted)==f['unresolved'],'unresolved coverage')
                fine=[]
                for j in range(4):
                    fp=a.repairs/f'fine-{i}-{j}'/'r39-fine.json'
                    req(fp.exists(),'missing fine repair')
                    g=read(fp);lo=1+Q(4*i+j,1600);hi=min(Q(263,250),lo+Q(1,1600));D=extent(lo)
                    req(g['complete'] is True and g['slab']==i and g['sub']==j and Q(g['target'])==Q(263,500),'fine status')
                    req(list(map(Q,g['nearest_interval']))==[lo,hi],'fine radial interval')
                    req(g['method'] in ('R38','R41','R42') and g['angular_grid']==8192 and g['distance_grid']==131072 and g['radial_extent']==D,'fine grid')
                    req(g['source_sha256']==sha(spath) and g['frontier_sha256']==sha(fpath),'fine source hash')
                    expected=[]
                    for k,(l,u,dl,du) in enumerate(f['unresolved']):
                        if dl>D or 2*l>1853:continue
                        expected.append([k,[2*l,min(1853,2*u),dl,min(D,du)]])
                    req(g['expected_roots']==expected,'fine root coverage')
                    req([[z['index'],z['root']] for z in g['rows']]==expected,'fine row coverage')
                    for z in g['rows']:
                        req(z['complete'] is True and not z['open'] and not z['pending'],'fine open')
                        tree_frontier(z['root'],z['tree'])
                    fine.append(fp)
                dest=a.output/f'slab-{i}';dest.mkdir(exist_ok=True)
                shutil.copy2(spath,dest/'source.json');shutil.copy2(fpath,dest/'frontier.json')
                for j,fp in enumerate(fine):shutil.copy2(fp,dest/f'fine-{j}.json')
                row.update(complete=True,method='composite',source_sha256=sha(spath),frontier_sha256=sha(fpath),
                           fine_sha256=[sha(x) for x in fine],unresolved=len(f['unresolved']))
        except (ValueError,KeyError,IndexError,FileNotFoundError) as e:
            row['error']=str(e)
        rows.append(row)
    out={'target':'263/500','complete':all(x['complete'] for x in rows),
         'scope':'author-side computational certificate; R36 directional, R38 common-disk, R40 tail and R41/R42 asymmetric-probe lemmas, no full Lean transfer','slabs':rows}
    (a.output/'GLOBAL.json').write_text(json.dumps(out,indent=2))
    print('R39 GLOBAL',out,flush=True)
if __name__=='__main__':main()
