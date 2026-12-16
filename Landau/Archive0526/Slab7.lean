import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab7
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨281, 289, 0, 35316⟩,
  ⟨289, 296, 0, 35316⟩,
  ⟨296, 303, 0, 35316⟩,
  ⟨303, 318, 0, 35316⟩,
  ⟨318, 332, 0, 35316⟩,
  ⟨332, 347, 0, 35316⟩,
  ⟨347, 376, 0, 35316⟩,
  ⟨376, 405, 0, 35316⟩,
  ⟨405, 434, 0, 35316⟩,
  ⟨434, 463, 0, 35316⟩,
  ⟨463, 521, 0, 35316⟩,
  ⟨521, 579, 0, 35316⟩,
  ⟨579, 637, 0, 35316⟩,
  ⟨637, 695, 0, 35316⟩,
  ⟨695, 753, 0, 35316⟩,
  ⟨753, 811, 0, 35316⟩,
  ⟨811, 869, 0, 35316⟩,
  ⟨869, 898, 0, 35316⟩,
  ⟨898, 912, 0, 35316⟩,
  ⟨912, 919, 0, 35316⟩,
  ⟨919, 927, 0, 35316⟩,
  ⟨154, 156, 0, 17658⟩,
  ⟨156, 158, 0, 17658⟩,
  ⟨158, 161, 0, 17658⟩,
  ⟨161, 165, 0, 17658⟩,
  ⟨165, 169, 0, 17658⟩,
  ⟨169, 173, 0, 17658⟩,
  ⟨173, 180, 0, 17658⟩,
  ⟨180, 187, 0, 17658⟩,
  ⟨187, 194, 0, 17658⟩,
  ⟨194, 198, 0, 17658⟩,
  ⟨198, 202, 0, 17658⟩,
  ⟨202, 209, 0, 17658⟩,
  ⟨209, 216, 0, 17658⟩,
  ⟨216, 223, 0, 17658⟩,
  ⟨223, 227, 0, 17658⟩,
  ⟨227, 231, 0, 17658⟩,
  ⟨231, 238, 0, 17658⟩,
  ⟨238, 245, 0, 17658⟩,
  ⟨245, 252, 0, 17658⟩,
  ⟨252, 256, 0, 17658⟩,
  ⟨256, 260, 0, 17658⟩,
  ⟨260, 267, 0, 17658⟩,
  ⟨267, 274, 0, 17658⟩,
  ⟨274, 281, 0, 17658⟩,
  ⟨67, 68, 0, 8829⟩,
  ⟨68, 69, 0, 8829⟩,
  ⟨69, 70, 0, 8829⟩,
  ⟨70, 71, 0, 8829⟩,
  ⟨71, 72, 0, 8829⟩,
  ⟨72, 74, 0, 8829⟩,
  ⟨74, 75, 0, 8829⟩,
  ⟨75, 76, 0, 8829⟩,
  ⟨76, 77, 0, 8829⟩,
  ⟨77, 78, 0, 8829⟩,
  ⟨78, 79, 0, 8829⟩,
  ⟨79, 80, 0, 8829⟩,
  ⟨80, 81, 0, 8829⟩,
  ⟨81, 82, 0, 8829⟩,
  ⟨82, 83, 0, 8829⟩,
  ⟨83, 84, 0, 8829⟩,
  ⟨84, 85, 0, 8829⟩,
  ⟨85, 86, 0, 8829⟩,
  ⟨86, 87, 0, 8829⟩,
  ⟨87, 89, 0, 8829⟩,
  ⟨89, 91, 0, 8829⟩,
  ⟨91, 92, 0, 8829⟩,
  ⟨92, 93, 0, 8829⟩,
  ⟨93, 94, 0, 8829⟩,
  ⟨94, 96, 0, 8829⟩,
  ⟨96, 97, 0, 8829⟩,
  ⟨97, 98, 0, 8829⟩,
  ⟨98, 99, 0, 8829⟩,
  ⟨99, 100, 0, 8829⟩,
  ⟨100, 101, 0, 8829⟩,
  ⟨101, 103, 0, 8829⟩,
  ⟨103, 104, 0, 8829⟩,
  ⟨104, 105, 0, 8829⟩,
  ⟨105, 106, 0, 8829⟩,
  ⟨106, 107, 0, 8829⟩,
  ⟨128, 129, 0, 8829⟩,
  ⟨130, 132, 0, 8829⟩,
  ⟨133, 134, 0, 8829⟩,
  ⟨134, 135, 0, 8829⟩,
  ⟨135, 136, 0, 8829⟩,
  ⟨136, 138, 0, 8829⟩,
  ⟨138, 140, 0, 8829⟩,
  ⟨140, 142, 0, 8829⟩,
  ⟨142, 144, 0, 8829⟩,
  ⟨144, 147, 0, 8829⟩,
  ⟨147, 149, 0, 8829⟩,
  ⟨149, 151, 0, 8829⟩,
  ⟨151, 154, 0, 8829⟩,
  ⟨0, 3, 0, 4414⟩,
  ⟨3, 5, 0, 4414⟩,
  ⟨5, 7, 0, 4414⟩,
  ⟨7, 10, 0, 4414⟩,
  ⟨10, 12, 0, 4414⟩,
  ⟨12, 14, 0, 4414⟩,
  ⟨14, 17, 0, 4414⟩,
  ⟨17, 19, 0, 4414⟩,
  ⟨19, 21, 0, 4414⟩,
  ⟨21, 22, 0, 4414⟩,
  ⟨22, 24, 0, 4414⟩,
  ⟨24, 26, 0, 4414⟩,
  ⟨26, 28, 0, 4414⟩,
  ⟨28, 29, 0, 4414⟩,
  ⟨31, 33, 0, 4414⟩,
  ⟨33, 35, 0, 4414⟩,
  ⟨35, 36, 0, 4414⟩,
  ⟨36, 38, 0, 4414⟩,
  ⟨38, 42, 0, 4414⟩,
  ⟨42, 45, 0, 4414⟩,
  ⟨45, 49, 0, 4414⟩,
  ⟨49, 50, 0, 4414⟩,
  ⟨50, 51, 0, 4414⟩,
  ⟨51, 52, 0, 4414⟩,
  ⟨52, 53, 0, 4414⟩,
  ⟨53, 54, 0, 4414⟩,
  ⟨54, 55, 0, 4414⟩,
  ⟨55, 56, 0, 4414⟩,
  ⟨56, 57, 0, 4414⟩,
  ⟨57, 58, 0, 4414⟩,
  ⟨58, 59, 0, 4414⟩,
  ⟨59, 60, 0, 4414⟩,
  ⟨60, 61, 0, 4414⟩,
  ⟨61, 62, 0, 4414⟩,
  ⟨62, 63, 0, 4414⟩,
  ⟨63, 64, 0, 4414⟩,
  ⟨64, 65, 0, 4414⟩,
  ⟨65, 66, 0, 4414⟩,
  ⟨66, 67, 0, 4414⟩,
  ⟨107, 108, 0, 4414⟩,
  ⟨108, 109, 0, 4414⟩,
  ⟨109, 110, 0, 4414⟩,
  ⟨110, 111, 0, 4414⟩,
  ⟨111, 112, 0, 4414⟩,
  ⟨112, 113, 0, 4414⟩,
  ⟨113, 114, 0, 4414⟩,
  ⟨114, 115, 0, 4414⟩,
  ⟨115, 116, 0, 4414⟩,
  ⟨116, 117, 0, 4414⟩,
  ⟨117, 118, 0, 4414⟩,
  ⟨118, 119, 0, 4414⟩,
  ⟨119, 120, 0, 4414⟩,
  ⟨120, 121, 0, 4414⟩,
  ⟨121, 122, 0, 4414⟩,
  ⟨122, 123, 0, 4414⟩,
  ⟨123, 124, 0, 4414⟩,
  ⟨124, 125, 0, 4414⟩,
  ⟨125, 126, 0, 4414⟩,
  ⟨126, 127, 0, 4414⟩,
  ⟨127, 128, 0, 4414⟩,
  ⟨129, 130, 0, 4414⟩,
  ⟨132, 133, 0, 4414⟩,
  ⟨29, 31, 0, 2207⟩,
  ⟨29, 31, 2207, 4414⟩,
  ⟨21, 22, 4414, 8829⟩,
  ⟨28, 29, 4414, 8829⟩,
  ⟨31, 33, 4414, 8829⟩,
  ⟨33, 35, 4414, 8829⟩,
  ⟨35, 36, 4414, 8829⟩,
  ⟨36, 38, 4414, 8829⟩,
  ⟨49, 50, 4414, 8829⟩,
  ⟨50, 51, 4414, 8829⟩,
  ⟨51, 52, 4414, 8829⟩,
  ⟨52, 53, 4414, 8829⟩,
  ⟨53, 54, 4414, 8829⟩,
  ⟨54, 55, 4414, 8829⟩,
  ⟨55, 56, 4414, 8829⟩,
  ⟨56, 57, 4414, 8829⟩,
  ⟨57, 58, 4414, 8829⟩,
  ⟨58, 59, 4414, 8829⟩,
  ⟨59, 60, 4414, 8829⟩,
  ⟨60, 61, 4414, 8829⟩,
  ⟨61, 62, 4414, 8829⟩,
  ⟨62, 63, 4414, 8829⟩,
  ⟨63, 64, 4414, 8829⟩,
  ⟨64, 65, 4414, 8829⟩,
  ⟨65, 66, 4414, 8829⟩,
  ⟨66, 67, 4414, 8829⟩,
  ⟨107, 108, 4414, 8829⟩,
  ⟨108, 109, 4414, 8829⟩,
  ⟨109, 110, 4414, 8829⟩,
  ⟨110, 111, 4414, 8829⟩,
  ⟨111, 112, 4414, 8829⟩,
  ⟨112, 113, 4414, 8829⟩,
  ⟨113, 114, 4414, 8829⟩,
  ⟨114, 115, 4414, 8829⟩,
  ⟨115, 116, 4414, 8829⟩,
  ⟨116, 117, 4414, 8829⟩,
  ⟨117, 118, 4414, 8829⟩,
  ⟨118, 119, 4414, 8829⟩,
  ⟨119, 120, 4414, 8829⟩,
  ⟨120, 121, 4414, 8829⟩,
  ⟨121, 122, 4414, 8829⟩,
  ⟨122, 123, 4414, 8829⟩,
  ⟨123, 124, 4414, 8829⟩,
  ⟨124, 125, 4414, 8829⟩,
  ⟨125, 126, 4414, 8829⟩,
  ⟨126, 127, 4414, 8829⟩,
  ⟨127, 128, 4414, 8829⟩,
  ⟨129, 130, 4414, 8829⟩,
  ⟨132, 133, 4414, 8829⟩,
  ⟨0, 1, 4414, 6621⟩,
  ⟨1, 3, 4414, 6621⟩,
  ⟨3, 5, 4414, 6621⟩,
  ⟨5, 7, 4414, 6621⟩,
  ⟨7, 8, 4414, 6621⟩,
  ⟨8, 10, 4414, 6621⟩,
  ⟨10, 12, 4414, 6621⟩,
  ⟨12, 14, 4414, 6621⟩,
  ⟨14, 15, 4414, 6621⟩,
  ⟨15, 17, 4414, 6621⟩,
  ⟨17, 19, 4414, 6621⟩,
  ⟨19, 21, 4414, 6621⟩,
  ⟨22, 24, 4414, 6621⟩,
  ⟨24, 26, 4414, 6621⟩,
  ⟨26, 28, 4414, 6621⟩,
  ⟨29, 31, 4414, 6621⟩,
  ⟨38, 40, 4414, 6621⟩,
  ⟨40, 42, 4414, 6621⟩,
  ⟨42, 43, 4414, 6621⟩,
  ⟨43, 45, 4414, 6621⟩,
  ⟨45, 47, 4414, 6621⟩,
  ⟨47, 49, 4414, 6621⟩,
  ⟨0, 1, 6621, 8829⟩,
  ⟨1, 3, 6621, 8829⟩,
  ⟨3, 5, 6621, 8829⟩,
  ⟨5, 7, 6621, 8829⟩,
  ⟨7, 8, 6621, 8829⟩,
  ⟨8, 10, 6621, 8829⟩,
  ⟨10, 12, 6621, 8829⟩,
  ⟨12, 14, 6621, 8829⟩,
  ⟨14, 15, 6621, 8829⟩,
  ⟨15, 17, 6621, 8829⟩,
  ⟨17, 19, 6621, 8829⟩,
  ⟨19, 21, 6621, 8829⟩,
  ⟨22, 24, 6621, 8829⟩,
  ⟨24, 26, 6621, 8829⟩,
  ⟨26, 28, 6621, 8829⟩,
  ⟨29, 31, 6621, 8829⟩,
  ⟨38, 40, 6621, 8829⟩,
  ⟨40, 41, 6621, 8829⟩,
  ⟨41, 42, 6621, 8829⟩,
  ⟨42, 43, 6621, 8829⟩,
  ⟨44, 45, 6621, 8829⟩,
  ⟨45, 46, 6621, 8829⟩,
  ⟨46, 47, 6621, 8829⟩,
  ⟨47, 48, 6621, 8829⟩,
  ⟨48, 49, 6621, 8829⟩,
  ⟨43, 44, 6621, 7725⟩,
  ⟨43, 44, 7725, 8829⟩,
  ⟨45, 47, 8829, 17658⟩,
  ⟨47, 48, 8829, 17658⟩,
  ⟨48, 49, 8829, 17658⟩,
  ⟨49, 51, 8829, 17658⟩,
  ⟨51, 53, 8829, 17658⟩,
  ⟨53, 55, 8829, 17658⟩,
  ⟨55, 57, 8829, 17658⟩,
  ⟨57, 60, 8829, 17658⟩,
  ⟨60, 62, 8829, 17658⟩,
  ⟨62, 64, 8829, 17658⟩,
  ⟨64, 67, 8829, 17658⟩,
  ⟨67, 69, 8829, 17658⟩,
  ⟨69, 71, 8829, 17658⟩,
  ⟨71, 74, 8829, 17658⟩,
  ⟨74, 76, 8829, 17658⟩,
  ⟨76, 78, 8829, 17658⟩,
  ⟨78, 80, 8829, 17658⟩,
  ⟨80, 82, 8829, 17658⟩,
  ⟨82, 84, 8829, 17658⟩,
  ⟨84, 86, 8829, 17658⟩,
  ⟨86, 89, 8829, 17658⟩,
  ⟨89, 91, 8829, 17658⟩,
  ⟨91, 93, 8829, 17658⟩,
  ⟨93, 96, 8829, 17658⟩,
  ⟨96, 98, 8829, 17658⟩,
  ⟨98, 100, 8829, 17658⟩,
  ⟨100, 103, 8829, 17658⟩,
  ⟨103, 105, 8829, 17658⟩,
  ⟨105, 107, 8829, 17658⟩,
  ⟨107, 109, 8829, 17658⟩,
  ⟨109, 111, 8829, 17658⟩,
  ⟨111, 113, 8829, 17658⟩,
  ⟨113, 115, 8829, 17658⟩,
  ⟨115, 118, 8829, 17658⟩,
  ⟨118, 120, 8829, 17658⟩,
  ⟨120, 122, 8829, 17658⟩,
  ⟨122, 125, 8829, 17658⟩,
  ⟨125, 127, 8829, 17658⟩,
  ⟨127, 129, 8829, 17658⟩,
  ⟨129, 132, 8829, 17658⟩,
  ⟨132, 134, 8829, 17658⟩,
  ⟨134, 136, 8829, 17658⟩,
  ⟨136, 138, 8829, 17658⟩,
  ⟨138, 140, 8829, 17658⟩,
  ⟨140, 142, 8829, 17658⟩,
  ⟨142, 144, 8829, 17658⟩,
  ⟨144, 147, 8829, 17658⟩,
  ⟨147, 149, 8829, 17658⟩,
  ⟨149, 151, 8829, 17658⟩,
  ⟨151, 154, 8829, 17658⟩,
  ⟨0, 3, 8829, 13243⟩,
  ⟨3, 5, 8829, 13243⟩,
  ⟨5, 7, 8829, 13243⟩,
  ⟨7, 10, 8829, 13243⟩,
  ⟨10, 12, 8829, 13243⟩,
  ⟨12, 14, 8829, 13243⟩,
  ⟨14, 17, 8829, 13243⟩,
  ⟨17, 19, 8829, 13243⟩,
  ⟨19, 21, 8829, 13243⟩,
  ⟨21, 24, 8829, 13243⟩,
  ⟨24, 26, 8829, 13243⟩,
  ⟨26, 28, 8829, 13243⟩,
  ⟨28, 29, 8829, 13243⟩,
  ⟨29, 31, 8829, 13243⟩,
  ⟨31, 33, 8829, 11036⟩,
  ⟨33, 35, 8829, 11036⟩,
  ⟨35, 36, 8829, 11036⟩,
  ⟨36, 38, 8829, 11036⟩,
  ⟨38, 39, 8829, 11036⟩,
  ⟨39, 40, 8829, 11036⟩,
  ⟨40, 41, 8829, 11036⟩,
  ⟨43, 44, 8829, 11036⟩,
  ⟨44, 45, 8829, 11036⟩,
  ⟨41, 42, 8829, 9932⟩,
  ⟨42, 43, 8829, 9932⟩,
  ⟨41, 42, 9932, 11036⟩,
  ⟨42, 43, 9932, 11036⟩,
  ⟨31, 33, 11036, 13243⟩,
  ⟨33, 35, 11036, 13243⟩,
  ⟨35, 36, 11036, 13243⟩,
  ⟨36, 37, 11036, 13243⟩,
  ⟨37, 38, 11036, 13243⟩,
  ⟨43, 45, 11036, 13243⟩,
  ⟨38, 39, 11036, 12139⟩,
  ⟨39, 40, 11036, 12139⟩,
  ⟨40, 41, 11036, 12139⟩,
  ⟨41, 42, 11036, 12139⟩,
  ⟨42, 43, 11036, 12139⟩,
  ⟨38, 39, 12139, 13243⟩,
  ⟨39, 40, 12139, 13243⟩,
  ⟨40, 41, 12139, 13243⟩,
  ⟨41, 42, 12139, 13243⟩,
  ⟨42, 43, 12139, 13243⟩,
  ⟨0, 3, 13243, 17658⟩,
  ⟨3, 5, 13243, 17658⟩,
  ⟨5, 7, 13243, 17658⟩,
  ⟨7, 10, 13243, 17658⟩,
  ⟨10, 12, 13243, 17658⟩,
  ⟨12, 14, 13243, 17658⟩,
  ⟨14, 15, 13243, 17658⟩,
  ⟨42, 45, 13243, 17658⟩,
  ⟨15, 17, 13243, 15450⟩,
  ⟨17, 19, 13243, 15450⟩,
  ⟨19, 21, 13243, 15450⟩,
  ⟨21, 22, 13243, 15450⟩,
  ⟨22, 24, 13243, 15450⟩,
  ⟨24, 26, 13243, 15450⟩,
  ⟨26, 28, 13243, 15450⟩,
  ⟨28, 29, 13243, 15450⟩,
  ⟨29, 31, 13243, 15450⟩,
  ⟨31, 33, 13243, 15450⟩,
  ⟨33, 34, 13243, 15450⟩,
  ⟨34, 35, 13243, 15450⟩,
  ⟨35, 36, 13243, 15450⟩,
  ⟨36, 37, 13243, 15450⟩,
  ⟨37, 38, 13243, 15450⟩,
  ⟨38, 39, 13243, 14346⟩,
  ⟨39, 40, 13243, 14346⟩,
  ⟨40, 41, 13243, 14346⟩,
  ⟨41, 42, 13243, 14346⟩,
  ⟨38, 39, 14346, 15450⟩,
  ⟨39, 40, 14346, 15450⟩,
  ⟨40, 41, 14346, 15450⟩,
  ⟨41, 42, 14346, 15450⟩,
  ⟨15, 17, 15450, 17658⟩,
  ⟨17, 19, 15450, 17658⟩,
  ⟨19, 21, 15450, 17658⟩,
  ⟨21, 22, 15450, 17658⟩,
  ⟨22, 24, 15450, 17658⟩,
  ⟨24, 26, 15450, 17658⟩,
  ⟨26, 28, 15450, 17658⟩,
  ⟨28, 29, 15450, 17658⟩,
  ⟨29, 31, 15450, 17658⟩,
  ⟨31, 33, 15450, 17658⟩,
  ⟨33, 35, 15450, 17658⟩,
  ⟨35, 36, 15450, 17658⟩,
  ⟨36, 38, 15450, 17658⟩,
  ⟨38, 40, 15450, 17658⟩,
  ⟨40, 42, 15450, 17658⟩,
  ⟨109, 111, 17658, 35316⟩,
  ⟨118, 122, 17658, 35316⟩,
  ⟨134, 136, 17658, 35316⟩,
  ⟨147, 149, 17658, 35316⟩,
  ⟨149, 151, 17658, 35316⟩,
  ⟨154, 158, 17658, 35316⟩,
  ⟨158, 161, 17658, 35316⟩,
  ⟨161, 165, 17658, 35316⟩,
  ⟨165, 169, 17658, 35316⟩,
  ⟨169, 173, 17658, 35316⟩,
  ⟨173, 180, 17658, 35316⟩,
  ⟨180, 187, 17658, 35316⟩,
  ⟨187, 194, 17658, 35316⟩,
  ⟨194, 198, 17658, 35316⟩,
  ⟨198, 202, 17658, 35316⟩,
  ⟨202, 209, 17658, 35316⟩,
  ⟨209, 216, 17658, 35316⟩,
  ⟨216, 223, 17658, 35316⟩,
  ⟨223, 227, 17658, 35316⟩,
  ⟨227, 231, 17658, 35316⟩,
  ⟨231, 238, 17658, 35316⟩,
  ⟨238, 245, 17658, 35316⟩,
  ⟨245, 252, 17658, 35316⟩,
  ⟨252, 256, 17658, 35316⟩,
  ⟨256, 260, 17658, 35316⟩,
  ⟨260, 267, 17658, 35316⟩,
  ⟨267, 274, 17658, 35316⟩,
  ⟨274, 281, 17658, 35316⟩,
  ⟨42, 43, 17658, 26487⟩,
  ⟨43, 44, 17658, 26487⟩,
  ⟨44, 45, 17658, 26487⟩,
  ⟨45, 47, 17658, 26487⟩,
  ⟨47, 49, 17658, 26487⟩,
  ⟨49, 51, 17658, 26487⟩,
  ⟨51, 53, 17658, 26487⟩,
  ⟨53, 55, 17658, 26487⟩,
  ⟨55, 57, 17658, 26487⟩,
  ⟨58, 59, 17658, 26487⟩,
  ⟨59, 60, 17658, 26487⟩,
  ⟨60, 62, 17658, 26487⟩,
  ⟨62, 64, 17658, 26487⟩,
  ⟨64, 65, 17658, 26487⟩,
  ⟨65, 67, 17658, 26487⟩,
  ⟨67, 69, 17658, 26487⟩,
  ⟨69, 71, 17658, 26487⟩,
  ⟨71, 72, 17658, 26487⟩,
  ⟨72, 74, 17658, 26487⟩,
  ⟨74, 76, 17658, 26487⟩,
  ⟨76, 78, 17658, 26487⟩,
  ⟨78, 80, 17658, 26487⟩,
  ⟨80, 82, 17658, 26487⟩,
  ⟨82, 84, 17658, 26487⟩,
  ⟨84, 86, 17658, 26487⟩,
  ⟨86, 89, 17658, 26487⟩,
  ⟨89, 91, 17658, 26487⟩,
  ⟨91, 93, 17658, 26487⟩,
  ⟨93, 96, 17658, 26487⟩,
  ⟨96, 98, 17658, 26487⟩,
  ⟨98, 100, 17658, 26487⟩,
  ⟨100, 103, 17658, 26487⟩,
  ⟨103, 105, 17658, 26487⟩,
  ⟨105, 107, 17658, 26487⟩,
  ⟨107, 109, 17658, 26487⟩,
  ⟨111, 113, 17658, 26487⟩,
  ⟨113, 115, 17658, 26487⟩,
  ⟨115, 118, 17658, 26487⟩,
  ⟨122, 125, 17658, 26487⟩,
  ⟨125, 127, 17658, 26487⟩,
  ⟨127, 129, 17658, 26487⟩,
  ⟨129, 132, 17658, 26487⟩,
  ⟨132, 134, 17658, 26487⟩,
  ⟨136, 138, 17658, 26487⟩,
  ⟨138, 140, 17658, 26487⟩,
  ⟨140, 142, 17658, 26487⟩,
  ⟨142, 144, 17658, 26487⟩,
  ⟨144, 147, 17658, 26487⟩,
  ⟨151, 154, 17658, 26487⟩,
  ⟨0, 1, 17658, 22072⟩,
  ⟨7, 8, 17658, 22072⟩,
  ⟨14, 15, 17658, 22072⟩,
  ⟨21, 22, 17658, 22072⟩,
  ⟨57, 58, 17658, 22072⟩,
  ⟨1, 3, 17658, 19865⟩,
  ⟨3, 5, 17658, 19865⟩,
  ⟨5, 7, 17658, 19865⟩,
  ⟨8, 10, 17658, 19865⟩,
  ⟨10, 12, 17658, 19865⟩,
  ⟨12, 14, 17658, 19865⟩,
  ⟨15, 17, 17658, 19865⟩,
  ⟨17, 19, 17658, 19865⟩,
  ⟨19, 21, 17658, 19865⟩,
  ⟨22, 24, 17658, 19865⟩,
  ⟨24, 26, 17658, 19865⟩,
  ⟨26, 28, 17658, 19865⟩,
  ⟨28, 29, 17658, 19865⟩,
  ⟨29, 31, 17658, 19865⟩,
  ⟨31, 33, 17658, 19865⟩,
  ⟨33, 35, 17658, 19865⟩,
  ⟨35, 36, 17658, 19865⟩,
  ⟨36, 38, 17658, 19865⟩,
  ⟨38, 40, 17658, 19865⟩,
  ⟨40, 42, 17658, 19865⟩,
  ⟨1, 3, 19865, 22072⟩,
  ⟨3, 5, 19865, 22072⟩,
  ⟨5, 7, 19865, 22072⟩,
  ⟨8, 10, 19865, 22072⟩,
  ⟨10, 12, 19865, 22072⟩,
  ⟨12, 14, 19865, 22072⟩,
  ⟨15, 17, 19865, 22072⟩,
  ⟨17, 19, 19865, 22072⟩,
  ⟨19, 21, 19865, 22072⟩,
  ⟨22, 24, 19865, 22072⟩,
  ⟨24, 26, 19865, 22072⟩,
  ⟨26, 28, 19865, 22072⟩,
  ⟨28, 29, 19865, 22072⟩,
  ⟨29, 31, 19865, 22072⟩,
  ⟨31, 33, 19865, 22072⟩,
  ⟨33, 35, 19865, 22072⟩,
  ⟨35, 36, 19865, 22072⟩,
  ⟨36, 38, 19865, 22072⟩,
  ⟨38, 40, 19865, 22072⟩,
  ⟨40, 42, 19865, 22072⟩,
  ⟨0, 1, 22072, 26487⟩,
  ⟨57, 58, 22072, 26487⟩,
  ⟨1, 3, 22072, 24279⟩,
  ⟨3, 5, 22072, 24279⟩,
  ⟨5, 7, 22072, 24279⟩,
  ⟨7, 8, 22072, 24279⟩,
  ⟨8, 10, 22072, 24279⟩,
  ⟨10, 12, 22072, 24279⟩,
  ⟨12, 14, 22072, 24279⟩,
  ⟨14, 15, 22072, 24279⟩,
  ⟨15, 17, 22072, 24279⟩,
  ⟨17, 19, 22072, 24279⟩,
  ⟨19, 21, 22072, 24279⟩,
  ⟨21, 22, 22072, 24279⟩,
  ⟨22, 24, 22072, 24279⟩,
  ⟨24, 26, 22072, 24279⟩,
  ⟨26, 28, 22072, 24279⟩,
  ⟨28, 29, 22072, 24279⟩,
  ⟨29, 31, 22072, 24279⟩,
  ⟨31, 33, 22072, 24279⟩,
  ⟨33, 35, 22072, 24279⟩,
  ⟨35, 36, 22072, 24279⟩,
  ⟨36, 38, 22072, 24279⟩,
  ⟨38, 40, 22072, 24279⟩,
  ⟨40, 41, 22072, 24279⟩,
  ⟨41, 42, 22072, 24279⟩,
  ⟨1, 3, 24279, 26487⟩,
  ⟨3, 5, 24279, 26487⟩,
  ⟨5, 7, 24279, 26487⟩,
  ⟨7, 8, 24279, 26487⟩,
  ⟨8, 10, 24279, 26487⟩,
  ⟨10, 12, 24279, 26487⟩,
  ⟨12, 14, 24279, 26487⟩,
  ⟨14, 15, 24279, 26487⟩,
  ⟨15, 17, 24279, 26487⟩,
  ⟨17, 19, 24279, 26487⟩,
  ⟨19, 21, 24279, 26487⟩,
  ⟨21, 22, 24279, 26487⟩,
  ⟨22, 24, 24279, 26487⟩,
  ⟨24, 26, 24279, 26487⟩,
  ⟨26, 28, 24279, 26487⟩,
  ⟨28, 29, 24279, 26487⟩,
  ⟨29, 31, 24279, 26487⟩,
  ⟨31, 33, 24279, 26487⟩,
  ⟨33, 35, 24279, 26487⟩,
  ⟨35, 36, 24279, 26487⟩,
  ⟨36, 38, 24279, 26487⟩,
  ⟨38, 39, 24279, 26487⟩,
  ⟨39, 40, 24279, 26487⟩,
  ⟨40, 41, 24279, 26487⟩,
  ⟨41, 42, 24279, 26487⟩,
  ⟨65, 66, 26487, 35316⟩,
  ⟨66, 67, 26487, 35316⟩,
  ⟨68, 69, 26487, 35316⟩,
  ⟨70, 71, 26487, 35316⟩,
  ⟨72, 74, 26487, 35316⟩,
  ⟨75, 76, 26487, 35316⟩,
  ⟨77, 78, 26487, 35316⟩,
  ⟨79, 80, 26487, 35316⟩,
  ⟨81, 82, 26487, 35316⟩,
  ⟨83, 84, 26487, 35316⟩,
  ⟨85, 86, 26487, 35316⟩,
  ⟨87, 89, 26487, 35316⟩,
  ⟨90, 91, 26487, 35316⟩,
  ⟨92, 93, 26487, 35316⟩,
  ⟨94, 96, 26487, 35316⟩,
  ⟨97, 98, 26487, 35316⟩,
  ⟨99, 100, 26487, 35316⟩,
  ⟨101, 103, 26487, 35316⟩,
  ⟨104, 105, 26487, 35316⟩,
  ⟨106, 107, 26487, 35316⟩,
  ⟨108, 109, 26487, 35316⟩,
  ⟨111, 112, 26487, 35316⟩,
  ⟨112, 113, 26487, 35316⟩,
  ⟨114, 115, 26487, 35316⟩,
  ⟨115, 118, 26487, 35316⟩,
  ⟨122, 125, 26487, 35316⟩,
  ⟨126, 127, 26487, 35316⟩,
  ⟨127, 128, 26487, 35316⟩,
  ⟨128, 129, 26487, 35316⟩,
  ⟨129, 130, 26487, 35316⟩,
  ⟨130, 132, 26487, 35316⟩,
  ⟨132, 134, 26487, 35316⟩,
  ⟨136, 138, 26487, 35316⟩,
  ⟨138, 140, 26487, 35316⟩,
  ⟨140, 142, 26487, 35316⟩,
  ⟨142, 144, 26487, 35316⟩,
  ⟨144, 147, 26487, 35316⟩,
  ⟨151, 154, 26487, 35316⟩,
  ⟨43, 44, 26487, 30901⟩,
  ⟨44, 45, 26487, 30901⟩,
  ⟨46, 47, 26487, 30901⟩,
  ⟨48, 49, 26487, 30901⟩,
  ⟨50, 51, 26487, 30901⟩,
  ⟨52, 53, 26487, 30901⟩,
  ⟨53, 54, 26487, 30901⟩,
  ⟨54, 55, 26487, 30901⟩,
  ⟨55, 56, 26487, 30901⟩,
  ⟨56, 57, 26487, 30901⟩,
  ⟨57, 58, 26487, 30901⟩,
  ⟨58, 59, 26487, 30901⟩,
  ⟨59, 60, 26487, 30901⟩,
  ⟨60, 61, 26487, 30901⟩,
  ⟨61, 62, 26487, 30901⟩,
  ⟨62, 63, 26487, 30901⟩,
  ⟨63, 64, 26487, 30901⟩,
  ⟨64, 65, 26487, 30901⟩,
  ⟨67, 68, 26487, 30901⟩,
  ⟨69, 70, 26487, 30901⟩,
  ⟨71, 72, 26487, 30901⟩,
  ⟨74, 75, 26487, 30901⟩,
  ⟨76, 77, 26487, 30901⟩,
  ⟨78, 79, 26487, 30901⟩,
  ⟨80, 81, 26487, 30901⟩,
  ⟨82, 83, 26487, 30901⟩,
  ⟨84, 85, 26487, 30901⟩,
  ⟨86, 87, 26487, 30901⟩,
  ⟨89, 90, 26487, 30901⟩,
  ⟨91, 92, 26487, 30901⟩,
  ⟨93, 94, 26487, 30901⟩,
  ⟨96, 97, 26487, 30901⟩,
  ⟨98, 99, 26487, 30901⟩,
  ⟨100, 101, 26487, 30901⟩,
  ⟨103, 104, 26487, 30901⟩,
  ⟨105, 106, 26487, 30901⟩,
  ⟨107, 108, 26487, 30901⟩,
  ⟨113, 114, 26487, 30901⟩,
  ⟨125, 126, 26487, 30901⟩,
  ⟨0, 1, 26487, 28694⟩,
  ⟨1, 3, 26487, 28694⟩,
  ⟨3, 5, 26487, 28694⟩,
  ⟨5, 7, 26487, 28694⟩,
  ⟨7, 8, 26487, 28694⟩,
  ⟨8, 10, 26487, 28694⟩,
  ⟨10, 12, 26487, 28694⟩,
  ⟨12, 14, 26487, 28694⟩,
  ⟨14, 15, 26487, 28694⟩,
  ⟨15, 17, 26487, 28694⟩,
  ⟨17, 19, 26487, 28694⟩,
  ⟨19, 21, 26487, 28694⟩,
  ⟨21, 22, 26487, 28694⟩,
  ⟨22, 24, 26487, 28694⟩,
  ⟨24, 26, 26487, 28694⟩,
  ⟨26, 28, 26487, 28694⟩,
  ⟨28, 29, 26487, 28694⟩,
  ⟨29, 31, 26487, 28694⟩,
  ⟨31, 33, 26487, 28694⟩,
  ⟨33, 35, 26487, 28694⟩,
  ⟨35, 36, 26487, 28694⟩,
  ⟨36, 38, 26487, 28694⟩,
  ⟨38, 40, 26487, 28694⟩,
  ⟨40, 41, 26487, 28694⟩,
  ⟨41, 42, 26487, 28694⟩,
  ⟨42, 43, 26487, 28694⟩,
  ⟨45, 46, 26487, 28694⟩,
  ⟨47, 48, 26487, 28694⟩,
  ⟨49, 50, 26487, 28694⟩,
  ⟨51, 52, 26487, 28694⟩,
  ⟨0, 1, 28694, 30901⟩,
  ⟨1, 3, 28694, 30901⟩,
  ⟨3, 5, 28694, 30901⟩,
  ⟨5, 7, 28694, 30901⟩,
  ⟨7, 8, 28694, 30901⟩,
  ⟨8, 10, 28694, 30901⟩,
  ⟨10, 12, 28694, 30901⟩,
  ⟨12, 14, 28694, 30901⟩,
  ⟨14, 15, 28694, 30901⟩,
  ⟨15, 17, 28694, 30901⟩,
  ⟨17, 19, 28694, 30901⟩,
  ⟨19, 21, 28694, 30901⟩,
  ⟨21, 22, 28694, 30901⟩,
  ⟨22, 24, 28694, 30901⟩,
  ⟨24, 26, 28694, 30901⟩,
  ⟨26, 28, 28694, 30901⟩,
  ⟨28, 29, 28694, 30901⟩,
  ⟨29, 31, 28694, 30901⟩,
  ⟨31, 33, 28694, 30901⟩,
  ⟨33, 35, 28694, 30901⟩,
  ⟨35, 36, 28694, 30901⟩,
  ⟨36, 38, 28694, 30901⟩,
  ⟨38, 40, 28694, 30901⟩,
  ⟨40, 41, 28694, 30901⟩,
  ⟨41, 42, 28694, 30901⟩,
  ⟨42, 43, 28694, 30901⟩,
  ⟨45, 46, 28694, 30901⟩,
  ⟨47, 48, 28694, 30901⟩,
  ⟨49, 50, 28694, 30901⟩,
  ⟨51, 52, 28694, 30901⟩,
  ⟨21, 22, 30901, 35316⟩,
  ⟨28, 29, 30901, 35316⟩,
  ⟨35, 36, 30901, 35316⟩,
  ⟨49, 50, 30901, 35316⟩,
  ⟨50, 51, 30901, 35316⟩,
  ⟨51, 52, 30901, 35316⟩,
  ⟨52, 53, 30901, 35316⟩,
  ⟨53, 54, 30901, 35316⟩,
  ⟨54, 55, 30901, 35316⟩,
  ⟨55, 56, 30901, 35316⟩,
  ⟨56, 57, 30901, 35316⟩,
  ⟨58, 59, 30901, 35316⟩,
  ⟨61, 62, 30901, 35316⟩,
  ⟨63, 64, 30901, 35316⟩,
  ⟨71, 72, 30901, 35316⟩,
  ⟨74, 75, 30901, 35316⟩,
  ⟨76, 77, 30901, 35316⟩,
  ⟨78, 79, 30901, 35316⟩,
  ⟨80, 81, 30901, 35316⟩,
  ⟨82, 83, 30901, 35316⟩,
  ⟨84, 85, 30901, 35316⟩,
  ⟨86, 87, 30901, 35316⟩,
  ⟨89, 90, 30901, 35316⟩,
  ⟨91, 92, 30901, 35316⟩,
  ⟨93, 94, 30901, 35316⟩,
  ⟨96, 97, 30901, 35316⟩,
  ⟨98, 99, 30901, 35316⟩,
  ⟨100, 101, 30901, 35316⟩,
  ⟨103, 104, 30901, 35316⟩,
  ⟨105, 106, 30901, 35316⟩,
  ⟨107, 108, 30901, 35316⟩,
  ⟨113, 114, 30901, 35316⟩,
  ⟨125, 126, 30901, 35316⟩,
  ⟨0, 1, 30901, 33108⟩,
  ⟨1, 3, 30901, 33108⟩,
  ⟨3, 5, 30901, 33108⟩,
  ⟨5, 7, 30901, 33108⟩,
  ⟨7, 8, 30901, 33108⟩,
  ⟨8, 10, 30901, 33108⟩,
  ⟨10, 12, 30901, 33108⟩,
  ⟨12, 14, 30901, 33108⟩,
  ⟨14, 15, 30901, 33108⟩,
  ⟨15, 17, 30901, 33108⟩,
  ⟨17, 19, 30901, 33108⟩,
  ⟨19, 21, 30901, 33108⟩,
  ⟨22, 24, 30901, 33108⟩,
  ⟨24, 26, 30901, 33108⟩,
  ⟨26, 28, 30901, 33108⟩,
  ⟨29, 31, 30901, 33108⟩,
  ⟨31, 33, 30901, 33108⟩,
  ⟨33, 35, 30901, 33108⟩,
  ⟨36, 38, 30901, 33108⟩,
  ⟨38, 40, 30901, 33108⟩,
  ⟨40, 42, 30901, 33108⟩,
  ⟨42, 43, 30901, 33108⟩,
  ⟨43, 44, 30901, 33108⟩,
  ⟨44, 45, 30901, 33108⟩,
  ⟨45, 46, 30901, 33108⟩,
  ⟨46, 47, 30901, 33108⟩,
  ⟨47, 48, 30901, 33108⟩,
  ⟨48, 49, 30901, 33108⟩,
  ⟨57, 58, 30901, 33108⟩,
  ⟨59, 60, 30901, 33108⟩,
  ⟨60, 61, 30901, 33108⟩,
  ⟨62, 63, 30901, 33108⟩,
  ⟨64, 65, 30901, 33108⟩,
  ⟨67, 68, 30901, 33108⟩,
  ⟨69, 70, 30901, 33108⟩,
  ⟨0, 1, 33108, 35316⟩,
  ⟨1, 3, 33108, 35316⟩,
  ⟨3, 5, 33108, 35316⟩,
  ⟨5, 7, 33108, 35316⟩,
  ⟨7, 8, 33108, 35316⟩,
  ⟨8, 10, 33108, 35316⟩,
  ⟨10, 12, 33108, 35316⟩,
  ⟨12, 14, 33108, 35316⟩,
  ⟨14, 15, 33108, 35316⟩,
  ⟨15, 17, 33108, 35316⟩,
  ⟨17, 19, 33108, 35316⟩,
  ⟨19, 21, 33108, 35316⟩,
  ⟨22, 24, 33108, 35316⟩,
  ⟨24, 26, 33108, 35316⟩,
  ⟨26, 28, 33108, 35316⟩,
  ⟨29, 31, 33108, 35316⟩,
  ⟨31, 33, 33108, 35316⟩,
  ⟨33, 35, 33108, 35316⟩,
  ⟨36, 38, 33108, 35316⟩,
  ⟨38, 40, 33108, 35316⟩,
  ⟨40, 42, 33108, 35316⟩,
  ⟨45, 46, 33108, 35316⟩,
  ⟨47, 48, 33108, 35316⟩,
  ⟨48, 49, 33108, 35316⟩,
  ⟨57, 58, 33108, 35316⟩,
  ⟨59, 60, 33108, 35316⟩,
  ⟨60, 61, 33108, 35316⟩,
  ⟨62, 63, 33108, 35316⟩,
  ⟨64, 65, 33108, 35316⟩,
  ⟨67, 68, 33108, 35316⟩,
  ⟨69, 70, 33108, 35316⟩,
  ⟨42, 43, 33108, 34212⟩,
  ⟨43, 44, 33108, 34212⟩,
  ⟨44, 45, 33108, 34212⟩,
  ⟨46, 47, 33108, 34212⟩,
  ⟨42, 43, 34212, 35316⟩,
  ⟨43, 44, 34212, 35316⟩,
  ⟨46, 47, 34212, 35316⟩,
  ⟨44, 45, 34212, 34764⟩,
  ⟨44, 45, 34764, 35316⟩
]

