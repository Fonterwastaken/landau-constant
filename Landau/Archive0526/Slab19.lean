import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab19
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨0, 3, 0, 4607⟩,
  ⟨3, 5, 0, 4607⟩,
  ⟨5, 7, 0, 4607⟩,
  ⟨7, 10, 0, 4607⟩,
  ⟨10, 12, 0, 4607⟩,
  ⟨12, 14, 0, 4607⟩,
  ⟨14, 17, 0, 4607⟩,
  ⟨17, 19, 0, 4607⟩,
  ⟨19, 21, 0, 4607⟩,
  ⟨21, 24, 0, 4607⟩,
  ⟨24, 26, 0, 4607⟩,
  ⟨26, 28, 0, 4607⟩,
  ⟨28, 31, 0, 4607⟩,
  ⟨31, 33, 0, 4607⟩,
  ⟨33, 35, 0, 4607⟩,
  ⟨35, 38, 0, 4607⟩,
  ⟨38, 40, 0, 4607⟩,
  ⟨40, 42, 0, 4607⟩,
  ⟨42, 45, 0, 4607⟩,
  ⟨45, 47, 0, 4607⟩,
  ⟨47, 49, 0, 4607⟩,
  ⟨49, 51, 0, 4607⟩,
  ⟨51, 53, 0, 4607⟩,
  ⟨53, 55, 0, 4607⟩,
  ⟨55, 57, 0, 4607⟩,
  ⟨57, 60, 0, 4607⟩,
  ⟨60, 62, 0, 4607⟩,
  ⟨62, 64, 0, 4607⟩,
  ⟨78, 80, 0, 4607⟩,
  ⟨96, 98, 0, 4607⟩,
  ⟨98, 100, 0, 4607⟩,
  ⟨100, 103, 0, 4607⟩,
  ⟨103, 105, 0, 4607⟩,
  ⟨105, 107, 0, 4607⟩,
  ⟨107, 111, 0, 4607⟩,
  ⟨111, 115, 0, 4607⟩,
  ⟨115, 118, 0, 4607⟩,
  ⟨118, 122, 0, 4607⟩,
  ⟨122, 125, 0, 4607⟩,
  ⟨125, 129, 0, 4607⟩,
  ⟨129, 132, 0, 4607⟩,
  ⟨132, 136, 0, 4607⟩,
  ⟨136, 144, 0, 4607⟩,
  ⟨144, 151, 0, 4607⟩,
  ⟨151, 158, 0, 4607⟩,
  ⟨158, 161, 0, 4607⟩,
  ⟨161, 165, 0, 4607⟩,
  ⟨165, 169, 0, 4607⟩,
  ⟨169, 173, 0, 4607⟩,
  ⟨173, 180, 0, 4607⟩,
  ⟨180, 187, 0, 4607⟩,
  ⟨187, 194, 0, 4607⟩,
  ⟨194, 202, 0, 4607⟩,
  ⟨202, 209, 0, 4607⟩,
  ⟨209, 216, 0, 4607⟩,
  ⟨216, 223, 0, 4607⟩,
  ⟨223, 231, 0, 4607⟩,
  ⟨231, 238, 0, 4607⟩,
  ⟨238, 245, 0, 4607⟩,
  ⟨245, 252, 0, 4607⟩,
  ⟨252, 260, 0, 4607⟩,
  ⟨260, 267, 0, 4607⟩,
  ⟨267, 274, 0, 4607⟩,
  ⟨274, 281, 0, 4607⟩,
  ⟨281, 289, 0, 4607⟩,
  ⟨289, 296, 0, 4607⟩,
  ⟨296, 303, 0, 4607⟩,
  ⟨303, 310, 0, 4607⟩,
  ⟨310, 318, 0, 4607⟩,
  ⟨318, 332, 0, 4607⟩,
  ⟨332, 347, 0, 4607⟩,
  ⟨347, 361, 0, 4607⟩,
  ⟨361, 376, 0, 4607⟩,
  ⟨376, 405, 0, 4607⟩,
  ⟨405, 434, 0, 4607⟩,
  ⟨434, 463, 0, 4607⟩,
  ⟨463, 521, 0, 4607⟩,
  ⟨521, 579, 0, 4607⟩,
  ⟨579, 637, 0, 4607⟩,
  ⟨637, 695, 0, 4607⟩,
  ⟨695, 753, 0, 4607⟩,
  ⟨753, 811, 0, 4607⟩,
  ⟨811, 869, 0, 4607⟩,
  ⟨869, 898, 0, 4607⟩,
  ⟨898, 912, 0, 4607⟩,
  ⟨912, 919, 0, 4607⟩,
  ⟨919, 927, 0, 4607⟩,
  ⟨64, 67, 0, 2303⟩,
  ⟨67, 69, 0, 2303⟩,
  ⟨69, 71, 0, 2303⟩,
  ⟨71, 74, 0, 2303⟩,
  ⟨74, 76, 0, 2303⟩,
  ⟨76, 78, 0, 2303⟩,
  ⟨80, 82, 0, 2303⟩,
  ⟨82, 84, 0, 2303⟩,
  ⟨84, 86, 0, 2303⟩,
  ⟨86, 89, 0, 2303⟩,
  ⟨89, 91, 0, 2303⟩,
  ⟨91, 93, 0, 2303⟩,
  ⟨93, 96, 0, 2303⟩,
  ⟨64, 67, 2303, 4607⟩,
  ⟨67, 69, 2303, 4607⟩,
  ⟨69, 71, 2303, 4607⟩,
  ⟨71, 74, 2303, 4607⟩,
  ⟨74, 76, 2303, 4607⟩,
  ⟨76, 78, 2303, 4607⟩,
  ⟨80, 82, 2303, 4607⟩,
  ⟨82, 84, 2303, 4607⟩,
  ⟨84, 86, 2303, 4607⟩,
  ⟨86, 89, 2303, 4607⟩,
  ⟨89, 91, 2303, 4607⟩,
  ⟨91, 93, 2303, 4607⟩,
  ⟨93, 96, 2303, 4607⟩
]

