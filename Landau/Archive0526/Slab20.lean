import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab20
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨0, 3, 0, 2048⟩,
  ⟨3, 7, 0, 2048⟩,
  ⟨7, 10, 0, 2048⟩,
  ⟨10, 14, 0, 2048⟩,
  ⟨14, 17, 0, 2048⟩,
  ⟨17, 21, 0, 2048⟩,
  ⟨21, 24, 0, 2048⟩,
  ⟨24, 28, 0, 2048⟩,
  ⟨28, 31, 0, 2048⟩,
  ⟨31, 35, 0, 2048⟩,
  ⟨35, 38, 0, 2048⟩,
  ⟨38, 42, 0, 2048⟩,
  ⟨42, 45, 0, 2048⟩,
  ⟨45, 49, 0, 2048⟩,
  ⟨49, 53, 0, 2048⟩,
  ⟨53, 57, 0, 2048⟩,
  ⟨57, 60, 0, 2048⟩,
  ⟨60, 64, 0, 2048⟩,
  ⟨64, 67, 0, 2048⟩,
  ⟨67, 71, 0, 2048⟩,
  ⟨71, 74, 0, 2048⟩,
  ⟨74, 78, 0, 2048⟩,
  ⟨78, 82, 0, 2048⟩,
  ⟨82, 86, 0, 2048⟩,
  ⟨86, 89, 0, 2048⟩,
  ⟨89, 93, 0, 2048⟩,
  ⟨93, 96, 0, 2048⟩,
  ⟨96, 100, 0, 2048⟩,
  ⟨100, 103, 0, 2048⟩,
  ⟨103, 107, 0, 2048⟩,
  ⟨107, 111, 0, 2048⟩,
  ⟨111, 115, 0, 2048⟩,
  ⟨115, 118, 0, 2048⟩,
  ⟨118, 122, 0, 2048⟩,
  ⟨122, 125, 0, 2048⟩,
  ⟨125, 129, 0, 2048⟩,
  ⟨129, 136, 0, 2048⟩,
  ⟨136, 144, 0, 2048⟩,
  ⟨144, 151, 0, 2048⟩,
  ⟨151, 158, 0, 2048⟩,
  ⟨158, 165, 0, 2048⟩,
  ⟨165, 173, 0, 2048⟩,
  ⟨173, 180, 0, 2048⟩,
  ⟨180, 187, 0, 2048⟩,
  ⟨187, 194, 0, 2048⟩,
  ⟨194, 202, 0, 2048⟩,
  ⟨202, 209, 0, 2048⟩,
  ⟨209, 216, 0, 2048⟩,
  ⟨216, 223, 0, 2048⟩,
  ⟨223, 231, 0, 2048⟩,
  ⟨231, 238, 0, 2048⟩,
  ⟨238, 245, 0, 2048⟩,
  ⟨245, 252, 0, 2048⟩,
  ⟨252, 260, 0, 2048⟩,
  ⟨260, 267, 0, 2048⟩,
  ⟨267, 274, 0, 2048⟩,
  ⟨274, 281, 0, 2048⟩,
  ⟨281, 289, 0, 2048⟩,
  ⟨289, 296, 0, 2048⟩,
  ⟨296, 303, 0, 2048⟩,
  ⟨303, 310, 0, 2048⟩,
  ⟨310, 318, 0, 2048⟩,
  ⟨318, 332, 0, 2048⟩,
  ⟨332, 347, 0, 2048⟩,
  ⟨347, 361, 0, 2048⟩,
  ⟨361, 376, 0, 2048⟩,
  ⟨376, 405, 0, 2048⟩,
  ⟨405, 434, 0, 2048⟩,
  ⟨434, 463, 0, 2048⟩,
  ⟨463, 521, 0, 2048⟩,
  ⟨521, 579, 0, 2048⟩,
  ⟨579, 637, 0, 2048⟩,
  ⟨637, 695, 0, 2048⟩,
  ⟨695, 753, 0, 2048⟩,
  ⟨753, 811, 0, 2048⟩,
  ⟨811, 869, 0, 2048⟩,
  ⟨869, 898, 0, 2048⟩,
  ⟨898, 912, 0, 2048⟩,
  ⟨912, 927, 0, 2048⟩
]

