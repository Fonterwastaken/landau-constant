import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab17
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨122, 125, 0, 9725⟩,
  ⟨125, 129, 0, 9725⟩,
  ⟨129, 132, 0, 9725⟩,
  ⟨132, 136, 0, 9725⟩,
  ⟨136, 140, 0, 9725⟩,
  ⟨140, 144, 0, 9725⟩,
  ⟨144, 147, 0, 9725⟩,
  ⟨147, 151, 0, 9725⟩,
  ⟨151, 158, 0, 9725⟩,
  ⟨158, 161, 0, 9725⟩,
  ⟨161, 165, 0, 9725⟩,
  ⟨165, 169, 0, 9725⟩,
  ⟨169, 173, 0, 9725⟩,
  ⟨173, 180, 0, 9725⟩,
  ⟨180, 187, 0, 9725⟩,
  ⟨187, 194, 0, 9725⟩,
  ⟨194, 202, 0, 9725⟩,
  ⟨202, 209, 0, 9725⟩,
  ⟨209, 216, 0, 9725⟩,
  ⟨216, 223, 0, 9725⟩,
  ⟨223, 231, 0, 9725⟩,
  ⟨231, 238, 0, 9725⟩,
  ⟨238, 245, 0, 9725⟩,
  ⟨245, 252, 0, 9725⟩,
  ⟨252, 260, 0, 9725⟩,
  ⟨260, 267, 0, 9725⟩,
  ⟨267, 274, 0, 9725⟩,
  ⟨274, 281, 0, 9725⟩,
  ⟨281, 289, 0, 9725⟩,
  ⟨289, 296, 0, 9725⟩,
  ⟨296, 303, 0, 9725⟩,
  ⟨303, 310, 0, 9725⟩,
  ⟨310, 318, 0, 9725⟩,
  ⟨318, 332, 0, 9725⟩,
  ⟨332, 347, 0, 9725⟩,
  ⟨347, 361, 0, 9725⟩,
  ⟨361, 376, 0, 9725⟩,
  ⟨376, 405, 0, 9725⟩,
  ⟨405, 434, 0, 9725⟩,
  ⟨434, 463, 0, 9725⟩,
  ⟨463, 521, 0, 9725⟩,
  ⟨521, 579, 0, 9725⟩,
  ⟨579, 637, 0, 9725⟩,
  ⟨637, 695, 0, 9725⟩,
  ⟨695, 753, 0, 9725⟩,
  ⟨753, 811, 0, 9725⟩,
  ⟨811, 869, 0, 9725⟩,
  ⟨869, 898, 0, 9725⟩,
  ⟨898, 912, 0, 9725⟩,
  ⟨912, 919, 0, 9725⟩,
  ⟨919, 927, 0, 9725⟩,
  ⟨0, 3, 0, 4862⟩,
  ⟨3, 7, 0, 4862⟩,
  ⟨7, 10, 0, 4862⟩,
  ⟨10, 12, 0, 4862⟩,
  ⟨12, 14, 0, 4862⟩,
  ⟨14, 17, 0, 4862⟩,
  ⟨17, 21, 0, 4862⟩,
  ⟨21, 24, 0, 4862⟩,
  ⟨24, 26, 0, 4862⟩,
  ⟨26, 28, 0, 4862⟩,
  ⟨28, 31, 0, 4862⟩,
  ⟨31, 33, 0, 4862⟩,
  ⟨33, 35, 0, 4862⟩,
  ⟨35, 38, 0, 4862⟩,
  ⟨38, 40, 0, 4862⟩,
  ⟨40, 42, 0, 4862⟩,
  ⟨45, 47, 0, 4862⟩,
  ⟨47, 49, 0, 4862⟩,
  ⟨49, 51, 0, 4862⟩,
  ⟨89, 91, 0, 4862⟩,
  ⟨91, 93, 0, 4862⟩,
  ⟨96, 98, 0, 4862⟩,
  ⟨98, 100, 0, 4862⟩,
  ⟨100, 103, 0, 4862⟩,
  ⟨103, 105, 0, 4862⟩,
  ⟨105, 107, 0, 4862⟩,
  ⟨107, 109, 0, 4862⟩,
  ⟨109, 111, 0, 4862⟩,
  ⟨111, 113, 0, 4862⟩,
  ⟨113, 115, 0, 4862⟩,
  ⟨115, 118, 0, 4862⟩,
  ⟨118, 122, 0, 4862⟩,
  ⟨42, 45, 0, 2431⟩,
  ⟨51, 53, 0, 2431⟩,
  ⟨53, 55, 0, 2431⟩,
  ⟨55, 57, 0, 2431⟩,
  ⟨57, 60, 0, 2431⟩,
  ⟨60, 62, 0, 2431⟩,
  ⟨62, 64, 0, 2431⟩,
  ⟨64, 65, 0, 2431⟩,
  ⟨65, 67, 0, 2431⟩,
  ⟨67, 69, 0, 2431⟩,
  ⟨69, 71, 0, 2431⟩,
  ⟨71, 74, 0, 2431⟩,
  ⟨74, 76, 0, 2431⟩,
  ⟨76, 78, 0, 2431⟩,
  ⟨78, 80, 0, 2431⟩,
  ⟨80, 82, 0, 2431⟩,
  ⟨82, 84, 0, 2431⟩,
  ⟨84, 86, 0, 2431⟩,
  ⟨86, 89, 0, 2431⟩,
  ⟨93, 96, 0, 2431⟩,
  ⟨42, 45, 2431, 4862⟩,
  ⟨51, 53, 2431, 4862⟩,
  ⟨53, 55, 2431, 4862⟩,
  ⟨55, 57, 2431, 4862⟩,
  ⟨57, 60, 2431, 4862⟩,
  ⟨60, 62, 2431, 4862⟩,
  ⟨62, 64, 2431, 4862⟩,
  ⟨64, 67, 2431, 4862⟩,
  ⟨67, 69, 2431, 4862⟩,
  ⟨69, 71, 2431, 4862⟩,
  ⟨71, 74, 2431, 4862⟩,
  ⟨74, 76, 2431, 4862⟩,
  ⟨76, 78, 2431, 4862⟩,
  ⟨78, 80, 2431, 4862⟩,
  ⟨80, 82, 2431, 4862⟩,
  ⟨82, 84, 2431, 4862⟩,
  ⟨84, 86, 2431, 4862⟩,
  ⟨86, 89, 2431, 4862⟩,
  ⟨93, 96, 2431, 4862⟩,
  ⟨0, 3, 4862, 9725⟩,
  ⟨3, 5, 4862, 9725⟩,
  ⟨5, 7, 4862, 9725⟩,
  ⟨7, 10, 4862, 9725⟩,
  ⟨10, 12, 4862, 9725⟩,
  ⟨12, 14, 4862, 9725⟩,
  ⟨14, 17, 4862, 9725⟩,
  ⟨17, 19, 4862, 9725⟩,
  ⟨19, 21, 4862, 9725⟩,
  ⟨21, 24, 4862, 9725⟩,
  ⟨24, 26, 4862, 9725⟩,
  ⟨26, 28, 4862, 9725⟩,
  ⟨28, 31, 4862, 9725⟩,
  ⟨31, 33, 4862, 9725⟩,
  ⟨33, 35, 4862, 9725⟩,
  ⟨35, 38, 4862, 9725⟩,
  ⟨38, 40, 4862, 9725⟩,
  ⟨40, 42, 4862, 9725⟩,
  ⟨42, 45, 4862, 9725⟩,
  ⟨45, 47, 4862, 9725⟩,
  ⟨47, 49, 4862, 9725⟩,
  ⟨49, 51, 4862, 9725⟩,
  ⟨51, 53, 4862, 9725⟩,
  ⟨53, 55, 4862, 9725⟩,
  ⟨96, 98, 4862, 9725⟩,
  ⟨98, 100, 4862, 9725⟩,
  ⟨100, 103, 4862, 9725⟩,
  ⟨103, 107, 4862, 9725⟩,
  ⟨107, 111, 4862, 9725⟩,
  ⟨111, 115, 4862, 9725⟩,
  ⟨115, 118, 4862, 9725⟩,
  ⟨118, 122, 4862, 9725⟩,
  ⟨55, 57, 4862, 7293⟩,
  ⟨57, 60, 4862, 7293⟩,
  ⟨60, 62, 4862, 7293⟩,
  ⟨62, 64, 4862, 7293⟩,
  ⟨64, 67, 4862, 7293⟩,
  ⟨67, 69, 4862, 7293⟩,
  ⟨69, 71, 4862, 7293⟩,
  ⟨71, 74, 4862, 7293⟩,
  ⟨74, 76, 4862, 7293⟩,
  ⟨76, 78, 4862, 7293⟩,
  ⟨78, 80, 4862, 7293⟩,
  ⟨80, 82, 4862, 7293⟩,
  ⟨82, 84, 4862, 7293⟩,
  ⟨84, 86, 4862, 7293⟩,
  ⟨86, 89, 4862, 7293⟩,
  ⟨89, 91, 4862, 7293⟩,
  ⟨91, 93, 4862, 7293⟩,
  ⟨93, 96, 4862, 7293⟩,
  ⟨55, 57, 7293, 9725⟩,
  ⟨57, 60, 7293, 9725⟩,
  ⟨60, 62, 7293, 9725⟩,
  ⟨62, 64, 7293, 9725⟩,
  ⟨64, 67, 7293, 9725⟩,
  ⟨67, 69, 7293, 9725⟩,
  ⟨69, 71, 7293, 9725⟩,
  ⟨71, 74, 7293, 9725⟩,
  ⟨74, 76, 7293, 9725⟩,
  ⟨76, 78, 7293, 9725⟩,
  ⟨78, 80, 7293, 9725⟩,
  ⟨80, 82, 7293, 9725⟩,
  ⟨82, 84, 7293, 9725⟩,
  ⟨84, 86, 7293, 9725⟩,
  ⟨86, 89, 7293, 9725⟩,
  ⟨89, 91, 7293, 9725⟩,
  ⟨91, 93, 7293, 9725⟩,
  ⟨93, 96, 7293, 9725⟩
]

