import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab9
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨274, 277, 0, 30198⟩,
  ⟨277, 281, 0, 30198⟩,
  ⟨281, 285, 0, 30198⟩,
  ⟨285, 289, 0, 30198⟩,
  ⟨289, 296, 0, 30198⟩,
  ⟨296, 303, 0, 30198⟩,
  ⟨303, 318, 0, 30198⟩,
  ⟨318, 332, 0, 30198⟩,
  ⟨332, 347, 0, 30198⟩,
  ⟨347, 376, 0, 30198⟩,
  ⟨376, 405, 0, 30198⟩,
  ⟨405, 434, 0, 30198⟩,
  ⟨434, 463, 0, 30198⟩,
  ⟨463, 521, 0, 30198⟩,
  ⟨521, 579, 0, 30198⟩,
  ⟨579, 637, 0, 30198⟩,
  ⟨637, 695, 0, 30198⟩,
  ⟨695, 753, 0, 30198⟩,
  ⟨753, 811, 0, 30198⟩,
  ⟨811, 869, 0, 30198⟩,
  ⟨869, 898, 0, 30198⟩,
  ⟨898, 912, 0, 30198⟩,
  ⟨912, 919, 0, 30198⟩,
  ⟨919, 927, 0, 30198⟩,
  ⟨142, 144, 0, 15099⟩,
  ⟨149, 151, 0, 15099⟩,
  ⟨154, 156, 0, 15099⟩,
  ⟨156, 158, 0, 15099⟩,
  ⟨158, 161, 0, 15099⟩,
  ⟨161, 165, 0, 15099⟩,
  ⟨165, 169, 0, 15099⟩,
  ⟨169, 173, 0, 15099⟩,
  ⟨173, 176, 0, 15099⟩,
  ⟨176, 180, 0, 15099⟩,
  ⟨180, 183, 0, 15099⟩,
  ⟨183, 187, 0, 15099⟩,
  ⟨187, 190, 0, 15099⟩,
  ⟨190, 194, 0, 15099⟩,
  ⟨194, 198, 0, 15099⟩,
  ⟨198, 202, 0, 15099⟩,
  ⟨202, 205, 0, 15099⟩,
  ⟨205, 209, 0, 15099⟩,
  ⟨209, 212, 0, 15099⟩,
  ⟨212, 216, 0, 15099⟩,
  ⟨216, 219, 0, 15099⟩,
  ⟨219, 223, 0, 15099⟩,
  ⟨223, 227, 0, 15099⟩,
  ⟨227, 231, 0, 15099⟩,
  ⟨231, 234, 0, 15099⟩,
  ⟨234, 238, 0, 15099⟩,
  ⟨238, 241, 0, 15099⟩,
  ⟨241, 245, 0, 15099⟩,
  ⟨245, 248, 0, 15099⟩,
  ⟨248, 252, 0, 15099⟩,
  ⟨252, 256, 0, 15099⟩,
  ⟨256, 260, 0, 15099⟩,
  ⟨260, 263, 0, 15099⟩,
  ⟨263, 267, 0, 15099⟩,
  ⟨267, 270, 0, 15099⟩,
  ⟨270, 274, 0, 15099⟩,
  ⟨57, 58, 0, 7549⟩,
  ⟨58, 60, 0, 7549⟩,
  ⟨60, 62, 0, 7549⟩,
  ⟨62, 64, 0, 7549⟩,
  ⟨64, 65, 0, 7549⟩,
  ⟨65, 67, 0, 7549⟩,
  ⟨67, 69, 0, 7549⟩,
  ⟨69, 71, 0, 7549⟩,
  ⟨71, 74, 0, 7549⟩,
  ⟨74, 76, 0, 7549⟩,
  ⟨76, 78, 0, 7549⟩,
  ⟨78, 80, 0, 7549⟩,
  ⟨80, 82, 0, 7549⟩,
  ⟨82, 84, 0, 7549⟩,
  ⟨84, 86, 0, 7549⟩,
  ⟨86, 89, 0, 7549⟩,
  ⟨89, 91, 0, 7549⟩,
  ⟨91, 93, 0, 7549⟩,
  ⟨93, 96, 0, 7549⟩,
  ⟨96, 98, 0, 7549⟩,
  ⟨98, 100, 0, 7549⟩,
  ⟨100, 103, 0, 7549⟩,
  ⟨103, 105, 0, 7549⟩,
  ⟨105, 107, 0, 7549⟩,
  ⟨107, 109, 0, 7549⟩,
  ⟨109, 111, 0, 7549⟩,
  ⟨111, 113, 0, 7549⟩,
  ⟨113, 115, 0, 7549⟩,
  ⟨115, 118, 0, 7549⟩,
  ⟨118, 120, 0, 7549⟩,
  ⟨120, 122, 0, 7549⟩,
  ⟨122, 125, 0, 7549⟩,
  ⟨125, 127, 0, 7549⟩,
  ⟨127, 129, 0, 7549⟩,
  ⟨129, 132, 0, 7549⟩,
  ⟨132, 134, 0, 7549⟩,
  ⟨134, 136, 0, 7549⟩,
  ⟨136, 138, 0, 7549⟩,
  ⟨138, 140, 0, 7549⟩,
  ⟨140, 142, 0, 7549⟩,
  ⟨144, 147, 0, 7549⟩,
  ⟨147, 149, 0, 7549⟩,
  ⟨151, 154, 0, 7549⟩,
  ⟨21, 22, 0, 3774⟩,
  ⟨28, 29, 0, 3774⟩,
  ⟨29, 31, 0, 3774⟩,
  ⟨31, 33, 0, 3774⟩,
  ⟨33, 35, 0, 3774⟩,
  ⟨35, 38, 0, 3774⟩,
  ⟨42, 43, 0, 3774⟩,
  ⟨43, 45, 0, 3774⟩,
  ⟨45, 47, 0, 3774⟩,
  ⟨47, 49, 0, 3774⟩,
  ⟨49, 51, 0, 3774⟩,
  ⟨51, 53, 0, 3774⟩,
  ⟨53, 57, 0, 3774⟩,
  ⟨0, 1, 0, 1887⟩,
  ⟨1, 3, 0, 1887⟩,
  ⟨3, 5, 0, 1887⟩,
  ⟨5, 7, 0, 1887⟩,
  ⟨7, 8, 0, 1887⟩,
  ⟨8, 10, 0, 1887⟩,
  ⟨10, 12, 0, 1887⟩,
  ⟨12, 14, 0, 1887⟩,
  ⟨14, 15, 0, 1887⟩,
  ⟨15, 17, 0, 1887⟩,
  ⟨17, 19, 0, 1887⟩,
  ⟨19, 21, 0, 1887⟩,
  ⟨22, 24, 0, 1887⟩,
  ⟨24, 26, 0, 1887⟩,
  ⟨26, 28, 0, 1887⟩,
  ⟨38, 40, 0, 1887⟩,
  ⟨40, 42, 0, 1887⟩,
  ⟨0, 1, 1887, 3774⟩,
  ⟨1, 3, 1887, 3774⟩,
  ⟨3, 5, 1887, 3774⟩,
  ⟨5, 7, 1887, 3774⟩,
  ⟨7, 8, 1887, 3774⟩,
  ⟨8, 10, 1887, 3774⟩,
  ⟨10, 12, 1887, 3774⟩,
  ⟨12, 14, 1887, 3774⟩,
  ⟨14, 15, 1887, 3774⟩,
  ⟨15, 17, 1887, 3774⟩,
  ⟨17, 19, 1887, 3774⟩,
  ⟨19, 21, 1887, 3774⟩,
  ⟨22, 24, 1887, 3774⟩,
  ⟨24, 26, 1887, 3774⟩,
  ⟨26, 28, 1887, 3774⟩,
  ⟨38, 40, 1887, 3774⟩,
  ⟨40, 42, 1887, 3774⟩,
  ⟨0, 3, 3774, 7549⟩,
  ⟨3, 5, 3774, 7549⟩,
  ⟨5, 7, 3774, 7549⟩,
  ⟨7, 10, 3774, 7549⟩,
  ⟨10, 12, 3774, 7549⟩,
  ⟨12, 14, 3774, 7549⟩,
  ⟨14, 17, 3774, 7549⟩,
  ⟨17, 19, 3774, 7549⟩,
  ⟨19, 21, 3774, 7549⟩,
  ⟨21, 24, 3774, 7549⟩,
  ⟨24, 26, 3774, 7549⟩,
  ⟨26, 28, 3774, 7549⟩,
  ⟨28, 31, 3774, 7549⟩,
  ⟨31, 33, 3774, 7549⟩,
  ⟨33, 35, 3774, 7549⟩,
  ⟨35, 36, 3774, 7549⟩,
  ⟨36, 38, 3774, 5661⟩,
  ⟨38, 40, 3774, 5661⟩,
  ⟨40, 42, 3774, 5661⟩,
  ⟨42, 43, 3774, 5661⟩,
  ⟨43, 45, 3774, 5661⟩,
  ⟨45, 47, 3774, 5661⟩,
  ⟨47, 49, 3774, 5661⟩,
  ⟨49, 51, 3774, 5661⟩,
  ⟨51, 53, 3774, 5661⟩,
  ⟨53, 55, 3774, 5661⟩,
  ⟨55, 57, 3774, 5661⟩,
  ⟨36, 38, 5661, 7549⟩,
  ⟨38, 39, 5661, 7549⟩,
  ⟨39, 40, 5661, 7549⟩,
  ⟨40, 41, 5661, 7549⟩,
  ⟨41, 42, 5661, 7549⟩,
  ⟨42, 43, 5661, 7549⟩,
  ⟨43, 45, 5661, 7549⟩,
  ⟨45, 47, 5661, 7549⟩,
  ⟨47, 49, 5661, 7549⟩,
  ⟨49, 51, 5661, 7549⟩,
  ⟨51, 53, 5661, 7549⟩,
  ⟨53, 55, 5661, 7549⟩,
  ⟨55, 57, 5661, 7549⟩,
  ⟨57, 60, 7549, 15099⟩,
  ⟨60, 62, 7549, 15099⟩,
  ⟨62, 64, 7549, 15099⟩,
  ⟨64, 67, 7549, 15099⟩,
  ⟨67, 69, 7549, 15099⟩,
  ⟨69, 71, 7549, 15099⟩,
  ⟨71, 74, 7549, 15099⟩,
  ⟨74, 76, 7549, 15099⟩,
  ⟨76, 78, 7549, 15099⟩,
  ⟨78, 80, 7549, 15099⟩,
  ⟨80, 82, 7549, 15099⟩,
  ⟨82, 84, 7549, 15099⟩,
  ⟨84, 86, 7549, 15099⟩,
  ⟨86, 89, 7549, 15099⟩,
  ⟨89, 91, 7549, 15099⟩,
  ⟨91, 93, 7549, 15099⟩,
  ⟨93, 96, 7549, 15099⟩,
  ⟨96, 98, 7549, 15099⟩,
  ⟨98, 100, 7549, 15099⟩,
  ⟨100, 103, 7549, 15099⟩,
  ⟨103, 105, 7549, 15099⟩,
  ⟨105, 107, 7549, 15099⟩,
  ⟨107, 109, 7549, 15099⟩,
  ⟨109, 111, 7549, 15099⟩,
  ⟨111, 113, 7549, 15099⟩,
  ⟨113, 115, 7549, 15099⟩,
  ⟨115, 118, 7549, 15099⟩,
  ⟨118, 120, 7549, 15099⟩,
  ⟨120, 122, 7549, 15099⟩,
  ⟨122, 125, 7549, 15099⟩,
  ⟨125, 127, 7549, 15099⟩,
  ⟨127, 129, 7549, 15099⟩,
  ⟨129, 132, 7549, 15099⟩,
  ⟨132, 134, 7549, 15099⟩,
  ⟨134, 136, 7549, 15099⟩,
  ⟨136, 138, 7549, 15099⟩,
  ⟨138, 140, 7549, 15099⟩,
  ⟨140, 142, 7549, 15099⟩,
  ⟨144, 147, 7549, 15099⟩,
  ⟨147, 149, 7549, 15099⟩,
  ⟨151, 154, 7549, 15099⟩,
  ⟨0, 3, 7549, 11324⟩,
  ⟨3, 7, 7549, 11324⟩,
  ⟨7, 10, 7549, 11324⟩,
  ⟨10, 12, 7549, 11324⟩,
  ⟨12, 14, 7549, 11324⟩,
  ⟨14, 17, 7549, 11324⟩,
  ⟨21, 22, 7549, 11324⟩,
  ⟨22, 24, 7549, 11324⟩,
  ⟨24, 26, 7549, 11324⟩,
  ⟨26, 28, 7549, 11324⟩,
  ⟨28, 29, 7549, 11324⟩,
  ⟨29, 31, 7549, 11324⟩,
  ⟨17, 19, 7549, 9436⟩,
  ⟨19, 21, 7549, 9436⟩,
  ⟨31, 33, 7549, 9436⟩,
  ⟨33, 35, 7549, 9436⟩,
  ⟨35, 36, 7549, 9436⟩,
  ⟨36, 37, 7549, 9436⟩,
  ⟨37, 38, 7549, 9436⟩,
  ⟨38, 39, 7549, 9436⟩,
  ⟨39, 40, 7549, 9436⟩,
  ⟨41, 42, 7549, 9436⟩,
  ⟨42, 43, 7549, 9436⟩,
  ⟨43, 44, 7549, 9436⟩,
  ⟨44, 45, 7549, 9436⟩,
  ⟨45, 46, 7549, 9436⟩,
  ⟨46, 47, 7549, 9436⟩,
  ⟨47, 49, 7549, 9436⟩,
  ⟨49, 51, 7549, 9436⟩,
  ⟨51, 53, 7549, 9436⟩,
  ⟨53, 55, 7549, 9436⟩,
  ⟨55, 57, 7549, 9436⟩,
  ⟨40, 41, 7549, 8492⟩,
  ⟨40, 41, 8492, 9436⟩,
  ⟨17, 19, 9436, 11324⟩,
  ⟨19, 21, 9436, 11324⟩,
  ⟨31, 33, 9436, 11324⟩,
  ⟨33, 35, 9436, 11324⟩,
  ⟨35, 36, 9436, 11324⟩,
  ⟨36, 38, 9436, 11324⟩,
  ⟨38, 40, 9436, 11324⟩,
  ⟨40, 42, 9436, 11324⟩,
  ⟨42, 43, 9436, 11324⟩,
  ⟨43, 45, 9436, 11324⟩,
  ⟨45, 47, 9436, 11324⟩,
  ⟨47, 49, 9436, 11324⟩,
  ⟨49, 51, 9436, 11324⟩,
  ⟨51, 53, 9436, 11324⟩,
  ⟨53, 55, 9436, 11324⟩,
  ⟨55, 57, 9436, 11324⟩,
  ⟨0, 1, 11324, 15099⟩,
  ⟨1, 3, 11324, 15099⟩,
  ⟨3, 5, 11324, 15099⟩,
  ⟨5, 7, 11324, 15099⟩,
  ⟨7, 10, 11324, 15099⟩,
  ⟨10, 12, 11324, 15099⟩,
  ⟨12, 14, 11324, 15099⟩,
  ⟨14, 15, 11324, 15099⟩,
  ⟨21, 22, 11324, 15099⟩,
  ⟨28, 29, 11324, 15099⟩,
  ⟨15, 17, 11324, 13211⟩,
  ⟨17, 19, 11324, 13211⟩,
  ⟨19, 21, 11324, 13211⟩,
  ⟨22, 24, 11324, 13211⟩,
  ⟨24, 26, 11324, 13211⟩,
  ⟨26, 28, 11324, 13211⟩,
  ⟨29, 31, 11324, 13211⟩,
  ⟨31, 33, 11324, 13211⟩,
  ⟨33, 35, 11324, 13211⟩,
  ⟨35, 36, 11324, 13211⟩,
  ⟨36, 38, 11324, 13211⟩,
  ⟨38, 40, 11324, 13211⟩,
  ⟨40, 42, 11324, 13211⟩,
  ⟨42, 43, 11324, 13211⟩,
  ⟨43, 45, 11324, 13211⟩,
  ⟨45, 47, 11324, 13211⟩,
  ⟨47, 49, 11324, 13211⟩,
  ⟨49, 51, 11324, 13211⟩,
  ⟨51, 53, 11324, 13211⟩,
  ⟨53, 54, 11324, 13211⟩,
  ⟨54, 55, 11324, 13211⟩,
  ⟨55, 56, 11324, 13211⟩,
  ⟨56, 57, 11324, 13211⟩,
  ⟨15, 17, 13211, 15099⟩,
  ⟨17, 19, 13211, 15099⟩,
  ⟨19, 21, 13211, 15099⟩,
  ⟨22, 24, 13211, 15099⟩,
  ⟨24, 26, 13211, 15099⟩,
  ⟨26, 28, 13211, 15099⟩,
  ⟨29, 31, 13211, 15099⟩,
  ⟨31, 33, 13211, 15099⟩,
  ⟨33, 35, 13211, 15099⟩,
  ⟨35, 36, 13211, 15099⟩,
  ⟨36, 38, 13211, 15099⟩,
  ⟨38, 40, 13211, 15099⟩,
  ⟨40, 42, 13211, 15099⟩,
  ⟨42, 43, 13211, 15099⟩,
  ⟨43, 45, 13211, 15099⟩,
  ⟨45, 47, 13211, 15099⟩,
  ⟨47, 49, 13211, 15099⟩,
  ⟨49, 50, 13211, 15099⟩,
  ⟨50, 51, 13211, 15099⟩,
  ⟨51, 52, 13211, 15099⟩,
  ⟨52, 53, 13211, 15099⟩,
  ⟨53, 54, 13211, 15099⟩,
  ⟨54, 55, 13211, 15099⟩,
  ⟨55, 56, 13211, 14155⟩,
  ⟨56, 57, 13211, 14155⟩,
  ⟨55, 56, 14155, 15099⟩,
  ⟨56, 57, 14155, 15099⟩,
  ⟨105, 107, 15099, 30198⟩,
  ⟨109, 111, 15099, 30198⟩,
  ⟨120, 122, 15099, 30198⟩,
  ⟨127, 129, 15099, 30198⟩,
  ⟨132, 134, 15099, 30198⟩,
  ⟨134, 136, 15099, 30198⟩,
  ⟨136, 138, 15099, 30198⟩,
  ⟨138, 140, 15099, 30198⟩,
  ⟨140, 142, 15099, 30198⟩,
  ⟨142, 144, 15099, 30198⟩,
  ⟨144, 147, 15099, 30198⟩,
  ⟨147, 151, 15099, 30198⟩,
  ⟨151, 154, 15099, 30198⟩,
  ⟨154, 158, 15099, 30198⟩,
  ⟨158, 161, 15099, 30198⟩,
  ⟨161, 165, 15099, 30198⟩,
  ⟨165, 169, 15099, 30198⟩,
  ⟨169, 173, 15099, 30198⟩,
  ⟨173, 176, 15099, 30198⟩,
  ⟨176, 180, 15099, 30198⟩,
  ⟨180, 183, 15099, 30198⟩,
  ⟨183, 187, 15099, 30198⟩,
  ⟨187, 190, 15099, 30198⟩,
  ⟨190, 194, 15099, 30198⟩,
  ⟨194, 198, 15099, 30198⟩,
  ⟨198, 202, 15099, 30198⟩,
  ⟨202, 205, 15099, 30198⟩,
  ⟨205, 209, 15099, 30198⟩,
  ⟨209, 212, 15099, 30198⟩,
  ⟨212, 216, 15099, 30198⟩,
  ⟨216, 219, 15099, 30198⟩,
  ⟨219, 223, 15099, 30198⟩,
  ⟨223, 227, 15099, 30198⟩,
  ⟨227, 231, 15099, 30198⟩,
  ⟨231, 234, 15099, 30198⟩,
  ⟨234, 238, 15099, 30198⟩,
  ⟨238, 241, 15099, 30198⟩,
  ⟨241, 245, 15099, 30198⟩,
  ⟨245, 248, 15099, 30198⟩,
  ⟨248, 252, 15099, 30198⟩,
  ⟨252, 256, 15099, 30198⟩,
  ⟨256, 260, 15099, 30198⟩,
  ⟨260, 263, 15099, 30198⟩,
  ⟨263, 267, 15099, 30198⟩,
  ⟨267, 270, 15099, 30198⟩,
  ⟨270, 274, 15099, 30198⟩,
  ⟨42, 43, 15099, 22648⟩,
  ⟨43, 45, 15099, 22648⟩,
  ⟨45, 47, 15099, 22648⟩,
  ⟨47, 49, 15099, 22648⟩,
  ⟨49, 51, 15099, 22648⟩,
  ⟨51, 53, 15099, 22648⟩,
  ⟨53, 55, 15099, 22648⟩,
  ⟨55, 56, 15099, 22648⟩,
  ⟨56, 57, 15099, 22648⟩,
  ⟨57, 58, 15099, 22648⟩,
  ⟨58, 59, 15099, 22648⟩,
  ⟨59, 60, 15099, 22648⟩,
  ⟨60, 62, 15099, 22648⟩,
  ⟨62, 64, 15099, 22648⟩,
  ⟨64, 65, 15099, 22648⟩,
  ⟨65, 66, 15099, 22648⟩,
  ⟨66, 67, 15099, 22648⟩,
  ⟨67, 69, 15099, 22648⟩,
  ⟨69, 71, 15099, 22648⟩,
  ⟨71, 72, 15099, 22648⟩,
  ⟨72, 74, 15099, 22648⟩,
  ⟨74, 76, 15099, 22648⟩,
  ⟨76, 78, 15099, 22648⟩,
  ⟨78, 80, 15099, 22648⟩,
  ⟨80, 82, 15099, 22648⟩,
  ⟨82, 84, 15099, 22648⟩,
  ⟨84, 86, 15099, 22648⟩,
  ⟨86, 89, 15099, 22648⟩,
  ⟨89, 91, 15099, 22648⟩,
  ⟨91, 93, 15099, 22648⟩,
  ⟨93, 96, 15099, 22648⟩,
  ⟨96, 98, 15099, 22648⟩,
  ⟨98, 100, 15099, 22648⟩,
  ⟨100, 103, 15099, 22648⟩,
  ⟨103, 105, 15099, 22648⟩,
  ⟨107, 109, 15099, 22648⟩,
  ⟨111, 113, 15099, 22648⟩,
  ⟨113, 115, 15099, 22648⟩,
  ⟨115, 118, 15099, 22648⟩,
  ⟨118, 120, 15099, 22648⟩,
  ⟨122, 125, 15099, 22648⟩,
  ⟨125, 127, 15099, 22648⟩,
  ⟨129, 132, 15099, 22648⟩,
  ⟨0, 1, 15099, 18873⟩,
  ⟨1, 3, 15099, 18873⟩,
  ⟨3, 5, 15099, 18873⟩,
  ⟨5, 7, 15099, 18873⟩,
  ⟨7, 8, 15099, 18873⟩,
  ⟨8, 10, 15099, 18873⟩,
  ⟨10, 12, 15099, 18873⟩,
  ⟨12, 14, 15099, 18873⟩,
  ⟨14, 15, 15099, 18873⟩,
  ⟨15, 17, 15099, 18873⟩,
  ⟨17, 19, 15099, 18873⟩,
  ⟨19, 21, 15099, 18873⟩,
  ⟨21, 22, 15099, 18873⟩,
  ⟨22, 24, 15099, 18873⟩,
  ⟨24, 26, 15099, 18873⟩,
  ⟨26, 28, 15099, 18873⟩,
  ⟨28, 31, 15099, 18873⟩,
  ⟨31, 33, 15099, 18873⟩,
  ⟨33, 35, 15099, 18873⟩,
  ⟨35, 36, 15099, 18873⟩,
  ⟨36, 38, 15099, 16986⟩,
  ⟨38, 40, 15099, 16986⟩,
  ⟨40, 42, 15099, 16986⟩,
  ⟨36, 38, 16986, 18873⟩,
  ⟨38, 40, 16986, 18873⟩,
  ⟨40, 42, 16986, 18873⟩,
  ⟨0, 3, 18873, 22648⟩,
  ⟨3, 5, 18873, 22648⟩,
  ⟨5, 7, 18873, 22648⟩,
  ⟨7, 10, 18873, 22648⟩,
  ⟨10, 12, 18873, 22648⟩,
  ⟨12, 14, 18873, 22648⟩,
  ⟨14, 17, 18873, 22648⟩,
  ⟨17, 19, 18873, 22648⟩,
  ⟨19, 21, 18873, 22648⟩,
  ⟨21, 24, 18873, 22648⟩,
  ⟨24, 26, 18873, 22648⟩,
  ⟨26, 28, 18873, 22648⟩,
  ⟨28, 31, 18873, 22648⟩,
  ⟨31, 33, 18873, 22648⟩,
  ⟨33, 35, 18873, 22648⟩,
  ⟨35, 36, 18873, 22648⟩,
  ⟨36, 38, 18873, 20760⟩,
  ⟨38, 40, 18873, 20760⟩,
  ⟨40, 42, 18873, 20760⟩,
  ⟨36, 38, 20760, 22648⟩,
  ⟨38, 40, 20760, 22648⟩,
  ⟨40, 42, 20760, 22648⟩,
  ⟨52, 53, 22648, 30198⟩,
  ⟨54, 55, 22648, 30198⟩,
  ⟨56, 57, 22648, 30198⟩,
  ⟨58, 60, 22648, 30198⟩,
  ⟨61, 62, 22648, 30198⟩,
  ⟨63, 64, 22648, 30198⟩,
  ⟨65, 67, 22648, 30198⟩,
  ⟨68, 69, 22648, 30198⟩,
  ⟨70, 71, 22648, 30198⟩,
  ⟨72, 74, 22648, 30198⟩,
  ⟨75, 76, 22648, 30198⟩,
  ⟨77, 78, 22648, 30198⟩,
  ⟨79, 80, 22648, 30198⟩,
  ⟨81, 82, 22648, 30198⟩,
  ⟨83, 84, 22648, 30198⟩,
  ⟨85, 86, 22648, 30198⟩,
  ⟨87, 89, 22648, 30198⟩,
  ⟨90, 91, 22648, 30198⟩,
  ⟨92, 93, 22648, 30198⟩,
  ⟨94, 96, 22648, 30198⟩,
  ⟨97, 98, 22648, 30198⟩,
  ⟨99, 100, 22648, 30198⟩,
  ⟨101, 103, 22648, 30198⟩,
  ⟨104, 105, 22648, 30198⟩,
  ⟨108, 109, 22648, 30198⟩,
  ⟨112, 113, 22648, 30198⟩,
  ⟨113, 115, 22648, 30198⟩,
  ⟨115, 116, 22648, 30198⟩,
  ⟨116, 118, 22648, 30198⟩,
  ⟨118, 119, 22648, 30198⟩,
  ⟨119, 120, 22648, 30198⟩,
  ⟨122, 123, 22648, 30198⟩,
  ⟨123, 125, 22648, 30198⟩,
  ⟨125, 127, 22648, 30198⟩,
  ⟨129, 132, 22648, 30198⟩,
  ⟨0, 1, 22648, 26423⟩,
  ⟨1, 3, 22648, 26423⟩,
  ⟨3, 5, 22648, 26423⟩,
  ⟨5, 7, 22648, 26423⟩,
  ⟨7, 8, 22648, 26423⟩,
  ⟨8, 10, 22648, 26423⟩,
  ⟨10, 12, 22648, 26423⟩,
  ⟨12, 14, 22648, 26423⟩,
  ⟨14, 15, 22648, 26423⟩,
  ⟨15, 17, 22648, 26423⟩,
  ⟨17, 19, 22648, 26423⟩,
  ⟨19, 21, 22648, 26423⟩,
  ⟨21, 22, 22648, 26423⟩,
  ⟨22, 24, 22648, 26423⟩,
  ⟨24, 26, 22648, 26423⟩,
  ⟨28, 29, 22648, 26423⟩,
  ⟨35, 36, 22648, 26423⟩,
  ⟨42, 43, 22648, 26423⟩,
  ⟨43, 44, 22648, 26423⟩,
  ⟨45, 46, 22648, 26423⟩,
  ⟨46, 47, 22648, 26423⟩,
  ⟨47, 48, 22648, 26423⟩,
  ⟨48, 49, 22648, 26423⟩,
  ⟨49, 50, 22648, 26423⟩,
  ⟨50, 51, 22648, 26423⟩,
  ⟨51, 52, 22648, 26423⟩,
  ⟨53, 54, 22648, 26423⟩,
  ⟨55, 56, 22648, 26423⟩,
  ⟨57, 58, 22648, 26423⟩,
  ⟨60, 61, 22648, 26423⟩,
  ⟨62, 63, 22648, 26423⟩,
  ⟨64, 65, 22648, 26423⟩,
  ⟨67, 68, 22648, 26423⟩,
  ⟨69, 70, 22648, 26423⟩,
  ⟨71, 72, 22648, 26423⟩,
  ⟨74, 75, 22648, 26423⟩,
  ⟨76, 77, 22648, 26423⟩,
  ⟨78, 79, 22648, 26423⟩,
  ⟨80, 81, 22648, 26423⟩,
  ⟨82, 83, 22648, 26423⟩,
  ⟨84, 85, 22648, 26423⟩,
  ⟨86, 87, 22648, 26423⟩,
  ⟨89, 90, 22648, 26423⟩,
  ⟨91, 92, 22648, 26423⟩,
  ⟨93, 94, 22648, 26423⟩,
  ⟨96, 97, 22648, 26423⟩,
  ⟨98, 99, 22648, 26423⟩,
  ⟨100, 101, 22648, 26423⟩,
  ⟨103, 104, 22648, 26423⟩,
  ⟨107, 108, 22648, 26423⟩,
  ⟨111, 112, 22648, 26423⟩,
  ⟨26, 28, 22648, 24535⟩,
  ⟨29, 31, 22648, 24535⟩,
  ⟨31, 33, 22648, 24535⟩,
  ⟨33, 35, 22648, 24535⟩,
  ⟨36, 38, 22648, 24535⟩,
  ⟨38, 40, 22648, 24535⟩,
  ⟨40, 42, 22648, 24535⟩,
  ⟨44, 45, 22648, 24535⟩,
  ⟨26, 28, 24535, 26423⟩,
  ⟨29, 31, 24535, 26423⟩,
  ⟨31, 33, 24535, 26423⟩,
  ⟨33, 35, 24535, 26423⟩,
  ⟨36, 38, 24535, 26423⟩,
  ⟨38, 40, 24535, 26423⟩,
  ⟨40, 42, 24535, 26423⟩,
  ⟨44, 45, 24535, 26423⟩,
  ⟨0, 1, 26423, 30198⟩,
  ⟨7, 8, 26423, 30198⟩,
  ⟨14, 15, 26423, 30198⟩,
  ⟨21, 22, 26423, 30198⟩,
  ⟨28, 29, 26423, 30198⟩,
  ⟨29, 31, 26423, 30198⟩,
  ⟨31, 33, 26423, 30198⟩,
  ⟨33, 35, 26423, 30198⟩,
  ⟨35, 36, 26423, 30198⟩,
  ⟨36, 38, 26423, 30198⟩,
  ⟨42, 43, 26423, 30198⟩,
  ⟨43, 44, 26423, 30198⟩,
  ⟨44, 45, 26423, 30198⟩,
  ⟨45, 46, 26423, 30198⟩,
  ⟨46, 47, 26423, 30198⟩,
  ⟨47, 48, 26423, 30198⟩,
  ⟨48, 49, 26423, 30198⟩,
  ⟨49, 50, 26423, 30198⟩,
  ⟨50, 51, 26423, 30198⟩,
  ⟨51, 52, 26423, 30198⟩,
  ⟨53, 54, 26423, 30198⟩,
  ⟨55, 56, 26423, 30198⟩,
  ⟨57, 58, 26423, 30198⟩,
  ⟨60, 61, 26423, 30198⟩,
  ⟨62, 63, 26423, 30198⟩,
  ⟨64, 65, 26423, 30198⟩,
  ⟨67, 68, 26423, 30198⟩,
  ⟨69, 70, 26423, 30198⟩,
  ⟨71, 72, 26423, 30198⟩,
  ⟨74, 75, 26423, 30198⟩,
  ⟨76, 77, 26423, 30198⟩,
  ⟨78, 79, 26423, 30198⟩,
  ⟨80, 81, 26423, 30198⟩,
  ⟨82, 83, 26423, 30198⟩,
  ⟨84, 85, 26423, 30198⟩,
  ⟨86, 87, 26423, 30198⟩,
  ⟨89, 90, 26423, 30198⟩,
  ⟨91, 92, 26423, 30198⟩,
  ⟨93, 94, 26423, 30198⟩,
  ⟨96, 97, 26423, 30198⟩,
  ⟨98, 99, 26423, 30198⟩,
  ⟨100, 101, 26423, 30198⟩,
  ⟨103, 104, 26423, 30198⟩,
  ⟨107, 108, 26423, 30198⟩,
  ⟨111, 112, 26423, 30198⟩,
  ⟨1, 3, 26423, 28310⟩,
  ⟨3, 5, 26423, 28310⟩,
  ⟨5, 7, 26423, 28310⟩,
  ⟨8, 10, 26423, 28310⟩,
  ⟨10, 12, 26423, 28310⟩,
  ⟨12, 14, 26423, 28310⟩,
  ⟨15, 17, 26423, 28310⟩,
  ⟨17, 19, 26423, 28310⟩,
  ⟨19, 21, 26423, 28310⟩,
  ⟨22, 24, 26423, 28310⟩,
  ⟨24, 26, 26423, 28310⟩,
  ⟨26, 28, 26423, 28310⟩,
  ⟨38, 40, 26423, 28310⟩,
  ⟨40, 42, 26423, 28310⟩,
  ⟨1, 3, 28310, 30198⟩,
  ⟨3, 5, 28310, 30198⟩,
  ⟨5, 7, 28310, 30198⟩,
  ⟨8, 10, 28310, 30198⟩,
  ⟨10, 12, 28310, 30198⟩,
  ⟨12, 14, 28310, 30198⟩,
  ⟨15, 17, 28310, 30198⟩,
  ⟨17, 19, 28310, 30198⟩,
  ⟨19, 21, 28310, 30198⟩,
  ⟨22, 24, 28310, 30198⟩,
  ⟨24, 26, 28310, 30198⟩,
  ⟨26, 28, 28310, 30198⟩,
  ⟨38, 40, 28310, 30198⟩,
  ⟨40, 42, 28310, 30198⟩
]

