import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab11
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨274, 277, 0, 25080⟩,
  ⟨277, 281, 0, 25080⟩,
  ⟨281, 285, 0, 25080⟩,
  ⟨285, 289, 0, 25080⟩,
  ⟨289, 296, 0, 25080⟩,
  ⟨296, 303, 0, 25080⟩,
  ⟨303, 318, 0, 25080⟩,
  ⟨318, 332, 0, 25080⟩,
  ⟨332, 347, 0, 25080⟩,
  ⟨347, 376, 0, 25080⟩,
  ⟨376, 405, 0, 25080⟩,
  ⟨405, 434, 0, 25080⟩,
  ⟨434, 463, 0, 25080⟩,
  ⟨463, 521, 0, 25080⟩,
  ⟨521, 579, 0, 25080⟩,
  ⟨579, 637, 0, 25080⟩,
  ⟨637, 695, 0, 25080⟩,
  ⟨695, 753, 0, 25080⟩,
  ⟨753, 811, 0, 25080⟩,
  ⟨811, 869, 0, 25080⟩,
  ⟨869, 898, 0, 25080⟩,
  ⟨898, 912, 0, 25080⟩,
  ⟨912, 919, 0, 25080⟩,
  ⟨919, 927, 0, 25080⟩,
  ⟨123, 125, 0, 12540⟩,
  ⟨127, 129, 0, 12540⟩,
  ⟨130, 132, 0, 12540⟩,
  ⟨134, 136, 0, 12540⟩,
  ⟨138, 140, 0, 12540⟩,
  ⟨140, 144, 0, 12540⟩,
  ⟨144, 147, 0, 12540⟩,
  ⟨147, 151, 0, 12540⟩,
  ⟨151, 154, 0, 12540⟩,
  ⟨154, 158, 0, 12540⟩,
  ⟨158, 161, 0, 12540⟩,
  ⟨161, 165, 0, 12540⟩,
  ⟨165, 169, 0, 12540⟩,
  ⟨169, 173, 0, 12540⟩,
  ⟨173, 176, 0, 12540⟩,
  ⟨176, 180, 0, 12540⟩,
  ⟨180, 183, 0, 12540⟩,
  ⟨183, 187, 0, 12540⟩,
  ⟨187, 190, 0, 12540⟩,
  ⟨190, 194, 0, 12540⟩,
  ⟨194, 198, 0, 12540⟩,
  ⟨198, 202, 0, 12540⟩,
  ⟨202, 205, 0, 12540⟩,
  ⟨205, 209, 0, 12540⟩,
  ⟨209, 212, 0, 12540⟩,
  ⟨212, 216, 0, 12540⟩,
  ⟨216, 219, 0, 12540⟩,
  ⟨219, 223, 0, 12540⟩,
  ⟨223, 227, 0, 12540⟩,
  ⟨227, 231, 0, 12540⟩,
  ⟨231, 234, 0, 12540⟩,
  ⟨234, 238, 0, 12540⟩,
  ⟨238, 241, 0, 12540⟩,
  ⟨241, 245, 0, 12540⟩,
  ⟨245, 248, 0, 12540⟩,
  ⟨248, 252, 0, 12540⟩,
  ⟨252, 256, 0, 12540⟩,
  ⟨256, 260, 0, 12540⟩,
  ⟨260, 263, 0, 12540⟩,
  ⟨263, 267, 0, 12540⟩,
  ⟨267, 270, 0, 12540⟩,
  ⟨270, 274, 0, 12540⟩,
  ⟨71, 72, 0, 6270⟩,
  ⟨72, 74, 0, 6270⟩,
  ⟨74, 76, 0, 6270⟩,
  ⟨76, 78, 0, 6270⟩,
  ⟨78, 80, 0, 6270⟩,
  ⟨80, 82, 0, 6270⟩,
  ⟨82, 84, 0, 6270⟩,
  ⟨84, 86, 0, 6270⟩,
  ⟨86, 87, 0, 6270⟩,
  ⟨87, 89, 0, 6270⟩,
  ⟨89, 91, 0, 6270⟩,
  ⟨91, 93, 0, 6270⟩,
  ⟨93, 94, 0, 6270⟩,
  ⟨94, 96, 0, 6270⟩,
  ⟨96, 98, 0, 6270⟩,
  ⟨98, 100, 0, 6270⟩,
  ⟨100, 101, 0, 6270⟩,
  ⟨101, 103, 0, 6270⟩,
  ⟨103, 105, 0, 6270⟩,
  ⟨105, 107, 0, 6270⟩,
  ⟨107, 109, 0, 6270⟩,
  ⟨109, 111, 0, 6270⟩,
  ⟨111, 113, 0, 6270⟩,
  ⟨113, 115, 0, 6270⟩,
  ⟨115, 116, 0, 6270⟩,
  ⟨116, 118, 0, 6270⟩,
  ⟨118, 120, 0, 6270⟩,
  ⟨120, 122, 0, 6270⟩,
  ⟨122, 123, 0, 6270⟩,
  ⟨125, 127, 0, 6270⟩,
  ⟨129, 130, 0, 6270⟩,
  ⟨132, 134, 0, 6270⟩,
  ⟨136, 138, 0, 6270⟩,
  ⟨0, 3, 0, 3135⟩,
  ⟨3, 7, 0, 3135⟩,
  ⟨7, 10, 0, 3135⟩,
  ⟨10, 14, 0, 3135⟩,
  ⟨14, 17, 0, 3135⟩,
  ⟨17, 21, 0, 3135⟩,
  ⟨21, 24, 0, 3135⟩,
  ⟨24, 26, 0, 3135⟩,
  ⟨26, 28, 0, 3135⟩,
  ⟨28, 31, 0, 3135⟩,
  ⟨31, 33, 0, 3135⟩,
  ⟨33, 35, 0, 3135⟩,
  ⟨35, 38, 0, 3135⟩,
  ⟨38, 40, 0, 3135⟩,
  ⟨40, 42, 0, 3135⟩,
  ⟨42, 45, 0, 3135⟩,
  ⟨45, 47, 0, 3135⟩,
  ⟨47, 49, 0, 3135⟩,
  ⟨53, 55, 0, 3135⟩,
  ⟨55, 57, 0, 3135⟩,
  ⟨57, 60, 0, 3135⟩,
  ⟨60, 62, 0, 3135⟩,
  ⟨62, 64, 0, 3135⟩,
  ⟨64, 67, 0, 3135⟩,
  ⟨67, 71, 0, 3135⟩,
  ⟨49, 51, 0, 1567⟩,
  ⟨51, 53, 0, 1567⟩,
  ⟨49, 51, 1567, 3135⟩,
  ⟨51, 53, 1567, 3135⟩,
  ⟨0, 3, 3135, 6270⟩,
  ⟨3, 7, 3135, 6270⟩,
  ⟨7, 10, 3135, 6270⟩,
  ⟨10, 14, 3135, 6270⟩,
  ⟨14, 17, 3135, 6270⟩,
  ⟨17, 19, 3135, 6270⟩,
  ⟨19, 21, 3135, 6270⟩,
  ⟨21, 24, 3135, 6270⟩,
  ⟨24, 26, 3135, 6270⟩,
  ⟨26, 28, 3135, 6270⟩,
  ⟨28, 31, 3135, 6270⟩,
  ⟨31, 33, 3135, 6270⟩,
  ⟨33, 35, 3135, 6270⟩,
  ⟨35, 38, 3135, 6270⟩,
  ⟨38, 40, 3135, 6270⟩,
  ⟨40, 42, 3135, 6270⟩,
  ⟨42, 43, 3135, 6270⟩,
  ⟨53, 55, 3135, 6270⟩,
  ⟨55, 57, 3135, 6270⟩,
  ⟨57, 60, 3135, 6270⟩,
  ⟨60, 62, 3135, 6270⟩,
  ⟨62, 64, 3135, 6270⟩,
  ⟨64, 65, 3135, 6270⟩,
  ⟨65, 67, 3135, 6270⟩,
  ⟨67, 69, 3135, 6270⟩,
  ⟨69, 71, 3135, 6270⟩,
  ⟨43, 45, 3135, 4702⟩,
  ⟨45, 47, 3135, 4702⟩,
  ⟨47, 49, 3135, 4702⟩,
  ⟨49, 51, 3135, 4702⟩,
  ⟨51, 53, 3135, 4702⟩,
  ⟨43, 45, 4702, 6270⟩,
  ⟨45, 47, 4702, 6270⟩,
  ⟨47, 49, 4702, 6270⟩,
  ⟨49, 51, 4702, 6270⟩,
  ⟨51, 53, 4702, 6270⟩,
  ⟨71, 72, 6270, 12540⟩,
  ⟨72, 74, 6270, 12540⟩,
  ⟨74, 76, 6270, 12540⟩,
  ⟨76, 78, 6270, 12540⟩,
  ⟨78, 80, 6270, 12540⟩,
  ⟨80, 82, 6270, 12540⟩,
  ⟨82, 84, 6270, 12540⟩,
  ⟨84, 86, 6270, 12540⟩,
  ⟨86, 87, 6270, 12540⟩,
  ⟨87, 89, 6270, 12540⟩,
  ⟨89, 91, 6270, 12540⟩,
  ⟨91, 93, 6270, 12540⟩,
  ⟨93, 94, 6270, 12540⟩,
  ⟨94, 96, 6270, 12540⟩,
  ⟨96, 98, 6270, 12540⟩,
  ⟨98, 100, 6270, 12540⟩,
  ⟨100, 101, 6270, 12540⟩,
  ⟨101, 103, 6270, 12540⟩,
  ⟨103, 105, 6270, 12540⟩,
  ⟨105, 107, 6270, 12540⟩,
  ⟨107, 109, 6270, 12540⟩,
  ⟨109, 111, 6270, 12540⟩,
  ⟨111, 113, 6270, 12540⟩,
  ⟨113, 115, 6270, 12540⟩,
  ⟨115, 116, 6270, 12540⟩,
  ⟨116, 118, 6270, 12540⟩,
  ⟨118, 120, 6270, 12540⟩,
  ⟨120, 122, 6270, 12540⟩,
  ⟨122, 123, 6270, 12540⟩,
  ⟨125, 127, 6270, 12540⟩,
  ⟨129, 130, 6270, 12540⟩,
  ⟨132, 134, 6270, 12540⟩,
  ⟨136, 138, 6270, 12540⟩,
  ⟨0, 3, 6270, 9405⟩,
  ⟨3, 5, 6270, 9405⟩,
  ⟨5, 7, 6270, 9405⟩,
  ⟨7, 10, 6270, 9405⟩,
  ⟨10, 12, 6270, 9405⟩,
  ⟨12, 14, 6270, 9405⟩,
  ⟨14, 17, 6270, 9405⟩,
  ⟨17, 19, 6270, 9405⟩,
  ⟨19, 21, 6270, 9405⟩,
  ⟨21, 24, 6270, 9405⟩,
  ⟨24, 26, 6270, 9405⟩,
  ⟨26, 28, 6270, 9405⟩,
  ⟨28, 31, 6270, 9405⟩,
  ⟨31, 33, 6270, 9405⟩,
  ⟨33, 35, 6270, 9405⟩,
  ⟨35, 36, 6270, 9405⟩,
  ⟨42, 43, 6270, 9405⟩,
  ⟨36, 38, 6270, 7837⟩,
  ⟨38, 40, 6270, 7837⟩,
  ⟨40, 42, 6270, 7837⟩,
  ⟨43, 45, 6270, 7837⟩,
  ⟨45, 47, 6270, 7837⟩,
  ⟨47, 49, 6270, 7837⟩,
  ⟨49, 51, 6270, 7837⟩,
  ⟨51, 53, 6270, 7837⟩,
  ⟨53, 55, 6270, 7837⟩,
  ⟨55, 57, 6270, 7837⟩,
  ⟨57, 58, 6270, 7837⟩,
  ⟨58, 60, 6270, 7837⟩,
  ⟨60, 62, 6270, 7837⟩,
  ⟨62, 64, 6270, 7837⟩,
  ⟨64, 65, 6270, 7837⟩,
  ⟨65, 67, 6270, 7837⟩,
  ⟨67, 69, 6270, 7837⟩,
  ⟨69, 71, 6270, 7837⟩,
  ⟨36, 38, 7837, 9405⟩,
  ⟨38, 40, 7837, 9405⟩,
  ⟨40, 42, 7837, 9405⟩,
  ⟨43, 45, 7837, 9405⟩,
  ⟨45, 47, 7837, 9405⟩,
  ⟨47, 49, 7837, 9405⟩,
  ⟨49, 51, 7837, 9405⟩,
  ⟨51, 53, 7837, 9405⟩,
  ⟨53, 55, 7837, 9405⟩,
  ⟨55, 57, 7837, 9405⟩,
  ⟨57, 58, 7837, 9405⟩,
  ⟨58, 60, 7837, 9405⟩,
  ⟨60, 62, 7837, 9405⟩,
  ⟨62, 64, 7837, 9405⟩,
  ⟨64, 65, 7837, 9405⟩,
  ⟨65, 67, 7837, 9405⟩,
  ⟨67, 69, 7837, 9405⟩,
  ⟨69, 71, 7837, 9405⟩,
  ⟨0, 3, 9405, 12540⟩,
  ⟨3, 5, 9405, 12540⟩,
  ⟨5, 7, 9405, 12540⟩,
  ⟨7, 10, 9405, 12540⟩,
  ⟨10, 12, 9405, 12540⟩,
  ⟨12, 14, 9405, 12540⟩,
  ⟨14, 17, 9405, 12540⟩,
  ⟨17, 19, 9405, 12540⟩,
  ⟨19, 21, 9405, 12540⟩,
  ⟨21, 24, 9405, 12540⟩,
  ⟨24, 26, 9405, 12540⟩,
  ⟨26, 28, 9405, 12540⟩,
  ⟨28, 31, 9405, 12540⟩,
  ⟨31, 33, 9405, 12540⟩,
  ⟨33, 35, 9405, 12540⟩,
  ⟨35, 38, 9405, 12540⟩,
  ⟨38, 40, 9405, 12540⟩,
  ⟨40, 42, 9405, 12540⟩,
  ⟨42, 43, 9405, 12540⟩,
  ⟨43, 45, 9405, 12540⟩,
  ⟨45, 47, 9405, 12540⟩,
  ⟨64, 65, 9405, 12540⟩,
  ⟨47, 49, 9405, 10972⟩,
  ⟨49, 51, 9405, 10972⟩,
  ⟨51, 53, 9405, 10972⟩,
  ⟨53, 55, 9405, 10972⟩,
  ⟨55, 57, 9405, 10972⟩,
  ⟨57, 58, 9405, 10972⟩,
  ⟨58, 60, 9405, 10972⟩,
  ⟨60, 62, 9405, 10972⟩,
  ⟨62, 64, 9405, 10972⟩,
  ⟨65, 67, 9405, 10972⟩,
  ⟨67, 69, 9405, 10972⟩,
  ⟨69, 71, 9405, 10972⟩,
  ⟨47, 49, 10972, 12540⟩,
  ⟨49, 51, 10972, 12540⟩,
  ⟨51, 53, 10972, 12540⟩,
  ⟨53, 55, 10972, 12540⟩,
  ⟨55, 57, 10972, 12540⟩,
  ⟨57, 58, 10972, 12540⟩,
  ⟨58, 60, 10972, 12540⟩,
  ⟨60, 62, 10972, 12540⟩,
  ⟨62, 64, 10972, 12540⟩,
  ⟨65, 67, 10972, 12540⟩,
  ⟨67, 69, 10972, 12540⟩,
  ⟨69, 70, 10972, 12540⟩,
  ⟨70, 71, 10972, 12540⟩,
  ⟨98, 100, 12540, 25080⟩,
  ⟨103, 105, 12540, 25080⟩,
  ⟨105, 107, 12540, 25080⟩,
  ⟨107, 109, 12540, 25080⟩,
  ⟨109, 111, 12540, 25080⟩,
  ⟨111, 113, 12540, 25080⟩,
  ⟨113, 115, 12540, 25080⟩,
  ⟨115, 118, 12540, 25080⟩,
  ⟨118, 120, 12540, 25080⟩,
  ⟨120, 122, 12540, 25080⟩,
  ⟨122, 125, 12540, 25080⟩,
  ⟨125, 127, 12540, 25080⟩,
  ⟨127, 129, 12540, 25080⟩,
  ⟨129, 132, 12540, 25080⟩,
  ⟨132, 136, 12540, 25080⟩,
  ⟨136, 140, 12540, 25080⟩,
  ⟨140, 144, 12540, 25080⟩,
  ⟨144, 147, 12540, 25080⟩,
  ⟨147, 151, 12540, 25080⟩,
  ⟨151, 154, 12540, 25080⟩,
  ⟨154, 158, 12540, 25080⟩,
  ⟨158, 161, 12540, 25080⟩,
  ⟨161, 165, 12540, 25080⟩,
  ⟨165, 169, 12540, 25080⟩,
  ⟨169, 173, 12540, 25080⟩,
  ⟨173, 176, 12540, 25080⟩,
  ⟨176, 180, 12540, 25080⟩,
  ⟨180, 183, 12540, 25080⟩,
  ⟨183, 187, 12540, 25080⟩,
  ⟨187, 190, 12540, 25080⟩,
  ⟨190, 194, 12540, 25080⟩,
  ⟨194, 198, 12540, 25080⟩,
  ⟨198, 202, 12540, 25080⟩,
  ⟨202, 205, 12540, 25080⟩,
  ⟨205, 209, 12540, 25080⟩,
  ⟨209, 212, 12540, 25080⟩,
  ⟨212, 216, 12540, 25080⟩,
  ⟨216, 219, 12540, 25080⟩,
  ⟨219, 223, 12540, 25080⟩,
  ⟨223, 227, 12540, 25080⟩,
  ⟨227, 231, 12540, 25080⟩,
  ⟨231, 234, 12540, 25080⟩,
  ⟨234, 238, 12540, 25080⟩,
  ⟨238, 241, 12540, 25080⟩,
  ⟨241, 245, 12540, 25080⟩,
  ⟨245, 248, 12540, 25080⟩,
  ⟨248, 252, 12540, 25080⟩,
  ⟨252, 256, 12540, 25080⟩,
  ⟨256, 260, 12540, 25080⟩,
  ⟨260, 263, 12540, 25080⟩,
  ⟨263, 267, 12540, 25080⟩,
  ⟨267, 270, 12540, 25080⟩,
  ⟨270, 274, 12540, 25080⟩,
  ⟨71, 72, 12540, 18810⟩,
  ⟨72, 74, 12540, 18810⟩,
  ⟨74, 76, 12540, 18810⟩,
  ⟨76, 78, 12540, 18810⟩,
  ⟨78, 80, 12540, 18810⟩,
  ⟨80, 82, 12540, 18810⟩,
  ⟨82, 84, 12540, 18810⟩,
  ⟨84, 86, 12540, 18810⟩,
  ⟨86, 87, 12540, 18810⟩,
  ⟨87, 89, 12540, 18810⟩,
  ⟨89, 91, 12540, 18810⟩,
  ⟨91, 93, 12540, 18810⟩,
  ⟨93, 94, 12540, 18810⟩,
  ⟨94, 96, 12540, 18810⟩,
  ⟨96, 98, 12540, 18810⟩,
  ⟨100, 101, 12540, 18810⟩,
  ⟨101, 103, 12540, 18810⟩,
  ⟨0, 3, 12540, 15675⟩,
  ⟨3, 5, 12540, 15675⟩,
  ⟨5, 7, 12540, 15675⟩,
  ⟨7, 10, 12540, 15675⟩,
  ⟨10, 14, 12540, 15675⟩,
  ⟨14, 17, 12540, 15675⟩,
  ⟨17, 19, 12540, 15675⟩,
  ⟨19, 21, 12540, 15675⟩,
  ⟨21, 24, 12540, 15675⟩,
  ⟨24, 26, 12540, 15675⟩,
  ⟨26, 28, 12540, 15675⟩,
  ⟨28, 31, 12540, 15675⟩,
  ⟨31, 33, 12540, 15675⟩,
  ⟨33, 35, 12540, 15675⟩,
  ⟨35, 38, 12540, 15675⟩,
  ⟨38, 40, 12540, 15675⟩,
  ⟨40, 42, 12540, 15675⟩,
  ⟨42, 43, 12540, 15675⟩,
  ⟨43, 45, 12540, 15675⟩,
  ⟨45, 47, 12540, 15675⟩,
  ⟨47, 49, 12540, 15675⟩,
  ⟨49, 51, 12540, 15675⟩,
  ⟨57, 58, 12540, 15675⟩,
  ⟨69, 71, 12540, 15675⟩,
  ⟨51, 53, 12540, 14107⟩,
  ⟨53, 55, 12540, 14107⟩,
  ⟨55, 57, 12540, 14107⟩,
  ⟨58, 60, 12540, 14107⟩,
  ⟨60, 62, 12540, 14107⟩,
  ⟨62, 64, 12540, 14107⟩,
  ⟨64, 65, 12540, 14107⟩,
  ⟨65, 66, 12540, 14107⟩,
  ⟨66, 67, 12540, 14107⟩,
  ⟨67, 68, 12540, 14107⟩,
  ⟨68, 69, 12540, 14107⟩,
  ⟨51, 53, 14107, 15675⟩,
  ⟨53, 55, 14107, 15675⟩,
  ⟨55, 57, 14107, 15675⟩,
  ⟨58, 59, 14107, 15675⟩,
  ⟨59, 60, 14107, 15675⟩,
  ⟨60, 61, 14107, 15675⟩,
  ⟨61, 62, 14107, 15675⟩,
  ⟨62, 63, 14107, 15675⟩,
  ⟨63, 64, 14107, 15675⟩,
  ⟨64, 65, 14107, 15675⟩,
  ⟨68, 69, 14107, 15675⟩,
  ⟨65, 66, 14107, 14891⟩,
  ⟨66, 67, 14107, 14891⟩,
  ⟨67, 68, 14107, 14891⟩,
  ⟨65, 66, 14891, 15675⟩,
  ⟨66, 67, 14891, 15675⟩,
  ⟨67, 68, 14891, 15675⟩,
  ⟨0, 3, 15675, 18810⟩,
  ⟨3, 5, 15675, 18810⟩,
  ⟨5, 7, 15675, 18810⟩,
  ⟨7, 10, 15675, 18810⟩,
  ⟨10, 12, 15675, 18810⟩,
  ⟨12, 14, 15675, 18810⟩,
  ⟨14, 17, 15675, 18810⟩,
  ⟨17, 19, 15675, 18810⟩,
  ⟨19, 21, 15675, 18810⟩,
  ⟨21, 22, 15675, 18810⟩,
  ⟨22, 24, 15675, 18810⟩,
  ⟨24, 26, 15675, 18810⟩,
  ⟨26, 28, 15675, 18810⟩,
  ⟨28, 31, 15675, 18810⟩,
  ⟨31, 33, 15675, 18810⟩,
  ⟨33, 35, 15675, 18810⟩,
  ⟨35, 38, 15675, 18810⟩,
  ⟨38, 40, 15675, 18810⟩,
  ⟨40, 42, 15675, 18810⟩,
  ⟨42, 43, 15675, 18810⟩,
  ⟨67, 69, 15675, 18810⟩,
  ⟨69, 71, 15675, 18810⟩,
  ⟨43, 45, 15675, 17242⟩,
  ⟨45, 47, 15675, 17242⟩,
  ⟨47, 49, 15675, 17242⟩,
  ⟨49, 51, 15675, 17242⟩,
  ⟨51, 53, 15675, 17242⟩,
  ⟨53, 55, 15675, 17242⟩,
  ⟨55, 57, 15675, 17242⟩,
  ⟨57, 58, 15675, 17242⟩,
  ⟨58, 60, 15675, 17242⟩,
  ⟨60, 62, 15675, 17242⟩,
  ⟨62, 64, 15675, 17242⟩,
  ⟨64, 65, 15675, 17242⟩,
  ⟨65, 66, 15675, 17242⟩,
  ⟨66, 67, 15675, 17242⟩,
  ⟨43, 45, 17242, 18810⟩,
  ⟨45, 47, 17242, 18810⟩,
  ⟨47, 49, 17242, 18810⟩,
  ⟨49, 51, 17242, 18810⟩,
  ⟨51, 53, 17242, 18810⟩,
  ⟨53, 55, 17242, 18810⟩,
  ⟨55, 57, 17242, 18810⟩,
  ⟨57, 58, 17242, 18810⟩,
  ⟨58, 60, 17242, 18810⟩,
  ⟨60, 62, 17242, 18810⟩,
  ⟨62, 64, 17242, 18810⟩,
  ⟨64, 65, 17242, 18810⟩,
  ⟨65, 67, 17242, 18810⟩,
  ⟨65, 67, 18810, 25080⟩,
  ⟨67, 69, 18810, 25080⟩,
  ⟨69, 71, 18810, 25080⟩,
  ⟨73, 74, 18810, 25080⟩,
  ⟨75, 76, 18810, 25080⟩,
  ⟨77, 78, 18810, 25080⟩,
  ⟨79, 80, 18810, 25080⟩,
  ⟨81, 82, 18810, 25080⟩,
  ⟨82, 83, 18810, 25080⟩,
  ⟨83, 84, 18810, 25080⟩,
  ⟨84, 85, 18810, 25080⟩,
  ⟨85, 86, 18810, 25080⟩,
  ⟨86, 87, 18810, 25080⟩,
  ⟨87, 89, 18810, 25080⟩,
  ⟨89, 91, 18810, 25080⟩,
  ⟨91, 93, 18810, 25080⟩,
  ⟨93, 94, 18810, 25080⟩,
  ⟨94, 96, 18810, 25080⟩,
  ⟨96, 98, 18810, 25080⟩,
  ⟨100, 101, 18810, 25080⟩,
  ⟨101, 103, 18810, 25080⟩,
  ⟨0, 3, 18810, 21945⟩,
  ⟨3, 5, 18810, 21945⟩,
  ⟨5, 7, 18810, 21945⟩,
  ⟨7, 10, 18810, 21945⟩,
  ⟨10, 12, 18810, 21945⟩,
  ⟨12, 14, 18810, 21945⟩,
  ⟨14, 17, 18810, 21945⟩,
  ⟨17, 19, 18810, 21945⟩,
  ⟨19, 21, 18810, 21945⟩,
  ⟨21, 24, 18810, 21945⟩,
  ⟨24, 26, 18810, 21945⟩,
  ⟨26, 28, 18810, 21945⟩,
  ⟨28, 31, 18810, 21945⟩,
  ⟨31, 33, 18810, 21945⟩,
  ⟨33, 35, 18810, 21945⟩,
  ⟨35, 38, 18810, 21945⟩,
  ⟨38, 40, 18810, 21945⟩,
  ⟨40, 42, 18810, 21945⟩,
  ⟨42, 43, 18810, 21945⟩,
  ⟨64, 65, 18810, 21945⟩,
  ⟨71, 72, 18810, 21945⟩,
  ⟨72, 73, 18810, 21945⟩,
  ⟨74, 75, 18810, 21945⟩,
  ⟨76, 77, 18810, 21945⟩,
  ⟨78, 79, 18810, 21945⟩,
  ⟨80, 81, 18810, 21945⟩,
  ⟨43, 45, 18810, 20377⟩,
  ⟨45, 47, 18810, 20377⟩,
  ⟨47, 49, 18810, 20377⟩,
  ⟨49, 51, 18810, 20377⟩,
  ⟨51, 53, 18810, 20377⟩,
  ⟨53, 55, 18810, 20377⟩,
  ⟨55, 57, 18810, 20377⟩,
  ⟨57, 58, 18810, 20377⟩,
  ⟨58, 60, 18810, 20377⟩,
  ⟨60, 61, 18810, 20377⟩,
  ⟨61, 62, 18810, 20377⟩,
  ⟨62, 63, 18810, 20377⟩,
  ⟨63, 64, 18810, 20377⟩,
  ⟨43, 45, 20377, 21945⟩,
  ⟨45, 47, 20377, 21945⟩,
  ⟨47, 49, 20377, 21945⟩,
  ⟨49, 51, 20377, 21945⟩,
  ⟨51, 53, 20377, 21945⟩,
  ⟨53, 55, 20377, 21945⟩,
  ⟨55, 57, 20377, 21945⟩,
  ⟨57, 58, 20377, 21945⟩,
  ⟨58, 60, 20377, 21945⟩,
  ⟨60, 62, 20377, 21945⟩,
  ⟨62, 64, 20377, 21945⟩,
  ⟨0, 3, 21945, 25080⟩,
  ⟨3, 5, 21945, 25080⟩,
  ⟨5, 7, 21945, 25080⟩,
  ⟨7, 10, 21945, 25080⟩,
  ⟨10, 14, 21945, 25080⟩,
  ⟨14, 17, 21945, 25080⟩,
  ⟨17, 21, 21945, 25080⟩,
  ⟨21, 24, 21945, 25080⟩,
  ⟨24, 26, 21945, 25080⟩,
  ⟨26, 28, 21945, 25080⟩,
  ⟨28, 31, 21945, 25080⟩,
  ⟨31, 33, 21945, 25080⟩,
  ⟨33, 35, 21945, 25080⟩,
  ⟨35, 38, 21945, 25080⟩,
  ⟨38, 40, 21945, 25080⟩,
  ⟨40, 42, 21945, 25080⟩,
  ⟨42, 43, 21945, 25080⟩,
  ⟨43, 45, 21945, 25080⟩,
  ⟨45, 47, 21945, 25080⟩,
  ⟨47, 49, 21945, 25080⟩,
  ⟨64, 65, 21945, 25080⟩,
  ⟨71, 72, 21945, 25080⟩,
  ⟨72, 73, 21945, 25080⟩,
  ⟨74, 75, 21945, 25080⟩,
  ⟨76, 77, 21945, 25080⟩,
  ⟨78, 79, 21945, 25080⟩,
  ⟨80, 81, 21945, 25080⟩,
  ⟨49, 51, 21945, 23512⟩,
  ⟨51, 53, 21945, 23512⟩,
  ⟨53, 55, 21945, 23512⟩,
  ⟨55, 57, 21945, 23512⟩,
  ⟨57, 58, 21945, 23512⟩,
  ⟨58, 59, 21945, 23512⟩,
  ⟨59, 60, 21945, 23512⟩,
  ⟨60, 61, 21945, 23512⟩,
  ⟨61, 62, 21945, 23512⟩,
  ⟨62, 63, 21945, 23512⟩,
  ⟨63, 64, 21945, 23512⟩,
  ⟨49, 51, 23512, 25080⟩,
  ⟨51, 53, 23512, 25080⟩,
  ⟨53, 55, 23512, 25080⟩,
  ⟨55, 57, 23512, 25080⟩,
  ⟨57, 58, 23512, 25080⟩,
  ⟨58, 60, 23512, 25080⟩,
  ⟨60, 62, 23512, 25080⟩,
  ⟨62, 64, 23512, 25080⟩
]

