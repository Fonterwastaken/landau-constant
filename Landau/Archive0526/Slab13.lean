import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab13
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨151, 154, 0, 19962⟩,
  ⟨154, 158, 0, 19962⟩,
  ⟨158, 165, 0, 19962⟩,
  ⟨165, 173, 0, 19962⟩,
  ⟨173, 180, 0, 19962⟩,
  ⟨180, 187, 0, 19962⟩,
  ⟨187, 194, 0, 19962⟩,
  ⟨194, 202, 0, 19962⟩,
  ⟨202, 209, 0, 19962⟩,
  ⟨209, 216, 0, 19962⟩,
  ⟨216, 223, 0, 19962⟩,
  ⟨223, 231, 0, 19962⟩,
  ⟨231, 238, 0, 19962⟩,
  ⟨238, 245, 0, 19962⟩,
  ⟨245, 252, 0, 19962⟩,
  ⟨252, 260, 0, 19962⟩,
  ⟨260, 267, 0, 19962⟩,
  ⟨267, 274, 0, 19962⟩,
  ⟨274, 281, 0, 19962⟩,
  ⟨281, 289, 0, 19962⟩,
  ⟨289, 296, 0, 19962⟩,
  ⟨296, 303, 0, 19962⟩,
  ⟨303, 310, 0, 19962⟩,
  ⟨310, 318, 0, 19962⟩,
  ⟨318, 332, 0, 19962⟩,
  ⟨332, 347, 0, 19962⟩,
  ⟨347, 376, 0, 19962⟩,
  ⟨376, 405, 0, 19962⟩,
  ⟨405, 434, 0, 19962⟩,
  ⟨434, 463, 0, 19962⟩,
  ⟨463, 521, 0, 19962⟩,
  ⟨521, 579, 0, 19962⟩,
  ⟨579, 637, 0, 19962⟩,
  ⟨637, 695, 0, 19962⟩,
  ⟨695, 753, 0, 19962⟩,
  ⟨753, 811, 0, 19962⟩,
  ⟨811, 869, 0, 19962⟩,
  ⟨869, 898, 0, 19962⟩,
  ⟨898, 912, 0, 19962⟩,
  ⟨912, 919, 0, 19962⟩,
  ⟨919, 927, 0, 19962⟩,
  ⟨71, 72, 0, 9981⟩,
  ⟨86, 87, 0, 9981⟩,
  ⟨93, 94, 0, 9981⟩,
  ⟨100, 101, 0, 9981⟩,
  ⟨107, 109, 0, 9981⟩,
  ⟨109, 111, 0, 9981⟩,
  ⟨111, 113, 0, 9981⟩,
  ⟨113, 115, 0, 9981⟩,
  ⟨115, 116, 0, 9981⟩,
  ⟨116, 118, 0, 9981⟩,
  ⟨118, 120, 0, 9981⟩,
  ⟨120, 122, 0, 9981⟩,
  ⟨122, 125, 0, 9981⟩,
  ⟨125, 127, 0, 9981⟩,
  ⟨127, 129, 0, 9981⟩,
  ⟨129, 132, 0, 9981⟩,
  ⟨132, 136, 0, 9981⟩,
  ⟨136, 140, 0, 9981⟩,
  ⟨140, 144, 0, 9981⟩,
  ⟨144, 147, 0, 9981⟩,
  ⟨147, 151, 0, 9981⟩,
  ⟨0, 3, 0, 4990⟩,
  ⟨3, 5, 0, 4990⟩,
  ⟨5, 7, 0, 4990⟩,
  ⟨7, 10, 0, 4990⟩,
  ⟨10, 12, 0, 4990⟩,
  ⟨12, 14, 0, 4990⟩,
  ⟨17, 19, 0, 4990⟩,
  ⟨19, 21, 0, 4990⟩,
  ⟨24, 26, 0, 4990⟩,
  ⟨26, 28, 0, 4990⟩,
  ⟨28, 31, 0, 4990⟩,
  ⟨31, 33, 0, 4990⟩,
  ⟨33, 35, 0, 4990⟩,
  ⟨72, 74, 0, 4990⟩,
  ⟨74, 76, 0, 4990⟩,
  ⟨76, 78, 0, 4990⟩,
  ⟨78, 80, 0, 4990⟩,
  ⟨80, 82, 0, 4990⟩,
  ⟨82, 84, 0, 4990⟩,
  ⟨84, 86, 0, 4990⟩,
  ⟨87, 89, 0, 4990⟩,
  ⟨89, 91, 0, 4990⟩,
  ⟨91, 93, 0, 4990⟩,
  ⟨94, 96, 0, 4990⟩,
  ⟨96, 98, 0, 4990⟩,
  ⟨98, 100, 0, 4990⟩,
  ⟨101, 103, 0, 4990⟩,
  ⟨103, 105, 0, 4990⟩,
  ⟨105, 107, 0, 4990⟩,
  ⟨14, 17, 0, 2495⟩,
  ⟨21, 24, 0, 2495⟩,
  ⟨35, 38, 0, 2495⟩,
  ⟨38, 40, 0, 2495⟩,
  ⟨40, 42, 0, 2495⟩,
  ⟨42, 45, 0, 2495⟩,
  ⟨45, 47, 0, 2495⟩,
  ⟨47, 49, 0, 2495⟩,
  ⟨49, 51, 0, 2495⟩,
  ⟨51, 53, 0, 2495⟩,
  ⟨53, 55, 0, 2495⟩,
  ⟨55, 57, 0, 2495⟩,
  ⟨57, 58, 0, 2495⟩,
  ⟨58, 60, 0, 2495⟩,
  ⟨60, 62, 0, 2495⟩,
  ⟨62, 64, 0, 2495⟩,
  ⟨64, 65, 0, 2495⟩,
  ⟨65, 67, 0, 2495⟩,
  ⟨67, 69, 0, 2495⟩,
  ⟨69, 71, 0, 2495⟩,
  ⟨14, 17, 2495, 4990⟩,
  ⟨21, 24, 2495, 4990⟩,
  ⟨35, 38, 2495, 4990⟩,
  ⟨38, 40, 2495, 4990⟩,
  ⟨40, 42, 2495, 4990⟩,
  ⟨42, 45, 2495, 4990⟩,
  ⟨45, 47, 2495, 4990⟩,
  ⟨47, 49, 2495, 4990⟩,
  ⟨49, 51, 2495, 4990⟩,
  ⟨51, 53, 2495, 4990⟩,
  ⟨53, 55, 2495, 4990⟩,
  ⟨55, 57, 2495, 4990⟩,
  ⟨57, 58, 2495, 4990⟩,
  ⟨58, 59, 2495, 4990⟩,
  ⟨59, 60, 2495, 4990⟩,
  ⟨60, 61, 2495, 4990⟩,
  ⟨61, 62, 2495, 4990⟩,
  ⟨62, 64, 2495, 4990⟩,
  ⟨64, 65, 2495, 4990⟩,
  ⟨65, 67, 2495, 4990⟩,
  ⟨67, 69, 2495, 4990⟩,
  ⟨69, 71, 2495, 4990⟩,
  ⟨19, 21, 4990, 9981⟩,
  ⟨24, 26, 4990, 9981⟩,
  ⟨26, 28, 4990, 9981⟩,
  ⟨31, 33, 4990, 9981⟩,
  ⟨33, 35, 4990, 9981⟩,
  ⟨72, 74, 4990, 9981⟩,
  ⟨74, 76, 4990, 9981⟩,
  ⟨76, 78, 4990, 9981⟩,
  ⟨78, 80, 4990, 9981⟩,
  ⟨80, 82, 4990, 9981⟩,
  ⟨82, 84, 4990, 9981⟩,
  ⟨84, 86, 4990, 9981⟩,
  ⟨87, 89, 4990, 9981⟩,
  ⟨89, 91, 4990, 9981⟩,
  ⟨91, 93, 4990, 9981⟩,
  ⟨94, 96, 4990, 9981⟩,
  ⟨96, 98, 4990, 9981⟩,
  ⟨98, 100, 4990, 9981⟩,
  ⟨101, 103, 4990, 9981⟩,
  ⟨103, 105, 4990, 9981⟩,
  ⟨105, 107, 4990, 9981⟩,
  ⟨0, 3, 4990, 7485⟩,
  ⟨3, 5, 4990, 7485⟩,
  ⟨5, 7, 4990, 7485⟩,
  ⟨7, 10, 4990, 7485⟩,
  ⟨10, 12, 4990, 7485⟩,
  ⟨12, 14, 4990, 7485⟩,
  ⟨14, 17, 4990, 7485⟩,
  ⟨17, 19, 4990, 7485⟩,
  ⟨21, 24, 4990, 7485⟩,
  ⟨28, 31, 4990, 7485⟩,
  ⟨35, 38, 4990, 7485⟩,
  ⟨38, 40, 4990, 7485⟩,
  ⟨40, 42, 4990, 7485⟩,
  ⟨42, 45, 4990, 7485⟩,
  ⟨45, 47, 4990, 7485⟩,
  ⟨47, 49, 4990, 7485⟩,
  ⟨49, 51, 4990, 7485⟩,
  ⟨51, 53, 4990, 7485⟩,
  ⟨53, 54, 4990, 7485⟩,
  ⟨54, 55, 4990, 7485⟩,
  ⟨55, 56, 4990, 7485⟩,
  ⟨56, 57, 4990, 7485⟩,
  ⟨57, 58, 4990, 7485⟩,
  ⟨58, 59, 4990, 7485⟩,
  ⟨59, 60, 4990, 7485⟩,
  ⟨60, 61, 4990, 7485⟩,
  ⟨61, 62, 4990, 7485⟩,
  ⟨62, 64, 4990, 7485⟩,
  ⟨64, 65, 4990, 7485⟩,
  ⟨65, 67, 4990, 7485⟩,
  ⟨67, 69, 4990, 7485⟩,
  ⟨69, 71, 4990, 7485⟩,
  ⟨0, 3, 7485, 9981⟩,
  ⟨3, 5, 7485, 9981⟩,
  ⟨5, 7, 7485, 9981⟩,
  ⟨7, 10, 7485, 9981⟩,
  ⟨10, 12, 7485, 9981⟩,
  ⟨12, 14, 7485, 9981⟩,
  ⟨14, 17, 7485, 9981⟩,
  ⟨17, 19, 7485, 9981⟩,
  ⟨21, 24, 7485, 9981⟩,
  ⟨28, 31, 7485, 9981⟩,
  ⟨35, 38, 7485, 9981⟩,
  ⟨38, 40, 7485, 9981⟩,
  ⟨40, 42, 7485, 9981⟩,
  ⟨42, 45, 7485, 9981⟩,
  ⟨45, 47, 7485, 9981⟩,
  ⟨47, 49, 7485, 9981⟩,
  ⟨49, 51, 7485, 9981⟩,
  ⟨51, 53, 7485, 9981⟩,
  ⟨53, 55, 7485, 9981⟩,
  ⟨55, 57, 7485, 9981⟩,
  ⟨57, 60, 7485, 9981⟩,
  ⟨60, 62, 7485, 9981⟩,
  ⟨62, 64, 7485, 9981⟩,
  ⟨64, 65, 7485, 9981⟩,
  ⟨65, 66, 7485, 9981⟩,
  ⟨66, 67, 7485, 9981⟩,
  ⟨67, 68, 7485, 9981⟩,
  ⟨68, 69, 7485, 9981⟩,
  ⟨69, 70, 7485, 9981⟩,
  ⟨70, 71, 7485, 9981⟩,
  ⟨86, 87, 9981, 19962⟩,
  ⟨93, 94, 9981, 19962⟩,
  ⟨94, 96, 9981, 19962⟩,
  ⟨96, 98, 9981, 19962⟩,
  ⟨98, 100, 9981, 19962⟩,
  ⟨100, 101, 9981, 19962⟩,
  ⟨101, 103, 9981, 19962⟩,
  ⟨103, 105, 9981, 19962⟩,
  ⟨105, 107, 9981, 19962⟩,
  ⟨107, 109, 9981, 19962⟩,
  ⟨109, 111, 9981, 19962⟩,
  ⟨111, 113, 9981, 19962⟩,
  ⟨113, 115, 9981, 19962⟩,
  ⟨115, 118, 9981, 19962⟩,
  ⟨118, 122, 9981, 19962⟩,
  ⟨122, 125, 9981, 19962⟩,
  ⟨125, 129, 9981, 19962⟩,
  ⟨129, 132, 9981, 19962⟩,
  ⟨132, 136, 9981, 19962⟩,
  ⟨136, 140, 9981, 19962⟩,
  ⟨140, 144, 9981, 19962⟩,
  ⟨144, 147, 9981, 19962⟩,
  ⟨147, 151, 9981, 19962⟩,
  ⟨3, 5, 9981, 14971⟩,
  ⟨5, 7, 9981, 14971⟩,
  ⟨7, 10, 9981, 14971⟩,
  ⟨10, 12, 9981, 14971⟩,
  ⟨12, 14, 9981, 14971⟩,
  ⟨14, 17, 9981, 14971⟩,
  ⟨17, 19, 9981, 14971⟩,
  ⟨26, 28, 9981, 14971⟩,
  ⟨71, 72, 9981, 14971⟩,
  ⟨72, 74, 9981, 14971⟩,
  ⟨74, 76, 9981, 14971⟩,
  ⟨76, 78, 9981, 14971⟩,
  ⟨78, 80, 9981, 14971⟩,
  ⟨80, 82, 9981, 14971⟩,
  ⟨82, 84, 9981, 14971⟩,
  ⟨84, 86, 9981, 14971⟩,
  ⟨87, 89, 9981, 14971⟩,
  ⟨89, 91, 9981, 14971⟩,
  ⟨91, 93, 9981, 14971⟩,
  ⟨0, 3, 9981, 12476⟩,
  ⟨19, 21, 9981, 12476⟩,
  ⟨21, 24, 9981, 12476⟩,
  ⟨24, 26, 9981, 12476⟩,
  ⟨28, 31, 9981, 12476⟩,
  ⟨31, 33, 9981, 12476⟩,
  ⟨33, 35, 9981, 12476⟩,
  ⟨35, 38, 9981, 12476⟩,
  ⟨38, 40, 9981, 12476⟩,
  ⟨40, 42, 9981, 12476⟩,
  ⟨42, 45, 9981, 12476⟩,
  ⟨45, 47, 9981, 12476⟩,
  ⟨47, 49, 9981, 12476⟩,
  ⟨49, 51, 9981, 12476⟩,
  ⟨51, 53, 9981, 12476⟩,
  ⟨53, 55, 9981, 12476⟩,
  ⟨55, 57, 9981, 12476⟩,
  ⟨57, 58, 9981, 12476⟩,
  ⟨58, 59, 9981, 12476⟩,
  ⟨59, 60, 9981, 12476⟩,
  ⟨60, 61, 9981, 12476⟩,
  ⟨61, 62, 9981, 12476⟩,
  ⟨62, 63, 9981, 12476⟩,
  ⟨63, 64, 9981, 12476⟩,
  ⟨64, 65, 9981, 12476⟩,
  ⟨65, 66, 9981, 11228⟩,
  ⟨66, 67, 9981, 11228⟩,
  ⟨67, 68, 9981, 11228⟩,
  ⟨68, 69, 9981, 11228⟩,
  ⟨69, 70, 9981, 11228⟩,
  ⟨70, 71, 9981, 11228⟩,
  ⟨65, 66, 11228, 12476⟩,
  ⟨66, 67, 11228, 12476⟩,
  ⟨67, 68, 11228, 12476⟩,
  ⟨68, 69, 11228, 12476⟩,
  ⟨69, 70, 11228, 12476⟩,
  ⟨70, 71, 11228, 12476⟩,
  ⟨0, 3, 12476, 14971⟩,
  ⟨19, 21, 12476, 14971⟩,
  ⟨21, 24, 12476, 14971⟩,
  ⟨24, 26, 12476, 14971⟩,
  ⟨28, 31, 12476, 14971⟩,
  ⟨31, 33, 12476, 14971⟩,
  ⟨33, 35, 12476, 14971⟩,
  ⟨35, 38, 12476, 14971⟩,
  ⟨38, 40, 12476, 14971⟩,
  ⟨40, 42, 12476, 14971⟩,
  ⟨42, 45, 12476, 14971⟩,
  ⟨45, 47, 12476, 14971⟩,
  ⟨47, 49, 12476, 14971⟩,
  ⟨49, 51, 12476, 14971⟩,
  ⟨51, 53, 12476, 14971⟩,
  ⟨53, 55, 12476, 14971⟩,
  ⟨55, 57, 12476, 14971⟩,
  ⟨57, 60, 12476, 14971⟩,
  ⟨60, 62, 12476, 14971⟩,
  ⟨62, 64, 12476, 14971⟩,
  ⟨64, 65, 12476, 14971⟩,
  ⟨65, 67, 12476, 14971⟩,
  ⟨67, 69, 12476, 14971⟩,
  ⟨69, 70, 12476, 14971⟩,
  ⟨70, 71, 12476, 14971⟩,
  ⟨3, 5, 14971, 19962⟩,
  ⟨5, 7, 14971, 19962⟩,
  ⟨10, 12, 14971, 19962⟩,
  ⟨12, 14, 14971, 19962⟩,
  ⟨17, 19, 14971, 19962⟩,
  ⟨19, 21, 14971, 19962⟩,
  ⟨24, 26, 14971, 19962⟩,
  ⟨26, 28, 14971, 19962⟩,
  ⟨31, 33, 14971, 19962⟩,
  ⟨33, 35, 14971, 19962⟩,
  ⟨71, 72, 14971, 19962⟩,
  ⟨72, 74, 14971, 19962⟩,
  ⟨74, 76, 14971, 19962⟩,
  ⟨76, 78, 14971, 19962⟩,
  ⟨78, 80, 14971, 19962⟩,
  ⟨80, 82, 14971, 19962⟩,
  ⟨82, 84, 14971, 19962⟩,
  ⟨84, 86, 14971, 19962⟩,
  ⟨87, 89, 14971, 19962⟩,
  ⟨89, 91, 14971, 19962⟩,
  ⟨91, 93, 14971, 19962⟩,
  ⟨0, 3, 14971, 17466⟩,
  ⟨7, 10, 14971, 17466⟩,
  ⟨14, 17, 14971, 17466⟩,
  ⟨21, 24, 14971, 17466⟩,
  ⟨28, 31, 14971, 17466⟩,
  ⟨35, 38, 14971, 17466⟩,
  ⟨38, 40, 14971, 17466⟩,
  ⟨40, 42, 14971, 17466⟩,
  ⟨42, 45, 14971, 17466⟩,
  ⟨45, 47, 14971, 17466⟩,
  ⟨47, 49, 14971, 17466⟩,
  ⟨49, 51, 14971, 17466⟩,
  ⟨51, 53, 14971, 17466⟩,
  ⟨53, 55, 14971, 17466⟩,
  ⟨55, 57, 14971, 17466⟩,
  ⟨57, 58, 14971, 17466⟩,
  ⟨58, 60, 14971, 17466⟩,
  ⟨60, 62, 14971, 17466⟩,
  ⟨62, 63, 14971, 17466⟩,
  ⟨63, 64, 14971, 17466⟩,
  ⟨64, 65, 14971, 17466⟩,
  ⟨65, 66, 14971, 17466⟩,
  ⟨66, 67, 14971, 17466⟩,
  ⟨67, 68, 14971, 17466⟩,
  ⟨68, 69, 14971, 17466⟩,
  ⟨70, 71, 14971, 17466⟩,
  ⟨69, 70, 14971, 16218⟩,
  ⟨69, 70, 16218, 17466⟩,
  ⟨0, 3, 17466, 19962⟩,
  ⟨7, 10, 17466, 19962⟩,
  ⟨14, 17, 17466, 19962⟩,
  ⟨21, 24, 17466, 19962⟩,
  ⟨28, 31, 17466, 19962⟩,
  ⟨35, 38, 17466, 19962⟩,
  ⟨38, 40, 17466, 19962⟩,
  ⟨40, 42, 17466, 19962⟩,
  ⟨42, 45, 17466, 19962⟩,
  ⟨45, 47, 17466, 19962⟩,
  ⟨47, 49, 17466, 19962⟩,
  ⟨49, 51, 17466, 19962⟩,
  ⟨51, 53, 17466, 19962⟩,
  ⟨53, 55, 17466, 19962⟩,
  ⟨55, 57, 17466, 19962⟩,
  ⟨57, 60, 17466, 19962⟩,
  ⟨60, 62, 17466, 19962⟩,
  ⟨62, 64, 17466, 19962⟩,
  ⟨64, 67, 17466, 19962⟩,
  ⟨67, 69, 17466, 19962⟩,
  ⟨69, 71, 17466, 19962⟩
]