private theorem strip0 : Covers rects 0 3 4607 :=
  covers_strip rects 0 3 4607 (by decide) (by decide)

private theorem strip1 : Covers rects 3 5 4607 :=
  covers_strip rects 3 5 4607 (by decide) (by decide)

private theorem strip2 : Covers rects 5 7 4607 :=
  covers_strip rects 5 7 4607 (by decide) (by decide)

private theorem strip3 : Covers rects 7 10 4607 :=
  covers_strip rects 7 10 4607 (by decide) (by decide)

private theorem strip4 : Covers rects 10 12 4607 :=
  covers_strip rects 10 12 4607 (by decide) (by decide)

private theorem strip5 : Covers rects 12 14 4607 :=
  covers_strip rects 12 14 4607 (by decide) (by decide)

private theorem strip6 : Covers rects 14 17 4607 :=
  covers_strip rects 14 17 4607 (by decide) (by decide)

private theorem strip7 : Covers rects 17 19 4607 :=
  covers_strip rects 17 19 4607 (by decide) (by decide)

private theorem strip8 : Covers rects 19 21 4607 :=
  covers_strip rects 19 21 4607 (by decide) (by decide)

private theorem strip9 : Covers rects 21 24 4607 :=
  covers_strip rects 21 24 4607 (by decide) (by decide)

private theorem strip10 : Covers rects 24 26 4607 :=
  covers_strip rects 24 26 4607 (by decide) (by decide)

private theorem strip11 : Covers rects 26 28 4607 :=
  covers_strip rects 26 28 4607 (by decide) (by decide)

private theorem strip12 : Covers rects 28 31 4607 :=
  covers_strip rects 28 31 4607 (by decide) (by decide)

private theorem strip13 : Covers rects 31 33 4607 :=
  covers_strip rects 31 33 4607 (by decide) (by decide)

private theorem strip14 : Covers rects 33 35 4607 :=
  covers_strip rects 33 35 4607 (by decide) (by decide)

private theorem strip15 : Covers rects 35 38 4607 :=
  covers_strip rects 35 38 4607 (by decide) (by decide)

private theorem strip16 : Covers rects 38 40 4607 :=
  covers_strip rects 38 40 4607 (by decide) (by decide)

private theorem strip17 : Covers rects 40 42 4607 :=
  covers_strip rects 40 42 4607 (by decide) (by decide)

private theorem strip18 : Covers rects 42 45 4607 :=
  covers_strip rects 42 45 4607 (by decide) (by decide)

