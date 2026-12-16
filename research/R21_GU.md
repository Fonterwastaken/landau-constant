# R21 external comparison and Landau-specific research

## New public claim located December 16
The C57b page now lists Alex Gu, "A lower bound 2581/5000 for Landau's constant",
December 14, 2026, 0.5162, marked with an asterisk (not independently verified).
https://teorth.github.io/optimizationproblems/constants/57b.html
Pinned proof and checker:
https://github.com/FireflySentinel/optimization-constants-llm-experiment/tree/c33f367d893fee0ca3fbead44d3595a2d0b4729c/landau-constant
This is larger than our Uyar-derived R20 and R21 results. Do not call either
a world record. R21 full replay 49679920424: all 444 roots,
33797007895924213732443/65536000000000000000000=.5157014144275546,
50 improved, 284 new exact witnesses, 598 evaluations, 49 below .516.
Conditional on upstream Uyar analysis. R21 target .516 not met.

Gu uses a curvature -1 metric normalized at its minimum to rho(0)=1.
For the inverse lift g on the guaranteed unit disk, g'(0)=1/2,
g''(0)=0. The comparison cusp H(d)=d(1-log d) on d<1 is the same
mechanism as R16 in a different normalization. The new ingredient
is an UPPER bound on weighted circle integrals of
log rho - K(rho²-1), in terms of coefficients of the inverse lift;
the lower envelope from omitted points then forces a contradiction.
This uses global minimum information missing from the R17 linear PDE
comparison. At r=.92,K=r²/120, weights 1+cos(ju-alpha), j=1,2,
Gu's checker proves upper bounds 1.491 and 2.254 and a complete
three-point geometric reduction. We reviewed the written structure,
but have not yet independently checked every estimate.
The R21 Gu wrapper pins the original Git blob, replays all assertions,
then tests R=1.03241,.42,.43 without altering the reference M=1.033
or other inequalities. The existing condition
R+(R-1)(sec(.26)-1)/2<M must hold; it rules out .44 with fixed M.
All variant checks must pass before any new claim. This is a small
parameter refinement of Gu's method, not an independent proof.

## Direct omitted-value moments (independent local lemma)

Let f(0)=0,f'(0)=1,f''(0)=0, (1-|z|²)|f'(z)|<=1 and log f'
=c2 z²+c3 z³+... (locally univalent). Rotate so a proposed omitted
value w has positive modulus r. The rotated coefficients are
c2'=c2 exp(2i theta), c3'=c3 exp(3i theta).
If r is omitted, h(z)=log(1-f(z)/r) exists on D with h(0)=0.
Radial integration gives |f(z)|<=atanh |z|; hence for s<1
q=log(1+atanh(s)/r) bounds Re h on |z|=s.
The nonnegative function q-Re h has positive Toeplitz moments.
The first four coefficients of -h are
1/r, 1/(2r²), c2'/(3r)+1/(3r³),
c3'/(4r)+c2'/(3r²)+1/(4r⁴).
For real rank-one vector v, integrate (q-Re h)|sum v_j exp(iju)|².
The normalized result is q+sum_{k=1}^4 corr_k*s^k*Re(-h_k)/norm²,
where corr_k=sum v_j v_(j+k). It must be nonnegative.
Take s=.98 and v=(-667,-234,0,234,667); norm²=999290 and
corr=(312156,-54756,-312156,-444889). When Re c2'>=.8 and
Re c3'>=-.73, replacing both by their lower bounds increases the
rank-one expression. Exact outward intervals cover r in [.5,.54]
by 400 panels of width .0001. Maximum upper endpoint is
-75573198722052071/10^18 < 0 (local replay PASS).
Thus all those points belong to the image. No assumption of existence
of a radial lift to them. This is a local, sector-specific certificate,
not yet a global improvement. The selected sectors are generally
not the hardest imaginary-axis sectors, so do not equate this with
a .54 theorem. Joint moment constraints for log f' and log(1-f/w)
at higher degree may improve the difficult directions.

## Next higher-leverage direction
Generalize Gu's weights to arbitrary nonnegative trigonometric
polynomials, retain the low inverse coefficients jointly rather than
maximize their contributions independently, and certify global
configuration infeasibility from the resulting moment matrix.
Optimize geometry with adaptive exact interval bounds instead of
manually tuned nine-region polynomials. The original Gu proof and
checker must be credited and verified separately. R21 does not
establish priority for any of the new techniques.

Confirmed run 49681084690 passed original Gu replay and all three variants; best conditional 103243/200000=.516215. Original source SHA256 b4ccc0674842c498b944df5f6f1bb13181a54b7eafbc8c5a8a84f78db746e7b3. Initial wrapper failed because Arb non-dyadic decimal balls do not compare equal; corrected comparison by outward enclosure distance. The omission checker also passed. R22_GU_DIRECT.md describes the stronger .518 test.