private theorem strip0 : Covers rects 0 3 25080 :=
  covers_strip rects 0 3 25080 (by decide) (by decide)

private theorem strip1 : Covers rects 3 5 25080 :=
  covers_strip rects 3 5 25080 (by decide) (by decide)

private theorem strip2 : Covers rects 5 7 25080 :=
  covers_strip rects 5 7 25080 (by decide) (by decide)

private theorem strip3 : Covers rects 7 10 25080 :=
  covers_strip rects 7 10 25080 (by decide) (by decide)

private theorem strip4 : Covers rects 10 12 25080 :=
  covers_strip rects 10 12 25080 (by decide) (by decide)

private theorem strip5 : Covers rects 12 14 25080 :=
  covers_strip rects 12 14 25080 (by decide) (by decide)

private theorem strip6 : Covers rects 14 17 25080 :=
  covers_strip rects 14 17 25080 (by decide) (by decide)

private theorem strip7 : Covers rects 17 19 25080 :=
  covers_strip rects 17 19 25080 (by decide) (by decide)

private theorem strip8 : Covers rects 19 21 25080 :=
  covers_strip rects 19 21 25080 (by decide) (by decide)

private theorem strip9 : Covers rects 21 22 25080 :=
  covers_strip rects 21 22 25080 (by decide) (by decide)

