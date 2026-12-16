import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab4
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨267, 274, 0, 42994⟩,
  ⟨274, 281, 0, 42994⟩,
  ⟨281, 289, 0, 42994⟩,
  ⟨289, 303, 0, 42994⟩,
  ⟨303, 318, 0, 42994⟩,
  ⟨318, 332, 0, 42994⟩,
  ⟨332, 347, 0, 42994⟩,
  ⟨347, 376, 0, 42994⟩,
  ⟨376, 405, 0, 42994⟩,
  ⟨405, 434, 0, 42994⟩,
  ⟨434, 463, 0, 42994⟩,
  ⟨463, 521, 0, 42994⟩,
  ⟨521, 579, 0, 42994⟩,
  ⟨579, 637, 0, 42994⟩,
  ⟨637, 695, 0, 42994⟩,
  ⟨695, 753, 0, 42994⟩,
  ⟨753, 811, 0, 42994⟩,
  ⟨811, 869, 0, 42994⟩,
  ⟨869, 898, 0, 42994⟩,
  ⟨898, 912, 0, 42994⟩,
  ⟨912, 919, 0, 42994⟩,
  ⟨919, 927, 0, 42994⟩,
  ⟨158, 161, 0, 21497⟩,
  ⟨161, 165, 0, 21497⟩,
  ⟨165, 169, 0, 21497⟩,
  ⟨169, 173, 0, 21497⟩,
  ⟨173, 176, 0, 21497⟩,
  ⟨176, 180, 0, 21497⟩,
  ⟨180, 183, 0, 21497⟩,
  ⟨183, 187, 0, 21497⟩,
  ⟨187, 190, 0, 21497⟩,
  ⟨190, 194, 0, 21497⟩,
  ⟨194, 198, 0, 21497⟩,
  ⟨198, 202, 0, 21497⟩,
  ⟨202, 205, 0, 21497⟩,
  ⟨205, 209, 0, 21497⟩,
  ⟨209, 212, 0, 21497⟩,
  ⟨212, 216, 0, 21497⟩,
  ⟨216, 219, 0, 21497⟩,
  ⟨219, 223, 0, 21497⟩,
  ⟨223, 227, 0, 21497⟩,
  ⟨227, 231, 0, 21497⟩,
  ⟨231, 234, 0, 21497⟩,
  ⟨234, 238, 0, 21497⟩,
  ⟨238, 241, 0, 21497⟩,
  ⟨241, 245, 0, 21497⟩,
  ⟨245, 248, 0, 21497⟩,
  ⟨248, 252, 0, 21497⟩,
  ⟨252, 256, 0, 21497⟩,
  ⟨256, 260, 0, 21497⟩,
  ⟨260, 263, 0, 21497⟩,
  ⟨263, 267, 0, 21497⟩,
  ⟨150, 154, 0, 10748⟩,
  ⟨154, 158, 0, 10748⟩,
  ⟨142, 146, 0, 10000⟩,
  ⟨3, 5, 0, 5374⟩,
  ⟨5, 7, 0, 5374⟩,
  ⟨10, 12, 0, 5374⟩,
  ⟨12, 14, 0, 5374⟩,
  ⟨14, 17, 0, 5374⟩,
  ⟨17, 21, 0, 5374⟩,
  ⟨21, 24, 0, 5374⟩,
  ⟨24, 28, 0, 5374⟩,
  ⟨28, 31, 0, 5374⟩,
  ⟨31, 35, 0, 5374⟩,
  ⟨35, 38, 0, 5374⟩,
  ⟨38, 42, 0, 5374⟩,
  ⟨42, 46, 0, 5000⟩,
  ⟨46, 50, 0, 5000⟩,
  ⟨50, 54, 0, 5000⟩,
  ⟨54, 58, 0, 5000⟩,
  ⟨58, 62, 0, 5000⟩,
  ⟨62, 66, 0, 5000⟩,
  ⟨66, 70, 0, 5000⟩,
  ⟨70, 74, 0, 5000⟩,
  ⟨74, 78, 0, 5000⟩,
  ⟨78, 82, 0, 5000⟩,
  ⟨82, 86, 0, 5000⟩,
  ⟨86, 90, 0, 5000⟩,
  ⟨90, 94, 0, 5000⟩,
  ⟨94, 98, 0, 5000⟩,
  ⟨98, 102, 0, 5000⟩,
  ⟨102, 106, 0, 5000⟩,
  ⟨106, 110, 0, 5000⟩,
  ⟨110, 114, 0, 5000⟩,
  ⟨114, 118, 0, 5000⟩,
  ⟨118, 122, 0, 5000⟩,
  ⟨122, 126, 0, 5000⟩,
  ⟨126, 130, 0, 5000⟩,
  ⟨130, 134, 0, 5000⟩,
  ⟨134, 138, 0, 5000⟩,
  ⟨138, 142, 0, 5000⟩,
  ⟨146, 150, 0, 5000⟩,
  ⟨0, 3, 0, 2687⟩,
  ⟨7, 10, 0, 2687⟩,
  ⟨0, 3, 2687, 5374⟩,
  ⟨7, 10, 2687, 5374⟩,
  ⟨42, 46, 5000, 10000⟩,
  ⟨46, 50, 5000, 10000⟩,
  ⟨50, 54, 5000, 10000⟩,
  ⟨62, 66, 5000, 10000⟩,
  ⟨66, 70, 5000, 10000⟩,
  ⟨70, 74, 5000, 10000⟩,
  ⟨74, 78, 5000, 10000⟩,
  ⟨78, 82, 5000, 10000⟩,
  ⟨82, 86, 5000, 10000⟩,
  ⟨86, 90, 5000, 10000⟩,
  ⟨90, 94, 5000, 10000⟩,
  ⟨94, 98, 5000, 10000⟩,
  ⟨98, 102, 5000, 10000⟩,
  ⟨102, 106, 5000, 10000⟩,
  ⟨106, 110, 5000, 10000⟩,
  ⟨110, 114, 5000, 10000⟩,
  ⟨114, 118, 5000, 10000⟩,
  ⟨118, 122, 5000, 10000⟩,
  ⟨122, 126, 5000, 10000⟩,
  ⟨126, 130, 5000, 10000⟩,
  ⟨130, 134, 5000, 10000⟩,
  ⟨134, 138, 5000, 10000⟩,
  ⟨138, 142, 5000, 10000⟩,
  ⟨146, 150, 5000, 10000⟩,
  ⟨54, 58, 5000, 8000⟩,
  ⟨58, 62, 5000, 8000⟩,
  ⟨0, 3, 5374, 10748⟩,
  ⟨3, 5, 5374, 10748⟩,
  ⟨5, 7, 5374, 10748⟩,
  ⟨7, 10, 5374, 10748⟩,
  ⟨10, 12, 5374, 10748⟩,
  ⟨12, 14, 5374, 10748⟩,
  ⟨14, 17, 5374, 10748⟩,
  ⟨17, 19, 5374, 10748⟩,
  ⟨19, 21, 5374, 10748⟩,
  ⟨24, 26, 5374, 10748⟩,
  ⟨26, 28, 5374, 10748⟩,
  ⟨38, 40, 5374, 10748⟩,
  ⟨40, 42, 5374, 10748⟩,
  ⟨21, 24, 5374, 8061⟩,
  ⟨28, 31, 5374, 8061⟩,
  ⟨31, 33, 5374, 8061⟩,
  ⟨33, 35, 5374, 8061⟩,
  ⟨35, 38, 5374, 8061⟩,
  ⟨54, 58, 8000, 16000⟩,
  ⟨58, 62, 8000, 16000⟩,
  ⟨21, 24, 8061, 10748⟩,
  ⟨28, 31, 8061, 10748⟩,
  ⟨31, 33, 8061, 10748⟩,
  ⟨33, 35, 8061, 10748⟩,
  ⟨35, 38, 8061, 10748⟩,
  ⟨62, 66, 10000, 20000⟩,
  ⟨66, 70, 10000, 20000⟩,
  ⟨70, 74, 10000, 20000⟩,
  ⟨74, 78, 10000, 20000⟩,
  ⟨78, 82, 10000, 20000⟩,
  ⟨82, 86, 10000, 20000⟩,
  ⟨86, 90, 10000, 20000⟩,
  ⟨90, 94, 10000, 20000⟩,
  ⟨98, 102, 10000, 20000⟩,
  ⟨118, 122, 10000, 20000⟩,
  ⟨122, 126, 10000, 20000⟩,
  ⟨126, 130, 10000, 20000⟩,
  ⟨134, 138, 10000, 20000⟩,
  ⟨94, 98, 10000, 17497⟩,
  ⟨50, 54, 10000, 16000⟩,
  ⟨42, 46, 10000, 10748⟩,
  ⟨46, 50, 10000, 10748⟩,
  ⟨102, 106, 10000, 10748⟩,
  ⟨106, 110, 10000, 10748⟩,
  ⟨110, 114, 10000, 10748⟩,
  ⟨114, 118, 10000, 10748⟩,
  ⟨130, 134, 10000, 10748⟩,
  ⟨138, 142, 10000, 10748⟩,
  ⟨142, 146, 10000, 10748⟩,
  ⟨146, 150, 10000, 10748⟩,
  ⟨42, 45, 10748, 21497⟩,
  ⟨45, 49, 10748, 21497⟩,
  ⟨49, 52, 10748, 21497⟩,
  ⟨52, 56, 10748, 21497⟩,
  ⟨63, 67, 10748, 21497⟩,
  ⟨67, 71, 10748, 21497⟩,
  ⟨74, 78, 10748, 21497⟩,
  ⟨81, 85, 10748, 21497⟩,
  ⟨88, 92, 10748, 21497⟩,
  ⟨92, 96, 10748, 21497⟩,
  ⟨96, 100, 10748, 21497⟩,
  ⟨100, 103, 10748, 21497⟩,
  ⟨103, 107, 10748, 21497⟩,
  ⟨107, 110, 10748, 21497⟩,
  ⟨110, 114, 10748, 21497⟩,
  ⟨114, 117, 10748, 21497⟩,
  ⟨117, 121, 10748, 21497⟩,
  ⟨121, 125, 10748, 21497⟩,
  ⟨125, 129, 10748, 21497⟩,
  ⟨129, 132, 10748, 21497⟩,
  ⟨132, 136, 10748, 21497⟩,
  ⟨136, 143, 10748, 21497⟩,
  ⟨143, 150, 10748, 21497⟩,
  ⟨150, 158, 10748, 21497⟩,
  ⟨0, 1, 10748, 13435⟩,
  ⟨1, 3, 10748, 13435⟩,
  ⟨3, 5, 10748, 13435⟩,
  ⟨5, 7, 10748, 13435⟩,
  ⟨7, 10, 10748, 13435⟩,
  ⟨10, 12, 10748, 13435⟩,
  ⟨12, 14, 10748, 13435⟩,
  ⟨14, 17, 10748, 13435⟩,
  ⟨17, 19, 10748, 13435⟩,
  ⟨19, 21, 10748, 13435⟩,
  ⟨21, 24, 10748, 13435⟩,
  ⟨24, 26, 10748, 13435⟩,
  ⟨26, 28, 10748, 13435⟩,
  ⟨28, 31, 10748, 13435⟩,
  ⟨31, 33, 10748, 13435⟩,
  ⟨33, 35, 10748, 13435⟩,
  ⟨35, 38, 10748, 13435⟩,
  ⟨38, 40, 10748, 13435⟩,
  ⟨40, 42, 10748, 13435⟩,
  ⟨103, 108, 12000, 24000⟩,
  ⟨108, 113, 12000, 24000⟩,
  ⟨113, 118, 12000, 24000⟩,
  ⟨0, 3, 13435, 16122⟩,
  ⟨3, 5, 13435, 16122⟩,
  ⟨5, 7, 13435, 16122⟩,
  ⟨7, 10, 13435, 16122⟩,
  ⟨10, 12, 13435, 16122⟩,
  ⟨12, 14, 13435, 16122⟩,
  ⟨14, 17, 13435, 16122⟩,
  ⟨17, 19, 13435, 16122⟩,
  ⟨19, 21, 13435, 16122⟩,
  ⟨21, 24, 13435, 16122⟩,
  ⟨24, 26, 13435, 16122⟩,
  ⟨26, 28, 13435, 16122⟩,
  ⟨28, 31, 13435, 16122⟩,
  ⟨31, 33, 13435, 16122⟩,
  ⟨33, 35, 13435, 16122⟩,
  ⟨35, 36, 13435, 16122⟩,
  ⟨36, 37, 13435, 16122⟩,
  ⟨37, 38, 13435, 16122⟩,
  ⟨38, 39, 13435, 16122⟩,
  ⟨39, 40, 13435, 14778⟩,
  ⟨40, 41, 13435, 14778⟩,
  ⟨41, 42, 13435, 14778⟩,
  ⟨39, 40, 14778, 16122⟩,
  ⟨40, 41, 14778, 16122⟩,
  ⟨41, 42, 14778, 16122⟩,
  ⟨50, 54, 16000, 24000⟩,
  ⟨54, 58, 16000, 24000⟩,
  ⟨58, 62, 16000, 24000⟩,
  ⟨0, 3, 16122, 18809⟩,
  ⟨3, 5, 16122, 18809⟩,
  ⟨5, 7, 16122, 18809⟩,
  ⟨7, 10, 16122, 18809⟩,
  ⟨10, 12, 16122, 18809⟩,
  ⟨12, 14, 16122, 18809⟩,
  ⟨14, 17, 16122, 18809⟩,
  ⟨17, 19, 16122, 18809⟩,
  ⟨19, 21, 16122, 18809⟩,
  ⟨21, 24, 16122, 18809⟩,
  ⟨24, 26, 16122, 18809⟩,
  ⟨26, 28, 16122, 18809⟩,
  ⟨28, 31, 16122, 18809⟩,
  ⟨31, 33, 16122, 18809⟩,
  ⟨33, 34, 16122, 18809⟩,
  ⟨34, 35, 16122, 18809⟩,
  ⟨35, 36, 16122, 17465⟩,
  ⟨36, 37, 16122, 17465⟩,
  ⟨37, 38, 16122, 17465⟩,
  ⟨38, 39, 16122, 17465⟩,
  ⟨39, 40, 16122, 17465⟩,
  ⟨40, 41, 16122, 16793⟩,
  ⟨41, 42, 16122, 16793⟩,
  ⟨40, 41, 16793, 17465⟩,
  ⟨41, 42, 16793, 17465⟩,
  ⟨35, 36, 17465, 18809⟩,
  ⟨36, 37, 17465, 18809⟩,
  ⟨37, 38, 17465, 18809⟩,
  ⟨41, 42, 17465, 18809⟩,
  ⟨38, 39, 17465, 18137⟩,
  ⟨39, 40, 17465, 18137⟩,
  ⟨40, 41, 17465, 18137⟩,
  ⟨38, 39, 18137, 18809⟩,
  ⟨39, 40, 18137, 18809⟩,
  ⟨40, 41, 18137, 18809⟩,
  ⟨0, 3, 18809, 21497⟩,
  ⟨3, 5, 18809, 21497⟩,
  ⟨5, 7, 18809, 21497⟩,
  ⟨7, 10, 18809, 21497⟩,
  ⟨10, 12, 18809, 21497⟩,
  ⟨12, 14, 18809, 21497⟩,
  ⟨14, 17, 18809, 21497⟩,
  ⟨17, 19, 18809, 21497⟩,
  ⟨19, 21, 18809, 21497⟩,
  ⟨21, 24, 18809, 21497⟩,
  ⟨24, 26, 18809, 21497⟩,
  ⟨26, 28, 18809, 21497⟩,
  ⟨28, 29, 18809, 21497⟩,
  ⟨29, 30, 18809, 21497⟩,
  ⟨30, 31, 18809, 21497⟩,
  ⟨31, 32, 18809, 21497⟩,
  ⟨32, 33, 18809, 20153⟩,
  ⟨33, 34, 18809, 20153⟩,
  ⟨34, 35, 18809, 20153⟩,
  ⟨35, 36, 18809, 20153⟩,
  ⟨40, 41, 18809, 20153⟩,
  ⟨41, 42, 18809, 20153⟩,
  ⟨36, 37, 18809, 19481⟩,
  ⟨37, 38, 18809, 19481⟩,
  ⟨38, 39, 18809, 19481⟩,
  ⟨39, 40, 18809, 19481⟩,
  ⟨36, 37, 19481, 20153⟩,
  ⟨37, 38, 19481, 20153⟩,
  ⟨38, 39, 19481, 20153⟩,
  ⟨39, 40, 19481, 20153⟩,
  ⟨62, 66, 20000, 30000⟩,
  ⟨66, 70, 20000, 30000⟩,
  ⟨70, 74, 20000, 30000⟩,
  ⟨78, 82, 20000, 30000⟩,
  ⟨82, 86, 20000, 30000⟩,
  ⟨86, 90, 20000, 30000⟩,
  ⟨98, 102, 20000, 30000⟩,
  ⟨32, 33, 20153, 21497⟩,
  ⟨33, 34, 20153, 21497⟩,
  ⟨34, 35, 20153, 21497⟩,
  ⟨40, 41, 20153, 21497⟩,
  ⟨41, 42, 20153, 21497⟩,
  ⟨35, 36, 20153, 20825⟩,
  ⟨36, 37, 20153, 20825⟩,
  ⟨37, 38, 20153, 20825⟩,
  ⟨38, 39, 20153, 20825⟩,
  ⟨39, 40, 20153, 20825⟩,
  ⟨35, 36, 20825, 21497⟩,
  ⟨36, 37, 20825, 21497⟩,
  ⟨37, 38, 20825, 21497⟩,
  ⟨38, 39, 20825, 21497⟩,
  ⟨39, 40, 20825, 21497⟩,
  ⟨169, 174, 21497, 42994⟩,
  ⟨174, 180, 21497, 42994⟩,
  ⟨180, 187, 21497, 42994⟩,
  ⟨185, 191, 21497, 42994⟩,
  ⟨191, 196, 21497, 42994⟩,
  ⟨196, 202, 21497, 42994⟩,
  ⟨202, 205, 21497, 42994⟩,
  ⟨205, 209, 21497, 42994⟩,
  ⟨209, 214, 21497, 42994⟩,
  ⟨214, 219, 21497, 42994⟩,
  ⟨219, 223, 21497, 42994⟩,
  ⟨223, 227, 21497, 42994⟩,
  ⟨227, 231, 21497, 42994⟩,
  ⟨231, 238, 21497, 42994⟩,
  ⟨238, 245, 21497, 42994⟩,
  ⟨245, 248, 21497, 42994⟩,
  ⟨248, 252, 21497, 42994⟩,
  ⟨252, 256, 21497, 42994⟩,
  ⟨256, 260, 21497, 42994⟩,
  ⟨260, 263, 21497, 42994⟩,
  ⟨263, 267, 21497, 42994⟩,
  ⟨154, 159, 21497, 33497⟩,
  ⟨159, 164, 21497, 33497⟩,
  ⟨71, 74, 21497, 32245⟩,
  ⟨74, 78, 21497, 32245⟩,
  ⟨78, 81, 21497, 32245⟩,
  ⟨81, 85, 21497, 32245⟩,
  ⟨85, 88, 21497, 32245⟩,
  ⟨88, 92, 21497, 32245⟩,
  ⟨92, 96, 21497, 32245⟩,
  ⟨96, 100, 21497, 32245⟩,
  ⟨100, 103, 21497, 32245⟩,
  ⟨107, 114, 21497, 32245⟩,
  ⟨114, 121, 21497, 32245⟩,
  ⟨121, 129, 21497, 32245⟩,
  ⟨129, 136, 21497, 32245⟩,
  ⟨136, 143, 21497, 32245⟩,
  ⟨143, 150, 21497, 32245⟩,
  ⟨150, 158, 21497, 32245⟩,
  ⟨163, 169, 21497, 32245⟩,
  ⟨0, 3, 21497, 24184⟩,
  ⟨3, 5, 21497, 24184⟩,
  ⟨5, 7, 21497, 24184⟩,
  ⟨7, 10, 21497, 24184⟩,
  ⟨10, 12, 21497, 24184⟩,
  ⟨12, 14, 21497, 24184⟩,
  ⟨14, 15, 21497, 24184⟩,
  ⟨15, 17, 21497, 24184⟩,
  ⟨17, 19, 21497, 24184⟩,
  ⟨19, 21, 21497, 24184⟩,
  ⟨21, 22, 21497, 24184⟩,
  ⟨22, 24, 21497, 24184⟩,
  ⟨24, 25, 21497, 24184⟩,
  ⟨25, 26, 21497, 24184⟩,
  ⟨26, 27, 21497, 24184⟩,
  ⟨27, 28, 21497, 24184⟩,
  ⟨28, 29, 21497, 24184⟩,
  ⟨29, 30, 21497, 24184⟩,
  ⟨30, 31, 21497, 24184⟩,
  ⟨31, 32, 21497, 24184⟩,
  ⟨32, 33, 21497, 24184⟩,
  ⟨33, 34, 21497, 24184⟩,
  ⟨42, 46, 21497, 24000⟩,
  ⟨46, 50, 21497, 24000⟩,
  ⟨34, 35, 21497, 22840⟩,
  ⟨35, 36, 21497, 22840⟩,
  ⟨36, 37, 21497, 22840⟩,
  ⟨37, 38, 21497, 22840⟩,
  ⟨38, 39, 21497, 22840⟩,
  ⟨39, 40, 21497, 22840⟩,
  ⟨40, 41, 21497, 22840⟩,
  ⟨41, 42, 21497, 22840⟩,
  ⟨34, 35, 22840, 24184⟩,
  ⟨35, 36, 22840, 24184⟩,
  ⟨36, 37, 22840, 24184⟩,
  ⟨37, 38, 22840, 24184⟩,
  ⟨38, 39, 22840, 24184⟩,
  ⟨39, 40, 22840, 24184⟩,
  ⟨40, 41, 22840, 24184⟩,
  ⟨41, 42, 22840, 24184⟩,
  ⟨103, 108, 24000, 36000⟩,
  ⟨108, 113, 24000, 36000⟩,
  ⟨113, 118, 24000, 36000⟩,
  ⟨118, 123, 24000, 36000⟩,
  ⟨123, 128, 24000, 36000⟩,
  ⟨128, 133, 24000, 36000⟩,
  ⟨133, 138, 24000, 36000⟩,
  ⟨138, 143, 24000, 36000⟩,
  ⟨143, 148, 24000, 36000⟩,
  ⟨42, 46, 24000, 32000⟩,
  ⟨46, 50, 24000, 32000⟩,
  ⟨50, 54, 24000, 32000⟩,
  ⟨54, 58, 24000, 32000⟩,
  ⟨58, 62, 24000, 32000⟩,
  ⟨0, 3, 24184, 26871⟩,
  ⟨3, 5, 24184, 26871⟩,
  ⟨5, 7, 24184, 26871⟩,
  ⟨7, 10, 24184, 26871⟩,
  ⟨10, 12, 24184, 26871⟩,
  ⟨12, 14, 24184, 26871⟩,
  ⟨14, 17, 24184, 26871⟩,
  ⟨17, 19, 24184, 26871⟩,
  ⟨19, 21, 24184, 26871⟩,
  ⟨21, 24, 24184, 26871⟩,
  ⟨24, 26, 24184, 26871⟩,
  ⟨26, 28, 24184, 26871⟩,
  ⟨28, 31, 24184, 26871⟩,
  ⟨31, 33, 24184, 26871⟩,
  ⟨33, 34, 24184, 26871⟩,
  ⟨34, 35, 24184, 26871⟩,
  ⟨35, 36, 24184, 26871⟩,
  ⟨36, 37, 24184, 26871⟩,
  ⟨37, 38, 24184, 25527⟩,
  ⟨38, 39, 24184, 25527⟩,
  ⟨39, 40, 24184, 25527⟩,
  ⟨40, 41, 24184, 25527⟩,
  ⟨41, 42, 24184, 25527⟩,
  ⟨94, 98, 25497, 35497⟩,
  ⟨37, 38, 25527, 26871⟩,
  ⟨38, 39, 25527, 26871⟩,
  ⟨39, 40, 25527, 26871⟩,
  ⟨40, 41, 25527, 26871⟩,
  ⟨41, 42, 25527, 26871⟩,
  ⟨150, 154, 26168, 36168⟩,
  ⟨0, 3, 26871, 29558⟩,
  ⟨3, 5, 26871, 29558⟩,
  ⟨5, 7, 26871, 29558⟩,
  ⟨7, 10, 26871, 29558⟩,
  ⟨10, 12, 26871, 29558⟩,
  ⟨12, 14, 26871, 29558⟩,
  ⟨14, 17, 26871, 29558⟩,
  ⟨17, 19, 26871, 29558⟩,
  ⟨19, 21, 26871, 29558⟩,
  ⟨21, 24, 26871, 29558⟩,
  ⟨24, 26, 26871, 29558⟩,
  ⟨26, 28, 26871, 29558⟩,
  ⟨28, 31, 26871, 29558⟩,
  ⟨31, 33, 26871, 29558⟩,
  ⟨33, 34, 26871, 29558⟩,
  ⟨34, 35, 26871, 29558⟩,
  ⟨35, 36, 26871, 29558⟩,
  ⟨36, 37, 26871, 29558⟩,
  ⟨37, 38, 26871, 29558⟩,
  ⟨38, 39, 26871, 29558⟩,
  ⟨39, 40, 26871, 28214⟩,
  ⟨40, 41, 26871, 28214⟩,
  ⟨41, 42, 26871, 28214⟩,
  ⟨39, 40, 28214, 29558⟩,
  ⟨40, 41, 28214, 29558⟩,
  ⟨41, 42, 28214, 29558⟩,
  ⟨0, 3, 29558, 32245⟩,
  ⟨3, 5, 29558, 32245⟩,
  ⟨5, 7, 29558, 32245⟩,
  ⟨7, 10, 29558, 32245⟩,
  ⟨10, 12, 29558, 32245⟩,
  ⟨12, 14, 29558, 32245⟩,
  ⟨14, 17, 29558, 32245⟩,
  ⟨17, 19, 29558, 32245⟩,
  ⟨19, 21, 29558, 32245⟩,
  ⟨21, 24, 29558, 32245⟩,
  ⟨24, 26, 29558, 32245⟩,
  ⟨26, 28, 29558, 32245⟩,
  ⟨28, 31, 29558, 32245⟩,
  ⟨31, 33, 29558, 32245⟩,
  ⟨33, 35, 29558, 32245⟩,
  ⟨35, 36, 29558, 32245⟩,
  ⟨36, 37, 29558, 32245⟩,
  ⟨37, 38, 29558, 32245⟩,
  ⟨38, 39, 29558, 32245⟩,
  ⟨39, 40, 29558, 32245⟩,
  ⟨40, 41, 29558, 32245⟩,
  ⟨41, 42, 29558, 32245⟩,
  ⟨148, 150, 30000, 40000⟩,
  ⟨62, 66, 30000, 35000⟩,
  ⟨66, 70, 30000, 35000⟩,
  ⟨70, 74, 30000, 35000⟩,
  ⟨74, 78, 30000, 35000⟩,
  ⟨78, 82, 30000, 35000⟩,
  ⟨82, 86, 30000, 35000⟩,
  ⟨86, 90, 30000, 35000⟩,
  ⟨90, 94, 30000, 35000⟩,
  ⟨98, 102, 30000, 35000⟩,
  ⟨42, 46, 32000, 37000⟩,
  ⟨46, 50, 32000, 37000⟩,
  ⟨50, 54, 32000, 37000⟩,
  ⟨54, 58, 32000, 37000⟩,
  ⟨58, 62, 32000, 37000⟩,
  ⟨158, 163, 32245, 42994⟩,
  ⟨163, 166, 32245, 42994⟩,
  ⟨166, 169, 32245, 42994⟩,
  ⟨35, 39, 32245, 37245⟩,
  ⟨39, 42, 32245, 37245⟩,
  ⟨102, 103, 32245, 37245⟩,
  ⟨0, 3, 32245, 34932⟩,
  ⟨3, 5, 32245, 34932⟩,
  ⟨5, 7, 32245, 34932⟩,
  ⟨7, 10, 32245, 34932⟩,
  ⟨10, 12, 32245, 34932⟩,
  ⟨12, 14, 32245, 34932⟩,
  ⟨14, 15, 32245, 34932⟩,
  ⟨15, 17, 32245, 34932⟩,
  ⟨17, 19, 32245, 34932⟩,
  ⟨19, 21, 32245, 34932⟩,
  ⟨21, 22, 32245, 34932⟩,
  ⟨22, 24, 32245, 34932⟩,
  ⟨24, 26, 32245, 34932⟩,
  ⟨26, 28, 32245, 34932⟩,
  ⟨28, 29, 32245, 34932⟩,
  ⟨29, 31, 32245, 34932⟩,
  ⟨31, 33, 32245, 34932⟩,
  ⟨33, 34, 32245, 34932⟩,
  ⟨34, 35, 32245, 34932⟩,
  ⟨154, 158, 33497, 42994⟩,
  ⟨0, 3, 34932, 37619⟩,
  ⟨3, 5, 34932, 37619⟩,
  ⟨5, 7, 34932, 37619⟩,
  ⟨7, 10, 34932, 37619⟩,
  ⟨10, 12, 34932, 37619⟩,
  ⟨12, 14, 34932, 37619⟩,
  ⟨14, 17, 34932, 37619⟩,
  ⟨17, 19, 34932, 37619⟩,
  ⟨19, 21, 34932, 37619⟩,
  ⟨21, 24, 34932, 37619⟩,
  ⟨24, 26, 34932, 37619⟩,
  ⟨26, 28, 34932, 37619⟩,
  ⟨28, 29, 34932, 37619⟩,
  ⟨29, 31, 34932, 37619⟩,
  ⟨31, 33, 34932, 37619⟩,
  ⟨33, 35, 34932, 37619⟩,
  ⟨62, 66, 35000, 40000⟩,
  ⟨66, 70, 35000, 40000⟩,
  ⟨70, 74, 35000, 40000⟩,
  ⟨74, 78, 35000, 40000⟩,
  ⟨78, 82, 35000, 40000⟩,
  ⟨82, 86, 35000, 40000⟩,
  ⟨86, 90, 35000, 40000⟩,
  ⟨90, 94, 35000, 40000⟩,
  ⟨98, 102, 35000, 40000⟩,
  ⟨94, 96, 35497, 42994⟩,
  ⟨96, 98, 35497, 40497⟩,
  ⟨115, 117, 36000, 42994⟩,
  ⟨117, 119, 36000, 42994⟩,
  ⟨119, 121, 36000, 42994⟩,
  ⟨143, 147, 36000, 42994⟩,
  ⟨103, 107, 36000, 41000⟩,
  ⟨107, 111, 36000, 41000⟩,
  ⟨111, 115, 36000, 41000⟩,
  ⟨121, 125, 36000, 41000⟩,
  ⟨125, 129, 36000, 41000⟩,
  ⟨129, 133, 36000, 41000⟩,
  ⟨133, 137, 36000, 41000⟩,
  ⟨137, 141, 36000, 41000⟩,
  ⟨141, 143, 36000, 41000⟩,
  ⟨147, 148, 36000, 41000⟩,
  ⟨150, 154, 36168, 42994⟩,
  ⟨42, 46, 37000, 42000⟩,
  ⟨46, 50, 37000, 42000⟩,
  ⟨50, 54, 37000, 42000⟩,
  ⟨54, 58, 37000, 42000⟩,
  ⟨58, 62, 37000, 42000⟩,
  ⟨35, 39, 37245, 42245⟩,
  ⟨39, 42, 37245, 42245⟩,
  ⟨102, 103, 37245, 42245⟩,
  ⟨67, 71, 37619, 42994⟩,
  ⟨31, 33, 37619, 42619⟩,
  ⟨33, 35, 37619, 42619⟩,
  ⟨0, 1, 37619, 40306⟩,
  ⟨1, 2, 37619, 40306⟩,
  ⟨2, 3, 37619, 40306⟩,
  ⟨3, 4, 37619, 40306⟩,
  ⟨4, 5, 37619, 40306⟩,
  ⟨5, 6, 37619, 40306⟩,
  ⟨6, 7, 37619, 40306⟩,
  ⟨7, 8, 37619, 40306⟩,
  ⟨8, 9, 37619, 40306⟩,
  ⟨9, 10, 37619, 40306⟩,
  ⟨10, 11, 37619, 40306⟩,
  ⟨11, 12, 37619, 40306⟩,
  ⟨12, 13, 37619, 40306⟩,
  ⟨13, 14, 37619, 40306⟩,
  ⟨14, 15, 37619, 40306⟩,
  ⟨15, 16, 37619, 40306⟩,
  ⟨16, 17, 37619, 40306⟩,
  ⟨17, 18, 37619, 40306⟩,
  ⟨18, 19, 37619, 40306⟩,
  ⟨19, 20, 37619, 40306⟩,
  ⟨20, 21, 37619, 40306⟩,
  ⟨21, 22, 37619, 40306⟩,
  ⟨22, 23, 37619, 40306⟩,
  ⟨23, 24, 37619, 40306⟩,
  ⟨24, 25, 37619, 40306⟩,
  ⟨25, 26, 37619, 40306⟩,
  ⟨26, 27, 37619, 40306⟩,
  ⟨27, 28, 37619, 40306⟩,
  ⟨28, 29, 37619, 40306⟩,
  ⟨29, 30, 37619, 40306⟩,
  ⟨30, 31, 37619, 40306⟩,
  ⟨62, 66, 40000, 42994⟩,
  ⟨66, 67, 40000, 42994⟩,
  ⟨71, 75, 40000, 42994⟩,
  ⟨75, 79, 40000, 42994⟩,
  ⟨79, 83, 40000, 42994⟩,
  ⟨83, 87, 40000, 42994⟩,
  ⟨87, 91, 40000, 42994⟩,
  ⟨91, 94, 40000, 42994⟩,
  ⟨98, 102, 40000, 42994⟩,
  ⟨148, 150, 40000, 42994⟩,
  ⟨0, 3, 40306, 42994⟩,
  ⟨3, 5, 40306, 42994⟩,
  ⟨5, 7, 40306, 42994⟩,
  ⟨7, 8, 40306, 42994⟩,
  ⟨8, 10, 40306, 42994⟩,
  ⟨10, 12, 40306, 42994⟩,
  ⟨12, 14, 40306, 42994⟩,
  ⟨14, 15, 40306, 42994⟩,
  ⟨15, 17, 40306, 42994⟩,
  ⟨17, 19, 40306, 42994⟩,
  ⟨19, 21, 40306, 42994⟩,
  ⟨21, 22, 40306, 42994⟩,
  ⟨22, 24, 40306, 42994⟩,
  ⟨24, 26, 40306, 42994⟩,
  ⟨26, 28, 40306, 42994⟩,
  ⟨29, 31, 40306, 42994⟩,
  ⟨28, 29, 40306, 40390⟩,
  ⟨28, 29, 40390, 40432⟩,
  ⟨28, 29, 40432, 40474⟩,
  ⟨28, 29, 40474, 40516⟩,
  ⟨96, 98, 40497, 42994⟩,
  ⟨28, 29, 40516, 40558⟩,
  ⟨28, 29, 40558, 40600⟩,
  ⟨28, 29, 40600, 40621⟩,
  ⟨28, 29, 40621, 40642⟩,
  ⟨28, 29, 40642, 40652⟩,
  ⟨28, 29, 40652, 40663⟩,
  ⟨28, 29, 40663, 40673⟩,
  ⟨28, 29, 40673, 40684⟩,
  ⟨28, 29, 40684, 40694⟩,
  ⟨28, 29, 40694, 40705⟩,
  ⟨28, 29, 40705, 40710⟩,
  ⟨28, 29, 40710, 40712⟩,
  ⟨28, 29, 40712, 40713⟩,
  ⟨28, 29, 40713, 40759⟩,
  ⟨28, 29, 40759, 42994⟩,
  ⟨103, 107, 41000, 42994⟩,
  ⟨107, 111, 41000, 42994⟩,
  ⟨111, 115, 41000, 42994⟩,
  ⟨121, 125, 41000, 42994⟩,
  ⟨125, 129, 41000, 42994⟩,
  ⟨129, 133, 41000, 42994⟩,
  ⟨133, 137, 41000, 42994⟩,
  ⟨137, 141, 41000, 42994⟩,
  ⟨141, 143, 41000, 42994⟩,
  ⟨147, 148, 41000, 42994⟩,
  ⟨42, 46, 42000, 42994⟩,
  ⟨46, 50, 42000, 42994⟩,
  ⟨50, 54, 42000, 42994⟩,
  ⟨54, 58, 42000, 42994⟩,
  ⟨58, 62, 42000, 42994⟩,
  ⟨35, 39, 42245, 42994⟩,
  ⟨39, 42, 42245, 42994⟩,
  ⟨102, 103, 42245, 42994⟩,
  ⟨31, 35, 42619, 42994⟩
]

