#!/usr/bin/env python3
"""R43 offline replay of the archived .526 proof, without trusting CI flags.

Each unit runs in a clean Python process because solver modules have mutable
configuration. The package's structural coverage, source hashes and every
accepted geometric/energy terminal are checked again. No search is needed.
"""
from pathlib import Path
from fractions import Fraction as Q
import argparse,hashlib,importlib,json,sys,subprocess
from concurrent.futures import ThreadPoolExecutor

R=Q(263,250);TARGET=Q(263,500)
def req(c,m):
    if not c:raise ValueError(m)
def read(p):return json.loads(p.read_text())
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def extent(a):
    d=(R-a)*10**6/(1-Q(231,10000));return -(-d.numerator//d.denominator)
def interval(i,denom=400):
    lo=1+Q(i,denom);return lo,min(R,lo+Q(1,denom))
def split(b,j,m):
    req(j in (0,2) and b[j]<m<b[j+1],'invalid split')
    l=list(b);u=list(b);l[j+1]=m;u[j]=m
    return l,u
def structure(root,tree,accepted=None):
    todo=[root];remaining=[];used=set()
    for i,rec in enumerate(tree):
        req(bool(todo),'tree overrun');b=todo.pop();req(rec[1]==b,'tree order')
        if rec[0]=='s':
            req(len(rec)==4,'split arity');l,u=split(b,*rec[2:]);todo.extend([u,l]);continue
        req(rec[0] in ('i','p','w','v','c','z','m','q','o'),'terminal')
        if accepted is None:req(rec[0]!='o','open terminal')
        elif i in accepted:req(rec[0]!='o','accepted open');used.add(i)
        else:remaining.append(b)
    if accepted is None:req(not todo,'incomplete tree')
    else:req(used==accepted,'invalid accepted index');remaining.extend(todo)
    return remaining
def load_solver(kind,slab,sub=None):
    if kind in ('r36','r37'):
        H=importlib.import_module('r36_geometry')
        import r36_hessian;r36_hessian.install(H)
    elif kind in ('r41','r46'):
        H=importlib.import_module('r41_solver')
        import r40_tail,r41_probe_catalog
        r40_tail.install(H);r41_probe_catalog.install(H)
        if kind=='r46':
            req(sub is None,'mixed coarse only')
            H._old=load_solver('r36',slab)
    elif kind in ('R38','R41','R42'):
        H=importlib.import_module('r38_solver')
        if kind in ('R41','R42'):
            import r40_tail,r41_probe_catalog
            r40_tail.install(H);r41_probe_catalog.install(H)
        if kind in ('R38','R41'):
            import r38_disks;r38_disks.install(H)
    else:raise ValueError('unknown method '+kind)
    if sub is None:H.setup('.526',5,slab,400)
    else:
        H.T=H.B['T']=8192;H.DS=H.B['DS']=131072;H.B['cosp'].cache_clear()
        H.setup('.526',5,4*slab+sub,1600)
    H.FAST_SEARCH=False;H.DO_THIRD=True
    return H
def terminal(H,rec):
    tag,b,*args=rec;b=tuple(b)
    if tag=='i':req(not args,'infeasible arity');return H.infeasible(b)
    if tag=='p':req(not args,'pair arity');return H.maxscore(H.pair(b))>0
    if tag=='w':
        req(len(args)==2 and type(args[0]) is int and 0<=args[0]<len(H.BANK),'probe index')
        return H.check_probe(b,args[0],joint_budget=5000)[0]
    if tag=='v':
        req(len(args)==2 and type(args[0]) is int and 0<=args[0]<len(H.BANK) and args[1] in (-1,1),'single probe')
        return H.single_replay(b,*args)[0]
    if tag=='c':
        req(len(args)==2,'center arity')
        return H.single_replay(b,tuple(map(Q,args)),1)[0]
    if tag=='z':
        import r41_probe_catalog
        return r41_probe_catalog.replay(H,b,rec)[0]
    if tag=='m':
        import r45_multi
        return r45_multi.replay(H,b,rec)[0]
    if tag=='q':
        req(len(args)==1 and args[0][1]==list(b) and args[0][0] in ('i','p','w','v','c'),'mixed terminal')
        return terminal(H._old,args[0])
    if tag=='a':
        import r58_conditional
        return r58_conditional.replay(H,b,rec)
    if tag=='d':
        import r62_direct
        return r62_direct.replay(H,b,rec)
    raise ValueError('nonterminal')
def coarse_identity(d,i,H,kind):
    req(Q(d['target'])==TARGET and Q(d['R'])==R and d['slab']==i,'coarse target')
    req(d['root']==[0,927,0,extent(interval(i)[0])],'coarse root')
    req(tuple(map(Q,d['nearest_interval']))==interval(i),'coarse interval')
    req(d['channels']==5 and d['grid']==4096 and d['step_denom']==400 and d['h_parts']==1 and d['h_part']==0,'coarse configuration')
    req(d['hessian'] is (kind not in ('r41','r46')),'coarse hessian mode')
    req(d['energy_bounds']==[[str(c[0]),c[1],[str(z) for z in c[3]]] for c in H.CHANNELS],'energy identity')
def unit(package,i,sub=None):
    m=read(package/'GLOBAL.json');row=m['slabs'][i];p=package/f'slab-{i}'
    req(row['slab']==i and row['complete'] is True,'manifest row')
    if row['method']=='r51':
        req(sub is None,'union unit')
        d=read(p/'cover.json')
        req(sha(p/'cover.json')==row['cover_sha256'] and sha(p/'replay.json')==row['replay_sha256'],'union hash')
        req(d==read(p/'replay.json'),'union replay identity')
        H=load_solver('r46',i)
        import r51_certify
        count=r51_certify.verify(d,i,H)
        print('R43 EXACT UNION REPLAY PASS',i,count,flush=True)
        return
    if row['method']!='composite':
        req(sub is None,'direct unit');d=read(p/'cover.json')
        req(sha(p/'cover.json')==row['cover_sha256'] and sha(p/'replay.json')==row['replay_sha256'],'direct hash')
        H=load_solver(row['method'],i);coarse_identity(d,i,H,row['method'])
        req(d['complete'] is True and not d['open'] and not d['pending'],'direct flags')
        structure(d['root'],d['tree'])
        records=[x for x in d['tree'] if x[0]!='s']
    else:
        fp=p/'frontier.json';sp=p/'source.json';f=read(fp);d=read(sp)
        req(sha(sp)==row['source_sha256']==f['source_sha256'] and sha(fp)==row['frontier_sha256'],'composite hashes')
        root=[0,927,0,extent(interval(i)[0])]
        req(Q(f['target'])==TARGET and f['slab']==i and f['root']==d['root']==root,'frontier identity')
        accepted=set(f['accepted_indices']);req(len(accepted)==len(f['accepted_indices']),'duplicate index')
        req(structure(root,d['tree'],accepted)==f['unresolved'],'frontier coverage')
        if sub is None:
            H=load_solver(f['kind'],i);coarse_identity(d,i,H,f['kind'])
            records=[d['tree'][j] for j in sorted(accepted)]
        else:
            gp=p/f'fine-{sub}.json';g=read(gp);req(sha(gp)==row['fine_sha256'][sub],'fine hash')
            H=load_solver(g['method'],i,sub)
            lo,hi=interval(4*i+sub,1600);D=extent(lo)
            req(Q(g['target'])==TARGET and g['slab']==i and g['sub']==sub and tuple(map(Q,g['nearest_interval']))==(lo,hi),'fine identity')
            req(g['angular_grid']==8192 and g['distance_grid']==131072 and g['radial_extent']==D,'fine grid')
            req(g['source_sha256']==sha(sp) and g['frontier_sha256']==sha(fp),'fine source')
            roots=[[j,[2*l,min(1853,2*u),dl,min(D,du)]] for j,(l,u,dl,du) in enumerate(f['unresolved']) if dl<=D and 2*l<=1853]
            req(g['complete'] is True and g['expected_roots']==roots and [[z['index'],z['root']] for z in g['rows']]==roots,'fine root coverage')
            records=[]
            for z in g['rows']:
                req(z['complete'] is True and not z['open'] and not z['pending'],'fine flags')
                structure(z['root'],z['tree'])
                records.extend(x for x in z['tree'] if x[0]!='s')
    for j,rec in enumerate(records):
        req(terminal(H,rec),f'failed leaf {i}/{sub}/{j}: {rec}')
    print('R43 EXACT REPLAY PASS',i,sub,len(records),flush=True)
def main():
    p=argparse.ArgumentParser();p.add_argument('--package',type=Path,required=True);p.add_argument('--unit',type=int);p.add_argument('--sub',type=int);p.add_argument('--workers',type=int,default=2);p.add_argument('--partial',action='store_true')
    a=p.parse_args()
    m=read(a.package/'GLOBAL.json');req(Q(m['target'])==TARGET and [x['slab'] for x in m['slabs']]==list(range(21)),'global manifest')
    if a.unit is not None:unit(a.package,a.unit,a.sub);return
    if not a.partial:req(m['complete'] is True and all(x['complete'] is True for x in m['slabs']),'not a global certificate')
    units=[]
    for i,row in enumerate(m['slabs']):
        if row['complete'] is not True:continue
        units.append((i,None))
        if row['method']=='composite':units.extend((i,j) for j in range(4))
    req(bool(units),'empty package')
    def task(x):
        i,j=x;args=[sys.executable,'-B',__file__,'--package',str(a.package),'--unit',str(i)]
        if j is not None:args+=['--sub',str(j)]
        subprocess.run(args,check=True)
    with ThreadPoolExecutor(max_workers=a.workers) as pool:list(pool.map(task,units))
    print('R43 PARTIAL PACKAGE PASS' if a.partial else 'R43 GLOBAL REPLAY PASS',len(units),flush=True)
if __name__=='__main__':main()
