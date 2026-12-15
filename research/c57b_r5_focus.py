"""Selective refinement of the actual R5 frontier. Exact acceptance, heuristic priority only."""
from c57b_r5 import *
def main():
 t0=time.monotonic()
 with gzip.open(P/'c57b_r5_frontier.json.gz','rt') as f:d=json.load(f)
 D=d['D'];K=d['K'];root=d['result']['root_volume'];a=np.array(d['pending'],dtype=np.int64);old=sum(map(vol,a));assert old==d['result']['pending_volume']
 setups=[(r,*setup(max(K),K,r,48)) for r in map(Q,['.56','.58','.60','.62','.64','.66','.68'])]
 def score(a):
  best=np.full(len(a),-np.inf)
  for r,w,gap in setups:
   W=w[:,::6].astype(float)/T
   for start in range(0,len(a),8192):
    b=a[start:start+8192];x=b[:,:,0].astype(float)/D;y=b[:,:,1].astype(float)/D
    m=(x@np.maximum(W,0)+y@np.minimum(W,0)).min(axis=1)+float(r-gap)
    best[start:start+len(b)]=np.maximum(best[start:start+len(b)],m)
  return best
 scores=score(a);idx=np.argsort(scores,kind='stable')[-512:];keep=np.ones(len(a),dtype=bool);keep[idx]=False;rest=a[keep];a=a[idx];focusvol=sum(map(vol,a));restvol=sum(map(vol,rest));assert restvol+focusvol==old
 print('initial focus best',scores[idx].max(),'worst',scores[idx].min(),'volume',float(Q(focusvol*100,root)),flush=True)
 stats=[];certs=[];rv=cv=rn=cn=0;deferred=[]
 for depth in range(12):
  n=len(a);bad=schur(a,D);v=sum(map(vol,a[bad]));rv+=v;rn+=int(bad.sum());a=a[~bad];found=np.zeros(len(a),dtype=bool)
  for r,w,gap in setups:
   ids=np.flatnonzero(~found);W=w[:,::4].astype(float)/T;threshold=float(Q(13,25)-r+gap)
   for start in range(0,len(ids),8192):
    ix=ids[start:start+8192];b=a[ix];x=b[:,:,0].astype(float)/D;y=b[:,:,1].astype(float)/D
    j=ix[(x@np.maximum(W,0)+y@np.minimum(W,0)).min(axis=1)>threshold]
    if len(j):
     good=j[exact_cert(a[j],D,r,w,gap)];found[good]=True;certs.extend({'r':str(r),'box':b.tolist()} for b in a[good])
  v2=sum(map(vol,a[found]));cv+=v2;cn+=int(found.sum());a=a[~found]
  if len(a)>4096:
   ss=score(a);ii=np.argsort(ss,kind='stable')[-4096:];kk=np.ones(len(a),dtype=bool);kk[ii]=False;deferred.append(a[kk]);a=a[ii]
  remain=sum(map(vol,a))+sum(sum(map(vol,x)) for x in deferred);assert rv+cv+remain==focusvol
  row={'depth':depth,'tested':n,'new_rejected':int(bad.sum()),'new_certified':int(found.sum()),'active':len(a),'certified_pct_focus':float(Q(cv*100,focusvol)),'seconds':round(time.monotonic()-t0,2)};stats.append(row);print(row,flush=True)
  if depth==11 or len(a)==0:break
  weights=np.array([7**k*10**(max(K)-k) for k in K],dtype=np.int64);ix=np.argmax((a[:,:,1]-a[:,:,0])*weights,axis=1);i=np.arange(len(a));m=(a[i,ix,0]+a[i,ix,1])//2
  assert np.all(m>a[i,ix,0]);left=a.copy();right=a.copy();left[i,ix,1]=m;right[i,ix,0]=m;a=np.concatenate((left,right))
 pending=np.concatenate([rest,a]+deferred);pv=sum(map(vol,pending));assert pv+rv+cv==old
 result={'rounds':stats,'focus_initial_boxes':512,'focus_initial_volume':focusvol,'new_rejected':rn,'new_certified':cn,'rejected_volume':rv,'certified_volume':cv,'pending_volume':pv,'root_volume':root,'certified_pct_root':float(Q(cv*100,root)),'certified_pct_focus':float(Q(cv*100,focusvol)),'pending_pct_root':float(Q(pv*100,root)),'pending_count':len(pending),'note':'selection heuristic, proof decisions exact; not a new global bound'}
 (P/'c57b_r5_focus_results.json').write_text(json.dumps(result,indent=2));
 with gzip.open(P/'c57b_r5_focus_frontier.json.gz','wt') as f:json.dump({'D':D,'K':K,'pending':pending.tolist(),'result':result,'certified':certs},f)
if __name__=='__main__':main()
