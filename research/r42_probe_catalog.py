#!/usr/bin/env python3
"""R42: bounded-memory exact angular catalog for asymmetric constant probe pairs.

The search heuristic only chooses rational centers. The certificate is
the exhaustive interval cover from the two chosen centers, replayed with
the same geometry and energy bounds. No sampled value accepts a leaf.
"""
from fractions import Fraction as Q
import numpy as np

def install(H):
    orig=H.radius_bound
    def radius(box,side,probe,l,u):
        if isinstance(probe,tuple) and len(probe)==2 and isinstance(probe[0],tuple):
            probe=probe[0] if side==1 else probe[1]
        return orig(box,side,probe,l,u)
    H.radius_bound=radius

class Catalog:
    def __init__(self,H,box):
        self.H=H;self.box=box;self.memo={};self.covers={};self.count=0;self.margin=None;self.failure=None
    def mark(self,z):
        if z is not None and z>0:self.margin=z if self.margin is None else min(self.margin,z)
    def item(self,center,l,u):
        key=(center,l,u)
        if key not in self.memo:
            self.count+=1
            H=self.H;v=H.point(self.box,1,center,l,u)
            if v is not None:
                z,v=H.test_profiles(v)
                self.mark(z)
            if u-l<=8:self.memo[key]=v
            return v
        return self.memo[key]
    def cover(self,center):
        if center in self.covers:return self.covers[center]
        H=self.H;stack=[(-H.T//2,H.T//2)];a=[]
        while stack:
            l,u=stack.pop();v=self.item(center,l,u)
            if v is None:continue
            if u-l<=8:a.append((l,u,v))
            else:
                m=(l+u)//2;stack.extend([(m,u),(l,m)])
        self.covers[center]=a;return a
    def pair(self,left,right,budget=5000):
        self.failure=None
        H=self.H;A=self.cover(left)
        if not A:return True
        B=self.cover(right)
        if not B:return True
        class Family:
            def __init__(self,items):
                self.items=items;self.v=[z.copy() for z in items[0][2]];self.children=None
                for _,_,vs in items[1:]:
                    for x,y in zip(self.v,vs):np.minimum(x,y,out=x)
            def rank(self):return len(self.items),self.items[-1][1]-self.items[0][0]
            def split(f,center):
                if f.children is not None:return f.children
                if len(f.items)>1:
                    m=len(f.items)//2;f.children=[Family(f.items[:m]),Family(f.items[m:])]
                else:
                    l,u,_=f.items[0];m=(l+u)//2;H.req(l<m<u,'catalog split')
                    f.children=[]
                    for x,y in ((l,m),(m,u)):
                        v=self.item(center,x,y)
                        if v is not None:f.children.append(Family([(x,y,v)]))
                return f.children
        stack=[(Family(A),Family(B))];n=0
        while stack:
            a,b=stack.pop();n+=1;self.count+=1
            if n>budget:return False
            v=[np.maximum(x,y) for x,y in zip(a.v,b.v)]
            z=H.maxscore(iter(v))
            if z>0:self.mark(z);continue
            if len(a.items)<=2 and len(b.items)<=2 and H.JOINT_FILTER(self.box,(left,right),a.items,b.items,v):continue
            if max(a.rank(),b.rank())<=(1,1):
                self.failure=tuple(a.items[0][:2]+b.items[0][:2]);return False
            if a.rank()>=b.rank():stack.extend((x,b) for x in a.split(left))
            else:stack.extend((a,y) for y in b.split(right))
        return True

def candidates(H,box):
    # Midpoint-dependent rational proposals. No trigonometric float is
    # needed even in the candidate generator. 314159/50000 ~ 2*pi.
    l,u,dl,du=box
    h=Q(l+u,2*H.T)*Q(314159,50000);d=Q(dl+du,2*H.RS)
    def q(x):return Q(round(x*1000000),1000000)
    def c(x,y):return q(x),q(y)
    for side in (1,-1):
        for b in (Q(24,100),Q(23,100),Q(25,100),Q(22,100),Q(26,100)):
            y=side*b-h/2
            # Deliberately vary both x and y, including same-side pairs.
            yield c(Q(7,10)*d,y),c(d,y)
            yield c(Q(55,100)*d,y),c(Q(115,100)*d,y)
            yield c(Q(55,100)*d,y-Q(5,1000)),c(Q(115,100)*d,y+Q(5,1000))
            yield c(Q(7,10)*d,y-Q(5,1000)),c(d,y+Q(5,1000))
    yield c(Q(9,10)*d,Q(1,4)-h/2),c(Q(9,10)*d,-Q(1,4)-h/2)

def search(H,box,budget=16000,preferred=None):
    cat=Catalog(H,box);seen=set();failures=[]
    pairs=([preferred] if preferred is not None else [])+list(candidates(H,box))
    for a,b in pairs:
        if (a,b) in seen:continue
        seen.add((a,b))
        if max(sum(t*t for t in a),sum(t*t for t in b))>=H.R*H.R:continue
        # A failed fine-angle pair is only a negative SEARCH hint.
        # If both interval lower profiles still fail to contradict, skip
        # this candidate; no such skip can certify an outer rectangle.
        reject=False
        for l,u,v,w in failures[-2:]:
            aa=cat.item(a,l,u);bb=cat.item(b,v,w)
            if aa is not None and bb is not None:
                profiles=[np.maximum(x,y) for x,y in zip(aa,bb)]
                z=H.maxscore(iter(profiles))
                if z<=0 and not H.JOINT_FILTER(box,(a,b),[(l,u,aa)],[(v,w,bb)],profiles):
                    reject=True;break
        if not reject:
            if cat.pair(a,b,budget=2500):return (a,b),cat.count,cat.margin
            if cat.failure is not None:failures.append(cat.failure)
        # Keep reuse within a bounded set of recent centers. Internal
        # broad-profile arrays are not retained, only terminal covers.
        if len(cat.covers)>4 or len(cat.memo)>4096:
            cat.covers={k:v for k,v in cat.covers.items() if k in (a,b)}
            cat.memo={k:v for k,v in cat.memo.items() if k[0] in (a,b)}
        if cat.count>=budget:break
    return None,cat.count,None

def replay(H,box,rec):
    H.req(rec[0]=='z' and len(rec)==6,'asymmetric terminal')
    a=(Q(rec[2]),Q(rec[3]));b=(Q(rec[4]),Q(rec[5]))
    H.req(max(sum(t*t for t in a),sum(t*t for t in b))<H.R*H.R,'probe centers')
    cat=Catalog(H,box)
    return cat.pair(a,b,budget=10000),cat.margin

def record(box,pair):
    a,b=pair;return ['z',list(box),str(a[0]),str(a[1]),str(b[0]),str(b[1])]
