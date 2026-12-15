# R12 — extremal structure and a finite periodic reduction

Status: mathematical derivations for review, not a proof of Rademacher's conjecture
and not an end-to-end Lean formalization. R10 gave the conditional bound
135082879847074993075447/262144000000000000000000. R11's polygon certificates are local.

References: H. Rademacher, On the Bloch-Landau constant (1943);
A. Baernstein II, A. Eremenko, A. Fryntov, A. Solynin, Sharp estimates for
hyperbolic metrics and covering theorems of Landau type (2005);
For A. Eremenko's rectangular lattice problem see his paper
https://www.math.purdue.edu/~eremenko/dvi/lame1.pdf ;
M. Faulhuber, https://doi.org/10.1007/s11139-019-00224-2.
The metric formulation and discrete-set reduction are classical. We do not
claim priority for the additional periodic approximation below.

## 1. Exact metric extremal problem and existence

Use the curvature -4 Poincare density, lambda_D(z)=1/(1-|z|^2).
For a plane domain Omega of finite inradius rho, a universal cover pi:D->Omega,
pi(0)=w, has |pi'(0)|=1/lambda_Omega(w).
Schwarz-Pick implies |f'(0)| <= 1/lambda_Omega(f(0)) for every holomorphic
f:D->Omega. Thus
  L = inf_{Omega,w in Omega} rho(Omega) lambda_Omega(w).
Equivalently normalize rho=1 and minimize the density. A punctured triangular
lattice with covering radius 1 gives the conjectured sharp value
Gamma(1/3)Gamma(5/6)/Gamma(1/6).

An extremal map exists. Choose f_n(0)=0, f_n'(0)=1, rho(f_n(D))->L.
Precomposition by disk automorphisms and the definition of L imply
  (1-|z|^2)|f_n'(z)| <= rho(f_n(D))/L.
This is locally uniformly bounded. Integrate and apply Montel; a subsequence
converges locally uniformly to f, with f(0)=0, f'(0)=1. Inradius is lower
semicontinuous under locally uniform convergence to a nonconstant map:
if a closed disk lies in f(D), each target point has a preimage surrounded
by a small circle whose boundary avoids that target. Rouche gives a
neighborhood of target points lying in f_n(D) for all sufficiently large n;
compactness gives a finite subcover. Apply this to disks strictly smaller
than the inradius. Hence rho(f(D))<=L, with equality by definition.
The derivative inequality now holds with right side 1.

Let Omega=f(D). Lift f through its normalized universal covering pi with
pi(0)=0, so f=pi o h, h(0)=0. Schwarz gives |h'(0)|<=1, hence |pi'(0)|>=1.
If strict, pi/pi'(0) contradicts extremality of L. Equality forces h to be
a rotation. Therefore every normalized extremal map is an unramified
universal cover, and its derivative is nonvanishing. In the curvature -4
metric lambda_Omega(0)=1 and lambda_Omega(w)>=1 everywhere (from the
derivative inequality or by moving the basepoint of the cover).

Let h=log f' with h(0)=0. The derivative inequality yields h'(0)=0 and
Re h(z)<=-log(1-|z|^2). Write h(z)=c2 z^2+... . Then |c2|<=1 by
taking z->0 along the argument maximizing Re c2 z^2. The Hessian of
log lambda_Omega at 0 has eigenvalues 2-2|c2| and 2+2|c2|.
Indeed log lambda_Omega(f(z))=-log(1-|z|^2)-Re h(z), and f'(0)=1,
f''(0)=0. Thus the triangular candidate (c2=0) is isotropic to second order,
but minimality does not force isotropy.

For a discrete unit-covering-radius omitted set E with an extremal density
at 0, every point p is indispensable: if E\{p} still has covering radius
<=1, its complement is a strictly larger connected hyperbolic domain.
Strict Schwarz-Pick domain monotonicity would lower the density at 0 and
contradict L. This necessary condition alone does not force a lattice.

## 2. Finite periodic rational approximation theorem

For a fixed rational 0<r<1 there exist explicit rational mesh delta>0
and even integral period P such that a FINITE family of punctured square
tori gives a two-sided bracket for L.

Define s=(1+r)/2, choose m>=0 integer with 1-s^2>=2^(-m), and set
  d=2^(-ceil(2*r*m/(s-r))),
  B=2/((s-r)*(1-s^2)),
  eta=min((s-r)/2,d/B),
  delta=2^(-k)<=min(1/4,d*eta/4).
Take M=ceil(log2((1+r)/(1-r))) and P=2(M+4).
Write N=P/delta, an integer.

A motif is a subset A of the N by N grid on the square torus of period P,
excluding the origin. Require every grid node to be within torus Euclidean
distance 1+delta of some member of A. The requirement is an exact integer
squared-distance test. Periodize A to E_A in C.
Set H= min_A lambda_{C\E_A}(0), curvature -4 normalization.

Then
  r H <= L <= (1+2 delta) H.

Proof:
* Every admitted motif has covering radius <=1+2 delta, because each
  plane point is within delta of a grid node, and the node is within
  1+delta of a puncture. Apply the metric formulation to a minimizing
  motif to obtain the upper inequality.
* Let f be the extremal map of section 1, g=f/L, E=C\g(D). E is closed,
  has covering radius 1 and every point has a nearest E-point.
  By L>=1/2 and the derivative bound on f,
  |g(z)|<=2 atanh(r)<=M for |z|<=r.
