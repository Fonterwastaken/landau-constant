import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab6
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨274, 281, 0, 37875⟩,
  ⟨281, 289, 0, 37875⟩,
  ⟨289, 296, 0, 37875⟩,
  ⟨296, 303, 0, 37875⟩,
  ⟨303, 318, 0, 37875⟩,
  ⟨318, 332, 0, 37875⟩,
  ⟨332, 347, 0, 37875⟩,
  ⟨347, 376, 0, 37875⟩,
  ⟨376, 405, 0, 37875⟩,
  ⟨405, 434, 0, 37875⟩,
  ⟨434, 463, 0, 37875⟩,
  ⟨463, 521, 0, 37875⟩,
  ⟨521, 579, 0, 37875⟩,
  ⟨579, 637, 0, 37875⟩,
  ⟨637, 695, 0, 37875⟩,
  ⟨695, 753, 0, 37875⟩,
  ⟨753, 811, 0, 37875⟩,
  ⟨811, 869, 0, 37875⟩,
  ⟨869, 898, 0, 37875⟩,
  ⟨898, 912, 0, 37875⟩,
  ⟨912, 919, 0, 37875⟩,
  ⟨919, 927, 0, 37875⟩,
  ⟨154, 156, 0, 18937⟩,
  ⟨156, 158, 0, 18937⟩,
  ⟨158, 161, 0, 18937⟩,
  ⟨161, 165, 0, 18937⟩,
  ⟨165, 169, 0, 18937⟩,
  ⟨169, 173, 0, 18937⟩,
  ⟨173, 176, 0, 18937⟩,
  ⟨176, 180, 0, 18937⟩,
  ⟨180, 183, 0, 18937⟩,
  ⟨183, 187, 0, 18937⟩,
  ⟨187, 190, 0, 18937⟩,
  ⟨190, 194, 0, 18937⟩,
  ⟨194, 198, 0, 18937⟩,
  ⟨198, 202, 0, 18937⟩,
  ⟨202, 205, 0, 18937⟩,
  ⟨205, 209, 0, 18937⟩,
  ⟨209, 212, 0, 18937⟩,
  ⟨212, 216, 0, 18937⟩,
  ⟨216, 219, 0, 18937⟩,
  ⟨219, 223, 0, 18937⟩,
  ⟨223, 227, 0, 18937⟩,
  ⟨227, 231, 0, 18937⟩,
  ⟨231, 234, 0, 18937⟩,
  ⟨234, 238, 0, 18937⟩,
  ⟨238, 241, 0, 18937⟩,
  ⟨241, 245, 0, 18937⟩,
  ⟨245, 248, 0, 18937⟩,
  ⟨248, 252, 0, 18937⟩,
  ⟨252, 256, 0, 18937⟩,
  ⟨256, 260, 0, 18937⟩,
  ⟨260, 263, 0, 18937⟩,
  ⟨263, 267, 0, 18937⟩,
  ⟨267, 270, 0, 18937⟩,
  ⟨270, 274, 0, 18937⟩,
  ⟨147, 151, 0, 12000⟩,
  ⟨103, 104, 0, 10000⟩,
  ⟨108, 109, 0, 10000⟩,
  ⟨134, 136, 0, 10000⟩,
  ⟨141, 142, 0, 10000⟩,
  ⟨142, 144, 0, 10000⟩,
  ⟨144, 147, 0, 9468⟩,
  ⟨151, 154, 0, 9468⟩,
  ⟨60, 62, 0, 8000⟩,
  ⟨62, 64, 0, 8000⟩,
  ⟨67, 69, 0, 8000⟩,
  ⟨69, 71, 0, 8000⟩,
  ⟨74, 78, 0, 8000⟩,
  ⟨78, 82, 0, 8000⟩,
  ⟨82, 86, 0, 8000⟩,
  ⟨136, 141, 0, 6000⟩,
  ⟨89, 93, 0, 5000⟩,
  ⟨96, 100, 0, 5000⟩,
  ⟨104, 108, 0, 5000⟩,
  ⟨109, 111, 0, 5000⟩,
  ⟨111, 115, 0, 5000⟩,
  ⟨118, 122, 0, 5000⟩,
  ⟨125, 127, 0, 5000⟩,
  ⟨127, 129, 0, 5000⟩,
  ⟨132, 134, 0, 5000⟩,
  ⟨0, 3, 0, 4734⟩,
  ⟨3, 7, 0, 4734⟩,
  ⟨7, 10, 0, 4734⟩,
  ⟨10, 14, 0, 4734⟩,
  ⟨14, 17, 0, 4734⟩,
  ⟨17, 19, 0, 4734⟩,
  ⟨19, 21, 0, 4734⟩,
  ⟨21, 24, 0, 4734⟩,
  ⟨24, 28, 0, 4734⟩,
  ⟨28, 31, 0, 4734⟩,
  ⟨31, 33, 0, 4734⟩,
  ⟨38, 40, 0, 4734⟩,
  ⟨40, 42, 0, 4734⟩,
  ⟨42, 45, 0, 4734⟩,
  ⟨45, 49, 0, 4734⟩,
  ⟨49, 53, 0, 4734⟩,
  ⟨53, 57, 0, 4734⟩,
  ⟨57, 60, 0, 4734⟩,
  ⟨64, 67, 0, 4734⟩,
  ⟨71, 74, 0, 4734⟩,
  ⟨86, 89, 0, 4734⟩,
  ⟨93, 96, 0, 4734⟩,
  ⟨100, 103, 0, 4734⟩,
  ⟨115, 118, 0, 4734⟩,
  ⟨122, 125, 0, 4734⟩,
  ⟨129, 132, 0, 4734⟩,
  ⟨33, 35, 0, 2367⟩,
  ⟨35, 38, 0, 2367⟩,
  ⟨33, 35, 2367, 4734⟩,
  ⟨35, 38, 2367, 4734⟩,
  ⟨10, 12, 4734, 9468⟩,
  ⟨12, 14, 4734, 9468⟩,
  ⟨17, 19, 4734, 9468⟩,
  ⟨19, 21, 4734, 9468⟩,
  ⟨33, 35, 4734, 9468⟩,
  ⟨38, 40, 4734, 9468⟩,
  ⟨40, 42, 4734, 9468⟩,
  ⟨45, 47, 4734, 9468⟩,
  ⟨47, 49, 4734, 9468⟩,
  ⟨51, 53, 4734, 9468⟩,
  ⟨53, 55, 4734, 9468⟩,
  ⟨55, 57, 4734, 9468⟩,
  ⟨57, 60, 4734, 9468⟩,
  ⟨64, 67, 4734, 9468⟩,
  ⟨71, 74, 4734, 9468⟩,
  ⟨86, 89, 4734, 9468⟩,
  ⟨93, 96, 4734, 9468⟩,
  ⟨100, 103, 4734, 9468⟩,
  ⟨115, 118, 4734, 9468⟩,
  ⟨122, 125, 4734, 9468⟩,
  ⟨129, 132, 4734, 9468⟩,
  ⟨0, 3, 4734, 7101⟩,
  ⟨3, 5, 4734, 7101⟩,
  ⟨5, 7, 4734, 7101⟩,
  ⟨7, 10, 4734, 7101⟩,
  ⟨14, 17, 4734, 7101⟩,
  ⟨21, 24, 4734, 7101⟩,
  ⟨24, 26, 4734, 7101⟩,
  ⟨26, 28, 4734, 7101⟩,
  ⟨28, 31, 4734, 7101⟩,
  ⟨31, 33, 4734, 7101⟩,
  ⟨35, 38, 4734, 7101⟩,
  ⟨42, 45, 4734, 7101⟩,
  ⟨49, 51, 4734, 7101⟩,
  ⟨89, 93, 5000, 10000⟩,
  ⟨96, 100, 5000, 10000⟩,
  ⟨104, 108, 5000, 10000⟩,
  ⟨109, 111, 5000, 10000⟩,
  ⟨111, 115, 5000, 10000⟩,
  ⟨118, 122, 5000, 10000⟩,
  ⟨125, 127, 5000, 10000⟩,
  ⟨127, 129, 5000, 10000⟩,
  ⟨132, 134, 5000, 10000⟩,
  ⟨136, 141, 6000, 12000⟩,
  ⟨0, 3, 7101, 9468⟩,
  ⟨3, 5, 7101, 9468⟩,
  ⟨5, 7, 7101, 9468⟩,
  ⟨7, 10, 7101, 9468⟩,
  ⟨14, 17, 7101, 9468⟩,
  ⟨21, 24, 7101, 9468⟩,
  ⟨24, 26, 7101, 9468⟩,
  ⟨26, 28, 7101, 9468⟩,
  ⟨28, 31, 7101, 9468⟩,
  ⟨31, 33, 7101, 9468⟩,
  ⟨35, 38, 7101, 9468⟩,
  ⟨42, 43, 7101, 9468⟩,
  ⟨43, 45, 7101, 9468⟩,
  ⟨49, 50, 7101, 9468⟩,
  ⟨50, 51, 7101, 9468⟩,
  ⟨60, 64, 8000, 16000⟩,
  ⟨67, 71, 8000, 16000⟩,
  ⟨74, 78, 8000, 16000⟩,
  ⟨82, 86, 8000, 16000⟩,
  ⟨78, 82, 8000, 14937⟩,
  ⟨57, 60, 9468, 18937⟩,
  ⟨64, 67, 9468, 18937⟩,
  ⟨71, 74, 9468, 18937⟩,
  ⟨86, 89, 9468, 18937⟩,
  ⟨93, 96, 9468, 18937⟩,
  ⟨100, 103, 9468, 18937⟩,
  ⟨115, 118, 9468, 18937⟩,
  ⟨122, 125, 9468, 18937⟩,
  ⟨129, 132, 9468, 18937⟩,
  ⟨144, 147, 9468, 18937⟩,
  ⟨151, 154, 9468, 18937⟩,
  ⟨3, 5, 9468, 14202⟩,
  ⟨5, 7, 9468, 14202⟩,
  ⟨10, 12, 9468, 14202⟩,
  ⟨12, 14, 9468, 14202⟩,
  ⟨0, 3, 9468, 11835⟩,
  ⟨7, 10, 9468, 11835⟩,
  ⟨14, 17, 9468, 11835⟩,
  ⟨17, 19, 9468, 11835⟩,
  ⟨19, 21, 9468, 11835⟩,
  ⟨21, 24, 9468, 11835⟩,
  ⟨24, 26, 9468, 11835⟩,
  ⟨26, 28, 9468, 11835⟩,
  ⟨28, 31, 9468, 11835⟩,
  ⟨31, 33, 9468, 11835⟩,
  ⟨33, 35, 9468, 11835⟩,
  ⟨35, 36, 9468, 11835⟩,
  ⟨36, 38, 9468, 11835⟩,
  ⟨38, 39, 9468, 11835⟩,
  ⟨39, 40, 9468, 11835⟩,
  ⟨40, 41, 9468, 11835⟩,
  ⟨49, 50, 9468, 11835⟩,
  ⟨50, 51, 9468, 11835⟩,
  ⟨51, 52, 9468, 11835⟩,
  ⟨52, 53, 9468, 11835⟩,
  ⟨53, 54, 9468, 11835⟩,
  ⟨54, 55, 9468, 11835⟩,
  ⟨55, 57, 9468, 11835⟩,
  ⟨41, 42, 9468, 10651⟩,
  ⟨42, 43, 9468, 10651⟩,
  ⟨43, 44, 9468, 10651⟩,
  ⟨44, 45, 9468, 10651⟩,
  ⟨45, 46, 9468, 10651⟩,
  ⟨46, 47, 9468, 10651⟩,
  ⟨47, 48, 9468, 10651⟩,
  ⟨48, 49, 9468, 10651⟩,
  ⟨103, 104, 10000, 20000⟩,
  ⟨108, 109, 10000, 20000⟩,
  ⟨125, 127, 10000, 20000⟩,
  ⟨132, 134, 10000, 20000⟩,
  ⟨141, 142, 10000, 20000⟩,
  ⟨142, 144, 10000, 20000⟩,
  ⟨109, 111, 10000, 18937⟩,
  ⟨118, 122, 10000, 18937⟩,
  ⟨127, 129, 10000, 18937⟩,
  ⟨134, 136, 10000, 18937⟩,
  ⟨104, 108, 10000, 14937⟩,
  ⟨89, 93, 10000, 12000⟩,
  ⟨96, 100, 10000, 12000⟩,
  ⟨111, 115, 10000, 12000⟩,
  ⟨41, 42, 10651, 11835⟩,
  ⟨42, 43, 10651, 11835⟩,
  ⟨43, 44, 10651, 11835⟩,
  ⟨44, 45, 10651, 11835⟩,
  ⟨45, 46, 10651, 11835⟩,
  ⟨46, 47, 10651, 11835⟩,
  ⟨47, 48, 10651, 11835⟩,
  ⟨48, 49, 10651, 11835⟩,
  ⟨0, 3, 11835, 14202⟩,
  ⟨7, 10, 11835, 14202⟩,
  ⟨14, 17, 11835, 14202⟩,
  ⟨17, 19, 11835, 14202⟩,
  ⟨19, 21, 11835, 14202⟩,
  ⟨21, 24, 11835, 14202⟩,
  ⟨24, 26, 11835, 14202⟩,
  ⟨26, 28, 11835, 14202⟩,
  ⟨28, 31, 11835, 14202⟩,
  ⟨31, 33, 11835, 14202⟩,
  ⟨33, 35, 11835, 14202⟩,
  ⟨35, 36, 11835, 14202⟩,
  ⟨36, 37, 11835, 14202⟩,
  ⟨37, 38, 11835, 14202⟩,
  ⟨47, 48, 11835, 14202⟩,
  ⟨48, 49, 11835, 14202⟩,
  ⟨49, 50, 11835, 14202⟩,
  ⟨50, 51, 11835, 14202⟩,
  ⟨51, 53, 11835, 14202⟩,
  ⟨53, 55, 11835, 14202⟩,
  ⟨55, 57, 11835, 14202⟩,
  ⟨38, 39, 11835, 13018⟩,
  ⟨39, 40, 11835, 13018⟩,
  ⟨40, 41, 11835, 13018⟩,
  ⟨41, 42, 11835, 13018⟩,
  ⟨42, 43, 11835, 13018⟩,
  ⟨43, 44, 11835, 13018⟩,
  ⟨44, 45, 11835, 13018⟩,
  ⟨45, 46, 11835, 13018⟩,
  ⟨46, 47, 11835, 13018⟩,
  ⟨89, 93, 12000, 24000⟩,
  ⟨96, 100, 12000, 24000⟩,
  ⟨111, 115, 12000, 24000⟩,
  ⟨147, 151, 12000, 24000⟩,
  ⟨136, 141, 12000, 20000⟩,
  ⟨38, 39, 13018, 14202⟩,
  ⟨39, 40, 13018, 14202⟩,
  ⟨40, 41, 13018, 14202⟩,
  ⟨41, 42, 13018, 14202⟩,
  ⟨42, 43, 13018, 14202⟩,
  ⟨43, 44, 13018, 14202⟩,
  ⟨44, 45, 13018, 14202⟩,
  ⟨45, 46, 13018, 14202⟩,
  ⟨46, 47, 13018, 14202⟩,
  ⟨0, 3, 14202, 16569⟩,
  ⟨3, 5, 14202, 16569⟩,
  ⟨5, 7, 14202, 16569⟩,
  ⟨7, 10, 14202, 16569⟩,
  ⟨10, 12, 14202, 16569⟩,
  ⟨12, 14, 14202, 16569⟩,
  ⟨14, 17, 14202, 16569⟩,
  ⟨17, 19, 14202, 16569⟩,
  ⟨19, 21, 14202, 16569⟩,
  ⟨21, 24, 14202, 16569⟩,
  ⟨24, 26, 14202, 16569⟩,
  ⟨26, 28, 14202, 16569⟩,
  ⟨28, 31, 14202, 16569⟩,
  ⟨31, 33, 14202, 16569⟩,
  ⟨33, 34, 14202, 16569⟩,
  ⟨34, 35, 14202, 16569⟩,
  ⟨46, 47, 14202, 16569⟩,
  ⟨47, 48, 14202, 16569⟩,
  ⟨48, 49, 14202, 16569⟩,
  ⟨49, 50, 14202, 16569⟩,
  ⟨50, 51, 14202, 16569⟩,
  ⟨51, 53, 14202, 16569⟩,
  ⟨53, 55, 14202, 16569⟩,
  ⟨55, 57, 14202, 16569⟩,
  ⟨35, 36, 14202, 15385⟩,
  ⟨36, 37, 14202, 15385⟩,
  ⟨37, 38, 14202, 15385⟩,
  ⟨38, 39, 14202, 15385⟩,
  ⟨39, 40, 14202, 15385⟩,
  ⟨40, 41, 14202, 15385⟩,
  ⟨41, 42, 14202, 15385⟩,
  ⟨42, 43, 14202, 15385⟩,
  ⟨43, 44, 14202, 15385⟩,
  ⟨44, 45, 14202, 15385⟩,
  ⟨45, 46, 14202, 15385⟩,
  ⟨78, 82, 14937, 22937⟩,
  ⟨104, 108, 14937, 22937⟩,
  ⟨35, 36, 15385, 16569⟩,
  ⟨36, 37, 15385, 16569⟩,
  ⟨37, 38, 15385, 16569⟩,
  ⟨38, 39, 15385, 16569⟩,
  ⟨39, 40, 15385, 16569⟩,
  ⟨40, 41, 15385, 16569⟩,
  ⟨41, 42, 15385, 16569⟩,
  ⟨42, 43, 15385, 16569⟩,
  ⟨43, 44, 15385, 16569⟩,
  ⟨44, 45, 15385, 16569⟩,
  ⟨45, 46, 15385, 16569⟩,
  ⟨82, 86, 16000, 28000⟩,
  ⟨60, 64, 16000, 24000⟩,
  ⟨67, 71, 16000, 24000⟩,
  ⟨74, 78, 16000, 24000⟩,
  ⟨0, 3, 16569, 18937⟩,
  ⟨3, 5, 16569, 18937⟩,
  ⟨5, 7, 16569, 18937⟩,
  ⟨7, 10, 16569, 18937⟩,
  ⟨10, 12, 16569, 18937⟩,
  ⟨12, 14, 16569, 18937⟩,
  ⟨14, 17, 16569, 18937⟩,
  ⟨17, 19, 16569, 18937⟩,
  ⟨19, 21, 16569, 18937⟩,
  ⟨21, 22, 16569, 18937⟩,
  ⟨22, 24, 16569, 18937⟩,
  ⟨24, 26, 16569, 18937⟩,
  ⟨26, 28, 16569, 18937⟩,
  ⟨28, 29, 16569, 18937⟩,
  ⟨29, 31, 16569, 18937⟩,
  ⟨31, 33, 16569, 18937⟩,
  ⟨33, 35, 16569, 18937⟩,
  ⟨35, 36, 16569, 18937⟩,
  ⟨36, 37, 16569, 18937⟩,
  ⟨37, 38, 16569, 18937⟩,
  ⟨38, 39, 16569, 18937⟩,
  ⟨39, 40, 16569, 18937⟩,
  ⟨40, 41, 16569, 18937⟩,
  ⟨47, 48, 16569, 18937⟩,
  ⟨48, 49, 16569, 18937⟩,
  ⟨49, 50, 16569, 18937⟩,
  ⟨50, 51, 16569, 18937⟩,
  ⟨51, 52, 16569, 18937⟩,
  ⟨52, 53, 16569, 18937⟩,
  ⟨53, 54, 16569, 18937⟩,
  ⟨54, 55, 16569, 18937⟩,
  ⟨55, 56, 16569, 18937⟩,
  ⟨56, 57, 16569, 18937⟩,
  ⟨41, 42, 16569, 17753⟩,
  ⟨42, 43, 16569, 17753⟩,
  ⟨43, 44, 16569, 17753⟩,
  ⟨44, 45, 16569, 17753⟩,
  ⟨45, 46, 16569, 17753⟩,
  ⟨46, 47, 16569, 17753⟩,
  ⟨41, 42, 17753, 18937⟩,
  ⟨42, 43, 17753, 18937⟩,
  ⟨43, 44, 17753, 18937⟩,
  ⟨44, 45, 17753, 18937⟩,
  ⟨45, 46, 17753, 18937⟩,
  ⟨46, 47, 17753, 18937⟩,
  ⟨109, 111, 18937, 37875⟩,
  ⟨118, 122, 18937, 37875⟩,
  ⟨127, 129, 18937, 37875⟩,
  ⟨134, 136, 18937, 37875⟩,
  ⟨154, 158, 18937, 37875⟩,
  ⟨158, 161, 18937, 37875⟩,
  ⟨161, 165, 18937, 37875⟩,
  ⟨165, 169, 18937, 37875⟩,
  ⟨169, 173, 18937, 37875⟩,
  ⟨173, 180, 18937, 37875⟩,
  ⟨180, 187, 18937, 37875⟩,
  ⟨187, 194, 18937, 37875⟩,
  ⟨194, 198, 18937, 37875⟩,
  ⟨198, 202, 18937, 37875⟩,
  ⟨202, 205, 18937, 37875⟩,
  ⟨205, 209, 18937, 37875⟩,
  ⟨209, 212, 18937, 37875⟩,
  ⟨212, 216, 18937, 37875⟩,
  ⟨219, 223, 18937, 37875⟩,
  ⟨223, 227, 18937, 37875⟩,
  ⟨227, 231, 18937, 37875⟩,
  ⟨231, 234, 18937, 37875⟩,
  ⟨234, 238, 18937, 37875⟩,
  ⟨238, 241, 18937, 37875⟩,
  ⟨245, 248, 18937, 37875⟩,
  ⟨248, 252, 18937, 37875⟩,
  ⟨252, 256, 18937, 37875⟩,
  ⟨256, 260, 18937, 37875⟩,
  ⟨260, 263, 18937, 37875⟩,
  ⟨263, 267, 18937, 37875⟩,
  ⟨267, 270, 18937, 37875⟩,
  ⟨270, 274, 18937, 37875⟩,
  ⟨64, 67, 18937, 30937⟩,
  ⟨71, 74, 18937, 30937⟩,
  ⟨59, 60, 18937, 28937⟩,
  ⟨86, 89, 18937, 28406⟩,
  ⟨93, 96, 18937, 28406⟩,
  ⟨100, 103, 18937, 28406⟩,
  ⟨115, 118, 18937, 28406⟩,
  ⟨122, 125, 18937, 28406⟩,
  ⟨129, 132, 18937, 28406⟩,
  ⟨144, 147, 18937, 28406⟩,
  ⟨151, 154, 18937, 28406⟩,
  ⟨49, 53, 18937, 26937⟩,
  ⟨55, 59, 18937, 26937⟩,
  ⟨53, 55, 18937, 24406⟩,
  ⟨47, 49, 18937, 23671⟩,
  ⟨241, 245, 18937, 23671⟩,
  ⟨0, 3, 18937, 21304⟩,
  ⟨3, 5, 18937, 21304⟩,
  ⟨5, 7, 18937, 21304⟩,
  ⟨7, 10, 18937, 21304⟩,
  ⟨10, 12, 18937, 21304⟩,
  ⟨12, 14, 18937, 21304⟩,
  ⟨14, 17, 18937, 21304⟩,
  ⟨17, 19, 18937, 21304⟩,
  ⟨19, 21, 18937, 21304⟩,
  ⟨21, 24, 18937, 21304⟩,
  ⟨24, 26, 18937, 21304⟩,
  ⟨26, 28, 18937, 21304⟩,
  ⟨28, 31, 18937, 21304⟩,
  ⟨31, 33, 18937, 21304⟩,
  ⟨33, 35, 18937, 21304⟩,
  ⟨35, 38, 18937, 21304⟩,
  ⟨38, 40, 18937, 21304⟩,
  ⟨40, 41, 18937, 21304⟩,
  ⟨41, 42, 18937, 21304⟩,
  ⟨42, 43, 18937, 21304⟩,
  ⟨43, 44, 18937, 21304⟩,
  ⟨44, 45, 18937, 21304⟩,
  ⟨45, 46, 18937, 21304⟩,
  ⟨46, 47, 18937, 21304⟩,
  ⟨216, 217, 18937, 20120⟩,
  ⟨217, 219, 18937, 20120⟩,
  ⟨103, 104, 20000, 30000⟩,
  ⟨108, 109, 20000, 30000⟩,
  ⟨125, 127, 20000, 30000⟩,
  ⟨132, 134, 20000, 30000⟩,
  ⟨136, 142, 20000, 30000⟩,
  ⟨142, 144, 20000, 30000⟩,
  ⟨217, 219, 20120, 37875⟩,
  ⟨216, 217, 20120, 30120⟩,
  ⟨0, 3, 21304, 23671⟩,
  ⟨3, 5, 21304, 23671⟩,
  ⟨5, 7, 21304, 23671⟩,
  ⟨7, 10, 21304, 23671⟩,
  ⟨10, 12, 21304, 23671⟩,
  ⟨12, 14, 21304, 23671⟩,
  ⟨14, 17, 21304, 23671⟩,
  ⟨17, 19, 21304, 23671⟩,
  ⟨19, 21, 21304, 23671⟩,
  ⟨21, 24, 21304, 23671⟩,
  ⟨24, 26, 21304, 23671⟩,
  ⟨26, 28, 21304, 23671⟩,
  ⟨28, 31, 21304, 23671⟩,
  ⟨31, 33, 21304, 23671⟩,
  ⟨33, 35, 21304, 23671⟩,
  ⟨35, 36, 21304, 23671⟩,
  ⟨36, 37, 21304, 23671⟩,
  ⟨37, 38, 21304, 23671⟩,
  ⟨38, 39, 21304, 23671⟩,
  ⟨39, 40, 21304, 23671⟩,
  ⟨40, 41, 21304, 23671⟩,
  ⟨41, 42, 21304, 23671⟩,
  ⟨42, 43, 21304, 23671⟩,
  ⟨43, 44, 21304, 23671⟩,
  ⟨46, 47, 21304, 23671⟩,
  ⟨44, 45, 21304, 22487⟩,
  ⟨45, 46, 21304, 22487⟩,
  ⟨44, 45, 22487, 23671⟩,
  ⟨45, 46, 22487, 23671⟩,
  ⟨104, 108, 22937, 34937⟩,
  ⟨78, 82, 22937, 30937⟩,
  ⟨45, 47, 23671, 28406⟩,
  ⟨47, 49, 23671, 28406⟩,
  ⟨241, 243, 23671, 28406⟩,
  ⟨243, 245, 23671, 28406⟩,
  ⟨0, 3, 23671, 26038⟩,
  ⟨3, 5, 23671, 26038⟩,
  ⟨5, 7, 23671, 26038⟩,
  ⟨7, 10, 23671, 26038⟩,
  ⟨10, 12, 23671, 26038⟩,
  ⟨12, 14, 23671, 26038⟩,
  ⟨14, 17, 23671, 26038⟩,
  ⟨17, 19, 23671, 26038⟩,
  ⟨19, 21, 23671, 26038⟩,
  ⟨21, 24, 23671, 26038⟩,
  ⟨24, 26, 23671, 26038⟩,
  ⟨26, 28, 23671, 26038⟩,
  ⟨28, 31, 23671, 26038⟩,
  ⟨31, 33, 23671, 26038⟩,
  ⟨33, 35, 23671, 26038⟩,
  ⟨35, 36, 23671, 26038⟩,
  ⟨36, 38, 23671, 26038⟩,
  ⟨38, 39, 23671, 26038⟩,
  ⟨39, 40, 23671, 26038⟩,
  ⟨40, 41, 23671, 26038⟩,
  ⟨41, 42, 23671, 26038⟩,
  ⟨42, 43, 23671, 26038⟩,
  ⟨43, 44, 23671, 26038⟩,
  ⟨44, 45, 23671, 26038⟩,
  ⟨111, 115, 24000, 36000⟩,
  ⟨147, 151, 24000, 36000⟩,
  ⟨89, 93, 24000, 34000⟩,
  ⟨96, 100, 24000, 34000⟩,
  ⟨60, 64, 24000, 32000⟩,
  ⟨67, 71, 24000, 32000⟩,
  ⟨74, 78, 24000, 32000⟩,
  ⟨52, 56, 24406, 32406⟩,
  ⟨0, 3, 26038, 28406⟩,
  ⟨3, 5, 26038, 28406⟩,
  ⟨5, 7, 26038, 28406⟩,
  ⟨7, 10, 26038, 28406⟩,
  ⟨10, 12, 26038, 28406⟩,
  ⟨12, 14, 26038, 28406⟩,
  ⟨14, 17, 26038, 28406⟩,
  ⟨17, 19, 26038, 28406⟩,
  ⟨19, 21, 26038, 28406⟩,
  ⟨21, 24, 26038, 28406⟩,
  ⟨24, 26, 26038, 28406⟩,
  ⟨26, 28, 26038, 28406⟩,
  ⟨28, 31, 26038, 28406⟩,
  ⟨31, 33, 26038, 28406⟩,
  ⟨33, 35, 26038, 28406⟩,
  ⟨35, 36, 26038, 28406⟩,
  ⟨36, 37, 26038, 28406⟩,
  ⟨37, 38, 26038, 28406⟩,
  ⟨38, 39, 26038, 28406⟩,
  ⟨39, 40, 26038, 28406⟩,
  ⟨40, 41, 26038, 28406⟩,
  ⟨41, 42, 26038, 28406⟩,
  ⟨42, 43, 26038, 28406⟩,
  ⟨43, 44, 26038, 28406⟩,
  ⟨44, 45, 26038, 28406⟩,
  ⟨49, 52, 26937, 31937⟩,
  ⟨56, 59, 26937, 31937⟩,
  ⟨82, 86, 28000, 32937⟩,
  ⟨47, 49, 28406, 37875⟩,
  ⟨115, 118, 28406, 37875⟩,
  ⟨122, 125, 28406, 37875⟩,
  ⟨129, 132, 28406, 37875⟩,
  ⟨144, 147, 28406, 37875⟩,
  ⟨151, 154, 28406, 37875⟩,
  ⟨43, 45, 28406, 33140⟩,
  ⟨45, 47, 28406, 33140⟩,
  ⟨86, 89, 28406, 33140⟩,
  ⟨93, 96, 28406, 33140⟩,
  ⟨100, 103, 28406, 33140⟩,
  ⟨0, 3, 28406, 30773⟩,
  ⟨3, 5, 28406, 30773⟩,
  ⟨5, 7, 28406, 30773⟩,
  ⟨7, 10, 28406, 30773⟩,
  ⟨10, 12, 28406, 30773⟩,
  ⟨12, 14, 28406, 30773⟩,
  ⟨14, 17, 28406, 30773⟩,
  ⟨17, 19, 28406, 30773⟩,
  ⟨19, 21, 28406, 30773⟩,
  ⟨21, 24, 28406, 30773⟩,
  ⟨24, 26, 28406, 30773⟩,
  ⟨26, 28, 28406, 30773⟩,
  ⟨28, 31, 28406, 30773⟩,
  ⟨31, 33, 28406, 30773⟩,
  ⟨33, 35, 28406, 30773⟩,
  ⟨35, 36, 28406, 30773⟩,
  ⟨36, 38, 28406, 30773⟩,
  ⟨38, 40, 28406, 30773⟩,
  ⟨40, 41, 28406, 30773⟩,
  ⟨41, 42, 28406, 30773⟩,
  ⟨42, 43, 28406, 30773⟩,
  ⟨241, 243, 28406, 29589⟩,
  ⟨243, 245, 28406, 29589⟩,
  ⟨59, 60, 28937, 33406⟩,
  ⟨241, 245, 29589, 37875⟩,
  ⟨103, 104, 30000, 37875⟩,
  ⟨108, 109, 30000, 37875⟩,
  ⟨125, 127, 30000, 37875⟩,
  ⟨132, 134, 30000, 37875⟩,
  ⟨136, 141, 30000, 37875⟩,
  ⟨141, 142, 30000, 37875⟩,
  ⟨142, 144, 30000, 37875⟩,
  ⟨216, 217, 30120, 37875⟩,
  ⟨0, 3, 30773, 33140⟩,
  ⟨3, 5, 30773, 33140⟩,
  ⟨5, 7, 30773, 33140⟩,
  ⟨7, 10, 30773, 33140⟩,
  ⟨10, 12, 30773, 33140⟩,
  ⟨12, 14, 30773, 33140⟩,
  ⟨14, 17, 30773, 33140⟩,
  ⟨17, 19, 30773, 33140⟩,
  ⟨19, 21, 30773, 33140⟩,
  ⟨21, 24, 30773, 33140⟩,
  ⟨24, 26, 30773, 33140⟩,
  ⟨26, 28, 30773, 33140⟩,
  ⟨28, 31, 30773, 33140⟩,
  ⟨31, 33, 30773, 33140⟩,
  ⟨33, 35, 30773, 33140⟩,
  ⟨35, 38, 30773, 33140⟩,
  ⟨38, 40, 30773, 33140⟩,
  ⟨40, 41, 30773, 33140⟩,
  ⟨41, 42, 30773, 33140⟩,
  ⟨42, 43, 30773, 31956⟩,
  ⟨66, 67, 30937, 34406⟩,
  ⟨79, 80, 30937, 34406⟩,
  ⟨80, 81, 30937, 34406⟩,
  ⟨81, 82, 30937, 34406⟩,
  ⟨64, 65, 30937, 32671⟩,
  ⟨65, 66, 30937, 32671⟩,
  ⟨71, 72, 30937, 32671⟩,
  ⟨72, 73, 30937, 32671⟩,
  ⟨73, 74, 30937, 32671⟩,
  ⟨78, 79, 30937, 32671⟩,
  ⟨50, 52, 31937, 36937⟩,
  ⟨57, 59, 31937, 36937⟩,
  ⟨49, 50, 31937, 34437⟩,
  ⟨56, 57, 31937, 34437⟩,
  ⟨42, 43, 31956, 33140⟩,
  ⟨60, 62, 32000, 37875⟩,
  ⟨62, 64, 32000, 37875⟩,
  ⟨67, 68, 32000, 34937⟩,
  ⟨68, 69, 32000, 34937⟩,
  ⟨69, 70, 32000, 34937⟩,
  ⟨70, 71, 32000, 34937⟩,
  ⟨74, 75, 32000, 34937⟩,
  ⟨75, 76, 32000, 34937⟩,
  ⟨76, 77, 32000, 34937⟩,
  ⟨77, 78, 32000, 34937⟩,
  ⟨52, 54, 32406, 37875⟩,
  ⟨54, 56, 32406, 37875⟩,
  ⟨64, 65, 32671, 34406⟩,
  ⟨65, 66, 32671, 34406⟩,
  ⟨71, 72, 32671, 34406⟩,
  ⟨72, 73, 32671, 34406⟩,
  ⟨73, 74, 32671, 34406⟩,
  ⟨78, 79, 32671, 34406⟩,
  ⟨82, 83, 32937, 35406⟩,
  ⟨83, 84, 32937, 35406⟩,
  ⟨84, 85, 32937, 35406⟩,
  ⟨85, 86, 32937, 35406⟩,
  ⟨43, 45, 33140, 37875⟩,
  ⟨45, 47, 33140, 37875⟩,
  ⟨0, 3, 33140, 35507⟩,
  ⟨3, 5, 33140, 35507⟩,
  ⟨5, 7, 33140, 35507⟩,
  ⟨7, 10, 33140, 35507⟩,
  ⟨10, 12, 33140, 35507⟩,
  ⟨12, 14, 33140, 35507⟩,
  ⟨14, 17, 33140, 35507⟩,
  ⟨17, 19, 33140, 35507⟩,
  ⟨19, 21, 33140, 35507⟩,
  ⟨21, 22, 33140, 35507⟩,
  ⟨22, 24, 33140, 35507⟩,
  ⟨24, 26, 33140, 35507⟩,
  ⟨26, 28, 33140, 35507⟩,
  ⟨28, 29, 33140, 35507⟩,
  ⟨29, 31, 33140, 35507⟩,
  ⟨31, 33, 33140, 35507⟩,
  ⟨33, 35, 33140, 35507⟩,
  ⟨35, 36, 33140, 35507⟩,
  ⟨36, 38, 33140, 35507⟩,
  ⟨38, 40, 33140, 35507⟩,
  ⟨40, 41, 33140, 35507⟩,
  ⟨41, 42, 33140, 35507⟩,
  ⟨86, 87, 33140, 35507⟩,
  ⟨87, 88, 33140, 35507⟩,
  ⟨88, 89, 33140, 35507⟩,
  ⟨93, 94, 33140, 35507⟩,
  ⟨94, 95, 33140, 35507⟩,
  ⟨95, 96, 33140, 35507⟩,
  ⟨100, 101, 33140, 35507⟩,
  ⟨101, 102, 33140, 35507⟩,
  ⟨102, 103, 33140, 35507⟩,
  ⟨42, 43, 33140, 34323⟩,
  ⟨59, 60, 33406, 35640⟩,
  ⟨91, 92, 34000, 37875⟩,
  ⟨92, 93, 34000, 37875⟩,
  ⟨89, 90, 34000, 35937⟩,
  ⟨90, 91, 34000, 35937⟩,
  ⟨96, 97, 34000, 35937⟩,
  ⟨97, 98, 34000, 35937⟩,
  ⟨98, 99, 34000, 35937⟩,
  ⟨99, 100, 34000, 35937⟩,
  ⟨42, 43, 34323, 34915⟩,
  ⟨65, 66, 34406, 37875⟩,
  ⟨66, 67, 34406, 37875⟩,
  ⟨73, 74, 34406, 37875⟩,
  ⟨78, 79, 34406, 37875⟩,
  ⟨79, 80, 34406, 37875⟩,
  ⟨80, 81, 34406, 37875⟩,
  ⟨81, 82, 34406, 37875⟩,
  ⟨64, 65, 34406, 36140⟩,
  ⟨71, 72, 34406, 36140⟩,
  ⟨72, 73, 34406, 36140⟩,
  ⟨49, 50, 34437, 36937⟩,
  ⟨56, 57, 34437, 36937⟩,
  ⟨42, 43, 34915, 35211⟩,
  ⟨67, 68, 34937, 37875⟩,
  ⟨68, 69, 34937, 37875⟩,
  ⟨69, 70, 34937, 37875⟩,
  ⟨70, 71, 34937, 37875⟩,
  ⟨74, 75, 34937, 37875⟩,
  ⟨75, 76, 34937, 37875⟩,
  ⟨76, 77, 34937, 37875⟩,
  ⟨77, 78, 34937, 37875⟩,
  ⟨104, 105, 34937, 37875⟩,
  ⟨105, 106, 34937, 37875⟩,
  ⟨106, 107, 34937, 37875⟩,
  ⟨107, 108, 34937, 37875⟩,
  ⟨42, 43, 35211, 35248⟩,
  ⟨42, 43, 35248, 35257⟩,
  ⟨42, 43, 35257, 35259⟩,
  ⟨42, 43, 35259, 35290⟩,
  ⟨42, 43, 35290, 37875⟩,
  ⟨82, 83, 35406, 37875⟩,
  ⟨83, 84, 35406, 37875⟩,
  ⟨84, 85, 35406, 37875⟩,
  ⟨85, 86, 35406, 37875⟩,
  ⟨0, 3, 35507, 37875⟩,
  ⟨3, 5, 35507, 37875⟩,
  ⟨5, 7, 35507, 37875⟩,
  ⟨7, 10, 35507, 37875⟩,
  ⟨10, 12, 35507, 37875⟩,
  ⟨12, 14, 35507, 37875⟩,
  ⟨14, 17, 35507, 37875⟩,
  ⟨17, 19, 35507, 37875⟩,
  ⟨19, 21, 35507, 37875⟩,
  ⟨21, 24, 35507, 37875⟩,
  ⟨24, 26, 35507, 37875⟩,
  ⟨26, 28, 35507, 37875⟩,
  ⟨28, 31, 35507, 37875⟩,
  ⟨31, 33, 35507, 37875⟩,
  ⟨33, 35, 35507, 37875⟩,
  ⟨35, 38, 35507, 37875⟩,
  ⟨38, 40, 35507, 37875⟩,
  ⟨40, 42, 35507, 37875⟩,
  ⟨86, 87, 35507, 37875⟩,
  ⟨87, 88, 35507, 37875⟩,
  ⟨88, 89, 35507, 37875⟩,
  ⟨93, 94, 35507, 37875⟩,
  ⟨94, 95, 35507, 37875⟩,
  ⟨95, 96, 35507, 37875⟩,
  ⟨100, 101, 35507, 37875⟩,
  ⟨101, 102, 35507, 37875⟩,
  ⟨102, 103, 35507, 37875⟩,
  ⟨59, 60, 35640, 37875⟩,
  ⟨89, 90, 35937, 37875⟩,
  ⟨90, 91, 35937, 37875⟩,
  ⟨96, 97, 35937, 37875⟩,
  ⟨97, 98, 35937, 37875⟩,
  ⟨98, 99, 35937, 37875⟩,
  ⟨99, 100, 35937, 37875⟩,
  ⟨111, 112, 36000, 37875⟩,
  ⟨112, 113, 36000, 37875⟩,
  ⟨113, 114, 36000, 37875⟩,
  ⟨114, 115, 36000, 37875⟩,
  ⟨147, 151, 36000, 37875⟩,
  ⟨64, 65, 36140, 37875⟩,
  ⟨71, 72, 36140, 37875⟩,
  ⟨72, 73, 36140, 37875⟩,
  ⟨49, 50, 36937, 37875⟩,
  ⟨50, 52, 36937, 37875⟩,
  ⟨56, 57, 36937, 37875⟩,
  ⟨57, 59, 36937, 37875⟩
]