private theorem strip10 : Covers rects 22 24 25080 :=
  covers_strip rects 22 24 25080 (by decide) (by decide)

private theorem strip11 : Covers rects 24 26 25080 :=
  covers_strip rects 24 26 25080 (by decide) (by decide)

private theorem strip12 : Covers rects 26 28 25080 :=
  covers_strip rects 26 28 25080 (by decide) (by decide)

private theorem strip13 : Covers rects 28 31 25080 :=
  covers_strip rects 28 31 25080 (by decide) (by decide)

private theorem strip14 : Covers rects 31 33 25080 :=
  covers_strip rects 31 33 25080 (by decide) (by decide)

private theorem strip15 : Covers rects 33 35 25080 :=
  covers_strip rects 33 35 25080 (by decide) (by decide)

private theorem strip16 : Covers rects 35 36 25080 :=
  covers_strip rects 35 36 25080 (by decide) (by decide)

private theorem strip17 : Covers rects 36 38 25080 :=
  covers_strip rects 36 38 25080 (by decide) (by decide)

private theorem strip18 : Covers rects 38 40 25080 :=
  covers_strip rects 38 40 25080 (by decide) (by decide)

private theorem strip19 : Covers rects 40 42 25080 :=
  covers_strip rects 40 42 25080 (by decide) (by decide)

