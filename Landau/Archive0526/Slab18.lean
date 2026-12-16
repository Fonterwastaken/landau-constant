import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab18
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨100, 103, 0, 7166⟩,
  ⟨103, 107, 0, 7166⟩,
  ⟨107, 111, 0, 7166⟩,
  ⟨111, 115, 0, 7166⟩,
  ⟨115, 118, 0, 7166⟩,
  ⟨118, 122, 0, 7166⟩,
  ⟨129, 132, 0, 7166⟩,
  ⟨132, 136, 0, 7166⟩,
  ⟨136, 140, 0, 7166⟩,
  ⟨140, 144, 0, 7166⟩,
  ⟨144, 151, 0, 7166⟩,
  ⟨151, 158, 0, 7166⟩,
  ⟨158, 161, 0, 7166⟩,
  ⟨161, 165, 0, 7166⟩,
  ⟨165, 169, 0, 7166⟩,
  ⟨169, 173, 0, 7166⟩,
  ⟨173, 180, 0, 7166⟩,
  ⟨180, 187, 0, 7166⟩,
  ⟨187, 194, 0, 7166⟩,
  ⟨194, 202, 0, 7166⟩,
  ⟨202, 209, 0, 7166⟩,
  ⟨209, 216, 0, 7166⟩,
  ⟨216, 223, 0, 7166⟩,
  ⟨223, 231, 0, 7166⟩,
  ⟨231, 238, 0, 7166⟩,
  ⟨238, 245, 0, 7166⟩,
  ⟨245, 252, 0, 7166⟩,
  ⟨252, 260, 0, 7166⟩,
  ⟨260, 267, 0, 7166⟩,
  ⟨267, 274, 0, 7166⟩,
  ⟨274, 281, 0, 7166⟩,
  ⟨281, 289, 0, 7166⟩,
  ⟨289, 296, 0, 7166⟩,
  ⟨296, 303, 0, 7166⟩,
  ⟨303, 310, 0, 7166⟩,
  ⟨310, 318, 0, 7166⟩,
  ⟨318, 332, 0, 7166⟩,
  ⟨332, 347, 0, 7166⟩,
  ⟨347, 361, 0, 7166⟩,
  ⟨361, 376, 0, 7166⟩,
  ⟨376, 405, 0, 7166⟩,
  ⟨405, 434, 0, 7166⟩,
  ⟨434, 463, 0, 7166⟩,
  ⟨463, 521, 0, 7166⟩,
  ⟨521, 579, 0, 7166⟩,
  ⟨579, 637, 0, 7166⟩,
  ⟨637, 695, 0, 7166⟩,
  ⟨695, 753, 0, 7166⟩,
  ⟨753, 811, 0, 7166⟩,
  ⟨811, 869, 0, 7166⟩,
  ⟨869, 898, 0, 7166⟩,
  ⟨898, 912, 0, 7166⟩,
  ⟨912, 919, 0, 7166⟩,
  ⟨919, 927, 0, 7166⟩,
  ⟨0, 3, 0, 3583⟩,
  ⟨3, 5, 0, 3583⟩,
  ⟨5, 7, 0, 3583⟩,
  ⟨7, 10, 0, 3583⟩,
  ⟨10, 12, 0, 3583⟩,
  ⟨12, 14, 0, 3583⟩,
  ⟨14, 17, 0, 3583⟩,
  ⟨17, 21, 0, 3583⟩,
  ⟨21, 24, 0, 3583⟩,
  ⟨24, 28, 0, 3583⟩,
  ⟨28, 31, 0, 3583⟩,
  ⟨31, 35, 0, 3583⟩,
  ⟨35, 38, 0, 3583⟩,
  ⟨38, 42, 0, 3583⟩,
  ⟨42, 45, 0, 3583⟩,
  ⟨45, 49, 0, 3583⟩,
  ⟨49, 51, 0, 3583⟩,
  ⟨51, 53, 0, 3583⟩,
  ⟨53, 55, 0, 3583⟩,
  ⟨55, 57, 0, 3583⟩,
  ⟨57, 58, 0, 3583⟩,
  ⟨58, 60, 0, 3583⟩,
  ⟨60, 62, 0, 3583⟩,
  ⟨62, 64, 0, 3583⟩,
  ⟨64, 65, 0, 3583⟩,
  ⟨69, 71, 0, 3583⟩,
  ⟨71, 72, 0, 3583⟩,
  ⟨72, 74, 0, 3583⟩,
  ⟨74, 76, 0, 3583⟩,
  ⟨76, 78, 0, 3583⟩,
  ⟨78, 80, 0, 3583⟩,
  ⟨80, 82, 0, 3583⟩,
  ⟨82, 84, 0, 3583⟩,
  ⟨84, 86, 0, 3583⟩,
  ⟨86, 87, 0, 3583⟩,
  ⟨87, 89, 0, 3583⟩,
  ⟨89, 91, 0, 3583⟩,
  ⟨91, 93, 0, 3583⟩,
  ⟨93, 96, 0, 3583⟩,
  ⟨96, 98, 0, 3583⟩,
  ⟨98, 100, 0, 3583⟩,
  ⟨122, 125, 0, 3583⟩,
  ⟨125, 129, 0, 3583⟩,
  ⟨65, 67, 0, 1791⟩,
  ⟨67, 69, 0, 1791⟩,
  ⟨65, 67, 1791, 3583⟩,
  ⟨67, 69, 1791, 3583⟩,
  ⟨0, 3, 3583, 7166⟩,
  ⟨3, 7, 3583, 7166⟩,
  ⟨7, 10, 3583, 7166⟩,
  ⟨10, 14, 3583, 7166⟩,
  ⟨14, 17, 3583, 7166⟩,
  ⟨17, 21, 3583, 7166⟩,
  ⟨21, 24, 3583, 7166⟩,
  ⟨24, 28, 3583, 7166⟩,
  ⟨28, 31, 3583, 7166⟩,
  ⟨31, 35, 3583, 7166⟩,
  ⟨35, 38, 3583, 7166⟩,
  ⟨38, 42, 3583, 7166⟩,
  ⟨42, 45, 3583, 7166⟩,
  ⟨45, 47, 3583, 7166⟩,
  ⟨47, 49, 3583, 7166⟩,
  ⟨49, 51, 3583, 7166⟩,
  ⟨51, 53, 3583, 7166⟩,
  ⟨53, 55, 3583, 7166⟩,
  ⟨55, 57, 3583, 7166⟩,
  ⟨57, 60, 3583, 7166⟩,
  ⟨60, 62, 3583, 7166⟩,
  ⟨62, 64, 3583, 7166⟩,
  ⟨64, 67, 3583, 7166⟩,
  ⟨67, 69, 3583, 7166⟩,
  ⟨69, 71, 3583, 7166⟩,
  ⟨71, 74, 3583, 7166⟩,
  ⟨74, 76, 3583, 7166⟩,
  ⟨76, 78, 3583, 7166⟩,
  ⟨78, 80, 3583, 7166⟩,
  ⟨82, 84, 3583, 7166⟩,
  ⟨84, 86, 3583, 7166⟩,
  ⟨86, 87, 3583, 7166⟩,
  ⟨87, 89, 3583, 7166⟩,
  ⟨89, 91, 3583, 7166⟩,
  ⟨91, 93, 3583, 7166⟩,
  ⟨93, 96, 3583, 7166⟩,
  ⟨96, 100, 3583, 7166⟩,
  ⟨122, 125, 3583, 7166⟩,
  ⟨125, 129, 3583, 7166⟩,
  ⟨80, 82, 3583, 5374⟩,
  ⟨80, 82, 5374, 7166⟩
]

