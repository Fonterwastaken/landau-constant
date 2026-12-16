import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab8
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨281, 289, 0, 32757⟩,
  ⟨289, 296, 0, 32757⟩,
  ⟨296, 303, 0, 32757⟩,
  ⟨303, 318, 0, 32757⟩,
  ⟨318, 332, 0, 32757⟩,
  ⟨332, 347, 0, 32757⟩,
  ⟨347, 376, 0, 32757⟩,
  ⟨376, 405, 0, 32757⟩,
  ⟨405, 434, 0, 32757⟩,
  ⟨434, 463, 0, 32757⟩,
  ⟨463, 521, 0, 32757⟩,
  ⟨521, 579, 0, 32757⟩,
  ⟨579, 637, 0, 32757⟩,
  ⟨637, 695, 0, 32757⟩,
  ⟨695, 753, 0, 32757⟩,
  ⟨753, 811, 0, 32757⟩,
  ⟨811, 869, 0, 32757⟩,
  ⟨869, 898, 0, 32757⟩,
  ⟨898, 912, 0, 32757⟩,
  ⟨912, 919, 0, 32757⟩,
  ⟨919, 927, 0, 32757⟩,
  ⟨149, 151, 0, 16378⟩,
  ⟨154, 158, 0, 16378⟩,
  ⟨158, 161, 0, 16378⟩,
  ⟨161, 163, 0, 16378⟩,
  ⟨163, 165, 0, 16378⟩,
  ⟨165, 169, 0, 16378⟩,
  ⟨169, 173, 0, 16378⟩,
  ⟨173, 176, 0, 16378⟩,
  ⟨176, 180, 0, 16378⟩,
  ⟨180, 187, 0, 16378⟩,
  ⟨187, 194, 0, 16378⟩,
  ⟨194, 198, 0, 16378⟩,
  ⟨198, 202, 0, 16378⟩,
  ⟨202, 209, 0, 16378⟩,
  ⟨209, 216, 0, 16378⟩,
  ⟨216, 223, 0, 16378⟩,
  ⟨223, 227, 0, 16378⟩,
  ⟨227, 231, 0, 16378⟩,
  ⟨231, 238, 0, 16378⟩,
  ⟨238, 245, 0, 16378⟩,
  ⟨245, 252, 0, 16378⟩,
  ⟨252, 256, 0, 16378⟩,
  ⟨256, 260, 0, 16378⟩,
  ⟨260, 267, 0, 16378⟩,
  ⟨267, 274, 0, 16378⟩,
  ⟨274, 281, 0, 16378⟩,
  ⟨57, 58, 0, 8189⟩,
  ⟨58, 60, 0, 8189⟩,
  ⟨60, 61, 0, 8189⟩,
  ⟨61, 62, 0, 8189⟩,
  ⟨62, 64, 0, 8189⟩,
  ⟨64, 65, 0, 8189⟩,
  ⟨65, 67, 0, 8189⟩,
  ⟨67, 69, 0, 8189⟩,
  ⟨69, 71, 0, 8189⟩,
  ⟨71, 74, 0, 8189⟩,
  ⟨74, 76, 0, 8189⟩,
  ⟨76, 78, 0, 8189⟩,
  ⟨78, 80, 0, 8189⟩,
  ⟨80, 82, 0, 8189⟩,
  ⟨82, 84, 0, 8189⟩,
  ⟨84, 86, 0, 8189⟩,
  ⟨86, 89, 0, 8189⟩,
  ⟨89, 91, 0, 8189⟩,
  ⟨91, 93, 0, 8189⟩,
  ⟨93, 96, 0, 8189⟩,
  ⟨96, 98, 0, 8189⟩,
  ⟨98, 100, 0, 8189⟩,
  ⟨100, 103, 0, 8189⟩,
  ⟨103, 105, 0, 8189⟩,
  ⟨105, 107, 0, 8189⟩,
  ⟨107, 109, 0, 8189⟩,
  ⟨109, 111, 0, 8189⟩,
  ⟨111, 113, 0, 8189⟩,
  ⟨113, 115, 0, 8189⟩,
  ⟨115, 116, 0, 8189⟩,
  ⟨116, 118, 0, 8189⟩,
  ⟨118, 120, 0, 8189⟩,
  ⟨120, 122, 0, 8189⟩,
  ⟨122, 123, 0, 8189⟩,
  ⟨123, 125, 0, 8189⟩,
  ⟨125, 126, 0, 8189⟩,
  ⟨126, 127, 0, 8189⟩,
  ⟨128, 129, 0, 8189⟩,
  ⟨130, 132, 0, 8189⟩,
  ⟨132, 134, 0, 8189⟩,
  ⟨134, 136, 0, 8189⟩,
  ⟨136, 138, 0, 8189⟩,
  ⟨138, 140, 0, 8189⟩,
  ⟨140, 142, 0, 8189⟩,
  ⟨142, 144, 0, 8189⟩,
  ⟨144, 147, 0, 8189⟩,
  ⟨147, 149, 0, 8189⟩,
  ⟨151, 154, 0, 8189⟩,
  ⟨0, 1, 0, 4094⟩,
  ⟨1, 3, 0, 4094⟩,
  ⟨3, 5, 0, 4094⟩,
  ⟨5, 7, 0, 4094⟩,
  ⟨7, 8, 0, 4094⟩,
  ⟨8, 10, 0, 4094⟩,
  ⟨10, 12, 0, 4094⟩,
  ⟨12, 14, 0, 4094⟩,
  ⟨14, 15, 0, 4094⟩,
  ⟨15, 17, 0, 4094⟩,
  ⟨17, 19, 0, 4094⟩,
  ⟨19, 21, 0, 4094⟩,
  ⟨21, 22, 0, 4094⟩,
  ⟨22, 24, 0, 4094⟩,
  ⟨28, 29, 0, 4094⟩,
  ⟨29, 31, 0, 4094⟩,
  ⟨31, 33, 0, 4094⟩,
  ⟨33, 35, 0, 4094⟩,
  ⟨35, 38, 0, 4094⟩,
  ⟨38, 40, 0, 4094⟩,
  ⟨40, 42, 0, 4094⟩,
  ⟨42, 45, 0, 4094⟩,
  ⟨45, 47, 0, 4094⟩,
  ⟨47, 49, 0, 4094⟩,
  ⟨49, 51, 0, 4094⟩,
  ⟨51, 53, 0, 4094⟩,
  ⟨53, 55, 0, 4094⟩,
  ⟨55, 57, 0, 4094⟩,
  ⟨127, 128, 0, 4094⟩,
  ⟨129, 130, 0, 4094⟩,
  ⟨24, 26, 0, 2047⟩,
  ⟨26, 28, 0, 2047⟩,
  ⟨24, 26, 2047, 4094⟩,
  ⟨26, 28, 2047, 4094⟩,
  ⟨0, 1, 4094, 8189⟩,
  ⟨1, 3, 4094, 8189⟩,
  ⟨3, 5, 4094, 8189⟩,
  ⟨5, 7, 4094, 8189⟩,
  ⟨7, 8, 4094, 8189⟩,
  ⟨8, 10, 4094, 8189⟩,
  ⟨10, 12, 4094, 8189⟩,
  ⟨12, 14, 4094, 8189⟩,
  ⟨14, 15, 4094, 8189⟩,
  ⟨15, 17, 4094, 8189⟩,
  ⟨21, 22, 4094, 8189⟩,
  ⟨28, 29, 4094, 8189⟩,
  ⟨29, 31, 4094, 8189⟩,
  ⟨31, 33, 4094, 8189⟩,
  ⟨33, 35, 4094, 8189⟩,
  ⟨35, 36, 4094, 8189⟩,
  ⟨55, 57, 4094, 8189⟩,
  ⟨127, 128, 4094, 8189⟩,
  ⟨129, 130, 4094, 8189⟩,
  ⟨17, 19, 4094, 6141⟩,
  ⟨19, 21, 4094, 6141⟩,
  ⟨22, 24, 4094, 6141⟩,
  ⟨24, 26, 4094, 6141⟩,
  ⟨26, 28, 4094, 6141⟩,
  ⟨36, 38, 4094, 6141⟩,
  ⟨38, 40, 4094, 6141⟩,
  ⟨40, 42, 4094, 6141⟩,
  ⟨42, 43, 4094, 6141⟩,
  ⟨43, 45, 4094, 6141⟩,
  ⟨45, 47, 4094, 6141⟩,
  ⟨47, 49, 4094, 6141⟩,
  ⟨49, 51, 4094, 6141⟩,
  ⟨51, 53, 4094, 6141⟩,
  ⟨53, 55, 4094, 6141⟩,
  ⟨17, 19, 6141, 8189⟩,
  ⟨19, 21, 6141, 8189⟩,
  ⟨22, 24, 6141, 8189⟩,
  ⟨24, 26, 6141, 8189⟩,
  ⟨26, 28, 6141, 8189⟩,
  ⟨36, 38, 6141, 8189⟩,
  ⟨38, 40, 6141, 8189⟩,
  ⟨40, 41, 6141, 8189⟩,
  ⟨41, 42, 6141, 8189⟩,
  ⟨42, 43, 6141, 8189⟩,
  ⟨43, 44, 6141, 8189⟩,
  ⟨44, 45, 6141, 8189⟩,
  ⟨45, 47, 6141, 8189⟩,
  ⟨47, 49, 6141, 8189⟩,
  ⟨49, 51, 6141, 8189⟩,
  ⟨51, 53, 6141, 8189⟩,
  ⟨53, 55, 6141, 8189⟩,
  ⟨57, 60, 8189, 16378⟩,
  ⟨60, 62, 8189, 16378⟩,
  ⟨62, 64, 8189, 16378⟩,
  ⟨64, 67, 8189, 16378⟩,
  ⟨67, 69, 8189, 16378⟩,
  ⟨69, 71, 8189, 16378⟩,
  ⟨71, 74, 8189, 16378⟩,
  ⟨74, 76, 8189, 16378⟩,
  ⟨76, 78, 8189, 16378⟩,
  ⟨78, 80, 8189, 16378⟩,
  ⟨80, 82, 8189, 16378⟩,
  ⟨82, 84, 8189, 16378⟩,
  ⟨84, 86, 8189, 16378⟩,
  ⟨86, 89, 8189, 16378⟩,
  ⟨89, 91, 8189, 16378⟩,
  ⟨91, 93, 8189, 16378⟩,
  ⟨93, 96, 8189, 16378⟩,
  ⟨96, 98, 8189, 16378⟩,
  ⟨98, 100, 8189, 16378⟩,
  ⟨100, 103, 8189, 16378⟩,
  ⟨103, 105, 8189, 16378⟩,
  ⟨105, 107, 8189, 16378⟩,
  ⟨107, 109, 8189, 16378⟩,
  ⟨109, 111, 8189, 16378⟩,
  ⟨111, 113, 8189, 16378⟩,
  ⟨113, 115, 8189, 16378⟩,
  ⟨115, 118, 8189, 16378⟩,
  ⟨118, 120, 8189, 16378⟩,
  ⟨120, 122, 8189, 16378⟩,
  ⟨122, 125, 8189, 16378⟩,
  ⟨125, 127, 8189, 16378⟩,
  ⟨127, 129, 8189, 16378⟩,
  ⟨129, 132, 8189, 16378⟩,
  ⟨132, 134, 8189, 16378⟩,
  ⟨134, 136, 8189, 16378⟩,
  ⟨136, 138, 8189, 16378⟩,
  ⟨138, 140, 8189, 16378⟩,
  ⟨140, 142, 8189, 16378⟩,
  ⟨142, 144, 8189, 16378⟩,
  ⟨144, 147, 8189, 16378⟩,
  ⟨147, 149, 8189, 16378⟩,
  ⟨151, 154, 8189, 16378⟩,
  ⟨0, 1, 8189, 12283⟩,
  ⟨1, 3, 8189, 12283⟩,
  ⟨3, 5, 8189, 12283⟩,
  ⟨5, 7, 8189, 12283⟩,
  ⟨7, 8, 8189, 12283⟩,
  ⟨8, 10, 8189, 12283⟩,
  ⟨10, 12, 8189, 12283⟩,
  ⟨12, 14, 8189, 12283⟩,
  ⟨14, 15, 8189, 12283⟩,
  ⟨15, 17, 8189, 12283⟩,
  ⟨17, 19, 8189, 12283⟩,
  ⟨19, 21, 8189, 12283⟩,
  ⟨21, 24, 8189, 12283⟩,
  ⟨24, 26, 8189, 12283⟩,
  ⟨26, 28, 8189, 12283⟩,
  ⟨28, 29, 8189, 12283⟩,
  ⟨29, 31, 8189, 12283⟩,
  ⟨31, 33, 8189, 10236⟩,
  ⟨33, 35, 8189, 10236⟩,
  ⟨35, 36, 8189, 10236⟩,
  ⟨36, 37, 8189, 10236⟩,
  ⟨37, 38, 8189, 10236⟩,
  ⟨38, 39, 8189, 10236⟩,
  ⟨39, 40, 8189, 10236⟩,
  ⟨43, 44, 8189, 10236⟩,
  ⟨44, 45, 8189, 10236⟩,
  ⟨45, 46, 8189, 10236⟩,
  ⟨46, 47, 8189, 10236⟩,
  ⟨47, 49, 8189, 10236⟩,
  ⟨49, 51, 8189, 10236⟩,
  ⟨51, 53, 8189, 10236⟩,
  ⟨53, 55, 8189, 10236⟩,
  ⟨55, 57, 8189, 10236⟩,
  ⟨40, 41, 8189, 9212⟩,
  ⟨41, 42, 8189, 9212⟩,
  ⟨42, 43, 8189, 9212⟩,
  ⟨40, 41, 9212, 10236⟩,
  ⟨41, 42, 9212, 10236⟩,
  ⟨42, 43, 9212, 10236⟩,
  ⟨31, 33, 10236, 12283⟩,
  ⟨33, 35, 10236, 12283⟩,
  ⟨35, 36, 10236, 12283⟩,
  ⟨36, 37, 10236, 12283⟩,
  ⟨37, 38, 10236, 12283⟩,
  ⟨43, 44, 10236, 12283⟩,
  ⟨44, 45, 10236, 12283⟩,
  ⟨45, 46, 10236, 12283⟩,
  ⟨46, 47, 10236, 12283⟩,
  ⟨47, 48, 10236, 12283⟩,
  ⟨48, 49, 10236, 12283⟩,
  ⟨49, 51, 10236, 12283⟩,
  ⟨51, 53, 10236, 12283⟩,
  ⟨53, 55, 10236, 12283⟩,
  ⟨55, 57, 10236, 12283⟩,
  ⟨38, 39, 10236, 11259⟩,
  ⟨39, 40, 10236, 11259⟩,
  ⟨40, 41, 10236, 11259⟩,
  ⟨41, 42, 10236, 11259⟩,
  ⟨42, 43, 10236, 11259⟩,
  ⟨38, 39, 11259, 12283⟩,
  ⟨39, 40, 11259, 12283⟩,
  ⟨40, 41, 11259, 12283⟩,
  ⟨41, 42, 11259, 12283⟩,
  ⟨42, 43, 11259, 12283⟩,
  ⟨0, 3, 12283, 16378⟩,
  ⟨3, 5, 12283, 16378⟩,
  ⟨5, 7, 12283, 16378⟩,
  ⟨7, 10, 12283, 16378⟩,
  ⟨10, 12, 12283, 16378⟩,
  ⟨12, 14, 12283, 16378⟩,
  ⟨14, 15, 12283, 16378⟩,
  ⟨15, 17, 12283, 14330⟩,
  ⟨17, 19, 12283, 14330⟩,
  ⟨19, 21, 12283, 14330⟩,
  ⟨21, 22, 12283, 14330⟩,
  ⟨22, 24, 12283, 14330⟩,
  ⟨24, 26, 12283, 14330⟩,
  ⟨26, 28, 12283, 14330⟩,
  ⟨28, 29, 12283, 14330⟩,
  ⟨29, 31, 12283, 14330⟩,
  ⟨31, 33, 12283, 14330⟩,
  ⟨33, 35, 12283, 14330⟩,
  ⟨35, 36, 12283, 14330⟩,
  ⟨36, 38, 12283, 14330⟩,
  ⟨38, 40, 12283, 14330⟩,
  ⟨40, 42, 12283, 14330⟩,
  ⟨42, 43, 12283, 14330⟩,
  ⟨43, 45, 12283, 14330⟩,
  ⟨45, 47, 12283, 14330⟩,
  ⟨47, 48, 12283, 14330⟩,
  ⟨48, 49, 12283, 14330⟩,
  ⟨49, 51, 12283, 14330⟩,
  ⟨51, 53, 12283, 14330⟩,
  ⟨53, 54, 12283, 14330⟩,
  ⟨54, 55, 12283, 14330⟩,
  ⟨55, 56, 12283, 14330⟩,
  ⟨56, 57, 12283, 14330⟩,
  ⟨15, 17, 14330, 16378⟩,
  ⟨17, 19, 14330, 16378⟩,
  ⟨19, 21, 14330, 16378⟩,
  ⟨21, 22, 14330, 16378⟩,
  ⟨22, 24, 14330, 16378⟩,
  ⟨24, 26, 14330, 16378⟩,
  ⟨26, 28, 14330, 16378⟩,
  ⟨28, 29, 14330, 16378⟩,
  ⟨29, 31, 14330, 16378⟩,
  ⟨31, 33, 14330, 16378⟩,
  ⟨33, 35, 14330, 16378⟩,
  ⟨35, 36, 14330, 16378⟩,
  ⟨36, 38, 14330, 16378⟩,
  ⟨38, 40, 14330, 16378⟩,
  ⟨40, 42, 14330, 16378⟩,
  ⟨42, 43, 14330, 16378⟩,
  ⟨43, 45, 14330, 16378⟩,
  ⟨45, 47, 14330, 16378⟩,
  ⟨47, 49, 14330, 16378⟩,
  ⟨49, 50, 14330, 16378⟩,
  ⟨50, 51, 14330, 16378⟩,
  ⟨51, 52, 14330, 16378⟩,
  ⟨52, 53, 14330, 16378⟩,
  ⟨53, 54, 14330, 16378⟩,
  ⟨54, 55, 14330, 16378⟩,
  ⟨55, 56, 14330, 15354⟩,
  ⟨56, 57, 14330, 15354⟩,
  ⟨55, 56, 15354, 16378⟩,
  ⟨56, 57, 15354, 16378⟩,
  ⟨91, 93, 16378, 32757⟩,
  ⟨96, 100, 16378, 32757⟩,
  ⟨118, 120, 16378, 32757⟩,
  ⟨120, 122, 16378, 32757⟩,
  ⟨122, 125, 16378, 32757⟩,
  ⟨125, 129, 16378, 32757⟩,
  ⟨132, 136, 16378, 32757⟩,
  ⟨138, 140, 16378, 32757⟩,
  ⟨149, 151, 16378, 32757⟩,
  ⟨151, 154, 16378, 32757⟩,
  ⟨154, 158, 16378, 32757⟩,
  ⟨158, 161, 16378, 32757⟩,
  ⟨161, 165, 16378, 32757⟩,
  ⟨165, 169, 16378, 32757⟩,
  ⟨169, 173, 16378, 32757⟩,
  ⟨173, 180, 16378, 32757⟩,
  ⟨180, 187, 16378, 32757⟩,
  ⟨187, 194, 16378, 32757⟩,
  ⟨194, 198, 16378, 32757⟩,
  ⟨198, 202, 16378, 32757⟩,
  ⟨202, 209, 16378, 32757⟩,
  ⟨209, 216, 16378, 32757⟩,
  ⟨216, 223, 16378, 32757⟩,
  ⟨223, 227, 16378, 32757⟩,
  ⟨227, 231, 16378, 32757⟩,
  ⟨231, 238, 16378, 32757⟩,
  ⟨238, 245, 16378, 32757⟩,
  ⟨245, 252, 16378, 32757⟩,
  ⟨252, 256, 16378, 32757⟩,
  ⟨256, 260, 16378, 32757⟩,
  ⟨260, 267, 16378, 32757⟩,
  ⟨267, 274, 16378, 32757⟩,
  ⟨274, 281, 16378, 32757⟩,
  ⟨53, 55, 16378, 24567⟩,
  ⟨55, 57, 16378, 24567⟩,
  ⟨57, 58, 16378, 24567⟩,
  ⟨58, 59, 16378, 24567⟩,
  ⟨59, 60, 16378, 24567⟩,
  ⟨60, 62, 16378, 24567⟩,
  ⟨62, 64, 16378, 24567⟩,
  ⟨64, 65, 16378, 24567⟩,
  ⟨65, 66, 16378, 24567⟩,
  ⟨66, 67, 16378, 24567⟩,
  ⟨67, 69, 16378, 24567⟩,
  ⟨69, 71, 16378, 24567⟩,
  ⟨71, 72, 16378, 24567⟩,
  ⟨72, 74, 16378, 24567⟩,
  ⟨74, 76, 16378, 24567⟩,
  ⟨76, 78, 16378, 24567⟩,
  ⟨78, 80, 16378, 24567⟩,
  ⟨80, 82, 16378, 24567⟩,
  ⟨82, 84, 16378, 24567⟩,
  ⟨84, 86, 16378, 24567⟩,
  ⟨86, 89, 16378, 24567⟩,
  ⟨89, 91, 16378, 24567⟩,
  ⟨93, 96, 16378, 24567⟩,
  ⟨100, 103, 16378, 24567⟩,
  ⟨103, 105, 16378, 24567⟩,
  ⟨105, 107, 16378, 24567⟩,
  ⟨107, 109, 16378, 24567⟩,
  ⟨109, 111, 16378, 24567⟩,
  ⟨111, 113, 16378, 24567⟩,
  ⟨113, 115, 16378, 24567⟩,
  ⟨115, 118, 16378, 24567⟩,
  ⟨129, 132, 16378, 24567⟩,
  ⟨136, 138, 16378, 24567⟩,
  ⟨140, 142, 16378, 24567⟩,
  ⟨142, 144, 16378, 24567⟩,
  ⟨144, 147, 16378, 24567⟩,
  ⟨147, 149, 16378, 24567⟩,
  ⟨0, 3, 16378, 20472⟩,
  ⟨3, 5, 16378, 20472⟩,
  ⟨5, 7, 16378, 20472⟩,
  ⟨7, 10, 16378, 20472⟩,
  ⟨10, 12, 16378, 20472⟩,
  ⟨12, 14, 16378, 20472⟩,
  ⟨14, 17, 16378, 20472⟩,
  ⟨17, 19, 16378, 20472⟩,
  ⟨19, 21, 16378, 20472⟩,
  ⟨21, 24, 16378, 20472⟩,
  ⟨24, 26, 16378, 20472⟩,
  ⟨26, 28, 16378, 20472⟩,
  ⟨28, 29, 16378, 20472⟩,
  ⟨29, 31, 16378, 20472⟩,
  ⟨31, 33, 16378, 20472⟩,
  ⟨35, 36, 16378, 20472⟩,
  ⟨51, 53, 16378, 20472⟩,
  ⟨33, 35, 16378, 18425⟩,
  ⟨36, 38, 16378, 18425⟩,
  ⟨38, 40, 16378, 18425⟩,
  ⟨40, 42, 16378, 18425⟩,
  ⟨42, 43, 16378, 18425⟩,
  ⟨43, 45, 16378, 18425⟩,
  ⟨45, 46, 16378, 18425⟩,
  ⟨46, 47, 16378, 18425⟩,
  ⟨47, 48, 16378, 18425⟩,
  ⟨48, 49, 16378, 18425⟩,
  ⟨49, 50, 16378, 17401⟩,
  ⟨50, 51, 16378, 17401⟩,
  ⟨49, 50, 17401, 18425⟩,
  ⟨50, 51, 17401, 18425⟩,
  ⟨33, 35, 18425, 20472⟩,
  ⟨36, 38, 18425, 20472⟩,
  ⟨38, 40, 18425, 20472⟩,
  ⟨40, 42, 18425, 20472⟩,
  ⟨42, 43, 18425, 20472⟩,
  ⟨43, 45, 18425, 20472⟩,
  ⟨45, 47, 18425, 20472⟩,
  ⟨47, 49, 18425, 20472⟩,
  ⟨49, 51, 18425, 20472⟩,
  ⟨0, 3, 20472, 24567⟩,
  ⟨3, 5, 20472, 24567⟩,
  ⟨5, 7, 20472, 24567⟩,
  ⟨7, 10, 20472, 24567⟩,
  ⟨10, 12, 20472, 24567⟩,
  ⟨12, 14, 20472, 24567⟩,
  ⟨14, 17, 20472, 24567⟩,
  ⟨17, 19, 20472, 24567⟩,
  ⟨21, 22, 20472, 24567⟩,
  ⟨28, 29, 20472, 24567⟩,
  ⟨35, 36, 20472, 24567⟩,
  ⟨49, 51, 20472, 24567⟩,
  ⟨51, 53, 20472, 24567⟩,
  ⟨19, 21, 20472, 22519⟩,
  ⟨22, 24, 20472, 22519⟩,
  ⟨24, 26, 20472, 22519⟩,
  ⟨26, 28, 20472, 22519⟩,
  ⟨29, 31, 20472, 22519⟩,
  ⟨31, 33, 20472, 22519⟩,
  ⟨33, 35, 20472, 22519⟩,
  ⟨36, 38, 20472, 22519⟩,
  ⟨38, 40, 20472, 22519⟩,
  ⟨40, 42, 20472, 22519⟩,
  ⟨42, 43, 20472, 22519⟩,
  ⟨43, 44, 20472, 22519⟩,
  ⟨44, 45, 20472, 22519⟩,
  ⟨45, 46, 20472, 22519⟩,
  ⟨46, 47, 20472, 22519⟩,
  ⟨47, 48, 20472, 22519⟩,
  ⟨48, 49, 20472, 22519⟩,
  ⟨19, 21, 22519, 24567⟩,
  ⟨22, 24, 22519, 24567⟩,
  ⟨24, 26, 22519, 24567⟩,
  ⟨26, 28, 22519, 24567⟩,
  ⟨29, 31, 22519, 24567⟩,
  ⟨31, 33, 22519, 24567⟩,
  ⟨33, 35, 22519, 24567⟩,
  ⟨36, 38, 22519, 24567⟩,
  ⟨38, 40, 22519, 24567⟩,
  ⟨40, 42, 22519, 24567⟩,
  ⟨42, 43, 22519, 24567⟩,
  ⟨43, 45, 22519, 24567⟩,
  ⟨45, 47, 22519, 24567⟩,
  ⟨47, 48, 22519, 24567⟩,
  ⟨48, 49, 22519, 24567⟩,
  ⟨50, 51, 24567, 32757⟩,
  ⟨51, 52, 24567, 32757⟩,
  ⟨52, 53, 24567, 32757⟩,
  ⟨53, 54, 24567, 32757⟩,
  ⟨54, 55, 24567, 32757⟩,
  ⟨55, 57, 24567, 32757⟩,
  ⟨58, 60, 24567, 32757⟩,
  ⟨61, 62, 24567, 32757⟩,
  ⟨63, 64, 24567, 32757⟩,
  ⟨65, 67, 24567, 32757⟩,
  ⟨68, 69, 24567, 32757⟩,
  ⟨70, 71, 24567, 32757⟩,
  ⟨72, 74, 24567, 32757⟩,
  ⟨75, 76, 24567, 32757⟩,
  ⟨77, 78, 24567, 32757⟩,
  ⟨79, 80, 24567, 32757⟩,
  ⟨81, 82, 24567, 32757⟩,
  ⟨83, 84, 24567, 32757⟩,
  ⟨85, 86, 24567, 32757⟩,
  ⟨87, 89, 24567, 32757⟩,
  ⟨94, 96, 24567, 32757⟩,
  ⟨101, 103, 24567, 32757⟩,
  ⟨104, 105, 24567, 32757⟩,
  ⟨106, 107, 24567, 32757⟩,
  ⟨108, 109, 24567, 32757⟩,
  ⟨110, 111, 24567, 32757⟩,
  ⟨112, 113, 24567, 32757⟩,
  ⟨113, 114, 24567, 32757⟩,
  ⟨114, 115, 24567, 32757⟩,
  ⟨115, 116, 24567, 32757⟩,
  ⟨116, 117, 24567, 32757⟩,
  ⟨117, 118, 24567, 32757⟩,
  ⟨129, 132, 24567, 32757⟩,
  ⟨136, 138, 24567, 32757⟩,
  ⟨140, 142, 24567, 32757⟩,
  ⟨142, 144, 24567, 32757⟩,
  ⟨144, 147, 24567, 32757⟩,
  ⟨147, 149, 24567, 32757⟩,
  ⟨0, 1, 24567, 28662⟩,
  ⟨7, 8, 24567, 28662⟩,
  ⟨14, 15, 24567, 28662⟩,
  ⟨49, 50, 24567, 28662⟩,
  ⟨57, 58, 24567, 28662⟩,
  ⟨60, 61, 24567, 28662⟩,
  ⟨62, 63, 24567, 28662⟩,
  ⟨64, 65, 24567, 28662⟩,
  ⟨67, 68, 24567, 28662⟩,
  ⟨69, 70, 24567, 28662⟩,
  ⟨71, 72, 24567, 28662⟩,
  ⟨74, 75, 24567, 28662⟩,
  ⟨76, 77, 24567, 28662⟩,
  ⟨78, 79, 24567, 28662⟩,
  ⟨80, 81, 24567, 28662⟩,
  ⟨82, 83, 24567, 28662⟩,
  ⟨84, 85, 24567, 28662⟩,
  ⟨86, 87, 24567, 28662⟩,
  ⟨89, 90, 24567, 28662⟩,
  ⟨90, 91, 24567, 28662⟩,
  ⟨93, 94, 24567, 28662⟩,
  ⟨100, 101, 24567, 28662⟩,
  ⟨103, 104, 24567, 28662⟩,
  ⟨105, 106, 24567, 28662⟩,
  ⟨107, 108, 24567, 28662⟩,
  ⟨109, 110, 24567, 28662⟩,
  ⟨111, 112, 24567, 28662⟩,
  ⟨1, 3, 24567, 26614⟩,
  ⟨3, 5, 24567, 26614⟩,
  ⟨5, 7, 24567, 26614⟩,
  ⟨8, 10, 24567, 26614⟩,
  ⟨10, 12, 24567, 26614⟩,
  ⟨12, 14, 24567, 26614⟩,
  ⟨15, 17, 24567, 26614⟩,
  ⟨17, 19, 24567, 26614⟩,
  ⟨19, 21, 24567, 26614⟩,
  ⟨21, 22, 24567, 26614⟩,
  ⟨22, 24, 24567, 26614⟩,
  ⟨24, 26, 24567, 26614⟩,
  ⟨26, 28, 24567, 26614⟩,
  ⟨28, 29, 24567, 26614⟩,
  ⟨29, 31, 24567, 26614⟩,
  ⟨31, 33, 24567, 26614⟩,
  ⟨33, 35, 24567, 26614⟩,
  ⟨35, 36, 24567, 26614⟩,
  ⟨36, 38, 24567, 26614⟩,
  ⟨38, 40, 24567, 26614⟩,
  ⟨40, 42, 24567, 26614⟩,
  ⟨42, 43, 24567, 26614⟩,
  ⟨43, 44, 24567, 26614⟩,
  ⟨44, 45, 24567, 26614⟩,
  ⟨45, 46, 24567, 26614⟩,
  ⟨46, 47, 24567, 26614⟩,
  ⟨47, 48, 24567, 26614⟩,
  ⟨48, 49, 24567, 26614⟩,
  ⟨1, 3, 26614, 28662⟩,
  ⟨3, 5, 26614, 28662⟩,
  ⟨5, 7, 26614, 28662⟩,
  ⟨8, 10, 26614, 28662⟩,
  ⟨10, 12, 26614, 28662⟩,
  ⟨12, 14, 26614, 28662⟩,
  ⟨15, 17, 26614, 28662⟩,
  ⟨17, 19, 26614, 28662⟩,
  ⟨19, 21, 26614, 28662⟩,
  ⟨21, 22, 26614, 28662⟩,
  ⟨22, 24, 26614, 28662⟩,
  ⟨24, 26, 26614, 28662⟩,
  ⟨26, 28, 26614, 28662⟩,
  ⟨28, 29, 26614, 28662⟩,
  ⟨29, 31, 26614, 28662⟩,
  ⟨31, 33, 26614, 28662⟩,
  ⟨33, 35, 26614, 28662⟩,
  ⟨35, 36, 26614, 28662⟩,
  ⟨36, 38, 26614, 28662⟩,
  ⟨38, 40, 26614, 28662⟩,
  ⟨40, 42, 26614, 28662⟩,
  ⟨42, 43, 26614, 28662⟩,
  ⟨43, 44, 26614, 28662⟩,
  ⟨44, 45, 26614, 28662⟩,
  ⟨45, 46, 26614, 28662⟩,
  ⟨46, 47, 26614, 28662⟩,
  ⟨47, 48, 26614, 28662⟩,
  ⟨48, 49, 26614, 28662⟩,
  ⟨0, 1, 28662, 32757⟩,
  ⟨7, 8, 28662, 32757⟩,
  ⟨14, 15, 28662, 32757⟩,
  ⟨21, 22, 28662, 32757⟩,
  ⟨28, 29, 28662, 32757⟩,
  ⟨35, 36, 28662, 32757⟩,
  ⟨57, 58, 28662, 32757⟩,
  ⟨60, 61, 28662, 32757⟩,
  ⟨62, 63, 28662, 32757⟩,
  ⟨64, 65, 28662, 32757⟩,
  ⟨67, 68, 28662, 32757⟩,
  ⟨69, 70, 28662, 32757⟩,
  ⟨71, 72, 28662, 32757⟩,
  ⟨74, 75, 28662, 32757⟩,
  ⟨76, 77, 28662, 32757⟩,
  ⟨78, 79, 28662, 32757⟩,
  ⟨80, 81, 28662, 32757⟩,
  ⟨82, 83, 28662, 32757⟩,
  ⟨84, 85, 28662, 32757⟩,
  ⟨86, 87, 28662, 32757⟩,
  ⟨89, 90, 28662, 32757⟩,
  ⟨90, 91, 28662, 32757⟩,
  ⟨93, 94, 28662, 32757⟩,
  ⟨100, 101, 28662, 32757⟩,
  ⟨103, 104, 28662, 32757⟩,
  ⟨105, 106, 28662, 32757⟩,
  ⟨107, 108, 28662, 32757⟩,
  ⟨109, 110, 28662, 32757⟩,
  ⟨111, 112, 28662, 32757⟩,
  ⟨1, 3, 28662, 30709⟩,
  ⟨3, 5, 28662, 30709⟩,
  ⟨5, 7, 28662, 30709⟩,
  ⟨8, 10, 28662, 30709⟩,
  ⟨10, 12, 28662, 30709⟩,
  ⟨12, 14, 28662, 30709⟩,
  ⟨15, 17, 28662, 30709⟩,
  ⟨17, 19, 28662, 30709⟩,
  ⟨19, 21, 28662, 30709⟩,
  ⟨22, 24, 28662, 30709⟩,
  ⟨24, 26, 28662, 30709⟩,
  ⟨26, 28, 28662, 30709⟩,
  ⟨29, 31, 28662, 30709⟩,
  ⟨31, 33, 28662, 30709⟩,
  ⟨33, 35, 28662, 30709⟩,
  ⟨36, 38, 28662, 30709⟩,
  ⟨38, 40, 28662, 30709⟩,
  ⟨40, 42, 28662, 30709⟩,
  ⟨42, 43, 28662, 30709⟩,
  ⟨43, 45, 28662, 30709⟩,
  ⟨45, 46, 28662, 30709⟩,
  ⟨46, 47, 28662, 30709⟩,
  ⟨47, 48, 28662, 30709⟩,
  ⟨48, 49, 28662, 30709⟩,
  ⟨49, 50, 28662, 30709⟩,
  ⟨1, 3, 30709, 32757⟩,
  ⟨3, 5, 30709, 32757⟩,
  ⟨5, 7, 30709, 32757⟩,
  ⟨8, 10, 30709, 32757⟩,
  ⟨10, 12, 30709, 32757⟩,
  ⟨12, 14, 30709, 32757⟩,
  ⟨15, 17, 30709, 32757⟩,
  ⟨17, 19, 30709, 32757⟩,
  ⟨19, 21, 30709, 32757⟩,
  ⟨22, 24, 30709, 32757⟩,
  ⟨24, 26, 30709, 32757⟩,
  ⟨26, 28, 30709, 32757⟩,
  ⟨29, 31, 30709, 32757⟩,
  ⟨31, 33, 30709, 32757⟩,
  ⟨33, 35, 30709, 32757⟩,
  ⟨36, 38, 30709, 32757⟩,
  ⟨38, 40, 30709, 32757⟩,
  ⟨40, 42, 30709, 32757⟩,
  ⟨42, 43, 30709, 32757⟩,
  ⟨43, 45, 30709, 32757⟩,
  ⟨45, 46, 30709, 32757⟩,
  ⟨46, 47, 30709, 32757⟩,
  ⟨47, 48, 30709, 32757⟩,
  ⟨48, 49, 30709, 32757⟩,
  ⟨49, 50, 30709, 32757⟩
]

