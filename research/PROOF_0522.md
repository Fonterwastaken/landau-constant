# A computer-assisted lower bound 261/500 for Landau's constant

Status: author-side complete certificate and replay (R28, run 49690661987);
independent external review and end-to-end Lean formalization remain outstanding.
This is not a determination of the exact Landau constant.
Credit: the minimum-density normalization, cusp comparison and weighted
inverse-lift energy method are due to Alex Gu (Dec. 14, 2026).
Reid Ryo Kawane's Dec. 15, 2026 contribution introduced a j=0 channel
and two-sector geometry in his .521 claim. Our implementation extends
these methods with moment caps, multiple radii, third harmonic and
interval-certified joint geometry. No claim to priority for the upstream ideas.

## Theorem and normalization

For a holomorphic f on the unit disk with f'(0)=1, let L_f be the
supremum of radii of open disks contained in f(D). We prove, subject
to the exact finite certificate described below, L_f >= 261/500.

Fix 0<s<1 and let Omega=f(sD), a bounded plane domain. Its curvature
-1 hyperbolic density rho is defined by a universal cover F:D->Omega,
rho(F(z))|F'(z)|=2/(1-|z|^2). Schwarz–Pick gives the inequality <=
for any holomorphic map into Omega. In particular inf rho<=2/s.
The density satisfies Delta log rho=rho^2.

If p is omitted, choose C>sup_(w in Omega)|w-p|. The holomorphic logarithm of
C/(F-p) maps into the right half-plane, giving
rho(w)>=1/(|w-p| log(C/|w-p|)).
For boundary p the same C>diam(Omega) works uniformly. Taking p a nearest boundary point proves rho tends to infinity at
the boundary. The minimum tau is therefore attained. Translate and
scale by tau about a minimum to obtain rho(0)=1=min rho. It suffices
to show the inradius of the normalized domain is at least R=261/250:
then L_f>=R/tau>=sR/2, and s tends to 1.

Define H(d)=d(1-log d) for 0<d<1 and H(d)=1 for d>=1.
For every omitted p, sigma(w)=1/H(|w-p|) has curvature -1 on
0<|w-p|<1. On the outer circle sigma=1<=rho, at every other domain
boundary point rho diverges, and at p the preceding logarithmic
comparison gives liminf rho/sigma>=1. A negative interior minimum
of log(rho/sigma) contradicts Delta log(rho/sigma)=rho^2-sigma^2.
Thus rho>=1/H(|w-p|). At 0, all omitted points have radius >=1.

Write a=dist(0,C\Omega). Under the assumption inradius<R,
1<=a<R. The disk of radius a lifts into the covering disk.
Normalize F(0)=0,F'(0)=2 and its inverse lift g(0)=0.
The global minimum gives (1-|z|^2)|F'(z)|<=2, F''(0)=0,
and g(w)=w/2+sum_(n>=3)c_n w^n. On |w|=r<a,
rho=2|g'|/(1-|g|^2)<=2a/(a^2-r^2) by Schwarz–Pick.

## Moment bounds and analytic energy

Let log(F'/2)=sum_(n>=2) l_n z^n. Then Re log(F'/2)<=-log(1-|z|^2).
At the minimum, log rho(w)=|w|^2/4+Re(6c_3 w^2)+O(|w|^3),
so |c_3|<=1/24. Lagrange inversion yields
8c_3=-l_2/3, 16c_4=-l_3/4,
32c_5=7l_2^2/30-l_4/5, 64c_6=5l_2l_3/12-l_5/6.
Consequently |l_2|<=1.

For n=3,4,5, rotate so l_n>=0 real and average over the nth roots
of unity. For s<1 and any real vector v=(v_0,...,v_16) with
N=sum v_i^2>0, integrate against |sum v_k exp(i*k*u)|^2/N
after the angle substitution u=n theta. The result is
sum_(k=1)^16 s^(nk) (sum_i v_i v_(i+k))/N Re(l_(nk))
<= -log(1-s^2).
Fourier positivity at s=.99 gives |l_(nk)|<22 for k<=16.
The 48 rows in r27_moment_caps.py are nonnegative rational
combinations of these inequalities. Writing their combined
coefficient vector as e_1+b gives the upper bound
sum row_weight*(-log(1-s^2))+22 sum |b_k|.
The independent rational atanh-series verifier proves
|l_3|<2.893, |l_4|<3.966, |l_5|<4.721.
The coefficient-majorant polynomial p has coefficients
p_1=1/2, p_2=0, p_3=1/24, p_4=2.893/64,
p_5=(7/30+3.966/5)/32, p_6=(5*2.893/12+4.721/6)/64.

