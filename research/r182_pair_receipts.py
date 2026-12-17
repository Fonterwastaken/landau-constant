#!/usr/bin/env python3
"""R182 exact replay of all pair-only slab-20 leaves; untrusted receipt generator.
Fixed-point bounds enclose the finite rational series in ReflectiveProfile,
not just the logarithm. The generated receipts still require Lean checking.
"""
from fractions import Fraction as Q
from math import isqrt
from functools import lru_cache
import numpy as np
import json, argparse, hashlib
from pathlib import Path
T=4096;DS=65536;RS=10**6;CS=10**6;FS=10**9;BS=10**8
P=10**18;N=160
A0=Q(21,20);A1=R=Q(263,250);KAP=Q(231,10000)
PIN='23694a46a7bb5c46f2c8e518392b9c38738a55d5f54ce0de0e4ec81331887eee'
def req(b,msg):
    if not b: raise ValueError(msg)
def floor(q): return q.numerator//q.denominator
def ceil(q): return -floor(-q)
def up(a,b): return -((-a)//b)
@lru_cache(maxsize=200000)
def logs(x):
    """lo <= logLoQ N x; logHiQ N x <= hi, both scaled by P."""
    req(0<x<=1,('log range',x))
    z=(1-x)/(1+x);l=floor(z*P);h=ceil(z*P)
    l2=l*l//P;h2=up(h*h,P);a=l;b=h;lo=hi=0
    for k in range(N):
        lo+=a//(2*k+1);hi+=up(b,2*k+1)
        a=a*l2//P;b=up(b*h2,P)
    req(h2<P,'tail denominator')
    return Q(2*lo,P),Q(2*hi+up(2*b*P,P-h2),P)
def channel(r,M):
    K=r*r/(4*M); top=2*A0/(A0*A0-r*r);dmin=A0-r
    hmin=Q(floor(dmin*(1+logs(dmin)[0])*P),P)
    l,h=logs(1/top);penalty=K*(top*top-1)
    caplo=l-penalty;caphi=h-penalty
    capi=floor(caplo*BS)
    req(capi==floor(caphi*BS),('ambiguous clipped top tick',r,M))
    eTop=Q(capi,BS)
    req(0<hmin and 2*K/hmin**2<=1 and eTop>=0,'channel good')
    return dict(K=K,top=top,dmin=dmin,hmin=hmin,eTop=eTop,precision=N)
def cell(c,idx,v):
    val=Q(v,BS)
    if not v:return dict(D=Q(0),hlo=Q(0),hhi=Q(0),v=val)
    D=Q(max(isqrt(10**18*idx//DS)+1,ceil(c['dmin']*10**9)),10**9)
    req(0<D<1,('positive cell D',idx,D))
    l,h=logs(D)
    hlo=Q(floor(D*(1+l)*P),P);hhi=Q(ceil(D*(1+h)*P),P)
    req(0<hlo<=hhi<=1,'H bounds')
    L=logs(hhi)[0]-c['K']*(hlo**-2-1)
    req(0<=val<=min(c['eTop'],L),('cell fails',idx,v,str(L-val)))
    return dict(D=D,hlo=hlo,hhi=hhi,v=val)
def geometry(box,rad,lo,hi,r,cos):
    ix=np.arange(T,dtype=np.int64);a=ix-hi;b=ix+1-lo
    cs=np.minimum(cos[a%T],cos[b%T]);cs=np.where((b-T//2)//T>=-((-(a-T//2))//T),-CS,cs)
    rr=int(r*RS)
    d=rad*rad+rr*rr-(2*rad*rr*cs)//CS
    idx=np.clip((d*DS+RS**2-1)//RS**2,0,DS)
    return idx,cs
def angle_receipt(t,lo,hi,co,cos):
    # All tick endpoints are exact rational multiples of 2*pi/T.
    # A common period must enclose the ENTIRE difference interval.
    if co==-CS:
        return [0,0]
    a=t-hi;b=t+1-lo;m=(a+T//2)//T
    A=max(abs(a-m*T),abs(b-m*T))
    req(0<=A<=T//2 and -A<=a-m*T<=b-m*T<=A,('angle interval',t,lo,hi))
    req(co<=int(cos[A]),('cos receipt',t,lo,hi,co,A))
    return [A,m]
def radii(box):
    hl,hh,dl,dh=box;dl=Q(dl,RS);dh=Q(dh,RS)
    p=min(A1+2*dh,R+KAP*dh*(1-dh/R)+dh)
    q=min(A1,R+KAP*dl*(1-dl/R)-dl)
    return ceil(p*RS),ceil(q*RS)
def score(grid,values,caps):
    total=sum(map(int,values));base=grid['base'];scale=BS*FS
    for j in range(4):
        sums=[0]*4 if j==0 else [sum(int(a)*int(b) for a,b in zip(values,x,strict=True)) for x in grid['four'][j-1]]
        a,b,c,d=sums;root=0 if j==0 else isqrt(max(0,a,-b)**2+max(0,c,-d)**2)//j
        if Q(total*base//T+root,scale)>Q(caps[j]):
            req(Q(total*base,T*scale)+Q(root,scale)>Q(caps[j]),'score lower')
            return dict(j=j,root=Q(root,scale),cap=Q(caps[j]),sums=sums)
    return None
def audit(records,rows,grid,tables,original=None):
    cos=np.asarray(grid['cos'],dtype=np.int64);channels=[channel(Q(r),M) for r,M,_ in rows]
    cells={};data=[];positive=0
    for i,rec in enumerate(records):
        if rec[0]!='p':continue
        box=rec[1];hl,hh,_,_=box;pr,qr=radii(box)
        for k,(rs,M,caps) in enumerate(rows):
            r=Q(rs);c=channels[k];tab=tables[k]
            pi,pc=geometry(box,pr,-hh,-hl,r,cos);qi,qc=geometry(box,qr,T//2+hl,T//2+hh,r,cos)
            pv=tab[pi];qv=tab[qi];v=np.maximum(pv,qv)
            if original is not None:req(np.array_equal(v,original[i][k]),('original profile mismatch',i,k))
            s=score(grid,v,caps)
            if s is None:continue
            receipt=[]
            for t in range(T):
                side=0 if pv[t]>=qv[t] else 1
                idx=int((pi if side==0 else qi)[t]);co=int((pc if side==0 else qc)[t]);val=int(v[t]);rad=pr if side==0 else qr
                key=f'{k}:{idx}' if val else f'{k}:zero'
                if key not in cells:cells[key]=cell(c,idx,val)
                cert=cells[key];req(cert['v']==Q(val,BS),'cell reuse')
                if val:
                    positive+=1
                    B=Q(rad,RS);cl=Q(co,CS)
                    req(r*r+B*B-2*r*B*cl<=cert['D']**2,('distance',i,t,idx))
                lo,hi=(-hh,-hl) if side==0 else (T//2+hl,T//2+hh)
                A,m=angle_receipt(t,lo,hi,co,cos) if val else (0,0)
                receipt.append([side,idx,co,key,A,m])
            data.append(dict(index=i,box=box,channel=k,score=s,radii=[pr,qr],panels=receipt))
            print('PAIR',i,'channel',k,'frequency',s['j'],'4096 panel receipts PASS',flush=True)
            break
        else: raise ValueError(('no ordinary score',i))
    req(len(data)==20,'20 pair records');req(sum(len(x['panels']) for x in data)==81920,'panel count')
    print('R182 20/20 pair scores; 81920/81920 panel receipts;',positive,'positive;',len(cells),'distinct cell receipts PASS',flush=True)
    return dict(channels=channels,cells=cells,records=data,grid=grid)
def main():
    from r43_verify import load_solver
    from export_pair_scores import common
    from r21_gu_cover import cosp,lower
    package=Path(__file__).resolve().parents[1]/'certificates'/'r47_0526'
    raw=(package/'GLOBAL.json').read_bytes();req(hashlib.sha256(raw).hexdigest()==PIN,'manifest hash')
    row=json.loads(raw)['slabs'][20];raw=(package/'slab-20'/'cover.json').read_bytes();req(hashlib.sha256(raw).hexdigest()==row['cover_sha256'],'cover hash')
    archive=json.loads(raw);rows=archive['energy_bounds'];records=[r for r in archive['tree'] if r[0]!='s']
    H=load_solver('r36',20);grid=common(H);grid['cos']=[max(-CS,lower(cosp(t),CS)) for t in range(T)]
    req(rows==[[str(c[0]),c[1],list(map(str,c[3]))] for c in H.CHANNELS],'channel identity')
    original={i:list(H.pair(tuple(rec[1]))) for i,rec in enumerate(records) if rec[0]=='p'}
    result=audit(records,rows,grid,[c[-1] for c in H.CHANNELS],original)
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path);args=p.parse_args()
    if args.output: args.output.write_text(json.dumps(result,default=str,separators=(',',':'))+'\n')
if __name__=='__main__':main()
