#!/usr/bin/env python3
"""Lossless reconstruction and stable exact replay of R73 slab 6."""
from pathlib import Path
from fractions import Fraction as Q
from types import SimpleNamespace
import argparse,base64,gzip,hashlib,json
from r43_verify import load_solver,terminal,req
from r51_union import complement
import r53_fine,r62_direct

HASH='69c2951c54b40b88d843e843158890f07b415d1e7a55f77e83bf5545434446c8'
PACKED_SHA='6e560480b6536db80e68ac28027f30767264f0bf59a964f9a3e67f063f79bd34'
def centers(H,b,v=Q(1,5)):
    h=Q(b[0]+b[1],2*H.T)*Q(314159,50000);d=Q(b[2]+b[3],2*H.RS)
    def c(a,w):return Q(round(a*d*10**6),10**6),Q(round((w-h/2)*10**6),10**6)
    first=c(Q(9,10),v)
    ss=[c(Q(9,10),-Q(24,100)),c(Q(55,100),v),c(Q(115,100),v),c(Q(9,10),v-Q(3,100)),c(Q(9,10),v+Q(3,100)),c(Q(9,10),Q(24,100)),c(Q(55,100),Q(24,100)),c(Q(115,100),Q(24,100))]
    return first,list(dict.fromkeys(x for x in ss if x!=first))
def sha(b):return hashlib.sha256(b).hexdigest()
def decode():
    raw=Path(__file__).with_name('r73-slab6-packed.json.gz.b64').read_bytes()
    req(sha(raw)==PACKED_SHA,'packed source hash')
    d=json.loads(gzip.decompress(base64.b64decode(raw)));H=SimpleNamespace(T=4096,RS=10**6);rows=[]
    for t,*x in d.pop('packed'):
        b=x[:4];a=x[4:]
        if t=='q':
            rows.append(['q',b,[a[0],b,*a[1:]]])
        elif t=='D':
            req(len(a)==1,'center code')
            k=a[0]
            if k in (16,18,20,22):
                f,ss=centers(H,b,Q(k,100))
            else:
                f,ss=r62_direct.centers(H,b);req(type(k) is int and 0<=k<=len(ss),'default center code')
                if k:f,ss=ss[k-1],[f]+[x for j,x in enumerate(ss) if j!=k-1]
            rows.append(['d',b,[[str(x),str(y)] for x,y in [f]+ss]])
        else:rows.append([t,b,*a])
    d['records']=rows
    req(sha(json.dumps(d,sort_keys=True,separators=(',',':')).encode())==HASH,'decoded certificate hash')
    req(len(rows)==786 and d['slab']==6 and d['complete'] is True and d['remaining']==[],'certificate identity')
    req(not complement(d['root'],[r[1] for r in rows]),'exact coverage')
    return d

def main():
    p=argparse.ArgumentParser();p.add_argument('--part',type=int);p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    d=decode()
    if a.part is None:
        a.output.write_text(json.dumps(d,separators=(',',':')))
        print('R73 DECODE PASS',len(d['records']),HASH,flush=True);return
    req(0<=a.part<4,'part')
    H=load_solver('r46',6)
    req(Q(d['target'])==Q(263,500) and Q(d['R'])==H.R and d['root']==[0,927,0,H.D] and d['grid']==H.T and d['channels']==5 and list(map(Q,d['nearest_interval']))==[H.A0,H.A1],'engine identity')
    indices=list(range(a.part,len(d['records']),4))
    for k in indices:
        r=d['records'][k]
        req(r53_fine.replay(H,r) if r[0]=='f' else terminal(H,r),'exact replay '+str(k))
    a.output.write_text(json.dumps({'part':a.part,'sha256':HASH,'indices':indices},separators=(',',':')))
    print('R73 PART PASS',a.part,len(indices),flush=True)
if __name__=='__main__':main()
