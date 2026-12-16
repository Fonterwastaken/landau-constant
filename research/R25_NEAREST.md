# R25 — nearest-radius stratification and larger observation circles

Target .525 is experimental. The currently fully replayed R23 lower
bound is .5195, conditional on Gu's analytic lemmas. Kawane's .521
public claim (Dec 15, 2026) is not independently verified. R24 .522/.523
tests are ongoing at the time of this change.

Let a=dist(0,E) in Gu's curvature -1 minimum-density normalization,
so 1<=a<R if a counterexample of inradius <R exists. The inclusion
B(0,a) -> Omega lifts to its disk cover, and Schwarz–Pick gives
rho(w)<=2a/(a²-|w|²). On any stratum a>=A0, we can use
rho(w)<=2A0/(A0²-r²), r<A0, since the right side is decreasing
as a increases. R24's finite inverse coefficient caps and energy
identity are unchanged: they hold on every compact subdisk of
B(0,a), not just B(0,1). Select r as a rational multiple of A0.
The clipped profile is valid with the new upper density cap;
the minimum possible distance to a puncture is A0-r.
Consequently the exact same spectral bounds apply at larger
r and with less clipping. For any actual configuration in
a slab [A0,A1], the nearest point q has radius m-d in this slab.
Hence A0+d<=m<=min(A1+d,R+k*d), d<=(R-A0)/(1-k).
Every witness has radius at least A0. R24's exact conditional
upper endpoint radii are intersected with these stronger bounds.
No assumption of a lattice or nearest contacts surrounding 0.

A coarse floating-point pilot at R=1.05 (target .525) used
245 sampled configurations (including repeated boundary samples),
128 circle panels, 180 witness angles. All sampled scores were
above one, minimum 1.00002283888, but these are proposals only;
neither the continuous parameter space nor the exact error has
been covered. R25 divides the entire nearest-distance range
[1,1.05] into ten closed slabs of width .005, and each slab runs
the exact R24 geometry with four spectral radii scaled to A0.
No claim of a new bound unless ALL ten slabs close and replay.
The finite probe bank and search budget may be insufficient.
Any incomplete slab remains explicitly open.
