import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab5
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨274, 281, 0, 40435⟩,
  ⟨281, 289, 0, 40435⟩,
  ⟨289, 303, 0, 40435⟩,
  ⟨303, 318, 0, 40435⟩,
  ⟨318, 332, 0, 40435⟩,
  ⟨332, 347, 0, 40435⟩,
  ⟨347, 376, 0, 40435⟩,
  ⟨376, 405, 0, 40435⟩,
  ⟨405, 434, 0, 40435⟩,
  ⟨434, 463, 0, 40435⟩,
  ⟨463, 521, 0, 40435⟩,
  ⟨521, 579, 0, 40435⟩,
  ⟨579, 637, 0, 40435⟩,
  ⟨637, 695, 0, 40435⟩,
  ⟨695, 753, 0, 40435⟩,
  ⟨753, 811, 0, 40435⟩,
  ⟨811, 869, 0, 40435⟩,
  ⟨869, 898, 0, 40435⟩,
  ⟨898, 912, 0, 40435⟩,
  ⟨912, 919, 0, 40435⟩,
  ⟨919, 927, 0, 40435⟩,
  ⟨154, 156, 0, 20217⟩,
  ⟨156, 158, 0, 20217⟩,
  ⟨158, 161, 0, 20217⟩,
  ⟨161, 165, 0, 20217⟩,
  ⟨165, 169, 0, 20217⟩,
  ⟨169, 173, 0, 20217⟩,
  ⟨173, 176, 0, 20217⟩,
  ⟨176, 180, 0, 20217⟩,
  ⟨180, 183, 0, 20217⟩,
  ⟨183, 187, 0, 20217⟩,
  ⟨187, 190, 0, 20217⟩,
  ⟨190, 194, 0, 20217⟩,
  ⟨194, 198, 0, 20217⟩,
  ⟨198, 202, 0, 20217⟩,
  ⟨202, 205, 0, 20217⟩,
  ⟨205, 209, 0, 20217⟩,
  ⟨209, 212, 0, 20217⟩,
  ⟨212, 216, 0, 20217⟩,
  ⟨216, 219, 0, 20217⟩,
  ⟨219, 223, 0, 20217⟩,
  ⟨223, 227, 0, 20217⟩,
  ⟨227, 231, 0, 20217⟩,
  ⟨231, 234, 0, 20217⟩,
  ⟨234, 238, 0, 20217⟩,
  ⟨238, 241, 0, 20217⟩,
  ⟨241, 245, 0, 20217⟩,
  ⟨245, 248, 0, 20217⟩,
  ⟨248, 252, 0, 20217⟩,
  ⟨252, 256, 0, 20217⟩,
  ⟨256, 260, 0, 20217⟩,
  ⟨260, 263, 0, 20217⟩,
  ⟨263, 267, 0, 20217⟩,
  ⟨267, 270, 0, 20217⟩,
  ⟨270, 274, 0, 20217⟩,
  ⟨146, 151, 0, 12000⟩,
  ⟨141, 145, 0, 10108⟩,
  ⟨140, 144, 0, 10000⟩,
  ⟨151, 154, 0, 10000⟩,
  ⟨3, 5, 0, 5054⟩,
  ⟨5, 7, 0, 5054⟩,
  ⟨7, 10, 0, 5054⟩,
  ⟨10, 14, 0, 5054⟩,
  ⟨14, 17, 0, 5054⟩,
  ⟨17, 21, 0, 5054⟩,
  ⟨21, 24, 0, 5054⟩,
  ⟨24, 28, 0, 5054⟩,
  ⟨28, 31, 0, 5054⟩,
  ⟨31, 33, 0, 5054⟩,
  ⟨33, 35, 0, 5054⟩,
  ⟨38, 42, 0, 5054⟩,
  ⟨42, 45, 0, 5054⟩,
  ⟨45, 49, 0, 5054⟩,
  ⟨49, 53, 0, 5054⟩,
  ⟨53, 57, 0, 5054⟩,
  ⟨57, 60, 0, 5000⟩,
  ⟨60, 64, 0, 5000⟩,
  ⟨64, 67, 0, 5000⟩,
  ⟨67, 71, 0, 5000⟩,
  ⟨71, 74, 0, 5000⟩,
  ⟨74, 78, 0, 5000⟩,
  ⟨78, 82, 0, 5000⟩,
  ⟨82, 86, 0, 5000⟩,
  ⟨86, 89, 0, 5000⟩,
  ⟨89, 93, 0, 5000⟩,
  ⟨93, 96, 0, 5000⟩,
  ⟨96, 100, 0, 5000⟩,
  ⟨100, 104, 0, 5000⟩,
  ⟨104, 108, 0, 5000⟩,
  ⟨108, 112, 0, 5000⟩,
  ⟨112, 116, 0, 5000⟩,
  ⟨116, 120, 0, 5000⟩,
  ⟨120, 124, 0, 5000⟩,
  ⟨124, 125, 0, 5000⟩,
  ⟨125, 128, 0, 5000⟩,
  ⟨128, 131, 0, 5000⟩,
  ⟨131, 135, 0, 5000⟩,
  ⟨135, 136, 0, 5000⟩,
  ⟨136, 138, 0, 5000⟩,
  ⟨138, 140, 0, 5000⟩,
  ⟨145, 146, 0, 5000⟩,
  ⟨0, 3, 0, 2527⟩,
  ⟨35, 38, 0, 2527⟩,
  ⟨0, 3, 2527, 5054⟩,
  ⟨35, 38, 2527, 5054⟩,
  ⟨57, 60, 5000, 10000⟩,
  ⟨64, 67, 5000, 10000⟩,
  ⟨71, 74, 5000, 10000⟩,
  ⟨78, 82, 5000, 10000⟩,
  ⟨82, 86, 5000, 10000⟩,
  ⟨86, 89, 5000, 10000⟩,
  ⟨89, 93, 5000, 10000⟩,
  ⟨93, 96, 5000, 10000⟩,
  ⟨96, 100, 5000, 10000⟩,
  ⟨100, 104, 5000, 10000⟩,
  ⟨104, 108, 5000, 10000⟩,
  ⟨108, 112, 5000, 10000⟩,
  ⟨112, 116, 5000, 10000⟩,
  ⟨116, 120, 5000, 10000⟩,
  ⟨120, 124, 5000, 10000⟩,
  ⟨124, 125, 5000, 10000⟩,
  ⟨125, 128, 5000, 10000⟩,
  ⟨128, 131, 5000, 10000⟩,
  ⟨131, 135, 5000, 10000⟩,
  ⟨135, 136, 5000, 10000⟩,
  ⟨136, 138, 5000, 10000⟩,
  ⟨138, 140, 5000, 10000⟩,
  ⟨145, 146, 5000, 10000⟩,
  ⟨60, 64, 5000, 8000⟩,
  ⟨67, 71, 5000, 8000⟩,
  ⟨74, 78, 5000, 8000⟩,
  ⟨3, 5, 5054, 10108⟩,
  ⟨5, 7, 5054, 10108⟩,
  ⟨10, 12, 5054, 10108⟩,
  ⟨12, 14, 5054, 10108⟩,
  ⟨17, 19, 5054, 10108⟩,
  ⟨24, 26, 5054, 10108⟩,
  ⟨38, 40, 5054, 10108⟩,
  ⟨40, 42, 5054, 10108⟩,
  ⟨42, 45, 5054, 10108⟩,
  ⟨45, 47, 5054, 10108⟩,
  ⟨47, 49, 5054, 10108⟩,
  ⟨49, 51, 5054, 10108⟩,
  ⟨51, 53, 5054, 10108⟩,
  ⟨53, 57, 5054, 10108⟩,
  ⟨0, 3, 5054, 7581⟩,
  ⟨7, 10, 5054, 7581⟩,
  ⟨14, 17, 5054, 7581⟩,
  ⟨19, 21, 5054, 7581⟩,
  ⟨21, 24, 5054, 7581⟩,
  ⟨26, 28, 5054, 7581⟩,
  ⟨28, 31, 5054, 7581⟩,
  ⟨31, 33, 5054, 7581⟩,
  ⟨33, 35, 5054, 7581⟩,
  ⟨35, 38, 5054, 7581⟩,
  ⟨0, 3, 7581, 10108⟩,
  ⟨7, 10, 7581, 10108⟩,
  ⟨14, 17, 7581, 10108⟩,
  ⟨19, 21, 7581, 10108⟩,
  ⟨21, 24, 7581, 10108⟩,
  ⟨26, 28, 7581, 10108⟩,
  ⟨28, 31, 7581, 10108⟩,
  ⟨31, 33, 7581, 10108⟩,
  ⟨33, 35, 7581, 10108⟩,
  ⟨35, 38, 7581, 10108⟩,
  ⟨60, 64, 8000, 16000⟩,
  ⟨67, 71, 8000, 16000⟩,
  ⟨74, 78, 8000, 16000⟩,
  ⟨78, 82, 10000, 20000⟩,
  ⟨82, 86, 10000, 20000⟩,
  ⟨89, 93, 10000, 20000⟩,
  ⟨131, 135, 10000, 20000⟩,
  ⟨151, 154, 10000, 20000⟩,
  ⟨135, 136, 10000, 15000⟩,
  ⟨125, 128, 10000, 12000⟩,
  ⟨136, 138, 10000, 12000⟩,
  ⟨57, 60, 10000, 10108⟩,
  ⟨64, 67, 10000, 10108⟩,
  ⟨71, 74, 10000, 10108⟩,
  ⟨86, 89, 10000, 10108⟩,
  ⟨93, 96, 10000, 10108⟩,
  ⟨96, 100, 10000, 10108⟩,
  ⟨100, 104, 10000, 10108⟩,
  ⟨104, 108, 10000, 10108⟩,
  ⟨108, 112, 10000, 10108⟩,
  ⟨112, 116, 10000, 10108⟩,
  ⟨116, 120, 10000, 10108⟩,
  ⟨120, 124, 10000, 10108⟩,
  ⟨124, 125, 10000, 10108⟩,
  ⟨128, 131, 10000, 10108⟩,
  ⟨138, 140, 10000, 10108⟩,
  ⟨140, 141, 10000, 10108⟩,
  ⟨145, 146, 10000, 10108⟩,
  ⟨57, 63, 10108, 20217⟩,
  ⟨64, 67, 10108, 20217⟩,
  ⟨69, 75, 10108, 20217⟩,
  ⟨75, 82, 10108, 20217⟩,
  ⟨82, 88, 10108, 20217⟩,
  ⟨88, 94, 10108, 20217⟩,
  ⟨94, 100, 10108, 20217⟩,
  ⟨100, 107, 10108, 20217⟩,
  ⟨107, 113, 10108, 20217⟩,
  ⟨113, 119, 10108, 20217⟩,
  ⟨119, 125, 10108, 20217⟩,
  ⟨128, 132, 10108, 20217⟩,
  ⟨138, 145, 10108, 20217⟩,
  ⟨145, 151, 10108, 20217⟩,
  ⟨151, 158, 10108, 20217⟩,
  ⟨0, 3, 10108, 12635⟩,
  ⟨3, 5, 10108, 12635⟩,
  ⟨5, 7, 10108, 12635⟩,
  ⟨7, 10, 10108, 12635⟩,
  ⟨10, 12, 10108, 12635⟩,
  ⟨12, 14, 10108, 12635⟩,
  ⟨14, 17, 10108, 12635⟩,
  ⟨17, 19, 10108, 12635⟩,
  ⟨19, 21, 10108, 12635⟩,
  ⟨21, 24, 10108, 12635⟩,
  ⟨24, 26, 10108, 12635⟩,
  ⟨26, 28, 10108, 12635⟩,
  ⟨28, 31, 10108, 12635⟩,
  ⟨31, 33, 10108, 12635⟩,
  ⟨33, 35, 10108, 12635⟩,
  ⟨35, 38, 10108, 12635⟩,
  ⟨38, 40, 10108, 12635⟩,
  ⟨40, 41, 10108, 12635⟩,
  ⟨41, 42, 10108, 12635⟩,
  ⟨42, 43, 10108, 12635⟩,
  ⟨43, 44, 10108, 12635⟩,
  ⟨44, 45, 10108, 12635⟩,
  ⟨45, 46, 10108, 12635⟩,
  ⟨46, 47, 10108, 12635⟩,
  ⟨47, 48, 10108, 12635⟩,
  ⟨48, 49, 10108, 12635⟩,
  ⟨49, 50, 10108, 12635⟩,
  ⟨50, 51, 10108, 12635⟩,
  ⟨51, 53, 10108, 12635⟩,
  ⟨53, 55, 10108, 12635⟩,
  ⟨55, 57, 10108, 12635⟩,
  ⟨121, 126, 12000, 24000⟩,
  ⟨126, 131, 12000, 24000⟩,
  ⟨136, 141, 12000, 24000⟩,
  ⟨0, 3, 12635, 15162⟩,
  ⟨3, 5, 12635, 15162⟩,
  ⟨5, 7, 12635, 15162⟩,
  ⟨7, 10, 12635, 15162⟩,
  ⟨10, 12, 12635, 15162⟩,
  ⟨12, 14, 12635, 15162⟩,
  ⟨14, 17, 12635, 15162⟩,
  ⟨17, 19, 12635, 15162⟩,
  ⟨19, 21, 12635, 15162⟩,
  ⟨21, 24, 12635, 15162⟩,
  ⟨24, 26, 12635, 15162⟩,
  ⟨26, 28, 12635, 15162⟩,
  ⟨28, 31, 12635, 15162⟩,
  ⟨31, 33, 12635, 15162⟩,
  ⟨33, 35, 12635, 15162⟩,
  ⟨35, 36, 12635, 15162⟩,
  ⟨36, 37, 12635, 15162⟩,
  ⟨37, 38, 12635, 15162⟩,
  ⟨38, 39, 12635, 15162⟩,
  ⟨50, 51, 12635, 15162⟩,
  ⟨51, 52, 12635, 15162⟩,
  ⟨52, 53, 12635, 15162⟩,
  ⟨53, 54, 12635, 15162⟩,
  ⟨54, 55, 12635, 15162⟩,
  ⟨55, 57, 12635, 15162⟩,
  ⟨39, 40, 12635, 13898⟩,
  ⟨40, 41, 12635, 13898⟩,
  ⟨41, 42, 12635, 13898⟩,
  ⟨42, 43, 12635, 13898⟩,
  ⟨43, 44, 12635, 13898⟩,
  ⟨44, 45, 12635, 13898⟩,
  ⟨45, 46, 12635, 13898⟩,
  ⟨46, 47, 12635, 13898⟩,
  ⟨47, 48, 12635, 13898⟩,
  ⟨48, 49, 12635, 13898⟩,
  ⟨49, 50, 12635, 13898⟩,
  ⟨39, 40, 13898, 15162⟩,
  ⟨40, 41, 13898, 15162⟩,
  ⟨41, 42, 13898, 15162⟩,
  ⟨42, 43, 13898, 15162⟩,
  ⟨43, 44, 13898, 15162⟩,
  ⟨44, 45, 13898, 15162⟩,
  ⟨45, 46, 13898, 15162⟩,
  ⟨46, 47, 13898, 15162⟩,
  ⟨47, 48, 13898, 15162⟩,
  ⟨48, 49, 13898, 15162⟩,
  ⟨49, 50, 13898, 15162⟩,
  ⟨135, 136, 15000, 20000⟩,
  ⟨55, 57, 15162, 20217⟩,
  ⟨0, 3, 15162, 17689⟩,
  ⟨3, 5, 15162, 17689⟩,
  ⟨5, 7, 15162, 17689⟩,
  ⟨7, 10, 15162, 17689⟩,
  ⟨10, 12, 15162, 17689⟩,
  ⟨12, 14, 15162, 17689⟩,
  ⟨14, 17, 15162, 17689⟩,
  ⟨17, 19, 15162, 17689⟩,
  ⟨19, 21, 15162, 17689⟩,
  ⟨21, 24, 15162, 17689⟩,
  ⟨24, 26, 15162, 17689⟩,
  ⟨26, 28, 15162, 17689⟩,
  ⟨28, 31, 15162, 17689⟩,
  ⟨31, 33, 15162, 17689⟩,
  ⟨33, 34, 15162, 17689⟩,
  ⟨34, 35, 15162, 17689⟩,
  ⟨35, 36, 15162, 17689⟩,
  ⟨47, 48, 15162, 17689⟩,
  ⟨48, 49, 15162, 17689⟩,
  ⟨49, 50, 15162, 17689⟩,
  ⟨50, 51, 15162, 17689⟩,
  ⟨51, 53, 15162, 17689⟩,
  ⟨53, 55, 15162, 17689⟩,
  ⟨36, 37, 15162, 16425⟩,
  ⟨37, 38, 15162, 16425⟩,
  ⟨38, 39, 15162, 16425⟩,
  ⟨40, 41, 15162, 16425⟩,
  ⟨41, 42, 15162, 16425⟩,
  ⟨42, 43, 15162, 16425⟩,
  ⟨43, 44, 15162, 16425⟩,
  ⟨44, 45, 15162, 16425⟩,
  ⟨45, 46, 15162, 16425⟩,
  ⟨46, 47, 15162, 16425⟩,
  ⟨39, 40, 15162, 15793⟩,
  ⟨39, 40, 15793, 16425⟩,
  ⟨60, 64, 16000, 24000⟩,
  ⟨67, 71, 16000, 24000⟩,
  ⟨74, 78, 16000, 24000⟩,
  ⟨36, 37, 16425, 17689⟩,
  ⟨37, 38, 16425, 17689⟩,
  ⟨39, 40, 16425, 17689⟩,
  ⟨40, 41, 16425, 17689⟩,
  ⟨41, 42, 16425, 17689⟩,
  ⟨42, 43, 16425, 17689⟩,
  ⟨43, 44, 16425, 17689⟩,
  ⟨44, 45, 16425, 17689⟩,
  ⟨45, 46, 16425, 17689⟩,
  ⟨46, 47, 16425, 17689⟩,
  ⟨38, 39, 16425, 17057⟩,
  ⟨38, 39, 17057, 17689⟩,
  ⟨0, 3, 17689, 20217⟩,
  ⟨3, 5, 17689, 20217⟩,
  ⟨5, 7, 17689, 20217⟩,
  ⟨7, 10, 17689, 20217⟩,
  ⟨10, 12, 17689, 20217⟩,
  ⟨12, 14, 17689, 20217⟩,
  ⟨14, 17, 17689, 20217⟩,
  ⟨17, 19, 17689, 20217⟩,
  ⟨19, 21, 17689, 20217⟩,
  ⟨21, 22, 17689, 20217⟩,
  ⟨22, 24, 17689, 20217⟩,
  ⟨24, 26, 17689, 20217⟩,
  ⟨26, 28, 17689, 20217⟩,
  ⟨28, 29, 17689, 20217⟩,
  ⟨29, 31, 17689, 20217⟩,
  ⟨31, 32, 17689, 20217⟩,
  ⟨32, 33, 17689, 20217⟩,
  ⟨48, 49, 17689, 20217⟩,
  ⟨49, 50, 17689, 20217⟩,
  ⟨50, 51, 17689, 20217⟩,
  ⟨51, 52, 17689, 20217⟩,
  ⟨52, 53, 17689, 20217⟩,
  ⟨53, 54, 17689, 20217⟩,
  ⟨54, 55, 17689, 20217⟩,
  ⟨33, 34, 17689, 18953⟩,
  ⟨34, 35, 17689, 18953⟩,
  ⟨35, 36, 17689, 18953⟩,
  ⟨36, 37, 17689, 18953⟩,
  ⟨39, 40, 17689, 18953⟩,
  ⟨40, 41, 17689, 18953⟩,
  ⟨41, 42, 17689, 18953⟩,
  ⟨42, 43, 17689, 18953⟩,
  ⟨43, 44, 17689, 18953⟩,
  ⟨44, 45, 17689, 18953⟩,
  ⟨45, 46, 17689, 18953⟩,
  ⟨46, 47, 17689, 18953⟩,
  ⟨47, 48, 17689, 18953⟩,
  ⟨37, 38, 17689, 18321⟩,
  ⟨38, 39, 17689, 18321⟩,
  ⟨37, 38, 18321, 18953⟩,
  ⟨38, 39, 18321, 18953⟩,
  ⟨33, 34, 18953, 20217⟩,
  ⟨34, 35, 18953, 20217⟩,
  ⟨35, 36, 18953, 20217⟩,
  ⟨36, 37, 18953, 20217⟩,
  ⟨37, 38, 18953, 20217⟩,
  ⟨38, 39, 18953, 20217⟩,
  ⟨39, 40, 18953, 20217⟩,
  ⟨40, 41, 18953, 20217⟩,
  ⟨41, 42, 18953, 20217⟩,
  ⟨42, 43, 18953, 20217⟩,
  ⟨43, 44, 18953, 20217⟩,
  ⟨44, 45, 18953, 20217⟩,
  ⟨45, 46, 18953, 20217⟩,
  ⟨46, 47, 18953, 20217⟩,
  ⟨47, 48, 18953, 20217⟩,
  ⟨82, 86, 20000, 30000⟩,
  ⟨131, 135, 20000, 24000⟩,
  ⟨135, 136, 20000, 20217⟩,
  ⟨165, 173, 20217, 40435⟩,
  ⟨173, 176, 20217, 40435⟩,
  ⟨176, 180, 20217, 40435⟩,
  ⟨180, 183, 20217, 40435⟩,
  ⟨183, 187, 20217, 40435⟩,
  ⟨187, 190, 20217, 40435⟩,
  ⟨190, 196, 20217, 40435⟩,
  ⟨196, 202, 20217, 40435⟩,
  ⟨202, 205, 20217, 40435⟩,
  ⟨205, 209, 20217, 40435⟩,
  ⟨209, 212, 20217, 40435⟩,
  ⟨212, 219, 20217, 40435⟩,
  ⟨219, 223, 20217, 40435⟩,
  ⟨223, 227, 20217, 40435⟩,
  ⟨227, 231, 20217, 40435⟩,
  ⟨231, 234, 20217, 40435⟩,
  ⟨234, 238, 20217, 40435⟩,
  ⟨238, 245, 20217, 40435⟩,
  ⟨245, 248, 20217, 40435⟩,
  ⟨248, 252, 20217, 40435⟩,
  ⟨252, 256, 20217, 40435⟩,
  ⟨256, 260, 20217, 40435⟩,
  ⟨260, 263, 20217, 40435⟩,
  ⟨263, 267, 20217, 40435⟩,
  ⟨267, 270, 20217, 40435⟩,
  ⟨270, 274, 20217, 40435⟩,
  ⟨78, 82, 20217, 30326⟩,
  ⟨86, 89, 20217, 30326⟩,
  ⟨88, 94, 20217, 30326⟩,
  ⟨94, 100, 20217, 30326⟩,
  ⟨100, 107, 20217, 30326⟩,
  ⟨107, 113, 20217, 30326⟩,
  ⟨113, 119, 20217, 30326⟩,
  ⟨119, 125, 20217, 30326⟩,
  ⟨125, 132, 20217, 30326⟩,
  ⟨132, 138, 20217, 30326⟩,
  ⟨138, 145, 20217, 30326⟩,
  ⟨145, 151, 20217, 30326⟩,
  ⟨151, 158, 20217, 30326⟩,
  ⟨158, 165, 20217, 30326⟩,
  ⟨57, 60, 20217, 30217⟩,
  ⟨64, 67, 20217, 30217⟩,
  ⟨71, 74, 20217, 30217⟩,
  ⟨45, 49, 20217, 28217⟩,
  ⟨49, 53, 20217, 28217⟩,
  ⟨53, 57, 20217, 28217⟩,
  ⟨44, 45, 20217, 25271⟩,
  ⟨0, 3, 20217, 22744⟩,
  ⟨3, 5, 20217, 22744⟩,
  ⟨5, 7, 20217, 22744⟩,
  ⟨7, 10, 20217, 22744⟩,
  ⟨10, 12, 20217, 22744⟩,
  ⟨12, 14, 20217, 22744⟩,
  ⟨14, 17, 20217, 22744⟩,
  ⟨17, 19, 20217, 22744⟩,
  ⟨19, 21, 20217, 22744⟩,
  ⟨21, 24, 20217, 22744⟩,
  ⟨24, 26, 20217, 22744⟩,
  ⟨26, 28, 20217, 22744⟩,
  ⟨28, 31, 20217, 22744⟩,
  ⟨31, 33, 20217, 22744⟩,
  ⟨33, 35, 20217, 22744⟩,
  ⟨35, 36, 20217, 22744⟩,
  ⟨36, 38, 20217, 22744⟩,
  ⟨38, 39, 20217, 22744⟩,
  ⟨39, 40, 20217, 22744⟩,
  ⟨40, 41, 20217, 22744⟩,
  ⟨41, 42, 20217, 22744⟩,
  ⟨42, 43, 20217, 22744⟩,
  ⟨43, 44, 20217, 22744⟩,
  ⟨0, 3, 22744, 25271⟩,
  ⟨3, 5, 22744, 25271⟩,
  ⟨5, 7, 22744, 25271⟩,
  ⟨7, 10, 22744, 25271⟩,
  ⟨10, 12, 22744, 25271⟩,
  ⟨12, 14, 22744, 25271⟩,
  ⟨14, 17, 22744, 25271⟩,
  ⟨17, 19, 22744, 25271⟩,
  ⟨19, 21, 22744, 25271⟩,
  ⟨21, 24, 22744, 25271⟩,
  ⟨24, 26, 22744, 25271⟩,
  ⟨26, 28, 22744, 25271⟩,
  ⟨28, 31, 22744, 25271⟩,
  ⟨31, 33, 22744, 25271⟩,
  ⟨33, 35, 22744, 25271⟩,
  ⟨35, 36, 22744, 25271⟩,
  ⟨36, 37, 22744, 25271⟩,
  ⟨37, 38, 22744, 25271⟩,
  ⟨38, 39, 22744, 25271⟩,
  ⟨39, 40, 22744, 25271⟩,
  ⟨40, 41, 22744, 25271⟩,
  ⟨41, 42, 22744, 25271⟩,
  ⟨42, 43, 22744, 25271⟩,
  ⟨43, 44, 22744, 25271⟩,
  ⟨101, 106, 24000, 36000⟩,
  ⟨106, 111, 24000, 36000⟩,
  ⟨111, 116, 24000, 36000⟩,
  ⟨116, 121, 24000, 36000⟩,
  ⟨121, 126, 24000, 36000⟩,
  ⟨126, 131, 24000, 36000⟩,
  ⟨131, 136, 24000, 36000⟩,
  ⟨136, 141, 24000, 36000⟩,
  ⟨141, 146, 24000, 36000⟩,
  ⟨146, 151, 24000, 36000⟩,
  ⟨74, 78, 24000, 34000⟩,
  ⟨96, 100, 24000, 34000⟩,
  ⟨100, 101, 24000, 34000⟩,
  ⟨60, 64, 24000, 32000⟩,
  ⟨67, 71, 24000, 32000⟩,
  ⟨44, 45, 25271, 30326⟩,
  ⟨0, 3, 25271, 27798⟩,
  ⟨3, 5, 25271, 27798⟩,
  ⟨5, 7, 25271, 27798⟩,
  ⟨7, 10, 25271, 27798⟩,
  ⟨10, 12, 25271, 27798⟩,
  ⟨12, 14, 25271, 27798⟩,
  ⟨14, 17, 25271, 27798⟩,
  ⟨17, 19, 25271, 27798⟩,
  ⟨19, 21, 25271, 27798⟩,
  ⟨21, 24, 25271, 27798⟩,
  ⟨24, 26, 25271, 27798⟩,
  ⟨26, 28, 25271, 27798⟩,
  ⟨28, 31, 25271, 27798⟩,
  ⟨31, 33, 25271, 27798⟩,
  ⟨33, 35, 25271, 27798⟩,
  ⟨35, 36, 25271, 27798⟩,
  ⟨36, 37, 25271, 27798⟩,
  ⟨37, 38, 25271, 27798⟩,
  ⟨38, 39, 25271, 27798⟩,
  ⟨39, 40, 25271, 27798⟩,
  ⟨40, 41, 25271, 27798⟩,
  ⟨41, 42, 25271, 27798⟩,
  ⟨42, 43, 25271, 27798⟩,
  ⟨43, 44, 25271, 27798⟩,
  ⟨0, 3, 27798, 30326⟩,
  ⟨3, 5, 27798, 30326⟩,
  ⟨5, 7, 27798, 30326⟩,
  ⟨7, 10, 27798, 30326⟩,
  ⟨10, 12, 27798, 30326⟩,
  ⟨12, 14, 27798, 30326⟩,
  ⟨14, 17, 27798, 30326⟩,
  ⟨17, 19, 27798, 30326⟩,
  ⟨19, 21, 27798, 30326⟩,
  ⟨21, 24, 27798, 30326⟩,
  ⟨24, 26, 27798, 30326⟩,
  ⟨26, 28, 27798, 30326⟩,
  ⟨28, 31, 27798, 30326⟩,
  ⟨31, 33, 27798, 30326⟩,
  ⟨33, 35, 27798, 30326⟩,
  ⟨35, 36, 27798, 30326⟩,
  ⟨36, 37, 27798, 30326⟩,
  ⟨37, 38, 27798, 30326⟩,
  ⟨38, 39, 27798, 30326⟩,
  ⟨39, 40, 27798, 30326⟩,
  ⟨40, 41, 27798, 30326⟩,
  ⟨41, 42, 27798, 30326⟩,
  ⟨42, 43, 27798, 30326⟩,
  ⟨43, 44, 27798, 30326⟩,
  ⟨45, 49, 28217, 33217⟩,
  ⟨49, 53, 28217, 33217⟩,
  ⟨53, 57, 28217, 33217⟩,
  ⟨78, 80, 30000, 35000⟩,
  ⟨80, 82, 30000, 35000⟩,
  ⟨82, 84, 30000, 35000⟩,
  ⟨84, 86, 30000, 35000⟩,
  ⟨89, 93, 30000, 35000⟩,
  ⟨57, 60, 30217, 35217⟩,
  ⟨64, 67, 30217, 35217⟩,
  ⟨71, 74, 30217, 35217⟩,
  ⟨151, 158, 30326, 40435⟩,
  ⟨158, 165, 30326, 40435⟩,
  ⟨43, 45, 30326, 40326⟩,
  ⟨86, 89, 30326, 35326⟩,
  ⟨93, 96, 30326, 35326⟩,
  ⟨0, 1, 30326, 32853⟩,
  ⟨1, 3, 30326, 32853⟩,
  ⟨3, 5, 30326, 32853⟩,
  ⟨5, 7, 30326, 32853⟩,
  ⟨7, 10, 30326, 32853⟩,
  ⟨10, 12, 30326, 32853⟩,
  ⟨12, 14, 30326, 32853⟩,
  ⟨14, 15, 30326, 32853⟩,
  ⟨15, 17, 30326, 32853⟩,
  ⟨17, 19, 30326, 32853⟩,
  ⟨19, 21, 30326, 32853⟩,
  ⟨21, 22, 30326, 32853⟩,
  ⟨22, 24, 30326, 32853⟩,
  ⟨24, 26, 30326, 32853⟩,
  ⟨26, 28, 30326, 32853⟩,
  ⟨28, 29, 30326, 32853⟩,
  ⟨29, 31, 30326, 32853⟩,
  ⟨31, 33, 30326, 32853⟩,
  ⟨33, 35, 30326, 32853⟩,
  ⟨35, 36, 30326, 32853⟩,
  ⟨36, 37, 30326, 32853⟩,
  ⟨37, 38, 30326, 32853⟩,
  ⟨38, 39, 30326, 32853⟩,
  ⟨39, 40, 30326, 32853⟩,
  ⟨40, 41, 30326, 32853⟩,
  ⟨41, 42, 30326, 32853⟩,
  ⟨42, 43, 30326, 31589⟩,
  ⟨42, 43, 31589, 32853⟩,
  ⟨60, 64, 32000, 36217⟩,
  ⟨67, 71, 32000, 36217⟩,
  ⟨0, 3, 32853, 35380⟩,
  ⟨3, 5, 32853, 35380⟩,
  ⟨5, 7, 32853, 35380⟩,
  ⟨7, 10, 32853, 35380⟩,
  ⟨10, 12, 32853, 35380⟩,
  ⟨12, 14, 32853, 35380⟩,
  ⟨14, 17, 32853, 35380⟩,
  ⟨17, 19, 32853, 35380⟩,
  ⟨19, 21, 32853, 35380⟩,
  ⟨21, 24, 32853, 35380⟩,
  ⟨24, 26, 32853, 35380⟩,
  ⟨26, 28, 32853, 35380⟩,
  ⟨28, 31, 32853, 35380⟩,
  ⟨31, 33, 32853, 35380⟩,
  ⟨33, 35, 32853, 35380⟩,
  ⟨35, 36, 32853, 35380⟩,
  ⟨36, 38, 32853, 35380⟩,
  ⟨38, 39, 32853, 35380⟩,
  ⟨39, 40, 32853, 35380⟩,
  ⟨40, 41, 32853, 35380⟩,
  ⟨41, 42, 32853, 35380⟩,
  ⟨42, 43, 32853, 34116⟩,
  ⟨45, 47, 33217, 38217⟩,
  ⟨47, 49, 33217, 38217⟩,
  ⟨49, 51, 33217, 38217⟩,
  ⟨51, 53, 33217, 38217⟩,
  ⟨53, 55, 33217, 38217⟩,
  ⟨55, 57, 33217, 38217⟩,
  ⟨74, 76, 34000, 40435⟩,
  ⟨76, 78, 34000, 40435⟩,
  ⟨96, 98, 34000, 40435⟩,
  ⟨98, 100, 34000, 40435⟩,
  ⟨100, 101, 34000, 39000⟩,
  ⟨42, 43, 34116, 35380⟩,
  ⟨78, 80, 35000, 40000⟩,
  ⟨80, 82, 35000, 40000⟩,
  ⟨82, 84, 35000, 40000⟩,
  ⟨84, 86, 35000, 40000⟩,
  ⟨89, 91, 35000, 40000⟩,
  ⟨91, 93, 35000, 40000⟩,
  ⟨57, 60, 35217, 40217⟩,
  ⟨64, 67, 35217, 40217⟩,
  ⟨71, 74, 35217, 40217⟩,
  ⟨86, 89, 35326, 40326⟩,
  ⟨93, 96, 35326, 40326⟩,
  ⟨0, 1, 35380, 37907⟩,
  ⟨1, 3, 35380, 37907⟩,
  ⟨3, 5, 35380, 37907⟩,
  ⟨5, 7, 35380, 37907⟩,
  ⟨7, 8, 35380, 37907⟩,
  ⟨8, 10, 35380, 37907⟩,
  ⟨10, 12, 35380, 37907⟩,
  ⟨12, 14, 35380, 37907⟩,
  ⟨14, 15, 35380, 37907⟩,
  ⟨15, 17, 35380, 37907⟩,
  ⟨17, 19, 35380, 37907⟩,
  ⟨19, 21, 35380, 37907⟩,
  ⟨21, 22, 35380, 37907⟩,
  ⟨22, 24, 35380, 37907⟩,
  ⟨24, 25, 35380, 37907⟩,
  ⟨25, 26, 35380, 37907⟩,
  ⟨26, 28, 35380, 37907⟩,
  ⟨28, 29, 35380, 37907⟩,
  ⟨29, 30, 35380, 37907⟩,
  ⟨30, 31, 35380, 37907⟩,
  ⟨31, 32, 35380, 37907⟩,
  ⟨32, 33, 35380, 37907⟩,
  ⟨33, 34, 35380, 37907⟩,
  ⟨34, 35, 35380, 37907⟩,
  ⟨35, 36, 35380, 37907⟩,
  ⟨36, 37, 35380, 37907⟩,
  ⟨37, 38, 35380, 37907⟩,
  ⟨38, 39, 35380, 37907⟩,
  ⟨39, 40, 35380, 37907⟩,
  ⟨40, 41, 35380, 37907⟩,
  ⟨41, 42, 35380, 37907⟩,
  ⟨42, 43, 35380, 36011⟩,
  ⟨101, 105, 36000, 40435⟩,
  ⟨105, 109, 36000, 40435⟩,
  ⟨109, 113, 36000, 40435⟩,
  ⟨113, 117, 36000, 40435⟩,
  ⟨117, 121, 36000, 40435⟩,
  ⟨121, 125, 36000, 40435⟩,
  ⟨125, 129, 36000, 40435⟩,
  ⟨129, 133, 36000, 40435⟩,
  ⟨133, 137, 36000, 40435⟩,
  ⟨137, 141, 36000, 40435⟩,
  ⟨141, 145, 36000, 40435⟩,
  ⟨145, 149, 36000, 40435⟩,
  ⟨149, 151, 36000, 40435⟩,
  ⟨42, 43, 36011, 36169⟩,
  ⟨42, 43, 36169, 36248⟩,
  ⟨60, 64, 36217, 40435⟩,
  ⟨67, 71, 36217, 40435⟩,
  ⟨42, 43, 36248, 36287⟩,
  ⟨42, 43, 36287, 36307⟩,
  ⟨42, 43, 36307, 36317⟩,
  ⟨42, 43, 36317, 36327⟩,
  ⟨42, 43, 36327, 36331⟩,
  ⟨42, 43, 36331, 36332⟩,
  ⟨42, 43, 36332, 36349⟩,
  ⟨42, 43, 36349, 40435⟩,
  ⟨0, 3, 37907, 40435⟩,
  ⟨3, 5, 37907, 40435⟩,
  ⟨5, 7, 37907, 40435⟩,
  ⟨7, 10, 37907, 40435⟩,
  ⟨10, 12, 37907, 40435⟩,
  ⟨12, 14, 37907, 40435⟩,
  ⟨14, 17, 37907, 40435⟩,
  ⟨17, 19, 37907, 40435⟩,
  ⟨19, 21, 37907, 40435⟩,
  ⟨21, 24, 37907, 40435⟩,
  ⟨24, 26, 37907, 40435⟩,
  ⟨26, 28, 37907, 40435⟩,
  ⟨28, 31, 37907, 40435⟩,
  ⟨31, 33, 37907, 40435⟩,
  ⟨33, 35, 37907, 40435⟩,
  ⟨35, 36, 37907, 40435⟩,
  ⟨36, 37, 37907, 40435⟩,
  ⟨37, 38, 37907, 40435⟩,
  ⟨38, 39, 37907, 40435⟩,
  ⟨39, 40, 37907, 40435⟩,
  ⟨40, 41, 37907, 40435⟩,
  ⟨41, 42, 37907, 40435⟩,
  ⟨45, 49, 38217, 40435⟩,
  ⟨49, 53, 38217, 40435⟩,
  ⟨53, 57, 38217, 40435⟩,
  ⟨100, 101, 39000, 40435⟩,
  ⟨78, 82, 40000, 40435⟩,
  ⟨82, 86, 40000, 40435⟩,
  ⟨89, 93, 40000, 40435⟩,
  ⟨57, 60, 40217, 40435⟩,
  ⟨64, 67, 40217, 40435⟩,
  ⟨71, 74, 40217, 40435⟩,
  ⟨43, 45, 40326, 40435⟩,
  ⟨86, 89, 40326, 40435⟩,
  ⟨93, 96, 40326, 40435⟩
]

