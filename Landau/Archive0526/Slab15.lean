import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab15
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨245, 252, 0, 14843⟩,
  ⟨252, 260, 0, 14843⟩,
  ⟨260, 267, 0, 14843⟩,
  ⟨267, 274, 0, 14843⟩,
  ⟨274, 281, 0, 14843⟩,
  ⟨281, 289, 0, 14843⟩,
  ⟨289, 296, 0, 14843⟩,
  ⟨296, 303, 0, 14843⟩,
  ⟨303, 310, 0, 14843⟩,
  ⟨310, 318, 0, 14843⟩,
  ⟨318, 332, 0, 14843⟩,
  ⟨332, 347, 0, 14843⟩,
  ⟨347, 376, 0, 14843⟩,
  ⟨376, 405, 0, 14843⟩,
  ⟨405, 434, 0, 14843⟩,
  ⟨434, 463, 0, 14843⟩,
  ⟨463, 521, 0, 14843⟩,
  ⟨521, 579, 0, 14843⟩,
  ⟨579, 637, 0, 14843⟩,
  ⟨637, 695, 0, 14843⟩,
  ⟨695, 753, 0, 14843⟩,
  ⟨753, 811, 0, 14843⟩,
  ⟨811, 869, 0, 14843⟩,
  ⟨869, 898, 0, 14843⟩,
  ⟨898, 912, 0, 14843⟩,
  ⟨912, 919, 0, 14843⟩,
  ⟨919, 927, 0, 14843⟩,
  ⟨115, 118, 0, 7421⟩,
  ⟨118, 122, 0, 7421⟩,
  ⟨122, 125, 0, 7421⟩,
  ⟨125, 129, 0, 7421⟩,
  ⟨129, 132, 0, 7421⟩,
  ⟨136, 140, 0, 7421⟩,
  ⟨140, 144, 0, 7421⟩,
  ⟨144, 147, 0, 7421⟩,
  ⟨147, 151, 0, 7421⟩,
  ⟨151, 154, 0, 7421⟩,
  ⟨154, 158, 0, 7421⟩,
  ⟨158, 165, 0, 7421⟩,
  ⟨165, 173, 0, 7421⟩,
  ⟨173, 180, 0, 7421⟩,
  ⟨180, 187, 0, 7421⟩,
  ⟨187, 194, 0, 7421⟩,
  ⟨194, 202, 0, 7421⟩,
  ⟨202, 209, 0, 7421⟩,
  ⟨209, 216, 0, 7421⟩,
  ⟨216, 223, 0, 7421⟩,
  ⟨223, 231, 0, 7421⟩,
  ⟨231, 238, 0, 7421⟩,
  ⟨238, 245, 0, 7421⟩,
  ⟨0, 3, 0, 3710⟩,
  ⟨3, 5, 0, 3710⟩,
  ⟨5, 7, 0, 3710⟩,
  ⟨7, 10, 0, 3710⟩,
  ⟨10, 12, 0, 3710⟩,
  ⟨12, 14, 0, 3710⟩,
  ⟨14, 17, 0, 3710⟩,
  ⟨17, 19, 0, 3710⟩,
  ⟨19, 21, 0, 3710⟩,
  ⟨21, 24, 0, 3710⟩,
  ⟨24, 26, 0, 3710⟩,
  ⟨26, 28, 0, 3710⟩,
  ⟨28, 31, 0, 3710⟩,
  ⟨31, 33, 0, 3710⟩,
  ⟨33, 35, 0, 3710⟩,
  ⟨35, 38, 0, 3710⟩,
  ⟨38, 40, 0, 3710⟩,
  ⟨40, 42, 0, 3710⟩,
  ⟨42, 45, 0, 3710⟩,
  ⟨45, 47, 0, 3710⟩,
  ⟨47, 49, 0, 3710⟩,
  ⟨49, 51, 0, 3710⟩,
  ⟨64, 65, 0, 3710⟩,
  ⟨65, 67, 0, 3710⟩,
  ⟨67, 69, 0, 3710⟩,
  ⟨69, 71, 0, 3710⟩,
  ⟨71, 72, 0, 3710⟩,
  ⟨72, 74, 0, 3710⟩,
  ⟨74, 76, 0, 3710⟩,
  ⟨76, 78, 0, 3710⟩,
  ⟨78, 80, 0, 3710⟩,
  ⟨80, 82, 0, 3710⟩,
  ⟨82, 84, 0, 3710⟩,
  ⟨84, 86, 0, 3710⟩,
  ⟨86, 87, 0, 3710⟩,
  ⟨87, 89, 0, 3710⟩,
  ⟨89, 91, 0, 3710⟩,
  ⟨91, 93, 0, 3710⟩,
  ⟨93, 94, 0, 3710⟩,
  ⟨94, 96, 0, 3710⟩,
  ⟨96, 98, 0, 3710⟩,
  ⟨98, 100, 0, 3710⟩,
  ⟨100, 103, 0, 3710⟩,
  ⟨103, 107, 0, 3710⟩,
  ⟨107, 111, 0, 3710⟩,
  ⟨111, 115, 0, 3710⟩,
  ⟨132, 136, 0, 3710⟩,
  ⟨51, 53, 0, 1855⟩,
  ⟨53, 55, 0, 1855⟩,
  ⟨55, 57, 0, 1855⟩,
  ⟨57, 58, 0, 1855⟩,
  ⟨58, 60, 0, 1855⟩,
  ⟨60, 62, 0, 1855⟩,
  ⟨62, 64, 0, 1855⟩,
  ⟨51, 53, 1855, 3710⟩,
  ⟨53, 55, 1855, 3710⟩,
  ⟨55, 57, 1855, 3710⟩,
  ⟨57, 58, 1855, 3710⟩,
  ⟨58, 60, 1855, 3710⟩,
  ⟨60, 62, 1855, 3710⟩,
  ⟨62, 64, 1855, 3710⟩,
  ⟨0, 3, 3710, 7421⟩,
  ⟨3, 5, 3710, 7421⟩,
  ⟨5, 7, 3710, 7421⟩,
  ⟨7, 10, 3710, 7421⟩,
  ⟨10, 14, 3710, 7421⟩,
  ⟨14, 17, 3710, 7421⟩,
  ⟨17, 19, 3710, 7421⟩,
  ⟨19, 21, 3710, 7421⟩,
  ⟨21, 24, 3710, 7421⟩,
  ⟨24, 26, 3710, 7421⟩,
  ⟨26, 28, 3710, 7421⟩,
  ⟨28, 31, 3710, 7421⟩,
  ⟨31, 33, 3710, 7421⟩,
  ⟨33, 35, 3710, 7421⟩,
  ⟨35, 38, 3710, 7421⟩,
  ⟨38, 40, 3710, 7421⟩,
  ⟨40, 42, 3710, 7421⟩,
  ⟨42, 45, 3710, 7421⟩,
  ⟨45, 47, 3710, 7421⟩,
  ⟨47, 49, 3710, 7421⟩,
  ⟨49, 51, 3710, 7421⟩,
  ⟨51, 53, 3710, 7421⟩,
  ⟨53, 55, 3710, 7421⟩,
  ⟨55, 57, 3710, 7421⟩,
  ⟨57, 58, 3710, 7421⟩,
  ⟨64, 65, 3710, 7421⟩,
  ⟨84, 86, 3710, 7421⟩,
  ⟨86, 87, 3710, 7421⟩,
  ⟨87, 89, 3710, 7421⟩,
  ⟨89, 91, 3710, 7421⟩,
  ⟨91, 93, 3710, 7421⟩,
  ⟨93, 96, 3710, 7421⟩,
  ⟨96, 98, 3710, 7421⟩,
  ⟨98, 100, 3710, 7421⟩,
  ⟨100, 103, 3710, 7421⟩,
  ⟨103, 107, 3710, 7421⟩,
  ⟨107, 111, 3710, 7421⟩,
  ⟨111, 115, 3710, 7421⟩,
  ⟨132, 136, 3710, 7421⟩,
  ⟨58, 60, 3710, 5565⟩,
  ⟨60, 62, 3710, 5565⟩,
  ⟨62, 64, 3710, 5565⟩,
  ⟨65, 67, 3710, 5565⟩,
  ⟨67, 69, 3710, 5565⟩,
  ⟨69, 71, 3710, 5565⟩,
  ⟨71, 72, 3710, 5565⟩,
  ⟨72, 74, 3710, 5565⟩,
  ⟨74, 76, 3710, 5565⟩,
  ⟨76, 78, 3710, 5565⟩,
  ⟨78, 80, 3710, 5565⟩,
  ⟨80, 82, 3710, 5565⟩,
  ⟨82, 84, 3710, 5565⟩,
  ⟨58, 60, 5565, 7421⟩,
  ⟨60, 62, 5565, 7421⟩,
  ⟨62, 64, 5565, 7421⟩,
  ⟨65, 67, 5565, 7421⟩,
  ⟨67, 69, 5565, 7421⟩,
  ⟨69, 71, 5565, 7421⟩,
  ⟨71, 72, 5565, 7421⟩,
  ⟨72, 74, 5565, 7421⟩,
  ⟨74, 76, 5565, 7421⟩,
  ⟨76, 78, 5565, 7421⟩,
  ⟨78, 80, 5565, 7421⟩,
  ⟨80, 82, 5565, 7421⟩,
  ⟨82, 84, 5565, 7421⟩,
  ⟨115, 118, 7421, 14843⟩,
  ⟨118, 122, 7421, 14843⟩,
  ⟨122, 125, 7421, 14843⟩,
  ⟨125, 129, 7421, 14843⟩,
  ⟨129, 132, 7421, 14843⟩,
  ⟨132, 136, 7421, 14843⟩,
  ⟨136, 140, 7421, 14843⟩,
  ⟨140, 144, 7421, 14843⟩,
  ⟨144, 147, 7421, 14843⟩,
  ⟨147, 151, 7421, 14843⟩,
  ⟨151, 154, 7421, 14843⟩,
  ⟨154, 158, 7421, 14843⟩,
  ⟨158, 161, 7421, 14843⟩,
  ⟨161, 165, 7421, 14843⟩,
  ⟨165, 169, 7421, 14843⟩,
  ⟨169, 173, 7421, 14843⟩,
  ⟨173, 176, 7421, 14843⟩,
  ⟨176, 180, 7421, 14843⟩,
  ⟨180, 187, 7421, 14843⟩,
  ⟨187, 194, 7421, 14843⟩,
  ⟨194, 202, 7421, 14843⟩,
  ⟨202, 209, 7421, 14843⟩,
  ⟨209, 216, 7421, 14843⟩,
  ⟨216, 223, 7421, 14843⟩,
  ⟨223, 231, 7421, 14843⟩,
  ⟨231, 238, 7421, 14843⟩,
  ⟨238, 245, 7421, 14843⟩,
  ⟨0, 3, 7421, 11132⟩,
  ⟨3, 5, 7421, 11132⟩,
  ⟨5, 7, 7421, 11132⟩,
  ⟨7, 10, 7421, 11132⟩,
  ⟨10, 12, 7421, 11132⟩,
  ⟨12, 14, 7421, 11132⟩,
  ⟨14, 17, 7421, 11132⟩,
  ⟨17, 19, 7421, 11132⟩,
  ⟨19, 21, 7421, 11132⟩,
  ⟨21, 24, 7421, 11132⟩,
  ⟨24, 26, 7421, 11132⟩,
  ⟨26, 28, 7421, 11132⟩,
  ⟨28, 31, 7421, 11132⟩,
  ⟨31, 33, 7421, 11132⟩,
  ⟨33, 35, 7421, 11132⟩,
  ⟨35, 38, 7421, 11132⟩,
  ⟨38, 40, 7421, 11132⟩,
  ⟨40, 42, 7421, 11132⟩,
  ⟨42, 43, 7421, 11132⟩,
  ⟨43, 45, 7421, 11132⟩,
  ⟨45, 47, 7421, 11132⟩,
  ⟨47, 49, 7421, 11132⟩,
  ⟨49, 51, 7421, 11132⟩,
  ⟨57, 58, 7421, 11132⟩,
  ⟨93, 94, 7421, 11132⟩,
  ⟨100, 101, 7421, 11132⟩,
  ⟨101, 103, 7421, 11132⟩,
  ⟨103, 105, 7421, 11132⟩,
  ⟨105, 107, 7421, 11132⟩,
  ⟨107, 111, 7421, 11132⟩,
  ⟨111, 115, 7421, 11132⟩,
  ⟨51, 53, 7421, 9276⟩,
  ⟨53, 55, 7421, 9276⟩,
  ⟨55, 57, 7421, 9276⟩,
  ⟨58, 60, 7421, 9276⟩,
  ⟨60, 62, 7421, 9276⟩,
  ⟨62, 64, 7421, 9276⟩,
  ⟨64, 65, 7421, 9276⟩,
  ⟨65, 67, 7421, 9276⟩,
  ⟨67, 69, 7421, 9276⟩,
  ⟨69, 71, 7421, 9276⟩,
  ⟨71, 72, 7421, 9276⟩,
  ⟨72, 74, 7421, 9276⟩,
  ⟨74, 76, 7421, 9276⟩,
  ⟨76, 78, 7421, 9276⟩,
  ⟨78, 80, 7421, 9276⟩,
  ⟨80, 82, 7421, 9276⟩,
  ⟨82, 84, 7421, 9276⟩,
  ⟨84, 86, 7421, 9276⟩,
  ⟨86, 87, 7421, 9276⟩,
  ⟨87, 89, 7421, 9276⟩,
  ⟨89, 91, 7421, 9276⟩,
  ⟨91, 93, 7421, 9276⟩,
  ⟨94, 96, 7421, 9276⟩,
  ⟨96, 98, 7421, 9276⟩,
  ⟨98, 100, 7421, 9276⟩,
  ⟨51, 53, 9276, 11132⟩,
  ⟨53, 55, 9276, 11132⟩,
  ⟨55, 57, 9276, 11132⟩,
  ⟨58, 60, 9276, 11132⟩,
  ⟨60, 62, 9276, 11132⟩,
  ⟨62, 64, 9276, 11132⟩,
  ⟨64, 65, 9276, 11132⟩,
  ⟨65, 67, 9276, 11132⟩,
  ⟨67, 69, 9276, 11132⟩,
  ⟨69, 71, 9276, 11132⟩,
  ⟨71, 72, 9276, 11132⟩,
  ⟨72, 74, 9276, 11132⟩,
  ⟨74, 76, 9276, 11132⟩,
  ⟨76, 78, 9276, 11132⟩,
  ⟨78, 80, 9276, 11132⟩,
  ⟨80, 82, 9276, 11132⟩,
  ⟨82, 84, 9276, 11132⟩,
  ⟨84, 86, 9276, 11132⟩,
  ⟨86, 87, 9276, 11132⟩,
  ⟨87, 89, 9276, 11132⟩,
  ⟨89, 91, 9276, 11132⟩,
  ⟨91, 93, 9276, 11132⟩,
  ⟨94, 96, 9276, 11132⟩,
  ⟨96, 98, 9276, 11132⟩,
  ⟨98, 100, 9276, 11132⟩,
  ⟨0, 3, 11132, 14843⟩,
  ⟨3, 7, 11132, 14843⟩,
  ⟨7, 10, 11132, 14843⟩,
  ⟨10, 14, 11132, 14843⟩,
  ⟨14, 17, 11132, 14843⟩,
  ⟨17, 21, 11132, 14843⟩,
  ⟨21, 24, 11132, 14843⟩,
  ⟨24, 26, 11132, 14843⟩,
  ⟨26, 28, 11132, 14843⟩,
  ⟨28, 31, 11132, 14843⟩,
  ⟨31, 33, 11132, 14843⟩,
  ⟨33, 35, 11132, 14843⟩,
  ⟨35, 38, 11132, 14843⟩,
  ⟨38, 40, 11132, 14843⟩,
  ⟨40, 42, 11132, 14843⟩,
  ⟨42, 45, 11132, 14843⟩,
  ⟨45, 47, 11132, 14843⟩,
  ⟨47, 49, 11132, 14843⟩,
  ⟨49, 51, 11132, 14843⟩,
  ⟨51, 53, 11132, 14843⟩,
  ⟨53, 55, 11132, 14843⟩,
  ⟨55, 57, 11132, 14843⟩,
  ⟨57, 60, 11132, 14843⟩,
  ⟨60, 62, 11132, 14843⟩,
  ⟨62, 64, 11132, 14843⟩,
  ⟨64, 65, 11132, 14843⟩,
  ⟨65, 67, 11132, 14843⟩,
  ⟨71, 72, 11132, 14843⟩,
  ⟨72, 74, 11132, 14843⟩,
  ⟨74, 76, 11132, 14843⟩,
  ⟨93, 94, 11132, 14843⟩,
  ⟨98, 100, 11132, 14843⟩,
  ⟨100, 101, 11132, 14843⟩,
  ⟨101, 103, 11132, 14843⟩,
  ⟨103, 105, 11132, 14843⟩,
  ⟨105, 107, 11132, 14843⟩,
  ⟨107, 111, 11132, 14843⟩,
  ⟨111, 115, 11132, 14843⟩,
  ⟨67, 69, 11132, 12987⟩,
  ⟨69, 71, 11132, 12987⟩,
  ⟨76, 78, 11132, 12987⟩,
  ⟨78, 80, 11132, 12987⟩,
  ⟨80, 82, 11132, 12987⟩,
  ⟨82, 84, 11132, 12987⟩,
  ⟨84, 86, 11132, 12987⟩,
  ⟨86, 87, 11132, 12987⟩,
  ⟨87, 89, 11132, 12987⟩,
  ⟨89, 91, 11132, 12987⟩,
  ⟨91, 93, 11132, 12987⟩,
  ⟨94, 96, 11132, 12987⟩,
  ⟨96, 98, 11132, 12987⟩,
  ⟨67, 69, 12987, 14843⟩,
  ⟨69, 71, 12987, 14843⟩,
  ⟨76, 78, 12987, 14843⟩,
  ⟨78, 80, 12987, 14843⟩,
  ⟨80, 82, 12987, 14843⟩,
  ⟨82, 84, 12987, 14843⟩,
  ⟨84, 86, 12987, 14843⟩,
  ⟨86, 87, 12987, 14843⟩,
  ⟨87, 89, 12987, 14843⟩,
  ⟨89, 91, 12987, 14843⟩,
  ⟨91, 93, 12987, 14843⟩,
  ⟨94, 96, 12987, 14843⟩,
  ⟨96, 98, 12987, 14843⟩
]

