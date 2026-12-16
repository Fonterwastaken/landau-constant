#!/usr/bin/env python3
"""R48 exact constant-probe radial cap, cached across outer rectangles.

For |y|<R the positive ray intersection is
p+sqrt(R^2-|y|^2+p^2), strictly increasing in p=y dot e_theta.
Thus only an upper enclosure of the maximum projection is needed.
All bounds below use the existing outward interval arithmetic.
"""
from functools import lru_cache
from fractions import Fraction as Q

def install(H):
    orig=H.radius_bound
    @lru_cache(maxsize=65536)
    def constant(R,T,center,l,u):
        x,y=center;norm2=x*x+y*y
        H.req(norm2<R*R and l<=u,'constant probe cap')
        cs=H.B['cosint'](l,u);sn=H.B['cosint'](l-T//4,u-T//4)
        proj=x*cs+y*sn
        norm=H.cv(norm2).sqrt()
        top=min(proj.h,norm.h)
        deriv=-x*sn+y*cs
        # If the projection is monotonic throughout the angle cell,
        # its maximum occurs at an endpoint, removing trig dependency.
        if deriv.l>=0 or deriv.h<=0:
            t=u if deriv.l>=0 else l
            top=min(top,(x*H.B['cosp'](t)+y*H.B['cosp'](t-T//4)).h)
        P=Q(top,H.S)
        root=H.cv(R*R-norm2+P*P).sqrt()
        return min(2*R,R+Q(norm.h,H.S),P+Q(root.h,H.S))
    def radius(box,side,probe,l,u):
        if isinstance(probe,tuple):
            center=(probe[0] if side==1 else probe[1]) if isinstance(probe[0],tuple) else probe
            return constant(H.R,H.T,center,l,u)
        return orig(box,side,probe,l,u)
    H.radius_bound=radius
    return constant

if __name__=='__main__':
    import r41_solver as H
    import r40_tail,r41_probe_catalog as A
    r40_tail.install(H);A.install(H);H.setup('.526',5,0,400)
    old=H.radius_bound;cache=install(H);box=(54,55,34098,38108)
    from random import Random
    rng=Random(48);better=0;worst=Q(0)
    for i in range(5000):
        c=(Q(rng.randint(-350,350),1000),Q(rng.randint(-350,350),1000))
        l=rng.randrange(-H.T//2,H.T//2);u=min(H.T//2,l+rng.choice((1,2,4,8,16,32,64,256)))
        a=old(box,1,c,l,u);b=H.radius_bound(box,1,c,l,u)
        better+=b<a;worst=max(worst,a-b)
        # Exact scalar upper bound at both endpoint rays using the same
        # outward projection primitive, independently of derivative logic.
        for t in (l,u):
            p=(c[0]*H.B['cosp'](t)+c[1]*H.B['cosp'](t-H.T//4))
            P=Q(p.l,H.S)
            z=P+Q(H.cv(H.R*H.R-sum(x*x for x in c)+P*P).sqrt().l,H.S)
            H.req(z<=b,'endpoint enclosure')
    print('R48 RADIAL AUDIT',5000,'strictly tighter',better,'max reduction',str(worst),flush=True)