private theorem strip20 : Covers rects 42 43 25080 :=
  covers_strip rects 42 43 25080 (by decide) (by decide)

private theorem strip21 : Covers rects 43 45 25080 :=
  covers_strip rects 43 45 25080 (by decide) (by decide)

private theorem strip22 : Covers rects 45 47 25080 :=
  covers_strip rects 45 47 25080 (by decide) (by decide)

private theorem strip23 : Covers rects 47 49 25080 :=
  covers_strip rects 47 49 25080 (by decide) (by decide)

private theorem strip24 : Covers rects 49 51 25080 :=
  covers_strip rects 49 51 25080 (by decide) (by decide)

private theorem strip25 : Covers rects 51 53 25080 :=
  covers_strip rects 51 53 25080 (by decide) (by decide)

private theorem strip26 : Covers rects 53 55 25080 :=
  covers_strip rects 53 55 25080 (by decide) (by decide)

private theorem strip27 : Covers rects 55 57 25080 :=
  covers_strip rects 55 57 25080 (by decide) (by decide)

private theorem strip28 : Covers rects 57 58 25080 :=
  covers_strip rects 57 58 25080 (by decide) (by decide)

private theorem strip29 : Covers rects 58 59 25080 :=
  covers_strip rects 58 59 25080 (by decide) (by decide)

