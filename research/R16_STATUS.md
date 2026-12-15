# R16 — square lattice, nonperiodic perturbations, cusp patches and localization

Scope: fixed lattice and bounded independent perturbation classes, plus
a general local criterion. No universal 0.520 theorem. All analytic
arguments here are written proofs, not Lean-checked.

## 1. Square lattice certificate

Take the square lattice of spacing sqrt(2), covering radius 1, reciprocal
vectors of length k=sqrt(2)*pi, orthogonal. Let a=1-cos X, b=1-cos Y,
h=a+b, d=ab, t=1-h/4, q=d/4-(h/4)^2=-(a-b)^2/16.
Then 0<h<=4 away from punctures, and
  -min(h,4-h)^2/16 <= q <= 0.
The derivative identities (divide every Laplacian and gradient inner
product by k^2) are
  Delta h=2-h, grad h^2=2h-h^2+2d,
  Delta d=h-2d, grad h dot grad d=d(4-h),
  grad d^2=d(2h-2d).
Writing g=q+t(1-t), this gives
  Delta t=1/2-t, grad t^2=g/2, Delta q=-3q-t(1-t),
  grad t dot grad q=q(1-2t), grad q^2=-2qg.
Each follows by differentiating a,b and using sin^2 X=2a-a^2.

Put L=3+log(4/h), P=P0(t)+qP1(t)+q^2P2(t).
Polynomial coefficients with denominator 10^6, ascending powers:
  P0: 0,-38119,24133,-72327
  P1: 189707,-325141,628977
  P2: 58010.
Set M=11/5 and mu=k sqrt(M) exp(P)/(2 sqrt(h) L).
For the normalized Laplacian A=h L^2 Delta log(mu)/k^2,
  A=(L^2/2-L)*(2d/h)+2-h+2d/h+h L^2 Delta P/k^2.
The exact interval checker proves A>=M exp(2P) and
  pi_lower^2*M*exp(2P)/2 >= (109/200)^2*h L^2,
using pi_lower=3.14159.
The cusp h<=.001 is bounded analytically with d<=h^2/4,
h L^2 increasing and L>2. The remaining feasible set is
covered by interval bisection; q is clipped using the proved bound
and 2d/h to [0,2]. Arithmetic uses R15 outward intervals.
The local run passed: 15364 evaluations, depth 16, minimum
normalized interval lower endpoint 767261467410/10^18.
Ahlfors-Schwarz gives lambda>=mu>=.545 everywhere on the square
lattice complement. R15's triangular certificate .538 is separate.

## 2. Arbitrary independent small perturbations (no periodicity)

Let Lambda be either of the preceding lattices, and replace every
p independently by p+e_p, |e_p|<=delta=1/300000. Denote the new set E.
This includes nonperiodic infinite-dimensional families. The covering
radius rho(E) lies in [1-delta,1+delta]: use nearest lattice points for
the upper bound, and an original covering hole for the lower bound.

Construct a C^2 map psi on the plane, identity outside the disjoint
B(p,2/3), and on each ball set
  psi(z)=z-e_p*chi(|z-p|^2).
Use chi=1 for r<=1/3, chi=0 for r>=2/3, and
  chi=1-10x^3+15x^4-6x^5, x=(r^2-1/9)/(1/3)
in the annulus. Both derivatives through order 2 match at the endpoints.
The lattice spacing is >=sqrt(2)>4/3. The only preimages of lattice
points are the shifted punctures: in the inner balls psi is translation,
in the annuli distance from p is >=1/3-delta and distance from any
other lattice point is positive, elsewhere psi is identity.
Thus psi maps C\E into C\Lambda. We do not need psi to be holomorphic.

Let u=log(mu_Lambda) for the corresponding R15 or R16 lower metric.
Define mu_E=.97*exp(u(psi(z))). At a shifted puncture this is the
original isotropic cusp translated, with constant scaling.
In the transition annulus, h(psi(z))>=1/3: for each phase |X|<pi
use 1-cos X>=2X^2/pi^2, k>=4, k<=9/2, pi^2<10,
r>=.33, and sum of squared projections >=k^2*r^2. The latter is
equality for square and 3/2 times that expression for triangular.
The phase bound follows from r<=2/3+delta.

On this annulus, ||grad u||<=20 and ||Hess u||_op<=400.
Detailed derivative bounds:
- h is the sum of m=2 or 3 terms 1-cos X. Hence
  ||grad h||^2<=2 m k^2 h and ||Hess h||<=m k^2.
  For base -1/2 log h-log L the first and second scalar derivatives
  have magnitude <=1/(2h) and <=1/(2h^2) when L>=2.
  Thus gradient <=10 and Hessian <=(3/2)m k^2/(1/3).
- In triangle case d=abc, |a|,|b|,|c|<=2, grad d<=54,
  Hess d<=486. With t=1-h/(9/2), q=d/(27/8)-(h/(9/2))^3,
  gradient bounds for t,q are 3,25 and Hessian bounds 27/2,477/2,
  by product rule (q Hessian <=144+40.5+54).
- In square case q=-(a-b)^2/16 gives gradient <=9/4 and
  Hessian <=81/4. The t bounds are 9/4 and 81/8.
- In both cases |t|,|q|<=1. Bound all five partial derivatives
  P_t,P_q,P_tt,P_tq,P_qq by the sum of absolute coefficients of the
  differentiated polynomial. The rational checker verifies that
  adding the resulting chain-rule estimates gives 20 and 400.