private theorem strip0 : Covers rects 0 3 19962 :=
  covers_strip rects 0 3 19962 (by decide) (by decide)

private theorem strip1 : Covers rects 3 5 19962 :=
  covers_strip rects 3 5 19962 (by decide) (by decide)

private theorem strip2 : Covers rects 5 7 19962 :=
  covers_strip rects 5 7 19962 (by decide) (by decide)

private theorem strip3 : Covers rects 7 10 19962 :=
  covers_strip rects 7 10 19962 (by decide) (by decide)

private theorem strip4 : Covers rects 10 12 19962 :=
  covers_strip rects 10 12 19962 (by decide) (by decide)

private theorem strip5 : Covers rects 12 14 19962 :=
  covers_strip rects 12 14 19962 (by decide) (by decide)

private theorem strip6 : Covers rects 14 17 19962 :=
  covers_strip rects 14 17 19962 (by decide) (by decide)

private theorem strip7 : Covers rects 17 19 19962 :=
  covers_strip rects 17 19 19962 (by decide) (by decide)

private theorem strip8 : Covers rects 19 21 19962 :=
  covers_strip rects 19 21 19962 (by decide) (by decide)

private theorem strip9 : Covers rects 21 24 19962 :=
  covers_strip rects 21 24 19962 (by decide) (by decide)

