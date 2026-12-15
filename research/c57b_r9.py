#!/usr/bin/env python3
"""R9: log-moment PSD cuts on projected coefficient boxes, multi-target radial tests.
Exact outward interval arithmetic; floating eigenvectors/centers are proposals only.
Conditional on R1-R8 soundness; no global bound unless full root coverage is proved.
"""
from c57b_r8 import Q,P,D,K,N,T,U,ce,fl,residual_tail,basis,vol
from c57b_r5 import co,ad,ne,su,pr,sq,ca,cp,sc,S as IS
import numpy as np, json,gzip,time,argparse
S=10**5
RADII=list(map(Q,['.4','.5','.6','.7','.8','.9']))

def log_upper(s):
 x=s*s
 return sum(x**j/j for j in range(1,81))+x**81/(81*(1-x))

def correction(box):
 # h=log f', c_j=(j+1)a_(j+1)+ nonlinear correction, j=2..7.
 assert np.max(np.abs(box))<=2*D
 x=[(box[:,i,0]*IS//D,-((-box[:,i,1]*IS)//D)) for i in range(11)]
 zero=co(0);a=x[0];b=(x[1],x[2]);c=(x[3],x[4]);d=(x[5],x[6]);a2=sq(a)
 q4=(ne(pr(co(Q(9,2)),a2)),zero)
 q5=sc(b,pr(co(-12),a))
 q6=ca(ca(sc(c,pr(co(-15),a)),sc(cp(b,b),co(-8))),(pr(co(9),pr(a2,a)),zero))
 q7=ca(ca(sc(d,pr(co(-18),a)),sc(cp(b,c),co(-20))),sc(b,pr(co(36),a2)))
 out=[q4[0],q4[1],q5[0],q5[1],q6[0],q6[1],q7[0],q7[1]]
 lo=np.stack([np.broadcast_to(z[0],len(box)) for z in out],axis=1);hi=np.stack([np.broadcast_to(z[1],len(box)) for z in out],axis=1)
 assert np.max(np.abs(lo))<500*IS and np.max(np.abs(hi))<500*IS
 return lo,hi

def make_cut(s,v):
 # T=b I - (positive/negative Fourier moments of Re h). v integer Gaussian.
 # Re sum_j c_j s^j corr_j <= b ||v||², corr_j=sum conj(v[t+j])*v[t].
 raw=[]
 for j in range(2,8):
  A=sum(v[t+j][0]*v[t][0]+v[t+j][1]*v[t][1] for t in range(len(v)-j))
  B=sum(v[t+j][0]*v[t][1]-v[t+j][1]*v[t][0] for t in range(len(v)-j))
  raw.append(s**j*A)
  if j!=2:raw.append(-s**j*B)
 row=[fl(S*k*w) for k,w in zip(K,raw)];corr=[fl(S*w) for w in raw[3:]]
 rhs=ce(S*D*log_upper(s)*sum(a*a+b*b for a,b in v))+2*D*len(K)+500*D*len(corr)
 assert 2*D*sum(map(abs,row))+abs(rhs)<2**60
 assert 500*IS*sum(map(abs,corr))<2**60
 return row,corr,rhs

def bank(box,count=64):
 rng=np.random.default_rng(91);ix=rng.choice(len(box),min(2048,len(box)),replace=False);x=box[ix].mean(axis=2)/D
 a,b,c,d,e,f=x[:,0],x[:,1]+1j*x[:,2],x[:,3]+1j*x[:,4],x[:,5]+1j*x[:,6],x[:,7]+1j*x[:,8],x[:,9]+1j*x[:,10]
 h=[3*a,4*b,5*c-4.5*a*a,6*d-12*a*b,7*e-15*a*c-8*b*b+9*a**3,8*f-18*a*d-20*b*c+36*a*a*b]
 cuts=[]
 for s in RADII:
  n=8;mat=np.tile(np.eye(n,dtype=complex)*float(log_upper(s)),(len(ix),1,1))
  for j,cj in enumerate(h,2):
   t=np.arange(n-j);mat[:,t+j,t]=-cj[:,None]*float(s**j)/2;mat[:,t,t+j]=-cj[:,None].conj()*float(s**j)/2
  eig,vec=np.linalg.eigh(mat)
  for i in np.argsort(eig[:,0])[:count]:
   v=[(int(round(z.real*64)),int(round(z.imag*64))) for z in vec[i,:,0]]
   row,corr,rhs=make_cut(s,v);cuts.append((row,corr,rhs,str(s),v))
 return cuts

def prune(box,cuts,passes=1):
 b=box.copy();alive=np.ones(len(b),bool)
 for _ in range(passes):
  lo,hi=correction(b)
  for row,corr,rhs,*_ in cuts:
   w=np.array(row,np.int64);c=np.array(corr,np.int64)
   z=(np.where(c>=0,lo,hi)*c).sum(axis=1)
   q=z//IS;rem=z%IS;lower=q*D+(rem*D)//IS
   B=rhs-lower
   terms=np.where(w>=0,b[:,:,0],b[:,:,1])*w;total=terms.sum(axis=1)
   alive &= total<=B
   res=(B-total)[:,None]+terms;pos=w>0;neg=w<0
   b[:,pos,1]=np.minimum(b[:,pos,1],-((-res[:,pos])//w[pos]))
   b[:,neg,0]=np.maximum(b[:,neg,0],res[:,neg]//w[neg])
   alive &= np.all(b[:,:,0]<=b[:,:,1],axis=1);b[~alive]=0
 return b,alive

def scan(b,ids,M=64):
 best=np.full(len(b),-10**18,dtype=np.int64);centers=np.zeros((len(b),2),dtype=np.int64);rs=np.zeros(len(b),np.int64)
 radii=list(map(Q,['.54','.56','.58','.60','.62','.64','.66','.68']))
 for ri,r in enumerate(radii):
  w,margin,u,uv=basis(r,M);E=residual_tail(b,r,True);base=fl(r*D*T)-margin-E*D*(T//U);uu=u.astype(float)/T
  for start in range(0,len(b),2048):
   ix=np.arange(start,min(start+2048,len(b)));bb=b[ix];lo=bb[:,:,0]@np.maximum(w,0)+bb[:,:,1]@np.minimum(w,0)
   upper=(lo[:,:2*M]+lo[:,2*M:]).min(axis=1)//2+base[ix]
   eligible=np.flatnonzero((upper>fl(Q(5153,10000)*D*T))&(upper>best[ix]));L=lo[eligible];jj=ix[eligible]
   if len(jj):
    slack=L.astype(float)/(D*T);c=np.zeros((len(jj),2));ii=np.arange(len(c))
    target=np.minimum(upper[eligible]/(D*T)-0.00001,.535)-base[jj]/(D*T)
    for _ in range(32):
     diff=slack-c@uu.T;j=diff.argmin(axis=1);err=np.maximum(0,target-diff[ii,j]);c-=err[:,None]*uu[j]
    c=np.clip(np.rint(c*D).astype(np.int64),-D,D);extra=np.abs(c).sum(axis=1);extra2=(extra*T+2*M*M-1)//(2*M*M)
    clear=(L-c@u.T).min(axis=1)+base[jj]-extra-extra2
    unshift=L.min(axis=1)+base[jj];use=unshift>clear;clear=np.maximum(clear,unshift);c[use]=0
    better=clear>best[jj];q=jj[better];best[q]=clear[better];centers[q]=c[better];rs[q]=ri
  print('radius',str(r),'certified >= .516',int((best>ce(Q(516,1000)*D*T)).sum()),flush=True)
 targets=list(map(Q,['.5153','.5155','.516','.518','.520','.522','.525']))
 out={str(float(t)):int((best>ce(t*D*T)).sum()) for t in targets}
 cert=[]
 for i in np.flatnonzero(best>ce(targets[0]*D*T)):
  cert.append({'id':int(ids[i]),'r':str(radii[rs[i]]),'center':centers[i].tolist(),'clearance_numerator':int(best[i]),'denominator':D*T})
 return out,cert,best

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--cuts-per-radius',type=int,default=32);ap.add_argument('--passes',type=int,default=2);args=ap.parse_args();t=time.monotonic()
 data=np.load(P/'c57b_r8_dual_pending.npz');ids=data['ids'];b=data['boxes'];assert len(ids)==107066
 cuts=bank(b,args.cuts_per_radius);assert all(make_cut(Q(s),v)==(row,corr,rhs) for row,corr,rhs,s,v in cuts)
 assert prune(np.zeros((1,11,2),dtype=np.int64),cuts)[1][0]
 a,alive=prune(b,cuts,args.passes);print('log PSD',len(cuts),'reject',int((~alive).sum()),'contract',int(np.any(a[alive]!=b[alive],axis=(1,2)).sum()),'seconds',time.monotonic()-t,flush=True)
 targets,cert,best=scan(a[alive],ids[alive]); print(targets,flush=True)
 byid={int(i):j for j,i in enumerate(ids[alive])};b2=a[alive];groups={}
 for v in cert:groups.setdefault(Q(v['r']),[]).append(v)
 for r,vs in groups.items():
  w,margin,u,uv=basis(r,64);rows=w.T.tolist();E=residual_tail(b2[[byid[v['id']] for v in vs]],r,True)
  for v,e in zip(vs,E):
   x,y=map(lambda z:Q(z,D),v['center']);assert x*x+y*y<Q('.5153')**2;threshold=margin+int(e)*D*(T//U)+ce((abs(x)+abs(y))*D*T/(2*64**2))+v['clearance_numerator']-fl(r*D*T)
   box=b2[byid[v['id']]].tolist()
   for row,(p,q) in zip(rows,uv):assert sum(min(l*z,h*z) for (l,h),z in zip(box,row))>=threshold+ce(D*T*(p*x+q*y))
  print('replay',str(r),len(vs),flush=True)
 with gzip.open(P/'c57b_r5_focus_frontier.json.gz','rt') as f:d=json.load(f)
 old=d['pending'];root=d['result']['root_volume'];target_results={}
 for tt,n in targets.items():
  keep=best<=ce(Q(tt)*D*T);pending=ids[alive][keep];target_results[tt]={'certified':n,'pending':len(pending),'pending_original_pct_root':float(Q(100*sum(vol(old[i]) for i in pending),root))}
 assert len(set(ids))==len(ids) and len({v['id'] for v in cert})==len(cert)
 keep=best<=ce(Q('.520')*D*T);np.savez_compressed(P/'c57b_r9_pending.npz',ids=ids[alive][keep],boxes=a[alive][keep])
 out={'input':len(ids),'cuts':len(cuts),'passes':args.passes,'rejected':int((~alive).sum()),'contracted':int(np.any(a[alive]!=b[alive],axis=(1,2)).sum()),'targets':target_results,'replayed':len(cert),'seconds':time.monotonic()-t,'note':'conditional on previous root coverage and arithmetic soundness; no global bound'}
 (P/'c57b_r9_results.json').write_text(json.dumps(out,indent=2));(P/'c57b_r9_log_witnesses.json').write_text(json.dumps(cuts));(P/'c57b_r9_certificates.json').write_text(json.dumps(cert));print(out,flush=True)
if __name__=='__main__':main()
