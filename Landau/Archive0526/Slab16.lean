import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab16
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨187, 194, 0, 12284⟩,
  ⟨194, 202, 0, 12284⟩,
  ⟨202, 209, 0, 12284⟩,
  ⟨209, 216, 0, 12284⟩,
  ⟨223, 231, 0, 12284⟩,
  ⟨231, 238, 0, 12284⟩,
  ⟨238, 245, 0, 12284⟩,
  ⟨245, 252, 0, 12284⟩,
  ⟨252, 260, 0, 12284⟩,
  ⟨260, 267, 0, 12284⟩,
  ⟨267, 274, 0, 12284⟩,
  ⟨274, 281, 0, 12284⟩,
  ⟨281, 289, 0, 12284⟩,
  ⟨289, 296, 0, 12284⟩,
  ⟨296, 303, 0, 12284⟩,
  ⟨303, 310, 0, 12284⟩,
  ⟨310, 318, 0, 12284⟩,
  ⟨318, 332, 0, 12284⟩,
  ⟨332, 347, 0, 12284⟩,
  ⟨347, 376, 0, 12284⟩,
  ⟨376, 405, 0, 12284⟩,
  ⟨405, 434, 0, 12284⟩,
  ⟨434, 463, 0, 12284⟩,
  ⟨463, 521, 0, 12284⟩,
  ⟨521, 579, 0, 12284⟩,
  ⟨579, 637, 0, 12284⟩,
  ⟨637, 695, 0, 12284⟩,
  ⟨695, 753, 0, 12284⟩,
  ⟨753, 811, 0, 12284⟩,
  ⟨811, 869, 0, 12284⟩,
  ⟨869, 898, 0, 12284⟩,
  ⟨898, 912, 0, 12284⟩,
  ⟨912, 919, 0, 12284⟩,
  ⟨919, 927, 0, 12284⟩,
  ⟨122, 125, 0, 6142⟩,
  ⟨125, 129, 0, 6142⟩,
  ⟨129, 132, 0, 6142⟩,
  ⟨132, 136, 0, 6142⟩,
  ⟨136, 140, 0, 6142⟩,
  ⟨140, 144, 0, 6142⟩,
  ⟨144, 151, 0, 6142⟩,
  ⟨151, 158, 0, 6142⟩,
  ⟨158, 165, 0, 6142⟩,
  ⟨165, 173, 0, 6142⟩,
  ⟨173, 180, 0, 6142⟩,
  ⟨180, 187, 0, 6142⟩,
  ⟨216, 223, 0, 6142⟩,
  ⟨0, 3, 0, 3071⟩,
  ⟨3, 7, 0, 3071⟩,
  ⟨7, 10, 0, 3071⟩,
  ⟨10, 14, 0, 3071⟩,
  ⟨14, 17, 0, 3071⟩,
  ⟨17, 19, 0, 3071⟩,
  ⟨19, 21, 0, 3071⟩,
  ⟨21, 24, 0, 3071⟩,
  ⟨24, 28, 0, 3071⟩,
  ⟨28, 31, 0, 3071⟩,
  ⟨31, 33, 0, 3071⟩,
  ⟨33, 35, 0, 3071⟩,
  ⟨35, 38, 0, 3071⟩,
  ⟨38, 42, 0, 3071⟩,
  ⟨42, 45, 0, 3071⟩,
  ⟨45, 47, 0, 3071⟩,
  ⟨47, 49, 0, 3071⟩,
  ⟨49, 51, 0, 3071⟩,
  ⟨51, 53, 0, 3071⟩,
  ⟨53, 55, 0, 3071⟩,
  ⟨55, 57, 0, 3071⟩,
  ⟨57, 58, 0, 3071⟩,
  ⟨58, 60, 0, 3071⟩,
  ⟨60, 62, 0, 3071⟩,
  ⟨62, 64, 0, 3071⟩,
  ⟨64, 65, 0, 3071⟩,
  ⟨65, 67, 0, 3071⟩,
  ⟨67, 69, 0, 3071⟩,
  ⟨71, 72, 0, 3071⟩,
  ⟨76, 78, 0, 3071⟩,
  ⟨78, 80, 0, 3071⟩,
  ⟨80, 82, 0, 3071⟩,
  ⟨82, 84, 0, 3071⟩,
  ⟨84, 86, 0, 3071⟩,
  ⟨86, 89, 0, 3071⟩,
  ⟨89, 93, 0, 3071⟩,
  ⟨93, 96, 0, 3071⟩,
  ⟨96, 100, 0, 3071⟩,
  ⟨100, 103, 0, 3071⟩,
  ⟨103, 107, 0, 3071⟩,
  ⟨107, 111, 0, 3071⟩,
  ⟨111, 115, 0, 3071⟩,
  ⟨115, 118, 0, 3071⟩,
  ⟨118, 122, 0, 3071⟩,
  ⟨69, 71, 0, 1535⟩,
  ⟨72, 74, 0, 1535⟩,
  ⟨74, 76, 0, 1535⟩,
  ⟨69, 71, 1535, 3071⟩,
  ⟨72, 74, 1535, 3071⟩,
  ⟨74, 76, 1535, 3071⟩,
  ⟨0, 3, 3071, 6142⟩,
  ⟨3, 7, 3071, 6142⟩,
  ⟨7, 10, 3071, 6142⟩,
  ⟨10, 14, 3071, 6142⟩,
  ⟨14, 17, 3071, 6142⟩,
  ⟨17, 21, 3071, 6142⟩,
  ⟨21, 24, 3071, 6142⟩,
  ⟨24, 28, 3071, 6142⟩,
  ⟨28, 31, 3071, 6142⟩,
  ⟨31, 35, 3071, 6142⟩,
  ⟨35, 38, 3071, 6142⟩,
  ⟨38, 42, 3071, 6142⟩,
  ⟨42, 45, 3071, 6142⟩,
  ⟨45, 47, 3071, 6142⟩,
  ⟨47, 49, 3071, 6142⟩,
  ⟨49, 51, 3071, 6142⟩,
  ⟨51, 53, 3071, 6142⟩,
  ⟨53, 55, 3071, 6142⟩,
  ⟨55, 57, 3071, 6142⟩,
  ⟨57, 58, 3071, 6142⟩,
  ⟨58, 60, 3071, 6142⟩,
  ⟨60, 62, 3071, 6142⟩,
  ⟨64, 65, 3071, 6142⟩,
  ⟨71, 72, 3071, 6142⟩,
  ⟨74, 76, 3071, 6142⟩,
  ⟨76, 78, 3071, 6142⟩,
  ⟨78, 80, 3071, 6142⟩,
  ⟨80, 82, 3071, 6142⟩,
  ⟨82, 84, 3071, 6142⟩,
  ⟨84, 86, 3071, 6142⟩,
  ⟨86, 89, 3071, 6142⟩,
  ⟨89, 91, 3071, 6142⟩,
  ⟨91, 93, 3071, 6142⟩,
  ⟨93, 96, 3071, 6142⟩,
  ⟨96, 98, 3071, 6142⟩,
  ⟨98, 100, 3071, 6142⟩,
  ⟨100, 103, 3071, 6142⟩,
  ⟨103, 105, 3071, 6142⟩,
  ⟨105, 107, 3071, 6142⟩,
  ⟨107, 111, 3071, 6142⟩,
  ⟨111, 115, 3071, 6142⟩,
  ⟨115, 118, 3071, 6142⟩,
  ⟨118, 122, 3071, 6142⟩,
  ⟨62, 64, 3071, 4606⟩,
  ⟨65, 67, 3071, 4606⟩,
  ⟨67, 69, 3071, 4606⟩,
  ⟨69, 71, 3071, 4606⟩,
  ⟨72, 74, 3071, 4606⟩,
  ⟨62, 64, 4606, 6142⟩,
  ⟨65, 67, 4606, 6142⟩,
  ⟨67, 69, 4606, 6142⟩,
  ⟨69, 71, 4606, 6142⟩,
  ⟨72, 74, 4606, 6142⟩,
  ⟨103, 107, 6142, 12284⟩,
  ⟨107, 111, 6142, 12284⟩,
  ⟨111, 115, 6142, 12284⟩,
  ⟨115, 118, 6142, 12284⟩,
  ⟨122, 125, 6142, 12284⟩,
  ⟨125, 129, 6142, 12284⟩,
  ⟨129, 132, 6142, 12284⟩,
  ⟨132, 136, 6142, 12284⟩,
  ⟨136, 140, 6142, 12284⟩,
  ⟨140, 144, 6142, 12284⟩,
  ⟨144, 151, 6142, 12284⟩,
  ⟨151, 154, 6142, 12284⟩,
  ⟨154, 158, 6142, 12284⟩,
  ⟨158, 161, 6142, 12284⟩,
  ⟨161, 165, 6142, 12284⟩,
  ⟨165, 169, 6142, 12284⟩,
  ⟨169, 173, 6142, 12284⟩,
  ⟨173, 176, 6142, 12284⟩,
  ⟨176, 180, 6142, 12284⟩,
  ⟨180, 187, 6142, 12284⟩,
  ⟨216, 223, 6142, 12284⟩,
  ⟨0, 3, 6142, 9213⟩,
  ⟨3, 7, 6142, 9213⟩,
  ⟨7, 10, 6142, 9213⟩,
  ⟨10, 14, 6142, 9213⟩,
  ⟨14, 17, 6142, 9213⟩,
  ⟨17, 19, 6142, 9213⟩,
  ⟨19, 21, 6142, 9213⟩,
  ⟨21, 24, 6142, 9213⟩,
  ⟨24, 26, 6142, 9213⟩,
  ⟨26, 28, 6142, 9213⟩,
  ⟨28, 31, 6142, 9213⟩,
  ⟨31, 35, 6142, 9213⟩,
  ⟨35, 38, 6142, 9213⟩,
  ⟨38, 40, 6142, 9213⟩,
  ⟨40, 42, 6142, 9213⟩,
  ⟨42, 45, 6142, 9213⟩,
  ⟨45, 47, 6142, 9213⟩,
  ⟨47, 49, 6142, 9213⟩,
  ⟨49, 51, 6142, 9213⟩,
  ⟨51, 53, 6142, 9213⟩,
  ⟨53, 55, 6142, 9213⟩,
  ⟨55, 57, 6142, 9213⟩,
  ⟨57, 60, 6142, 9213⟩,
  ⟨60, 62, 6142, 9213⟩,
  ⟨62, 64, 6142, 9213⟩,
  ⟨64, 67, 6142, 9213⟩,
  ⟨67, 69, 6142, 9213⟩,
  ⟨69, 71, 6142, 9213⟩,
  ⟨71, 72, 6142, 9213⟩,
  ⟨72, 74, 6142, 9213⟩,
  ⟨74, 76, 6142, 9213⟩,
  ⟨76, 78, 6142, 9213⟩,
  ⟨78, 80, 6142, 9213⟩,
  ⟨86, 87, 6142, 9213⟩,
  ⟨87, 89, 6142, 9213⟩,
  ⟨89, 91, 6142, 9213⟩,
  ⟨91, 93, 6142, 9213⟩,
  ⟨93, 96, 6142, 9213⟩,
  ⟨96, 98, 6142, 9213⟩,
  ⟨98, 100, 6142, 9213⟩,
  ⟨100, 103, 6142, 9213⟩,
  ⟨118, 122, 6142, 9213⟩,
  ⟨80, 82, 6142, 7677⟩,
  ⟨82, 84, 6142, 7677⟩,
  ⟨84, 86, 6142, 7677⟩,
  ⟨80, 82, 7677, 9213⟩,
  ⟨82, 84, 7677, 9213⟩,
  ⟨84, 86, 7677, 9213⟩,
  ⟨0, 3, 9213, 12284⟩,
  ⟨3, 7, 9213, 12284⟩,
  ⟨7, 10, 9213, 12284⟩,
  ⟨10, 14, 9213, 12284⟩,
  ⟨14, 17, 9213, 12284⟩,
  ⟨17, 21, 9213, 12284⟩,
  ⟨21, 24, 9213, 12284⟩,
  ⟨24, 28, 9213, 12284⟩,
  ⟨28, 31, 9213, 12284⟩,
  ⟨31, 33, 9213, 12284⟩,
  ⟨33, 35, 9213, 12284⟩,
  ⟨35, 38, 9213, 12284⟩,
  ⟨38, 42, 9213, 12284⟩,
  ⟨42, 45, 9213, 12284⟩,
  ⟨45, 49, 9213, 12284⟩,
  ⟨49, 53, 9213, 12284⟩,
  ⟨53, 55, 9213, 12284⟩,
  ⟨55, 57, 9213, 12284⟩,
  ⟨57, 60, 9213, 12284⟩,
  ⟨60, 62, 9213, 12284⟩,
  ⟨62, 64, 9213, 12284⟩,
  ⟨64, 67, 9213, 12284⟩,
  ⟨67, 69, 9213, 12284⟩,
  ⟨69, 71, 9213, 12284⟩,
  ⟨71, 72, 9213, 12284⟩,
  ⟨72, 74, 9213, 12284⟩,
  ⟨74, 76, 9213, 12284⟩,
  ⟨76, 78, 9213, 12284⟩,
  ⟨78, 80, 9213, 12284⟩,
  ⟨86, 87, 9213, 12284⟩,
  ⟨87, 89, 9213, 12284⟩,
  ⟨89, 91, 9213, 12284⟩,
  ⟨91, 93, 9213, 12284⟩,
  ⟨93, 96, 9213, 12284⟩,
  ⟨96, 98, 9213, 12284⟩,
  ⟨98, 100, 9213, 12284⟩,
  ⟨100, 103, 9213, 12284⟩,
  ⟨118, 122, 9213, 12284⟩,
  ⟨80, 82, 9213, 10748⟩,
  ⟨82, 84, 9213, 10748⟩,
  ⟨84, 86, 9213, 10748⟩,
  ⟨80, 82, 10748, 12284⟩,
  ⟨82, 84, 10748, 12284⟩,
  ⟨84, 86, 10748, 12284⟩
]

