import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab14
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨289, 296, 0, 17402⟩,
  ⟨296, 303, 0, 17402⟩,
  ⟨303, 310, 0, 17402⟩,
  ⟨310, 318, 0, 17402⟩,
  ⟨318, 332, 0, 17402⟩,
  ⟨332, 347, 0, 17402⟩,
  ⟨347, 376, 0, 17402⟩,
  ⟨376, 405, 0, 17402⟩,
  ⟨405, 434, 0, 17402⟩,
  ⟨434, 463, 0, 17402⟩,
  ⟨463, 521, 0, 17402⟩,
  ⟨521, 579, 0, 17402⟩,
  ⟨579, 637, 0, 17402⟩,
  ⟨637, 695, 0, 17402⟩,
  ⟨695, 753, 0, 17402⟩,
  ⟨753, 811, 0, 17402⟩,
  ⟨811, 869, 0, 17402⟩,
  ⟨869, 898, 0, 17402⟩,
  ⟨898, 912, 0, 17402⟩,
  ⟨912, 919, 0, 17402⟩,
  ⟨919, 927, 0, 17402⟩,
  ⟨115, 118, 0, 8701⟩,
  ⟨122, 125, 0, 8701⟩,
  ⟨125, 129, 0, 8701⟩,
  ⟨140, 144, 0, 8701⟩,
  ⟨144, 147, 0, 8701⟩,
  ⟨147, 151, 0, 8701⟩,
  ⟨151, 154, 0, 8701⟩,
  ⟨154, 158, 0, 8701⟩,
  ⟨158, 161, 0, 8701⟩,
  ⟨161, 165, 0, 8701⟩,
  ⟨165, 169, 0, 8701⟩,
  ⟨169, 173, 0, 8701⟩,
  ⟨173, 176, 0, 8701⟩,
  ⟨176, 180, 0, 8701⟩,
  ⟨180, 187, 0, 8701⟩,
  ⟨187, 194, 0, 8701⟩,
  ⟨194, 202, 0, 8701⟩,
  ⟨202, 209, 0, 8701⟩,
  ⟨209, 216, 0, 8701⟩,
  ⟨216, 223, 0, 8701⟩,
  ⟨223, 231, 0, 8701⟩,
  ⟨231, 238, 0, 8701⟩,
  ⟨238, 245, 0, 8701⟩,
  ⟨245, 252, 0, 8701⟩,
  ⟨252, 260, 0, 8701⟩,
  ⟨260, 267, 0, 8701⟩,
  ⟨267, 274, 0, 8701⟩,
  ⟨274, 281, 0, 8701⟩,
  ⟨281, 289, 0, 8701⟩,
  ⟨0, 3, 0, 4350⟩,
  ⟨3, 5, 0, 4350⟩,
  ⟨5, 7, 0, 4350⟩,
  ⟨7, 10, 0, 4350⟩,
  ⟨10, 12, 0, 4350⟩,
  ⟨12, 14, 0, 4350⟩,
  ⟨14, 17, 0, 4350⟩,
  ⟨17, 19, 0, 4350⟩,
  ⟨19, 21, 0, 4350⟩,
  ⟨21, 24, 0, 4350⟩,
  ⟨24, 26, 0, 4350⟩,
  ⟨26, 28, 0, 4350⟩,
  ⟨28, 31, 0, 4350⟩,
  ⟨31, 33, 0, 4350⟩,
  ⟨33, 35, 0, 4350⟩,
  ⟨35, 38, 0, 4350⟩,
  ⟨38, 40, 0, 4350⟩,
  ⟨40, 42, 0, 4350⟩,
  ⟨42, 45, 0, 4350⟩,
  ⟨45, 47, 0, 4350⟩,
  ⟨47, 49, 0, 4350⟩,
  ⟨49, 51, 0, 4350⟩,
  ⟨69, 71, 0, 4350⟩,
  ⟨71, 72, 0, 4350⟩,
  ⟨72, 74, 0, 4350⟩,
  ⟨74, 76, 0, 4350⟩,
  ⟨76, 78, 0, 4350⟩,
  ⟨78, 80, 0, 4350⟩,
  ⟨80, 82, 0, 4350⟩,
  ⟨82, 84, 0, 4350⟩,
  ⟨84, 86, 0, 4350⟩,
  ⟨86, 87, 0, 4350⟩,
  ⟨87, 89, 0, 4350⟩,
  ⟨89, 91, 0, 4350⟩,
  ⟨91, 93, 0, 4350⟩,
  ⟨93, 96, 0, 4350⟩,
  ⟨96, 100, 0, 4350⟩,
  ⟨100, 103, 0, 4350⟩,
  ⟨103, 107, 0, 4350⟩,
  ⟨107, 111, 0, 4350⟩,
  ⟨111, 115, 0, 4350⟩,
  ⟨118, 122, 0, 4350⟩,
  ⟨129, 132, 0, 4350⟩,
  ⟨132, 136, 0, 4350⟩,
  ⟨136, 140, 0, 4350⟩,
  ⟨51, 53, 0, 2175⟩,
  ⟨53, 55, 0, 2175⟩,
  ⟨55, 57, 0, 2175⟩,
  ⟨57, 58, 0, 2175⟩,
  ⟨58, 60, 0, 2175⟩,
  ⟨60, 62, 0, 2175⟩,
  ⟨62, 64, 0, 2175⟩,
  ⟨64, 65, 0, 2175⟩,
  ⟨65, 67, 0, 2175⟩,
  ⟨67, 69, 0, 2175⟩,
  ⟨51, 53, 2175, 4350⟩,
  ⟨53, 55, 2175, 4350⟩,
  ⟨55, 56, 2175, 4350⟩,
  ⟨56, 57, 2175, 4350⟩,
  ⟨57, 58, 2175, 4350⟩,
  ⟨58, 60, 2175, 4350⟩,
  ⟨60, 62, 2175, 4350⟩,
  ⟨62, 64, 2175, 4350⟩,
  ⟨64, 65, 2175, 4350⟩,
  ⟨65, 67, 2175, 4350⟩,
  ⟨67, 69, 2175, 4350⟩,
  ⟨0, 3, 4350, 8701⟩,
  ⟨3, 5, 4350, 8701⟩,
  ⟨5, 7, 4350, 8701⟩,
  ⟨7, 8, 4350, 8701⟩,
  ⟨8, 10, 4350, 8701⟩,
  ⟨10, 12, 4350, 8701⟩,
  ⟨12, 14, 4350, 8701⟩,
  ⟨14, 15, 4350, 8701⟩,
  ⟨15, 17, 4350, 8701⟩,
  ⟨17, 19, 4350, 8701⟩,
  ⟨19, 21, 4350, 8701⟩,
  ⟨21, 22, 4350, 8701⟩,
  ⟨28, 29, 4350, 8701⟩,
  ⟨35, 36, 4350, 8701⟩,
  ⟨36, 38, 4350, 8701⟩,
  ⟨38, 40, 4350, 8701⟩,
  ⟨42, 43, 4350, 8701⟩,
  ⟨93, 94, 4350, 8701⟩,
  ⟨100, 101, 4350, 8701⟩,
  ⟨101, 103, 4350, 8701⟩,
  ⟨103, 105, 4350, 8701⟩,
  ⟨105, 107, 4350, 8701⟩,
  ⟨107, 111, 4350, 8701⟩,
  ⟨111, 115, 4350, 8701⟩,
  ⟨118, 122, 4350, 8701⟩,
  ⟨129, 132, 4350, 8701⟩,
  ⟨132, 136, 4350, 8701⟩,
  ⟨136, 140, 4350, 8701⟩,
  ⟨22, 24, 4350, 6525⟩,
  ⟨24, 26, 4350, 6525⟩,
  ⟨26, 28, 4350, 6525⟩,
  ⟨29, 31, 4350, 6525⟩,
  ⟨31, 33, 4350, 6525⟩,
  ⟨33, 35, 4350, 6525⟩,
  ⟨40, 42, 4350, 6525⟩,
  ⟨43, 45, 4350, 6525⟩,
  ⟨45, 47, 4350, 6525⟩,
  ⟨47, 49, 4350, 6525⟩,
  ⟨49, 51, 4350, 6525⟩,
  ⟨51, 53, 4350, 6525⟩,
  ⟨53, 55, 4350, 6525⟩,
  ⟨55, 57, 4350, 6525⟩,
  ⟨57, 58, 4350, 6525⟩,
  ⟨58, 60, 4350, 6525⟩,
  ⟨60, 62, 4350, 6525⟩,
  ⟨62, 64, 4350, 6525⟩,
  ⟨64, 65, 4350, 6525⟩,
  ⟨65, 67, 4350, 6525⟩,
  ⟨67, 69, 4350, 6525⟩,
  ⟨69, 71, 4350, 6525⟩,
  ⟨71, 72, 4350, 6525⟩,
  ⟨72, 74, 4350, 6525⟩,
  ⟨74, 76, 4350, 6525⟩,
  ⟨76, 78, 4350, 6525⟩,
  ⟨78, 80, 4350, 6525⟩,
  ⟨80, 82, 4350, 6525⟩,
  ⟨82, 84, 4350, 6525⟩,
  ⟨84, 86, 4350, 6525⟩,
  ⟨86, 87, 4350, 6525⟩,
  ⟨87, 89, 4350, 6525⟩,
  ⟨89, 91, 4350, 6525⟩,
  ⟨91, 93, 4350, 6525⟩,
  ⟨94, 96, 4350, 6525⟩,
  ⟨96, 98, 4350, 6525⟩,
  ⟨98, 100, 4350, 6525⟩,
  ⟨22, 24, 6525, 8701⟩,
  ⟨24, 26, 6525, 8701⟩,
  ⟨26, 28, 6525, 8701⟩,
  ⟨29, 31, 6525, 8701⟩,
  ⟨31, 33, 6525, 8701⟩,
  ⟨33, 35, 6525, 8701⟩,
  ⟨40, 42, 6525, 8701⟩,
  ⟨43, 45, 6525, 8701⟩,
  ⟨45, 47, 6525, 8701⟩,
  ⟨47, 49, 6525, 8701⟩,
  ⟨49, 51, 6525, 8701⟩,
  ⟨51, 53, 6525, 8701⟩,
  ⟨53, 55, 6525, 8701⟩,
  ⟨55, 57, 6525, 8701⟩,
  ⟨57, 58, 6525, 8701⟩,
  ⟨58, 60, 6525, 8701⟩,
  ⟨60, 62, 6525, 8701⟩,
  ⟨62, 64, 6525, 8701⟩,
  ⟨64, 65, 6525, 8701⟩,
  ⟨65, 66, 6525, 8701⟩,
  ⟨66, 67, 6525, 8701⟩,
  ⟨67, 68, 6525, 8701⟩,
  ⟨68, 69, 6525, 8701⟩,
  ⟨69, 70, 6525, 8701⟩,
  ⟨70, 71, 6525, 8701⟩,
  ⟨71, 72, 6525, 8701⟩,
  ⟨72, 74, 6525, 8701⟩,
  ⟨74, 76, 6525, 8701⟩,
  ⟨76, 78, 6525, 8701⟩,
  ⟨78, 80, 6525, 8701⟩,
  ⟨80, 82, 6525, 8701⟩,
  ⟨82, 84, 6525, 8701⟩,
  ⟨84, 86, 6525, 8701⟩,
  ⟨86, 87, 6525, 8701⟩,
  ⟨87, 89, 6525, 8701⟩,
  ⟨89, 91, 6525, 8701⟩,
  ⟨91, 93, 6525, 8701⟩,
  ⟨94, 96, 6525, 8701⟩,
  ⟨96, 98, 6525, 8701⟩,
  ⟨98, 100, 6525, 8701⟩,
  ⟨115, 118, 8701, 17402⟩,
  ⟨118, 122, 8701, 17402⟩,
  ⟨122, 125, 8701, 17402⟩,
  ⟨125, 129, 8701, 17402⟩,
  ⟨129, 132, 8701, 17402⟩,
  ⟨132, 136, 8701, 17402⟩,
  ⟨136, 140, 8701, 17402⟩,
  ⟨140, 144, 8701, 17402⟩,
  ⟨144, 147, 8701, 17402⟩,
  ⟨147, 151, 8701, 17402⟩,
  ⟨151, 154, 8701, 17402⟩,
  ⟨154, 158, 8701, 17402⟩,
  ⟨158, 161, 8701, 17402⟩,
  ⟨161, 165, 8701, 17402⟩,
  ⟨165, 169, 8701, 17402⟩,
  ⟨169, 173, 8701, 17402⟩,
  ⟨173, 176, 8701, 17402⟩,
  ⟨176, 180, 8701, 17402⟩,
  ⟨180, 183, 8701, 17402⟩,
  ⟨183, 187, 8701, 17402⟩,
  ⟨187, 194, 8701, 17402⟩,
  ⟨194, 202, 8701, 17402⟩,
  ⟨202, 209, 8701, 17402⟩,
  ⟨209, 216, 8701, 17402⟩,
  ⟨216, 223, 8701, 17402⟩,
  ⟨223, 231, 8701, 17402⟩,
  ⟨231, 238, 8701, 17402⟩,
  ⟨238, 245, 8701, 17402⟩,
  ⟨245, 252, 8701, 17402⟩,
  ⟨252, 260, 8701, 17402⟩,
  ⟨260, 267, 8701, 17402⟩,
  ⟨267, 274, 8701, 17402⟩,
  ⟨274, 281, 8701, 17402⟩,
  ⟨281, 289, 8701, 17402⟩,
  ⟨0, 1, 8701, 13051⟩,
  ⟨7, 8, 8701, 13051⟩,
  ⟨8, 10, 8701, 13051⟩,
  ⟨10, 12, 8701, 13051⟩,
  ⟨12, 14, 8701, 13051⟩,
  ⟨14, 17, 8701, 13051⟩,
  ⟨17, 19, 8701, 13051⟩,
  ⟨19, 21, 8701, 13051⟩,
  ⟨21, 22, 8701, 13051⟩,
  ⟨28, 29, 8701, 13051⟩,
  ⟨33, 35, 8701, 13051⟩,
  ⟨35, 36, 8701, 13051⟩,
  ⟨36, 38, 8701, 13051⟩,
  ⟨38, 40, 8701, 13051⟩,
  ⟨40, 42, 8701, 13051⟩,
  ⟨42, 43, 8701, 13051⟩,
  ⟨43, 45, 8701, 13051⟩,
  ⟨45, 47, 8701, 13051⟩,
  ⟨93, 94, 8701, 13051⟩,
  ⟨100, 101, 8701, 13051⟩,
  ⟨107, 109, 8701, 13051⟩,
  ⟨109, 111, 8701, 13051⟩,
  ⟨111, 115, 8701, 13051⟩,
  ⟨1, 3, 8701, 10876⟩,
  ⟨3, 5, 8701, 10876⟩,
  ⟨5, 7, 8701, 10876⟩,
  ⟨22, 24, 8701, 10876⟩,
  ⟨24, 26, 8701, 10876⟩,
  ⟨26, 28, 8701, 10876⟩,
  ⟨29, 31, 8701, 10876⟩,
  ⟨31, 33, 8701, 10876⟩,
  ⟨47, 49, 8701, 10876⟩,
  ⟨49, 51, 8701, 10876⟩,
  ⟨51, 53, 8701, 10876⟩,
  ⟨53, 55, 8701, 10876⟩,
  ⟨55, 57, 8701, 10876⟩,
  ⟨57, 58, 8701, 10876⟩,
  ⟨58, 60, 8701, 10876⟩,
  ⟨60, 62, 8701, 10876⟩,
  ⟨62, 64, 8701, 10876⟩,
  ⟨64, 65, 8701, 10876⟩,
  ⟨65, 67, 8701, 10876⟩,
  ⟨67, 69, 8701, 10876⟩,
  ⟨69, 70, 8701, 10876⟩,
  ⟨70, 71, 8701, 10876⟩,
  ⟨71, 72, 8701, 10876⟩,
  ⟨72, 74, 8701, 10876⟩,
  ⟨74, 76, 8701, 10876⟩,
  ⟨76, 78, 8701, 10876⟩,
  ⟨78, 80, 8701, 10876⟩,
  ⟨80, 82, 8701, 10876⟩,
  ⟨82, 84, 8701, 10876⟩,
  ⟨84, 86, 8701, 10876⟩,
  ⟨86, 87, 8701, 10876⟩,
  ⟨87, 89, 8701, 10876⟩,
  ⟨89, 91, 8701, 10876⟩,
  ⟨91, 93, 8701, 10876⟩,
  ⟨94, 96, 8701, 10876⟩,
  ⟨96, 98, 8701, 10876⟩,
  ⟨98, 100, 8701, 10876⟩,
  ⟨101, 103, 8701, 10876⟩,
  ⟨103, 105, 8701, 10876⟩,
  ⟨105, 107, 8701, 10876⟩,
  ⟨1, 3, 10876, 13051⟩,
  ⟨3, 5, 10876, 13051⟩,
  ⟨5, 7, 10876, 13051⟩,
  ⟨22, 24, 10876, 13051⟩,
  ⟨24, 26, 10876, 13051⟩,
  ⟨26, 28, 10876, 13051⟩,
  ⟨29, 31, 10876, 13051⟩,
  ⟨31, 33, 10876, 13051⟩,
  ⟨47, 49, 10876, 13051⟩,
  ⟨49, 51, 10876, 13051⟩,
  ⟨51, 53, 10876, 13051⟩,
  ⟨53, 55, 10876, 13051⟩,
  ⟨55, 57, 10876, 13051⟩,
  ⟨57, 58, 10876, 13051⟩,
  ⟨58, 60, 10876, 13051⟩,
  ⟨60, 62, 10876, 13051⟩,
  ⟨62, 64, 10876, 13051⟩,
  ⟨64, 65, 10876, 13051⟩,
  ⟨65, 67, 10876, 13051⟩,
  ⟨67, 69, 10876, 13051⟩,
  ⟨69, 71, 10876, 13051⟩,
  ⟨71, 72, 10876, 13051⟩,
  ⟨72, 74, 10876, 13051⟩,
  ⟨74, 76, 10876, 13051⟩,
  ⟨76, 78, 10876, 13051⟩,
  ⟨78, 79, 10876, 13051⟩,
  ⟨79, 80, 10876, 13051⟩,
  ⟨80, 81, 10876, 13051⟩,
  ⟨81, 82, 10876, 13051⟩,
  ⟨82, 83, 10876, 13051⟩,
  ⟨83, 84, 10876, 13051⟩,
  ⟨84, 86, 10876, 13051⟩,
  ⟨86, 87, 10876, 13051⟩,
  ⟨87, 89, 10876, 13051⟩,
  ⟨89, 91, 10876, 13051⟩,
  ⟨91, 93, 10876, 13051⟩,
  ⟨94, 96, 10876, 13051⟩,
  ⟨96, 98, 10876, 13051⟩,
  ⟨98, 100, 10876, 13051⟩,
  ⟨101, 103, 10876, 13051⟩,
  ⟨103, 105, 10876, 13051⟩,
  ⟨105, 107, 10876, 13051⟩,
  ⟨0, 1, 13051, 17402⟩,
  ⟨1, 3, 13051, 17402⟩,
  ⟨3, 5, 13051, 17402⟩,
  ⟨5, 7, 13051, 17402⟩,
  ⟨7, 8, 13051, 17402⟩,
  ⟨8, 10, 13051, 17402⟩,
  ⟨10, 12, 13051, 17402⟩,
  ⟨12, 14, 13051, 17402⟩,
  ⟨14, 17, 13051, 17402⟩,
  ⟨17, 19, 13051, 17402⟩,
  ⟨19, 21, 13051, 17402⟩,
  ⟨21, 24, 13051, 17402⟩,
  ⟨24, 26, 13051, 17402⟩,
  ⟨26, 28, 13051, 17402⟩,
  ⟨28, 31, 13051, 17402⟩,
  ⟨31, 33, 13051, 17402⟩,
  ⟨33, 35, 13051, 17402⟩,
  ⟨35, 38, 13051, 17402⟩,
  ⟨38, 40, 13051, 17402⟩,
  ⟨40, 42, 13051, 17402⟩,
  ⟨42, 45, 13051, 17402⟩,
  ⟨45, 47, 13051, 17402⟩,
  ⟨47, 49, 13051, 17402⟩,
  ⟨49, 51, 13051, 17402⟩,
  ⟨51, 53, 13051, 17402⟩,
  ⟨53, 55, 13051, 17402⟩,
  ⟨55, 57, 13051, 17402⟩,
  ⟨57, 58, 13051, 17402⟩,
  ⟨71, 72, 13051, 17402⟩,
  ⟨105, 107, 13051, 17402⟩,
  ⟨107, 111, 13051, 17402⟩,
  ⟨111, 115, 13051, 17402⟩,
  ⟨58, 60, 13051, 15226⟩,
  ⟨60, 62, 13051, 15226⟩,
  ⟨62, 64, 13051, 15226⟩,
  ⟨64, 65, 13051, 15226⟩,
  ⟨65, 67, 13051, 15226⟩,
  ⟨67, 69, 13051, 15226⟩,
  ⟨69, 71, 13051, 15226⟩,
  ⟨72, 74, 13051, 15226⟩,
  ⟨74, 75, 13051, 15226⟩,
  ⟨75, 76, 13051, 15226⟩,
  ⟨76, 77, 13051, 15226⟩,
  ⟨78, 79, 13051, 15226⟩,
  ⟨80, 81, 13051, 15226⟩,
  ⟨81, 82, 13051, 15226⟩,
  ⟨82, 83, 13051, 15226⟩,
  ⟨83, 84, 13051, 15226⟩,
  ⟨84, 85, 13051, 15226⟩,
  ⟨85, 86, 13051, 15226⟩,
  ⟨86, 87, 13051, 15226⟩,
  ⟨87, 89, 13051, 15226⟩,
  ⟨89, 91, 13051, 15226⟩,
  ⟨91, 93, 13051, 15226⟩,
  ⟨93, 94, 13051, 15226⟩,
  ⟨94, 96, 13051, 15226⟩,
  ⟨96, 98, 13051, 15226⟩,
  ⟨98, 100, 13051, 15226⟩,
  ⟨100, 101, 13051, 15226⟩,
  ⟨101, 103, 13051, 15226⟩,
  ⟨103, 105, 13051, 15226⟩,
  ⟨77, 78, 13051, 14138⟩,
  ⟨79, 80, 13051, 14138⟩,
  ⟨77, 78, 14138, 15226⟩,
  ⟨79, 80, 14138, 15226⟩,
  ⟨58, 60, 15226, 17402⟩,
  ⟨60, 62, 15226, 17402⟩,
  ⟨62, 64, 15226, 17402⟩,
  ⟨64, 65, 15226, 17402⟩,
  ⟨65, 67, 15226, 17402⟩,
  ⟨67, 69, 15226, 17402⟩,
  ⟨69, 71, 15226, 17402⟩,
  ⟨72, 74, 15226, 17402⟩,
  ⟨74, 76, 15226, 17402⟩,
  ⟨76, 78, 15226, 17402⟩,
  ⟨78, 80, 15226, 17402⟩,
  ⟨80, 82, 15226, 17402⟩,
  ⟨82, 84, 15226, 17402⟩,
  ⟨84, 85, 15226, 17402⟩,
  ⟨85, 86, 15226, 17402⟩,
  ⟨86, 87, 15226, 17402⟩,
  ⟨87, 89, 15226, 17402⟩,
  ⟨89, 91, 15226, 17402⟩,
  ⟨91, 93, 15226, 17402⟩,
  ⟨93, 94, 15226, 17402⟩,
  ⟨94, 96, 15226, 17402⟩,
  ⟨96, 98, 15226, 17402⟩,
  ⟨98, 100, 15226, 17402⟩,
  ⟨100, 101, 15226, 17402⟩,
  ⟨101, 103, 15226, 17402⟩,
  ⟨103, 105, 15226, 17402⟩
]

