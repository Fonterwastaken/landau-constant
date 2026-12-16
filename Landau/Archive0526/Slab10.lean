import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab10
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨274, 277, 0, 27639⟩,
  ⟨277, 281, 0, 27639⟩,
  ⟨281, 285, 0, 27639⟩,
  ⟨285, 289, 0, 27639⟩,
  ⟨289, 296, 0, 27639⟩,
  ⟨296, 303, 0, 27639⟩,
  ⟨303, 318, 0, 27639⟩,
  ⟨318, 332, 0, 27639⟩,
  ⟨332, 347, 0, 27639⟩,
  ⟨347, 376, 0, 27639⟩,
  ⟨376, 405, 0, 27639⟩,
  ⟨405, 434, 0, 27639⟩,
  ⟨434, 463, 0, 27639⟩,
  ⟨463, 521, 0, 27639⟩,
  ⟨521, 579, 0, 27639⟩,
  ⟨579, 637, 0, 27639⟩,
  ⟨637, 695, 0, 27639⟩,
  ⟨695, 753, 0, 27639⟩,
  ⟨753, 811, 0, 27639⟩,
  ⟨811, 869, 0, 27639⟩,
  ⟨869, 898, 0, 27639⟩,
  ⟨898, 912, 0, 27639⟩,
  ⟨912, 919, 0, 27639⟩,
  ⟨919, 927, 0, 27639⟩,
  ⟨138, 140, 0, 13819⟩,
  ⟨142, 144, 0, 13819⟩,
  ⟨147, 151, 0, 13819⟩,
  ⟨151, 154, 0, 13819⟩,
  ⟨154, 158, 0, 13819⟩,
  ⟨158, 161, 0, 13819⟩,
  ⟨161, 165, 0, 13819⟩,
  ⟨165, 169, 0, 13819⟩,
  ⟨169, 173, 0, 13819⟩,
  ⟨173, 176, 0, 13819⟩,
  ⟨176, 180, 0, 13819⟩,
  ⟨180, 183, 0, 13819⟩,
  ⟨183, 187, 0, 13819⟩,
  ⟨187, 190, 0, 13819⟩,
  ⟨190, 194, 0, 13819⟩,
  ⟨194, 198, 0, 13819⟩,
  ⟨198, 202, 0, 13819⟩,
  ⟨202, 205, 0, 13819⟩,
  ⟨205, 209, 0, 13819⟩,
  ⟨209, 212, 0, 13819⟩,
  ⟨212, 216, 0, 13819⟩,
  ⟨216, 219, 0, 13819⟩,
  ⟨219, 223, 0, 13819⟩,
  ⟨223, 227, 0, 13819⟩,
  ⟨227, 231, 0, 13819⟩,
  ⟨231, 234, 0, 13819⟩,
  ⟨234, 238, 0, 13819⟩,
  ⟨238, 241, 0, 13819⟩,
  ⟨241, 245, 0, 13819⟩,
  ⟨245, 248, 0, 13819⟩,
  ⟨248, 252, 0, 13819⟩,
  ⟨252, 256, 0, 13819⟩,
  ⟨256, 260, 0, 13819⟩,
  ⟨260, 263, 0, 13819⟩,
  ⟨263, 267, 0, 13819⟩,
  ⟨267, 270, 0, 13819⟩,
  ⟨270, 274, 0, 13819⟩,
  ⟨71, 74, 0, 6909⟩,
  ⟨74, 76, 0, 6909⟩,
  ⟨76, 78, 0, 6909⟩,
  ⟨78, 80, 0, 6909⟩,
  ⟨80, 82, 0, 6909⟩,
  ⟨82, 84, 0, 6909⟩,
  ⟨84, 86, 0, 6909⟩,
  ⟨86, 89, 0, 6909⟩,
  ⟨89, 91, 0, 6909⟩,
  ⟨91, 93, 0, 6909⟩,
  ⟨93, 96, 0, 6909⟩,
  ⟨96, 98, 0, 6909⟩,
  ⟨98, 100, 0, 6909⟩,
  ⟨100, 103, 0, 6909⟩,
  ⟨103, 105, 0, 6909⟩,
  ⟨105, 107, 0, 6909⟩,
  ⟨107, 109, 0, 6909⟩,
  ⟨109, 111, 0, 6909⟩,
  ⟨111, 113, 0, 6909⟩,
  ⟨113, 115, 0, 6909⟩,
  ⟨115, 118, 0, 6909⟩,
  ⟨118, 120, 0, 6909⟩,
  ⟨120, 122, 0, 6909⟩,
  ⟨122, 125, 0, 6909⟩,
  ⟨125, 127, 0, 6909⟩,
  ⟨127, 129, 0, 6909⟩,
  ⟨129, 132, 0, 6909⟩,
  ⟨132, 134, 0, 6909⟩,
  ⟨134, 136, 0, 6909⟩,
  ⟨136, 138, 0, 6909⟩,
  ⟨140, 142, 0, 6909⟩,
  ⟨144, 147, 0, 6909⟩,
  ⟨0, 3, 0, 3454⟩,
  ⟨3, 7, 0, 3454⟩,
  ⟨7, 10, 0, 3454⟩,
  ⟨10, 14, 0, 3454⟩,
  ⟨14, 17, 0, 3454⟩,
  ⟨17, 21, 0, 3454⟩,
  ⟨21, 24, 0, 3454⟩,
  ⟨24, 26, 0, 3454⟩,
  ⟨26, 28, 0, 3454⟩,
  ⟨28, 31, 0, 3454⟩,
  ⟨31, 33, 0, 3454⟩,
  ⟨33, 35, 0, 3454⟩,
  ⟨35, 36, 0, 3454⟩,
  ⟨36, 38, 0, 3454⟩,
  ⟨40, 42, 0, 3454⟩,
  ⟨42, 43, 0, 3454⟩,
  ⟨43, 45, 0, 3454⟩,
  ⟨45, 47, 0, 3454⟩,
  ⟨47, 49, 0, 3454⟩,
  ⟨49, 51, 0, 3454⟩,
  ⟨51, 53, 0, 3454⟩,
  ⟨53, 55, 0, 3454⟩,
  ⟨55, 57, 0, 3454⟩,
  ⟨57, 58, 0, 3454⟩,
  ⟨58, 60, 0, 3454⟩,
  ⟨60, 62, 0, 3454⟩,
  ⟨62, 64, 0, 3454⟩,
  ⟨64, 67, 0, 3454⟩,
  ⟨67, 71, 0, 3454⟩,
  ⟨38, 40, 0, 1727⟩,
  ⟨38, 40, 1727, 3454⟩,
  ⟨0, 3, 3454, 6909⟩,
  ⟨3, 5, 3454, 6909⟩,
  ⟨5, 7, 3454, 6909⟩,
  ⟨7, 10, 3454, 6909⟩,
  ⟨10, 12, 3454, 6909⟩,
  ⟨12, 14, 3454, 6909⟩,
  ⟨14, 17, 3454, 6909⟩,
  ⟨17, 19, 3454, 6909⟩,
  ⟨19, 21, 3454, 6909⟩,
  ⟨21, 24, 3454, 6909⟩,
  ⟨24, 26, 3454, 6909⟩,
  ⟨26, 28, 3454, 6909⟩,
  ⟨28, 31, 3454, 6909⟩,
  ⟨31, 33, 3454, 6909⟩,
  ⟨35, 36, 3454, 6909⟩,
  ⟨42, 43, 3454, 6909⟩,
  ⟨57, 58, 3454, 6909⟩,
  ⟨58, 60, 3454, 6909⟩,
  ⟨60, 62, 3454, 6909⟩,
  ⟨62, 64, 3454, 6909⟩,
  ⟨64, 67, 3454, 6909⟩,
  ⟨67, 69, 3454, 6909⟩,
  ⟨69, 71, 3454, 6909⟩,
  ⟨33, 35, 3454, 5181⟩,
  ⟨36, 38, 3454, 5181⟩,
  ⟨38, 40, 3454, 5181⟩,
  ⟨40, 42, 3454, 5181⟩,
  ⟨43, 45, 3454, 5181⟩,
  ⟨45, 47, 3454, 5181⟩,
  ⟨47, 49, 3454, 5181⟩,
  ⟨49, 51, 3454, 5181⟩,
  ⟨51, 53, 3454, 5181⟩,
  ⟨53, 55, 3454, 5181⟩,
  ⟨55, 57, 3454, 5181⟩,
  ⟨33, 35, 5181, 6909⟩,
  ⟨36, 38, 5181, 6909⟩,
  ⟨38, 40, 5181, 6909⟩,
  ⟨40, 42, 5181, 6909⟩,
  ⟨43, 45, 5181, 6909⟩,
  ⟨45, 47, 5181, 6909⟩,
  ⟨47, 49, 5181, 6909⟩,
  ⟨49, 51, 5181, 6909⟩,
  ⟨51, 53, 5181, 6909⟩,
  ⟨53, 55, 5181, 6909⟩,
  ⟨55, 57, 5181, 6909⟩,
  ⟨71, 74, 6909, 13819⟩,
  ⟨74, 76, 6909, 13819⟩,
  ⟨76, 78, 6909, 13819⟩,
  ⟨78, 80, 6909, 13819⟩,
  ⟨80, 82, 6909, 13819⟩,
  ⟨82, 84, 6909, 13819⟩,
  ⟨84, 86, 6909, 13819⟩,
  ⟨86, 89, 6909, 13819⟩,
  ⟨89, 91, 6909, 13819⟩,
  ⟨91, 93, 6909, 13819⟩,
  ⟨93, 96, 6909, 13819⟩,
  ⟨96, 98, 6909, 13819⟩,
  ⟨98, 100, 6909, 13819⟩,
  ⟨100, 103, 6909, 13819⟩,
  ⟨103, 105, 6909, 13819⟩,
  ⟨105, 107, 6909, 13819⟩,
  ⟨107, 109, 6909, 13819⟩,
  ⟨109, 111, 6909, 13819⟩,
  ⟨111, 113, 6909, 13819⟩,
  ⟨113, 115, 6909, 13819⟩,
  ⟨115, 118, 6909, 13819⟩,
  ⟨118, 120, 6909, 13819⟩,
  ⟨120, 122, 6909, 13819⟩,
  ⟨122, 125, 6909, 13819⟩,
  ⟨125, 127, 6909, 13819⟩,
  ⟨127, 129, 6909, 13819⟩,
  ⟨129, 132, 6909, 13819⟩,
  ⟨132, 134, 6909, 13819⟩,
  ⟨134, 136, 6909, 13819⟩,
  ⟨136, 138, 6909, 13819⟩,
  ⟨140, 142, 6909, 13819⟩,
  ⟨144, 147, 6909, 13819⟩,
  ⟨0, 3, 6909, 10364⟩,
  ⟨3, 5, 6909, 10364⟩,
  ⟨5, 7, 6909, 10364⟩,
  ⟨7, 10, 6909, 10364⟩,
  ⟨10, 12, 6909, 10364⟩,
  ⟨12, 14, 6909, 10364⟩,
  ⟨14, 17, 6909, 10364⟩,
  ⟨17, 19, 6909, 10364⟩,
  ⟨19, 21, 6909, 10364⟩,
  ⟨21, 24, 6909, 10364⟩,
  ⟨24, 26, 6909, 10364⟩,
  ⟨26, 28, 6909, 10364⟩,
  ⟨28, 29, 6909, 10364⟩,
  ⟨29, 31, 6909, 10364⟩,
  ⟨31, 33, 6909, 10364⟩,
  ⟨33, 35, 6909, 10364⟩,
  ⟨35, 36, 6909, 10364⟩,
  ⟨57, 58, 6909, 10364⟩,
  ⟨64, 65, 6909, 10364⟩,
  ⟨36, 38, 6909, 8636⟩,
  ⟨38, 40, 6909, 8636⟩,
  ⟨40, 42, 6909, 8636⟩,
  ⟨42, 43, 6909, 8636⟩,
  ⟨43, 45, 6909, 8636⟩,
  ⟨45, 47, 6909, 8636⟩,
  ⟨47, 49, 6909, 8636⟩,
  ⟨49, 51, 6909, 8636⟩,
  ⟨51, 53, 6909, 8636⟩,
  ⟨53, 55, 6909, 8636⟩,
  ⟨55, 57, 6909, 8636⟩,
  ⟨58, 60, 6909, 8636⟩,
  ⟨60, 62, 6909, 8636⟩,
  ⟨62, 64, 6909, 8636⟩,
  ⟨65, 67, 6909, 8636⟩,
  ⟨67, 69, 6909, 8636⟩,
  ⟨69, 71, 6909, 8636⟩,
  ⟨36, 38, 8636, 10364⟩,
  ⟨38, 40, 8636, 10364⟩,
  ⟨40, 42, 8636, 10364⟩,
  ⟨42, 43, 8636, 10364⟩,
  ⟨43, 45, 8636, 10364⟩,
  ⟨45, 47, 8636, 10364⟩,
  ⟨47, 49, 8636, 10364⟩,
  ⟨49, 51, 8636, 10364⟩,
  ⟨51, 53, 8636, 10364⟩,
  ⟨53, 55, 8636, 10364⟩,
  ⟨55, 57, 8636, 10364⟩,
  ⟨58, 59, 8636, 10364⟩,
  ⟨59, 60, 8636, 10364⟩,
  ⟨60, 62, 8636, 10364⟩,
  ⟨62, 64, 8636, 10364⟩,
  ⟨65, 67, 8636, 10364⟩,
  ⟨67, 69, 8636, 10364⟩,
  ⟨69, 71, 8636, 10364⟩,
  ⟨0, 3, 10364, 13819⟩,
  ⟨3, 5, 10364, 13819⟩,
  ⟨5, 7, 10364, 13819⟩,
  ⟨7, 10, 10364, 13819⟩,
  ⟨10, 12, 10364, 13819⟩,
  ⟨12, 14, 10364, 13819⟩,
  ⟨14, 17, 10364, 13819⟩,
  ⟨17, 19, 10364, 13819⟩,
  ⟨19, 21, 10364, 13819⟩,
  ⟨21, 24, 10364, 13819⟩,
  ⟨24, 26, 10364, 13819⟩,
  ⟨26, 28, 10364, 13819⟩,
  ⟨28, 31, 10364, 13819⟩,
  ⟨31, 33, 10364, 13819⟩,
  ⟨33, 35, 10364, 13819⟩,
  ⟨35, 38, 10364, 13819⟩,
  ⟨38, 40, 10364, 13819⟩,
  ⟨40, 42, 10364, 13819⟩,
  ⟨42, 43, 10364, 13819⟩,
  ⟨43, 45, 10364, 13819⟩,
  ⟨45, 47, 10364, 12091⟩,
  ⟨47, 49, 10364, 12091⟩,
  ⟨49, 51, 10364, 12091⟩,
  ⟨51, 53, 10364, 12091⟩,
  ⟨53, 54, 10364, 12091⟩,
  ⟨54, 55, 10364, 12091⟩,
  ⟨55, 56, 10364, 12091⟩,
  ⟨56, 57, 10364, 12091⟩,
  ⟨57, 58, 10364, 12091⟩,
  ⟨58, 59, 10364, 12091⟩,
  ⟨59, 60, 10364, 12091⟩,
  ⟨60, 62, 10364, 12091⟩,
  ⟨62, 64, 10364, 12091⟩,
  ⟨64, 65, 10364, 12091⟩,
  ⟨65, 67, 10364, 12091⟩,
  ⟨67, 69, 10364, 12091⟩,
  ⟨69, 71, 10364, 12091⟩,
  ⟨45, 47, 12091, 13819⟩,
  ⟨47, 49, 12091, 13819⟩,
  ⟨49, 51, 12091, 13819⟩,
  ⟨51, 53, 12091, 13819⟩,
  ⟨53, 54, 12091, 13819⟩,
  ⟨54, 55, 12091, 13819⟩,
  ⟨55, 56, 12091, 13819⟩,
  ⟨56, 57, 12091, 13819⟩,
  ⟨57, 58, 12091, 13819⟩,
  ⟨58, 59, 12091, 13819⟩,
  ⟨59, 60, 12091, 13819⟩,
  ⟨60, 62, 12091, 13819⟩,
  ⟨62, 64, 12091, 13819⟩,
  ⟨64, 65, 12091, 13819⟩,
  ⟨65, 67, 12091, 13819⟩,
  ⟨67, 69, 12091, 13819⟩,
  ⟨69, 71, 12091, 13819⟩,
  ⟨84, 86, 13819, 27639⟩,
  ⟨109, 111, 13819, 27639⟩,
  ⟨113, 115, 13819, 27639⟩,
  ⟨118, 120, 13819, 27639⟩,
  ⟨120, 122, 13819, 27639⟩,
  ⟨125, 127, 13819, 27639⟩,
  ⟨127, 129, 13819, 27639⟩,
  ⟨129, 132, 13819, 27639⟩,
  ⟨132, 134, 13819, 27639⟩,
  ⟨134, 136, 13819, 27639⟩,
  ⟨136, 140, 13819, 27639⟩,
  ⟨140, 144, 13819, 27639⟩,
  ⟨144, 147, 13819, 27639⟩,
  ⟨147, 151, 13819, 27639⟩,
  ⟨151, 154, 13819, 27639⟩,
  ⟨154, 158, 13819, 27639⟩,
  ⟨158, 161, 13819, 27639⟩,
  ⟨161, 165, 13819, 27639⟩,
  ⟨165, 169, 13819, 27639⟩,
  ⟨169, 173, 13819, 27639⟩,
  ⟨173, 176, 13819, 27639⟩,
  ⟨176, 180, 13819, 27639⟩,
  ⟨180, 183, 13819, 27639⟩,
  ⟨183, 187, 13819, 27639⟩,
  ⟨187, 190, 13819, 27639⟩,
  ⟨190, 194, 13819, 27639⟩,
  ⟨194, 198, 13819, 27639⟩,
  ⟨198, 202, 13819, 27639⟩,
  ⟨202, 205, 13819, 27639⟩,
  ⟨205, 209, 13819, 27639⟩,
  ⟨209, 212, 13819, 27639⟩,
  ⟨212, 216, 13819, 27639⟩,
  ⟨216, 219, 13819, 27639⟩,
  ⟨219, 223, 13819, 27639⟩,
  ⟨223, 227, 13819, 27639⟩,
  ⟨227, 231, 13819, 27639⟩,
  ⟨231, 234, 13819, 27639⟩,
  ⟨234, 238, 13819, 27639⟩,
  ⟨238, 241, 13819, 27639⟩,
  ⟨241, 245, 13819, 27639⟩,
  ⟨245, 248, 13819, 27639⟩,
  ⟨248, 252, 13819, 27639⟩,
  ⟨252, 256, 13819, 27639⟩,
  ⟨256, 260, 13819, 27639⟩,
  ⟨260, 263, 13819, 27639⟩,
  ⟨263, 267, 13819, 27639⟩,
  ⟨267, 270, 13819, 27639⟩,
  ⟨270, 274, 13819, 27639⟩,
  ⟨64, 65, 13819, 20729⟩,
  ⟨65, 66, 13819, 20729⟩,
  ⟨66, 67, 13819, 20729⟩,
  ⟨67, 68, 13819, 20729⟩,
  ⟨68, 69, 13819, 20729⟩,
  ⟨69, 70, 13819, 20729⟩,
  ⟨70, 71, 13819, 20729⟩,
  ⟨71, 72, 13819, 20729⟩,
  ⟨72, 74, 13819, 20729⟩,
  ⟨74, 76, 13819, 20729⟩,
  ⟨76, 78, 13819, 20729⟩,
  ⟨78, 80, 13819, 20729⟩,
  ⟨80, 82, 13819, 20729⟩,
  ⟨82, 84, 13819, 20729⟩,
  ⟨86, 89, 13819, 20729⟩,
  ⟨89, 91, 13819, 20729⟩,
  ⟨91, 93, 13819, 20729⟩,
  ⟨93, 96, 13819, 20729⟩,
  ⟨96, 98, 13819, 20729⟩,
  ⟨98, 100, 13819, 20729⟩,
  ⟨100, 103, 13819, 20729⟩,
  ⟨103, 105, 13819, 20729⟩,
  ⟨105, 107, 13819, 20729⟩,
  ⟨107, 109, 13819, 20729⟩,
  ⟨111, 113, 13819, 20729⟩,
  ⟨115, 118, 13819, 20729⟩,
  ⟨122, 125, 13819, 20729⟩,
  ⟨0, 3, 13819, 17274⟩,
  ⟨3, 5, 13819, 17274⟩,
  ⟨5, 7, 13819, 17274⟩,
  ⟨7, 10, 13819, 17274⟩,
  ⟨10, 12, 13819, 17274⟩,
  ⟨12, 14, 13819, 17274⟩,
  ⟨14, 17, 13819, 17274⟩,
  ⟨17, 19, 13819, 17274⟩,
  ⟨19, 21, 13819, 17274⟩,
  ⟨21, 22, 13819, 17274⟩,
  ⟨22, 24, 13819, 17274⟩,
  ⟨24, 26, 13819, 17274⟩,
  ⟨26, 28, 13819, 17274⟩,
  ⟨28, 29, 13819, 17274⟩,
  ⟨29, 31, 13819, 17274⟩,
  ⟨31, 33, 13819, 17274⟩,
  ⟨33, 35, 13819, 17274⟩,
  ⟨35, 36, 13819, 17274⟩,
  ⟨36, 38, 13819, 17274⟩,
  ⟨38, 40, 13819, 15546⟩,
  ⟨40, 42, 13819, 15546⟩,
  ⟨42, 43, 13819, 15546⟩,
  ⟨43, 45, 13819, 15546⟩,
  ⟨45, 47, 13819, 15546⟩,
  ⟨47, 49, 13819, 15546⟩,
  ⟨49, 51, 13819, 15546⟩,
  ⟨51, 53, 13819, 15546⟩,
  ⟨53, 55, 13819, 15546⟩,
  ⟨55, 57, 13819, 15546⟩,
  ⟨57, 58, 13819, 15546⟩,
  ⟨58, 60, 13819, 15546⟩,
  ⟨60, 62, 13819, 15546⟩,
  ⟨62, 63, 13819, 15546⟩,
  ⟨63, 64, 13819, 15546⟩,
  ⟨38, 40, 15546, 17274⟩,
  ⟨40, 42, 15546, 17274⟩,
  ⟨42, 43, 15546, 17274⟩,
  ⟨43, 45, 15546, 17274⟩,
  ⟨45, 47, 15546, 17274⟩,
  ⟨47, 49, 15546, 17274⟩,
  ⟨49, 51, 15546, 17274⟩,
  ⟨51, 53, 15546, 17274⟩,
  ⟨53, 55, 15546, 17274⟩,
  ⟨55, 57, 15546, 17274⟩,
  ⟨57, 58, 15546, 17274⟩,
  ⟨58, 59, 15546, 17274⟩,
  ⟨59, 60, 15546, 17274⟩,
  ⟨60, 61, 15546, 17274⟩,
  ⟨61, 62, 15546, 17274⟩,
  ⟨62, 63, 15546, 17274⟩,
  ⟨63, 64, 15546, 16410⟩,
  ⟨63, 64, 16410, 17274⟩,
  ⟨0, 3, 17274, 20729⟩,
  ⟨3, 5, 17274, 20729⟩,
  ⟨5, 7, 17274, 20729⟩,
  ⟨7, 10, 17274, 20729⟩,
  ⟨10, 12, 17274, 20729⟩,
  ⟨12, 14, 17274, 20729⟩,
  ⟨14, 17, 17274, 20729⟩,
  ⟨17, 19, 17274, 20729⟩,
  ⟨19, 21, 17274, 20729⟩,
  ⟨21, 24, 17274, 20729⟩,
  ⟨24, 26, 17274, 20729⟩,
  ⟨26, 28, 17274, 20729⟩,
  ⟨28, 31, 17274, 20729⟩,
  ⟨31, 33, 17274, 20729⟩,
  ⟨33, 35, 17274, 20729⟩,
  ⟨35, 36, 17274, 20729⟩,
  ⟨36, 38, 17274, 20729⟩,
  ⟨38, 40, 17274, 19001⟩,
  ⟨40, 42, 17274, 19001⟩,
  ⟨42, 43, 17274, 19001⟩,
  ⟨43, 45, 17274, 19001⟩,
  ⟨45, 47, 17274, 19001⟩,
  ⟨47, 49, 17274, 19001⟩,
  ⟨49, 51, 17274, 19001⟩,
  ⟨51, 53, 17274, 19001⟩,
  ⟨53, 55, 17274, 19001⟩,
  ⟨55, 56, 17274, 19001⟩,
  ⟨56, 57, 17274, 19001⟩,
  ⟨57, 58, 17274, 19001⟩,
  ⟨58, 59, 17274, 19001⟩,
  ⟨59, 60, 17274, 19001⟩,
  ⟨60, 61, 17274, 19001⟩,
  ⟨61, 62, 17274, 18137⟩,
  ⟨62, 63, 17274, 18137⟩,
  ⟨63, 64, 17274, 18137⟩,
  ⟨61, 62, 18137, 19001⟩,
  ⟨62, 63, 18137, 19001⟩,
  ⟨63, 64, 18137, 19001⟩,
  ⟨38, 40, 19001, 20729⟩,
  ⟨40, 42, 19001, 20729⟩,
  ⟨42, 43, 19001, 20729⟩,
  ⟨43, 45, 19001, 20729⟩,
  ⟨45, 47, 19001, 20729⟩,
  ⟨47, 49, 19001, 20729⟩,
  ⟨49, 51, 19001, 20729⟩,
  ⟨51, 53, 19001, 20729⟩,
  ⟨53, 55, 19001, 20729⟩,
  ⟨55, 57, 19001, 20729⟩,
  ⟨57, 58, 19001, 20729⟩,
  ⟨58, 60, 19001, 20729⟩,
  ⟨60, 62, 19001, 20729⟩,
  ⟨62, 63, 19001, 20729⟩,
  ⟨63, 64, 19001, 20729⟩,
  ⟨60, 62, 20729, 27639⟩,
  ⟨62, 64, 20729, 27639⟩,
  ⟨65, 67, 20729, 27639⟩,
  ⟨68, 69, 20729, 27639⟩,
  ⟨70, 71, 20729, 27639⟩,
  ⟨72, 74, 20729, 27639⟩,
  ⟨75, 76, 20729, 27639⟩,
  ⟨77, 78, 20729, 27639⟩,
  ⟨79, 80, 20729, 27639⟩,
  ⟨81, 82, 20729, 27639⟩,
  ⟨83, 84, 20729, 27639⟩,
  ⟨87, 89, 20729, 27639⟩,
  ⟨90, 91, 20729, 27639⟩,
  ⟨92, 93, 20729, 27639⟩,
  ⟨94, 96, 20729, 27639⟩,
  ⟨96, 97, 20729, 27639⟩,
  ⟨97, 98, 20729, 27639⟩,
  ⟨98, 99, 20729, 27639⟩,
  ⟨99, 100, 20729, 27639⟩,
  ⟨100, 101, 20729, 27639⟩,
  ⟨101, 103, 20729, 27639⟩,
  ⟨103, 104, 20729, 27639⟩,
  ⟨104, 105, 20729, 27639⟩,
  ⟨105, 107, 20729, 27639⟩,
  ⟨107, 109, 20729, 27639⟩,
  ⟨111, 113, 20729, 27639⟩,
  ⟨115, 118, 20729, 27639⟩,
  ⟨122, 125, 20729, 27639⟩,
  ⟨0, 3, 20729, 24184⟩,
  ⟨3, 5, 20729, 24184⟩,
  ⟨5, 7, 20729, 24184⟩,
  ⟨7, 10, 20729, 24184⟩,
  ⟨10, 12, 20729, 24184⟩,
  ⟨12, 14, 20729, 24184⟩,
  ⟨14, 17, 20729, 24184⟩,
  ⟨17, 19, 20729, 24184⟩,
  ⟨19, 21, 20729, 24184⟩,
  ⟨21, 24, 20729, 24184⟩,
  ⟨24, 26, 20729, 24184⟩,
  ⟨26, 28, 20729, 24184⟩,
  ⟨28, 31, 20729, 24184⟩,
  ⟨31, 33, 20729, 24184⟩,
  ⟨33, 35, 20729, 24184⟩,
  ⟨35, 36, 20729, 24184⟩,
  ⟨36, 38, 20729, 24184⟩,
  ⟨38, 40, 20729, 24184⟩,
  ⟨42, 43, 20729, 24184⟩,
  ⟨57, 60, 20729, 24184⟩,
  ⟨64, 65, 20729, 24184⟩,
  ⟨67, 68, 20729, 24184⟩,
  ⟨69, 70, 20729, 24184⟩,
  ⟨71, 72, 20729, 24184⟩,
  ⟨74, 75, 20729, 24184⟩,
  ⟨76, 77, 20729, 24184⟩,
  ⟨78, 79, 20729, 24184⟩,
  ⟨80, 81, 20729, 24184⟩,
  ⟨82, 83, 20729, 24184⟩,
  ⟨86, 87, 20729, 24184⟩,
  ⟨89, 90, 20729, 24184⟩,
  ⟨91, 92, 20729, 24184⟩,
  ⟨93, 94, 20729, 24184⟩,
  ⟨40, 42, 20729, 22456⟩,
  ⟨43, 45, 20729, 22456⟩,
  ⟨45, 47, 20729, 22456⟩,
  ⟨47, 49, 20729, 22456⟩,
  ⟨49, 51, 20729, 22456⟩,
  ⟨51, 52, 20729, 22456⟩,
  ⟨52, 53, 20729, 22456⟩,
  ⟨53, 54, 20729, 22456⟩,
  ⟨54, 55, 20729, 22456⟩,
  ⟨55, 56, 20729, 22456⟩,
  ⟨56, 57, 20729, 22456⟩,
  ⟨40, 42, 22456, 24184⟩,
  ⟨43, 45, 22456, 24184⟩,
  ⟨45, 47, 22456, 24184⟩,
  ⟨47, 49, 22456, 24184⟩,
  ⟨49, 51, 22456, 24184⟩,
  ⟨51, 53, 22456, 24184⟩,
  ⟨53, 55, 22456, 24184⟩,
  ⟨55, 57, 22456, 24184⟩,
  ⟨0, 3, 24184, 27639⟩,
  ⟨3, 5, 24184, 27639⟩,
  ⟨5, 7, 24184, 27639⟩,
  ⟨7, 10, 24184, 27639⟩,
  ⟨10, 12, 24184, 27639⟩,
  ⟨12, 14, 24184, 27639⟩,
  ⟨14, 15, 24184, 27639⟩,
  ⟨15, 17, 24184, 27639⟩,
  ⟨17, 19, 24184, 27639⟩,
  ⟨19, 21, 24184, 27639⟩,
  ⟨21, 22, 24184, 27639⟩,
  ⟨22, 24, 24184, 27639⟩,
  ⟨24, 26, 24184, 27639⟩,
  ⟨26, 28, 24184, 27639⟩,
  ⟨28, 29, 24184, 27639⟩,
  ⟨29, 31, 24184, 27639⟩,
  ⟨31, 33, 24184, 27639⟩,
  ⟨33, 35, 24184, 27639⟩,
  ⟨35, 36, 24184, 27639⟩,
  ⟨36, 38, 24184, 27639⟩,
  ⟨42, 43, 24184, 27639⟩,
  ⟨57, 60, 24184, 27639⟩,
  ⟨64, 65, 24184, 27639⟩,
  ⟨67, 68, 24184, 27639⟩,
  ⟨69, 70, 24184, 27639⟩,
  ⟨71, 72, 24184, 27639⟩,
  ⟨74, 75, 24184, 27639⟩,
  ⟨76, 77, 24184, 27639⟩,
  ⟨78, 79, 24184, 27639⟩,
  ⟨80, 81, 24184, 27639⟩,
  ⟨82, 83, 24184, 27639⟩,
  ⟨86, 87, 24184, 27639⟩,
  ⟨89, 90, 24184, 27639⟩,
  ⟨91, 92, 24184, 27639⟩,
  ⟨93, 94, 24184, 27639⟩,
  ⟨38, 40, 24184, 25911⟩,
  ⟨40, 42, 24184, 25911⟩,
  ⟨43, 45, 24184, 25911⟩,
  ⟨45, 47, 24184, 25911⟩,
  ⟨47, 49, 24184, 25911⟩,
  ⟨49, 51, 24184, 25911⟩,
  ⟨51, 52, 24184, 25911⟩,
  ⟨52, 53, 24184, 25911⟩,
  ⟨53, 54, 24184, 25911⟩,
  ⟨54, 55, 24184, 25911⟩,
  ⟨55, 56, 24184, 25911⟩,
  ⟨56, 57, 24184, 25911⟩,
  ⟨38, 40, 25911, 27639⟩,
  ⟨40, 42, 25911, 27639⟩,
  ⟨43, 45, 25911, 27639⟩,
  ⟨45, 47, 25911, 27639⟩,
  ⟨47, 49, 25911, 27639⟩,
  ⟨49, 51, 25911, 27639⟩,
  ⟨51, 53, 25911, 27639⟩,
  ⟨53, 55, 25911, 27639⟩,
  ⟨55, 57, 25911, 27639⟩
]

