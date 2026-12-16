#!/usr/bin/env python3
"""R38: simultaneous coefficient-disk constraints for the inverse lift.

All accepting tests are exact integer/rational inequalities. The original
R36 harmonic inequalities and directional Hessian estimates are retained.
"""
from fractions import Fraction as Q
from functools import lru_cache

N=10**6

def disk_halfplanes_feasible(lines, radius=N):
    """Integer lines a*x+b*y>=c, unit disk (or radius/N scaled).
    x,y are real coordinates; a,b,c share a common scale.
    Test nearest feasible point: origin, one active line, two active lines.
    """
    if all(c<=0 for a,b,c in lines):return True
    def good(x,y,d):
        return (x*x+y*y)*N*N<=radius*radius*d*d and all(a*x+b*y>=c*d for a,b,c in lines)
    for a,b,c in lines:
        if c>0 and good(c*a,c*b,a*a+b*b):return True
    for i,(a,b,c) in enumerate(lines):
        for e,f,g in lines[i+1:]:
            d=a*f-b*e
            if not d:continue
            x,y=c*f-b*g,a*g-c*e
            if d<0:x,y,d=-x,-y,-d
            if good(x,y,d):return True
    return False

def disk_line_excluded(A,x,y,r,line):
    a,b,c=line
    q=A*c-a*x-b*y
    return q>0 and q*q>r*r*(a*a+b*b)

def disk_polyhedron_gap(A,x,y,r,lines):
    """Positive normalized squared separation, or zero if compatible.
    The closest feasible point to the center is the center, one
    orthogonal line projection, or a two-line vertex.
    """
    if r<0:return Q(-r,max(1,A))
    if all(a*x+b*y>=c*A for a,b,c in lines):return Q(0)
    best=None
    def candidate(X,Y,D):
        nonlocal best
        if not all(e*X+f*Y>=g*D for e,f,g in lines):return
        dist=Q((A*X-x*D)**2+(A*Y-y*D)**2,D*D)
        best=dist if best is None else min(best,dist)
    for a,b,c in lines:
        n=a*a+b*b;q=c*A-a*x-b*y
        if q>0:candidate(x*n+q*a,y*n+q*b,A*n)
    for i,(a,b,c) in enumerate(lines):
        for e,f,g in lines[i+1:]:
            D=a*f-b*e
            if not D:continue
            X,Y=c*f-b*g,a*g-c*e
            if D<0:X,Y,D=-X,-Y,-D
            candidate(X,Y,D)
    if best is None:return Q(1) # empty polyhedron: exact discrete contradiction
    return max(Q(0),(best-r*r)/max(Q(1),best+r*r))

def disk_polyhedron_feasible(A,x,y,r,lines):
    return disk_polyhedron_gap(A,x,y,r,lines)==0

def two_disks_excluded(a,b):
    A,x,y,r=a;B,u,v,s=b
    return (B*x-A*u)**2+(B*y-A*v)**2>(B*r+A*s)**2