private theorem strip30 : Covers rects 59 60 25080 :=
  covers_strip rects 59 60 25080 (by decide) (by decide)

private theorem strip31 : Covers rects 60 61 25080 :=
  covers_strip rects 60 61 25080 (by decide) (by decide)

private theorem strip32 : Covers rects 61 62 25080 :=
  covers_strip rects 61 62 25080 (by decide) (by decide)

private theorem strip33 : Covers rects 62 63 25080 :=
  covers_strip rects 62 63 25080 (by decide) (by decide)

private theorem strip34 : Covers rects 63 64 25080 :=
  covers_strip rects 63 64 25080 (by decide) (by decide)

private theorem strip35 : Covers rects 64 65 25080 :=
  covers_strip rects 64 65 25080 (by decide) (by decide)

private theorem strip36 : Covers rects 65 66 25080 :=
  covers_strip rects 65 66 25080 (by decide) (by decide)

private theorem strip37 : Covers rects 66 67 25080 :=
  covers_strip rects 66 67 25080 (by decide) (by decide)

private theorem strip38 : Covers rects 67 68 25080 :=
  covers_strip rects 67 68 25080 (by decide) (by decide)

private theorem strip39 : Covers rects 68 69 25080 :=
  covers_strip rects 68 69 25080 (by decide) (by decide)

