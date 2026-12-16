"""Conditional witness scan with lazy exact second-angle evaluation.
Every accepted first family is excluded by a full second angle cover.
A failed scan or budget cutoff never accepts a branch.
"""
from fractions import Fraction as Q
import numpy as np
from r42_probe_catalog import Catalog
from r58_conditional import Family,record

def verify(H,box,first,seconds,budget=15000):
 H.req(1<=len(seconds)<=8 and len(set([first]+list(seconds)))==len(seconds)+1,'distinct centers')
 H.req(all(len(c)==2 and sum(x*x for x in c)<H.R*H.R for c in [first]+list(seconds)),'inside disk')
 cat=Catalog(H,box);a=cat.cover(first)
 if not a:return True,cat.count
 n=0;last=0;fail={}
 def against(f,c):
  nonlocal n
  stack=[(-H.T//2,H.T//2)]
  while stack:
   l,u=stack.pop();n+=1
   if n>budget:return False
   p=H.point(box,1,c,l,u)
   if p is None or H.maxscore(np.maximum(x,y) for x,y in zip(f.v,p))>0:continue
   if u-l<=1:fail[c]=l;return False
   m=(l+u)//2
   if l<=fail.get(c,10*H.T)<m:stack.extend([(m,u),(l,m)])
   else:stack.extend([(l,m),(m,u)])
  return True
 stack=[Family(a)]
 while stack:
  f=stack.pop();ok=False
  choices=[last]+[j for j in range(len(seconds)) if j!=last]
  if f.rank()[0]>4:choices=choices[:1]
  for k in choices:
   if against(f,seconds[k]):ok=True;last=k;break
   if n>budget:return False,n+cat.count
  if ok:continue
  if f.rank()<=(1,1):return False,n+cat.count
  stack.extend(f.split(cat,first))
 return True,n+cat.count

def replay(H,b,r):
 H.req(r[0]=='d' and r[1]==list(b) and len(r)==3,'direct record')
 cs=tuple(tuple(map(Q,c)) for c in r[2]);H.req(2<=len(cs)<=9,'center count')
 return verify(H,b,cs[0],cs[1:],budget=40000)[0]

def centers(H,b):
 h=Q(b[0]+b[1],2*H.T)*Q(314159,50000);d=Q(b[2]+b[3],2*H.RS)
 def c(a,v):return Q(round(a*d*10**6),10**6),Q(round((v-h/2)*10**6),10**6)
 first=c(Q(9,10),Q(24,100))
 secs=[c(Q(9,10),-Q(24,100)),c(Q(55,100),Q(24,100)),c(Q(115,100),Q(24,100)),c(Q(9,10),Q(21,100)),c(Q(9,10),Q(27,100))]
 return first,list(dict.fromkeys(x for x in secs if x!=first))
def terminal_record(b,first,seconds):
 return ['d',list(b),[[str(x),str(y)] for x,y in [first]+list(seconds)]]
