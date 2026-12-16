import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab12
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨281, 285, 0, 22521⟩,
  ⟨285, 289, 0, 22521⟩,
  ⟨289, 296, 0, 22521⟩,
  ⟨296, 303, 0, 22521⟩,
  ⟨303, 310, 0, 22521⟩,
  ⟨310, 318, 0, 22521⟩,
  ⟨318, 332, 0, 22521⟩,
  ⟨332, 347, 0, 22521⟩,
  ⟨347, 376, 0, 22521⟩,
  ⟨376, 405, 0, 22521⟩,
  ⟨405, 434, 0, 22521⟩,
  ⟨434, 463, 0, 22521⟩,
  ⟨463, 521, 0, 22521⟩,
  ⟨521, 579, 0, 22521⟩,
  ⟨579, 637, 0, 22521⟩,
  ⟨637, 695, 0, 22521⟩,
  ⟨695, 753, 0, 22521⟩,
  ⟨753, 811, 0, 22521⟩,
  ⟨811, 869, 0, 22521⟩,
  ⟨869, 898, 0, 22521⟩,
  ⟨898, 912, 0, 22521⟩,
  ⟨912, 919, 0, 22521⟩,
  ⟨919, 927, 0, 22521⟩,
  ⟨93, 94, 0, 11260⟩,
  ⟨100, 103, 0, 11260⟩,
  ⟨115, 116, 0, 11260⟩,
  ⟨116, 118, 0, 11260⟩,
  ⟨120, 122, 0, 11260⟩,
  ⟨122, 123, 0, 11260⟩,
  ⟨123, 125, 0, 11260⟩,
  ⟨125, 127, 0, 11260⟩,
  ⟨127, 129, 0, 11260⟩,
  ⟨129, 130, 0, 11260⟩,
  ⟨130, 132, 0, 11260⟩,
  ⟨132, 134, 0, 11260⟩,
  ⟨134, 136, 0, 11260⟩,
  ⟨136, 140, 0, 11260⟩,
  ⟨140, 144, 0, 11260⟩,
  ⟨144, 147, 0, 11260⟩,
  ⟨147, 151, 0, 11260⟩,
  ⟨151, 154, 0, 11260⟩,
  ⟨154, 158, 0, 11260⟩,
  ⟨158, 161, 0, 11260⟩,
  ⟨161, 165, 0, 11260⟩,
  ⟨165, 169, 0, 11260⟩,
  ⟨169, 173, 0, 11260⟩,
  ⟨173, 176, 0, 11260⟩,
  ⟨176, 180, 0, 11260⟩,
  ⟨180, 183, 0, 11260⟩,
  ⟨183, 187, 0, 11260⟩,
  ⟨187, 190, 0, 11260⟩,
  ⟨190, 194, 0, 11260⟩,
  ⟨194, 198, 0, 11260⟩,
  ⟨198, 202, 0, 11260⟩,
  ⟨202, 205, 0, 11260⟩,
  ⟨205, 209, 0, 11260⟩,
  ⟨209, 212, 0, 11260⟩,
  ⟨212, 216, 0, 11260⟩,
  ⟨216, 219, 0, 11260⟩,
  ⟨219, 223, 0, 11260⟩,
  ⟨223, 227, 0, 11260⟩,
  ⟨227, 231, 0, 11260⟩,
  ⟨231, 234, 0, 11260⟩,
  ⟨234, 238, 0, 11260⟩,
  ⟨238, 241, 0, 11260⟩,
  ⟨241, 245, 0, 11260⟩,
  ⟨245, 248, 0, 11260⟩,
  ⟨248, 252, 0, 11260⟩,
  ⟨252, 256, 0, 11260⟩,
  ⟨256, 260, 0, 11260⟩,
  ⟨260, 263, 0, 11260⟩,
  ⟨263, 267, 0, 11260⟩,
  ⟨267, 270, 0, 11260⟩,
  ⟨270, 274, 0, 11260⟩,
  ⟨274, 277, 0, 11260⟩,
  ⟨277, 281, 0, 11260⟩,
  ⟨5, 7, 0, 5630⟩,
  ⟨19, 21, 0, 5630⟩,
  ⟨24, 26, 0, 5630⟩,
  ⟨26, 28, 0, 5630⟩,
  ⟨31, 33, 0, 5630⟩,
  ⟨64, 65, 0, 5630⟩,
  ⟨65, 67, 0, 5630⟩,
  ⟨67, 69, 0, 5630⟩,
  ⟨69, 71, 0, 5630⟩,
  ⟨71, 72, 0, 5630⟩,
  ⟨72, 74, 0, 5630⟩,
  ⟨74, 76, 0, 5630⟩,
  ⟨76, 78, 0, 5630⟩,
  ⟨78, 80, 0, 5630⟩,
  ⟨80, 82, 0, 5630⟩,
  ⟨82, 84, 0, 5630⟩,
  ⟨84, 86, 0, 5630⟩,
  ⟨86, 87, 0, 5630⟩,
  ⟨87, 89, 0, 5630⟩,
  ⟨89, 91, 0, 5630⟩,
  ⟨91, 93, 0, 5630⟩,
  ⟨94, 96, 0, 5630⟩,
  ⟨96, 98, 0, 5630⟩,
  ⟨98, 100, 0, 5630⟩,
  ⟨103, 105, 0, 5630⟩,
  ⟨105, 107, 0, 5630⟩,
  ⟨107, 109, 0, 5630⟩,
  ⟨109, 111, 0, 5630⟩,
  ⟨111, 113, 0, 5630⟩,
  ⟨113, 115, 0, 5630⟩,
  ⟨118, 120, 0, 5630⟩,
  ⟨0, 3, 0, 2815⟩,
  ⟨3, 5, 0, 2815⟩,
  ⟨7, 10, 0, 2815⟩,
  ⟨10, 12, 0, 2815⟩,
  ⟨12, 14, 0, 2815⟩,
  ⟨14, 17, 0, 2815⟩,
  ⟨17, 19, 0, 2815⟩,
  ⟨21, 24, 0, 2815⟩,
  ⟨28, 31, 0, 2815⟩,
  ⟨33, 35, 0, 2815⟩,
  ⟨35, 38, 0, 2815⟩,
  ⟨38, 40, 0, 2815⟩,
  ⟨40, 42, 0, 2815⟩,
  ⟨42, 43, 0, 2815⟩,
  ⟨43, 45, 0, 2815⟩,
  ⟨45, 47, 0, 2815⟩,
  ⟨47, 48, 0, 2815⟩,
  ⟨48, 49, 0, 2815⟩,
  ⟨49, 51, 0, 2815⟩,
  ⟨51, 53, 0, 2815⟩,
  ⟨53, 55, 0, 2815⟩,
  ⟨55, 57, 0, 2815⟩,
  ⟨57, 60, 0, 2815⟩,
  ⟨60, 62, 0, 2815⟩,
  ⟨62, 64, 0, 2815⟩,
  ⟨0, 3, 2815, 5630⟩,
  ⟨3, 5, 2815, 5630⟩,
  ⟨7, 10, 2815, 5630⟩,
  ⟨10, 12, 2815, 5630⟩,
  ⟨12, 14, 2815, 5630⟩,
  ⟨14, 17, 2815, 5630⟩,
  ⟨17, 19, 2815, 5630⟩,
  ⟨21, 24, 2815, 5630⟩,
  ⟨28, 31, 2815, 5630⟩,
  ⟨33, 35, 2815, 5630⟩,
  ⟨35, 38, 2815, 5630⟩,
  ⟨38, 40, 2815, 5630⟩,
  ⟨40, 42, 2815, 5630⟩,
  ⟨42, 43, 2815, 5630⟩,
  ⟨43, 44, 2815, 5630⟩,
  ⟨44, 45, 2815, 5630⟩,
  ⟨45, 46, 2815, 5630⟩,
  ⟨46, 47, 2815, 5630⟩,
  ⟨47, 48, 2815, 5630⟩,
  ⟨48, 49, 2815, 5630⟩,
  ⟨49, 51, 2815, 5630⟩,
  ⟨51, 53, 2815, 5630⟩,
  ⟨53, 55, 2815, 5630⟩,
  ⟨55, 57, 2815, 5630⟩,
  ⟨57, 58, 2815, 5630⟩,
  ⟨58, 59, 2815, 5630⟩,
  ⟨59, 60, 2815, 5630⟩,
  ⟨60, 61, 2815, 5630⟩,
  ⟨61, 62, 2815, 5630⟩,
  ⟨62, 63, 2815, 5630⟩,
  ⟨63, 64, 2815, 5630⟩,
  ⟨60, 62, 5630, 11260⟩,
  ⟨62, 64, 5630, 11260⟩,
  ⟨64, 65, 5630, 11260⟩,
  ⟨65, 67, 5630, 11260⟩,
  ⟨67, 69, 5630, 11260⟩,
  ⟨69, 71, 5630, 11260⟩,
  ⟨71, 72, 5630, 11260⟩,
  ⟨72, 74, 5630, 11260⟩,
  ⟨74, 76, 5630, 11260⟩,
  ⟨76, 78, 5630, 11260⟩,
  ⟨78, 80, 5630, 11260⟩,
  ⟨80, 82, 5630, 11260⟩,
  ⟨82, 84, 5630, 11260⟩,
  ⟨84, 86, 5630, 11260⟩,
  ⟨86, 87, 5630, 11260⟩,
  ⟨87, 89, 5630, 11260⟩,
  ⟨89, 91, 5630, 11260⟩,
  ⟨91, 93, 5630, 11260⟩,
  ⟨94, 96, 5630, 11260⟩,
  ⟨96, 98, 5630, 11260⟩,
  ⟨98, 100, 5630, 11260⟩,
  ⟨103, 105, 5630, 11260⟩,
  ⟨105, 107, 5630, 11260⟩,
  ⟨107, 109, 5630, 11260⟩,
  ⟨109, 111, 5630, 11260⟩,
  ⟨111, 113, 5630, 11260⟩,
  ⟨113, 115, 5630, 11260⟩,
  ⟨118, 120, 5630, 11260⟩,
  ⟨0, 3, 5630, 8445⟩,
  ⟨3, 5, 5630, 8445⟩,
  ⟨5, 7, 5630, 8445⟩,
  ⟨7, 10, 5630, 8445⟩,
  ⟨10, 12, 5630, 8445⟩,
  ⟨12, 14, 5630, 8445⟩,
  ⟨14, 17, 5630, 8445⟩,
  ⟨17, 19, 5630, 8445⟩,
  ⟨19, 21, 5630, 8445⟩,
  ⟨21, 24, 5630, 8445⟩,
  ⟨24, 26, 5630, 8445⟩,
  ⟨26, 28, 5630, 8445⟩,
  ⟨28, 31, 5630, 8445⟩,
  ⟨31, 33, 5630, 8445⟩,
  ⟨33, 35, 5630, 8445⟩,
  ⟨35, 38, 5630, 8445⟩,
  ⟨38, 40, 5630, 8445⟩,
  ⟨40, 42, 5630, 8445⟩,
  ⟨42, 45, 5630, 8445⟩,
  ⟨45, 47, 5630, 8445⟩,
  ⟨47, 49, 5630, 8445⟩,
  ⟨49, 51, 5630, 8445⟩,
  ⟨51, 53, 5630, 8445⟩,
  ⟨53, 54, 5630, 8445⟩,
  ⟨54, 55, 5630, 8445⟩,
  ⟨55, 56, 5630, 8445⟩,
  ⟨56, 57, 5630, 8445⟩,
  ⟨57, 58, 5630, 8445⟩,
  ⟨58, 59, 5630, 7037⟩,
  ⟨59, 60, 5630, 7037⟩,
  ⟨58, 59, 7037, 8445⟩,
  ⟨59, 60, 7037, 8445⟩,
  ⟨0, 3, 8445, 11260⟩,
  ⟨3, 5, 8445, 11260⟩,
  ⟨5, 7, 8445, 11260⟩,
  ⟨7, 10, 8445, 11260⟩,
  ⟨10, 12, 8445, 11260⟩,
  ⟨12, 14, 8445, 11260⟩,
  ⟨14, 17, 8445, 11260⟩,
  ⟨17, 19, 8445, 11260⟩,
  ⟨19, 21, 8445, 11260⟩,
  ⟨21, 24, 8445, 11260⟩,
  ⟨24, 26, 8445, 11260⟩,
  ⟨26, 28, 8445, 11260⟩,
  ⟨28, 31, 8445, 11260⟩,
  ⟨31, 33, 8445, 11260⟩,
  ⟨33, 35, 8445, 11260⟩,
  ⟨35, 38, 8445, 11260⟩,
  ⟨38, 40, 8445, 11260⟩,
  ⟨40, 42, 8445, 11260⟩,
  ⟨42, 45, 8445, 11260⟩,
  ⟨45, 47, 8445, 11260⟩,
  ⟨47, 48, 8445, 11260⟩,
  ⟨48, 49, 8445, 11260⟩,
  ⟨49, 50, 8445, 11260⟩,
  ⟨50, 51, 8445, 11260⟩,
  ⟨51, 52, 8445, 11260⟩,
  ⟨52, 53, 8445, 11260⟩,
  ⟨59, 60, 8445, 11260⟩,
  ⟨53, 54, 8445, 9852⟩,
  ⟨54, 55, 8445, 9852⟩,
  ⟨55, 56, 8445, 9852⟩,
  ⟨56, 57, 8445, 9852⟩,
  ⟨57, 58, 8445, 9852⟩,
  ⟨58, 59, 8445, 9852⟩,
  ⟨53, 54, 9852, 11260⟩,
  ⟨54, 55, 9852, 11260⟩,
  ⟨55, 56, 9852, 11260⟩,
  ⟨56, 57, 9852, 11260⟩,
  ⟨57, 58, 9852, 11260⟩,
  ⟨58, 59, 9852, 11260⟩,
  ⟨62, 64, 11260, 22521⟩,
  ⟨64, 65, 11260, 22521⟩,
  ⟨65, 67, 11260, 22521⟩,
  ⟨67, 69, 11260, 22521⟩,
  ⟨69, 71, 11260, 22521⟩,
  ⟨93, 94, 11260, 22521⟩,
  ⟨100, 101, 11260, 22521⟩,
  ⟨101, 103, 11260, 22521⟩,
  ⟨103, 105, 11260, 22521⟩,
  ⟨105, 107, 11260, 22521⟩,
  ⟨107, 111, 11260, 22521⟩,
  ⟨111, 115, 11260, 22521⟩,
  ⟨115, 118, 11260, 22521⟩,
  ⟨118, 120, 11260, 22521⟩,
  ⟨120, 122, 11260, 22521⟩,
  ⟨122, 125, 11260, 22521⟩,
  ⟨125, 129, 11260, 22521⟩,
  ⟨129, 132, 11260, 22521⟩,
  ⟨132, 136, 11260, 22521⟩,
  ⟨136, 140, 11260, 22521⟩,
  ⟨140, 144, 11260, 22521⟩,
  ⟨144, 147, 11260, 22521⟩,
  ⟨147, 151, 11260, 22521⟩,
  ⟨151, 154, 11260, 22521⟩,
  ⟨154, 158, 11260, 22521⟩,
  ⟨158, 161, 11260, 22521⟩,
  ⟨161, 165, 11260, 22521⟩,
  ⟨165, 169, 11260, 22521⟩,
  ⟨169, 173, 11260, 22521⟩,
  ⟨173, 176, 11260, 22521⟩,
  ⟨176, 180, 11260, 22521⟩,
  ⟨180, 183, 11260, 22521⟩,
  ⟨183, 187, 11260, 22521⟩,
  ⟨187, 190, 11260, 22521⟩,
  ⟨190, 194, 11260, 22521⟩,
  ⟨194, 198, 11260, 22521⟩,
  ⟨198, 202, 11260, 22521⟩,
  ⟨202, 205, 11260, 22521⟩,
  ⟨205, 209, 11260, 22521⟩,
  ⟨209, 212, 11260, 22521⟩,
  ⟨212, 216, 11260, 22521⟩,
  ⟨216, 219, 11260, 22521⟩,
  ⟨219, 223, 11260, 22521⟩,
  ⟨223, 227, 11260, 22521⟩,
  ⟨227, 231, 11260, 22521⟩,
  ⟨231, 234, 11260, 22521⟩,
  ⟨234, 238, 11260, 22521⟩,
  ⟨238, 241, 11260, 22521⟩,
  ⟨241, 245, 11260, 22521⟩,
  ⟨245, 248, 11260, 22521⟩,
  ⟨248, 252, 11260, 22521⟩,
  ⟨252, 256, 11260, 22521⟩,
  ⟨256, 260, 11260, 22521⟩,
  ⟨260, 263, 11260, 22521⟩,
  ⟨263, 267, 11260, 22521⟩,
  ⟨267, 270, 11260, 22521⟩,
  ⟨270, 274, 11260, 22521⟩,
  ⟨274, 277, 11260, 22521⟩,
  ⟨277, 281, 11260, 22521⟩,
  ⟨57, 58, 11260, 16890⟩,
  ⟨58, 60, 11260, 16890⟩,
  ⟨60, 62, 11260, 16890⟩,
  ⟨71, 72, 11260, 16890⟩,
  ⟨72, 74, 11260, 16890⟩,
  ⟨74, 76, 11260, 16890⟩,
  ⟨76, 78, 11260, 16890⟩,
  ⟨78, 80, 11260, 16890⟩,
  ⟨80, 82, 11260, 16890⟩,
  ⟨82, 84, 11260, 16890⟩,
  ⟨84, 86, 11260, 16890⟩,
  ⟨86, 87, 11260, 16890⟩,
  ⟨87, 89, 11260, 16890⟩,
  ⟨89, 91, 11260, 16890⟩,
  ⟨91, 93, 11260, 16890⟩,
  ⟨94, 96, 11260, 16890⟩,
  ⟨96, 98, 11260, 16890⟩,
  ⟨98, 100, 11260, 16890⟩,
  ⟨0, 3, 11260, 14075⟩,
  ⟨3, 5, 11260, 14075⟩,
  ⟨5, 7, 11260, 14075⟩,
  ⟨7, 10, 11260, 14075⟩,
  ⟨10, 12, 11260, 14075⟩,
  ⟨12, 14, 11260, 14075⟩,
  ⟨14, 17, 11260, 14075⟩,
  ⟨17, 19, 11260, 14075⟩,
  ⟨19, 21, 11260, 14075⟩,
  ⟨21, 24, 11260, 14075⟩,
  ⟨24, 26, 11260, 14075⟩,
  ⟨26, 28, 11260, 14075⟩,
  ⟨28, 31, 11260, 14075⟩,
  ⟨31, 33, 11260, 14075⟩,
  ⟨33, 35, 11260, 14075⟩,
  ⟨35, 38, 11260, 14075⟩,
  ⟨38, 40, 11260, 14075⟩,
  ⟨40, 42, 11260, 14075⟩,
  ⟨42, 45, 11260, 14075⟩,
  ⟨45, 47, 11260, 14075⟩,
  ⟨47, 49, 11260, 14075⟩,
  ⟨49, 51, 11260, 14075⟩,
  ⟨51, 53, 11260, 14075⟩,
  ⟨53, 55, 11260, 14075⟩,
  ⟨55, 57, 11260, 14075⟩,
  ⟨0, 3, 14075, 16890⟩,
  ⟨3, 5, 14075, 16890⟩,
  ⟨5, 7, 14075, 16890⟩,
  ⟨7, 10, 14075, 16890⟩,
  ⟨10, 12, 14075, 16890⟩,
  ⟨12, 14, 14075, 16890⟩,
  ⟨14, 17, 14075, 16890⟩,
  ⟨17, 19, 14075, 16890⟩,
  ⟨19, 21, 14075, 16890⟩,
  ⟨21, 24, 14075, 16890⟩,
  ⟨24, 26, 14075, 16890⟩,
  ⟨26, 28, 14075, 16890⟩,
  ⟨28, 31, 14075, 16890⟩,
  ⟨31, 33, 14075, 16890⟩,
  ⟨33, 35, 14075, 16890⟩,
  ⟨35, 38, 14075, 16890⟩,
  ⟨38, 40, 14075, 16890⟩,
  ⟨40, 42, 14075, 16890⟩,
  ⟨42, 45, 14075, 16890⟩,
  ⟨45, 47, 14075, 16890⟩,
  ⟨47, 49, 14075, 16890⟩,
  ⟨49, 51, 14075, 16890⟩,
  ⟨51, 53, 14075, 16890⟩,
  ⟨53, 55, 14075, 16890⟩,
  ⟨55, 56, 14075, 16890⟩,
  ⟨56, 57, 14075, 16890⟩,
  ⟨72, 74, 16890, 22521⟩,
  ⟨74, 76, 16890, 22521⟩,
  ⟨77, 78, 16890, 22521⟩,
  ⟨79, 80, 16890, 22521⟩,
  ⟨80, 81, 16890, 22521⟩,
  ⟨81, 82, 16890, 22521⟩,
  ⟨82, 84, 16890, 22521⟩,
  ⟨84, 86, 16890, 22521⟩,
  ⟨86, 87, 16890, 22521⟩,
  ⟨87, 89, 16890, 22521⟩,
  ⟨89, 91, 16890, 22521⟩,
  ⟨91, 93, 16890, 22521⟩,
  ⟨94, 96, 16890, 22521⟩,
  ⟨96, 98, 16890, 22521⟩,
  ⟨98, 100, 16890, 22521⟩,
  ⟨0, 3, 16890, 19705⟩,
  ⟨3, 5, 16890, 19705⟩,
  ⟨5, 7, 16890, 19705⟩,
  ⟨7, 10, 16890, 19705⟩,
  ⟨10, 12, 16890, 19705⟩,
  ⟨12, 14, 16890, 19705⟩,
  ⟨14, 17, 16890, 19705⟩,
  ⟨17, 19, 16890, 19705⟩,
  ⟨19, 21, 16890, 19705⟩,
  ⟨21, 24, 16890, 19705⟩,
  ⟨24, 26, 16890, 19705⟩,
  ⟨26, 28, 16890, 19705⟩,
  ⟨28, 31, 16890, 19705⟩,
  ⟨31, 33, 16890, 19705⟩,
  ⟨33, 35, 16890, 19705⟩,
  ⟨35, 38, 16890, 19705⟩,
  ⟨38, 40, 16890, 19705⟩,
  ⟨40, 42, 16890, 19705⟩,
  ⟨42, 45, 16890, 19705⟩,
  ⟨45, 47, 16890, 19705⟩,
  ⟨47, 49, 16890, 19705⟩,
  ⟨49, 50, 16890, 19705⟩,
  ⟨50, 51, 16890, 19705⟩,
  ⟨51, 52, 16890, 19705⟩,
  ⟨52, 53, 16890, 19705⟩,
  ⟨53, 54, 16890, 19705⟩,
  ⟨54, 55, 16890, 19705⟩,
  ⟨55, 56, 16890, 19705⟩,
  ⟨56, 57, 16890, 19705⟩,
  ⟨57, 58, 16890, 19705⟩,
  ⟨58, 59, 16890, 19705⟩,
  ⟨59, 60, 16890, 19705⟩,
  ⟨60, 61, 16890, 19705⟩,
  ⟨61, 62, 16890, 19705⟩,
  ⟨71, 72, 16890, 19705⟩,
  ⟨76, 77, 16890, 19705⟩,
  ⟨78, 79, 16890, 19705⟩,
  ⟨0, 3, 19705, 22521⟩,
  ⟨3, 5, 19705, 22521⟩,
  ⟨5, 7, 19705, 22521⟩,
  ⟨7, 10, 19705, 22521⟩,
  ⟨10, 12, 19705, 22521⟩,
  ⟨12, 14, 19705, 22521⟩,
  ⟨14, 17, 19705, 22521⟩,
  ⟨17, 19, 19705, 22521⟩,
  ⟨19, 21, 19705, 22521⟩,
  ⟨21, 24, 19705, 22521⟩,
  ⟨24, 26, 19705, 22521⟩,
  ⟨26, 28, 19705, 22521⟩,
  ⟨28, 31, 19705, 22521⟩,
  ⟨31, 33, 19705, 22521⟩,
  ⟨33, 35, 19705, 22521⟩,
  ⟨35, 38, 19705, 22521⟩,
  ⟨38, 40, 19705, 22521⟩,
  ⟨40, 42, 19705, 22521⟩,
  ⟨42, 45, 19705, 22521⟩,
  ⟨45, 47, 19705, 22521⟩,
  ⟨47, 49, 19705, 22521⟩,
  ⟨49, 51, 19705, 22521⟩,
  ⟨51, 53, 19705, 22521⟩,
  ⟨53, 55, 19705, 22521⟩,
  ⟨55, 57, 19705, 22521⟩,
  ⟨57, 58, 19705, 22521⟩,
  ⟨58, 59, 19705, 22521⟩,
  ⟨59, 60, 19705, 22521⟩,
  ⟨60, 61, 19705, 22521⟩,
  ⟨61, 62, 19705, 22521⟩,
  ⟨71, 72, 19705, 22521⟩,
  ⟨76, 77, 19705, 22521⟩,
  ⟨78, 79, 19705, 22521⟩
]

