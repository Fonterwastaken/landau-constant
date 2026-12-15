# R17.3–R17.5 — forced points, joint radial/angular optimization

Status: conditional local comparison certificates on continuous angle
boxes. No universal .520 theorem and no new global lower bound. This
uses R16's conditional baseline C=.51537, R16 cusp gluing, and R17
linear Dirichlet comparison. R17.1–2 passed Actions 49671330311.
All new analytical arguments here are written proofs, not Lean proofs.

## 1. What a closed unit net forces

Translate the evaluation point to 0. Let E be a closed set with
dist(w,E)<=1 for all w, and d=dist(0,E). Suppose a finite selected
subset of E has radii <=1 and largest consecutive angular gap <=pi.
For the difficult cases assume d>=d0>r, where r is the trial disk
radius in R17. This allows the closed disk of radius r in the
component containing 0. For d<=.8435 R16 already gives .520
conditionally, so d0=.8435 covers the remaining radial regime
when the angular hypotheses hold.

If d=1, the existence of a selected surrounding set is automatic.
For every unit vector e and t>0 take p_t in E with |p_t-te|<=1.
Then |p_t|>=1 and |p_t|<=1+t. Expanding gives Re(p_t conj(e))>=t/2.
Along a subsequence t->0 the limit is a unit contact in E with
nonnegative projection on e. If zero were outside the convex hull
of the compact contact set, strict separation would contradict
this condition for a suitable e. Caratheodory in the plane gives
at most three contacts whose convex hull contains zero, hence
successive gaps <=pi (two antipodal points are allowed). More
contacts can be retained when they improve the estimate. For d<1
we do not assume that the radius-1 contacts surround the origin.

Center a gap at angle zero, with endpoints at angles +/- gamma/2
where gamma is its full angle. For any probe 0<t<1 on its bisector,
coverage implies a witness p in E intersect Bbar(t,1). Write
p=rho exp(i phi), phi in [-pi,pi]. Then
 rho^2-2 t rho cos(phi)+t^2 <= 1,
 d0 <= rho <= U_t(phi) := t cos(phi)+sqrt(1-t^2+t^2 cos(phi)^2).
The lower root of the quadratic is negative. U_t is nonincreasing
on [0,pi], by differentiating with respect to cos(phi) (t<1).
Equivalently
 cos(phi) >= (d0^2+t^2-1)/(2d0 t),
because the analogous right hand side is increasing in rho.
If d0>t and d0^2+t^2-2d0*t*cos(gamma/2)>1 then none of the
selected points outside the gap can be this witness. We do not
assume this inequality universally; a witness may already be a
selected endpoint or may lie outside the gap. It is still valid
to use it in the boundary maximum.

For example, at d=1 and gamma=180 degrees, a probe t=.5 requires
an omitted point with 1<=rho<=1.5 and cos(phi)>=.25. It cannot
be either of the two antipodal endpoints. Merely adding points
at norm 1 without accounting for these coupled constraints is
not a valid worst-case optimization.

## 2. Eliminate the radial variable exactly

Define the clipped R16 cusp log minorant
 f(s)=min(V, log(R/s)-log(1+log(R/s))) for 0<s<R=1/(2C),
 f(s)=0 for s>=R, and f(0)=V.
It is continuous and nonincreasing in s. For theta on the
boundary of B(0,r), the squared distance to p is
 rho^2+r^2-2 rho r cos(theta-phi).
For rho>=d0>r this is increasing in rho. Hence the least guaranteed
witness minorant for a specified phi is obtained by replacing
rho by U_t(phi). This optimizes all possible witness radii,
not just a sampled circle.

The selected gap endpoint surrogate is
 b_gamma(theta)=f(sqrt(1+r^2-2r cos(gamma/2-|theta|))),
 |theta|<=gamma/2.
Using radius 1 is conservative for selected points at radii <=1,
by the same monotonicity. Its contribution to the boundary mean
is J(gamma/(2*pi)) from R17.

The true boundary log minorant on this gap is at least the maximum
of b_gamma and every selected forced-witness minorant. Thus one
witness adds the integral of max(0,w_t-b_gamma), and two witnesses
add the integral of max(0,w_t-b_gamma,w_u-b_gamma).
The minimum over both witness angles is valid even if the two
physical witnesses coincide. We do not add their individual
integrals (which could double-count overlap).