private theorem strip0 : Covers rects 0 3 14843 :=
  covers_strip rects 0 3 14843 (by decide) (by decide)

private theorem strip1 : Covers rects 3 5 14843 :=
  covers_strip rects 3 5 14843 (by decide) (by decide)

private theorem strip2 : Covers rects 5 7 14843 :=
  covers_strip rects 5 7 14843 (by decide) (by decide)

private theorem strip3 : Covers rects 7 10 14843 :=
  covers_strip rects 7 10 14843 (by decide) (by decide)

private theorem strip4 : Covers rects 10 12 14843 :=
  covers_strip rects 10 12 14843 (by decide) (by decide)

private theorem strip5 : Covers rects 12 14 14843 :=
  covers_strip rects 12 14 14843 (by decide) (by decide)

private theorem strip6 : Covers rects 14 17 14843 :=
  covers_strip rects 14 17 14843 (by decide) (by decide)

private theorem strip7 : Covers rects 17 19 14843 :=
  covers_strip rects 17 19 14843 (by decide) (by decide)

private theorem strip8 : Covers rects 19 21 14843 :=
  covers_strip rects 19 21 14843 (by decide) (by decide)

private theorem strip9 : Covers rects 21 24 14843 :=
  covers_strip rects 21 24 14843 (by decide) (by decide)