private theorem strip0 : Covers rects 0 3 22521 :=
  covers_strip rects 0 3 22521 (by decide) (by decide)

private theorem strip1 : Covers rects 3 5 22521 :=
  covers_strip rects 3 5 22521 (by decide) (by decide)

private theorem strip2 : Covers rects 5 7 22521 :=
  covers_strip rects 5 7 22521 (by decide) (by decide)

private theorem strip3 : Covers rects 7 10 22521 :=
  covers_strip rects 7 10 22521 (by decide) (by decide)

private theorem strip4 : Covers rects 10 12 22521 :=
  covers_strip rects 10 12 22521 (by decide) (by decide)

private theorem strip5 : Covers rects 12 14 22521 :=
  covers_strip rects 12 14 22521 (by decide) (by decide)

private theorem strip6 : Covers rects 14 17 22521 :=
  covers_strip rects 14 17 22521 (by decide) (by decide)

private theorem strip7 : Covers rects 17 19 22521 :=
  covers_strip rects 17 19 22521 (by decide) (by decide)

private theorem strip8 : Covers rects 19 21 22521 :=
  covers_strip rects 19 21 22521 (by decide) (by decide)

private theorem strip9 : Covers rects 21 24 22521 :=
  covers_strip rects 21 24 22521 (by decide) (by decide)

