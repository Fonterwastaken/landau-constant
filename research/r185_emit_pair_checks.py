#!/usr/bin/env python3
"""Emit exact kernel arithmetic obligations for R182.
This does not certify geometric/analytic semantics of the concrete leaves.
The JSON is untrusted; Lean must reduce each check to true.
"""
from fractions import Fraction as Q
import argparse,json
from pathlib import Path

def req(b,msg):
    if not b: raise ValueError(msg)
def rat(x):
    x=Q(x)
    return f"({x.numerator}/{x.denominator})"
def row(d,fields):
    return "⟨"+",".join(rat(d[k]) for k in fields)+"⟩"
def header(name):
    return ["import Landau.ReflectiveProfile","import Landau.ReflectiveScore",
        f"namespace Landau.R185.{name}","open ReflectiveProfile ReflectiveScore",
        "set_option maxHeartbeats 0","set_option maxRecDepth 100000"]
def write(out,name,lines):
    (out/f"{name}.lean").write_text("\n".join(lines+[f"end Landau.R185.{name}"])+"\n")

def main():
    p=argparse.ArgumentParser();p.add_argument("data",type=Path);p.add_argument("out",type=Path)
    a=p.parse_args();d=json.loads(a.data.read_text());a.out.mkdir(parents=True,exist_ok=True)
    channels=d["channels"];req(len(channels)==5,"channel count")
    defs=[]
    for i,c in enumerate(channels):
        x=row(c,["K","top","dmin","hmin","eTop","precision"])
        # The last field is a Nat; do not emit a rational division in it.
        x=x[:x.rfind(",")+1]+str(c["precision"])+"⟩"
        defs.append(f"abbrev channel{i} : Channel := {x}")
    lines=header("Channels")+defs
    for i in range(5):
        lines += [f"theorem channel{i}_checked : checkChannel channel{i} = true := by decide +kernel",
                  f"#print axioms channel{i}_checked"]
    write(a.out,"Channels",lines)
    cells=list(sorted(d["cells"].items()));req(len(cells)==2669,"frozen distinct cell count")
    for start in range(0,len(cells),64):
        name=f"Cells{start:04}";lines=header(name)+defs
        for key,c in cells[start:start+64]:
            ch,idx=key.split(":");n=f"cell_{ch}_{idx}"
            lines += [f"abbrev {n} : Cell := "+row(c,["D","hlo","hhi","v"]),
                      f"theorem {n}_checked : checkCell channel{ch} {n} = true := by decide +kernel",
                      f"#print axioms {n}_checked"]
        write(a.out,name,lines)
    g=d["grid"];T=g["T"];BS=g["BS"];FS=g["FS"];req(T==4096,"grid")
    records=d["records"];req([x["index"] for x in records]==list(range(59,79)),"pair record identity")
    for r in records:
        i=r["index"];s=r["score"];j=s["j"];req(j==1,"ordinary frequency")
        name=f"Score{i}";lines=header(name)
        values=[Q(d["cells"][x[3]]["v"]) for x in r["panels"]]
        req(len(values)==T,"panel count")
        cl,cu,sl,su=g["four"][j-1];w=Q(g["base"],T*FS)
        panels=["⟨"+",".join(map(rat,[v,w,Q(l,j*FS),Q(h,j*FS),Q(m,j*FS),Q(n,j*FS)]))+"⟩"
            for v,l,h,m,n in zip(values,cl,cu,sl,su,strict=True)]
        lines += ["def rows : Array Panel := #[",",\n".join(panels),"]",
                  f"def score : Score {T} where",
                  "  panels := fun i => (rows[i.val]?).getD ⟨0,0,0,0,0,0⟩",
                  f"  root := {rat(s['root'])}",f"  cap := {rat(s['cap'])}",
                  f"theorem rows_size : rows.size = {T} := by decide +kernel",
                  "theorem score_checked : ReflectiveScore.check score = true := by decide +kernel",
                  "#print axioms rows_size","#print axioms score_checked"]
        write(a.out,name,lines)
    print("R185 emitted 5 channel, 2669 cell and 20 score checks in Lean.")
if __name__=="__main__":main()
