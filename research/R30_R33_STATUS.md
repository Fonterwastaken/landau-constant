# R30–R33: completed .522 audit and targeted closure of .525

## Confirmed global result

R28's L >= 261/500 = .522 completed all nine nearest-radius strata,
3249 outer nodes, 1629 terminal leaves, zero open or pending boxes.
The full proof is PROOF_0522.md. The alternate R30 scalar audit
recomputed 2,949,165 interval table entries, rechecked every leaf
with the earlier geometric implementation, and matched every pinned
SHA-256. All nine audits and archival passed in run 49730749639.
The original and audited certificates are permanently stored in
certificates/r28_0522. This is author-side verification, not outside
peer review or an end-to-end Lean proof. Credit Gu and Kawane as
specified in the proof document.

## Adaptive probe center (R30)

For a fixed outer cell, the omitted-set coverage condition forces a
witness inside B(y,R) for ANY chosen center y. R30 searches for a
rational constant center y=(x,y) rather than restricting to a fixed
bank of affine probes. A failed angle interval can be used to find
a radial threshold Z for which the conditional pair-plus-witness
energy inequality is contradictory. The proposal optimizer clips
a polygon using tangent halfplanes to disks around such forbidden
radial points. Floating geometry is only a heuristic for choosing
the next rational center; every accepted center has x,y rational
and is rechecked over ALL witness angles using exact outward
intervals. The proof does not depend on the proposal optimizer,
its convergence, or any floating-point halfplane being valid.
An unsuccessful candidate leaves the outer cell unresolved.

The R29 production regression previously failed on a conservative
global probe-magnitude guard, not on a contradiction to the
mathematical reduction. R30 reduces one slope from .600 to .580
to satisfy the guard. Prior local results not supported by a saved
production replay are superseded by the R31/R32 tests below.

## Resolution repair (R31)

R28's .525 run left ten minimum-size open cells in slab 0 and
sixteen in slab 2. R31 takes precisely these saved cells, doubles
the angular grid to 8192, doubles the squared-distance grid to
131072 and partitions each original nearest-radius stratum into
four closed subintervals of width 1/1600. All 104 resulting
local roots closed and replayed; run 49731122525, aggregate PASS.
This does not cover the still-pending portions of the old trees.

## Fourth harmonic (R32)

Retain the R27 moment caps on l2,...,l5 and use Fourier positivity
at s=.9 to get |l6|<6.3, independently checked by rational logs.
Lagrange inversion gives
  128 c7 = -127 l2^3/630 + 41 l2 l4/105 + 5 l3^2/28 - l6/7.
Use its absolute-value majorant as p7, in addition to the earlier p1,...,p6.

For W4=1+cos(4u-alpha), the k-th leading cross term in the energy
expansion has X_k=(r/2)^k and
  [w^(k+4)]g^k = k 2^(1-k)c5 + binom(k,2)2^(2-k)c3^2.
After division by k, the leading cross contributes
  r^4 Re(exp(i alpha)(2 S c5 + 2 S' c3^2)),
where x=r^2/4, U=1-x,
  S=x/U - [x(1+x)/U^3+4x/U^2]/M,
  S'=x^2/U^2 - [x(1+4x+x^2)/U^4+3x(1+x)/U^3-4x/U^2]/M.
The harmonic logarithm contributes
  r^4 Re(exp(i alpha)(5c5-9c3^2)).
Combine these BEFORE taking absolute values. Substituting
c5=7 l2^2/960-l4/160 and c3=-l2/24 gives a bound
  r^4 (|A| + |B| L4),
  A=(5+2S)*7/960+(-9+2S')/576,
  B=-(5+2S)/160,
using |l2|<=1 and L4=3.966.

For the remaining n>=k+2 cross terms apply the same equal or
unequal Young bound as R27. Edges reaching n>=8 retain equal
Young weights, so for n>=8 the diagonal row sum is nonpositive
since n(n-4)>=32>=M. Thus only n<=7, k<=5 can give a positive
remainder. Compute it from p^k and retain the smaller of the
equal and unequal Young bounds. Add B_base=-log U-K(U^-2-1)
and multiply by 2pi with outward rational intervals. This gives
the exact upper cap T4. At r=.92,M=26 it is
437057697095219199/200000000000000000 = 2.185288485476096...
in the first slab. This adds a genuinely new valid weight, not
a change to the already certified .522 argument.

The R32 implementation augments the Fourier panel integrals with
j=4 and checks integer overflow bounds. R32 tested the same 26
previously open R28 cells at the ORIGINAL resolution and original
radial strata; all 26 closed with one outer node each, and replayed
(run 49731357398, both jobs PASS). The new adaptive probes were also
enabled, so this is a combined-method result; a separate ablation
is needed to assign the gain specifically to j=4.

## Compositional completion (R33)

R30 is attempting complete .524 and remaining .525 coarse trees,
reusing the five already closed R27 high strata. R33 is configured
to trigger after the R30 workflow completes (or by manual dispatch).
For an incomplete slab, replay the previous tree in its own exact
implementation. Every open, failed or pending cell is explicitly
retained. Partition the nearest-radius stratum into four closed
subintervals and map the unresolved angular rectangles into the
doubled grid, intersecting only with proved radial/angular extents.
The finer checker uses the R32 fourth-harmonic cap and adaptive
probe centers; each completed fine tree is replayed. The independent
structural aggregator checks exact roots, both-child coverage,
all unresolved-cell maps, source hashes and every radial interval.
No missing result can be counted as complete. Only a full global
PASS permits archival under certificates/r33_0525.

The .525 theorem remains open until this gate (or an equivalent
complete replay) actually passes. The end-to-end Lean formalization
also remains outstanding; SpectralGeometry.lean contains scalar
geometric lemmas and the supremal-radius interpretation only.
