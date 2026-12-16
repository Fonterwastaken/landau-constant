# R20 — verified global checkpoint

Exact final composite minimum (local exact merge of completed Actions reports):
67582489376021233801421/131072000000000000000000 = 0.5156134748536776...
Conditional on upstream analytical argument, not an end-to-end Lean theorem.
R19 batch (49677129545): 307/307 weak roots improved, all 444 covered,
min .5155113250563542, 148 roots below .516.
R19 common-stage pilot (49677077721): 15/16 improved vs fixed stop.
R19 nonlinear (49677691516): exact replay PASS, local m=3 .525151825,
m=4 .543795281, m=2 .51537 (no gain). No universal PDE result.
R20 adaptive full (49678015034): all eight shards and aggregate PASS,
136 roots improved over merged R19, 299 new scalar witnesses, 51 below .516.
Its minimum still .515511325 due to root 429.
R20 focus (49678620900): exact replay PASS, five new scalar witnesses,
7 direct evaluations; root 429 now .5157175652745337. The earlier DFS
budget was exhausted in the left subtree before evaluating the right;
the new priority queue resolves the unvisited sibling. Root 429 is no
longer the minimum. The new exact global minimum is root 441.
After merge: .5156 zero unresolved; .5157 six (441,443,222,218,217,397);
.5158 19; .5159 35; .516 51; .518 417; .520 432.
JSON pins: R20 global a0e6c4e08296c3a6eda3152d58144c2f35dbdc03c58665e4218c8a0dcad9f6e3;
R20 focus 917756fec4ff2c70dffcca2b0ab2a119d128ea1c8f3b0b2fa891900ea34c3dd2.
R20 merge reproduces the local exact composition. The next solver should
continue the already verified live-leaf trees in lowest-bound-first order,
evaluate both siblings before deeper descent, and target all 51 below .516.
The R20 exploratory goal .516 was not achieved. A8 analytical audit in
R20_ANALYTIC_AUDIT.md and finite-prefix Lean lemma (49678015027 PASS)
strengthen soundness but do not discharge the entire formal proof.
Some archived upstream and R14–R20 certificates remain Actions artifacts
with retention limits; hashes are pinned, permanent archiving still needed.
