#!/usr/bin/env python3
"""Residual Parseval tails and rational rank-one PSD cuts. No global proof."""
from c57b_r6 import Q,P,T,ce,fl,directions,vol,setup
import numpy as np, json,gzip,time
from functools import lru_cache
D=245760; K=[3,4,4,5,5,6,6,7,7,8,8]; N=8
S=10**4; H=10**8; U=10**6
SS=list(map(Q,['.65','.70','.75','.80','.85','.90','.94']))
@lru_cache(None)
def tail_params(r):
 out=[]
 for s in SS:
  if s<=r:continue
  w=np.array([fl(S*k*k*s**(2*k-2)) for k in K],dtype=np.int64)
  B=ce(S*D*D*((1-s*s)**-2-1));assert (2*D)**2*sum(map(int,w))+B<2**62
  q=(r/s)**2;M=50
  factor=s*s*(sum(q**k/Q(k*k) for k in range(N+1,M+1))+q**(M+1)/((M+1)**2*(1-q)))
  out.append((w,B,ce(H*factor)))
 return out

def residual_tail(b,r,conditional=True):
 best=np.full(len(b),10**9,dtype=np.int64);m=np.maximum(np.maximum(b[:,:,0],-b[:,:,1]),0)
 for w,B,C in tail_params(r):
  rem=B-(m*m@w if conditional else 0);rem=(np.maximum(rem,0)+D*D-1)//(D*D)
  assert int(np.max(rem))*C<2**62
  # U^2/(S*H)=1; outward rounding of both energy and factor.
  v=rem*C;cap=np.sqrt(v).astype(np.int64)+1;assert np.all(cap*cap>=v)
  best=np.minimum(best,cap)
 return best

def cut(s,v,w):
 n=len(v);assert len(w)==n
 def corr(j):return (sum(w[t+j][0]*v[t][0]+w[t+j][1]*v[t][1] for t in range(n-j)),sum(w[t+j][0]*v[t][1]-w[t+j][1]*v[t][0] for t in range(n-j)))
 coeff=[]
 for k in range(3,9):
  A,B=corr(k-1);coeff.append(k*s**(k-1)*A)
  if k!=3:coeff.append(-k*s**(k-1)*B)
 rhs=Q(sum(a*a+b*b for a,b in v+w),2)/(1-s*s)-corr(0)[0]
 row=[fl(S*z) for z in coeff];B=ce(S*D*rhs)+2*D*len(K)
 assert 2*D*sum(map(abs,row))+abs(B)<2**62
 return row,B

def rankone_bank(b):
 rng=np.random.default_rng(8);ix=rng.choice(len(b),min(512,len(b)),replace=False);x=b[ix].mean(axis=2)/D;cuts=[]
 for s in map(Q,['.5','.65','.75']):
  n=8;mat=np.tile(np.eye(n,dtype=complex),(len(ix),1,1))
  for k in range(3,9):
   c=x[:,0] if k==3 else x[:,2*k-7]+1j*x[:,2*k-6]
   j=np.arange(n-k+1);mat[:,j+k-1,j]=c[:,None]*float(k*s**(k-1))
  a,sv,vh=np.linalg.svd(mat)
  for i in np.argsort(sv[:,0])[-64:]:
   v=[(int(round(z.real*64)),int(round(z.imag*64))) for z in vh[i,0].conj()];w=[(int(round(z.real*64)),int(round(z.imag*64))) for z in a[i,:,0]]
   row,B=cut(s,v,w);cuts.append((row,B,str(s),v,w))
 return cuts

