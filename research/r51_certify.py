#!/usr/bin/env python3
"""R51 mixed exact rectangle cover. Every accepted terminal has a stable replay.
The final certificate is an overlapping closed cover, not a binary tree.
"""
from pathlib import Path
from fractions import Fraction as Q
import argparse,base64,gzip,heapq,json,time,os,hashlib
from r49_consolidate import scan,extent,req
from r51_union import complement,contains,area
from r43_verify import load_solver,terminal
import r41_probe_catalog as A,r42_probe_catalog as B,r45_multi as M,r48_radius,r53_fine,r58_conditional,r62_direct,r64_integer,r73_packed

def save(path,data):
    tmp=path.with_suffix('.tmp');tmp.write_text(json.dumps(data,separators=(',',':')));os.replace(tmp,path)
def intersect(a,b):
    c=(max(a[0],b[0]),min(a[1],b[1]),max(a[2],b[2]),min(a[3],b[3]))
    return c if c[0]<c[1] and c[2]<c[3] else None
def clip(r,b):
    z=[r[0],list(b),*r[2:]]
    if z[0]=='q':z[2]=clip(z[2],b)
    return z
def identity(d,i,H):
    req(d['method']=='R51' and Q(d['target'])==Q(263,500) and Q(d['R'])==Q(263,250),'identity')
    req(d['slab']==i and d['root']==[0,927,0,extent(i)] and d['grid']==4096 and d['channels']==5,'configuration')
    req(list(map(Q,d['nearest_interval']))==[H.A0,H.A1],'stratum')
def verify(d,i,H,require_complete=True):
    identity(d,i,H)
    boxes=[r[1] for r in d['records']]
    remaining=complement(d['root'],boxes)
    req([list(b) for b in remaining]==d['remaining'],'complement identity')
    req(d['complete'] is (not remaining),'completion flag')
    if require_complete:req(not remaining,'nonempty complement')
    for r in d['records']:
        req(r53_fine.replay(H,r) if r[0]=='f' else terminal(H,r),'failed exact leaf: '+str(r))
    return len(d['records'])

