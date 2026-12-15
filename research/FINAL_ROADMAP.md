# R18–R22: global-bound-first research roadmap

Historical baseline: R16 exact merge 67551313482972157735971/131072000000000000000000
(0.5153756216657421), conditional on upstream analytic proof.
R17.3–5 all four CI jobs passed; no new universal bound there.
Targets are gates, not promised results.

## A. Shortest path to a new global number (P0)

A1. Retain the 444-root log coefficient cover. The 12 roots below .5154
are 270,187,186,284,283,203,281,279,300,298,206,204 in order of clearance.
Try free normals and moving centers on the actual R14 subboxes, with
existing profiles and reselected profiles, then at most four split
levels / 20 new free-normal evaluations per root. R18 targeted workflow
implements this test, pins the R16 source certificates and reports,
and replays every new witness without floating-point optimization.
Keep existing guarantees even on timeout or a failed search.
Do not declare .5154 until replayed global min >= .5154.

A2. At .5154, do global exact merge and measure remaining counts at
.5155,.516,.518,.520. Rank by clearance deficit and cost per certified
leaf. Instrument stage/band/sector bottlenecks, distinguish early-stop
loss from weak moment rows and projection loss. Use a fixed common
test set, not just selected successes.
A3. Select new degree-120/160 complex Toeplitz dual rows only on the
worst band/angle/box; exact residual replay. Compare against merely
refining boxes and optimizing free normals. Do not expand degree
globally without measured improvement.
A4. For .518+, compare actual radial reach and Euclidean disk clearance
on axial-obstruction examples. If radial region itself is inadequate,
switch to general path/contour witnesses. The .51791652 axial obstruction
is not an upper bound on the constant nor on all free-normal methods.
A5. A joint bridge from log coefficients to f Taylor coefficients:
d_0=1, n*d_n=sum_{k=1}^n k*c_k*d_{n-k}, f coefficient d_n/(n+1).
Use directed interval arithmetic and joint constraints on high moments;
never assume a polygon witness in the independent R9 cover certifies
one of the 444 log boxes. Split or prove a covering implication.

## B. Complete geometry, independent of angular assumptions (P0 research)

B1. Universal finite relaxation. For any evaluation point translate to
0, and let d=dist(0,E). Cusp handles d<=d_star. Remaining d in
[d_star,1] with closed E a unit net; no assumptions of discreteness,
contact count, periodicity, or being a largest hole. Choose rational
probes Q inside a bounded window. For each q at least one E point in
Bbar(q,1), and all such witnesses outside B(0,d). Tile bounded witness
region by closed rational boxes. Include a candidate box for a probe
unless exact min-distance test excludes it. Relax joint witness
positions within a box if necessary; this weakens lower bounds safely.
No angular gap hypothesis is required. Add outer probes only as needed.

B2. Boundary envelope LP/MILP. Given inner disk r<d_star, each box P_i
gets certified lower clipped-cusp value b_ij on every boundary panel j.
Let x_i indicate a selected box, z_j>=b_ij*x_i for every i,j, and
sum_{i eligible(q)}x_i>=1 for every probe. Minimize sum_j w_j z_j.
The true selected witnesses induce a feasible integer solution, and
their boundary minorant dominates each b_ij. LP relaxation also gives
a lower bound. Beware: summing separate witness contributions is wrong;
use a maximum (or layer-cake union) to handle overlap.
All weights and coefficients rational; replay dual feasibility and
objective with exact fractions, and for MILP replay branch coverage,
infeasibility certificates, and leaf duals. Floating solver status
alone is not proof. Test LP integrality gap before expensive branching.
Add nearest-point constraints, distance strata, rotate a nearest
witness to the positive axis; prove no admissible configuration lost.

B3. Adversarial benchmark: antipodal contacts and off-axis probes,
non-surrounding contacts with d<1, secondary gaps between the applicable R17 cap (128..143) and 150 degrees (missed by
previous class split), pairs 150..180, degenerate/cocircular cases,
dense/continuous E. Include regular lattices as controls, not evidence
of universal coverage. Benchmark .5 baseline separately from .51537.
B4. If the relaxed geometry cannot attain required mean, inspect
the minimizing abstract selection: add probes at uncovered locations,
refine cells near active witnesses, and improve b_ij. A relaxed witness
is not an actual counterexample unless realized as a valid full unit net.
B5. Complete finite-window reduction R12/R15 if larger local patches
needed. For selected F subset E, lambda_(C\F)<=lambda_(C\E).
A lower bound for all finite relaxed F yields one for E. A lower
bound for E alone does not automatically transfer to F without the
localization comparison and its loss. All mesh errors and window
losses must be charged before claiming a universal target.

## C. Nonlinear PDE and propagation (P0 research)

