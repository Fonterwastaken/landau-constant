import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab3
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨267, 274, 0, 45553⟩,
  ⟨274, 281, 0, 45553⟩,
  ⟨281, 289, 0, 45553⟩,
  ⟨289, 303, 0, 45553⟩,
  ⟨303, 318, 0, 45553⟩,
  ⟨318, 332, 0, 45553⟩,
  ⟨332, 347, 0, 45553⟩,
  ⟨347, 376, 0, 45553⟩,
  ⟨376, 405, 0, 45553⟩,
  ⟨405, 434, 0, 45553⟩,
  ⟨434, 463, 0, 45553⟩,
  ⟨463, 521, 0, 45553⟩,
  ⟨521, 579, 0, 45553⟩,
  ⟨579, 637, 0, 45553⟩,
  ⟨637, 695, 0, 45553⟩,
  ⟨695, 753, 0, 45553⟩,
  ⟨753, 811, 0, 45553⟩,
  ⟨811, 869, 0, 45553⟩,
  ⟨869, 898, 0, 45553⟩,
  ⟨898, 912, 0, 45553⟩,
  ⟨912, 919, 0, 45553⟩,
  ⟨919, 927, 0, 45553⟩,
  ⟨158, 161, 0, 22776⟩,
  ⟨161, 165, 0, 22776⟩,
  ⟨165, 169, 0, 22776⟩,
  ⟨169, 173, 0, 22776⟩,
  ⟨173, 176, 0, 22776⟩,
  ⟨176, 180, 0, 22776⟩,
  ⟨180, 183, 0, 22776⟩,
  ⟨183, 187, 0, 22776⟩,
  ⟨187, 190, 0, 22776⟩,
  ⟨190, 194, 0, 22776⟩,
  ⟨194, 198, 0, 22776⟩,
  ⟨198, 202, 0, 22776⟩,
  ⟨202, 205, 0, 22776⟩,
  ⟨205, 209, 0, 22776⟩,
  ⟨209, 212, 0, 22776⟩,
  ⟨212, 216, 0, 22776⟩,
  ⟨216, 219, 0, 22776⟩,
  ⟨219, 223, 0, 22776⟩,
  ⟨223, 227, 0, 22776⟩,
  ⟨227, 231, 0, 22776⟩,
  ⟨231, 234, 0, 22776⟩,
  ⟨234, 238, 0, 22776⟩,
  ⟨238, 241, 0, 22776⟩,
  ⟨241, 245, 0, 22776⟩,
  ⟨245, 248, 0, 22776⟩,
  ⟨248, 252, 0, 22776⟩,
  ⟨252, 256, 0, 22776⟩,
  ⟨256, 260, 0, 22776⟩,
  ⟨260, 263, 0, 22776⟩,
  ⟨263, 267, 0, 22776⟩,
  ⟨143, 146, 0, 11388⟩,
  ⟨146, 150, 0, 11388⟩,
  ⟨150, 158, 0, 11388⟩,
  ⟨139, 143, 0, 10000⟩,
  ⟨10, 12, 0, 5694⟩,
  ⟨12, 14, 0, 5694⟩,
  ⟨14, 17, 0, 5694⟩,
  ⟨17, 21, 0, 5694⟩,
  ⟨21, 24, 0, 5694⟩,
  ⟨24, 28, 0, 5694⟩,
  ⟨28, 31, 0, 5694⟩,
  ⟨31, 35, 0, 5694⟩,
  ⟨35, 38, 0, 5694⟩,
  ⟨38, 42, 0, 5694⟩,
  ⟨43, 44, 0, 5694⟩,
  ⟨44, 45, 0, 5694⟩,
  ⟨46, 47, 0, 5694⟩,
  ⟨47, 49, 0, 5694⟩,
  ⟨50, 51, 0, 5694⟩,
  ⟨51, 53, 0, 5694⟩,
  ⟨54, 55, 0, 5694⟩,
  ⟨55, 57, 0, 5694⟩,
  ⟨57, 59, 0, 5000⟩,
  ⟨59, 63, 0, 5000⟩,
  ⟨63, 67, 0, 5000⟩,
  ⟨67, 71, 0, 5000⟩,
  ⟨71, 75, 0, 5000⟩,
  ⟨75, 79, 0, 5000⟩,
  ⟨79, 83, 0, 5000⟩,
  ⟨83, 87, 0, 5000⟩,
  ⟨87, 91, 0, 5000⟩,
  ⟨91, 95, 0, 5000⟩,
  ⟨95, 99, 0, 5000⟩,
  ⟨99, 103, 0, 5000⟩,
  ⟨103, 107, 0, 5000⟩,
  ⟨107, 111, 0, 5000⟩,
  ⟨111, 115, 0, 5000⟩,
  ⟨115, 119, 0, 5000⟩,
  ⟨119, 123, 0, 5000⟩,
  ⟨123, 127, 0, 5000⟩,
  ⟨127, 131, 0, 5000⟩,
  ⟨131, 135, 0, 5000⟩,
  ⟨135, 139, 0, 5000⟩,
  ⟨0, 3, 0, 2847⟩,
  ⟨3, 5, 0, 2847⟩,
  ⟨5, 7, 0, 2847⟩,
  ⟨7, 10, 0, 2847⟩,
  ⟨42, 43, 0, 2847⟩,
  ⟨45, 46, 0, 2847⟩,
  ⟨49, 50, 0, 2847⟩,
  ⟨53, 54, 0, 2847⟩,
  ⟨0, 3, 2847, 5694⟩,
  ⟨3, 5, 2847, 5694⟩,
  ⟨5, 7, 2847, 5694⟩,
  ⟨7, 10, 2847, 5694⟩,
  ⟨42, 43, 2847, 5694⟩,
  ⟨45, 46, 2847, 5694⟩,
  ⟨49, 50, 2847, 5694⟩,
  ⟨53, 54, 2847, 5694⟩,
  ⟨57, 59, 5000, 10000⟩,
  ⟨67, 71, 5000, 10000⟩,
  ⟨71, 75, 5000, 10000⟩,
  ⟨75, 79, 5000, 10000⟩,
  ⟨79, 83, 5000, 10000⟩,
  ⟨83, 87, 5000, 10000⟩,
  ⟨87, 91, 5000, 10000⟩,
  ⟨91, 95, 5000, 10000⟩,
  ⟨95, 99, 5000, 10000⟩,
  ⟨99, 103, 5000, 10000⟩,
  ⟨103, 107, 5000, 10000⟩,
  ⟨107, 111, 5000, 10000⟩,
  ⟨111, 115, 5000, 10000⟩,
  ⟨115, 119, 5000, 10000⟩,
  ⟨119, 123, 5000, 10000⟩,
  ⟨123, 127, 5000, 10000⟩,
  ⟨127, 131, 5000, 10000⟩,
  ⟨131, 135, 5000, 10000⟩,
  ⟨135, 139, 5000, 10000⟩,
  ⟨59, 63, 5000, 8000⟩,
  ⟨63, 67, 5000, 8000⟩,
  ⟨3, 5, 5694, 11388⟩,
  ⟨5, 7, 5694, 11388⟩,
  ⟨7, 10, 5694, 11388⟩,
  ⟨10, 14, 5694, 11388⟩,
  ⟨14, 17, 5694, 11388⟩,
  ⟨17, 19, 5694, 11388⟩,
  ⟨19, 21, 5694, 11388⟩,
  ⟨24, 26, 5694, 11388⟩,
  ⟨26, 28, 5694, 11388⟩,
  ⟨28, 31, 5694, 11388⟩,
  ⟨31, 33, 5694, 11388⟩,
  ⟨38, 40, 5694, 11388⟩,
  ⟨40, 42, 5694, 11388⟩,
  ⟨43, 45, 5694, 11388⟩,
  ⟨46, 47, 5694, 11388⟩,
  ⟨47, 49, 5694, 11388⟩,
  ⟨50, 51, 5694, 11388⟩,
  ⟨51, 53, 5694, 11388⟩,
  ⟨53, 54, 5694, 11388⟩,
  ⟨54, 55, 5694, 11388⟩,
  ⟨55, 57, 5694, 11388⟩,
  ⟨0, 3, 5694, 8541⟩,
  ⟨21, 24, 5694, 8541⟩,
  ⟨33, 35, 5694, 8541⟩,
  ⟨35, 38, 5694, 8541⟩,
  ⟨42, 43, 5694, 8541⟩,
  ⟨45, 46, 5694, 8541⟩,
  ⟨49, 50, 5694, 8541⟩,
  ⟨59, 63, 8000, 16000⟩,
  ⟨63, 67, 8000, 16000⟩,
  ⟨0, 3, 8541, 11388⟩,
  ⟨21, 24, 8541, 11388⟩,
  ⟨33, 35, 8541, 11388⟩,
  ⟨35, 38, 8541, 11388⟩,
  ⟨42, 43, 8541, 11388⟩,
  ⟨45, 46, 8541, 11388⟩,
  ⟨49, 50, 8541, 11388⟩,
  ⟨57, 59, 10000, 11388⟩,
  ⟨67, 71, 10000, 11388⟩,
  ⟨71, 75, 10000, 11388⟩,
  ⟨75, 79, 10000, 11388⟩,
  ⟨79, 83, 10000, 11388⟩,
  ⟨83, 87, 10000, 11388⟩,
  ⟨87, 91, 10000, 11388⟩,
  ⟨91, 95, 10000, 11388⟩,
  ⟨95, 99, 10000, 11388⟩,
  ⟨99, 103, 10000, 11388⟩,
  ⟨103, 107, 10000, 11388⟩,
  ⟨107, 111, 10000, 11388⟩,
  ⟨111, 115, 10000, 11388⟩,
  ⟨115, 119, 10000, 11388⟩,
  ⟨119, 123, 10000, 11388⟩,
  ⟨123, 127, 10000, 11388⟩,
  ⟨127, 131, 10000, 11388⟩,
  ⟨131, 135, 10000, 11388⟩,
  ⟨135, 139, 10000, 11388⟩,
  ⟨139, 143, 10000, 11388⟩,
  ⟨55, 57, 11388, 22776⟩,
  ⟨56, 59, 11388, 22776⟩,
  ⟨67, 71, 11388, 22776⟩,
  ⟨71, 74, 11388, 22776⟩,
  ⟨74, 78, 11388, 22776⟩,
  ⟨78, 81, 11388, 22776⟩,
  ⟨81, 85, 11388, 22776⟩,
  ⟨85, 88, 11388, 22776⟩,
  ⟨88, 92, 11388, 22776⟩,
  ⟨92, 96, 11388, 22776⟩,
  ⟨96, 100, 11388, 22776⟩,
  ⟨100, 103, 11388, 22776⟩,
  ⟨103, 107, 11388, 22776⟩,
  ⟨107, 110, 11388, 22776⟩,
  ⟨110, 114, 11388, 22776⟩,
  ⟨114, 117, 11388, 22776⟩,
  ⟨117, 121, 11388, 22776⟩,
  ⟨121, 125, 11388, 22776⟩,
  ⟨125, 129, 11388, 22776⟩,
  ⟨129, 132, 11388, 22776⟩,
  ⟨132, 136, 11388, 22776⟩,
  ⟨136, 139, 11388, 22776⟩,
  ⟨139, 143, 11388, 22776⟩,
  ⟨143, 146, 11388, 22776⟩,
  ⟨146, 150, 11388, 22776⟩,
  ⟨150, 158, 11388, 22776⟩,
  ⟨42, 43, 11388, 17082⟩,
  ⟨44, 45, 11388, 17082⟩,
  ⟨45, 46, 11388, 17082⟩,
  ⟨46, 47, 11388, 17082⟩,
  ⟨47, 49, 11388, 17082⟩,
  ⟨49, 51, 11388, 17082⟩,
  ⟨51, 53, 11388, 17082⟩,
  ⟨53, 55, 11388, 17082⟩,
  ⟨0, 3, 11388, 14235⟩,
  ⟨3, 5, 11388, 14235⟩,
  ⟨5, 7, 11388, 14235⟩,
  ⟨7, 10, 11388, 14235⟩,
  ⟨10, 12, 11388, 14235⟩,
  ⟨12, 14, 11388, 14235⟩,
  ⟨14, 17, 11388, 14235⟩,
  ⟨17, 19, 11388, 14235⟩,
  ⟨19, 21, 11388, 14235⟩,
  ⟨21, 24, 11388, 14235⟩,
  ⟨24, 26, 11388, 14235⟩,
  ⟨26, 28, 11388, 14235⟩,
  ⟨28, 31, 11388, 14235⟩,
  ⟨31, 33, 11388, 14235⟩,
  ⟨33, 35, 11388, 14235⟩,
  ⟨35, 38, 11388, 14235⟩,
  ⟨38, 40, 11388, 14235⟩,
  ⟨40, 42, 11388, 14235⟩,
  ⟨43, 44, 11388, 14235⟩,
  ⟨0, 3, 14235, 17082⟩,
  ⟨3, 5, 14235, 17082⟩,
  ⟨5, 7, 14235, 17082⟩,
  ⟨7, 10, 14235, 17082⟩,
  ⟨10, 12, 14235, 17082⟩,
  ⟨12, 14, 14235, 17082⟩,
  ⟨14, 15, 14235, 17082⟩,
  ⟨15, 17, 14235, 17082⟩,
  ⟨17, 19, 14235, 17082⟩,
  ⟨19, 21, 14235, 17082⟩,
  ⟨21, 22, 14235, 17082⟩,
  ⟨22, 24, 14235, 17082⟩,
  ⟨24, 26, 14235, 17082⟩,
  ⟨26, 28, 14235, 17082⟩,
  ⟨28, 31, 14235, 17082⟩,
  ⟨31, 33, 14235, 17082⟩,
  ⟨33, 35, 14235, 17082⟩,
  ⟨35, 38, 14235, 17082⟩,
  ⟨38, 40, 14235, 17082⟩,
  ⟨40, 41, 14235, 17082⟩,
  ⟨41, 42, 14235, 17082⟩,
  ⟨43, 44, 14235, 17082⟩,
  ⟨59, 63, 16000, 24000⟩,
  ⟨63, 67, 16000, 24000⟩,
  ⟨40, 42, 17082, 22776⟩,
  ⟨42, 43, 17082, 22776⟩,
  ⟨43, 45, 17082, 22776⟩,
  ⟨45, 47, 17082, 22776⟩,
  ⟨47, 49, 17082, 22776⟩,
  ⟨49, 51, 17082, 22776⟩,
  ⟨51, 53, 17082, 22776⟩,
  ⟨53, 54, 17082, 22776⟩,
  ⟨54, 55, 17082, 22776⟩,
  ⟨0, 3, 17082, 19929⟩,
  ⟨3, 5, 17082, 19929⟩,
  ⟨5, 7, 17082, 19929⟩,
  ⟨7, 10, 17082, 19929⟩,
  ⟨10, 12, 17082, 19929⟩,
  ⟨12, 14, 17082, 19929⟩,
  ⟨14, 17, 17082, 19929⟩,
  ⟨17, 19, 17082, 19929⟩,
  ⟨19, 21, 17082, 19929⟩,
  ⟨21, 24, 17082, 19929⟩,
  ⟨24, 26, 17082, 19929⟩,
  ⟨26, 28, 17082, 19929⟩,
  ⟨28, 31, 17082, 19929⟩,
  ⟨31, 33, 17082, 19929⟩,
  ⟨33, 34, 17082, 19929⟩,
  ⟨34, 35, 17082, 19929⟩,
  ⟨35, 36, 17082, 18505⟩,
  ⟨36, 37, 17082, 18505⟩,
  ⟨37, 38, 17082, 18505⟩,
  ⟨38, 39, 17082, 18505⟩,
  ⟨39, 40, 17082, 18505⟩,
  ⟨35, 36, 18505, 19929⟩,
  ⟨36, 37, 18505, 19929⟩,
  ⟨37, 38, 18505, 19929⟩,
  ⟨39, 40, 18505, 19929⟩,
  ⟨38, 39, 18505, 19217⟩,
  ⟨38, 39, 19217, 19929⟩,
  ⟨0, 3, 19929, 22776⟩,
  ⟨3, 5, 19929, 22776⟩,
  ⟨5, 7, 19929, 22776⟩,
  ⟨7, 10, 19929, 22776⟩,
  ⟨10, 12, 19929, 22776⟩,
  ⟨12, 14, 19929, 22776⟩,
  ⟨14, 17, 19929, 22776⟩,
  ⟨17, 19, 19929, 22776⟩,
  ⟨19, 21, 19929, 22776⟩,
  ⟨21, 24, 19929, 22776⟩,
  ⟨24, 26, 19929, 22776⟩,
  ⟨26, 28, 19929, 22776⟩,
  ⟨28, 29, 19929, 22776⟩,
  ⟨29, 30, 19929, 22776⟩,
  ⟨30, 31, 19929, 22776⟩,
  ⟨31, 32, 19929, 22776⟩,
  ⟨38, 40, 19929, 22776⟩,
  ⟨32, 33, 19929, 21352⟩,
  ⟨33, 34, 19929, 21352⟩,
  ⟨34, 35, 19929, 21352⟩,
  ⟨35, 36, 19929, 21352⟩,
  ⟨36, 37, 19929, 20640⟩,
  ⟨37, 38, 19929, 20640⟩,
  ⟨36, 37, 20640, 21352⟩,
  ⟨37, 38, 20640, 21352⟩,
  ⟨32, 33, 21352, 22776⟩,
  ⟨33, 34, 21352, 22776⟩,
  ⟨34, 35, 21352, 22776⟩,
  ⟨35, 36, 21352, 22064⟩,
  ⟨36, 37, 21352, 22064⟩,
  ⟨37, 38, 21352, 22064⟩,
  ⟨35, 36, 22064, 22776⟩,
  ⟨36, 37, 22064, 22776⟩,
  ⟨37, 38, 22064, 22776⟩,
  ⟨188, 195, 22776, 45553⟩,
  ⟨195, 203, 22776, 45553⟩,
  ⟨203, 211, 22776, 45553⟩,
  ⟨211, 219, 22776, 45553⟩,
  ⟨219, 223, 22776, 45553⟩,
  ⟨223, 227, 22776, 45553⟩,
  ⟨245, 248, 22776, 45553⟩,
  ⟨248, 252, 22776, 45553⟩,
  ⟨252, 256, 22776, 45553⟩,
  ⟨256, 260, 22776, 45553⟩,
  ⟨260, 263, 22776, 45553⟩,
  ⟨263, 267, 22776, 45553⟩,
  ⟨67, 72, 22776, 34776⟩,
  ⟨72, 77, 22776, 34776⟩,
  ⟨77, 82, 22776, 34776⟩,
  ⟨82, 87, 22776, 34776⟩,
  ⟨87, 92, 22776, 34776⟩,
  ⟨92, 96, 22776, 34164⟩,
  ⟨96, 100, 22776, 34164⟩,
  ⟨100, 103, 22776, 34164⟩,
  ⟨103, 107, 22776, 34164⟩,
  ⟨107, 110, 22776, 34164⟩,
  ⟨110, 114, 22776, 34164⟩,
  ⟨114, 117, 22776, 34164⟩,
  ⟨117, 121, 22776, 34164⟩,
  ⟨121, 125, 22776, 34164⟩,
  ⟨125, 129, 22776, 34164⟩,
  ⟨129, 132, 22776, 34164⟩,
  ⟨132, 136, 22776, 34164⟩,
  ⟨136, 139, 22776, 34164⟩,
  ⟨139, 143, 22776, 34164⟩,
  ⟨143, 150, 22776, 34164⟩,
  ⟨150, 158, 22776, 34164⟩,
  ⟨158, 165, 22776, 34164⟩,
  ⟨165, 173, 22776, 34164⟩,
  ⟨173, 180, 22776, 34164⟩,
  ⟨180, 188, 22776, 34164⟩,
  ⟨227, 231, 22776, 34164⟩,
  ⟨231, 236, 22776, 34164⟩,
  ⟨236, 240, 22776, 34164⟩,
  ⟨240, 245, 22776, 34164⟩,
  ⟨57, 59, 22776, 32776⟩,
  ⟨45, 49, 22776, 30776⟩,
  ⟨49, 53, 22776, 30776⟩,
  ⟨53, 57, 22776, 30776⟩,
  ⟨29, 31, 22776, 28470⟩,
  ⟨31, 35, 22776, 27776⟩,
  ⟨35, 39, 22776, 27776⟩,
  ⟨39, 43, 22776, 27776⟩,
  ⟨43, 45, 22776, 27776⟩,
  ⟨0, 3, 22776, 25623⟩,
  ⟨3, 5, 22776, 25623⟩,
  ⟨5, 7, 22776, 25623⟩,
  ⟨7, 10, 22776, 25623⟩,
  ⟨10, 12, 22776, 25623⟩,
  ⟨12, 14, 22776, 25623⟩,
  ⟨14, 15, 22776, 25623⟩,
  ⟨15, 16, 22776, 25623⟩,
  ⟨16, 17, 22776, 25623⟩,
  ⟨17, 19, 22776, 25623⟩,
  ⟨19, 21, 22776, 25623⟩,
  ⟨21, 22, 22776, 25623⟩,
  ⟨22, 24, 22776, 25623⟩,
  ⟨24, 26, 22776, 25623⟩,
  ⟨26, 27, 22776, 25623⟩,
  ⟨27, 28, 22776, 25623⟩,
  ⟨28, 29, 22776, 25623⟩,
  ⟨59, 63, 24000, 32000⟩,
  ⟨63, 67, 24000, 32000⟩,
  ⟨0, 3, 25623, 28470⟩,
  ⟨3, 5, 25623, 28470⟩,
  ⟨5, 7, 25623, 28470⟩,
  ⟨7, 10, 25623, 28470⟩,
  ⟨10, 12, 25623, 28470⟩,
  ⟨12, 14, 25623, 28470⟩,
  ⟨14, 17, 25623, 28470⟩,
  ⟨17, 19, 25623, 28470⟩,
  ⟨19, 21, 25623, 28470⟩,
  ⟨21, 24, 25623, 28470⟩,
  ⟨24, 26, 25623, 28470⟩,
  ⟨26, 28, 25623, 28470⟩,
  ⟨28, 29, 25623, 28470⟩,
  ⟨31, 34, 27776, 32776⟩,
  ⟨34, 37, 27776, 32776⟩,
  ⟨37, 41, 27776, 32776⟩,
  ⟨41, 45, 27776, 32776⟩,
  ⟨0, 3, 28470, 31317⟩,
  ⟨3, 5, 28470, 31317⟩,
  ⟨5, 7, 28470, 31317⟩,
  ⟨7, 10, 28470, 31317⟩,
  ⟨10, 12, 28470, 31317⟩,
  ⟨12, 14, 28470, 31317⟩,
  ⟨14, 17, 28470, 31317⟩,
  ⟨17, 19, 28470, 31317⟩,
  ⟨19, 21, 28470, 31317⟩,
  ⟨21, 24, 28470, 31317⟩,
  ⟨24, 26, 28470, 31317⟩,
  ⟨26, 28, 28470, 31317⟩,
  ⟨28, 29, 28470, 31317⟩,
  ⟨29, 30, 28470, 31317⟩,
  ⟨30, 31, 28470, 31317⟩,
  ⟨45, 49, 30776, 35776⟩,
  ⟨49, 53, 30776, 35776⟩,
  ⟨53, 57, 30776, 35776⟩,
  ⟨0, 3, 31317, 34164⟩,
  ⟨3, 5, 31317, 34164⟩,
  ⟨5, 7, 31317, 34164⟩,
  ⟨7, 10, 31317, 34164⟩,
  ⟨10, 12, 31317, 34164⟩,
  ⟨12, 14, 31317, 34164⟩,
  ⟨14, 17, 31317, 34164⟩,
  ⟨17, 19, 31317, 34164⟩,
  ⟨19, 21, 31317, 34164⟩,
  ⟨21, 22, 31317, 34164⟩,
  ⟨22, 24, 31317, 34164⟩,
  ⟨24, 26, 31317, 34164⟩,
  ⟨26, 28, 31317, 34164⟩,
  ⟨28, 29, 31317, 34164⟩,
  ⟨29, 30, 31317, 34164⟩,
  ⟨30, 31, 31317, 34164⟩,
  ⟨59, 63, 32000, 37000⟩,
  ⟨63, 67, 32000, 37000⟩,
  ⟨31, 34, 32776, 37776⟩,
  ⟨34, 37, 32776, 37776⟩,
  ⟨37, 41, 32776, 37776⟩,
  ⟨41, 43, 32776, 37776⟩,
  ⟨43, 45, 32776, 37776⟩,
  ⟨57, 59, 32776, 37776⟩,
  ⟨152, 157, 34164, 45553⟩,
  ⟨157, 162, 34164, 45553⟩,
  ⟨165, 173, 34164, 45553⟩,
  ⟨173, 176, 34164, 45553⟩,
  ⟨176, 180, 34164, 45553⟩,
  ⟨180, 188, 34164, 45553⟩,
  ⟨227, 231, 34164, 45553⟩,
  ⟨231, 236, 34164, 45553⟩,
  ⟨236, 240, 34164, 45553⟩,
  ⟨240, 245, 34164, 45553⟩,
  ⟨144, 148, 34164, 44164⟩,
  ⟨148, 152, 34164, 44164⟩,
  ⟨162, 165, 34164, 44164⟩,
  ⟨29, 31, 34164, 39164⟩,
  ⟨92, 96, 34164, 39164⟩,
  ⟨96, 100, 34164, 39164⟩,
  ⟨100, 104, 34164, 39164⟩,
  ⟨104, 108, 34164, 39164⟩,
  ⟨108, 112, 34164, 39164⟩,
  ⟨112, 116, 34164, 39164⟩,
  ⟨116, 120, 34164, 39164⟩,
  ⟨120, 124, 34164, 39164⟩,
  ⟨124, 128, 34164, 39164⟩,
  ⟨128, 132, 34164, 39164⟩,
  ⟨132, 136, 34164, 39164⟩,
  ⟨136, 140, 34164, 39164⟩,
  ⟨140, 144, 34164, 39164⟩,
  ⟨0, 3, 34164, 37011⟩,
  ⟨3, 5, 34164, 37011⟩,
  ⟨5, 7, 34164, 37011⟩,
  ⟨7, 10, 34164, 37011⟩,
  ⟨10, 12, 34164, 37011⟩,
  ⟨12, 14, 34164, 37011⟩,
  ⟨14, 15, 34164, 37011⟩,
  ⟨15, 17, 34164, 37011⟩,
  ⟨17, 19, 34164, 37011⟩,
  ⟨19, 21, 34164, 37011⟩,
  ⟨21, 24, 34164, 37011⟩,
  ⟨24, 26, 34164, 37011⟩,
  ⟨26, 28, 34164, 37011⟩,
  ⟨28, 29, 34164, 37011⟩,
  ⟨67, 71, 34776, 39776⟩,
  ⟨71, 75, 34776, 39776⟩,
  ⟨75, 79, 34776, 39776⟩,
  ⟨79, 83, 34776, 39776⟩,
  ⟨83, 87, 34776, 39776⟩,
  ⟨87, 91, 34776, 39776⟩,
  ⟨91, 92, 34776, 39776⟩,
  ⟨45, 49, 35776, 40776⟩,
  ⟨49, 53, 35776, 40776⟩,
  ⟨53, 57, 35776, 40776⟩,
  ⟨59, 63, 37000, 42000⟩,
  ⟨63, 67, 37000, 42000⟩,
  ⟨0, 1, 37011, 39858⟩,
  ⟨1, 3, 37011, 39858⟩,
  ⟨3, 5, 37011, 39858⟩,
  ⟨5, 7, 37011, 39858⟩,
  ⟨7, 8, 37011, 39858⟩,
  ⟨8, 10, 37011, 39858⟩,
  ⟨10, 12, 37011, 39858⟩,
  ⟨12, 14, 37011, 39858⟩,
  ⟨14, 15, 37011, 39858⟩,
  ⟨15, 17, 37011, 39858⟩,
  ⟨17, 19, 37011, 39858⟩,
  ⟨19, 21, 37011, 39858⟩,
  ⟨21, 22, 37011, 39858⟩,
  ⟨22, 24, 37011, 39858⟩,
  ⟨24, 26, 37011, 39858⟩,
  ⟨26, 28, 37011, 39858⟩,
  ⟨28, 29, 37011, 39858⟩,
  ⟨31, 33, 37776, 42776⟩,
  ⟨33, 35, 37776, 42776⟩,
  ⟨35, 37, 37776, 42776⟩,
  ⟨37, 41, 37776, 42776⟩,
  ⟨41, 43, 37776, 42776⟩,
  ⟨43, 45, 37776, 42776⟩,
  ⟨57, 59, 37776, 42776⟩,
  ⟨29, 31, 39164, 44164⟩,
  ⟨92, 96, 39164, 44164⟩,
  ⟨96, 100, 39164, 44164⟩,
  ⟨100, 104, 39164, 44164⟩,
  ⟨104, 108, 39164, 44164⟩,
  ⟨108, 112, 39164, 44164⟩,
  ⟨112, 116, 39164, 44164⟩,
  ⟨116, 120, 39164, 44164⟩,
  ⟨120, 124, 39164, 44164⟩,
  ⟨124, 128, 39164, 44164⟩,
  ⟨128, 132, 39164, 44164⟩,
  ⟨132, 136, 39164, 44164⟩,
  ⟨136, 140, 39164, 44164⟩,
  ⟨140, 144, 39164, 44164⟩,
  ⟨67, 71, 39776, 44776⟩,
  ⟨71, 75, 39776, 44776⟩,
  ⟨75, 79, 39776, 44776⟩,
  ⟨79, 83, 39776, 44776⟩,
  ⟨83, 87, 39776, 44776⟩,
  ⟨87, 91, 39776, 44776⟩,
  ⟨91, 92, 39776, 44776⟩,
  ⟨0, 1, 39858, 42705⟩,
  ⟨1, 2, 39858, 42705⟩,
  ⟨2, 3, 39858, 42705⟩,
  ⟨3, 4, 39858, 42705⟩,
  ⟨4, 5, 39858, 42705⟩,
  ⟨5, 6, 39858, 42705⟩,
  ⟨6, 7, 39858, 42705⟩,
  ⟨7, 8, 39858, 42705⟩,
  ⟨8, 9, 39858, 42705⟩,
  ⟨9, 10, 39858, 42705⟩,
  ⟨10, 11, 39858, 42705⟩,
  ⟨11, 12, 39858, 42705⟩,
  ⟨12, 13, 39858, 42705⟩,
  ⟨13, 14, 39858, 42705⟩,
  ⟨14, 15, 39858, 42705⟩,
  ⟨15, 16, 39858, 42705⟩,
  ⟨16, 17, 39858, 42705⟩,
  ⟨17, 18, 39858, 42705⟩,
  ⟨18, 19, 39858, 42705⟩,
  ⟨19, 20, 39858, 42705⟩,
  ⟨20, 21, 39858, 42705⟩,
  ⟨21, 22, 39858, 42705⟩,
  ⟨22, 23, 39858, 42705⟩,
  ⟨23, 24, 39858, 42705⟩,
  ⟨24, 25, 39858, 42705⟩,
  ⟨25, 26, 39858, 42705⟩,
  ⟨26, 27, 39858, 41281⟩,
  ⟨27, 28, 39858, 41281⟩,
  ⟨28, 29, 39858, 41281⟩,
  ⟨45, 49, 40776, 45553⟩,
  ⟨49, 53, 40776, 45553⟩,
  ⟨53, 57, 40776, 45553⟩,
  ⟨26, 27, 41281, 42705⟩,
  ⟨27, 28, 41281, 42705⟩,
  ⟨28, 29, 41281, 41637⟩,
  ⟨28, 29, 41637, 41993⟩,
  ⟨28, 29, 41993, 42037⟩,
  ⟨59, 63, 42000, 45553⟩,
  ⟨63, 67, 42000, 45553⟩,
  ⟨28, 29, 42037, 42059⟩,
  ⟨28, 29, 42059, 42061⟩,
  ⟨28, 29, 42061, 42064⟩,
  ⟨28, 29, 42064, 42065⟩,
  ⟨28, 29, 42065, 42067⟩,
  ⟨28, 29, 42067, 42068⟩,
  ⟨28, 29, 42068, 42069⟩,
  ⟨28, 29, 42069, 42070⟩,
  ⟨28, 29, 42070, 42088⟩,
  ⟨28, 29, 42088, 45553⟩,
  ⟨0, 1, 42705, 45553⟩,
  ⟨1, 3, 42705, 45553⟩,
  ⟨3, 5, 42705, 45553⟩,
  ⟨5, 7, 42705, 45553⟩,
  ⟨7, 8, 42705, 45553⟩,
  ⟨8, 10, 42705, 45553⟩,
  ⟨10, 12, 42705, 45553⟩,
  ⟨12, 14, 42705, 45553⟩,
  ⟨14, 15, 42705, 45553⟩,
  ⟨15, 17, 42705, 45553⟩,
  ⟨17, 19, 42705, 45553⟩,
  ⟨19, 21, 42705, 45553⟩,
  ⟨21, 22, 42705, 45553⟩,
  ⟨22, 23, 42705, 45553⟩,
  ⟨23, 24, 42705, 45553⟩,
  ⟨24, 25, 42705, 45553⟩,
  ⟨25, 26, 42705, 45553⟩,
  ⟨26, 27, 42705, 45553⟩,
  ⟨27, 28, 42705, 45553⟩,
  ⟨31, 35, 42776, 45553⟩,
  ⟨35, 37, 42776, 45553⟩,
  ⟨37, 41, 42776, 45553⟩,
  ⟨41, 43, 42776, 45553⟩,
  ⟨43, 45, 42776, 45553⟩,
  ⟨57, 59, 42776, 45553⟩,
  ⟨29, 31, 44164, 45553⟩,
  ⟨92, 96, 44164, 45553⟩,
  ⟨96, 100, 44164, 45553⟩,
  ⟨100, 104, 44164, 45553⟩,
  ⟨104, 108, 44164, 45553⟩,
  ⟨108, 112, 44164, 45553⟩,
  ⟨112, 116, 44164, 45553⟩,
  ⟨116, 120, 44164, 45553⟩,
  ⟨120, 124, 44164, 45553⟩,
  ⟨124, 128, 44164, 45553⟩,
  ⟨128, 132, 44164, 45553⟩,
  ⟨132, 136, 44164, 45553⟩,
  ⟨136, 140, 44164, 45553⟩,
  ⟨140, 144, 44164, 45553⟩,
  ⟨144, 148, 44164, 45553⟩,
  ⟨148, 152, 44164, 45553⟩,
  ⟨162, 165, 44164, 45553⟩,
  ⟨67, 71, 44776, 45553⟩,
  ⟨71, 75, 44776, 45553⟩,
  ⟨75, 79, 44776, 45553⟩,
  ⟨79, 83, 44776, 45553⟩,
  ⟨83, 87, 44776, 45553⟩,
  ⟨87, 91, 44776, 45553⟩,
  ⟨91, 92, 44776, 45553⟩
]

