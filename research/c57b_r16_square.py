#!/usr/bin/env python3
"""Exact square-lattice comparison certificate; fixed geometry only."""
from c57b_r15_pde import I,S,Q,cv,hull,intersect,poly,der,log,exp
import argparse,json,time
from pathlib import Path
L0=Q(3);H=Q(4);M=Q(11,5);TARGET=Q(109,200)
COEFF=[[0,-38119,24133,-72327],[189707,-325141,628977],[58010]]
C=[[Q(c,10**6) for c in row] for row in COEFF]
PI_LO=Q(314159,100000)
def quantities(h,q):
 t=1-h/4;g=q+t*(1-t)
 dt=Q(1,2)-t;gt=g/2;dq=-3*q-t*(1-t);tq=q*(1-2*t);gq=-2*q*g
 P0,P1,P2=[poly(c,t) for c in C];P=P0+q*P1+q*q*P2
 pt=poly(der(C[0]),t)+q*poly(der(C[1]),t)+q*q*poly(der(C[2]),t)
 pq=P1+2*q*P2
 ptt=poly(der(der(C[0])),t)+q*poly(der(der(C[1])),t)+q*q*poly(der(der(C[2])),t)
 ptq=poly(der(C[1]),t)+2*q*poly(der(C[2]),t)
 lap=pt*dt+pq*dq+ptt*gt+2*ptq*tq+2*P2*gq
 return P,lap
def residual(h,q):
 L=L0+log(H/h);P,lap=quantities(h,q);e=exp(2*P)
 dh=intersect(h/2+8*q/h,hull(0,2))
 A=(L*L/2-L)*dh+2-h+dh+h*L*L*lap
 return A-M*e,PI_LO**2*M*e/2-TARGET**2*h*L*L
def cusp(eps):
 h=hull(0,eps);q=hull(-eps**2/16,0);P,lap=quantities(h,q);L=L0+log(cv(H/eps));assert L.l>2*S
 hl2=I(0,(cv(eps)*L*L).h)
 A=hull(2-eps,2+eps/2)+hl2*lap;e=exp(2*P)
 vals=[A-M*e,PI_LO**2*M*e/2-TARGET**2*hl2]
 assert all(v.l>0 for v in vals),vals
 return min(v.l for v in vals)
def verify(eps,maxdepth):
 low=cusp(eps);pending=[(hull(eps,2),hull(Q(-1,4),0),0),(hull(2,4),hull(Q(-1,4),0),0)];n=depth=0
 while pending:
  h,d,j=pending.pop();m=min(h.h,4*S-h.l,2*S);poss=I(-(m*m//(16*S)+1),0)
  if d.h<poss.l or d.l>poss.h:continue
  d=intersect(d,poss);vals=residual(h,d);n+=1;depth=max(depth,j)
  if n%10000==0:print('square cells',n,'depth',depth,flush=True)
  if all(v.l>=0 for v in vals):low=min(low,*(v.l for v in vals));continue
  assert all(v.h>=0 for v in vals),('invalid',h,d,vals)
  assert j<maxdepth,('unresolved',h,d,vals)
  if (h.h-h.l)*S//max(h.l,S//10)>=(d.h-d.l)*4:
   m=(h.l+h.h)//2;assert h.l<m<h.h;pending.extend([(I(h.l,m),d,j+1),(I(m,h.h),d,j+1)])
  else:
   m=(d.l+d.h)//2;assert d.l<m<d.h;pending.extend([(h,I(d.l,m),j+1),(h,I(m,d.h),j+1)])
 return n,depth,low
def main():
 p=argparse.ArgumentParser();p.add_argument('--output',required=True);a=p.parse_args();assert __debug__
 def atan(n):return sum(Q((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(12))
 assert 16*atan(5)-4*(atan(239)+Q(1,25*239**25))>PI_LO
 t=time.monotonic();n,d,low=verify(Q(1,1000),40)
 out={'scope':'square lattice of covering radius 1 only','M':str(M),'L0':str(L0),'coefficients':COEFF,'density_lower':str(TARGET),'cells':n,'depth':d,'residual_min_integer':low,'seconds':time.monotonic()-t}
 print(json.dumps(out,indent=2));Path(a.output).write_text(json.dumps(out,indent=2))
if __name__=='__main__':main()