private theorem strip0 : Covers rects 0 1 42994 :=
  covers_strip rects 0 1 42994 (by decide) (by decide)

private theorem strip1 : Covers rects 1 2 42994 :=
  covers_strip rects 1 2 42994 (by decide) (by decide)

private theorem strip2 : Covers rects 2 3 42994 :=
  covers_strip rects 2 3 42994 (by decide) (by decide)

private theorem strip3 : Covers rects 3 4 42994 :=
  covers_strip rects 3 4 42994 (by decide) (by decide)

private theorem strip4 : Covers rects 4 5 42994 :=
  covers_strip rects 4 5 42994 (by decide) (by decide)

private theorem strip5 : Covers rects 5 6 42994 :=
  covers_strip rects 5 6 42994 (by decide) (by decide)

private theorem strip6 : Covers rects 6 7 42994 :=
  covers_strip rects 6 7 42994 (by decide) (by decide)

private theorem strip7 : Covers rects 7 8 42994 :=
  covers_strip rects 7 8 42994 (by decide) (by decide)

private theorem strip8 : Covers rects 8 9 42994 :=
  covers_strip rects 8 9 42994 (by decide) (by decide)

private theorem strip9 : Covers rects 9 10 42994 :=
  covers_strip rects 9 10 42994 (by decide) (by decide)