private theorem strip0 : Covers rects 0 1 35316 :=
  covers_strip rects 0 1 35316 (by decide) (by decide)

private theorem strip1 : Covers rects 1 3 35316 :=
  covers_strip rects 1 3 35316 (by decide) (by decide)

private theorem strip2 : Covers rects 3 5 35316 :=
  covers_strip rects 3 5 35316 (by decide) (by decide)

private theorem strip3 : Covers rects 5 7 35316 :=
  covers_strip rects 5 7 35316 (by decide) (by decide)

private theorem strip4 : Covers rects 7 8 35316 :=
  covers_strip rects 7 8 35316 (by decide) (by decide)

private theorem strip5 : Covers rects 8 10 35316 :=
  covers_strip rects 8 10 35316 (by decide) (by decide)

private theorem strip6 : Covers rects 10 12 35316 :=
  covers_strip rects 10 12 35316 (by decide) (by decide)

private theorem strip7 : Covers rects 12 14 35316 :=
  covers_strip rects 12 14 35316 (by decide) (by decide)

private theorem strip8 : Covers rects 14 15 35316 :=
  covers_strip rects 14 15 35316 (by decide) (by decide)

private theorem strip9 : Covers rects 15 17 35316 :=
  covers_strip rects 15 17 35316 (by decide) (by decide)

