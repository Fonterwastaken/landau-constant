#!/usr/bin/env python3
"""Recover explicit slab-20 witness covers from the archived R36 records.

This is an untrusted proof-data exporter, NOT a proof of semantic validity.
Every accepted angular interval or family is retained, including the actual
rational radius bounds, the ordinary or directional score, and the reason
for any geometric pruning. No leaf is closed merely by a replay success flag.
"""
from pathlib import Path
from fractions import Fraction as Q
import argparse, hashlib, inspect, json
from collections import Counter
import numpy as np
from export_pair_scores import PIN, PACKAGE, common, score, rle, dot
from r43_verify import load_solver

def fail(msg):
    raise ValueError(msg)

def closures(f):
    return inspect.getclosurevars(f).nonlocals

class Exporter:
    def __init__(self,H,b):
        self.H=H;self.b=tuple(b);self.nodes=0
        self.cl=closures(H.score)
        self.geo=closures(H.GEOM_FILTER)
        self.count=Counter()

    def score(self,vs):
        H=self.H
        for k,(ch,v) in enumerate(zip(H.CHANNELS,vs,strict=True)):
            s=score(H,ch,v)
            if s is not None:
                s['channel']=k
                self.count['ordinary']+=1
                return dict(kind='ordinary',score=s)
            r,M,K,lim,_=ch
            for cl,cu,sl,su,cut,cap in self.cl['phase_cuts'](self.b,r,M,lim[2]):
                a,b,c,d=H.FOUR[1];rl,rh,il,ih=[dot(v,x) for x in (a,b,c,d)]
                z=min(rl*cl,rl*cu,rh*cl,rh*cu)+min(il*sl,il*su,ih*sl,ih*su)
                J0=sum(map(int,v))*H.lower(H.TAU,H.FS)//H.T
                val=J0+z//(2*H.FS)
                if val>cut:
                    self.count['directional']+=1
                    return dict(kind='directional',channel=k,j=2,profile=rle(v),
                        phase=[cl,cu,sl,su],signed_sums=[rl,rh,il,ih],
                        lower=str(Q(val,H.BS*H.FS)),cap=str(cap))
        return None

    def geometry(self,p,q,w):
        H=self.H;hl,hh,dl,dh=self.b
        bound=self.geo['bound']; threshold=self.geo['threshold']; cosdiff=self.geo['cosdiff']
        items=[(bound(p),(-hh,-hl)),(bound(q),(H.T//2+hl,H.T//2+hh))]
        if w is not None:
            Z,l,u=w;items.append((bound(Z),(l,u)))
        pairs=[];L=sum(x[0] for x in items)
        triple=len(items)==3 and L>0
        for i,(a,x) in enumerate(items):
            for j,(b,y) in enumerate(items[i+1:],i+1):
                v=threshold(a,b)
                if v is None and not triple:continue
                c=cosdiff(x,y)
                if v is not None and c<v:
                    return dict(kind='hessian_pair',indices=[i,j],lambda_values=[str(a),str(b)],
                                angle_intervals=[x,y],cos_upper=str(c),threshold=str(v))
                pairs.append(c)
        if triple and L*L>3+2*sum(pairs):
            return dict(kind='hessian_triple',lambda_values=[str(a) for a,_ in items],
                        angle_intervals=[x for _,x in items],cos_uppers=list(map(str,pairs)))
        return None

    def item(self,probe,side,l,u):
        H=self.H;self.nodes+=1
        Z=H.radius_bound(self.b,side,probe,l,u)
        hl,hh,dl,dh=self.b
        eps=H.ceil(Q((H.cv(H.SEP)/H.TAU*H.T).h,H.S))
        lo=l-(H.T//2+hh);hi=u-(H.T//2+hl)
        near=any(lo<=k*H.T+eps and hi>=k*H.T-eps for k in range(-2,3))
        p,q=H.endpoint_caps(self.b)
        if Z<H.A0:
            reason=dict(kind='radius_below_nearest',Z=str(Z),A0=str(H.A0))
        elif not near and Z<H.A0+2*Q(dl,H.RS):
            reason=dict(kind='outside_cone_below_second',Z=str(Z),lower=str(H.A0+2*Q(dl,H.RS)))
        else:
            if near:p,q=min(p,Z+2*Q(dh,H.RS)),min(q,Z)
            else:p,q=min(p,Z),min(q,Z-2*Q(dl,H.RS))
            if min(p,q,Z)<H.A0:
                reason=dict(kind='conditional_endpoint_below_nearest',p=str(p),q=str(q),Z=str(Z),A0=str(H.A0))
            else:
                reason=self.geometry(p,q,(Z,l,u))
        data=dict(interval=[l,u],Z=str(Z),near=near,endpoint_radii=[str(p),str(q)])
        v=H.point(self.b,side,probe,l,u)
        if reason is not None:
            if v is not None:fail('geometry disagreement')
            self.count[reason['kind']]+=1
            return dict(**data,closed=reason),None
        if v is None:fail('unexplained geometry pruning')
        vs=list(v)
        s=self.score(vs)
        if s is not None:return dict(**data,closed=s),None
        return data,vs

    def single(self,probe,side):
        def rec(l,u):
            data,vs=self.item(probe,side,l,u)
            if vs is None:return data
            if u-l<=1:return None
            m=(l+u)//2
            left=rec(l,m)
            if left is None:return None
            right=rec(m,u)
            if right is None:return None
            return dict(interval=[l,u],split=m,left=left,right=right)
        return rec(-self.H.T//2,self.H.T//2)

    def family(self,probe,width=8,budget=5000):
        """Reconstruct the original family cover, retaining both initial
        angle trees and the exact binary product refinements."""
        H=self.H
        covers=[]
        survivors=[]
        for side in (1,-1):
            items=[]
            def rec(l,u):
                data,vs=self.item(probe,side,l,u)
                if vs is None:return data
                if u-l<=width:
                    key=len(items);items.append((l,u,vs))
                    return dict(**data,survivor=key)
                m=(l+u)//2
                return dict(interval=[l,u],split=m,left=rec(l,m),right=rec(m,u))
            covers.append(rec(-H.T//2,H.T//2));survivors.append(items)
            if not items:
                return dict(kind='one_side',side=side,tree=covers[-1])
        E=self
        class Family:
            def __init__(self,items,side):
                self.items=items;self.side=side
                self.v=[v.copy() for v in items[0][2]]
                for _,_,vs in items[1:]:
                    for a,b in zip(self.v,vs):np.minimum(a,b,out=a)
            def rank(self):return len(self.items),self.items[-1][1]-self.items[0][0]
            def intervals(self):return [[l,u] for l,u,_ in self.items]
            def split(self):
                if len(self.items)>1:
                    m=len(self.items)//2
                    return dict(kind='partition',index=m),[Family(self.items[:m],self.side),Family(self.items[m:],self.side)]
                l,u,_=self.items[0];m=(l+u)//2;parts=[];leaves=[]
                for x,y in ((l,m),(m,u)):
                    d,v=E.item(probe,self.side,x,y)
                    leaves.append(d)
                    if v is not None:parts.append(Family([(x,y,v)],self.side))
                return dict(kind='bisect',split=m,cells=leaves),parts
        A,C=survivors
        visits=0
        def rec(a,b):
            nonlocal visits
            visits+=1
            if visits>budget:return None
            vs=[np.maximum(x,y) for x,y in zip(a.v,b.v)]
            s=E.score(vs)
            data=dict(left=a.intervals(),right=b.intervals())
            if s is not None:return dict(**data,closed=s)
            if max(a.rank(),b.rank())<=(1,1):
                choices=[(12,1),(13,1),(14,1),(15,1),(16,1),(17,1),(20,1),(21,1),(22,1),(23,1),(13,-1),(15,-1)]
                for pr,sd in choices:
                    def third(l,u):
                        d,v=E.item(pr,sd,l,u)
                        if v is None:return d
                        s=E.score([np.maximum(x,y) for x,y in zip(vs,v)])
                        if s is not None:return dict(**d,closed=s)
                        if u-l<=1:return None
                        m=(l+u)//2;L=third(l,m)
                        if L is None:return None
                        R=third(m,u)
                        if R is None:return None
                        return dict(interval=[l,u],split=m,left=L,right=R)
                    tr=third(-H.T//2,H.T//2)
                    if tr is not None:return dict(**data,third=dict(probe=pr,side=sd,tree=tr))
                return None
            side=1 if a.rank()>=b.rank() else -1
            info,parts=(a if side==1 else b).split()
            children=[]
            for child in parts:
                v=rec(child,b) if side==1 else rec(a,child)
                if v is None:return None
                children.append(v)
            return dict(**data,refine=dict(side=side,**info,children=children))
        tr=rec(Family(A,1),Family(C,-1))
        if tr is not None:
            return dict(kind='family',covers=covers,product=tr)
        # Match the original half_test fallback. Preserve EACH surviving
        # interval's sum, not a componentwise minimum (which can be weaker).
        # The two sums have the same frequency and same signed phase.
        scale=H.BS*H.FS
        for idx,ch in enumerate(H.CHANNELS):
            for cut in (0,-H.T//12,H.T//12,-H.T//6,H.T//6):
                sel=((H.IX-cut)%H.T)<H.T//2
                for wi,(j,w) in enumerate(H.WEIGHTS):
                    wa=w[sel];wb=w[~sel]
                    a=[dot(vs[idx][sel],wa) for _,_,vs in A]
                    b=[dot(vs[idx][~sel],wb) for _,_,vs in C]
                    aa,bb=min(a),min(b)
                    if Q(aa+bb,scale)<=ch[3][j]:continue
                    self.count['halves']+=1
                    return dict(kind='halves',covers=covers,channel=idx,j=j,
                        weight_index=wi,cut=cut,phase_index=(wi-1)%4 if wi else None,
                        weights=rle(w),left_sums=a,right_sums=b,lower=str(Q(aa+bb,scale)),
                        cap=str(ch[3][j]),
                        left_profiles=[rle(vs[idx]) for _,_,vs in A],
                        right_profiles=[rle(vs[idx]) for _,_,vs in C])
        return None

def main():
    a=argparse.ArgumentParser()
    a.add_argument('--output',type=Path,required=True)
    a.add_argument('--start',type=int,default=0)
    a.add_argument('--end',type=int,default=79)
    args=a.parse_args()
    raw=(PACKAGE/'GLOBAL.json').read_bytes()
    if hashlib.sha256(raw).hexdigest()!=PIN:fail('manifest hash')
    row=json.loads(raw)['slabs'][20]
    path=PACKAGE/'slab-20'/'cover.json';raw=path.read_bytes()
    if hashlib.sha256(raw).hexdigest()!=row['cover_sha256']:fail('cover hash')
    archive=[x for x in json.loads(raw)['tree'] if x[0]!='s']
    if len(archive)!=79 or row['method']!='r36':fail('archive identity')
    H=load_solver('r36',20)
    out=[];unresolved=[]
    for i,rec in enumerate(archive):
        if not args.start<=i<args.end:continue
        tag,b,*rest=rec;E=Exporter(H,b);tr=None
        if tag=='p':
            tr=E.score(list(H.pair(tuple(b))))
        elif tag in ('c','v'):
            probe,side=(tuple(map(Q,rest)),1) if tag=='c' else rest
            tr=E.single(probe,side)
        elif tag=='w':
            probe=rest[0]
            if rest[1]=='single':
                for side in (1,-1):
                    t=E.single(probe,side)
                    if t is not None:
                        tr=dict(kind='one_side',side=side,tree=t);break
            else:
                tr=E.family(probe)
        if tr is None:
            unresolved.append(i);print('UNRESOLVED',i,rec,flush=True)
        else:
            out.append(dict(index=i,record=rec,transcript=tr,counts=dict(E.count)))
            print('EXPORTED',i,tag,dict(E.count),flush=True)
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(dict(slab=20,cover_sha256=row['cover_sha256'],
        grid=common(H),records=out,unresolved=unresolved),separators=(',',':'))+'\n')
    print('SLAB20 TRANSCRIPTS',len(out),'unresolved',unresolved,flush=True)
    if unresolved:raise SystemExit(1)
if __name__=='__main__':main()
