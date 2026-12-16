#!/usr/bin/env python3
"""Translate archived R47 rectangle coordinates to Lean data and strip checks.

This generator is not a trusted proof step: Lean's decide checks every
radial sweep and covers_join proves the complete closed root. The input
hash and source-record correspondence are checked here, outside Lean.
No numeric terminal contradiction is asserted by this module.
"""
import argparse, hashlib, json
from pathlib import Path
from fractions import Fraction

def require(c,m):
    if not c: raise ValueError(m)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--package',type=Path,required=True)
    p.add_argument('--slab',type=int,required=True)
    p.add_argument('--output',type=Path,required=True)
    p.add_argument('--integrated',action='store_true',help='Generate R89 importable module')
    a=p.parse_args()
    require(0<=a.slab<21,'slab')
    raw=(a.package/'GLOBAL.json').read_bytes()
    require(hashlib.sha256(raw).hexdigest()=='23694a46a7bb5c46f2c8e518392b9c38738a55d5f54ce0de0e4ec81331887eee','manifest hash')
    m=json.loads(raw)
    require(m['complete'] is True and Fraction(m['target'])==Fraction(263,500),'target')
    row=m['slabs'][a.slab];require(row['slab']==a.slab and row['complete'],'row')
    raw=(a.package/f'slab-{a.slab}'/'cover.json').read_bytes()
    require(hashlib.sha256(raw).hexdigest()==row['cover_sha256'],'source hash')
    d=json.loads(raw)
    R=Fraction(263,250);A=1+Fraction(a.slab,400)
    q=10**6*(R-A)/(1-Fraction(231,10000));D=-(-q.numerator//q.denominator)
    require(d['root']==[0,927,0,D],'root')
    records=d['records'] if row['method']=='r51' else [z for z in d['tree'] if z[0]!='s']
    bs=[]
    for z in records:
        b=z[1];require(len(b)==4 and all(type(x) is int for x in b),'coordinates')
        l,u,v,w=b;require(0<=l<u<=927 and 0<=v<w<=D,'bounds')
        bs.append(b)
    bs.sort(key=lambda b:(b[2],-b[3],b[0],b[1]))
    cuts=sorted({0,927}|{x for b in bs for x in b[:2]})
    lines=['import Landau.SpectralCover','','open Landau.SpectralCover',
           'set_option maxRecDepth 20000','set_option maxHeartbeats 0',
           f'namespace Landau.R83.Slab{a.slab}',
           '/-- Exact archived terminal rectangle coordinates, reordered for the sweep. -/',
           'def rects : List Rect := [']
    lines+=['  ⟨'+', '.join(map(str,b))+'⟩'+(',' if j+1<len(bs) else '') for j,b in enumerate(bs)]
    lines+= [']','']
    for k,(l,u) in enumerate(zip(cuts,cuts[1:])):
        front=0
        for b in bs:
            if b[0]<=l and u<=b[1] and b[2]<=front:front=max(front,b[3])
        require(front>=D,f'gap {l} {u}')
        lines += [f'private theorem strip{k} : Covers rects {l} {u} {D} :=',
                  f'  covers_strip rects {l} {u} {D} (by decide) (by decide)','']
    def balanced(l,u):
        if u-l==1:return f'strip{l}'
        m=(l+u)//2
        return f'(covers_join {balanced(l,m)} {balanced(m,u)})'
    lines += [f'theorem slab_covered : Covers rects 0 927 {D} :=',
              f'  {balanced(0,len(cuts)-1)}','',
              '#print axioms slab_covered',f'end Landau.R83.Slab{a.slab}','']
    if a.integrated:
        lines.remove('')  # exact committed R89 header
        lines=[line.replace('Landau.R83.', 'Landau.Archive0526.').replace('Exact archived terminal rectangle coordinates, reordered for the sweep.', 'Archived terminal rectangle coordinates, reordered for the exact sweep.') for line in lines]
        j=lines.index('#print axioms slab_covered')
        del lines[j-1:j+1]
    a.output.parent.mkdir(parents=True,exist_ok=True)
    a.output.write_text('\n'.join(lines))
    print('R83 GENERATED',a.slab,len(bs),len(cuts)-1,D)

if __name__=='__main__':main()