private theorem strip10 : Covers rects 24 26 14843 :=
  covers_strip rects 24 26 14843 (by decide) (by decide)

private theorem strip11 : Covers rects 26 28 14843 :=
  covers_strip rects 26 28 14843 (by decide) (by decide)

private theorem strip12 : Covers rects 28 31 14843 :=
  covers_strip rects 28 31 14843 (by decide) (by decide)

private theorem strip13 : Covers rects 31 33 14843 :=
  covers_strip rects 31 33 14843 (by decide) (by decide)

private theorem strip14 : Covers rects 33 35 14843 :=
  covers_strip rects 33 35 14843 (by decide) (by decide)

private theorem strip15 : Covers rects 35 38 14843 :=
  covers_strip rects 35 38 14843 (by decide) (by decide)

private theorem strip16 : Covers rects 38 40 14843 :=
  covers_strip rects 38 40 14843 (by decide) (by decide)

private theorem strip17 : Covers rects 40 42 14843 :=
  covers_strip rects 40 42 14843 (by decide) (by decide)

private theorem strip18 : Covers rects 42 43 14843 :=
  covers_strip rects 42 43 14843 (by decide) (by decide)

private theorem strip19 : Covers rects 43 45 14843 :=
  covers_strip rects 43 45 14843 (by decide) (by decide)

