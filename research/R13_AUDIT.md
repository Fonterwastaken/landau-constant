# R13 — consolidation and audit ledger

Scope: freeze the R10 claim, separate computation from analysis, and verify
the archived witness rather than regenerate it. This is a staged audit, not
an assertion of a complete Lean proof or independent peer review.

## Immutable inputs
- R10 result: 135082879847074993075447/262144000000000000000000.
- Original Uyar result: 67536072992928323810021/131072000000000000000000.
- Upstream repository commit 446dcfe64dc98fa6cf2015844a116bbc12b0162e;
  paper source PAPER.tex, verifier SHA256
  85efdfb995aa74acb793cf9fece1ee810b6e8664bf1cf0daa140dbdb6b6b905f.
- R10 Actions run 49649927396, artifact 16930134019 (r10-tree),
  archive digest sha256:0f6877b3aeae74628542ee512f53ee42cbb16951e35182e0082678432a7b1783.
- R10 full packed replay: all 444 original leaves, zero below .5153.
- R11 full expanded-bank replay: 332 improved, 4 below .5153;
  global minimum .5152955870124415, weaker than R10.
- R11 polygon tests: 17 local additional boxes, NOT the same parameter cover.
- R12 algebra and finite-window constant tests passed; not global metric optimization.

## Dependency ledger
| ID | Obligation | Evidence / audit disposition |
|---|---|---|
| A1 | Uniformization transfer from arbitrary maps | Uyar paper normalization lemma; classical uniformization, lift, Schwarz lemma; analytic argument reviewed; not in our Lean |
| A2 | Compact shrinking and Bloch maximum | Uyar normalization lemma, scale M>=s; reviewed; not in our Lean |
| A3 | Logarithm, c1=0, abs(c2)<=1, rotations and conjugation | Uyar paper; analytic derivation; not connected to our Lean |
| A4 | Caratheodory caps and positive moment rows | Fourier nonnegative defect and normalized trigonometric square; analytic derivation; integer-to-analytic row bridge open |
| A5 | Coefficient root and contractions | root a in [0,1], p,v in [0,3]; coefficient caps and quadratic constraint; numeric contractions independently reimplemented in R13; analytic derivation of rounded cuts not fully formalized |
| A6 | Hermite band minorants | repeated-node remainder, |d_k|<=16, positive Bernstein weights and tangent; reviewed algebra; upstream interval helpers trusted |
| A7 | Liu–Minda and turning inequality | paper cites Liu–Minda and supplies argument; record-radius and weighted excess proof reviewed; no full kernel bridge |
| A8 | Unconditional source-angle windows and wrap logic | highest-risk remaining analytic-to-code gap; two-step Schwarz–Pick, directional Taylor, circular intervals; require dedicated proof and exhaustive endpoint tests |
| A9 | Conditional stage and trilinear corners | nonnegative common slopes, one common center, budget implication; our Lean budget_step and existing generic interval/cover lemmas; data connection open |
| A10 | Radial continuation and image containment | paper argument; Landau requires containment, not global inverse gluing; new generic projected-complement lemma; maximal lift argument not in our Lean |
| C1 | Root tree structure | R13 independent traversal; shared split face, duplicate/cycle checks, integer contracts and all IDs 0..443 |
| C2 | Archived refinement tree | R13 verifies actual saved splits, children, contractions, center norms, integer bound types, fixed target and exact rational claims |
| C3 | Scalar clearance | R13 invokes upstream scalar_leaf rather than packed_leaf; full run pending until logs confirm; shared transcendental/window helpers are still trusted |
| C4 | Complete target | R10 packed replay verified; R13 scalar result pending; no Lean theorem LowerBound .5153 yet |
| F1 | Exact rational slack and target semantics | new Lean candidate r10_rational_slack and exists_shrink_for_strict_target; CI required |

## Findings and scope corrections

1. The existing independent replay is independent of search, not independent
   of the packed arithmetic. It also trusts the upstream root traversal.
   R13 adds an independently written rational contraction/root traversal and
   the upstream signed scalar evaluation. It does NOT independently implement
   all analytic interval routines.
2. The old refinement entry point did not execute all global checks in
   upstream main(), notably the rigidity cap and packed carry checks. R13
   explicitly checks rigidity caps and avoids the packed carry assumptions
   by using scalar arithmetic. No numerical error has yet been inferred from
   this omission.