private theorem strip0 : Covers rects 0 1 32757 :=
  covers_strip rects 0 1 32757 (by decide) (by decide)

private theorem strip1 : Covers rects 1 3 32757 :=
  covers_strip rects 1 3 32757 (by decide) (by decide)

private theorem strip2 : Covers rects 3 5 32757 :=
  covers_strip rects 3 5 32757 (by decide) (by decide)

private theorem strip3 : Covers rects 5 7 32757 :=
  covers_strip rects 5 7 32757 (by decide) (by decide)

private theorem strip4 : Covers rects 7 8 32757 :=
  covers_strip rects 7 8 32757 (by decide) (by decide)

private theorem strip5 : Covers rects 8 10 32757 :=
  covers_strip rects 8 10 32757 (by decide) (by decide)

private theorem strip6 : Covers rects 10 12 32757 :=
  covers_strip rects 10 12 32757 (by decide) (by decide)

private theorem strip7 : Covers rects 12 14 32757 :=
  covers_strip rects 12 14 32757 (by decide) (by decide)

private theorem strip8 : Covers rects 14 15 32757 :=
  covers_strip rects 14 15 32757 (by decide) (by decide)

private theorem strip9 : Covers rects 15 17 32757 :=
  covers_strip rects 15 17 32757 (by decide) (by decide)