private theorem strip0 : Covers rects 0 1 30198 :=
  covers_strip rects 0 1 30198 (by decide) (by decide)

private theorem strip1 : Covers rects 1 3 30198 :=
  covers_strip rects 1 3 30198 (by decide) (by decide)

private theorem strip2 : Covers rects 3 5 30198 :=
  covers_strip rects 3 5 30198 (by decide) (by decide)

private theorem strip3 : Covers rects 5 7 30198 :=
  covers_strip rects 5 7 30198 (by decide) (by decide)

private theorem strip4 : Covers rects 7 8 30198 :=
  covers_strip rects 7 8 30198 (by decide) (by decide)

private theorem strip5 : Covers rects 8 10 30198 :=
  covers_strip rects 8 10 30198 (by decide) (by decide)

private theorem strip6 : Covers rects 10 12 30198 :=
  covers_strip rects 10 12 30198 (by decide) (by decide)

private theorem strip7 : Covers rects 12 14 30198 :=
  covers_strip rects 12 14 30198 (by decide) (by decide)

private theorem strip8 : Covers rects 14 15 30198 :=
  covers_strip rects 14 15 30198 (by decide) (by decide)

private theorem strip9 : Covers rects 15 17 30198 :=
  covers_strip rects 15 17 30198 (by decide) (by decide)

