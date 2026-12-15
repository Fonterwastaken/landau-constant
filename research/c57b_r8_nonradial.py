#!/usr/bin/env python3
"""Conditional tail + free edge normal, exact support and winding replay."""
from c57b_r8 import *
from c57b_r7_contour import unit,dot,points
from c57b_r3 import C,Z,add,sub,scale,sq,winding,mul

@lru_cache(None)
def geom_setup(r,K,M):
 n=max(K);z=list(points(M));basis=[]
 for u in z:
  pw=[C(1)]
  for k in range(n):pw.append(mul(pw[-1],scale(u,r)))
  basis.append([pw[k] if i==0 or i%2 else (-pw[k][1],pw[k][0]) for i,k in enumerate(K)])
 return z,basis,None

def verify(box,r,c,M=64,R=Q(13,25)):
 z,basis,_=geom_setup(r,tuple(K),M);E=Q(int(residual_tail(np.array([box]),r)[0]),U);B=r+sum(2*k*k*r**k for k in range(3,N+1));gap=E+B/(2*M*M)
 box=[(int(l),int(h)) for l,h in box];mid=[Q(l+h,2*D) for l,h in box];poly=[]
 for u,bs in zip(z,basis):
  val=sub(scale(u,r),c)
  for x,v in zip(mid,bs):val=add(val,scale(v,x))
  poly.append(val)
 m=None
 for i in range(len(z)):
  j=(i+1)%len(z);v=unit(add(poly[i],poly[j]));assert sq(v)==1
  for k in (i,j):
   low=dot(sub(scale(z[k],r),c),v)
   for (l,h),a in zip(box,basis[k]):
    w=dot(v,a);low+=w*Q(l if w>=0 else h,D)
   low-=gap;m=low if m is None else min(m,low)
   if low<=R:return False,float(low)
 return winding(poly,Z)>0,float(m)

def main():
 data=np.load(P/'c57b_r8_pending.npz');ids=data['ids'];boxes=data['boxes'];M=64
 r=Q(3,5);z,basis,_=geom_setup(r,tuple(K),M);bs=np.array(basis,dtype=float)[::4];uv=np.array(z,dtype=float)[::4]*float(r);mid=boxes.mean(axis=2)/D;wid=(boxes[:,:,1]-boxes[:,:,0])/(2*D);scores=[]
 E=residual_tail(boxes,r)/U;B=float(r+sum(2*k*k*r**k for k in range(3,N+1)))/(2*M*M)
 for start in range(0,len(ids),2048):
  x=mid[start:start+2048];h=wid[start:start+2048];f=uv[None,:,:]+np.einsum('bi,nij->bnj',x,bs);norm=np.maximum(np.linalg.norm(f,axis=2),1e-12);v=f/norm[:,:,None];w=np.einsum('bnj,nij->bni',v,bs);lo=norm-np.einsum('bni,bi->bn',abs(w),h);scores.extend(lo.min(axis=1)-E[start:start+len(x)]-B)
 selected=np.argsort(scores,kind='stable')[-128:];cert=[];results=[]
 for i in selected:
  best=-1.;win=None
  for r in map(Q,['.58','.60','.62','.64','.66']):
   z,basis,_=geom_setup(r,tuple(K),M);bs=np.array(basis,dtype=float);uv=np.array(z,dtype=float)*float(r);f=uv+np.einsum('i,nij->nj',mid[i],bs);E=float(residual_tail(boxes[i:i+1],r)[0])/U;gap=E+float(r+sum(2*k*k*r**k for k in range(3,N+1)))/(2*M*M)
   for cx in [-.04,-.02,0,.02,.04]:
    for cy in [-.04,-.02,0,.02,.04]:
     g=f-[cx,cy];gg=g+np.roll(g,-1,axis=0);v=gg/np.maximum(np.linalg.norm(gg,axis=1)[:,None],1e-12);w=np.einsum('nj,nij->ni',v,bs);w2=np.einsum('nj,nij->ni',v,np.roll(bs,-1,axis=0));s1=np.sum(v*g,axis=1)-abs(w)@wid[i];s2=np.sum(v*np.roll(g,-1,axis=0),axis=1)-abs(w2)@wid[i];sc=float(np.minimum(s1,s2).min()-gap)
     if sc>best:best=sc;win=(r,(Q(str(cx)),Q(str(cy))))
  ok,m=verify(boxes[i],*win,M) if best>.52 else (False,None)
  if ok:
   cert.append({'id':int(ids[i]),'r':str(win[0]),'center':list(map(str,win[1])),'M':M,'margin':m})
   if m>.526:assert verify(boxes[i],*win,M,Q(263,500))[0]
  results.append({'id':int(ids[i]),'proposal':best,'accepted':ok})
 out={'tested':len(selected),'certified':len(cert),'best_proposal':max(v['proposal'] for v in results),'certificates':cert,'results':results};(P/'c57b_r8_nonradial_results.json').write_text(json.dumps(out,indent=2));print({k:v for k,v in out.items() if k not in ('results','certificates')},flush=True)
 seen={v['id'] for v in cert};keep=np.array([i not in seen for i in ids]);np.savez_compressed(P/'c57b_r8_final_pending.npz',ids=ids[keep],boxes=boxes[keep])
if __name__=='__main__':main()