private theorem strip10 : Covers rects 10 11 42994 :=
  covers_strip rects 10 11 42994 (by decide) (by decide)

private theorem strip11 : Covers rects 11 12 42994 :=
  covers_strip rects 11 12 42994 (by decide) (by decide)

private theorem strip12 : Covers rects 12 13 42994 :=
  covers_strip rects 12 13 42994 (by decide) (by decide)

private theorem strip13 : Covers rects 13 14 42994 :=
  covers_strip rects 13 14 42994 (by decide) (by decide)

private theorem strip14 : Covers rects 14 15 42994 :=
  covers_strip rects 14 15 42994 (by decide) (by decide)

private theorem strip15 : Covers rects 15 16 42994 :=
  covers_strip rects 15 16 42994 (by decide) (by decide)

private theorem strip16 : Covers rects 16 17 42994 :=
  covers_strip rects 16 17 42994 (by decide) (by decide)

private theorem strip17 : Covers rects 17 18 42994 :=
  covers_strip rects 17 18 42994 (by decide) (by decide)

private theorem strip18 : Covers rects 18 19 42994 :=
  covers_strip rects 18 19 42994 (by decide) (by decide)

private theorem strip19 : Covers rects 19 20 42994 :=
  covers_strip rects 19 20 42994 (by decide) (by decide)