private theorem strip0 : Covers rects 0 3 27639 :=
  covers_strip rects 0 3 27639 (by decide) (by decide)

private theorem strip1 : Covers rects 3 5 27639 :=
  covers_strip rects 3 5 27639 (by decide) (by decide)

private theorem strip2 : Covers rects 5 7 27639 :=
  covers_strip rects 5 7 27639 (by decide) (by decide)

private theorem strip3 : Covers rects 7 10 27639 :=
  covers_strip rects 7 10 27639 (by decide) (by decide)

private theorem strip4 : Covers rects 10 12 27639 :=
  covers_strip rects 10 12 27639 (by decide) (by decide)

private theorem strip5 : Covers rects 12 14 27639 :=
  covers_strip rects 12 14 27639 (by decide) (by decide)

private theorem strip6 : Covers rects 14 15 27639 :=
  covers_strip rects 14 15 27639 (by decide) (by decide)

private theorem strip7 : Covers rects 15 17 27639 :=
  covers_strip rects 15 17 27639 (by decide) (by decide)

private theorem strip8 : Covers rects 17 19 27639 :=
  covers_strip rects 17 19 27639 (by decide) (by decide)

private theorem strip9 : Covers rects 19 21 27639 :=
  covers_strip rects 19 21 27639 (by decide) (by decide)

