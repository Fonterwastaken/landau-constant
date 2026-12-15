# R8 — residual tails and semidefinite separation

R7 Lean and reproduction passed on CI. R8 local experiment starts from the actual 119,952-cell R7 frontier.

## Results (local run; CI pending)

- 192 exact rank-one witnesses of the block PSD inequality for the compressed derivative multiplier, proposed by floating SVD and reconstructed from rational radii and Gaussian integer vectors.
- 11,490 cells rejected and 34,095 surviving cells contracted.
- Same post-contraction cells, same radius grid, same center search: 1 certificate with the unconditional energy bound, 1,388 with the residual Parseval budget. 1,387 new certificates attributable to the comparison. All 1,388 replayed using integer/rational directional support.
- At source radius 0.6 on 107,074 remaining cells: unconditional tail bound 0.016856; conditional median 0.012313.
- Free-normal contour test: four certificates in 128 selected cells; cells 154633 and 156471 verified directly at radius 0.526.
- Adaptive SDP separation on 8 selected cells and 64 radial directions: 234 extra cuts; 49 directions improved beyond the then-current linear relaxation, maximum increase in the certified directional support bound 0.03889639831646729. This is not a disk-radius increase.
- Integrated exact dual nonradial test: 4/8 cells certified at 0.520; 4 still open. Accepted IDs 157480, 159156, 157352, 159028. Saved integer dual weights replayed locally.
- Final pending: 107,066 original cells, 21.48916376827003 percent of initial ambient coordinate-box volume. 1,396 newly certified cells total. No new universal lower bound.

## Mathematical basis

For f(z)=z+sum(a_k z^k), the normalized derivative bound gives sum(k^2 |a_k|^2 s^(2k-2)) <= (1-s^2)^(-2). Subtract the constant term and a lower bound for known low-coefficient energy, then use Cauchy-Schwarz to bound the omitted tail on |z|<=r by the square root of the residual energy times sum(r^(2k)/(k^2 s^(2k-2))) for k>N. All rounding in the implementation is outward, with explicit integer headroom.

For T_s the n x n lower triangular Toeplitz compression of multiplication by f'(s z), its operator norm is at most C=(1-s^2)^(-1) by the Hardy-space multiplier bound. Thus the block matrix with C I on the diagonal and T_s, T_s* off diagonal is PSD. Its rank-one tests give Re(w* T_s v) <= C (||w||^2+||v||^2)/2. SVD is only used to propose v,w; Gaussian integer choices and rational s give exact linear inequalities. LP uses nonnegative rationalized dual weights, checked independently of the optimizer.

The nonlinear log-moment SDP of the original roadmap is not fully solved here. We use a linear block-PSD relaxation of the derivative multiplier with an adaptive finite set of rank-one cuts. No guarantee that the finite outer approximation is tight. The analytic bridge and global partition tree remain unformalized. Volume does not measure proof completion. Heuristic search may vary with BLAS/solver tie-breaking. Reproduction regenerates data, not a byte-identical archive.

## Reproduce

After R7 reproduction, run the four scripts c57b_r8.py, c57b_r8_nonradial.py, c57b_r8_adaptive.py, c57b_r8_dual_contour.py in that order. Exact certificates are checked during execution. The two new Lean lemmas are algebraic only; not a formal proof of the analytic claims.
