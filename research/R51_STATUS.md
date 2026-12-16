# R51: exact union coverage and targeted hard-cell repair

Target: L >= 263/500. No complete global .526 proof is asserted here.

## New completed strata

R46 complementary angular shards for slab 7 both passed full exact replay.
The merged closed root [0,927,0,D] has 1619 nodes and 810 leaves:
352 original-method q, 392 asymmetric z, 35 multi-probe m, 31 p.
R46 slab 10 likewise has two complete replayed shards; their merged tree
has 1249 nodes and 625 leaves (369 q, 222 z, 34 p). The shard boundaries
are [0,463] and [463,927], identical radial interval and energy caps.
Both mergers were structurally checked against the actual downloaded
cover/replay JSON files.

R51 production prepare job 153258386804, run 49749886957, confirmed
complete source coverage for slabs [7,9,10,13,14,15,16,17,18,19,20].
Ten remaining strata: [0,1,2,3,4,5,6,8,11,12].

## Exact union instead of forcing a common binary tree

For any finite collection of certified closed rectangles inside the
root, collect all angular endpoints. On each open strip between
successive endpoints, the active rectangles have constant angular
membership. Sort and merge their closed radial intervals exactly.
The gaps are the complementary intervals of this union. Merge adjacent
strips with identical gaps; all arithmetic is integer. If the gap
list is empty, the union contains the root's interior. Since the union
is finite and closed, it also contains its boundary. Thus this is a
complete coverage test, even when individual proof rectangles overlap.

r51_union.py passed 1000 randomized exact comparisons against brute-force
unit-grid coverage locally and in production prepare. r51_certify.py
rechecks original R36/R41/R46 terminals and the locally found R50/R51
proposals under stable methods, and searches only the complement.
Search-time R48 bounds cannot accept without stable replay. A stopped
search retains its complement. R43 and R39/R47 now support a fully
replayed R51 union certificate; a complete union flag alone cannot
archive the theorem.

The initial local consolidation reduced the 3274 fragmented R50
remaining cells to 135 larger complementary rectangles when all stored
proposals are included. A later snapshot incorporating more R46 shards
and the additional slab 10 proof has 41 broad production-only gap
rectangles, 123 gaps when separately replayed local R50/R51 results are
included, and 124 when partial search proposals are also included.
A count can increase as new certificates carve holes; area decreases.
The local-plus-production remaining area is 55928502 integer grid
area units, versus 257297328 using only production-replayed sources.
Local certificates still require stable production revalidation.

## Additional R51 exact local certificates

31 new rectangles were searched and independently replayed locally in
slabs 8,10,11,12; 0 failed the fresh local replay. Their exact rational
terminal records are in r51-local-proposals.json. R51 production will
treat them as proposals, not trust local PASS flags.

## Targeted minimal-cell exceptions

R44 slab 1 ended with 17 open minimum-size cells, all contained in
[28,29,45630,45649] at T=4096. Split only the nearest-radius stratum
[401/400,201/200] into four closed subintervals of width 1/1600.
Using the original valid observation radii and R40 energy improvement,
a separate local exact checker closed the entire merged box on all four
subintervals, with fresh replay counts 1301,1527,1121,1197.

R44 slab 4 ended with 34 open minimum-size cells, all contained in
[28,29,40713,40759]. Split [101/100,81/80] into four closed subintervals
of width 1/1600. The same rational probe pair
(18331/500000,218141/1000000), (18331/500000,-261859/1000000)
closed the entire merged rectangle on each subinterval. Fresh local
replay counts 1841,1874,2527,2755.

These results cover 51 previously unresolved minimal cells locally.
They do not close either entire stratum: other pending regions remain.
r51_hard.py tests these seeds with the stable R39 fine configuration
(T=8192, DS=131072 and standard scaled observation radii). Its production
runs 49750260812 (slab 1) and 49750607056 (slab 4) are not yet completed.
If a fine replay fails, the corresponding region remains unresolved.

## Release gate

R51 full production search/replay is still active; all ten remaining
strata must close before a global claim. R52 must verify full exact
coverage, all accepted leaves, analytic assumptions, interval rounding,
and a reproducible package. Human review remains outstanding.