private theorem strip0 : Covers rects 0 3 9725 :=
  covers_strip rects 0 3 9725 (by decide) (by decide)

private theorem strip1 : Covers rects 3 5 9725 :=
  covers_strip rects 3 5 9725 (by decide) (by decide)

private theorem strip2 : Covers rects 5 7 9725 :=
  covers_strip rects 5 7 9725 (by decide) (by decide)

private theorem strip3 : Covers rects 7 10 9725 :=
  covers_strip rects 7 10 9725 (by decide) (by decide)

private theorem strip4 : Covers rects 10 12 9725 :=
  covers_strip rects 10 12 9725 (by decide) (by decide)

private theorem strip5 : Covers rects 12 14 9725 :=
  covers_strip rects 12 14 9725 (by decide) (by decide)

private theorem strip6 : Covers rects 14 17 9725 :=
  covers_strip rects 14 17 9725 (by decide) (by decide)

private theorem strip7 : Covers rects 17 19 9725 :=
  covers_strip rects 17 19 9725 (by decide) (by decide)

private theorem strip8 : Covers rects 19 21 9725 :=
  covers_strip rects 19 21 9725 (by decide) (by decide)

private theorem strip9 : Covers rects 21 24 9725 :=
  covers_strip rects 21 24 9725 (by decide) (by decide)