* On |z|<=s, b=-log(1-s^2) and b-Re h>=0. Harnack gives
  Re h(z)>=-2r b/(s-r) for |z|<=r; since b<=m log 2,
  |f'(z)|>=d. Cauchy's derivative estimate for f' on |w|<=r+eta
  yields |f''(w)|<=B. For |z|<=r and |u|=eta,
  |f(z+u)-f(z)-f'(z)u|<=B eta^2/2<=d eta/2.
  Rouche shows B(f(z),d eta/2) subset f(D).
  Scaling by 1/L>=1 (Rademacher upper bound <1) proves
  dist(g(z),E)>=d eta/2 for all |z|<=r.
* For every grid node q in the half-open fundamental square
  [-P/2,P/2)^2, choose p in E with |q-p|<=1.
  Round each coordinate of p to the nearest delta-grid coordinate,
  giving p' with |p-p'|<=delta. Include its residue mod P in A.
  All grid nodes meet the required 1+delta test.
  The original p' avoids g(closed D_r) because delta<=d eta/4.
  Each nonzero translate p'+P*(j+ik) has at least one coordinate of
  modulus >=P/2-1-delta > M: this follows from p' lying in the
  fundamental square expanded by 1+delta in each direction.
  Thus all E_A avoid g(closed D_r), including zero.
* The map z->g(r z) is holomorphic into C\E_A and has derivative r/L at 0.
  Schwarz-Pick gives lambda_{C\E_A}(0)<=L/r, so H<=L/r.
  This establishes the lower inequality and also proves nonemptiness
  of the motif family.

Corollary: L is the infimum of rho(C\E) lambda_{C\E}(0) over periodic
rational puncture sets, even with square periods and a finite motif.
Let r->1 and choose meshes as above; the finite-family bounds squeeze
L with relative ratio <=(1+2 delta)/r. No assumption of periodicity or
lattice structure of the unknown extremal domain is required.

Limitation: this is a finite reduction, NOT a practical exhaustive
algorithm. Meshes become exponentially small and motif counts enormous.
Hyperbolic densities themselves still require certified computation.
One should seek local comparison or relaxation results, not enumerate
all motifs. In particular periodic motifs are not assumed to be lattices.

## 3. Exact equation for the Rademacher candidate

This section concerns only the candidate, not an arbitrary extremal.
Let Lambda be its triangular lattice in target coordinates (scale fixed
by f'(0)=1) and p+Lambda the omitted points after translating f(0)=0
to the center of an equilateral complementary triangle.

A local inverse uniformizer tau into a half-plane has a single-valued
Schwarzian S(tau) on C\(p+Lambda), since the transition maps are Mobius.
It is Lambda-periodic. At a cusp, the standard puncture uniformization
tau=(constant)*log(q(w))+constant, with q a local conformal coordinate
vanishing at the puncture, gives principal double pole 1/(2(w-p)^2).
Half-turn symmetry at the puncture eliminates the simple pole.
Consequently S(tau)-wp_Lambda(w-p)/2 is entire elliptic, hence constant.
Rotation by pi/3 about a puncture transforms the Schwarzian as a quadratic
differential; the constant must vanish. By Schwarzian chain rule,

  S(f)(z) = - (1/2) wp_Lambda(f(z)-p) * f'(z)^2.

Threefold symmetry about the basepoint and uniqueness of the normalized
covering give f(omega z)=omega f(z), omega^3=1. Thus only coefficients of
degree 1 mod 3 are nonzero. The same rotation implies wp_Lambda(-p)=0;
equianharmonicity gives g2=0. Put k=wp'_Lambda(-p), W(t)=wp_Lambda(t-p).
Then W(0)=0, W'(0)=k, W''=6W^2, k^2=-g3.
The exact formal system is

  f''' f' - (3/2)(f'')^2 + (1/2) W(f)(f')^4 = 0,
  W''=6W^2,
  f(0)=0, f'(0)=1, f''(0)=0.

It determines every Taylor coefficient recursively from k. For example
f=z+A z^4+B z^7+..., A=-k/48, B=-(8/35)A^2.
The recurrence script uses a formal parameter choice k=-48 (A=1) and
checks the homogeneity for another rational k; this is not a numerical
evaluation of the actual lattice scale. The phase and magnitude of k
for the physical candidate are determined by its actual lattice.

## 4. Missing extremal theorem

The target remains: for every closed unit-net E and every w outside E,
on the component Omega of C\E containing w,
  lambda_Omega(w) >= Gamma(1/3)Gamma(5/6)/Gamma(1/6).
This is equivalent to Rademacher's conjecture. The periodic reduction
shows that it suffices to prove a uniform sharp inequality for all
finite periodic motifs (or a convergent sequence of relaxed inequalities).
A rigidity theorem would additionally classify equality; neither statement
follows from the coefficient recurrence, Hessian condition, or net
minimality. Do not identify candidate symmetry with a global optimality proof.

Potential directions: certified local density bounds for Delaunay
configurations with nonlocal boundary data; variation of puncture positions
under active covering constraints; and use of the exact candidate ODE
as a benchmark for dual certificates. Ordinary Euclidean covering density
alone does not control Poincare density. An extremal metric comparison
is still required.