private theorem strip10 : Covers rects 24 26 19962 :=
  covers_strip rects 24 26 19962 (by decide) (by decide)

private theorem strip11 : Covers rects 26 28 19962 :=
  covers_strip rects 26 28 19962 (by decide) (by decide)

private theorem strip12 : Covers rects 28 31 19962 :=
  covers_strip rects 28 31 19962 (by decide) (by decide)

private theorem strip13 : Covers rects 31 33 19962 :=
  covers_strip rects 31 33 19962 (by decide) (by decide)

private theorem strip14 : Covers rects 33 35 19962 :=
  covers_strip rects 33 35 19962 (by decide) (by decide)

private theorem strip15 : Covers rects 35 38 19962 :=
  covers_strip rects 35 38 19962 (by decide) (by decide)

private theorem strip16 : Covers rects 38 40 19962 :=
  covers_strip rects 38 40 19962 (by decide) (by decide)

private theorem strip17 : Covers rects 40 42 19962 :=
  covers_strip rects 40 42 19962 (by decide) (by decide)

private theorem strip18 : Covers rects 42 45 19962 :=
  covers_strip rects 42 45 19962 (by decide) (by decide)

private theorem strip19 : Covers rects 45 47 19962 :=
  covers_strip rects 45 47 19962 (by decide) (by decide)