private theorem strip10 : Covers rects 24 26 9725 :=
  covers_strip rects 24 26 9725 (by decide) (by decide)

private theorem strip11 : Covers rects 26 28 9725 :=
  covers_strip rects 26 28 9725 (by decide) (by decide)

private theorem strip12 : Covers rects 28 31 9725 :=
  covers_strip rects 28 31 9725 (by decide) (by decide)

private theorem strip13 : Covers rects 31 33 9725 :=
  covers_strip rects 31 33 9725 (by decide) (by decide)

private theorem strip14 : Covers rects 33 35 9725 :=
  covers_strip rects 33 35 9725 (by decide) (by decide)

private theorem strip15 : Covers rects 35 38 9725 :=
  covers_strip rects 35 38 9725 (by decide) (by decide)

private theorem strip16 : Covers rects 38 40 9725 :=
  covers_strip rects 38 40 9725 (by decide) (by decide)

private theorem strip17 : Covers rects 40 42 9725 :=
  covers_strip rects 40 42 9725 (by decide) (by decide)

private theorem strip18 : Covers rects 42 45 9725 :=
  covers_strip rects 42 45 9725 (by decide) (by decide)

private theorem strip19 : Covers rects 45 47 9725 :=
  covers_strip rects 45 47 9725 (by decide) (by decide)

private theorem strip20 : Covers rects 47 49 9725 :=
  covers_strip rects 47 49 9725 (by decide) (by decide)

private theorem strip21 : Covers rects 49 51 9725 :=
  covers_strip rects 49 51 9725 (by decide) (by decide)