private theorem strip0 : Covers rects 0 3 7166 :=
  covers_strip rects 0 3 7166 (by decide) (by decide)

private theorem strip1 : Covers rects 3 5 7166 :=
  covers_strip rects 3 5 7166 (by decide) (by decide)

private theorem strip2 : Covers rects 5 7 7166 :=
  covers_strip rects 5 7 7166 (by decide) (by decide)

private theorem strip3 : Covers rects 7 10 7166 :=
  covers_strip rects 7 10 7166 (by decide) (by decide)

private theorem strip4 : Covers rects 10 12 7166 :=
  covers_strip rects 10 12 7166 (by decide) (by decide)

private theorem strip5 : Covers rects 12 14 7166 :=
  covers_strip rects 12 14 7166 (by decide) (by decide)

private theorem strip6 : Covers rects 14 17 7166 :=
  covers_strip rects 14 17 7166 (by decide) (by decide)

private theorem strip7 : Covers rects 17 21 7166 :=
  covers_strip rects 17 21 7166 (by decide) (by decide)

private theorem strip8 : Covers rects 21 24 7166 :=
  covers_strip rects 21 24 7166 (by decide) (by decide)

private theorem strip9 : Covers rects 24 28 7166 :=
  covers_strip rects 24 28 7166 (by decide) (by decide)

private theorem strip10 : Covers rects 28 31 7166 :=
  covers_strip rects 28 31 7166 (by decide) (by decide)

