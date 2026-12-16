#!/usr/bin/env python3
"""Independent 10^12 fixed-point clipped-cusp lower table audit.
Uses log range [1,2], 24 atanh terms and split-digit multiplication.
Pointwise comparison with this independently derived lower enclosure
verifies the primary table's lower-bound property.
"""
from fractions import Fraction as Q
from math import isqrt
import numpy as np
import argparse,json
from pathlib import Path
from r28_fast_table import table as primary
from c57b_r15_pde import cv,log,S
P=10**12;B=10**6;BS=10**8
def require(c,m):
    if not c:raise ValueError(m)
def check(x,limit):
    require(bool(np.all((x>=0)&(x<=limit))),'integer operand range')
    return x
def mullo(a,b):
    # a,b in [0,10^15]; no intermediate exceeds 2^63-1.
    a=check(np.asarray(a,dtype=np.int64),10**15);b=check(np.asarray(b,dtype=np.int64),10**15)
    ah,al=np.divmod(a,B);bh,bl=np.divmod(b,B)
    return ah*bh+(ah*bl+al*bh+(al*bl)//B)//B
def mulhi(a,b):return mullo(a,b)+1
def divscale(a,b):
    # floor/ceil(a*P/b), performing two radix-B divisions.
    a=check(np.asarray(a,dtype=np.int64),10**12);b=check(np.asarray(b,dtype=np.int64),3*P)
    require(bool(np.all(b>=P//100)),'positive denominator range')
    q,r=np.divmod(a*B,b);q2,r2=np.divmod(r*B,b)
    return q*B+q2,q*B+q2+(r2!=0)
def log_unit(y):
    require(bool(np.all((P<=y)&(y<=2*P))),'log range [1,2]')
    t,u=divscale(y-P,y+P);t2=mullo(t,t);u2=mulhi(u,u)
    a=t.copy();b=u.copy();lo=np.zeros_like(y);hi=np.zeros_like(y)
    for j in range(24):
        n=2*j+1;lo+=a//n;hi+=(b+n-1)//n
        a=mullo(a,t2);b=mulhi(b,u2)
    require(2*Q(1,3)**49/(49*(1-Q(1,9)))<Q(1,P),'atanh tail')
    return 2*lo,2*hi+1
L2,U2=(int(z[0]) for z in log_unit(np.array([2*P],dtype=np.int64)))
def neglog(x):
    require(bool(np.all((0<x)&(x<=P))),'negative log domain')
    y=x.copy();k=np.zeros_like(y)
    while np.any(y<P):
        mask=y<P;y[mask]*=2;k[mask]+=1
    l,u=log_unit(y)
    return np.maximum(0,k*L2-u),k*U2-l
def independent(A,r,K,cap,DS):
    dmin=A-r
    d0=np.fromiter((isqrt(P*P*i//DS) for i in range(DS+1)),dtype=np.int64,count=DS+1)
    f=dmin*P;nmin=f.numerator//f.denominator;nmax=-(-f.numerator//f.denominator)
    dl=np.maximum(d0,nmin);dh=np.minimum(P,np.maximum(d0+1,nmax))
    l0,l1=neglog(dl);h0,h1=neglog(dh)
    # H(d)=d(1-log d) increases on (0,1].
    Hlo=mullo(dl,P+l0);Hhi=np.minimum(P,mulhi(dh,P+h1))
    require(bool(np.all((P//10<=Hlo)&(Hlo<=Hhi)&(Hhi<=P))),'H enclosure')
    qlog,_=neglog(Hhi);h2=mullo(Hlo,Hlo)
    il,ih=divscale(np.array(P,dtype=np.int64),h2)
    inv=ih-P;kk=-(-(K*P).numerator//(K*P).denominator)
    qlo=qlog-mulhi(inv,kk)
    arr=np.maximum(0,np.minimum(int(cap*BS),qlo//(P//BS)))
    arr[-1]=0
    return arr
def configuration(A,DS):
    count=0;gap=0;rows=[]
    for ratio,M in [(Q(9,10),18),(Q(92,100),24),(Q(92,100),26),(Q(9,10),22),(Q(93,100),28)]:
        r=Q(int(ratio*A*10**6),10**6);K=r*r/(4*M);top=2*A/(A*A-r*r)
        c=log(cv(top))-K*(top*top-1);Hmin=(A-r)*(1-log(cv(A-r)))
        if c.l<=0 or (2*K/Hmin**2).h>=S:continue
        cap=Q(c.l,S);a=primary(A,r,K,cap,DS,BS);b=independent(A,r,K,cap,DS)
        require(bool(np.all(a<=b)),f'primary lower bound exceeded independent enclosure: {A} {r} {M} {int((a-b).max())}')
        count+=len(a);g=int((b-a).max());gap=max(gap,g);rows.append([str(r),M,len(a),g])
    require(count>0,'no channel')
    return dict(A=str(A),DS=DS,entries=count,max_gap_ticks=gap,channels=rows)
def main():
    p=argparse.ArgumentParser();p.add_argument('--slab',type=int,required=True);p.add_argument('--fine',action='store_true');p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    require(0<=a.slab<=20,'slab');rows=[configuration(1+Q(a.slab,400),65536)]
    if a.fine:
        require(a.slab<20,'fine slab')
        rows.extend(configuration(1+Q(4*a.slab+j,1600),131072) for j in range(4))
    d=dict(slab=a.slab,target='263/500',entries=sum(r['entries'] for r in rows),configurations=rows)
    a.output.write_text(json.dumps(d,indent=2));print('R81 TABLE AUDIT PASS',a.slab,d['entries'],flush=True)
if __name__=='__main__':main()