private theorem strip0 : Covers rects 0 3 12284 :=
  covers_strip rects 0 3 12284 (by decide) (by decide)

private theorem strip1 : Covers rects 3 7 12284 :=
  covers_strip rects 3 7 12284 (by decide) (by decide)

private theorem strip2 : Covers rects 7 10 12284 :=
  covers_strip rects 7 10 12284 (by decide) (by decide)

private theorem strip3 : Covers rects 10 14 12284 :=
  covers_strip rects 10 14 12284 (by decide) (by decide)

private theorem strip4 : Covers rects 14 17 12284 :=
  covers_strip rects 14 17 12284 (by decide) (by decide)

private theorem strip5 : Covers rects 17 19 12284 :=
  covers_strip rects 17 19 12284 (by decide) (by decide)

private theorem strip6 : Covers rects 19 21 12284 :=
  covers_strip rects 19 21 12284 (by decide) (by decide)

private theorem strip7 : Covers rects 21 24 12284 :=
  covers_strip rects 21 24 12284 (by decide) (by decide)

private theorem strip8 : Covers rects 24 26 12284 :=
  covers_strip rects 24 26 12284 (by decide) (by decide)

private theorem strip9 : Covers rects 26 28 12284 :=
  covers_strip rects 26 28 12284 (by decide) (by decide)