private theorem strip20 : Covers rects 47 49 19962 :=
  covers_strip rects 47 49 19962 (by decide) (by decide)

private theorem strip21 : Covers rects 49 51 19962 :=
  covers_strip rects 49 51 19962 (by decide) (by decide)

private theorem strip22 : Covers rects 51 53 19962 :=
  covers_strip rects 51 53 19962 (by decide) (by decide)

private theorem strip23 : Covers rects 53 54 19962 :=
  covers_strip rects 53 54 19962 (by decide) (by decide)

private theorem strip24 : Covers rects 54 55 19962 :=
  covers_strip rects 54 55 19962 (by decide) (by decide)

private theorem strip25 : Covers rects 55 56 19962 :=
  covers_strip rects 55 56 19962 (by decide) (by decide)

private theorem strip26 : Covers rects 56 57 19962 :=
  covers_strip rects 56 57 19962 (by decide) (by decide)

private theorem strip27 : Covers rects 57 58 19962 :=
  covers_strip rects 57 58 19962 (by decide) (by decide)

private theorem strip28 : Covers rects 58 59 19962 :=
  covers_strip rects 58 59 19962 (by decide) (by decide)

private theorem strip29 : Covers rects 59 60 19962 :=
  covers_strip rects 59 60 19962 (by decide) (by decide)