private theorem strip0 : Covers rects 0 1 45553 :=
  covers_strip rects 0 1 45553 (by decide) (by decide)

private theorem strip1 : Covers rects 1 2 45553 :=
  covers_strip rects 1 2 45553 (by decide) (by decide)

private theorem strip2 : Covers rects 2 3 45553 :=
  covers_strip rects 2 3 45553 (by decide) (by decide)

private theorem strip3 : Covers rects 3 4 45553 :=
  covers_strip rects 3 4 45553 (by decide) (by decide)

private theorem strip4 : Covers rects 4 5 45553 :=
  covers_strip rects 4 5 45553 (by decide) (by decide)

private theorem strip5 : Covers rects 5 6 45553 :=
  covers_strip rects 5 6 45553 (by decide) (by decide)

private theorem strip6 : Covers rects 6 7 45553 :=
  covers_strip rects 6 7 45553 (by decide) (by decide)

private theorem strip7 : Covers rects 7 8 45553 :=
  covers_strip rects 7 8 45553 (by decide) (by decide)

private theorem strip8 : Covers rects 8 9 45553 :=
  covers_strip rects 8 9 45553 (by decide) (by decide)

private theorem strip9 : Covers rects 9 10 45553 :=
  covers_strip rects 9 10 45553 (by decide) (by decide)

