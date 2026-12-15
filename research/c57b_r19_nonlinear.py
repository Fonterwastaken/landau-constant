#!/usr/bin/env python3
"""Exact polynomial Liouville subsolutions for fixed symmetric contact sets.
NumPy int64 is used only with proved range guards. No float acceptance.
"""
from fractions import Fraction as Q
from pathlib import Path
import argparse,json,math
import numpy as np
from c57b_r15_pde import I,S,cv,exp
from c57b_r17_disk import boundary,cos_bounds,bessel
U=10**6; W=10**9; N=512
PI=Q(22,7)
def ceil(x):return -((-x.numerator)//x.denominator)
def require(x,msg):
 if not x:raise ValueError(msg)
def cos_grid(k,j,n):
 t=Q(k*j,n)%2
 if t>1:t=2-t
 return cos_bounds(t) if t<=Q(1,2) else -cos_bounds(1-t)
def evaluate(coeff,m,r,n):
 # P(rho,t) = sum c_{kj} rho^(mk+2j) cos(k*pi*t).
 # Physical Laplacian: 4j(mk+j)/r^2 times the power two lower.
 terms=[(k,m*k+2*j,c) for k,row in enumerate(coeff) for j,c in enumerate(row)]
 lap=[(k,m*k+2*j-2,c*4*j*(m*k+j)/r**2) for k,row in enumerate(coeff) for j,c in enumerate(row) if j]
 K=len(coeff);degree=max(e for k,e,c in terms)
 powers=np.empty((n+1,degree+1),dtype=np.int64)
 for i in range(n+1):
  p=Q(1);x=Q(i,n)
  for e in range(degree+1):powers[i,e]=int(p*U);p*=x
 trig=np.empty((K,n+1),dtype=np.int64)
 for k in range(K):
  for j in range(n+1):
   z=cos_grid(k,j,n);trig[k,j]=z.l*U//S
   require(Q(int(trig[k,j]),U)<=Q(z.l,S) and Q(z.h,S)-Q(int(trig[k,j]),U)<=Q(2,U),'cos quantization')
 require(int(np.abs(trig).max())<=U+1,'cos range')
 def grid(ts):
  a=np.zeros((degree+1,K),dtype=np.int64)
  for k,e,c in ts:a[e,k]+=math.floor(c*W)
  abs_sum=sum(abs(int(x)) for x in a.flat)
  require(U*abs_sum<2**62,'radial matmul')
  q=(powers@a)//U
  err1=Q(abs_sum,U)+len(ts)+K
  require((U+1)*int(np.abs(q).max())*K<2**62,'angular matmul')
  z=(q@trig)//U
  err=ceil(err1*(1+Q(2,U))+Q(2*abs_sum,U)+1)
  return z,err
 w,ew=grid(terms);d,ed=grid(lap)
 def norms(ts):
  return (sum(abs(c) for k,e,c in ts),sum(abs(c)*e for k,e,c in ts),sum(abs(c)*k*PI for k,e,c in ts),sum(abs(c)*e*(e-1) for k,e,c in ts),sum(abs(c)*(k*PI)**2 for k,e,c in ts))
 return w,ew,d,ed,norms(terms),norms(lap)
def exp_upper(x):
 # x/W exact, |x|<=W. Taylor through 12; each floored term
 # error <=2/W by induction, tail <=2/13! < 1/W.
 require(int(np.abs(x).max())<=W,'exp range')
 p=np.full(x.shape,W,dtype=np.int64);s=p.copy()
 for i in range(1,13):
  require(int(np.abs(p).max())*int(np.abs(x).max())<2**63,'exp product')
  p=p*x//(i*W);s+=p
 return s+26
def verify(data):
 m=data['m'];C=Q(data['C']);r=Q(data['r']);V=Q(data['V']);sc=data['scale'];coef=[[Q(c,sc) for c in row] for row in data['coeff']]
 require(m in (2,3,4) and all(type(c) is int for row in data['coeff'] for c in row),'coefficients')
 require(C==Q(51537,100000) and r==Q(7,10) and V==Q(2,5) and sc==10**9 and len(coef)==9 and all(len(row)==5 for row in coef),'frozen experiment')
 A=4*C*C;w,ew,lap,el,nw,nl=evaluate(coef,m,r,N)
 require(nw[0]<Q(1,2),'global |w|<.5')
 # e^(2w)<3 on the entire disk by e<3.
 mr=nl[3]+3*A*(2*nw[3]+4*nw[1]**2)
 mt=nl[4]+3*A*(2*nw[4]+4*nw[2]**2)
 inter=(mr+mt)/(8*N*N)
 eu=exp_upper(2*(w+ew));aa=ceil(A*W)
 require(aa*int(eu.max())+W<2**63,'A exp product')
 f=lap-el-(aa*eu+W-1)//W
 eps=max(Q(0),-Q(int(f.min()),W)+inter)
 # Boundary data decreasing on 0<=t<=1. A panel minimum is the
 # right endpoint. Linear interpolation error for w <= Mtt/(8N^2).
 shift=Q(0)
 for j in range(N):
  b=boundary(C,r,Q(1),V,Q(j+1,N*m))
  wu=Q(max(int(w[-1,j]),int(w[-1,j+1]))+ew,W)+nw[4]/(8*N*N)
  shift=max(shift,wu-Q(b.l,S))
 center=coef[0][0]-shift-eps*r*r/4
 lower=C*Q(exp(cv(max(Q(0),center))).l,S)
 # Same exact boundary mean for linear comparison, using upper Riemann sum.
 B=Q(0)
 for j in range(N):B+=Q(boundary(C,r,Q(1),V,Q(j,N*m)).h,S)/N
 K=Q((A*(exp(cv(2*V))-1)/V).h,S)
 lin=(cv(B)+A/K)/bessel(K,r)-A/K
 linear_upper=C*Q(exp(cv(max(Q(0),Q(lin.h,S)))).h,S)
 return {'m':m,'grid_nodes':(N+1)**2,'w_error':ew,'lap_error':el,'residual_node_lower':str(Q(int(f.min()),W)),'residual_interp_error':str(inter),'epsilon':str(eps),'boundary_shift':str(shift),'center_log_lower':str(center),'density_lower':str(lower),'density_lower_decimal':float(lower),'linear_comparison_upper_decimal':float(linear_upper),'improves_linear':lower>linear_upper,'scope':'fixed equally spaced unit contacts and conditional C=.51537; not a universal bound'}
def main():
 p=argparse.ArgumentParser();p.add_argument('inputs',nargs='+');p.add_argument('--output',required=True);a=p.parse_args();require(__debug__,'assertions required')
 rows=[]
 for name in a.inputs:
  row=verify(json.loads(Path(name).read_text()));rows.append(row);print('NONLINEAR REPLAY PASS',row,flush=True)
 require([row['m'] for row in rows]==[2,3,4],'all control cases')
 require(Q(rows[1]['density_lower'])>Q(524,1000) and Q(rows[2]['density_lower'])>Q(542,1000),'pilot thresholds')
 Path(a.output).write_text(json.dumps(rows,indent=2))
if __name__=='__main__':main()
