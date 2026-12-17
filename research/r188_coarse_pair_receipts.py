#!/usr/bin/env python3
"""R188: replace the fixed 4096-panel pair certificates by independently
computed coarser panels whenever the exact score remains strictly positive.
Every accepted panel encloses the ENTIRE angular interval.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import isqrt
from pathlib import Path
import argparse, hashlib, json
import numpy as np
import r182_pair_receipts as base
from r182_pair_receipts import T,DS,RS,CS,FS,BS,A0,A1,R,PIN,req,floor,ceil,channel,cell,radii
from r179_grid_arc_receipts import endpoint,PI_LO
from r28_fast_table import table
@lru_cache(None)
def grid(count,j):
    step=T//count
    out=[]
    for t in range(0,T,step):
        a,b=endpoint(j*t),endpoint(j*(t+step))
        out.append([floor((b["sl"]-a["su"])*FS/j),ceil((b["su"]-a["sl"])*FS/j),
                    floor((a["cl"]-b["cu"])*FS/j),ceil((a["cu"]-b["cl"])*FS/j)])
    return out

def geometry(rad,lo,hi,r,count,cos):
    step=T//count;ix=np.arange(count,dtype=np.int64)*step;a=ix-hi;b=ix+step-lo
    cs=np.minimum(cos[a%T],cos[b%T])
    cs=np.where((b-T//2)//T>=-((-(a-T//2))//T),-CS,cs)
    rr=int(r*RS)
    d=rad*rad+rr*rr-(2*rad*rr*cs)//CS
    idx=np.clip((d*DS+RS**2-1)//RS**2,0,DS)
    return idx,cs

def score(values,caps,count):
    scale=BS*FS;wt=floor(2*PI_LO*FS/count)
    J=Q(sum(map(int,values)),BS)*Q(wt,FS)
    for j in range(4):
        sums=[0]*4 if j==0 else [sum(int(a)*int(b) for a,b in zip(values,x,strict=True))
                                   for x in zip(*grid(count,j))]
        a,b,c,d=sums;root=isqrt(max(0,a,-b)**2+max(0,c,-d)**2)
        margin=J+Q(root,scale)-Q(caps[j])
        if margin>0:
            return dict(j=j,root=Q(root,scale),cap=Q(caps[j]),w=Q(wt,FS),margin=margin)
    return None

def shorten_series(rows,channels,shared):
    """Regenerate, never round down, every selected finite-series receipt.
    The original score values, distance upper bounds and channel cap stay fixed.
    A failure is fatal, not silently replaced by an unchecked approximation.
    """
    precisions={0:56,2:64,3:56}
    new_channels=list(channels)
    new_cells={}
    try:
        for k,(rs,M,_) in enumerate(rows):
            base.N=precisions.get(k,160)
            base.logs.cache_clear()
            old=channels[k]
            ch=base.channel(Q(rs),M)
            req(all(ch[x]==old[x] for x in ("K","top","dmin","eTop")),("changed channel",k))
            new_channels[k]=ch
            for key,ce in shared.items():
                a,idx=key.split(":")
                if int(a)!=k:continue
                tick=ce["v"]*BS
                req(tick.denominator==1,"integer profile tick")
                fresh=base.cell(ch,0 if idx=="zero" else int(idx),int(tick))
                req(fresh["D"]==ce["D"] and fresh["v"]==ce["v"],("changed cell",key))
                new_cells[key]=fresh
        req(new_cells.keys()==shared.keys(),"all shared receipts retained")
        return new_channels,new_cells
    finally:
        base.N=160
        base.logs.cache_clear()

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--output",type=Path,required=True)
    args=parser.parse_args()
    package=Path(__file__).resolve().parents[1]/"certificates"/"r47_0526"
    raw=(package/"GLOBAL.json").read_bytes()
    req(hashlib.sha256(raw).hexdigest()==PIN,"manifest hash")
    row=json.loads(raw)["slabs"][20]
    raw=(package/"slab-20"/"cover.json").read_bytes()
    req(hashlib.sha256(raw).hexdigest()==row["cover_sha256"],"cover hash")
    archive=json.loads(raw);rows=archive["energy_bounds"]
    records=[r for r in archive["tree"] if r[0]!="s"]
    cos=np.array([max(-CS,floor(endpoint(t)["cl"]*CS)) for t in range(T)],dtype=np.int64)
    channels=[channel(Q(rs),M) for rs,M,_ in rows]
    tabs=[table(A0,Q(rs),c["K"],c["eTop"],DS,BS) for (rs,M,_),c in zip(rows,channels,strict=True)]
    data=[];shared={}
    for i,rec in enumerate(records):
        if rec[0]!="p":continue
        box=rec[1];hl,hh,_,_=box;pr,qr=radii(box);found=None
        for count in (32,64,128,256,512,1024,2048,4096):
            step=T//count
            for k,(rs,M,caps) in enumerate(rows):
                r=Q(rs);c=channels[k];tab=tabs[k]
                pi,pc=geometry(pr,-hh,-hl,r,count,cos)
                qi,qc=geometry(qr,T//2+hl,T//2+hh,r,count,cos)
                pv,qv=tab[pi],tab[qi];v=np.maximum(pv,qv);s=score(v,caps,count)
                if s is None:continue
                receipt=[]
                for t in range(count):
                    side=0 if pv[t]>=qv[t] else 1
                    idx=int((pi if side==0 else qi)[t]);co=int((pc if side==0 else qc)[t])
                    val=int(v[t]);rad=pr if side==0 else qr
                    key=f"{k}:{idx}" if val else f"{k}:zero"
                    if key not in shared:shared[key]=cell(c,idx,val)
                    ce=shared[key];req(ce["v"]==Q(val,BS),"cell identity")
                    A=m=0
                    if val:
                        B=Q(rad,RS);cl=Q(co,CS)
                        req(r*r+B*B-2*r*B*cl<=ce["D"]**2,"distance")
                        lo,hi=(-hh,-hl) if side==0 else (T//2+hl,T//2+hh)
                        a,b=t*step-hi,(t+1)*step-lo
                        if co!=-CS:
                            m=(a+T//2)//T;A=max(abs(a-m*T),abs(b-m*T))
                            req(0<=A<=T//2 and -A<=a-m*T<=b-m*T<=A and co<=int(cos[A]),"cos receipt")
                    receipt.append([side,idx,co,key,A,m])
                found=dict(index=i,box=box,N=count,channel=k,score=s,radii=[pr,qr],
                           panels=receipt,arcs=grid(count,s["j"]) if s["j"] else [])
                break
            if found:break
        req(found is not None,("no score",i))
        data.append(found)
        print("COARSE PAIR",i,found["N"],found["channel"],found["score"]["j"],
              str(found["score"]["margin"]),flush=True)
    req([x["index"] for x in data]==list(range(59,79)),"pair identity")
    total=sum(x["N"] for x in data)
    req(total==20992 and len(shared)==3419,"independent reproduction count")
    req(all(x["score"]["margin"]>0 for x in data),"strict score")
    channels,shared=shorten_series(rows,channels,shared)
    print('R192: every original lower profile tick and distance preserved; precisions', [x['precision'] for x in channels],flush=True)
    out=dict(channels=channels,energy_bounds=rows,cells=shared,records=data,T=T,FS=FS,BS=BS,CS=CS,RS=RS)
    args.output.write_text(json.dumps(out,default=str,separators=(",",":"))+"\n")
    print("R188 PASS: 20/20 pair records; 20992 panels; 3419 shared cells.")
if __name__=="__main__":main()