private theorem strip10 : Covers rects 21 22 27639 :=
  covers_strip rects 21 22 27639 (by decide) (by decide)

private theorem strip11 : Covers rects 22 24 27639 :=
  covers_strip rects 22 24 27639 (by decide) (by decide)

private theorem strip12 : Covers rects 24 26 27639 :=
  covers_strip rects 24 26 27639 (by decide) (by decide)

private theorem strip13 : Covers rects 26 28 27639 :=
  covers_strip rects 26 28 27639 (by decide) (by decide)

private theorem strip14 : Covers rects 28 29 27639 :=
  covers_strip rects 28 29 27639 (by decide) (by decide)

private theorem strip15 : Covers rects 29 31 27639 :=
  covers_strip rects 29 31 27639 (by decide) (by decide)

private theorem strip16 : Covers rects 31 33 27639 :=
  covers_strip rects 31 33 27639 (by decide) (by decide)

private theorem strip17 : Covers rects 33 35 27639 :=
  covers_strip rects 33 35 27639 (by decide) (by decide)

private theorem strip18 : Covers rects 35 36 27639 :=
  covers_strip rects 35 36 27639 (by decide) (by decide)

private theorem strip19 : Covers rects 36 38 27639 :=
  covers_strip rects 36 38 27639 (by decide) (by decide)