private theorem strip11 : Covers rects 31 35 7166 :=
  covers_strip rects 31 35 7166 (by decide) (by decide)

private theorem strip12 : Covers rects 35 38 7166 :=
  covers_strip rects 35 38 7166 (by decide) (by decide)

private theorem strip13 : Covers rects 38 42 7166 :=
  covers_strip rects 38 42 7166 (by decide) (by decide)

private theorem strip14 : Covers rects 42 45 7166 :=
  covers_strip rects 42 45 7166 (by decide) (by decide)

private theorem strip15 : Covers rects 45 47 7166 :=
  covers_strip rects 45 47 7166 (by decide) (by decide)

private theorem strip16 : Covers rects 47 49 7166 :=
  covers_strip rects 47 49 7166 (by decide) (by decide)

private theorem strip17 : Covers rects 49 51 7166 :=
  covers_strip rects 49 51 7166 (by decide) (by decide)

private theorem strip18 : Covers rects 51 53 7166 :=
  covers_strip rects 51 53 7166 (by decide) (by decide)

private theorem strip19 : Covers rects 53 55 7166 :=
  covers_strip rects 53 55 7166 (by decide) (by decide)

private theorem strip20 : Covers rects 55 57 7166 :=
  covers_strip rects 55 57 7166 (by decide) (by decide)

private theorem strip21 : Covers rects 57 58 7166 :=
  covers_strip rects 57 58 7166 (by decide) (by decide)

private theorem strip22 : Covers rects 58 60 7166 :=
  covers_strip rects 58 60 7166 (by decide) (by decide)

private theorem strip23 : Covers rects 60 62 7166 :=
  covers_strip rects 60 62 7166 (by decide) (by decide)

private theorem strip24 : Covers rects 62 64 7166 :=
  covers_strip rects 62 64 7166 (by decide) (by decide)

private theorem strip25 : Covers rects 64 65 7166 :=
  covers_strip rects 64 65 7166 (by decide) (by decide)

private theorem strip26 : Covers rects 65 67 7166 :=
  covers_strip rects 65 67 7166 (by decide) (by decide)

private theorem strip27 : Covers rects 67 69 7166 :=
  covers_strip rects 67 69 7166 (by decide) (by decide)

private theorem strip28 : Covers rects 69 71 7166 :=
  covers_strip rects 69 71 7166 (by decide) (by decide)

private theorem strip29 : Covers rects 71 72 7166 :=
  covers_strip rects 71 72 7166 (by decide) (by decide)

private theorem strip30 : Covers rects 72 74 7166 :=
  covers_strip rects 72 74 7166 (by decide) (by decide)

private theorem strip31 : Covers rects 74 76 7166 :=
  covers_strip rects 74 76 7166 (by decide) (by decide)

private theorem strip32 : Covers rects 76 78 7166 :=
  covers_strip rects 76 78 7166 (by decide) (by decide)

private theorem strip33 : Covers rects 78 80 7166 :=
  covers_strip rects 78 80 7166 (by decide) (by decide)

private theorem strip34 : Covers rects 80 82 7166 :=
  covers_strip rects 80 82 7166 (by decide) (by decide)

private theorem strip35 : Covers rects 82 84 7166 :=
  covers_strip rects 82 84 7166 (by decide) (by decide)

private theorem strip36 : Covers rects 84 86 7166 :=
  covers_strip rects 84 86 7166 (by decide) (by decide)

private theorem strip37 : Covers rects 86 87 7166 :=
  covers_strip rects 86 87 7166 (by decide) (by decide)

private theorem strip38 : Covers rects 87 89 7166 :=
  covers_strip rects 87 89 7166 (by decide) (by decide)

private theorem strip39 : Covers rects 89 91 7166 :=
  covers_strip rects 89 91 7166 (by decide) (by decide)

private theorem strip40 : Covers rects 91 93 7166 :=
  covers_strip rects 91 93 7166 (by decide) (by decide)

private theorem strip41 : Covers rects 93 96 7166 :=
  covers_strip rects 93 96 7166 (by decide) (by decide)

private theorem strip42 : Covers rects 96 98 7166 :=
  covers_strip rects 96 98 7166 (by decide) (by decide)

private theorem strip43 : Covers rects 98 100 7166 :=
  covers_strip rects 98 100 7166 (by decide) (by decide)

private theorem strip44 : Covers rects 100 103 7166 :=
  covers_strip rects 100 103 7166 (by decide) (by decide)

private theorem strip45 : Covers rects 103 107 7166 :=
  covers_strip rects 103 107 7166 (by decide) (by decide)

private theorem strip46 : Covers rects 107 111 7166 :=
  covers_strip rects 107 111 7166 (by decide) (by decide)

