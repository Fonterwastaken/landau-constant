#!/usr/bin/env python3
"""Compare R38 closest-point arithmetic against a Fraction oracle."""
from fractions import Fraction as Q
from itertools import combinations
from random import Random
from r38_disks import disk_polyhedron_feasible

def oracle(A,x,y,r,lines):
    u,v=Q(x,A),Q(y,A)
    pts=[(u,v)]
    for a,b,c in lines:
        t=(c-a*u-b*v)/(a*a+b*b)
        pts.append((u+t*a,v+t*b))
    for (a,b,c),(e,f,g) in combinations(lines,2):
        det=a*f-b*e
        if det:pts.append((Q(c*f-b*g,det),Q(a*g-c*e,det)))
    return any(all(a*i+b*j>=c for a,b,c in lines) and (i-u)**2+(j-v)**2<=Q(r*r,A*A) for i,j in pts)

def main():
    rng=Random(38)
    for i in range(10000):
        A=rng.randint(1,30);x,y=rng.randint(-50,50),rng.randint(-50,50);r=rng.randint(0,40)
        lines=[]
        for k in range(rng.randint(0,6)):
            a,b=rng.randint(-10,10),rng.randint(-10,10)
            if a or b:lines.append((a,b,rng.randint(-15,15)))
        assert disk_polyhedron_feasible(A,x,y,r,lines)==oracle(A,x,y,r,lines),(A,x,y,r,lines)
    print('PASS: 10000 exact integer-vs-Fraction disk/polyhedron cases')
if __name__=='__main__':main()
