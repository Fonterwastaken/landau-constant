#!/usr/bin/env python3
"""Exact interval certificate for a cusp metric on the equilateral punctured torus.
Only standard library. No floating-point numbers enter the proof.
The result concerns the triangular lattice, NOT a global Landau lower bound.
"""
from fractions import Fraction as Q
from math import isqrt, factorial
from functools import lru_cache
import argparse,json,hashlib,time
from pathlib import Path
S=10**18

def up(a,b):return -((-a)//b)
class I:
 __slots__=('l','h')
 def __init__(self,l,h):assert l<=h;self.l=l;self.h=h
 @staticmethod
 def rat(x):
  x=Q(x);return I(x.numerator*S//x.denominator,up(x.numerator*S,x.denominator))
 def __add__(a,b):
  b=cv(b);return I(a.l+b.l,a.h+b.h)
 __radd__=__add__
 def __neg__(a):return I(-a.h,-a.l)
 def __sub__(a,b):return a+-cv(b)
 def __rsub__(a,b):return cv(b)+-a
 def __mul__(a,b):
  b=cv(b);v=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h];return I(min(v)//S,up(max(v),S))
 __rmul__=__mul__
 def __truediv__(a,b):
  b=cv(b);assert b.l*b.h>0
  return a*I(S*S//b.h,up(S*S,b.l))
 def __rtruediv__(a,b):return cv(b)/a
 def __pow__(a,n):
  assert type(n)==int and n>=0
  if n==0:return cv(1)
  if n==1:return a
  if n%2==0:
   v=a**(n//2);m=0 if v.l<=0<=v.h else min(v.l*v.l,v.h*v.h);return I(m//S,up(max(v.l*v.l,v.h*v.h),S))
  return a*(a**(n-1))
 def sqrt(a):
  assert a.l>=0;l=isqrt(a.l*S);h=isqrt(a.h*S);return I(l,h+(h*h<a.h*S))
 def __repr__(a):return f'[{a.l},{a.h}]/{S}'
def cv(x):return x if isinstance(x,I) else I.rat(x)
def hull(l,h):return I(cv(l).l,cv(h).h)
def intersect(a,b):return I(max(a.l,b.l),min(a.h,b.h))
def poly(c,t):
 p=cv(0)
 for x in reversed(c):p=p*t+x
 return p
def der(c):return [i*x for i,x in enumerate(c) if i]
# log on [1,2] via atanh expansion through x^39, remainder bounded by geometric series.
def log_unit(x):
 assert x.l>=S and x.h<=2*S
 t=(x-1)/(x+1);p=t;u=t*t;total=cv(0)
 for j in range(20):total+=p/(2*j+1);p=p*u
 err=(2*p/(41*(1-u))).h
 return 2*total+I(0,err)
LN2=log_unit(cv(2))
@lru_cache(maxsize=65536)
def logpoint(x):
 assert x>0;k=0;y=Q(x,S)
 while y>2:y/=2;k+=1
 while y<1:y*=2;k-=1
 return log_unit(cv(y))+k*LN2
def log(x):return I(logpoint(x.l).l,logpoint(x.h).h)
def exp_point(x):
 # Positive argument <=1: remainder <=2 times first omitted term.
 if x<0:return 1/exp_point(-x)
 assert x<=S
 t=I(x,x);p=cv(1);total=p
 for n in range(1,21):p=p*t/n;total+=p
 return total+I(0,(2*p*t/21).h)
def exp(x):return I(exp_point(x.l).l,exp_point(x.h).h)
L0=Q(29,10)
# P(t,q) = P0(t)+q P1(t)+q^2 P2(t), rounded from a numerical proposal.
COEFF=[[0,68070,9651,9468,-15336,11297],[7220,7602,2193,23828],[125,31]]
C=[[Q(c,10**6) for c in row] for row in COEFF]
H=Q(9,2);DM=Q(27,8)
# Target curvature residual M: lambda = (k sqrt(M)/2)/(sqrt(h)*L)*exp(P).
M=Q(5,2); UPPER=Q(131,50)
KLO=4*Q(314159,100000)/3
DENSITY=Q(269,500)

def feasible_D(h):
 # Two equal variables at interior extrema of the cubic root parameter;
 # boundary a=0 implies D=0; a=2 forces h=4. See analytic derivation.
 d=((H-h)/2);d=I(max(0,d.l),max(0,d.h)).sqrt()
 am=Q(3,2)-d;ap=Q(3,2)+d
 U=am**2*(h-2*am);V=ap**2*(h-2*ap)
 lo=max(0,V.l) if h.l>4*S else 0
 hi=min((h**3/27).h,max(0,U.h))
 return I(lo,hi)

def quantities(h,D):
 # physical derivatives divided by k^2, k=4*pi/3
 u=h/H;t=1-u;q=D/DM-u**3
 # no division by h, so also usable in the cusp region
 gh=3*h-Q(3,4)*h**2+D/2
 dh=3-h;dd=h**2/4-Q(7,2)*D
 cross=D*(9-2*h);gd=D*(h**2/2-3*D)
 dt=-dh/H;gt=gh/H**2
 dq=dd/DM-3*u**2*dh/H-6*u*gh/H**2
 tq=-cross/(H*DM)+3*u**2*gh/H**2
 gq=gd/DM**2+9*u**4*gh/H**2-6*u**2*cross/(H*DM)
 P0,P1,P2=[poly(c,t) for c in C];P=P0+q*P1+q*q*P2
 pt=poly(der(C[0]),t)+q*poly(der(C[1]),t)+q*q*poly(der(C[2]),t)
 pq=P1+2*q*P2
 ptt=poly(der(der(C[0])),t)+q*poly(der(der(C[1])),t)+q*q*poly(der(der(C[2])),t)
 ptq=poly(der(C[1]),t)+2*q*poly(der(C[2]),t)
 pqq=2*P2
 lap=pt*dt+pq*dq+ptt*gt+2*ptq*tq+pqq*gq
 return P,lap

def residual(h,D):
 L=L0+log(H/h);T=L*L/2-L
 g=3-Q(3,4)*h+D/(2*h)
 P,lap=quantities(h,D)
 a=T*(h/4+D/(2*h))+g+h*L*L*lap;e=exp(2*P)
 return a-M*e,UPPER*e-a,KLO**2*M*e/4-DENSITY**2*h*L*L

def cusp(eps):
 h=hull(0,eps);D=hull(0,eps**3/27);P,lap=quantities(h,D)
 # h L^2 is increasing when L>2. The omitted T*(h/4+D/2h) is nonnegative.
 L=L0+log(cv(H/eps));assert L.l>2*S
 hl2=I(0,(cv(eps)*L*L).h);penalty=hl2*lap
 base=hull(3-Q(3,4)*eps,3+eps**2/54)+hl2*hull(0,(Q(1,4)+eps/54)/2)+penalty
 e=exp(2*P);low=base-M*e;high=UPPER*e-base
 assert low.l>0 and high.l>0,('cusp',low,high,P,lap)
 assert (UPPER*exp(2*cv(sum(C[0])))).l>3*S
 density=KLO**2*M*e/4-DENSITY**2*hl2
 assert density.l>0
 return min(low.l,high.l,density.l)

def verify(eps,maxdepth):
 # Parametrize D by a rectangle, intersect each h-slab with the proved feasible range.
 c=cusp(eps);pending=[(hull(eps,4),hull(0,DM),0),(hull(4,H),hull(0,DM),0)];n=0;lowest=c;depth=0
 while pending:
  h,D,j=pending.pop();poss=feasible_D(h)
  if D.h<poss.l or D.l>poss.h:continue
  D=intersect(D,poss);vals=residual(h,D);val=I(min(v.l for v in vals),min(v.h for v in vals));n+=1;depth=max(depth,j)
  if n%10000==0:print("cells",n,"pending",len(pending),"depth",depth,flush=True)
  if val.l>=0:lowest=min(lowest,val.l);continue
  assert val.h>=0,('counterexample to interval proposal',h,D,val)
  assert j<maxdepth,('unresolved',h,D,val)
  # Prefer h near cusp; otherwise split normalized widths.
  if (h.h-h.l)*S//max(h.l,S//10) >= (D.h-D.l)*S//(3*S):
   mid=(h.l+h.h)//2;assert h.l<mid<h.h
   pending.extend([(I(h.l,mid),D,j+1),(I(mid,h.h),D,j+1)])
  else:
   mid=(D.l+D.h)//2;assert D.l<mid<D.h
   pending.extend([(h,I(D.l,mid),j+1),(h,I(mid,D.h),j+1)])
 return n,depth,lowest,c

def main():
 p=argparse.ArgumentParser();p.add_argument('--output',required=True);a=p.parse_args();assert __debug__
 start=time.monotonic();n,depth,low,c=verify(Q(1,1000),40)
 # At the center h=9/2, D=27/8, P=0. pi>3.14159 (classical Machin bound,
 # verified independently here using alternating rational arctan sums).
 def atan(n):return sum(Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(12))
 pi_lo=16*atan(5)-4*(atan(239)+Q(1,25*239**25));assert pi_lo>Q(314159,100000)
 # density^2 = (4 pi/3)^2 * M/(4 H L0^2)
 b=Q(538,1000);assert (4*pi_lo/3)**2*M/(4*H*L0**2)>b*b
 pi_hi=16*(atan(5)+Q(1,25*5**25))-4*atan(239)
 B=Q(552,1000);assert (4*pi_hi/3)**2*UPPER/(4*H*L0**2)<B*B
 out={'scope':'triangular lattice only; no universal lower bound','L0':str(L0),'M':str(M),'upper_M':str(UPPER),'coefficients':COEFF,'coefficient_scale':10**6,'interval_scale':S,'cells_evaluated':n,'max_depth':depth,'residual_min_integer':low,'cusp_residual_integer':c,'uniform_lattice_density_lower':str(b),'center_density_upper':str(B),'seconds':time.monotonic()-start}
 print(json.dumps(out,indent=2));Path(a.output).write_text(json.dumps(out,indent=2))
if __name__=='__main__':main()