private theorem strip47 : Covers rects 111 115 7166 :=
  covers_strip rects 111 115 7166 (by decide) (by decide)

private theorem strip48 : Covers rects 115 118 7166 :=
  covers_strip rects 115 118 7166 (by decide) (by decide)

private theorem strip49 : Covers rects 118 122 7166 :=
  covers_strip rects 118 122 7166 (by decide) (by decide)

private theorem strip50 : Covers rects 122 125 7166 :=
  covers_strip rects 122 125 7166 (by decide) (by decide)

private theorem strip51 : Covers rects 125 129 7166 :=
  covers_strip rects 125 129 7166 (by decide) (by decide)

private theorem strip52 : Covers rects 129 132 7166 :=
  covers_strip rects 129 132 7166 (by decide) (by decide)

private theorem strip53 : Covers rects 132 136 7166 :=
  covers_strip rects 132 136 7166 (by decide) (by decide)

private theorem strip54 : Covers rects 136 140 7166 :=
  covers_strip rects 136 140 7166 (by decide) (by decide)

private theorem strip55 : Covers rects 140 144 7166 :=
  covers_strip rects 140 144 7166 (by decide) (by decide)

private theorem strip56 : Covers rects 144 151 7166 :=
  covers_strip rects 144 151 7166 (by decide) (by decide)

private theorem strip57 : Covers rects 151 158 7166 :=
  covers_strip rects 151 158 7166 (by decide) (by decide)

private theorem strip58 : Covers rects 158 161 7166 :=
  covers_strip rects 158 161 7166 (by decide) (by decide)

private theorem strip59 : Covers rects 161 165 7166 :=
  covers_strip rects 161 165 7166 (by decide) (by decide)

private theorem strip60 : Covers rects 165 169 7166 :=
  covers_strip rects 165 169 7166 (by decide) (by decide)

private theorem strip61 : Covers rects 169 173 7166 :=
  covers_strip rects 169 173 7166 (by decide) (by decide)

private theorem strip62 : Covers rects 173 180 7166 :=
  covers_strip rects 173 180 7166 (by decide) (by decide)

private theorem strip63 : Covers rects 180 187 7166 :=
  covers_strip rects 180 187 7166 (by decide) (by decide)

private theorem strip64 : Covers rects 187 194 7166 :=
  covers_strip rects 187 194 7166 (by decide) (by decide)

private theorem strip65 : Covers rects 194 202 7166 :=
  covers_strip rects 194 202 7166 (by decide) (by decide)

private theorem strip66 : Covers rects 202 209 7166 :=
  covers_strip rects 202 209 7166 (by decide) (by decide)

private theorem strip67 : Covers rects 209 216 7166 :=
  covers_strip rects 209 216 7166 (by decide) (by decide)

private theorem strip68 : Covers rects 216 223 7166 :=
  covers_strip rects 216 223 7166 (by decide) (by decide)

private theorem strip69 : Covers rects 223 231 7166 :=
  covers_strip rects 223 231 7166 (by decide) (by decide)

private theorem strip70 : Covers rects 231 238 7166 :=
  covers_strip rects 231 238 7166 (by decide) (by decide)

private theorem strip71 : Covers rects 238 245 7166 :=
  covers_strip rects 238 245 7166 (by decide) (by decide)

private theorem strip72 : Covers rects 245 252 7166 :=
  covers_strip rects 245 252 7166 (by decide) (by decide)

private theorem strip73 : Covers rects 252 260 7166 :=
  covers_strip rects 252 260 7166 (by decide) (by decide)

private theorem strip74 : Covers rects 260 267 7166 :=
  covers_strip rects 260 267 7166 (by decide) (by decide)

private theorem strip75 : Covers rects 267 274 7166 :=
  covers_strip rects 267 274 7166 (by decide) (by decide)

private theorem strip76 : Covers rects 274 281 7166 :=
  covers_strip rects 274 281 7166 (by decide) (by decide)

private theorem strip77 : Covers rects 281 289 7166 :=
  covers_strip rects 281 289 7166 (by decide) (by decide)

private theorem strip78 : Covers rects 289 296 7166 :=
  covers_strip rects 289 296 7166 (by decide) (by decide)

private theorem strip79 : Covers rects 296 303 7166 :=
  covers_strip rects 296 303 7166 (by decide) (by decide)

private theorem strip80 : Covers rects 303 310 7166 :=
  covers_strip rects 303 310 7166 (by decide) (by decide)

private theorem strip81 : Covers rects 310 318 7166 :=
  covers_strip rects 310 318 7166 (by decide) (by decide)