private theorem strip0 : Covers rects 0 1 17402 :=
  covers_strip rects 0 1 17402 (by decide) (by decide)

private theorem strip1 : Covers rects 1 3 17402 :=
  covers_strip rects 1 3 17402 (by decide) (by decide)

private theorem strip2 : Covers rects 3 5 17402 :=
  covers_strip rects 3 5 17402 (by decide) (by decide)

private theorem strip3 : Covers rects 5 7 17402 :=
  covers_strip rects 5 7 17402 (by decide) (by decide)

private theorem strip4 : Covers rects 7 8 17402 :=
  covers_strip rects 7 8 17402 (by decide) (by decide)

private theorem strip5 : Covers rects 8 10 17402 :=
  covers_strip rects 8 10 17402 (by decide) (by decide)

private theorem strip6 : Covers rects 10 12 17402 :=
  covers_strip rects 10 12 17402 (by decide) (by decide)

private theorem strip7 : Covers rects 12 14 17402 :=
  covers_strip rects 12 14 17402 (by decide) (by decide)

private theorem strip8 : Covers rects 14 15 17402 :=
  covers_strip rects 14 15 17402 (by decide) (by decide)

private theorem strip9 : Covers rects 15 17 17402 :=
  covers_strip rects 15 17 17402 (by decide) (by decide)

