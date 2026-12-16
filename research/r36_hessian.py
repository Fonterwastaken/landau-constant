#!/usr/bin/env python3
"""R36: near-puncture Hessian constraints and phase-aware j=2 energy.
All acceptance tests use outward intervals and rational/integer arithmetic.
"""
from fractions import Fraction as Q
from functools import lru_cache

def install(H):
    orig_setup=H.setup;orig_score=H.score;orig_profiles=H.profiles
    L3,L4,L5=H.limits()
    p={3:Q(1,24),4:L3/64,5:(Q(7,30)+L4/5)/32,6:(Q(5,12)*L3+L5/6)/64}
    lam=[];current=[None];phase=[]
    def radial_lambda(a):
        best=Q(-1)
        for i in range(1,24):
            t=Q(i,100);d=a-t
            if d>=1:continue
            # |g|<=G, |2g'-1|<=U by the inverse coefficient caps
            # and Cauchy |c_n|<=1 for n>=7 on the unit disk.
            G=t/2+sum((v*t**n for n,v in p.items()),Q(0))+t**7/(1-t)
            U=2*(sum((n*v*t**(n-1) for n,v in p.items()),Q(0))+t**6*(7-6*t)/(1-t)**2)
            Hd=d*(1-H.log(H.cv(d)))
            ell=-H.log(Hd)+H.log(H.cv(1-G*G))-(U-6*p[3]*t*t)-U*U/2
            # log|1+z| <= Re(z)+|z|^2/2; cusp lower bound.
            v=Q((ell*4/(t*t)).l,H.S)
            best=max(best,v)
        return max(Q(-1),min(Q(1),Q(best.numerator*10**6//best.denominator,10**6)))
    def bound(a):
        if a<1:return Q(1)
        i=H.ceil((a-1)*1000)
        return lam[i] if i<len(lam) else Q(-1)
    @lru_cache(maxsize=4096)
    def cos_hi(l,u):
        return Q(H.B['cosint'](l,u).h,H.S)
    @lru_cache(maxsize=4096)
    def threshold(a,b):
        if a+b<=0:return None
        return a*b-Q(H.cv((1-a*a)*(1-b*b)).sqrt().h,H.S)
    def cosdiff(x,y):
        return cos_hi(2*(x[0]-y[1]),2*(x[1]-y[0]))
    def incompatible(box,pmax,qmax,w):
        hl,hh,dl,dh=box
        items=[(bound(pmax),(-hh,-hl)),(bound(qmax),(H.T//2+hl,H.T//2+hh))]
        if w is not None:
            Z,l,u=w;items.append((bound(Z),(l,u)))
        pairs=[];L=sum(x[0] for x in items)
        triple=len(items)==3 and L>0
        for i,(a,x) in enumerate(items):
            for b,y in items[i+1:]:
                v=threshold(a,b)
                if v is None and not triple:continue
                c=cosdiff(x,y)
                if v is not None and c<v:return True
                pairs.append(c)
        # Sum of three directional constraints, squared only if positive.
        if triple and L*L>3+2*sum(pairs):return True
        return False
    @lru_cache(maxsize=4096)
    def phase_cuts(box,r,M,cap):
        hl,hh,dl,dh=box
        pmax,qmax=H.endpoint_caps(box);lp,lq=bound(pmax),bound(qmax)
        if max(lp,lq)<=0:return ()
        x=r*r/4;u=1-x
        S=x/u-(x*(1+x)/u**3+2*x/u**2)/M
        H.req(S>=0,'positive signed j2 coefficient')
        A=Q(H.TAU.l,H.S)*r*r*(3+2*S)/24
        out=[]
        for k,cl,ch,sl,sh in phase:
            support=Q(1)
            for lam0,l,h in ((lq,2*hl,2*hh),(lp,-2*hh,-2*hl)):
                if lam0<=0:continue
                c=cos_hi(k-h,k-l)
                for t in (Q(1,4),Q(1,2),Q(1),Q(2)):
                    z=Q(H.cv(1+t*t+2*t*c).sqrt().h,H.S)-t*lam0
                    support=min(support,z)
            if support>=Q(999,1000):continue
            lim=cap-A*(1-support)
            H.req(lim>0,'positive phase upper cap')
            cut=lim*H.BS*H.FS
            out.append((cl,ch,sl,sh,cut.numerator//cut.denominator,lim))
        return tuple(out)
    def setup(*args,**kwargs):
        orig_setup(*args,**kwargs)
        lam[:]=[radial_lambda(1+Q(i,1000)) for i in range(61)]
        # Additional conservative samples validate the table generation.
        H.req(lam[1]>Q(85,100) and lam[3]>Q(77,100) and lam[10]>Q(54,100),'Hessian regression')
        H.req(all(a>=b for a,b in zip(lam,lam[1:])),'monotone Hessian table')
        phase.clear()
        for k in range(0,H.T,H.T//8):
            c=H.B['cosp'](k);s=H.B['cosp'](k-H.T//4)
            phase.append((k,H.lower(c,H.FS),H.upper(c,H.FS),H.lower(s,H.FS),H.upper(s,H.FS)))
        cos_hi.cache_clear();threshold.cache_clear();phase_cuts.cache_clear()
        print('R36 HESSIAN TABLE',[(i,str(lam[i])) for i in (0,1,3,5,10,20,30,40,60)],flush=True)
    def profiles(box,p,q,v=None):
        current[0]=box
        yield from orig_profiles(box,p,q,v)
    def score(ch,v):
        base=orig_score(ch,v)
        if base>0 or current[0] is None:return base
        r,M,K,lim,_=ch
        cuts=phase_cuts(current[0],r,M,lim[2])
        if not cuts:return base
        # The profile is nonnegative. FOUR stores outward enclosures
        # of the unscaled endpoint integrals (multiply by 1/j).
        a,b,c,d=H.FOUR[1];rl,rh=int(v@a),int(v@b);il,ih=int(v@c),int(v@d)
        J0=int(v.sum())*H.lower(H.TAU,H.FS)//H.T
        for cl,ch,sl,sh,cut,cap in cuts:
            z=min(rl*cl,rl*ch,rh*cl,rh*ch)+min(il*sl,il*sh,ih*sl,ih*sh)
            val=J0+z//(2*H.FS)
            if val>cut:return Q(val,H.BS*H.FS)/cap-1
        return Q(0)
    H.GEOM_FILTER=incompatible;H.setup=setup;H.profiles=profiles;H.score=score
