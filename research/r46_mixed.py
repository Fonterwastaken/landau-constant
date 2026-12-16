#!/usr/bin/env python3
"""R46: mixed-method exact .526 cover with angular sharding.

Old trees propose splits and witnesses ONLY. Every retained terminal is
revalidated with the new energy caps. Search may fail; no missing cell is
accepted. The resulting tree uses the R41 replay format.
"""
from pathlib import Path
from fractions import Fraction as Q
import argparse,json,time,os
import r41_solver as H
import r36_geometry as O
import r36_hessian,r45_multi
import r40_tail,r41_probe_catalog as A,r42_probe_catalog as B
from r43_verify import terminal,structure
from r39_frontier import replay_leaf

def save(path,data):
    tmp=path.with_suffix('.tmp')
    tmp.write_text(json.dumps(data,separators=(',',':')))
    os.replace(tmp,path)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--slab',type=int,required=True)
    p.add_argument('--source',type=Path)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--verify',type=Path)
    p.add_argument('--seconds',type=int,default=2400)
    p.add_argument('--budget',type=int,default=12000000)
    p.add_argument('--angle-bias',type=int,default=3)
    p.add_argument('--h-parts',type=int,default=1)
    p.add_argument('--h-part',type=int,default=0)
    a=p.parse_args()
    H.req(0<=a.slab<21 and a.angle_bias>=1,'configuration')
    r40_tail.install(H);A.install(H);H.setup('.526',5,a.slab,400)
    r36_hessian.install(O);O.setup('.526',5,a.slab,400)
    O.FAST_SEARCH=False;O.DO_THIRD=True
    hh=H.ceil(Q(((H.PI/2-H.SEP/2)/H.TAU*H.T).h,H.S));H.req(hh==927,'angular extent')
    H.req(1<=a.h_parts<=hh and 0<=a.h_part<a.h_parts,'partition')
    root=(hh*a.h_part//a.h_parts,hh*(a.h_part+1)//a.h_parts,0,H.D)
    energies=[[str(c[0]),c[1],[str(z) for z in c[3]]] for c in H.CHANNELS]
    def identity(d):
        H.req(Q(d['target'])==Q(263,500) and Q(d['R'])==Q(263,250) and d['slab']==a.slab,'source target')
        H.req(list(map(Q,d['nearest_interval']))==[H.A0,H.A1] and d['grid']==4096 and d['channels']==5 and d['step_denom']==400,'source configuration')
    def mixed_terminal(rec):
        if rec[0]=='q':
            H.req(len(rec)==3 and rec[2][1]==rec[1] and rec[2][0] in ('i','p','w','v','c'),'old terminal')
            return terminal(O,rec[2])
        return terminal(H,rec)
    if a.verify:
        d=json.loads(a.verify.read_text());identity(d)
        H.req(d['root']==list(root) and d['h_parts']==a.h_parts and d['h_part']==a.h_part and d['method']=='R46' and d['hessian'] is False and d['energy_bounds']==energies,'replay configuration')
        H.req(d['complete'] and not d['open'] and not d['pending'],'not complete')
        structure(d['root'],d['tree'])
        H.FAST_SEARCH=False;H.DO_THIRD=True
        for rec in d['tree']:
            if rec[0]!='s':H.req(mixed_terminal(rec),'exact replay '+str(rec))
        save(a.output,d);print('R46 REPLAY PASS',a.slab,a.h_part,len(d['tree']),flush=True);return
    hints={}
    if a.source and a.source.exists():
        d=json.loads(a.source.read_text());identity(d)
        sr=tuple(d['root'])
        H.req(sr==root or sr==(0,927,0,H.D),'source root')
        H.req(d['hessian'] is True and d['energy_bounds']==[[str(c[0]),c[1],[str(z) for z in c[3]]] for c in O.CHANNELS],'old energy identity')
        stack=[sr];op=[]
        for rec in d['tree']:
            H.req(bool(stack),'source overrun');box=stack.pop();H.req(rec[1]==list(box),'source order')
            if rec[0]=='s':
                l,u=H.children(box,*rec[2:]);stack.extend([u,l])
            elif rec[0]=='o':op.append(list(box))
            else:H.req(rec[0] in ('i','p','w','v','c','z'),'source tag')
            # Project old splits onto the selected closed angular part.
            l=max(root[0],box[0]);u=min(root[1],box[1])
            if l>=u:continue
            cut=(l,u,box[2],box[3])
            if rec[0]=='s':
                j,m=rec[2:]
                if cut[j]<m<cut[j+1]:hints[cut]=['s',list(cut),j,m]
            else:hints[cut]=[rec[0],list(cut),*rec[2:]]
        H.req(op==d['open'] and [list(b) for b in stack]==d['pending'],'source frontier')
        print('R46 SOURCE',a.slab,a.h_part,len(hints),flush=True)
    stack=[root];tree=[];opens=[];n=0;stats={};margin=None
    last_pair=None;last_probe=None;start=time.monotonic()
    def state():
        return dict(method='R46',grid=4096,hessian=False,slab=a.slab,step_denom=400,h_parts=a.h_parts,h_part=a.h_part,
          nearest_interval=[str(H.A0),str(H.A1)],target='263/500',R='263/250',channels=5,energy_bounds=energies,
          root=list(root),complete=not stack and not opens,outer_nodes=len(tree),inner_evaluations=n,
          terminal_types=stats,open=opens,pending=[list(b) for b in stack],
          minimum_relative_margin=str(margin),scope='R46 mixed R36/R41 exact angular shard',tree=tree)
    def attempt(box,rec):
        nonlocal n
        tag=rec[0]
        if tag=='z':
            pp=((Q(rec[2]),Q(rec[3])),(Q(rec[4]),Q(rec[5])))
            cat=A.Catalog(H,box);ok=cat.pair(*pp,budget=5000);n+=cat.count
            return ok,cat.margin
        if tag in ('c','v'):
            probe=(Q(rec[2]),Q(rec[3])) if tag=='c' else rec[2]
            side=1 if tag=='c' else rec[3]
            ok,c,m=H.single_replay(box,probe,side);n+=c;return ok,m
        if tag=='w':
            H.FAST_SEARCH=False;H.DO_THIRD=True
            ok,kind,c,m=H.check_probe(box,rec[2],joint_budget=5000);n+=c
            return ok,m
        return False,None
    while stack and n+len(tree)<a.budget and time.monotonic()-start<a.seconds:
        b=stack.pop();hint=hints.get(b);rec=None;z=None
        if H.infeasible(b):rec=['i',list(b)]
        else:
            z=H.maxscore(H.pair(b))
            if z>0:rec=['p',list(b)]
            else:z=None
        if rec is None and hint and hint[0]=='s':
            j,m=hint[2:];l,u=H.children(b,j,m);stack.extend([u,l]);rec=hint
        if rec is None and hint and hint[0] in ('i','p','w','v','c'):
            # Reuse the old exact terminal without changing its analytic
            # bounds. The source rectangle may have been clipped to the
            # angular shard; check the resulting closed cell directly.
            ok,z=replay_leaf(O,b,hint)
            if ok:
                rec=['q',list(b),hint]
                if hint[0]=='w':last_probe=hint[2]
            else:z=None
        wa=Q(b[1]-b[0],H.T)*Q(6284,1000);wd=Q(b[3]-b[2],H.RS)
        width=max(wa,wd)
        if rec is None and wa<=Q(15,1000) and wd<=Q(22,1000):
            # Larger radial rectangles can close with one asymmetric pair.
            # Try previous successful centers first.
            H.FAST_SEARCH=False;H.DO_THIRD=False
            pp,c,m=B.search(H,b,budget=1800 if width>Q(5,1000) else 6500,preferred=last_pair);n+=c
            if pp is not None:rec=A.record(b,pp);z=m;last_pair=pp
            if rec is None and last_pair is not None and width<=Q(6,1000):
                cs,c,m=r45_multi.search(H,b,[last_pair],budget=4000);n+=c
                if cs is not None:rec=r45_multi.record(b,cs);z=m
            if rec is None and width<=Q(8,1000):
                for i in [12,13,14]:
                    ok,c,m=H.single_replay(b,i,1,budget=700);n+=c
                    if ok:rec=['v',list(b),i,1];z=m;break
            if rec is None and width<=Q(4,1000):
                pp,c,m=H.adaptive_center(b,maxiter=6);n+=c
                if pp is not None:rec=['c',list(b),str(pp[0]),str(pp[1])];z=m
            if rec is None and width<=Q(3,1000):
                choices=[0,1,2,12,13,14,15,16,17]
                if last_probe is not None:choices=[last_probe]+[j for j in choices if j!=last_probe]
                H.FAST_SEARCH=True;H.DO_THIRD=width<=Q(2,1000)
                for j in choices:
                    ok,kind,c,m=H.check_probe(b,j,joint_budget=2500);n+=c
                    if ok:rec=['w',list(b),j,kind];z=m;last_probe=j;break
        if rec is None:
            axes=[j for j in (0,2) if b[j+1]-b[j]>1]
            if not axes:rec=['o',list(b)];opens.append(list(b))
            else:
                j=max(axes,key=lambda j:a.angle_bias*wa if j==0 else wd)
                m=(b[j]+b[j+1])//2;l,u=H.children(b,j,m);stack.extend([u,l]);rec=['s',list(b),j,m]
        if rec[0]!='s' and rec[0]!='o':
            k=rec[3] if rec[0]=='w' else rec[0];stats[k]=stats.get(k,0)+1
            if z is not None and z>0:margin=z if margin is None else min(margin,z)
        tree.append(rec)
        if len(tree)%100==0:
            save(a.output,state());print('R46 CHECKPOINT',a.slab,a.h_part,len(tree),n,len(stack),len(opens),stats,flush=True)
    out=state();save(a.output,out)
    print('R46 RESULT',{k:v for k,v in out.items() if k not in ('tree','open','pending','energy_bounds')},'open',len(opens),'pending',len(stack),flush=True)
if __name__=='__main__':main()