private theorem strip0 : Covers rects 0 3 37875 :=
  covers_strip rects 0 3 37875 (by decide) (by decide)

private theorem strip1 : Covers rects 3 5 37875 :=
  covers_strip rects 3 5 37875 (by decide) (by decide)

private theorem strip2 : Covers rects 5 7 37875 :=
  covers_strip rects 5 7 37875 (by decide) (by decide)

private theorem strip3 : Covers rects 7 10 37875 :=
  covers_strip rects 7 10 37875 (by decide) (by decide)

private theorem strip4 : Covers rects 10 12 37875 :=
  covers_strip rects 10 12 37875 (by decide) (by decide)

private theorem strip5 : Covers rects 12 14 37875 :=
  covers_strip rects 12 14 37875 (by decide) (by decide)

private theorem strip6 : Covers rects 14 17 37875 :=
  covers_strip rects 14 17 37875 (by decide) (by decide)

private theorem strip7 : Covers rects 17 19 37875 :=
  covers_strip rects 17 19 37875 (by decide) (by decide)

private theorem strip8 : Covers rects 19 21 37875 :=
  covers_strip rects 19 21 37875 (by decide) (by decide)

private theorem strip9 : Covers rects 21 22 37875 :=
  covers_strip rects 21 22 37875 (by decide) (by decide)

