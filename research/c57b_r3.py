#!/usr/bin/env python3
"""R3 exact rational primitives. No global coefficient cover has been run.
Complex numbers are pairs of Fractions; polynomial coefficients low to high.
All reported certificates are checked using exact arithmetic (not float).
"""
from fractions import Fraction as Q
from math import ceil
Z=(Q(0),Q(0))
def C(x=0,y=0): return Q(x),Q(y)
def add(a,b): return a[0]+b[0],a[1]+b[1]
def sub(a,b): return a[0]-b[0],a[1]-b[1]
def mul(a,b): return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def scale(a,s): return a[0]*s,a[1]*s
def sq(a): return a[0]**2+a[1]**2
def l1(a): return abs(a[0])+abs(a[1])
def ev(p,z):
    v=Z
    for a in reversed(p): v=add(mul(v,z),a)
    return v
def tail(N,r): return 2*r**(N+1)/(1-r)
def dtail(N,r): return 2*r**N*((N+1)-N*r)/(1-r)**2
def error(N,r,eps): return tail(N,r)+sum(eps[k]*r**k for k in range(3,N+1))
def derror(N,r,eps): return dtail(N,r)+sum(k*eps[k]*r**(k-1) for k in range(3,N+1))
def derivative(p): return [scale(p[k],k) for k in range(1,len(p))]
def reject_sample(p,eps,z,t):
    # t >= |z|; exact necessary Bloch bound at z.
    assert 0<=t<1 and sq(z)<=t*t
    assert len(p)==len(eps) and p[:3]==[Z,C(1),Z] and all(e>=0 for e in eps)
    return sq(ev(derivative(p),z)) > (1/(1-sq(z))+derror(len(p)-1,t,eps))**2

def winding(poly,c):
    w=0
    for a,b in zip(poly,poly[1:]+poly[:1]):
        a,b=sub(a,c),sub(b,c)
        cross=a[0]*b[1]-a[1]*b[0]
        if a[1]<=0<b[1] and cross>0: w+=1
        if b[1]<=0<a[1] and cross<0: w-=1
    return w

def contour(p,eps,r,a,h,c,d,M=32):
    """Certifies B(c,d) in every f(D), for entire coefficient cell.
    Rational samples on a circle; polygon homotopy + Rouche.
    eps[k] bounds |a_k - p_k|; coefficients k<=2 fixed 0,1,0.
    """
    N=len(p)-1
    assert N>=3 and p[:3]==[Z,C(1),Z] and len(eps)==len(p)
    assert all(e>=0 for e in eps) and 0<r<1 and 0<h<=r and d>0 and M>=1
    assert sq(a)<=(r-h)**2
    D=sum(k*l1(p[k])*r**(k-1) for k in range(1,N+1))
    arc=2*h*D/M
    E=error(N,r,eps)
    poly=[]
    for q in range(4):
        for j in range(M):
            t=Q(j,M); u=(1-t*t)/(1+t*t); v=2*t/(1+t*t)
            x,y=[(u,v),(-v,u),(-u,-v),(v,-u)][q]
            poly.append(ev(p,add(a,scale((x,y),h))))
    if min(sq(sub(v,c)) for v in poly)<=(d+E+arc)**2: return False
    return winding(poly,c)>0

def cover(c,R,disks,step):
    """Certify target disk using squares; half diagonal <= step."""
    assert step>0 and R>0
    n=ceil((R+step)/step); count=0
    for i in range(-n,n+1):
        for j in range(-n,n+1):
            q=add(c,C(i*step,j*step))
            if sq(sub(q,c))>(R+step)**2: continue
            count+=1
            if not any(d>step and sq(sub(q,b))<(d-step)**2 for b,d in disks):
                return False,count
    return True,count

def l2_tail_sq(N,r,s):
    assert 0<r<s<1
    return (1/(1-s*s)**2-1)*r**(2*N+2)/((N+1)**2*s**(2*N)*(1-(r/s)**2))
def l2_degree(r,e):
    # Finite rational search, not continuous optimization.
    ss=[r+(1-r)*Q(i,100) for i in range(1,100)]
    lo,hi=2,degree(r,e)
    while hi-lo>1:
        m=(lo+hi)//2
        if any(l2_tail_sq(m,r,s)<=e*e for s in ss): hi=m
        else: lo=m
    assert any(l2_tail_sq(hi,r,s)<=e*e for s in ss)
    return hi
def degree(r,e):
    N=3
    while tail(N,r)>e: N+=1
    return N

def main():
    print('Taylor tail: minimal N for selected r and error')
    for r in [Q(7,10),Q(4,5),Q(9,10),Q(19,20)]:
        print(str(r),*[degree(r,e) for e in [Q(1,100),Q(1,1000),Q(1,10000)]])
    print('L2 tail: certified N using 99 rational auxiliary radii')
    for r in [Q(7,10),Q(4,5),Q(9,10),Q(19,20)]:
        print(str(r),*[l2_degree(r,e) for e in [Q(1,100),Q(1,1000),Q(1,10000)]])
    N=40;r=Q(4,5);p=[Z,C(1),Z]+[Z]*(N-2)
    eps=[Q(0)]*3+[Q(1,100)]*(N-2)
    print('coefficient cell error:',float(error(N,r,eps)))
    assert contour(p,eps,r,Z,r,Z,Q(52,100))
    print('identity-centered full coefficient cell: radius .520 certified')
    # Deliberately use four small circles: no individual target disk has radius .520.
    p[3]=C(Q(1,20)); h=Q(53,100);d=Q(46,100)
    centers=[C(Q(1,4)),C(-Q(1,4)),C(0,Q(1,4)),C(0,-Q(1,4))]
    disks=[]
    for a in centers:
        c=ev(p,a)
        assert contour(p,eps,r,a,h,c,d,M=128)
        disks.append((c,d))
    ok,n=cover(Z,Q(52,100),disks,Q(1,100));assert ok
    print('four-contour cell: .520 certified; checked squares:',n)
    assert not cover(Z,Q(52,100),disks[:1],Q(1,100))[0]
    assert not contour(p,eps,r,Z,Q(1,4),Z,Q(52,100))
    # Reject an impossible coefficient cell, and avoid rejecting identity.
    p[3]=C(2)
    assert reject_sample(p,eps,C(Q(1,2)),Q(1,2))
    p[3]=Z
    assert not reject_sample(p,eps,C(Q(1,2)),Q(1,2))
    print('negative certificate tests: passed (3)')
if __name__=='__main__': main()