private theorem strip10 : Covers rects 28 31 12284 :=
  covers_strip rects 28 31 12284 (by decide) (by decide)

private theorem strip11 : Covers rects 31 33 12284 :=
  covers_strip rects 31 33 12284 (by decide) (by decide)

private theorem strip12 : Covers rects 33 35 12284 :=
  covers_strip rects 33 35 12284 (by decide) (by decide)

private theorem strip13 : Covers rects 35 38 12284 :=
  covers_strip rects 35 38 12284 (by decide) (by decide)

private theorem strip14 : Covers rects 38 40 12284 :=
  covers_strip rects 38 40 12284 (by decide) (by decide)

private theorem strip15 : Covers rects 40 42 12284 :=
  covers_strip rects 40 42 12284 (by decide) (by decide)

private theorem strip16 : Covers rects 42 45 12284 :=
  covers_strip rects 42 45 12284 (by decide) (by decide)

private theorem strip17 : Covers rects 45 47 12284 :=
  covers_strip rects 45 47 12284 (by decide) (by decide)

private theorem strip18 : Covers rects 47 49 12284 :=
  covers_strip rects 47 49 12284 (by decide) (by decide)

private theorem strip19 : Covers rects 49 51 12284 :=
  covers_strip rects 49 51 12284 (by decide) (by decide)