private theorem strip10 : Covers rects 17 19 30198 :=
  covers_strip rects 17 19 30198 (by decide) (by decide)

private theorem strip11 : Covers rects 19 21 30198 :=
  covers_strip rects 19 21 30198 (by decide) (by decide)

private theorem strip12 : Covers rects 21 22 30198 :=
  covers_strip rects 21 22 30198 (by decide) (by decide)

private theorem strip13 : Covers rects 22 24 30198 :=
  covers_strip rects 22 24 30198 (by decide) (by decide)

private theorem strip14 : Covers rects 24 26 30198 :=
  covers_strip rects 24 26 30198 (by decide) (by decide)

private theorem strip15 : Covers rects 26 28 30198 :=
  covers_strip rects 26 28 30198 (by decide) (by decide)

private theorem strip16 : Covers rects 28 29 30198 :=
  covers_strip rects 28 29 30198 (by decide) (by decide)

private theorem strip17 : Covers rects 29 31 30198 :=
  covers_strip rects 29 31 30198 (by decide) (by decide)

private theorem strip18 : Covers rects 31 33 30198 :=
  covers_strip rects 31 33 30198 (by decide) (by decide)

private theorem strip19 : Covers rects 33 35 30198 :=
  covers_strip rects 33 35 30198 (by decide) (by decide)

