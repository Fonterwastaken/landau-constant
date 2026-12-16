import Uniformization.Main
import Mathlib.Analysis.Complex.Liouville

namespace Landau
namespace CoverUniformization

open scoped Manifold ContDiff
open Set

noncomputable abbrev mℂ := modelWithCornersSelf ℂ ℂ

variable {X : Type*} [TopologicalSpace X] [T2Space X] [ConnectedSpace X]
variable [SecondCountableTopology X] [ChartedSpace ℂ X] [IsManifold mℂ 1 X]

/-- Import the pinned upstream proof itself, rather than a proposition
or an assertion that an external workflow succeeded. -/
theorem simply_connected_dichotomy (hX : ¬ CompactSpace X) [SimplyConnectedSpace X] :
    Nonempty (X ≃ₘ⟮mℂ,mℂ⟯ ℂ) ∨
      Nonempty (X ≃ₘ⟮mℂ,mℂ⟯ UpperHalfPlane) :=
  Uniformization.uniformization_of_homTrivial LeanEval.Geometry.phiProvider
    homTrivialSpace_of_simplyConnected hX

/-- A noncompact simply connected Riemann surface with a bounded
nonconstant holomorphic map to the plane cannot uniformize to the
entire plane, by Liouville. This will apply to the universal cover
once its existence and manifold structure are constructed. -/
theorem hyperbolic_uniformization (hX : ¬ CompactSpace X) [SimplyConnectedSpace X]
    (F : X → ℂ) (hF : MDifferentiable mℂ mℂ F)
    (hb : Bornology.IsBounded (range F))
    (hnon : ∃ x y : X, F x ≠ F y) :
    Nonempty (X ≃ₘ⟮mℂ,mℂ⟯ UpperHalfPlane) := by
  rcases simply_connected_dichotomy hX with hplane | h
  · obtain ⟨e⟩ := hplane
    exfalso
    obtain ⟨x,y,hxy⟩ := hnon
    let G : ℂ → ℂ := F ∘ e.symm
    have hG : Differentiable ℂ G :=
      (hF.comp (e.symm.mdifferentiable (by norm_num))).differentiable
    have hbG : Bornology.IsBounded (range G) := hb.subset (by
      rintro z ⟨w,rfl⟩
      exact ⟨e.symm w,rfl⟩)
    have he := hG.apply_eq_apply_of_bounded hbG (e x) (e y)
    apply hxy
    simpa [G,Function.comp_def] using he
  · exact h

end CoverUniformization
end Landau
