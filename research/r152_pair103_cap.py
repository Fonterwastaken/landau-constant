#!/usr/bin/env python3
"""Exact scalar upper cap for R103 slab-0 pair (r=9/10, M=22, j=1).

Conditional on the analytic inverse-power expansion and mixed-tail
reduction in PROOF_0526.md. This certifies scalar arithmetic only,
not the analytic premises or a Lean terminal exclusion.

For X_n=r^n [w^n]g^k, X_k=(r/2)^k and X_(k+1)=0. Thus the leading
j=1 edge and log channel vanish. The remainder starts at degree k+2.
The mixed-tail reduction discards rows n>=7 and transfers the edge
(6,7) to degree 6 with weight |1-42/M|*6/(2*7).
For low edges (n,n+1), use weighted Young with ratio B_(n+1)/B_n,
where B_n=r^n [w^n]p^k and p is the nonnegative majorant polynomial.
Each remaining row d_n |X_n|^2 <= max(d_n,0) B_n^2.
Powers k>=5 contribute no positive remainder by the same tail lemma.
The normalized leading term includes K=r^2/(4*M). The elementary
bounds on -log(1-x) and pi yield a fully rational upper comparison.
"""
from fractions import Fraction as Q
from pathlib import Path
import re


def certificate():
    r, M = Q(9, 10), Q(22)
    p = [Q(0), Q(1, 2), Q(0), Q(1, 24), Q(2893, 64000),
         (Q(7, 30) + Q(3966, 5000)) / 32,
         (Q(5, 12) * Q(2893, 1000) + Q(4721, 6000)) / 64]
    poly = [Q(1)] + [Q(0)] * 6
    bounds = []
    for k in range(1, 5):
        poly = [sum((poly[n-i] * p[i] for i in range(1, n+1)), Q(0))
                for n in range(7)]
        B = [r**n * poly[n] for n in range(7)]
        assert B[k] == (r/2)**k and B[k+1] == 0
        row = {n: 1-Q(n*n)/M for n in range(k+2, 7)}
        for n in row:
            w = abs(1-Q(n*(n+1))/M)/2
            if n+1 in row:
                if B[n] and B[n+1]:
                    row[n] += w*B[n+1]/B[n]
                    row[n+1] += w*B[n]/B[n+1]
            elif n == 6:
                row[n] += w*Q(n,n+1)
        bounds.append(sum((max(Q(0), d)*B[n]**2 for n,d in row.items()),Q(0))/k)
    rem = sum(bounds,Q(0))
    x = r*r/4
    assert 0 < x < 1 and 0 < M <= 28
    N = 16
    log_upper = sum((x**n/n for n in range(1,N+1)),Q(0)) + x**(N+1)/((N+1)*(1-x))
    base_upper = log_upper - x/M*((1-x)**(-2)-1)
    mean_upper = base_upper + rem
    assert mean_upper > 0
    integral_upper = 2*Q(22,7)*mean_upper
    assert integral_upper < Q(699,500) < Q(7,5)
    return bounds, rem, integral_upper


def audit_lean_literals(bounds):
    """Regression: compare the independent convolution to ALL frozen Lean caps.
    Catch transcription errors before spending time on a full Lean build.
    This is a source consistency audit, not a proof of the analytic lemmas.
    """
    base = Path(__file__).resolve().parents[1] / "Landau"
    scalar = (base / "Pair103Scalar.lean").read_text()
    energy = (base / "Pair103Energy.lean").read_text()
    expected = [k*b for k,b in enumerate(bounds,1)]
    for k in range(1,4):
        pattern = rf"theorem remainder{k}\b[\s\S]*?≤\s*(\d+/\d+)\s*:= by"
        m = re.search(pattern,scalar)
        assert m and Q(m[1]) == expected[k-1], ("remainder",k,m and m[1],expected[k-1])
        m = re.search(rf"\(h{k}\s*:\s*R{k}\s*≤\s*(\d+/\d+)\)",scalar)
        assert m and Q(m[1]) == expected[k-1], ("arithmetic cap",k,m and m[1],expected[k-1])
        m = re.search(rf"if k={k-1} then\s*(\d+/\d+)",energy)
        assert m and Q(m[1]) == expected[k-1], ("energy cap",k,m and m[1],expected[k-1])
    assert expected[3]==0
    # The weaker log bound used in the actual Lean scalar calculation.
    x=Q(81,400); M=Q(22)
    conservative_mean = Q(226276,1000000)-x/M*((1-x)**-2-1)+sum(bounds)
    m=re.search(r"have hmean : E ≤ \((\d+/\d+) : ℝ\)",scalar)
    assert m and conservative_mean <= Q(m[1]), ("mean cap",conservative_mean,m and m[1])
    assert 2*Q(22,7)*Q(m[1]) < Q(7,5)
    print("R197 cross-check PASS: all nine stored scalar remainder literals and final mean bound agree with independent convolution.")


if __name__ == '__main__':
    bounds, rem, cap = certificate()
    audit_lean_literals(bounds)
    print('Per-power remainder upper bounds:', ', '.join(map(str,bounds)))
    print('Remainder upper:', rem)
    print('Exact integral upper:', cap)
    print('PASS: integral upper < 699/500 < 7/5 (conditional scalar arithmetic)')