private theorem strip10 : Covers rects 24 26 22521 :=
  covers_strip rects 24 26 22521 (by decide) (by decide)

private theorem strip11 : Covers rects 26 28 22521 :=
  covers_strip rects 26 28 22521 (by decide) (by decide)

private theorem strip12 : Covers rects 28 31 22521 :=
  covers_strip rects 28 31 22521 (by decide) (by decide)

private theorem strip13 : Covers rects 31 33 22521 :=
  covers_strip rects 31 33 22521 (by decide) (by decide)

private theorem strip14 : Covers rects 33 35 22521 :=
  covers_strip rects 33 35 22521 (by decide) (by decide)

private theorem strip15 : Covers rects 35 38 22521 :=
  covers_strip rects 35 38 22521 (by decide) (by decide)

private theorem strip16 : Covers rects 38 40 22521 :=
  covers_strip rects 38 40 22521 (by decide) (by decide)

private theorem strip17 : Covers rects 40 42 22521 :=
  covers_strip rects 40 42 22521 (by decide) (by decide)

private theorem strip18 : Covers rects 42 43 22521 :=
  covers_strip rects 42 43 22521 (by decide) (by decide)

private theorem strip19 : Covers rects 43 44 22521 :=
  covers_strip rects 43 44 22521 (by decide) (by decide)

