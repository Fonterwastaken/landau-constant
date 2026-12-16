"""Exact union and complementary cover of closed rectangles.
An empty complement proves coverage only after all input rectangles are certified.
"""
from collections import defaultdict

def area(b):return (b[1]-b[0])*(b[3]-b[2])
def contains(a,b):return a[0]<=b[0]<=b[1]<=a[1] and a[2]<=b[2]<=b[3]<=a[3]
def complement(root,boxes):
    root=tuple(root);boxes=[tuple(b) for b in boxes]
    if area(root)<=0 or any(not contains(root,b) or area(b)<=0 for b in boxes):raise ValueError('rectangle outside root or zero area')
    events=defaultdict(list)
    for i,(l,u,dl,du) in enumerate(boxes):events[l].append((i,1));events[u].append((i,-1))
    xs=sorted(set(events)|{root[0],root[1]});active=set();gaps={};out=[]
    for l,u in zip(xs,xs[1:]):
        for i,k in events[l]:
            if k==1:active.add(i)
            else:active.remove(i)
        ys=sorted((boxes[i][2],boxes[i][3]) for i in active)
        a=root[2];missing=[]
        for dl,du in ys:
            if dl>a:missing.append((a,dl))
            a=max(a,du)
        if a<root[3]:missing.append((a,root[3]))
        nxt={}
        for y in missing:
            if y in gaps:nxt[y]=(gaps[y][0],u,*y)
            else:nxt[y]=(l,u,*y)
        out.extend(b for y,b in gaps.items() if y not in nxt);gaps=nxt
    out.extend(gaps.values())
    return sorted(out)

def check_cover(root,boxes):return not complement(root,boxes)

if __name__=='__main__':
    import random
    rng=random.Random(51)
    for _ in range(1000):
        root=(0,12,0,9);boxes=[]
        for k in range(rng.randrange(30)):
            l,u=sorted(rng.sample(range(13),2));a,b=sorted(rng.sample(range(10),2));boxes.append((l,u,a,b))
        rem=complement(root,boxes)
        for x in range(12):
            for y in range(9):
                orig=any(l<=x<u and a<=y<b for l,u,a,b in boxes)
                n=sum(l<=x<u and a<=y<b for l,u,a,b in rem)
                assert n==int(not orig)
    print('R51 exact rectangle union: 1000 randomized grid comparisons PASS')