private theorem strip10 : Covers rects 17 19 17402 :=
  covers_strip rects 17 19 17402 (by decide) (by decide)

private theorem strip11 : Covers rects 19 21 17402 :=
  covers_strip rects 19 21 17402 (by decide) (by decide)

private theorem strip12 : Covers rects 21 22 17402 :=
  covers_strip rects 21 22 17402 (by decide) (by decide)

private theorem strip13 : Covers rects 22 24 17402 :=
  covers_strip rects 22 24 17402 (by decide) (by decide)

private theorem strip14 : Covers rects 24 26 17402 :=
  covers_strip rects 24 26 17402 (by decide) (by decide)

private theorem strip15 : Covers rects 26 28 17402 :=
  covers_strip rects 26 28 17402 (by decide) (by decide)

private theorem strip16 : Covers rects 28 29 17402 :=
  covers_strip rects 28 29 17402 (by decide) (by decide)

private theorem strip17 : Covers rects 29 31 17402 :=
  covers_strip rects 29 31 17402 (by decide) (by decide)

private theorem strip18 : Covers rects 31 33 17402 :=
  covers_strip rects 31 33 17402 (by decide) (by decide)

private theorem strip19 : Covers rects 33 35 17402 :=
  covers_strip rects 33 35 17402 (by decide) (by decide)