private theorem strip82 : Covers rects 318 332 7166 :=
  covers_strip rects 318 332 7166 (by decide) (by decide)

private theorem strip83 : Covers rects 332 347 7166 :=
  covers_strip rects 332 347 7166 (by decide) (by decide)

private theorem strip84 : Covers rects 347 361 7166 :=
  covers_strip rects 347 361 7166 (by decide) (by decide)

private theorem strip85 : Covers rects 361 376 7166 :=
  covers_strip rects 361 376 7166 (by decide) (by decide)

private theorem strip86 : Covers rects 376 405 7166 :=
  covers_strip rects 376 405 7166 (by decide) (by decide)

private theorem strip87 : Covers rects 405 434 7166 :=
  covers_strip rects 405 434 7166 (by decide) (by decide)

private theorem strip88 : Covers rects 434 463 7166 :=
  covers_strip rects 434 463 7166 (by decide) (by decide)

private theorem strip89 : Covers rects 463 521 7166 :=
  covers_strip rects 463 521 7166 (by decide) (by decide)

private theorem strip90 : Covers rects 521 579 7166 :=
  covers_strip rects 521 579 7166 (by decide) (by decide)

private theorem strip91 : Covers rects 579 637 7166 :=
  covers_strip rects 579 637 7166 (by decide) (by decide)

private theorem strip92 : Covers rects 637 695 7166 :=
  covers_strip rects 637 695 7166 (by decide) (by decide)

private theorem strip93 : Covers rects 695 753 7166 :=
  covers_strip rects 695 753 7166 (by decide) (by decide)

private theorem strip94 : Covers rects 753 811 7166 :=
  covers_strip rects 753 811 7166 (by decide) (by decide)

private theorem strip95 : Covers rects 811 869 7166 :=
  covers_strip rects 811 869 7166 (by decide) (by decide)

private theorem strip96 : Covers rects 869 898 7166 :=
  covers_strip rects 869 898 7166 (by decide) (by decide)

private theorem strip97 : Covers rects 898 912 7166 :=
  covers_strip rects 898 912 7166 (by decide) (by decide)

private theorem strip98 : Covers rects 912 919 7166 :=
  covers_strip rects 912 919 7166 (by decide) (by decide)

private theorem strip99 : Covers rects 919 927 7166 :=
  covers_strip rects 919 927 7166 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 7166 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 (covers_join strip1 strip2)) (covers_join strip3 (covers_join strip4 strip5))) (covers_join (covers_join strip6 (covers_join strip7 strip8)) (covers_join strip9 (covers_join strip10 strip11)))) (covers_join (covers_join (covers_join strip12 (covers_join strip13 strip14)) (covers_join strip15 (covers_join strip16 strip17))) (covers_join (covers_join strip18 (covers_join strip19 strip20)) (covers_join (covers_join strip21 strip22) (covers_join strip23 strip24))))) (covers_join (covers_join (covers_join (covers_join strip25 (covers_join strip26 strip27)) (covers_join strip28 (covers_join strip29 strip30))) (covers_join (covers_join strip31 (covers_join strip32 strip33)) (covers_join strip34 (covers_join strip35 strip36)))) (covers_join (covers_join (covers_join strip37 (covers_join strip38 strip39)) (covers_join strip40 (covers_join strip41 strip42))) (covers_join (covers_join strip43 (covers_join strip44 strip45)) (covers_join (covers_join strip46 strip47) (covers_join strip48 strip49)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip50 (covers_join strip51 strip52)) (covers_join strip53 (covers_join strip54 strip55))) (covers_join (covers_join strip56 (covers_join strip57 strip58)) (covers_join strip59 (covers_join strip60 strip61)))) (covers_join (covers_join (covers_join strip62 (covers_join strip63 strip64)) (covers_join strip65 (covers_join strip66 strip67))) (covers_join (covers_join strip68 (covers_join strip69 strip70)) (covers_join (covers_join strip71 strip72) (covers_join strip73 strip74))))) (covers_join (covers_join (covers_join (covers_join strip75 (covers_join strip76 strip77)) (covers_join strip78 (covers_join strip79 strip80))) (covers_join (covers_join strip81 (covers_join strip82 strip83)) (covers_join strip84 (covers_join strip85 strip86)))) (covers_join (covers_join (covers_join strip87 (covers_join strip88 strip89)) (covers_join strip90 (covers_join strip91 strip92))) (covers_join (covers_join strip93 (covers_join strip94 strip95)) (covers_join (covers_join strip96 strip97) (covers_join strip98 strip99)))))))
end Landau.Archive0526.Slab18