private theorem strip10 : Covers rects 17 19 35316 :=
  covers_strip rects 17 19 35316 (by decide) (by decide)

private theorem strip11 : Covers rects 19 21 35316 :=
  covers_strip rects 19 21 35316 (by decide) (by decide)

private theorem strip12 : Covers rects 21 22 35316 :=
  covers_strip rects 21 22 35316 (by decide) (by decide)

private theorem strip13 : Covers rects 22 24 35316 :=
  covers_strip rects 22 24 35316 (by decide) (by decide)

private theorem strip14 : Covers rects 24 26 35316 :=
  covers_strip rects 24 26 35316 (by decide) (by decide)

private theorem strip15 : Covers rects 26 28 35316 :=
  covers_strip rects 26 28 35316 (by decide) (by decide)

private theorem strip16 : Covers rects 28 29 35316 :=
  covers_strip rects 28 29 35316 (by decide) (by decide)

private theorem strip17 : Covers rects 29 31 35316 :=
  covers_strip rects 29 31 35316 (by decide) (by decide)

private theorem strip18 : Covers rects 31 33 35316 :=
  covers_strip rects 31 33 35316 (by decide) (by decide)

private theorem strip19 : Covers rects 33 34 35316 :=
  covers_strip rects 33 34 35316 (by decide) (by decide)

