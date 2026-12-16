#!/usr/bin/env python3
"""R39: compositional replay and fine repair of an incomplete .526 proof tree.

The coarse tree is replayed first. Every failed/open/unprocessed cell is
explicitly retained; the fine proof covers those cells on four radial strata.
A search failure cannot be promoted to an accepted leaf.
"""
from pathlib import Path
from fractions import Fraction as Q
import argparse,hashlib,importlib,json,time

def req(c,m):
    if not c:raise ValueError(m)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,obj):p.write_text(json.dumps(obj,separators=(',',':')))

def replay_leaf(H,box,rec):
    tag=rec[0]
    if tag=='i':return H.infeasible(box),None
    if tag=='p':
        z=H.maxscore(H.pair(box));return z>0,z
    if tag=='w':
        ok,_,_,z=H.check_probe(box,rec[2],joint_budget=5000)
        return ok,z
    if tag=='v':
        ok,_,z=H.single_replay(box,rec[2],rec[3]);return ok,z
    if tag=='c':
        ok,_,z=H.single_replay(box,(Q(rec[2]),Q(rec[3])),1);return ok,z
    if tag=='z':
        import r41_probe_catalog
        return r41_probe_catalog.replay(H,box,rec)
    if tag=='m':
        import r45_multi
        return r45_multi.replay(H,box,rec)
    return False,None

def coarse(a):
    modules={'r36':'r36_geometry','r37':'r36_geometry','r41':'r41_solver'}
    H=importlib.import_module(modules[a.kind])
    if a.kind=='r41':
        import r40_tail,r41_probe_catalog
        r40_tail.install(H);r41_probe_catalog.install(H)
    else:
        import r36_hessian
        r36_hessian.install(H)
    H.setup('.526',5,a.slab,400)
    if not a.source.exists():
        req(a.kind=='r36','missing source method')
        # An absent coarse artifact is not a proof. Preserve the entire
        # stratum as pending, so fine search can still complete it.
        d={'target':'263/500','R':'263/250','slab':a.slab,'channels':5,
           'nearest_interval':[str(H.A0),str(H.A1)],'step_denom':400,
           'h_parts':1,'h_part':0,'grid':4096,'hessian':True,
           'root':[0,927,0,H.D],'energy_bounds':[[str(c[0]),c[1],[str(z) for z in c[3]]] for c in H.CHANNELS],
           'tree':[],'open':[],'pending':[[0,927,0,H.D]],'complete':False,'outer_nodes':0}
        save(a.source,d)
    else:d=json.loads(a.source.read_text())
    req(Q(d['target'])==Q(263,500) and d['slab']==a.slab and d['channels']==5,'identity')
    req(list(map(Q,d['nearest_interval']))==[1+Q(a.slab,400),min(Q(263,250),1+Q(a.slab+1,400))],'coarse radial interval')
    req(d['step_denom']==400 and d['h_parts']==1 and d['h_part']==0 and d['grid']==4096 and d['hessian'] is (a.kind!='r41'),'coarse partition')
    if a.kind=='r41':req(d.get('method')=='R41','source method')
    H.FAST_SEARCH=False;H.DO_THIRD=True
    root=(0,927,0,H.D);req(d['root']==list(root),'coarse root')
    req(d['energy_bounds']==[[str(c[0]),c[1],[str(z) for z in c[3]]] for c in H.CHANNELS],'energy identity')
    stack=[root];unresolved=[];accepted=[];stored_open=[];worst=None
    for i,rec in enumerate(d['tree']):
        req(bool(stack),'tree overrun');box=stack.pop()
        req(rec[1]==list(box),'tree order')
        if rec[0]=='s':
            l,u=H.children(box,rec[2],rec[3]);stack.extend([u,l]);continue
        if rec[0]=='o':stored_open.append(list(box));unresolved.append(list(box));continue
        req(rec[0] in ('i','p','w','v','c','z'),'unknown leaf')
        if rec[0]=='z':req(a.kind=='r41','asymmetric source method')
        ok,z=replay_leaf(H,box,rec)
        if ok:
            req(z is None or z>0,'nonpositive accepted margin')
            accepted.append(i)
            if z is not None:worst=z if worst is None else min(worst,z)
        else:unresolved.append(list(box))
    req(stored_open==d['open'] and [list(b) for b in stack]==d['pending'],'frontier identity')
    unresolved.extend(map(list,stack))
    out={'target':'263/500','slab':a.slab,'kind':a.kind,
         'root':list(root),'source_sha256':sha(a.source),
         'accepted_indices':accepted,'unresolved':unresolved,
         'coarse_nodes':len(d['tree']),'coarse_replay_complete':True,
         'minimum_relative_margin':str(worst)}
    save(a.output,out)
    print('R39 FRONTIER', {k:v for k,v in out.items() if k not in ('accepted_indices','unresolved')},
          'accepted',len(accepted),'remaining',len(unresolved),flush=True)

