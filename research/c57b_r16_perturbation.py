#!/usr/bin/env python3
"""R16 rational checks for analytic perturbation and local cusp lemmas."""
from fractions import Fraction as Q
from math import factorial,prod
from pathlib import Path
import argparse,json
from c57b_r15_pde import COEFF as TRI,S,cv,log
from c57b_r16_square import COEFF as SQ
DELTA=Q(1,300000);ALPHA=Q(97,100);TGT=Q(13,25)
def D(c,a,b):
 return sum(Q(abs(v),10**6)*prod(range(i-a+1,i+1))*prod(range(j-b+1,j+1)) for j,row in enumerate(c) for i,v in enumerate(row) if i>=a and j>=b)
def derivatives(c,m,tg,th,qg,qh):
 k=Q(9,2);H=Q(1,3)
 # |grad h|^2 <= 2 m k^2 h, ||Hess h|| <= m k^2.
 assert m*k*k/(2*H)<=100 # grad of log base <=10
 bh=Q(3,2)*m*k*k/H
 pt,pq,ptt,ptq,pqq=[D(c,a,b) for a,b in [(1,0),(0,1),(2,0),(1,1),(0,2)]]
 pg=pt*tg+pq*qg
 ph=ptt*tg*tg+2*ptq*tg*qg+pqq*qg*qg+pt*th+pq*qh
 assert 10+pg<=20 and bh+ph<=400
 return {'gradient_upper':str(10+pg),'hessian_upper':str(bh+ph)}
def cosh_lower(x):return sum(x**(2*j)/factorial(2*j) for j in range(21))
def cusp(C,d):
 r=1/(2*C);assert 0<d<=r
 L=1+Q(log(cv(r/d)).h,S);v=1/(2*d*L);assert v>=TGT
 return {'baseline':str(C),'distance_threshold':str(d),'density_lower_decimal':float(v),'delaunay_remaining_radius_squared':str(1-d*d)}
def main():
 p=argparse.ArgumentParser();p.add_argument('--output',required=True);a=p.parse_args();assert __debug__
 # Cutoff changes between radii 1/3 and 2/3.
 assert Q(1,3)-DELTA>=Q(33,100) and Q(9,2)*(Q(2,3)+DELTA)<Q(314159,100000)
 assert 2*16*Q(33,100)**2/10>Q(1,3)
 tri=derivatives(TRI,3,Q(3),Q(27,2),Q(25),Q(477,2))
 sq=derivatives(SQ,2,Q(9,4),Q(81,8),Q(9,4),Q(81,4))
 grad_chi=Q(15,2);lap_chi=Q(525,2)
 err=2*400*(2*grad_chi*DELTA+(grad_chi*DELTA)**2)+20*lap_chi*DELTA
 margin=4*(1-ALPHA**2)*Q(269,500)**2
 assert err<margin
 bounds={}
 for name,b in [('triangular',Q(269,500)),('square',Q(109,200))]:
  v=(1-DELTA)*ALPHA*b;assert v>TGT;bounds[name]=str(v)
 s=1+DELTA;T=16;c=cosh_lower(Q(T)/(14*s));tau=(c**14-1)/(c**14+1)
 finite=(1-DELTA)*ALPHA*Q(269,500)*tau;assert finite>TGT
 out={'scope':'all independent bounded perturbations of either lattice; not all unit nets','delta':str(DELTA),'alpha':str(ALPHA),'derivatives':{'triangular':tri,'square':sq},'curvature_error_upper':str(err),'curvature_margin_lower':str(margin),'normalized_density_lower':bounds,'finite_window_radius':T,'finite_window_tau_lower_decimal':float(tau),'finite_window_density_lower_decimal':float(finite),'cusp':[cusp(Q(1,2),Q(147,200)),cusp(Q(51537,100000),Q(1687,2000))]}
 print(json.dumps(out,indent=2));Path(a.output).write_text(json.dumps(out,indent=2))
if __name__=='__main__':main()