The cutoff has ||grad chi||<=15/2 and |Delta chi|<=525/2:
|chi_x'|<=30/16, |chi_xx''|<=15, use the squared-radius change
and r<=2/3. Hence ||Dpsi-I||<=a=(15/2)delta,
|Delta psi|<=delta*(525/2).
By the chain rule
  Delta(u o psi) >= (Delta u) o psi
      - 2*400*(2a+a^2)-20*delta*(525/2).
The last expression's loss is strictly less than
  4*(1-.97^2)*.538^2
as checked rationally. Since Delta u>=4 exp(2u) and exp(u)>=.538,
this proves Delta log mu_E>=4 mu_E^2 throughout C\E.
Outside the transition annuli there is no derivative loss.

Ahlfors-Schwarz now implies lambda_(C\E)>=.97*b,
where b=.538 or .545. Rescale E to unit covering radius;
the density multiplies by rho(E)>=1-delta. Thus EVERY such
independently perturbed lattice has normalized density at least
(1-delta)*.97*b > .520. This is a genuine class of nonperiodic
configurations, but the explicit displacement radius is tiny and
this family is far from covering all unit nets.

## 3. General local gluing and cusp criterion

The maximum of finitely many curvature <=-4 metrics is a metric
with local supporting smooth comparison metrics; no smoothness at
the seam is necessary. More generally, if mu is continuous and
each point has a positive C^2 local lower support equal there and
satisfying Delta log support>=4 support^2, pull back by a universal
cover to D and compare with the curvature -4 density on each smaller
disk. If the ratio had an interior maximum >1, the supporting
metric has a local maximum ratio at that point, contradicting the
Laplacian inequality. Let disk radius increase to 1.
This proves the supporting-metric version of Ahlfors-Schwarz,
in particular safe maximum gluing. A pasted average or a minimum
does not satisfy the same argument.

For an arbitrary hyperbolic plane domain Omega with lambda>=C>0
and any p outside Omega, put R=1/(2C) and
  phi_p(z)=1/[2 |z-p| (1+log(R/|z-p|))], 0<|z-p|<=R.
This is the exact punctured-disk curvature -4 metric of radius eR,
restricted to r<=R, and phi_p=C at r=R. Paste max(lambda,phi_p)
inside B(p,R), lambda outside. It is continuous and each point has a
local smooth supporting metric: at the boundary lambda supports.
The support lemma proves phi_p<=lambda without any cusp asymptotic
assumption on Omega. The use of lambda in this proof is a comparison
argument, not a numerically constructed independent global metric.

In particular for a unit-net complement, using classical C=1/2
gives lambda>=.520 whenever dist(z,E)<=.735. Using conditional
R16 merged C=.51537 gives the stronger threshold .8435.
Both are verified with outward log bounds. This applies to arbitrary
closed omitted sets, including nondiscrete ones, on every component.
It does not improve the uniform lower bound at large holes.

## 4. Delaunay localization of the remaining obstruction

For a locally finite unit net and a Delaunay triangle with circumcenter
o and radius r<=1, write w=sum alpha_i p_i, alpha_i>=0, sum alpha_i=1.
Expanding squared norms gives
  sum alpha_i |w-p_i|^2 = r^2-|w-o|^2.
Consequently min_i |w-p_i| <= sqrt(r^2-|w-o|^2).
If r<=d_star, the entire triangle passes the local cusp test.
Otherwise only points within the disk
  |w-o|^2 < r^2-d_star^2
can remain uncertified. This is a sufficient criterion, not a
necessary condition for low density. With d_star=.8435 (conditional)
the worst remaining radius is sqrt(1-.8435^2) < .538.
For finite window nets use triangles whose empty circumdisks have
center in the certified covering region; the radius bound need
not hold for boundary triangles. No arbitrary triangulation or
triple of points is assumed to be Delaunay.
The main unresolved PDE task is a metric comparison at these
large-hole centers, not on all points of all triangles.

## 5. R15 finite-window transfer

For either perturbed lattice E, let s=1+delta and take F finite,
containing all E points in B(w,T+5s) (and no extra points of E
are needed). Then F covers B(w,T+4s) at radius s. It agrees with E
inside B(w,T) if F is a subset of E; extra omitted points there
would only strengthen the lower estimate. The R15 localization
proof shows that the universal cover of C\F based at w maps
D_tau into B(w,T), where tau=tanh(7 log cosh(T/(14s))).
If F contains E inside that ball, its image also lies in C\E.
Schwarz-Pick yields lambda_(C\F)(w)>=tau lambda_(C\E)(w).
At T=16 the rational bound verifies even
(1-delta)*tau*.97*.538 > .520.
This is a finite-window certificate for both lattice perturbation
classes. It is not a solution of the general R12/R15 H optimization.

## 6. Global target

R14 target .5154 completed signed scalar replay with minimum
67549919876139501343557/131072000000000000000000 and 36 roots below
target. Its exact merge with R14 free-normal replay gives
67551313482972157735971/131072000000000000000000, about .5153756216657421.
47 roots improve over that R14 search; 12 below .5154,
185 below .5155, 308 below .516, 432 below .520.
The merge checker pins the actual four input JSON SHA256 hashes and
combines their already replayed bounds on identical root IDs.
This is conditional on the upstream analytic argument and on the
completed prior replays, not an end-to-end Lean theorem.
The new PDE estimates establish .520 on the above families and
near punctures of general unit nets; a uniform bound at arbitrary
large-hole centers remains unproved. No novelty or universal .520
claim is made. The next test is a common comparison certificate on
all admissible large-hole Delaunay neighborhoods, with exterior
controlled by R15, and targeted free-normal refinement on the 12
remaining global coefficient roots.