private theorem strip10 : Covers rects 22 24 37875 :=
  covers_strip rects 22 24 37875 (by decide) (by decide)

private theorem strip11 : Covers rects 24 26 37875 :=
  covers_strip rects 24 26 37875 (by decide) (by decide)

private theorem strip12 : Covers rects 26 28 37875 :=
  covers_strip rects 26 28 37875 (by decide) (by decide)

private theorem strip13 : Covers rects 28 29 37875 :=
  covers_strip rects 28 29 37875 (by decide) (by decide)

private theorem strip14 : Covers rects 29 31 37875 :=
  covers_strip rects 29 31 37875 (by decide) (by decide)

private theorem strip15 : Covers rects 31 33 37875 :=
  covers_strip rects 31 33 37875 (by decide) (by decide)

private theorem strip16 : Covers rects 33 34 37875 :=
  covers_strip rects 33 34 37875 (by decide) (by decide)

private theorem strip17 : Covers rects 34 35 37875 :=
  covers_strip rects 34 35 37875 (by decide) (by decide)

private theorem strip18 : Covers rects 35 36 37875 :=
  covers_strip rects 35 36 37875 (by decide) (by decide)

private theorem strip19 : Covers rects 36 37 37875 :=
  covers_strip rects 36 37 37875 (by decide) (by decide)

