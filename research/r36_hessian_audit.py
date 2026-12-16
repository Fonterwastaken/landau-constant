#!/usr/bin/env python3
"""Independent pure-Fraction verification of R36 directional regression values."""
from fractions import Fraction as Q
from math import isqrt

def log_interval(x):
    assert Q(1,2)<=x<=2
    z=(x-1)/(x+1);n=24
    v=2*sum((z**(2*j+1)/Q(2*j+1) for j in range(n)),Q(0))
    err=2*abs(z)**(2*n+1)/((2*n+1)*(1-z*z))
    return v-err,v+err

p={3:Q(1,24),4:Q(2893,64000),
   5:(Q(7,30)+Q(3966,5000))/32,
   6:(Q(5,12)*Q(2893,1000)+Q(4721,6000))/64}

def cap(a):
    best=Q(-1);bt=None
    for n in range(1,24):
        t=Q(n,100);d=a-t
        if d>=1:continue
        l,h=log_interval(d);H=d*(1-l)
        if H>=1:continue
        _,logH=log_interval(H)
        G=t/2+sum((v*t**k for k,v in p.items()),Q(0))+t**7/(1-t)
        U=2*(sum((k*v*t**(k-1) for k,v in p.items()),Q(0))+t**6*(7-6*t)/(1-t)**2)
        assert G<1
        lo,_=log_interval(1-G*G)
        b=4*(-logH+lo-(U-6*p[3]*t*t)-U*U/2)/(t*t)
        if b>best:best=b;bt=t
    return Q(best.numerator*10**6//best.denominator,10**6),bt

def main():
    rows=[]
    for a,v in [(Q(1601,1600),907252),(Q(401,400),802366),
                (Q(201,200),703149),(Q(101,100),544950),
                (Q(51,50),287244),(Q(103,100),69533),(Q(26,25),-124133)]:
        l,t=cap(a);assert l>=Q(v,10**6)
        rows.append((str(a),str(l),str(t)))
    l,_=cap(Q(401,400));m,_=cap(Q(101,100))
    z=(1-l*l)*(1-m*m);scale=10**12
    upper=Q(isqrt((z*scale*scale).numerator//(z*scale*scale).denominator)+1,scale)
    threshold=l*m-upper
    assert threshold>Q(-63176,10**6)
    # Check the sharper cone algebra at the rational cosine lower bound:
    c=Q(191,200);k=(1-c)/(1+c)
    assert 0<k<Q(231,10000)
    print('R36 INDEPENDENT HESSIAN AUDIT PASS',rows,'two_point_threshold',str(threshold),flush=True)

if __name__=='__main__':main()
