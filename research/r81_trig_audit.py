#!/usr/bin/env python3
"""Independent rational Machin/Taylor enclosure audit of the full angle grid."""
from fractions import Fraction as Q
from c57b_r17_disk import PI_LO,PI_HI,cos_bounds
from c57b_r15_pde import S
from pathlib import Path
import argparse,json
def req(c,m):
    if not c:raise ValueError(m)
def atan_bracket(n):
    s=sum((Q((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(20)),Q(0))
    return s,s+Q(1,41*n**41)
def poly(x,n):
    t=Q(1);v=t;xx=x*x
    for k in range(1,n+1):
        t=-t*xx/((2*k-1)*2*k);v+=t
    return v
def main():
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    l,h=atan_bracket(5);c,d=atan_bracket(239)
    lo,hi=16*l-4*d,16*h-4*c
    req(PI_LO<=lo<hi<=PI_HI,'independent pi bracket')
    # Exact rounding outward to 10^24 before the rational polynomials.
    P=10**24
    lo=Q((lo*P).numerator//(lo*P).denominator,P)
    hi=Q(-(-(hi*P).numerator//(hi*P).denominator),P)
    req(PI_LO<=lo<hi<=PI_HI,'rounded pi bracket')
    worst=0
    for k in range(2049):
        t=Q(k,4096);l,h=poly(hi*t,15),poly(lo*t,16);x=cos_bounds(t)
        req(Q(x.l,S)<=l<=h<=Q(x.h,S),'cosine enclosure '+str(k))
        worst=max(worst,x.h-x.l)
    res={'unique_first_quadrant_endpoints':2049,'grids':[4096,8192],'full_grid_entries':12288,'pi_bracket_containment':True,'maximum_original_interval_width_ticks_at_1e18':worst,'complete':True}
    a.output.write_text(json.dumps(res,indent=2));print('R81 TRIG AUDIT PASS',res)
if __name__=='__main__':main()
