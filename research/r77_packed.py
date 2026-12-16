#!/usr/bin/env python3
"""Lossless reconstruction and fresh stable replay of R77 slabs 4 and 5."""
from pathlib import Path
from fractions import Fraction as Q
from types import SimpleNamespace
import argparse,base64,gzip,hashlib,json
from r43_verify import load_solver,terminal,req
from r51_union import complement
import r53_fine,r62_direct,r73_packed

EXPECTED={
4:('b9092c5eda71c3eaabac7e819bf6ae1e5646e7168a9b169ff96d8df1b711c138','8b8c40ad34c43c5e9ee1c290bc551deae2b907ab74708b78db65c8d7877aaf2d',696),
5:('01756ef6504bc01680c4e233731ff8c6e38fc410019d9a8ad2c5c30ab5737035','7ad80ed4735cb75047aeef2fd10fdabe723b5f54eef8b2e9370baa0149fcc6aa',741)}
def sha(b):return hashlib.sha256(b).hexdigest()
def decode(i,source):
    payload=gzip.decompress(base64.b64decode(Path(__file__).with_name(f'r77-slab{i}-delta.json.gz.b64').read_bytes()))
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
    p=argparse.ArgumentParser();p.add_argument('--slab',type=int,choices=(4,5),required=True);p.add_argument('--part',type=int);p.add_argument('--source',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    d,raw=decode(a.slab,a.source)
    if a.part is None:
        a.output.write_bytes(raw);print('R77 DECODE PASS',a.slab,len(d['records']),sha(raw),flush=True);return
    req(0<=a.part<4,'part')
    H=load_solver('r46',a.slab)
    req(Q(d['target'])==Q(263,500) and Q(d['R'])==H.R and d['root']==[0,927,0,H.D] and d['grid']==H.T and d['channels']==5 and list(map(Q,d['nearest_interval']))==[H.A0,H.A1],'engine identity')
    indices=list(range(a.part,len(d['records']),4))
    for k in indices:
        r=d['records'][k]
        req(r53_fine.replay(H,r) if r[0]=='f' else terminal(H,r),'exact replay '+str(k))
    a.output.write_text(json.dumps({'slab':a.slab,'part':a.part,'sha256':sha(raw),'indices':indices},separators=(',',':')))
    print('R77 PART PASS',a.slab,a.part,len(indices),flush=True)
if __name__=='__main__':main()
