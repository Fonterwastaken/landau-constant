#!/usr/bin/env python3
"""R35: reuse exact angular exclusion certificates across rational probe proposals.

This is only a search accelerator. A winning center must pass the original
uncached single_replay. No cached comparison can accept an outer proof leaf.
"""
from fractions import Fraction as Q
from math import cos,sin,pi,hypot
import r30_center as H

ORIGINAL=H.adaptive_center

def adaptive_center(box,maxiter=12):
    poly=[(-.35,-.35),(.35,-.35),(.35,.35),(-.35,.35)]
    h=(box[0]+box[1])*pi/H.T;d=(box[2]+box[3])/(2*H.RS)
    x,y=.8*d,.5*h
    n=0;seen=set();cert={};failed_at={}
    def scan(center,budget=1200):
        nonlocal n
        stack=[(-H.T//2,H.T//2)]
        evaluations=0
        while stack and evaluations<budget:
            l,u=stack.pop();key=(l,u)
            Z=H.radius_bound(box,1,center,l,u)
            if key in cert and Z<=cert[key]:
                # The earlier proof used the same cell and a larger radial cap.
                continue
            evaluations+=1;n+=1
            if key in failed_at and Z>=failed_at[key]:
                # Heuristic only: avoid retrying an unsuccessful broad
                # enclosure. We still visit its children and replay winners.
                z=Q(0)
            else:
                v=H.envelope_at(box,l,u,Z)
                if v is None or H.maxscore(v)>0:
                    cert[key]=max(cert.get(key,Z),Z)
                    continue
                failed_at[key]=min(failed_at.get(key,Z),Z)
                z=Q(0)
            if u-l<=1:return False,(l,u)
            m=(l+u)//2;stack.extend([(m,u),(l,m)])
        return (not stack),None
    for _ in range(maxiter):
        center=(Q(round(x*1000000),1000000),Q(round(y*1000000),1000000))
        if center in seen or sum(t*t for t in center)>=H.R*H.R:break
        seen.add(center)
        ok,failed=scan(center)
        if ok:
            # Trust only the original full exact replay, not this cache.
            ok,c,m=H.single_replay(box,center,1);n+=c
            if ok:return center,n,m
            # A replay mismatch is a search failure, never a proof.
            break
        if failed is None:break
        l,u=failed;key=(l,u)
        lo=int(H.A0*H.RS)-1;hi=int((H.R+Q(1,2))*H.RS)
        if key in cert:lo=max(lo,int(cert[key]*H.RS))
        if key in failed_at:hi=min(hi,H.ceil(failed_at[key]*H.RS))
        for _ in range(13):
            if hi-lo<=1:break
            mid=(lo+hi)//2;z=Q(mid,H.RS)
            v=H.envelope_at(box,l,u,z);n+=1
            if v is None or H.maxscore(v)>0:
                lo=mid;cert[key]=max(cert.get(key,z),z)
            else:
                hi=mid;failed_at[key]=min(failed_at.get(key,z),z)
        t=(l+u)*pi/H.T;z=lo/H.RS
        px,py=z*cos(t),z*sin(t)
        nx,ny=px-float(center[0]),py-float(center[1]);norm=hypot(nx,ny)
        if norm<1e-8:break
        nx/=norm;ny/=norm
        cap=nx*px+ny*py-float(H.R)-.001
        out=[]
        for a,b in zip(poly,poly[1:]+poly[:1]):
            fa=nx*a[0]+ny*a[1]-cap;fb=nx*b[0]+ny*b[1]-cap
            if fa<=0:out.append(a)
            if (fa<0<fb) or (fb<0<fa):
                v=fa/(fa-fb)
                out.append((a[0]+v*(b[0]-a[0]),a[1]+v*(b[1]-a[1])))
        poly=out
        if not poly:break
        x=sum(a for a,b in poly)/len(poly);y=sum(b for a,b in poly)/len(poly)
    return None,n,None

def install():
    H.adaptive_center=adaptive_center
