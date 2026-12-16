import Landau.AnalyticBridge
import Landau.WitnessChecker

namespace Landau
namespace ReflectiveAssembly

open Set Metric SpectralAssembly SpectralReduction SpectralCover
open AnalyticBridge WitnessChecker

/-- Each archived terminal is either one of the independently verified
radial impossibilities or a reflective witness tree. -/
inductive Certificate where
  | radial
  | witness (tr : Tree)

structure Entry where
  rect : Rect
  certificate : Certificate

def checkEntry (i : Fin 21) (e : Entry) : Bool :=
  match e.certificate with
  | .radial => decide ((i,e.rect) ∈ SpectralInfeasible.records)
  | .witness tr => WitnessChecker.check tr

def checkSlab (i : Fin 21) (es : List Entry) : Bool :=
  es.all (checkEntry i)

theorem checkSlab_entry (i : Fin 21) (es : List Entry)
    (h : checkSlab i es = true) (e : Entry) (he : e ∈ es) :
    checkEntry i e = true := by
  exact List.all_eq_true.mp h e he

/-- Use an actual omitted point of the same normalized domain, not an
angle chosen independently of the domain. Coordinates are in radians. -/
noncomputable def centerPoint (c : Center) : ℂ :=
  (c.1 : ℝ) + (c.2 : ℝ) * Complex.I

def IsWitness {z : PairData} (M : PairModel z) (c : Center) (t : ℝ) : Prop :=
  ∃ w ∈ M.Uᶜ, dist w (centerPoint c) < radius ∧ w.arg = t

theorem witnesses_exist {z : PairData} (M : PairModel z) :
    ∀ c : Center, ∃ t : ℝ, IsWitness M c t := by
  intro c
  obtain ⟨w,hw,hd⟩ :=
    OmittedGeometry.witness_of_no_disk M.U radius M.no_disk (centerPoint c)
  exact ⟨w.arg,w,hw,hd,rfl⟩

/-- The outstanding numerical/analytic leaf input obligations, isolated
from the verified recursive quantifier rule and archive coverage.
In particular, this proposition is not yet a theorem. -/
def LeafInputs (entries : Fin 21 → List Entry) : Prop :=
  ∀ (z : PairData) (M : PairModel z) (i : Fin 21) (e : Entry),
    e ∈ entries i → z.InSlab i → z.InRect e.rect →
    ∀ tr : Tree, e.certificate = .witness tr →
    ∀ angle : Center → ℝ, (∀ c, IsWitness M c (angle c)) →
      ∀ p a, (p,a) ∈ leaves [] tr → Realizes angle p → LeafPremises a

/-- Every checked record is impossible when its actual leaf inputs
have been established. The radial case uses the existing six
kernel-proved infeasibility records; the other case uses the generic
tree and Fourier score theorem, not a bespoke proof per record. -/
theorem entry_excludes (entries : Fin 21 → List Entry)
    (hinputs : LeafInputs entries)
    (z : PairData) (M : PairModel z) (i : Fin 21) (e : Entry)
    (he : e ∈ entries i) (hs : z.InSlab i) (hb : z.InRect e.rect)
    (hc : checkEntry i e = true) : False := by
  cases hcert : e.certificate with
  | radial =>
    have hrec : (i,e.rect) ∈ SpectralInfeasible.records := by
      exact of_decide_eq_true (by simpa [checkEntry,hcert] using hc)
    exact radial_record_excludes z M.geometry i e.rect hrec hs hb M.sharp
  | witness tr =>
    have hcheck : WitnessChecker.check tr = true := by simpa [checkEntry,hcert] using hc
    exact WitnessChecker.excludes tr hcheck (IsWitness M) (witnesses_exist M)
      (hinputs z M i e he hs hb tr hcert)

/-- Exact final composition once the covering construction and actual
checked transcript inputs are supplied. This is intentionally a
conditional theorem, not the release theorem landau_ge_0526. -/
theorem conditional_lower_bound (entries : Fin 21 → List Entry)
    (hcover : ∀ i, Covers ((entries i).map Entry.rect) 0 927 (extent i))
    (hchecked : ∀ i, checkSlab i (entries i) = true)
    (hmetric : MetricConstruction) (hinputs : LeafInputs entries) :
    SupLowerBound (263/500 : ℝ) := by
  apply lower_bound_of_terminal_exclusion
    (fun i => (entries i).map Entry.rect) (fun z => Nonempty (PairModel z)) hcover
    (reduce_counterexample hmetric)
  intro z i b hv _hz hb hs hrect
  obtain ⟨M⟩ := hv
  obtain ⟨e,he,rfl⟩ := List.mem_map.mp hb
  exact entry_excludes entries hinputs z M i e he hs hrect
    (checkSlab_entry i (entries i) (hchecked i) e he)

end ReflectiveAssembly
end Landau