private theorem strip10 : Covers rects 17 19 32757 :=
  covers_strip rects 17 19 32757 (by decide) (by decide)

private theorem strip11 : Covers rects 19 21 32757 :=
  covers_strip rects 19 21 32757 (by decide) (by decide)

private theorem strip12 : Covers rects 21 22 32757 :=
  covers_strip rects 21 22 32757 (by decide) (by decide)

private theorem strip13 : Covers rects 22 24 32757 :=
  covers_strip rects 22 24 32757 (by decide) (by decide)

private theorem strip14 : Covers rects 24 26 32757 :=
  covers_strip rects 24 26 32757 (by decide) (by decide)

private theorem strip15 : Covers rects 26 28 32757 :=
  covers_strip rects 26 28 32757 (by decide) (by decide)

private theorem strip16 : Covers rects 28 29 32757 :=
  covers_strip rects 28 29 32757 (by decide) (by decide)

private theorem strip17 : Covers rects 29 31 32757 :=
  covers_strip rects 29 31 32757 (by decide) (by decide)

private theorem strip18 : Covers rects 31 33 32757 :=
  covers_strip rects 31 33 32757 (by decide) (by decide)

private theorem strip19 : Covers rects 33 35 32757 :=
  covers_strip rects 33 35 32757 (by decide) (by decide)