private theorem strip40 : Covers rects 69 70 25080 :=
  covers_strip rects 69 70 25080 (by decide) (by decide)

private theorem strip41 : Covers rects 70 71 25080 :=
  covers_strip rects 70 71 25080 (by decide) (by decide)

private theorem strip42 : Covers rects 71 72 25080 :=
  covers_strip rects 71 72 25080 (by decide) (by decide)

private theorem strip43 : Covers rects 72 73 25080 :=
  covers_strip rects 72 73 25080 (by decide) (by decide)

private theorem strip44 : Covers rects 73 74 25080 :=
  covers_strip rects 73 74 25080 (by decide) (by decide)

private theorem strip45 : Covers rects 74 75 25080 :=
  covers_strip rects 74 75 25080 (by decide) (by decide)

private theorem strip46 : Covers rects 75 76 25080 :=
  covers_strip rects 75 76 25080 (by decide) (by decide)

private theorem strip47 : Covers rects 76 77 25080 :=
  covers_strip rects 76 77 25080 (by decide) (by decide)

private theorem strip48 : Covers rects 77 78 25080 :=
  covers_strip rects 77 78 25080 (by decide) (by decide)

private theorem strip49 : Covers rects 78 79 25080 :=
  covers_strip rects 78 79 25080 (by decide) (by decide)

private theorem strip50 : Covers rects 79 80 25080 :=
  covers_strip rects 79 80 25080 (by decide) (by decide)

private theorem strip51 : Covers rects 80 81 25080 :=
  covers_strip rects 80 81 25080 (by decide) (by decide)

private theorem strip52 : Covers rects 81 82 25080 :=
  covers_strip rects 81 82 25080 (by decide) (by decide)

private theorem strip53 : Covers rects 82 83 25080 :=
  covers_strip rects 82 83 25080 (by decide) (by decide)

private theorem strip54 : Covers rects 83 84 25080 :=
  covers_strip rects 83 84 25080 (by decide) (by decide)

private theorem strip55 : Covers rects 84 85 25080 :=
  covers_strip rects 84 85 25080 (by decide) (by decide)

private theorem strip56 : Covers rects 85 86 25080 :=
  covers_strip rects 85 86 25080 (by decide) (by decide)

private theorem strip57 : Covers rects 86 87 25080 :=
  covers_strip rects 86 87 25080 (by decide) (by decide)

private theorem strip58 : Covers rects 87 89 25080 :=
  covers_strip rects 87 89 25080 (by decide) (by decide)

private theorem strip59 : Covers rects 89 91 25080 :=
  covers_strip rects 89 91 25080 (by decide) (by decide)

private theorem strip60 : Covers rects 91 93 25080 :=
  covers_strip rects 91 93 25080 (by decide) (by decide)

private theorem strip61 : Covers rects 93 94 25080 :=
  covers_strip rects 93 94 25080 (by decide) (by decide)

private theorem strip62 : Covers rects 94 96 25080 :=
  covers_strip rects 94 96 25080 (by decide) (by decide)

private theorem strip63 : Covers rects 96 98 25080 :=
  covers_strip rects 96 98 25080 (by decide) (by decide)

private theorem strip64 : Covers rects 98 100 25080 :=
  covers_strip rects 98 100 25080 (by decide) (by decide)

private theorem strip65 : Covers rects 100 101 25080 :=
  covers_strip rects 100 101 25080 (by decide) (by decide)

private theorem strip66 : Covers rects 101 103 25080 :=
  covers_strip rects 101 103 25080 (by decide) (by decide)

private theorem strip67 : Covers rects 103 105 25080 :=
  covers_strip rects 103 105 25080 (by decide) (by decide)