private theorem strip20 : Covers rects 35 36 30198 :=
  covers_strip rects 35 36 30198 (by decide) (by decide)

private theorem strip21 : Covers rects 36 37 30198 :=
  covers_strip rects 36 37 30198 (by decide) (by decide)

private theorem strip22 : Covers rects 37 38 30198 :=
  covers_strip rects 37 38 30198 (by decide) (by decide)

private theorem strip23 : Covers rects 38 39 30198 :=
  covers_strip rects 38 39 30198 (by decide) (by decide)

private theorem strip24 : Covers rects 39 40 30198 :=
  covers_strip rects 39 40 30198 (by decide) (by decide)

private theorem strip25 : Covers rects 40 41 30198 :=
  covers_strip rects 40 41 30198 (by decide) (by decide)

private theorem strip26 : Covers rects 41 42 30198 :=
  covers_strip rects 41 42 30198 (by decide) (by decide)

private theorem strip27 : Covers rects 42 43 30198 :=
  covers_strip rects 42 43 30198 (by decide) (by decide)

private theorem strip28 : Covers rects 43 44 30198 :=
  covers_strip rects 43 44 30198 (by decide) (by decide)

private theorem strip29 : Covers rects 44 45 30198 :=
  covers_strip rects 44 45 30198 (by decide) (by decide)

