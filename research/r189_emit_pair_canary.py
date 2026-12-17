#!/usr/bin/env python3
"""R189: emit a concrete pair exclusion with ONLY the original-circle
analytic cap as a premise. All finite data must be checked by Lean.
The first target is frozen archive record 72 (256 panels).
"""
from fractions import Fraction as Q
from pathlib import Path
import argparse,json
from r179_grid_arc_receipts import endpoint
def req(b,msg):
    if not b:raise ValueError(msg)
def rat(x):
    x=Q(x)
    return f"({x.numerator}/{x.denominator})"
def end(t):
    x=endpoint(t)
    return "⟨"+",".join([rat(x["q"]),f"({x['turns']} : ℤ)",str(x["flip"]).lower()]+
                         [rat(x[k]) for k in ("cl","cu","sl","su")])+"⟩"
def cell(x):
    return "⟨"+",".join(rat(x[k]) for k in ("D","hlo","hhi","v"))+"⟩"
def emit(d,rec):
    i=rec["index"];n=rec["N"];T=d["T"];step=T//n;k=rec["channel"];j=rec["score"]["j"]
    req(j==1,"first ordinary Fourier frequency")
    rs,M,caps=d["energy_bounds"][k];s=rec["score"];c=d["channels"][k]
    pr,qr=[Q(v,d["RS"]) for v in rec["radii"]]
    b=rec["box"];chan="⟨"+",".join([rat(c[x]) for x in ("K","top","dmin","hmin","eTop")]+[str(c["precision"])])+"⟩"
    rows=[];panels=[];arcs=[]
    for t,(side,idx,co,key,A,m) in enumerate(rec["panels"]):
        ce=d["cells"][key];v=Q(ce["v"])
        cos=f"⟨{rat(Q(co,d['CS']))},{rat(Q(2*A,T))},({m}:ℤ),{end(A)}⟩"
        rows.append("⟨"+str(side==0).lower()+","+cos+","+cell(ce)+"⟩")
        a=rec["arcs"][t]
        panels.append("⟨"+",".join([rat(v),rat(s["w"])]+[rat(Q(x,d["FS"])) for x in a])+"⟩")
        arcs.append("⟨"+end(j*t*step)+","+end(j*(t+1)*step)+"⟩")
    ns=f"Pair{i}"
    lines=[
        "import Landau.ArchivePairLeaf",
        "import Landau.Archive0526.Slab20",
        "open Set Metric MeasureTheory intervalIntegral",
        "open Landau SpectralAssembly SpectralReduction SpectralCover AnalyticBridge",
        "open ReflectiveProfile ReflectiveScore ArchiveCellReceipt ArchiveOrdinaryLeaf",
        "set_option maxHeartbeats 0","set_option maxRecDepth 100000",
        f"namespace Landau.R189.{ns}",
        f"abbrev rect : Rect := ⟨{','.join(map(str,b))}⟩",
        f"abbrev r : ℚ := {rat(rs)}",
        f"abbrev channel : Channel := {chan}",
        f"abbrev pRadius : ℚ := {rat(pr)}",f"abbrev qRadius : ℚ := {rat(qr)}",
        f"def ticks (k : ℕ) : ℚ := 2*(k:ℚ)/{n}",
        "abbrev zeroCell : Cell := ⟨0,0,0,0⟩",
        f"abbrev dummyEnd : GridPanels.End := {end(0)}",
        "abbrev zeroCos : CosReceipt := ⟨-1,0,0,dummyEnd⟩",
        "structure Row where","  p : Bool","  cosine : CosReceipt","  cell : Cell",
        "def rows : Array Row := #[",",\n".join(rows),"]",
        f"def row (k : Fin {n}) : Row := (rows[k.val]?).getD ⟨false,zeroCos,zeroCell⟩",
        f"def pick (side : Bool) (R : ℚ) (k : Fin {n}) : PointReceipt :=",
        "  ⟨R, (row k).cosine, if (row k).p = side then (row k).cell else zeroCell⟩",
        f"def P : Fin {n} → PointReceipt := pick true pRadius",
        f"def Q : Fin {n} → PointReceipt := pick false qRadius",
        "def panels : Array Panel := #[",",\n".join(panels),"]",
        f"def score : Score {n} := ⟨fun k => (panels[k.val]?).getD ⟨0,0,0,0,0,0⟩,{rat(s['root'])},{rat(s['cap'])}⟩",
        "def arcRows : Array ArcReceipt := #[",",\n".join(arcs),"]",
        f"def arc (k : Fin {n}) : ArcReceipt := (arcRows[k.val]?).getD ⟨dummyEnd,dummyEnd⟩",
        "theorem archive_member : rect ∈ Archive0526.Slab20.rects := by decide +kernel",
        "theorem channel_checked : checkChannel channel = true := by decide +kernel",
        "theorem score_checked : ReflectiveScore.check score = true := by decide +kernel",
        f"theorem p_checked : ∀ k : Fin {n},",
        "    checkPoint r (ticks k.val) (ticks (k.val+1)) (-2*(rect.hu:ℚ)/4096)",
        "      (-2*(rect.hl:ℚ)/4096) channel (P k) = true := by decide +kernel",
        f"theorem q_checked : ∀ k : Fin {n},",
        "    checkPoint r (ticks k.val) (ticks (k.val+1)) (1+2*(rect.hl:ℚ)/4096)",
        "      (1+2*(rect.hu:ℚ)/4096) channel (Q k) = true := by decide +kernel",
        f"theorem values_checked : ∀ k : Fin {n},",
        "    (score.panels k).v ≤ max (P k).cell.v (Q k).cell.v := by decide +kernel",
        f"theorem arcs_checked : ∀ k : Fin {n},",
        "    checkArc 1 (ticks k.val) (ticks (k.val+1)) (score.panels k) (arc k)=true := by decide +kernel",
        f"theorem monotone_ticks : ∀ k < {n}, ticks k ≤ ticks (k+1) := by",
        "  intro k _","  unfold ticks","  push_cast","  linarith",
        f"theorem p_radius (k : Fin {n}) :",
        "    min (upper (20:Fin 21)+2*((rect.du:ℝ)/1000000))",
        "      (PanelGeometry.pCap ((rect.du:ℝ)/1000000)) ≤ ((P k).radiusUpper:ℝ) := by",
        f"  change _ ≤ ({rat(pr)} : ℝ)",
        "  norm_num [upper,PanelGeometry.pCap,radius,kappa,rect]",
        f"theorem q_radius (k : Fin {n}) :",
        "    min (upper (20:Fin 21)) (SpectralInfeasible.qCap ((rect.dl:ℝ)/1000000))",
        "      ≤ ((Q k).radiusUpper:ℝ) := by",
        f"  change _ ≤ ({rat(qr)} : ℝ)",
        "  norm_num [upper,SpectralInfeasible.qCap,radius,kappa,rect]",
        "theorem conditional_exclusion {z : PairData} (M : PairModel z)",
        "    (hs : z.InSlab 20) (hb : z.InRect rect)",
        "    (hcap : ∀ v : ℂ, ‖v‖ ≤ 1 →",
        "      (∫ t in (0:ℝ)..2*Real.pi, ArchivePhase.original M r channel.K t*",
        "        WeightedQuadratic.W 1 v t) ≤ (score.cap:ℝ)) : False := by",
        "  exact ArchivePairLeaf.excludes M 20 rect hs hb r",
        "    (by norm_num [r]) (by norm_num [r,lower]) channel channel_checked",
        "    (by norm_num [channel,r,lower]) (by norm_num [channel,r,lower])",
        "    score score_checked ticks monotone_ticks (by norm_num [ticks])",
        "    P Q p_checked q_checked (by norm_num [rect,radius]) p_radius q_radius",
        "    values_checked 1 (by norm_num) arc arcs_checked hcap",
        "#print axioms conditional_exclusion",
        f"end Landau.R189.{ns}",
    ]
    return "\n".join(lines)+"\n"
def main():
    p=argparse.ArgumentParser()
    p.add_argument("data",type=Path);p.add_argument("out",type=Path)
    p.add_argument("--record",type=int,default=72)
    a=p.parse_args();d=json.loads(a.data.read_text())
    rec=next(x for x in d["records"] if x["index"]==a.record)
    req(rec["N"]<=512,"canary must use compact certificate")
    a.out.write_text(emit(d,rec))
    print("R189 emitted concrete conditional exclusion:",rec["index"],rec["N"],"panels")
if __name__=="__main__":main()
