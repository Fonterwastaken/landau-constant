# R36: sharp opposite-cone and directional inverse-lift constraints

Target: 263/500 = .526, normalized inradius R=263/250.
This is a research target, not a proved global lower bound until every
radial stratum is certified and replayed.

## A sharper opposite-cone lemma

Use the normalization and notation of PROOF_0522.md. Let q be nearest
omitted to 0, with radius a=m-d; p is nearest among omitted points whose
angular distance from q is at least delta=.3, with radius b=m+d.
Put c=cos(delta)>0 and k=(1-c)/(1+c) < k0=.0231.

If the inradius is <R, a<R. Place a probe on the ray opposite q at
distance t=sqrt(R^2-a^2(1-c^2))-ac from 0. For every omitted z of
modulus at least a and angle within delta of q, the squared distance
to this probe is at least a^2+2act+t^2=R^2. The probe must have an
omitted witness strictly within R, necessarily outside that cone.
Minimality of p implies b<=R+t.

If m>=R, then b-R>=0, so a^2+2ac(b-R)+(b-R)^2<=R^2.
Expanding with a=m-d, b=m+d gives
  m(m-R)<=k*d*(R-d).
Since m>=R and 0<=d<R/2, this implies
  m<=R+k0*d*(1-d/R).
The same bound holds when m<R. Define U(d)=R+k0*d*(1-d/R).
On a stratum a in [A0,A1] and d in [dl,dh] the upper endpoint radii are
  p_max=min(A1+2dh,U(dh)+dh),
  q_max=min(A1,U(dl)-dl),
using monotonicity of U(d)+d and antitonicity of U(d)-d on the range
0<=d<=D/10^6<R/2. This replaces the earlier dependency-prone m_max
bound. If p_max<A0+2dl or q_max<A0 the outer cell is impossible.

## Directional inverse-lift constraint

Write g(w)=w/2+sum_(n>=3)c_n w^n. Use the same exact majorants
P3=1/24, P4=L3/64, P5=(7/30+L4/5)/32,
P6=(5L3/12+L5/6)/64, where L3=2.893, L4=3.966, L5=4.721.
Since g is holomorphic on the unit disk and |g|<1 there,
Cauchy's estimate with radius approaching 1 gives |c_n|<=1 for n>=7.

For 0<t<1 define
  G=t/2+sum_(n=3)^6 P_n t^n+t^7/(1-t),
  U=2 sum_(n=3)^6 n P_n t^(n-1)+2t^6(7-6t)/(1-t)^2.
On w=t exp(i theta), |g(w)|<=G and |u|<=U for u=2g'(w)-1.
As 2g' is nonzero,
  log|1+u| = .5 log(1+2 Re u+|u|^2)
           <= Re u+|u|^2/2.
If G<1 then
  log rho(w) <= 6t^2 Re(c3 exp(2i theta))
            +(U-6 P3 t^2)+U^2/2-log(1-G^2).
For an omitted point of modulus at most a and argument theta,
the cusp lower bound gives log rho(w)>=-log H(a-t), provided
1<=a and 0<t<1 with a-t<1. Hence with u3=24 c3,
  Re(u3 exp(2i theta)) >=
  (4/t^2)*[-log H(a-t)+log(1-G^2)-(U-6 P3 t^2)-U^2/2].
Take the max with -1 and over t=1/100,...,23/100, omitting t
with a-t>=1. Round the result down to 1e-6 to define lambda(a).
Each candidate is a lower bound; a larger a weakens it. The
implementation rounds a UP to a radial-table bucket.
The independent Fraction/atanh-series audit in r36_hessian_audit.py
does not use the vectorized interval or profile code.

## Two- and three-point infeasibility

For each point with upper polar radius a_i and actual angle theta_i,
we have Re(u3 exp(2i theta_i))>=lambda_i, |u3|<=1.
For two such inequalities, any feasible u3 in the unit disk can
be extended along a direction having nonnegative projection onto
both normals until the boundary circle is reached. Such a direction
exists: the sum of two unit normals, or a perpendicular direction
when they are antipodal. Thus the closed arcs on the unit circle
with angular radii acos(lambda_1),acos(lambda_2) must intersect.
When lambda_1+lambda_2>0 their angular radii sum to <pi, so
  cos(2(theta_1-theta_2)) >=
    lambda_1 lambda_2 - sqrt((1-lambda_1^2)(1-lambda_2^2)).
For three points, summing the projections yields
  sum(lambda_i) <= |sum(exp(2i theta_i))|.
If the sum on the left is positive, square it to use
3+2 sum_(i<j) cos(2(theta_i-theta_j)) on the right.
Outward upper cosine bounds and lower threshold bounds are enough
to exclude an entire angle cell. No choice of u3 is sampled.

For example, the independent rational audit gives
lambda(1.0025)>=.802366, lambda(1.01)>=.544950.
Therefore the two directions obey cos(2 Delta)>=-.063176.
This is a nontrivial necessary condition on admissible omitted sets.

## Phase-aware second harmonic

For fixed phase alpha, the leading contribution to the j=2
energy cap is
  2pi r^2 (3+2 S2) Re(c3 exp(i alpha)),
where S2=x/(1-x)-(x(1+x)/(1-x)^3+2x/(1-x)^2)/M,
x=r^2/4. The implemented bank checks S2>=0.
The R27 cap T2 used the maximum 1/24 for that projection.
For each omitted point, every eta>=0 gives the dual inequality
  Re(u3 exp(i alpha)) <=
  |exp(i alpha)+eta exp(2i theta_i)|-eta lambda_i.
Use eta in {1/4,1/2,1,2}, and minimum with 1; the upper
cosine bound on alpha-2 theta_i yields a uniform support upper
bound s<=1 over the outer cell. The stronger phase-specific cap is
  T2 - 2pi r^2 (3+2 S2)(1-s)/24.
Subtract an outward LOWER enclosure of the subtracted positive
term, so the resulting cap is still an upper bound.
This uses p and q's outer-cell radius bounds, not conditional
witness bounds, so it remains valid on every joint family profile.
A nonnegative step minorant's weighted integral is bounded below
using signed outward Fourier endpoint intervals at eight fixed
phases. All comparisons are rational or integer.

## Search/replay distinction and continuation

R36 uses the R30 adaptive rational centers and joint witnesses,
not the unhelpful extra harmonics on the R34 ablation. A cached
difficult angle pair can only cause a search attempt to be skipped,
never cause acceptance. Recent successful probes are prioritized,
and third-witness attempts deferred until narrow outer cells.
Replay disables search shortcuts. The same stored leaf type and
probe must close, even if the successful internal strategy changes.

The full .526 cover partitions [1,263/250] into 21 closed strata
of width 1/400 (last truncated); root angular grid is 4096.
A continuation option accepts an earlier smaller-target tree
on the same radial stratum ONLY as a source of splits and probe
proposals. It explicitly covers the extra radial strip and checks
every terminal under the NEW target. Nothing is inherited by fiat.
Global completion requires all 21 source/replay pairs and a strict
aggregate gate. R36 local benchmarks are not global proofs.