private theorem strip20 : Covers rects 44 45 22521 :=
  covers_strip rects 44 45 22521 (by decide) (by decide)

private theorem strip21 : Covers rects 45 46 22521 :=
  covers_strip rects 45 46 22521 (by decide) (by decide)

private theorem strip22 : Covers rects 46 47 22521 :=
  covers_strip rects 46 47 22521 (by decide) (by decide)

private theorem strip23 : Covers rects 47 48 22521 :=
  covers_strip rects 47 48 22521 (by decide) (by decide)

private theorem strip24 : Covers rects 48 49 22521 :=
  covers_strip rects 48 49 22521 (by decide) (by decide)

private theorem strip25 : Covers rects 49 50 22521 :=
  covers_strip rects 49 50 22521 (by decide) (by decide)

private theorem strip26 : Covers rects 50 51 22521 :=
  covers_strip rects 50 51 22521 (by decide) (by decide)

private theorem strip27 : Covers rects 51 52 22521 :=
  covers_strip rects 51 52 22521 (by decide) (by decide)

private theorem strip28 : Covers rects 52 53 22521 :=
  covers_strip rects 52 53 22521 (by decide) (by decide)

private theorem strip29 : Covers rects 53 54 22521 :=
  covers_strip rects 53 54 22521 (by decide) (by decide)

