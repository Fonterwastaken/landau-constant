#!/usr/bin/env python3
"""Combine conditional tails, free normals, and PSD-derived exact LP dual support.
Heuristic chooses contours; every accepted edge uses exact rational or integer bounds.
"""
from c57b_r8_adaptive import *
from c57b_r8_nonradial import geom_setup,unit,dot,sub,add,scale,sq,winding,Z

def proposal(box,M):
 mid=box.mean(axis=1)/D;wid=(box[:,1]-box[:,0])/(2*D);best=-1;win=None
 for r in map(Q,['.58','.60','.62','.64','.66']):
  z,bs,_=geom_setup(r,tuple(K),M);bs=np.array(bs,float);uv=np.array(z,float)*float(r);f=uv+np.einsum('i,nij->nj',mid,bs);gap=float(residual_tail(np.array([box]),r)[0])/U+float(r+sum(2*k*k*r**k for k in range(3,N+1)))/(2*M*M)
  for cx in [-.04,-.02,0,.02,.04]:
   for cy in [-.04,-.02,0,.02,.04]:
    g=f-[cx,cy];gg=g+np.roll(g,-1,axis=0);v=gg/np.maximum(np.linalg.norm(gg,axis=1)[:,None],1e-12);w=np.einsum('nj,nij->ni',v,bs);w2=np.einsum('nj,nij->ni',v,np.roll(bs,-1,axis=0));sc=float(np.minimum(np.sum(v*g,axis=1)-abs(w)@wid,np.sum(v*np.roll(g,-1,axis=0),axis=1)-abs(w2)@wid).min()-gap)
    if sc>best:best=sc;win=(r,(Q(str(cx)),Q(str(cy))))
 return best,win

def check(box,r,c,rows,M=64,R=Q(13,25),saved=None):
 z,bs,_=geom_setup(r,tuple(K),M);E=Q(int(residual_tail(np.array([box]),r)[0]),U);gap=E+(r+sum(2*k*k*r**k for k in range(3,N+1)))/(2*M*M);mid=[Q(int(l)+int(h),2*D) for l,h in box];poly=[]
 for u,base in zip(z,bs):
  v=sub(scale(u,r),c)
  for x,a in zip(mid,base):v=add(v,scale(a,x))
  poly.append(v)
 assert winding(poly,Z)>0
 b=box.tolist();attempted=0;good=0;bad=0;witness=[];minlow=1e9
 for i in range(len(z)):
  j=(i+1)%len(z);v=unit(add(poly[i],poly[j]));assert sq(v)==1
  # The midpoint need not satisfy the PSD constraints. Check its winding homotopy independently.
  assert dot(poly[i],v)>0 and dot(poly[j],v)>0
  for k in (i,j):
   const=dot(sub(scale(z[k],r),c),v);w=[fl(T*dot(v,a)) for a in bs[k]];th=ce(D*T*(R+gap-const))+2*D*len(K);raw=sum(min(l*q,h*q) for (l,h),q in zip(b,w));low=raw
   if raw<=th:
    attempted+=1
    if saved is not None:
     rec=saved[attempted-1];assert rec['edge']==i and rec['endpoint']==k;weights=rec['weights'];low=lower_dual(b,w,rows,weights,Hdual)
    else:
     _,ans=solve(b,w,rows);weights=ans[1] if ans else [0]*len(rows);low=lower_dual(b,w,rows,weights,Hdual);witness.append({'edge':i,'endpoint':k,'weights':weights})
    if low>th:good+=1
    else:bad+=1
   minlow=min(minlow,float(const-gap+Q(low-2*D*len(K),D*T)))
 if saved is not None:assert attempted==len(saved)
 return {'attempted':attempted,'dual_closed':good,'failed_endpoints':bad,'certified':bad==0,'lower_clearance':minlow},witness

def main():
 data=np.load(P/'c57b_r8_final_pending.npz');ids=data['ids'];boxes=data['boxes'];idx={int(i):j for j,i in enumerate(ids)};cuts=json.loads((P/'c57b_r8_adaptive_cuts.json').read_text());fixed=json.loads((P/'c57b_r8_psd_witnesses.json').read_text());cert=[];out=[]
 for id,extra in cuts.items():
  box=boxes[idx[int(id)]];rows=tangent_rows(box,D,K)+[cut(Q(s),v,w) for a,B,s,v,w in fixed+extra];best,(r,c)=proposal(box,64)
  stats,witness=check(box,r,c,rows);record={'id':int(id),'r':str(r),'c':list(map(str,c)),'baseline_proposal':best,**stats};out.append(record);print(record,flush=True)
  if stats['certified']:
   assert check(box,r,c,rows,saved=witness)[0]['certified'];cert.append({**record,'witness':witness})
 result={'tested':len(out),'certified':len(cert),'attempted':sum(v['attempted'] for v in out),'dual_closed':sum(v['dual_closed'] for v in out),'results':out,'certificates':cert};(P/'c57b_r8_dual_contour_results.json').write_text(json.dumps(result,indent=2));print({k:v for k,v in result.items() if k not in ('results','certificates')})
 seen={v['id'] for v in cert};keep=np.array([i not in seen for i in ids]);np.savez_compressed(P/'c57b_r8_dual_pending.npz',ids=ids[keep],boxes=boxes[keep])
if __name__=='__main__':main()
