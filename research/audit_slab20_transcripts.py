#!/usr/bin/env python3
"""Check all final slab-20 proof-data trees and arithmetic independently.

Uses only the standard library, the pinned archive, and the exported
transcript. Does NOT establish that a proposed profile is a true lower
minorant or that a proposed radius bounds the actual omitted point.
"""
import argparse,json,hashlib
from pathlib import Path
from fractions import Fraction as Q
from itertools import accumulate
from collections import Counter

PACKAGE=Path(__file__).resolve().parents[1]/'certificates'/'r47_0526'
PIN='23694a46a7bb5c46f2c8e518392b9c38738a55d5f54ce0de0e4ec81331887eee'

def require(cond,why):
    if not cond: raise ValueError(why)
def eq(a,b,why):
    require(a==b,(why,a,b))
def prefix(a):
    require(all(type(x) is int for x in a),'integer trig data')
    return list(accumulate(a,initial=0))

class Audit:
    def __init__(self,data,archive):
        self.data=data
        self.g=data['grid']
        self.T=self.g['T']
        eq(self.T,4096,'grid')
        eq(Q(self.g['A0']),Q(21,20),'slab lower radius')
        eq(Q(self.g['A1']),Q(263,250),'slab upper radius')
        self.scale=self.g['BS']*self.g['FS']
        require(self.scale>0,'scale')
        self.base=self.g['base']
        require(self.base>0,'base')
        self.pref=[[prefix(a) for a in group] for group in self.g['four']]
        eq(len(self.pref),3,'frequency count')
        require(all(len(group)==4 and all(len(a)==self.T+1 for a in group)
                    for group in self.pref),'trig arrays shape')
        eq([[ch['r'],ch['M'],ch['caps']] for ch in self.g['channels']],
           archive['energy_bounds'],'identical archived energy caps')
        self.full=[-self.T//2,self.T//2]
        self.count=Counter()

    def score(self,node):
        eq(node['kind'],'ordinary','only ordinary score supported here')
        s=node['score'];j=s['j'];k=s['channel'];require(0<=j<=3 and 0<=k<5,'indices')
        cap=Q(s['cap']);eq(cap,Q(self.g['channels'][k]['caps'][j]),'score cap')
        pos=0;total=0;dots=[0]*4
        for length,value in s['profile']:
            require(type(length) is int and length>0 and type(value) is int and value>=0,
                    'nonnegative run')
            end=pos+length;require(end<=self.T,'run range')
            total+=length*value
            if j:
                for i,p in enumerate(self.pref[j-1]):
                    dots[i]+=value*(p[end]-p[pos])
            pos=end
        eq(pos,self.T,'full profile length')
        eq(dots,s['signed_sums'],'exact signed sums')
        eq(s['unweighted_numerator'],total*self.base,'unweighted numerator')
        eq(s['unweighted_denominator'],self.T*self.scale,'unweighted denominator')
        root=Q(s['root']);require(root>=0,'root sign')
        a,b,c,d=dots
        require(root**2<=Q(max(0,a,-b)**2+max(0,c,-d)**2,
                            (max(1,j)*self.scale)**2),'root bound')
        require(Q(total*self.base,self.T*self.scale)+root>cap,'strict contradiction')
        self.count['ordinary']+=1

    def close(self,node):
        if node['kind']=='ordinary':self.score(node);return
        eq(node['kind'],'radius_below_nearest','only simple radial pruning supported')
        eq(Q(node['A0']),Q(self.g['A0']),'radial lower bound')
        require(Q(node['Z'])<Q(node['A0']),'strict radial exclusion')
        self.count['radius_below_nearest']+=1

    def tree(self,t,interval,allow_survivor=False):
        eq(t['interval'],interval,'complete angular cell')
        l,u=interval;require(l<=u,'closed ordered cell')
        if 'split' in t:
            m=t['split'];require(l<m<u,'strict interior split')
            return self.tree(t['left'],[l,m],allow_survivor)+self.tree(t['right'],[m,u],allow_survivor)
        if 'closed' in t:
            self.close(t['closed'])
            if t['closed']['kind']=='radius_below_nearest':
                eq(Q(t['Z']),Q(t['closed']['Z']),'radius receipt')
            return []
        require(allow_survivor and 'survivor' in t,'no unexplained open cell')
        return [interval]

    def product(self,t,A,B):
        eq(t['left'],A,'left family');eq(t['right'],B,'right family')
        require(A and B,'nonempty families')
        if 'closed' in t:
            self.score(t['closed']);return
        if 'third' in t:
            tr=t['third'];require(tr['side'] in (-1,1) and 0<=tr['probe']<24,'third probe')
            eq(self.tree(tr['tree'],self.full),[],'third witness full cover')
            return
        d=t['refine'];side=d['side'];require(side in (-1,1),'refinement side')
        F=A if side==1 else B
        if d['kind']=='partition':
            m=d['index'];require(0<m<len(F),'partition interior')
            parts=[F[:m],F[m:]]
        else:
            eq(d['kind'],'bisect','refine kind');eq(len(F),1,'one cell split')
            l,u=F[0];m=d['split'];require(l<m<u,'strict bisect')
            eq(len(d['cells']),2,'both half cells')
            parts=[]
            for t0,iv in zip(d['cells'],[[l,m],[m,u]],strict=True):
                eq(t0['interval'],iv,'half cell')
                if 'closed' in t0:self.close(t0['closed'])
                else:parts.append([iv])
        eq(len(parts),len(d['children']),'complete child partition')
        for part,child in zip(parts,d['children'],strict=True):
            self.product(child,part if side==1 else A,B if side==1 else part)

    def record(self,row,rec):
        eq(row['record'],rec,'exact archived record')
        t=row['transcript'];tag=rec[0]
        if tag=='p':self.score(t)
        elif tag in ('c','v'):eq(self.tree(t,self.full),[],'single full cover')
        elif tag=='w':
            if t['kind']=='one_side':
                require(t['side'] in (-1,1),'probe side')
                eq(self.tree(t['tree'],self.full),[],'one side full cover')
            else:
                eq(t['kind'],'family','family transcript')
                eq(len(t['covers']),2,'two initial covers')
                A,B=[self.tree(c,self.full,True) for c in t['covers']]
                self.product(t['product'],A,B)
        else:raise ValueError(('unsupported tag',tag))
        self.count['records']+=1

def main():
    a=argparse.ArgumentParser()
    a.add_argument('--input',required=True,type=Path)
    a.add_argument('--start',required=True,type=int)
    a.add_argument('--end',required=True,type=int)
    args=a.parse_args()
    raw=(PACKAGE/'GLOBAL.json').read_bytes()
    eq(hashlib.sha256(raw).hexdigest(),PIN,'manifest hash')
    row=json.loads(raw)['slabs'][20]
    raw=(PACKAGE/'slab-20'/'cover.json').read_bytes()
    eq(hashlib.sha256(raw).hexdigest(),row['cover_sha256'],'cover hash')
    archive=json.loads(raw);rec=[x for x in archive['tree'] if x[0]!='s']
    eq(len(rec),79,'terminal count')
    d=json.loads(args.input.read_bytes())
    eq(d['slab'],20,'slab identity')
    eq(d['cover_sha256'],row['cover_sha256'],'transcript source identity')
    eq(d['unresolved'],[],'unresolved terminal list')
    eq([x['index'] for x in d['records']],list(range(args.start,args.end)),'exact terminal range')
    A=Audit(d,archive)
    for x in d['records']:A.record(x,rec[x['index']])
    print('SLAB20 TRANSCRIPT ARITHMETIC AND STRUCTURE PASS',dict(A.count),flush=True)
    print('Profile and radius semantic validation remains separate.',flush=True)
if __name__=='__main__':main()