private theorem strip30 : Covers rects 54 55 22521 :=
  covers_strip rects 54 55 22521 (by decide) (by decide)

private theorem strip31 : Covers rects 55 56 22521 :=
  covers_strip rects 55 56 22521 (by decide) (by decide)

private theorem strip32 : Covers rects 56 57 22521 :=
  covers_strip rects 56 57 22521 (by decide) (by decide)

private theorem strip33 : Covers rects 57 58 22521 :=
  covers_strip rects 57 58 22521 (by decide) (by decide)

private theorem strip34 : Covers rects 58 59 22521 :=
  covers_strip rects 58 59 22521 (by decide) (by decide)

private theorem strip35 : Covers rects 59 60 22521 :=
  covers_strip rects 59 60 22521 (by decide) (by decide)

private theorem strip36 : Covers rects 60 61 22521 :=
  covers_strip rects 60 61 22521 (by decide) (by decide)

private theorem strip37 : Covers rects 61 62 22521 :=
  covers_strip rects 61 62 22521 (by decide) (by decide)

private theorem strip38 : Covers rects 62 63 22521 :=
  covers_strip rects 62 63 22521 (by decide) (by decide)

private theorem strip39 : Covers rects 63 64 22521 :=
  covers_strip rects 63 64 22521 (by decide) (by decide)