private theorem strip20 : Covers rects 38 40 27639 :=
  covers_strip rects 38 40 27639 (by decide) (by decide)

private theorem strip21 : Covers rects 40 42 27639 :=
  covers_strip rects 40 42 27639 (by decide) (by decide)

private theorem strip22 : Covers rects 42 43 27639 :=
  covers_strip rects 42 43 27639 (by decide) (by decide)

private theorem strip23 : Covers rects 43 45 27639 :=
  covers_strip rects 43 45 27639 (by decide) (by decide)

private theorem strip24 : Covers rects 45 47 27639 :=
  covers_strip rects 45 47 27639 (by decide) (by decide)

private theorem strip25 : Covers rects 47 49 27639 :=
  covers_strip rects 47 49 27639 (by decide) (by decide)

private theorem strip26 : Covers rects 49 51 27639 :=
  covers_strip rects 49 51 27639 (by decide) (by decide)

private theorem strip27 : Covers rects 51 52 27639 :=
  covers_strip rects 51 52 27639 (by decide) (by decide)

private theorem strip28 : Covers rects 52 53 27639 :=
  covers_strip rects 52 53 27639 (by decide) (by decide)

private theorem strip29 : Covers rects 53 54 27639 :=
  covers_strip rects 53 54 27639 (by decide) (by decide)