private theorem strip20 : Covers rects 20 21 42994 :=
  covers_strip rects 20 21 42994 (by decide) (by decide)

private theorem strip21 : Covers rects 21 22 42994 :=
  covers_strip rects 21 22 42994 (by decide) (by decide)

private theorem strip22 : Covers rects 22 23 42994 :=
  covers_strip rects 22 23 42994 (by decide) (by decide)

private theorem strip23 : Covers rects 23 24 42994 :=
  covers_strip rects 23 24 42994 (by decide) (by decide)

private theorem strip24 : Covers rects 24 25 42994 :=
  covers_strip rects 24 25 42994 (by decide) (by decide)

private theorem strip25 : Covers rects 25 26 42994 :=
  covers_strip rects 25 26 42994 (by decide) (by decide)

private theorem strip26 : Covers rects 26 27 42994 :=
  covers_strip rects 26 27 42994 (by decide) (by decide)

private theorem strip27 : Covers rects 27 28 42994 :=
  covers_strip rects 27 28 42994 (by decide) (by decide)

private theorem strip28 : Covers rects 28 29 42994 :=
  covers_strip rects 28 29 42994 (by decide) (by decide)

private theorem strip29 : Covers rects 29 30 42994 :=
  covers_strip rects 29 30 42994 (by decide) (by decide)