private theorem strip0 : Covers rects 0 1 40435 :=
  covers_strip rects 0 1 40435 (by decide) (by decide)

private theorem strip1 : Covers rects 1 3 40435 :=
  covers_strip rects 1 3 40435 (by decide) (by decide)

private theorem strip2 : Covers rects 3 5 40435 :=
  covers_strip rects 3 5 40435 (by decide) (by decide)

private theorem strip3 : Covers rects 5 7 40435 :=
  covers_strip rects 5 7 40435 (by decide) (by decide)

private theorem strip4 : Covers rects 7 8 40435 :=
  covers_strip rects 7 8 40435 (by decide) (by decide)

private theorem strip5 : Covers rects 8 10 40435 :=
  covers_strip rects 8 10 40435 (by decide) (by decide)

private theorem strip6 : Covers rects 10 12 40435 :=
  covers_strip rects 10 12 40435 (by decide) (by decide)

private theorem strip7 : Covers rects 12 14 40435 :=
  covers_strip rects 12 14 40435 (by decide) (by decide)

private theorem strip8 : Covers rects 14 15 40435 :=
  covers_strip rects 14 15 40435 (by decide) (by decide)

private theorem strip9 : Covers rects 15 17 40435 :=
  covers_strip rects 15 17 40435 (by decide) (by decide)

