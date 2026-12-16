# R83/R84 formalization status

The author-side .526 computer-assisted certificate is complete; its full
numerical replay passed twice. This is not yet a full Lean theorem.

Completed:
- R82 five scalar/conditional witness lemmas: run 49788651518.
- R83: all 21 actual archived rectangle covers checked by Lean kernel
  reduction (run 49789273991, retry of slab 9 after a network 403).
  This proves closed geometric coverage only, not terminal contradiction.
- SpectralCover, SpectralReduction and SpectralMoment: build and axiom
  audit passed, run 49790734536. The reduction and moment lemmas with
  hypotheses are not an unconditional Landau bound.

Remaining proof obligations:
1. Uniformizing disk covering of each bounded plane domain, curvature -1
   density, Schwarz--Pick, minimum normalization and cusp comparison.
2. Actual Taylor/Fourier moment inequalities and weighted energy identity,
   including all finite majorants, directional constraints and tail bounds.
3. Soundness of the outward interval arithmetic, cusp/trig and energy tables,
   probe/family exclusions and all actual terminal records, in Lean.
4. Compose these with the verified root coverage and limit transfer, to
   prove Landau.landau_ge_0526 : Landau.SupLowerBound (263 / 500 : ℝ).

Mathlib v4.34.0's RiemannMapping.lean explicitly describes an incomplete
Riemann mapping development. R84 tests the external Apache-2.0
rkirov/jordan_pick uniformization proof at commit
7905cd4c75038b823a8204e5474996905dd50800 independently, and tests a temporary
4.35 compatibility port. It is not yet an imported or verified dependency
of the Landau proof. The main pinned toolchain remains unchanged.

Release gate: bash scripts/check_final_0526.sh. It deliberately refuses
success until the actual final theorem exists, has the exact unconditional
type, and has only the standard permitted axioms. Do not send a claim of
an end-to-end Lean proof or contact Tao on that basis before this gate passes.