private theorem strip30 : Covers rects 30 31 42994 :=
  covers_strip rects 30 31 42994 (by decide) (by decide)

private theorem strip31 : Covers rects 31 32 42994 :=
  covers_strip rects 31 32 42994 (by decide) (by decide)

private theorem strip32 : Covers rects 32 33 42994 :=
  covers_strip rects 32 33 42994 (by decide) (by decide)

private theorem strip33 : Covers rects 33 34 42994 :=
  covers_strip rects 33 34 42994 (by decide) (by decide)

private theorem strip34 : Covers rects 34 35 42994 :=
  covers_strip rects 34 35 42994 (by decide) (by decide)

private theorem strip35 : Covers rects 35 36 42994 :=
  covers_strip rects 35 36 42994 (by decide) (by decide)

private theorem strip36 : Covers rects 36 37 42994 :=
  covers_strip rects 36 37 42994 (by decide) (by decide)

private theorem strip37 : Covers rects 37 38 42994 :=
  covers_strip rects 37 38 42994 (by decide) (by decide)

private theorem strip38 : Covers rects 38 39 42994 :=
  covers_strip rects 38 39 42994 (by decide) (by decide)

private theorem strip39 : Covers rects 39 40 42994 :=
  covers_strip rects 39 40 42994 (by decide) (by decide)