private theorem strip30 : Covers rects 60 61 19962 :=
  covers_strip rects 60 61 19962 (by decide) (by decide)

private theorem strip31 : Covers rects 61 62 19962 :=
  covers_strip rects 61 62 19962 (by decide) (by decide)

private theorem strip32 : Covers rects 62 63 19962 :=
  covers_strip rects 62 63 19962 (by decide) (by decide)

private theorem strip33 : Covers rects 63 64 19962 :=
  covers_strip rects 63 64 19962 (by decide) (by decide)

private theorem strip34 : Covers rects 64 65 19962 :=
  covers_strip rects 64 65 19962 (by decide) (by decide)

private theorem strip35 : Covers rects 65 66 19962 :=
  covers_strip rects 65 66 19962 (by decide) (by decide)

private theorem strip36 : Covers rects 66 67 19962 :=
  covers_strip rects 66 67 19962 (by decide) (by decide)

private theorem strip37 : Covers rects 67 68 19962 :=
  covers_strip rects 67 68 19962 (by decide) (by decide)

private theorem strip38 : Covers rects 68 69 19962 :=
  covers_strip rects 68 69 19962 (by decide) (by decide)

private theorem strip39 : Covers rects 69 70 19962 :=
  covers_strip rects 69 70 19962 (by decide) (by decide)

