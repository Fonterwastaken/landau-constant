# R15: certified hyperbolic comparison metrics and localization

Status: a fixed-geometry comparison certificate plus a general localization
lemma; no new universal Landau lower bound from PDE. The analytic arguments
below are written proofs for review, not Lean-checked proofs. The numerical
certificate is independently executable with Python standard library only.
The polynomial was proposed numerically and rounded; its validity depends
only on the exact checker, not on the optimizer.

## 1. Equilateral lattice metric

Normalize the triangular lattice Lambda to nearest-neighbor spacing sqrt(3)
and covering radius 1. Take reciprocal vectors u,v of magnitude k=4*pi/3
with angle 120 degrees, and X=u dot z, Y=v dot z. Put a=1-cos X,
b=1-cos Y, c=1-cos(X+Y), h=a+b+c, d=abc. Then h vanishes precisely
on Lambda, and 0<h<=9/2 away from Lambda: use
|1+exp(iX)+exp(-iY)|^2=9-2h. At triangle barycenters h=9/2, d=27/8.

The identities follow from differentiation and
cos(X+Y)=cos X cos Y-sin X sin Y:
  ab+bc+ca=h^2/4+d/2,
  Delta h/k^2=3-h,
  |grad h|^2/k^2=3h-3h^2/4+d/2,
  Delta d/k^2=h^2/4-7d/2,
  grad h dot grad d/k^2=d(9-2h),
  |grad d|^2/k^2=d(h^2/2-3d).
For example grad a dot grad b/k^2=(a+b-c-ab)/2 and its
cyclic variants give the remaining identities by the product rule.
The checker evaluates the identities on 441 rational unit-circle pairs
as auxiliary regression tests, not as the proof of the identities.

### Feasible parameter bounds

For fixed h the possible d are included in [0,min(h^3/27,U(h))],
and for h>4 they also satisfy d>=max(0,V(h)), where
  x_minus=3/2-sqrt((9/2-h)/2),
  x_plus =3/2+sqrt((9/2-h)/2),
  U=x_minus^2*(h-2*x_minus),
  V=x_plus^2*(h-2*x_plus).
Proof: consider the compact relaxation of triples 0<=a,b,c<=2 with
sum h and ab+bc+ca=h^2/4+abc/2. If a,b,c are distinct and in (0,2),
they are the three simple roots of
  t^3-h*t^2+(h^2/4+d/2)*t-d.
Perturbing d slightly in either direction keeps three real roots inside
(0,2), so such a triple cannot extremize d. At boundary a=0, d=0 and
h<=4; at a=2 the identity forces h=4. For a=b=x with c>0 the identity
implies c=4x-2x^2, hence h=6x-2x^2. The plus root exceeds 2 for h<4;
for h>=4 both are allowed and U-V=16*((9/2-h)/2)^(3/2)>=0.
The h=4 boundary cases have d in [0,2] by b+c=2, already within
the stated bounds. AM-GM adds d<=h^3/27.
This uses a superset of all actual phases, which is safe for interval
verification.

### PDE ansatz and curvature

Set H=9/2, D=27/8, t=1-h/H, q=d/D-(h/H)^3, L=29/10+log(H/h).
The rational polynomial is P=P0(t)+q P1(t)+q^2 P2(t); coefficients
in ascending power order, with common denominator 10^6:
  P0: 0,68070,9651,9468,-15336,11297
  P1: 7220,7602,2193,23828
  P2: 125,31

For M>0 define mu_M=k sqrt(M) exp(P)/(2 sqrt(h) L).
Write g=3-3h/4+d/(2h), B=L^2/2-L. The chain rule gives
  A := (h L^2/k^2) Delta log(mu_M)
     = B*(h/4+d/(2h))+g+h L^2 Delta P/k^2.
Thus A-M exp(2P)>=0 is exactly the curvature <=-4 inequality.
The checker proves simultaneously
  A >= (5/2) exp(2P),
  A <= (131/50) exp(2P),
  (4*3.14159/3)^2 * (5/2)*exp(2P)/4 >= (269/500)^2*h L^2.
It uses outward fixed-point integer intervals at scale 10^18, rational
Machin bounds for pi, range-reduced logarithm via the atanh series,
and exponential Taylor bounds. Bisection covers the entire relaxed
(h,d) set for 1/1000<=h<=9/2; no phase grid is assumed exhaustive.
For 0<h<=1/1000 the checker treats the cusp analytically: L>2,
h L^2 is increasing, d<=h^3/27, B>=0, B<=L^2/2, and all
derivatives of P are bounded without division by h. The missing
term B*(h/4+d/(2h)) is bounded between zero and
(h L^2)/2*(1/4+epsilon/54). The interval proof includes both bounds.
Every accepted box has nonnegative lower endpoint in all three tests.

### Comparison

