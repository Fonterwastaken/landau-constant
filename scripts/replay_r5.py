#!/usr/bin/env python3
"""Replay saved R5 acceptance decisions; not a replay of the full search tree.
The final directional support calculation uses unbounded Python integers.
The rational sample generation and error budgets are reused from R5.
"""
import gzip
import json
from collections import defaultdict
from fractions import Fraction as Q
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'research'))
from c57b_r5 import setup, ce, T, vol

def check(box, rows, threshold):
    assert all(lo <= hi for lo, hi in box)
    return all(sum((lo if w >= 0 else hi) * w
                   for (lo, hi), w in zip(box, row)) > threshold
               for row in rows)

def main():
    data = ROOT / 'research' / 'c57b_r5_focus_frontier.json.gz'
    with gzip.open(data, 'rt') as f:
        d = json.load(f)
    D, K = d['D'], d['K']
    assert D == 245760 and K == [3,4,4,5,5,6,6,7,7,8,8]
    pending, certs = d['pending'], d['certified']
    assert len(pending) == d['result']['pending_count'] == 166426
    assert len(certs) == d['result']['new_certified'] == 7490
    assert sum(map(vol, pending)) == d['result']['pending_volume']
    assert sum(vol(c['box']) for c in certs) == d['result']['certified_volume']
    grouped = defaultdict(list)
    for c in certs:
        box = c['box']
        assert len(box) == len(K)
        assert all(-2*D <= a < b <= 2*D for a,b in box)
        grouped[Q(c['r'])].append(box)
    for r, boxes in sorted(grouped.items()):
        w, gap = setup(max(K), K, r, 48)
        rows = w.T.tolist()
        threshold = ce((Q(13,25)-r+gap)*D*T)+2*D*len(K)
        for box in boxes:
            assert check(box, rows, threshold), (r,box)
        print(f'r={r}: {len(boxes)} / {len(boxes)} passed')
    assert not check([[-1,1]], [[1]], 0)
    assert not check([[0,1]], [[1]], 0)
    assert check([[2,3]], [[1]], 0)
    print('All 7490 saved R5 directional certificates replayed.')
    print('This does not prove root coverage or a universal lower bound.')

if __name__ == '__main__':
    main()