private theorem strip20 : Covers rects 45 47 14843 :=
  covers_strip rects 45 47 14843 (by decide) (by decide)

private theorem strip21 : Covers rects 47 49 14843 :=
  covers_strip rects 47 49 14843 (by decide) (by decide)

private theorem strip22 : Covers rects 49 51 14843 :=
  covers_strip rects 49 51 14843 (by decide) (by decide)

private theorem strip23 : Covers rects 51 53 14843 :=
  covers_strip rects 51 53 14843 (by decide) (by decide)

private theorem strip24 : Covers rects 53 55 14843 :=
  covers_strip rects 53 55 14843 (by decide) (by decide)

private theorem strip25 : Covers rects 55 57 14843 :=
  covers_strip rects 55 57 14843 (by decide) (by decide)

private theorem strip26 : Covers rects 57 58 14843 :=
  covers_strip rects 57 58 14843 (by decide) (by decide)

private theorem strip27 : Covers rects 58 60 14843 :=
  covers_strip rects 58 60 14843 (by decide) (by decide)

private theorem strip28 : Covers rects 60 62 14843 :=
  covers_strip rects 60 62 14843 (by decide) (by decide)

private theorem strip29 : Covers rects 62 64 14843 :=
  covers_strip rects 62 64 14843 (by decide) (by decide)