private theorem strip30 : Covers rects 45 46 30198 :=
  covers_strip rects 45 46 30198 (by decide) (by decide)

private theorem strip31 : Covers rects 46 47 30198 :=
  covers_strip rects 46 47 30198 (by decide) (by decide)

private theorem strip32 : Covers rects 47 48 30198 :=
  covers_strip rects 47 48 30198 (by decide) (by decide)

private theorem strip33 : Covers rects 48 49 30198 :=
  covers_strip rects 48 49 30198 (by decide) (by decide)

private theorem strip34 : Covers rects 49 50 30198 :=
  covers_strip rects 49 50 30198 (by decide) (by decide)

private theorem strip35 : Covers rects 50 51 30198 :=
  covers_strip rects 50 51 30198 (by decide) (by decide)

private theorem strip36 : Covers rects 51 52 30198 :=
  covers_strip rects 51 52 30198 (by decide) (by decide)

private theorem strip37 : Covers rects 52 53 30198 :=
  covers_strip rects 52 53 30198 (by decide) (by decide)

private theorem strip38 : Covers rects 53 54 30198 :=
  covers_strip rects 53 54 30198 (by decide) (by decide)

private theorem strip39 : Covers rects 54 55 30198 :=
  covers_strip rects 54 55 30198 (by decide) (by decide)

