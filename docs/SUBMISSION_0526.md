# C57b / 0.526 — submission dossier (HOLD)

**Status: not cleared for external submission as an end-to-end Lean theorem.**
The author-side computer-assisted lower bound is proposed, not independently
validated. The complete finite archive has been replayed; its geometric cover
has been checked by Lean. The final analytic and numerical soundness transfer
to the original Landau statement is not yet a theorem in the project.

## Frozen result

For every holomorphic f on the unit disk with f'(0)=1 and every r < 263/500,
there exists an open disk of radius r contained in f(D). Consequently the
infimum of the supremal image inradii is at least 263/500 = 0.526.
The normalized curvature -1 inradius target is 263/250. No claim is made to
attainment at the limiting radius or to the exact Landau constant.

- [Mathematical argument](../research/PROOF_0526.md)
- [Complete certificate](../certificates/r47_0526)
- [Replay provenance](../certificates/r47_0526/REPLAY.json)
- [Numerical audit](../research/R81_AUDIT.md)
- [Formalization obligations](FORMALIZATION.md)

The archived package contains 21/21 radial strata, 11,257 terminal records,
123,541 covered elementary open cells, zero uncovered cells. Source replay
revision: d35dc2feae717c6c98ad6a9b46d80eee7efc6e86c7c90a77c920393379fbb0c0.
GLOBAL.json SHA-256:
23694a46a7bb5c46f2c8e518392b9c38738a55d5f54ce0de0e4ec81331887eee.
[Global numerical replay](https://github.com/Fonterwastaken/landau-constant/actions/runs/49780405982).
[Archive recovery](https://github.com/Fonterwastaken/landau-constant/actions/runs/49782797019).
[Lean geometric coverage](https://github.com/Fonterwastaken/landau-constant/actions/runs/49789273991).
[R85 energy lemmas](https://github.com/Fonterwastaken/landau-constant/actions/runs/49810048224).

The original source revision and the subsequent archive revision are
different. Use the archived package from this checkout with an absolute
path when replaying against the frozen source checkout. Use Python 3.12,
NumPy 2.2.6, assertions enabled, and no search-only optimizations:

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 PYTHONOPTIMIZE=0 \
      python -B research/r43_verify.py --package /absolute/path/to/certificates/r47_0526 --workers 2

Expected numerical result: R43 GLOBAL REPLAY PASS 21.
For separate structural/trigonometric/table checks see R81_AUDIT.md.
These are author-side computational checks, not independent human review.

## Non-negotiable release gate

Run from the final source revision:

    bash scripts/check_final_0526.sh

The final unconditional theorem must be
`Landau.landau_ge_0526 : Landau.SupLowerBound (263 / 500 : ℝ)`.
The kernel must check its exact type and its transitive dependencies must
contain only propext, Classical.choice and Quot.sound (or no axioms).
No unchecked import, numeric success flag or conditional theorem is a
substitute. The author-side data archive must remain linked to that proof.
A green ordinary module build or a green geometric coverage job is not a
pass of this gate. Keep this dossier on HOLD until the gate passes.

## Catalog contribution procedure (not submitted)

Target: https://github.com/teorth/optimizationproblems
Read current CONTRIBUTING.md and inspect overlapping open PRs immediately
before branching. At the 16 December 2026 inspection the main README and
constants/57b.md record a minimally verified 0.5220 bound, not 0.5210.
That historical row must be preserved.

Create a fork and branch from current upstream main. The catalog accepts
Markdown only; proof code and data remain here. Make exactly these edits:

1. constants/57b.md: append a dated lower-bound row, reference key and
   contribution note. Cite the final pinned commit, proof and replay.
2. README.md: update only the C57b lower-bound cell; preserve the literature
   lower bound and every unrelated row. Do not reduce a newer best value.
3. progress.md: insert a dated entry at the top of Recent progress (or in
   chronological order if reporting an older result). Do not edit the
   retired progress section of README.

Run python scripts/check_pages.py and read all warnings as well as errors.
Check the complete three-file diff and the current open PR list. Keep the
asterisk if independent verification is still outstanding; do not claim
independent reproduction or human review that has not occurred. Do not
attribute the result to a person without their confirmed author name and
review of the claim. Disclose AI assistance honestly.

### Proposed PR text — only for use after the gate passes

Title: C57b: computer-assisted lower bound 263/500 = 0.526

The proposed bound uses the curvature -1 normalized inradius target 263/250,
five observation-radius/energy channels, moment bounds, sharpened pair
geometry and conditional omitted-point witnesses. The complete exact
numerical replay has 21 radial strata and 11,257 terminal rectangles with
no uncovered elementary cells. It builds on Gu's normalized metric
method and Kawane's two-sector geometry and unweighted energy channel.
The final Lean statement, proof revision and axiom receipt must be linked
here after the gate passes. The archived replay is author-side; independent
review is welcome. No exact-value or priority claim is made.

Before submission insert the actual final successful run, immutable
revision, author attribution, contribution date, and any overlapping PRs.
Do not send this template in its current HOLD state.
