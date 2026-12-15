#!/usr/bin/env python3
"""Multi-radius residual energy: exact convex combinations of Parseval constraints."""
import c57b_r9 as r9
from c57b_r8 import Q,P,D,K,N,T,U,ce,fl,residual_tail as single_tail,basis,SS
from functools import lru_cache
import numpy as np,json,time
S=10**4;H=10**8
@lru_cache(None)
def mixtures(r):
 out=[];ss=[s for s in SS if s>r]
 for s,t in zip(ss,ss[1:]):
  for a in map(Q,['.25','.50','.75']):
   b=1-a
   weights=lambda k:k*k*(a*s**(2*k-2)+b*t**(2*k-2))
   w=np.array([fl(S*weights(k)) for k in K],dtype=np.int64)
   B=ce(S*D*D*(a*((1-s*s)**-2-1)+b*((1-t*t)**-2-1)))
   M=32;q=(r/t)**2
   factor=sum(r**(2*k)/weights(k) for k in range(N+1,M+1))+t*t*q**(M+1)/(b*(M+1)**2*(1-q))
   assert (2*D)**2*sum(map(int,w))+B<2**62
   out.append((w,B,ce(H*factor)))
 return out

def mixed_tail(box,r,conditional=True):
 best=single_tail(box,r,conditional)
 if not conditional:return best
 m=np.maximum(np.maximum(box[:,:,0],-box[:,:,1]),0);m=m*m
 for w,B,C in mixtures(r):
  rem=B-m@w;rem=(np.maximum(rem,0)+D*D-1)//(D*D)
  assert int(np.max(rem))*C<2**62
  v=rem*C;cap=np.sqrt(v).astype(np.int64)+1;assert np.all(cap*cap>=v)
  best=np.minimum(best,cap)
 return best

def main():
 t=time.monotonic();data=np.load(P/'c57b_r9_pending.npz');ids=data['ids'];b=data['boxes'];r=Q(3,5)
 before=single_tail(b,r);after=mixed_tail(b,r);assert np.all(after<=before)
 print('tail comparison at .6',len(b),int((after<before).sum()),float(np.median(before)/U),float(np.median(after)/U),float(np.max(before-after)/U),flush=True)
 r9.residual_tail=mixed_tail
 targets,cert,best=r9.scan(b,ids)
 prev=json.loads((P/'c57b_r9_certificates.json').read_text());prev={v['id']:v for v in prev};new=[v for v in cert if v['id'] not in prev or v['clearance_numerator']>prev[v['id']]['clearance_numerator']]
 byid={int(i):j for j,i in enumerate(ids)};groups={}
 for v in new:groups.setdefault(Q(v['r']),[]).append(v)
 for r,vs in groups.items():
  w,margin,u,uv=basis(r,64);rows=w.T.tolist();E=mixed_tail(b[[byid[v['id']] for v in vs]],r)
  for v,e in zip(vs,E):
   x,y=map(lambda z:Q(z,D),v['center']);assert x*x+y*y<Q('.5153')**2;threshold=margin+int(e)*D*(T//U)+ce((abs(x)+abs(y))*D*T/(2*64**2))+v['clearance_numerator']-fl(r*D*T)
   box=b[byid[v['id']]].tolist()
   for row,(p,q) in zip(rows,uv):assert sum(min(l*z,h*z) for (l,h),z in zip(box,row))>=threshold+ce(D*T*(p*x+q*y))
  print('mixed replay',str(r),len(vs),flush=True)
 nnew={}
 for q in map(Q,['.5153','.5155','.516','.518','.520','.522','.525']):
  threshold=ce(q*D*T);nnew[str(float(q))]=sum(v['clearance_numerator']>threshold and (v['id'] not in prev or prev[v['id']]['clearance_numerator']<=threshold) for v in new)
 keep=best<=ce(Q('.520')*D*T);np.savez_compressed(P/'c57b_r9_mixed_pending.npz',ids=ids[keep],boxes=b[keep])
 out={'input':len(b),'tail_improved_at_.6':int((after<before).sum()),'median_single_at_.6':float(np.median(before)/U),'median_mixed_at_.6':float(np.median(after)/U),'max_improvement_at_.6':float(np.max(before-after)/U),'new_certificates_per_target':nnew,'improved_witnesses':len(new),'pending_at_.520':int(keep.sum()),'seconds':time.monotonic()-t}
 (P/'c57b_r9_mixed_results.json').write_text(json.dumps(out,indent=2));(P/'c57b_r9_mixed_certificates.json').write_text(json.dumps(new));print(out,flush=True)
if __name__=='__main__':main()