private theorem strip10 : Covers rects 10 11 45553 :=
  covers_strip rects 10 11 45553 (by decide) (by decide)

private theorem strip11 : Covers rects 11 12 45553 :=
  covers_strip rects 11 12 45553 (by decide) (by decide)

private theorem strip12 : Covers rects 12 13 45553 :=
  covers_strip rects 12 13 45553 (by decide) (by decide)

private theorem strip13 : Covers rects 13 14 45553 :=
  covers_strip rects 13 14 45553 (by decide) (by decide)

private theorem strip14 : Covers rects 14 15 45553 :=
  covers_strip rects 14 15 45553 (by decide) (by decide)

private theorem strip15 : Covers rects 15 16 45553 :=
  covers_strip rects 15 16 45553 (by decide) (by decide)

private theorem strip16 : Covers rects 16 17 45553 :=
  covers_strip rects 16 17 45553 (by decide) (by decide)

private theorem strip17 : Covers rects 17 18 45553 :=
  covers_strip rects 17 18 45553 (by decide) (by decide)

private theorem strip18 : Covers rects 18 19 45553 :=
  covers_strip rects 18 19 45553 (by decide) (by decide)

private theorem strip19 : Covers rects 19 20 45553 :=
  covers_strip rects 19 20 45553 (by decide) (by decide)