private theorem strip20 : Covers rects 34 35 35316 :=
  covers_strip rects 34 35 35316 (by decide) (by decide)

private theorem strip21 : Covers rects 35 36 35316 :=
  covers_strip rects 35 36 35316 (by decide) (by decide)

private theorem strip22 : Covers rects 36 37 35316 :=
  covers_strip rects 36 37 35316 (by decide) (by decide)

private theorem strip23 : Covers rects 37 38 35316 :=
  covers_strip rects 37 38 35316 (by decide) (by decide)

private theorem strip24 : Covers rects 38 39 35316 :=
  covers_strip rects 38 39 35316 (by decide) (by decide)

private theorem strip25 : Covers rects 39 40 35316 :=
  covers_strip rects 39 40 35316 (by decide) (by decide)

private theorem strip26 : Covers rects 40 41 35316 :=
  covers_strip rects 40 41 35316 (by decide) (by decide)

private theorem strip27 : Covers rects 41 42 35316 :=
  covers_strip rects 41 42 35316 (by decide) (by decide)

private theorem strip28 : Covers rects 42 43 35316 :=
  covers_strip rects 42 43 35316 (by decide) (by decide)

private theorem strip29 : Covers rects 43 44 35316 :=
  covers_strip rects 43 44 35316 (by decide) (by decide)

