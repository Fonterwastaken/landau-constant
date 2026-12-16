#!/usr/bin/env python3
"""Lossless reconstruction and fresh stable replay of R78 slabs 2 and 3."""
from pathlib import Path
from fractions import Fraction as Q
from types import SimpleNamespace
import argparse,base64,gzip,hashlib,json
from r43_verify import load_solver,terminal,req
from r51_union import complement
import r53_fine,r62_direct,r73_packed

EXPECTED={
2:('9228499548af418a54d7f461167393e0942297618bd611683e299adad1f3577e','617b3122aa62439297eb9afef13312a695045e47a0dee9b8ec85ff197b05d363',685),
3:('740d5efd9ecabc694c5ac7926a6de44a8236758b8b7f93cfd097a23d33966717','5baa78c7bf723c4ff432459d64f3526b4885bbd1a6be67629b90b0d35a7b5ebc',660)}
def sha(b):return hashlib.sha256(b).hexdigest()
def decode(i,source):
    payload=gzip.decompress(base64.b64decode(Path(__file__).with_name(f'r78-slab{i}-delta.json.gz.b64').read_bytes()))
    delta_hash,cover_hash,count=EXPECTED[i]
    req(sha(payload)==delta_hash,'delta hash')
    x=json.loads(payload);raw=source.read_bytes()
    req(sha(raw)==x['source_sha256'],'source hash')
    base=json.loads(raw);req(x['slab']==base['slab']==i,'slab')
    H=SimpleNamespace(T=4096,RS=10**6);rows=[]
    for rec in x['records']:
        if type(rec) is int:
            req(0<=rec<len(base['records']),'source index')
            rows.append(base['records'][rec]);continue
        t,*args=rec;b=args[:4];a=args[4:]
        if t=='D':
            req(len(a)==1,'center code');k=a[0]
            if k in (16,18,20,22,24,26,28):
                f,ss=r73_packed.centers(H,b,Q(k,100))
            else:
                f,ss=r62_direct.centers(H,b)
                req(type(k) is int and 0<=k<=len(ss),'default center code')
                if k:f,ss=ss[k-1],[f]+[z for j,z in enumerate(ss) if j!=k-1]
            rows.append(['d',b,[[str(v),str(w)] for v,w in [f]+ss]])
        else:rows.append([t,b,*a])
    d={}
    for k,v in x['meta'].items():
        d[k]=v
        if k=='nearest_interval':d['records']=rows
    out=json.dumps(d,separators=(',',':')).encode()
    req(sha(out)==cover_hash==x['cover_sha256'],'decoded hash')
    req(len(rows)==count and d['complete'] is True and not d['remaining'],'record count')
    req(not complement(d['root'],[r[1] for r in rows]),'exact coverage')
    return d,out

def main():
    p=argparse.ArgumentParser();p.add_argument('--slab',type=int,choices=(2,3),required=True);p.add_argument('--part',type=int);p.add_argument('--source',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    d,raw=decode(a.slab,a.source)
    if a.part is None:
        a.output.write_bytes(raw);print('R78 DECODE PASS',a.slab,len(d['records']),sha(raw),flush=True);return
    req(0<=a.part<4,'part')
    H=load_solver('r46',a.slab)
    req(Q(d['target'])==Q(263,500) and Q(d['R'])==H.R and d['root']==[0,927,0,H.D] and d['grid']==H.T and d['channels']==5 and list(map(Q,d['nearest_interval']))==[H.A0,H.A1],'engine identity')
    indices=list(range(a.part,len(d['records']),4))
    for k in indices:
        r=d['records'][k]
        req(r53_fine.replay(H,r) if r[0]=='f' else terminal(H,r),'exact replay '+str(k))
    a.output.write_text(json.dumps({'slab':a.slab,'part':a.part,'sha256':sha(raw),'indices':indices},separators=(',',':')))
    print('R78 PART PASS',a.slab,a.part,len(indices),flush=True)
if __name__=='__main__':main()