private theorem strip10 : Covers rects 17 19 40435 :=
  covers_strip rects 17 19 40435 (by decide) (by decide)

private theorem strip11 : Covers rects 19 21 40435 :=
  covers_strip rects 19 21 40435 (by decide) (by decide)

private theorem strip12 : Covers rects 21 22 40435 :=
  covers_strip rects 21 22 40435 (by decide) (by decide)

private theorem strip13 : Covers rects 22 24 40435 :=
  covers_strip rects 22 24 40435 (by decide) (by decide)

private theorem strip14 : Covers rects 24 25 40435 :=
  covers_strip rects 24 25 40435 (by decide) (by decide)

private theorem strip15 : Covers rects 25 26 40435 :=
  covers_strip rects 25 26 40435 (by decide) (by decide)

private theorem strip16 : Covers rects 26 28 40435 :=
  covers_strip rects 26 28 40435 (by decide) (by decide)

private theorem strip17 : Covers rects 28 29 40435 :=
  covers_strip rects 28 29 40435 (by decide) (by decide)

private theorem strip18 : Covers rects 29 30 40435 :=
  covers_strip rects 29 30 40435 (by decide) (by decide)

private theorem strip19 : Covers rects 30 31 40435 :=
  covers_strip rects 30 31 40435 (by decide) (by decide)

