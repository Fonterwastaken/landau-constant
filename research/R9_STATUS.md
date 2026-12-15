# R9: log-moment SDP separation, multi-target scan and analytic bridge

R8 Lean and R5-R8 reproduction passed CI. R9 local run starts from the actual 107,066-cell R8 frontier. The current record in literature remains the reported Uyar preprint 0.515259345954... (5 Dec 2026), pending independent review. No new universal lower bound is claimed.

## Local results

192 rational rank-one log-moment PSD cuts at six radii, 2,519 rejected and 7,261 contracted surviving cells. On the surviving cells one radial scan generated 894 witnesses for radius 0.5153 (including 773 for 0.516, 519 for 0.518, 356 for 0.520, 270 for 0.522 and 180 for 0.525). Each stored clearance was replayed using rational arithmetic and unbounded integer sums. All centers have modulus below 0.052, so zero is a known seed for the entire target disk family.

At target 0.5153, 103,653 cells remain (21.051798755240444% of original ambient box volume). At 0.520, 104,191 remain (21.05180999821759%). No subdivision in this run.

A mixed-radius energy test improved the tail bound at source radius 0.6 on 3,525 of 104,191 cells by at most 0.000026; the median did not change. Four saved margins improved, none crossed any of the seven tested thresholds. Not worth prioritizing.

## Log-moment constraints

For h=log f' with h(0)=h'(0)=0, write h(z)=sum c_j z^j. Nonnegative b(s)-Re h(s exp(i theta)) gives an 8x8 Hermitian Toeplitz PSD matrix with diagonal b and lower diagonals -c_j s^j/2. For any Gaussian integer v, its rank-one test is a necessary inequality. Each c_j is the linear coefficient (j+1)a_(j+1) plus a polynomial correction in the previous coefficients, calculated explicitly through j=7. Enclose these corrections outward using integer interval arithmetic. Eigensolvers only propose witness vectors; all retained cuts are reconstructed rationally. This is a finite SDP outer approximation, not the full high-degree moment SDP.

## Analytic bridge

For a holomorphic nonconstant f on a neighborhood of a closed disk K, its image of the interior U is open and f(K) is compact. If a target open disk D avoids f(boundary K), then D is contained in the disjoint union of f(U) and the complement of f(K). If D meets f(U), connectedness gives D subset f(U). This avoids winding-number formalization for certificates with a known seed. A unit-direction projection bound implies boundary separation. Lean candidate proofs are in Landau/Bridge.lean. CoverProof defines explicit impossible/certified/split/contract nodes; soundness and the final universal implication are separately stated. No actual completed global proof tree is supplied, and the normalization, moment integrals, angular interpolation and arithmetic transfer are not yet proved end-to-end in Lean.

## Reproduce

After R8 reproduction, run c57b_r9.py and c57b_r9_mixed.py. Compare local results with regenerated output; heuristic candidate counts can vary with eigensolver/BLAS. The original frontier archives remain in the downloadable checkpoint. CI must be checked before claiming the new Lean declarations are compiled.