private theorem strip20 : Covers rects 35 36 32757 :=
  covers_strip rects 35 36 32757 (by decide) (by decide)

private theorem strip21 : Covers rects 36 37 32757 :=
  covers_strip rects 36 37 32757 (by decide) (by decide)

private theorem strip22 : Covers rects 37 38 32757 :=
  covers_strip rects 37 38 32757 (by decide) (by decide)

private theorem strip23 : Covers rects 38 39 32757 :=
  covers_strip rects 38 39 32757 (by decide) (by decide)

private theorem strip24 : Covers rects 39 40 32757 :=
  covers_strip rects 39 40 32757 (by decide) (by decide)

private theorem strip25 : Covers rects 40 41 32757 :=
  covers_strip rects 40 41 32757 (by decide) (by decide)

private theorem strip26 : Covers rects 41 42 32757 :=
  covers_strip rects 41 42 32757 (by decide) (by decide)

private theorem strip27 : Covers rects 42 43 32757 :=
  covers_strip rects 42 43 32757 (by decide) (by decide)

private theorem strip28 : Covers rects 43 44 32757 :=
  covers_strip rects 43 44 32757 (by decide) (by decide)

private theorem strip29 : Covers rects 44 45 32757 :=
  covers_strip rects 44 45 32757 (by decide) (by decide)

