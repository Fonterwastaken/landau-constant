# R26 — independent Toeplitz moment caps integrated with spectral geometry

Target remains .525; no new global theorem until complete cover and replay.
This is a genuine integration of the Uyar/Wikstrom positive moment approach
with Gu/Kawane's inverse-lift weighted hyperbolic energy method, not a claim
of priority for either method.

For a normalized cover F with F'(0)=2 and (1-|z|²)|F'(z)|<=2,
let log(F'/2)=sum l_j z^j. For any n, rotate so l_n>=0 is real,
then average the log over the nth roots of unity. This retains only
degrees nk and preserves Re log <= q(s)=-log(1-s²) on |z|=s.
After changing the angular variable, the real Fourier coefficients
x_k=Re l_(nk) satisfy, for every phase phi,
sum_(k=1)^16 c_k s^(nk) cos(k phi) x_k <= q(s),
where c_k=sum_(j=0)^(16-k) v_j v_(j+k)/sum v_j²,
v_j=(j+1)(17-j). This is obtained by integration against the
nonnegative trigonometric polynomial |sum v_j exp(ij(u-phi))|²
divided by its mean. A real cosine weight can equivalently be
obtained by averaging phases phi and -phi, eliminating imaginary
coefficients. The finite degree means no analytic tail estimate
is necessary for these moments.
The universal box bound |x_k|<=22 follows from the elementary
Fourier coefficient bound 2q(.99)/.99^(16n)<22 for n=3,4,5.
For each n we combine nonnegative rational row weights, leaving
residual vector b = -e_1+sum weight*row. Then
|l_n|=x_1 <= sum weight*q(s)+22*sum |b_k|.
All coefficients cos(k phi) are exact rational Chebyshev polynomials
of the rational cos(phi), all logarithms outward enclosed by R15.
Weights found using floating LP, but independent scalar rational
replay checks 40 rows (13,13,14). No reliance on Uyar's numerical
certificate, radial continuation, or unproved optimization.
Local results:
|l3| < 2.901826906862253 < 2.902
|l4| < 3.978985302966692 < 3.979
|l5| < 4.741089502555145 < 4.742
Retain |l2|<=1. Exact inverse coefficients from Gu yield
|c3|<=1/24, |c4|<=2.902/64,
|c5|<=(7/30+3.979/5)/32,
|c6|<=(5*2.902/12+4.742/6)/64.
Insert these into every R25 spectral cap. Try the more aggressive
M=18 channel at r=.9*A0, with exact positivity/monotonicity check;
skip it if invalid (no proof can use an invalid channel).
R26 repeats the ten closed nearest-point strata of R25, with five
candidate energy channels and a larger finite budget. No inference
from an unfinished or failed slab. Existing R23 conditional .5195
remains the confirmed project baseline until a stronger replay.