private theorem strip20 : Covers rects 20 21 45553 :=
  covers_strip rects 20 21 45553 (by decide) (by decide)

private theorem strip21 : Covers rects 21 22 45553 :=
  covers_strip rects 21 22 45553 (by decide) (by decide)

private theorem strip22 : Covers rects 22 23 45553 :=
  covers_strip rects 22 23 45553 (by decide) (by decide)

private theorem strip23 : Covers rects 23 24 45553 :=
  covers_strip rects 23 24 45553 (by decide) (by decide)

private theorem strip24 : Covers rects 24 25 45553 :=
  covers_strip rects 24 25 45553 (by decide) (by decide)

private theorem strip25 : Covers rects 25 26 45553 :=
  covers_strip rects 25 26 45553 (by decide) (by decide)

private theorem strip26 : Covers rects 26 27 45553 :=
  covers_strip rects 26 27 45553 (by decide) (by decide)

private theorem strip27 : Covers rects 27 28 45553 :=
  covers_strip rects 27 28 45553 (by decide) (by decide)

private theorem strip28 : Covers rects 28 29 45553 :=
  covers_strip rects 28 29 45553 (by decide) (by decide)

private theorem strip29 : Covers rects 29 30 45553 :=
  covers_strip rects 29 30 45553 (by decide) (by decide)

