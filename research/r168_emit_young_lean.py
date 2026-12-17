#!/usr/bin/env python3
"""Emit kernel-checkable Lean declarations from independently replayed Young data.

This generator is untrusted: the emitted check, matrix identities and
coefficient-box comparisons are all obligations of the Lean kernel.
"""
import argparse
import json
from pathlib import Path
from fractions import Fraction as Q
from r163_positive_young_caps import archive, forms, replay, require, check_young, cap_bound, PI


def rat(x):
    x=Q(x)
    return f"({x.numerator} / {x.denominator})"


def vec(xs):
    return "![" + ", ".join(rat(x) for x in xs) + "]"


def mat(xs):
    return "![" + ", ".join(vec(x) for x in xs) + "]"


def generate(slab,rows,data,out,selected=None):
    replay(rows,data)
    lines=["import Landau.ModelEnergyCap",
           "import Mathlib.Analysis.Real.Pi.Bounds",
           "import Landau.ReflectiveProfile",
           f"namespace Landau.GeneratedYoung.Slab{slab:02}",
           "open Set Metric TaylorAlgebra MeasureTheory intervalIntegral",
           "open scoped BigOperators",
           "set_option maxHeartbeats 0",
           "set_option maxRecDepth 100000",
           "noncomputable section"]
    count=0
    cap_count=0
    for ch,((rs,M,caps),record) in enumerate(zip(rows,data,strict=True)):
        r=Q(rs)
        upper_by_j=[[] for _ in range(4)]
        for (k,j,C,b),w in zip(forms(r,M),record["witnesses"],strict=True):
            require(w["k"]==k and w["j"]==j,"form identity")
            if selected is not None and (ch,j)!=selected:
                continue
            v=list(map(Q,w["weights"]))
            upper=check_young(C,b,v)
            upper_by_j[j].append(upper)
            N=len(b)
            A=[[C[i][l] if i!=l else Q(0) for l in range(N)] for i in range(N)]
            name=f"cert_{ch}_{k}_{j}"
            lines += [
                f"def {name} : PositiveYoung.Certificate {N} where",
                f"  d := {vec([C[i][i] for i in range(N)])}",
                f"  A := {mat(A)}",
                f"  b := {vec(b)}",
                f"  v := {vec(v)}",
                f"  cap := {rat(upper)}",
                f"theorem {name}_checked : PositiveYoung.check {name} = true := by decide +kernel",
                f"theorem {name}_actual (g : ℂ → ℂ) (a : ℝ)",
                f"    (ha : ({rat(r)} : ℝ) < a)",
                "    (hg : DifferentiableOn ℂ g (ball 0 a))",
                "    (hp : ∀ i ≤ 6, ‖c g i‖ ≤ PowerMajorants.archiveP i)",
                "    (v : ℂ) (hv : ‖v‖ ≤ 1) :",
                f"    (∑' n : ℕ, InversePowerEnergy.modeTerm g {rat(r)} {M} {j} v {k-1} (n+{k+1})) ≤",
                f"      ({rat(upper)} : ℝ) := by",
                f"  have h := ArchiveEnergyTail.actual_bound g a {rat(r)} {M}",
                f"    (by norm_num) ha (by norm_num) (by norm_num) hg hp {k-1} {j}",
                f"    (by norm_num) v hv {name} {name}_checked",
                f"    (by intro i; fin_cases i <;> norm_num [{name},ArchiveEnergyTail.diag,TailSummation.leftCoeff])",
                f"    (by intro i l; fin_cases i <;> fin_cases l <;>",
                f"      norm_num [{name},ArchiveEnergyTail.offdiag,ArchiveEnergyTail.forward,ArchiveEnergyTail.edgeWeight])",
                f"    (by intro i; fin_cases i <;> norm_num [{name},PowerMajorants.majorant,PowerMajorants.archiveP,Finset.sum_range_succ])",
                f"  simpa [{name}] using h",
                f"#print axioms {name}_actual",
                ""]
            count+=1
        for j in range(4):
            if selected is not None and (ch,j)!=selected:
                continue
            B=upper_by_j[j]
            require(len(B)==4,"four finite powers")
            E=[Q(0)]*4
            E[j]=sum(B[k]/(k+1) for k in range(4))
            mean=cap_bound(r,M,E,j)/(2*PI)
            u=1-r*r/4
            cap=Q(caps[j])
            require(0<=mean and 2*PI*mean<=cap,"ordinary cap arithmetic")
            name=f"ordinary_{ch}_{j}"
            lines += [
                f"theorem {name} (g : ℂ → ℂ) (a : ℝ)",
                f"    (ha : ({rat(r)} : ℝ) < a)",
                "    (hg : DifferentiableOn ℂ g (ball 0 a))",
                "    (hm : MapsTo g (ball 0 a) (ball 0 1)) (hg0 : g 0 = 0)",
                "    (hn : ∀ w ∈ ball (0:ℂ) a, deriv g w ≠ 0)",
                "    (hg1 : c g 1 = 1/2) (hg2 : c g 2 = 0)",
                "    (hp : ∀ i ≤ 6, ‖c g i‖ ≤ PowerMajorants.archiveP i)",
                "    (v : ℂ) (hv : ‖v‖ ≤ 1)",
                f"    (hE : Continuous (ArchiveEnergyCap.energy g {rat(r)} {M})) :",
                f"    (∫ t in (0:ℝ)..2*Real.pi, ArchiveEnergyCap.energy g {rat(r)} {M} t * WeightedQuadratic.W {j} v t) ≤",
                f"      ({rat(cap)} : ℝ) := by",
                f"  let B : Fin 4 → ℝ := {vec(B)}",
                f"  have hTail (k : Fin 4) : (∑' n : ℕ, InversePowerEnergy.modeTerm g {rat(r)} {M} {j} v k.val (n+(k.val+2))) ≤ B k := by",
                "    fin_cases k",
                *[f"    · simpa [B] using cert_{ch}_{k+1}_{j}_actual g a ha hg hp v hv" for k in range(4)],
                f"  have h := ArchiveEnergyCap.ordinary_four g a {rat(r)} {M}",
                f"    (by norm_num) ha (by norm_num) (by norm_num) (by norm_num) hg hm hg0 hn hg1 hg2 hp {j}",
                f"    (by norm_num) v hv hE B hTail",
                f"  have hlog := (ReflectiveProfile.log_bounds 24 ({rat(u)} : ℚ) (by norm_num) (by norm_num)).2",
                "  norm_num [ReflectiveProfile.logHiQ,ReflectiveProfile.logLoQ,ReflectiveProfile.zQ,Finset.sum_range_succ] at hlog",
                f"  have hb : ArchiveEnergyCap.base {rat(r)} {M}+(B 0+B 1/2+B 2/3+B 3/4)+ArchiveEnergyCap.crossCap {rat(r)} {M} {j} ≤ ({rat(mean)} : ℝ) := by",
                "    norm_num [ArchiveEnergyCap.base,ArchiveEnergyCap.crossCap,LeadingEnergy.S,PowerMajorants.archiveP,B]",
                "    linarith only [hlog]",
                f"  have hpi : Real.pi ≤ ({rat(PI)} : ℝ) := by",
                "    calc",
                "      _ ≤ (3.14159265358979323847 : ℝ) := Real.pi_lt_d20.le",
                "      _ = _ := by norm_num",
                "  calc",
                "    _ ≤ _ := h",
                "    _ ≤ _ := mul_le_mul_of_nonneg_left hb (by positivity)",
                f"    _ ≤ 2*({rat(PI)} : ℝ)*({rat(mean)} : ℝ) := by",
                f"      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hpi (by norm_num)) (by norm_num)",
                "    _ ≤ _ := by norm_num",
                f"#print axioms {name}",
                f"theorem {name}_metric {{U : Set ℂ}} {{D : AnalyticBridge.MetricData U}}",
                "    (G : CoherentCover.GlobalData D) (v : ℂ) (hv : ‖v‖ ≤ 1) :",
                f"    (∫ t in (0:ℝ)..2*Real.pi, ModelEnergyCap.metricEnergy D {rat(r)} {M} t * WeightedQuadratic.W {j} v t) ≤",
                f"      ({rat(cap)} : ℝ) :=",
                f"  ModelEnergyCap.actual_circle G {rat(r)} {M} (by norm_num) (by norm_num) {j} {rat(cap)} {name} v hv",
                f"#print axioms {name}_metric",
                ""]
            cap_count+=1
    require(cap_count==(1 if selected is not None else 20),"selected ordinary caps")
    lines += ["end", f"end Landau.GeneratedYoung.Slab{slab:02}"]
    require(count==(4 if selected is not None else 80),"selected finite forms")
    (out/f"Slab{slab:02}.lean").write_text("\n".join(lines)+"\n")
    return count


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("witnesses",type=Path)
    parser.add_argument("out",type=Path)
    args=parser.parse_args()
    data=json.loads(args.witnesses.read_text())
    require(len(data)==14,"all slabs")
    args.out.mkdir(parents=True,exist_ok=True)
    total=0
    for slab,rows in archive():
        entry=data[slab-7]
        require(entry["slab"]==slab,"slab identity")
        total+=generate(slab,rows,entry["channels"],args.out)
    require(total==1120,"all forms")
    print("Emitted 1120 actual-tail and 280 ordinary integral cap declarations in 14 modules.")


if __name__=="__main__":
    main()
