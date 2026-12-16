# R22 — direct weighted integral proof attempt at L=.518

This is an extension of Alex Gu's December 14 2026 weighted-metric proof,
pinned at c33f367d893fee0ca3fbead44d3595a2d0b4729c. We credit Gu for the
normalization, cusp comparison, two upper weighted integral inequalities,
convex pair separation and the probe geometry. We replace his nine
hand-selected polynomial regions by a direct, complete 3D interval cover.
No claim of a completed theorem until all boxes and replay close.

R21 Gu replay 49681084690 PASS: original .5162 and variants .516205,
.51621,.516215. With original M=1.033, D=.033 all other geometry and
upper integral constants unchanged, R=1.03243 passes all original Arb
checks, including the relation R+(R-1)(sec(.26)-1)/2<M. This is a
conditional parameter improvement of Gu, not independent of his proof.
R21 Uyar branch .5157014144275546; mixed-prefix pilot 49680117394
PASS but zero actual mixed bins, min unchanged, only one improvement
of about 3.3e-8 from moving centers. Do not scale that pilot.

## 1. Analytic premises and pair reduction

Use Gu Sections 1–3, curvature -1 and rho(0)=min rho=1. All omitted
points have radius >=1. At r=.92, K=r²/120 let V be maximum of
Q(d)=-log H(d)-K(H(d)^(-2)-1), H(d)=d(1-log d) for d<1,1 otherwise.
For all real phases and j=1,2, integral V*(1+cos(ju-alpha))<T_j,
T1=1.491,T2=2.254. This includes arbitrary nonperiodic domains.
Q>=0, decreasing, Q(sqrt(y)) convex on d>=.08, as in Gu.
Assume inradius < R=1.036. Choose nearest omitted point p radius a
and nearest omitted point q among directions separated by at least
.26. The same probe opposite p proves a<=b<=R+(R-a)/cos(.26).
Let m=(a+b)/2 and d be either signed half difference of their radii.
Using cos(.26)>=1-.26²/2, k=.0172 bounds (1-cos(.26))/(1+cos(.26)).
Rearrangement gives 1+|d|<=m<=R+k|d| and
|d|<D=.0367, m<M=1.0367 (checked exactly).
As in Gu's Jensen pair argument, take b0=1.043 with
(b0-r)²>(M-r)²+D². For half angular separation gamma>=.13 the
lower bound on the first weighted integral is the concave function
2 integral from -1.1 to min(gamma,1.1) of q_b0(u)*(1+cos(u-gamma)).
Use Gu's concavity argument by level sets. Both gamma=.13 and
gamma=pi/2-.45 have exact lower sums >T1 (checker pair_check).
Thus h=pi/2-gamma<.45. No new assumption of antipodality.

## 2. Exact radial elimination with a forced third point

Set directions of p,q to -h and pi+h. The moduli are m+d,m-d.
Use Gu's probe y=(.9d,.244-.56h). Since |y|<R, there is omitted v
within R, and reflecting across vertical axis if needed yields
theta in [-pi/2,pi/2], preserving the probe definition and weights.
As pi/2-h>.26, v has radius c>=m+d: either the right endpoint is
the nearest point or it is q and v is in the q-eligible directions.
The exact outer endpoint of the probe disk is
Z= y dot e_theta + sqrt(R²-|y|²+(y dot e_theta)²).
Hence c<=Z and m<=Z-d, together with previous upper m.
No quadratic approximation to the outer endpoint is needed.
Each configuration box uses interval upper Z, upper |d|,
lower |d| and bounds d_min,d_max. If Z<m_min+d_min or
min(m_max,Z-d_min)<m_min, it is infeasible.
Otherwise conservative upper radii are
p<=min(m_max+d_max,Z), q<=min(m_max-d_min,Z-2d_min), v<=Z.
Any upper radius below 1 means infeasible. Since distance from
r*e^(iu) to a point of radius >=1 is increasing in that radius,
these upper radii give lower profiles; correlation losses vanish
with subdivision. No assumption that the three witnesses are distinct.

## 3. Phase optimization and exact continuous coverage

For every nonnegative lower step function b<=V on the circle,
J0=integral b, Jj=integral b*exp(iju).
Then max_alpha integral b*(1+cos(ju-alpha))=J0+|Jj|<=Tj.
This monotonicity follows from nonnegative weights. We may choose
a different phase for every configuration cell, without explicitly
finding its argument. It is unsafe to subtract independent Fourier
lower bounds of V; the identity is applied to the single certified
step minorant b only.

Use 4096 angular ticks and a closed root box containing all
0<=h<=.45, -D<=d<=D, -pi/2<=theta<=pi/2.
At each boundary panel take lower cosine over the full difference
interval, including any interior minimum. Round squared distance
outward to index /65536, evaluate monotone clipped Q with exact
R15 intervals, round lower value to 1e-8. Take maximum of the
three profiles panelwise. Integrate the step function exactly up
to outward sin/cos enclosures: integrals of cos(ju) are endpoint
sine differences divided by j; sin integrals are negative cosine
differences divided by j. Compute lower norm of the resulting
rectangular Fourier enclosure using integer square root.
Fixed-point trig scale 1e9 for integrals, radius and distance cosine
scale 1e6. Integer product/sum ranges are guarded. Full coverage
splits share faces; every terminal is either infeasible by radial
constraints or certified by J0+|Jj|>Tj. Unresolved cells are retained.
Replay reads the saved tree, reconstructs all splits and every
terminal inequality, checks complete coverage and equality of reports.

The .518 pilot in floating point suggested a margin around 1 percent.
This is not proof; exact cover and saved-tree replay must complete.
The proof of Gu's universal upper inequalities, not his nine-region
geometric certificate, is the analytic dependency. A new complete
proof still requires independent review and no full Lean claim.

## Confirmed result
Actions 49681805951 completed full cover and replay: R=259/250, L=259/500=.518, 34057 nodes, 15539 certified and 1490 infeasible terminals, no open or pending boxes. Minimum relative margin 53549312521/225400000000000000. Conditional on Gu's weighted-integral and cusp lemmas. R23 replaces the pair reduction with a direct two-point filter and adaptive probe selection.
