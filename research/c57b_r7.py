#!/usr/bin/env python3
"""Integrated all-frontier contraction and shifted disk tests. No global proof."""
from c57b_r6 import *
from c57b_r5 import schur
import time

def load():
 with gzip.open(P/'c57b_r5_focus_frontier.json.gz','rt') as f:d=json.load(f)
 old=np.array(d['pending'],dtype=np.int64);D,K=d['D'],d['K']
 assert canonical(sorted(d['pending']))=='c113618e9548b4a70e8daaa20a23e14a51f43faa4e5eae2e7122870e788c6ca4'
 a,alive,_,_=contract(old,D,K,1)
 prev=json.loads((P/'c57b_r6_certificates.json').read_text())+json.loads((P/'c57b_r6_dual_witnesses.json').read_text());closed={v['id'] for v in prev}
 ids=np.array([i for i in np.flatnonzero(alive) if int(i) not in closed],dtype=np.int64)
 assert len(ids)==138618
 return d,old,ids,a[ids]

def shifted_batch(b,D,K,r,M=96):
 w,gap=setup(max(K),K,r,M)
 assert 2*D*sum(int(v) for v in np.max(np.abs(w),axis=1))<2**62
 lo=b[:,:,0]@np.maximum(w,0)+b[:,:,1]@np.minimum(w,0)
 threshold=ce((Q(13,25)-r+gap)*D*T)+2*D*len(K)
 uv=np.array([(float(x),float(y)) for x,y in directions(M)])
 pair=(lo[:,:2*M]+lo[:,2*M:]).min(axis=1)>2*threshold
 eligible=np.flatnonzero(pair);cert=[]
 if len(eligible):
  L=lo[eligible]; slack=(L-threshold).astype(float)/(D*T)
  c=np.zeros((len(L),2)); ii=np.arange(len(L))
  # Projection onto most violated half-plane: proposal only.
  for _ in range(24):
   diff=slack-c@uv.T; j=diff.argmin(axis=1); err=np.maximum(0,0.00002-diff[ii,j]);c-=err[:,None]*uv[j]
  c=np.rint(c*D).astype(np.int64);c=np.clip(c,-D,D)
  uvint=np.array([[fl(T*x),fl(T*y)] for x,y in directions(M)],dtype=np.int64)
  extra=np.abs(c).sum(axis=1); extra2=(extra*T+2*M*M-1)//(2*M*M)
  good=np.all(L>threshold+c@uvint.T+extra[:,None]+extra2[:,None],axis=1)
  for i,xy in zip(eligible[good],c[good]):cert.append((int(i),tuple(Q(int(v),D) for v in xy)))
 return cert,len(eligible)

def main():
 t=time.monotonic();d,old,ids,b=load();D,K=d['D'],d['K'];root=d['result']['root_volume'];initial=sum(vol(old[i]) for i in ids)
 b,alive,_,_=contract(b,D,K,3);print('after repeated contract',int(alive.sum()),flush=True)
 bad=np.zeros(len(b),dtype=bool)
 ix=np.flatnonzero(alive);bad[ix]=schur(b[ix],D);alive &= ~bad
 rejected=ids[~alive];print('Schur after contract',int(bad.sum()),'total reject',len(rejected),flush=True)
 found=np.zeros(len(ids),bool);cert=[];stats=[]
 for r in map(Q,['.58','.60']):
  tested=0;eligible=0;n=0;remain=np.flatnonzero(alive&~found)
  for start in range(0,len(remain),4096):
   j=remain[start:start+4096];res,e=shifted_batch(b[j],D,K,r);eligible+=e;tested+=len(j)
   for pos,c in res:
    i=j[pos];found[i]=True;n+=1;cert.append({'id':int(ids[i]),'r':str(r),'center':list(map(str,c)),'M':96})
  stats.append({'r':str(r),'tested':tested,'eligible':eligible,'new_certificates':n});print(stats[-1],flush=True)
 pending=ids[alive&~found];cv=sum(vol(old[v['id']]) for v in cert);rv=sum(vol(old[i]) for i in rejected);pv=sum(vol(old[i]) for i in pending);assert cv+rv+pv==initial
 for v in cert[:10]+cert[-10:]:
  i=int(np.searchsorted(ids,v['id']));assert ids[i]==v['id'] and shifted_check(b[i],D,K,Q(v['r']),tuple(map(Q,v['center'])),v['M'])
 out={'input':len(ids),'rejected':len(rejected),'schur_rejected':int(bad.sum()),'certified':len(cert),'pending':len(pending),'pending_pct_root':float(Q(100*pv,root)),'rejected_pct_root':float(Q(100*rv,root)),'certified_pct_root':float(Q(100*cv,root)),'contracted_pending_pct_root':float(Q(100*sum(map(vol,b[alive&~found])),root)),'stats':stats,'seconds':time.monotonic()-t,'four_benchmark_status':{str(i):('certified' if i in {v['id'] for v in cert} else 'rejected' if i in rejected else 'pending') for i in [164183,164184,163254,163253]}}
 (P/'c57b_r7_results.json').write_text(json.dumps(out,indent=2));(P/'c57b_r7_certificates.json').write_text(json.dumps(cert));np.savez_compressed(P/'c57b_r7_pending.npz',ids=pending,boxes=b[alive&~found]);print(json.dumps(out,indent=2))
if __name__=='__main__':main()