private theorem strip68 : Covers rects 105 107 25080 :=
  covers_strip rects 105 107 25080 (by decide) (by decide)

private theorem strip69 : Covers rects 107 109 25080 :=
  covers_strip rects 107 109 25080 (by decide) (by decide)

private theorem strip70 : Covers rects 109 111 25080 :=
  covers_strip rects 109 111 25080 (by decide) (by decide)

private theorem strip71 : Covers rects 111 113 25080 :=
  covers_strip rects 111 113 25080 (by decide) (by decide)

private theorem strip72 : Covers rects 113 115 25080 :=
  covers_strip rects 113 115 25080 (by decide) (by decide)

private theorem strip73 : Covers rects 115 116 25080 :=
  covers_strip rects 115 116 25080 (by decide) (by decide)

private theorem strip74 : Covers rects 116 118 25080 :=
  covers_strip rects 116 118 25080 (by decide) (by decide)

private theorem strip75 : Covers rects 118 120 25080 :=
  covers_strip rects 118 120 25080 (by decide) (by decide)

private theorem strip76 : Covers rects 120 122 25080 :=
  covers_strip rects 120 122 25080 (by decide) (by decide)

private theorem strip77 : Covers rects 122 123 25080 :=
  covers_strip rects 122 123 25080 (by decide) (by decide)

private theorem strip78 : Covers rects 123 125 25080 :=
  covers_strip rects 123 125 25080 (by decide) (by decide)

private theorem strip79 : Covers rects 125 127 25080 :=
  covers_strip rects 125 127 25080 (by decide) (by decide)

private theorem strip80 : Covers rects 127 129 25080 :=
  covers_strip rects 127 129 25080 (by decide) (by decide)

private theorem strip81 : Covers rects 129 130 25080 :=
  covers_strip rects 129 130 25080 (by decide) (by decide)

private theorem strip82 : Covers rects 130 132 25080 :=
  covers_strip rects 130 132 25080 (by decide) (by decide)

private theorem strip83 : Covers rects 132 134 25080 :=
  covers_strip rects 132 134 25080 (by decide) (by decide)

private theorem strip84 : Covers rects 134 136 25080 :=
  covers_strip rects 134 136 25080 (by decide) (by decide)

private theorem strip85 : Covers rects 136 138 25080 :=
  covers_strip rects 136 138 25080 (by decide) (by decide)

private theorem strip86 : Covers rects 138 140 25080 :=
  covers_strip rects 138 140 25080 (by decide) (by decide)

private theorem strip87 : Covers rects 140 144 25080 :=
  covers_strip rects 140 144 25080 (by decide) (by decide)

private theorem strip88 : Covers rects 144 147 25080 :=
  covers_strip rects 144 147 25080 (by decide) (by decide)

private theorem strip89 : Covers rects 147 151 25080 :=
  covers_strip rects 147 151 25080 (by decide) (by decide)

private theorem strip90 : Covers rects 151 154 25080 :=
  covers_strip rects 151 154 25080 (by decide) (by decide)

private theorem strip91 : Covers rects 154 158 25080 :=
  covers_strip rects 154 158 25080 (by decide) (by decide)

private theorem strip92 : Covers rects 158 161 25080 :=
  covers_strip rects 158 161 25080 (by decide) (by decide)

private theorem strip93 : Covers rects 161 165 25080 :=
  covers_strip rects 161 165 25080 (by decide) (by decide)

private theorem strip94 : Covers rects 165 169 25080 :=
  covers_strip rects 165 169 25080 (by decide) (by decide)

private theorem strip95 : Covers rects 169 173 25080 :=
  covers_strip rects 169 173 25080 (by decide) (by decide)

private theorem strip96 : Covers rects 173 176 25080 :=
  covers_strip rects 173 176 25080 (by decide) (by decide)

private theorem strip97 : Covers rects 176 180 25080 :=
  covers_strip rects 176 180 25080 (by decide) (by decide)

private theorem strip98 : Covers rects 180 183 25080 :=
  covers_strip rects 180 183 25080 (by decide) (by decide)

private theorem strip99 : Covers rects 183 187 25080 :=
  covers_strip rects 183 187 25080 (by decide) (by decide)

private theorem strip100 : Covers rects 187 190 25080 :=
  covers_strip rects 187 190 25080 (by decide) (by decide)

private theorem strip101 : Covers rects 190 194 25080 :=
  covers_strip rects 190 194 25080 (by decide) (by decide)

private theorem strip102 : Covers rects 194 198 25080 :=
  covers_strip rects 194 198 25080 (by decide) (by decide)

private theorem strip103 : Covers rects 198 202 25080 :=
  covers_strip rects 198 202 25080 (by decide) (by decide)

private theorem strip104 : Covers rects 202 205 25080 :=
  covers_strip rects 202 205 25080 (by decide) (by decide)

private theorem strip105 : Covers rects 205 209 25080 :=
  covers_strip rects 205 209 25080 (by decide) (by decide)

private theorem strip106 : Covers rects 209 212 25080 :=
  covers_strip rects 209 212 25080 (by decide) (by decide)

private theorem strip107 : Covers rects 212 216 25080 :=
  covers_strip rects 212 216 25080 (by decide) (by decide)

private theorem strip108 : Covers rects 216 219 25080 :=
  covers_strip rects 216 219 25080 (by decide) (by decide)

private theorem strip109 : Covers rects 219 223 25080 :=
  covers_strip rects 219 223 25080 (by decide) (by decide)

private theorem strip110 : Covers rects 223 227 25080 :=
  covers_strip rects 223 227 25080 (by decide) (by decide)

private theorem strip111 : Covers rects 227 231 25080 :=
  covers_strip rects 227 231 25080 (by decide) (by decide)

private theorem strip112 : Covers rects 231 234 25080 :=
  covers_strip rects 231 234 25080 (by decide) (by decide)

private theorem strip113 : Covers rects 234 238 25080 :=
  covers_strip rects 234 238 25080 (by decide) (by decide)

private theorem strip114 : Covers rects 238 241 25080 :=
  covers_strip rects 238 241 25080 (by decide) (by decide)

private theorem strip115 : Covers rects 241 245 25080 :=
  covers_strip rects 241 245 25080 (by decide) (by decide)

private theorem strip116 : Covers rects 245 248 25080 :=
  covers_strip rects 245 248 25080 (by decide) (by decide)

private theorem strip117 : Covers rects 248 252 25080 :=
  covers_strip rects 248 252 25080 (by decide) (by decide)

private theorem strip118 : Covers rects 252 256 25080 :=
  covers_strip rects 252 256 25080 (by decide) (by decide)

private theorem strip119 : Covers rects 256 260 25080 :=
  covers_strip rects 256 260 25080 (by decide) (by decide)