private theorem strip30 : Covers rects 44 45 35316 :=
  covers_strip rects 44 45 35316 (by decide) (by decide)

private theorem strip31 : Covers rects 45 46 35316 :=
  covers_strip rects 45 46 35316 (by decide) (by decide)

private theorem strip32 : Covers rects 46 47 35316 :=
  covers_strip rects 46 47 35316 (by decide) (by decide)

private theorem strip33 : Covers rects 47 48 35316 :=
  covers_strip rects 47 48 35316 (by decide) (by decide)

private theorem strip34 : Covers rects 48 49 35316 :=
  covers_strip rects 48 49 35316 (by decide) (by decide)

private theorem strip35 : Covers rects 49 50 35316 :=
  covers_strip rects 49 50 35316 (by decide) (by decide)

private theorem strip36 : Covers rects 50 51 35316 :=
  covers_strip rects 50 51 35316 (by decide) (by decide)

private theorem strip37 : Covers rects 51 52 35316 :=
  covers_strip rects 51 52 35316 (by decide) (by decide)

private theorem strip38 : Covers rects 52 53 35316 :=
  covers_strip rects 52 53 35316 (by decide) (by decide)

private theorem strip39 : Covers rects 53 54 35316 :=
  covers_strip rects 53 54 35316 (by decide) (by decide)

