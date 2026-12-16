import Landau.ArchiveProbes
import Landau.Archive0526

namespace Landau.ArchiveTree

open Set Metric AnalyticBridge SpectralAssembly SpectralReduction ArchiveProbes
open WitnessChecker
noncomputable section

/-- Archive probe keys may depend affinely on the actual counterexample.
Angle constraints are in normalized grid units, so integer split points
encode exact real multiples of pi. -/
inductive Constraint where
  | upper (p : Probe) (t : ℚ)
  | lower (p : Probe) (t : ℚ)

def Constraint.Holds (angle : Probe → ℝ) : Constraint → Prop
  | .upper p t => angle p ≤ (t:ℝ)
  | .lower p t => (t:ℝ) ≤ angle p

abbrev Path := List Constraint

def Realizes (angle : Probe → ℝ) (p : Path) : Prop :=
  ∀ c ∈ p, c.Holds angle

theorem realizes_cons (angle : Probe → ℝ) (p : Path) (c : Constraint)
    (hp : Realizes angle p) (hc : c.Holds angle) : Realizes angle (c::p) := by
  intro d hd
  rcases List.mem_cons.mp hd with h | h
  · simpa [h] using hc
  · exact hp d h

/-- The selected witness point is retained, not merely its angle.
The SAME point must be used for all constraints, distance and density
estimates referring to one probe key in the adaptive transcript. -/
structure Assignment {z : PairData} (M : PairModel z) where
  point : Probe → ℂ
  omitted : ∀ p, point p ∈ M.Uᶜ
  close : ∀ p, dist (point p) (fromArchive M (p.point z)) < radius

def chooseAssignment {z : PairData} (M : PairModel z) : Assignment M := by
  classical
  have hex : ∀ p : Probe, ∃ w ∈ M.Uᶜ, dist w (fromArchive M (p.point z)) < radius := by
    intro p
    exact OmittedGeometry.witness_of_no_disk M.U radius M.no_disk (fromArchive M (p.point z))
  let w : Probe → ℂ := fun p => Classical.choose (hex p)
  exact ⟨w,fun p => (Classical.choose_spec (hex p)).1,
    fun p => (Classical.choose_spec (hex p)).2⟩

def Assignment.angle {z : PairData} {M : PairModel z} (A : Assignment M)
    (T : ℕ) (p : Probe) : ℝ :=
  gridAngle T (toArchive M (A.point p))

theorem Assignment.angle_bounds {z : PairData} {M : PairModel z} (A : Assignment M)
    (T : ℕ) (p : Probe) :
    -(T:ℝ)/2 ≤ A.angle T p ∧ A.angle T p ≤ (T:ℝ)/2 :=
  gridAngle_bounds T _

theorem Assignment.archive_close {z : PairData} {M : PairModel z} (A : Assignment M)
    (p : Probe) :
    dist (toArchive M (A.point p)) (toArchive M (fromArchive M (p.point z))) < radius := by
  rw [ArchiveProbes.distance]
  exact A.close p

/-- The generic tree is polymorphic in the leaf certificate type.
Geometric pruning, weighted Fourier, two-half and Hessian certificates
can share the same exact quantifier rule rather than inventing new
witnesses after observing their angles. -/
inductive Tree (α : Type) where
  | terminal (a : α)
  | split (p : Probe) (t : ℚ) (left right : Tree α)

def check {α : Type} (accept : α → Bool) : Tree α → Bool
  | .terminal a => accept a
  | .split _ _ l r => check accept l && check accept r

def leaves {α : Type} (p : Path) : Tree α → List (Path × α)
  | .terminal a => [(p,a)]
  | .split c t l r =>
    leaves (.upper c t::p) l ++ leaves (.lower c t::p) r

/-- Complete closed binary cover, including every split boundary.
No finite grid discretization of the unknown real witness is assumed. -/
theorem sound {α : Type} (accept : α → Bool) (tr : Tree α)
    (p : Path) (angle : Probe → ℝ) (hp : Realizes angle p)
    (hc : check accept tr = true)
    (hsem : ∀ q a, (q,a) ∈ leaves p tr → Realizes angle q →
      accept a = true → False) : False := by
  induction tr generalizing p with
  | terminal a =>
    exact hsem p a (by simp [leaves]) hp hc
  | split c t l r ihl ihr =>
    have hboth : check accept l = true ∧ check accept r = true := by
      simpa only [check,Bool.and_eq_true] using hc
    rcases le_total (angle c) (t:ℝ) with h | h
    · apply ihl (.upper c t::p) (realizes_cons angle p (.upper c t) hp h) hboth.1
      intro q a hqa hq ha
      exact hsem q a (by simp only [leaves,List.mem_append]; exact Or.inl hqa) hq ha
    · apply ihr (.lower c t::p) (realizes_cons angle p (.lower c t) hp h) hboth.2
      intro q a hqa hq ha
      exact hsem q a (by simp only [leaves,List.mem_append]; exact Or.inr hqa) hq ha

theorem excludes {α : Type} {z : PairData} (M : PairModel z)
    (T : ℕ) (accept : α → Bool) (tr : Tree α) (hc : check accept tr = true)
    (hsem : ∀ A : Assignment M, ∀ q a, (q,a) ∈ leaves [] tr →
      Realizes (A.angle T) q → accept a = true → False) : False := by
  let A := chooseAssignment M
  exact sound accept tr [] (A.angle T) (by simp [Realizes]) hc (hsem A)

/-- Concrete connection to the already verified Fourier and weighted
score checker. The remaining leaf inputs must be derived from the
actual selected points and the archive path. -/
theorem excludes_scores {z : PairData} (M : PairModel z) (T : ℕ)
    (tr : Tree Leaf) (hc : check checkLeaf tr = true)
    (hsem : ∀ A : Assignment M, ∀ q a, (q,a) ∈ leaves [] tr →
      Realizes (A.angle T) q → LeafPremises a) : False :=
  excludes M T checkLeaf tr hc
    (fun A q a hq hr ha => leaf_sound a ha (hsem A q a hq hr))

end
end Landau.ArchiveTree