private theorem strip19 : Covers rects 45 47 4607 :=
  covers_strip rects 45 47 4607 (by decide) (by decide)

private theorem strip20 : Covers rects 47 49 4607 :=
  covers_strip rects 47 49 4607 (by decide) (by decide)

private theorem strip21 : Covers rects 49 51 4607 :=
  covers_strip rects 49 51 4607 (by decide) (by decide)

private theorem strip22 : Covers rects 51 53 4607 :=
  covers_strip rects 51 53 4607 (by decide) (by decide)

private theorem strip23 : Covers rects 53 55 4607 :=
  covers_strip rects 53 55 4607 (by decide) (by decide)

private theorem strip24 : Covers rects 55 57 4607 :=
  covers_strip rects 55 57 4607 (by decide) (by decide)

private theorem strip25 : Covers rects 57 60 4607 :=
  covers_strip rects 57 60 4607 (by decide) (by decide)

private theorem strip26 : Covers rects 60 62 4607 :=
  covers_strip rects 60 62 4607 (by decide) (by decide)

private theorem strip27 : Covers rects 62 64 4607 :=
  covers_strip rects 62 64 4607 (by decide) (by decide)

private theorem strip28 : Covers rects 64 67 4607 :=
  covers_strip rects 64 67 4607 (by decide) (by decide)

private theorem strip29 : Covers rects 67 69 4607 :=
  covers_strip rects 67 69 4607 (by decide) (by decide)

private theorem strip30 : Covers rects 69 71 4607 :=
  covers_strip rects 69 71 4607 (by decide) (by decide)

private theorem strip31 : Covers rects 71 74 4607 :=
  covers_strip rects 71 74 4607 (by decide) (by decide)

private theorem strip32 : Covers rects 74 76 4607 :=
  covers_strip rects 74 76 4607 (by decide) (by decide)

private theorem strip33 : Covers rects 76 78 4607 :=
  covers_strip rects 76 78 4607 (by decide) (by decide)

private theorem strip34 : Covers rects 78 80 4607 :=
  covers_strip rects 78 80 4607 (by decide) (by decide)

private theorem strip35 : Covers rects 80 82 4607 :=
  covers_strip rects 80 82 4607 (by decide) (by decide)

private theorem strip36 : Covers rects 82 84 4607 :=
  covers_strip rects 82 84 4607 (by decide) (by decide)

private theorem strip37 : Covers rects 84 86 4607 :=
  covers_strip rects 84 86 4607 (by decide) (by decide)

private theorem strip38 : Covers rects 86 89 4607 :=
  covers_strip rects 86 89 4607 (by decide) (by decide)

private theorem strip39 : Covers rects 89 91 4607 :=
  covers_strip rects 89 91 4607 (by decide) (by decide)

private theorem strip40 : Covers rects 91 93 4607 :=
  covers_strip rects 91 93 4607 (by decide) (by decide)

private theorem strip41 : Covers rects 93 96 4607 :=
  covers_strip rects 93 96 4607 (by decide) (by decide)

private theorem strip42 : Covers rects 96 98 4607 :=
  covers_strip rects 96 98 4607 (by decide) (by decide)

private theorem strip43 : Covers rects 98 100 4607 :=
  covers_strip rects 98 100 4607 (by decide) (by decide)

private theorem strip44 : Covers rects 100 103 4607 :=
  covers_strip rects 100 103 4607 (by decide) (by decide)

private theorem strip45 : Covers rects 103 105 4607 :=
  covers_strip rects 103 105 4607 (by decide) (by decide)

private theorem strip46 : Covers rects 105 107 4607 :=
  covers_strip rects 105 107 4607 (by decide) (by decide)

private theorem strip47 : Covers rects 107 111 4607 :=
  covers_strip rects 107 111 4607 (by decide) (by decide)

private theorem strip48 : Covers rects 111 115 4607 :=
  covers_strip rects 111 115 4607 (by decide) (by decide)

private theorem strip49 : Covers rects 115 118 4607 :=
  covers_strip rects 115 118 4607 (by decide) (by decide)

private theorem strip50 : Covers rects 118 122 4607 :=
  covers_strip rects 118 122 4607 (by decide) (by decide)

private theorem strip51 : Covers rects 122 125 4607 :=
  covers_strip rects 122 125 4607 (by decide) (by decide)