private theorem strip22 : Covers rects 51 53 9725 :=
  covers_strip rects 51 53 9725 (by decide) (by decide)

private theorem strip23 : Covers rects 53 55 9725 :=
  covers_strip rects 53 55 9725 (by decide) (by decide)

private theorem strip24 : Covers rects 55 57 9725 :=
  covers_strip rects 55 57 9725 (by decide) (by decide)

private theorem strip25 : Covers rects 57 60 9725 :=
  covers_strip rects 57 60 9725 (by decide) (by decide)

private theorem strip26 : Covers rects 60 62 9725 :=
  covers_strip rects 60 62 9725 (by decide) (by decide)

private theorem strip27 : Covers rects 62 64 9725 :=
  covers_strip rects 62 64 9725 (by decide) (by decide)

private theorem strip28 : Covers rects 64 65 9725 :=
  covers_strip rects 64 65 9725 (by decide) (by decide)

private theorem strip29 : Covers rects 65 67 9725 :=
  covers_strip rects 65 67 9725 (by decide) (by decide)

private theorem strip30 : Covers rects 67 69 9725 :=
  covers_strip rects 67 69 9725 (by decide) (by decide)

private theorem strip31 : Covers rects 69 71 9725 :=
  covers_strip rects 69 71 9725 (by decide) (by decide)

private theorem strip32 : Covers rects 71 74 9725 :=
  covers_strip rects 71 74 9725 (by decide) (by decide)

private theorem strip33 : Covers rects 74 76 9725 :=
  covers_strip rects 74 76 9725 (by decide) (by decide)

private theorem strip34 : Covers rects 76 78 9725 :=
  covers_strip rects 76 78 9725 (by decide) (by decide)

private theorem strip35 : Covers rects 78 80 9725 :=
  covers_strip rects 78 80 9725 (by decide) (by decide)

private theorem strip36 : Covers rects 80 82 9725 :=
  covers_strip rects 80 82 9725 (by decide) (by decide)

private theorem strip37 : Covers rects 82 84 9725 :=
  covers_strip rects 82 84 9725 (by decide) (by decide)

private theorem strip38 : Covers rects 84 86 9725 :=
  covers_strip rects 84 86 9725 (by decide) (by decide)

private theorem strip39 : Covers rects 86 89 9725 :=
  covers_strip rects 86 89 9725 (by decide) (by decide)

private theorem strip40 : Covers rects 89 91 9725 :=
  covers_strip rects 89 91 9725 (by decide) (by decide)

private theorem strip41 : Covers rects 91 93 9725 :=
  covers_strip rects 91 93 9725 (by decide) (by decide)

private theorem strip42 : Covers rects 93 96 9725 :=
  covers_strip rects 93 96 9725 (by decide) (by decide)

private theorem strip43 : Covers rects 96 98 9725 :=
  covers_strip rects 96 98 9725 (by decide) (by decide)

private theorem strip44 : Covers rects 98 100 9725 :=
  covers_strip rects 98 100 9725 (by decide) (by decide)

private theorem strip45 : Covers rects 100 103 9725 :=
  covers_strip rects 100 103 9725 (by decide) (by decide)

private theorem strip46 : Covers rects 103 105 9725 :=
  covers_strip rects 103 105 9725 (by decide) (by decide)

private theorem strip47 : Covers rects 105 107 9725 :=
  covers_strip rects 105 107 9725 (by decide) (by decide)

private theorem strip48 : Covers rects 107 109 9725 :=
  covers_strip rects 107 109 9725 (by decide) (by decide)

private theorem strip49 : Covers rects 109 111 9725 :=
  covers_strip rects 109 111 9725 (by decide) (by decide)

private theorem strip50 : Covers rects 111 113 9725 :=
  covers_strip rects 111 113 9725 (by decide) (by decide)

private theorem strip51 : Covers rects 113 115 9725 :=
  covers_strip rects 113 115 9725 (by decide) (by decide)

private theorem strip52 : Covers rects 115 118 9725 :=
  covers_strip rects 115 118 9725 (by decide) (by decide)

private theorem strip53 : Covers rects 118 122 9725 :=
  covers_strip rects 118 122 9725 (by decide) (by decide)

private theorem strip54 : Covers rects 122 125 9725 :=
  covers_strip rects 122 125 9725 (by decide) (by decide)

private theorem strip55 : Covers rects 125 129 9725 :=
  covers_strip rects 125 129 9725 (by decide) (by decide)

