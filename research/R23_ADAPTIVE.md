# R23: adaptive existential probes and two-point screening

R22 .518 complete search and saved-tree replay PASS, Actions 49681805951.
34057 nodes, 15539 certified terminal boxes, 1490 infeasible terminals,
none open. Conditional on Gu's analytic inequalities; no end-to-end Lean.
R23 tests .519,.5195,.520. Do not equate a workflow success with a closed
target; require complete=True and replay. No priority claim.

Replace Gu's fixed .26 angular selection by .30. Its cosine lower bound
1-.30²/2 gives k=.0231 > (1-cos(.30))/(1+cos(.30)). If m is the mean
of the two selected radii and d their signed half difference, then
1+|d|<=m<=R+k|d| and |d|<=(R-1)/(1-k), exactly as in R22.
The angular half-complement h is in [0,pi/2-.15]; do not use Gu's
Jensen concavity reduction, instead certify the direct lower two-point
profile for this entire range. Reflection makes d>=0 for this first
pair test. When it cannot certify, try a finite bank of probes of the
form y=(a*d,b-c*h), with exact rational a,b,c.
For each fixed outer box (h,d), choose ONE probe that works for all
possible third points. After reflecting the entire configuration, the
two cases d and -d suffice with theta in [-pi/2,pi/2]. The same probe
parameters are used for both signs; reflection maps y to the probe
for the new signed d. Require pi/2-h>.30 before using the nearest
eligible second-point property c>=m+d. For each of the two signs,
the whole angle interval is covered by an exact binary tree, using
R22's radial elimination, panelwise maximum and Fourier modulus.
If a probe fails, try another; if none works, split the outer box.
A selected probe is not allowed to depend on the unknown third
point's angle. This quantifier order is essential. The saved nested
trees record the chosen probe and all inner intervals; replay
checks both signs and the whole outer cover. A failed search is
not a counterexample. NumPy uses R22's guarded integer operations.
The float priority order only proposes the next probe and cannot
accept an inequality. Higher resolution and multiple-probe joint
constraints remain possible if this finite bank is insufficient.
