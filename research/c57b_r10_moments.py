#!/usr/bin/env python3
"""Extend the R9 integrated log functional; exact replay is inherited, not a disk bound."""
import argparse,json,time
from pathlib import Path
from fractions import Fraction as Q
from c57b_r9_global_moments import solve,replay
p=argparse.ArgumentParser();p.add_argument('--degree',type=int,choices=[80,100,120],required=True);p.add_argument('--iterations',type=int,default=45);p.add_argument('--output',required=True);a=p.parse_args()
t=time.monotonic();rec=solve(a.degree,Q(7,10),a.iterations);replay(a.degree,Q(7,10),rec)
Path(a.output).write_text(json.dumps(rec,indent=2));print({k:v for k,v in rec.items() if k not in ('lower_exact','witnesses')},'seconds',time.monotonic()-t,flush=True)