private theorem strip56 : Covers rects 129 132 9725 :=
  covers_strip rects 129 132 9725 (by decide) (by decide)

private theorem strip57 : Covers rects 132 136 9725 :=
  covers_strip rects 132 136 9725 (by decide) (by decide)

private theorem strip58 : Covers rects 136 140 9725 :=
  covers_strip rects 136 140 9725 (by decide) (by decide)

private theorem strip59 : Covers rects 140 144 9725 :=
  covers_strip rects 140 144 9725 (by decide) (by decide)

private theorem strip60 : Covers rects 144 147 9725 :=
  covers_strip rects 144 147 9725 (by decide) (by decide)

private theorem strip61 : Covers rects 147 151 9725 :=
  covers_strip rects 147 151 9725 (by decide) (by decide)

private theorem strip62 : Covers rects 151 158 9725 :=
  covers_strip rects 151 158 9725 (by decide) (by decide)

private theorem strip63 : Covers rects 158 161 9725 :=
  covers_strip rects 158 161 9725 (by decide) (by decide)

private theorem strip64 : Covers rects 161 165 9725 :=
  covers_strip rects 161 165 9725 (by decide) (by decide)

private theorem strip65 : Covers rects 165 169 9725 :=
  covers_strip rects 165 169 9725 (by decide) (by decide)

private theorem strip66 : Covers rects 169 173 9725 :=
  covers_strip rects 169 173 9725 (by decide) (by decide)

private theorem strip67 : Covers rects 173 180 9725 :=
  covers_strip rects 173 180 9725 (by decide) (by decide)

private theorem strip68 : Covers rects 180 187 9725 :=
  covers_strip rects 180 187 9725 (by decide) (by decide)

private theorem strip69 : Covers rects 187 194 9725 :=
  covers_strip rects 187 194 9725 (by decide) (by decide)

private theorem strip70 : Covers rects 194 202 9725 :=
  covers_strip rects 194 202 9725 (by decide) (by decide)

private theorem strip71 : Covers rects 202 209 9725 :=
  covers_strip rects 202 209 9725 (by decide) (by decide)

private theorem strip72 : Covers rects 209 216 9725 :=
  covers_strip rects 209 216 9725 (by decide) (by decide)

private theorem strip73 : Covers rects 216 223 9725 :=
  covers_strip rects 216 223 9725 (by decide) (by decide)

private theorem strip74 : Covers rects 223 231 9725 :=
  covers_strip rects 223 231 9725 (by decide) (by decide)

private theorem strip75 : Covers rects 231 238 9725 :=
  covers_strip rects 231 238 9725 (by decide) (by decide)

private theorem strip76 : Covers rects 238 245 9725 :=
  covers_strip rects 238 245 9725 (by decide) (by decide)

private theorem strip77 : Covers rects 245 252 9725 :=
  covers_strip rects 245 252 9725 (by decide) (by decide)

private theorem strip78 : Covers rects 252 260 9725 :=
  covers_strip rects 252 260 9725 (by decide) (by decide)

private theorem strip79 : Covers rects 260 267 9725 :=
  covers_strip rects 260 267 9725 (by decide) (by decide)

private theorem strip80 : Covers rects 267 274 9725 :=
  covers_strip rects 267 274 9725 (by decide) (by decide)

private theorem strip81 : Covers rects 274 281 9725 :=
  covers_strip rects 274 281 9725 (by decide) (by decide)

private theorem strip82 : Covers rects 281 289 9725 :=
  covers_strip rects 281 289 9725 (by decide) (by decide)

private theorem strip83 : Covers rects 289 296 9725 :=
  covers_strip rects 289 296 9725 (by decide) (by decide)

private theorem strip84 : Covers rects 296 303 9725 :=
  covers_strip rects 296 303 9725 (by decide) (by decide)

private theorem strip85 : Covers rects 303 310 9725 :=
  covers_strip rects 303 310 9725 (by decide) (by decide)

private theorem strip86 : Covers rects 310 318 9725 :=
  covers_strip rects 310 318 9725 (by decide) (by decide)

private theorem strip87 : Covers rects 318 332 9725 :=
  covers_strip rects 318 332 9725 (by decide) (by decide)

private theorem strip88 : Covers rects 332 347 9725 :=
  covers_strip rects 332 347 9725 (by decide) (by decide)