def fine(a):
    import r38_solver as H
    d=json.loads(a.frontier.read_text())
    req(d['coarse_replay_complete'] is True and Q(d['target'])==Q(263,500)
        and d['slab']==a.slab and 0<=a.sub<4,'frontier identity')
    H.T=H.B['T']=8192;H.DS=H.B['DS']=131072
    H.B['cosp'].cache_clear()
    import r40_tail,r41_probe_catalog,r42_probe_catalog,r45_multi
    r40_tail.install(H)
    r41_probe_catalog.install(H)
    H.setup('.526',5,4*a.slab+a.sub,1600)
    hh=H.ceil(Q(((H.PI/2-H.SEP/2)/H.TAU*H.T).h,H.S));req(hh==1853,'fine angular extent')
    roots=[]
    for i,(l,u,dl,du) in enumerate(d['unresolved']):
        if dl>H.D or 2*l>hh:continue
        roots.append((i,(2*l,min(hh,2*u),dl,min(H.D,du))))
    start=time.monotonic();rows=[];total=0
    out={'target':'263/500','slab':a.slab,'sub':a.sub,
         'nearest_interval':[str(H.A0),str(H.A1)],
         'angular_grid':H.T,'distance_grid':H.DS,'method':'R42','radial_extent':H.D,
         'source_sha256':d['source_sha256'],'frontier_sha256':sha(a.frontier),
         'expected_roots':[[i,list(b)] for i,b in roots],'complete':False,'rows':rows}
    save(a.output,out)
    last=None;last_pair=None
    for i,root in roots:
        H.FAST_SEARCH=True;H.FAIL_ANGLES.clear()
        stack=[root];tree=[];n=0;worst=None;openb=[]
        while stack and total+n<a.budget and time.monotonic()-start<a.seconds:
            b=stack.pop();z=None;rec=None
            if H.infeasible(b):rec=['i',list(b)]
            else:
                z=H.maxscore(H.pair(b))
                if z>0:rec=['p',list(b)]
                else:
                    z=None
                    width=max(Q(b[1]-b[0],H.T)*Q(6284,1000),Q(b[3]-b[2],H.RS))
                    if width<=Q(15,1000):
                        for p,s in [(12,1),(13,1),(14,1)]:
                            ok,c,m=H.single_replay(b,p,s,budget=1500);n+=c
                            if ok:rec=['v',list(b),p,s];z=m;break
                        if rec is None and width<=Q(15,1000):
                            pp,c,m=r42_probe_catalog.search(H,b,budget=2500 if width>Q(5,1000) else 7000,preferred=last_pair);n+=c
                            if pp is not None:
                                rec=r41_probe_catalog.record(b,pp);z=m;last_pair=pp
                        if rec is None and last_pair is not None and width<=Q(1,100):
                            cs,c,m=r45_multi.search(H,b,[last_pair],budget=8000);n+=c
                            if cs is not None:rec=r45_multi.record(b,cs);z=m
                        if rec is None and width<=Q(5,1000):
                            center,c,m=H.adaptive_center(b);n+=c
                            if center is not None:rec=['c',list(b),str(center[0]),str(center[1])];z=m
                        if rec is None:
                            probes=[0,1,2,12,13,14,15,16,17,3,4,5,6,7,8,9,10,11,18,19,20,21,22,23]
                            if width>Q(1,100):probes=probes[:3]
                            if last in probes:probes=[last]+[p for p in probes if p!=last]
                            H.DO_THIRD=width<=Q(3,1000)
                            for p in probes:
                                ok,kind,c,m=H.check_probe(b,p,joint_budget=1200 if width>Q(5,1000) else 5000);n+=c
                                if ok:rec=['w',list(b),p,kind];z=m;last=p;break
                                if total+n>=a.budget or time.monotonic()-start>=a.seconds:break
            if rec is None:
                sp=H.split(b)
                if sp is None:rec=['o',list(b)];openb.append(list(b))
                else:
                    j,m,l,u=sp;rec=['s',list(b),j,m];stack.extend([u,l])
            if z is not None and z>0:worst=z if worst is None else min(worst,z)
            tree.append(rec)
        complete=not stack and not openb
        if complete:
            H.FAST_SEARCH=False;H.DO_THIRD=True
            todo=[root]
            for rec in tree:
                req(bool(todo),'fine tree overrun');b=todo.pop();req(rec[1]==list(b),'fine tree identity')
                if rec[0]=='s':
                    l,u=H.children(b,rec[2],rec[3]);todo.extend([u,l]);continue
                ok,z=replay_leaf(H,b,rec);req(ok and (z is None or z>0),'fine leaf replay')
            req(not todo,'short fine tree')
        row={'index':i,'root':list(root),'complete':complete,'tree':tree,
             'open':openb,'pending':[list(b) for b in stack],
             'evaluations':n,'minimum_relative_margin':str(worst)}
        rows.append(row);total+=n
        out['complete']=len(rows)==len(roots) and all(x['complete'] for x in rows)
        save(a.output,out)
        print('R39 REPAIR',a.slab,a.sub,i,complete,len(tree),n,flush=True)
        if total>=a.budget or time.monotonic()-start>=a.seconds:break
    if not roots:out['complete']=True;save(a.output,out)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--mode',choices=('coarse','fine'),required=True)
    p.add_argument('--slab',type=int,required=True)
    p.add_argument('--sub',type=int,default=0)
    p.add_argument('--kind',choices=('r36','r37','r41'),default='r36')
    p.add_argument('--source',type=Path)
    p.add_argument('--frontier',type=Path)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--seconds',type=int,default=3300)
    p.add_argument('--budget',type=int,default=18000000)
    a=p.parse_args();req(0<=a.slab<21,'slab')
    if a.mode=='coarse':coarse(a)
    else:fine(a)
if __name__=='__main__':main()