private theorem strip40 : Covers rects 55 56 30198 :=
  covers_strip rects 55 56 30198 (by decide) (by decide)

private theorem strip41 : Covers rects 56 57 30198 :=
  covers_strip rects 56 57 30198 (by decide) (by decide)

private theorem strip42 : Covers rects 57 58 30198 :=
  covers_strip rects 57 58 30198 (by decide) (by decide)

private theorem strip43 : Covers rects 58 59 30198 :=
  covers_strip rects 58 59 30198 (by decide) (by decide)

private theorem strip44 : Covers rects 59 60 30198 :=
  covers_strip rects 59 60 30198 (by decide) (by decide)

private theorem strip45 : Covers rects 60 61 30198 :=
  covers_strip rects 60 61 30198 (by decide) (by decide)

private theorem strip46 : Covers rects 61 62 30198 :=
  covers_strip rects 61 62 30198 (by decide) (by decide)

private theorem strip47 : Covers rects 62 63 30198 :=
  covers_strip rects 62 63 30198 (by decide) (by decide)

private theorem strip48 : Covers rects 63 64 30198 :=
  covers_strip rects 63 64 30198 (by decide) (by decide)

private theorem strip49 : Covers rects 64 65 30198 :=
  covers_strip rects 64 65 30198 (by decide) (by decide)

private theorem strip50 : Covers rects 65 66 30198 :=
  covers_strip rects 65 66 30198 (by decide) (by decide)

private theorem strip51 : Covers rects 66 67 30198 :=
  covers_strip rects 66 67 30198 (by decide) (by decide)

private theorem strip52 : Covers rects 67 68 30198 :=
  covers_strip rects 67 68 30198 (by decide) (by decide)

private theorem strip53 : Covers rects 68 69 30198 :=
  covers_strip rects 68 69 30198 (by decide) (by decide)

private theorem strip54 : Covers rects 69 70 30198 :=
  covers_strip rects 69 70 30198 (by decide) (by decide)

private theorem strip55 : Covers rects 70 71 30198 :=
  covers_strip rects 70 71 30198 (by decide) (by decide)

private theorem strip56 : Covers rects 71 72 30198 :=
  covers_strip rects 71 72 30198 (by decide) (by decide)

private theorem strip57 : Covers rects 72 74 30198 :=
  covers_strip rects 72 74 30198 (by decide) (by decide)

private theorem strip58 : Covers rects 74 75 30198 :=
  covers_strip rects 74 75 30198 (by decide) (by decide)

private theorem strip59 : Covers rects 75 76 30198 :=
  covers_strip rects 75 76 30198 (by decide) (by decide)

private theorem strip60 : Covers rects 76 77 30198 :=
  covers_strip rects 76 77 30198 (by decide) (by decide)

private theorem strip61 : Covers rects 77 78 30198 :=
  covers_strip rects 77 78 30198 (by decide) (by decide)

private theorem strip62 : Covers rects 78 79 30198 :=
  covers_strip rects 78 79 30198 (by decide) (by decide)

private theorem strip63 : Covers rects 79 80 30198 :=
  covers_strip rects 79 80 30198 (by decide) (by decide)

private theorem strip64 : Covers rects 80 81 30198 :=
  covers_strip rects 80 81 30198 (by decide) (by decide)

private theorem strip65 : Covers rects 81 82 30198 :=
  covers_strip rects 81 82 30198 (by decide) (by decide)

private theorem strip66 : Covers rects 82 83 30198 :=
  covers_strip rects 82 83 30198 (by decide) (by decide)

private theorem strip67 : Covers rects 83 84 30198 :=
  covers_strip rects 83 84 30198 (by decide) (by decide)

private theorem strip68 : Covers rects 84 85 30198 :=
  covers_strip rects 84 85 30198 (by decide) (by decide)

private theorem strip69 : Covers rects 85 86 30198 :=
  covers_strip rects 85 86 30198 (by decide) (by decide)

private theorem strip70 : Covers rects 86 87 30198 :=
  covers_strip rects 86 87 30198 (by decide) (by decide)

private theorem strip71 : Covers rects 87 89 30198 :=
  covers_strip rects 87 89 30198 (by decide) (by decide)

private theorem strip72 : Covers rects 89 90 30198 :=
  covers_strip rects 89 90 30198 (by decide) (by decide)

private theorem strip73 : Covers rects 90 91 30198 :=
  covers_strip rects 90 91 30198 (by decide) (by decide)

private theorem strip74 : Covers rects 91 92 30198 :=
  covers_strip rects 91 92 30198 (by decide) (by decide)

private theorem strip75 : Covers rects 92 93 30198 :=
  covers_strip rects 92 93 30198 (by decide) (by decide)

private theorem strip76 : Covers rects 93 94 30198 :=
  covers_strip rects 93 94 30198 (by decide) (by decide)

private theorem strip77 : Covers rects 94 96 30198 :=
  covers_strip rects 94 96 30198 (by decide) (by decide)

private theorem strip78 : Covers rects 96 97 30198 :=
  covers_strip rects 96 97 30198 (by decide) (by decide)

private theorem strip79 : Covers rects 97 98 30198 :=
  covers_strip rects 97 98 30198 (by decide) (by decide)

private theorem strip80 : Covers rects 98 99 30198 :=
  covers_strip rects 98 99 30198 (by decide) (by decide)