private theorem strip20 : Covers rects 51 53 12284 :=
  covers_strip rects 51 53 12284 (by decide) (by decide)

private theorem strip21 : Covers rects 53 55 12284 :=
  covers_strip rects 53 55 12284 (by decide) (by decide)

private theorem strip22 : Covers rects 55 57 12284 :=
  covers_strip rects 55 57 12284 (by decide) (by decide)

private theorem strip23 : Covers rects 57 58 12284 :=
  covers_strip rects 57 58 12284 (by decide) (by decide)

private theorem strip24 : Covers rects 58 60 12284 :=
  covers_strip rects 58 60 12284 (by decide) (by decide)

private theorem strip25 : Covers rects 60 62 12284 :=
  covers_strip rects 60 62 12284 (by decide) (by decide)

private theorem strip26 : Covers rects 62 64 12284 :=
  covers_strip rects 62 64 12284 (by decide) (by decide)

private theorem strip27 : Covers rects 64 65 12284 :=
  covers_strip rects 64 65 12284 (by decide) (by decide)

private theorem strip28 : Covers rects 65 67 12284 :=
  covers_strip rects 65 67 12284 (by decide) (by decide)

private theorem strip29 : Covers rects 67 69 12284 :=
  covers_strip rects 67 69 12284 (by decide) (by decide)