private theorem strip40 : Covers rects 40 41 42994 :=
  covers_strip rects 40 41 42994 (by decide) (by decide)

private theorem strip41 : Covers rects 41 42 42994 :=
  covers_strip rects 41 42 42994 (by decide) (by decide)

private theorem strip42 : Covers rects 42 45 42994 :=
  covers_strip rects 42 45 42994 (by decide) (by decide)

private theorem strip43 : Covers rects 45 46 42994 :=
  covers_strip rects 45 46 42994 (by decide) (by decide)

private theorem strip44 : Covers rects 46 49 42994 :=
  covers_strip rects 46 49 42994 (by decide) (by decide)

private theorem strip45 : Covers rects 49 50 42994 :=
  covers_strip rects 49 50 42994 (by decide) (by decide)

private theorem strip46 : Covers rects 50 52 42994 :=
  covers_strip rects 50 52 42994 (by decide) (by decide)

private theorem strip47 : Covers rects 52 54 42994 :=
  covers_strip rects 52 54 42994 (by decide) (by decide)

private theorem strip48 : Covers rects 54 56 42994 :=
  covers_strip rects 54 56 42994 (by decide) (by decide)

private theorem strip49 : Covers rects 56 58 42994 :=
  covers_strip rects 56 58 42994 (by decide) (by decide)

private theorem strip50 : Covers rects 58 62 42994 :=
  covers_strip rects 58 62 42994 (by decide) (by decide)

private theorem strip51 : Covers rects 62 63 42994 :=
  covers_strip rects 62 63 42994 (by decide) (by decide)

private theorem strip52 : Covers rects 63 66 42994 :=
  covers_strip rects 63 66 42994 (by decide) (by decide)

private theorem strip53 : Covers rects 66 67 42994 :=
  covers_strip rects 66 67 42994 (by decide) (by decide)

private theorem strip54 : Covers rects 67 70 42994 :=
  covers_strip rects 67 70 42994 (by decide) (by decide)

private theorem strip55 : Covers rects 70 71 42994 :=
  covers_strip rects 70 71 42994 (by decide) (by decide)

private theorem strip56 : Covers rects 71 74 42994 :=
  covers_strip rects 71 74 42994 (by decide) (by decide)

private theorem strip57 : Covers rects 74 75 42994 :=
  covers_strip rects 74 75 42994 (by decide) (by decide)

private theorem strip58 : Covers rects 75 78 42994 :=
  covers_strip rects 75 78 42994 (by decide) (by decide)

private theorem strip59 : Covers rects 78 79 42994 :=
  covers_strip rects 78 79 42994 (by decide) (by decide)

private theorem strip60 : Covers rects 79 81 42994 :=
  covers_strip rects 79 81 42994 (by decide) (by decide)

private theorem strip61 : Covers rects 81 82 42994 :=
  covers_strip rects 81 82 42994 (by decide) (by decide)

private theorem strip62 : Covers rects 82 83 42994 :=
  covers_strip rects 82 83 42994 (by decide) (by decide)

private theorem strip63 : Covers rects 83 85 42994 :=
  covers_strip rects 83 85 42994 (by decide) (by decide)

private theorem strip64 : Covers rects 85 86 42994 :=
  covers_strip rects 85 86 42994 (by decide) (by decide)

private theorem strip65 : Covers rects 86 87 42994 :=
  covers_strip rects 86 87 42994 (by decide) (by decide)

private theorem strip66 : Covers rects 87 88 42994 :=
  covers_strip rects 87 88 42994 (by decide) (by decide)

private theorem strip67 : Covers rects 88 90 42994 :=
  covers_strip rects 88 90 42994 (by decide) (by decide)

private theorem strip68 : Covers rects 90 91 42994 :=
  covers_strip rects 90 91 42994 (by decide) (by decide)

private theorem strip69 : Covers rects 91 92 42994 :=
  covers_strip rects 91 92 42994 (by decide) (by decide)

private theorem strip70 : Covers rects 92 94 42994 :=
  covers_strip rects 92 94 42994 (by decide) (by decide)

private theorem strip71 : Covers rects 94 96 42994 :=
  covers_strip rects 94 96 42994 (by decide) (by decide)

private theorem strip72 : Covers rects 96 98 42994 :=
  covers_strip rects 96 98 42994 (by decide) (by decide)

private theorem strip73 : Covers rects 98 100 42994 :=
  covers_strip rects 98 100 42994 (by decide) (by decide)

private theorem strip74 : Covers rects 100 102 42994 :=
  covers_strip rects 100 102 42994 (by decide) (by decide)

private theorem strip75 : Covers rects 102 103 42994 :=
  covers_strip rects 102 103 42994 (by decide) (by decide)