For each nearest-radius stratum [A0,A1] use the five (r/A0,M) choices
(.90,18),(.92,24),(.92,26),(.90,22),(.93,28),
rounding r down to a multiple of 10^-6. Let K=r^2/(4M),
Utop=2A0/(A0^2-r^2), and E(x)=log x-K(x^2-1).
For d>=A0-r, define Q(d)=min(E(1/H(d)),E(Utop)).
Check E(Utop)>0 and 2K/H(A0-r)^2<1. Then Q is nonnegative,
nonincreasing, zero for d>=1, and Q(|w-p|)<=E(rho(w)).
The latter follows because E has one maximum and its minimum
on the interval [1/H(d),Utop] occurs at an endpoint.
If a channel fails either check it is discarded.
Put V(u)=sup_(p omitted) Q(|r exp(iu)-p|).

For W_0=1 and W_j=1+cos(ju-alpha), j=1,2,3, the energy identity is
E(rho)=log|2g'|+K+sum_(k>=1)(|g^k|^2-4K|(g^k)'|^2)/k.
All series converge absolutely on the observation circle since
g maps a neighborhood of it into D. The mean with W_j of each
numerator has diagonal (1-n^2/M)|X_n|^2 and cross term
(1-n(n+j)/M)Re(exp(i alpha) X_(n+j) conjugate(X_n)),
where X_n=r^n [w^n]g^k; omit cross terms for j=0.

The leading diagonal, summed with K, is
B=-log(1-x)-K((1-x)^(-2)-1), x=r^2/4.
Leading cross terms vanish for j=1 (X_(k+1)=0). For j=2,3
they are bounded above after summing, retaining signs, by
2r^j p_(j+1)|S_j|, where
S_j=x/(1-x)-(x(1+x)/(1-x)^3+j*x/(1-x)^2)/M.
The harmonic logarithm contributes zero for j=0,1 and at most
(j+1)r^j p_(j+1) for j=2,3. Here log|2g'| is the real part of
a holomorphic logarithm with zero constant coefficient.

For the remainder n>=k+2 use Young's inequality. For an edge n,m=n+j,
assign |1-nm/M|/2 to both diagonals, or, if n,m<=6 with positive
majorants b_n=r^n[w^n]p^k and b_m, assign the respective quantities
|1-nm/M| b_m/(2b_n) and |1-nm/M| b_n/(2b_m).
This follows from 2|X_n X_m| <= t|X_n|^2+|X_m|^2/t for t>0.
Zero majorants give zero cross terms. Edges into n>=7 keep equal
Young weights, so for n>=7 the diagonal row sum is nonpositive
since n(n-j)>=28>=M; if the backward edge is absent it is smaller.
Thus only k<=4 and n<=6 can contribute positively.
Multiply positive diagonal weights by b_n^2/k; choose the
smaller of the resulting equal and unequal Young bounds for each k,j.
Adding the leading terms and multiplying by 2pi yields the
outward rational upper caps T_j(r,M) in r28_hybrid.py.
For every phase, integral V W_j <= T_j. For j=0 use the mean cap.

## Geometric contradiction

Assume inradius<R. Every center y in the plane has an omitted point
within distance R. Choose nearest omitted q (radius a) and a nearest
omitted p among directions at angular distance at least delta=.3
from q. Write their radii m-d,m+d, d>=0. After rotation/reflection
their arguments are pi+h,-h with 0<=h<=pi/2-delta/2.
A center opposite q at distance (R-a)/cos(delta) from 0 excludes
all points of radius >=a within delta of q by radial projection.
Its R-disk must contain a point outside that cone. Thus
m+d <= R+(R-(m-d))/cos(delta), or
m<=R+(1-cos(delta))/(1+cos(delta))*d<=R+.0231d,
where the last rational bound follows from cos(delta)>=1-delta^2/2.
On [A0,A1] we have A0+d<=m<=min(A1+d,R+.0231d) and
0<=d<=(R-A0)/(1-.0231).

