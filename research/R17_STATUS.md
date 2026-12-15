# R17.1–R17.2: local Dirichlet comparison and exact angular optimization

Scope: arbitrary closed unit nets with an angular coverage condition near
the evaluation point. No periodicity, discreteness or perturbation
hypothesis is needed. No new universal lower bound is claimed.
Written analytic proof, not an end-to-end Lean proof. We do not claim
priority for the underlying comparison techniques.

## 1. General local PDE comparison

Let Omega be a hyperbolic plane domain with curvature -4 density lambda,
and suppose lambda>=C>0 on Omega. Suppose closed B(0,r) is contained in
Omega (translate the evaluation point to zero). Set u=log(lambda/C),
A=4C^2; then u>=0 and Delta u=A exp(2u).
Choose a continuous boundary function 0<=b(theta)<=min(V,u(r exp(i theta)),
V>0. Choose K>=A*(exp(2V)-1)/V. Let v be the solution of
  Delta v-Kv=A on B(0,r), v=b on its boundary.
Existence and uniqueness for the constant-coefficient Dirichlet problem
on a disk with continuous boundary data are standard (or use Fourier
series and modified Bessel functions). v is C^2 inside and continuous
on the closed disk. At an interior maximum v>V>0 the equation would
give Delta v>0, a contradiction; hence v<=V. If v-u had a positive
maximum, then v>u>=0 there. Convexity yields
  Delta(v-u)=A+Kv-A exp(2u)
           >= A(exp(2v)-exp(2u))>0,
contradicting the maximum test. Thus v<=u; no sign constraint on v
away from the maximum is necessary.

The circular mean of v+A/K solves the homogeneous radial equation
  y''+y'/rho=Ky,
regular at rho=0 and equal to mean(b)+A/K at rho=r.
The regular solution is y(rho)=y(0) I0(sqrt(K)*rho).
Consequently
  lambda(0)>=C exp(max(0,(mean(b)+A/K)/I0(sqrt(K)*r)-A/K)).
This formula only requires a lower bound for mean(b). The proof
is not an assertion that the linear trial is optimal.

## 2. Boundary data and angular optimization

Use the R16 cusp bound (proved by maximum gluing):
for p outside Omega, d=|z-p|<=R=1/(2C),
  log(lambda(z)/C)>=log(R/d)-log(1+log(R/d)).
For d>=R use zero instead. Call this continuous nonincreasing
function of d f_C(d). Suppose dist(0,C\Omega)>r and choose finitely
many omitted points p_i with r<|p_i|<=D. Define
  B(t)=min(V,f_C(sqrt(D^2+r^2-2Dr cos(pi*t)))) for 0<=t<=1/2.
If all consecutive angular gaps between p_i, including the wrap gap,
are <=pi, and g_i denotes gap/(2pi), then
  b(theta)=B(angular distance to nearest selected direction / pi)
is an admissible boundary minorant. Indeed for any p_i the squared
distance on the circle r is increasing in |p_i|>=r, so replacing its
radius by D is conservative. The nearest angle is <=pi/2.
A gap of size 2pi*g contributes exactly
  J(g)=integral_0^g B(t) dt
to mean(b), counting both halves of the gap and dividing by 2pi.
Thus mean(b)=sum_i J(g_i). B is nonincreasing, so J is concave,
J(0)=0.

For any cap 0<G<=1/2 with g_i<=G, sum_i g_i=1, put m=floor(1/G)
and h=1-mG. Then
  mean(b)>=m J(G)+J(h).
Proof: if 0<a<=b<G are two positive nonextreme gaps, transfer
eta=min(a,G-b) from a to b. The loss of J on [a-eta,a] is at
least the gain on [b,b+eta] by monotonicity of B. Hence this
operation never increases the sum. Each transfer moves at least
one entry to an endpoint, so it terminates with m caps, at most
one remainder, and zeros. This identifies the worst *relaxed*
angular distribution for the comparison, not for the actual
hyperbolic density.

The exact checker uses r=7/10, V=2/5, rational Machin enclosures
for pi, alternating cosine Taylor series, R15 integer log and exp
enclosures, monotone right and left Riemann sums with 1200 panels
per nonzero gap, and I0 positive series through j=15 with an
explicit geometric tail. A rational upper bound for K is used
consistently in the comparison. All acceptance tests are exact.

Results from the local run (15613 boundary evaluations):
 C        D      max gap   density >= (rounded DOWN)
 .5       1      115 deg   .52098367
 .5       1       90 deg   .53394575
 .51537   1      120 deg   .52341366
 .51537   1      140 deg   .52234927
 .51537   1      150 deg   .52039481
 .51537   1.005  145 deg   .52030483
 .51537   1.01   130 deg   .52065736

The C=.51537 cases depend on R16 merged result
67551313482972157735971/131072000000000000000000; CI run
49665098741 passed. The .5 cases use the classical bound.
For unit nets, the C=.5 cusp estimate already covers dist(0,E)<=.735,
and the conditional C=.51537 cusp estimate covers dist<=.8435.
In both regimes the remaining evaluation points have distance >r=.7.
Thus the above angular conditions at a point of any unit-net
complement suffice without explicitly assuming an empty disk of radius
.7: if the disk is unavailable the earlier cusp criterion applies.
Do not infer that the angular condition holds everywhere.

## 3. Delaunay interpretation and robustness

For an acute Delaunay triangle at its circumcenter the three successive
angular gaps are twice the corresponding opposite triangle angles.
If its circumradius is <=1 and largest interior angle <=75 degrees,
the conditional .520 certificate applies at the circumcenter.
With three equiangular directions and radii <=1 the stronger
conditional .52341366 bound follows. For points away from the
circumcenter, the same general angular test applies to the actual
directions/radii; it need not hold on the entire triangle.
The D>1 cases explicitly tolerate noncontact omitted points.
For >=4 directions with gaps <=115 degrees and radii <=1, the
unconditional .520 certificate holds. Number of points alone is
not enough; angular distribution matters.

## 4. Limitation and the next optimization

For the relaxed antipodal distribution (180,180 degrees) and D=1,
the same trial r=.7,V=.4 has mean(b) in [.110713,.111045] and
v(0)<0 (verified). It only recovers C. This is a failure of this
specific comparison trial, not an upper bound on the actual
density or a proof that all choices of r,V must fail.
The all-angle universal problem remains: unit covering radius
does not by itself imply a 150-degree gap cap for points at
distance <=1. For example take three unit-circle points with
gaps 170,170,20 degrees and let t0=2*cos(85 degrees)>0.
Every point with norm<=t0 is within 1 of at least one of the
three points (use the nearest angle and expand squared distance).
Add all points with norm>=1+t0; these cover the remaining region
within distance 1, without adding points at norm<=1. This closed
unit net has a maximal empty disk at zero and gap 170 degrees.
This example only concerns the geometric condition; its actual
metric is not claimed to be small.

For R17.3 the missing information is the additional omitted
points forced by unit-net coverage of neighboring disks, especially
in the large angular gaps. Optimize their radii and angles jointly,
and use their actual boundary minorants before averaging. A simple
gap cap for the nearest contacts cannot be a universal proof.
The linear Dirichlet test can accept such nonuniform boundary
minorants directly without any new PDE solver.

References: Baernstein, Eremenko, Fryntov, Solynin, Sharp estimates
for hyperbolic metrics and covering theorems of Landau type (2005);
R16_STATUS.md for the cusp comparison. The reduction and checks
are documented for review, not claimed novel or formally verified.
