"""Exact conditional witness family exclusion. No search failure accepts a leaf."""
from fractions import Fraction as Q
import numpy as np
from r42_probe_catalog import Catalog
class Family:
 def __init__(self,items):
  self.items=items;self.v=[z.copy() for z in items[0][2]];self.children=None
  for _,_,vs in items[1:]:
   for x,y in zip(self.v,vs):np.minimum(x,y,out=x)
 def rank(self):return len(self.items),self.items[-1][1]-self.items[0][0]
 def split(self,cat,center):
  if self.children is None:
   if len(self.items)>1:
    m=len(self.items)//2;self.children=[Family(self.items[:m]),Family(self.items[m:])]
   else:
    l,u,_=self.items[0];m=(l+u)//2;cat.H.req(l<m<u,'conditional split');self.children=[]
    for x,y in ((l,m),(m,u)):
     v=cat.item(center,x,y)
     if v is not None:self.children.append(Family([(x,y,v)]))
  return self.children
def verify(H,box,first,seconds,budget=15000):
 H.req(1<=len(seconds)<=8 and len(set([first]+list(seconds)))==len(seconds)+1,'distinct centers')
 H.req(all(sum(x*x for x in c)<H.R*H.R for c in [first]+list(seconds)),'inside disk')
 cat=Catalog(H,box);a=cat.cover(first)
 if not a:return True,cat.count
 others={};n=0;last=0
 def against(f,g,c):
  nonlocal n
  stack=[g]
  while stack:
   q=stack.pop();n+=1;cat.count+=1
   if n>budget:return False
   if H.maxscore(np.maximum(x,y) for x,y in zip(f.v,q.v))>0:continue
   if q.rank()<=(1,1):return False
   stack.extend(q.split(cat,c))
  return True
 stack=[Family(a)]
 while stack:
  f=stack.pop();ok=False
  for k in [last]+[j for j in range(len(seconds)) if j!=last]:
   c=seconds[k]
   if c not in others:
    b=cat.cover(c)
    if not b:return True,cat.count
    others[c]=Family(b)
   if against(f,others[c],c):ok=True;last=k;break
   if n>budget:return False,cat.count
  if ok:continue
  if f.rank()<=(1,1):return False,cat.count
  stack.extend(f.split(cat,first))
 return True,cat.count
def record(b,first,seconds):return ['a',list(b),[[str(x),str(y)] for x,y in [first]+list(seconds)]]
def replay(H,b,r):
 H.req(r[0]=='a' and r[1]==list(b) and len(r)==3,'conditional record')
 cs=tuple(tuple(map(Q,c)) for c in r[2]);H.req(2<=len(cs)<=9 and all(len(c)==2 for c in cs),'center dimension')
 return verify(H,b,cs[0],cs[1:],budget=30000)[0]

def centers(H,b):
 h=Q(b[0]+b[1],2*H.T)*Q(314159,50000);d=Q(b[2]+b[3],2*H.RS)
 def q(x):return Q(round(x*10**6),10**6)
 def c(a,v):return q(a*d),q(v-h/2)
 first=c(Q(9,10),Q(24,100))
 seconds=[c(Q(9,10),-Q(24,100)),c(Q(55,100),Q(24,100)),
          c(Q(115,100),Q(24,100)),c(Q(9,10),Q(21,100)),c(Q(9,10),Q(27,100))]
 return first,list(dict.fromkeys(x for x in seconds if x!=first))
def proposals(H,i):
 # Maximal rectangles retained from 34 successful local conditional tests.
 boxes={
  0:[[120,124,22615,30615],[207,211,35922,43922],[48,50,37922,41922],[50,54,26615,34615],[57,61,16000,24000],[57,61,24000,32000]],
  2:[[105,109,20056,28056],[186,190,32084,40084],[39,41,32084,40084],[38,42,34084,38084]],
  4:[[94,98,17497,25497],[165,169,28245,36245],[150,154,18168,26168],[42,46,24000,32000],[46,50,24000,32000]],
  6:[[78,82,14937,22937],[104,108,14937,22937],[53,55,24406,32406],[49,53,18937,26937],[55,59,18937,26937],[60,64,8000,16000]]}
 return [record(b,*centers(H,b)) for b in boxes.get(i,[])]+([['z',[136,142,20000,30000],'11/800','30847/250000','23/800','30847/250000']] if i==6 else [])