private theorem strip76 : Covers rects 103 106 42994 :=
  covers_strip rects 103 106 42994 (by decide) (by decide)

private theorem strip77 : Covers rects 106 107 42994 :=
  covers_strip rects 106 107 42994 (by decide) (by decide)

private theorem strip78 : Covers rects 107 108 42994 :=
  covers_strip rects 107 108 42994 (by decide) (by decide)

private theorem strip79 : Covers rects 108 110 42994 :=
  covers_strip rects 108 110 42994 (by decide) (by decide)

private theorem strip80 : Covers rects 110 111 42994 :=
  covers_strip rects 110 111 42994 (by decide) (by decide)

private theorem strip81 : Covers rects 111 113 42994 :=
  covers_strip rects 111 113 42994 (by decide) (by decide)

private theorem strip82 : Covers rects 113 114 42994 :=
  covers_strip rects 113 114 42994 (by decide) (by decide)

private theorem strip83 : Covers rects 114 115 42994 :=
  covers_strip rects 114 115 42994 (by decide) (by decide)

private theorem strip84 : Covers rects 115 117 42994 :=
  covers_strip rects 115 117 42994 (by decide) (by decide)

private theorem strip85 : Covers rects 117 118 42994 :=
  covers_strip rects 117 118 42994 (by decide) (by decide)

private theorem strip86 : Covers rects 118 119 42994 :=
  covers_strip rects 118 119 42994 (by decide) (by decide)

private theorem strip87 : Covers rects 119 121 42994 :=
  covers_strip rects 119 121 42994 (by decide) (by decide)

private theorem strip88 : Covers rects 121 122 42994 :=
  covers_strip rects 121 122 42994 (by decide) (by decide)

private theorem strip89 : Covers rects 122 123 42994 :=
  covers_strip rects 122 123 42994 (by decide) (by decide)

private theorem strip90 : Covers rects 123 125 42994 :=
  covers_strip rects 123 125 42994 (by decide) (by decide)

private theorem strip91 : Covers rects 125 126 42994 :=
  covers_strip rects 125 126 42994 (by decide) (by decide)

private theorem strip92 : Covers rects 126 128 42994 :=
  covers_strip rects 126 128 42994 (by decide) (by decide)

private theorem strip93 : Covers rects 128 129 42994 :=
  covers_strip rects 128 129 42994 (by decide) (by decide)

private theorem strip94 : Covers rects 129 130 42994 :=
  covers_strip rects 129 130 42994 (by decide) (by decide)

private theorem strip95 : Covers rects 130 132 42994 :=
  covers_strip rects 130 132 42994 (by decide) (by decide)

private theorem strip96 : Covers rects 132 133 42994 :=
  covers_strip rects 132 133 42994 (by decide) (by decide)

private theorem strip97 : Covers rects 133 134 42994 :=
  covers_strip rects 133 134 42994 (by decide) (by decide)

private theorem strip98 : Covers rects 134 136 42994 :=
  covers_strip rects 134 136 42994 (by decide) (by decide)

private theorem strip99 : Covers rects 136 137 42994 :=
  covers_strip rects 136 137 42994 (by decide) (by decide)

private theorem strip100 : Covers rects 137 138 42994 :=
  covers_strip rects 137 138 42994 (by decide) (by decide)

private theorem strip101 : Covers rects 138 141 42994 :=
  covers_strip rects 138 141 42994 (by decide) (by decide)

private theorem strip102 : Covers rects 141 142 42994 :=
  covers_strip rects 141 142 42994 (by decide) (by decide)

private theorem strip103 : Covers rects 142 143 42994 :=
  covers_strip rects 142 143 42994 (by decide) (by decide)

private theorem strip104 : Covers rects 143 146 42994 :=
  covers_strip rects 143 146 42994 (by decide) (by decide)

private theorem strip105 : Covers rects 146 147 42994 :=
  covers_strip rects 146 147 42994 (by decide) (by decide)

private theorem strip106 : Covers rects 147 148 42994 :=
  covers_strip rects 147 148 42994 (by decide) (by decide)

private theorem strip107 : Covers rects 148 150 42994 :=
  covers_strip rects 148 150 42994 (by decide) (by decide)

private theorem strip108 : Covers rects 150 154 42994 :=
  covers_strip rects 150 154 42994 (by decide) (by decide)

private theorem strip109 : Covers rects 154 158 42994 :=
  covers_strip rects 154 158 42994 (by decide) (by decide)

private theorem strip110 : Covers rects 158 159 42994 :=
  covers_strip rects 158 159 42994 (by decide) (by decide)

private theorem strip111 : Covers rects 159 161 42994 :=
  covers_strip rects 159 161 42994 (by decide) (by decide)

private theorem strip112 : Covers rects 161 163 42994 :=
  covers_strip rects 161 163 42994 (by decide) (by decide)

private theorem strip113 : Covers rects 163 164 42994 :=
  covers_strip rects 163 164 42994 (by decide) (by decide)

private theorem strip114 : Covers rects 164 165 42994 :=
  covers_strip rects 164 165 42994 (by decide) (by decide)

private theorem strip115 : Covers rects 165 166 42994 :=
  covers_strip rects 165 166 42994 (by decide) (by decide)

private theorem strip116 : Covers rects 166 169 42994 :=
  covers_strip rects 166 169 42994 (by decide) (by decide)

private theorem strip117 : Covers rects 169 173 42994 :=
  covers_strip rects 169 173 42994 (by decide) (by decide)

private theorem strip118 : Covers rects 173 174 42994 :=
  covers_strip rects 173 174 42994 (by decide) (by decide)

private theorem strip119 : Covers rects 174 176 42994 :=
  covers_strip rects 174 176 42994 (by decide) (by decide)

private theorem strip120 : Covers rects 176 180 42994 :=
  covers_strip rects 176 180 42994 (by decide) (by decide)

private theorem strip121 : Covers rects 180 183 42994 :=
  covers_strip rects 180 183 42994 (by decide) (by decide)

private theorem strip122 : Covers rects 183 185 42994 :=
  covers_strip rects 183 185 42994 (by decide) (by decide)

private theorem strip123 : Covers rects 185 187 42994 :=
  covers_strip rects 185 187 42994 (by decide) (by decide)

private theorem strip124 : Covers rects 187 190 42994 :=
  covers_strip rects 187 190 42994 (by decide) (by decide)

private theorem strip125 : Covers rects 190 191 42994 :=
  covers_strip rects 190 191 42994 (by decide) (by decide)

private theorem strip126 : Covers rects 191 194 42994 :=
  covers_strip rects 191 194 42994 (by decide) (by decide)

private theorem strip127 : Covers rects 194 196 42994 :=
  covers_strip rects 194 196 42994 (by decide) (by decide)

private theorem strip128 : Covers rects 196 198 42994 :=
  covers_strip rects 196 198 42994 (by decide) (by decide)

private theorem strip129 : Covers rects 198 202 42994 :=
  covers_strip rects 198 202 42994 (by decide) (by decide)

private theorem strip130 : Covers rects 202 205 42994 :=
  covers_strip rects 202 205 42994 (by decide) (by decide)

private theorem strip131 : Covers rects 205 209 42994 :=
  covers_strip rects 205 209 42994 (by decide) (by decide)

private theorem strip132 : Covers rects 209 212 42994 :=
  covers_strip rects 209 212 42994 (by decide) (by decide)

private theorem strip133 : Covers rects 212 214 42994 :=
  covers_strip rects 212 214 42994 (by decide) (by decide)

private theorem strip134 : Covers rects 214 216 42994 :=
  covers_strip rects 214 216 42994 (by decide) (by decide)

private theorem strip135 : Covers rects 216 219 42994 :=
  covers_strip rects 216 219 42994 (by decide) (by decide)

private theorem strip136 : Covers rects 219 223 42994 :=
  covers_strip rects 219 223 42994 (by decide) (by decide)

private theorem strip137 : Covers rects 223 227 42994 :=
  covers_strip rects 223 227 42994 (by decide) (by decide)