private theorem strip40 : Covers rects 64 65 22521 :=
  covers_strip rects 64 65 22521 (by decide) (by decide)

private theorem strip41 : Covers rects 65 67 22521 :=
  covers_strip rects 65 67 22521 (by decide) (by decide)

private theorem strip42 : Covers rects 67 69 22521 :=
  covers_strip rects 67 69 22521 (by decide) (by decide)

private theorem strip43 : Covers rects 69 71 22521 :=
  covers_strip rects 69 71 22521 (by decide) (by decide)

private theorem strip44 : Covers rects 71 72 22521 :=
  covers_strip rects 71 72 22521 (by decide) (by decide)

private theorem strip45 : Covers rects 72 74 22521 :=
  covers_strip rects 72 74 22521 (by decide) (by decide)

private theorem strip46 : Covers rects 74 76 22521 :=
  covers_strip rects 74 76 22521 (by decide) (by decide)

private theorem strip47 : Covers rects 76 77 22521 :=
  covers_strip rects 76 77 22521 (by decide) (by decide)

private theorem strip48 : Covers rects 77 78 22521 :=
  covers_strip rects 77 78 22521 (by decide) (by decide)

private theorem strip49 : Covers rects 78 79 22521 :=
  covers_strip rects 78 79 22521 (by decide) (by decide)

private theorem strip50 : Covers rects 79 80 22521 :=
  covers_strip rects 79 80 22521 (by decide) (by decide)

private theorem strip51 : Covers rects 80 81 22521 :=
  covers_strip rects 80 81 22521 (by decide) (by decide)

private theorem strip52 : Covers rects 81 82 22521 :=
  covers_strip rects 81 82 22521 (by decide) (by decide)

private theorem strip53 : Covers rects 82 84 22521 :=
  covers_strip rects 82 84 22521 (by decide) (by decide)

private theorem strip54 : Covers rects 84 86 22521 :=
  covers_strip rects 84 86 22521 (by decide) (by decide)

private theorem strip55 : Covers rects 86 87 22521 :=
  covers_strip rects 86 87 22521 (by decide) (by decide)

private theorem strip56 : Covers rects 87 89 22521 :=
  covers_strip rects 87 89 22521 (by decide) (by decide)

private theorem strip57 : Covers rects 89 91 22521 :=
  covers_strip rects 89 91 22521 (by decide) (by decide)

private theorem strip58 : Covers rects 91 93 22521 :=
  covers_strip rects 91 93 22521 (by decide) (by decide)

private theorem strip59 : Covers rects 93 94 22521 :=
  covers_strip rects 93 94 22521 (by decide) (by decide)

private theorem strip60 : Covers rects 94 96 22521 :=
  covers_strip rects 94 96 22521 (by decide) (by decide)

private theorem strip61 : Covers rects 96 98 22521 :=
  covers_strip rects 96 98 22521 (by decide) (by decide)

private theorem strip62 : Covers rects 98 100 22521 :=
  covers_strip rects 98 100 22521 (by decide) (by decide)

private theorem strip63 : Covers rects 100 101 22521 :=
  covers_strip rects 100 101 22521 (by decide) (by decide)

private theorem strip64 : Covers rects 101 103 22521 :=
  covers_strip rects 101 103 22521 (by decide) (by decide)

private theorem strip65 : Covers rects 103 105 22521 :=
  covers_strip rects 103 105 22521 (by decide) (by decide)

private theorem strip66 : Covers rects 105 107 22521 :=
  covers_strip rects 105 107 22521 (by decide) (by decide)

private theorem strip67 : Covers rects 107 109 22521 :=
  covers_strip rects 107 109 22521 (by decide) (by decide)

private theorem strip68 : Covers rects 109 111 22521 :=
  covers_strip rects 109 111 22521 (by decide) (by decide)

private theorem strip69 : Covers rects 111 113 22521 :=
  covers_strip rects 111 113 22521 (by decide) (by decide)

private theorem strip70 : Covers rects 113 115 22521 :=
  covers_strip rects 113 115 22521 (by decide) (by decide)

private theorem strip71 : Covers rects 115 116 22521 :=
  covers_strip rects 115 116 22521 (by decide) (by decide)

private theorem strip72 : Covers rects 116 118 22521 :=
  covers_strip rects 116 118 22521 (by decide) (by decide)

private theorem strip73 : Covers rects 118 120 22521 :=
  covers_strip rects 118 120 22521 (by decide) (by decide)

private theorem strip74 : Covers rects 120 122 22521 :=
  covers_strip rects 120 122 22521 (by decide) (by decide)

private theorem strip75 : Covers rects 122 123 22521 :=
  covers_strip rects 122 123 22521 (by decide) (by decide)

private theorem strip76 : Covers rects 123 125 22521 :=
  covers_strip rects 123 125 22521 (by decide) (by decide)

private theorem strip77 : Covers rects 125 127 22521 :=
  covers_strip rects 125 127 22521 (by decide) (by decide)