def main():
    p=argparse.ArgumentParser();p.add_argument('--sources',type=Path,required=True);p.add_argument('--slab',type=int,required=True)
    p.add_argument('--output',type=Path,required=True);p.add_argument('--verify',type=Path)
    p.add_argument('--seconds',type=int,default=1800);p.add_argument('--budget',type=int,default=12000000)
    a=p.parse_args();i=a.slab;D=extent(i);root=(0,927,0,D)
    H=load_solver('r46',i);stable=H.radius_bound;r48_radius.install(H);fast=H.radius_bound
    stable_point,search_point=r64_integer.install(H)
    def check(r):
        H.radius_bound=stable;H.point=stable_point
        try:return r53_fine.replay(H,r) if r[0]=='f' else terminal(H,r)
        finally:H.radius_bound=fast;H.point=search_point
    if a.verify:
        d=json.loads(a.verify.read_text());H.radius_bound=stable;H.point=stable_point;n=verify(d,i,H);save(a.output,d);print('R51 FULL REPLAY PASS',i,n,flush=True);return
    sources=[]
    for f in a.sources.rglob('*-cover.json'):
        try:sources.append(scan(f))
        except (ValueError,KeyError,IndexError,TypeError) as e:print('R51 rejected source',str(f),str(e),flush=True)
    base=next(s for s in sources if s['slab']==i and s['method']=='R36' and Path(s['path']).name=='r36-cover.json')
    local=[]
    for fname in ('r50-handoff.json.gz.b64','r51-local-proposals.json','r54-pair-proposals.json.gz.b64','r56-proposals.json.gz.b64'):
        raw=Path(__file__).with_name(fname).read_text()
        d=json.loads(gzip.decompress(base64.b64decode(raw)) if fname.endswith('.b64') else raw)
        req(Q(d['target'])==Q(263,500),'proposal target')
        for row in d['slabs']:
            if row['slab']==i:
                req(row['source_sha256']==base['sha256'],'proposal source hash')
                req(all(contains(root,r[1]) for r in row['proposals']),'proposal root')
                local.extend(row['proposals'])
    new=json.loads(Path(__file__).with_name('r65-proposals.json').read_text())
    req(Q(new['target'])==Q(263,500) and new['grid']==4096 and new['channels']==5,'R65 proposal identity')
    for b in new['direct'].get(str(i),[]):
        req(contains(root,b),'R65 direct bounds')
        local.append(r62_direct.terminal_record(b,*r62_direct.centers(H,b)))
    for b in new['conditional'].get(str(i),[]):
        req(contains(root,b),'R65 conditional bounds')
        local.append(r58_conditional.record(b,*r58_conditional.centers(H,b)))
    # R75 compact record encoding is only a storage format. Every
    # reconstructed candidate is checked with the stable exact verifier.
    raw=gzip.decompress(base64.b64decode(Path(__file__).with_name('r75-proposals.json.gz.b64').read_text()))
    req(hashlib.sha256(raw).hexdigest()=='3da076e8a59ed70d9c5f9ef75c6baa9073ba64ebd87b4f8fccc29ee8189c8966','R75 content hash')
    new75=json.loads(raw)
    req(Q(new75['target'])==Q(263,500) and new75['grid']==4096 and new75['channels']==5,'R75 proposal identity')
    for t,*x in new75['slabs'].get(str(i),[]):
        b=x[:4];args=x[4:];req(contains(root,b),'R75 bounds')
        if t=='D':
            req(len(args)==1,'center code')
            k=args[0]
            if k in (16,18,20,22):f,ss=r73_packed.centers(H,b,Q(k,100))
            else:
                f,ss=r62_direct.centers(H,b)
                req(type(k) is int and 0<=k<=len(ss),'center code')
                if k:f,ss=ss[k-1],[f]+[x for j,x in enumerate(ss) if j!=k-1]
            local.append(r62_direct.terminal_record(b,f,ss))
        else:
            req(t in ('p','i','w','v','c','z','m','a','d'),'proposal terminal')
            local.append([t,b,*args])
    # Replay same-slab certificates at their original sizes. A successful
    # rectangle may overlap any previously accepted one; no duplicated
    # subrectangle checks or guillotine partition are required.
    accepted=[];gaps=[root];start=time.monotonic();n=0;bad=0;seen=set()
    todo=[];hard=[];search_started=False
    def state():
        g=complement(root,[r[1] for r in accepted])
        return dict(method='R51',target='263/500',R='263/250',slab=i,grid=4096,channels=5,root=list(root),
                    nearest_interval=[str(H.A0),str(H.A1)],records=accepted,remaining=[list(b) for b in g],
                    complete=not g,evaluations=n,rejected_proposals=bad,
                    remaining_area=sum(map(area,g)),search_pending=[list(b) for _,_,b in todo] if search_started else [],search_hard=hard if search_started else [],scope='mixed stable R36/R41/R45 terminal replay, exact closed rectangle union')
    def refresh():
        nonlocal gaps
        gaps=complement(root,[r[1] for r in accepted])
    def relevant(r):return any(intersect(r[1],b) for b in gaps)
    def accept(r):
        nonlocal bad
        if not contains(root,r[1]) or area(r[1])<=0:return False
        key=json.dumps(r,separators=(',',':'))
        if key in seen:return False
        seen.add(key)
        # A local pair exclusion may be a pure geometric contradiction.
        if r[0]=='p' and H.infeasible(tuple(r[1])):r=['i',r[1]]
        if check(r):
            accepted.append(r);refresh();return True
        bad+=1;return False
    prior=[];queue_hints=[]
    for f in a.sources.rglob('r51-cover.json'):
        d=json.loads(f.read_text())
        if d.get('slab')!=i:continue
        identity(d,i,H)
        req(complement(root,[r[1] for r in d['records']])==[tuple(b) for b in d['remaining']],'prior union identity')
        prior.extend(d['records'])
        queue_hints.extend(d.get('search_pending',[])+d.get('search_hard',[]))
    same=[r for s in sources if s['slab']==i for r in s['leaves']]+prior+local+r53_fine.proposals(H,i)+r58_conditional.proposals(H,i)
    same.sort(key=lambda r:area(r[1]),reverse=True)
    for k,r in enumerate(same):
        if not gaps:break
        if relevant(r):accept(r)
        if k%100==0:save(a.output,state())
        if time.monotonic()-start>=a.seconds:break
    print('R51 INITIAL',i,len(accepted),len(gaps),sum(map(area,gaps)),bad,flush=True);save(a.output,state())
    # Nearest geometric witnesses from completed neighboring strata and
    # previous successful rectangles guide candidate search only.
    learned=[]
    for s in sources:
        if s['slab']==i or not s['full_pair']:continue
        D0=s['root'][3]
        for r in s['leaves']:
            l,u,dl,du=r[1];b=(l,u,dl*D//D0,du*D//D0)
            if r[0]=='q':r=r[2]
            if r[0] in ('w','v','c','z','m'):learned.append((b,r))
    def distance(a,b):return abs(a[0]+a[1]-b[0]-b[1])*1200+abs(a[2]+a[3]-b[2]-b[3])
    # Each failed box is split and kept. All remaining boxes are recovered
    # from the union at the end, irrespective of budgets or search order.
    serial=0;search_started=True;queued=set()
    def push(b):
        nonlocal serial
        b=tuple(b)
        if area(b)<=0 or b in queued:return
        queued.add(b);serial+=1;heapq.heappush(todo,(-area(b),serial,b))
    # Start with demonstrated successful tile sizes. Exact cover is
    # checked by the complement, so tiling is merely a search policy.
    # Reuse the unfinished search subdivision where it intersects the
    # freshly checked complement. Any missing area is tiled separately.
    for g in gaps:
        pieces=[]
        for hint in queue_hints:
            if len(hint)!=4 or not contains(root,hint):continue
            b=intersect(g,hint)
            if b is not None:pieces.append(b);push(b)
        for l,u,dl,du in complement(g,pieces):
            for h in range(l,u,5):
                for d in range(dl,du,12000):
                    push((h,min(h+5,u),d,min(d+12000,du)))
    last=None;processed=0
    while todo and n<a.budget and time.monotonic()-start<a.seconds:
        _,_,b=heapq.heappop(todo);processed+=1
        if processed%50==0:save(a.output,state())
        if not any(intersect(b,g) for g in gaps):continue
        rec=None
        if H.infeasible(b):rec=['i',list(b)]
        elif H.maxscore(H.pair(b))>0:rec=['p',list(b)]
        if rec is not None and accept(rec):continue
        wa=b[1]-b[0];wd=b[3]-b[2]
        if wa<=8:
            # R72 closed the entire remaining high-radial frontier of
            # slab 6 by lowering the first probe and expanding its
            # conditional second-center bank. Replay remains unchanged.
            if wd<=12000:
                first,seconds=r73_packed.centers(H,b,Q(1,5))
                ok,c=r62_direct.verify(H,b,first,seconds,budget=2500);n+=c
                if ok and accept(r62_direct.terminal_record(b,first,seconds)):continue
            first,seconds=r62_direct.centers(H,b)
            ok,c=r62_direct.verify(H,b,first,seconds,budget=3500);n+=c
            if ok and accept(r62_direct.terminal_record(b,first,seconds)):continue
            near=sorted(learned,key=lambda r:distance(r[0],b))[:5]
            for _,r in near:
                if accept(clip(r,b)):rec=r;break
            if rec is not None:continue
            pp,c,_=B.search(H,b,budget=2500 if wa>3 or wd>5000 else 7000,preferred=last);n+=c
            if pp is not None:
                r=A.record(b,pp)
                if accept(r):last=pp;learned.append((b,r));continue
            if wa<=6:
                first,seconds=r58_conditional.centers(H,b)
                ok,c=r58_conditional.verify(H,b,first,seconds,budget=3500);n+=c
                if ok and accept(r58_conditional.record(b,first,seconds)):continue
            if last is not None and wa<=4:
                cs,c,_=M.search(H,b,[last],budget=5000);n+=c
                if cs is not None:
                    r=M.record(b,cs)
                    if accept(r):learned.append((b,r));continue
            if wa<=3 and wd<=4000:
                c0,c,_=H.adaptive_center(b,maxiter=6);n+=c
                if c0 is not None and accept(['c',list(b),str(c0[0]),str(c0[1])]):continue
        axes=[j for j in (0,2) if b[j+1]-b[j]>1]
        if axes:
            j=max(axes,key=lambda j:(b[j+1]-b[j])*(2500 if j==0 else 1));m=(b[j]+b[j+1])//2
            l=list(b);u=list(b);l[j+1]=m;u[j]=m;push(l);push(u)
        else:hard.append(list(b))
    d=state();save(a.output,d);print('R51 RESULT',i,len(accepted),'remaining',len(d['remaining']),'area',d['remaining_area'],'complete',d['complete'],flush=True)
if __name__=='__main__':main()
