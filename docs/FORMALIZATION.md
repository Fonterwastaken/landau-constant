# Formalization ledger — C57b / 263/500

The target is the **supremal** radius statement `Landau.SupLowerBound (263 / 500 : ℝ)`,
not the older attained-radius Target in Statement.lean. See
[PROOF_0526.md](../research/PROOF_0526.md) for the mathematical argument,
[SUBMISSION_0526.md](SUBMISSION_0526.md) for the release dossier.

## Verified receipts

| Component | Evidence | Scope |
| --- | --- | --- |
| Complete numerical archive | [R47](https://github.com/Fonterwastaken/landau-constant/actions/runs/49780405982), [R81](../research/R81_AUDIT.md) | 21 strata; exact numerical replay, not Lean soundness |
| Closed rectangle covers | [R83](https://github.com/Fonterwastaken/landau-constant/actions/runs/49789273991) | Actual archive coordinates, all 21 slabs; no terminal semantics |
| Scalar root reduction and moment duality | [49790734536](https://github.com/Fonterwastaken/landau-constant/actions/runs/49790734536) | Supporting conditional lemmas |
| Uniformization dependency | [R84](https://github.com/Fonterwastaken/landau-constant/actions/runs/49791401074) | External theorem and toolchain compatibility, not integration |
| Clipped cusp energy | [R85](https://github.com/Fonterwastaken/landau-constant/actions/runs/49810048224) | Six theorem dependencies standard; endpoint minimum, positivity and monotonicity |
| Cusp distance and Fourier score | [R86/R87](https://github.com/Fonterwastaken/landau-constant/actions/runs/49816899890) | Kernel-checked generic scalar inequalities |
| Outward profile composition | [R87](https://github.com/Fonterwastaken/landau-constant/actions/runs/49816899890) | Kernel-checked distance and profile transfer |
| Six outer radial infeasibility records and global logical composition | [R88](https://github.com/Fonterwastaken/landau-constant/actions/runs/49840107559) | Exact rational margins; exclusion conditional on sharp pair geometry |
| Integrated archive | R89, Landau/Archive0526.lean | All 21 closed covers materialized from archive; [combined kernel build PASS](https://github.com/Fonterwastaken/landau-constant/actions/runs/49877814171) |

| Opposite-probe geometry and nearest outside-cone point | [R92](https://github.com/Fonterwastaken/landau-constant/actions/runs/49882528092) | Actual omitted-set geometry; linear and sharp radial caps; standard axioms |

| Archived rank-one moment certificates and log caps | [R90](https://github.com/Fonterwastaken/landau-constant/actions/runs/49882276583) | All 48 original rows and 12 real log bounds; three exact rational margins and real transfer, conditional on analytic moment premises |

| Inverse-lift pointwise energy expansion | [R93](https://github.com/Fonterwastaken/landau-constant/actions/runs/49884244114) | Convergent logarithm and geometric series; actual derivatives of powers; no integral interchange yet |
| Positive weighted integrals and coarse Fourier cap | [R94](https://github.com/Fonterwastaken/landau-constant/actions/runs/49884383727) | Weighted domination and zero-mean inequality; exact cap 22 conditional on Fourier coefficient identity |
| Normalized angular pair geometry | [R95](https://github.com/Fonterwastaken/landau-constant/actions/runs/49884294298) | Rotation, actual nearest and outside-cone points, exact archived root parameters |

| Shrunk image, strict cusp radius and exact normalization transfer | [R97](https://github.com/Fonterwastaken/landau-constant/actions/runs/49885390541) | Actual bounded open connected image; strict cusp consequence and scale transfer conditional on density comparison and tau bound |

| Panel integration and Fourier phase maximization | [R98](https://github.com/Fonterwastaken/landau-constant/actions/runs/49885725009) | Actual weighted integrals; conditional on pointwise lower profile and analytic cap |

| Minimum attainment and curvature comparison | [R100](https://github.com/Fonterwastaken/landau-constant/actions/runs/49887274654) | Compact sublevels, Laplacian sign and comparison under actual curvature-limit and boundary premises |

| Disk Schwarz--Pick and inverse density bound | [R96](https://github.com/Fonterwastaken/landau-constant/actions/runs/49887865289) | Actual complex disk maps, explicit automorphisms, derivative inequality and rescaled upper density |
| Actual upstream uniformization and Liouville dichotomy | [R99](https://github.com/Fonterwastaken/landau-constant/actions/runs/49887235026) | Verified pinned import on separate Lean 4.35 branch; simply connected surface with a bounded nonconstant holomorphic map is hyperbolic, no construction of universal cover yet |

| Weighted Young edges and directional Hessian transfer; cover stationarity | [R101/R102 build and axiom output](https://github.com/Fonterwastaken/landau-constant/actions/runs/49889397949) | Both Lean modules built and printed only the three allowed axioms; job failed after Lean on incorrect Python regex namespace, corrected on R101 branch. Majorant and global density premises still require proof. |

| Generic rational score and adaptive witness tree; actual pair metric transport and conditional composition | [R104–R107](https://github.com/Fonterwastaken/landau-constant/actions/runs/49893715638) | Lean build and four axiom audits PASS; remaining metric construction, all actual leaf inputs and complete transcript still unproved. |

| Concrete actual archived pair record and 128 exact panel bounds | [R103](https://github.com/Fonterwastaken/landau-constant/actions/runs/49895036881) | Kernel and axiom audit PASS for rows and concrete exclusion, conditional on actual density, cusp and energy cap. Does not certify remaining archive entries. |

| Generic rational cusp profile checker | [R110](https://github.com/Fonterwastaken/landau-constant/actions/runs/49895027714) | Kernel and axiom audit PASS; arbitrary rational log enclosures and cell values imply an actual energy lower bound given checked channel conditions, distance upper bound and actual density bounds. Actual archive-wide data instantiation remains open. |

| Cauchy inverse Taylor coefficient bound | [R111](https://github.com/Fonterwastaken/landau-constant/actions/runs/49898199530) | Kernel and axiom audit PASS; for any holomorphic map of unit disk into itself the actual Taylor coefficients defined by iterated derivatives have norm at most one. Applied to the same local inverse in a pair model; existence of that model remains a premise. |

| Actual minimum normalization and cusp comparison boundary transfer | [R112](https://github.com/Fonterwastaken/landau-constant/actions/runs/49898207047), [R113](https://github.com/Fonterwastaken/landau-constant/actions/runs/49898214886) | Kernel and axiom audits PASS; normalization including local lifts conditional on RawMetric existence, and cusp comparison conditional on logarithmic lower bound, boundary escape and curvature identity. |

| Integer block accumulation and actual archived pair score | [R114](https://github.com/Fonterwastaken/landau-constant/actions/runs/49902013042) | Kernel and axiom audits PASS; first generated archived score has exact checked arithmetic. This does not establish its panel semantics or the analytic energy cap. |

| Formal inverse jets through degree six | [R115](https://github.com/Fonterwastaken/landau-constant/actions/runs/49903323543) | Kernel and axiom audit PASS; formal power series inversion given the covering series coefficients and substitution identity. Taylor-series identification still needed. |
| Local cusp lift and metric comparison without curvature | [R117](https://github.com/Fonterwastaken/landau-constant/actions/runs/49903330023) | Kernel PASS and local lemma axiom audit PASS. Comparison now needs actual normalized disk lifts, boundary escape and logarithmic lower bound, but no curvature equation. |
| Slab 20 arithmetic | [R118](https://github.com/Fonterwastaken/landau-constant/actions/runs/49902885035) | All four batches (20 actual pair scores) kernel PASS. Panel and energy semantics not implied; remaining 59 probe records still open. |

| Holomorphic log and logarithmic puncture estimate | [R119](https://github.com/Fonterwastaken/landau-constant/actions/runs/49904595009), [R120](https://github.com/Fonterwastaken/landau-constant/actions/runs/49904730331) | Kernel and axiom audits PASS. Density lower bound conditional on actual covering representation; no branch-cut or curvature premise. |
| Actual affine probe coordinate isometry | [R116](https://github.com/Fonterwastaken/landau-constant/actions/runs/49904379152) | Kernel and axiom audit PASS; actual omitted witnesses exist for each affine or constant probe. Archive-wide radius and panel semantics remain open. |

| Angular Cauchy coefficient extraction | [R122](https://github.com/Fonterwastaken/landau-constant/actions/runs/49909125454) | Kernel and axiom audits PASS; actual Taylor coefficient is recovered from the angular integral, and positive powers multiplying a holomorphic function integrate to zero. Real-part rank-one moment and energy inequalities remain to be assembled. |

| Universal-cover uniformization integration | [R109](https://github.com/Fonterwastaken/landau-constant/actions/runs/49909102297) | Kernel and axiom audits PASS on separate Lean 4.35 branch with pinned upstream dependencies. Actual plane-domain disk covering construction and migration to main remain open. |
| Covering density and complete affine normalization | [R121](https://github.com/Fonterwastaken/landau-constant/actions/runs/49909709326) | Kernel and axiom audits PASS; `metricConstruction` derives the analytic bridge from `FamilyConstruction`, and `pointedCover` derives holomorphic lifting from actual topological disk coverings with nonzero derivative. Existence of those coverings for the bounded plane domains is the remaining hypothesis. |

| Actual model panel bounds | [R123](https://github.com/Fonterwastaken/landau-constant/actions/runs/49911805515) | Kernel and axiom audits PASS; endpoint caps, actual stratum density upper bound, clearance and generic cusp-cell soundness, plus scalar projection-root bound. Actual angle/distance intervals, energy caps and full witness-tree export still required. |

| Real-part Fourier moments and coefficient magnitude bound | [R125](https://github.com/Fonterwastaken/landau-constant/actions/runs/49921053835) | Kernel and axiom audits PASS for mode_moments, real_moment and coefficient_cap. The rank-one archived row inequalities and energy cap remain separate. |

| Infinite weighted Fourier tail | [R128](https://github.com/Fonterwastaken/landau-constant/actions/runs/49923440077) | Kernel and axiom audits PASS for reallocate, row_nonpositive and tail_nonpositive, conditional on summability and coefficient projection bounds. Low-to-high cross edges and actual Fourier integration still required. |

| Actual rank-one moment constraints and cover logarithm coefficient caps | [R126](https://github.com/Fonterwastaken/landau-constant/actions/runs/49923584304) | Kernel and axiom audits PASS: rank-one rows, coarse22, cap3/4/5 and logarithmic envelope for a normalized covering with derivative cap. Coherent inverse jets and weighted energy remain. |

| Actual disk covering and metric construction | [R124](https://github.com/Fonterwastaken/landau-constant/actions/runs/49923619696) | PASS on separate Lean 4.35 branch: plane_cover, familyConstruction and metricConstruction with standard axioms only. Main remains 4.34 until compatible integration. |

| Actual weighted inverse energy integral interchange | [R131](https://github.com/Fonterwastaken/landau-constant/actions/runs/49924892022) | Kernel and axiom audits PASS for scalar_integrated and actual_circle: compactness and dominated convergence justify interchange of the scalar power series and weighted integral. Fourier expansion of each integral and sharp caps still required. |

| Coherent covering reduction | [R127](https://github.com/Fonterwastaken/landau-constant/actions/runs/49924871056) | Kernel and axiom audits PASS: normalized global cover, same-cover inverse, derivative envelope, reduction and conditional lower bound. FamilyConstruction and TerminalObligation are the remaining premises of CoherentCover.lower_bound. |

| Adaptive archive witness trees and adjacent half-profile scores | [R130](https://github.com/Fonterwastaken/landau-constant/actions/runs/49924877232) | Kernel and axiom audits PASS for excludes_scores and HalfScores.sound. Actual transcript data and panel/energy premises still required. |

| Mixed low/high Fourier edge accounting | [R133](https://github.com/Fonterwastaken/landau-constant/actions/runs/49925612038) | Kernel and axiom audits PASS for high_edge, row_high_nonpositive and finite_remainder. Every edge with upper index at least seven is included in the reduction to low-degree finite sums, under the stated summability and projection bounds. |

| Unified unconditional metric construction and coherent conditional reduction | [R132](https://github.com/Fonterwastaken/landau-constant/actions/runs/49925339281) | Kernel and axiom audits PASS on pinned Lean 4.35. `ReleaseReduction.conditional_0526` has exactly one mathematical premise, `CoherentCover.TerminalObligation`; the same-cover logarithmic caps also pass. No unconditional terminal exclusion follows from this alone. |

| Actual polar archive geometry and panel transfer | [R134](https://github.com/Fonterwastaken/landau-constant/actions/runs/49927947734) | Kernel and axiom audits PASS for distance_sq, second_polar and cell_from_polar. The same actual omitted point is retained; certified outward cosine and distance intervals, panel weights and transcript data remain necessary. |

| Certified rational trigonometric endpoints | [R129](https://github.com/Fonterwastaken/landau-constant/actions/runs/49927638274) | Kernel and axiom audits PASS for rational_error, grid_error and checkGrid_sound. First-quadrant endpoint error at most 10^-15; full-grid reduction and concrete table checks remain. |

## Remaining dependencies of the final theorem

**Current release target (R132):** prove `CoherentCover.TerminalObligation` on the actual coherent cover model, then instantiate `ReleaseReduction.conditional_0526`. The construction of the metric is already discharged on the pinned 4.35 branch. The outstanding work is analytic inverse jets (R135–R137), actual weighted Fourier expansion and sharp caps, checked transcendental/panel data and every terminal transcript. R133 already provides mixed-edge tail reduction conditional on summability and projection bounds. The legacy 4.34 main branch and 4.35 release branch must be unified and audited before publication.


- A. Build the covering disk and local inverse for a bounded plane domain using
  the pinned uniformization dependency; transport Schwarz--Pick and curvature
  normalization. Prove density blow-up and curvature limits for the concrete densities. R100 proves minimum attainment and comparison conditional on boundary escape and curvature limits. The
  R84 independent build does not prove these transfers. R97 proves the exact image-domain and scaling steps; R99 proves the actual upstream import and exclusion of the plane by Liouville on a separate 4.35 branch. R96 proves the required Schwarz--Pick derivative bound and disk upper density. The universal cover construction and descent remain.
- B. Derive the inverse Taylor and Fourier coefficient identities from actual analytic hypotheses. R93 proves the pointwise energy series; the interchange with integration and coefficient expansion remain. R90 proves the actual rational moment certificates and conditional transfer; derive their analytic row constraints and coarse cap from holomorphic data. Integrate
  tail absorption and directional Hessian inequalities. R101 proves the weighted edge and scalar directional inequality; R102 proves the stationary covering derivative conditional on the global density inequality. The scalar supporting
  lemmas do not yet provide the analytic origin of the bounds.
- C. Certify the rounding operations and trigonometric/log/cusp tables, then
  verify the numerical terminal records and the full conditional witness
  quantifier tree in Lean. R89 integrates and proves the archived covers, not exclusions. R92 proves the radial pair caps given an open normalized domain and a nearest-radius lower bound. R98 proves the panel integration and phase maximization bridge; R86/R87 address
  the shared scalar score and profile rules but not yet all their inputs.
- D. For each of the 21 archived slabs link every actual terminal exclusion to
  the real configuration, compose with geometric coverage, then prove the
  global contradiction and limit transfer.

Release condition: `bash scripts/check_final_0526.sh` must succeed at the
actual final commit. The final theorem must be unconditional and have the
exact type, with only standard permitted axioms. A green ordinary build
does not satisfy this condition. No new external submission until then.

## Release acceptance (explicit gate)

The manual `Final 0526 release gate` workflow and the `release-0526` branch trigger `scripts/check_final_0526.sh`. A normal successful module or main build is not sufficient. The gate checks the exact unconditional statement `Landau.landau_ge_0526 : Landau.SupLowerBound (263 / 500 : ℝ)` and the standard axiom allowlist. It does not publish or create a release. Until this gate passes on the exact candidate commit, the status is NO-GO.

R144 and R145 remain experimental branches: actual polar panel and witness semantics and explicit slab-20 witness transcripts, respectively. Their builds/exports have not yet been verified. In particular no new unconditional terminal exclusion is asserted. The remaining analytic cap and transcript semantics are mandatory.

### Verified receipts, 17 December 2026

- R135: Taylor coefficient convolution, series and logarithmic recurrence, kernel and standard axioms PASS (49929826212).
- R138: actual normalized covering phase and logarithm, kernel and standard axioms PASS (49929988994).
- R142: infinite leading diagonal, cross and total sums, kernel and standard axioms PASS (49931454157).
- R145: all five export jobs PASS, 79/79 terminal transcripts, zero unresolved (49933681941). This is untrusted proof data, not a kernel exclusion.
- Final theorem remains open; NO-GO.
- R136: analytic multiplication, composition and formal inverse substitution, kernel and standard axioms PASS (49979974867).
- R141: holomorphic inverse logarithm and exact signed energy moments, kernel and standard axioms PASS (49979989330).
- R145 export logs contain only ordinary Fourier score receipts (8922 attempts) and simple below-nearest-radius receipts (685 attempts); no directional Hessian or half-circle scores. The independent final-tree arithmetic audit subsequently passed in R145 (49980705273); see R146 below.
- R144: actual polar panel, witness-radius and cone semantics, and actual slab-0 record reduction to the explicit integral cap 7/5, kernel and standard axioms PASS (49980004446). The integral cap itself remains an unproved premise of the record exclusion.

### R146 dependency triage — 17 December 2026

- [R140 exact actual Fourier autocorrelation](https://github.com/Fonterwastaken/landau-constant/actions/runs/49980897518), revision `947abdd7a77c7545b584b5039bb6c8d8721b1fd71886e79e1e888438e17a3fcb`: kernel and standard axioms PASS for `QuadraticFourier.absolute`, `series`, `correlation`. Weighted derivative energy and its summation/cap are not implied.
- [R145 independent final transcript arithmetic and structure](https://github.com/Fonterwastaken/landau-constant/actions/runs/49980705273), revision `1379f9c6ea472342595f8833412bd4281f01f93787f2e339b430beada043fd5a`: all five jobs PASS; 79/79 archived records, 8922 ordinary score receipts, 685 radius-below-nearest receipts. Exact numerical caps 20/20 PASS. This is a separate standard-library audit, not a proof of real panel/profile/radius semantics or analytic energy caps.
- R137, R139, R140 weighted and R143 had actual compilation failures. Candidate repairs were committed to their respective experimental branches, without changing theorem statements or weakening axiom checks. They remain unverified until the new jobs finish.
- Next semantic target: Slab 20 only needs the ordinary score and radius-below-nearest leaf classes on the audited final trees. Check outward trig arcs, common cap theorem, and actual profile/radius bounds before generating Lean leaf certificates. Preserve the same omitted-point assignment through every split/product/third-probe choice.
- Integrate passing modules with R132 on the pinned Lean 4.35 release basis; do not identify separate branch successes with a combined build. No unconditional terminal obligation or final theorem yet. Release remains HOLD.

### R153–R158 — first actual pair energy cap (17 December 2026)

- Integrated run 50104074833 failed on the unreachable final tactic in WeightedEnergyForm.derivative_Q, line 65. R153 removed only that tactic (commit f032fc1242262b981c32aa91201e3b4ee4399c656a3d4c459940e5995e186fb3). No linter or axiom check was weakened.
- R152 scalar certificate was independently recalculated with exact Fraction arithmetic. Its upper bound is 54010551799451789564068699941125279384638816232889/38636118763529830400000000000000000000000000000000, approximately 1.3979290241346525 < 699/500 < 7/5. This is conditional on the actual analytic energy reduction; it is not a terminal exclusion in Lean.
- R154 PowerMajorants: candidate analytic convolution majorants for every inverse power, zero lower prefix and exact leading coefficients.
- R155 Pair103Scalar: candidate kernel proof of all four finite remainders and an exact outward log bound using 14 rational square-root comparisons.
- R156 Pair103Energy: candidate transport of actual Fourier tails to those finite remainders.
- R157–R158 Pair103Sum: candidate leading-mode separation, finite outer remainder sum and actual j=1 residual integral cap. The logarithmic term and constant have to be recombined with the actual weighted circle integral and the archive rotation/reflection.
- All new Lean modules are imported by Landau.lean on this experimental branch. The integrated CI requires the R152 Python replay and axiom checks for the new declarations. The latest candidate is not kernel-verified yet. Run 50122065879 was queued when this entry was written.
- Remaining first-record obligations: integrated kernel/axiom PASS; recombine the signed logarithmic moment, exact constant integral and coordinate change; apply PairTerminal103.actual_record_exclusion. Then generalize the caps and actual semantic checkers to all 11,257 records, including directional, half-profile, multi-probe and fine-grid records; instantiate CoherentCover.TerminalObligation. Do not equate complete numerical coverage or separate module builds with this theorem.

Release status: HOLD. No unconditional terminal obligation or final theorem claimed.

### R159–R160 — first coherent terminal exclusion candidate

- R159 Pair103Sum.integral_cap recombines the actual signed logarithmic moment and the constant integral for every unit phase of j=1. The energy continuity premise is supplied by the actual normalized metric.
- R160 Pair103Completion transports the analytic circle integral through the actual archive rotation or reflection by exact periodic change of variables, obtains the actual inverse from CoherentCover.GlobalData using ActualInverseJets.actual, and applies the existing actual-record exclusion. The candidate declaration Pair103Completion.actual_exclusion has no separate analytic cap hypothesis; its model, slab and rectangle assumptions are exactly the intended local terminal assumptions.
- The module is now imported and its cap and exclusion are included in the standard axiom allowlist audit. **No kernel PASS for R153–R160 is known at this checkpoint.** In particular the first local record must not be counted as verified before the integrated build and audit pass. This does not certify Slab 20 or the other archive records.
- Final release gate is unchanged and remains HOLD.

### R161–R166 — positive-weight certificates instead of quadratic optimization

- R161: independent exact rational recalculation of all 20 frozen slab-20 energy bounds with high-edge Young transfer and equal or majorant-ratio low-edge weights. All 20 pass; minimum positive margin is approximately 2.585e-16. The replay is research/r161_slab20_young_caps.py.
- R162: integrated run 50120314200 confirmed that WeightedEnergyForm built after R153, and exposed subsequent errors in InversePowerEnergy and FourierTailInputs. Repaired reported unreachable tactic, coercion, absolute-value parsing and endpoint rewrite failures. These repairs have not yet been accepted by an integrated kernel build.
- R163: independent exact BigInt rational arithmetic on the actual frozen cover.json files for slabs 7--20. Simple fixed/equal Young ratios met 224/280 archived caps; the new positive rational witness search met 280/280. It handled 1120 finite forms, with minimum positive margin greater than 10^-16. Slabs 0--6 are composite R51 archives without the same top-level energy_bounds array; their coarse/fine replay caps are NOT included in this count.
- For symmetric C with nonnegative off-diagonal entries and positive rational v, the full real-box quadratic bound is sum_i max((Cv)_i/v_i,0)*b_i^2. The checker recomputes this bound from data and never assumes that the solver found a maximizer. This can replace the global active-set quadratic optimization proof for the audited caps.
- R164: PositiveYoung.lean contains a candidate generic real-box theorem and finite rational checker; included in Landau.lean and in the integrated standard-axiom audit. It remains unverified. It does not by itself identify C with the actual Fourier remainder.
- R165: fixed the reported Pair103Scalar parser problem and strengthened the negative-row arithmetic tactic. The combined build and audit still need to pass.
- R166: the Python generator and separate data-only replay (no search during replay) reconstruct the forms from the archive and check every positive rational weight and exact upper bound. CI generates and replays all 1120 witnesses, then retains the JSON artifact. Obsolete future runs on the integration branch are coalesced with concurrency; no release check is weakened.
- Remaining analytic work: unify the actual leading and signed cross contributions for j=0,1,2,3, instantiate the finite real-box theorem on the actual mixed-tail remainder and derive the cap inequalities. Then link all panel and witness leaf semantics for the 79 Slab 20 records, the other slab methods, and the final TerminalObligation. The new arithmetic approach has NOT been verified on the R51 composite archives, directional or half-profile constraints.

Release status remains HOLD. No unconditional first terminal kernel proof or final Landau theorem is claimed.

### R167–R176 — ordinary analytic cap integration

Verified CI receipts (not a release PASS):
- R166 run 50124932988 passed the source audit, R152 arithmetic, R161 20-cap replay, R163 280-cap generation and separate 1120-form data-only replay, and uploaded the rational witnesses. The subsequent full kernel build was cancelled by a newer revision; do not report the whole run as successful.
- Run 50123587423 built WeightedEnergyForm, InversePowerEnergy, ActualInverseJets, PowerMajorants and SecondMoment on Lean 4.35. FourierTailInputs still reported three technical errors (unused binder and two changes in addition lemma orientation). R170 repairs those errors; integrated acceptance remains open.
- R174 run 50127562736 successfully ran the generator after the independent replay, emitting 1120 actual-tail and 280 ordinary-cap declarations in 14 modules. Its full Lean verification was cancelled before it began. The source generator is research/r168_emit_young_lean.py.
- R167 ArchiveEnergyTail: candidate generic bridge from the actual mixed Fourier remainder to the same finite matrix and coefficient box as the rational witness; exact checks of both matrix and box are required. The j=0 edge vanishes. R173 explicitly handles the infinitely many powers above the four finite forms via nonpositive remainders.
- R169–R172: candidate exact coefficient gaps two and three, signed leading series, common ordinary energy cap including logarithmic moment and constant integral. R174 instantiates the 280 frozen caps for slabs 7--20. R175 repairs reported PositiveYoung sum/cast elaboration errors, without turning off linters.
- R176 ModelEnergyCap: candidate bridge from each ordinary cap to the coherent actual metric; generated declarations now also include 280 metric-cap instances. The integrated CI requires 1120 actual-tail, 280 ordinary-cap and 280 metric-cap declarations to build and pass the standard axiom allowlist. No new kernel PASS for these candidates is known.
- Remaining: accept all these declarations in one kernel run, extend the actual-circle cap through the archive rotation/reflection for every phase and connect it to all checked panel profiles and fixed witness assignments. Complete Slab 20 (79 records), then all other ordinary/directional/half-profile/fine-grid/R51 composite records. Only then prove CoherentCover.TerminalObligation and pass the unchanged final release gate.

Release status: HOLD. No unconditional first terminal kernel proof, full Slab 20 semantic proof, or new final Landau theorem is claimed.

### R177–R180 — isolated archive geometry and panel semantics

- Branch r177-archive-phase was created at R176 commit 1bcbe3a87210751b072cc9d713da494ae49eac3ec4c67fc2ef2682e43f79233f. Do not cancel the R176 full integration build merely to add new experimental geometry code.
- R177 ArchivePhase.lean is a candidate generic full-period change of variables for rotations and reflections, preserving the norm of the complex phase for every frequency. It converts the maximizing real cosine/sine phase using c-i*s.
- R178 ArchiveOrdinaryLeaf.lean connects the original-circle cap and actual observation continuity to the ordinary Fourier/constant leaf exclusion, with exact rational panel-arc receipts. Its remaining lower-profile premise is explicit.
- R179: independent local Python Fraction recalculation using the original fixed-point cosine formula and the TrigReflection rational Taylor formula. Exact axes plus Taylor: 4096/4096 cosine endpoints, 12288/12288 full trig arcs, 4096/4096 geometry cosine bounds, panel length lower bound PASS. Taylor only failed endpoint containment at 0 and pi, but all 12288 arc enclosures passed even with Taylor only. Rounded direct cos/sin Taylor endpoint enclosures at 10^15 also passed all 12288 arcs. The repository script research/r179_grid_arc_receipts.py uses the original solver's exact endpoint routine and produces reusable rational receipts; its CI execution remains to be verified.
- R180 ArchiveCellReceipt.lean is a candidate universal real-angle interval and rounded-distance checker for a single fixed omitted point, then the actual endpoint pair. Zero profile values use the zero_panel theorem, not an unsound bound on the saturated distance index.
- Slab 20 has 20 pair-only records and 59 witness-dependent records (34 w, 11 c, 14 v). These counts were checked against the frozen cover.json. The next local target is a pair-only record with all checked panel receipts, before composing the 59 witness trees. No complete slab-20 leaf semantic proof is claimed.
- Targeted geometry CI is separate from R176 and audits the named theorems with the same standard axiom allowlist. It must pass before any merge into the integration branch. Remaining concrete obligations include generating/checking the radius, cosine, cusp-cell and score receipts against each actual record, then fixed witness assignments and family minima/maxima.

Release status: HOLD. No unconditional first terminal kernel proof or final Landau theorem claimed.

### R181–R185 — actual pair receipts and independent kernel arithmetic checks

- R176 integration run 50128329965 completed with failure. Reported issues: PositiveYoung nested sum parsing (3 unknown binders), Pair103Scalar.remainder3 arithmetic tactic, two unreachable tactics in FourierTailInputs, unnecessary simpa in LeadingCross. R181 fixed these on r147-integrated-435 (head 88e8faf230abf941e48791df5782348efe75e1560b5bd0423d0bea9f3752bd84); run 50131368350 was still building when checked.
- R180 geometry run 50130733007 passed source audit, R179 grid/arc replay and artifact export, then failed at ArchivePhase. R183 fixes missing AnalyticBridge namespace, deprecated ite lemma names, redundant tactic and explicit real/imaginary phase identities. No linter or axiom requirement is weakened.
- R182/R184: local exact replay of all 20 pair-only records (indices 59--78 of frozen slab-20 cover), reconstructed original fixed-point tables, exact cap ticks and actual rectangle/channel parameters. 81,920/81,920 panel receipts passed; 45,297 positive panels, 2,669 distinct cells (including zero cells), minimum score gap 671729725264479383/2048000000000000000000. All scores use j=1; 19 use channel 0, last uses channel 2. All selected positive panels also passed the full angular interval/period receipt test. Local test did not invoke the original repository solver directly. research/r182_pair_receipts.py in CI additionally compares against each original H.pair vector, pins archive hashes and exports the actual data.
- R184 ArchivePairLeaf: candidate generic composition of two fixed actual omitted points, rational panel receipts, score and ordinary cap. Lower profile premise is derived, not asserted. Specific leaf still requires concrete kernel checks for its geometry/arc receipts, channel and score and the corresponding actual analytic cap.
- R185: research/r185_emit_pair_checks.py emits 5 concrete channel checks, 2669 shared cell checks and 20 score checks, all by kernel decide. Separate geometry/arithmetic CI jobs with fail-fast disabled prevent one frontier blocking the other's verification. No native_decide or added axiom. Both new kernel jobs remain unverified at this checkpoint.
- Next: correct actual CI failures; verify generated concrete interval and panel geometry data in Lean, instantiate the pair leaf theorem for 20 pair records and attach coherent metric caps. Then remaining 59 witness-dependent records and other slab methods. No new terminal is counted as kernel-verified on the strength of the local replay.

Release remains HOLD. No unconditional first actual terminal, complete Slab 20 semantic proof or final Landau theorem claimed.

### R190–R193 — verified dependencies, exact receipt compression and focused repairs

- R189 run 50137236490 reproduced all 20 pair records on CI (20,992 panels, 3,419 shared cells) and emitted the concrete 256-panel record 72. Its build verified ArchivePhase. ArchiveOrdinaryLeaf then failed on the rational/decimal pi literal and an order-preserving rational-to-real cast. R190 explicitly identifies the rational pi lower bound with the proven decimal bound and uses Rat.cast_mono followed by cast normalization. Geometry canary run 50138205596 remains unverified.
- R187 analytic run 50136058897 built ArchiveEnergyTail on the pinned Lean toolchain; it failed in Pair103Scalar (one exact literal normalization) and ArchiveLeading (four coefficient rewrite failures, two redundant tactics, one unused simp argument). R191 fixes these reported issues. Pair103Scalar now uses a separate exact equality for the retained positive row, not normalization of the hypothesis alone. ArchiveLeading explicitly changes X to the TaylorAlgebra.c expression before rewriting. Existing checks and linters are retained.
- R192 independent local Fraction replay of the actual selected coarse pair data: channels 0,2,3 contain respectively 1340,1325,751 positive shared cells, plus one zero per channel. Exact finite-series enclosures can be regenerated at precisions 56,64,56, respectively, instead of 160. All cell values and rounded distances are unchanged. The generator now performs this regeneration, requiring all original channel parameters, caps, cells and values to match. The local calculation was verified; the changed repository generator and subsequent kernel verification remain pending. A skip-ci commit avoids cancelling the in-progress geometry canary.
- R193 applies the same observed coefficient rewrite and pi-literal fixes to the parallel Slab 0 proof path and the ordinary cap generator. These follow-up commits deliberately do not cancel the running R191 build. They have not yet been kernel-checked.
- The full-resolution R187 arithmetic job remains in progress. Do not equate generation, Python replay or a built generic module with a concrete leaf theorem. The concrete canary still requires its analytic cap and all finite geometry checks; all 59 witness-dependent Slab 20 records and the remaining archive semantics are open.

Release remains HOLD. No unconditional terminal or unconditional final lower bound is claimed.