private theorem strip78 : Covers rects 127 129 22521 :=
  covers_strip rects 127 129 22521 (by decide) (by decide)

private theorem strip79 : Covers rects 129 130 22521 :=
  covers_strip rects 129 130 22521 (by decide) (by decide)

private theorem strip80 : Covers rects 130 132 22521 :=
  covers_strip rects 130 132 22521 (by decide) (by decide)

private theorem strip81 : Covers rects 132 134 22521 :=
  covers_strip rects 132 134 22521 (by decide) (by decide)

private theorem strip82 : Covers rects 134 136 22521 :=
  covers_strip rects 134 136 22521 (by decide) (by decide)

private theorem strip83 : Covers rects 136 140 22521 :=
  covers_strip rects 136 140 22521 (by decide) (by decide)

private theorem strip84 : Covers rects 140 144 22521 :=
  covers_strip rects 140 144 22521 (by decide) (by decide)

private theorem strip85 : Covers rects 144 147 22521 :=
  covers_strip rects 144 147 22521 (by decide) (by decide)

private theorem strip86 : Covers rects 147 151 22521 :=
  covers_strip rects 147 151 22521 (by decide) (by decide)

private theorem strip87 : Covers rects 151 154 22521 :=
  covers_strip rects 151 154 22521 (by decide) (by decide)

private theorem strip88 : Covers rects 154 158 22521 :=
  covers_strip rects 154 158 22521 (by decide) (by decide)

private theorem strip89 : Covers rects 158 161 22521 :=
  covers_strip rects 158 161 22521 (by decide) (by decide)

private theorem strip90 : Covers rects 161 165 22521 :=
  covers_strip rects 161 165 22521 (by decide) (by decide)

private theorem strip91 : Covers rects 165 169 22521 :=
  covers_strip rects 165 169 22521 (by decide) (by decide)

private theorem strip92 : Covers rects 169 173 22521 :=
  covers_strip rects 169 173 22521 (by decide) (by decide)

private theorem strip93 : Covers rects 173 176 22521 :=
  covers_strip rects 173 176 22521 (by decide) (by decide)

private theorem strip94 : Covers rects 176 180 22521 :=
  covers_strip rects 176 180 22521 (by decide) (by decide)

private theorem strip95 : Covers rects 180 183 22521 :=
  covers_strip rects 180 183 22521 (by decide) (by decide)

private theorem strip96 : Covers rects 183 187 22521 :=
  covers_strip rects 183 187 22521 (by decide) (by decide)

private theorem strip97 : Covers rects 187 190 22521 :=
  covers_strip rects 187 190 22521 (by decide) (by decide)

private theorem strip98 : Covers rects 190 194 22521 :=
  covers_strip rects 190 194 22521 (by decide) (by decide)

private theorem strip99 : Covers rects 194 198 22521 :=
  covers_strip rects 194 198 22521 (by decide) (by decide)

private theorem strip100 : Covers rects 198 202 22521 :=
  covers_strip rects 198 202 22521 (by decide) (by decide)

private theorem strip101 : Covers rects 202 205 22521 :=
  covers_strip rects 202 205 22521 (by decide) (by decide)

private theorem strip102 : Covers rects 205 209 22521 :=
  covers_strip rects 205 209 22521 (by decide) (by decide)

private theorem strip103 : Covers rects 209 212 22521 :=
  covers_strip rects 209 212 22521 (by decide) (by decide)

private theorem strip104 : Covers rects 212 216 22521 :=
  covers_strip rects 212 216 22521 (by decide) (by decide)

private theorem strip105 : Covers rects 216 219 22521 :=
  covers_strip rects 216 219 22521 (by decide) (by decide)

private theorem strip106 : Covers rects 219 223 22521 :=
  covers_strip rects 219 223 22521 (by decide) (by decide)

private theorem strip107 : Covers rects 223 227 22521 :=
  covers_strip rects 223 227 22521 (by decide) (by decide)

private theorem strip108 : Covers rects 227 231 22521 :=
  covers_strip rects 227 231 22521 (by decide) (by decide)

private theorem strip109 : Covers rects 231 234 22521 :=
  covers_strip rects 231 234 22521 (by decide) (by decide)

private theorem strip110 : Covers rects 234 238 22521 :=
  covers_strip rects 234 238 22521 (by decide) (by decide)

private theorem strip111 : Covers rects 238 241 22521 :=
  covers_strip rects 238 241 22521 (by decide) (by decide)

private theorem strip112 : Covers rects 241 245 22521 :=
  covers_strip rects 241 245 22521 (by decide) (by decide)

private theorem strip113 : Covers rects 245 248 22521 :=
  covers_strip rects 245 248 22521 (by decide) (by decide)

private theorem strip114 : Covers rects 248 252 22521 :=
  covers_strip rects 248 252 22521 (by decide) (by decide)

private theorem strip115 : Covers rects 252 256 22521 :=
  covers_strip rects 252 256 22521 (by decide) (by decide)

private theorem strip116 : Covers rects 256 260 22521 :=
  covers_strip rects 256 260 22521 (by decide) (by decide)

private theorem strip117 : Covers rects 260 263 22521 :=
  covers_strip rects 260 263 22521 (by decide) (by decide)

private theorem strip118 : Covers rects 263 267 22521 :=
  covers_strip rects 263 267 22521 (by decide) (by decide)

private theorem strip119 : Covers rects 267 270 22521 :=
  covers_strip rects 267 270 22521 (by decide) (by decide)

private theorem strip120 : Covers rects 270 274 22521 :=
  covers_strip rects 270 274 22521 (by decide) (by decide)

private theorem strip121 : Covers rects 274 277 22521 :=
  covers_strip rects 274 277 22521 (by decide) (by decide)

private theorem strip122 : Covers rects 277 281 22521 :=
  covers_strip rects 277 281 22521 (by decide) (by decide)

private theorem strip123 : Covers rects 281 285 22521 :=
  covers_strip rects 281 285 22521 (by decide) (by decide)

