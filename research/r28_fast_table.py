"""Vectorised outward integer enclosure of clipped cusp profiles.
Every acceptance operation is integer. Scale P=10**9; arrays are int64.
"""
from fractions import Fraction as Q
from math import isqrt
import numpy as np
P=10**9
def require(c,m):
    if not c:raise ValueError(m)
def up(a,b):return (a+b-1)//b
def unit_neglog(x):
    require(np.all((x>=P//2)&(x<=P)), 'log unit')
    a=(P-x)*P; b=P+x
    t=a//b; T=up(a,b)
    t2=t*t//P; T2=up(T*T,P)
    p=t.copy(); q=T.copy(); lo=np.zeros_like(x); hi=np.zeros_like(x)
    for j in range(16):
        lo+=p//(2*j+1);hi+=up(q,2*j+1)
        p=p*t2//P;q=up(q*T2,P)
    require(Q(2,33*3**33)/Q(8,9)<Q(1,P),'series tail')
    return 2*lo,2*hi+1
L2,H2=(int(a[0]) for a in unit_neglog(np.array([P//2],dtype=np.int64)))
def neglog(x):
    require(np.all((x>0)&(x<=P)), 'log range')
    v=x.copy();k=np.zeros_like(v)
    while np.any(v<P//2):
        mask=v<P//2;v[mask]*=2;k[mask]+=1
    lo,hi=unit_neglog(v)
    return lo+k*L2,hi+k*H2
def table(A,r,K,cap,DS=65536,BS=10**8):
    require(0<r<A and Q(1,20)<A-r<1 and 0<K<Q(1,20) and cap>0,'parameters')
    require(type(DS) is int and 0<DS<=2**20 and type(BS) is int and 0<BS<=P,'scales')
    require(P%BS==0,'output scale')
    dmin=A-r
    nmin=(P*dmin).numerator//(P*dmin).denominator
    nmax=up((P*dmin).numerator,(P*dmin).denominator)
    d0=np.fromiter((isqrt(P*P*i//DS) for i in range(DS+1)),dtype=np.int64,count=DS+1)
    dl=np.maximum(d0,nmin);dh=np.minimum(P,np.maximum(d0+1,nmax))
    l0,l1=neglog(dl);h0,h1=neglog(dh)
    require(np.all(P+l1<=5*P) and np.all(P+h1<=5*P),'log magnitude')
    Hlo=dl*(P+l0)//P;Hhi=np.minimum(P,up(dh*(P+h1),P))
    require(np.all((Hlo>=P//10)&(Hlo<=Hhi)&(Hhi<=P)),'H bounds')
    qlog,_=neglog(Hhi)
    h2=Hlo*Hlo//P; inv=up(P*P,h2)-P
    kk=up((K*P).numerator,(K*P).denominator)
    require(int(inv.max())*kk+P-1<2**63,'penalty overflow')
    qlo=qlog-up(inv*kk,P)
    capi=int(cap*BS)
    arr=np.maximum(0,np.minimum(capi,qlo//(P//BS)))
    arr[-1]=0
    return arr