private theorem strip40 : Covers rects 54 55 35316 :=
  covers_strip rects 54 55 35316 (by decide) (by decide)

private theorem strip41 : Covers rects 55 56 35316 :=
  covers_strip rects 55 56 35316 (by decide) (by decide)

private theorem strip42 : Covers rects 56 57 35316 :=
  covers_strip rects 56 57 35316 (by decide) (by decide)

private theorem strip43 : Covers rects 57 58 35316 :=
  covers_strip rects 57 58 35316 (by decide) (by decide)

private theorem strip44 : Covers rects 58 59 35316 :=
  covers_strip rects 58 59 35316 (by decide) (by decide)

private theorem strip45 : Covers rects 59 60 35316 :=
  covers_strip rects 59 60 35316 (by decide) (by decide)

private theorem strip46 : Covers rects 60 61 35316 :=
  covers_strip rects 60 61 35316 (by decide) (by decide)

private theorem strip47 : Covers rects 61 62 35316 :=
  covers_strip rects 61 62 35316 (by decide) (by decide)

private theorem strip48 : Covers rects 62 63 35316 :=
  covers_strip rects 62 63 35316 (by decide) (by decide)

private theorem strip49 : Covers rects 63 64 35316 :=
  covers_strip rects 63 64 35316 (by decide) (by decide)

private theorem strip50 : Covers rects 64 65 35316 :=
  covers_strip rects 64 65 35316 (by decide) (by decide)

private theorem strip51 : Covers rects 65 66 35316 :=
  covers_strip rects 65 66 35316 (by decide) (by decide)

private theorem strip52 : Covers rects 66 67 35316 :=
  covers_strip rects 66 67 35316 (by decide) (by decide)

private theorem strip53 : Covers rects 67 68 35316 :=
  covers_strip rects 67 68 35316 (by decide) (by decide)

private theorem strip54 : Covers rects 68 69 35316 :=
  covers_strip rects 68 69 35316 (by decide) (by decide)

private theorem strip55 : Covers rects 69 70 35316 :=
  covers_strip rects 69 70 35316 (by decide) (by decide)

private theorem strip56 : Covers rects 70 71 35316 :=
  covers_strip rects 70 71 35316 (by decide) (by decide)

private theorem strip57 : Covers rects 71 72 35316 :=
  covers_strip rects 71 72 35316 (by decide) (by decide)

private theorem strip58 : Covers rects 72 74 35316 :=
  covers_strip rects 72 74 35316 (by decide) (by decide)

private theorem strip59 : Covers rects 74 75 35316 :=
  covers_strip rects 74 75 35316 (by decide) (by decide)

private theorem strip60 : Covers rects 75 76 35316 :=
  covers_strip rects 75 76 35316 (by decide) (by decide)

private theorem strip61 : Covers rects 76 77 35316 :=
  covers_strip rects 76 77 35316 (by decide) (by decide)

private theorem strip62 : Covers rects 77 78 35316 :=
  covers_strip rects 77 78 35316 (by decide) (by decide)

private theorem strip63 : Covers rects 78 79 35316 :=
  covers_strip rects 78 79 35316 (by decide) (by decide)