private theorem strip20 : Covers rects 35 36 17402 :=
  covers_strip rects 35 36 17402 (by decide) (by decide)

private theorem strip21 : Covers rects 36 38 17402 :=
  covers_strip rects 36 38 17402 (by decide) (by decide)

private theorem strip22 : Covers rects 38 40 17402 :=
  covers_strip rects 38 40 17402 (by decide) (by decide)

private theorem strip23 : Covers rects 40 42 17402 :=
  covers_strip rects 40 42 17402 (by decide) (by decide)

private theorem strip24 : Covers rects 42 43 17402 :=
  covers_strip rects 42 43 17402 (by decide) (by decide)

private theorem strip25 : Covers rects 43 45 17402 :=
  covers_strip rects 43 45 17402 (by decide) (by decide)

private theorem strip26 : Covers rects 45 47 17402 :=
  covers_strip rects 45 47 17402 (by decide) (by decide)

private theorem strip27 : Covers rects 47 49 17402 :=
  covers_strip rects 47 49 17402 (by decide) (by decide)

private theorem strip28 : Covers rects 49 51 17402 :=
  covers_strip rects 49 51 17402 (by decide) (by decide)

private theorem strip29 : Covers rects 51 53 17402 :=
  covers_strip rects 51 53 17402 (by decide) (by decide)