private theorem strip30 : Covers rects 64 65 14843 :=
  covers_strip rects 64 65 14843 (by decide) (by decide)

private theorem strip31 : Covers rects 65 67 14843 :=
  covers_strip rects 65 67 14843 (by decide) (by decide)

private theorem strip32 : Covers rects 67 69 14843 :=
  covers_strip rects 67 69 14843 (by decide) (by decide)

private theorem strip33 : Covers rects 69 71 14843 :=
  covers_strip rects 69 71 14843 (by decide) (by decide)

private theorem strip34 : Covers rects 71 72 14843 :=
  covers_strip rects 71 72 14843 (by decide) (by decide)

private theorem strip35 : Covers rects 72 74 14843 :=
  covers_strip rects 72 74 14843 (by decide) (by decide)

private theorem strip36 : Covers rects 74 76 14843 :=
  covers_strip rects 74 76 14843 (by decide) (by decide)

private theorem strip37 : Covers rects 76 78 14843 :=
  covers_strip rects 76 78 14843 (by decide) (by decide)

private theorem strip38 : Covers rects 78 80 14843 :=
  covers_strip rects 78 80 14843 (by decide) (by decide)

private theorem strip39 : Covers rects 80 82 14843 :=
  covers_strip rects 80 82 14843 (by decide) (by decide)

