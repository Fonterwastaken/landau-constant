#!/usr/bin/env python3
"""LP proposes nonnegative dual weights; Python integers certify the lower bound.
Energy ellipsoids supply valid tangent halfspaces. This is not a full SDP solver.
"""
from c57b_r6 import *

def tangent_rows(b,D,K):
 energies,rows=constraints(D,K);p=[(int(l)+int(u))//2 for l,u in b]
 return rows+[( [2*q*z for q,z in zip(w,p)],B+sum(q*z*z for q,z in zip(w,p))) for w,B in energies]

def lower_dual(box,w,rows,m,H):
 assert H>0 and all(v>=0 for v in m) and len(rows)==len(m)
 v=[H*int(wj)+sum(int(k)*int(a[j]) for k,(a,B) in zip(m,rows)) for j,wj in enumerate(w)]
 return (sum(min(int(l)*z,int(u)*z) for (l,u),z in zip(box,v))-sum(int(k)*int(B) for k,(a,B) in zip(m,rows)))//H

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--focus',type=int,default=24);args=ap.parse_args()
 with gzip.open(P/'c57b_r5_focus_frontier.json.gz','rt') as f:d=json.load(f)
 D,K=d['D'],d['K'];orig=np.array(d['pending'],dtype=np.int64);a,alive,_,_=contract(orig,D,K,1)
 prev=json.loads((P/'c57b_r6_certificates.json').read_text());closed={c['id'] for c in prev};ids=np.array([i for i in np.flatnonzero(alive) if int(i) not in closed]);r=Q(3,5);M=48;w,gap=setup(max(K),K,r,M);W=w.astype(float)/T;uv=np.array([(float(x),float(y)) for x,y in directions(M)])
 score=[]
 for start in range(0,len(ids),4096):
  b=a[ids[start:start+4096]];score.extend(((b[:,:,0]/D)@np.maximum(W,0)+(b[:,:,1]/D)@np.minimum(W,0)).min(axis=1))
 pool=ids[np.argsort(score,kind='stable')[-2048:]];rank=[]
 for i in pool:
  b=a[i];lo=(b[:,0]/D)@np.maximum(W,0)+(b[:,1]/D)@np.minimum(W,0)+float(r-gap)
  res=linprog([0,0,-1],A_ub=np.column_stack((uv,np.ones(len(uv)))),b_ub=lo,bounds=[(-1,1),(-1,1),(None,None)],method='highs')
  if res.success and res.x[2]<.52:rank.append((float(res.x[2]),int(i)))
 chosen=[i for _,i in sorted(rank,reverse=True)[:args.focus]];H=10**12;out=[];witnesses=[]
 assert chosen
 for i in chosen:
  b=a[i];rows=tangent_rows(b,D,K);mat=np.array([v for v,B in rows],dtype=float);scale=np.maximum(1,np.max(abs(mat),axis=1));rhs=np.array([B for v,B in rows],float)/(D*scale);mat/=scale[:,None];bounds=[(int(l)/D,int(u)/D) for l,u in b];base=[];dual=[];multipliers=[]
  for v in w.T.tolist():
   low=sum(min(int(l)*z,int(u)*z) for (l,u),z in zip(b,v));base.append(low)
   res=linprog(np.array(v)/T,A_ub=mat,b_ub=rhs,bounds=bounds,method='highs')
   m=[max(0,round(float(z)*T*H/s)) for z,s in zip(-res.ineqlin.marginals,scale)] if res.success else [0]*len(rows)
   certified=lower_dual(b,v,rows,m,H)
   if certified<low:certified=low;m=[0]*len(rows)
   dual.append(certified);multipliers.append(m)
  def center(values):
   lo=np.array(values,dtype=float)/(D*T)+float(r-gap)
   res=linprog([0,0,-1],A_ub=np.column_stack((uv,np.ones(len(uv)))),b_ub=lo,bounds=[(-1,1),(-1,1),(None,None)],method='highs')
   assert res.success
   c=tuple(Q(round(float(z)*10**6),10**6) for z in res.x[:2]);threshold=ce((Q(13,25)-r+gap+(abs(c[0])+abs(c[1]))/(2*M*M))*D*T)+2*D*len(K)
   valid=all(v>threshold+ce(D*T*(c[0]*x+c[1]*y)) for v,(x,y) in zip(values,directions(M)))
   return float(res.x[2]),valid,c
  old,ok0,_=center(base);new,ok,c=center(dual)
  out.append({'id':int(i),'box_clearance':old,'dual_clearance':new,'box_certified':bool(ok0),'dual_certified':bool(ok),'improved_directions':sum(x>y for x,y in zip(dual,base))})
  if ok and not ok0:witnesses.append({'id':int(i),'r':str(r),'center':list(map(str,c)),'multipliers':multipliers})
 result={'tested':len(out),'baseline_shifted':sum(v['box_certified'] for v in out),'dual_shifted':sum(v['dual_certified'] for v in out),'dual_only':len(witnesses),'improved_directions':sum(v['improved_directions'] for v in out),'total_directions':len(out)*4*M,'max_gain':max(v['dual_clearance']-v['box_clearance'] for v in out),'rows':out,'note':'float center and LP proposal only; exact dual support and rational angular margin determine acceptance'}
 (P/'c57b_r6_dual_results.json').write_text(json.dumps(result,indent=2));(P/'c57b_r6_dual_witnesses.json').write_text(json.dumps(witnesses));print(json.dumps({k:v for k,v in result.items() if k!='rows'},indent=2))
if __name__=='__main__':main()