private theorem strip30 : Covers rects 54 55 27639 :=
  covers_strip rects 54 55 27639 (by decide) (by decide)

private theorem strip31 : Covers rects 55 56 27639 :=
  covers_strip rects 55 56 27639 (by decide) (by decide)

private theorem strip32 : Covers rects 56 57 27639 :=
  covers_strip rects 56 57 27639 (by decide) (by decide)

private theorem strip33 : Covers rects 57 58 27639 :=
  covers_strip rects 57 58 27639 (by decide) (by decide)

private theorem strip34 : Covers rects 58 59 27639 :=
  covers_strip rects 58 59 27639 (by decide) (by decide)

private theorem strip35 : Covers rects 59 60 27639 :=
  covers_strip rects 59 60 27639 (by decide) (by decide)

private theorem strip36 : Covers rects 60 61 27639 :=
  covers_strip rects 60 61 27639 (by decide) (by decide)

private theorem strip37 : Covers rects 61 62 27639 :=
  covers_strip rects 61 62 27639 (by decide) (by decide)

private theorem strip38 : Covers rects 62 63 27639 :=
  covers_strip rects 62 63 27639 (by decide) (by decide)

private theorem strip39 : Covers rects 63 64 27639 :=
  covers_strip rects 63 64 27639 (by decide) (by decide)

