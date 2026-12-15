# R14 — free normal geometry on the global cover

This is a sound geometric extension of the projected-ray test, not a claim
of a new universal bound until the exact results and inherited inputs have
been checked. It does NOT identify the R11 high-dimensional polygon boxes
with the Uyar log-coordinate cover.

For a fixed image bin I, let a common sequence of conditional stages be
selected for the entire parameter box. At corner e let H_e be the minimum
of the radial bounds at those stages, adding the next budget to every
nonfinal stage. Uyar's stage argument (with zero center) and the concavity
of the minimum imply for each x=sum lambda_e e and theta in I,
  R_theta >= sum_e lambda_e H_e.
The stage schedule need not be optimal and may depend on the input box;
the budget argument holds for every finite prefix of the original stages.

Choose one unit normal n=exp(i alpha) for all corners and all angles in I,
such that k=min_{theta in I} Re(conj(n) exp(i theta)) >= 0.
For all t>=R_theta, using R_theta>=0 and k>=0,
  |t exp(i theta)-w(x)|
    >= Re(conj(n)(t exp(i theta)-w(x)))
    >= k * sum_e lambda_e H_e - Re(conj(n) w(x)).
If each corner certifies k H_e-Re(conj(n)w_e)>=C, then the open disk
B(w(x),C) lies in the starlike region of radial continuations. Only image
containment is needed for Landau. A common normal is crucial for the
trilinear interpolation argument; choosing a separate arbitrary normal
per corner would not justify the same inequality.

The earlier ray-axis projection uses a normal tied to theta and discards
transverse separation. The new normal can deviate from the axis, so the
old upper bound for that particular projected-clearance functional is
not an upper bound for this test. It is not yet demonstrated that the
new test passes the full class at .518 or .520.

The pilot evaluates all 48 root cells with merged bounds below .51535.
The radial envelope is computed with signed scalar integer expressions
and the exact existing moment bank. The normal is stored as a tick on the
65536-angle grid. Its sine, cosine and sector-wide forward factor are
enclosed using the upstream interval routines. For each corner the
radial product is rounded down and the center projection rounded up.
The LP proposes eight centers; three alternating iterations update
centers and normal ticks, retaining the strongest exact result. The
saved stages and normals are replayed without the proposal search.

The result inherits R10/R11 root bounds from the pinned reports, and
must be combined with the separate R14 full composite scalar replay
to remove reliance on R11's packed arithmetic. Shared analytic helpers
and the upstream mathematical premises remain trusted. The older
R11 polygon results are excluded, pending a sound common refinement.
