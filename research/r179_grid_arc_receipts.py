#!/usr/bin/env python3
"""R179: independent rational certification of the original R36 grid arcs.

The archived endpoint table is recovered by the original exact fixed-point
routine. Independently generated Taylor intervals enclose the true sine
and cosine by the bounds in TrigReflection; exact axis values are used
when the geometry requires a sharp endpoint. No floating point is used.
"""
from fractions import Fraction as Q
from math import factorial
from functools import lru_cache
from pathlib import Path
import argparse, json

from r21_gu_cover import T, FS, CS, TAU, lower, upper, cosp

PIQ=Q(3141592653589793238465,10**21)
PI_LO=Q(314159265358979323846,10**20)
EPS=Q(1,10**15)
SCALE=10**15

def req(c,msg):
    if not c: raise ValueError(msg)

def floor(q): return q.numerator//q.denominator
def ceil(q): return -floor(-q)

@lru_cache(None)
def endpoint(t):
    a=Q(2*t,T)
    shift=floor(a+Q(1,2))
    q=a-shift
    turns,flip=divmod(shift,2)
    req(abs(q)<=Q(1,2) and a==q+2*turns+flip,"angle identity")
    x=PIQ*q
    c=sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(12))
    s=sum((-1)**k*x**(2*k+1)/factorial(2*k+1) for k in range(12))
    if flip: c,s=-c,-s
    def bounds(z):return Q(floor((z-EPS)*SCALE),SCALE),Q(ceil((z+EPS)*SCALE),SCALE)
    cl,cu=bounds(c);sl,su=bounds(s)
    return dict(q=q,turns=turns,flip=bool(flip),cl=cl,cu=cu,sl=sl,su=su)

def arc(i,j,old):
    a=(j*i)%T;b=(j*(i+1))%T
    sa=(a-T//4)%T;sb=(b-T//4)%T
    cl=(old[sb][0]-old[sa][1])/j;cu=(old[sb][1]-old[sa][0])/j
    sl=(old[a][0]-old[b][1])/j;su=(old[a][1]-old[b][0])/j
    e,f=endpoint(j*i),endpoint(j*(i+1))
    req(cl<=(f["sl"]-e["su"])/j and (f["su"]-e["sl"])/j<=cu,("cos arc",i,j))
    req(sl<=(e["cl"]-f["cu"])/j and (e["cu"]-f["cl"])/j<=su,("sin arc",i,j))
    return dict(cl=cl,cu=cu,sl=sl,su=su)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--output",type=Path)
    args=p.parse_args()
    req(T==4096 and FS==10**9 and CS==10**6,"R36 grid identity")
    old=[(Q(max(-FS,lower(cosp(t),FS)),FS),Q(min(FS,upper(cosp(t),FS)),FS)) for t in range(T)]
    geom=[]
    for t,(l,h) in enumerate(old):
        e=endpoint(t);a,b=e["cl"],e["cu"]
        if t%(T//4)==0:
            a=b=Q([1,0,-1,0][t//(T//4)])
        req(l<=a<=b<=h,("archived endpoint",t))
        g=Q(max(-CS,lower(cosp(t),CS)),CS)
        req(g<=a,("geometry cosine",t))
        geom.append(g)
    w=Q(lower(TAU,FS),T*FS)
    req(w<=2*PI_LO/T,"panel length")
    arcs=[[arc(i,j,old) for i in range(T)] for j in (1,2,3)]
    print("R179 endpoints 4096/4096; geometry 4096/4096; arcs 12288/12288 PASS")
    if args.output:
        # Store all endpoint identities including unwrapped phases up to 6*pi.
        data=dict(T=T,FS=FS,CS=CS,w=w,geometry=geom,
                  endpoints=[endpoint(t) for t in range(3*T+1)],arcs=arcs)
        args.output.write_text(json.dumps(data,default=str,separators=(",",":"))+"\n")

if __name__=="__main__":main()