Ahlfors-Schwarz applied to mu_(5/2) gives mu_(5/2)<=lambda, the
curvature -4 Poincare density of C\Lambda, hence lambda>=269/500
everywhere. For the upper metric, near a puncture p,
h=(3/4)k^2 |z-p|^2+O(|z-p|^4), and mu_M behaves as
sqrt(M)*exp(P0(1))/(2 sqrt(3) r log(1/r)).
The checker proves (131/50)*exp(2 P0(1))>3.
By domain monotonicity lambda is bounded above locally by the exact
punctured-disk density 1/(2r log(R/r)), for any fixed R smaller
than the lattice spacing. Therefore lambda<mu_(131/50) near the
puncture. Both metrics are periodic. If log(lambda/mu_(131/50))
had a positive maximum on the compact punctured torus away from
this neighborhood, its Laplacian there would be at least
4(lambda^2-mu_(131/50)^2)>0, contradicting the maximum test.
This gives mu_(131/50)>=lambda globally.
At the barycenter P=0 and h=9/2, so the exact upper metric value is
less than 69/125. The known Rademacher density 0.543258965... is
inside this interval, but is not used to certify it.

Local exact run: 63388 interval evaluations, depth 19, minimum lower
endpoint across the three normalized tests 649658836840/10^18,
cusp minimum 37464510062301761/10^18. No unresolved box.
The two-sided barycenter bracket is [0.538,0.552]; the lower
bound holds everywhere on this lattice complement. These are
NOT universal Landau bounds or evidence of global optimality.
The residual values have different normalizations; the minimum
is a sign-check diagnostic, not a physical PDE error norm.

## 2. General finite-window localization bootstrap

Keep the notation and hypotheses of R12_LOCALIZATION.md:
s=1+epsilon, F finite, dist(w,F)<=s on |w|<=T+4s, and
H(T,epsilon)=inf lambda_(C\F)(0) over the R12 family.
R12's twice-punctured estimate gives lambda_(C\F)(w)>=1/(14s)
for |w|<=T outside F. Let Omega=B(0,T+4s)\F. Its inradius is
<=s and the classical L>=1/2 implies lambda_Omega(w)>=1/(2s).
For any w with |w|<T outside F, take a disk universal cover pi
of C\F with pi(0)=w. With D=T-|w|, radial source segments of
hyperbolic length <D/(14s) cannot exit B(w,D), using the coarse
metric lower bound. Therefore pi(t z) maps the disk into Omega
for t=tanh(D/(14s)). Schwarz-Pick gives
  lambda_(C\F)(w)>=t lambda_Omega(w)
    >= tanh((T-|w|)/(14s))/(2s).
Integrate this improved metric lower bound along any path from 0
to |w|=T (if the path avoids F). The path length is at least
  integral_0^T tanh((T-r)/(14s))/(2s) dr
    = 7 log cosh(T/(14s)).
The inequality follows from |d|w||<=|dw| and the primitive of the
positive radial weight; backtracking cannot decrease it.
Consequently a normalized cover based at 0 maps the disk of radius
  tau=tanh(7 log cosh(T/(14s)))
inside B(0,T), by the same first-exit argument. We may take the
maximum of this tau and the original R12 factor tanh(T/(14s)).
A second Schwarz-Pick comparison and the definition of Landau's
constant yield
  H(T,epsilon) <= L <= s*H(T,epsilon)/tau.
Here H<=L is the unchanged R12 finite-selection argument.
This does not compute H. It improves only the certified window
loss, now asymptotic to O(exp(-T/s)) instead of O(exp(-T/(7s)))
for fixed s. The exact numerical test uses
tau=(cosh(x)^14-1)/(cosh(x)^14+1), x=T/(14s), and a finite
positive rational cosh series. No new external numerical lower
bound or assumption of periodicity is used.

## 3. Limits and next research test

The metric construction relies on the isotropic quadratic behavior of
h at a triangular-lattice puncture. Arbitrary perturbed lattices or
nonperiodic point sets do not automatically satisfy it. A simple affine
deformation of the ansatz may destroy its cusp curvature bound.
To move toward universal .520, construct isotropic local cusp models
for finite point sets, fit a regular correction on the complement of
puncture disks, and rigorously enclose the residual and patch boundaries.
Use the improved localization to control the exterior, and search for
a uniform inequality across all admissible configurations. A finite
set of tested configurations is not a global cover.
No analytic theorem of this round has been formalized in Lean, and
no novelty claim is made for the localization argument without a
separate literature audit.

References:
- Ahlfors, An extension of Schwarz's lemma, Trans. AMS 43 (1938), 359–364.
- Baernstein et al., Sharp estimates for hyperbolic metrics and covering
  theorems of Landau type (2005).
- Bracci, Kraus, Roth, The strong form of the Ahlfors–Schwarz lemma at
  the boundary and a rigidity result for Liouville's equation (2026),
  https://doi.org/10.1007/s11856-026-2918-3.
- R12_LOCALIZATION.md for the Hempel–Jenkins coarse bound.
