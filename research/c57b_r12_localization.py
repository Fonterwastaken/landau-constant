#!/usr/bin/env python3
"""R12 finite-window error factors; exact rational constants, no density solver."""
from fractions import Fraction as Q
from math import factorial
from pathlib import Path
import argparse,json
def ceil(x):return -((-x.numerator)//x.denominator)
def exp_lower(x,n=30):
 assert x>=0
 return sum(x**j/factorial(j) for j in range(n+1))
def gamma_upper():
 # Gamma(1/4)=4 integral_0^infty exp(-x^4) dx.
 # Decreasing integrand: upper Riemann sum on [0,2].
 # For x>=2, x^4>=16+32(x-2).
 n=200;S=10**8
 total=sum(ceil(S/exp_lower(Q(j,n)**4)) for j in range(2*n))
 val=4*(Q(total,n*S)+1/(32*exp_lower(Q(16))))
 assert val<Q(73,20) and Q(73,20)**4<180
 # pi>3 implies K < 180/(4*9)=5; log(6)<2 since exp(2)>6.
 assert exp_lower(Q(2),3)>6
 return val
def bracket(T,epsilon):
 T=Q(T);s=1+epsilon
 assert T>0 and epsilon>0
 N=(2*ceil((T+4*s)/epsilon)+1)**2
 E=exp_lower(2*T/(14*s))
 t=(E-1)/(E+1)
 assert 0<t<1
 return {'T':str(T),'epsilon':str(epsilon),'max_points':N,'tanh_lower':float(t),'ratio_upper':float(s/t),'ratio_exact':str(s/t)}
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--output',required=True);a=p.parse_args()
 g=gamma_upper()
 out={'gamma_1_4_upper':float(g),'K_strict_upper':5,'density_lower':'1/(14*s)','rows':[bracket(T,Q(1,100)) for T in (28,42,56,70)],'scope':'rational constants and truncation factors; does not evaluate H or prove analytic theorem in Lean'}
 Path(a.output).write_text(json.dumps(out,indent=2));print(json.dumps(out,indent=2),flush=True)