def install(H):
    base_score=H.score
    import r36_hessian
    r36_hessian.install(H)
    orig_setup=H.setup;orig_score=H.score;orig_profiles=H.profiles
    orig_filter=H.GEOM_FILTER
    orig_test=H.test_profiles
    current=[None];telemetry={'line':0,'polyhedron':0,'disk_pair':0,'joint':0}
    p={3:Q(1,24),4:Q(2893,64000),5:(Q(7,30)+Q(3966,5000))/32,
       6:(Q(5,12)*Q(2893,1000)+Q(4721,6000))/64}
    lam=[]
    def radial_lambda(a):
        best=Q(-1)
        for i in range(1,24):
            t=Q(i,100);d=a-t
            if d>=1:continue
            G=t/2+sum((v*t**n for n,v in p.items()),Q(0))+t**7/(1-t)
            U=2*(sum((n*v*t**(n-1) for n,v in p.items()),Q(0))+t**6*(7-6*t)/(1-t)**2)
            Hd=d*(1-H.log(H.cv(d)))
            ell=-H.log(Hd)+H.log(H.cv(1-G*G))-(U-6*p[3]*t*t)-U*U/2
            best=max(best,Q((ell*4/(t*t)).l,H.S))
        return max(-N,min(N,best.numerator*N//best.denominator))
    def bound(a):
        if a<1:return N
        i=H.ceil((a-1)*1600)
        return lam[i] if i<len(lam) else -N
    @lru_cache(maxsize=16384)
    def normal(l,u):
        # Actual double angle differs from midpoint by <=tau*(u-l)/T.
        # Floor each Cartesian component; each error <=2/N (checked).
        k=l+u
        c=H.B['cosp'](k);s=-H.B['cosp'](k-H.T//4)
        a,b=H.lower(c,N),H.lower(s,N)
        H.req(H.upper(c,N)-a<=2 and H.upper(s,N)-b<=2,'normal enclosure')
        loss=H.ceil(Q(H.TAU.h,H.S)*(u-l)*N/H.T)+4
        return a,b,loss
    def line(z,l,u):
        a,b,loss=normal(l,u);return a,b,bound(z)-loss
    @lru_cache(maxsize=8192)
    def lines(box):
        hl,hh,_,_=box;p,q=H.endpoint_caps(box)
        return (line(p,-hh,-hl),line(q,H.T//2+hl,H.T//2+hh))
    @lru_cache(maxsize=8192)
    def energy(r,M,cap):
        x=r*r/4;u=1-x
        S=x/u-(x*(1+x)/u**3+2*x/u**2)/M
        H.req(S>=0,'positive signed j2 coefficient')
        scale=H.BS*H.FS
        A=Q(H.TAU.l,H.S)*r*r*(3+2*S)/24*scale
        return A.numerator//A.denominator,H.ceil(cap*scale)
    def disk(ch,v):
        r,M,K,lim,_=ch;A,C=energy(r,M,lim[2])
        a,b,c,d=H.FOUR[1]
        rl=int(v@a)//2;rh=-(-int(v@b)//2)
        il=int(v@c)//2;ih=-(-int(v@d)//2)
        x=(rl+rh)//2;y=(-il-ih)//2
        err=max(x-rl,rh-x)+max(y+ih,-il-y)
        j0=int(v.sum())*H.lower(H.TAU,H.FS)//H.T
        return A,x,y,C-A-j0+err
    def exclusion(disks,ls):
        for A,x,y,r in disks:
            if r<0:
                telemetry['line']+=1;return Q(-r,max(1,A))
            for a,b,c in ls:
                q=A*c-a*x-b*y;d=r*r*(a*a+b*b)
                if q>0 and q*q>d:
                    telemetry['line']+=1;return Q(q*q-d,max(1,q*q+d))
            gap=disk_polyhedron_gap(A,x,y,r,ls)
            if gap>0:
                telemetry['polyhedron']+=1;return gap
        for i,(A,x,y,r) in enumerate(disks):
            for B,u,v,s in disks[i+1:]:
                q=(B*x-A*u)**2+(B*y-A*v)**2;d=(B*r+A*s)**2
                if q>d:
                    telemetry['disk_pair']+=1;return Q(q-d,max(1,q+d))
        return Q(0)
    def setup(*args,**kwargs):
        orig_setup(*args,**kwargs)
        lam[:]=[radial_lambda(1+Q(i,1600)) for i in range(97)]
        H.req(all(a>=b for a,b in zip(lam,lam[1:])),'fine directional table')
        H.req(lam[4]>=802366 and lam[16]>=544950,'directional regression')
        normal.cache_clear();lines.cache_clear();energy.cache_clear()
        current[0]=None
        print('R38 FINE HESSIAN',[(i,lam[i]) for i in (0,1,4,8,16,32,48,64,96)],flush=True)
    def profiles(box,p,q,v=None):
        current[0]=box
        yield from orig_profiles(box,p,q,v)
    def test_profiles(vs):
        # Cheap ordinary spectral caps first, lazily over the channels.
        # Only if ALL standard tests fail, construct the coupled disks.
        out=[]
        for ch,v in zip(H.CHANNELS,vs):
            z=base_score(ch,v)
            if z>0:return z,None
            out.append(v)
        H.req(len(out)==len(H.CHANNELS),'complete profile vector')
        if current[0] is not None:
            ls=lines(current[0]);disks=[]
            for ch,v in zip(H.CHANNELS,out):
                ds=disk(ch,v)
                gap=exclusion(disks+[ds],ls)
                if gap>0:return gap,None
                disks.append(ds)
            # Preserve the older phase-specific inequalities as a fallback.
            for ch,v in zip(H.CHANNELS,out):
                z=orig_score(ch,v)
                if z>0:return z,None
        return Q(0),out
    def filt(box,p,q,w):
        hl,hh,_,_=box
        ls=[line(p,-hh,-hl),line(q,H.T//2+hl,H.T//2+hh)]
        if w is not None:ls.append(line(*w))
        return not disk_halfplanes_feasible(ls) or orig_filter(box,p,q,w)
    def joint(box,probe,A,C,vs):
        # Each family spans a closed angle interval. Use the widest
        # radius bound and weakest midpoint directional constraint.
        ls=list(lines(box))
        for side,items in ((1,A),(-1,C)):
            l,u=items[0][0],items[-1][1]
            Z=H.radius_bound(box,side,probe,l,u)
            ls.append(line(Z,l,u))
        if not disk_halfplanes_feasible(ls):
            telemetry['joint']+=1;return True
        ds=[disk(ch,v) for ch,v in zip(H.CHANNELS,vs)]
        if exclusion(ds,ls):
            telemetry['joint']+=1;return True
        return False
    H.setup=setup;H.profiles=profiles;H.test_profiles=test_profiles
    H.GEOM_FILTER=filt;H.JOINT_FILTER=joint;H.DISK_TELEMETRY=telemetry

if __name__=='__main__':
    assert disk_halfplanes_feasible([(N,0,N//2),(0,N,N//2)])
    assert not disk_halfplanes_feasible([(N,0,9*N//10),(0,N,9*N//10)])
    assert not disk_halfplanes_feasible([(N,0,1),(-N,0,1)])
    assert disk_halfplanes_feasible([(N,0,N),(0,N,0)])
    assert disk_line_excluded(100,0,0,20,(N,0,N//2))
    assert two_disks_excluded((10,0,0,2),(10,5,0,2))
    assert not disk_polyhedron_feasible(10,0,0,7,[(N,0,N*6//10),(0,N,N*6//10)])
    assert disk_polyhedron_feasible(10,0,0,9,[(N,0,N*6//10),(0,N,N*6//10)])
    print('R38 integer geometry unit checks PASS')