private theorem strip20 : Covers rects 37 38 37875 :=
  covers_strip rects 37 38 37875 (by decide) (by decide)

private theorem strip21 : Covers rects 38 39 37875 :=
  covers_strip rects 38 39 37875 (by decide) (by decide)

private theorem strip22 : Covers rects 39 40 37875 :=
  covers_strip rects 39 40 37875 (by decide) (by decide)

private theorem strip23 : Covers rects 40 41 37875 :=
  covers_strip rects 40 41 37875 (by decide) (by decide)

private theorem strip24 : Covers rects 41 42 37875 :=
  covers_strip rects 41 42 37875 (by decide) (by decide)

private theorem strip25 : Covers rects 42 43 37875 :=
  covers_strip rects 42 43 37875 (by decide) (by decide)

private theorem strip26 : Covers rects 43 44 37875 :=
  covers_strip rects 43 44 37875 (by decide) (by decide)

private theorem strip27 : Covers rects 44 45 37875 :=
  covers_strip rects 44 45 37875 (by decide) (by decide)

private theorem strip28 : Covers rects 45 46 37875 :=
  covers_strip rects 45 46 37875 (by decide) (by decide)

private theorem strip29 : Covers rects 46 47 37875 :=
  covers_strip rects 46 47 37875 (by decide) (by decide)