private theorem strip81 : Covers rects 99 100 30198 :=
  covers_strip rects 99 100 30198 (by decide) (by decide)

private theorem strip82 : Covers rects 100 101 30198 :=
  covers_strip rects 100 101 30198 (by decide) (by decide)

private theorem strip83 : Covers rects 101 103 30198 :=
  covers_strip rects 101 103 30198 (by decide) (by decide)

private theorem strip84 : Covers rects 103 104 30198 :=
  covers_strip rects 103 104 30198 (by decide) (by decide)

private theorem strip85 : Covers rects 104 105 30198 :=
  covers_strip rects 104 105 30198 (by decide) (by decide)

private theorem strip86 : Covers rects 105 107 30198 :=
  covers_strip rects 105 107 30198 (by decide) (by decide)

private theorem strip87 : Covers rects 107 108 30198 :=
  covers_strip rects 107 108 30198 (by decide) (by decide)

private theorem strip88 : Covers rects 108 109 30198 :=
  covers_strip rects 108 109 30198 (by decide) (by decide)

private theorem strip89 : Covers rects 109 111 30198 :=
  covers_strip rects 109 111 30198 (by decide) (by decide)

private theorem strip90 : Covers rects 111 112 30198 :=
  covers_strip rects 111 112 30198 (by decide) (by decide)

private theorem strip91 : Covers rects 112 113 30198 :=
  covers_strip rects 112 113 30198 (by decide) (by decide)

private theorem strip92 : Covers rects 113 115 30198 :=
  covers_strip rects 113 115 30198 (by decide) (by decide)

private theorem strip93 : Covers rects 115 116 30198 :=
  covers_strip rects 115 116 30198 (by decide) (by decide)

private theorem strip94 : Covers rects 116 118 30198 :=
  covers_strip rects 116 118 30198 (by decide) (by decide)

private theorem strip95 : Covers rects 118 119 30198 :=
  covers_strip rects 118 119 30198 (by decide) (by decide)

private theorem strip96 : Covers rects 119 120 30198 :=
  covers_strip rects 119 120 30198 (by decide) (by decide)

private theorem strip97 : Covers rects 120 122 30198 :=
  covers_strip rects 120 122 30198 (by decide) (by decide)

private theorem strip98 : Covers rects 122 123 30198 :=
  covers_strip rects 122 123 30198 (by decide) (by decide)

private theorem strip99 : Covers rects 123 125 30198 :=
  covers_strip rects 123 125 30198 (by decide) (by decide)

private theorem strip100 : Covers rects 125 127 30198 :=
  covers_strip rects 125 127 30198 (by decide) (by decide)

private theorem strip101 : Covers rects 127 129 30198 :=
  covers_strip rects 127 129 30198 (by decide) (by decide)

private theorem strip102 : Covers rects 129 132 30198 :=
  covers_strip rects 129 132 30198 (by decide) (by decide)

private theorem strip103 : Covers rects 132 134 30198 :=
  covers_strip rects 132 134 30198 (by decide) (by decide)

private theorem strip104 : Covers rects 134 136 30198 :=
  covers_strip rects 134 136 30198 (by decide) (by decide)

private theorem strip105 : Covers rects 136 138 30198 :=
  covers_strip rects 136 138 30198 (by decide) (by decide)

private theorem strip106 : Covers rects 138 140 30198 :=
  covers_strip rects 138 140 30198 (by decide) (by decide)

private theorem strip107 : Covers rects 140 142 30198 :=
  covers_strip rects 140 142 30198 (by decide) (by decide)

private theorem strip108 : Covers rects 142 144 30198 :=
  covers_strip rects 142 144 30198 (by decide) (by decide)

private theorem strip109 : Covers rects 144 147 30198 :=
  covers_strip rects 144 147 30198 (by decide) (by decide)

private theorem strip110 : Covers rects 147 149 30198 :=
  covers_strip rects 147 149 30198 (by decide) (by decide)

private theorem strip111 : Covers rects 149 151 30198 :=
  covers_strip rects 149 151 30198 (by decide) (by decide)

private theorem strip112 : Covers rects 151 154 30198 :=
  covers_strip rects 151 154 30198 (by decide) (by decide)

private theorem strip113 : Covers rects 154 156 30198 :=
  covers_strip rects 154 156 30198 (by decide) (by decide)

private theorem strip114 : Covers rects 156 158 30198 :=
  covers_strip rects 156 158 30198 (by decide) (by decide)

private theorem strip115 : Covers rects 158 161 30198 :=
  covers_strip rects 158 161 30198 (by decide) (by decide)

private theorem strip116 : Covers rects 161 165 30198 :=
  covers_strip rects 161 165 30198 (by decide) (by decide)

private theorem strip117 : Covers rects 165 169 30198 :=
  covers_strip rects 165 169 30198 (by decide) (by decide)

private theorem strip118 : Covers rects 169 173 30198 :=
  covers_strip rects 169 173 30198 (by decide) (by decide)

private theorem strip119 : Covers rects 173 176 30198 :=
  covers_strip rects 173 176 30198 (by decide) (by decide)

private theorem strip120 : Covers rects 176 180 30198 :=
  covers_strip rects 176 180 30198 (by decide) (by decide)

private theorem strip121 : Covers rects 180 183 30198 :=
  covers_strip rects 180 183 30198 (by decide) (by decide)

private theorem strip122 : Covers rects 183 187 30198 :=
  covers_strip rects 183 187 30198 (by decide) (by decide)

private theorem strip123 : Covers rects 187 190 30198 :=
  covers_strip rects 187 190 30198 (by decide) (by decide)

private theorem strip124 : Covers rects 190 194 30198 :=
  covers_strip rects 190 194 30198 (by decide) (by decide)

private theorem strip125 : Covers rects 194 198 30198 :=
  covers_strip rects 194 198 30198 (by decide) (by decide)

private theorem strip126 : Covers rects 198 202 30198 :=
  covers_strip rects 198 202 30198 (by decide) (by decide)

private theorem strip127 : Covers rects 202 205 30198 :=
  covers_strip rects 202 205 30198 (by decide) (by decide)

private theorem strip128 : Covers rects 205 209 30198 :=
  covers_strip rects 205 209 30198 (by decide) (by decide)

private theorem strip129 : Covers rects 209 212 30198 :=
  covers_strip rects 209 212 30198 (by decide) (by decide)

private theorem strip130 : Covers rects 212 216 30198 :=
  covers_strip rects 212 216 30198 (by decide) (by decide)

private theorem strip131 : Covers rects 216 219 30198 :=
  covers_strip rects 216 219 30198 (by decide) (by decide)

private theorem strip132 : Covers rects 219 223 30198 :=
  covers_strip rects 219 223 30198 (by decide) (by decide)

private theorem strip133 : Covers rects 223 227 30198 :=
  covers_strip rects 223 227 30198 (by decide) (by decide)

private theorem strip134 : Covers rects 227 231 30198 :=
  covers_strip rects 227 231 30198 (by decide) (by decide)

private theorem strip135 : Covers rects 231 234 30198 :=
  covers_strip rects 231 234 30198 (by decide) (by decide)

private theorem strip136 : Covers rects 234 238 30198 :=
  covers_strip rects 234 238 30198 (by decide) (by decide)

private theorem strip137 : Covers rects 238 241 30198 :=
  covers_strip rects 238 241 30198 (by decide) (by decide)

private theorem strip138 : Covers rects 241 245 30198 :=
  covers_strip rects 241 245 30198 (by decide) (by decide)

private theorem strip139 : Covers rects 245 248 30198 :=
  covers_strip rects 245 248 30198 (by decide) (by decide)

