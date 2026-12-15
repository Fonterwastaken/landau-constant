#!/usr/bin/env python3
"""R19 stage selection: optimize all valid common prefixes independently
of axial early stopping. Exact scalar replay, same corner interpolation.
"""
import argparse,json,runpy,multiprocessing as mp,itertools
from fractions import Fraction as F
from pathlib import Path
B=runpy.run_path(str(Path(__file__).with_name('r19_batch.py')))['main'].__globals__
R=B['R'];M=R['M'];N=R['N'];A=R['A'];req=R['req'];G=None
def prefixes(box,raw):
 bins,den=G['BINS'],G['DEN']
 corners=list(itertools.product(*zip(box[::2],box[1::2])))
 windows=G['original_windows'](*G['scale_box'](box));indices=[]
 for k in range(len(G['BANDS'])):
  terms=[G['affine_controls'](k,j,i) for j,i in enumerate(raw[k*bins:(k+1)*bins])]
  indices.append([[G['range_index']([a+b*x+d*y+f*z for a,b,d,f in (t[c] for t in terms)],min) for x,y,z in corners] for c in range(4)])
 cap=[[den]*8 for _ in range(bins)];out=[];totals_all=[]
 for stage in range(len(G['LEVELS'])):
  stage_safe=[];stage_totals=[]
  for j in range(bins):
   totals=[den//2]*8
   for k,controls in enumerate(indices):
    lo,hi=G['selected_bounds'](windows,stage,k,j)
    sums=[sum(G['interval_min'](control[e],lo,hi,min) for control in controls) for e in range(8)]
    slope,offset=G['band_line'](k,sum(sums))
    totals=[x+slope*y+offset for x,y in zip(totals,sums)]
   stage_totals.append(totals);stage_safe.append([min(x,y) for x,y in zip(cap[j],totals)])
   if stage+1<len(G['LEVELS']):
    budget=G['LEVELS'][stage+1]*(den//100000)
    cap[j]=[min(x,y+budget) for x,y in zip(cap[j],totals)]
  out.append(stage_safe);totals_all.append(stage_totals)
 return out,totals_all
def select(P,sh,normals):
 stops=[max(range(len(P)),key=lambda s:N['local'](P[s],j,a,sh)) for j,a in enumerate(normals)]
 return [P[s][j] for j,s in enumerate(stops)],stops
def optimize(P,sh,normal):
 best=-G['DEN'];wit=None
 for _ in range(4):
  safe,stops=select(P,sh,normal)
  normal=N['choose_normals'](safe,sh)
  safe,stops=select(P,sh,normal)
  val=N['clearance'](safe,normal,sh)
  if val>best:best=val;wit={'stops':stops,'normals':normal,'shifts':sh,'value':val}
  c=N['propose_centers'](safe,normal,sh)
  if c==sh:break
  sh=c
 return best,wit
def work(task):
 i,b,seed=task;old,root,_=M['root_data'](i);raw=root
 prev=R['X'][i]['tree'];sh=seed
 if prev and prev['direct']:
  raw=M['apply_changes'](root,prev['direct']['changes']);sh=prev['direct']['shifts']
 P,tot=prefixes(b,raw);dots=G['projections'](sh);bins=G['BINS'];target=M['TARGET']
 stops=[next(s for s in range(len(P)) if s+1==len(P) or min(x-y for x,y in zip(tot[s][j],dots[j]))>=target) for j in range(bins)]
 safe=[P[s][j] for j,s in enumerate(stops)]
 exact,ss=N['radial'](b,raw,sh,stops);req(exact==safe and ss==stops,'prefix replay')
 normal=N['choose_normals'](safe,sh);base=N['clearance'](safe,normal,sh);bc=sh;bn=normal
 for _ in range(3):
  c=N['propose_centers'](safe,bn,bc);ns=N['choose_normals'](safe,c);v=N['clearance'](safe,ns,c)
  if v<=base:break
  base,bc,bn=v,c,ns
 v,w=optimize(P,bc,bn)
 if v<base:v=base;w={'stops':stops,'normals':bn,'shifts':bc,'value':base}
 exact,chosen=N['radial'](b,raw,sh,w['stops']);req(chosen==w['stops'] and N['clearance'](exact,w['normals'],w['shifts'])==v,'new stage replay')
 w['changes']=[[j,x] for j,x in enumerate(raw) if x!=root[j]]
 return {'id':i,'box':list(b),'prior':R['BASE'][i],'fixed_stop':base,'optimized_stop':v,'witness':w,'changed_stops':sum(x!=y for x,y in zip(stops,w['stops']))}
def main():
 global G
 p=argparse.ArgumentParser()
 for k in ('r18','r18_replay','output'):p.add_argument(k)
 for k in ('source','bank','r11','r13','r10','search','free','search_replay','free_replay'):p.add_argument('--'+k,required=True)
 p.add_argument('--target',default='.518');p.add_argument('--count',type=int,default=16);a=p.parse_args();a.depth=0;a.budget=0
 R['setup'](a);R['BASE']=B['base'](a);G=R['G'];den=G['DEN']
 tasks=sorted(M['TASKS'],key=lambda t:R['BASE'][t[0]])[:a.count];rows=[]
 with mp.get_context('fork').Pool(8) as pool:
  for row in pool.imap_unordered(work,tasks,chunksize=1):
   rows.append(row);print('R19 STAGE',row['id'],float(F(row['fixed_stop'],den)),float(F(row['optimized_stop'],den)),row['changed_stops'],flush=True)
 req(len(rows)==a.count,'pilot count')
 out={'target':a.target,'count':len(rows),'improved_over_fixed':sum(r['optimized_stop']>r['fixed_stop'] for r in rows),'minimum_fixed':str(F(min(r['fixed_stop'] for r in rows),den)),'minimum_optimized':str(F(min(r['optimized_stop'] for r in rows),den)),'above_516':sum(F(r['optimized_stop'],den)>=F('.516') for r in rows),'above_518':sum(F(r['optimized_stop'],den)>=F('.518') for r in rows),'scope':'local root pilot only; conditional on upstream analytical argument; exact selected prefix replay','rows':sorted(rows,key=lambda r:r['id'])}
 print('R19 STAGE PILOT PASS',{k:v for k,v in out.items() if k!='rows'},flush=True);Path(a.output).write_text(json.dumps(out,indent=2))
if __name__=='__main__':main()