private theorem strip30 : Covers rects 30 31 45553 :=
  covers_strip rects 30 31 45553 (by decide) (by decide)

private theorem strip31 : Covers rects 31 32 45553 :=
  covers_strip rects 31 32 45553 (by decide) (by decide)

private theorem strip32 : Covers rects 32 33 45553 :=
  covers_strip rects 32 33 45553 (by decide) (by decide)

private theorem strip33 : Covers rects 33 34 45553 :=
  covers_strip rects 33 34 45553 (by decide) (by decide)

private theorem strip34 : Covers rects 34 35 45553 :=
  covers_strip rects 34 35 45553 (by decide) (by decide)

private theorem strip35 : Covers rects 35 36 45553 :=
  covers_strip rects 35 36 45553 (by decide) (by decide)

private theorem strip36 : Covers rects 36 37 45553 :=
  covers_strip rects 36 37 45553 (by decide) (by decide)

private theorem strip37 : Covers rects 37 38 45553 :=
  covers_strip rects 37 38 45553 (by decide) (by decide)

private theorem strip38 : Covers rects 38 39 45553 :=
  covers_strip rects 38 39 45553 (by decide) (by decide)

private theorem strip39 : Covers rects 39 40 45553 :=
  covers_strip rects 39 40 45553 (by decide) (by decide)

