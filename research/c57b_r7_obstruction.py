#!/usr/bin/env python3
"""Exact barrier for concentric-circle radial projection of the R1 map.
This verifies an implication for the explicit map. Bloch admissibility is
attributed to Uyar, not independently established by this script.
"""
from fractions import Fraction as Q
from pathlib import Path
import ast,json

def main():
 p=Path(__file__).with_name('c57b_obstruction_certificate.py')
 tree=ast.parse(p.read_text());ns=next(ast.literal_eval(x.value) for x in tree.body if isinstance(x,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='ns' for t in x.targets))
 a=[Q(0)]+[Q(997*n,10**10) for n in ns]
 M=2048;S=10**9;total=0
 for j in range(M):
  l=Q(j,M);u=Q(j+1,M)
  upper=sum(v*(u if v>=0 else l)**(2*k) for k,v in enumerate(a))
  upper=Q(-((-upper*S).numerator//(-upper*S).denominator),S)
  if upper>=0:
   assert upper<1;bound=1/(1-upper)
  else:
   t=-upper;term=Q(1);den=term
   for k in range(1,21):term*=t/k;den+=term
   bound=1/den
  q=bound*S;total+=-((-q.numerator)//q.denominator)
 result=Q(total,M*S);assert result<Q(13,25)
 print('F(1) <=',str(result),'=',float(result),'< 0.520')
 print("For every r<1, F(r)<=F(1), since F'(x)>0 on the real axis.")
 print('F odd: opposite radial projections at ±r have mean F(r), independent of center.')
 (p.parent/'c57b_r7_obstruction_results.json').write_text(json.dumps({'upper_bound':str(result),'upper_decimal':float(result),'panels':M,'exp_terms':20,'target':'13/25','admissibility':'conditional on source Bloch normalization'},indent=2))
if __name__=='__main__':main()