private theorem strip20 : Covers rects 31 32 40435 :=
  covers_strip rects 31 32 40435 (by decide) (by decide)

private theorem strip21 : Covers rects 32 33 40435 :=
  covers_strip rects 32 33 40435 (by decide) (by decide)

private theorem strip22 : Covers rects 33 34 40435 :=
  covers_strip rects 33 34 40435 (by decide) (by decide)

private theorem strip23 : Covers rects 34 35 40435 :=
  covers_strip rects 34 35 40435 (by decide) (by decide)

private theorem strip24 : Covers rects 35 36 40435 :=
  covers_strip rects 35 36 40435 (by decide) (by decide)

private theorem strip25 : Covers rects 36 37 40435 :=
  covers_strip rects 36 37 40435 (by decide) (by decide)

private theorem strip26 : Covers rects 37 38 40435 :=
  covers_strip rects 37 38 40435 (by decide) (by decide)

private theorem strip27 : Covers rects 38 39 40435 :=
  covers_strip rects 38 39 40435 (by decide) (by decide)

private theorem strip28 : Covers rects 39 40 40435 :=
  covers_strip rects 39 40 40435 (by decide) (by decide)

private theorem strip29 : Covers rects 40 41 40435 :=
  covers_strip rects 40 41 40435 (by decide) (by decide)

