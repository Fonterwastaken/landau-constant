# A computer-assisted lower bound of 263/500 for Landau's constant

## Status and scope

The complete certificate for the proposed bound L >= 263/500 has 21 of 21
radial strata closed, with no pending or open rectangles. Every stratum
has undergone exact author-side replay, and all 21 fresh numerical jobs
of the final global replay passed in R47 run 49780405982. The initial
archive push was rejected because main advanced concurrently; the
archive-only recovery run 49782797019 checked all 21 successful jobs and
the manifest hashes and permanently committed certificates/r47_0526.
This is a computer-assisted
argument, not an end-to-end Lean proof or a determination of the exact
constant. Independent mathematical review is invited. No priority claim
is made here.

We build on the minimum-density normalization, cusp comparison and
weighted inverse-lift energy method of Alex Gu, and the two-sector
geometry and mean channel of Reid Ryo Kawane, as described in
research/PROOF_0522.md. The present certificate incorporates moment
bounds, sharper pair geometry, weighted-tail absorption, multiple
observation radii, directional Hessian constraints and conditional
witness families.

## 1. Analytic normalization

Let f be holomorphic on the unit disk with f'(0)=1. For 0<s<1 put
Omega=f(sD), a bounded plane domain, and let rho be its curvature -1
hyperbolic density, normalized by a universal covering F through
rho(F(z)) |F'(z)|=2/(1-|z|^2).

The minimum tau of rho is attained. Indeed, for an omitted boundary
point p and C>diam(Omega), the covering disk admits a holomorphic
logarithm of C/(F-p) with positive real part. Schwarz--Pick applied to
the right half-plane gives
rho(w) >= 1/(|w-p| log(C/|w-p|)).
Taking a nearest boundary point proves divergence at the boundary.
Schwarz--Pick for z -> f(sz) gives tau<=2/s.

Translate a minimum to zero and scale lengths by tau. In the scaled
domain, rho(0)=1=min rho. Define R=263/250. It suffices to show that
this domain has inradius at least R: the original f(D) then has
inradius at least sR/2, and s tends to 1.

For t>0 put H(t)=t(1-log t) if t<1 and H(t)=1 otherwise.
For every omitted p, rho(w)>=1/H(|w-p|). To prove this, compare
sigma(w)=1/H(|w-p|) with rho on the domain intersected with the
punctured unit disk about p. Both have curvature -1 in this region,
sigma=1 on the circle, rho diverges at any other domain boundary
point, and the logarithmic lower bound above gives liminf rho/sigma>=1
as w approaches p. A negative interior minimum of log(rho/sigma)
would contradict Delta log(rho/sigma)=rho^2-sigma^2.
In particular every omitted point has radius at least 1.

Write a=dist(0,C\Omega). Assume for contradiction that the inradius
is less than R; then 1<=a<R. The disk of radius a lifts through F.
Normalize F(0)=0, F'(0)=2 and its inverse g(0)=0.
The global density minimum gives
(1-|z|^2)|F'(z)|<=2, F''(0)=0, and
g(w)=w/2+sum_(n>=3) c_n w^n.
On |w|=r<a,
rho=2|g'|/(1-|g|^2)<=2a/(a^2-r^2) by Schwarz--Pick on the lift disk.

## 2. Coefficient and weighted energy bounds

