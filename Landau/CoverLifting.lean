import Landau.CoverDensity
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Normed.Module.Connected

namespace Landau
namespace CoverLifting

open Set Metric Filter
open scoped Topology
noncomputable section

/-- A topological covering of the disk, represented by a holomorphic
function with nonzero derivative. This converts the actual covering
map into the analytic lifting structure; holomorphicity is derived
from the continuous lift using the inverse derivative rule. -/
def pointedCover (U : Set ℂ) (F : ℂ → ℂ) (c : ℂ)
    (hF : DifferentiableOn ℂ F (ball 0 1))
    (hm : MapsTo F (ball 0 1) U) (h0 : F 0 = c)
    (hn : ∀ z ∈ ball (0:ℂ) 1, deriv F z ≠ 0)
    (hcov : IsCoveringMap (fun z : ball (0:ℂ) 1 => (⟨F z,hm z.property⟩ : U))) :
    CoverDensity.PointedCover U c where
  F := F
  diff := hF
  maps := hm
  zero := h0
  nonzero := hn
  lift G b r x y hG hGm hx hy he := by
    classical
    have hr : 0 < r := lt_of_le_of_lt dist_nonneg (mem_ball.mp hx)
    have : ContractibleSpace (ball b r) := Metric.contractibleSpace_ball hr
    have : SimplyConnectedSpace (ball b r) := inferInstance
    have : LocallyPathConnectedSpace (ball b r) := isOpen_ball.locallyPathConnectedSpace
    let H : C(ball b r, U) :=
      ⟨fun z => ⟨G z,hGm z.property⟩, continuous_subtype_mk
        (continuousOn_iff_continuous_domRestrict.mp hG.continuousOn) _⟩
    obtain ⟨L,⟨hL0,hLe⟩,_⟩ := hcov.existsUnique_continuousMap_lifts H
      ⟨x,hx⟩ ⟨y,hy⟩ (Subtype.ext he)
    let g : ℂ → ℂ := fun z => if hz : z ∈ ball b r then (L ⟨z,hz⟩ : ℂ) else 0
    have hgval : ∀ z : ball b r, g z = (L z : ℂ) := by
      intro z
      simp [g,z.property]
    have hgc : ContinuousOn g (ball b r) := by
      rw [continuousOn_iff_continuous_domRestrict]
      convert continuous_subtype_val.comp (map_continuous L) using 1
      ext z
      exact hgval z
    have hgm : MapsTo g (ball b r) (ball 0 1) := by
      intro z hz
      rw [show g z = (L ⟨z,hz⟩ : ℂ) from hgval ⟨z,hz⟩]
      exact (L ⟨z,hz⟩).property
    have heq : EqOn (F ∘ g) G (ball b r) := by
      intro z hz
      have hh := congrArg Subtype.val (congr_fun hLe ⟨z,hz⟩)
      change F (L ⟨z,hz⟩ : ℂ) = G z at hh
      change F (g z) = G z
      rwa [hgval ⟨z,hz⟩]
    refine ⟨g,?_,hgm,?_,heq⟩
    · intro z hz
      have hF' := (hF.differentiableAt (isOpen_ball.mem_nhds (hgm hz))).hasDerivAt
      have hG' := (hG.differentiableAt (isOpen_ball.mem_nhds hz)).hasDerivAt
      have hev : F ∘ g =ᶠ[𝓝 z] G := by
        filter_upwards [isOpen_ball.mem_nhds hz] with w hw
        exact heq hw
      exact (HasDerivAt.of_comp_left ((hgc z hz).continuousAt (isOpen_ball.mem_nhds hz))
        hF' hG' (hn _ (hgm hz)) hev).differentiableAt.differentiableWithinAt
    · rw [hgval ⟨x,hx⟩]
      exact congrArg Subtype.val hL0

end
end CoverLifting
end Landau
