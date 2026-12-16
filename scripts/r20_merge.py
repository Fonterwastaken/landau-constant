#!/usr/bin/env python3
"""Exact composition of the completed R20 full and root-429 replays."""
import argparse,hashlib,json
from pathlib import Path
from fractions import Fraction as F
DEN=262144000000000000000000
PINS=['a0e6c4e08296c3a6eda3152d58144c2f35dbdc03c58665e4218c8a0dcad9f6e3','917756fec4ff2c70dffcca2b0ab2a119d128ea1c8f3b0b2fa891900ea34c3dd2']
def require(ok,msg):
 if not ok:raise ValueError(msg)
def load(p,h):
 b=Path(p).read_bytes();require(hashlib.sha256(b).hexdigest()==h,'input digest');return json.loads(b)
def main():
 p=argparse.ArgumentParser();p.add_argument('global_report');p.add_argument('focus_report');p.add_argument('output');a=p.parse_args()
 x,y=[load(p,h) for p,h in zip([a.global_report,a.focus_report],PINS)]
 v={r['id']:r['bound'] for r in x['leaves']}
 require(len(x['leaves'])==len(v)==444 and set(v)==set(range(444)) and x['scalar_witnesses']==299,'full cover')
 require(all(type(z)==int for z in v.values()) and F(min(v.values()),DEN)==F(x['minimum']),'original minimum')
 require(y['root']==429 and y['scalar_new_witnesses']==5 and y['pin']=='e822468b6a63609e402b0b233aff1e8767cd9385a6431a3cd271fdb4e97be99f','focus replay')
 z=F(y['root_bound'])*DEN;require(z.denominator==1 and z>=v[429],'focus bound')
 v[429]=int(z);m=F(min(v.values()),DEN)
 require(m==F(67582489376021233801421,131072000000000000000000),'merged minimum')
 out={'pins':PINS,'minimum':str(m),'minimum_decimal':float(m),'roots':444,'below':{t:sum(F(z,DEN)<F(t) for z in v.values()) for t in ['.5156','.5157','.5158','.5159','.516','.5162','.5165','.517','.518','.520']},'worst':[[i,str(F(z,DEN))] for i,z in sorted(v.items(),key=lambda x:x[1])[:16]],'scope':'composition of completed R20 replays; conditional upstream analytic proof'}
 print('R20 MERGED PASS',out,flush=True);out['leaves']=[[i,v[i]] for i in sorted(v)];Path(a.output).write_text(json.dumps(out,indent=2))
if __name__=='__main__':main()
