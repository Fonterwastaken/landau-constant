import Landau.SpectralAssembly
import Landau.Archive0526.Slab0
import Landau.Archive0526.Slab1
import Landau.Archive0526.Slab2
import Landau.Archive0526.Slab3
import Landau.Archive0526.Slab4
import Landau.Archive0526.Slab5
import Landau.Archive0526.Slab6
import Landau.Archive0526.Slab7
import Landau.Archive0526.Slab8
import Landau.Archive0526.Slab9
import Landau.Archive0526.Slab10
import Landau.Archive0526.Slab11
import Landau.Archive0526.Slab12
import Landau.Archive0526.Slab13
import Landau.Archive0526.Slab14
import Landau.Archive0526.Slab15
import Landau.Archive0526.Slab16
import Landau.Archive0526.Slab17
import Landau.Archive0526.Slab18
import Landau.Archive0526.Slab19
import Landau.Archive0526.Slab20

namespace Landau.Archive0526

open SpectralReduction SpectralCover

/-- All 11,257 archived terminal rectangles, indexed by radial slab. -/
def rects (i : Fin 21) : List Rect :=
  match i.val with
  | 0 => Slab0.rects
  | 1 => Slab1.rects
  | 2 => Slab2.rects
  | 3 => Slab3.rects
  | 4 => Slab4.rects
  | 5 => Slab5.rects
  | 6 => Slab6.rects
  | 7 => Slab7.rects
  | 8 => Slab8.rects
  | 9 => Slab9.rects
  | 10 => Slab10.rects
  | 11 => Slab11.rects
  | 12 => Slab12.rects
  | 13 => Slab13.rects
  | 14 => Slab14.rects
  | 15 => Slab15.rects
  | 16 => Slab16.rects
  | 17 => Slab17.rects
  | 18 => Slab18.rects
  | 19 => Slab19.rects
  | 20 => Slab20.rects
  | _ => []

/-- Every radial root is covered by the actual archived rectangles.
This theorem has no external data, arithmetic, or coverage premises.
It does not establish semantic impossibility of the rectangles. -/
theorem covers_all (i : Fin 21) : Covers (rects i) 0 927 (extent i) := by
  fin_cases i
  · exact Slab0.slab_covered
  · exact Slab1.slab_covered
  · exact Slab2.slab_covered
  · exact Slab3.slab_covered
  · exact Slab4.slab_covered
  · exact Slab5.slab_covered
  · exact Slab6.slab_covered
  · exact Slab7.slab_covered
  · exact Slab8.slab_covered
  · exact Slab9.slab_covered
  · exact Slab10.slab_covered
  · exact Slab11.slab_covered
  · exact Slab12.slab_covered
  · exact Slab13.slab_covered
  · exact Slab14.slab_covered
  · exact Slab15.slab_covered
  · exact Slab16.slab_covered
  · exact Slab17.slab_covered
  · exact Slab18.slab_covered
  · exact Slab19.slab_covered
  · exact Slab20.slab_covered

/-- Assemble the final target with the actual archive; only the analytic
counterexample reduction and semantic exclusion remain as premises. -/
theorem lower_bound_of_semantics
    (Valid : SpectralAssembly.PairData → Prop)
    (hreduce : ∀ f : ℂ → ℂ, Admissible f → ∀ s : ℝ,
      0 < s → s < 1 →
      (¬ ∃ c : ℂ, Metric.ball c (s*radius/2) ⊆ f '' Metric.ball (0 : ℂ) s) →
      ∃ z : SpectralAssembly.PairData, z.Geometry ∧ Valid z)
    (hterminal : ∀ z i b, Valid z → z.Geometry →
      b ∈ rects i → z.InSlab i → z.InRect b → False) :
    SupLowerBound (263/500 : ℝ) :=
  SpectralAssembly.lower_bound_of_terminal_exclusion rects Valid covers_all hreduce hterminal

end Landau.Archive0526
