# C57b — Landau constant research

Computational and formal research on the Landau constant (C57b) using Lean 4.

**Current author-side computer-assisted lower bound: L ≥ 263/500 = 0.526.** All 21 radial strata are closed. The final global package contains 11,257 terminal records, with no uncovered rectangles. All 21 fresh numerical replay jobs passed in [R47 run 49780405982](https://github.com/Fonterwastaken/landau-constant/actions/runs/49780405982). The [archive-only recovery](https://github.com/Fonterwastaken/landau-constant/actions/runs/49782797019) corrected an initial non-fast-forward push and permanently stored the [complete certificate](certificates/r47_0526) and [replay provenance](certificates/r47_0526/REPLAY.json).

Read the [mathematical proof and reproducibility instructions](research/PROOF_0526.md). Independent implementations of structural and arithmetic audits checked 123,541 elementary coverage cells, 19,988,685 cusp-table entries and both trigonometric grids. See [R81 audit](research/R81_AUDIT.md). The analytic argument builds on Gu's normalized metric method and Kawane's geometry; independent external review and end-to-end Lean formalization remain outstanding. No claim is made to the exact Landau constant or priority.

**External submission status: HOLD.** See the [submission dossier](docs/SUBMISSION_0526.md) and [current formalization ledger](docs/FORMALIZATION.md). R83 checked all 21 closed rectangle covers in Lean; R84 checked the upstream uniformization dependency independently; R85 energy lemmas passed the kernel and axiom audit. R86/R87 passed the scalar terminal and outward-profile soundness build and axiom audit. R88 passed the six actual radial infeasibility margins and logical assembly, conditional on the sharp pair geometry. R89 materializes all 21 archive covers as importable Lean modules; the integrated kernel build passed. R92 establishes the radial pair caps from the actual omitted-set geometry. R90 kernel-checked all 48 original moment rows, 12 log bounds and three rational dual margins, conditional on the analytic moment constraints. R93–R95 kernel-check the pointwise energy identity, positive weighted integrals/coarse Fourier cap, and actual normalized angular pair geometry. R97 verifies the actual bounded open image and exact radius scaling, conditional on the density estimates. The unconditional final theorem is still absent. The historical checkpoints below are not the current formalization status.

The earlier [0.522 result](research/PROOF_0522.md) and [archived R28/R30 certificate](certificates/r28_0522) remain available for historical reproduction.

## Research checkpoint R5

The historical computational run reports 166,426 unresolved coefficient boxes and 7,490 directional certificates for individual subboxes. The remaining ambient coordinate-box volume is 31.6942%. These figures are not proof completion or the measure of admissible functions. The saved frontier is not a complete replayable proof tree.

## Formal verification

Lean 4 and Mathlib are pinned. Run lake update, lake exe cache get, lake build Landau, and lake env lean scripts/Audit.lean. The initial nine declarations cover elementary interval, perturbation and algebraic facts, not the analytic reductions or global Landau bound. The first nine lemmas passed CI run 49631597170 with only standard Lean axioms. R6 adds five algebraic lemmas, now verified in CI run 49637327775. R7 adds three scalar lemmas verified in CI run 49640075554. R8 adds two algebraic lemmas verified in CI run 49642535861. R9 adds five candidate theorems connecting boundary separation, open mapping and coverage trees; pending compilation.

## Reproduce the computational experiments

Install Python 3.12 and pip install -r requirements.txt. Run:
```sh
python research/c57b_obstruction_certificate.py
python research/c57b_r3.py
python research/c57b_r4_enhanced.py --budget 30000 --log-moments
OPENBLAS_NUM_THREADS=2 python research/c57b_r5.py --depth 3
OPENBLAS_NUM_THREADS=2 python research/c57b_r5_focus.py
python scripts/check_frontier_hashes.py
python scripts/replay_r5.py
```
The original compressed frontier files are not yet committed. The manual Actions workflow "Reproduce R5 checkpoint" regenerates the data, compares canonical hashes with the original and uploads regenerated outputs as artifacts. The exact original data and auxiliary logs remain in the offline checkpoint archive. R5-R8 reproduction passed in Actions run 49642535758.

See research/STATUS.md and docs/FORMALIZATION.md for scope and outstanding obligations. No license for third-party materials is asserted.

## R6 checkpoint

See [R6 status](research/R6_STATUS.md). Local replay: 1,908 new certificates, 25,900 eliminated cells, 138,618 pending. The dual method is LP-based, not a complete SDP or a proof of the global target. CI now runs the R5/R6 reproduction separately from Lean.

## R7 checkpoint

See [R7 status](research/R7_STATUS.md): 6,798 new local certificates, 11,868 eliminated cells, 119,952 pending. A rational real-axis obstruction establishes a limitation of concentric-circle radial tests. Nonradial edge certificates handle a neighborhood of that map but not the full class. No new global lower bound.

## R8 checkpoint

See [R8 status](research/R8_STATUS.md): 192 rank-one PSD witnesses, 11,490 eliminations, 1,396 new local certificates and 107,066 remaining cells in the local experiment. Conditional Parseval tails and adaptive dual contour support. No new global lower bound; R8 CI passed.

## R9 analytic bridge

A seed in the target disk and boundary separation imply disk containment by the open mapping theorem and connectedness. This avoids a winding-number calculation for certificates with a known seed. A proof-tree interface makes every impossible leaf, certified leaf, split and contraction explicit. No completed proof tree or new global bound is asserted.

## R9 checkpoint

See [R9 status](research/R9_STATUS.md): 192 rank-one log-moment cuts, 2,519 eliminated cells, 894 local certificates at 0.5153 and 356 at 0.520. The latter leaves 104,191 unresolved cells. No new universal lower bound. R9 reproduction in CI includes the mixed-radius tail experiment.

R9 also includes a direct global integrated-log functional benchmark at moment degrees 8, 16 and 32. The strongest verified local arithmetic certificate yields J >= -0.341351, not a Landau radius. A separate hash-pinned workflow benchmarks the published Uyar verifier and ranks its 444 leaves (pending CI).

## R10–R13 consolidated status

See [R13 audit ledger](research/R13_AUDIT.md) for frozen inputs, the exact R10 result, known proof obligations and reproduction gates. R11's 17 additional polygon certificates are local, not a universal bound. R12 explores the metric extremal formulation; exact algebra tests passed, not the conjecture. R13 runs a separate structural and signed-scalar replay of the archived R10 tree. Check Actions before asserting completion.

## R14–R15 checkpoint

R14's full composite scalar replay reached 0.5153202118750371 (run 49661391001, job 152960653211). The separate free-normal certificate reached 0.5153500790220726 (run 49661390843); its 48 new witnesses passed scalar replay, with earlier R10/R11 values inherited and separately scalar-checked by the composite replay. Both bounds remain conditional on the upstream analytic argument. R15 provides an independent fixed-triangular-lattice PDE comparison certificate and a general localization bootstrap, not a new universal lower bound. See [R15 status](research/R15_STATUS.md).

### R18 numerical checkpoint

The targeted global search and exact scalar replay (Actions [49675290511](https://github.com/Fonterwastaken/landau-constant/actions/runs/49675290511)) passed: conditional minimum **67554514615522158441699 / 131072000000000000000000 ≈ 0.515400044368913** over all 444 original roots. All 12 previously weak roots closed; 173 remain below 0.5155. This is not an end-to-end Lean theorem. See [final research roadmap](research/FINAL_ROADMAP.md).

### R19–R20 checkpoint

R19 full scalar-replayed cover reached 0.5155113250563542. R20 exact composite of completed global and focused replays reached **67582489376021233801421 / 131072000000000000000000 ≈ 0.5156134748536776**; all 444 roots, 51 below .516. Conditional on the original analytic proof; not an end-to-end Lean theorem. See [R20 status](research/R20_STATUS.md) and [analytical audit](research/R20_ANALYTIC_AUDIT.md). The nonlinear PDE experiment improves two fixed configurations but is not a universal bound.

## Licensing

Original project software and verification code: [Apache-2.0](LICENSE). Original project-authored research text, diagrams, and documentation for which the project controls rights: [CC BY 4.0](CONTENT-LICENSE.md). Third-party works and imported material retain their own licenses and attribution; see [NOTICE](NOTICE). Licensing is not independent validation or a publication-status change.