def prune(b,cuts):
 alive=np.ones(len(b),bool);a=b.copy()
 for row,B,*_ in cuts:
  w=np.array(row,dtype=np.int64);terms=np.where(w>=0,a[:,:,0],a[:,:,1])*w;total=terms.sum(axis=1);alive &= total<=B
  residual=B-total[:,None]+terms;pos=w>0;neg=w<0
  a[:,pos,1]=np.minimum(a[:,pos,1],-((-residual[:,pos])//w[pos]));a[:,neg,0]=np.maximum(a[:,neg,0],residual[:,neg]//w[neg]);alive &= np.all(a[:,:,0]<=a[:,:,1],axis=1);a[~alive]=0
 return a,alive

@lru_cache(None)
def basis(r,M):
 w,_=setup(N,K,r,M);B=sum(2*(k-1)**2*r**k for k in range(3,N+1));margin=ce(B*D*T/(2*M*M))+2*D*len(K)
 uv=list(directions(M));u=np.array([[fl(T*x),fl(T*y)] for x,y in uv],dtype=np.int64)
 return w,margin,u,uv

def radial(b,r,target,conditional,M=64):
 w,margin,u,uv=basis(r,M);assert 2*D*sum(int(v) for v in np.max(np.abs(w),axis=1))<2**62
 E=residual_tail(b,r,conditional);lo=b[:,:,0]@np.maximum(w,0)+b[:,:,1]@np.minimum(w,0);th=ce((target-r)*D*T)+margin+E*D*(T//U)
 elig=np.flatnonzero((lo[:,:2*M]+lo[:,2*M:]).min(axis=1)>2*th)
 if not len(elig):return []
 slack=(lo[elig]-th[elig,None]).astype(float)/(D*T);uu=u.astype(float)/T;c=np.zeros((len(elig),2));ii=np.arange(len(c))
 for _ in range(24):
  diff=slack-c@uu.T;j=diff.argmin(axis=1);err=np.maximum(0,0.000002-diff[ii,j]);c-=err[:,None]*uu[j]
 c=np.clip(np.rint(c*D).astype(np.int64),-D,D);extra=np.abs(c).sum(axis=1);extra2=(extra*T+2*M*M-1)//(2*M*M)
 good=np.all(lo[elig]>th[elig,None]+c@u.T+extra[:,None]+extra2[:,None],axis=1)
 return [(int(i),list(map(int,xy)),int(E[i])) for i,xy in zip(elig[good],c[good])]

def run(b,ids,conditional,target=Q(13,25)):
 found=np.zeros(len(b),bool);out=[]
 for r in map(Q,['.56','.58','.60','.62','.64','.66']):
  remain=np.flatnonzero(~found);n=0
  for start in range(0,len(remain),4096):
   ix=remain[start:start+4096]
   for j,c,e in radial(b[ix],r,target,conditional):
    i=ix[j];found[i]=True;n+=1;out.append({'id':int(ids[i]),'r':str(r),'c':c,'tail':e})
  print('radial',conditional,str(target),r,n,flush=True)
 return out,found

def replay(b,ids,cert):
 byid={int(i):j for j,i in enumerate(ids)};groups={}
 for v in cert:groups.setdefault(Q(v['r']),[]).append(v)
 for r,vs in groups.items():
  w,margin,u,uv=basis(r,64);rows=w.T.tolist();E=residual_tail(b[[byid[v['id']] for v in vs]],r,True)
  for v,e in zip(vs,E):
   assert int(e)==v['tail'];x,y=map(lambda z:Q(z,D),v['c']);th=ce((Q(13,25)-r)*D*T)+margin+int(e)*D*(T//U)+ce((abs(x)+abs(y))*D*T/(2*64**2));box=b[byid[v['id']]].tolist()
   for row,(p,q) in zip(rows,uv):assert sum(min(l*z,h*z) for (l,h),z in zip(box,row))>th+ce(D*T*(p*x+q*y))
  print('replay',r,len(vs),flush=True)

def main():
 t=time.monotonic();data=np.load(P/'c57b_r7_pending.npz');ids=data['ids'];b=data['boxes'];assert len(ids)==119952 and np.max(abs(b))<=2*D
 cuts=rankone_bank(b);a,alive=prune(b,cuts);print('PSD rank-one cuts',len(cuts),'rejected',int((~alive).sum()),'contracted',int(np.any(a[alive]!=b[alive],axis=(1,2)).sum()),flush=True)
 assert all(cut(Q(s),v,w)==(row,B) for row,B,s,v,w in cuts)
 assert prune(np.zeros((1,11,2),dtype=np.int64),cuts)[1][0]
 orig_ids=ids;ids=ids[alive];b=a[alive];base,_=run(b,ids,False);cert,found=run(b,ids,True);replay(b,ids,cert)
 with gzip.open(P/'c57b_r5_focus_frontier.json.gz','rt') as f:d=json.load(f)
 old=d['pending'];root=d['result']['root_volume'];pending=ids[~found]
 out={'input':len(orig_ids),'psd_witnesses':len(cuts),'rejected':int((~alive).sum()),'contracted':int(np.any(a[alive]!=data['boxes'][alive],axis=(1,2)).sum()),'baseline_certified':len(base),'conditional_certified':len(cert),'conditional_only':len(set(v['id'] for v in cert)-set(v['id'] for v in base)),'pending':len(pending),'pending_pct_root':float(Q(100*sum(vol(old[i]) for i in pending),root)),'seconds':time.monotonic()-t}
 (P/'c57b_r8_results.json').write_text(json.dumps(out,indent=2));(P/'c57b_r8_certificates.json').write_text(json.dumps(cert));(P/'c57b_r8_psd_witnesses.json').write_text(json.dumps(cuts));np.savez_compressed(P/'c57b_r8_pending.npz',ids=pending,boxes=b[~found]);print(out,flush=True)
if __name__=='__main__':main()