private theorem strip124 : Covers rects 285 289 22521 :=
  covers_strip rects 285 289 22521 (by decide) (by decide)

private theorem strip125 : Covers rects 289 296 22521 :=
  covers_strip rects 289 296 22521 (by decide) (by decide)

private theorem strip126 : Covers rects 296 303 22521 :=
  covers_strip rects 296 303 22521 (by decide) (by decide)

private theorem strip127 : Covers rects 303 310 22521 :=
  covers_strip rects 303 310 22521 (by decide) (by decide)

private theorem strip128 : Covers rects 310 318 22521 :=
  covers_strip rects 310 318 22521 (by decide) (by decide)

private theorem strip129 : Covers rects 318 332 22521 :=
  covers_strip rects 318 332 22521 (by decide) (by decide)

private theorem strip130 : Covers rects 332 347 22521 :=
  covers_strip rects 332 347 22521 (by decide) (by decide)

private theorem strip131 : Covers rects 347 376 22521 :=
  covers_strip rects 347 376 22521 (by decide) (by decide)

private theorem strip132 : Covers rects 376 405 22521 :=
  covers_strip rects 376 405 22521 (by decide) (by decide)

private theorem strip133 : Covers rects 405 434 22521 :=
  covers_strip rects 405 434 22521 (by decide) (by decide)

private theorem strip134 : Covers rects 434 463 22521 :=
  covers_strip rects 434 463 22521 (by decide) (by decide)

private theorem strip135 : Covers rects 463 521 22521 :=
  covers_strip rects 463 521 22521 (by decide) (by decide)

private theorem strip136 : Covers rects 521 579 22521 :=
  covers_strip rects 521 579 22521 (by decide) (by decide)

private theorem strip137 : Covers rects 579 637 22521 :=
  covers_strip rects 579 637 22521 (by decide) (by decide)

private theorem strip138 : Covers rects 637 695 22521 :=
  covers_strip rects 637 695 22521 (by decide) (by decide)

private theorem strip139 : Covers rects 695 753 22521 :=
  covers_strip rects 695 753 22521 (by decide) (by decide)

private theorem strip140 : Covers rects 753 811 22521 :=
  covers_strip rects 753 811 22521 (by decide) (by decide)

private theorem strip141 : Covers rects 811 869 22521 :=
  covers_strip rects 811 869 22521 (by decide) (by decide)

private theorem strip142 : Covers rects 869 898 22521 :=
  covers_strip rects 869 898 22521 (by decide) (by decide)

private theorem strip143 : Covers rects 898 912 22521 :=
  covers_strip rects 898 912 22521 (by decide) (by decide)

private theorem strip144 : Covers rects 912 919 22521 :=
  covers_strip rects 912 919 22521 (by decide) (by decide)

private theorem strip145 : Covers rects 919 927 22521 :=
  covers_strip rects 919 927 22521 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 22521 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 strip3)) (covers_join (covers_join strip4 strip5) (covers_join strip6 (covers_join strip7 strip8)))) (covers_join (covers_join (covers_join strip9 strip10) (covers_join strip11 strip12)) (covers_join (covers_join strip13 strip14) (covers_join strip15 (covers_join strip16 strip17))))) (covers_join (covers_join (covers_join (covers_join strip18 strip19) (covers_join strip20 strip21)) (covers_join (covers_join strip22 strip23) (covers_join strip24 (covers_join strip25 strip26)))) (covers_join (covers_join (covers_join strip27 strip28) (covers_join strip29 strip30)) (covers_join (covers_join strip31 strip32) (covers_join strip33 (covers_join strip34 strip35)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip36 strip37) (covers_join strip38 strip39)) (covers_join (covers_join strip40 strip41) (covers_join strip42 (covers_join strip43 strip44)))) (covers_join (covers_join (covers_join strip45 strip46) (covers_join strip47 strip48)) (covers_join (covers_join strip49 strip50) (covers_join strip51 (covers_join strip52 strip53))))) (covers_join (covers_join (covers_join (covers_join strip54 strip55) (covers_join strip56 strip57)) (covers_join (covers_join strip58 strip59) (covers_join strip60 (covers_join strip61 strip62)))) (covers_join (covers_join (covers_join strip63 strip64) (covers_join strip65 (covers_join strip66 strip67))) (covers_join (covers_join strip68 strip69) (covers_join strip70 (covers_join strip71 strip72))))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip73 strip74) (covers_join strip75 strip76)) (covers_join (covers_join strip77 strip78) (covers_join strip79 (covers_join strip80 strip81)))) (covers_join (covers_join (covers_join strip82 strip83) (covers_join strip84 strip85)) (covers_join (covers_join strip86 strip87) (covers_join strip88 (covers_join strip89 strip90))))) (covers_join (covers_join (covers_join (covers_join strip91 strip92) (covers_join strip93 strip94)) (covers_join (covers_join strip95 strip96) (covers_join strip97 (covers_join strip98 strip99)))) (covers_join (covers_join (covers_join strip100 strip101) (covers_join strip102 strip103)) (covers_join (covers_join strip104 strip105) (covers_join strip106 (covers_join strip107 strip108)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip109 strip110) (covers_join strip111 strip112)) (covers_join (covers_join strip113 strip114) (covers_join strip115 (covers_join strip116 strip117)))) (covers_join (covers_join (covers_join strip118 strip119) (covers_join strip120 strip121)) (covers_join (covers_join strip122 strip123) (covers_join strip124 (covers_join strip125 strip126))))) (covers_join (covers_join (covers_join (covers_join strip127 strip128) (covers_join strip129 strip130)) (covers_join (covers_join strip131 strip132) (covers_join strip133 (covers_join strip134 strip135)))) (covers_join (covers_join (covers_join strip136 strip137) (covers_join strip138 (covers_join strip139 strip140))) (covers_join (covers_join strip141 strip142) (covers_join strip143 (covers_join strip144 strip145))))))))
end Landau.Archive0526.Slab12
