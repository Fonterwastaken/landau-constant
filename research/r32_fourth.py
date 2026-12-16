#!/usr/bin/env python3
"""Fourth-harmonic energy channel, with signed leading-term cancellation."""
from fractions import Fraction as Q
import numpy as np
import r30_center as H
from r27_moment_caps import neglog

BASE_CAPS=H.caps
BASE_SETUP=H.setup
def caps(r,M):
    K,bounds,cap=BASE_CAPS(r,M)
    L3,L4,L5=H.limits();L6=Q(63,10)
    H.req(2*neglog(1-Q(9,10)**2)<L6*Q(9,10)**6,'l6 Fourier cap')
    p=[Q(0),Q(1,2),Q(0),Q(1,24),L3/64,
       (Q(7,30)+L4/5)/32,(Q(5,12)*L3+L5/6)/64,
       (Q(127,630)+Q(41,105)*L4+Q(5,28)*L3**2+L6/7)/128]
    H.req(8*(8-4)>=M,'fourth-harmonic negative tail')
    pw=[Q(1)]+[Q(0)]*7;E=Q(0)
    for k in range(1,6):
        pw=[sum((p[i]*pw[n-i] for i in range(n+1)),Q(0)) for n in range(8)]
        ns=list(range(k+2,8));b={n:r**n*pw[n] for n in ns}
        diag={n:1-Q(n*n,M) for n in ns};equal=Q(0)
        for n in ns:
            w=diag[n]+(abs(M-n*(n+4))+(abs(M-n*(n-4)) if n-4>=k+2 else 0))/Q(2*M)
            equal+=max(w,Q(0))*b[n]**2
        for n in ns:
            m=n+4;w=abs(1-Q(n*m,M))/2
            if m>7:diag[n]+=w
            elif b[n] and b[m]:
                diag[n]+=w*b[m]/b[n];diag[m]+=w*b[n]/b[m]
        unequal=sum((max(diag[n],Q(0))*b[n]**2 for n in ns),Q(0))
        E+=min(equal,unequal)/k
    x=r*r/4;U=1-x
    S=x/U-(x*(1+x)/U**3+4*x/U**2)/M
    Sp=x*x/U**2-(x*(1+4*x+x*x)/U**4+3*x*(1+x)/U**3-4*x/U**2)/M
    # Combine the log derivative and leading g^k cross term BEFORE
    # applying coefficient absolute-value caps.
    A=(5+2*S)*Q(7,960)+(-9+2*Sp)/576
    B=-(5+2*S)/160
    lead=r**4*(abs(A)+abs(B)*L4)
    base=-H.log(H.cv(U))-K*(U**-2-1)
    t4=Q((H.TAU*(base+E+lead)).h,H.S)
    H.req(t4>0,'positive fourth cap')
    return K,bounds+[t4],cap

def setup(*args,**kwargs):
    BASE_SETUP(*args,**kwargs)
    # Construct the exact panel integrals for cos(4u), sin(4u).
    ix=H.IX;T=H.T
    co=[H.B['cosp'](i) for i in range(T)]
    fl=np.array([max(-H.FS,H.lower(v,H.FS)) for v in co],dtype=np.int64)
    fh=np.array([min(H.FS,H.upper(v,H.FS)) for v in co],dtype=np.int64)
    a=4*ix%T;b=4*(ix+1)%T;sa=(a-T//4)%T;sb=(b-T//4)%T
    row=(fl[sb]-fh[sa],fh[sb]-fl[sa],fl[a]-fh[b],fh[a]-fl[b])
    H.FOUR.append(row)
    base=H.lower(H.TAU,H.FS)//T
    for w in (row[0],-row[1],row[2],-row[3]):
        H.WEIGHTS.append((4,np.maximum(0,base+w//4)))
    for r,M,K,lim,table in H.CHANNELS:
        H.req(len(lim)==5,'fourth energy cap')
        H.req(T*int(table.max())*max(int(np.abs(w).max()) for w in row)<2**63,'fourth dot range')
        H.req(T*int(table.max())*max(int(w.max()) for j,w in H.WEIGHTS if j==4)<2**63,'fourth weight range')
        print('R32 FOURTH CAP',str(r),M,str(lim[4]),float(lim[4]),flush=True)
def install():
    H.caps=caps;H.setup=setup
if __name__=='__main__':
    install();H.setup('.525',5,0,400)
