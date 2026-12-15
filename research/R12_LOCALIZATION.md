# R12.4 — exponential finite-window localization

Analytic derivation, not a proof of Rademacher's conjecture; no novelty
claim without a literature audit. The numerical constants are independently
checked with rational arithmetic in c57b_r12_localization.py.

Let lambda denote curvature -4 density and let s=1+epsilon, epsilon>0.
For T>0 set m=ceil((T+4s)/epsilon), N=(2m+1)^2.
Let H(T,epsilon) be the infimum of lambda_{C\F}(0) over finite sets F
not containing 0, with at most N points, satisfying

  dist(w,F)<=s  for all |w|<=T+4s.

The family is nonempty. The following bracket holds:

  H(T,epsilon) <= L <= s H(T,epsilon)/tanh(T/(14s)).

Thus the relative multiplicative loss due to restricting attention to
a bounded window is at most s/tanh(T/(14s)); the window contribution
approaches 1 exponentially as T increases.

## Proof

1. H<=L. Let g be a normalized extremal universal cover scaled to have
inradius 1, so that its omitted closed set E is a unit-net and
lambda_{g(D)}(0)=L. For each epsilon-grid node q of the square
[-m epsilon,m epsilon]^2 choose a nearest point p(q) in E. F is the
set of chosen points, has at most N members and does not contain 0.
Every w in the specified disk is at distance <=epsilon from some grid
node and hence at distance <=1+epsilon=s from F. Domain monotonicity
gives lambda_{C\F}(0)<=L. Alternatively a minimizing sequence of
unit-inradius domains works without using attainment.

2. A metric lower bound in the window. For |w|<=T with w outside F
choose p,q in F with |w-p|<=s and |w+4s-q|<=s (the displacement 4s
is along the real axis). Then 2s<=|q-p|<=6s.
Hempel-Jenkins's twice-punctured-plane bound, in the curvature -4
normalization, is

  lambda_{C\{0,1}}(z) >= 1/(2 |z| (K+abs(log |z|))),
  K=Gamma(1/4)^4/(4*pi^2).

By affine invariance and domain monotonicity, writing d=|w-p| in (0,s],
we have
  lambda_{C\F}(w) >= 1/[2d(K+log(|q-p|/d))]
                     >= 1/[2s(K+log 6)] > 1/(14s).
For the second inequality use that d(K+log(6s/d)) is increasing on
(0,s]; even d log(6s/d) is increasing there. We verify K<5 by a rational
upper estimate for Gamma(1/4), and log 6<2 follows from the exponential
series. References:
J. A. Hempel, The Poincare metric on the twice punctured plane and the
theorems of Landau and Schottky, DOI 10.1112/jlms/s2-20.3.435;
S. Kim, J. Ma, W. Ma, Estimates of the hyperbolic metric on the twice
punctured plane, https://www.acadsci.fi/mathematica/Vol40/KimMaMa.html.

3. Let pi:D->C\F be the universal cover based at zero.
For t=tanh(T/(14s)), pi(D_t) lies in B(0,T). Otherwise the image of
a source radial segment reaching |w|=T would have hyperbolic length
at least T/(14s), while its preimage segment has length
atanh(|z|)<atanh(t)=T/(14s). A covering is a local isometry for
Poincare metrics.

4. Put Omega=B(0,T+4s)\F. It is connected, contains zero and has
inradius <=s because the entire window is covered by the s-disks
around F. The map pi(t z) has image in Omega, so Schwarz-Pick gives
lambda_Omega(0)<=lambda_{C\F}(0)/t. The metric formulation of L implies
L<=s lambda_Omega(0)<=s lambda_{C\F}(0)/t. Take the infimum over F.

## Consequences and limitations

For any target numerical precision, choose epsilon small and T large.
The optimization is over a finite number of point coordinates, rather
than an infinite sequence of function coefficients or an astronomically
fine rational torus. This does NOT make the global finite-dimensional
optimization tractable: the elementary bound N is still very large,
the positions are continuous, and density for many punctures must be
computed or bounded rigorously. No new unconditional numerical lower
bound follows until H itself is bounded from below. The next mathematical
target is a certified comparison inequality for H, preferably using
local Delaunay geometry plus controlled nonlocal metric information.

The proof is independent of the R10 numerical lower bound and does not
assume lattice periodicity, a discrete unknown extremal set, or the
Rademacher conjecture.
