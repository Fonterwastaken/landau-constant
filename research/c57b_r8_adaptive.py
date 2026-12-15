#!/usr/bin/env python3
"""Adaptive SDP outer approximation by singular-vector separation.
Benchmarks worst radial directions on 8 unresolved cells; not whole-cell certificates.
Every reported dual lower bound is checked with exact integers.
"""
from c57b_r8 import *
from c57b_r6_dual import tangent_rows,lower_dual
from scipy.optimize import linprog
Hdual=10**12

def singular_cut(x,s):
 n=8;mat=np.eye(n,dtype=complex)
 for k in range(3,9):
  c=x[0] if k==3 else x[2*k-7]+1j*x[2*k-6];j=np.arange(n-k+1);mat[j+k-1,j]=c*float(k*s**(k-1))
 a,sv,vh=np.linalg.svd(mat);v=[(int(round(z.real*256)),int(round(z.imag*256))) for z in vh[0].conj()];w=[(int(round(z.real*256)),int(round(z.imag*256))) for z in a[:,0]]
 row,B=cut(s,v,w);return row,B,str(s),v,w,float(sv[0]-1/(1-float(s)**2))

def solve(b,v,rows):
 mat=np.array([a for a,B in rows],dtype=float);norm=np.maximum(1,np.max(abs(mat),axis=1));rhs=np.array([B for a,B in rows],float)/(D*norm);mat/=norm[:,None]
 res=linprog(np.array(v)/T,A_ub=mat,b_ub=rhs,bounds=[(int(l)/D,int(u)/D) for l,u in b],method='highs')
 if not res.success:return None,None
 m=[max(0,round(float(z)*T*Hdual/s)) for z,s in zip(-res.ineqlin.marginals,norm)];low=lower_dual(b,v,rows,m,Hdual);return res.x,(low,m)

def main():
 data=np.load(P/'c57b_r8_final_pending.npz');ids=data['ids'];boxes=data['boxes'];idx={int(i):j for j,i in enumerate(ids)};results=json.loads((P/'c57b_r8_nonradial_results.json').read_text());chosen=[v['id'] for v in sorted(results['results'],key=lambda x:x['proposal'],reverse=True) if not v['accepted']][:8]
 stored=json.loads((P/'c57b_r8_psd_witnesses.json').read_text());global_rows=[(a,B) for a,B,s,v,w in stored];assert all(cut(Q(s),v,w)==(a,B) for a,B,s,v,w in stored)
 r=Q(3,5);w,margin,u,uv=basis(r,64);out=[];allcuts={}
 for id in chosen:
  b=boxes[idx[id]];allcuts[str(id)]=[];rows=tangent_rows(b,D,K)+global_rows;lo=(b[:,0]@np.maximum(w,0)+b[:,1]@np.minimum(w,0));dirs=np.argsort(lo)[:8]
  for j in dirs:
   v=w[:,j].tolist();raw=int(lo[j]);x,ans=solve(b,v,rows);fixed=raw if ans is None else max(raw,ans[0]);adaptive=fixed;new=[]
   for _ in range(5):
    if x is None:break
    candidates=[singular_cut(x,s) for s in map(Q,['.4','.5','.6','.65','.7','.75','.8'])];candidates=[c for c in candidates if np.dot(c[0],x)*D>c[1]+1]
    if not candidates:break
    c=max(candidates,key=lambda x:x[-1]);rows.append((c[0],c[1]));new.append(c[:-1]);allcuts[str(id)].append(c[:-1]);x,ans=solve(b,v,rows)
    if ans and ans[0]>adaptive:adaptive=ans[0]
   out.append({'id':id,'direction':int(j),'box_lower':raw,'fixed_dual_lower':fixed,'adaptive_dual_lower':adaptive,'new_cuts':len(new),'gain':float(Q(adaptive-fixed,D*T))});print(out[-1],flush=True)
 (P/'c57b_r8_adaptive_cuts.json').write_text(json.dumps(allcuts));result={'tested':len(out),'fixed_improved':sum(v['fixed_dual_lower']>v['box_lower'] for v in out),'adaptive_improved':sum(v['adaptive_dual_lower']>v['fixed_dual_lower'] for v in out),'new_cuts':sum(v['new_cuts'] for v in out),'max_adaptive_gain':max(v['gain'] for v in out),'results':out};(P/'c57b_r8_adaptive_results.json').write_text(json.dumps(result,indent=2));print({k:v for k,v in result.items() if k!='results'})
if __name__=='__main__':main()