private theorem strip30 : Covers rects 69 71 12284 :=
  covers_strip rects 69 71 12284 (by decide) (by decide)

private theorem strip31 : Covers rects 71 72 12284 :=
  covers_strip rects 71 72 12284 (by decide) (by decide)

private theorem strip32 : Covers rects 72 74 12284 :=
  covers_strip rects 72 74 12284 (by decide) (by decide)

private theorem strip33 : Covers rects 74 76 12284 :=
  covers_strip rects 74 76 12284 (by decide) (by decide)

private theorem strip34 : Covers rects 76 78 12284 :=
  covers_strip rects 76 78 12284 (by decide) (by decide)

private theorem strip35 : Covers rects 78 80 12284 :=
  covers_strip rects 78 80 12284 (by decide) (by decide)

private theorem strip36 : Covers rects 80 82 12284 :=
  covers_strip rects 80 82 12284 (by decide) (by decide)

private theorem strip37 : Covers rects 82 84 12284 :=
  covers_strip rects 82 84 12284 (by decide) (by decide)

private theorem strip38 : Covers rects 84 86 12284 :=
  covers_strip rects 84 86 12284 (by decide) (by decide)

private theorem strip39 : Covers rects 86 87 12284 :=
  covers_strip rects 86 87 12284 (by decide) (by decide)

private theorem strip40 : Covers rects 87 89 12284 :=
  covers_strip rects 87 89 12284 (by decide) (by decide)

private theorem strip41 : Covers rects 89 91 12284 :=
  covers_strip rects 89 91 12284 (by decide) (by decide)

private theorem strip42 : Covers rects 91 93 12284 :=
  covers_strip rects 91 93 12284 (by decide) (by decide)

private theorem strip43 : Covers rects 93 96 12284 :=
  covers_strip rects 93 96 12284 (by decide) (by decide)

private theorem strip44 : Covers rects 96 98 12284 :=
  covers_strip rects 96 98 12284 (by decide) (by decide)

private theorem strip45 : Covers rects 98 100 12284 :=
  covers_strip rects 98 100 12284 (by decide) (by decide)

private theorem strip46 : Covers rects 100 103 12284 :=
  covers_strip rects 100 103 12284 (by decide) (by decide)

private theorem strip47 : Covers rects 103 105 12284 :=
  covers_strip rects 103 105 12284 (by decide) (by decide)

private theorem strip48 : Covers rects 105 107 12284 :=
  covers_strip rects 105 107 12284 (by decide) (by decide)

private theorem strip49 : Covers rects 107 111 12284 :=
  covers_strip rects 107 111 12284 (by decide) (by decide)

private theorem strip50 : Covers rects 111 115 12284 :=
  covers_strip rects 111 115 12284 (by decide) (by decide)

private theorem strip51 : Covers rects 115 118 12284 :=
  covers_strip rects 115 118 12284 (by decide) (by decide)

private theorem strip52 : Covers rects 118 122 12284 :=
  covers_strip rects 118 122 12284 (by decide) (by decide)

private theorem strip53 : Covers rects 122 125 12284 :=
  covers_strip rects 122 125 12284 (by decide) (by decide)

private theorem strip54 : Covers rects 125 129 12284 :=
  covers_strip rects 125 129 12284 (by decide) (by decide)

private theorem strip55 : Covers rects 129 132 12284 :=
  covers_strip rects 129 132 12284 (by decide) (by decide)