private theorem strip64 : Covers rects 79 80 35316 :=
  covers_strip rects 79 80 35316 (by decide) (by decide)

private theorem strip65 : Covers rects 80 81 35316 :=
  covers_strip rects 80 81 35316 (by decide) (by decide)

private theorem strip66 : Covers rects 81 82 35316 :=
  covers_strip rects 81 82 35316 (by decide) (by decide)

private theorem strip67 : Covers rects 82 83 35316 :=
  covers_strip rects 82 83 35316 (by decide) (by decide)

private theorem strip68 : Covers rects 83 84 35316 :=
  covers_strip rects 83 84 35316 (by decide) (by decide)

private theorem strip69 : Covers rects 84 85 35316 :=
  covers_strip rects 84 85 35316 (by decide) (by decide)

private theorem strip70 : Covers rects 85 86 35316 :=
  covers_strip rects 85 86 35316 (by decide) (by decide)

private theorem strip71 : Covers rects 86 87 35316 :=
  covers_strip rects 86 87 35316 (by decide) (by decide)

private theorem strip72 : Covers rects 87 89 35316 :=
  covers_strip rects 87 89 35316 (by decide) (by decide)

private theorem strip73 : Covers rects 89 90 35316 :=
  covers_strip rects 89 90 35316 (by decide) (by decide)

private theorem strip74 : Covers rects 90 91 35316 :=
  covers_strip rects 90 91 35316 (by decide) (by decide)

private theorem strip75 : Covers rects 91 92 35316 :=
  covers_strip rects 91 92 35316 (by decide) (by decide)

private theorem strip76 : Covers rects 92 93 35316 :=
  covers_strip rects 92 93 35316 (by decide) (by decide)

private theorem strip77 : Covers rects 93 94 35316 :=
  covers_strip rects 93 94 35316 (by decide) (by decide)

private theorem strip78 : Covers rects 94 96 35316 :=
  covers_strip rects 94 96 35316 (by decide) (by decide)

private theorem strip79 : Covers rects 96 97 35316 :=
  covers_strip rects 96 97 35316 (by decide) (by decide)

private theorem strip80 : Covers rects 97 98 35316 :=
  covers_strip rects 97 98 35316 (by decide) (by decide)

private theorem strip81 : Covers rects 98 99 35316 :=
  covers_strip rects 98 99 35316 (by decide) (by decide)

private theorem strip82 : Covers rects 99 100 35316 :=
  covers_strip rects 99 100 35316 (by decide) (by decide)

private theorem strip83 : Covers rects 100 101 35316 :=
  covers_strip rects 100 101 35316 (by decide) (by decide)

private theorem strip84 : Covers rects 101 103 35316 :=
  covers_strip rects 101 103 35316 (by decide) (by decide)

private theorem strip85 : Covers rects 103 104 35316 :=
  covers_strip rects 103 104 35316 (by decide) (by decide)

private theorem strip86 : Covers rects 104 105 35316 :=
  covers_strip rects 104 105 35316 (by decide) (by decide)

private theorem strip87 : Covers rects 105 106 35316 :=
  covers_strip rects 105 106 35316 (by decide) (by decide)

private theorem strip88 : Covers rects 106 107 35316 :=
  covers_strip rects 106 107 35316 (by decide) (by decide)

private theorem strip89 : Covers rects 107 108 35316 :=
  covers_strip rects 107 108 35316 (by decide) (by decide)

private theorem strip90 : Covers rects 108 109 35316 :=
  covers_strip rects 108 109 35316 (by decide) (by decide)

private theorem strip91 : Covers rects 109 110 35316 :=
  covers_strip rects 109 110 35316 (by decide) (by decide)

private theorem strip92 : Covers rects 110 111 35316 :=
  covers_strip rects 110 111 35316 (by decide) (by decide)

private theorem strip93 : Covers rects 111 112 35316 :=
  covers_strip rects 111 112 35316 (by decide) (by decide)

private theorem strip94 : Covers rects 112 113 35316 :=
  covers_strip rects 112 113 35316 (by decide) (by decide)

private theorem strip95 : Covers rects 113 114 35316 :=
  covers_strip rects 113 114 35316 (by decide) (by decide)

private theorem strip96 : Covers rects 114 115 35316 :=
  covers_strip rects 114 115 35316 (by decide) (by decide)

private theorem strip97 : Covers rects 115 116 35316 :=
  covers_strip rects 115 116 35316 (by decide) (by decide)

private theorem strip98 : Covers rects 116 117 35316 :=
  covers_strip rects 116 117 35316 (by decide) (by decide)

private theorem strip99 : Covers rects 117 118 35316 :=
  covers_strip rects 117 118 35316 (by decide) (by decide)

private theorem strip100 : Covers rects 118 119 35316 :=
  covers_strip rects 118 119 35316 (by decide) (by decide)

private theorem strip101 : Covers rects 119 120 35316 :=
  covers_strip rects 119 120 35316 (by decide) (by decide)

private theorem strip102 : Covers rects 120 121 35316 :=
  covers_strip rects 120 121 35316 (by decide) (by decide)

private theorem strip103 : Covers rects 121 122 35316 :=
  covers_strip rects 121 122 35316 (by decide) (by decide)

private theorem strip104 : Covers rects 122 123 35316 :=
  covers_strip rects 122 123 35316 (by decide) (by decide)

private theorem strip105 : Covers rects 123 124 35316 :=
  covers_strip rects 123 124 35316 (by decide) (by decide)

private theorem strip106 : Covers rects 124 125 35316 :=
  covers_strip rects 124 125 35316 (by decide) (by decide)

private theorem strip107 : Covers rects 125 126 35316 :=
  covers_strip rects 125 126 35316 (by decide) (by decide)

private theorem strip108 : Covers rects 126 127 35316 :=
  covers_strip rects 126 127 35316 (by decide) (by decide)

private theorem strip109 : Covers rects 127 128 35316 :=
  covers_strip rects 127 128 35316 (by decide) (by decide)

private theorem strip110 : Covers rects 128 129 35316 :=
  covers_strip rects 128 129 35316 (by decide) (by decide)

private theorem strip111 : Covers rects 129 130 35316 :=
  covers_strip rects 129 130 35316 (by decide) (by decide)

private theorem strip112 : Covers rects 130 132 35316 :=
  covers_strip rects 130 132 35316 (by decide) (by decide)

private theorem strip113 : Covers rects 132 133 35316 :=
  covers_strip rects 132 133 35316 (by decide) (by decide)

private theorem strip114 : Covers rects 133 134 35316 :=
  covers_strip rects 133 134 35316 (by decide) (by decide)

private theorem strip115 : Covers rects 134 135 35316 :=
  covers_strip rects 134 135 35316 (by decide) (by decide)

private theorem strip116 : Covers rects 135 136 35316 :=
  covers_strip rects 135 136 35316 (by decide) (by decide)

private theorem strip117 : Covers rects 136 138 35316 :=
  covers_strip rects 136 138 35316 (by decide) (by decide)

private theorem strip118 : Covers rects 138 140 35316 :=
  covers_strip rects 138 140 35316 (by decide) (by decide)

private theorem strip119 : Covers rects 140 142 35316 :=
  covers_strip rects 140 142 35316 (by decide) (by decide)

private theorem strip120 : Covers rects 142 144 35316 :=
  covers_strip rects 142 144 35316 (by decide) (by decide)

private theorem strip121 : Covers rects 144 147 35316 :=
  covers_strip rects 144 147 35316 (by decide) (by decide)

private theorem strip122 : Covers rects 147 149 35316 :=
  covers_strip rects 147 149 35316 (by decide) (by decide)

private theorem strip123 : Covers rects 149 151 35316 :=
  covers_strip rects 149 151 35316 (by decide) (by decide)

private theorem strip124 : Covers rects 151 154 35316 :=
  covers_strip rects 151 154 35316 (by decide) (by decide)

private theorem strip125 : Covers rects 154 156 35316 :=
  covers_strip rects 154 156 35316 (by decide) (by decide)

private theorem strip126 : Covers rects 156 158 35316 :=
  covers_strip rects 156 158 35316 (by decide) (by decide)

private theorem strip127 : Covers rects 158 161 35316 :=
  covers_strip rects 158 161 35316 (by decide) (by decide)

private theorem strip128 : Covers rects 161 165 35316 :=
  covers_strip rects 161 165 35316 (by decide) (by decide)

private theorem strip129 : Covers rects 165 169 35316 :=
  covers_strip rects 165 169 35316 (by decide) (by decide)

private theorem strip130 : Covers rects 169 173 35316 :=
  covers_strip rects 169 173 35316 (by decide) (by decide)