private theorem strip0 : Covers rects 0 3 2048 :=
  covers_strip rects 0 3 2048 (by decide) (by decide)

private theorem strip1 : Covers rects 3 7 2048 :=
  covers_strip rects 3 7 2048 (by decide) (by decide)

private theorem strip2 : Covers rects 7 10 2048 :=
  covers_strip rects 7 10 2048 (by decide) (by decide)

private theorem strip3 : Covers rects 10 14 2048 :=
  covers_strip rects 10 14 2048 (by decide) (by decide)

private theorem strip4 : Covers rects 14 17 2048 :=
  covers_strip rects 14 17 2048 (by decide) (by decide)

private theorem strip5 : Covers rects 17 21 2048 :=
  covers_strip rects 17 21 2048 (by decide) (by decide)

private theorem strip6 : Covers rects 21 24 2048 :=
  covers_strip rects 21 24 2048 (by decide) (by decide)

private theorem strip7 : Covers rects 24 28 2048 :=
  covers_strip rects 24 28 2048 (by decide) (by decide)

private theorem strip8 : Covers rects 28 31 2048 :=
  covers_strip rects 28 31 2048 (by decide) (by decide)

private theorem strip9 : Covers rects 31 35 2048 :=
  covers_strip rects 31 35 2048 (by decide) (by decide)

private theorem strip10 : Covers rects 35 38 2048 :=
  covers_strip rects 35 38 2048 (by decide) (by decide)

private theorem strip11 : Covers rects 38 42 2048 :=
  covers_strip rects 38 42 2048 (by decide) (by decide)

private theorem strip12 : Covers rects 42 45 2048 :=
  covers_strip rects 42 45 2048 (by decide) (by decide)

private theorem strip13 : Covers rects 45 49 2048 :=
  covers_strip rects 45 49 2048 (by decide) (by decide)

private theorem strip14 : Covers rects 49 53 2048 :=
  covers_strip rects 49 53 2048 (by decide) (by decide)

private theorem strip15 : Covers rects 53 57 2048 :=
  covers_strip rects 53 57 2048 (by decide) (by decide)

private theorem strip16 : Covers rects 57 60 2048 :=
  covers_strip rects 57 60 2048 (by decide) (by decide)

private theorem strip17 : Covers rects 60 64 2048 :=
  covers_strip rects 60 64 2048 (by decide) (by decide)

private theorem strip18 : Covers rects 64 67 2048 :=
  covers_strip rects 64 67 2048 (by decide) (by decide)

private theorem strip19 : Covers rects 67 71 2048 :=
  covers_strip rects 67 71 2048 (by decide) (by decide)

private theorem strip20 : Covers rects 71 74 2048 :=
  covers_strip rects 71 74 2048 (by decide) (by decide)

private theorem strip21 : Covers rects 74 78 2048 :=
  covers_strip rects 74 78 2048 (by decide) (by decide)

private theorem strip22 : Covers rects 78 82 2048 :=
  covers_strip rects 78 82 2048 (by decide) (by decide)

private theorem strip23 : Covers rects 82 86 2048 :=
  covers_strip rects 82 86 2048 (by decide) (by decide)

private theorem strip24 : Covers rects 86 89 2048 :=
  covers_strip rects 86 89 2048 (by decide) (by decide)

private theorem strip25 : Covers rects 89 93 2048 :=
  covers_strip rects 89 93 2048 (by decide) (by decide)

private theorem strip26 : Covers rects 93 96 2048 :=
  covers_strip rects 93 96 2048 (by decide) (by decide)

private theorem strip27 : Covers rects 96 100 2048 :=
  covers_strip rects 96 100 2048 (by decide) (by decide)

private theorem strip28 : Covers rects 100 103 2048 :=
  covers_strip rects 100 103 2048 (by decide) (by decide)

private theorem strip29 : Covers rects 103 107 2048 :=
  covers_strip rects 103 107 2048 (by decide) (by decide)