private theorem strip30 : Covers rects 53 55 17402 :=
  covers_strip rects 53 55 17402 (by decide) (by decide)

private theorem strip31 : Covers rects 55 56 17402 :=
  covers_strip rects 55 56 17402 (by decide) (by decide)

private theorem strip32 : Covers rects 56 57 17402 :=
  covers_strip rects 56 57 17402 (by decide) (by decide)

private theorem strip33 : Covers rects 57 58 17402 :=
  covers_strip rects 57 58 17402 (by decide) (by decide)

private theorem strip34 : Covers rects 58 60 17402 :=
  covers_strip rects 58 60 17402 (by decide) (by decide)

private theorem strip35 : Covers rects 60 62 17402 :=
  covers_strip rects 60 62 17402 (by decide) (by decide)

private theorem strip36 : Covers rects 62 64 17402 :=
  covers_strip rects 62 64 17402 (by decide) (by decide)

private theorem strip37 : Covers rects 64 65 17402 :=
  covers_strip rects 64 65 17402 (by decide) (by decide)

private theorem strip38 : Covers rects 65 66 17402 :=
  covers_strip rects 65 66 17402 (by decide) (by decide)

private theorem strip39 : Covers rects 66 67 17402 :=
  covers_strip rects 66 67 17402 (by decide) (by decide)

