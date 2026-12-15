#!/usr/bin/env python3
"""Compare canonical regenerated checkpoint contents with the historical run."""
import gzip, json, hashlib
from pathlib import Path
root = Path(__file__).resolve().parents[1] / 'research'
expected = {
 'c57b_r4_log_frontier.json.gz': (23191, '619495092929de38c0e21deb0bd864770e8bfd4ecc92c4c1b0269e9cc2677a50'),
 'c57b_r5_frontier.json.gz': (137600, '5b363c38ec81ed4227761dd6d231499e817ff723898c2e5141c27f05c46679a8'),
 'c57b_r5_focus_frontier.json.gz': (166426, 'c113618e9548b4a70e8daaa20a23e14a51f43faa4e5eae2e7122870e788c6ca4'),
}
def digest(v):
    return hashlib.sha256(json.dumps(v,sort_keys=True,separators=(',',':')).encode()).hexdigest()
for name,(n,sha) in expected.items():
    with gzip.open(root/name,'rt') as f: d=json.load(f)
    assert len(d['pending'])==n, name
    assert digest(sorted(d['pending']))==sha, name
    if 'focus' in name:
        c=d['certified']
        assert len(c)==7490
        assert digest(sorted(c,key=lambda x:(x['r'],x['box'])))=='595d4291d028c92351c16b91bb6153461b059961ad9054832d547c202278ece3'
    print(name, 'canonical SHA-256 matched')