private theorem strip30 : Covers rects 45 46 32757 :=
  covers_strip rects 45 46 32757 (by decide) (by decide)

private theorem strip31 : Covers rects 46 47 32757 :=
  covers_strip rects 46 47 32757 (by decide) (by decide)

private theorem strip32 : Covers rects 47 48 32757 :=
  covers_strip rects 47 48 32757 (by decide) (by decide)

private theorem strip33 : Covers rects 48 49 32757 :=
  covers_strip rects 48 49 32757 (by decide) (by decide)

private theorem strip34 : Covers rects 49 50 32757 :=
  covers_strip rects 49 50 32757 (by decide) (by decide)

private theorem strip35 : Covers rects 50 51 32757 :=
  covers_strip rects 50 51 32757 (by decide) (by decide)

private theorem strip36 : Covers rects 51 52 32757 :=
  covers_strip rects 51 52 32757 (by decide) (by decide)

private theorem strip37 : Covers rects 52 53 32757 :=
  covers_strip rects 52 53 32757 (by decide) (by decide)

private theorem strip38 : Covers rects 53 54 32757 :=
  covers_strip rects 53 54 32757 (by decide) (by decide)

private theorem strip39 : Covers rects 54 55 32757 :=
  covers_strip rects 54 55 32757 (by decide) (by decide)

