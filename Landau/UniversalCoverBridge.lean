import Landau.CoverUniformization
import TauCeti.Geometry.Manifold.Instances.UniversalCover

namespace Landau
namespace UniversalCoverBridge

open scoped Manifold ContDiff
open Set
open TauCeti CoverUniformization

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
variable [IsManifold mℂ 1 X] [LocallyPathConnectedSpace X]
variable [SemilocallySimplyConnectedSpace X] [PathConnectedSpace X]

theorem proj_surjective (x₀ : X) :
    Function.Surjective (UniversalCover.proj : UniversalCover x₀ → X) := by
  apply Set.range_eq_univ.mp
  rw [UniversalCover.range_proj]
  exact pathComponent_eq_univ x₀

/-- Compose two actual external Lean developments: the universal
cover with its pulled-back manifold structure and uniformization.
The Hausdorff and second-countability assumptions remain explicit
until their compatibility lemmas are ported to the same mathlib pin. -/
theorem hyperbolic_cover (x₀ : X)
    [T2Space (UniversalCover x₀)] [SecondCountableTopology (UniversalCover x₀)]
    (hX : ¬ CompactSpace X)
    (F : X → ℂ) (hF : MDifferentiable mℂ mℂ F)
    (hb : Bornology.IsBounded (range F))
    (hnon : ∃ x y : X, F x ≠ F y) :
    Nonempty (UniversalCover x₀ ≃ₘ⟮mℂ,mℂ⟯ UpperHalfPlane) := by
  let P : UniversalCover x₀ → X := UniversalCover.proj
  have hp : Function.Surjective P := proj_surjective x₀
  have hP : ContMDiff mℂ mℂ 1 P := UniversalCover.contMDiff_proj x₀
  have hnc : ¬ CompactSpace (UniversalCover x₀) := by
    intro hc
    letI : CompactSpace (UniversalCover x₀) := hc
    exact hX (hp.compactSpace hP.continuous)
  let G : UniversalCover x₀ → ℂ := F ∘ P
  have hG : MDifferentiable mℂ mℂ G := hF.comp (hP.mdifferentiable (by norm_num))
  have hbG : Bornology.IsBounded (range G) := hb.subset (by
    rintro u ⟨w,rfl⟩
    exact ⟨P w,rfl⟩)
  have hnG : ∃ u v : UniversalCover x₀, G u ≠ G v := by
    obtain ⟨u,v,huv⟩ := hnon
    obtain ⟨w,rfl⟩ := hp u
    obtain ⟨w',rfl⟩ := hp v
    exact ⟨w,w',huv⟩
  exact hyperbolic_uniformization hnc G hG hbG hnG

end UniversalCoverBridge
end Landau