private theorem strip138 : Covers rects 227 231 42994 :=
  covers_strip rects 227 231 42994 (by decide) (by decide)

private theorem strip139 : Covers rects 231 234 42994 :=
  covers_strip rects 231 234 42994 (by decide) (by decide)

private theorem strip140 : Covers rects 234 238 42994 :=
  covers_strip rects 234 238 42994 (by decide) (by decide)

private theorem strip141 : Covers rects 238 241 42994 :=
  covers_strip rects 238 241 42994 (by decide) (by decide)

private theorem strip142 : Covers rects 241 245 42994 :=
  covers_strip rects 241 245 42994 (by decide) (by decide)

private theorem strip143 : Covers rects 245 248 42994 :=
  covers_strip rects 245 248 42994 (by decide) (by decide)

private theorem strip144 : Covers rects 248 252 42994 :=
  covers_strip rects 248 252 42994 (by decide) (by decide)

private theorem strip145 : Covers rects 252 256 42994 :=
  covers_strip rects 252 256 42994 (by decide) (by decide)

private theorem strip146 : Covers rects 256 260 42994 :=
  covers_strip rects 256 260 42994 (by decide) (by decide)

private theorem strip147 : Covers rects 260 263 42994 :=
  covers_strip rects 260 263 42994 (by decide) (by decide)

private theorem strip148 : Covers rects 263 267 42994 :=
  covers_strip rects 263 267 42994 (by decide) (by decide)

private theorem strip149 : Covers rects 267 274 42994 :=
  covers_strip rects 267 274 42994 (by decide) (by decide)

private theorem strip150 : Covers rects 274 281 42994 :=
  covers_strip rects 274 281 42994 (by decide) (by decide)

private theorem strip151 : Covers rects 281 289 42994 :=
  covers_strip rects 281 289 42994 (by decide) (by decide)

private theorem strip152 : Covers rects 289 303 42994 :=
  covers_strip rects 289 303 42994 (by decide) (by decide)

private theorem strip153 : Covers rects 303 318 42994 :=
  covers_strip rects 303 318 42994 (by decide) (by decide)

private theorem strip154 : Covers rects 318 332 42994 :=
  covers_strip rects 318 332 42994 (by decide) (by decide)

private theorem strip155 : Covers rects 332 347 42994 :=
  covers_strip rects 332 347 42994 (by decide) (by decide)

private theorem strip156 : Covers rects 347 376 42994 :=
  covers_strip rects 347 376 42994 (by decide) (by decide)

private theorem strip157 : Covers rects 376 405 42994 :=
  covers_strip rects 376 405 42994 (by decide) (by decide)

private theorem strip158 : Covers rects 405 434 42994 :=
  covers_strip rects 405 434 42994 (by decide) (by decide)

private theorem strip159 : Covers rects 434 463 42994 :=
  covers_strip rects 434 463 42994 (by decide) (by decide)

private theorem strip160 : Covers rects 463 521 42994 :=
  covers_strip rects 463 521 42994 (by decide) (by decide)

private theorem strip161 : Covers rects 521 579 42994 :=
  covers_strip rects 521 579 42994 (by decide) (by decide)

private theorem strip162 : Covers rects 579 637 42994 :=
  covers_strip rects 579 637 42994 (by decide) (by decide)

private theorem strip163 : Covers rects 637 695 42994 :=
  covers_strip rects 637 695 42994 (by decide) (by decide)

private theorem strip164 : Covers rects 695 753 42994 :=
  covers_strip rects 695 753 42994 (by decide) (by decide)

private theorem strip165 : Covers rects 753 811 42994 :=
  covers_strip rects 753 811 42994 (by decide) (by decide)

private theorem strip166 : Covers rects 811 869 42994 :=
  covers_strip rects 811 869 42994 (by decide) (by decide)

private theorem strip167 : Covers rects 869 898 42994 :=
  covers_strip rects 869 898 42994 (by decide) (by decide)

private theorem strip168 : Covers rects 898 912 42994 :=
  covers_strip rects 898 912 42994 (by decide) (by decide)

private theorem strip169 : Covers rects 912 919 42994 :=
  covers_strip rects 912 919 42994 (by decide) (by decide)

private theorem strip170 : Covers rects 919 927 42994 :=
  covers_strip rects 919 927 42994 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 42994 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 (covers_join strip3 strip4))) (covers_join (covers_join strip5 strip6) (covers_join strip7 (covers_join strip8 strip9)))) (covers_join (covers_join (covers_join strip10 strip11) (covers_join strip12 (covers_join strip13 strip14))) (covers_join (covers_join strip15 (covers_join strip16 strip17)) (covers_join strip18 (covers_join strip19 strip20))))) (covers_join (covers_join (covers_join (covers_join strip21 strip22) (covers_join strip23 (covers_join strip24 strip25))) (covers_join (covers_join strip26 strip27) (covers_join strip28 (covers_join strip29 strip30)))) (covers_join (covers_join (covers_join strip31 strip32) (covers_join strip33 (covers_join strip34 strip35))) (covers_join (covers_join strip36 (covers_join strip37 strip38)) (covers_join strip39 (covers_join strip40 strip41)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip42 strip43) (covers_join strip44 (covers_join strip45 strip46))) (covers_join (covers_join strip47 strip48) (covers_join strip49 (covers_join strip50 strip51)))) (covers_join (covers_join (covers_join strip52 strip53) (covers_join strip54 (covers_join strip55 strip56))) (covers_join (covers_join strip57 (covers_join strip58 strip59)) (covers_join strip60 (covers_join strip61 strip62))))) (covers_join (covers_join (covers_join (covers_join strip63 strip64) (covers_join strip65 (covers_join strip66 strip67))) (covers_join (covers_join strip68 (covers_join strip69 strip70)) (covers_join strip71 (covers_join strip72 strip73)))) (covers_join (covers_join (covers_join strip74 strip75) (covers_join strip76 (covers_join strip77 strip78))) (covers_join (covers_join strip79 (covers_join strip80 strip81)) (covers_join strip82 (covers_join strip83 strip84))))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip85 strip86) (covers_join strip87 (covers_join strip88 strip89))) (covers_join (covers_join strip90 strip91) (covers_join strip92 (covers_join strip93 strip94)))) (covers_join (covers_join (covers_join strip95 strip96) (covers_join strip97 (covers_join strip98 strip99))) (covers_join (covers_join strip100 (covers_join strip101 strip102)) (covers_join strip103 (covers_join strip104 strip105))))) (covers_join (covers_join (covers_join (covers_join strip106 strip107) (covers_join strip108 (covers_join strip109 strip110))) (covers_join (covers_join strip111 (covers_join strip112 strip113)) (covers_join strip114 (covers_join strip115 strip116)))) (covers_join (covers_join (covers_join strip117 strip118) (covers_join strip119 (covers_join strip120 strip121))) (covers_join (covers_join strip122 (covers_join strip123 strip124)) (covers_join strip125 (covers_join strip126 strip127)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip128 strip129) (covers_join strip130 (covers_join strip131 strip132))) (covers_join (covers_join strip133 strip134) (covers_join strip135 (covers_join strip136 strip137)))) (covers_join (covers_join (covers_join strip138 strip139) (covers_join strip140 (covers_join strip141 strip142))) (covers_join (covers_join strip143 (covers_join strip144 strip145)) (covers_join strip146 (covers_join strip147 strip148))))) (covers_join (covers_join (covers_join (covers_join strip149 strip150) (covers_join strip151 (covers_join strip152 strip153))) (covers_join (covers_join strip154 (covers_join strip155 strip156)) (covers_join strip157 (covers_join strip158 strip159)))) (covers_join (covers_join (covers_join strip160 strip161) (covers_join strip162 (covers_join strip163 strip164))) (covers_join (covers_join strip165 (covers_join strip166 strip167)) (covers_join strip168 (covers_join strip169 strip170))))))))
end Landau.Archive0526.Slab4