private theorem strip40 : Covers rects 64 65 27639 :=
  covers_strip rects 64 65 27639 (by decide) (by decide)

private theorem strip41 : Covers rects 65 66 27639 :=
  covers_strip rects 65 66 27639 (by decide) (by decide)

private theorem strip42 : Covers rects 66 67 27639 :=
  covers_strip rects 66 67 27639 (by decide) (by decide)

private theorem strip43 : Covers rects 67 68 27639 :=
  covers_strip rects 67 68 27639 (by decide) (by decide)

private theorem strip44 : Covers rects 68 69 27639 :=
  covers_strip rects 68 69 27639 (by decide) (by decide)

private theorem strip45 : Covers rects 69 70 27639 :=
  covers_strip rects 69 70 27639 (by decide) (by decide)

private theorem strip46 : Covers rects 70 71 27639 :=
  covers_strip rects 70 71 27639 (by decide) (by decide)

private theorem strip47 : Covers rects 71 72 27639 :=
  covers_strip rects 71 72 27639 (by decide) (by decide)

private theorem strip48 : Covers rects 72 74 27639 :=
  covers_strip rects 72 74 27639 (by decide) (by decide)

private theorem strip49 : Covers rects 74 75 27639 :=
  covers_strip rects 74 75 27639 (by decide) (by decide)

private theorem strip50 : Covers rects 75 76 27639 :=
  covers_strip rects 75 76 27639 (by decide) (by decide)

private theorem strip51 : Covers rects 76 77 27639 :=
  covers_strip rects 76 77 27639 (by decide) (by decide)

private theorem strip52 : Covers rects 77 78 27639 :=
  covers_strip rects 77 78 27639 (by decide) (by decide)

private theorem strip53 : Covers rects 78 79 27639 :=
  covers_strip rects 78 79 27639 (by decide) (by decide)

private theorem strip54 : Covers rects 79 80 27639 :=
  covers_strip rects 79 80 27639 (by decide) (by decide)

private theorem strip55 : Covers rects 80 81 27639 :=
  covers_strip rects 80 81 27639 (by decide) (by decide)

private theorem strip56 : Covers rects 81 82 27639 :=
  covers_strip rects 81 82 27639 (by decide) (by decide)

private theorem strip57 : Covers rects 82 83 27639 :=
  covers_strip rects 82 83 27639 (by decide) (by decide)

private theorem strip58 : Covers rects 83 84 27639 :=
  covers_strip rects 83 84 27639 (by decide) (by decide)

private theorem strip59 : Covers rects 84 86 27639 :=
  covers_strip rects 84 86 27639 (by decide) (by decide)

private theorem strip60 : Covers rects 86 87 27639 :=
  covers_strip rects 86 87 27639 (by decide) (by decide)

private theorem strip61 : Covers rects 87 89 27639 :=
  covers_strip rects 87 89 27639 (by decide) (by decide)

private theorem strip62 : Covers rects 89 90 27639 :=
  covers_strip rects 89 90 27639 (by decide) (by decide)

private theorem strip63 : Covers rects 90 91 27639 :=
  covers_strip rects 90 91 27639 (by decide) (by decide)

private theorem strip64 : Covers rects 91 92 27639 :=
  covers_strip rects 91 92 27639 (by decide) (by decide)

private theorem strip65 : Covers rects 92 93 27639 :=
  covers_strip rects 92 93 27639 (by decide) (by decide)

private theorem strip66 : Covers rects 93 94 27639 :=
  covers_strip rects 93 94 27639 (by decide) (by decide)

private theorem strip67 : Covers rects 94 96 27639 :=
  covers_strip rects 94 96 27639 (by decide) (by decide)

private theorem strip68 : Covers rects 96 97 27639 :=
  covers_strip rects 96 97 27639 (by decide) (by decide)

