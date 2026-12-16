import Landau.ReflectiveAssembly
import Landau.Archive0526

namespace Landau
namespace ReflectiveRelease

open SpectralReduction SpectralAssembly SpectralCover
open AnalyticBridge ReflectiveAssembly

/-- The actual closed archive is used, not a freely chosen coverage
hypothesis. This theorem still needs a complete checked transcript
and proofs of the actual metric construction and leaf inputs. -/
theorem conditional_archive_bound (entries : Fin 21 → List Entry)
    (harchive : ∀ i, (entries i).map Entry.rect = Archive0526.rects i)
    (hchecked : ∀ i, checkSlab i (entries i) = true)
    (hmetric : MetricConstruction) (hinputs : LeafInputs entries) :
    SupLowerBound (263/500 : ℝ) := by
  apply conditional_lower_bound entries _ hchecked hmetric hinputs
  intro i
  rw [harchive i]
  exact Archive0526.covers_all i

end ReflectiveRelease
end Landau