private theorem strip30 : Covers rects 41 42 40435 :=
  covers_strip rects 41 42 40435 (by decide) (by decide)

private theorem strip31 : Covers rects 42 43 40435 :=
  covers_strip rects 42 43 40435 (by decide) (by decide)

private theorem strip32 : Covers rects 43 44 40435 :=
  covers_strip rects 43 44 40435 (by decide) (by decide)

private theorem strip33 : Covers rects 44 45 40435 :=
  covers_strip rects 44 45 40435 (by decide) (by decide)

private theorem strip34 : Covers rects 45 46 40435 :=
  covers_strip rects 45 46 40435 (by decide) (by decide)

private theorem strip35 : Covers rects 46 47 40435 :=
  covers_strip rects 46 47 40435 (by decide) (by decide)

private theorem strip36 : Covers rects 47 48 40435 :=
  covers_strip rects 47 48 40435 (by decide) (by decide)

private theorem strip37 : Covers rects 48 49 40435 :=
  covers_strip rects 48 49 40435 (by decide) (by decide)

private theorem strip38 : Covers rects 49 50 40435 :=
  covers_strip rects 49 50 40435 (by decide) (by decide)

private theorem strip39 : Covers rects 50 51 40435 :=
  covers_strip rects 50 51 40435 (by decide) (by decide)