private theorem strip40 : Covers rects 70 71 19962 :=
  covers_strip rects 70 71 19962 (by decide) (by decide)

private theorem strip41 : Covers rects 71 72 19962 :=
  covers_strip rects 71 72 19962 (by decide) (by decide)

private theorem strip42 : Covers rects 72 74 19962 :=
  covers_strip rects 72 74 19962 (by decide) (by decide)

private theorem strip43 : Covers rects 74 76 19962 :=
  covers_strip rects 74 76 19962 (by decide) (by decide)

private theorem strip44 : Covers rects 76 78 19962 :=
  covers_strip rects 76 78 19962 (by decide) (by decide)

private theorem strip45 : Covers rects 78 80 19962 :=
  covers_strip rects 78 80 19962 (by decide) (by decide)

private theorem strip46 : Covers rects 80 82 19962 :=
  covers_strip rects 80 82 19962 (by decide) (by decide)

private theorem strip47 : Covers rects 82 84 19962 :=
  covers_strip rects 82 84 19962 (by decide) (by decide)

private theorem strip48 : Covers rects 84 86 19962 :=
  covers_strip rects 84 86 19962 (by decide) (by decide)

private theorem strip49 : Covers rects 86 87 19962 :=
  covers_strip rects 86 87 19962 (by decide) (by decide)

private theorem strip50 : Covers rects 87 89 19962 :=
  covers_strip rects 87 89 19962 (by decide) (by decide)

private theorem strip51 : Covers rects 89 91 19962 :=
  covers_strip rects 89 91 19962 (by decide) (by decide)

private theorem strip52 : Covers rects 91 93 19962 :=
  covers_strip rects 91 93 19962 (by decide) (by decide)

private theorem strip53 : Covers rects 93 94 19962 :=
  covers_strip rects 93 94 19962 (by decide) (by decide)

private theorem strip54 : Covers rects 94 96 19962 :=
  covers_strip rects 94 96 19962 (by decide) (by decide)

private theorem strip55 : Covers rects 96 98 19962 :=
  covers_strip rects 96 98 19962 (by decide) (by decide)

private theorem strip56 : Covers rects 98 100 19962 :=
  covers_strip rects 98 100 19962 (by decide) (by decide)

private theorem strip57 : Covers rects 100 101 19962 :=
  covers_strip rects 100 101 19962 (by decide) (by decide)

private theorem strip58 : Covers rects 101 103 19962 :=
  covers_strip rects 101 103 19962 (by decide) (by decide)

private theorem strip59 : Covers rects 103 105 19962 :=
  covers_strip rects 103 105 19962 (by decide) (by decide)

private theorem strip60 : Covers rects 105 107 19962 :=
  covers_strip rects 105 107 19962 (by decide) (by decide)

private theorem strip61 : Covers rects 107 109 19962 :=
  covers_strip rects 107 109 19962 (by decide) (by decide)

private theorem strip62 : Covers rects 109 111 19962 :=
  covers_strip rects 109 111 19962 (by decide) (by decide)

private theorem strip63 : Covers rects 111 113 19962 :=
  covers_strip rects 111 113 19962 (by decide) (by decide)