private theorem strip30 : Covers rects 47 48 37875 :=
  covers_strip rects 47 48 37875 (by decide) (by decide)

private theorem strip31 : Covers rects 48 49 37875 :=
  covers_strip rects 48 49 37875 (by decide) (by decide)

private theorem strip32 : Covers rects 49 50 37875 :=
  covers_strip rects 49 50 37875 (by decide) (by decide)

private theorem strip33 : Covers rects 50 51 37875 :=
  covers_strip rects 50 51 37875 (by decide) (by decide)

private theorem strip34 : Covers rects 51 52 37875 :=
  covers_strip rects 51 52 37875 (by decide) (by decide)

private theorem strip35 : Covers rects 52 53 37875 :=
  covers_strip rects 52 53 37875 (by decide) (by decide)

private theorem strip36 : Covers rects 53 54 37875 :=
  covers_strip rects 53 54 37875 (by decide) (by decide)

private theorem strip37 : Covers rects 54 55 37875 :=
  covers_strip rects 54 55 37875 (by decide) (by decide)

private theorem strip38 : Covers rects 55 56 37875 :=
  covers_strip rects 55 56 37875 (by decide) (by decide)

private theorem strip39 : Covers rects 56 57 37875 :=
  covers_strip rects 56 57 37875 (by decide) (by decide)