private theorem strip40 : Covers rects 55 56 32757 :=
  covers_strip rects 55 56 32757 (by decide) (by decide)

private theorem strip41 : Covers rects 56 57 32757 :=
  covers_strip rects 56 57 32757 (by decide) (by decide)

private theorem strip42 : Covers rects 57 58 32757 :=
  covers_strip rects 57 58 32757 (by decide) (by decide)

private theorem strip43 : Covers rects 58 59 32757 :=
  covers_strip rects 58 59 32757 (by decide) (by decide)

private theorem strip44 : Covers rects 59 60 32757 :=
  covers_strip rects 59 60 32757 (by decide) (by decide)

private theorem strip45 : Covers rects 60 61 32757 :=
  covers_strip rects 60 61 32757 (by decide) (by decide)

private theorem strip46 : Covers rects 61 62 32757 :=
  covers_strip rects 61 62 32757 (by decide) (by decide)

private theorem strip47 : Covers rects 62 63 32757 :=
  covers_strip rects 62 63 32757 (by decide) (by decide)

private theorem strip48 : Covers rects 63 64 32757 :=
  covers_strip rects 63 64 32757 (by decide) (by decide)

private theorem strip49 : Covers rects 64 65 32757 :=
  covers_strip rects 64 65 32757 (by decide) (by decide)

private theorem strip50 : Covers rects 65 66 32757 :=
  covers_strip rects 65 66 32757 (by decide) (by decide)

private theorem strip51 : Covers rects 66 67 32757 :=
  covers_strip rects 66 67 32757 (by decide) (by decide)

private theorem strip52 : Covers rects 67 68 32757 :=
  covers_strip rects 67 68 32757 (by decide) (by decide)

private theorem strip53 : Covers rects 68 69 32757 :=
  covers_strip rects 68 69 32757 (by decide) (by decide)

private theorem strip54 : Covers rects 69 70 32757 :=
  covers_strip rects 69 70 32757 (by decide) (by decide)

private theorem strip55 : Covers rects 70 71 32757 :=
  covers_strip rects 70 71 32757 (by decide) (by decide)

private theorem strip56 : Covers rects 71 72 32757 :=
  covers_strip rects 71 72 32757 (by decide) (by decide)

private theorem strip57 : Covers rects 72 74 32757 :=
  covers_strip rects 72 74 32757 (by decide) (by decide)

private theorem strip58 : Covers rects 74 75 32757 :=
  covers_strip rects 74 75 32757 (by decide) (by decide)

private theorem strip59 : Covers rects 75 76 32757 :=
  covers_strip rects 75 76 32757 (by decide) (by decide)

private theorem strip60 : Covers rects 76 77 32757 :=
  covers_strip rects 76 77 32757 (by decide) (by decide)

private theorem strip61 : Covers rects 77 78 32757 :=
  covers_strip rects 77 78 32757 (by decide) (by decide)

private theorem strip62 : Covers rects 78 79 32757 :=
  covers_strip rects 78 79 32757 (by decide) (by decide)

private theorem strip63 : Covers rects 79 80 32757 :=
  covers_strip rects 79 80 32757 (by decide) (by decide)

private theorem strip64 : Covers rects 80 81 32757 :=
  covers_strip rects 80 81 32757 (by decide) (by decide)

private theorem strip65 : Covers rects 81 82 32757 :=
  covers_strip rects 81 82 32757 (by decide) (by decide)

private theorem strip66 : Covers rects 82 83 32757 :=
  covers_strip rects 82 83 32757 (by decide) (by decide)

private theorem strip67 : Covers rects 83 84 32757 :=
  covers_strip rects 83 84 32757 (by decide) (by decide)

