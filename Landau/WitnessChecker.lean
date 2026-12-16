import Landau.ReflectiveScore

namespace Landau
namespace WitnessChecker

open Set MeasureTheory intervalIntegral ReflectiveScore TerminalPanels

abbrev Center := ℚ × ℚ

/-- A constraint refers to the same omitted witness whenever the
center is reused. The selected witness is not re-chosen in a child. -/
inductive Constraint where
  | upper (c : Center) (t : ℚ)
  | lower (c : Center) (t : ℚ)
  deriving Repr

def Constraint.Holds (angle : Center → ℝ) : Constraint → Prop
  | .upper c t => angle c ≤ (t : ℝ)
  | .lower c t => (t : ℝ) ≤ angle c

abbrev Path := List Constraint

def Realizes (angle : Center → ℝ) (p : Path) : Prop :=
  ∀ c ∈ p, c.Holds angle

theorem realizes_cons (angle : Center → ℝ) (p : Path) (c : Constraint)
    (hp : Realizes angle p) (hc : c.Holds angle) : Realizes angle (c::p) := by
  intro d hd
  rcases List.mem_cons.mp hd with h | h
  · simpa [h] using hc
  · exact hp d h

/-- Leaf data are the exact rational Fourier score arrays. The tree
can choose a different second (or third) probe in every first-angle
branch. Choosing the center is part of the untrusted certificate. -/
inductive Mode where
  | fourier
  | weighted

structure Leaf where
  n : ℕ
  score : Score n
  mode : Mode := .fourier

def checkLeaf (a : Leaf) : Bool :=
  match a.mode with
  | .fourier => ReflectiveScore.check a.score
  | .weighted => ReflectiveScore.checkWeighted a.score

inductive Tree where
  | terminal (a : Leaf)
  | split (c : Center) (t : ℚ) (left right : Tree)

/-- Purely computable checking: every terminal has to pass the exact
score test. Splits are covering by order totality, including equality.
There is no search-budget or Python success flag in this datatype. -/
def check : Tree → Bool
  | .terminal a => checkLeaf a
  | .split _ _ l r => check l && check r

def leaves (p : Path) : Tree → List (Path × Leaf)
  | .terminal a => [(p,a)]
  | .split c t l r =>
    leaves (.upper c t :: p) l ++ leaves (.lower c t :: p) r

/-- Nonempty semantics for each visited leaf, stated in terms of actual
analytic integrals and lower profiles, not an asserted exclusion. -/
def FourierPremises (a : Leaf) : Prop :=
  ∃ (u : ℕ → ℝ) (E C S : ℝ → ℝ),
    Continuous E ∧ Continuous C ∧ Continuous S ∧
    (∀ t, (C t)^2+(S t)^2=1) ∧
    (∀ k < a.n, u k ≤ u (k+1)) ∧
    (∀ k < a.n, ∀ t ∈ Icc (u k) (u (k+1)), vals a.score k ≤ E t) ∧
    PanelBounds a.score u C S ∧
    (∀ c s : ℝ, c^2+s^2=1 →
      (∫ t in u 0..u a.n, E t*phaseWeight C S c s t) ≤ (a.score.cap : ℝ))

def WeightedPremises (a : Leaf) : Prop :=
  ∃ (u : ℕ → ℝ) (E W : ℝ → ℝ),
    Continuous E ∧ Continuous W ∧
    (∀ k < a.n, u k ≤ u (k+1)) ∧
    (∀ k < a.n, ∀ t ∈ Icc (u k) (u (k+1)), vals a.score k ≤ E t) ∧
    (∀ t, 0 ≤ W t) ∧
    (∀ i : Fin a.n, ((a.score.panels i).w : ℝ) ≤
      (∫ t in u i.val..u (i.val+1), W t)) ∧
    (∫ t in u 0..u a.n, E t*W t) ≤ (a.score.cap : ℝ)

def LeafPremises (a : Leaf) : Prop :=
  match a.mode with
  | .fourier => FourierPremises a
  | .weighted => WeightedPremises a

theorem leaf_sound (a : Leaf) (ha : checkLeaf a = true)
    (h : LeafPremises a) : False := by
  cases hm : a.mode with
  | fourier =>
    have hc : ReflectiveScore.check a.score = true := by simpa [checkLeaf,hm] using ha
    have hp : FourierPremises a := by simpa [LeafPremises,hm] using h
    obtain ⟨u,E,C,S,hE,hC,hS,htrig,hu,hminor,hb,hcap⟩ := hp
    exact panel_score_sound a.score hc u E C S hE hC hS htrig hu hminor hb hcap
  | weighted =>
    have hc : ReflectiveScore.checkWeighted a.score = true := by simpa [checkLeaf,hm] using ha
    have hp : WeightedPremises a := by simpa [LeafPremises,hm] using h
    obtain ⟨u,E,W,hE,hW,hu,hminor,hpos,hb,hcap⟩ := hp
    exact weighted_sound a.score hc u E W hE hW hu hminor hpos hb hcap

/-- Soundness of the entire adaptive quantifier tree. A genuine witness
assignment must follow some checked path to a leaf. The leaf theorem
then derives a contradiction using actual integrals. -/
theorem sound (tr : Tree) (p : Path) (angle : Center → ℝ)
    (hp : Realizes angle p) (hcheck : check tr = true)
    (hsem : ∀ q a, (q,a) ∈ leaves p tr → Realizes angle q → LeafPremises a) :
    False := by
  induction tr generalizing p with
  | terminal a =>
    exact leaf_sound a hcheck (hsem p a (by simp [leaves]) hp)
  | split c t l r ihl ihr =>
    have hboth : check l = true ∧ check r = true := by
      simpa only [check, Bool.and_eq_true] using hcheck
    rcases le_total (angle c) (t : ℝ) with h | h
    · apply ihl (.upper c t :: p) (realizes_cons angle p (.upper c t) hp h) hboth.1
      intro q a hqa hq
      exact hsem q a (by simp only [leaves,List.mem_append]; exact Or.inl hqa) hq
    · apply ihr (.lower c t :: p) (realizes_cons angle p (.lower c t) hp h) hboth.2
      intro q a hqa hq
      exact hsem q a (by simp only [leaves,List.mem_append]; exact Or.inr hqa) hq

/-- The order of the quantifiers is crucial. Every probe has an omitted
witness; choose one assignment before following the adaptive tree.
This is valid even if later probe centers depend on earlier angles. -/
theorem excludes (tr : Tree) (hcheck : check tr = true)
    (Witness : Center → ℝ → Prop)
    (hexists : ∀ c : Center, ∃ t : ℝ, Witness c t)
    (hsem : ∀ angle : Center → ℝ, (∀ c, Witness c (angle c)) →
      ∀ p a, (p,a) ∈ leaves [] tr → Realizes angle p → LeafPremises a) :
    False := by
  classical
  let angle : Center → ℝ := fun c => Classical.choose (hexists c)
  have hw : ∀ c, Witness c (angle c) := fun c => Classical.choose_spec (hexists c)
  exact sound tr [] angle (by simp [Realizes]) hcheck (hsem angle hw)

end WitnessChecker
end Landau
