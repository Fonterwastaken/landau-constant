# R25 — retain the nearest-puncture radius

R24 retains the minimum-density normalization rho(0)=1 but only uses the
guaranteed empty unit disk. Let a=|q|=dist(0,E) be the actual nearest
puncture radius. Under the contradiction hypothesis inradius<R, 1<=a<R.
The inverse lift g is analytic on B(0,a), not just B(0,1). If a>=a0,
Schwarz–Pick on B(0,a0) gives rho(w)<=2*a0/(a0²-r²) for |w|=r<a0.
Every puncture distance on this circle is at least a0-r. The log-cover
coefficient caps and all four spectral inequalities of R24 are unchanged,
but r may be chosen larger and the clipping ceiling F(Utop) is improved.
For each stratum choose r=floor(1e6*eta*a0)/1e6, with the six relative
radii/energy pairs from R24, and check positivity and monotonicity on
d>=a0-r. All panel lower bounds use this actual distance restriction.

Retain a as the third outer variable, a in [al,ah]. The two selected
radii are a+2d,a. The opposite-probe inequality is equivalent to
a+(1-k)d<=R, k=.0231, so a0<=a<=R and d<=(R-a0)/(1-k).
In a parameter box use exact correlated caps
p<=min(R+(1+k)d_hi,a_hi+2d_hi), q<=min(R-(1-k)d_lo,a_hi).
This is stronger than treating the mean radius and half difference
independently. Each forced witness with disk outer bound Z imposes:
inside the nearest-point cone, q<=Z,p<=Z+2d_hi; outside it,
p<=Z,q<=Z-2d_lo. In either case q>=a_lo,p>=a_lo+2d_lo.
For the disk outer endpoint, P+sqrt(R²-|y|²+P²) increases in P for
|y|<R. Use the same upper P in both terms and a lower |y|², avoiding
dependency loss from a broad signed interval.

Full proof uses the R24 two-probe quantifiers, half integrals and joint
angle products. All six coordinate faces of each box retained, all
8 strata must be completely covered and replayed to claim .524.
Do not infer a global result from a subset of strata or green CI alone.
A sampled floating pilot at .525 tested 245 points (all passed
numerically); .527 had 24 points below 1.002 (17 genuinely below 1).
No continuous claim follows. R25 target .524 is exploratory.

R23 confirmed .5195 complete and replayed (run 49682736382):
1645 nodes, 795 witness leaves, 28 pair leaves. The .520 search
exhausted its 2m budget, no global .520 claim from that run.
R24 .522/.523 complete results not yet established when this file
was written. Kawane's .521 public submission still independently unverified.