private theorem strip40 : Covers rects 57 59 37875 :=
  covers_strip rects 57 59 37875 (by decide) (by decide)

private theorem strip41 : Covers rects 59 60 37875 :=
  covers_strip rects 59 60 37875 (by decide) (by decide)

private theorem strip42 : Covers rects 60 62 37875 :=
  covers_strip rects 60 62 37875 (by decide) (by decide)

private theorem strip43 : Covers rects 62 64 37875 :=
  covers_strip rects 62 64 37875 (by decide) (by decide)

private theorem strip44 : Covers rects 64 65 37875 :=
  covers_strip rects 64 65 37875 (by decide) (by decide)

private theorem strip45 : Covers rects 65 66 37875 :=
  covers_strip rects 65 66 37875 (by decide) (by decide)

private theorem strip46 : Covers rects 66 67 37875 :=
  covers_strip rects 66 67 37875 (by decide) (by decide)

private theorem strip47 : Covers rects 67 68 37875 :=
  covers_strip rects 67 68 37875 (by decide) (by decide)

private theorem strip48 : Covers rects 68 69 37875 :=
  covers_strip rects 68 69 37875 (by decide) (by decide)

private theorem strip49 : Covers rects 69 70 37875 :=
  covers_strip rects 69 70 37875 (by decide) (by decide)

private theorem strip50 : Covers rects 70 71 37875 :=
  covers_strip rects 70 71 37875 (by decide) (by decide)

private theorem strip51 : Covers rects 71 72 37875 :=
  covers_strip rects 71 72 37875 (by decide) (by decide)

private theorem strip52 : Covers rects 72 73 37875 :=
  covers_strip rects 72 73 37875 (by decide) (by decide)

private theorem strip53 : Covers rects 73 74 37875 :=
  covers_strip rects 73 74 37875 (by decide) (by decide)

private theorem strip54 : Covers rects 74 75 37875 :=
  covers_strip rects 74 75 37875 (by decide) (by decide)

private theorem strip55 : Covers rects 75 76 37875 :=
  covers_strip rects 75 76 37875 (by decide) (by decide)

private theorem strip56 : Covers rects 76 77 37875 :=
  covers_strip rects 76 77 37875 (by decide) (by decide)

private theorem strip57 : Covers rects 77 78 37875 :=
  covers_strip rects 77 78 37875 (by decide) (by decide)

private theorem strip58 : Covers rects 78 79 37875 :=
  covers_strip rects 78 79 37875 (by decide) (by decide)

private theorem strip59 : Covers rects 79 80 37875 :=
  covers_strip rects 79 80 37875 (by decide) (by decide)

private theorem strip60 : Covers rects 80 81 37875 :=
  covers_strip rects 80 81 37875 (by decide) (by decide)

private theorem strip61 : Covers rects 81 82 37875 :=
  covers_strip rects 81 82 37875 (by decide) (by decide)