private theorem strip131 : Covers rects 173 180 35316 :=
  covers_strip rects 173 180 35316 (by decide) (by decide)

private theorem strip132 : Covers rects 180 187 35316 :=
  covers_strip rects 180 187 35316 (by decide) (by decide)

private theorem strip133 : Covers rects 187 194 35316 :=
  covers_strip rects 187 194 35316 (by decide) (by decide)

private theorem strip134 : Covers rects 194 198 35316 :=
  covers_strip rects 194 198 35316 (by decide) (by decide)

private theorem strip135 : Covers rects 198 202 35316 :=
  covers_strip rects 198 202 35316 (by decide) (by decide)

private theorem strip136 : Covers rects 202 209 35316 :=
  covers_strip rects 202 209 35316 (by decide) (by decide)

private theorem strip137 : Covers rects 209 216 35316 :=
  covers_strip rects 209 216 35316 (by decide) (by decide)

private theorem strip138 : Covers rects 216 223 35316 :=
  covers_strip rects 216 223 35316 (by decide) (by decide)

private theorem strip139 : Covers rects 223 227 35316 :=
  covers_strip rects 223 227 35316 (by decide) (by decide)

private theorem strip140 : Covers rects 227 231 35316 :=
  covers_strip rects 227 231 35316 (by decide) (by decide)

private theorem strip141 : Covers rects 231 238 35316 :=
  covers_strip rects 231 238 35316 (by decide) (by decide)

private theorem strip142 : Covers rects 238 245 35316 :=
  covers_strip rects 238 245 35316 (by decide) (by decide)

private theorem strip143 : Covers rects 245 252 35316 :=
  covers_strip rects 245 252 35316 (by decide) (by decide)

private theorem strip144 : Covers rects 252 256 35316 :=
  covers_strip rects 252 256 35316 (by decide) (by decide)

private theorem strip145 : Covers rects 256 260 35316 :=
  covers_strip rects 256 260 35316 (by decide) (by decide)

private theorem strip146 : Covers rects 260 267 35316 :=
  covers_strip rects 260 267 35316 (by decide) (by decide)

private theorem strip147 : Covers rects 267 274 35316 :=
  covers_strip rects 267 274 35316 (by decide) (by decide)

private theorem strip148 : Covers rects 274 281 35316 :=
  covers_strip rects 274 281 35316 (by decide) (by decide)

private theorem strip149 : Covers rects 281 289 35316 :=
  covers_strip rects 281 289 35316 (by decide) (by decide)

private theorem strip150 : Covers rects 289 296 35316 :=
  covers_strip rects 289 296 35316 (by decide) (by decide)

private theorem strip151 : Covers rects 296 303 35316 :=
  covers_strip rects 296 303 35316 (by decide) (by decide)

private theorem strip152 : Covers rects 303 318 35316 :=
  covers_strip rects 303 318 35316 (by decide) (by decide)

private theorem strip153 : Covers rects 318 332 35316 :=
  covers_strip rects 318 332 35316 (by decide) (by decide)

private theorem strip154 : Covers rects 332 347 35316 :=
  covers_strip rects 332 347 35316 (by decide) (by decide)

private theorem strip155 : Covers rects 347 376 35316 :=
  covers_strip rects 347 376 35316 (by decide) (by decide)

private theorem strip156 : Covers rects 376 405 35316 :=
  covers_strip rects 376 405 35316 (by decide) (by decide)

private theorem strip157 : Covers rects 405 434 35316 :=
  covers_strip rects 405 434 35316 (by decide) (by decide)

private theorem strip158 : Covers rects 434 463 35316 :=
  covers_strip rects 434 463 35316 (by decide) (by decide)

private theorem strip159 : Covers rects 463 521 35316 :=
  covers_strip rects 463 521 35316 (by decide) (by decide)

private theorem strip160 : Covers rects 521 579 35316 :=
  covers_strip rects 521 579 35316 (by decide) (by decide)

private theorem strip161 : Covers rects 579 637 35316 :=
  covers_strip rects 579 637 35316 (by decide) (by decide)

private theorem strip162 : Covers rects 637 695 35316 :=
  covers_strip rects 637 695 35316 (by decide) (by decide)

private theorem strip163 : Covers rects 695 753 35316 :=
  covers_strip rects 695 753 35316 (by decide) (by decide)

private theorem strip164 : Covers rects 753 811 35316 :=
  covers_strip rects 753 811 35316 (by decide) (by decide)

private theorem strip165 : Covers rects 811 869 35316 :=
  covers_strip rects 811 869 35316 (by decide) (by decide)

private theorem strip166 : Covers rects 869 898 35316 :=
  covers_strip rects 869 898 35316 (by decide) (by decide)

private theorem strip167 : Covers rects 898 912 35316 :=
  covers_strip rects 898 912 35316 (by decide) (by decide)

private theorem strip168 : Covers rects 912 919 35316 :=
  covers_strip rects 912 919 35316 (by decide) (by decide)

private theorem strip169 : Covers rects 919 927 35316 :=
  covers_strip rects 919 927 35316 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 35316 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 (covers_join strip3 strip4))) (covers_join (covers_join strip5 strip6) (covers_join strip7 (covers_join strip8 strip9)))) (covers_join (covers_join (covers_join strip10 strip11) (covers_join strip12 (covers_join strip13 strip14))) (covers_join (covers_join strip15 (covers_join strip16 strip17)) (covers_join strip18 (covers_join strip19 strip20))))) (covers_join (covers_join (covers_join (covers_join strip21 strip22) (covers_join strip23 (covers_join strip24 strip25))) (covers_join (covers_join strip26 strip27) (covers_join strip28 (covers_join strip29 strip30)))) (covers_join (covers_join (covers_join strip31 strip32) (covers_join strip33 (covers_join strip34 strip35))) (covers_join (covers_join strip36 (covers_join strip37 strip38)) (covers_join strip39 (covers_join strip40 strip41)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip42 strip43) (covers_join strip44 (covers_join strip45 strip46))) (covers_join (covers_join strip47 strip48) (covers_join strip49 (covers_join strip50 strip51)))) (covers_join (covers_join (covers_join strip52 strip53) (covers_join strip54 (covers_join strip55 strip56))) (covers_join (covers_join strip57 (covers_join strip58 strip59)) (covers_join strip60 (covers_join strip61 strip62))))) (covers_join (covers_join (covers_join (covers_join strip63 strip64) (covers_join strip65 (covers_join strip66 strip67))) (covers_join (covers_join strip68 (covers_join strip69 strip70)) (covers_join strip71 (covers_join strip72 strip73)))) (covers_join (covers_join (covers_join strip74 strip75) (covers_join strip76 (covers_join strip77 strip78))) (covers_join (covers_join strip79 (covers_join strip80 strip81)) (covers_join strip82 (covers_join strip83 strip84))))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip85 strip86) (covers_join strip87 (covers_join strip88 strip89))) (covers_join (covers_join strip90 strip91) (covers_join strip92 (covers_join strip93 strip94)))) (covers_join (covers_join (covers_join strip95 strip96) (covers_join strip97 (covers_join strip98 strip99))) (covers_join (covers_join strip100 (covers_join strip101 strip102)) (covers_join strip103 (covers_join strip104 strip105))))) (covers_join (covers_join (covers_join (covers_join strip106 strip107) (covers_join strip108 (covers_join strip109 strip110))) (covers_join (covers_join strip111 strip112) (covers_join strip113 (covers_join strip114 strip115)))) (covers_join (covers_join (covers_join strip116 strip117) (covers_join strip118 (covers_join strip119 strip120))) (covers_join (covers_join strip121 (covers_join strip122 strip123)) (covers_join strip124 (covers_join strip125 strip126)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip127 strip128) (covers_join strip129 (covers_join strip130 strip131))) (covers_join (covers_join strip132 strip133) (covers_join strip134 (covers_join strip135 strip136)))) (covers_join (covers_join (covers_join strip137 strip138) (covers_join strip139 (covers_join strip140 strip141))) (covers_join (covers_join strip142 (covers_join strip143 strip144)) (covers_join strip145 (covers_join strip146 strip147))))) (covers_join (covers_join (covers_join (covers_join strip148 strip149) (covers_join strip150 (covers_join strip151 strip152))) (covers_join (covers_join strip153 (covers_join strip154 strip155)) (covers_join strip156 (covers_join strip157 strip158)))) (covers_join (covers_join (covers_join strip159 strip160) (covers_join strip161 (covers_join strip162 strip163))) (covers_join (covers_join strip164 (covers_join strip165 strip166)) (covers_join strip167 (covers_join strip168 strip169))))))))
end Landau.Archive0526.Slab7