private theorem strip40 : Covers rects 82 84 14843 :=
  covers_strip rects 82 84 14843 (by decide) (by decide)

private theorem strip41 : Covers rects 84 86 14843 :=
  covers_strip rects 84 86 14843 (by decide) (by decide)

private theorem strip42 : Covers rects 86 87 14843 :=
  covers_strip rects 86 87 14843 (by decide) (by decide)

private theorem strip43 : Covers rects 87 89 14843 :=
  covers_strip rects 87 89 14843 (by decide) (by decide)

private theorem strip44 : Covers rects 89 91 14843 :=
  covers_strip rects 89 91 14843 (by decide) (by decide)

private theorem strip45 : Covers rects 91 93 14843 :=
  covers_strip rects 91 93 14843 (by decide) (by decide)

private theorem strip46 : Covers rects 93 94 14843 :=
  covers_strip rects 93 94 14843 (by decide) (by decide)

private theorem strip47 : Covers rects 94 96 14843 :=
  covers_strip rects 94 96 14843 (by decide) (by decide)

private theorem strip48 : Covers rects 96 98 14843 :=
  covers_strip rects 96 98 14843 (by decide) (by decide)

private theorem strip49 : Covers rects 98 100 14843 :=
  covers_strip rects 98 100 14843 (by decide) (by decide)

private theorem strip50 : Covers rects 100 101 14843 :=
  covers_strip rects 100 101 14843 (by decide) (by decide)

private theorem strip51 : Covers rects 101 103 14843 :=
  covers_strip rects 101 103 14843 (by decide) (by decide)

private theorem strip52 : Covers rects 103 105 14843 :=
  covers_strip rects 103 105 14843 (by decide) (by decide)

private theorem strip53 : Covers rects 105 107 14843 :=
  covers_strip rects 105 107 14843 (by decide) (by decide)

private theorem strip54 : Covers rects 107 111 14843 :=
  covers_strip rects 107 111 14843 (by decide) (by decide)

private theorem strip55 : Covers rects 111 115 14843 :=
  covers_strip rects 111 115 14843 (by decide) (by decide)

private theorem strip56 : Covers rects 115 118 14843 :=
  covers_strip rects 115 118 14843 (by decide) (by decide)

private theorem strip57 : Covers rects 118 122 14843 :=
  covers_strip rects 118 122 14843 (by decide) (by decide)

private theorem strip58 : Covers rects 122 125 14843 :=
  covers_strip rects 122 125 14843 (by decide) (by decide)

private theorem strip59 : Covers rects 125 129 14843 :=
  covers_strip rects 125 129 14843 (by decide) (by decide)