private theorem strip62 : Covers rects 82 83 37875 :=
  covers_strip rects 82 83 37875 (by decide) (by decide)

private theorem strip63 : Covers rects 83 84 37875 :=
  covers_strip rects 83 84 37875 (by decide) (by decide)

private theorem strip64 : Covers rects 84 85 37875 :=
  covers_strip rects 84 85 37875 (by decide) (by decide)

private theorem strip65 : Covers rects 85 86 37875 :=
  covers_strip rects 85 86 37875 (by decide) (by decide)

private theorem strip66 : Covers rects 86 87 37875 :=
  covers_strip rects 86 87 37875 (by decide) (by decide)

private theorem strip67 : Covers rects 87 88 37875 :=
  covers_strip rects 87 88 37875 (by decide) (by decide)

private theorem strip68 : Covers rects 88 89 37875 :=
  covers_strip rects 88 89 37875 (by decide) (by decide)

private theorem strip69 : Covers rects 89 90 37875 :=
  covers_strip rects 89 90 37875 (by decide) (by decide)

private theorem strip70 : Covers rects 90 91 37875 :=
  covers_strip rects 90 91 37875 (by decide) (by decide)

private theorem strip71 : Covers rects 91 92 37875 :=
  covers_strip rects 91 92 37875 (by decide) (by decide)

private theorem strip72 : Covers rects 92 93 37875 :=
  covers_strip rects 92 93 37875 (by decide) (by decide)

private theorem strip73 : Covers rects 93 94 37875 :=
  covers_strip rects 93 94 37875 (by decide) (by decide)

private theorem strip74 : Covers rects 94 95 37875 :=
  covers_strip rects 94 95 37875 (by decide) (by decide)

private theorem strip75 : Covers rects 95 96 37875 :=
  covers_strip rects 95 96 37875 (by decide) (by decide)

private theorem strip76 : Covers rects 96 97 37875 :=
  covers_strip rects 96 97 37875 (by decide) (by decide)

private theorem strip77 : Covers rects 97 98 37875 :=
  covers_strip rects 97 98 37875 (by decide) (by decide)

private theorem strip78 : Covers rects 98 99 37875 :=
  covers_strip rects 98 99 37875 (by decide) (by decide)

private theorem strip79 : Covers rects 99 100 37875 :=
  covers_strip rects 99 100 37875 (by decide) (by decide)

private theorem strip80 : Covers rects 100 101 37875 :=
  covers_strip rects 100 101 37875 (by decide) (by decide)

private theorem strip81 : Covers rects 101 102 37875 :=
  covers_strip rects 101 102 37875 (by decide) (by decide)

private theorem strip82 : Covers rects 102 103 37875 :=
  covers_strip rects 102 103 37875 (by decide) (by decide)

private theorem strip83 : Covers rects 103 104 37875 :=
  covers_strip rects 103 104 37875 (by decide) (by decide)

private theorem strip84 : Covers rects 104 105 37875 :=
  covers_strip rects 104 105 37875 (by decide) (by decide)

private theorem strip85 : Covers rects 105 106 37875 :=
  covers_strip rects 105 106 37875 (by decide) (by decide)

private theorem strip86 : Covers rects 106 107 37875 :=
  covers_strip rects 106 107 37875 (by decide) (by decide)

private theorem strip87 : Covers rects 107 108 37875 :=
  covers_strip rects 107 108 37875 (by decide) (by decide)

private theorem strip88 : Covers rects 108 109 37875 :=
  covers_strip rects 108 109 37875 (by decide) (by decide)

private theorem strip89 : Covers rects 109 111 37875 :=
  covers_strip rects 109 111 37875 (by decide) (by decide)

private theorem strip90 : Covers rects 111 112 37875 :=
  covers_strip rects 111 112 37875 (by decide) (by decide)

private theorem strip91 : Covers rects 112 113 37875 :=
  covers_strip rects 112 113 37875 (by decide) (by decide)

private theorem strip92 : Covers rects 113 114 37875 :=
  covers_strip rects 113 114 37875 (by decide) (by decide)

private theorem strip93 : Covers rects 114 115 37875 :=
  covers_strip rects 114 115 37875 (by decide) (by decide)

private theorem strip94 : Covers rects 115 118 37875 :=
  covers_strip rects 115 118 37875 (by decide) (by decide)

private theorem strip95 : Covers rects 118 122 37875 :=
  covers_strip rects 118 122 37875 (by decide) (by decide)

private theorem strip96 : Covers rects 122 125 37875 :=
  covers_strip rects 122 125 37875 (by decide) (by decide)

private theorem strip97 : Covers rects 125 127 37875 :=
  covers_strip rects 125 127 37875 (by decide) (by decide)

private theorem strip98 : Covers rects 127 129 37875 :=
  covers_strip rects 127 129 37875 (by decide) (by decide)

private theorem strip99 : Covers rects 129 132 37875 :=
  covers_strip rects 129 132 37875 (by decide) (by decide)

private theorem strip100 : Covers rects 132 134 37875 :=
  covers_strip rects 132 134 37875 (by decide) (by decide)

private theorem strip101 : Covers rects 134 136 37875 :=
  covers_strip rects 134 136 37875 (by decide) (by decide)

private theorem strip102 : Covers rects 136 141 37875 :=
  covers_strip rects 136 141 37875 (by decide) (by decide)

private theorem strip103 : Covers rects 141 142 37875 :=
  covers_strip rects 141 142 37875 (by decide) (by decide)

private theorem strip104 : Covers rects 142 144 37875 :=
  covers_strip rects 142 144 37875 (by decide) (by decide)

private theorem strip105 : Covers rects 144 147 37875 :=
  covers_strip rects 144 147 37875 (by decide) (by decide)

private theorem strip106 : Covers rects 147 151 37875 :=
  covers_strip rects 147 151 37875 (by decide) (by decide)

private theorem strip107 : Covers rects 151 154 37875 :=
  covers_strip rects 151 154 37875 (by decide) (by decide)

private theorem strip108 : Covers rects 154 156 37875 :=
  covers_strip rects 154 156 37875 (by decide) (by decide)

private theorem strip109 : Covers rects 156 158 37875 :=
  covers_strip rects 156 158 37875 (by decide) (by decide)

private theorem strip110 : Covers rects 158 161 37875 :=
  covers_strip rects 158 161 37875 (by decide) (by decide)

private theorem strip111 : Covers rects 161 165 37875 :=
  covers_strip rects 161 165 37875 (by decide) (by decide)

private theorem strip112 : Covers rects 165 169 37875 :=
  covers_strip rects 165 169 37875 (by decide) (by decide)

private theorem strip113 : Covers rects 169 173 37875 :=
  covers_strip rects 169 173 37875 (by decide) (by decide)

private theorem strip114 : Covers rects 173 176 37875 :=
  covers_strip rects 173 176 37875 (by decide) (by decide)

private theorem strip115 : Covers rects 176 180 37875 :=
  covers_strip rects 176 180 37875 (by decide) (by decide)

private theorem strip116 : Covers rects 180 183 37875 :=
  covers_strip rects 180 183 37875 (by decide) (by decide)

private theorem strip117 : Covers rects 183 187 37875 :=
  covers_strip rects 183 187 37875 (by decide) (by decide)

private theorem strip118 : Covers rects 187 190 37875 :=
  covers_strip rects 187 190 37875 (by decide) (by decide)

private theorem strip119 : Covers rects 190 194 37875 :=
  covers_strip rects 190 194 37875 (by decide) (by decide)

private theorem strip120 : Covers rects 194 198 37875 :=
  covers_strip rects 194 198 37875 (by decide) (by decide)

private theorem strip121 : Covers rects 198 202 37875 :=
  covers_strip rects 198 202 37875 (by decide) (by decide)

private theorem strip122 : Covers rects 202 205 37875 :=
  covers_strip rects 202 205 37875 (by decide) (by decide)

private theorem strip123 : Covers rects 205 209 37875 :=
  covers_strip rects 205 209 37875 (by decide) (by decide)

private theorem strip124 : Covers rects 209 212 37875 :=
  covers_strip rects 209 212 37875 (by decide) (by decide)

private theorem strip125 : Covers rects 212 216 37875 :=
  covers_strip rects 212 216 37875 (by decide) (by decide)

private theorem strip126 : Covers rects 216 217 37875 :=
  covers_strip rects 216 217 37875 (by decide) (by decide)

private theorem strip127 : Covers rects 217 219 37875 :=
  covers_strip rects 217 219 37875 (by decide) (by decide)