private theorem strip30 : Covers rects 107 111 2048 :=
  covers_strip rects 107 111 2048 (by decide) (by decide)

private theorem strip31 : Covers rects 111 115 2048 :=
  covers_strip rects 111 115 2048 (by decide) (by decide)

private theorem strip32 : Covers rects 115 118 2048 :=
  covers_strip rects 115 118 2048 (by decide) (by decide)

private theorem strip33 : Covers rects 118 122 2048 :=
  covers_strip rects 118 122 2048 (by decide) (by decide)

private theorem strip34 : Covers rects 122 125 2048 :=
  covers_strip rects 122 125 2048 (by decide) (by decide)

private theorem strip35 : Covers rects 125 129 2048 :=
  covers_strip rects 125 129 2048 (by decide) (by decide)

private theorem strip36 : Covers rects 129 136 2048 :=
  covers_strip rects 129 136 2048 (by decide) (by decide)

private theorem strip37 : Covers rects 136 144 2048 :=
  covers_strip rects 136 144 2048 (by decide) (by decide)

private theorem strip38 : Covers rects 144 151 2048 :=
  covers_strip rects 144 151 2048 (by decide) (by decide)

private theorem strip39 : Covers rects 151 158 2048 :=
  covers_strip rects 151 158 2048 (by decide) (by decide)

private theorem strip40 : Covers rects 158 165 2048 :=
  covers_strip rects 158 165 2048 (by decide) (by decide)

private theorem strip41 : Covers rects 165 173 2048 :=
  covers_strip rects 165 173 2048 (by decide) (by decide)

private theorem strip42 : Covers rects 173 180 2048 :=
  covers_strip rects 173 180 2048 (by decide) (by decide)

private theorem strip43 : Covers rects 180 187 2048 :=
  covers_strip rects 180 187 2048 (by decide) (by decide)

private theorem strip44 : Covers rects 187 194 2048 :=
  covers_strip rects 187 194 2048 (by decide) (by decide)

private theorem strip45 : Covers rects 194 202 2048 :=
  covers_strip rects 194 202 2048 (by decide) (by decide)

private theorem strip46 : Covers rects 202 209 2048 :=
  covers_strip rects 202 209 2048 (by decide) (by decide)

private theorem strip47 : Covers rects 209 216 2048 :=
  covers_strip rects 209 216 2048 (by decide) (by decide)

private theorem strip48 : Covers rects 216 223 2048 :=
  covers_strip rects 216 223 2048 (by decide) (by decide)

private theorem strip49 : Covers rects 223 231 2048 :=
  covers_strip rects 223 231 2048 (by decide) (by decide)

private theorem strip50 : Covers rects 231 238 2048 :=
  covers_strip rects 231 238 2048 (by decide) (by decide)

private theorem strip51 : Covers rects 238 245 2048 :=
  covers_strip rects 238 245 2048 (by decide) (by decide)

private theorem strip52 : Covers rects 245 252 2048 :=
  covers_strip rects 245 252 2048 (by decide) (by decide)

private theorem strip53 : Covers rects 252 260 2048 :=
  covers_strip rects 252 260 2048 (by decide) (by decide)

private theorem strip54 : Covers rects 260 267 2048 :=
  covers_strip rects 260 267 2048 (by decide) (by decide)

private theorem strip55 : Covers rects 267 274 2048 :=
  covers_strip rects 267 274 2048 (by decide) (by decide)

private theorem strip56 : Covers rects 274 281 2048 :=
  covers_strip rects 274 281 2048 (by decide) (by decide)

private theorem strip57 : Covers rects 281 289 2048 :=
  covers_strip rects 281 289 2048 (by decide) (by decide)

private theorem strip58 : Covers rects 289 296 2048 :=
  covers_strip rects 289 296 2048 (by decide) (by decide)

private theorem strip59 : Covers rects 296 303 2048 :=
  covers_strip rects 296 303 2048 (by decide) (by decide)

private theorem strip60 : Covers rects 303 310 2048 :=
  covers_strip rects 303 310 2048 (by decide) (by decide)