private theorem strip56 : Covers rects 132 136 12284 :=
  covers_strip rects 132 136 12284 (by decide) (by decide)

private theorem strip57 : Covers rects 136 140 12284 :=
  covers_strip rects 136 140 12284 (by decide) (by decide)

private theorem strip58 : Covers rects 140 144 12284 :=
  covers_strip rects 140 144 12284 (by decide) (by decide)

private theorem strip59 : Covers rects 144 151 12284 :=
  covers_strip rects 144 151 12284 (by decide) (by decide)

private theorem strip60 : Covers rects 151 154 12284 :=
  covers_strip rects 151 154 12284 (by decide) (by decide)

private theorem strip61 : Covers rects 154 158 12284 :=
  covers_strip rects 154 158 12284 (by decide) (by decide)

private theorem strip62 : Covers rects 158 161 12284 :=
  covers_strip rects 158 161 12284 (by decide) (by decide)

private theorem strip63 : Covers rects 161 165 12284 :=
  covers_strip rects 161 165 12284 (by decide) (by decide)

private theorem strip64 : Covers rects 165 169 12284 :=
  covers_strip rects 165 169 12284 (by decide) (by decide)

private theorem strip65 : Covers rects 169 173 12284 :=
  covers_strip rects 169 173 12284 (by decide) (by decide)

private theorem strip66 : Covers rects 173 176 12284 :=
  covers_strip rects 173 176 12284 (by decide) (by decide)

private theorem strip67 : Covers rects 176 180 12284 :=
  covers_strip rects 176 180 12284 (by decide) (by decide)

private theorem strip68 : Covers rects 180 187 12284 :=
  covers_strip rects 180 187 12284 (by decide) (by decide)

private theorem strip69 : Covers rects 187 194 12284 :=
  covers_strip rects 187 194 12284 (by decide) (by decide)

private theorem strip70 : Covers rects 194 202 12284 :=
  covers_strip rects 194 202 12284 (by decide) (by decide)

private theorem strip71 : Covers rects 202 209 12284 :=
  covers_strip rects 202 209 12284 (by decide) (by decide)

private theorem strip72 : Covers rects 209 216 12284 :=
  covers_strip rects 209 216 12284 (by decide) (by decide)

private theorem strip73 : Covers rects 216 223 12284 :=
  covers_strip rects 216 223 12284 (by decide) (by decide)

private theorem strip74 : Covers rects 223 231 12284 :=
  covers_strip rects 223 231 12284 (by decide) (by decide)

private theorem strip75 : Covers rects 231 238 12284 :=
  covers_strip rects 231 238 12284 (by decide) (by decide)

private theorem strip76 : Covers rects 238 245 12284 :=
  covers_strip rects 238 245 12284 (by decide) (by decide)

private theorem strip77 : Covers rects 245 252 12284 :=
  covers_strip rects 245 252 12284 (by decide) (by decide)

private theorem strip78 : Covers rects 252 260 12284 :=
  covers_strip rects 252 260 12284 (by decide) (by decide)

private theorem strip79 : Covers rects 260 267 12284 :=
  covers_strip rects 260 267 12284 (by decide) (by decide)

private theorem strip80 : Covers rects 267 274 12284 :=
  covers_strip rects 267 274 12284 (by decide) (by decide)

private theorem strip81 : Covers rects 274 281 12284 :=
  covers_strip rects 274 281 12284 (by decide) (by decide)

private theorem strip82 : Covers rects 281 289 12284 :=
  covers_strip rects 281 289 12284 (by decide) (by decide)

private theorem strip83 : Covers rects 289 296 12284 :=
  covers_strip rects 289 296 12284 (by decide) (by decide)

private theorem strip84 : Covers rects 296 303 12284 :=
  covers_strip rects 296 303 12284 (by decide) (by decide)

private theorem strip85 : Covers rects 303 310 12284 :=
  covers_strip rects 303 310 12284 (by decide) (by decide)

private theorem strip86 : Covers rects 310 318 12284 :=
  covers_strip rects 310 318 12284 (by decide) (by decide)

private theorem strip87 : Covers rects 318 332 12284 :=
  covers_strip rects 318 332 12284 (by decide) (by decide)

private theorem strip88 : Covers rects 332 347 12284 :=
  covers_strip rects 332 347 12284 (by decide) (by decide)