private theorem strip69 : Covers rects 97 98 27639 :=
  covers_strip rects 97 98 27639 (by decide) (by decide)

private theorem strip70 : Covers rects 98 99 27639 :=
  covers_strip rects 98 99 27639 (by decide) (by decide)

private theorem strip71 : Covers rects 99 100 27639 :=
  covers_strip rects 99 100 27639 (by decide) (by decide)

private theorem strip72 : Covers rects 100 101 27639 :=
  covers_strip rects 100 101 27639 (by decide) (by decide)

private theorem strip73 : Covers rects 101 103 27639 :=
  covers_strip rects 101 103 27639 (by decide) (by decide)

private theorem strip74 : Covers rects 103 104 27639 :=
  covers_strip rects 103 104 27639 (by decide) (by decide)

private theorem strip75 : Covers rects 104 105 27639 :=
  covers_strip rects 104 105 27639 (by decide) (by decide)

private theorem strip76 : Covers rects 105 107 27639 :=
  covers_strip rects 105 107 27639 (by decide) (by decide)

private theorem strip77 : Covers rects 107 109 27639 :=
  covers_strip rects 107 109 27639 (by decide) (by decide)

private theorem strip78 : Covers rects 109 111 27639 :=
  covers_strip rects 109 111 27639 (by decide) (by decide)

private theorem strip79 : Covers rects 111 113 27639 :=
  covers_strip rects 111 113 27639 (by decide) (by decide)

private theorem strip80 : Covers rects 113 115 27639 :=
  covers_strip rects 113 115 27639 (by decide) (by decide)

private theorem strip81 : Covers rects 115 118 27639 :=
  covers_strip rects 115 118 27639 (by decide) (by decide)

private theorem strip82 : Covers rects 118 120 27639 :=
  covers_strip rects 118 120 27639 (by decide) (by decide)

private theorem strip83 : Covers rects 120 122 27639 :=
  covers_strip rects 120 122 27639 (by decide) (by decide)

private theorem strip84 : Covers rects 122 125 27639 :=
  covers_strip rects 122 125 27639 (by decide) (by decide)

private theorem strip85 : Covers rects 125 127 27639 :=
  covers_strip rects 125 127 27639 (by decide) (by decide)

private theorem strip86 : Covers rects 127 129 27639 :=
  covers_strip rects 127 129 27639 (by decide) (by decide)

private theorem strip87 : Covers rects 129 132 27639 :=
  covers_strip rects 129 132 27639 (by decide) (by decide)

private theorem strip88 : Covers rects 132 134 27639 :=
  covers_strip rects 132 134 27639 (by decide) (by decide)

private theorem strip89 : Covers rects 134 136 27639 :=
  covers_strip rects 134 136 27639 (by decide) (by decide)

private theorem strip90 : Covers rects 136 138 27639 :=
  covers_strip rects 136 138 27639 (by decide) (by decide)

private theorem strip91 : Covers rects 138 140 27639 :=
  covers_strip rects 138 140 27639 (by decide) (by decide)

private theorem strip92 : Covers rects 140 142 27639 :=
  covers_strip rects 140 142 27639 (by decide) (by decide)

private theorem strip93 : Covers rects 142 144 27639 :=
  covers_strip rects 142 144 27639 (by decide) (by decide)

private theorem strip94 : Covers rects 144 147 27639 :=
  covers_strip rects 144 147 27639 (by decide) (by decide)

private theorem strip95 : Covers rects 147 151 27639 :=
  covers_strip rects 147 151 27639 (by decide) (by decide)

private theorem strip96 : Covers rects 151 154 27639 :=
  covers_strip rects 151 154 27639 (by decide) (by decide)

private theorem strip97 : Covers rects 154 158 27639 :=
  covers_strip rects 154 158 27639 (by decide) (by decide)

private theorem strip98 : Covers rects 158 161 27639 :=
  covers_strip rects 158 161 27639 (by decide) (by decide)

private theorem strip99 : Covers rects 161 165 27639 :=
  covers_strip rects 161 165 27639 (by decide) (by decide)

private theorem strip100 : Covers rects 165 169 27639 :=
  covers_strip rects 165 169 27639 (by decide) (by decide)

private theorem strip101 : Covers rects 169 173 27639 :=
  covers_strip rects 169 173 27639 (by decide) (by decide)

private theorem strip102 : Covers rects 173 176 27639 :=
  covers_strip rects 173 176 27639 (by decide) (by decide)

private theorem strip103 : Covers rects 176 180 27639 :=
  covers_strip rects 176 180 27639 (by decide) (by decide)

private theorem strip104 : Covers rects 180 183 27639 :=
  covers_strip rects 180 183 27639 (by decide) (by decide)

private theorem strip105 : Covers rects 183 187 27639 :=
  covers_strip rects 183 187 27639 (by decide) (by decide)

private theorem strip106 : Covers rects 187 190 27639 :=
  covers_strip rects 187 190 27639 (by decide) (by decide)

private theorem strip107 : Covers rects 190 194 27639 :=
  covers_strip rects 190 194 27639 (by decide) (by decide)

private theorem strip108 : Covers rects 194 198 27639 :=
  covers_strip rects 194 198 27639 (by decide) (by decide)

private theorem strip109 : Covers rects 198 202 27639 :=
  covers_strip rects 198 202 27639 (by decide) (by decide)

private theorem strip110 : Covers rects 202 205 27639 :=
  covers_strip rects 202 205 27639 (by decide) (by decide)

private theorem strip111 : Covers rects 205 209 27639 :=
  covers_strip rects 205 209 27639 (by decide) (by decide)

private theorem strip112 : Covers rects 209 212 27639 :=
  covers_strip rects 209 212 27639 (by decide) (by decide)

private theorem strip113 : Covers rects 212 216 27639 :=
  covers_strip rects 212 216 27639 (by decide) (by decide)

private theorem strip114 : Covers rects 216 219 27639 :=
  covers_strip rects 216 219 27639 (by decide) (by decide)

private theorem strip115 : Covers rects 219 223 27639 :=
  covers_strip rects 219 223 27639 (by decide) (by decide)

private theorem strip116 : Covers rects 223 227 27639 :=
  covers_strip rects 223 227 27639 (by decide) (by decide)

private theorem strip117 : Covers rects 227 231 27639 :=
  covers_strip rects 227 231 27639 (by decide) (by decide)

private theorem strip118 : Covers rects 231 234 27639 :=
  covers_strip rects 231 234 27639 (by decide) (by decide)

private theorem strip119 : Covers rects 234 238 27639 :=
  covers_strip rects 234 238 27639 (by decide) (by decide)

private theorem strip120 : Covers rects 238 241 27639 :=
  covers_strip rects 238 241 27639 (by decide) (by decide)

private theorem strip121 : Covers rects 241 245 27639 :=
  covers_strip rects 241 245 27639 (by decide) (by decide)

private theorem strip122 : Covers rects 245 248 27639 :=
  covers_strip rects 245 248 27639 (by decide) (by decide)

private theorem strip123 : Covers rects 248 252 27639 :=
  covers_strip rects 248 252 27639 (by decide) (by decide)

