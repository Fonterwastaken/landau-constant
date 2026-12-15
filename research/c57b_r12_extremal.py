#!/usr/bin/env python3
"""R12 exact algebraic tests. Not a proof of the analytic reduction or of L."""
from fractions import Fraction as Q
import json, argparse, math
from pathlib import Path
def ceil(x):return -((-x.numerator)//x.denominator)
def ceil_log2(x):
 assert x>=1
 n=max(0,x.numerator.bit_length()-x.denominator.bit_length())
 while Q(2)**n<x:n+=1
 while n and Q(2)**(n-1)>=x:n-=1
 return n
def parameters(r):
 assert 0<r<1
 s=(1+r)/2;m=ceil_log2(1/(1-s*s))
 e=ceil(2*r*m/(s-r));d=Q(1,2**e)
 B=2/((s-r)*(1-s*s));eta=min((s-r)/2,d/B)
 k=ceil_log2(max(Q(4),4/(d*eta)));delta=Q(1,2**k)
 M=ceil_log2((1+r)/(1-r));P=2*(M+4);N=P*2**k
 assert 1-s*s>=Q(1,2**m) and d==Q(1,2**e)
 assert delta<=d*eta/4 and delta<=Q(1,4) and Q(P,2)-1-delta>M
 ratio=(1+2*delta)/r
 return {'r':str(r),'m':m,'derivative_dyadic_exponent':e,'mesh_dyadic_exponent':k,'period':P,'grid_nodes_log10':2*math.log10(N),'bracket_ratio':float(ratio)}
def torus_net(N,delta,motif):
 assert type(N)==int and N>0 and delta>0
 assert motif and all(0<=x<N and 0<=y<N for x,y in motif) and (0,0) not in motif
 def ds(a,b):
  t=abs(a-b);return min(t,N-t)**2
 worst=max(min(ds(i,x)+ds(j,y) for x,y in motif) for i in range(N) for j in range(N))
 return worst*delta*delta<=(1+delta)**2
def mul(a,b,n):
 c=[Q(0)]*(n+1)
 for i,x in enumerate(a[:n+1]):
  if x:
   for j,y in enumerate(b[:n+1-i]):
    if y:c[i+j]+=x*y
 return c
def deriv(a):
 return [i*x for i,x in enumerate(a) if i]
def wp(k,N):
 w=[Q(0)]*(N+1);w[1]=k
 for n in range(N-1):
  w[n+2]=6*sum(w[j]*w[n-j] for j in range(n+1))/((n+1)*(n+2))
 return w
def residual(f,w,n):
 fp=deriv(f);fpp=deriv(fp);fppp=deriv(fpp)
 a=mul(fppp,fp,n);b=mul(fpp,fpp,n)
 comp=[Q(0)]*(n+1);power=[Q(1)]
 for j in range(n+1):
  if w[j]:
   for i,x in enumerate(power):comp[i]+=w[j]*x
  power=mul(power,f,n)
 f2=mul(fp,fp,n);term=mul(comp,mul(f2,f2,n),n)
 return [x-Q(3,2)*y+z/2 for x,y,z in zip(a,b,term)]
def solve(k,N):
 assert N>=7
 w=wp(k,N);f=[Q(0)]*(N+1);f[1]=Q(1)
 for n in range(N-2):
  f[n+3]=-residual(f,w,n)[n]/((n+1)*(n+2)*(n+3))
 assert all(x==0 for x in residual(f,w,N-3))
 assert all(x==0 for j,x in enumerate(f) if j%3!=1)
 assert f[4]==-k/48 and f[7]==-Q(8,35)*f[4]**2
 return f,w
def main():
 p=argparse.ArgumentParser();p.add_argument('--output',required=True);a=p.parse_args()
 N=25;f,w=solve(Q(-48),N);g,_=solve(Q(3),N)
 assert all(g[j]==f[j]*Q(-1,16)**((j-1)//3) for j in range(1,N+1) if j%3==1)
 bad=f.copy();bad[7]+=Q(1,1000);assert any(residual(bad,w,N-3))
 motif={(x,y) for x in [2,6,10,14] for y in [2,6,10,14]}
 assert torus_net(16,Q(1,4),motif)
 assert not torus_net(16,Q(1,4),{(2,2)})
 rows=[parameters(Q(r)) for r in ['.8','.9','.95','.99','.999']]
 result={'formal_degree':N,'parameter_k':'-48 (formal scale, not physical lattice)','coefficients':{str(j):str(x) for j,x in enumerate(f) if x},'homogeneity_replay':True,'negative_controls':2,'finite_parameters':rows,'scope':'exact algebra and grid arithmetic; analytic propositions in R12_STATUS.md not Lean verified'}
 Path(a.output).write_text(json.dumps(result,indent=2));print(json.dumps(result,indent=2),flush=True)
if __name__=='__main__':main()