private theorem strip89 : Covers rects 347 376 12284 :=
  covers_strip rects 347 376 12284 (by decide) (by decide)

private theorem strip90 : Covers rects 376 405 12284 :=
  covers_strip rects 376 405 12284 (by decide) (by decide)

private theorem strip91 : Covers rects 405 434 12284 :=
  covers_strip rects 405 434 12284 (by decide) (by decide)

private theorem strip92 : Covers rects 434 463 12284 :=
  covers_strip rects 434 463 12284 (by decide) (by decide)

private theorem strip93 : Covers rects 463 521 12284 :=
  covers_strip rects 463 521 12284 (by decide) (by decide)

private theorem strip94 : Covers rects 521 579 12284 :=
  covers_strip rects 521 579 12284 (by decide) (by decide)

private theorem strip95 : Covers rects 579 637 12284 :=
  covers_strip rects 579 637 12284 (by decide) (by decide)

private theorem strip96 : Covers rects 637 695 12284 :=
  covers_strip rects 637 695 12284 (by decide) (by decide)

private theorem strip97 : Covers rects 695 753 12284 :=
  covers_strip rects 695 753 12284 (by decide) (by decide)

private theorem strip98 : Covers rects 753 811 12284 :=
  covers_strip rects 753 811 12284 (by decide) (by decide)

private theorem strip99 : Covers rects 811 869 12284 :=
  covers_strip rects 811 869 12284 (by decide) (by decide)

private theorem strip100 : Covers rects 869 898 12284 :=
  covers_strip rects 869 898 12284 (by decide) (by decide)

private theorem strip101 : Covers rects 898 912 12284 :=
  covers_strip rects 898 912 12284 (by decide) (by decide)

private theorem strip102 : Covers rects 912 919 12284 :=
  covers_strip rects 912 919 12284 (by decide) (by decide)

private theorem strip103 : Covers rects 919 927 12284 :=
  covers_strip rects 919 927 12284 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 12284 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 (covers_join strip1 strip2)) (covers_join strip3 (covers_join strip4 strip5))) (covers_join (covers_join strip6 (covers_join strip7 strip8)) (covers_join (covers_join strip9 strip10) (covers_join strip11 strip12)))) (covers_join (covers_join (covers_join strip13 (covers_join strip14 strip15)) (covers_join strip16 (covers_join strip17 strip18))) (covers_join (covers_join strip19 (covers_join strip20 strip21)) (covers_join (covers_join strip22 strip23) (covers_join strip24 strip25))))) (covers_join (covers_join (covers_join (covers_join strip26 (covers_join strip27 strip28)) (covers_join strip29 (covers_join strip30 strip31))) (covers_join (covers_join strip32 (covers_join strip33 strip34)) (covers_join (covers_join strip35 strip36) (covers_join strip37 strip38)))) (covers_join (covers_join (covers_join strip39 (covers_join strip40 strip41)) (covers_join strip42 (covers_join strip43 strip44))) (covers_join (covers_join strip45 (covers_join strip46 strip47)) (covers_join (covers_join strip48 strip49) (covers_join strip50 strip51)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip52 (covers_join strip53 strip54)) (covers_join strip55 (covers_join strip56 strip57))) (covers_join (covers_join strip58 (covers_join strip59 strip60)) (covers_join (covers_join strip61 strip62) (covers_join strip63 strip64)))) (covers_join (covers_join (covers_join strip65 (covers_join strip66 strip67)) (covers_join strip68 (covers_join strip69 strip70))) (covers_join (covers_join strip71 (covers_join strip72 strip73)) (covers_join (covers_join strip74 strip75) (covers_join strip76 strip77))))) (covers_join (covers_join (covers_join (covers_join strip78 (covers_join strip79 strip80)) (covers_join strip81 (covers_join strip82 strip83))) (covers_join (covers_join strip84 (covers_join strip85 strip86)) (covers_join (covers_join strip87 strip88) (covers_join strip89 strip90)))) (covers_join (covers_join (covers_join strip91 (covers_join strip92 strip93)) (covers_join strip94 (covers_join strip95 strip96))) (covers_join (covers_join strip97 (covers_join strip98 strip99)) (covers_join (covers_join strip100 strip101) (covers_join strip102 strip103)))))))
end Landau.Archive0526.Slab16