3. The old replay used assertions, accepted a mutable target in the input,
   and did not freeze the claimed rational. R13 rejects optimized Python,
   duplicate JSON keys, malformed trees and eight corruptions; it freezes
   the target, original and refined minima. Full scalar replay tests all
   original and refined numerical claims, not just structure.
4. Supremum versus attained disk: the rational R10 certificate is a bound
   for the infimum of suprema, conditional on the upstream argument.
   The Lean LowerBound predicate requires an actual disk. For any C<R,
   choose C/R<s<1; compact shrinking yields an attained disk of radius
   >C (or apply the supremum definition). At C=.5153, the R10 rational
   is strictly larger. No endpoint-attainment assertion is required.
5. The root variables (a,p,v) are log-derivative coefficients, whereas
   R5–R11 independent frontiers use Taylor coefficients of f. Their
   local certificates cannot be added to the 444-leaf cover without a
   sound common refinement. In particular 17 local polygons do not
   imply .520 globally.
6. R12 metric reductions are separate analytic research, not dependencies
   of the R10 bound. No claim of novelty or global optimality.
7. Upstream already contains a 49-theorem analytic supporting library
   (see upstream LEAN_STATUS.md); do not duplicate it blindly. Its own
   end-to-end transfer is open. Audit and reuse compatible results before
   porting. No third-party Lean source was copied in R13.

## Reviewed mathematical transfer (not kernel verified)

For a locally univalent f with f'(0)=1 and s<1, maximize
(1-|z|²)|s f'(s z)| on the closed unit disk. It vanishes on the
boundary and is >=s at zero. At an interior maximum b compose with a
disk automorphism taking zero to b and divide by its complex derivative
at zero; subtract the value at zero. The resulting F has F'(0)=1,
F(0)=0, no critical points, and the normalized Bloch derivative bound.
Undoing the affine map multiplies any contained disk radius by M>=s.
For arbitrary admissible f, if its image omits at most one point its
inradius is infinite; otherwise lift f through a universal disk cover P
based at f(0). Schwarz gives |P'(0)|>=1. Normalizing P and applying the
preceding result gives disks in f(D) with every radius C strictly below
the certified normalized bound. This suffices for the stated target
.5153. For Landau alone, if a radial lift exists to each point of a
star region then that region is a subset of the image; no need to glue
the lifts holomorphically.

## Acceptance gates
- G1: pinned input and structural replay (including negative controls).
- G2: full signed scalar replay agrees exactly with R10 on all nodes.
- G3: independent analytic-to-code proof for windows, cuts and lift escape.
- G4: stable archival of raw R10 witness, manifest and reproducer.
- G5: Lean theorem proving LowerBound (5153 / 10000) with only standard
  axioms, not a theorem whose premises restate the desired result.

G1/G2 are implemented; check CI for completion. G3/G5 remain open.
The Actions artifact is retained by GitHub policy, not a permanent archive.
No peer-reviewed record is claimed.

## Confirmed intermediate results

R13 structure job 152951567329 passed: 887 root nodes, 444 leaves, 8/8 negative controls. Archived raw JSON SHA-256: 63229bdf3ef30d65868932739c608581820151357f6dede79ed4571e203c2c86. The raw archive independently contains 139 splits, 278 feasible contracted children and 197 refinement terminals (386 unchanged root leaves). The first four R13 Lean lemmas passed in run 49658831538 with standard axioms only. Full scalar replay remains in progress as of this update.

The circular-window audit separately compares the actual cyclic range minimum to a naive signed-integer oracle and tests wrap preservation. The two new Lean lemmas formalize the endpoint-preservation and three-shift logic; analytic angle estimates remain open. No new bound follows from those tests.

## Permanent archive

The R10 witness is preserved as `certificates/r10-tree.json.gz`. Its compressed SHA-256 is `7647c2a0700e88b001a616cf754137a518029af461104bc12c30532f7b438beb`; the uncompressed SHA-256 is `63229bdf3ef30d65868932739c608581820151357f6dede79ed4571e203c2c86`. Extract with `gzip -dc certificates/r10-tree.json.gz > r10-tree.json`. The R13 circular tests passed in job 152954618076; the initial report failed from Python variable shadowing, corrected without changing the assertions.
