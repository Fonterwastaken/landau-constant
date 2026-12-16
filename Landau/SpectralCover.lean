import Landau.Statement

namespace Landau
namespace SpectralCover

/-- Coordinates are exact nonnegative grid ticks. Containment is closed in
both real coordinates, so a coverage proof also covers all boundaries. -/
structure Rect where
  hl : Nat
  hu : Nat
  dl : Nat
  du : Nat
  deriving DecidableEq, Repr

def Rect.Contains (b : Rect) (x y : ℝ) : Prop :=
  (b.hl : ℝ) ≤ x ∧ x ≤ (b.hu : ℝ) ∧
  (b.dl : ℝ) ≤ y ∧ y ≤ (b.du : ℝ)

/-- The scanned radial interval is [0,f] when f is positive. Zero is
the initial marker, not a claim that the boundary point is covered. -/
def Reached (P : ℝ → Prop) (f : Nat) : Prop :=
  ∀ t : ℝ, 0 ≤ t → t ≤ (f : ℝ) → 0 < f → P t

theorem extend_reached {P : ℝ → Prop} {a b c : Nat}
    (ha : Reached P a) (hb : b ≤ a)
    (hc : ∀ t : ℝ, (b : ℝ) ≤ t → t ≤ (c : ℝ) → P t) :
    Reached P (max a c) := by
  intro t ht hmax hpos
  by_cases h : c ≤ a
  · rw [max_eq_left h] at hmax hpos
    exact ha t ht hmax hpos
  · have hac : a ≤ c := le_of_lt (lt_of_not_ge h)
    rw [max_eq_right hac] at hmax
    by_cases hta : t ≤ (a : ℝ) ∧ 0 < a
    · exact ha t ht hta.1 hta.2
    · apply hc t _ hmax
      by_cases hapos : 0 < a
      · have hn : ¬ t ≤ (a : ℝ) := fun h' => hta ⟨h', hapos⟩
        have hba : (b : ℝ) ≤ (a : ℝ) := by exact_mod_cast hb
        exact le_trans hba (le_of_lt (lt_of_not_ge hn))
      · have ha0 : a = 0 := by omega
        have hb0 : b = 0 := by omega
        simpa [hb0] using ht

/-- Only use a rectangle if it spans the entire angular strip and
intersects the already reached radial interval. -/
def advance (l u f : Nat) (b : Rect) : Nat :=
  if b.hl ≤ l ∧ u ≤ b.hu ∧ b.dl ≤ f then max f b.du else f

theorem advance_sound {P : ℝ → Prop} (l u f : Nat) (b : Rect) (x : ℝ)
    (hl : (l : ℝ) ≤ x) (hu : x ≤ (u : ℝ))
    (hf : Reached P f) (hb : ∀ t : ℝ, b.Contains x t → P t) :
    Reached P (advance l u f b) := by
  unfold advance
  split
  next h =>
    apply extend_reached hf h.2.2
    intro t ht htop
    have hbl : (b.hl : ℝ) ≤ (l : ℝ) := by exact_mod_cast h.1
    have hbu : (u : ℝ) ≤ (b.hu : ℝ) := by exact_mod_cast h.2.1
    exact hb t ⟨le_trans hbl hl, le_trans hu hbu, ht, htop⟩
  next _ => exact hf

/-- This recursion deliberately has no sorting hypothesis. Sorting can
help the search find a covering chain but cannot affect its soundness. -/
theorem scan_sound {P : ℝ → Prop} (rs : List Rect) (l u f : Nat) (x : ℝ)
    (hl : (l : ℝ) ≤ x) (hu : x ≤ (u : ℝ))
    (hf : Reached P f)
    (hb : ∀ b ∈ rs, ∀ t : ℝ, b.Contains x t → P t) :
    Reached P (rs.foldl (advance l u) f) := by
  induction rs generalizing f with
  | nil => exact hf
  | cons b bs ih =>
    change Reached P (bs.foldl (advance l u) (advance l u f b))
    apply ih
    · exact advance_sound l u f b x hl hu hf (hb b (by simp))
    · intro q hq t ht
      exact hb q (by simp [hq]) t ht

def Covers (rs : List Rect) (l u D : Nat) : Prop :=
  ∀ x y : ℝ, (l : ℝ) ≤ x → x ≤ (u : ℝ) →
    0 ≤ y → y ≤ (D : ℝ) → ∃ b ∈ rs, b.Contains x y

theorem covers_strip (rs : List Rect) (l u D : Nat)
    (hD : 0 < D) (h : D ≤ rs.foldl (advance l u) 0) :
    Covers rs l u D := by
  intro x y hl hu hy htop
  let P : ℝ → Prop := fun t => ∃ b ∈ rs, b.Contains x t
  have hzero : Reached P 0 := by
    intro t ht hle hp
    omega
  have hb : ∀ b ∈ rs, ∀ t : ℝ, b.Contains x t → P t := by
    intro b hb' t ht
    exact ⟨b, hb', ht⟩
  have hs := scan_sound rs l u 0 x hl hu hzero hb
  have hreach : (D : ℝ) ≤ (rs.foldl (advance l u) 0 : ℕ) := by
    exact_mod_cast h
  exact hs y hy (le_trans htop hreach) (lt_of_lt_of_le hD h)

theorem covers_join {rs : List Rect} {l m u D : Nat}
    (h₁ : Covers rs l m D) (h₂ : Covers rs m u D) :
    Covers rs l u D := by
  intro x y hl hu hy hd
  by_cases h : x ≤ (m : ℝ)
  · exact h₁ x y hl h hy hd
  · exact h₂ x y (le_of_lt (lt_of_not_ge h)) hu hy hd

/-- Geometric coverage is separate from semantic impossibility of every
record. This bridge does not assert either analytic or terminal soundness. -/
theorem excludes_root {rs : List Rect} {l u D : Nat}
    (h : Covers rs l u D) (A : ℝ → ℝ → Prop)
    (hterm : ∀ b ∈ rs, ∀ x y, b.Contains x y → ¬ A x y) :
    ∀ x y : ℝ, (l : ℝ) ≤ x → x ≤ (u : ℝ) → 0 ≤ y →
      y ≤ (D : ℝ) → ¬ A x y := by
  intro x y hl hu hy hd ha
  obtain ⟨b, hb, hxy⟩ := h x y hl hu hy hd
  exact hterm b hb x y hxy ha

end SpectralCover
end Landau
