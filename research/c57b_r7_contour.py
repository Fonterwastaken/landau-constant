#!/usr/bin/env python3
"""Nonradial edge certificates for polynomial coefficient neighborhoods.
The angular direction is allowed to vary freely per edge. Floating-point
chooses a rational unit vector; every acceptance check is exact.
"""
from c57b_r3 import C,Z,add,sub,mul,scale,sq,l1,ev,winding,tail
from fractions import Fraction as Q
from pathlib import Path
import ast,json,math

def points(M):
 for q in range(4):
  for j in range(M):
   t=Q(j,M);x=(1-t*t)/(1+t*t);y=2*t/(1+t*t)
   yield [(x,y),(-y,x),(-x,-y),(y,-x)][q]
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def unit(v):
 angle=math.atan2(float(v[1]),float(v[0]))%(2*math.pi);q=int(angle/(math.pi/2));t=Q(round(10**5*math.tan((angle-q*math.pi/2)/2)),10**5)
 x=(1-t*t)/(1+t*t);y=2*t/(1+t*t)
 return [(x,y),(-y,x),(-x,-y),(y,-x)][q]
def cert(p,eps,r,c,R,M=128):
 N=len(p)-1;assert len(eps)==len(p) and p[:3]==[Z,C(1),Z] and all(x>=0 for x in eps) and 0<r<1 and R>0
 poly=[sub(ev(p,scale(z,r)),c) for z in points(M)]
 E=tail(N,r)+sum(eps[k]*r**k for k in range(3,N+1))
 B=sum(k*k*l1(p[k])*r**k for k in range(1,N+1));margin=E+B/(2*M*M)
 minimum=None
 for a,b in zip(poly,poly[1:]+poly[:1]):
  v=unit(add(a,b));assert sq(v)==1
  m=min(dot(a,v),dot(b,v))-margin
  minimum=m if minimum is None else min(minimum,m)
  if m<=R:return False,float(m)
 return winding(poly,Z)>0,float(minimum)

def main():
 pth=Path(__file__).with_name('c57b_obstruction_certificate.py');tree=ast.parse(pth.read_text());ns=next(ast.literal_eval(x.value) for x in tree.body if isinstance(x,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='ns' for t in x.targets))
 n=48;log=[Q(0)]*73
 for k,v in enumerate(ns,1):log[2*k]=Q(997*v,10**10)
 a=[Q(1)]
 for k in range(1,n):a.append(sum(j*log[j]*a[k-j] for j in range(1,min(k,len(log)-1)+1))/k)
 p=[Z]+[C(Q(round(a[k-1]/k*10**10),10**10)) for k in range(1,n+1)]
 eps=[Q(0)]*3+[Q(1,1000)]*(n-2)
 r=Q(4,5);c=C(0,Q(17,100));ok,m=cert(p,eps,r,c,Q(54,100),128);assert ok,(ok,m)
 assert not cert(p,eps,r,c,Q(56,100),128)[0]
 print('Nonradial coefficient neighborhood: radius .540 certified; margin',m)
 (pth.parent/'c57b_r7_contour_results.json').write_text(json.dumps({'radius':'27/50','center':['0','17/100'],'source_r':'4/5','samples':512,'coefficient_epsilon':'1/1000','degree':48,'certified_clearance_lower':m,'negative_control':True},indent=2))
if __name__=='__main__':main()
