# R78 — complete certificate candidates for slabs 2 and 3

Target: Landau constant L >= 263/500. R47 previously accepted 17/21 slabs (4–20).

## Local execution and exact coverage

The R75 candidate frontier was tiled adaptively and searched using R73 rational
centers and the R62 conditional second-witness scan. R64 was used for search
only. A positive search result was replayed with the stable engine.

Slab 2: 223 new rectangles; 685 selected terminal records; 403 records reused
by exact identity from R51's stable checked partial cover; 282 freshly checked.
Slab 3: 146 new rectangles; 660 selected terminal records; 392 records reused
by exact identity from R51; 268 freshly checked (including replacements at
unchanged rectangles). No failed terminal remained in either selected cover.

The integer rectangle union had an empty complement for both roots.
An independent coordinate-compressed two-dimensional difference array
also established coverage of all 12,714 (slab 2) and 9,180 (slab 3) elementary
open cells. Finite closed rectangles then cover the boundary as well.

## Reproducible production gate

r78-slab2-delta.json.gz.b64 and r78-slab3-delta.json.gz.b64 store compact
lossless deltas against R51 run 49749886957 source artifacts. r78_packed.py
checks source hash, delta hash, decoded hash, exact root and closed coverage.
Run 49773827956 performs a fresh stable replay of all 1,345 terminals in eight
jobs, with a merge gate requiring all indices exactly once. R47 is configured
to consume both merged artifacts only if they exist and pass its own checks.

Decoded SHA256:
- slab 2: 617b3122aa62439297eb9afef13312a695045e47a0dee9b8ec85ff197b05d363
- slab 3: 5baa78c7bf723c4ff432459d64f3526b4885bbd1a6be67629b90b0d35a7b5ebc

Local closure is not by itself a global theorem. Production aggregation,
slabs 0 and 1, a full global replay, analytic audit and human review remain
required before a public claim of .526.
