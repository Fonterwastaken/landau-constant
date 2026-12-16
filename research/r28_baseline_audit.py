#!/usr/bin/env python3
"""Independent exact analytic upper bounds used by R23. No third-party deps."""
from fractions import Fraction as Q

def require(c, label):
    if not c: raise ValueError(label)

def neglog_unit_upper(x):
    require(Q(1,2)<=x<=1,'unit log')
    t=(1-x)/(1+x)
    return 2*sum((t**(2*k+1)/Q(2*k+1) for k in range(32)),Q(0))+2*t**65/(65*(1-t*t))

def neglog_upper(x):
    require(0<x<=1,'log argument')
    k=0
    while x<Q(1,2): x*=2;k+=1
    return neglog_unit_upper(x)+k*neglog_unit_upper(Q(1,2))

def atan_bounds(z):
    require(0<z<1,'atan')
    a=sum(((-1)**k*z**(2*k+1)/Q(2*k+1) for k in range(12)),Q(0))
    return a,a+z**25/25

def pi_bounds():
    a,b=atan_bounds(Q(1,5));c,d=atan_bounds(Q(1,239))
    return 16*a-4*d,16*b-4*c

def verify():
    for n,s,cap in [(3,Q(3,4),4),(4,Q(17,20),5),(5,Q(17,20),6)]:
        require(2*neglog_upper(1-s*s)<cap*s**n,'Fourier coefficient')
    r=Q(23,25);M=30;K=r*r/(4*M);x=r*r/4;U=1-x
    p=[Q(0),Q(1,2),Q(0),Q(1,24),Q(1,16),Q(1,25),Q(21,500)]
    powers=[Q(1)]+[Q(0)]*6;E=[Q(0)]*3
    require(7*(7-2)>=M,'negative tail')
    for k in range(1,5):
        powers=[sum((p[i]*powers[n-i] for i in range(n+1)),Q(0)) for n in range(7)]
        for n in range(k+2,7):
            for j in (1,2):
                d=1-Q(n*n,M)+(abs(M-n*(n+j))+(abs(M-n*(n-j)) if n-j>=k+2 else 0))/Q(2*M)
                E[j]+=max(d,Q(0))*r**(2*n)*powers[n]**2/k
    B=neglog_upper(U)-K*(U**-2-1)
    S=x/U-(x*(1+x)/U**3+2*x/U**2)/M
    _,pi_hi=pi_bounds()
    u1=2*pi_hi*(B+E[1]);u2=2*pi_hi*(B+E[2]+r*r/8+r*r*abs(S)/12)
    require(0<u1<Q(1491,1000) and 0<u2<Q(1127,500),'R23 energy caps')
    print('R28 INDEPENDENT ENERGY PASS',float(u1),float(u2))
    return u1,u2
if __name__=='__main__':verify()