private theorem strip128 : Covers rects 219 223 37875 :=
  covers_strip rects 219 223 37875 (by decide) (by decide)

private theorem strip129 : Covers rects 223 227 37875 :=
  covers_strip rects 223 227 37875 (by decide) (by decide)

private theorem strip130 : Covers rects 227 231 37875 :=
  covers_strip rects 227 231 37875 (by decide) (by decide)

private theorem strip131 : Covers rects 231 234 37875 :=
  covers_strip rects 231 234 37875 (by decide) (by decide)

private theorem strip132 : Covers rects 234 238 37875 :=
  covers_strip rects 234 238 37875 (by decide) (by decide)

private theorem strip133 : Covers rects 238 241 37875 :=
  covers_strip rects 238 241 37875 (by decide) (by decide)

private theorem strip134 : Covers rects 241 243 37875 :=
  covers_strip rects 241 243 37875 (by decide) (by decide)

private theorem strip135 : Covers rects 243 245 37875 :=
  covers_strip rects 243 245 37875 (by decide) (by decide)

private theorem strip136 : Covers rects 245 248 37875 :=
  covers_strip rects 245 248 37875 (by decide) (by decide)

private theorem strip137 : Covers rects 248 252 37875 :=
  covers_strip rects 248 252 37875 (by decide) (by decide)

private theorem strip138 : Covers rects 252 256 37875 :=
  covers_strip rects 252 256 37875 (by decide) (by decide)

private theorem strip139 : Covers rects 256 260 37875 :=
  covers_strip rects 256 260 37875 (by decide) (by decide)

private theorem strip140 : Covers rects 260 263 37875 :=
  covers_strip rects 260 263 37875 (by decide) (by decide)

private theorem strip141 : Covers rects 263 267 37875 :=
  covers_strip rects 263 267 37875 (by decide) (by decide)

private theorem strip142 : Covers rects 267 270 37875 :=
  covers_strip rects 267 270 37875 (by decide) (by decide)

private theorem strip143 : Covers rects 270 274 37875 :=
  covers_strip rects 270 274 37875 (by decide) (by decide)

private theorem strip144 : Covers rects 274 281 37875 :=
  covers_strip rects 274 281 37875 (by decide) (by decide)

private theorem strip145 : Covers rects 281 289 37875 :=
  covers_strip rects 281 289 37875 (by decide) (by decide)

private theorem strip146 : Covers rects 289 296 37875 :=
  covers_strip rects 289 296 37875 (by decide) (by decide)

private theorem strip147 : Covers rects 296 303 37875 :=
  covers_strip rects 296 303 37875 (by decide) (by decide)

private theorem strip148 : Covers rects 303 318 37875 :=
  covers_strip rects 303 318 37875 (by decide) (by decide)

private theorem strip149 : Covers rects 318 332 37875 :=
  covers_strip rects 318 332 37875 (by decide) (by decide)

private theorem strip150 : Covers rects 332 347 37875 :=
  covers_strip rects 332 347 37875 (by decide) (by decide)

private theorem strip151 : Covers rects 347 376 37875 :=
  covers_strip rects 347 376 37875 (by decide) (by decide)

private theorem strip152 : Covers rects 376 405 37875 :=
  covers_strip rects 376 405 37875 (by decide) (by decide)

private theorem strip153 : Covers rects 405 434 37875 :=
  covers_strip rects 405 434 37875 (by decide) (by decide)

private theorem strip154 : Covers rects 434 463 37875 :=
  covers_strip rects 434 463 37875 (by decide) (by decide)

private theorem strip155 : Covers rects 463 521 37875 :=
  covers_strip rects 463 521 37875 (by decide) (by decide)

private theorem strip156 : Covers rects 521 579 37875 :=
  covers_strip rects 521 579 37875 (by decide) (by decide)

private theorem strip157 : Covers rects 579 637 37875 :=
  covers_strip rects 579 637 37875 (by decide) (by decide)

private theorem strip158 : Covers rects 637 695 37875 :=
  covers_strip rects 637 695 37875 (by decide) (by decide)

private theorem strip159 : Covers rects 695 753 37875 :=
  covers_strip rects 695 753 37875 (by decide) (by decide)

private theorem strip160 : Covers rects 753 811 37875 :=
  covers_strip rects 753 811 37875 (by decide) (by decide)

private theorem strip161 : Covers rects 811 869 37875 :=
  covers_strip rects 811 869 37875 (by decide) (by decide)

private theorem strip162 : Covers rects 869 898 37875 :=
  covers_strip rects 869 898 37875 (by decide) (by decide)

private theorem strip163 : Covers rects 898 912 37875 :=
  covers_strip rects 898 912 37875 (by decide) (by decide)

private theorem strip164 : Covers rects 912 919 37875 :=
  covers_strip rects 912 919 37875 (by decide) (by decide)

private theorem strip165 : Covers rects 919 927 37875 :=
  covers_strip rects 919 927 37875 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 37875 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 (covers_join strip3 strip4))) (covers_join (covers_join strip5 strip6) (covers_join strip7 (covers_join strip8 strip9)))) (covers_join (covers_join (covers_join strip10 strip11) (covers_join strip12 (covers_join strip13 strip14))) (covers_join (covers_join strip15 strip16) (covers_join strip17 (covers_join strip18 strip19))))) (covers_join (covers_join (covers_join (covers_join strip20 strip21) (covers_join strip22 (covers_join strip23 strip24))) (covers_join (covers_join strip25 strip26) (covers_join strip27 (covers_join strip28 strip29)))) (covers_join (covers_join (covers_join strip30 strip31) (covers_join strip32 (covers_join strip33 strip34))) (covers_join (covers_join strip35 (covers_join strip36 strip37)) (covers_join strip38 (covers_join strip39 strip40)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip41 strip42) (covers_join strip43 (covers_join strip44 strip45))) (covers_join (covers_join strip46 strip47) (covers_join strip48 (covers_join strip49 strip50)))) (covers_join (covers_join (covers_join strip51 strip52) (covers_join strip53 (covers_join strip54 strip55))) (covers_join (covers_join strip56 (covers_join strip57 strip58)) (covers_join strip59 (covers_join strip60 strip61))))) (covers_join (covers_join (covers_join (covers_join strip62 strip63) (covers_join strip64 (covers_join strip65 strip66))) (covers_join (covers_join strip67 strip68) (covers_join strip69 (covers_join strip70 strip71)))) (covers_join (covers_join (covers_join strip72 strip73) (covers_join strip74 (covers_join strip75 strip76))) (covers_join (covers_join strip77 (covers_join strip78 strip79)) (covers_join strip80 (covers_join strip81 strip82))))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip83 strip84) (covers_join strip85 (covers_join strip86 strip87))) (covers_join (covers_join strip88 strip89) (covers_join strip90 (covers_join strip91 strip92)))) (covers_join (covers_join (covers_join strip93 strip94) (covers_join strip95 (covers_join strip96 strip97))) (covers_join (covers_join strip98 strip99) (covers_join strip100 (covers_join strip101 strip102))))) (covers_join (covers_join (covers_join (covers_join strip103 strip104) (covers_join strip105 (covers_join strip106 strip107))) (covers_join (covers_join strip108 strip109) (covers_join strip110 (covers_join strip111 strip112)))) (covers_join (covers_join (covers_join strip113 strip114) (covers_join strip115 (covers_join strip116 strip117))) (covers_join (covers_join strip118 (covers_join strip119 strip120)) (covers_join strip121 (covers_join strip122 strip123)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip124 strip125) (covers_join strip126 (covers_join strip127 strip128))) (covers_join (covers_join strip129 strip130) (covers_join strip131 (covers_join strip132 strip133)))) (covers_join (covers_join (covers_join strip134 strip135) (covers_join strip136 (covers_join strip137 strip138))) (covers_join (covers_join strip139 (covers_join strip140 strip141)) (covers_join strip142 (covers_join strip143 strip144))))) (covers_join (covers_join (covers_join (covers_join strip145 strip146) (covers_join strip147 (covers_join strip148 strip149))) (covers_join (covers_join strip150 strip151) (covers_join strip152 (covers_join strip153 strip154)))) (covers_join (covers_join (covers_join strip155 strip156) (covers_join strip157 (covers_join strip158 strip159))) (covers_join (covers_join strip160 (covers_join strip161 strip162)) (covers_join strip163 (covers_join strip164 strip165))))))))
end Landau.Archive0526.Slab6
