#!/usr/bin/env python3
"""R17: exact certificates for the angular Dirichlet comparison.
No floating point in acceptance tests. C=.51537 is conditional on R16.
Uses R15 outward intervals for log, sqrt and exp; rational cos and I0.
"""
from fractions import Fraction as Q
from pathlib import Path
import argparse,json
from c57b_r15_pde import I,S,cv,log,exp

def atan(n):return sum(Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(12))
PI_LO=16*atan(5)-4*(atan(239)+Q(1,25*239**25))
PI_HI=16*(atan(5)+Q(1,25*5**25))-4*atan(239)
assert Q(314159,100000)<PI_LO<PI_HI<Q(22,7)

def cos_bounds(t):
    assert 0<=t<=Q(1,2)
    x=cv(PI_HI*t);y=cv(PI_LO*t)
    def series(v,n):
        p=cv(1);total=p
        for k in range(1,n+1):
            p=p*v*v/((2*k-1)*2*k)
            total=total-p if k%2 else total+p
        return total
    return I(series(x,9).l,series(y,10).h)

def boundary(C,r,D,V,t):
    R=1/(2*C)
    d=(cv(D*D+r*r)-2*D*r*cos_bounds(t)).sqrt()
    assert d.l>0
    def value(x):
        x=Q(x,S)
        if x>=R:return cv(0)
        a=log(cv(R/x));b=a-log(1+a)
        return I(max(0,min(cv(V).l,b.l)),max(0,min(cv(V).h,b.h)))
    return I(value(d.h).l,value(d.l).h)

def integral(C,r,D,V,g,N):
    if g==0:return cv(0),0
    step=g/N;v0=boundary(C,r,D,V,Q(0));vn=boundary(C,r,D,V,g)
    total=cv(0)
    for i in range(1,N):total+=boundary(C,r,D,V,step*i)
    return I(((total+vn)*step).l,((total+v0)*step).h),N+1

def bessel(K,r):
    x=K*r*r/4;p=Q(1);b=p
    for n in range(1,16):p*=x/(n*n);b+=p
    tail=p*x/(16*16);ratio=x/(17*17);assert ratio<1
    return I(cv(b).l,cv(b+tail/(1-ratio)).h)

def certify(C,r,D,V,cap,threshold,N=600):
    assert 0<r<D and 0<V<=Q(1,2) and 0<cap<=Q(1,2)
    A=4*C*C;K=Q((A*(exp(cv(2*V))-1)/V).h,S)
    assert K>0
    m=int(1/cap);rem=1-m*cap
    J,n=integral(C,r,D,V,cap,N);J2,n2=integral(C,r,D,V,rem,N)
    B=m*J+J2;Bess=bessel(K,r)
    w=(B+A/K)/Bess-A/K
    lower=C*Q(exp(cv(max(Q(0),Q(w.l,S)))).l,S)
    upper=C*Q(exp(cv(max(Q(0),Q(w.h,S)))).h,S)
    if threshold is not None:assert lower>=threshold,(C,D,cap,lower,threshold)
    return {'baseline':str(C),'disk_radius':str(r),'point_radius_max':str(D),'cap_degrees':str(cap*360),'boundary_cap':str(V),'K':str(K),'mean_lower':str(Q(B.l,S)),'mean_upper':str(Q(B.h,S)),'comparison_log_lower':str(Q(w.l,S)),'comparison_log_upper':str(Q(w.h,S)),'density_lower':str(lower),'density_lower_decimal':float(lower),'comparison_upper_decimal':float(upper),'target':str(threshold) if threshold else None,'quadrature_evaluations':n+n2}

def main():
    p=argparse.ArgumentParser();p.add_argument('--output',required=True);a=p.parse_args();assert __debug__
    C=Q(51537,100000);r=Q(7,10);V=Q(2,5)
    cases=[(Q(1,2),Q(1),115,Q(13,25)),(Q(1,2),Q(1),90,Q(533,1000)),(C,Q(1),120,Q(523,1000)),(C,Q(1),140,Q(522,1000)),(C,Q(1),150,Q(13,25)),(C,Q(201,200),145,Q(13,25)),(C,Q(101,100),130,Q(13,25)),(C,Q(1),180,None)]
    rows=[certify(c,r,D,V,Q(g,360),target,1200) for c,D,g,target in cases]
    assert Q(rows[-1]['comparison_log_upper'])<0
    out={'scope':'angular local comparison; not a universal bound; conditional C=.51537 from R16','cases':rows,'total_quadrature_evaluations':sum(x['quadrature_evaluations'] for x in rows)}
    Path(a.output).write_text(json.dumps(out,indent=2));print(json.dumps(out,indent=2))
if __name__=='__main__':main()
