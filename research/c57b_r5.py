"""R5 exact Schur interval pruning + directional Rouche. NumPy integer arithmetic."""
from fractions import Fraction as Q
from math import isqrt
from pathlib import Path
import gzip,json,numpy as np,time,argparse
from c57b_r3 import C,mul
P=Path(__file__).parent; S=10**6; T=10**9
fl=lambda x:x.numerator//x.denominator
ce=lambda x:-fl(-x)
def co(x):return fl(Q(x)*S),ce(Q(x)*S)
def ad(a,b):return a[0]+b[0],a[1]+b[1]
def ne(a):return -a[1],-a[0]
def su(a,b):return ad(a,ne(b))
def pr(a,b):
 v=np.array([a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]]);return v.min(axis=0)//S,-((-v.max(axis=0))//S)
def sq(a):
 l=np.where((a[0]<=0)&(a[1]>=0),0,np.minimum(abs(a[0]),abs(a[1])));h=np.maximum(abs(a[0]),abs(a[1]));return l*l//S,-((-h*h)//S)
def ca(a,b):return ad(a[0],b[0]),ad(a[1],b[1])
def cp(a,b):return su(pr(a[0],b[0]),pr(a[1],b[1])),ad(pr(a[0],b[1]),pr(a[1],b[0]))
def sc(a,b):return pr(a[0],b),pr(a[1],b)
def norm(a):return ad(sq(a[0]),sq(a[1]))
def schur(box,D):
 assert np.max(abs(box))<=2*D
 a=[(box[:,i,0]*S//D,-((-box[:,i,1]*S)//D)) for i in range(5)]
 c2=pr(co(3),a[0]);c3=sc((a[1],a[2]),co(4));c4=ca(sc((a[3],a[4]),co(5)),(ne(pr(co(Q(9,2)),sq(a[0]))),co(0)))
 bad=np.zeros(len(box),dtype=bool)
 for s in map(Q,['.55','.65','.75','.85','.90']):
  x=s*s;b=sum(x**j/j for j in range(1,81))+x**81/(81*(1-x))
  A=pr(c2,co(s*s/(2*b)));B=sc(c3,co(s**3/(2*b)));U=ca(sc(c4,co(s**4/(2*b))),(sq(A),co(0)))
  d=su(co(1),sq(A));lhs=ca(sc(U,d),sc(cp(B,B),A));rhs=su(sq(d),norm(B))
  bad|=(A[0]>S)|(d[1]<0)|(rhs[1]<0)|(norm(lhs)[0]>sq(rhs)[1])
 return bad

def tail2(n,r,s):
 q=(r/s)**2;M=50
 return ((1-s*s)**-2-1)*s*s*(sum(q**k/Q(k*k) for k in range(n+1,M+1))+q**(M+1)/((M+1)**2*(1-q)))
def setup(n,K,r,M):
 e2=min(tail2(n,r,r+(1-r)*Q(i,20)) for i in range(1,20));E=Q(isqrt(ce(e2*T*T))+1,T)
 B=2*r*r*((1+r)/(1-r)**3-1);gap=E+B/(2*M*M)
 rows=[]
 for q in range(4):
  for j in range(M):
   v=Q(j,M);x=(1-v*v)/(1+v*v);y=2*v/(1+v*v);z=[(x,y),(-y,x),(-x,-y),(y,-x)][q];pw=[C(1)]
   for k in range(n):pw.append(mul(pw[-1],z))
   rows.append([fl(T*r**k*(pw[k-1][0] if i==0 or i%2 else -pw[k-1][1])) for i,k in enumerate(K)])
 return np.array(rows,dtype=np.int64).T,gap

def exact_cert(box,D,r,w,gap,target=Q(13,25)):
 threshold=ce((target-r+gap)*D*T)+2*D*box.shape[1]
 lo=box[:,:,0]@np.maximum(w,0)+box[:,:,1]@np.minimum(w,0)
 return lo.min(axis=1)>threshold

def vol(b):
 v=1
 for a,c in b:v*=int(c)-int(a)
 return v

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--depth',type=int,default=3);args=ap.parse_args();t0=time.monotonic()
 with gzip.open(P/'c57b_r4_log_frontier.json.gz','rt') as f:d=json.load(f)
 D=d['D'];K=d['K'];root=d['result']['root_volume'];a=np.array(d['pending'],dtype=np.int64);old=sum(map(vol,a));assert old==d['result']['exact_volume_units']['pending']
 setups=[(r,*setup(max(K),K,r,48)) for r in map(Q,['.56','.58','.60','.62','.64','.66','.68'])]
 stats=[];certs=[];rv=cv=rn=cn=0
 for depth in range(args.depth+1):
  n=len(a);bad=schur(a,D);v=sum(map(vol,a[bad]));rv+=v;rn+=int(bad.sum());a=a[~bad];found=np.zeros(len(a),dtype=bool)
  for r,w,gap in setups:
   ids=np.flatnonzero(~found);W=w[:,::4].astype(float)/T;threshold=float(Q(13,25)-r+gap)
   for start in range(0,len(ids),8192):
    ix=ids[start:start+8192];b=a[ix];x=b[:,:,0].astype(float)/D;y=b[:,:,1].astype(float)/D
    j=ix[(x@np.maximum(W,0)+y@np.minimum(W,0)).min(axis=1)>threshold]
    if len(j):
     good=j[exact_cert(a[j],D,r,w,gap)];found[good]=True;certs.extend({'r':str(r),'box':b.tolist()} for b in a[good])
  v2=sum(map(vol,a[found]));cv+=v2;cn+=int(found.sum());a=a[~found];remain=sum(map(vol,a));assert rv+cv+remain==old
  row={'depth':depth,'tested':n,'new_rejected':int(bad.sum()),'new_certified':int(found.sum()),'pending':len(a),'new_rejected_pct_root':float(Q(v*100,root)),'new_certified_pct_root':float(Q(v2*100,root)),'pending_pct_root':float(Q(remain*100,root)),'seconds':round(time.monotonic()-t0,2)};stats.append(row);print(row,flush=True)
  if depth==args.depth or len(a)==0:break
  weights=np.array([7**k*10**(max(K)-k) for k in K],dtype=np.int64);idx=np.argmax((a[:,:,1]-a[:,:,0])*weights,axis=1);i=np.arange(len(a));m=(a[i,idx,0]+a[i,idx,1])//2
  assert np.all(m>a[i,idx,0]);left=a.copy();right=a.copy();left[i,idx,1]=m;right[i,idx,0]=m;a=np.concatenate((left,right))
 result={'rounds':stats,'initial_pending':len(d['pending']),'new_rejected':rn,'new_certified':cn,'initial_pending_volume':old,'rejected_volume':rv,'certified_volume':cv,'pending_volume':remain,'root_volume':root,'rejected_pct_root':float(Q(rv*100,root)),'certified_pct_root':float(Q(cv*100,root)),'pending_pct_root':float(Q(remain*100,root)),'note':'ambient box volume only; not a new global bound'}
 (P/'c57b_r5_results.json').write_text(json.dumps(result,indent=2))
 with gzip.open(P/'c57b_r5_frontier.json.gz','wt') as f:json.dump({'D':D,'K':K,'pending':a.tolist(),'result':result,'certified':certs},f)
if __name__=='__main__':main()
