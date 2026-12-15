#!/usr/bin/env python3
"""Independent finite tests for circular interval indexing in the pinned kernel.
Tests the combinatorics, NOT the analytic source-angle or drift bounds."""
import argparse,base64,gzip,hashlib,itertools,json,random,runpy
from pathlib import Path
EXPECTED='85efdfb995aa74acb793cf9fece1ee810b6e8664bf1cf0daa140dbdb6b6b905f'
CERT='63229bdf3ef30d65868932739c608581820151357f6dede79ed4571e203c2c86'
def main():
 p=argparse.ArgumentParser();p.add_argument('source');p.add_argument('certificate');p.add_argument('output');a=p.parse_args();output=a.output
 src=Path(a.source).read_bytes();assert hashlib.sha256(src).hexdigest()==EXPECTED
 cert=Path(a.certificate).read_bytes();assert hashlib.sha256(cert).hexdigest()==CERT
 G=runpy.run_path(a.source)['main'].__globals__
 # Verify the optimized cyclic range-minimum routine against a naive oracle.
 rng=random.Random(13);range_count=0
 for n in (8,16,32,64,512):
  for values in ([rng.randrange(-1000,1001) for _ in range(n)],list(range(n)),list(range(n,0,-1)),[0]*n):
   idx=G['range_index'](values,min)
   for lo in range(-n,2*n):
    lengths=range(1,2*n+1) if n<=64 else (1,2,7,8,9,15,16,17,n-1,n,n+1,2*n)
    for count in lengths:
     hi=lo+count-1
     oracle=min(values[(lo+j)%n] for j in range(min(count,n)))
     assert G['interval_min'](idx,lo,hi,min)==oracle,(n,lo,hi)
     range_count+=1
 # Translate image bin to zero, enumerate all closed current and anchor
 # intervals in [-n/2,n/2], and all drifts strictly below a half turn.
 # Call actual selected_bounds with exactly one earlier anchor.
 # Its result must enclose all cyclically compatible indices.
 G['drift_plan']=lambda stage,k: [(0,G['audit_d'])]
 wrap_count=empty_count=0
 for n in (8,16):
  intervals=[(l,h) for l in range(-n//2,n//2+1) for h in range(l,n//2+1)]
  for (l,h),(a,b),d in itertools.product(intervals,intervals,range(n//2)):
   G['BINS']=n;G['audit_d']=d
   original=[([a],[b]),([l],[h])]
   valid=[k for k in range(l,h+1) if any(a-d<=k+t*n<=b+d for t in (-1,0,1))]
   try:x,y=G['selected_bounds'](original,1,1,0)
   except ValueError:
    assert not valid,(n,l,h,a,b,d,valid)
    empty_count+=1
   else:
    assert l<=x<=y<=h and all(x<=k<=y for k in valid),(n,l,h,a,b,d,valid,x,y)
   wrap_count+=1
 report={'source_sha256':EXPECTED,'certificate_sha256':CERT,'range_min_cases':range_count,'circular_window_cases':wrap_count,'empty_rejected':empty_count,'scope':'finite combinatorial tests only; analytic angle estimates not verified'}
 Path(output).write_text(json.dumps(report,indent=2));print('WINDOW AUDIT PASS',report,flush=True)
 # Public, already uploaded research data; log as chunks so a read-only
 # workflow can hand a compressed copy to a maintainer for archival.
 packed=gzip.compress(cert,compresslevel=9,mtime=0)
 print('R13_ARCHIVE_GZIP_SHA256',hashlib.sha256(packed).hexdigest(),flush=True)
 payload=base64.b64encode(packed).decode('ascii')
 for i in range(0,len(payload),1024):print('R13_ARCHIVE_CHUNK',i//1024,payload[i:i+1024],flush=True)
 print('R13_ARCHIVE_END',len(payload),flush=True)
if __name__=='__main__':main()
