# R6 local checkpoint

R4 and R5 were regenerated locally from source. All three canonical sorted frontier lists and certificate lists matched the original files. The 7,490 saved R5 certificates replayed.

R6 (one pass, 12 quadratic constraints, 64 linear constraints, no new splits):
- Original open boxes: 166,426; rejected: 25,900; 135,610 surviving boxes contracted.
- Centered directional certificates: 1,776; shifted centers: 128 / 128 selected.
- Eight selected borderline shifted-center failures: four newly certified by LP dual weights checked using unbounded integers (IDs 161509, 162863, 162296, 160862). No full SDP run.
- All 1,908 certificates replayed locally. 138,618 original boxes unresolved; remaining original root volume 26.80873266600417%. Contracted outer envelopes before geometric acceptance have volume 3.171349550853646% of the root. This is not the fraction of admissible functions or proof completion.
- No new global Landau bound, no extremal characterization, no complete replayable tree, no formal analytic bridge.

Run R5 regeneration, then install requirements-r6.txt and run research/c57b_r6.py --passes 1 --focus 128, research/c57b_r6_dual.py --focus 24, scripts/replay_r6.py. Heuristic ranking can depend on BLAS/solver tie-breaking. All acceptance tests are conservative; a failed reproduction is not a mathematical counterexample. Five new algebraic Lean lemmas are candidates pending the CI build.
