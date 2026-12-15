# R5 research status

The original run reported 23,191 unresolved boxes after R4, 137,600 after the initial R5 phase and 166,426 after selective refinement. The last phase produced 7,490 local directional certificates. The remaining ambient coordinate-box volume was approximately 31.6942 percent. No universal bound of 0.520 was established.

The source of the main R1–R5 pipeline is included. The original compressed frontiers are not yet committed; the reproduction workflow regenerates them, checks canonical SHA-256 digests of the original lists, and then replays the final directional certificates using unbounded integers. Timing and compression metadata are intentionally excluded from canonical digests. The generated data is published as an Actions artifact. Reproduction has not yet been verified on GitHub.

These experiments do not establish completeness of a partition tree, formal soundness of the numerical algorithms or novelty in the literature. The coefficients in R1 were previously attributed to an example of Ali Uyar; source provenance and reuse terms require independent review.
