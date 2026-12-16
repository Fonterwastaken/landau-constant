#!/usr/bin/env python3
"""R34: fifth harmonic with signed leading cancellation.
Only rational/outward interval arithmetic in acceptance.
"""
from fractions import Fraction as Q
import numpy as np
import r30_center as H
import r32_fourth as F
from r27_moment_caps import neglog

BASE_SETUP=H.setup

def caps(r,M):
    K,bounds,cap=F.caps(r,M)
    L3,L4,L5=H.limits();L6=Q(63,10);L7=Q(67,10)
    s=Q(47,50)
    H.req(2*neglog(1-s*s)<L7*s**7,'l7 Fourier cap')
    p=[Q(0),Q(1,2),Q(0),Q(1,24),L3/64,
       (Q(7,30)+L4/5)/32,(Q(5,12)*L3+L5/6)/64,
       (Q(127,630)+Q(41,105)*L4+Q(5,28)*L3**2+L6/7)/128,
       (Q(47,80)*L3+Q(3,8)*L5+Q(13,40)*L3*L4+L7/8)/256]
    H.req(9*(9-5)>=M,'fifth-harmonic negative tail')
    pw=[Q(1)]+[Q(0)]*8;E=Q(0)
    for k in range(1,7):
        pw=[sum((p[i]*pw[n-i] for i in range(n+1)),Q(0)) for n in range(9)]
        ns=list(range(k+2,9));b={n:r**n*pw[n] for n in ns}
        diag={n:1-Q(n*n,M) for n in ns};equal=Q(0)
        for n in ns:
            w=diag[n]+(abs(M-n*(n+5))+(abs(M-n*(n-5)) if n-5>=k+2 else 0))/Q(2*M)
            equal+=max(w,Q(0))*b[n]**2
        for n in ns:
            m=n+5;w=abs(1-Q(n*m,M))/2
            if m>8:diag[n]+=w
            elif b[n] and b[m]:
                diag[n]+=w*b[m]/b[n];diag[m]+=w*b[n]/b[m]
        unequal=sum((max(diag[n],Q(0))*b[n]**2 for n in ns),Q(0))
        E+=min(equal,unequal)/k
    x=r*r/4;U=1-x
    S=x/U-(x*(1+x)/U**3+5*x/U**2)/M
    Sp=x*x/U**2-(x*(1+4*x+x*x)/U**4+4*x*(1+x)/U**3-5*x/U**2)/M
    # Mean logarithm: 6*c6-24*c3*c4.
    # Leading cross: 2*S*c6+4*Sp*c3*c4.
    # c6=5*l2*l3/768-l5/384, c3*c4=l2*l3/1536.
    A=(6+2*S)*Q(5,768)+(-24+4*Sp)/1536
    B=-(6+2*S)/384
    lead=r**5*(abs(A)*L3+abs(B)*L5)
    base=-H.log(H.cv(U))-K*(U**-2-1)
    t5=Q((H.TAU*(base+E+lead)).h,H.S)
    H.req(t5>0,'positive fifth cap')
    return K,bounds+[t5],cap

def setup(*args,**kwargs):
    BASE_SETUP(*args,**kwargs)
    ix=H.IX;T=H.T
    co=[H.B['cosp'](i) for i in range(T)]
    fl=np.array([max(-H.FS,H.lower(v,H.FS)) for v in co],dtype=np.int64)
    fh=np.array([min(H.FS,H.upper(v,H.FS)) for v in co],dtype=np.int64)
    base=H.lower(H.TAU,H.FS)//T
    for j in (4,5):
        a=j*ix%T;b=j*(ix+1)%T;sa=(a-T//4)%T;sb=(b-T//4)%T
        row=(fl[sb]-fh[sa],fh[sb]-fl[sa],fl[a]-fh[b],fh[a]-fl[b])
        H.FOUR.append(row)
        for w in (row[0],-row[1],row[2],-row[3]):
            H.WEIGHTS.append((j,np.maximum(0,base+w//j)))
        for r,M,K,lim,table in H.CHANNELS:
            H.req(len(lim)==6,'fifth energy cap')
            H.req(T*int(table.max())*max(int(np.abs(w).max()) for w in row)<2**63,'extra harmonic dot range')
            H.req(T*int(table.max())*max(int(w.max()) for jj,w in H.WEIGHTS if jj==j)<2**63,'extra weight range')
            if j==5:print('R34 FIFTH CAP',str(r),M,str(lim[j]),float(lim[j]),flush=True)

def install():
    H.caps=caps;H.setup=setup

if __name__=='__main__':
    install();H.setup('.525',5,0,400)
