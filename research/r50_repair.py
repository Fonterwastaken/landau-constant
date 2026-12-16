#!/usr/bin/env python3
"""R50: breadth-first repair of actual unfinished .526 rectangles.

Old leaves keep their original R36 method (q). Other sources and neighboring
strata provide candidate witnesses only; every new leaf is replayed with
the stable R41/R45 verifier. R48 is used only for candidate search.
"""
from pathlib import Path
from fractions import Fraction as Q
import argparse,heapq,json,time,os,base64,gzip
import r41_solver as H
import r36_geometry as O
import r36_hessian,r40_tail,r41_probe_catalog as A,r42_probe_catalog as B
import r45_multi as M,r48_radius
from r49_consolidate import scan,children,area,extent,req
from r43_verify import terminal,structure

def save(p,d):
    tmp=p.with_suffix('.tmp');tmp.write_text(json.dumps(d,separators=(',',':')));os.replace(tmp,p)
def contains(a,b):return a[0]<=b[0]<=b[1]<=a[1] and a[2]<=b[2]<=b[3]<=a[3]
def intersect(a,b):
    c=(max(a[0],b[0]),min(a[1],b[1]),max(a[2],b[2]),min(a[3],b[3]))
    return c if c[0]<c[1] and c[2]<c[3] else None
def cliprec(rec,b):
    r=[rec[0],list(b),*rec[2:]]
    if rec[0]=='q':r[2]=cliprec(rec[2],b)
    return r