private theorem strip64 : Covers rects 113 115 19962 :=
  covers_strip rects 113 115 19962 (by decide) (by decide)

private theorem strip65 : Covers rects 115 116 19962 :=
  covers_strip rects 115 116 19962 (by decide) (by decide)

private theorem strip66 : Covers rects 116 118 19962 :=
  covers_strip rects 116 118 19962 (by decide) (by decide)

private theorem strip67 : Covers rects 118 120 19962 :=
  covers_strip rects 118 120 19962 (by decide) (by decide)

private theorem strip68 : Covers rects 120 122 19962 :=
  covers_strip rects 120 122 19962 (by decide) (by decide)

private theorem strip69 : Covers rects 122 125 19962 :=
  covers_strip rects 122 125 19962 (by decide) (by decide)

private theorem strip70 : Covers rects 125 127 19962 :=
  covers_strip rects 125 127 19962 (by decide) (by decide)

private theorem strip71 : Covers rects 127 129 19962 :=
  covers_strip rects 127 129 19962 (by decide) (by decide)

private theorem strip72 : Covers rects 129 132 19962 :=
  covers_strip rects 129 132 19962 (by decide) (by decide)

private theorem strip73 : Covers rects 132 136 19962 :=
  covers_strip rects 132 136 19962 (by decide) (by decide)

private theorem strip74 : Covers rects 136 140 19962 :=
  covers_strip rects 136 140 19962 (by decide) (by decide)

private theorem strip75 : Covers rects 140 144 19962 :=
  covers_strip rects 140 144 19962 (by decide) (by decide)

private theorem strip76 : Covers rects 144 147 19962 :=
  covers_strip rects 144 147 19962 (by decide) (by decide)

private theorem strip77 : Covers rects 147 151 19962 :=
  covers_strip rects 147 151 19962 (by decide) (by decide)

private theorem strip78 : Covers rects 151 154 19962 :=
  covers_strip rects 151 154 19962 (by decide) (by decide)

private theorem strip79 : Covers rects 154 158 19962 :=
  covers_strip rects 154 158 19962 (by decide) (by decide)

private theorem strip80 : Covers rects 158 165 19962 :=
  covers_strip rects 158 165 19962 (by decide) (by decide)

private theorem strip81 : Covers rects 165 173 19962 :=
  covers_strip rects 165 173 19962 (by decide) (by decide)

private theorem strip82 : Covers rects 173 180 19962 :=
  covers_strip rects 173 180 19962 (by decide) (by decide)

private theorem strip83 : Covers rects 180 187 19962 :=
  covers_strip rects 180 187 19962 (by decide) (by decide)

private theorem strip84 : Covers rects 187 194 19962 :=
  covers_strip rects 187 194 19962 (by decide) (by decide)

private theorem strip85 : Covers rects 194 202 19962 :=
  covers_strip rects 194 202 19962 (by decide) (by decide)

private theorem strip86 : Covers rects 202 209 19962 :=
  covers_strip rects 202 209 19962 (by decide) (by decide)

private theorem strip87 : Covers rects 209 216 19962 :=
  covers_strip rects 209 216 19962 (by decide) (by decide)

private theorem strip88 : Covers rects 216 223 19962 :=
  covers_strip rects 216 223 19962 (by decide) (by decide)

private theorem strip89 : Covers rects 223 231 19962 :=
  covers_strip rects 223 231 19962 (by decide) (by decide)

private theorem strip90 : Covers rects 231 238 19962 :=
  covers_strip rects 231 238 19962 (by decide) (by decide)

private theorem strip91 : Covers rects 238 245 19962 :=
  covers_strip rects 238 245 19962 (by decide) (by decide)

private theorem strip92 : Covers rects 245 252 19962 :=
  covers_strip rects 245 252 19962 (by decide) (by decide)

private theorem strip93 : Covers rects 252 260 19962 :=
  covers_strip rects 252 260 19962 (by decide) (by decide)

private theorem strip94 : Covers rects 260 267 19962 :=
  covers_strip rects 260 267 19962 (by decide) (by decide)

private theorem strip95 : Covers rects 267 274 19962 :=
  covers_strip rects 267 274 19962 (by decide) (by decide)

private theorem strip96 : Covers rects 274 281 19962 :=
  covers_strip rects 274 281 19962 (by decide) (by decide)

private theorem strip97 : Covers rects 281 289 19962 :=
  covers_strip rects 281 289 19962 (by decide) (by decide)

private theorem strip98 : Covers rects 289 296 19962 :=
  covers_strip rects 289 296 19962 (by decide) (by decide)

private theorem strip99 : Covers rects 296 303 19962 :=
  covers_strip rects 296 303 19962 (by decide) (by decide)

private theorem strip100 : Covers rects 303 310 19962 :=
  covers_strip rects 303 310 19962 (by decide) (by decide)

private theorem strip101 : Covers rects 310 318 19962 :=
  covers_strip rects 310 318 19962 (by decide) (by decide)