private theorem strip52 : Covers rects 125 129 4607 :=
  covers_strip rects 125 129 4607 (by decide) (by decide)

private theorem strip53 : Covers rects 129 132 4607 :=
  covers_strip rects 129 132 4607 (by decide) (by decide)

private theorem strip54 : Covers rects 132 136 4607 :=
  covers_strip rects 132 136 4607 (by decide) (by decide)

private theorem strip55 : Covers rects 136 144 4607 :=
  covers_strip rects 136 144 4607 (by decide) (by decide)

private theorem strip56 : Covers rects 144 151 4607 :=
  covers_strip rects 144 151 4607 (by decide) (by decide)

private theorem strip57 : Covers rects 151 158 4607 :=
  covers_strip rects 151 158 4607 (by decide) (by decide)

private theorem strip58 : Covers rects 158 161 4607 :=
  covers_strip rects 158 161 4607 (by decide) (by decide)

private theorem strip59 : Covers rects 161 165 4607 :=
  covers_strip rects 161 165 4607 (by decide) (by decide)

private theorem strip60 : Covers rects 165 169 4607 :=
  covers_strip rects 165 169 4607 (by decide) (by decide)

private theorem strip61 : Covers rects 169 173 4607 :=
  covers_strip rects 169 173 4607 (by decide) (by decide)

private theorem strip62 : Covers rects 173 180 4607 :=
  covers_strip rects 173 180 4607 (by decide) (by decide)

private theorem strip63 : Covers rects 180 187 4607 :=
  covers_strip rects 180 187 4607 (by decide) (by decide)

private theorem strip64 : Covers rects 187 194 4607 :=
  covers_strip rects 187 194 4607 (by decide) (by decide)

private theorem strip65 : Covers rects 194 202 4607 :=
  covers_strip rects 194 202 4607 (by decide) (by decide)

private theorem strip66 : Covers rects 202 209 4607 :=
  covers_strip rects 202 209 4607 (by decide) (by decide)

private theorem strip67 : Covers rects 209 216 4607 :=
  covers_strip rects 209 216 4607 (by decide) (by decide)

private theorem strip68 : Covers rects 216 223 4607 :=
  covers_strip rects 216 223 4607 (by decide) (by decide)

private theorem strip69 : Covers rects 223 231 4607 :=
  covers_strip rects 223 231 4607 (by decide) (by decide)

private theorem strip70 : Covers rects 231 238 4607 :=
  covers_strip rects 231 238 4607 (by decide) (by decide)

private theorem strip71 : Covers rects 238 245 4607 :=
  covers_strip rects 238 245 4607 (by decide) (by decide)

private theorem strip72 : Covers rects 245 252 4607 :=
  covers_strip rects 245 252 4607 (by decide) (by decide)

private theorem strip73 : Covers rects 252 260 4607 :=
  covers_strip rects 252 260 4607 (by decide) (by decide)

private theorem strip74 : Covers rects 260 267 4607 :=
  covers_strip rects 260 267 4607 (by decide) (by decide)

private theorem strip75 : Covers rects 267 274 4607 :=
  covers_strip rects 267 274 4607 (by decide) (by decide)

private theorem strip76 : Covers rects 274 281 4607 :=
  covers_strip rects 274 281 4607 (by decide) (by decide)

private theorem strip77 : Covers rects 281 289 4607 :=
  covers_strip rects 281 289 4607 (by decide) (by decide)

private theorem strip78 : Covers rects 289 296 4607 :=
  covers_strip rects 289 296 4607 (by decide) (by decide)

private theorem strip79 : Covers rects 296 303 4607 :=
  covers_strip rects 296 303 4607 (by decide) (by decide)

private theorem strip80 : Covers rects 303 310 4607 :=
  covers_strip rects 303 310 4607 (by decide) (by decide)

private theorem strip81 : Covers rects 310 318 4607 :=
  covers_strip rects 310 318 4607 (by decide) (by decide)

private theorem strip82 : Covers rects 318 332 4607 :=
  covers_strip rects 318 332 4607 (by decide) (by decide)

private theorem strip83 : Covers rects 332 347 4607 :=
  covers_strip rects 332 347 4607 (by decide) (by decide)

