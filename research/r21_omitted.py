#!/usr/bin/env python3
"""Exact rank-one moment exclusion for omitted values in normalized maps.
No reliance on numerical LP or upstream turning bounds. Local sector only."""
from fractions import Fraction as Q
from pathlib import Path
import json,argparse
from c57b_r15_pde import I,S,cv,hull,log

def verify():
 s=Q(49,50);a=Q(4,5);b=-Q(73,100)
 v=[-667,-234,0,234,667];norm=sum(x*x for x in v)
 c=[sum(x*y for x,y in zip(v,v[k:])) for k in range(1,5)]
 assert c[2]<0 and c[3]<0
 A=log(cv((1+s)/(1-s)))/2
 top=None;N=400
 for j in range(N):
  r=hull(Q(1,2)+Q(j,10000),Q(1,2)+Q(j+1,10000))
  q=log(1+A/r)
  moments=[1/r,1/(2*r**2),a/(3*r)+1/(3*r**3),b/(4*r)+a/(3*r**2)+1/(4*r**4)]
  z=q+sum(cv(Q(c[k-1],norm)*s**k)*moments[k-1] for k in range(1,5))
  top=z.h if top is None else max(top,z.h)
 assert top<0
 return {'scope':'normalized Bloch maps f; omitted-value sector exclusion only, no global bound','r_interval':['1/2','27/50'],'radius_s':str(s),'rotated_real_c2_min':str(a),'rotated_real_c3_min':str(b),'vector':v,'norm2':norm,'correlations':c,'cells':N,'maximum_normalized_quadratic_upper':str(Q(top,S)),'maximum_upper_decimal':top/S}
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--output',required=True);a=p.parse_args();assert __debug__;out=verify();Path(a.output).write_text(json.dumps(out,indent=2));print('OMITTED VALUE PASS',out)