private theorem strip120 : Covers rects 260 263 25080 :=
  covers_strip rects 260 263 25080 (by decide) (by decide)

private theorem strip121 : Covers rects 263 267 25080 :=
  covers_strip rects 263 267 25080 (by decide) (by decide)

private theorem strip122 : Covers rects 267 270 25080 :=
  covers_strip rects 267 270 25080 (by decide) (by decide)

private theorem strip123 : Covers rects 270 274 25080 :=
  covers_strip rects 270 274 25080 (by decide) (by decide)

private theorem strip124 : Covers rects 274 277 25080 :=
  covers_strip rects 274 277 25080 (by decide) (by decide)

private theorem strip125 : Covers rects 277 281 25080 :=
  covers_strip rects 277 281 25080 (by decide) (by decide)

private theorem strip126 : Covers rects 281 285 25080 :=
  covers_strip rects 281 285 25080 (by decide) (by decide)

private theorem strip127 : Covers rects 285 289 25080 :=
  covers_strip rects 285 289 25080 (by decide) (by decide)

private theorem strip128 : Covers rects 289 296 25080 :=
  covers_strip rects 289 296 25080 (by decide) (by decide)

private theorem strip129 : Covers rects 296 303 25080 :=
  covers_strip rects 296 303 25080 (by decide) (by decide)

private theorem strip130 : Covers rects 303 318 25080 :=
  covers_strip rects 303 318 25080 (by decide) (by decide)

private theorem strip131 : Covers rects 318 332 25080 :=
  covers_strip rects 318 332 25080 (by decide) (by decide)

private theorem strip132 : Covers rects 332 347 25080 :=
  covers_strip rects 332 347 25080 (by decide) (by decide)

private theorem strip133 : Covers rects 347 376 25080 :=
  covers_strip rects 347 376 25080 (by decide) (by decide)

private theorem strip134 : Covers rects 376 405 25080 :=
  covers_strip rects 376 405 25080 (by decide) (by decide)

private theorem strip135 : Covers rects 405 434 25080 :=
  covers_strip rects 405 434 25080 (by decide) (by decide)

private theorem strip136 : Covers rects 434 463 25080 :=
  covers_strip rects 434 463 25080 (by decide) (by decide)

private theorem strip137 : Covers rects 463 521 25080 :=
  covers_strip rects 463 521 25080 (by decide) (by decide)

private theorem strip138 : Covers rects 521 579 25080 :=
  covers_strip rects 521 579 25080 (by decide) (by decide)

private theorem strip139 : Covers rects 579 637 25080 :=
  covers_strip rects 579 637 25080 (by decide) (by decide)

private theorem strip140 : Covers rects 637 695 25080 :=
  covers_strip rects 637 695 25080 (by decide) (by decide)

private theorem strip141 : Covers rects 695 753 25080 :=
  covers_strip rects 695 753 25080 (by decide) (by decide)

private theorem strip142 : Covers rects 753 811 25080 :=
  covers_strip rects 753 811 25080 (by decide) (by decide)

private theorem strip143 : Covers rects 811 869 25080 :=
  covers_strip rects 811 869 25080 (by decide) (by decide)

private theorem strip144 : Covers rects 869 898 25080 :=
  covers_strip rects 869 898 25080 (by decide) (by decide)

private theorem strip145 : Covers rects 898 912 25080 :=
  covers_strip rects 898 912 25080 (by decide) (by decide)

private theorem strip146 : Covers rects 912 919 25080 :=
  covers_strip rects 912 919 25080 (by decide) (by decide)

private theorem strip147 : Covers rects 919 927 25080 :=
  covers_strip rects 919 927 25080 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 25080 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 strip3)) (covers_join (covers_join strip4 strip5) (covers_join strip6 (covers_join strip7 strip8)))) (covers_join (covers_join (covers_join strip9 strip10) (covers_join strip11 strip12)) (covers_join (covers_join strip13 strip14) (covers_join strip15 (covers_join strip16 strip17))))) (covers_join (covers_join (covers_join (covers_join strip18 strip19) (covers_join strip20 strip21)) (covers_join (covers_join strip22 strip23) (covers_join strip24 (covers_join strip25 strip26)))) (covers_join (covers_join (covers_join strip27 strip28) (covers_join strip29 (covers_join strip30 strip31))) (covers_join (covers_join strip32 strip33) (covers_join strip34 (covers_join strip35 strip36)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip37 strip38) (covers_join strip39 strip40)) (covers_join (covers_join strip41 strip42) (covers_join strip43 (covers_join strip44 strip45)))) (covers_join (covers_join (covers_join strip46 strip47) (covers_join strip48 strip49)) (covers_join (covers_join strip50 strip51) (covers_join strip52 (covers_join strip53 strip54))))) (covers_join (covers_join (covers_join (covers_join strip55 strip56) (covers_join strip57 strip58)) (covers_join (covers_join strip59 strip60) (covers_join strip61 (covers_join strip62 strip63)))) (covers_join (covers_join (covers_join strip64 strip65) (covers_join strip66 (covers_join strip67 strip68))) (covers_join (covers_join strip69 strip70) (covers_join strip71 (covers_join strip72 strip73))))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip74 strip75) (covers_join strip76 strip77)) (covers_join (covers_join strip78 strip79) (covers_join strip80 (covers_join strip81 strip82)))) (covers_join (covers_join (covers_join strip83 strip84) (covers_join strip85 strip86)) (covers_join (covers_join strip87 strip88) (covers_join strip89 (covers_join strip90 strip91))))) (covers_join (covers_join (covers_join (covers_join strip92 strip93) (covers_join strip94 strip95)) (covers_join (covers_join strip96 strip97) (covers_join strip98 (covers_join strip99 strip100)))) (covers_join (covers_join (covers_join strip101 strip102) (covers_join strip103 (covers_join strip104 strip105))) (covers_join (covers_join strip106 strip107) (covers_join strip108 (covers_join strip109 strip110)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip111 strip112) (covers_join strip113 strip114)) (covers_join (covers_join strip115 strip116) (covers_join strip117 (covers_join strip118 strip119)))) (covers_join (covers_join (covers_join strip120 strip121) (covers_join strip122 strip123)) (covers_join (covers_join strip124 strip125) (covers_join strip126 (covers_join strip127 strip128))))) (covers_join (covers_join (covers_join (covers_join strip129 strip130) (covers_join strip131 strip132)) (covers_join (covers_join strip133 strip134) (covers_join strip135 (covers_join strip136 strip137)))) (covers_join (covers_join (covers_join strip138 strip139) (covers_join strip140 (covers_join strip141 strip142))) (covers_join (covers_join strip143 strip144) (covers_join strip145 (covers_join strip146 strip147))))))))
end Landau.Archive0526.Slab11