private theorem strip61 : Covers rects 310 318 2048 :=
  covers_strip rects 310 318 2048 (by decide) (by decide)

private theorem strip62 : Covers rects 318 332 2048 :=
  covers_strip rects 318 332 2048 (by decide) (by decide)

private theorem strip63 : Covers rects 332 347 2048 :=
  covers_strip rects 332 347 2048 (by decide) (by decide)

private theorem strip64 : Covers rects 347 361 2048 :=
  covers_strip rects 347 361 2048 (by decide) (by decide)

private theorem strip65 : Covers rects 361 376 2048 :=
  covers_strip rects 361 376 2048 (by decide) (by decide)

private theorem strip66 : Covers rects 376 405 2048 :=
  covers_strip rects 376 405 2048 (by decide) (by decide)

private theorem strip67 : Covers rects 405 434 2048 :=
  covers_strip rects 405 434 2048 (by decide) (by decide)

private theorem strip68 : Covers rects 434 463 2048 :=
  covers_strip rects 434 463 2048 (by decide) (by decide)

private theorem strip69 : Covers rects 463 521 2048 :=
  covers_strip rects 463 521 2048 (by decide) (by decide)

private theorem strip70 : Covers rects 521 579 2048 :=
  covers_strip rects 521 579 2048 (by decide) (by decide)

private theorem strip71 : Covers rects 579 637 2048 :=
  covers_strip rects 579 637 2048 (by decide) (by decide)

private theorem strip72 : Covers rects 637 695 2048 :=
  covers_strip rects 637 695 2048 (by decide) (by decide)

private theorem strip73 : Covers rects 695 753 2048 :=
  covers_strip rects 695 753 2048 (by decide) (by decide)

private theorem strip74 : Covers rects 753 811 2048 :=
  covers_strip rects 753 811 2048 (by decide) (by decide)

private theorem strip75 : Covers rects 811 869 2048 :=
  covers_strip rects 811 869 2048 (by decide) (by decide)

private theorem strip76 : Covers rects 869 898 2048 :=
  covers_strip rects 869 898 2048 (by decide) (by decide)

private theorem strip77 : Covers rects 898 912 2048 :=
  covers_strip rects 898 912 2048 (by decide) (by decide)

private theorem strip78 : Covers rects 912 927 2048 :=
  covers_strip rects 912 927 2048 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 2048 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 strip3)) (covers_join (covers_join strip4 strip5) (covers_join strip6 (covers_join strip7 strip8)))) (covers_join (covers_join (covers_join strip9 strip10) (covers_join strip11 (covers_join strip12 strip13))) (covers_join (covers_join strip14 strip15) (covers_join strip16 (covers_join strip17 strip18))))) (covers_join (covers_join (covers_join (covers_join strip19 strip20) (covers_join strip21 (covers_join strip22 strip23))) (covers_join (covers_join strip24 strip25) (covers_join strip26 (covers_join strip27 strip28)))) (covers_join (covers_join (covers_join strip29 strip30) (covers_join strip31 (covers_join strip32 strip33))) (covers_join (covers_join strip34 strip35) (covers_join strip36 (covers_join strip37 strip38)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip39 strip40) (covers_join strip41 (covers_join strip42 strip43))) (covers_join (covers_join strip44 strip45) (covers_join strip46 (covers_join strip47 strip48)))) (covers_join (covers_join (covers_join strip49 strip50) (covers_join strip51 (covers_join strip52 strip53))) (covers_join (covers_join strip54 strip55) (covers_join strip56 (covers_join strip57 strip58))))) (covers_join (covers_join (covers_join (covers_join strip59 strip60) (covers_join strip61 (covers_join strip62 strip63))) (covers_join (covers_join strip64 strip65) (covers_join strip66 (covers_join strip67 strip68)))) (covers_join (covers_join (covers_join strip69 strip70) (covers_join strip71 (covers_join strip72 strip73))) (covers_join (covers_join strip74 strip75) (covers_join strip76 (covers_join strip77 strip78)))))))
end Landau.Archive0526.Slab20
