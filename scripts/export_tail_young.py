#!/usr/bin/env python3
"""R128: generate positive diagonal scalings for the actual R40 boxes.
All arithmetic is exact. Lean independently checks the matrix, majorants
and certificate inequality; this Python optimization is only a proposer.
"""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
import argparse, json, sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'research'))
import r40_tail as R40

def best_point(C,b):
    n=len(b);best=Q(-1);bestx=None
    for st in product(range(3),repeat=n):
        x=[b[i] if z==1 else Q(0) for i,z in enumerate(st)]
        free=[i for i,z in enumerate(st) if z==2]
        if free:
            v=R40.solve([[C[i][j] for j in free] for i in free],
                [-sum((C[i][j]*x[j] for j in range(n) if j not in free),Q(0)) for i in free])
            if v is None or any(t<0 or t>b[i] for i,t in zip(free,v)):continue
            for i,t in zip(free,v):x[i]=t
        val=sum((C[i][j]*x[i]*x[j] for i in range(n) for j in range(n)),Q(0))
        if val>best or (val==best and (sum(z>0 for z in x),sum(x))>(sum(z>0 for z in bestx),sum(bestx))):
            best,bestx=val,x
    return best,bestx

def components(C,b):
    remaining={i for i,u in enumerate(b) if u>0};out=[]
    while remaining:
        start=remaining.pop(); todo=[start];cc=[start]
        while todo:
            i=todo.pop()
            for j in list(remaining):
                if C[i][j]>0:
                    remaining.remove(j);todo.append(j);cc.append(j)
        out.append(cc)
    return out

def certificate(C,b):
    f,x=best_point(C,b);weights=[Q(1)]*len(b);n=len(b)
    for cc in components(C,b):
        if all(x[i]>0 for i in cc):
            for i in cc:weights[i]=x[i]
        else:
            assert all(x[i]==0 for i in cc)
            A=[[C[i][j] for j in cc] for i in cc]
            y=R40.solve(A,[Q(-1)]*len(cc))
            if y is None:
                if len(cc)==1:y=[Q(1)]
                else:
                    a=R40.solve([row[:-1] for row in A[:-1]],[-row[-1] for row in A[:-1]])
                    if a is not None:y=a+[Q(1)]
            assert y is not None and all(z>0 for z in y)
            for i,z in zip(cc,y):weights[i]=z
    diag=[C[i][i]+sum((C[i][j]*weights[j]/weights[i] for j in range(n) if i!=j and b[j]>0),Q(0)) if b[i]>0 else Q(0) for i in range(n)]
    bound=sum((max(Q(0),d)*t*t for d,t in zip(diag,b)),Q(0))
    assert bound==f==R40.quad_box(C,b)
    return f,weights

def matrices(r,M):
    p=[Q(0),Q(1,2),Q(0),Q(1,24),Q(2893,64000),(Q(7,30)+Q(3966,5000))/32,(Q(5,12)*Q(2893,1000)+Q(4721,6000))/64]
    pw=[Q(1)]+[Q(0)]*6
    for k in range(1,5):
        pw=[sum((p[i]*pw[n-i] for i in range(n+1)),Q(0)) for n in range(7)]
        ns=list(range(k+2,7));b=[r**n*pw[n] for n in ns]
        for j in range(4):
            C=[[Q(0) for m in ns] for n in ns]
            for i,n in enumerate(ns):
                C[i][i]=1-Q(n*n,M)
                if j:
                    m=n+j;w=abs(1-Q(n*m,M))/2
                    if m>6:C[i][i]+=w*Q(n,m)
                    else:C[i][ns.index(m)]=C[ns.index(m)][i]=w
            yield k,j,C,b

def configs():
    root=Path(__file__).resolve().parents[1]/'certificates/r47_0526'
    m=json.loads((root/'GLOBAL.json').read_text())
    for row in m['slabs']:
        i=row['slab']
        yield f'c{i}',1+Q(i,400)
    for row in m['slabs']:
        i=row['slab']
        method=row['method']
        # The final R51 union stores fine refinements as actual 'f'
        # records, rather than advertising a composite slab method.
        fine=method=='composite'
        if method=='r51':
            d=json.loads((root/f'slab-{i}'/'cover.json').read_text())
            fine=any(rec[0]=='f' for rec in d['records'])
        if fine:
            for sub in range(4):yield f'f{i}_{sub}',1+Q(4*i+sub,1600)

SPECS=[(Q(90,100),18),(Q(92,100),24),(Q(92,100),26),(Q(90,100),22),(Q(93,100),28)]

def rat(q):
    return f'(({q.numerator}:ℚ)/{q.denominator})'

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--channel',type=int,required=True,choices=range(5))
    p.add_argument('--output',type=Path,required=True)
    a=p.parse_args()
    ratio,M=SPECS[a.channel]
    lines=['import Landau.QuadraticBox','open Landau.QuadraticBox','namespace Landau.R128Archive','set_option maxHeartbeats 0','set_option maxRecDepth 100000']
    count=0
    for tag,A0 in configs():
        r=Q(int(10**6*A0*ratio),10**6)
        total=[Q(0)]*4
        for k,j,C,b in matrices(r,M):
            f,w=certificate(C,b)
            total[j]+=f/k
            name=f'{tag}_k{k}_j{j}'
            vec='!['+','.join(map(rat,w))+']'
            lines.append(f'def {name} : Block {5-k} := actualBlock {rat(r)} {M} {k} {j} {vec} {rat(f)}')
            lines.append(f'theorem {name}_checked : Check {name} := by')
            lines.append(f'  apply check_actualBlock')
            lines.append(f'  · intro i; fin_cases i <;> norm_num [{name}]')
            lines.append(f'  · norm_num [{name}, actualBlock, qbound, qrow, active, actualMatrix, actualBox, edge, powCoeff, majorant, Fin.sum_univ_succ, Finset.sum_range_succ]')
            count+=1
        assert total==list(R40.remainder(r,M)[1]), (tag,total)
    lines.append('end Landau.R128Archive')
    a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text('\n'.join(lines)+'\n')
    assert count==656,count
    print('R128 EXACT CERTIFICATES',a.channel,count,flush=True)
if __name__=='__main__':main()
