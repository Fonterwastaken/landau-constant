# C57b — request for external review of the 0.522 certificate

Prepared 16 December 2026 for the maintainers of teorth/optimizationproblems.
The catalog's [PR #934](https://github.com/teorth/optimizationproblems/pull/934)
already proposes the same value by Devin Wright, using a distinct approach.
Do not claim an exclusive record, or claim to have reproduced his certificate.

## Suggested comment on PR #934 (human review required before posting)

For the maintainers and Devin Wright: the separate Fonterwastaken/landau-constant
project has also obtained an author-side computer-assisted certificate for
the proposed bound L >= 261/500 = 0.5220, using Gu's metric reduction,
Toeplitz moment caps, multiple observation radii, harmonics j=0–3 and a
joint witness-angle cover. Rather than open a competing PR for the same
value, I am sharing the material here for possible cross-checking/consolidation.

- [Mathematical argument and reproduction instructions](https://github.com/Fonterwastaken/landau-constant/blob/6b8c70c08c54aba119126b696bdc3ab62f1a7d9654e6a772bc1e5270ca694cda/research/PROOF_0522.md)
- [Archived proof trees and audit manifest](https://github.com/Fonterwastaken/landau-constant/tree/6b8c70c08c54aba119126b696bdc3ab62f1a7d9654e6a772bc1e5270ca694cda/certificates/r28_0522)
- [Original complete replay](https://github.com/Fonterwastaken/landau-constant/actions/runs/49690661987) and [alternate scalar audit](https://github.com/Fonterwastaken/landau-constant/actions/runs/49730749639).

The nine radial strata cover the normalized nearest distance [1,261/250];
the aggregate records 3,249 outer nodes, no open/pending cells, and
2,949,165 scalar interval table entries checked in the alternate audit.
Both checks are automated author-side checks. This is not a replay of
Devin's certificate and is not offered as evidence for removing the
asterisk. Gu and Kawane's upstream methods are credited in the proof.
ChatGPT was used extensively to develop, implement, audit and prepare
this material and this comment; human review of all references and analytic
details has not yet been established. Please treat this as a request for
technical feedback, not a fully reviewed formal catalog submission.
Independent examination is welcome. No end-to-end Lean claim is made.

## Submission status and provenance

The attempted PR comment through the GitHub integration was rejected
(HTTP 403, resource not accessible by integration). It was not posted.
No upstream fork or pull request has been created. The project's contribution
guidelines require human verification of AI-provided references and information.
The contributor should review the proof and links before posting manually.

The original R28 run completed at 2026-12-16 01:44:24 UTC; PR #934 was
opened at 2026-12-16 04:13:37 UTC. These timestamps document the sequence of
public runs and submissions, not priority of mathematical discovery.

If a future result strictly improves the recorded bound, follow upstream
CONTRIBUTING.md: fork current main, append a historical row to constants/57b.md,
update the README cell and top of progress.md, retain other contributors'
rows, mark the proposed value with an asterisk, and disclose AI assistance.