private theorem strip40 : Covers rects 51 52 40435 :=
  covers_strip rects 51 52 40435 (by decide) (by decide)

private theorem strip41 : Covers rects 52 53 40435 :=
  covers_strip rects 52 53 40435 (by decide) (by decide)

private theorem strip42 : Covers rects 53 54 40435 :=
  covers_strip rects 53 54 40435 (by decide) (by decide)

private theorem strip43 : Covers rects 54 55 40435 :=
  covers_strip rects 54 55 40435 (by decide) (by decide)

private theorem strip44 : Covers rects 55 57 40435 :=
  covers_strip rects 55 57 40435 (by decide) (by decide)

private theorem strip45 : Covers rects 57 60 40435 :=
  covers_strip rects 57 60 40435 (by decide) (by decide)

private theorem strip46 : Covers rects 60 63 40435 :=
  covers_strip rects 60 63 40435 (by decide) (by decide)

private theorem strip47 : Covers rects 63 64 40435 :=
  covers_strip rects 63 64 40435 (by decide) (by decide)

private theorem strip48 : Covers rects 64 67 40435 :=
  covers_strip rects 64 67 40435 (by decide) (by decide)

private theorem strip49 : Covers rects 67 69 40435 :=
  covers_strip rects 67 69 40435 (by decide) (by decide)

private theorem strip50 : Covers rects 69 71 40435 :=
  covers_strip rects 69 71 40435 (by decide) (by decide)

private theorem strip51 : Covers rects 71 74 40435 :=
  covers_strip rects 71 74 40435 (by decide) (by decide)

private theorem strip52 : Covers rects 74 75 40435 :=
  covers_strip rects 74 75 40435 (by decide) (by decide)

private theorem strip53 : Covers rects 75 76 40435 :=
  covers_strip rects 75 76 40435 (by decide) (by decide)

private theorem strip54 : Covers rects 76 78 40435 :=
  covers_strip rects 76 78 40435 (by decide) (by decide)

private theorem strip55 : Covers rects 78 80 40435 :=
  covers_strip rects 78 80 40435 (by decide) (by decide)

private theorem strip56 : Covers rects 80 82 40435 :=
  covers_strip rects 80 82 40435 (by decide) (by decide)

private theorem strip57 : Covers rects 82 84 40435 :=
  covers_strip rects 82 84 40435 (by decide) (by decide)

private theorem strip58 : Covers rects 84 86 40435 :=
  covers_strip rects 84 86 40435 (by decide) (by decide)

private theorem strip59 : Covers rects 86 88 40435 :=
  covers_strip rects 86 88 40435 (by decide) (by decide)