private theorem strip60 : Covers rects 129 132 14843 :=
  covers_strip rects 129 132 14843 (by decide) (by decide)

private theorem strip61 : Covers rects 132 136 14843 :=
  covers_strip rects 132 136 14843 (by decide) (by decide)

private theorem strip62 : Covers rects 136 140 14843 :=
  covers_strip rects 136 140 14843 (by decide) (by decide)

private theorem strip63 : Covers rects 140 144 14843 :=
  covers_strip rects 140 144 14843 (by decide) (by decide)

private theorem strip64 : Covers rects 144 147 14843 :=
  covers_strip rects 144 147 14843 (by decide) (by decide)

private theorem strip65 : Covers rects 147 151 14843 :=
  covers_strip rects 147 151 14843 (by decide) (by decide)

private theorem strip66 : Covers rects 151 154 14843 :=
  covers_strip rects 151 154 14843 (by decide) (by decide)

private theorem strip67 : Covers rects 154 158 14843 :=
  covers_strip rects 154 158 14843 (by decide) (by decide)

private theorem strip68 : Covers rects 158 161 14843 :=
  covers_strip rects 158 161 14843 (by decide) (by decide)

private theorem strip69 : Covers rects 161 165 14843 :=
  covers_strip rects 161 165 14843 (by decide) (by decide)

private theorem strip70 : Covers rects 165 169 14843 :=
  covers_strip rects 165 169 14843 (by decide) (by decide)

private theorem strip71 : Covers rects 169 173 14843 :=
  covers_strip rects 169 173 14843 (by decide) (by decide)

private theorem strip72 : Covers rects 173 176 14843 :=
  covers_strip rects 173 176 14843 (by decide) (by decide)

private theorem strip73 : Covers rects 176 180 14843 :=
  covers_strip rects 176 180 14843 (by decide) (by decide)

private theorem strip74 : Covers rects 180 187 14843 :=
  covers_strip rects 180 187 14843 (by decide) (by decide)

private theorem strip75 : Covers rects 187 194 14843 :=
  covers_strip rects 187 194 14843 (by decide) (by decide)

private theorem strip76 : Covers rects 194 202 14843 :=
  covers_strip rects 194 202 14843 (by decide) (by decide)

private theorem strip77 : Covers rects 202 209 14843 :=
  covers_strip rects 202 209 14843 (by decide) (by decide)

private theorem strip78 : Covers rects 209 216 14843 :=
  covers_strip rects 209 216 14843 (by decide) (by decide)

private theorem strip79 : Covers rects 216 223 14843 :=
  covers_strip rects 216 223 14843 (by decide) (by decide)

private theorem strip80 : Covers rects 223 231 14843 :=
  covers_strip rects 223 231 14843 (by decide) (by decide)

private theorem strip81 : Covers rects 231 238 14843 :=
  covers_strip rects 231 238 14843 (by decide) (by decide)

private theorem strip82 : Covers rects 238 245 14843 :=
  covers_strip rects 238 245 14843 (by decide) (by decide)

private theorem strip83 : Covers rects 245 252 14843 :=
  covers_strip rects 245 252 14843 (by decide) (by decide)

private theorem strip84 : Covers rects 252 260 14843 :=
  covers_strip rects 252 260 14843 (by decide) (by decide)

private theorem strip85 : Covers rects 260 267 14843 :=
  covers_strip rects 260 267 14843 (by decide) (by decide)

private theorem strip86 : Covers rects 267 274 14843 :=
  covers_strip rects 267 274 14843 (by decide) (by decide)

private theorem strip87 : Covers rects 274 281 14843 :=
  covers_strip rects 274 281 14843 (by decide) (by decide)

private theorem strip88 : Covers rects 281 289 14843 :=
  covers_strip rects 281 289 14843 (by decide) (by decide)

private theorem strip89 : Covers rects 289 296 14843 :=
  covers_strip rects 289 296 14843 (by decide) (by decide)

private theorem strip90 : Covers rects 296 303 14843 :=
  covers_strip rects 296 303 14843 (by decide) (by decide)

private theorem strip91 : Covers rects 303 310 14843 :=
  covers_strip rects 303 310 14843 (by decide) (by decide)

private theorem strip92 : Covers rects 310 318 14843 :=
  covers_strip rects 310 318 14843 (by decide) (by decide)

private theorem strip93 : Covers rects 318 332 14843 :=
  covers_strip rects 318 332 14843 (by decide) (by decide)

private theorem strip94 : Covers rects 332 347 14843 :=
  covers_strip rects 332 347 14843 (by decide) (by decide)

