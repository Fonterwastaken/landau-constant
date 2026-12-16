import Landau.SpectralReduction

namespace Landau
namespace SpectralInfeasible

noncomputable section

open SpectralReduction SpectralCover

/-- The sharper radial cap from the opposite-cone geometry. -/
def qCap (d : ℝ) : ℝ := radius + kappa*d*(1-d/radius)-d

theorem qCap_antitone (l d : ℝ) (hl : 0 ≤ l) (hld : l ≤ d) :
    qCap d ≤ qCap l := by
  have hd : 0 ≤ d := le_trans hl hld
  have hs : l^2 ≤ d^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hld) (add_nonneg hd hl)]
  unfold qCap radius kappa
  nlinarith

/-- All six actual outer infeasibility records in the R47 archive.
The remaining terminal tags are not covered by this declaration. -/
def records : List (Fin 21 × Rect) :=
  [(1, ⟨28,29,50649,50671⟩),
   (2, ⟨165,169,48084,48112⟩),
   (2, ⟨161,165,48084,48112⟩),
   (2, ⟨169,171,48084,48112⟩),
   (2, ⟨38,39,48084,48112⟩),
   (2, ⟨41,42,48084,48112⟩)]

/-- Each archived infeasibility record has a strict rational contradiction
with the lower nearest radius, evaluated in the kernel. -/
theorem record_margin (i : Fin 21) (b : Rect)
    (h : (i,b) ∈ records) :
    qCap ((b.dl : ℝ)/1000000) < lower i := by
  simp only [records, List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with h | h | h | h | h | h <;>
    cases h <;> norm_num [qCap, radius, kappa, lower]

/-- Every actual outer i-record excludes its entire closed rectangle,
assuming the sharp pair geometry. No stored terminal success flag or
floating-point inequality is used. -/
theorem record_excludes (i : Fin 21) (b : Rect)
    (hrec : (i,b) ∈ records) (a m d x : ℝ)
    (hnear : lower i ≤ a) (ha : a = m-d)
    (hsharp : m ≤ radius+kappa*d*(1-d/radius))
    (hbox : b.Contains x (1000000*d)) : False := by
  have hl : 0 ≤ (b.dl : ℝ)/1000000 := by positivity
  have hld : (b.dl : ℝ)/1000000 ≤ d := by
    have hh := hbox.2.2.1
    linarith
  have hmono := qCap_antitone _ _ hl hld
  have hmargin := record_margin i b hrec
  have hq : a ≤ qCap d := by unfold qCap; linarith
  linarith

end
end SpectralInfeasible
end Landau