private theorem strip60 : Covers rects 88 89 40435 :=
  covers_strip rects 88 89 40435 (by decide) (by decide)

private theorem strip61 : Covers rects 89 91 40435 :=
  covers_strip rects 89 91 40435 (by decide) (by decide)

private theorem strip62 : Covers rects 91 93 40435 :=
  covers_strip rects 91 93 40435 (by decide) (by decide)

private theorem strip63 : Covers rects 93 94 40435 :=
  covers_strip rects 93 94 40435 (by decide) (by decide)

private theorem strip64 : Covers rects 94 96 40435 :=
  covers_strip rects 94 96 40435 (by decide) (by decide)

private theorem strip65 : Covers rects 96 98 40435 :=
  covers_strip rects 96 98 40435 (by decide) (by decide)

private theorem strip66 : Covers rects 98 100 40435 :=
  covers_strip rects 98 100 40435 (by decide) (by decide)

private theorem strip67 : Covers rects 100 101 40435 :=
  covers_strip rects 100 101 40435 (by decide) (by decide)

private theorem strip68 : Covers rects 101 104 40435 :=
  covers_strip rects 101 104 40435 (by decide) (by decide)

private theorem strip69 : Covers rects 104 105 40435 :=
  covers_strip rects 104 105 40435 (by decide) (by decide)

private theorem strip70 : Covers rects 105 106 40435 :=
  covers_strip rects 105 106 40435 (by decide) (by decide)

private theorem strip71 : Covers rects 106 107 40435 :=
  covers_strip rects 106 107 40435 (by decide) (by decide)

private theorem strip72 : Covers rects 107 108 40435 :=
  covers_strip rects 107 108 40435 (by decide) (by decide)

private theorem strip73 : Covers rects 108 109 40435 :=
  covers_strip rects 108 109 40435 (by decide) (by decide)

private theorem strip74 : Covers rects 109 111 40435 :=
  covers_strip rects 109 111 40435 (by decide) (by decide)

private theorem strip75 : Covers rects 111 112 40435 :=
  covers_strip rects 111 112 40435 (by decide) (by decide)

private theorem strip76 : Covers rects 112 113 40435 :=
  covers_strip rects 112 113 40435 (by decide) (by decide)

private theorem strip77 : Covers rects 113 116 40435 :=
  covers_strip rects 113 116 40435 (by decide) (by decide)

private theorem strip78 : Covers rects 116 117 40435 :=
  covers_strip rects 116 117 40435 (by decide) (by decide)

private theorem strip79 : Covers rects 117 119 40435 :=
  covers_strip rects 117 119 40435 (by decide) (by decide)

private theorem strip80 : Covers rects 119 120 40435 :=
  covers_strip rects 119 120 40435 (by decide) (by decide)

private theorem strip81 : Covers rects 120 121 40435 :=
  covers_strip rects 120 121 40435 (by decide) (by decide)

private theorem strip82 : Covers rects 121 124 40435 :=
  covers_strip rects 121 124 40435 (by decide) (by decide)

private theorem strip83 : Covers rects 124 125 40435 :=
  covers_strip rects 124 125 40435 (by decide) (by decide)

private theorem strip84 : Covers rects 125 126 40435 :=
  covers_strip rects 125 126 40435 (by decide) (by decide)

private theorem strip85 : Covers rects 126 128 40435 :=
  covers_strip rects 126 128 40435 (by decide) (by decide)

private theorem strip86 : Covers rects 128 129 40435 :=
  covers_strip rects 128 129 40435 (by decide) (by decide)

private theorem strip87 : Covers rects 129 131 40435 :=
  covers_strip rects 129 131 40435 (by decide) (by decide)

private theorem strip88 : Covers rects 131 132 40435 :=
  covers_strip rects 131 132 40435 (by decide) (by decide)

private theorem strip89 : Covers rects 132 133 40435 :=
  covers_strip rects 132 133 40435 (by decide) (by decide)

private theorem strip90 : Covers rects 133 135 40435 :=
  covers_strip rects 133 135 40435 (by decide) (by decide)

private theorem strip91 : Covers rects 135 136 40435 :=
  covers_strip rects 135 136 40435 (by decide) (by decide)

private theorem strip92 : Covers rects 136 137 40435 :=
  covers_strip rects 136 137 40435 (by decide) (by decide)

private theorem strip93 : Covers rects 137 138 40435 :=
  covers_strip rects 137 138 40435 (by decide) (by decide)

private theorem strip94 : Covers rects 138 140 40435 :=
  covers_strip rects 138 140 40435 (by decide) (by decide)

private theorem strip95 : Covers rects 140 141 40435 :=
  covers_strip rects 140 141 40435 (by decide) (by decide)

private theorem strip96 : Covers rects 141 144 40435 :=
  covers_strip rects 141 144 40435 (by decide) (by decide)

private theorem strip97 : Covers rects 144 145 40435 :=
  covers_strip rects 144 145 40435 (by decide) (by decide)

private theorem strip98 : Covers rects 145 146 40435 :=
  covers_strip rects 145 146 40435 (by decide) (by decide)

private theorem strip99 : Covers rects 146 149 40435 :=
  covers_strip rects 146 149 40435 (by decide) (by decide)

private theorem strip100 : Covers rects 149 151 40435 :=
  covers_strip rects 149 151 40435 (by decide) (by decide)

private theorem strip101 : Covers rects 151 154 40435 :=
  covers_strip rects 151 154 40435 (by decide) (by decide)

private theorem strip102 : Covers rects 154 156 40435 :=
  covers_strip rects 154 156 40435 (by decide) (by decide)

private theorem strip103 : Covers rects 156 158 40435 :=
  covers_strip rects 156 158 40435 (by decide) (by decide)

private theorem strip104 : Covers rects 158 161 40435 :=
  covers_strip rects 158 161 40435 (by decide) (by decide)

private theorem strip105 : Covers rects 161 165 40435 :=
  covers_strip rects 161 165 40435 (by decide) (by decide)

private theorem strip106 : Covers rects 165 169 40435 :=
  covers_strip rects 165 169 40435 (by decide) (by decide)

private theorem strip107 : Covers rects 169 173 40435 :=
  covers_strip rects 169 173 40435 (by decide) (by decide)

private theorem strip108 : Covers rects 173 176 40435 :=
  covers_strip rects 173 176 40435 (by decide) (by decide)

private theorem strip109 : Covers rects 176 180 40435 :=
  covers_strip rects 176 180 40435 (by decide) (by decide)

private theorem strip110 : Covers rects 180 183 40435 :=
  covers_strip rects 180 183 40435 (by decide) (by decide)

private theorem strip111 : Covers rects 183 187 40435 :=
  covers_strip rects 183 187 40435 (by decide) (by decide)

private theorem strip112 : Covers rects 187 190 40435 :=
  covers_strip rects 187 190 40435 (by decide) (by decide)

private theorem strip113 : Covers rects 190 194 40435 :=
  covers_strip rects 190 194 40435 (by decide) (by decide)

private theorem strip114 : Covers rects 194 196 40435 :=
  covers_strip rects 194 196 40435 (by decide) (by decide)

private theorem strip115 : Covers rects 196 198 40435 :=
  covers_strip rects 196 198 40435 (by decide) (by decide)

private theorem strip116 : Covers rects 198 202 40435 :=
  covers_strip rects 198 202 40435 (by decide) (by decide)

private theorem strip117 : Covers rects 202 205 40435 :=
  covers_strip rects 202 205 40435 (by decide) (by decide)

private theorem strip118 : Covers rects 205 209 40435 :=
  covers_strip rects 205 209 40435 (by decide) (by decide)

private theorem strip119 : Covers rects 209 212 40435 :=
  covers_strip rects 209 212 40435 (by decide) (by decide)

private theorem strip120 : Covers rects 212 216 40435 :=
  covers_strip rects 212 216 40435 (by decide) (by decide)

private theorem strip121 : Covers rects 216 219 40435 :=
  covers_strip rects 216 219 40435 (by decide) (by decide)