private theorem strip40 : Covers rects 40 41 45553 :=
  covers_strip rects 40 41 45553 (by decide) (by decide)

private theorem strip41 : Covers rects 41 42 45553 :=
  covers_strip rects 41 42 45553 (by decide) (by decide)

private theorem strip42 : Covers rects 42 43 45553 :=
  covers_strip rects 42 43 45553 (by decide) (by decide)

private theorem strip43 : Covers rects 43 44 45553 :=
  covers_strip rects 43 44 45553 (by decide) (by decide)

private theorem strip44 : Covers rects 44 45 45553 :=
  covers_strip rects 44 45 45553 (by decide) (by decide)

private theorem strip45 : Covers rects 45 46 45553 :=
  covers_strip rects 45 46 45553 (by decide) (by decide)

private theorem strip46 : Covers rects 46 47 45553 :=
  covers_strip rects 46 47 45553 (by decide) (by decide)

private theorem strip47 : Covers rects 47 49 45553 :=
  covers_strip rects 47 49 45553 (by decide) (by decide)

private theorem strip48 : Covers rects 49 50 45553 :=
  covers_strip rects 49 50 45553 (by decide) (by decide)

private theorem strip49 : Covers rects 50 51 45553 :=
  covers_strip rects 50 51 45553 (by decide) (by decide)

private theorem strip50 : Covers rects 51 53 45553 :=
  covers_strip rects 51 53 45553 (by decide) (by decide)

private theorem strip51 : Covers rects 53 54 45553 :=
  covers_strip rects 53 54 45553 (by decide) (by decide)

private theorem strip52 : Covers rects 54 55 45553 :=
  covers_strip rects 54 55 45553 (by decide) (by decide)

private theorem strip53 : Covers rects 55 56 45553 :=
  covers_strip rects 55 56 45553 (by decide) (by decide)

private theorem strip54 : Covers rects 56 57 45553 :=
  covers_strip rects 56 57 45553 (by decide) (by decide)

private theorem strip55 : Covers rects 57 59 45553 :=
  covers_strip rects 57 59 45553 (by decide) (by decide)

private theorem strip56 : Covers rects 59 63 45553 :=
  covers_strip rects 59 63 45553 (by decide) (by decide)

private theorem strip57 : Covers rects 63 67 45553 :=
  covers_strip rects 63 67 45553 (by decide) (by decide)

private theorem strip58 : Covers rects 67 71 45553 :=
  covers_strip rects 67 71 45553 (by decide) (by decide)

private theorem strip59 : Covers rects 71 72 45553 :=
  covers_strip rects 71 72 45553 (by decide) (by decide)

private theorem strip60 : Covers rects 72 74 45553 :=
  covers_strip rects 72 74 45553 (by decide) (by decide)

private theorem strip61 : Covers rects 74 75 45553 :=
  covers_strip rects 74 75 45553 (by decide) (by decide)

private theorem strip62 : Covers rects 75 77 45553 :=
  covers_strip rects 75 77 45553 (by decide) (by decide)

private theorem strip63 : Covers rects 77 78 45553 :=
  covers_strip rects 77 78 45553 (by decide) (by decide)

private theorem strip64 : Covers rects 78 79 45553 :=
  covers_strip rects 78 79 45553 (by decide) (by decide)

private theorem strip65 : Covers rects 79 81 45553 :=
  covers_strip rects 79 81 45553 (by decide) (by decide)

private theorem strip66 : Covers rects 81 82 45553 :=
  covers_strip rects 81 82 45553 (by decide) (by decide)

private theorem strip67 : Covers rects 82 83 45553 :=
  covers_strip rects 82 83 45553 (by decide) (by decide)

private theorem strip68 : Covers rects 83 85 45553 :=
  covers_strip rects 83 85 45553 (by decide) (by decide)

private theorem strip69 : Covers rects 85 87 45553 :=
  covers_strip rects 85 87 45553 (by decide) (by decide)

private theorem strip70 : Covers rects 87 88 45553 :=
  covers_strip rects 87 88 45553 (by decide) (by decide)

private theorem strip71 : Covers rects 88 91 45553 :=
  covers_strip rects 88 91 45553 (by decide) (by decide)

private theorem strip72 : Covers rects 91 92 45553 :=
  covers_strip rects 91 92 45553 (by decide) (by decide)

private theorem strip73 : Covers rects 92 95 45553 :=
  covers_strip rects 92 95 45553 (by decide) (by decide)

private theorem strip74 : Covers rects 95 96 45553 :=
  covers_strip rects 95 96 45553 (by decide) (by decide)

private theorem strip75 : Covers rects 96 99 45553 :=
  covers_strip rects 96 99 45553 (by decide) (by decide)

private theorem strip76 : Covers rects 99 100 45553 :=
  covers_strip rects 99 100 45553 (by decide) (by decide)

private theorem strip77 : Covers rects 100 103 45553 :=
  covers_strip rects 100 103 45553 (by decide) (by decide)

private theorem strip78 : Covers rects 103 104 45553 :=
  covers_strip rects 103 104 45553 (by decide) (by decide)