private theorem strip89 : Covers rects 347 361 9725 :=
  covers_strip rects 347 361 9725 (by decide) (by decide)

private theorem strip90 : Covers rects 361 376 9725 :=
  covers_strip rects 361 376 9725 (by decide) (by decide)

private theorem strip91 : Covers rects 376 405 9725 :=
  covers_strip rects 376 405 9725 (by decide) (by decide)

private theorem strip92 : Covers rects 405 434 9725 :=
  covers_strip rects 405 434 9725 (by decide) (by decide)

private theorem strip93 : Covers rects 434 463 9725 :=
  covers_strip rects 434 463 9725 (by decide) (by decide)

private theorem strip94 : Covers rects 463 521 9725 :=
  covers_strip rects 463 521 9725 (by decide) (by decide)

private theorem strip95 : Covers rects 521 579 9725 :=
  covers_strip rects 521 579 9725 (by decide) (by decide)

private theorem strip96 : Covers rects 579 637 9725 :=
  covers_strip rects 579 637 9725 (by decide) (by decide)

private theorem strip97 : Covers rects 637 695 9725 :=
  covers_strip rects 637 695 9725 (by decide) (by decide)

private theorem strip98 : Covers rects 695 753 9725 :=
  covers_strip rects 695 753 9725 (by decide) (by decide)

private theorem strip99 : Covers rects 753 811 9725 :=
  covers_strip rects 753 811 9725 (by decide) (by decide)

private theorem strip100 : Covers rects 811 869 9725 :=
  covers_strip rects 811 869 9725 (by decide) (by decide)

private theorem strip101 : Covers rects 869 898 9725 :=
  covers_strip rects 869 898 9725 (by decide) (by decide)

private theorem strip102 : Covers rects 898 912 9725 :=
  covers_strip rects 898 912 9725 (by decide) (by decide)

private theorem strip103 : Covers rects 912 919 9725 :=
  covers_strip rects 912 919 9725 (by decide) (by decide)

private theorem strip104 : Covers rects 919 927 9725 :=
  covers_strip rects 919 927 9725 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 9725 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 (covers_join strip1 strip2)) (covers_join strip3 (covers_join strip4 strip5))) (covers_join (covers_join strip6 (covers_join strip7 strip8)) (covers_join (covers_join strip9 strip10) (covers_join strip11 strip12)))) (covers_join (covers_join (covers_join strip13 (covers_join strip14 strip15)) (covers_join strip16 (covers_join strip17 strip18))) (covers_join (covers_join strip19 (covers_join strip20 strip21)) (covers_join (covers_join strip22 strip23) (covers_join strip24 strip25))))) (covers_join (covers_join (covers_join (covers_join strip26 (covers_join strip27 strip28)) (covers_join strip29 (covers_join strip30 strip31))) (covers_join (covers_join strip32 (covers_join strip33 strip34)) (covers_join (covers_join strip35 strip36) (covers_join strip37 strip38)))) (covers_join (covers_join (covers_join strip39 (covers_join strip40 strip41)) (covers_join strip42 (covers_join strip43 strip44))) (covers_join (covers_join strip45 (covers_join strip46 strip47)) (covers_join (covers_join strip48 strip49) (covers_join strip50 strip51)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip52 (covers_join strip53 strip54)) (covers_join strip55 (covers_join strip56 strip57))) (covers_join (covers_join strip58 (covers_join strip59 strip60)) (covers_join (covers_join strip61 strip62) (covers_join strip63 strip64)))) (covers_join (covers_join (covers_join strip65 (covers_join strip66 strip67)) (covers_join strip68 (covers_join strip69 strip70))) (covers_join (covers_join strip71 (covers_join strip72 strip73)) (covers_join (covers_join strip74 strip75) (covers_join strip76 strip77))))) (covers_join (covers_join (covers_join (covers_join strip78 (covers_join strip79 strip80)) (covers_join strip81 (covers_join strip82 strip83))) (covers_join (covers_join strip84 (covers_join strip85 strip86)) (covers_join (covers_join strip87 strip88) (covers_join strip89 strip90)))) (covers_join (covers_join (covers_join strip91 (covers_join strip92 strip93)) (covers_join (covers_join strip94 strip95) (covers_join strip96 strip97))) (covers_join (covers_join strip98 (covers_join strip99 strip100)) (covers_join (covers_join strip101 strip102) (covers_join strip103 strip104)))))))
end Landau.Archive0526.Slab17
