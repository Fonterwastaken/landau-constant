# R79A — complete slab 0 certificate candidate

Target: L >= 263/500. R47 previously accepted 19/21 strata (2–20).
This step addresses slab 0, with nearest-radius interval [1,401/400].

## Local execution

The R75 candidate complement consisted of 57 rectangles, area 3,206,992
integer grid units. It was tiled into 215 initial subproblems and searched
with the R73 rational center bank and R62 conditional second-witness scan.
R64 and R48 were used only during search. New accepted records were
subsequently checked with the stable engine.

221 new terminal rectangles; 753 selected terminal records for the full root
[0,927,0,53230]. 464 records are reused by exact identity from the stable
checked R51 partial cover (run 49749886957, artifact 16978448882).
All 289 additional selected records passed local stable replay.
No rejected record remains in the selected cover; no uncovered rectangle.
An independent coordinate-compressed integer difference-array calculation
found all 10,578 elementary open cells covered, with minimum multiplicity 1.
The finite closed rectangle union also covers the boundary.

## Production gate

r79-slab0-delta.json.gz.b64 is a lossless delta against the original R51
artifact. r79_packed.py checks the source, delta and decoded hashes,
exact root, configuration and coverage. Run 49776659784 replays every
selected record in four pinned parallel jobs; merging requires each
record index exactly once.

Decoded SHA256:
2f2768ba11f9e56959143d507186e89eefabc78d57d5769241bd725b7cc25e3f

Delta SHA256:
6badfa5b82f896d3c89df7befde9c0ea0e11e3b8a38b1b605b0652a4da292b00

R47 consumes the R79 merged artifact only after successful full replay.
Slab 1 and the final full global replay, analytic audit and human review
remain outstanding. Local closure is not a global .526 proof.
