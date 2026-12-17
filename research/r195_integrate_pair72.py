#!/usr/bin/env python3
"""Build a single end-to-end canary from two independently replayed archives.
The resulting Lean file checks the actual metric cap and concrete pair
exclusion together. The Python identity checks are not trusted as proofs:
the final theorem explicitly equates the radius, K and cap in Lean.
"""
import argparse,json
from pathlib import Path
from fractions import Fraction as Q
from r168_emit_young_lean import archive,generate
from r189_emit_pair_canary import emit

def req(b,msg):
    if not b: raise ValueError(msg)

def main():
    p=argparse.ArgumentParser()
    p.add_argument("young",type=Path)
    p.add_argument("pairs",type=Path)
    p.add_argument("out",type=Path)
    a=p.parse_args()
    d=json.loads(a.pairs.read_text())
    pair=next(r for r in d["records"] if r["index"]==72)
    req(pair["box"]==[637,695,0,2048] and pair["N"]==256,"frozen pair identity")
    ch=pair["channel"];j=pair["score"]["j"]
    req((ch,j)==(0,1),"selected channel")
    rows=dict(archive())[20]
    r,M,caps=rows[ch]
    req(Q(r)==Q(189,200) and M==18,"radius and M")
    req(Q(caps[j])==Q(pair["score"]["cap"])==Q(1544598889984245519,10**18),"cap identity")
    req(Q(d["channels"][ch]["K"])==Q(r)**2/(4*M),"K identity")
    witnesses=json.loads(a.young.read_text())
    entry=next(x for x in witnesses if x["slab"]==20)
    a.out.parent.mkdir(parents=True,exist_ok=True)
    generate(20,rows,entry["channels"],a.out.parent,selected=(ch,j))
    analytic=(a.out.parent/"Slab20.lean").read_text()
    geometric=emit(d,pair)
    imports=list(dict.fromkeys(l for l in (analytic+"\n"+geometric).splitlines() if l.startswith("import ")))
    def body(s):return "\n".join(l for l in s.splitlines() if not l.startswith("import "))
    final="""
namespace Landau.R195
open Set Metric MeasureTheory intervalIntegral SpectralAssembly SpectralReduction AnalyticBridge

/-- The selected frozen terminal on the SAME global metric, without
an independent energy-cap premise. -/
theorem pair72_exclusion {z : PairData} (M : PairModel z)
    (G : CoherentCover.GlobalData M.metric)
    (hs : z.InSlab 20) (hb : z.InRect R189.Pair72.rect) : False := by
  apply R189.Pair72.conditional_exclusion M hs hb
  intro v hv
  have hr : (R189.Pair72.r:ℝ) = (189/200:ℝ) := by norm_num [R189.Pair72.r]
  have hk : (R189.Pair72.channel.K:ℝ) = (189/200:ℝ)^2/(4*18) := by
    norm_num [R189.Pair72.channel]
  have hc : (R189.Pair72.score.cap:ℝ) = (1544598889984245519/1000000000000000000:ℝ) := by
    norm_num [R189.Pair72.score]
  have he (t : ℝ) : ArchivePhase.original M R189.Pair72.r R189.Pair72.channel.K t =
      ModelEnergyCap.metricEnergy M.metric (189/200) 18 t := by
    simp only [ArchivePhase.original,ModelEnergyCap.metricEnergy,hr,hk,ArchivePolar.polar,circleMap_zero]
  simp_rw [he]
  rw [hc]
  exact GeneratedYoung.Slab20.ordinary_0_1_metric G v hv

#print axioms pair72_exclusion
end Landau.R195
"""
    a.out.write_text("\n".join(imports)+"\n"+body(analytic)+"\n"+body(geometric)+"\n"+final)
    print("R195 emitted a single combined pair72 theorem, without energy-cap premise")
if __name__=="__main__":main()