## 3. Exact continuous angle cover

Use T=2880 ticks per turn (1/8 degree), gap bins of 4 ticks
(1/2 degree), covering all full gaps 150..180 degrees by 60
closed bins. For a gap in [g,g+4] ticks, integrate the increment
only on the common subarc [-g/2,g/2]. The endpoint surrogate
there is at most b_g; the base contribution on the full actual
gap is at least J(g/T). The discarded parts have nonnegative
increment. Bound the increment panelwise by a lower bound of
the witness minorant minus an upper bound of b_g.

One witness angle is covered by cells of 2 ticks on [0,pi]
using reflection of the symmetric gap. Keep every cell whose
upper U_t at its left endpoint is >=d0. For each boundary panel
of 1 tick use the maximum absolute difference between angle
endpoints, clipped at pi for a conservative cosine minimum.
The complete radial bound is monotone, so no interior radius
or angle can escape the interval enclosure.

For two probes on the same bisector reflect BOTH witnesses
to make the first nonnegative. The second can have either sign.
We compute the finite minimum of the sums of componentwise
maxima of their lower increment arrays. A branch is pruned only
if the sum of one increment array is already at least the best
finite-table minimum so far. This is safe because all increments
are nonnegative. The finite-table minimum is not a metric upper
bound. Every continuous angle pair is included by the cell
enclosures; the method is not sampling-based acceptance.

Cosine bounds are R17 exact interval Taylor/Machin enclosures.
Distances squared are rounded outward to lookup indices at scale
8192, with cusp values rounded outward at scale 10^9. The
lookup tail is identically zero beyond R^2. The vectorized
signed int64 arithmetic has explicit product/sum range checks.
Scalar integer regression tests compare selected rows and every
panel against the vectorized arithmetic. The R17 Bessel formula
and rational log/exp enclosures turn the lower mean into a
certified center density. Numerical floats enter only display.
A saved witness specifies the chosen one-probe radius and the
chosen two-probe radii for each gap bin; replay does not repeat
parameter search, but does repeat every angle-cell minimization
and the exact aggregation. It is not a separate implementation
of the transcendental interval routines.

## 4. Gap aggregation, and what is covered

For one gap gamma in [g,g+4] ticks with all other gaps <=H
degrees, the remaining angular total is in [180,210] degrees.
For the advertised H>=125 it lies between H and 2H.
By R17 concavity, their combined contribution is at least
 J(H/360)+J((360-(g+4)/8-H)/360).
The large gap's base plus its certified increment is added.
This is valid for any finite number of selected directions.
No area distribution or angular symmetry of E is assumed.

For two gaps in [150,180], the remaining total is <=60 degrees.
By concavity and J(0)=0, its contribution is at least J of
that total; replace the total by its lower bound from the two
upper gap endpoints. Add the separate forced increments in
the two disjoint gap arcs. They need not arise from disjoint
sets of physical witnesses. The 60 unordered pairs with
repetition give 1830 continuous pair boxes. Keep every failed
box marked open; neither the number of boxes nor their closed
fraction estimates probability or area of actual unit nets.

Local exact numerical pilot results (round DOWN for display):
 d0      one-probe H, bound       two-probe H, bound
 .8435   125, .52054856           128, .52007636
 .95     130, .52080789           138, .52011510
 .99     135, .52076680           143, .52017835
 1       140, .52002809           143, .52017835
One-large-gap claims cover all 60 bins in each row.
Two simultaneously large gaps remain mostly open; the exact
pilot closed 9,16,38,60 of 1830 unordered pair boxes respectively.
These are conditional local results, not bounds on L.
The antipodal (180,180) case does not improve C with these
trial parameters. This does not establish that the comparison
is optimal or that the actual density is near C.

In particular, at radius-one maximal empty disks we have
a finite surrounding contact subset, but cannot ensure its
secondary gap <=143 degrees. For d<1 even the surrounding
property of the radius-one selected directions is not automatic.
These are independent missing universal cases. Multi-point
coverage constraints off the bisector, the true nonlinear PDE
or sharper boundary data may improve the test. Do not equate
a partially closed gap grid with a complete proof of .520.

The global conditional lower bound remains the R16 composite
67551313482972157735971/131072000000000000000000
(0.5153756216657421). We have not modified that certificate.