private theorem strip84 : Covers rects 347 361 4607 :=
  covers_strip rects 347 361 4607 (by decide) (by decide)

private theorem strip85 : Covers rects 361 376 4607 :=
  covers_strip rects 361 376 4607 (by decide) (by decide)

private theorem strip86 : Covers rects 376 405 4607 :=
  covers_strip rects 376 405 4607 (by decide) (by decide)

private theorem strip87 : Covers rects 405 434 4607 :=
  covers_strip rects 405 434 4607 (by decide) (by decide)

private theorem strip88 : Covers rects 434 463 4607 :=
  covers_strip rects 434 463 4607 (by decide) (by decide)

private theorem strip89 : Covers rects 463 521 4607 :=
  covers_strip rects 463 521 4607 (by decide) (by decide)

private theorem strip90 : Covers rects 521 579 4607 :=
  covers_strip rects 521 579 4607 (by decide) (by decide)

private theorem strip91 : Covers rects 579 637 4607 :=
  covers_strip rects 579 637 4607 (by decide) (by decide)

private theorem strip92 : Covers rects 637 695 4607 :=
  covers_strip rects 637 695 4607 (by decide) (by decide)

private theorem strip93 : Covers rects 695 753 4607 :=
  covers_strip rects 695 753 4607 (by decide) (by decide)

private theorem strip94 : Covers rects 753 811 4607 :=
  covers_strip rects 753 811 4607 (by decide) (by decide)

private theorem strip95 : Covers rects 811 869 4607 :=
  covers_strip rects 811 869 4607 (by decide) (by decide)

private theorem strip96 : Covers rects 869 898 4607 :=
  covers_strip rects 869 898 4607 (by decide) (by decide)

private theorem strip97 : Covers rects 898 912 4607 :=
  covers_strip rects 898 912 4607 (by decide) (by decide)

private theorem strip98 : Covers rects 912 919 4607 :=
  covers_strip rects 912 919 4607 (by decide) (by decide)

private theorem strip99 : Covers rects 919 927 4607 :=
  covers_strip rects 919 927 4607 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 4607 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 (covers_join strip1 strip2)) (covers_join strip3 (covers_join strip4 strip5))) (covers_join (covers_join strip6 (covers_join strip7 strip8)) (covers_join strip9 (covers_join strip10 strip11)))) (covers_join (covers_join (covers_join strip12 (covers_join strip13 strip14)) (covers_join strip15 (covers_join strip16 strip17))) (covers_join (covers_join strip18 (covers_join strip19 strip20)) (covers_join (covers_join strip21 strip22) (covers_join strip23 strip24))))) (covers_join (covers_join (covers_join (covers_join strip25 (covers_join strip26 strip27)) (covers_join strip28 (covers_join strip29 strip30))) (covers_join (covers_join strip31 (covers_join strip32 strip33)) (covers_join strip34 (covers_join strip35 strip36)))) (covers_join (covers_join (covers_join strip37 (covers_join strip38 strip39)) (covers_join strip40 (covers_join strip41 strip42))) (covers_join (covers_join strip43 (covers_join strip44 strip45)) (covers_join (covers_join strip46 strip47) (covers_join strip48 strip49)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip50 (covers_join strip51 strip52)) (covers_join strip53 (covers_join strip54 strip55))) (covers_join (covers_join strip56 (covers_join strip57 strip58)) (covers_join strip59 (covers_join strip60 strip61)))) (covers_join (covers_join (covers_join strip62 (covers_join strip63 strip64)) (covers_join strip65 (covers_join strip66 strip67))) (covers_join (covers_join strip68 (covers_join strip69 strip70)) (covers_join (covers_join strip71 strip72) (covers_join strip73 strip74))))) (covers_join (covers_join (covers_join (covers_join strip75 (covers_join strip76 strip77)) (covers_join strip78 (covers_join strip79 strip80))) (covers_join (covers_join strip81 (covers_join strip82 strip83)) (covers_join strip84 (covers_join strip85 strip86)))) (covers_join (covers_join (covers_join strip87 (covers_join strip88 strip89)) (covers_join strip90 (covers_join strip91 strip92))) (covers_join (covers_join strip93 (covers_join strip94 strip95)) (covers_join (covers_join strip96 strip97) (covers_join strip98 strip99)))))))
end Landau.Archive0526.Slab19