private theorem strip68 : Covers rects 84 85 32757 :=
  covers_strip rects 84 85 32757 (by decide) (by decide)

private theorem strip69 : Covers rects 85 86 32757 :=
  covers_strip rects 85 86 32757 (by decide) (by decide)

private theorem strip70 : Covers rects 86 87 32757 :=
  covers_strip rects 86 87 32757 (by decide) (by decide)

private theorem strip71 : Covers rects 87 89 32757 :=
  covers_strip rects 87 89 32757 (by decide) (by decide)

private theorem strip72 : Covers rects 89 90 32757 :=
  covers_strip rects 89 90 32757 (by decide) (by decide)

private theorem strip73 : Covers rects 90 91 32757 :=
  covers_strip rects 90 91 32757 (by decide) (by decide)

private theorem strip74 : Covers rects 91 93 32757 :=
  covers_strip rects 91 93 32757 (by decide) (by decide)

private theorem strip75 : Covers rects 93 94 32757 :=
  covers_strip rects 93 94 32757 (by decide) (by decide)

private theorem strip76 : Covers rects 94 96 32757 :=
  covers_strip rects 94 96 32757 (by decide) (by decide)

private theorem strip77 : Covers rects 96 98 32757 :=
  covers_strip rects 96 98 32757 (by decide) (by decide)

private theorem strip78 : Covers rects 98 100 32757 :=
  covers_strip rects 98 100 32757 (by decide) (by decide)

private theorem strip79 : Covers rects 100 101 32757 :=
  covers_strip rects 100 101 32757 (by decide) (by decide)

private theorem strip80 : Covers rects 101 103 32757 :=
  covers_strip rects 101 103 32757 (by decide) (by decide)

private theorem strip81 : Covers rects 103 104 32757 :=
  covers_strip rects 103 104 32757 (by decide) (by decide)

private theorem strip82 : Covers rects 104 105 32757 :=
  covers_strip rects 104 105 32757 (by decide) (by decide)

private theorem strip83 : Covers rects 105 106 32757 :=
  covers_strip rects 105 106 32757 (by decide) (by decide)

private theorem strip84 : Covers rects 106 107 32757 :=
  covers_strip rects 106 107 32757 (by decide) (by decide)

private theorem strip85 : Covers rects 107 108 32757 :=
  covers_strip rects 107 108 32757 (by decide) (by decide)

private theorem strip86 : Covers rects 108 109 32757 :=
  covers_strip rects 108 109 32757 (by decide) (by decide)

private theorem strip87 : Covers rects 109 110 32757 :=
  covers_strip rects 109 110 32757 (by decide) (by decide)

private theorem strip88 : Covers rects 110 111 32757 :=
  covers_strip rects 110 111 32757 (by decide) (by decide)

private theorem strip89 : Covers rects 111 112 32757 :=
  covers_strip rects 111 112 32757 (by decide) (by decide)

private theorem strip90 : Covers rects 112 113 32757 :=
  covers_strip rects 112 113 32757 (by decide) (by decide)

private theorem strip91 : Covers rects 113 114 32757 :=
  covers_strip rects 113 114 32757 (by decide) (by decide)

private theorem strip92 : Covers rects 114 115 32757 :=
  covers_strip rects 114 115 32757 (by decide) (by decide)

private theorem strip93 : Covers rects 115 116 32757 :=
  covers_strip rects 115 116 32757 (by decide) (by decide)

private theorem strip94 : Covers rects 116 117 32757 :=
  covers_strip rects 116 117 32757 (by decide) (by decide)

private theorem strip95 : Covers rects 117 118 32757 :=
  covers_strip rects 117 118 32757 (by decide) (by decide)

private theorem strip96 : Covers rects 118 120 32757 :=
  covers_strip rects 118 120 32757 (by decide) (by decide)

private theorem strip97 : Covers rects 120 122 32757 :=
  covers_strip rects 120 122 32757 (by decide) (by decide)

private theorem strip98 : Covers rects 122 123 32757 :=
  covers_strip rects 122 123 32757 (by decide) (by decide)

private theorem strip99 : Covers rects 123 125 32757 :=
  covers_strip rects 123 125 32757 (by decide) (by decide)

private theorem strip100 : Covers rects 125 126 32757 :=
  covers_strip rects 125 126 32757 (by decide) (by decide)

private theorem strip101 : Covers rects 126 127 32757 :=
  covers_strip rects 126 127 32757 (by decide) (by decide)

private theorem strip102 : Covers rects 127 128 32757 :=
  covers_strip rects 127 128 32757 (by decide) (by decide)

private theorem strip103 : Covers rects 128 129 32757 :=
  covers_strip rects 128 129 32757 (by decide) (by decide)

private theorem strip104 : Covers rects 129 130 32757 :=
  covers_strip rects 129 130 32757 (by decide) (by decide)

private theorem strip105 : Covers rects 130 132 32757 :=
  covers_strip rects 130 132 32757 (by decide) (by decide)

private theorem strip106 : Covers rects 132 134 32757 :=
  covers_strip rects 132 134 32757 (by decide) (by decide)

private theorem strip107 : Covers rects 134 136 32757 :=
  covers_strip rects 134 136 32757 (by decide) (by decide)

private theorem strip108 : Covers rects 136 138 32757 :=
  covers_strip rects 136 138 32757 (by decide) (by decide)

private theorem strip109 : Covers rects 138 140 32757 :=
  covers_strip rects 138 140 32757 (by decide) (by decide)

private theorem strip110 : Covers rects 140 142 32757 :=
  covers_strip rects 140 142 32757 (by decide) (by decide)

private theorem strip111 : Covers rects 142 144 32757 :=
  covers_strip rects 142 144 32757 (by decide) (by decide)

private theorem strip112 : Covers rects 144 147 32757 :=
  covers_strip rects 144 147 32757 (by decide) (by decide)

private theorem strip113 : Covers rects 147 149 32757 :=
  covers_strip rects 147 149 32757 (by decide) (by decide)

private theorem strip114 : Covers rects 149 151 32757 :=
  covers_strip rects 149 151 32757 (by decide) (by decide)

private theorem strip115 : Covers rects 151 154 32757 :=
  covers_strip rects 151 154 32757 (by decide) (by decide)

private theorem strip116 : Covers rects 154 158 32757 :=
  covers_strip rects 154 158 32757 (by decide) (by decide)

private theorem strip117 : Covers rects 158 161 32757 :=
  covers_strip rects 158 161 32757 (by decide) (by decide)

private theorem strip118 : Covers rects 161 163 32757 :=
  covers_strip rects 161 163 32757 (by decide) (by decide)

private theorem strip119 : Covers rects 163 165 32757 :=
  covers_strip rects 163 165 32757 (by decide) (by decide)

private theorem strip120 : Covers rects 165 169 32757 :=
  covers_strip rects 165 169 32757 (by decide) (by decide)

private theorem strip121 : Covers rects 169 173 32757 :=
  covers_strip rects 169 173 32757 (by decide) (by decide)

private theorem strip122 : Covers rects 173 176 32757 :=
  covers_strip rects 173 176 32757 (by decide) (by decide)

private theorem strip123 : Covers rects 176 180 32757 :=
  covers_strip rects 176 180 32757 (by decide) (by decide)

private theorem strip124 : Covers rects 180 187 32757 :=
  covers_strip rects 180 187 32757 (by decide) (by decide)

private theorem strip125 : Covers rects 187 194 32757 :=
  covers_strip rects 187 194 32757 (by decide) (by decide)

private theorem strip126 : Covers rects 194 198 32757 :=
  covers_strip rects 194 198 32757 (by decide) (by decide)

private theorem strip127 : Covers rects 198 202 32757 :=
  covers_strip rects 198 202 32757 (by decide) (by decide)