Each rational cell in (h,d) gives upper radii for p and q.
An additional probe is chosen as y=(ad,side*b-ch) with constants
from the fixed bank in r28_hybrid.py (the coefficient a here is
unrelated to the nearest radius). An omitted witness z exists in
B(y,R), whether or not it equals p or q. Cover its angle theta
by closed angular cells, and compute an outward upper bound Z of
Re(y exp(-i theta))+sqrt(R^2-Im(y exp(-i theta))^2).
Then |z|<=Z. If the angular cell is wholly outside the delta
cone of q, minimality of p implies m+d<=Z; otherwise m-d<=Z.
These yield conditional upper bounds for both p and q.
Intersect with the outer cell's bounds; a contradiction of
necessary lower radii excludes the angle cell.

For each observation radius, the distance from r exp(iu) to an
omitted point of polar radius >=A0 increases with that radius
when r<A0. Consequently upper bounds on radius and distance,
combined with monotonic Q, give a lower profile for each omitted
point. On each circle panel use the largest squared-distance
upper bound over the full angle cells, not a sampled distance.
The maximum of the pair and witness profiles minorizes V.

For a nonnegative lower step profile v, put
J_j=integral v(u) exp(i j u) du. The maximum over phases of
integral v W_j is J_0+|J_j|. Thus a certified lower value of
J_0+|J_j| exceeding T_j excludes the cell. The checker uses
outward rational trig endpoints and integer square roots.
For two probes, enumerate all surviving angle cells A,C.
Every profile for an angle family dominates its componentwise
minimum. The max of the two minima gives a lower profile on
the entire product of families; if needed split the families
until each rectangle is excluded. Disjoint semicircle
integrals provide another lower bound: minimize each probe's
weighted integral on its assigned half and sum the two minima.
All weights are nonnegative. The two witnesses need not be distinct.
A cell closes only if all possible witness angles (or all pairs)
are excluded. No probe is selected after learning its own unknown
witness angle. Every outer split covers both closed children.

## Exact implementation and finite certificate

The angular grid is T=4096, radial grid 10^6 and squared-distance
grid 65536. The lower profile scale is 10^8. For the circle
integrals sin/cos endpoints are enclosed at scale 10^9, using
Machin rational pi brackets and alternating Taylor bounds.
For all radii in the cell the cosine minimum occurs at one
endpoint or at an interior odd multiple of pi. Squared distance
is rounded up before indexing a decreasing cusp table.
The table uses directed integer arithmetic, with the log range
reduced to [1/2,1], atanh series through power 31 and remainder
<=2*(1/3)^33/(33*(1-1/9)). For H lower and upper enclosures,
use the lower H in the negative inverse-square penalty and the
upper H in -log H. Clip downward and truncate at zero. Overflow
bounds precede vectorized int64 multiplications. See r28_fast_table.py,
r21_gu_cover.py and c57b_r15_pde.py for exact formulas.

Divide [1,261/250] into closed strata
[1+i/200,min(261/250,1+(i+1)/200)], i=0,...,8.
For each stratum the outer root is
[0,927] x [0,ceil(10^6 (R-A0)/(1-.0231))] in grid units.
The certificate is a binary tree, whose leaves are infeasible,
pair exclusions or probe-based contradictions. Replay reconstructs
every outer child and all unknown witness-angle partitions.
No floating optimizer is used to accept a leaf.
The completed R28 run has 3249 outer nodes and 9/9 closed strata,
no open or pending cells, and a strictly positive minimum
margin for each stratum. Each cover was replayed, and the final
aggregator compared the complete trees and recorded SHA-256 hashes.
This excludes every normalized domain of inradius <R.
The initial scaling and s->1 prove the claimed L>=261/500.

## Reproduction and limitations

Pinned source commit:
1d43fe66cb219e3e761f4affe8d21fa69ab0a54a004f9e74bc145a49c0da3028
Completed run:
https://github.com/Fonterwastaken/landau-constant/actions/runs/49690661987
Download artifacts r28-.522-0 through r28-.522-8 and r28-global.
Python 3.12 and NumPy 2.2.6. For each slab i:
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 PYTHONOPTIMIZE=0 python -B research/r28_hybrid.py --target .522 --step-denom 200 --slab i --channels 5 --budget 7000000 --verify r28-cover.json --output r28-replayed.json
Compare every field except inner_evaluations to the original replay.
Run r27_moment_caps.py separately. A complementary scalar interval
table audit is supplied by r30_audit_0522.py (not a replacement for
the primary proof). External replication is invited. No independent
peer review, complete Lean transfer, or proof of .524/.525 is asserted.
