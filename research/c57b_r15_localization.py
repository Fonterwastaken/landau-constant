#!/usr/bin/env python3
"""Exact rational bounds for the R15 localization bootstrap, plus identity tests.
The analytic comparison theorem is in R15_STATUS.md; this is not a Lean proof.
"""
from fractions import Fraction as Q
from math import factorial
from pathlib import Path
import argparse,json
def cosh_lower(x):
 assert x>=0
 return sum(x**(2*j)/factorial(2*j) for j in range(21))
def exp_lower(x):
 assert x>=0
 return sum(x**j/factorial(j) for j in range(41))
def ceiling(x):return -((-x.numerator)//x.denominator)
def percent_upper(x):
 return str(Q(ceiling((x-1)*100*10**10),10**10))
def bracket(T,epsilon):
 s=1+epsilon;x=Q(T)/(14*s)
 c=cosh_lower(x);e=exp_lower(2*x)
 old=(e-1)/(e+1);new=(c**14-1)/(c**14+1)
 assert 0<old<1 and 0<new<1
 t=max(old,new)
 return {'T':T,'epsilon':str(epsilon),'old_relative_loss_percent_upper':percent_upper(s/old),'new_relative_loss_percent_upper':percent_upper(s/t),'new_ratio_upper_decimal':float(s/t),'t_lower_decimal':float(t)}
def test_identities():
 # Independent exact check of the derivative identities at rational
 # sine/cosine pairs, using the reciprocal-vector Gram matrix.
 def trig(t):return (1-t*t)/(1+t*t),2*t/(1+t*t)
 def dot(u,v):return u[0]*v[0]+u[1]*v[1]-(u[0]*v[1]+u[1]*v[0])/2
 vals=[Q(j,5) for j in range(-10,11)]
 count=0
 for x in vals:
  for y in vals:
   cx,sx=trig(x);cy,sy=trig(y);cz=cx*cy-sx*sy;sz=sx*cy+cx*sy
   a,b,c=1-cx,1-cy,1-cz;h=a+b+c;d=a*b*c
   g=[(sx,Q(0)),(Q(0),sy),(sz,sz)]
   gh=tuple(sum(v[i] for v in g) for i in range(2));gd=tuple(b*c*g[0][i]+a*c*g[1][i]+a*b*g[2][i] for i in range(2))
   lapd=b*c*cx+a*c*cy+a*b*cz+2*(c*dot(g[0],g[1])+b*dot(g[0],g[2])+a*dot(g[1],g[2]))
   assert 0<=h<=Q(9,2) and 0<=d<=h**3/27
   assert a*b+b*c+c*a==h*h/4+d/2
   assert dot(gh,gh)==3*h-Q(3,4)*h*h+d/2
   assert lapd==h*h/4-Q(7,2)*d
   assert dot(gh,gd)==d*(9-2*h)
   assert dot(gd,gd)==d*(h*h/2-3*d)
   count+=1
 return count
def main():
 p=argparse.ArgumentParser();p.add_argument('--output',required=True);a=p.parse_args();assert __debug__
 out={'identity_tests':test_identities(),'rows':[bracket(T,Q(1,100)) for T in (14,21,28,42,56)],'scope':'exact algebra samples and rational localization factors; no global H evaluation'}
 print(json.dumps(out,indent=2));Path(a.output).write_text(json.dumps(out,indent=2))
if __name__=='__main__':main()
