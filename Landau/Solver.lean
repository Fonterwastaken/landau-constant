import Landau.Circular

namespace Landau
open Set

/-- Abstract leaf certificate semantics. A certificate is meaningful only
when every admissible parameter in its region satisfies the radius predicate. -/
def Certifies {α : Type*} (A S : Set α) (Good : α → ℝ → Prop) (r : ℝ) : Prop :=
  ∀ x ∈ S, x ∈ A → Good x r

/-- Taking the better of two sound certificates for the very same region. -/
theorem certifies_merge {α : Type*} {A S : Set α} {Good : α → ℝ → Prop}
    {r s : ℝ} (hr : Certifies A S Good r) (hs : Certifies A S Good s) :
    Certifies A S Good (max r s) := by
  intro x hx ha
  rcases le_total r s with h | h
  · rw [max_eq_right h]
    exact hs x hx ha
  · rw [max_eq_left h]
    exact hr x hx ha

/-- A split is safe when its children cover every admissible parent point.
The weakest certified child determines a valid bound for the parent. -/
theorem certifies_split {α : Type*} {A S U V : Set α} {Good : α → ℝ → Prop}
    {r s : ℝ} (hmono : ∀ (x : α) {u v : ℝ}, u ≤ v → Good x v → Good x u)
    (hcover : ∀ x ∈ S, x ∈ A → x ∈ U ∪ V)
    (hu : Certifies A U Good r) (hv : Certifies A V Good s) :
    Certifies A S Good (min r s) := by
  intro x hx ha
  rcases hcover x hx ha with hx' | hx'
  · exact hmono x (min_le_left r s) (hu x hx' ha)
  · exact hmono x (min_le_right r s) (hv x hx' ha)

/-- Integrated solver invariant: refining a box cannot destroy an inherited
guarantee, and any stronger child cover can improve it. -/
theorem certifies_refine {α : Type*} {A S U V : Set α} {Good : α → ℝ → Prop}
    {base r s : ℝ} (hmono : ∀ (x : α) {u v : ℝ}, u ≤ v → Good x v → Good x u)
    (hcover : ∀ x ∈ S, x ∈ A → x ∈ U ∪ V)
    (hb : Certifies A S Good base)
    (hu : Certifies A U Good r) (hv : Certifies A V Good s) :
    Certifies A S Good (max base (min r s)) :=
  certifies_merge hb (certifies_split hmono hcover hu hv)

end Landau
