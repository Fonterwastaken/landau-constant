#!/usr/bin/env python3
"""Replay the R29 local improvement with the production checker."""
from fractions import Fraction as Q
import json
from pathlib import Path
import argparse
import r29_adaptive as H

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--output',default='r29-local.json')
    args=p.parse_args()
    H.setup('.525',5,1,400)
    small=(116,120,45700,46000)
    old=[(i,s) for i in range(12) for s in (1,-1)]
    new=[(12,1),(13,1),(13,-1),(14,1),(14,-1),(15,1),(15,-1),
         (16,1),(16,-1),(17,1),(17,-1),(20,1),(21,1),(22,1),(23,1),(23,-1)]
    def test(box,choices):
        rows=[]
        for i,s in choices:
            ok,n,m=H.single_replay(box,i,s)
            rows.append({'probe':i,'side':s,'complete':ok,'evaluations':n,'margin':str(m)})
        return rows
    old_rows=test(small,old);new_rows=test(small,new)
    H.req(not any(x['complete'] for x in old_rows),'old comparison changed')
    H.req(any(x['complete'] for x in new_rows),'new local proof failed')
    root=(100,135,44000,47000)
    stack=[root];tree=[];n=cert=0;worst=None
    while stack:
        box=stack.pop()
        H.req(len(tree)<5000,'local tree budget')
        for i,s in new[:7]:
            ok,c,m=H.single_replay(box,i,s);n+=c
            if ok:
                tree.append(['v',list(box),i,s,str(m)]);cert+=1
                if m is not None:worst=m if worst is None else min(worst,m)
                break
        else:
            sp=H.split(box);H.req(sp is not None,'local open leaf')
            j,mid,l,u=sp
            tree.append(['s',list(box),j,mid]);stack.extend([u,l])
    H.req(len(tree)==2*cert-1 and worst is not None and worst>0,'complete local cover')
    # Replay every terminal with exactly its stored probe, reconstructing all angles.
    stack=[root];count=0
    for rec in tree:
        H.req(bool(stack),'overlong tree')
        box=stack.pop();H.req(rec[1]==list(box),'tree box')
        if rec[0]=='s':
            l,u=H.children(box,rec[2],rec[3]);stack.extend([u,l])
        else:
            H.req(rec[0]=='v','leaf')
            ok,c,m=H.single_replay(box,rec[2],rec[3]);count+=c
            H.req(ok and str(m)==rec[4],'leaf replay')
    H.req(not stack,'truncated tree')
    out={'target':'21/40','scope':'local region only, not a global lower bound',
         'nearest_interval':['401/400','201/200'],'small_box':list(small),
         'old':old_rows,'new':new_rows,'root':list(root),'complete':True,
         'outer_nodes':len(tree),'certified_leaves':cert,'search_evaluations':n,
         'replay_evaluations':count,'minimum_relative_margin':str(worst),'tree':tree}
    Path(args.output).write_text(json.dumps(out,separators=(',',':')))
    print('R29 LOCAL PASS',{k:v for k,v in out.items() if k not in ('tree','old','new')},flush=True)
if __name__=='__main__':main()