private theorem strip40 : Covers rects 67 68 17402 :=
  covers_strip rects 67 68 17402 (by decide) (by decide)

private theorem strip41 : Covers rects 68 69 17402 :=
  covers_strip rects 68 69 17402 (by decide) (by decide)

private theorem strip42 : Covers rects 69 70 17402 :=
  covers_strip rects 69 70 17402 (by decide) (by decide)

private theorem strip43 : Covers rects 70 71 17402 :=
  covers_strip rects 70 71 17402 (by decide) (by decide)

private theorem strip44 : Covers rects 71 72 17402 :=
  covers_strip rects 71 72 17402 (by decide) (by decide)

private theorem strip45 : Covers rects 72 74 17402 :=
  covers_strip rects 72 74 17402 (by decide) (by decide)

private theorem strip46 : Covers rects 74 75 17402 :=
  covers_strip rects 74 75 17402 (by decide) (by decide)

private theorem strip47 : Covers rects 75 76 17402 :=
  covers_strip rects 75 76 17402 (by decide) (by decide)

private theorem strip48 : Covers rects 76 77 17402 :=
  covers_strip rects 76 77 17402 (by decide) (by decide)

private theorem strip49 : Covers rects 77 78 17402 :=
  covers_strip rects 77 78 17402 (by decide) (by decide)

private theorem strip50 : Covers rects 78 79 17402 :=
  covers_strip rects 78 79 17402 (by decide) (by decide)

private theorem strip51 : Covers rects 79 80 17402 :=
  covers_strip rects 79 80 17402 (by decide) (by decide)

private theorem strip52 : Covers rects 80 81 17402 :=
  covers_strip rects 80 81 17402 (by decide) (by decide)

private theorem strip53 : Covers rects 81 82 17402 :=
  covers_strip rects 81 82 17402 (by decide) (by decide)

private theorem strip54 : Covers rects 82 83 17402 :=
  covers_strip rects 82 83 17402 (by decide) (by decide)

private theorem strip55 : Covers rects 83 84 17402 :=
  covers_strip rects 83 84 17402 (by decide) (by decide)

private theorem strip56 : Covers rects 84 85 17402 :=
  covers_strip rects 84 85 17402 (by decide) (by decide)

private theorem strip57 : Covers rects 85 86 17402 :=
  covers_strip rects 85 86 17402 (by decide) (by decide)

private theorem strip58 : Covers rects 86 87 17402 :=
  covers_strip rects 86 87 17402 (by decide) (by decide)

private theorem strip59 : Covers rects 87 89 17402 :=
  covers_strip rects 87 89 17402 (by decide) (by decide)

private theorem strip60 : Covers rects 89 91 17402 :=
  covers_strip rects 89 91 17402 (by decide) (by decide)

private theorem strip61 : Covers rects 91 93 17402 :=
  covers_strip rects 91 93 17402 (by decide) (by decide)

private theorem strip62 : Covers rects 93 94 17402 :=
  covers_strip rects 93 94 17402 (by decide) (by decide)

private theorem strip63 : Covers rects 94 96 17402 :=
  covers_strip rects 94 96 17402 (by decide) (by decide)

