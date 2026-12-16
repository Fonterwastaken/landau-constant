import Landau.SpectralInfeasible

namespace Landau
namespace SpectralAssembly

noncomputable section

open SpectralReduction SpectralCover

/-- The parameter region from which the actual geometric reduction
produces a normalized counterexample. -/
structure PairData where
  a : ℝ
  m : ℝ
  d : ℝ
  h : ℝ
  pi : ℝ

def PairData.Geometry (z : PairData) : Prop :=
  1 ≤ z.a ∧ z.a ≤ radius ∧ z.a = z.m-z.d ∧
  0 ≤ z.d ∧ z.m ≤ radius+kappa*z.d ∧
  0 < z.pi ∧ z.pi ≤ 22/7 ∧
  0 ≤ z.h ∧ z.h ≤ z.pi/2-3/20

def PairData.InSlab (z : PairData) (i : Fin 21) : Prop :=
  lower i ≤ z.a ∧ z.a ≤ upper i

def PairData.InRect (z : PairData) (b : Rect) : Prop :=
  b.Contains (4096*z.h/(2*z.pi)) (1000000*z.d)

/-- All points including the outer boundary are transferred to an
actual record, not just to some continuous approximation of the root.
The archive data must supply the coverage premise. -/
theorem exists_archived_record (rects : Fin 21 → List Rect)
    (hcover : ∀ i, Covers (rects i) 0 927 (extent i))
    (z : PairData) (hz : z.Geometry) :
    ∃ i : Fin 21, ∃ b ∈ rects i, z.InSlab i ∧ z.InRect b := by
  rcases hz with ⟨ha, haR, ham, hd, hm, hp, hpi, hh, hhR⟩
  obtain ⟨i, hi, hi', hx, hx', hy, hy'⟩ :=
    root_of_geometry z.a z.m z.d z.h z.pi ha haR ham hd hm hp hpi hh hhR
  have hx0 : ((0 : ℕ) : ℝ) ≤ 4096*z.h/(2*z.pi) := by simpa using hx
  have hx1 : 4096*z.h/(2*z.pi) ≤ ((927 : ℕ) : ℝ) := by simpa using hx'
  obtain ⟨b, hb, hxy⟩ := hcover i _ _ hx0 hx1 hy hy'
  exact ⟨i, b, hb, ⟨hi, hi'⟩, hxy⟩

/-- The six checked scalar records can be discharged without the
Fourier or witness checker. -/
theorem radial_record_excludes (z : PairData) (hz : z.Geometry)
    (i : Fin 21) (b : Rect) (hrec : (i,b) ∈ SpectralInfeasible.records)
    (hs : z.InSlab i) (hb : z.InRect b)
    (hsharp : z.m ≤ radius+kappa*z.d*(1-z.d/radius)) : False := by
  exact SpectralInfeasible.record_excludes i b hrec z.a z.m z.d
    (4096*z.h/(2*z.pi)) hs.1 hz.2.2.1 hsharp hb

/-- Global logical composition. The mathematical counterexample
reduction, actual archive cover, and semantic terminal proof are
explicit premises. This theorem does not assert those premises. -/
theorem lower_bound_of_terminal_exclusion
    (rects : Fin 21 → List Rect) (Valid : PairData → Prop)
    (hcover : ∀ i, Covers (rects i) 0 927 (extent i))
    (hreduce : ∀ f : ℂ → ℂ, Admissible f → ∀ s : ℝ,
      0 < s → s < 1 →
      (¬ ∃ c : ℂ, Metric.ball c (s*radius/2) ⊆ f '' Metric.ball (0 : ℂ) s) →
      ∃ z : PairData, z.Geometry ∧ Valid z)
    (hterminal : ∀ z i b, Valid z → z.Geometry →
      b ∈ rects i → z.InSlab i → z.InRect b → False) :
    SupLowerBound (263/500 : ℝ) := by
  have ht : SupLowerBound (radius/2) := by
    apply limit_transfer radius (by norm_num [radius])
    intro f hf s hs hs'
    by_contra hn
    obtain ⟨z, hz, hv⟩ := hreduce f hf s hs hs' hn
    obtain ⟨i, b, hb, hi, hrect⟩ := exists_archived_record rects hcover z hz
    exact hterminal z i b hv hz hb hi hrect
  rw [target_eq] at ht
  exact ht

end
end SpectralAssembly
end Landau
