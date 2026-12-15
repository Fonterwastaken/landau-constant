# R20 analytical audit: source-angle windows and turning prefixes

Scope: independent written derivation of the A8 source-window inequalities and
their bin conventions, plus Lean support for the integer bin shift and the
finite prefix theorem. It does NOT certify every upstream transcendental
routine or complete the full LowerBound theorem. The upstream pinned source
is verify_r2.py SHA256 85efdfb995aa74acb793cf9fece1ee810b6e8664bf1cf0daa140dbdb6b6b905f.

## Schwarz–Pick enclosure
Normalize f(0)=0, f'(0)=1, f''(0)=0, (1-|z|²)|f'(z)|<=1, with f' nonzero.
Let log f'=sum_{k>=2} c_k z^k. Radial integration gives |f(z)|<=atanh |z|.
For 0<r<s<1, put K=atanh(s)/s>1, gamma=1/K, D=K-gamma.
H(zeta)=f(s zeta)/(s zeta K) maps the disk to the disk: atanh(t)/t
is increasing, by its nonnegative power series. H(0)=gamma,
H'(0)=0. Thus chi=(H-gamma)/(1-gamma H)=zeta² psi by Schwarz
lemma twice. Expansion of f (integrating exp(log f')) gives
psi(0)=c2 s²/(3D) and psi'(0)=c3 s³/(4D).
If |c2|<=A, |c3|<=C, b=A s²/(3D)<1, the disk automorphism at
alpha=psi(0) applied to psi, divided by zeta, is a disk map with
value at zero bounded in norm by kappa=min(1,C s³/(4D(1-b²))).
Schwarz–Pick gives its value at |zeta|<=tau=r/s bounded by
eta=(kappa+tau)/(1+kappa tau). Applying the inverse automorphism,
|psi|<=(b+tau eta)/(1+b tau eta); hence |chi|<=delta=tau² times
that fraction. The disk bounds are monotone in all nonnegative
arguments <1. If delta<1, f(z)/z=(1+K chi)/(1+gamma chi).
The latter lies in the disk centered at
m=(1-delta²)/(1-gamma² delta²), radius
q=delta D/(1-gamma² delta²). This follows by expanding
|F-1|²<=delta² |K-gamma F|², using K gamma=1.
When q/m<1 the disk avoids zero and its largest absolute argument
is arcsin(q/m)=arcsin(delta D/(1-delta²)). The upstream beta_tick
calculates interval enclosures for these quantities, discards any
scale not certified to satisfy b,delta,q/m<1, and finds an integer
angle whose outward lower sine dominates the upper ratio.
If no scale passes it returns a half turn. No monotonicity of the
choice of optimal scale is needed.

## Directional Taylor refinement
Write f'=sum d_k z^k, d0=1,d1=0,d2=c2,d3=c3. Parseval and the
Bloch derivative bound give sum_{k>=0}|d_k|² s^(2k)<=(1-s²)^(-2).
Cauchy–Schwarz bounds the tail of f(z)/z beyond k=3 by the square
root of (((1-s²)^(-2)-1) sum_{k>=4}(r/s)^(2k)/(k+1)^2).
Subtracting only d0 is conservative. Terms k=4..10 are exact
interval sums and k>=11 has denominator >=144, giving the
geometric upper (r/s)^22/(144(1-(r/s)^2)). Add |c3|r³/4.
In the source-sector rectangle, alpha bounds a|z|²/3 using the
nonnegative c2=a. For a test angle t let L=Im((1+a z²/3)e^(-it)).
The true rotated imaginary part lies in [L-err,L+err].
If the previous unconditional angular enclosure and t both lie
in [-beta,beta] with beta<pi/2, their difference lies in (-pi,pi).
Consequently L>=err implies arg(f(z)/z)>=t, and L<=-err implies
arg(f(z)/z)<=t (including equality). In code boundary(mid) encloses
L on the whole coarse source sector and radial band. The two
binary searches only retain endpoints when the corresponding
signed inequality is certified; even if predicates were not
monotone due to interval overestimation, any accepted endpoint
is safe. Failure to refine retains the unconditional endpoints.

## Half-open integer bins and wrap
Use half-open source and image bins [i,i+1), [j,j+1) in units
of the angular step; interval trigonometry uses their closures.
If the angular difference belongs to [l,h] for integer l,h,
then l<=j-i<=h. Proof: x>=i and x+y<j+1 imply i+l<j+1,
so i+l<=j by integrality; similarly j<=x+y<i+h+1 implies
j<=i+h. This handles exact boundary ties without discarding a bin.
When angles cross the cut, one lifts the source index by a full
turn before applying the same statement. With shift at most half
a turn, the three shifts -n,0,n suffice. The windows loop over
coarse source sectors includes all j consistent with the shifted
source-index range and [ll,hh], then intersects with the original
unconditional bounds. Empty refined windows revert to the
unconditional ones. For conditional drift, earlier and later
source index difference is bounded by an integer drift tick
via the same half-open argument. The R13 circular lemmas show
the conservative endpoint intersection cannot discard any
compatible shift among the three copies, given their bounds.

## Turning-prefix geometry
At each source record radius, each band minorant is an affine
lower bound on the actual log derivative after replacing each
corner control by the minimum over all allowed source bins.
For a trilinear interpolation weight vector at any point in
the box, all weights are nonnegative and sum to one. The actual
control is at least the weighted sum of its corner minima
(the min is taken BEFORE interpolation). Bernstein controls
have nonnegative weights. A common nonnegative exponential
tangent slope and a common intercept give the integrated lower
bound at each stage. The band is omitted if its common tangent
cannot improve the baseline. This is safe even if some corner
gains are negative.
Let A_s be the stage bound after interpolation. If excess J>=0
satisfies R>=A_0+J and J<=b_i implies R>=A_(i+1)+J, then for any
finite prefix stopping at s, R>=min(A_s,min_{i<s}(A_i+b_i)).
Proof by contradiction: if R smaller than this min, induction
forces each budget and hence the final stage, contradiction.
The per-corner prefix minimum is <= every constituent affine
expression; its interpolation therefore remains <= the common
prefix lower bound. R19's sector-specific chosen prefix is valid
as long as one prefix is shared by all corners of that sector.
For common forward unit normal n and k=min_{theta in bin}
Re(conj(n)e^(i theta))>=0, distance from a center w to every
inaccessible point t e^(i theta) is at least
k times the interpolated lower reach minus Re(conj(n)w).
Corner checks imply it for the entire box. This explains why
R19 and R20 can select different prefixes per sector without
assuming the stage bounds are monotonic.
The finite-prefix implication is now in Lean (Landau.Turning,
run 49678015027 successful); the half-open shift lemma is a new
candidate for kernel check. Remaining obligations include the
Liu–Minda distortion estimate in our normalization, complete
rounding bridge for every interval routine and moment row,
maximal radial continuation and the end-to-end Lean transfer.
No claim of a fully independent proof is made.