private theorem strip64 : Covers rects 96 98 17402 :=
  covers_strip rects 96 98 17402 (by decide) (by decide)

private theorem strip65 : Covers rects 98 100 17402 :=
  covers_strip rects 98 100 17402 (by decide) (by decide)

private theorem strip66 : Covers rects 100 101 17402 :=
  covers_strip rects 100 101 17402 (by decide) (by decide)

private theorem strip67 : Covers rects 101 103 17402 :=
  covers_strip rects 101 103 17402 (by decide) (by decide)

private theorem strip68 : Covers rects 103 105 17402 :=
  covers_strip rects 103 105 17402 (by decide) (by decide)

private theorem strip69 : Covers rects 105 107 17402 :=
  covers_strip rects 105 107 17402 (by decide) (by decide)

private theorem strip70 : Covers rects 107 109 17402 :=
  covers_strip rects 107 109 17402 (by decide) (by decide)

private theorem strip71 : Covers rects 109 111 17402 :=
  covers_strip rects 109 111 17402 (by decide) (by decide)

private theorem strip72 : Covers rects 111 115 17402 :=
  covers_strip rects 111 115 17402 (by decide) (by decide)

private theorem strip73 : Covers rects 115 118 17402 :=
  covers_strip rects 115 118 17402 (by decide) (by decide)

private theorem strip74 : Covers rects 118 122 17402 :=
  covers_strip rects 118 122 17402 (by decide) (by decide)

private theorem strip75 : Covers rects 122 125 17402 :=
  covers_strip rects 122 125 17402 (by decide) (by decide)

private theorem strip76 : Covers rects 125 129 17402 :=
  covers_strip rects 125 129 17402 (by decide) (by decide)

private theorem strip77 : Covers rects 129 132 17402 :=
  covers_strip rects 129 132 17402 (by decide) (by decide)

private theorem strip78 : Covers rects 132 136 17402 :=
  covers_strip rects 132 136 17402 (by decide) (by decide)

private theorem strip79 : Covers rects 136 140 17402 :=
  covers_strip rects 136 140 17402 (by decide) (by decide)

private theorem strip80 : Covers rects 140 144 17402 :=
  covers_strip rects 140 144 17402 (by decide) (by decide)

private theorem strip81 : Covers rects 144 147 17402 :=
  covers_strip rects 144 147 17402 (by decide) (by decide)

private theorem strip82 : Covers rects 147 151 17402 :=
  covers_strip rects 147 151 17402 (by decide) (by decide)

private theorem strip83 : Covers rects 151 154 17402 :=
  covers_strip rects 151 154 17402 (by decide) (by decide)

private theorem strip84 : Covers rects 154 158 17402 :=
  covers_strip rects 154 158 17402 (by decide) (by decide)

private theorem strip85 : Covers rects 158 161 17402 :=
  covers_strip rects 158 161 17402 (by decide) (by decide)

private theorem strip86 : Covers rects 161 165 17402 :=
  covers_strip rects 161 165 17402 (by decide) (by decide)

private theorem strip87 : Covers rects 165 169 17402 :=
  covers_strip rects 165 169 17402 (by decide) (by decide)

private theorem strip88 : Covers rects 169 173 17402 :=
  covers_strip rects 169 173 17402 (by decide) (by decide)

private theorem strip89 : Covers rects 173 176 17402 :=
  covers_strip rects 173 176 17402 (by decide) (by decide)

private theorem strip90 : Covers rects 176 180 17402 :=
  covers_strip rects 176 180 17402 (by decide) (by decide)

private theorem strip91 : Covers rects 180 183 17402 :=
  covers_strip rects 180 183 17402 (by decide) (by decide)

private theorem strip92 : Covers rects 183 187 17402 :=
  covers_strip rects 183 187 17402 (by decide) (by decide)

private theorem strip93 : Covers rects 187 194 17402 :=
  covers_strip rects 187 194 17402 (by decide) (by decide)

private theorem strip94 : Covers rects 194 202 17402 :=
  covers_strip rects 194 202 17402 (by decide) (by decide)

private theorem strip95 : Covers rects 202 209 17402 :=
  covers_strip rects 202 209 17402 (by decide) (by decide)

private theorem strip96 : Covers rects 209 216 17402 :=
  covers_strip rects 209 216 17402 (by decide) (by decide)

private theorem strip97 : Covers rects 216 223 17402 :=
  covers_strip rects 216 223 17402 (by decide) (by decide)

private theorem strip98 : Covers rects 223 231 17402 :=
  covers_strip rects 223 231 17402 (by decide) (by decide)

private theorem strip99 : Covers rects 231 238 17402 :=
  covers_strip rects 231 238 17402 (by decide) (by decide)

private theorem strip100 : Covers rects 238 245 17402 :=
  covers_strip rects 238 245 17402 (by decide) (by decide)

private theorem strip101 : Covers rects 245 252 17402 :=
  covers_strip rects 245 252 17402 (by decide) (by decide)

private theorem strip102 : Covers rects 252 260 17402 :=
  covers_strip rects 252 260 17402 (by decide) (by decide)

private theorem strip103 : Covers rects 260 267 17402 :=
  covers_strip rects 260 267 17402 (by decide) (by decide)

private theorem strip104 : Covers rects 267 274 17402 :=
  covers_strip rects 267 274 17402 (by decide) (by decide)

private theorem strip105 : Covers rects 274 281 17402 :=
  covers_strip rects 274 281 17402 (by decide) (by decide)

