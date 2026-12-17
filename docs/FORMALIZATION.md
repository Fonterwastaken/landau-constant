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

### R147–R148 integrated work — 17 December 2026

- [Weighted R140](https://github.com/Fonterwastaken/landau-constant/actions/runs/50067509100) passed kernel and axiom checks for `WeightedQuadratic.signed`, `weighted`, and `derivative_X`. This is the verified separate 4.34 build.
- R137 and R139 advanced past positive-factor cancellation and failed at the untyped continuous limit function; explicit typing repairs are now in [R137](https://github.com/Fonterwastaken/landau-constant/actions/runs/50078994534) and [R139](https://github.com/Fonterwastaken/landau-constant/actions/runs/50079002465).
- R143 built the generic GridPanels and ArchiveGrid modules; generated concrete statements failed due to coercion of division instead of a rational quotient. Candidate fix in [R143](https://github.com/Fonterwastaken/landau-constant/actions/runs/50079081989).
- [R147 integrated 4.35 branch](https://github.com/Fonterwastaken/landau-constant/tree/r147-integrated-435) brings the R132 construction and main's later modules together with weighted Fourier and generic grid modules. The dependency revisions and existing source/axiom checks remain pinned.
- R148 adds `WeightedEnergyForm.numerator`, aligning the nonconstant function and derivative Fourier series and deriving weights 1-n²/M and 1-n(n+j)/M without changing the phase. This is a candidate theorem, not yet a verified receipt. [Combined build and axiom audit](https://github.com/Fonterwastaken/landau-constant/actions/runs/50079687718).
- Remaining: specialize the numerator to each actual inverse power, establish absolute summability and low-mode majorants for the tail reduction, assemble sharp channel caps, check actual outward profiles/geometry and all terminal transcripts, then prove TerminalObligation and pass the exact final gate. No unconditional new lower bound or exact-value result is claimed here.

### R149–R150 analytic energy and archive inventory — 17 December 2026

Verified receipts:
- [R137](https://github.com/Fonterwastaken/landau-constant/actions/runs/50078994534): kernel and standard axioms PASS for `SecondMoment.quadratic_cap`.
- [R143](https://github.com/Fonterwastaken/landau-constant/actions/runs/50079081989): generic GridPanels and ArchiveGrid plus all 2049 generated first-quadrant cosine endpoints and geometry bounds, kernel and standard axiom audit PASS on 4.34.
- R139 advanced to ActualInverseJets; the second-coefficient equality and rational-cast elaboration failures were repaired without modifying the statement. [New separate CI](https://github.com/Fonterwastaken/landau-constant/actions/runs/50095947731).
- R147/R148 combined 4.35 build failed at an unused tactic in ActualPair103 and at Fourier numerator elaboration (natural index inference, continuity and integral factor types). Candidate repairs committed.
- R149 adds `InversePowerEnergy.nested` to specialize the weighted numerator to all actual inverse powers, with the original phase and no exchange of nested sums.
- R150 adds `FourierTailInputs.actual_remainder`: candidate derivation of the four R133 summability hypotheses from ordinary and derivative Parseval and Young bounds on the signed edge and both endpoints. These two new modules have NOT yet passed kernel verification. [Combined CI, revision c2821b8c10f92070e1348ec2a797ce2e4860c4450dcf46de78baaa2a3324f455](https://github.com/Fonterwastaken/landau-constant/actions/runs/50097059683).

Full archive inventory from the 21 actual cover.json files: p=744; z=2313; q/p=16; q/c=65; q/w=3213; w=2655; m=72; d=1753; a=26; c=330; f=27; i=6; v=37. Total 11257, matching the frozen manifest. Method counts: r51=7, r46=5, r41=2, r36=7. This counts outer terminal records, not semantic leaf theorems or proof completion. The six i records are radial infeasibility; p/q-p are pair tests; w/v/c/q-w/q-c are witness tests; z/m/a/d use catalog/multi/conditional/direct replay; f invokes the fine-grid replay. All must retain actual witness and panel semantics. Slab 20 ordinary-score-only transcript simplification does not establish that the other slabs avoid directional or half scores.

Release remains HOLD. No unconditional terminal theorem, archive-wide real semantic checker, sharp cap assembly, or integrated PASS at the new revision. The exact-value problem is a separate open research objective.