private theorem strip128 : Covers rects 202 209 32757 :=
  covers_strip rects 202 209 32757 (by decide) (by decide)

private theorem strip129 : Covers rects 209 216 32757 :=
  covers_strip rects 209 216 32757 (by decide) (by decide)

private theorem strip130 : Covers rects 216 223 32757 :=
  covers_strip rects 216 223 32757 (by decide) (by decide)

private theorem strip131 : Covers rects 223 227 32757 :=
  covers_strip rects 223 227 32757 (by decide) (by decide)

private theorem strip132 : Covers rects 227 231 32757 :=
  covers_strip rects 227 231 32757 (by decide) (by decide)

private theorem strip133 : Covers rects 231 238 32757 :=
  covers_strip rects 231 238 32757 (by decide) (by decide)

private theorem strip134 : Covers rects 238 245 32757 :=
  covers_strip rects 238 245 32757 (by decide) (by decide)

private theorem strip135 : Covers rects 245 252 32757 :=
  covers_strip rects 245 252 32757 (by decide) (by decide)

private theorem strip136 : Covers rects 252 256 32757 :=
  covers_strip rects 252 256 32757 (by decide) (by decide)

private theorem strip137 : Covers rects 256 260 32757 :=
  covers_strip rects 256 260 32757 (by decide) (by decide)

private theorem strip138 : Covers rects 260 267 32757 :=
  covers_strip rects 260 267 32757 (by decide) (by decide)

private theorem strip139 : Covers rects 267 274 32757 :=
  covers_strip rects 267 274 32757 (by decide) (by decide)

private theorem strip140 : Covers rects 274 281 32757 :=
  covers_strip rects 274 281 32757 (by decide) (by decide)

private theorem strip141 : Covers rects 281 289 32757 :=
  covers_strip rects 281 289 32757 (by decide) (by decide)

private theorem strip142 : Covers rects 289 296 32757 :=
  covers_strip rects 289 296 32757 (by decide) (by decide)

private theorem strip143 : Covers rects 296 303 32757 :=
  covers_strip rects 296 303 32757 (by decide) (by decide)

private theorem strip144 : Covers rects 303 318 32757 :=
  covers_strip rects 303 318 32757 (by decide) (by decide)

private theorem strip145 : Covers rects 318 332 32757 :=
  covers_strip rects 318 332 32757 (by decide) (by decide)

private theorem strip146 : Covers rects 332 347 32757 :=
  covers_strip rects 332 347 32757 (by decide) (by decide)

private theorem strip147 : Covers rects 347 376 32757 :=
  covers_strip rects 347 376 32757 (by decide) (by decide)

private theorem strip148 : Covers rects 376 405 32757 :=
  covers_strip rects 376 405 32757 (by decide) (by decide)

private theorem strip149 : Covers rects 405 434 32757 :=
  covers_strip rects 405 434 32757 (by decide) (by decide)

private theorem strip150 : Covers rects 434 463 32757 :=
  covers_strip rects 434 463 32757 (by decide) (by decide)

private theorem strip151 : Covers rects 463 521 32757 :=
  covers_strip rects 463 521 32757 (by decide) (by decide)

private theorem strip152 : Covers rects 521 579 32757 :=
  covers_strip rects 521 579 32757 (by decide) (by decide)

private theorem strip153 : Covers rects 579 637 32757 :=
  covers_strip rects 579 637 32757 (by decide) (by decide)

private theorem strip154 : Covers rects 637 695 32757 :=
  covers_strip rects 637 695 32757 (by decide) (by decide)

private theorem strip155 : Covers rects 695 753 32757 :=
  covers_strip rects 695 753 32757 (by decide) (by decide)

private theorem strip156 : Covers rects 753 811 32757 :=
  covers_strip rects 753 811 32757 (by decide) (by decide)

private theorem strip157 : Covers rects 811 869 32757 :=
  covers_strip rects 811 869 32757 (by decide) (by decide)

private theorem strip158 : Covers rects 869 898 32757 :=
  covers_strip rects 869 898 32757 (by decide) (by decide)

private theorem strip159 : Covers rects 898 912 32757 :=
  covers_strip rects 898 912 32757 (by decide) (by decide)

private theorem strip160 : Covers rects 912 919 32757 :=
  covers_strip rects 912 919 32757 (by decide) (by decide)

private theorem strip161 : Covers rects 919 927 32757 :=
  covers_strip rects 919 927 32757 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 32757 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 (covers_join strip3 strip4))) (covers_join (covers_join strip5 strip6) (covers_join strip7 (covers_join strip8 strip9)))) (covers_join (covers_join (covers_join strip10 strip11) (covers_join strip12 (covers_join strip13 strip14))) (covers_join (covers_join strip15 strip16) (covers_join strip17 (covers_join strip18 strip19))))) (covers_join (covers_join (covers_join (covers_join strip20 strip21) (covers_join strip22 (covers_join strip23 strip24))) (covers_join (covers_join strip25 strip26) (covers_join strip27 (covers_join strip28 strip29)))) (covers_join (covers_join (covers_join strip30 strip31) (covers_join strip32 (covers_join strip33 strip34))) (covers_join (covers_join strip35 strip36) (covers_join strip37 (covers_join strip38 strip39)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip40 strip41) (covers_join strip42 (covers_join strip43 strip44))) (covers_join (covers_join strip45 strip46) (covers_join strip47 (covers_join strip48 strip49)))) (covers_join (covers_join (covers_join strip50 strip51) (covers_join strip52 (covers_join strip53 strip54))) (covers_join (covers_join strip55 strip56) (covers_join strip57 (covers_join strip58 strip59))))) (covers_join (covers_join (covers_join (covers_join strip60 strip61) (covers_join strip62 (covers_join strip63 strip64))) (covers_join (covers_join strip65 strip66) (covers_join strip67 (covers_join strip68 strip69)))) (covers_join (covers_join (covers_join strip70 strip71) (covers_join strip72 (covers_join strip73 strip74))) (covers_join (covers_join strip75 (covers_join strip76 strip77)) (covers_join strip78 (covers_join strip79 strip80))))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip81 strip82) (covers_join strip83 (covers_join strip84 strip85))) (covers_join (covers_join strip86 strip87) (covers_join strip88 (covers_join strip89 strip90)))) (covers_join (covers_join (covers_join strip91 strip92) (covers_join strip93 (covers_join strip94 strip95))) (covers_join (covers_join strip96 strip97) (covers_join strip98 (covers_join strip99 strip100))))) (covers_join (covers_join (covers_join (covers_join strip101 strip102) (covers_join strip103 (covers_join strip104 strip105))) (covers_join (covers_join strip106 strip107) (covers_join strip108 (covers_join strip109 strip110)))) (covers_join (covers_join (covers_join strip111 strip112) (covers_join strip113 (covers_join strip114 strip115))) (covers_join (covers_join strip116 strip117) (covers_join strip118 (covers_join strip119 strip120)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip121 strip122) (covers_join strip123 (covers_join strip124 strip125))) (covers_join (covers_join strip126 strip127) (covers_join strip128 (covers_join strip129 strip130)))) (covers_join (covers_join (covers_join strip131 strip132) (covers_join strip133 (covers_join strip134 strip135))) (covers_join (covers_join strip136 strip137) (covers_join strip138 (covers_join strip139 strip140))))) (covers_join (covers_join (covers_join (covers_join strip141 strip142) (covers_join strip143 (covers_join strip144 strip145))) (covers_join (covers_join strip146 strip147) (covers_join strip148 (covers_join strip149 strip150)))) (covers_join (covers_join (covers_join strip151 strip152) (covers_join strip153 (covers_join strip154 strip155))) (covers_join (covers_join strip156 (covers_join strip157 strip158)) (covers_join strip159 (covers_join strip160 strip161))))))))
end Landau.Archive0526.Slab8
