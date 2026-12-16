#!/usr/bin/env python3
"""R45: exact multi-probe envelope propagation.

For each existential probe all possible omitted-witness angles lie in its
catalog. Every family provides a pointwise lower envelope. A product of
families is excluded only by an exact energy inequality. Propagation and
branching cover the entire Cartesian product; budgets can only fail.
"""
from fractions import Fraction as Q
import numpy as np
from r41_probe_catalog import Catalog

def verify(H,box,centers,budget=10000,propagate=True):
    H.req(2<=len(centers)<=4 and len(set(centers))==len(centers),'multi centers')
    H.req(all(sum(t*t for t in c)<H.R*H.R for c in centers),'probe inside disk')
    cat=Catalog(H,box)
    class Family:
        def __init__(self,k,items):
            self.k=k;self.items=items;self.parts=None
            self.v=[v.copy() for v in items[0][2]]
            for _,_,vs in items[1:]:
                for a,b in zip(self.v,vs):np.minimum(a,b,out=a)
        def rank(self):
            return len(self.items),self.items[-1][1]-self.items[0][0]
        def split(self):
            if self.parts is not None:return self.parts
            if len(self.items)>1:
                m=len(self.items)//2
                self.parts=[Family(self.k,self.items[:m]),Family(self.k,self.items[m:])]
            else:
                l,u,_=self.items[0];m=(l+u)//2
                H.req(l<m<u,'multi angular split')
                self.parts=[]
                for x,y in ((l,m),(m,u)):
                    v=cat.item(centers[self.k],x,y)
                    if v is not None:self.parts.append(Family(self.k,[(x,y,v)]))
            return self.parts
    families=[]
    for i,c in enumerate(centers):
        a=cat.cover(c)
        if not a:return True,cat.count,cat.margin
        families.append(Family(i,a))
    def score(fams):
        cat.count+=1
        vs=[v.copy() for v in fams[0].v]
        for f in fams[1:]:
            for a,b in zip(vs,f.v):np.maximum(a,b,out=a)
        z=H.maxscore(iter(vs));cat.mark(z)
        return z>0
    stack=[tuple(families)];n=0
    while stack:
        if n>=budget:return False,cat.count,None
        fs=list(stack.pop());n+=1
        if score(fs):continue
        # Look-ahead propagation: a family child impossible together with
        # every other current family cannot contain the actual witness.
        # If exactly one child survives, replace its parent, preserving
        # the full feasible product. Repeated passes are limited for cost.
        if propagate:
            impossible=False
            for _ in range(2):
                changed=False
                for i,f in sorted(enumerate(fs),key=lambda p:p[1].rank(),reverse=True):
                    if f.rank()<=(1,1):continue
                    good=[]
                    for child in f.split():
                        trial=fs.copy();trial[i]=child
                        if not score(trial):good.append(child)
                    if not good:impossible=True;break
                    if len(good)==1:fs[i]=good[0];changed=True
                if impossible or not changed:break
            if impossible:continue
            if score(fs):continue
        i=max(range(len(fs)),key=lambda i:fs[i].rank())
        if fs[i].rank()<=(1,1):return False,cat.count,None
        for child in fs[i].split():
            trial=fs.copy();trial[i]=child;stack.append(tuple(trial))
    return True,cat.count,cat.margin

def centers_for(pair,extra):
    a,b=pair;mid=tuple((x+y)/2 for x,y in zip(a,b))
    # These are rational suggestions only; verification checks whole angles.
    return tuple(dict.fromkeys((a,b,*extra(mid))))

def search(H,box,pairs,budget=8000):
    count=0
    for a,b in pairs:
        mid=((a[0]+b[0])/2,(a[1]+b[1])/2)
        dy=Q(1,50) if mid[1]>=0 else -Q(1,50)
        candidates=[(a,b,(mid[0],mid[1]-dy)),
                    (a,b,mid),
                    (a,b,(mid[0],mid[1]+dy)),
                    (a,b,(mid[0],-mid[1])),
                    (a,b,(mid[0],mid[1]+Q(1,50)),(mid[0],mid[1]-Q(1,50)))]
        for cs in candidates:
            if len(set(cs))!=len(cs) or any(sum(t*t for t in c)>=H.R*H.R for c in cs):continue
            ok,n,m=verify(H,box,cs,budget=1500);count+=n
            if ok:return cs,count,m
            if count>=budget:return None,count,None
    return None,count,None

def record(box,centers):
    return ['m',list(box),[[str(x),str(y)] for x,y in centers]]

def replay(H,box,rec):
    H.req(len(rec)==3 and rec[0]=='m' and rec[1]==list(box),'multi record')
    centers=tuple(tuple(map(Q,c)) for c in rec[2])
    H.req(all(len(c)==2 for c in centers),'center dimension')
    ok,n,m=verify(H,box,centers,budget=15000)
    return ok,m
