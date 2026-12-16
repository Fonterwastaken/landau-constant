#!/usr/bin/env python3
"""Export untrusted exact Fourier score transcripts for archived pair records.

The exporter does NOT certify real profile/arc enclosures. Those must be
checked by Lean separately. It preserves actual original solver vectors,
common outward trigonometric arrays, and the precise rational caps. It
does not replace failed or phase-specific scores by a success flag.
"""
from pathlib import Path
from fractions import Fraction as Q
from math import isqrt
from collections import Counter
import argparse, hashlib, json
from r43_verify import load_solver

ROOT=Path(__file__).resolve().parents[1]
PACKAGE=ROOT/'certificates'/'r47_0526'
PIN='23694a46a7bb5c46f2c8e518392b9c38738a55d5f54ce0de0e4ec81331887eee'

def rle(xs):
    out=[]
    for x in xs:
        x=int(x)
        if out and out[-1][1]==x:out[-1][0]+=1
        else:out.append([1,x])
    return out

def dot(a,b):
    # No int64 overflow is possible here: Python ints throughout.
    return sum(int(x)*int(y) for x,y in zip(a,b,strict=True))

def score(H,ch,v):
    """Match the ordinary score rule, not phase-specific Hessian cuts."""
    T,BS,FS=H.T,H.BS,H.FS
    lo=H.lower(H.TAU,FS)
    scale=BS*FS
    vals=[int(x) for x in v]
    if min(vals,default=0)<0 or len(vals)!=T:raise ValueError('bad profile')
    J0=sum(vals)*lo//T
    for j in range(4):
        cap=Q(ch[3][j])
        if j==0:
            sums=[0,0,0,0]
            root=0
        else:
            sums=[dot(vals,a) for a in H.FOUR[j-1]]
            a,b,c,d=sums
            root=isqrt(max(0,a,-b)**2+max(0,c,-d)**2)//j
        if Q(J0+root,scale)>cap:
            # The rational checker uses the exact unweighted lower
            # sum before floor, and the four signed interval sums / j.
            den=max(1,j)*scale
            a,b,c,d=sums
            s=Q(root,scale)
            assert s*s<=Q(max(0,a,-b)**2+max(0,c,-d)**2,den**2)
            assert Q(sum(vals)*lo,T*scale)+s>cap
            return dict(j=j,root=str(s),cap=str(cap),profile=rle(vals),
                        signed_sums=sums,unweighted_numerator=sum(vals)*lo,
                        unweighted_denominator=T*scale)
    return None

def common(H):
    return dict(T=H.T,BS=H.BS,FS=H.FS,base=H.lower(H.TAU,H.FS),
        A0=str(H.A0),A1=str(H.A1),
        four=[[[int(x) for x in a] for a in group] for group in H.FOUR],
        channels=[dict(r=str(c[0]),M=c[1],K=str(c[2]),caps=list(map(str,c[3])))
                  for c in H.CHANNELS])

def one(H,b):
    for k,(ch,v) in enumerate(zip(H.CHANNELS,H.pair(tuple(b)),strict=True)):
        s=score(H,ch,v)
        if s is not None:
            s['channel']=k
            return s
    return None

def export(i):
    m=(PACKAGE/'GLOBAL.json').read_bytes()
    if hashlib.sha256(m).hexdigest()!=PIN:raise ValueError('manifest hash')
    row=json.loads(m)['slabs'][i]
    p=PACKAGE/f'slab-{i}'/'cover.json'
    data=p.read_bytes()
    if hashlib.sha256(data).hexdigest()!=row['cover_sha256']:raise ValueError('cover hash')
    d=json.loads(data)
    method=row['method']
    H=load_solver('r46' if method=='r51' else method,i)
    archive=d['records'] if method=='r51' else [r for r in d['tree'] if r[0]!='s']
    records=[]
    unsupported=[]
    counts=Counter()
    for k,r in enumerate(archive):
        t=r[0];counts[t]+=1
        if t=='p':
            solver=H;kind='current'
        elif t=='q' and r[2][0]=='p':
            solver=H._old;kind='old'
        else:
            continue
        s=one(solver,r[1])
        if s is None:
            # The original may use a fixed Hessian phase. It is not
            # exported as an ordinary Fourier certificate.
            unsupported.append(dict(index=k,tag=t,rect=r[1],reason='no ordinary score'))
        else:
            records.append(dict(index=k,rect=r[1],solver=kind,score=s))
    return dict(slab=i,manifest_sha256=PIN,cover_sha256=row['cover_sha256'],
                tag_counts=dict(counts),current=common(H),old=common(H._old) if hasattr(H,'_old') else None,
                records=records,unsupported=unsupported)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--slab',type=int,required=True,choices=range(21))
    p.add_argument('--output',type=Path,required=True)
    a=p.parse_args()
    d=export(a.slab)
    a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text(json.dumps(d,separators=(',',':'))+'\n')
    print('PAIR EXPORT',a.slab,len(d['records']),'ordinary scores;',len(d['unsupported']),'not exported',flush=True)

if __name__=='__main__':main()
