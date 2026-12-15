#!/usr/bin/env python3
"""Exact rational/fixed-point check for the specific Uyar obstruction F.
No external libraries. Does not prove a universal Landau lower bound."""
from fractions import Fraction as Q
from math import isqrt
N=160
M=4096
S=10**30
r=Q(4,5); s=Q(9,10); center=Q(17,100); target=Q(544,1000)
ns=[-9999000,-38472857,-15099104,-54535768,-8970302,-53185818,-16769972,-50582305,-5188857,-57279651,-14110438,-36870960,-9612579,-55483740,-1932055,-32392162,-14379714,-38105410,-690939,-30984336,-6879692,-28954216,-304156,-21370827,-6398785,-17779931,-3428717,-17038830,7681832,-12806281,-9003189,-10133797,969798,2194953,2393729,-14514467]
p=[Q(0)]+[Q(997*n,10**10) for n in ns]
# Direct majorant on |z|=.9: |P(z²)| <12; e^12 < 3^12.
assert sum(abs(p[k])*s**(2*k) for k in range(1,len(p)))<12
B=3**12
# Cauchy tail for F(z)=sum a[k] z^(2k+1)/(2k+1), F'=exp(P(z²)).
ratio=(r/s)**2
tail=r*B*ratio**(N+1)/(1-ratio)
assert tail<Q(1,10**8)
# Exact formal exponential recurrence.
a=[Q(1)]
for k in range(1,N+1):
    a.append(sum(j*p[j]*a[k-j] for j in range(1,min(k,36)+1))/k)
f=[Q(0)]*(2*N+2)
for k,ak in enumerate(a): f[2*k+1]=ak/(2*k+1)
pz=[Q(0)]*73
for k,pk in enumerate(p): pz[2*k]=pk
# Integer fixed-point polynomial evaluation. Floor rounding error per real
# coordinate <1/S; complex multiplication rounding <2/S in modulus.
def pack(c): return [int(x*S) for x in c]
def ev(cs,x,y):
    u=v=0
    for c in reversed(cs):
        u,v=(u*x-v*y)//S+c,(u*y+v*x)//S
    return u,v
# Evaluation error: |z_approx|<.801; Horner error <=3/S/(1-.801).
# Input perturbation <2/S times max derivative on |z|<=.801.
# For F truncation: <=B/(1-(.801/.9)^2) < 3,000,000.
# For P(z²): direct coefficient sum below gives the derivative bound.
assert Q(B)/(1-(Q(801,1000)/s)**2)<3_000_000
assert sum(2*k*abs(p[k])*Q(801,1000)**(2*k-1) for k in range(1,len(p)))<100
err=Q(1,10**8)+Q(7_000_000,S)
assert Q(3,S)/(1-Q(801,1000))+Q(6_000_000,S)<Q(7_000_000,S)
# Rational parametrization of 4 quadrants, angular spacing <=2/M.
# Every contour point is within source arclength r/M of a sample.
assert sum(2*k*abs(p[k])*r**(2*k) for k in range(1,len(p)))<100
F,P=pack(f),pack(pz)
min_sq=None; max_re=None; top=None
for j in range(M):
    t=Q(j,M); X=r*(1-t*t)/(1+t*t); Y=2*r*t/(1+t*t)
    for X1,Y1 in [(X,Y),(-Y,X),(-X,-Y),(Y,-X)]:
        x,y=int(X1*S),int(Y1*S)
        u,v=ev(F,x,y); re,_=ev(P,x,y)
        sq=u*u+(v-int(center*S))**2
        min_sq=sq if min_sq is None else min(min_sq,sq)
        max_re=re if max_re is None else max(max_re,re)
        if X1==0 and Y1==r: top=v
# Entire contour Re P <= sampled max + input/Horner error + 100/M.
# Prove it is <1.1, so |F'|<13/4 along contour (independent of Bloch claim).
assert Q(max_re,S)+Q(7_000_000,S)+Q(100,M)<Q(11,10)
# Conservative lower bound on distance to center, using source arclength.
sampled=Q(isqrt(min_sq),S)
margin=sampled-err-Q(13,4)*r/M
assert margin>target
# F(iy) purely imaginary, F(0)=0, F(ir) above center.
assert Q(top,S)-err>center
print('samples:',4*M)
print('sampled distance lower bound:',float(sampled))
print('max sampled Re P:',float(Q(max_re,S)))
print('rigorous contour distance lower bound:',float(margin))
print('F(0.8i) imaginary part:',float(Q(top,S)))
print('CERTIFIED: disk centered at 0.17i, radius 0.544 lies in F(D_0.8).')
