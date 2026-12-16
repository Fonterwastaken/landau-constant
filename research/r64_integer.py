"""Integer outward projection and radial bounds for constant probes.
Search only: successful certificates require replay with the stable engine.
"""
from functools import lru_cache
from math import isqrt
from fractions import Fraction as Q

def install(H):
 orig=H.point; S=H.S;RS=H.RS;T=H.T
 def ceildiv(a,b):return -(-a//b)
 r=H.R*RS;a=H.A0*RS
 H.req(r.denominator==a.denominator==1,'integer radial units');r=int(r);a=int(a)
 eps=H.ceil(Q((H.cv(H.SEP)/H.TAU*T).h,S))
 C=[(z.l,z.h) for z in (H.B['cosp'](j) for j in range(T))]
 @lru_cache(maxsize=16384)
 def cosint(l,u):
  x,y=C[l%T],C[u%T];lo=min(x[0],y[0]);hi=max(x[1],y[1])
  if (u-T//2)//T>=-((-(l-T//2))//T):lo=-S
  if u//T>=-((-l)//T):hi=S
  return lo,hi
 def hi(x,c):return x*(c[1] if x>=0 else c[0])
 def lo(x,c):return x*(c[0] if x>=0 else c[1])
 @lru_cache(maxsize=65536)
 def Z(c,l,u):
  X,Y=c;cs=cosint(l,u);sn=cosint(l-T//4,u-T//4)
  p=hi(X,cs)+hi(Y,sn)
  dl=lo(-X,sn)+lo(Y,cs);du=hi(-X,sn)+hi(Y,cs)
  if dl>=0 or du<=0:
   t=u if dl>=0 else l;p=min(p,hi(X,C[t%T])+hi(Y,C[(t-T//4)%T]))
  p=ceildiv(p,S);v=r*r-X*X-Y*Y+p*p
  H.req(v>=0 and X*X+Y*Y<r*r,'constant inside disk');q=isqrt(v)
  return min(2*r,p+q+(q*q<v))
 @lru_cache(maxsize=8192)
 def caps(box):
  p,q=H.endpoint_caps(box);return H.ceil(p*RS),H.ceil(q*RS)
 def point(box,side,probe,l,u):
  if not isinstance(probe,tuple) or isinstance(probe[0],tuple):return orig(box,side,probe,l,u)
  xy=tuple(x*RS for x in probe)
  if any(t.denominator!=1 for t in xy):return orig(box,side,probe,l,u)
  z=Z(tuple(map(int,xy)),l,u);hl,hh,dl,dh=box;p,q=caps(box)
  if z<a:return None
  x=l-(T//2+hh);y=u-(T//2+hl)
  near=any(x<=k*T+eps and y>=k*T-eps for k in range(-2,3))
  if near:p=min(p,z+2*dh);q=min(q,z)
  else:
   if z<a+2*dl:return None
   p=min(p,z);q=min(q,z-2*dl)
  if min(p,q,z)<a:return None
  return H.profiles(box,p,q,(z,l,u))
 H.point=point
 return orig,point
