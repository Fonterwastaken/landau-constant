# R14 — integrated global solver

R13 full scalar replay passed (run 49658831664, job 152951566760), all
444 original leaves, 722 scalar evaluations, exact R10 value
135082879847074993075447/262144000000000000000000.

## Exact merge of archived compatible results

Using pinned R13 per-root values and R11 (run 49651492074) root values,
taking max per leaf and min over the 444 leaves gives
67541527531177979820021/131072000000000000000000, approximately
0.5153009607786406. This is a conditional composite result of prior
integer evaluations, pending composite signed scalar replay.

419 roots improve over R10. Some gains are from increasing the early
stop threshold in R11, not necessarily new profiles. Remaining roots:
0.51531: 6; 0.51532: 9; 0.51535: 48; 0.5154: 124; 0.5155: 232;
0.516: 313. No claim of achieving those targets.

## Solver design

All methods operate on the original low log-coefficient coordinates.
The R10 tree has been audited by R13; its per-root bounds are inherited.
R11 selectors and degree-120 bank are replayed from hash-pinned inputs,
including all 519 rank-one vectors and 33 profiles, without solving LP.
A separate rational root cover is reconstructed by R13.

Only roots below the chosen target get a new search. Re-select profiles
after splitting, optimize eight moving centers by an LP on radial
envelopes over 512 angular bins, charge all actual projections with
the exact upstream kernel, keep the strongest already verified bound.
Prefer audited R10 splits when available; otherwise use the widest axis.
Bound the per-root search work; never discard an unresolved root.
The global value is the minimum over all 444 roots.

A saved tree contains selectors, centers, exact split/contract witnesses,
and direct integer values. Replay independently traverses it, checks
every R11 root used to improve R10 in signed scalar arithmetic, and
recomputes every accepted R14 node in scalar mode with its stored
stopping threshold. R10 is inherited from the pinned full scalar R13
audit (not rerun here). Both modes still share upstream interval
helpers and analytic premises. The proposed search target is distinct
from the actual achieved minimum, and workflow success does not imply
the requested target was achieved.

No R11 polygon certificates are included: their Taylor-coefficient
boxes do not cover the same parameter domain. This is an intentional
soundness boundary, not a claim that the geometries have been unified.
A later sound bridge requires extra parameter subdivisions with valid
joint moment constraints.

R14 initial jobs target 0.51532 and 0.5154, depth 2, budget 18 packed
evaluations per root. These are exploratory budget settings, not
mathematical constraints or promises of progress. Check Actions logs
and exact replay before updating the claimed global bound.
