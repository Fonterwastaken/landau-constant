#!/usr/bin/env python3
"""Floating-point proposes contours; fixed-point and rational arithmetic certify them."""
from fractions import Fraction as Q
from math import isqrt
import ast,json,pathlib
from c57b_r3 import C,Z,error,l1,winding,l2_tail_sq,tail
S=10**22

def verify(p,eps,r,c,R,M,a=Z,h=None):
    if h is None:h=r
    assert 0<r<1 and 0<h<=r and a[0]**2+a[1]**2<=(r-h)**2
    assert len(p)==len(eps) and p[:3]==[Z,C(1),Z] and all(x>=0 for x in eps)
    t=r+Q(2,S);assert t<1
    D=sum(k*l1(p[k])*t**(k-1) for k in range(1,len(p)))
    n=len(p)-1
    e2=min(l2_tail_sq(n,r,r+(1-r)*Q(i,20)) for i in range(1,20))
    bound=min(tail(n,r),Q(isqrt((e2*S*S).numerator//(e2*S*S).denominator)+1,S))
    E=bound+sum(eps[k]*r**k for k in range(3,n+1))+Q(4,S)/(1-t)+2*D/S
    gap=E+2*h*D/M+R
    pp=[(int(x*S),int(y*S)) for x,y in p];poly=[]
    for q in range(4):
        for j in range(M):
            v=Q(j,M);x=(1-v*v)/(1+v*v);y=2*v/(1+v*v)
            x,y=[(x,y),(-y,x),(-x,-y),(y,-x)][q]
            x,y=int((a[0]+h*x)*S),int((a[1]+h*y)*S)
            u=v=0
            for A,B in reversed(pp):u,v=(u*x-v*y)//S+A,(u*y+v*x)//S+B
            poly.append((u,v))
    cc=(c[0]*S,c[1]*S)
    if min((u-cc[0])**2+(v-cc[1])**2 for u,v in poly)<=(gap*S)**2:return False
    return winding(poly,cc)>0

def exp_poly(log,n):
    a=[Q(1)]
    for k in range(1,n):a.append(sum(j*log[j]*a[k-j] for j in range(1,min(k,len(log)-1)+1))/k)
    return [Z]+[C(a[k-1]/k) for k in range(1,n+1)]

def main():
    import numpy as np
    tree=ast.parse(pathlib.Path(__file__).with_name('c57b_obstruction_certificate.py').read_text())
    ns=next(ast.literal_eval(x.value) for x in tree.body if isinstance(x,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='ns' for t in x.targets))
    n=48;eps=[Q(0)]*3+[Q(1,1000)]*(n-2)
    log=[Q(0)]*73
    for k,v in enumerate(ns,1):log[2*k]=Q(997*v,10**10)
    families={'identity':[Z,C(1)]+[Z]*(n-1),'cubic':[Z,C(1),Z,C(Q(1,3))]+[Z]*(n-3),'exp_z2':exp_poly([Q(0),Q(0),Q(1)],n),'atanh':[Z]+[C(Q(1,k)) if k%2 else Z for k in range(1,n+1)],'obstruction':exp_poly(log,n)}
    out={}
    for name,p in families.items():
        p=[C(Q(round(a*10**8),10**8),Q(round(b*10**8),10**8)) for a,b in p]
        coeff=np.array([complex(float(a),float(b)) for a,b in p]);candidates=[]
        for r in map(Q,['.60','.65','.70','.75','.80','.85']):
            z=float(r)*np.exp(2j*np.pi*np.arange(512)/512); f=np.polynomial.polynomial.polyval(z,coeff)
            for i in range(-10,11):
                for j in range(-10,11):
                    c=complex(i,j)*.02;v=f-c
                    if np.min(np.abs(v))<1e-10:continue
                    if np.angle(np.roll(v,-1)/v).sum()/(2*np.pi)<.5:continue
                    m=float(np.min(np.abs(v)))-float(error(n,r,eps))
                    candidates.append((m,r,C(Q(i,50),Q(j,50))))
        candidates.sort(reverse=True);m,r,c=candidates[0];results=[]
        for target in sorted(set([Q(13,25),Q(max(52,int((m-.015)*100)),100)])):
            for M in [32,64,128,256,512]:
                if verify(p,eps,r,c,target,M):
                    results.append({'radius':float(target),'source_r':str(r),'center':[str(x) for x in c],'samples':4*M});break
        assert not verify(p,eps,Q(1,4),Z,Q(13,25),32)
        out[name]={'float_proposal':m,'certificates':results}
        print(name,out[name],flush=True)
    pathlib.Path(__file__).with_name('c57b_r4_local_results.json').write_text(json.dumps(out,indent=2))
if __name__=='__main__':main()