private theorem strip95 : Covers rects 347 376 14843 :=
  covers_strip rects 347 376 14843 (by decide) (by decide)

private theorem strip96 : Covers rects 376 405 14843 :=
  covers_strip rects 376 405 14843 (by decide) (by decide)

private theorem strip97 : Covers rects 405 434 14843 :=
  covers_strip rects 405 434 14843 (by decide) (by decide)

private theorem strip98 : Covers rects 434 463 14843 :=
  covers_strip rects 434 463 14843 (by decide) (by decide)

private theorem strip99 : Covers rects 463 521 14843 :=
  covers_strip rects 463 521 14843 (by decide) (by decide)

private theorem strip100 : Covers rects 521 579 14843 :=
  covers_strip rects 521 579 14843 (by decide) (by decide)

private theorem strip101 : Covers rects 579 637 14843 :=
  covers_strip rects 579 637 14843 (by decide) (by decide)

private theorem strip102 : Covers rects 637 695 14843 :=
  covers_strip rects 637 695 14843 (by decide) (by decide)

private theorem strip103 : Covers rects 695 753 14843 :=
  covers_strip rects 695 753 14843 (by decide) (by decide)

private theorem strip104 : Covers rects 753 811 14843 :=
  covers_strip rects 753 811 14843 (by decide) (by decide)

private theorem strip105 : Covers rects 811 869 14843 :=
  covers_strip rects 811 869 14843 (by decide) (by decide)

private theorem strip106 : Covers rects 869 898 14843 :=
  covers_strip rects 869 898 14843 (by decide) (by decide)

private theorem strip107 : Covers rects 898 912 14843 :=
  covers_strip rects 898 912 14843 (by decide) (by decide)

private theorem strip108 : Covers rects 912 919 14843 :=
  covers_strip rects 912 919 14843 (by decide) (by decide)

private theorem strip109 : Covers rects 919 927 14843 :=
  covers_strip rects 919 927 14843 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 14843 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 (covers_join strip1 strip2)) (covers_join strip3 (covers_join strip4 strip5))) (covers_join (covers_join strip6 (covers_join strip7 strip8)) (covers_join (covers_join strip9 strip10) (covers_join strip11 strip12)))) (covers_join (covers_join (covers_join strip13 (covers_join strip14 strip15)) (covers_join (covers_join strip16 strip17) (covers_join strip18 strip19))) (covers_join (covers_join strip20 (covers_join strip21 strip22)) (covers_join (covers_join strip23 strip24) (covers_join strip25 strip26))))) (covers_join (covers_join (covers_join (covers_join strip27 (covers_join strip28 strip29)) (covers_join (covers_join strip30 strip31) (covers_join strip32 strip33))) (covers_join (covers_join strip34 (covers_join strip35 strip36)) (covers_join (covers_join strip37 strip38) (covers_join strip39 strip40)))) (covers_join (covers_join (covers_join strip41 (covers_join strip42 strip43)) (covers_join (covers_join strip44 strip45) (covers_join strip46 strip47))) (covers_join (covers_join strip48 (covers_join strip49 strip50)) (covers_join (covers_join strip51 strip52) (covers_join strip53 strip54)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip55 (covers_join strip56 strip57)) (covers_join strip58 (covers_join strip59 strip60))) (covers_join (covers_join strip61 (covers_join strip62 strip63)) (covers_join (covers_join strip64 strip65) (covers_join strip66 strip67)))) (covers_join (covers_join (covers_join strip68 (covers_join strip69 strip70)) (covers_join (covers_join strip71 strip72) (covers_join strip73 strip74))) (covers_join (covers_join strip75 (covers_join strip76 strip77)) (covers_join (covers_join strip78 strip79) (covers_join strip80 strip81))))) (covers_join (covers_join (covers_join (covers_join strip82 (covers_join strip83 strip84)) (covers_join (covers_join strip85 strip86) (covers_join strip87 strip88))) (covers_join (covers_join strip89 (covers_join strip90 strip91)) (covers_join (covers_join strip92 strip93) (covers_join strip94 strip95)))) (covers_join (covers_join (covers_join strip96 (covers_join strip97 strip98)) (covers_join (covers_join strip99 strip100) (covers_join strip101 strip102))) (covers_join (covers_join strip103 (covers_join strip104 strip105)) (covers_join (covers_join strip106 strip107) (covers_join strip108 strip109)))))))
end Landau.Archive0526.Slab15