private theorem strip124 : Covers rects 252 256 27639 :=
  covers_strip rects 252 256 27639 (by decide) (by decide)

private theorem strip125 : Covers rects 256 260 27639 :=
  covers_strip rects 256 260 27639 (by decide) (by decide)

private theorem strip126 : Covers rects 260 263 27639 :=
  covers_strip rects 260 263 27639 (by decide) (by decide)

private theorem strip127 : Covers rects 263 267 27639 :=
  covers_strip rects 263 267 27639 (by decide) (by decide)

private theorem strip128 : Covers rects 267 270 27639 :=
  covers_strip rects 267 270 27639 (by decide) (by decide)

private theorem strip129 : Covers rects 270 274 27639 :=
  covers_strip rects 270 274 27639 (by decide) (by decide)

private theorem strip130 : Covers rects 274 277 27639 :=
  covers_strip rects 274 277 27639 (by decide) (by decide)

private theorem strip131 : Covers rects 277 281 27639 :=
  covers_strip rects 277 281 27639 (by decide) (by decide)

private theorem strip132 : Covers rects 281 285 27639 :=
  covers_strip rects 281 285 27639 (by decide) (by decide)

private theorem strip133 : Covers rects 285 289 27639 :=
  covers_strip rects 285 289 27639 (by decide) (by decide)

private theorem strip134 : Covers rects 289 296 27639 :=
  covers_strip rects 289 296 27639 (by decide) (by decide)

private theorem strip135 : Covers rects 296 303 27639 :=
  covers_strip rects 296 303 27639 (by decide) (by decide)

private theorem strip136 : Covers rects 303 318 27639 :=
  covers_strip rects 303 318 27639 (by decide) (by decide)

private theorem strip137 : Covers rects 318 332 27639 :=
  covers_strip rects 318 332 27639 (by decide) (by decide)

private theorem strip138 : Covers rects 332 347 27639 :=
  covers_strip rects 332 347 27639 (by decide) (by decide)

private theorem strip139 : Covers rects 347 376 27639 :=
  covers_strip rects 347 376 27639 (by decide) (by decide)

private theorem strip140 : Covers rects 376 405 27639 :=
  covers_strip rects 376 405 27639 (by decide) (by decide)

private theorem strip141 : Covers rects 405 434 27639 :=
  covers_strip rects 405 434 27639 (by decide) (by decide)

private theorem strip142 : Covers rects 434 463 27639 :=
  covers_strip rects 434 463 27639 (by decide) (by decide)

private theorem strip143 : Covers rects 463 521 27639 :=
  covers_strip rects 463 521 27639 (by decide) (by decide)

private theorem strip144 : Covers rects 521 579 27639 :=
  covers_strip rects 521 579 27639 (by decide) (by decide)

private theorem strip145 : Covers rects 579 637 27639 :=
  covers_strip rects 579 637 27639 (by decide) (by decide)

private theorem strip146 : Covers rects 637 695 27639 :=
  covers_strip rects 637 695 27639 (by decide) (by decide)

private theorem strip147 : Covers rects 695 753 27639 :=
  covers_strip rects 695 753 27639 (by decide) (by decide)

private theorem strip148 : Covers rects 753 811 27639 :=
  covers_strip rects 753 811 27639 (by decide) (by decide)

private theorem strip149 : Covers rects 811 869 27639 :=
  covers_strip rects 811 869 27639 (by decide) (by decide)

private theorem strip150 : Covers rects 869 898 27639 :=
  covers_strip rects 869 898 27639 (by decide) (by decide)

private theorem strip151 : Covers rects 898 912 27639 :=
  covers_strip rects 898 912 27639 (by decide) (by decide)

private theorem strip152 : Covers rects 912 919 27639 :=
  covers_strip rects 912 919 27639 (by decide) (by decide)

private theorem strip153 : Covers rects 919 927 27639 :=
  covers_strip rects 919 927 27639 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 27639 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 strip3)) (covers_join (covers_join strip4 strip5) (covers_join strip6 (covers_join strip7 strip8)))) (covers_join (covers_join (covers_join strip9 strip10) (covers_join strip11 (covers_join strip12 strip13))) (covers_join (covers_join strip14 strip15) (covers_join strip16 (covers_join strip17 strip18))))) (covers_join (covers_join (covers_join (covers_join strip19 strip20) (covers_join strip21 strip22)) (covers_join (covers_join strip23 strip24) (covers_join strip25 (covers_join strip26 strip27)))) (covers_join (covers_join (covers_join strip28 strip29) (covers_join strip30 (covers_join strip31 strip32))) (covers_join (covers_join strip33 strip34) (covers_join strip35 (covers_join strip36 strip37)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip38 strip39) (covers_join strip40 strip41)) (covers_join (covers_join strip42 strip43) (covers_join strip44 (covers_join strip45 strip46)))) (covers_join (covers_join (covers_join strip47 strip48) (covers_join strip49 (covers_join strip50 strip51))) (covers_join (covers_join strip52 strip53) (covers_join strip54 (covers_join strip55 strip56))))) (covers_join (covers_join (covers_join (covers_join strip57 strip58) (covers_join strip59 (covers_join strip60 strip61))) (covers_join (covers_join strip62 strip63) (covers_join strip64 (covers_join strip65 strip66)))) (covers_join (covers_join (covers_join strip67 strip68) (covers_join strip69 (covers_join strip70 strip71))) (covers_join (covers_join strip72 strip73) (covers_join strip74 (covers_join strip75 strip76))))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip77 strip78) (covers_join strip79 strip80)) (covers_join (covers_join strip81 strip82) (covers_join strip83 (covers_join strip84 strip85)))) (covers_join (covers_join (covers_join strip86 strip87) (covers_join strip88 (covers_join strip89 strip90))) (covers_join (covers_join strip91 strip92) (covers_join strip93 (covers_join strip94 strip95))))) (covers_join (covers_join (covers_join (covers_join strip96 strip97) (covers_join strip98 strip99)) (covers_join (covers_join strip100 strip101) (covers_join strip102 (covers_join strip103 strip104)))) (covers_join (covers_join (covers_join strip105 strip106) (covers_join strip107 (covers_join strip108 strip109))) (covers_join (covers_join strip110 strip111) (covers_join strip112 (covers_join strip113 strip114)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip115 strip116) (covers_join strip117 strip118)) (covers_join (covers_join strip119 strip120) (covers_join strip121 (covers_join strip122 strip123)))) (covers_join (covers_join (covers_join strip124 strip125) (covers_join strip126 (covers_join strip127 strip128))) (covers_join (covers_join strip129 strip130) (covers_join strip131 (covers_join strip132 strip133))))) (covers_join (covers_join (covers_join (covers_join strip134 strip135) (covers_join strip136 (covers_join strip137 strip138))) (covers_join (covers_join strip139 strip140) (covers_join strip141 (covers_join strip142 strip143)))) (covers_join (covers_join (covers_join strip144 strip145) (covers_join strip146 (covers_join strip147 strip148))) (covers_join (covers_join strip149 strip150) (covers_join strip151 (covers_join strip152 strip153))))))))
end Landau.Archive0526.Slab10