private theorem strip79 : Covers rects 104 107 45553 :=
  covers_strip rects 104 107 45553 (by decide) (by decide)

private theorem strip80 : Covers rects 107 108 45553 :=
  covers_strip rects 107 108 45553 (by decide) (by decide)

private theorem strip81 : Covers rects 108 110 45553 :=
  covers_strip rects 108 110 45553 (by decide) (by decide)

private theorem strip82 : Covers rects 110 111 45553 :=
  covers_strip rects 110 111 45553 (by decide) (by decide)

private theorem strip83 : Covers rects 111 112 45553 :=
  covers_strip rects 111 112 45553 (by decide) (by decide)

private theorem strip84 : Covers rects 112 114 45553 :=
  covers_strip rects 112 114 45553 (by decide) (by decide)

private theorem strip85 : Covers rects 114 115 45553 :=
  covers_strip rects 114 115 45553 (by decide) (by decide)

private theorem strip86 : Covers rects 115 116 45553 :=
  covers_strip rects 115 116 45553 (by decide) (by decide)

private theorem strip87 : Covers rects 116 117 45553 :=
  covers_strip rects 116 117 45553 (by decide) (by decide)

private theorem strip88 : Covers rects 117 119 45553 :=
  covers_strip rects 117 119 45553 (by decide) (by decide)

private theorem strip89 : Covers rects 119 120 45553 :=
  covers_strip rects 119 120 45553 (by decide) (by decide)

private theorem strip90 : Covers rects 120 121 45553 :=
  covers_strip rects 120 121 45553 (by decide) (by decide)

private theorem strip91 : Covers rects 121 123 45553 :=
  covers_strip rects 121 123 45553 (by decide) (by decide)

private theorem strip92 : Covers rects 123 124 45553 :=
  covers_strip rects 123 124 45553 (by decide) (by decide)

private theorem strip93 : Covers rects 124 125 45553 :=
  covers_strip rects 124 125 45553 (by decide) (by decide)

private theorem strip94 : Covers rects 125 127 45553 :=
  covers_strip rects 125 127 45553 (by decide) (by decide)

private theorem strip95 : Covers rects 127 128 45553 :=
  covers_strip rects 127 128 45553 (by decide) (by decide)

private theorem strip96 : Covers rects 128 129 45553 :=
  covers_strip rects 128 129 45553 (by decide) (by decide)

private theorem strip97 : Covers rects 129 131 45553 :=
  covers_strip rects 129 131 45553 (by decide) (by decide)

private theorem strip98 : Covers rects 131 132 45553 :=
  covers_strip rects 131 132 45553 (by decide) (by decide)

private theorem strip99 : Covers rects 132 135 45553 :=
  covers_strip rects 132 135 45553 (by decide) (by decide)

private theorem strip100 : Covers rects 135 136 45553 :=
  covers_strip rects 135 136 45553 (by decide) (by decide)

private theorem strip101 : Covers rects 136 139 45553 :=
  covers_strip rects 136 139 45553 (by decide) (by decide)

private theorem strip102 : Covers rects 139 140 45553 :=
  covers_strip rects 139 140 45553 (by decide) (by decide)

private theorem strip103 : Covers rects 140 143 45553 :=
  covers_strip rects 140 143 45553 (by decide) (by decide)

private theorem strip104 : Covers rects 143 144 45553 :=
  covers_strip rects 143 144 45553 (by decide) (by decide)

private theorem strip105 : Covers rects 144 146 45553 :=
  covers_strip rects 144 146 45553 (by decide) (by decide)

private theorem strip106 : Covers rects 146 148 45553 :=
  covers_strip rects 146 148 45553 (by decide) (by decide)

private theorem strip107 : Covers rects 148 150 45553 :=
  covers_strip rects 148 150 45553 (by decide) (by decide)

private theorem strip108 : Covers rects 150 152 45553 :=
  covers_strip rects 150 152 45553 (by decide) (by decide)

private theorem strip109 : Covers rects 152 157 45553 :=
  covers_strip rects 152 157 45553 (by decide) (by decide)

private theorem strip110 : Covers rects 157 158 45553 :=
  covers_strip rects 157 158 45553 (by decide) (by decide)

private theorem strip111 : Covers rects 158 161 45553 :=
  covers_strip rects 158 161 45553 (by decide) (by decide)

private theorem strip112 : Covers rects 161 162 45553 :=
  covers_strip rects 161 162 45553 (by decide) (by decide)

private theorem strip113 : Covers rects 162 165 45553 :=
  covers_strip rects 162 165 45553 (by decide) (by decide)

private theorem strip114 : Covers rects 165 169 45553 :=
  covers_strip rects 165 169 45553 (by decide) (by decide)

private theorem strip115 : Covers rects 169 173 45553 :=
  covers_strip rects 169 173 45553 (by decide) (by decide)

private theorem strip116 : Covers rects 173 176 45553 :=
  covers_strip rects 173 176 45553 (by decide) (by decide)

private theorem strip117 : Covers rects 176 180 45553 :=
  covers_strip rects 176 180 45553 (by decide) (by decide)

private theorem strip118 : Covers rects 180 183 45553 :=
  covers_strip rects 180 183 45553 (by decide) (by decide)

private theorem strip119 : Covers rects 183 187 45553 :=
  covers_strip rects 183 187 45553 (by decide) (by decide)

private theorem strip120 : Covers rects 187 188 45553 :=
  covers_strip rects 187 188 45553 (by decide) (by decide)

private theorem strip121 : Covers rects 188 190 45553 :=
  covers_strip rects 188 190 45553 (by decide) (by decide)

private theorem strip122 : Covers rects 190 194 45553 :=
  covers_strip rects 190 194 45553 (by decide) (by decide)

private theorem strip123 : Covers rects 194 195 45553 :=
  covers_strip rects 194 195 45553 (by decide) (by decide)

private theorem strip124 : Covers rects 195 198 45553 :=
  covers_strip rects 195 198 45553 (by decide) (by decide)

private theorem strip125 : Covers rects 198 202 45553 :=
  covers_strip rects 198 202 45553 (by decide) (by decide)

private theorem strip126 : Covers rects 202 203 45553 :=
  covers_strip rects 202 203 45553 (by decide) (by decide)

private theorem strip127 : Covers rects 203 205 45553 :=
  covers_strip rects 203 205 45553 (by decide) (by decide)

private theorem strip128 : Covers rects 205 209 45553 :=
  covers_strip rects 205 209 45553 (by decide) (by decide)

private theorem strip129 : Covers rects 209 211 45553 :=
  covers_strip rects 209 211 45553 (by decide) (by decide)

private theorem strip130 : Covers rects 211 212 45553 :=
  covers_strip rects 211 212 45553 (by decide) (by decide)

private theorem strip131 : Covers rects 212 216 45553 :=
  covers_strip rects 212 216 45553 (by decide) (by decide)

private theorem strip132 : Covers rects 216 219 45553 :=
  covers_strip rects 216 219 45553 (by decide) (by decide)

private theorem strip133 : Covers rects 219 223 45553 :=
  covers_strip rects 219 223 45553 (by decide) (by decide)

private theorem strip134 : Covers rects 223 227 45553 :=
  covers_strip rects 223 227 45553 (by decide) (by decide)

private theorem strip135 : Covers rects 227 231 45553 :=
  covers_strip rects 227 231 45553 (by decide) (by decide)

private theorem strip136 : Covers rects 231 234 45553 :=
  covers_strip rects 231 234 45553 (by decide) (by decide)

private theorem strip137 : Covers rects 234 236 45553 :=
  covers_strip rects 234 236 45553 (by decide) (by decide)

private theorem strip138 : Covers rects 236 238 45553 :=
  covers_strip rects 236 238 45553 (by decide) (by decide)