def main():
    p=argparse.ArgumentParser()
    p.add_argument('--sources',type=Path,required=True)
    p.add_argument('--slab',type=int,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--verify',type=Path)
    p.add_argument('--seconds',type=int,default=1500)
    p.add_argument('--budget',type=int,default=9000000)
    a=p.parse_args();i=a.slab;D=extent(i);root=(0,927,0,D)
    r40_tail.install(H);A.install(H);H.setup('.526',5,i,400)
    r36_hessian.install(O);O.setup('.526',5,i,400)
    H._old=O;H.FAST_SEARCH=False;H.DO_THIRD=True;O.FAST_SEARCH=False;O.DO_THIRD=True
    stable_radius=H.radius_bound
    r48_radius.install(H);fast_radius=H.radius_bound
    energies=[[str(c[0]),c[1],[str(z) for z in c[3]]] for c in H.CHANNELS]
    def check(r):
        H.radius_bound=stable_radius
        try:return terminal(H,r)
        finally:H.radius_bound=fast_radius
    if a.verify:
        d=json.loads(a.verify.read_text())
        req(d['method']=='R46' and d['slab']==i and Q(d['target'])==Q(263,500) and Q(d['R'])==Q(263,250),'verify identity')
        req(d['root']==list(root) and d['grid']==4096 and d['channels']==5 and d['h_parts']==1 and d['h_part']==0 and d['step_denom']==400 and d['hessian'] is False,'verify configuration')
        req(d['nearest_interval']==[str(H.A0),str(H.A1)] and d['energy_bounds']==energies,'verify energy')
        req(d['complete'] is True and not d['open'] and not d['pending'],'not complete')
        structure(d['root'],d['tree'])
        for r in d['tree']:
            if r[0]!='s':req(check(r),'failed exact replay '+str(r))
        save(a.output,d);print('R50 FULL REPLAY PASS',i,len(d['tree']),flush=True);return
    ss=[]
    for f in a.sources.rglob('*-cover.json'):
        try:ss.append(scan(f))
        except (ValueError,KeyError,IndexError,TypeError):continue
    base=next(s for s in ss if s['slab']==i and s['method']=='R36' and Path(s['path']).name=='r36-cover.json' and s['root']==list(root))
    # Reuse the original tree shape and stored old leaves. Their fresh
    # replay is mandatory before the resulting full tree can be used.
    records={tuple(r[1]):r for r in base['splits']+base['leaves']}
    other=[r for s in ss if s['slab']==i and s is not base for r in s['leaves']]
    handoff=json.loads(gzip.decompress(base64.b64decode(Path(__file__).with_name('r50-handoff.json.gz.b64').read_text())))
    req(Q(handoff['target'])==Q(263,500),'handoff target')
    local=[]
    for row in handoff['slabs']:
        if row['slab']==i:
            req(row['source_sha256']==base['sha256'],'handoff source hash')
            local=row['proposals']
    req(all(r[0] in ('p','w','z') and any(contains(b,r[1]) for b in base['remaining']) for r in local),'handoff bounds')
    other=local+other
    print('R50 HANDOFF',i,len(local),'local proposals; stable revalidation required',flush=True)
    solved=[s for s in ss if s['full_pair'] and s['slab']!=i]
    neighbor=min(solved,key=lambda s:abs(s['slab']-i)) if solved else None
    transfer=[]
    if neighbor:
        D0=neighbor['root'][3]
        for r in neighbor['leaves']:
            l,u,dl,du=r[1];b=(l,u,dl*D//D0,du*D//D0)
            if area(b)>0:
                # A q proposal from another slab uses the same witness
                # index, but is tested under the NEW R41 geometry.
                rr=r[2] if r[0]=='q' else r
                transfer.append(cliprec(rr,b))
    heap=[];serial=0
    def push(b):
        nonlocal serial
        serial+=1;heapq.heappush(heap,(-area(b),serial,b))
    for b in base['remaining']:push(tuple(b))
    def split(b,j,m):
        l,u=children(b,j,m);records[b]=['s',list(b),j,m];push(l);push(u)
    def state():
        todo=[root];tree=[];opens=[];stats={}
        while todo:
            b=todo.pop();r=records.get(b,['o',list(b)]);tree.append(r)
            if r[0]=='s':
                l,u=children(b,*r[2:]);todo.extend([u,l])
            elif r[0]=='o':opens.append(list(b))
            else:stats[r[0]]=stats.get(r[0],0)+1
        return dict(method='R46',grid=4096,hessian=False,slab=i,step_denom=400,h_parts=1,h_part=0,
                    nearest_interval=[str(H.A0),str(H.A1)],target='263/500',R='263/250',channels=5,energy_bounds=energies,
                    root=list(root),complete=not opens,outer_nodes=len(tree),inner_evaluations=n,terminal_types=stats,
                    open=opens,pending=[],minimum_relative_margin=str(margin),scope='R50 breadth-first repair; old q leaves require fresh final replay',tree=tree)
    n=0;margin=None;last=None;start=time.monotonic();done=0
    while heap and n<a.budget and time.monotonic()-start<a.seconds:
        _,_,b=heapq.heappop(heap);rec=None
        if H.infeasible(b):rec=['i',list(b)]
        else:
            z=H.maxscore(H.pair(b))
            if z>0:rec=['p',list(b)];margin=z if margin is None else min(margin,z)
        if rec is None:
            # First exploit overlapping same-slab proofs or complete shards.
            opts=[r for r in other if contains(r[1],b)]
            for r in opts[:3]:
                rr=cliprec(r,b)
                if check(rr):rec=rr;break
        if rec is None:
            # Align search splits to existing local certificates before
            # inventing a new partition. No candidate can accept by shape.
            overlaps=[r for r in local if intersect(r[1],b) and not contains(r[1],b)]
            if overlaps:
                r=max(overlaps,key=lambda r:area(intersect(r[1],b)))
                cuts=[(j,k) for j in (0,2) for k in r[1][j:j+2] if b[j]<k<b[j+1]]
                if cuts:
                    j,m=min(cuts,key=lambda q:abs(2*q[1]-b[q[0]]-b[q[0]+1]));split(b,j,m);continue
        if rec is None and b[1]-b[0]>8:
            split(b,0,(b[0]+b[1])//2);continue
        if rec is None:
            # Transfer an adjacent complete tree as rational proposals.
            opts=sorted((r for r in transfer if intersect(r[1],b)),key=lambda r:area(intersect(r[1],b)),reverse=True)
            if opts:
                r=opts[0]
                if not contains(r[1],b):
                    cuts=[(j,k) for j in (0,2) for k in r[1][j:j+2] if b[j]<k<b[j+1]]
                    if cuts:
                        j,m=min(cuts,key=lambda q:abs(2*q[1]-b[q[0]]-b[q[0]+1]));split(b,j,m);continue
                rr=cliprec(r,b)
                if check(rr):rec=rr
        if rec is None and b[3]-b[2]>10000:
            split(b,2,(b[2]+b[3])//2);continue
        if rec is None:
            pp,c,m=B.search(H,b,budget=3500,preferred=last);n+=c
            if pp is not None:
                rr=A.record(b,pp)
                if check(rr):rec=rr;last=pp
            if rec is None and last is not None and b[1]-b[0]<=4:
                cs,c,m=M.search(H,b,[last],budget=5000);n+=c
                if cs is not None:
                    rr=M.record(b,cs)
                    if check(rr):rec=rr
        if rec is None:
            axes=[j for j in (0,2) if b[j+1]-b[j]>1]
            if axes:
                j=max(axes,key=lambda j:(b[j+1]-b[j])*(3000 if j==0 else 1));split(b,j,(b[j]+b[j+1])//2)
            else:records[b]=['o',list(b)]
        else:records[b]=rec
        done+=1
        if done%50==0:
            save(a.output,state());print('R50 CHECKPOINT',i,done,len(heap),n,flush=True)
    out=state();save(a.output,out)
    print('R50 RESULT',i,'complete candidate',out['complete'],'remaining',len(out['open']),'nodes',out['outer_nodes'],'evaluations',n,flush=True)
if __name__=='__main__':main()
