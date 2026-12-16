# R24 — multiple spectral radii, joint four-point certificate

We credit Gu (Dec 14) for the normalized minimum-density setting and
weighted inverse-lift energy method, Kawane (Dec 15, DOI
10.5281/zenodo.25250832) for the public .521 claim, j=0 channel and
two-sector witnesses. Only Kawane's C57b catalog description was accessible;
the archive could not be opened. No claim to reproduce his exact proof.
R23 .519 complete and replayed; larger targets must be checked separately.

## Analytic upper inequalities

Use Gu's curvature -1 normalization rho(0)=min rho=1 and D subset Omega.
For the inverse lift g, g(0)=0, g'(0)=1/2, g''(0)=0.
The minimum of log rho=log(2|g'|/(1-|g|²)) implies |c3|<=1/24.
Write log(F'/2)=sum l_n z^n. The nonnegative Fourier function
-log(1-s²)-Re log(F'/2) gives |l_n| s^n <= -2 log(1-s²).
Use s=.75 for n=3, s=.85 for n=4,5 to obtain 4,5,6.
Inverse series calculation as in Gu gives |l2|<=1 and
|c4|<=1/16, |c5|<=(7/30+1)/32=37/960, |c6|<=(5/3+1)/64=1/24.
These last two are tighter than Gu's .04,.042 caps.

For each rational (r,M) in the bank let K=r²/(4M). On |w|=r,
rho<=2/(1-r²)=Utop. From the cusp lemma rho>=1/H(d), where
H(d)=d(1-log d) for d<1,1 otherwise. Let F(x)=log x-K(x²-1).
Use the clipped profile Q(d)=min(F(1/H(d)),F(Utop)).
F has one maximum; its minimum on [1/H(d),Utop] is at an endpoint.
The checker verifies F(Utop)>0 and 2K/H(1-r)²<1, hence Q is
nonnegative, decreasing, and a valid minorant of F(rho).
This allows energy choices that would fail Gu's uncapped comparison.

Gu's uniformly convergent identity:
F(rho)=log|2g'|+K+sum_{k>=1} (|g^k|²-4K|(g^k)'|²)/k.
For nonnegative weight W_j=1+cos(ju-alpha), j=1,2,3, or W_0=1,
put X_n=r^n [w^n]g^k. Diagonal weights 1-n²/M; cross weights
1-n(n+j)/M times Re(e^{i alpha} X_(n+j) conj(X_n)).
Leading X_k= (r/2)^k, X_(k+1)=0. For j=2,3 the leading cross uses
a_(k+j)=k 2^(1-k)c_(j+1), exactly. The total leading diagonal with
K is B=-log(1-x)-K((1-x)^(-2)-1), x=r²/4.
Leading cross contribution <=2 r^j |c_(j+1)| |S_j|,
S_j=x/(1-x)-(x(1+x)/(1-x)^3+j*x/(1-x)^2)/M.
The harmonic logarithm contributes at most (j+1) r^j |c_(j+1)|
for j=2,3, and zero for j=0,1. (For j=3 there is no c2 term.)
Bound all remaining cross terms by 2|ab|<=|a|²+|b|².
The diagonal remainder for n>=k+2 is
1-n²/M + (|M-n(n+j)| + 1_(n-j>=k+2)|M-n(n-j)|)/(2M).
For j=0 omit the second term. Since M<=28 and n>=7, both products
n(n+-j)>=M for j<=3. With both terms present the row sum is zero;
if the backward term is absent it is nonpositive. Thus all positive
remainders have n<=6. Bound their |X_n| with powers of the positive
coefficient polynomial using the above exact caps, summing k<=4.
All upper bounds are rational/outward interval calculations, times 2pi.
Every r,M,j gives a separate valid universal inequality for the same
geometry. No assumption that optimal phases at different radii coincide.

## Geometry

Use R23 selection: nearest omitted q and nearest p among directions
at angle >=.30 from q. Rotate and if needed reflect to directions
p=-h, q=pi+h, radii m+d,m-d with d>=0. As in Gu, a probe opposite q
gives m<=R+k*d, 1+d<=m, d<=(R-1)/(1-k), k=.0231.
h lies in [0,pi/2-.15]. The outer two-dimensional cover has no
antipodal approximation. First exclude a cell by its pair envelope
if any weighted integral exceeds its upper bound.

For a fixed outer cell choose TWO probes y_+=(a*d,b-c*h),
y_-=(a*d,-b-c*h), with the same rational triple (a,b,c).
For every actual configuration within the cell, coverage forces a
point in each disk B(y_±,R). They need not be distinct. For each
probe cover ALL angles [-pi,pi] (no reflection of one point alone).
For an angular cell compute interval upper outer radius Z of the
probe disk by the exact quadratic root. If the angle cell is
entirely outside the .30 cone of q, the witness radius is >=m+d;
otherwise it is >=m-d. In the first case radii p<=Z,q<=Z-2d;
in the second p<=Z+2d,q<=Z. Intersect with m<=R+k*d.
All interval upper bounds are conservative. If incompatible with
the radius>=1 and m>=1+d constraints, discard the angle cell.
Otherwise compute lower profile of pair plus witness using all
spectral channels, discard if any integral contradicts its bound.

For each surviving angle cell, we have a lower step envelope V_i
of the real omitted-set envelope V, including conditional bounds on
the endpoints. Thus V>=max(V_plus,V_minus) for the actual witnesses.
For a fixed nonnegative weight W and any partition A,A^c, the full
integral is at least min_plus integral_A W V_plus + min_minus
integral_Ac W V_minus. This is safe even if the witnesses coincide,
since the arcs are disjoint. We use five possible half
circle cuts and j=0, and fixed phases 0,pi/2,pi,3pi/2 for j=1..3.
If that test fails, exhaustively test the Cartesian product of both
surviving angular covers, taking panelwise maxima. Split both angle
coordinates as needed. A probe pair is accepted only when every
possible pair has been excluded, or one probe individually impossible.
Only one probe pair for each outer cell, chosen before unknown
witness angles; failed probe choices may be dropped and the outer
cell split. Thus all quantifiers are sound.

All trig, distance and profile tables are outward fixed-point
enclosures, with guarded int64 products. Fourier endpoint integrals
and lower norm via integer square root follow R22. Disjoint-sector
weights use exact lower panel integrals, not sampled weights. Replay
of a complete outer tree reconstructs each chosen probe's full angle
partitions and joint test; every leaf must reproduce. No reliance on
optimizer output. The .522 and .523 targets are exploratory until
complete=True AND replay passes. No claim of independent proof of
Gu's analytic normalization/cusp lemma or formal Lean transfer.