Let log(F'/2)=sum_(n>=2) l_n z^n. Its real part is at most
-log(1-|z|^2). At zero,
log rho(w)=|w|^2/4+Re(6c_3 w^2)+O(|w|^3),
so |c_3|<=1/24. Lagrange inversion yields

    8 c_3 = -l_2/3,
    16 c_4 = -l_3/4,
    32 c_5 = 7 l_2^2/30 - l_4/5,
    64 c_6 = 5 l_2 l_3/12 - l_5/6.

In particular |l_2|<=1. For n=3,4,5, rotate so l_n>=0 real.
Average the real-part bound over nth roots of unity and integrate
against the nonnegative weight |sum_(k=0)^16 v_k exp(iku)|^2/N,
where v_k are real and N=sum v_k^2>0. For every s in (0,1),

    sum_(j=1)^16 s^(nj) Re(l_(nj)) sum_k(v_k v_(k+j))/N
       <= -log(1-s^2).

Fourier positivity at s=.99 gives |l_(nj)|<22 for j<=16.
The 48 rational nonnegative combinations in r27_moment_caps.py give
|l_3|<2.893, |l_4|<3.966, |l_5|<4.721. Explicitly, the combined
coefficient vector is e_1+b and the residual is bounded by
22 sum |b_j|; the program checks the resulting strict inequality
by rational atanh-series bounds. Thus p_1=1/2, p_2=0, p_3=1/24,
p_4=2.893/64, p_5=(7/30+3.966/5)/32, and
p_6=(5*2.893/12+4.721/6)/64 are coefficient majorants for g.

For a stratum a in [A0,A1] use the five (r/A0,M) choices
(.90,18),(.92,24),(.92,26),(.90,22),(.93,28), rounding r down
to a multiple of 10^-6. Put K=r^2/(4M), Utop=2A0/(A0^2-r^2),
and E(x)=log x-K(x^2-1). The checker verifies E(Utop)>0 and
2K/H(A0-r)^2<1. Set Q(d)=min(E(1/H(d)),E(Utop)) for d>=A0-r.
This Q is nonnegative, nonincreasing and zero for d>=1.
Indeed E has one maximum; the minimum over the interval
[1/H(d),Utop] occurs at an endpoint, and the derivative is positive
on [1,1/H(A0-r)]. Consequently

    V(u) = sup_(p omitted) Q(|r exp(iu)-p|) <= E(rho(r exp(iu))).

Use W_0=1 and W_j=1+cos(ju-alpha), j=1,2,3. They are nonnegative.
The analytic identity is

    E(rho) = log|2g'| + K
              + sum_(k>=1) (|g^k|^2-4K|(g^k)'|^2)/k.

It follows from -log(1-|g|^2) and the geometric derivative series.
All series and their weighted integrals converge absolutely on the
observation circle, since g maps a neighborhood of it compactly into D.

For X_n=r^n [w^n]g^k, the normalized weighted integral of a numerator
has diagonal (1-n^2/M)|X_n|^2 and cross term
(1-n(n+j)/M) Re(exp(i alpha) X_(n+j) conjugate(X_n)).
The leading diagonal, summed with K, is
B=-log(1-x)-K((1-x)^(-2)-1), x=r^2/4.
The leading cross term for j=1 vanishes; for j=2,3 its signed sum
is 2 r^j Re(exp(i alpha)c_(j+1)) S_j, with

    S_j=x/(1-x)-(x(1+x)/(1-x)^3+j*x/(1-x)^2)/M.

The logarithmic term is zero for j=0,1 and has weighted mean
(j+1) r^j Re(exp(i alpha)c_(j+1)) for j=2,3.
Taking absolute bounds gives the extra
r^j p_(j+1) ((j+1)+2|S_j|).

The remainder n>=k+2 can be bounded by Young inequalities. For
n,m=n+j the edge has weight w=|1-nm/M|/2 on each diagonal
or weights w*b_m/b_n and w*b_n/b_m when both finite majorants
b_n=r^n[w^n]p^k and b_m are positive. Edges into n>=7 have equal
Young weights in the original bound. For n>=7, n(n-j)>=28>=M
and the resulting row sum is zero or negative, including a missing
backward edge. Only k<=4, n<=6 can contribute positively. Taking
the smaller of the two Young bounds gives the original E_j^rem
used by r36_geometry.py.

### Sharper weighted tail (R40)

For every edge n<m=n+j with m>=7, use the Young ratio n/m:
the contributions to the two diagonal coefficients are w*n/m
and w*m/n. For a tail index n>=7 the complete row becomes

    1-n^2/M
      + (n(n+j)/M-1)*n/(2(n+j))
      + (n(n-j)/M-1)*n/(2(n-j))
    = -j^2/(n^2-j^2) <= 0

when both edges exist. An absent edge removes a nonnegative summand.
For j=0 the diagonal alone is nonpositive. The remaining finite
quadratic form in magnitudes 0<=|X_n|<=b_n, n<=6, is bounded by
its exact box maximum. At a maximizing point with a maximal number
of active bounds, the free Hessian is nonsingular; a null direction
at a free stationary point would allow motion at constant value to
an additional active bound. Enumerate the three statuses (zero,
upper bound, free), solve each nonsingular free system rationally,
and evaluate all feasible candidates. This is r40_tail.py's
quad_box. Let F_j be the resulting bound and E_j its recomputed
original Young comparison. The latter is no greater than the
original remainder bound (zero-majorant edges may only increase
the original equal-Young estimate). Thus subtracting the outward
safe lower value 2*pi_lower*(E_j-F_j) from the original upper cap
preserves validity. This gives the R41/R38 energy caps.

Multiplying these mean upper bounds by 2*pi gives T_j(r,M),
so integral V W_j <= T_j for every phase.

### Directional Hessian constraints (R36)

Put C=24c_3, |C|<=1. For an omitted point of polar radius b and
argument theta, at w=t exp(i theta), choose t=i/100, 1<=i<=23,
with b-t<1. Since g maps the unit disk into D, Cauchy's estimate
gives |c_n|<=1 for n>=7. Let

    G=t/2+sum_(n=3)^6 p_n t^n+t^7/(1-t),
    U=2(sum_(n=3)^6 n p_n t^(n-1)+t^6(7-6t)/(1-t)^2).

These upper-bound |g| and |2g'-1| respectively. From
log|1+z|<=Re z+|z|^2/2 and the cusp comparison we obtain

    Re(C exp(2i theta)) >=
      (4/t^2) [-log H(b-t)+log(1-G^2)
               -(U-6p_3 t^2)-U^2/2].

The code takes the maximum of these outward lower bounds and -1,
clipping at 1, and uses the next larger radius sample. Monotonicity
follows from H increasing. For two lower bounds lambda,mu with
lambda+mu>0, feasibility in the unit disk implies
cos(2(theta-phi)) >= lambda*mu-sqrt((1-lambda^2)(1-mu^2)):
embed the disk in the unit sphere and use the spherical angle
triangle inequality. For three positive-sum bounds feasibility
implies (sum lambda_i)^2 <= |sum exp(2i theta_i)|^2.
The checker excludes only strict violations using outward bounds.

For a phase k, every t0>0 gives
Re(C exp(ik)) <= |exp(ik)+t0 exp(2i theta)|-t0 lambda.
R36 uses the minimum of these upper supports and 1; it computes
an upper bound over the full angle cells. In the j=2 energy cap the
signed coefficient is r^2(3+2S_2) Re(c_3 exp(i alpha)).
The program verifies S_2>=0, so reducing the cap by a lower bound
on 2*pi*r^2(3+2S_2)(1-support)/24 is valid. These are precisely
the directional exclusions in r36_hessian.py. R41 ordinary
terminals do not need this extra constraint; mixed q terminals
replay their original R36 method.

## 3. Geometry

Assume inradius<R. For every center y the open disk B(y,R) contains
an omitted point. Choose a nearest omitted q and choose p with
smallest radius among omitted points whose direction differs from
q's by at least delta=.3. The latter set is nonempty: a disk centered
opposite q at distance (R-a)/cos(delta) excludes the whole near-q
cone by projection and must contain an omitted point elsewhere.

Write |q|=a=m-d, |p|=m+d, d>=0. Rotate/reflect so their angles are
pi+h,-h with 0<=h<=pi/2-delta/2. With c=cos(delta), the preceding
opposite-cone disk yields m+d<=R+(R-a)/c, hence

    m<=R+((1-c)/(1+c))d<=R+kappa*d, kappa=231/10000.

The last inequality follows from c>=1-delta^2/2. In particular
0<=d<=(R-A0)/(1-kappa), and this is less than R/2.

For the sharper bound, take the opposite center at distance
t=-a*c+sqrt(R^2-a^2(1-c^2)), so the distance to radius a at
angle delta is exactly R. Every point in the near-q cone with
radius>=a has distance>=R. Thus m+d<=R+t. When m>=R, squaring
the monotone quadratic in t gives
(1+c)m(m-R)<=(1-c)d(R-d). It follows that

    m<=R+kappa*d(1-d/R).

This inequality also holds for m<R. On a closed outer rectangle
with d in [dl,du], the upper endpoint functions for |p| and |q|
are therefore min(A1+2du,R+kappa*du*(1-du/R)+du) and
min(A1,R+kappa*dl*(1-dl/R)-dl). The functions used here are
monotone in the required directions on the proved d range.
Contradictions of necessary lower radii are valid exclusions.

For every rational probe y inside B(0,R) there is an omitted
witness z in B(y,R). Cover all its possible angles theta.
Its radius is at most

    Re(y exp(-i theta)) + sqrt(R^2-Im(y exp(-i theta))^2).

Use outward interval evaluation, including the equivalent
projection-root expression and the triangle bound R+|y|.
If the angle cell is certainly outside the delta cone of q,
minimality of p implies |p|<=|z|; otherwise |q|<=|z|.
Using |p|-|q|=2d gives conditional upper bounds for both
endpoint radii. Intersect them with the unconditional endpoint
bounds. A witness may equal either endpoint or another witness;
there is no distinctness assumption.

## 4. Finite contradiction checker

The coarse angular grid is T=4096, radial grid 10^6 and
squared-distance grid 65536. The 21 strata are
[A0,A1]=[1+i/400,min(R,1+(i+1)/400)], i=0,...,20.
The outer root in grid units is

    [0,927] x [0,ceil(10^6*(R-A0)/(1-kappa))].

The exact angular limit pi/2-delta/2 is inside the stated root,
as verified by rational pi brackets. For a fine terminal split
the nearest-radius stratum into four closed intervals of width
1/1600, use T=8192 and distance grid 131072, double the angular
endpoints, and clip to 1853 and the fine radial extent. All
feasible parameters, including zero-width intersections at the
boundary, must be replayed. A skipped intersection is empty only
when its lower bound exceeds the fine extent.

For |p|>=A0>r, the distance from r exp(iu) to p increases with
|p|. For a full circle panel and a full angle cell, cosine
minima occur at an endpoint or an included odd multiple of pi.
An upper squared-distance bound, rounded up, indexes a
nonincreasing clipped-cusp lower table. Pointwise maxima of
endpoint and witness profiles are thus lower bounds for V.

For a nonnegative step lower profile v, put
J_j=integral v exp(iju) du. The maximum over phases of integral
v W_j is J_0+|J_j|. The exact checker integrates panel weights
using outward sine/cosine endpoints, computes lower absolute
real and imaginary parts, and uses an integer square root.
A strict lower value exceeding T_j excludes the outer cell
or the relevant witness angle family. The R36 phase-specific
test uses the corresponding upper support cap. A second valid
test minimizes weighted integrals on disjoint halves over
the two complete witness families and adds them.

All single-witness searches cover [-T/2,T/2] by closed angular
intervals. A surviving family represents a finite union of angle
intervals; its componentwise minimum lower profile bounds every
member. A Cartesian product of families is excluded only by an
exact contradiction on the pointwise maximum of their minima.
Splitting a family covers it entirely. R45 propagates only a
child excluded by such a contradiction with all other current
families; it then branches exhaustively.

R58/R62 use the stronger logical form: for each surviving family
of a first witness, choose a rational second center for which
every possible second-witness angle is excluded. The second
center may depend on the first family, never on its own unknown
witness. If no center works, split the first family completely.
The same reasoning permits a third probe conditional on an
already specified product of first two families. Failure of a
search, exhaustion of a budget, or a numerical candidate alone
never accepts an interval. R64 and R48 search acceleration
are not needed by the stable replay.

Outer binary splits cover both closed children. R51 also permits
overlapping closed rectangles. Collect all rectangle endpoints;
on each open angular strip merge the active closed radial
intervals. Empty complement means the union contains the
interior of the root. Since a finite union of closed rectangles
is closed, it also contains the boundary. The checker verifies
every selected terminal by its designated stable method; no
stored success flag or optimizer margin substitutes for replay.

## 5. Exact numerical implementation and reproducibility

All acceptance computations use rational or outward fixed-point
integer arithmetic. Pi is enclosed by Machin's identity with
alternating rational arctangent series; trigonometric endpoints
use alternating Taylor bounds. Logs use range reduction and
atanh series with explicit geometric remainders. Lower cusp
profiles use an upper H in -log H and a lower H in the negative
inverse-square penalty. The fast table is truncated downward,
then clipped by a certified nonnegative cap. Vectorized int64
distance and dot products are guarded by exact range checks.

The final production package contains 11,257 terminal records
covering the 21 roots. An independent coordinate-compressed
integer difference-array check covered all 123,541 elementary
open cells, with minimum multiplicity one in each stratum.
All source and replay hashes were checked. The higher-precision
table audit r81_table_audit.py used scale 10^12, log range [1,2],
24 atanh terms and split-digit integer multiplication. Across
41 coarse/fine configurations and 205 channels, all 19,988,685
primary table entries were no larger than independently
certified lower entries. The maximum gap was 8 units at
scale 10^-8. A separate exact rational Machin/Taylor audit enclosed
all 2,049 unique first-quadrant cosine endpoints, covering the full
4,096- and 8,192-angle grids (12,288 entries), and independently
verified the original pi enclosure. These checks complement, rather
than replace, the numerical terminal replay.

Pinned source revision for the final global replay:
d35dc2feae717c6c98ad6a9b46d80eee7efc6e86c7c90a77c920393379fbb0c0

Global run:
https://github.com/Fonterwastaken/landau-constant/actions/runs/49780405982
Artifact r47-package, ID 16990121152. Permanent archive:
certificates/r47_0526, with REPLAY.json recording the 21 successful
jobs. Recovery archive run:
https://github.com/Fonterwastaken/landau-constant/actions/runs/49782797019

GLOBAL.json SHA-256:
23694a46a7bb5c46f2c8e518392b9c38738a55d5f54ce0de0e4ec81331887eee

Artifact ZIP SHA-256:
373f0479316c8fec45e1653811820eca4c8e34dfae860da565f6b0d14b7be959

Use Python 3.12 and NumPy 2.2.6. With the pinned source checked out,
unpack the artifact to package/ and execute:

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 PYTHONOPTIMIZE=0 \
      python -B research/r43_verify.py --package package --workers 2

The checker validates manifest coverage, reconstructs all numerical
terminal tests and must report R43 GLOBAL REPLAY PASS 21. The
additional independent audit programs are in the subsequent R81
revision; run r81_structure_audit.py against the same package and
r81_table_audit.py for slabs 0 through 20, adding --fine for
1,3,4,5,6.

Subject to the exact certificate replay and the analytic argument
above, every normalized domain of inradius<R is impossible.
Returning through the initial scaling and letting s tend to 1 gives
L >= R/2 = 263/500 = 0.526.

External review of the analytic derivation and independent
replication remain outstanding. The proof is computer-assisted
and is not wholly formalized in Lean.
