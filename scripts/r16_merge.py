#!/usr/bin/env python3
"""Exact composition of two already completed R14 scalar-replayed certificates."""
import argparse,hashlib,json
from fractions import Fraction as Q
from pathlib import Path
DEN=262144000000000000000000
HASH=['cb632ed61e97a6582c026186746c4224c7cf1d2f53ccb1edbe0ba6a869cc6ded','a4e99836e40a72333e6d162e0fa0dce4799594a4fbd15f3f66c7e66a8d8b80e3','b31259ed8d783924ab75bd75c449a72dfef38b494b9f5555f8d88c49b7f0c85e','2f67d9b8563d98ba4664accb08b1272ef9a52bc3f7c4115fd3b2d795781af7bf']
def load(p,h):
 b=Path(p).read_bytes();assert hashlib.sha256(b).hexdigest()==h
 return json.loads(b)
def main():
 p=argparse.ArgumentParser()
 for k in ('search','free','search_replay','free_replay','output'):p.add_argument(k)
 a=p.parse_args();assert __debug__
 x,y,r,s=[load(p,h) for p,h in zip([a.search,a.free,a.search_replay,a.free_replay],HASH)]
 assert r['certificate_sha256']==HASH[0] and r['verified_leaves']==444
 assert r['minimum']==x['summary']['minimum'] and s['minimum']==y['minimum'] and s['verified_free_normal_witnesses']==48
 assert x['digests']==y['digests']
 v={i['id']:i['bound'] for i in x['leaves']};w={i['id']:i['bound'] for i in y['leaves']}
 assert len(x['leaves'])==len(y['leaves'])==444 and set(v)==set(w)==set(range(444))
 assert all(type(z)==int for z in [*v.values(),*w.values()])
 assert Q(min(v.values()),DEN)==Q(r['minimum']) and Q(min(w.values()),DEN)==Q(s['minimum'])
 z={i:max(v[i],w[i]) for i in v};m=Q(min(z.values()),DEN)
 assert m==Q(67551313482972157735971,131072000000000000000000)
 out={'minimum':str(m),'minimum_decimal':float(m),'improved_over_search':sum(z[i]>v[i] for i in z),'below':{t:sum(Q(n,DEN)<Q(t) for n in z.values()) for t in ['.5154','.5155','.516','.520']},'leaves':[[i,z[i]] for i in sorted(z)],'scope':'composition of archived replay reports; conditional on upstream analytic proof'}
 print({k:v for k,v in out.items() if k!='leaves'},flush=True);Path(a.output).write_text(json.dumps(out,indent=2))
if __name__=='__main__':main()