private theorem strip139 : Covers rects 238 240 45553 :=
  covers_strip rects 238 240 45553 (by decide) (by decide)

private theorem strip140 : Covers rects 240 241 45553 :=
  covers_strip rects 240 241 45553 (by decide) (by decide)

private theorem strip141 : Covers rects 241 245 45553 :=
  covers_strip rects 241 245 45553 (by decide) (by decide)

private theorem strip142 : Covers rects 245 248 45553 :=
  covers_strip rects 245 248 45553 (by decide) (by decide)

private theorem strip143 : Covers rects 248 252 45553 :=
  covers_strip rects 248 252 45553 (by decide) (by decide)

private theorem strip144 : Covers rects 252 256 45553 :=
  covers_strip rects 252 256 45553 (by decide) (by decide)

private theorem strip145 : Covers rects 256 260 45553 :=
  covers_strip rects 256 260 45553 (by decide) (by decide)

private theorem strip146 : Covers rects 260 263 45553 :=
  covers_strip rects 260 263 45553 (by decide) (by decide)

private theorem strip147 : Covers rects 263 267 45553 :=
  covers_strip rects 263 267 45553 (by decide) (by decide)

private theorem strip148 : Covers rects 267 274 45553 :=
  covers_strip rects 267 274 45553 (by decide) (by decide)

private theorem strip149 : Covers rects 274 281 45553 :=
  covers_strip rects 274 281 45553 (by decide) (by decide)

private theorem strip150 : Covers rects 281 289 45553 :=
  covers_strip rects 281 289 45553 (by decide) (by decide)

private theorem strip151 : Covers rects 289 303 45553 :=
  covers_strip rects 289 303 45553 (by decide) (by decide)

private theorem strip152 : Covers rects 303 318 45553 :=
  covers_strip rects 303 318 45553 (by decide) (by decide)

private theorem strip153 : Covers rects 318 332 45553 :=
  covers_strip rects 318 332 45553 (by decide) (by decide)

private theorem strip154 : Covers rects 332 347 45553 :=
  covers_strip rects 332 347 45553 (by decide) (by decide)

private theorem strip155 : Covers rects 347 376 45553 :=
  covers_strip rects 347 376 45553 (by decide) (by decide)

private theorem strip156 : Covers rects 376 405 45553 :=
  covers_strip rects 376 405 45553 (by decide) (by decide)

private theorem strip157 : Covers rects 405 434 45553 :=
  covers_strip rects 405 434 45553 (by decide) (by decide)

private theorem strip158 : Covers rects 434 463 45553 :=
  covers_strip rects 434 463 45553 (by decide) (by decide)

private theorem strip159 : Covers rects 463 521 45553 :=
  covers_strip rects 463 521 45553 (by decide) (by decide)

private theorem strip160 : Covers rects 521 579 45553 :=
  covers_strip rects 521 579 45553 (by decide) (by decide)

private theorem strip161 : Covers rects 579 637 45553 :=
  covers_strip rects 579 637 45553 (by decide) (by decide)

private theorem strip162 : Covers rects 637 695 45553 :=
  covers_strip rects 637 695 45553 (by decide) (by decide)

private theorem strip163 : Covers rects 695 753 45553 :=
  covers_strip rects 695 753 45553 (by decide) (by decide)

private theorem strip164 : Covers rects 753 811 45553 :=
  covers_strip rects 753 811 45553 (by decide) (by decide)

private theorem strip165 : Covers rects 811 869 45553 :=
  covers_strip rects 811 869 45553 (by decide) (by decide)

private theorem strip166 : Covers rects 869 898 45553 :=
  covers_strip rects 869 898 45553 (by decide) (by decide)

private theorem strip167 : Covers rects 898 912 45553 :=
  covers_strip rects 898 912 45553 (by decide) (by decide)

private theorem strip168 : Covers rects 912 919 45553 :=
  covers_strip rects 912 919 45553 (by decide) (by decide)

private theorem strip169 : Covers rects 919 927 45553 :=
  covers_strip rects 919 927 45553 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 45553 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 (covers_join strip3 strip4))) (covers_join (covers_join strip5 strip6) (covers_join strip7 (covers_join strip8 strip9)))) (covers_join (covers_join (covers_join strip10 strip11) (covers_join strip12 (covers_join strip13 strip14))) (covers_join (covers_join strip15 (covers_join strip16 strip17)) (covers_join strip18 (covers_join strip19 strip20))))) (covers_join (covers_join (covers_join (covers_join strip21 strip22) (covers_join strip23 (covers_join strip24 strip25))) (covers_join (covers_join strip26 strip27) (covers_join strip28 (covers_join strip29 strip30)))) (covers_join (covers_join (covers_join strip31 strip32) (covers_join strip33 (covers_join strip34 strip35))) (covers_join (covers_join strip36 (covers_join strip37 strip38)) (covers_join strip39 (covers_join strip40 strip41)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip42 strip43) (covers_join strip44 (covers_join strip45 strip46))) (covers_join (covers_join strip47 strip48) (covers_join strip49 (covers_join strip50 strip51)))) (covers_join (covers_join (covers_join strip52 strip53) (covers_join strip54 (covers_join strip55 strip56))) (covers_join (covers_join strip57 (covers_join strip58 strip59)) (covers_join strip60 (covers_join strip61 strip62))))) (covers_join (covers_join (covers_join (covers_join strip63 strip64) (covers_join strip65 (covers_join strip66 strip67))) (covers_join (covers_join strip68 (covers_join strip69 strip70)) (covers_join strip71 (covers_join strip72 strip73)))) (covers_join (covers_join (covers_join strip74 strip75) (covers_join strip76 (covers_join strip77 strip78))) (covers_join (covers_join strip79 (covers_join strip80 strip81)) (covers_join strip82 (covers_join strip83 strip84))))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip85 strip86) (covers_join strip87 (covers_join strip88 strip89))) (covers_join (covers_join strip90 strip91) (covers_join strip92 (covers_join strip93 strip94)))) (covers_join (covers_join (covers_join strip95 strip96) (covers_join strip97 (covers_join strip98 strip99))) (covers_join (covers_join strip100 (covers_join strip101 strip102)) (covers_join strip103 (covers_join strip104 strip105))))) (covers_join (covers_join (covers_join (covers_join strip106 strip107) (covers_join strip108 (covers_join strip109 strip110))) (covers_join (covers_join strip111 strip112) (covers_join strip113 (covers_join strip114 strip115)))) (covers_join (covers_join (covers_join strip116 strip117) (covers_join strip118 (covers_join strip119 strip120))) (covers_join (covers_join strip121 (covers_join strip122 strip123)) (covers_join strip124 (covers_join strip125 strip126)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip127 strip128) (covers_join strip129 (covers_join strip130 strip131))) (covers_join (covers_join strip132 strip133) (covers_join strip134 (covers_join strip135 strip136)))) (covers_join (covers_join (covers_join strip137 strip138) (covers_join strip139 (covers_join strip140 strip141))) (covers_join (covers_join strip142 (covers_join strip143 strip144)) (covers_join strip145 (covers_join strip146 strip147))))) (covers_join (covers_join (covers_join (covers_join strip148 strip149) (covers_join strip150 (covers_join strip151 strip152))) (covers_join (covers_join strip153 (covers_join strip154 strip155)) (covers_join strip156 (covers_join strip157 strip158)))) (covers_join (covers_join (covers_join strip159 strip160) (covers_join strip161 (covers_join strip162 strip163))) (covers_join (covers_join strip164 (covers_join strip165 strip166)) (covers_join strip167 (covers_join strip168 strip169))))))))
end Landau.Archive0526.Slab3