private theorem strip140 : Covers rects 248 252 30198 :=
  covers_strip rects 248 252 30198 (by decide) (by decide)

private theorem strip141 : Covers rects 252 256 30198 :=
  covers_strip rects 252 256 30198 (by decide) (by decide)

private theorem strip142 : Covers rects 256 260 30198 :=
  covers_strip rects 256 260 30198 (by decide) (by decide)

private theorem strip143 : Covers rects 260 263 30198 :=
  covers_strip rects 260 263 30198 (by decide) (by decide)

private theorem strip144 : Covers rects 263 267 30198 :=
  covers_strip rects 263 267 30198 (by decide) (by decide)

private theorem strip145 : Covers rects 267 270 30198 :=
  covers_strip rects 267 270 30198 (by decide) (by decide)

private theorem strip146 : Covers rects 270 274 30198 :=
  covers_strip rects 270 274 30198 (by decide) (by decide)

private theorem strip147 : Covers rects 274 277 30198 :=
  covers_strip rects 274 277 30198 (by decide) (by decide)

private theorem strip148 : Covers rects 277 281 30198 :=
  covers_strip rects 277 281 30198 (by decide) (by decide)

private theorem strip149 : Covers rects 281 285 30198 :=
  covers_strip rects 281 285 30198 (by decide) (by decide)

private theorem strip150 : Covers rects 285 289 30198 :=
  covers_strip rects 285 289 30198 (by decide) (by decide)

private theorem strip151 : Covers rects 289 296 30198 :=
  covers_strip rects 289 296 30198 (by decide) (by decide)

private theorem strip152 : Covers rects 296 303 30198 :=
  covers_strip rects 296 303 30198 (by decide) (by decide)

private theorem strip153 : Covers rects 303 318 30198 :=
  covers_strip rects 303 318 30198 (by decide) (by decide)

private theorem strip154 : Covers rects 318 332 30198 :=
  covers_strip rects 318 332 30198 (by decide) (by decide)

private theorem strip155 : Covers rects 332 347 30198 :=
  covers_strip rects 332 347 30198 (by decide) (by decide)

private theorem strip156 : Covers rects 347 376 30198 :=
  covers_strip rects 347 376 30198 (by decide) (by decide)

private theorem strip157 : Covers rects 376 405 30198 :=
  covers_strip rects 376 405 30198 (by decide) (by decide)

private theorem strip158 : Covers rects 405 434 30198 :=
  covers_strip rects 405 434 30198 (by decide) (by decide)

private theorem strip159 : Covers rects 434 463 30198 :=
  covers_strip rects 434 463 30198 (by decide) (by decide)

private theorem strip160 : Covers rects 463 521 30198 :=
  covers_strip rects 463 521 30198 (by decide) (by decide)

private theorem strip161 : Covers rects 521 579 30198 :=
  covers_strip rects 521 579 30198 (by decide) (by decide)

private theorem strip162 : Covers rects 579 637 30198 :=
  covers_strip rects 579 637 30198 (by decide) (by decide)

private theorem strip163 : Covers rects 637 695 30198 :=
  covers_strip rects 637 695 30198 (by decide) (by decide)

private theorem strip164 : Covers rects 695 753 30198 :=
  covers_strip rects 695 753 30198 (by decide) (by decide)

private theorem strip165 : Covers rects 753 811 30198 :=
  covers_strip rects 753 811 30198 (by decide) (by decide)

private theorem strip166 : Covers rects 811 869 30198 :=
  covers_strip rects 811 869 30198 (by decide) (by decide)

private theorem strip167 : Covers rects 869 898 30198 :=
  covers_strip rects 869 898 30198 (by decide) (by decide)

private theorem strip168 : Covers rects 898 912 30198 :=
  covers_strip rects 898 912 30198 (by decide) (by decide)

private theorem strip169 : Covers rects 912 919 30198 :=
  covers_strip rects 912 919 30198 (by decide) (by decide)

private theorem strip170 : Covers rects 919 927 30198 :=
  covers_strip rects 919 927 30198 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 30198 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 (covers_join strip3 strip4))) (covers_join (covers_join strip5 strip6) (covers_join strip7 (covers_join strip8 strip9)))) (covers_join (covers_join (covers_join strip10 strip11) (covers_join strip12 (covers_join strip13 strip14))) (covers_join (covers_join strip15 (covers_join strip16 strip17)) (covers_join strip18 (covers_join strip19 strip20))))) (covers_join (covers_join (covers_join (covers_join strip21 strip22) (covers_join strip23 (covers_join strip24 strip25))) (covers_join (covers_join strip26 strip27) (covers_join strip28 (covers_join strip29 strip30)))) (covers_join (covers_join (covers_join strip31 strip32) (covers_join strip33 (covers_join strip34 strip35))) (covers_join (covers_join strip36 (covers_join strip37 strip38)) (covers_join strip39 (covers_join strip40 strip41)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip42 strip43) (covers_join strip44 (covers_join strip45 strip46))) (covers_join (covers_join strip47 strip48) (covers_join strip49 (covers_join strip50 strip51)))) (covers_join (covers_join (covers_join strip52 strip53) (covers_join strip54 (covers_join strip55 strip56))) (covers_join (covers_join strip57 (covers_join strip58 strip59)) (covers_join strip60 (covers_join strip61 strip62))))) (covers_join (covers_join (covers_join (covers_join strip63 strip64) (covers_join strip65 (covers_join strip66 strip67))) (covers_join (covers_join strip68 (covers_join strip69 strip70)) (covers_join strip71 (covers_join strip72 strip73)))) (covers_join (covers_join (covers_join strip74 strip75) (covers_join strip76 (covers_join strip77 strip78))) (covers_join (covers_join strip79 (covers_join strip80 strip81)) (covers_join strip82 (covers_join strip83 strip84))))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip85 strip86) (covers_join strip87 (covers_join strip88 strip89))) (covers_join (covers_join strip90 strip91) (covers_join strip92 (covers_join strip93 strip94)))) (covers_join (covers_join (covers_join strip95 strip96) (covers_join strip97 (covers_join strip98 strip99))) (covers_join (covers_join strip100 (covers_join strip101 strip102)) (covers_join strip103 (covers_join strip104 strip105))))) (covers_join (covers_join (covers_join (covers_join strip106 strip107) (covers_join strip108 (covers_join strip109 strip110))) (covers_join (covers_join strip111 (covers_join strip112 strip113)) (covers_join strip114 (covers_join strip115 strip116)))) (covers_join (covers_join (covers_join strip117 strip118) (covers_join strip119 (covers_join strip120 strip121))) (covers_join (covers_join strip122 (covers_join strip123 strip124)) (covers_join strip125 (covers_join strip126 strip127)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip128 strip129) (covers_join strip130 (covers_join strip131 strip132))) (covers_join (covers_join strip133 strip134) (covers_join strip135 (covers_join strip136 strip137)))) (covers_join (covers_join (covers_join strip138 strip139) (covers_join strip140 (covers_join strip141 strip142))) (covers_join (covers_join strip143 (covers_join strip144 strip145)) (covers_join strip146 (covers_join strip147 strip148))))) (covers_join (covers_join (covers_join (covers_join strip149 strip150) (covers_join strip151 (covers_join strip152 strip153))) (covers_join (covers_join strip154 (covers_join strip155 strip156)) (covers_join strip157 (covers_join strip158 strip159)))) (covers_join (covers_join (covers_join strip160 strip161) (covers_join strip162 (covers_join strip163 strip164))) (covers_join (covers_join strip165 (covers_join strip166 strip167)) (covers_join strip168 (covers_join strip169 strip170))))))))
end Landau.Archive0526.Slab9