C1. Baseline exact Dirichlet test, compare optimized r,V independently
on distance strata. At C=.51537, r=.7, V=.4 the required boundary
mean for .520 is ~.15659223. Prior antipodal endpoint-only mean
~.111 is materially weaker; more precision cannot fix this.
Use exact lower means from B, not sampled boundary data.
C2. For polynomial/spectral w on disk, certify boundary w<=b and
Delta w - A exp(2w)>=-eps, A=4C^2, on complete interval cover.
Then v=w+eps*(|z|^2-r^2)/4 is a subsolution and center loss is
eps*r^2/4. Boundary margin, residual, tail, rounding, seams and
whole disk coverage must be verified; no mesh-only claim.
Test on exact radial constant-boundary solution, R15 lattice and
R17 fixed contacts, then worst B cases. A uniform certificate on
a configuration cell must use the common lower boundary envelope.
C3. Improve PDE comparison analytically: use piecewise exponential
secants and monotone semilinear iterations, retaining exact signs.
For arbitrary u>=0 known minorant ell, solve Delta v-Kv=A exp(2ell)-K ell
with boundary b and prove comparison only when K dominates derivative
on the relevant interval and ell<=u, and v stays below a proved cap.
Do not assume an arbitrary iteration monotone or convergent.
C4. Build global field of verified lower bounds; operator T uses
only certified boundary values on disks contained in the domain.
Set ell_next=max(ell,T ell) pointwise. Prove each update <=true u
and preserve lower semicontinuity/continuity as needed for comparison.
Local support gluing for actual curvature subsolutions is separate
from taking maxima of pointwise lower bounds. Test convergence
empirically and keep a certified finite number of steps. A fixed
point or rate requires an additional proof.
C5. Merge geometry and PDE by complete parameter cover: each cell
has a universal boundary envelope and a verified subsolution,
or is split with both children covered, or proven infeasible.
Stop at first universal improved threshold (.5154 or .516), not
only .520. Repeat from improved baseline with no circular dependence.
For independent result start from .5, or separately established
Wikstrom bound after checking hypotheses. A proof using .51537
is conditional until A8 and other analytic bridges are discharged.

## D. Soundness and reproducibility (P0 parallel)

D1. Finish R13 obligations A4/A5 rounded moment rows, A8 angular
Schwarz-Pick/Taylor windows, A9 budget interpolation, A10 lift escape.
Check upstream 49-lemma library and reuse with compatible definitions.
Uniformization transfer, curvature normalization -4, strict target
versus supremum, omitted-set component handling explicit.
D2. Pin all raw bank and tree witnesses in stable archive; independent
scalar replay with exact manifests; negative tests: missing/duplicate
leaf, invalid contraction, forged dual, wrong rounding direction,
wrong projection sign, removed probe constraint, missing PDE box,
boundary violation. No forbidden Lean axioms or sorry.
D3. End-to-end theorem LowerBound (strict rational below certified
minimum) not merely isolated lemmas. Audit dependency on numerical
certificates and trusted analytic statements. Maintain claim ledger:
unconditional, conditional, local, heuristic; never equate green CI
with target met. Publish reproducible proof package for independent
review once analytic chain is complete.

## E. Exact extremal value (P1, do not block global progress)

E1. Study Baernstein/Eremenko/Fryntov/Solynin sharp comparison and
symmetrization, rectangular lattice results, local extremal theorem
and R12 Schwarzian. Distinguish exact lattice evaluation from global
optimization. A local triangular optimum does not imply global one.
E2. Establish variational derivative for puncture positions and
periodic cell deformations, with scale/covering-radius constraints
and degenerations. Quantify stability and possible competing motifs.
E3. Seek global comparison inequality with sharp triangular equality.
Delaunay/Voronoi Euclidean area bounds alone do not control hyperbolic
metric; need nonlocal seam/normal derivative information or genuine
symmetrization. A rigidity theorem is desirable, not logically needed
to prove the numerical exact value. Do not promise a solution.

## Execution gates

R18A: complete .5154 search/replay, or report exact achieved minimum and
remaining cells. R18B: implement complete probe-cell geometry and
exact dual checker, run adversarial benchmark. R18C: validate nonlinear
residual checker and compare with linear bound on same inputs.
R18D: certified propagation with at least two iterations and measured
gain. R19: integrate complete cover, first .516 then .518/.520 if
witnesses support it; run independent classical-baseline path.
R20: finish formal analytic/numeric bridge and publish reviewed
lower bound. R21–22: variational comparison and exact-value research.
Numerical thresholds are goals, not estimates of guaranteed success.

## Verified execution update — R18A

Actions run 49675290511, job 153009936289: SEARCH PASS and REPLAY PASS.
All 12 previously weak roots improved in one free-normal evaluation each,
without new splits. The complete 444-root minimum is now
67554514615522158441699/131072000000000000000000 = 0.515400044368913...
(conditional on the upstream analytic argument). Exact scalar replay checked
12 new witnesses, inherited the previously scalar-replayed cover, and
reported target_met=True. Certificate JSON SHA256:
4cddbac9b4cecc703d16d8294e75f4dff277e7471d0be0081b7a123d3a005a2d.
Below .5154: 0; .5155: 173; .516: 307; .520: 432. Weakest root is now 373.
The next numerical gate is .5155. Because the stopping threshold and the
starting centers/profiles changed, the improvement cannot be attributed
solely to free normals; run a controlled ablation before drawing that conclusion.

## Geometry pilot and methodological decision

Local exact replay of a weighted probe-boundary dual with 24 probes,
836 candidate boxes, 4520 incidence pairs and 64 panels certified a
boundary mean of 2821723255841189/250000000000000000 (~.011286893).
No improvement over C=.51537. A feasible four-box discrete relaxed selection
has objective 123304123/8000000000 (~.0154130); with the mandatory nearest
point minorant it has objective 765182471/12800000000 (~.05977988).
These are feasible objectives of a finite relaxation, not counterexamples
to the actual covering theorem. The coarse incidence model must be strengthened
before spending resources on exact MILP or finer PDE meshes. Add nearest-point
constraints, separation probes, joint feasible cell positions, and stronger
boundary data. For r=.7,V=.4,C=.51537, required means for .5154,.5155,.516,.518,.520
are approximately .143794,.144074,.145470,.151042,.156592 respectively.
A conditional PDE bootstrap can use the stronger replayed R18 baseline only
in a subsequent, noncircular proof. Independent baseline remains .5 (or a
separately justified stronger external result).
