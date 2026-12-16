#!/usr/bin/env python3
"""Replay Gu 2026-12-14 and test a larger R with exactly the same geometry.
Source is immutable and verified as a Git SHA-1 blob. All original assertions
are executed. A successful variant still relies on Gu's written analytic proof.
"""
import argparse,hashlib,runpy,json
from pathlib import Path
from fractions import Fraction
GIT_BLOB='cf9a79169411c5a9fda73df6a0349ee93b1bfca3'
def main():
 p=argparse.ArgumentParser();p.add_argument('source');p.add_argument('--output',required=True);a=p.parse_args()
 assert __debug__
 b=Path(a.source).read_bytes()
 assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==GIT_BLOB,'Gu checker source hash'
 g=runpy.run_path(a.source)['geometry'].__globals__
 assert abs(g['R']-g['a']('1.0324')).upper()<g['a']('1e-25')
 assert abs(g['M']-g['a']('1.033')).upper()<g['a']('1e-25')
 g['coefficients']();g['elementary']();g['geometry']()
 print('GU ORIGINAL REPLAY PASS',flush=True)
 rows=[]
 for R in ['1.03241','1.03242','1.03243']:
  g['R']=g['a'](R)
  try:
   g['coefficients']();g['elementary']();g['geometry']()
  except AssertionError as e:
   rows.append({'R':R,'pass':False,'failed':str(e)});print('GU VARIANT OPEN',R,str(e),flush=True)
  else:
   rows.append({'R':R,'pass':True,'bound':str(Fraction(R)/2)});print('GU VARIANT REPLAY PASS',R,str(Fraction(R)/2),flush=True)
 best=max([Fraction('0.5162')]+[Fraction(x['bound']) for x in rows if x['pass']])
 out={'original_pass':True,'source_git_blob':GIT_BLOB,'source_sha256':hashlib.sha256(b).hexdigest(),'variants':rows,'best_conditional':str(best),'scope':'Arb replay of Gu original and same-proof geometry parameter variants; written proof audit required, no end-to-end Lean claim'}
 Path(a.output).write_text(json.dumps(out,indent=2));print('GU REPLAY SUMMARY',out,flush=True)
if __name__=='__main__':main()