private theorem strip102 : Covers rects 318 332 19962 :=
  covers_strip rects 318 332 19962 (by decide) (by decide)

private theorem strip103 : Covers rects 332 347 19962 :=
  covers_strip rects 332 347 19962 (by decide) (by decide)

private theorem strip104 : Covers rects 347 376 19962 :=
  covers_strip rects 347 376 19962 (by decide) (by decide)

private theorem strip105 : Covers rects 376 405 19962 :=
  covers_strip rects 376 405 19962 (by decide) (by decide)

private theorem strip106 : Covers rects 405 434 19962 :=
  covers_strip rects 405 434 19962 (by decide) (by decide)

private theorem strip107 : Covers rects 434 463 19962 :=
  covers_strip rects 434 463 19962 (by decide) (by decide)

private theorem strip108 : Covers rects 463 521 19962 :=
  covers_strip rects 463 521 19962 (by decide) (by decide)

private theorem strip109 : Covers rects 521 579 19962 :=
  covers_strip rects 521 579 19962 (by decide) (by decide)

private theorem strip110 : Covers rects 579 637 19962 :=
  covers_strip rects 579 637 19962 (by decide) (by decide)

private theorem strip111 : Covers rects 637 695 19962 :=
  covers_strip rects 637 695 19962 (by decide) (by decide)

private theorem strip112 : Covers rects 695 753 19962 :=
  covers_strip rects 695 753 19962 (by decide) (by decide)

private theorem strip113 : Covers rects 753 811 19962 :=
  covers_strip rects 753 811 19962 (by decide) (by decide)

private theorem strip114 : Covers rects 811 869 19962 :=
  covers_strip rects 811 869 19962 (by decide) (by decide)

private theorem strip115 : Covers rects 869 898 19962 :=
  covers_strip rects 869 898 19962 (by decide) (by decide)

private theorem strip116 : Covers rects 898 912 19962 :=
  covers_strip rects 898 912 19962 (by decide) (by decide)

private theorem strip117 : Covers rects 912 919 19962 :=
  covers_strip rects 912 919 19962 (by decide) (by decide)

private theorem strip118 : Covers rects 919 927 19962 :=
  covers_strip rects 919 927 19962 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 19962 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 (covers_join strip1 strip2)) (covers_join (covers_join strip3 strip4) (covers_join strip5 strip6))) (covers_join (covers_join strip7 (covers_join strip8 strip9)) (covers_join (covers_join strip10 strip11) (covers_join strip12 strip13)))) (covers_join (covers_join (covers_join strip14 (covers_join strip15 strip16)) (covers_join (covers_join strip17 strip18) (covers_join strip19 strip20))) (covers_join (covers_join (covers_join strip21 strip22) (covers_join strip23 strip24)) (covers_join (covers_join strip25 strip26) (covers_join strip27 strip28))))) (covers_join (covers_join (covers_join (covers_join strip29 (covers_join strip30 strip31)) (covers_join (covers_join strip32 strip33) (covers_join strip34 strip35))) (covers_join (covers_join (covers_join strip36 strip37) (covers_join strip38 strip39)) (covers_join (covers_join strip40 strip41) (covers_join strip42 strip43)))) (covers_join (covers_join (covers_join strip44 (covers_join strip45 strip46)) (covers_join (covers_join strip47 strip48) (covers_join strip49 strip50))) (covers_join (covers_join (covers_join strip51 strip52) (covers_join strip53 strip54)) (covers_join (covers_join strip55 strip56) (covers_join strip57 strip58)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip59 (covers_join strip60 strip61)) (covers_join (covers_join strip62 strip63) (covers_join strip64 strip65))) (covers_join (covers_join (covers_join strip66 strip67) (covers_join strip68 strip69)) (covers_join (covers_join strip70 strip71) (covers_join strip72 strip73)))) (covers_join (covers_join (covers_join strip74 (covers_join strip75 strip76)) (covers_join (covers_join strip77 strip78) (covers_join strip79 strip80))) (covers_join (covers_join (covers_join strip81 strip82) (covers_join strip83 strip84)) (covers_join (covers_join strip85 strip86) (covers_join strip87 strip88))))) (covers_join (covers_join (covers_join (covers_join strip89 (covers_join strip90 strip91)) (covers_join (covers_join strip92 strip93) (covers_join strip94 strip95))) (covers_join (covers_join (covers_join strip96 strip97) (covers_join strip98 strip99)) (covers_join (covers_join strip100 strip101) (covers_join strip102 strip103)))) (covers_join (covers_join (covers_join strip104 (covers_join strip105 strip106)) (covers_join (covers_join strip107 strip108) (covers_join strip109 strip110))) (covers_join (covers_join (covers_join strip111 strip112) (covers_join strip113 strip114)) (covers_join (covers_join strip115 strip116) (covers_join strip117 strip118)))))))
end Landau.Archive0526.Slab13