private theorem strip122 : Covers rects 219 223 40435 :=
  covers_strip rects 219 223 40435 (by decide) (by decide)

private theorem strip123 : Covers rects 223 227 40435 :=
  covers_strip rects 223 227 40435 (by decide) (by decide)

private theorem strip124 : Covers rects 227 231 40435 :=
  covers_strip rects 227 231 40435 (by decide) (by decide)

private theorem strip125 : Covers rects 231 234 40435 :=
  covers_strip rects 231 234 40435 (by decide) (by decide)

private theorem strip126 : Covers rects 234 238 40435 :=
  covers_strip rects 234 238 40435 (by decide) (by decide)

private theorem strip127 : Covers rects 238 241 40435 :=
  covers_strip rects 238 241 40435 (by decide) (by decide)

private theorem strip128 : Covers rects 241 245 40435 :=
  covers_strip rects 241 245 40435 (by decide) (by decide)

private theorem strip129 : Covers rects 245 248 40435 :=
  covers_strip rects 245 248 40435 (by decide) (by decide)

private theorem strip130 : Covers rects 248 252 40435 :=
  covers_strip rects 248 252 40435 (by decide) (by decide)

private theorem strip131 : Covers rects 252 256 40435 :=
  covers_strip rects 252 256 40435 (by decide) (by decide)

private theorem strip132 : Covers rects 256 260 40435 :=
  covers_strip rects 256 260 40435 (by decide) (by decide)

private theorem strip133 : Covers rects 260 263 40435 :=
  covers_strip rects 260 263 40435 (by decide) (by decide)

private theorem strip134 : Covers rects 263 267 40435 :=
  covers_strip rects 263 267 40435 (by decide) (by decide)

private theorem strip135 : Covers rects 267 270 40435 :=
  covers_strip rects 267 270 40435 (by decide) (by decide)

private theorem strip136 : Covers rects 270 274 40435 :=
  covers_strip rects 270 274 40435 (by decide) (by decide)

private theorem strip137 : Covers rects 274 281 40435 :=
  covers_strip rects 274 281 40435 (by decide) (by decide)

private theorem strip138 : Covers rects 281 289 40435 :=
  covers_strip rects 281 289 40435 (by decide) (by decide)

private theorem strip139 : Covers rects 289 303 40435 :=
  covers_strip rects 289 303 40435 (by decide) (by decide)

private theorem strip140 : Covers rects 303 318 40435 :=
  covers_strip rects 303 318 40435 (by decide) (by decide)

private theorem strip141 : Covers rects 318 332 40435 :=
  covers_strip rects 318 332 40435 (by decide) (by decide)

private theorem strip142 : Covers rects 332 347 40435 :=
  covers_strip rects 332 347 40435 (by decide) (by decide)

private theorem strip143 : Covers rects 347 376 40435 :=
  covers_strip rects 347 376 40435 (by decide) (by decide)

private theorem strip144 : Covers rects 376 405 40435 :=
  covers_strip rects 376 405 40435 (by decide) (by decide)

private theorem strip145 : Covers rects 405 434 40435 :=
  covers_strip rects 405 434 40435 (by decide) (by decide)

private theorem strip146 : Covers rects 434 463 40435 :=
  covers_strip rects 434 463 40435 (by decide) (by decide)

private theorem strip147 : Covers rects 463 521 40435 :=
  covers_strip rects 463 521 40435 (by decide) (by decide)

private theorem strip148 : Covers rects 521 579 40435 :=
  covers_strip rects 521 579 40435 (by decide) (by decide)

private theorem strip149 : Covers rects 579 637 40435 :=
  covers_strip rects 579 637 40435 (by decide) (by decide)

private theorem strip150 : Covers rects 637 695 40435 :=
  covers_strip rects 637 695 40435 (by decide) (by decide)

private theorem strip151 : Covers rects 695 753 40435 :=
  covers_strip rects 695 753 40435 (by decide) (by decide)

private theorem strip152 : Covers rects 753 811 40435 :=
  covers_strip rects 753 811 40435 (by decide) (by decide)

private theorem strip153 : Covers rects 811 869 40435 :=
  covers_strip rects 811 869 40435 (by decide) (by decide)

private theorem strip154 : Covers rects 869 898 40435 :=
  covers_strip rects 869 898 40435 (by decide) (by decide)

private theorem strip155 : Covers rects 898 912 40435 :=
  covers_strip rects 898 912 40435 (by decide) (by decide)

private theorem strip156 : Covers rects 912 919 40435 :=
  covers_strip rects 912 919 40435 (by decide) (by decide)

private theorem strip157 : Covers rects 919 927 40435 :=
  covers_strip rects 919 927 40435 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 40435 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 strip3)) (covers_join (covers_join strip4 strip5) (covers_join strip6 (covers_join strip7 strip8)))) (covers_join (covers_join (covers_join strip9 strip10) (covers_join strip11 (covers_join strip12 strip13))) (covers_join (covers_join strip14 strip15) (covers_join strip16 (covers_join strip17 strip18))))) (covers_join (covers_join (covers_join (covers_join strip19 strip20) (covers_join strip21 (covers_join strip22 strip23))) (covers_join (covers_join strip24 strip25) (covers_join strip26 (covers_join strip27 strip28)))) (covers_join (covers_join (covers_join strip29 strip30) (covers_join strip31 (covers_join strip32 strip33))) (covers_join (covers_join strip34 strip35) (covers_join strip36 (covers_join strip37 strip38)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip39 strip40) (covers_join strip41 (covers_join strip42 strip43))) (covers_join (covers_join strip44 strip45) (covers_join strip46 (covers_join strip47 strip48)))) (covers_join (covers_join (covers_join strip49 strip50) (covers_join strip51 (covers_join strip52 strip53))) (covers_join (covers_join strip54 strip55) (covers_join strip56 (covers_join strip57 strip58))))) (covers_join (covers_join (covers_join (covers_join strip59 strip60) (covers_join strip61 (covers_join strip62 strip63))) (covers_join (covers_join strip64 strip65) (covers_join strip66 (covers_join strip67 strip68)))) (covers_join (covers_join (covers_join strip69 strip70) (covers_join strip71 (covers_join strip72 strip73))) (covers_join (covers_join strip74 strip75) (covers_join strip76 (covers_join strip77 strip78))))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip79 strip80) (covers_join strip81 strip82)) (covers_join (covers_join strip83 strip84) (covers_join strip85 (covers_join strip86 strip87)))) (covers_join (covers_join (covers_join strip88 strip89) (covers_join strip90 (covers_join strip91 strip92))) (covers_join (covers_join strip93 strip94) (covers_join strip95 (covers_join strip96 strip97))))) (covers_join (covers_join (covers_join (covers_join strip98 strip99) (covers_join strip100 (covers_join strip101 strip102))) (covers_join (covers_join strip103 strip104) (covers_join strip105 (covers_join strip106 strip107)))) (covers_join (covers_join (covers_join strip108 strip109) (covers_join strip110 (covers_join strip111 strip112))) (covers_join (covers_join strip113 strip114) (covers_join strip115 (covers_join strip116 strip117)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip118 strip119) (covers_join strip120 (covers_join strip121 strip122))) (covers_join (covers_join strip123 strip124) (covers_join strip125 (covers_join strip126 strip127)))) (covers_join (covers_join (covers_join strip128 strip129) (covers_join strip130 (covers_join strip131 strip132))) (covers_join (covers_join strip133 strip134) (covers_join strip135 (covers_join strip136 strip137))))) (covers_join (covers_join (covers_join (covers_join strip138 strip139) (covers_join strip140 (covers_join strip141 strip142))) (covers_join (covers_join strip143 strip144) (covers_join strip145 (covers_join strip146 strip147)))) (covers_join (covers_join (covers_join strip148 strip149) (covers_join strip150 (covers_join strip151 strip152))) (covers_join (covers_join strip153 strip154) (covers_join strip155 (covers_join strip156 strip157))))))))
end Landau.Archive0526.Slab5
