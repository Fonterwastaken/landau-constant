"""Direct low-moment parameterization at one radius, tested across other radii.
All sample moments exact, grid enclosure outward. This is not a global cover."""
from c57b_r5 import *
from c57b_r3 import add,mul,scale,C,Z,sq as modulus2
import c57b_r4 as old
s=Q(3,4);x=s*s;b=sum(x**j/j for j in range(1,81))+x**81/(81*(1-x));D=old.D
pts=[C(Q(i,3),Q(j,3)) for i in range(-3,4) for j in range(-3,4) if i*i+j*j<=9];boxes=[];n_outside=0
for k in range(21):
 A=s*s/(2*b)*Q(k,20);d=1-A*A;c2=2*b*A/(s*s);a3=c2/3
 for beta in pts:
  B=scale(beta,d);a4=scale(B,2*b/(4*s**3))
  for gamma in pts:
   U=scale(add(scale(gamma,1-modulus2(beta)),scale(mul(beta,beta),-A)),d)
   c4=scale(add(U,C(-A*A)),2*b/s**4);a5=scale(add(c4,C(Q(9,2)*a3*a3)),Q(1,5))
   vals=[a3,*a4,*a5];box=tuple((fl(v*D),ce(v*D)) for v in vals)
   if any(l<r[0] or h>r[1] for (l,h),r in zip(box,old.root)):n_outside+=1;continue
   boxes.append(box+old.root[5:])
a=np.array(boxes,dtype=np.int64);bad=schur(a,D)
with gzip.open(P/'c57b_r5_focus_frontier.json.gz','rt') as f:d=json.load(f)
cert=d['certified'];old_accept=sum(old.certify(tuple(tuple(x) for x in c['box'])) for c in cert)
K=d['K'];verified=0
for r in sorted(set(c['r'] for c in cert)):
 w,gap=setup(max(K),K,Q(r),48);bb=np.array([c['box'] for c in cert if c['r']==r],dtype=np.int64)
 assert np.all(exact_cert(bb,D,Q(r),w,gap));verified+=len(bb)
identity=np.zeros((1,11,2),dtype=np.int64);assert not schur(identity,D)[0]
invalid=identity.copy();invalid[0,1,:]=D;assert schur(invalid,D)[0]
r=Q(3,5);w,gap=setup(8,K,r,48);assert not exact_cert(identity,D,r,w,gap,Q(9,10))[0]
result={'sample_count':21*len(pts)**2,'outside_r4_root':n_outside,'inside_root':len(a),'rejected_cross_radius':int(bad.sum()),'retained_cross_radius':int((~bad).sum()),'new_certificates_replayed':verified,'old_triangle_accept':old_accept,'new_only_vs_old_triangle':verified-old_accept,'negative_tests':3,'note':'single-radius Schur grid is illustrative; retained low moments need not extend to globally admissible functions. Old triangle test is original R4 predicate, not all previous contour techniques.'}
(P/'c57b_r5_moments_results.json').write_text(json.dumps(result,indent=2));print(result)