private theorem strip106 : Covers rects 281 289 17402 :=
  covers_strip rects 281 289 17402 (by decide) (by decide)

private theorem strip107 : Covers rects 289 296 17402 :=
  covers_strip rects 289 296 17402 (by decide) (by decide)

private theorem strip108 : Covers rects 296 303 17402 :=
  covers_strip rects 296 303 17402 (by decide) (by decide)

private theorem strip109 : Covers rects 303 310 17402 :=
  covers_strip rects 303 310 17402 (by decide) (by decide)

private theorem strip110 : Covers rects 310 318 17402 :=
  covers_strip rects 310 318 17402 (by decide) (by decide)

private theorem strip111 : Covers rects 318 332 17402 :=
  covers_strip rects 318 332 17402 (by decide) (by decide)

private theorem strip112 : Covers rects 332 347 17402 :=
  covers_strip rects 332 347 17402 (by decide) (by decide)

private theorem strip113 : Covers rects 347 376 17402 :=
  covers_strip rects 347 376 17402 (by decide) (by decide)

private theorem strip114 : Covers rects 376 405 17402 :=
  covers_strip rects 376 405 17402 (by decide) (by decide)

private theorem strip115 : Covers rects 405 434 17402 :=
  covers_strip rects 405 434 17402 (by decide) (by decide)

private theorem strip116 : Covers rects 434 463 17402 :=
  covers_strip rects 434 463 17402 (by decide) (by decide)

private theorem strip117 : Covers rects 463 521 17402 :=
  covers_strip rects 463 521 17402 (by decide) (by decide)

private theorem strip118 : Covers rects 521 579 17402 :=
  covers_strip rects 521 579 17402 (by decide) (by decide)

private theorem strip119 : Covers rects 579 637 17402 :=
  covers_strip rects 579 637 17402 (by decide) (by decide)

private theorem strip120 : Covers rects 637 695 17402 :=
  covers_strip rects 637 695 17402 (by decide) (by decide)

private theorem strip121 : Covers rects 695 753 17402 :=
  covers_strip rects 695 753 17402 (by decide) (by decide)

private theorem strip122 : Covers rects 753 811 17402 :=
  covers_strip rects 753 811 17402 (by decide) (by decide)

private theorem strip123 : Covers rects 811 869 17402 :=
  covers_strip rects 811 869 17402 (by decide) (by decide)

private theorem strip124 : Covers rects 869 898 17402 :=
  covers_strip rects 869 898 17402 (by decide) (by decide)

private theorem strip125 : Covers rects 898 912 17402 :=
  covers_strip rects 898 912 17402 (by decide) (by decide)

private theorem strip126 : Covers rects 912 919 17402 :=
  covers_strip rects 912 919 17402 (by decide) (by decide)

private theorem strip127 : Covers rects 919 927 17402 :=
  covers_strip rects 919 927 17402 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 17402 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 strip3)) (covers_join (covers_join strip4 strip5) (covers_join strip6 strip7))) (covers_join (covers_join (covers_join strip8 strip9) (covers_join strip10 strip11)) (covers_join (covers_join strip12 strip13) (covers_join strip14 strip15)))) (covers_join (covers_join (covers_join (covers_join strip16 strip17) (covers_join strip18 strip19)) (covers_join (covers_join strip20 strip21) (covers_join strip22 strip23))) (covers_join (covers_join (covers_join strip24 strip25) (covers_join strip26 strip27)) (covers_join (covers_join strip28 strip29) (covers_join strip30 strip31))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip32 strip33) (covers_join strip34 strip35)) (covers_join (covers_join strip36 strip37) (covers_join strip38 strip39))) (covers_join (covers_join (covers_join strip40 strip41) (covers_join strip42 strip43)) (covers_join (covers_join strip44 strip45) (covers_join strip46 strip47)))) (covers_join (covers_join (covers_join (covers_join strip48 strip49) (covers_join strip50 strip51)) (covers_join (covers_join strip52 strip53) (covers_join strip54 strip55))) (covers_join (covers_join (covers_join strip56 strip57) (covers_join strip58 strip59)) (covers_join (covers_join strip60 strip61) (covers_join strip62 strip63)))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip64 strip65) (covers_join strip66 strip67)) (covers_join (covers_join strip68 strip69) (covers_join strip70 strip71))) (covers_join (covers_join (covers_join strip72 strip73) (covers_join strip74 strip75)) (covers_join (covers_join strip76 strip77) (covers_join strip78 strip79)))) (covers_join (covers_join (covers_join (covers_join strip80 strip81) (covers_join strip82 strip83)) (covers_join (covers_join strip84 strip85) (covers_join strip86 strip87))) (covers_join (covers_join (covers_join strip88 strip89) (covers_join strip90 strip91)) (covers_join (covers_join strip92 strip93) (covers_join strip94 strip95))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip96 strip97) (covers_join strip98 strip99)) (covers_join (covers_join strip100 strip101) (covers_join strip102 strip103))) (covers_join (covers_join (covers_join strip104 strip105) (covers_join strip106 strip107)) (covers_join (covers_join strip108 strip109) (covers_join strip110 strip111)))) (covers_join (covers_join (covers_join (covers_join strip112 strip113) (covers_join strip114 strip115)) (covers_join (covers_join strip116 strip117) (covers_join strip118 strip119))) (covers_join (covers_join (covers_join strip120 strip121) (covers_join strip122 strip123)) (covers_join (covers_join strip124 strip125) (covers_join strip126 strip127)))))))
end Landau.Archive0526.Slab14
