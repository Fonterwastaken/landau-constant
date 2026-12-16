import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab2
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨267, 274, 0, 48112⟩,
  ⟨274, 281, 0, 48112⟩,
  ⟨281, 289, 0, 48112⟩,
  ⟨289, 303, 0, 48112⟩,
  ⟨303, 318, 0, 48112⟩,
  ⟨318, 347, 0, 48112⟩,
  ⟨347, 376, 0, 48112⟩,
  ⟨376, 405, 0, 48112⟩,
  ⟨405, 434, 0, 48112⟩,
  ⟨434, 463, 0, 48112⟩,
  ⟨463, 521, 0, 48112⟩,
  ⟨521, 579, 0, 48112⟩,
  ⟨579, 637, 0, 48112⟩,
  ⟨637, 695, 0, 48112⟩,
  ⟨695, 753, 0, 48112⟩,
  ⟨753, 811, 0, 48112⟩,
  ⟨811, 869, 0, 48112⟩,
  ⟨869, 898, 0, 48112⟩,
  ⟨898, 912, 0, 48112⟩,
  ⟨912, 919, 0, 48112⟩,
  ⟨919, 927, 0, 48112⟩,
  ⟨151, 158, 0, 24056⟩,
  ⟨158, 161, 0, 24056⟩,
  ⟨161, 165, 0, 24056⟩,
  ⟨165, 169, 0, 24056⟩,
  ⟨169, 173, 0, 24056⟩,
  ⟨173, 176, 0, 24056⟩,
  ⟨176, 180, 0, 24056⟩,
  ⟨180, 183, 0, 24056⟩,
  ⟨183, 187, 0, 24056⟩,
  ⟨187, 190, 0, 24056⟩,
  ⟨190, 194, 0, 24056⟩,
  ⟨194, 198, 0, 24056⟩,
  ⟨198, 202, 0, 24056⟩,
  ⟨202, 205, 0, 24056⟩,
  ⟨205, 209, 0, 24056⟩,
  ⟨209, 212, 0, 24056⟩,
  ⟨212, 216, 0, 24056⟩,
  ⟨216, 219, 0, 24056⟩,
  ⟨219, 223, 0, 24056⟩,
  ⟨223, 227, 0, 24056⟩,
  ⟨227, 231, 0, 24056⟩,
  ⟨231, 234, 0, 24056⟩,
  ⟨234, 238, 0, 24056⟩,
  ⟨238, 241, 0, 24056⟩,
  ⟨241, 245, 0, 24056⟩,
  ⟨245, 248, 0, 24056⟩,
  ⟨248, 252, 0, 24056⟩,
  ⟨252, 256, 0, 24056⟩,
  ⟨256, 260, 0, 24056⟩,
  ⟨260, 263, 0, 24056⟩,
  ⟨263, 267, 0, 24056⟩,
  ⟨132, 135, 0, 12028⟩,
  ⟨135, 138, 0, 12028⟩,
  ⟨141, 145, 0, 12028⟩,
  ⟨145, 151, 0, 12028⟩,
  ⟨138, 141, 0, 10000⟩,
  ⟨10, 14, 0, 6014⟩,
  ⟨14, 17, 0, 6014⟩,
  ⟨17, 21, 0, 6014⟩,
  ⟨21, 24, 0, 6014⟩,
  ⟨24, 28, 0, 6014⟩,
  ⟨28, 31, 0, 6014⟩,
  ⟨31, 35, 0, 6014⟩,
  ⟨35, 38, 0, 6014⟩,
  ⟨38, 42, 0, 6014⟩,
  ⟨42, 45, 0, 6014⟩,
  ⟨45, 49, 0, 6014⟩,
  ⟨49, 53, 0, 6014⟩,
  ⟨53, 57, 0, 6014⟩,
  ⟨3, 5, 0, 5758⟩,
  ⟨5, 7, 0, 5758⟩,
  ⟨57, 61, 0, 5000⟩,
  ⟨61, 62, 0, 5000⟩,
  ⟨62, 66, 0, 5000⟩,
  ⟨66, 70, 0, 5000⟩,
  ⟨70, 72, 0, 5000⟩,
  ⟨72, 76, 0, 5000⟩,
  ⟨76, 80, 0, 5000⟩,
  ⟨80, 84, 0, 5000⟩,
  ⟨84, 88, 0, 5000⟩,
  ⟨88, 92, 0, 5000⟩,
  ⟨92, 93, 0, 5000⟩,
  ⟨93, 94, 0, 5000⟩,
  ⟨94, 98, 0, 5000⟩,
  ⟨98, 102, 0, 5000⟩,
  ⟨102, 106, 0, 5000⟩,
  ⟨106, 110, 0, 5000⟩,
  ⟨110, 112, 0, 5000⟩,
  ⟨114, 118, 0, 5000⟩,
  ⟨118, 122, 0, 5000⟩,
  ⟨122, 126, 0, 5000⟩,
  ⟨126, 130, 0, 5000⟩,
  ⟨130, 132, 0, 5000⟩,
  ⟨112, 114, 0, 4264⟩,
  ⟨0, 3, 0, 3007⟩,
  ⟨7, 10, 0, 3007⟩,
  ⟨0, 3, 3007, 6014⟩,
  ⟨3, 5, 3007, 6014⟩,
  ⟨5, 7, 3007, 6014⟩,
  ⟨7, 10, 3007, 6014⟩,
  ⟨112, 114, 4264, 7764⟩,
  ⟨57, 61, 5000, 10000⟩,
  ⟨61, 62, 5000, 10000⟩,
  ⟨62, 66, 5000, 10000⟩,
  ⟨66, 70, 5000, 10000⟩,
  ⟨70, 72, 5000, 10000⟩,
  ⟨72, 76, 5000, 10000⟩,
  ⟨76, 80, 5000, 10000⟩,
  ⟨80, 84, 5000, 10000⟩,
  ⟨84, 88, 5000, 10000⟩,
  ⟨88, 92, 5000, 10000⟩,
  ⟨92, 93, 5000, 10000⟩,
  ⟨93, 94, 5000, 10000⟩,
  ⟨94, 98, 5000, 10000⟩,
  ⟨98, 102, 5000, 10000⟩,
  ⟨102, 106, 5000, 10000⟩,
  ⟨106, 110, 5000, 10000⟩,
  ⟨110, 112, 5000, 10000⟩,
  ⟨114, 118, 5000, 10000⟩,
  ⟨118, 122, 5000, 10000⟩,
  ⟨122, 126, 5000, 10000⟩,
  ⟨126, 130, 5000, 10000⟩,
  ⟨130, 132, 5000, 10000⟩,
  ⟨10, 12, 6014, 12028⟩,
  ⟨12, 14, 6014, 12028⟩,
  ⟨14, 17, 6014, 12028⟩,
  ⟨17, 21, 6014, 12028⟩,
  ⟨21, 24, 6014, 12028⟩,
  ⟨24, 26, 6014, 12028⟩,
  ⟨26, 28, 6014, 12028⟩,
  ⟨28, 31, 6014, 12028⟩,
  ⟨31, 35, 6014, 12028⟩,
  ⟨42, 45, 6014, 12028⟩,
  ⟨45, 49, 6014, 12028⟩,
  ⟨49, 53, 6014, 12028⟩,
  ⟨53, 55, 6014, 12028⟩,
  ⟨55, 57, 6014, 12028⟩,
  ⟨0, 3, 6014, 9021⟩,
  ⟨3, 5, 6014, 9021⟩,
  ⟨5, 7, 6014, 9021⟩,
  ⟨7, 10, 6014, 9021⟩,
  ⟨35, 38, 6014, 9021⟩,
  ⟨38, 40, 6014, 9021⟩,
  ⟨40, 42, 6014, 9021⟩,
  ⟨112, 114, 7764, 12028⟩,
  ⟨0, 3, 9021, 12028⟩,
  ⟨3, 5, 9021, 12028⟩,
  ⟨5, 7, 9021, 12028⟩,
  ⟨7, 10, 9021, 12028⟩,
  ⟨35, 38, 9021, 12028⟩,
  ⟨38, 40, 9021, 12028⟩,
  ⟨40, 42, 9021, 12028⟩,
  ⟨66, 70, 10000, 20000⟩,
  ⟨88, 92, 10000, 20000⟩,
  ⟨57, 61, 10000, 16000⟩,
  ⟨61, 62, 10000, 15000⟩,
  ⟨62, 66, 10000, 15000⟩,
  ⟨70, 72, 10000, 15000⟩,
  ⟨92, 93, 10000, 15000⟩,
  ⟨93, 94, 10000, 15000⟩,
  ⟨72, 76, 10000, 12028⟩,
  ⟨76, 80, 10000, 12028⟩,
  ⟨80, 84, 10000, 12028⟩,
  ⟨84, 88, 10000, 12028⟩,
  ⟨94, 98, 10000, 12028⟩,
  ⟨98, 102, 10000, 12028⟩,
  ⟨102, 106, 10000, 12028⟩,
  ⟨106, 110, 10000, 12028⟩,
  ⟨110, 112, 10000, 12028⟩,
  ⟨114, 118, 10000, 12028⟩,
  ⟨118, 122, 10000, 12028⟩,
  ⟨122, 126, 10000, 12028⟩,
  ⟨126, 130, 10000, 12028⟩,
  ⟨130, 132, 10000, 12028⟩,
  ⟨138, 141, 10000, 12028⟩,
  ⟨0, 3, 11516, 17274⟩,
  ⟨3, 7, 11516, 17274⟩,
  ⟨7, 10, 11516, 17274⟩,
  ⟨10, 14, 11516, 17274⟩,
  ⟨14, 17, 11516, 17274⟩,
  ⟨17, 19, 11516, 17274⟩,
  ⟨72, 75, 12028, 24056⟩,
  ⟨75, 78, 12028, 24056⟩,
  ⟨78, 82, 12028, 24056⟩,
  ⟨82, 88, 12028, 24056⟩,
  ⟨94, 100, 12028, 24056⟩,
  ⟨100, 103, 12028, 24056⟩,
  ⟨103, 107, 12028, 24056⟩,
  ⟨107, 110, 12028, 24056⟩,
  ⟨110, 113, 12028, 24056⟩,
  ⟨113, 116, 12028, 24056⟩,
  ⟨116, 119, 12028, 24056⟩,
  ⟨119, 122, 12028, 24056⟩,
  ⟨122, 125, 12028, 24056⟩,
  ⟨125, 128, 12028, 24056⟩,
  ⟨128, 132, 12028, 24056⟩,
  ⟨132, 138, 12028, 24056⟩,
  ⟨138, 145, 12028, 24056⟩,
  ⟨145, 151, 12028, 24056⟩,
  ⟨3, 5, 12028, 18042⟩,
  ⟨5, 7, 12028, 18042⟩,
  ⟨10, 12, 12028, 18042⟩,
  ⟨12, 14, 12028, 18042⟩,
  ⟨40, 42, 12028, 18042⟩,
  ⟨45, 49, 12028, 18042⟩,
  ⟨51, 53, 12028, 18042⟩,
  ⟨53, 57, 12028, 17028⟩,
  ⟨19, 21, 12028, 15035⟩,
  ⟨21, 24, 12028, 15035⟩,
  ⟨24, 26, 12028, 15035⟩,
  ⟨26, 28, 12028, 15035⟩,
  ⟨28, 29, 12028, 15035⟩,
  ⟨29, 31, 12028, 15035⟩,
  ⟨31, 33, 12028, 15035⟩,
  ⟨33, 35, 12028, 15035⟩,
  ⟨35, 38, 12028, 15035⟩,
  ⟨38, 40, 12028, 15035⟩,
  ⟨42, 45, 12028, 15035⟩,
  ⟨49, 51, 12028, 15035⟩,
  ⟨61, 62, 15000, 20000⟩,
  ⟨62, 66, 15000, 20000⟩,
  ⟨70, 72, 15000, 20000⟩,
  ⟨92, 93, 15000, 20000⟩,
  ⟨93, 94, 15000, 20000⟩,
  ⟨0, 3, 15035, 18042⟩,
  ⟨7, 10, 15035, 18042⟩,
  ⟨14, 17, 15035, 18042⟩,
  ⟨17, 19, 15035, 18042⟩,
  ⟨19, 21, 15035, 18042⟩,
  ⟨21, 24, 15035, 18042⟩,
  ⟨24, 26, 15035, 18042⟩,
  ⟨26, 28, 15035, 18042⟩,
  ⟨28, 31, 15035, 18042⟩,
  ⟨31, 33, 15035, 18042⟩,
  ⟨33, 35, 15035, 18042⟩,
  ⟨35, 38, 15035, 18042⟩,
  ⟨38, 40, 15035, 18042⟩,
  ⟨42, 45, 15035, 18042⟩,
  ⟨49, 51, 15035, 18042⟩,
  ⟨57, 61, 16000, 24000⟩,
  ⟨53, 57, 17028, 20028⟩,
  ⟨33, 35, 18042, 24056⟩,
  ⟨38, 42, 18042, 24056⟩,
  ⟨47, 49, 18042, 24056⟩,
  ⟨51, 53, 18042, 24056⟩,
  ⟨0, 3, 18042, 21049⟩,
  ⟨3, 5, 18042, 21049⟩,
  ⟨5, 7, 18042, 21049⟩,
  ⟨7, 10, 18042, 21049⟩,
  ⟨10, 12, 18042, 21049⟩,
  ⟨12, 14, 18042, 21049⟩,
  ⟨14, 17, 18042, 21049⟩,
  ⟨17, 19, 18042, 21049⟩,
  ⟨19, 21, 18042, 21049⟩,
  ⟨21, 24, 18042, 21049⟩,
  ⟨24, 26, 18042, 21049⟩,
  ⟨26, 28, 18042, 21049⟩,
  ⟨28, 31, 18042, 21049⟩,
  ⟨31, 33, 18042, 21049⟩,
  ⟨35, 38, 18042, 21049⟩,
  ⟨42, 45, 18042, 21049⟩,
  ⟨45, 47, 18042, 21049⟩,
  ⟨49, 51, 18042, 21049⟩,
  ⟨66, 70, 20000, 30000⟩,
  ⟨61, 62, 20000, 25000⟩,
  ⟨70, 72, 20000, 25000⟩,
  ⟨93, 94, 20000, 25000⟩,
  ⟨88, 92, 20000, 24000⟩,
  ⟨92, 93, 20000, 24000⟩,
  ⟨62, 66, 20000, 20056⟩,
  ⟨53, 57, 20028, 28028⟩,
  ⟨62, 66, 20056, 28056⟩,
  ⟨105, 109, 20056, 28056⟩,
  ⟨0, 3, 21049, 24056⟩,
  ⟨3, 5, 21049, 24056⟩,
  ⟨5, 7, 21049, 24056⟩,
  ⟨7, 10, 21049, 24056⟩,
  ⟨10, 12, 21049, 24056⟩,
  ⟨12, 14, 21049, 24056⟩,
  ⟨14, 17, 21049, 24056⟩,
  ⟨17, 19, 21049, 24056⟩,
  ⟨19, 21, 21049, 24056⟩,
  ⟨21, 24, 21049, 24056⟩,
  ⟨24, 26, 21049, 24056⟩,
  ⟨26, 28, 21049, 24056⟩,
  ⟨28, 31, 21049, 24056⟩,
  ⟨31, 33, 21049, 24056⟩,
  ⟨35, 38, 21049, 24056⟩,
  ⟨42, 45, 21049, 24056⟩,
  ⟨45, 47, 21049, 24056⟩,
  ⟨49, 51, 21049, 24056⟩,
  ⟨88, 93, 24000, 36000⟩,
  ⟨57, 61, 24000, 32000⟩,
  ⟨203, 211, 24056, 48112⟩,
  ⟨219, 223, 24056, 48112⟩,
  ⟨223, 230, 24056, 48112⟩,
  ⟨230, 238, 24056, 48112⟩,
  ⟨238, 241, 24056, 48112⟩,
  ⟨241, 245, 24056, 48112⟩,
  ⟨245, 248, 24056, 48112⟩,
  ⟨248, 252, 24056, 48112⟩,
  ⟨252, 256, 24056, 48112⟩,
  ⟨256, 260, 24056, 48112⟩,
  ⟨260, 263, 24056, 48112⟩,
  ⟨263, 267, 24056, 48112⟩,
  ⟨119, 122, 24056, 36084⟩,
  ⟨122, 125, 24056, 36084⟩,
  ⟨125, 128, 24056, 36084⟩,
  ⟨141, 145, 24056, 36084⟩,
  ⟨145, 151, 24056, 36084⟩,
  ⟨151, 158, 24056, 36084⟩,
  ⟨158, 165, 24056, 36084⟩,
  ⟨165, 173, 24056, 36084⟩,
  ⟨173, 180, 24056, 36084⟩,
  ⟨180, 188, 24056, 36084⟩,
  ⟨188, 195, 24056, 36084⟩,
  ⟨195, 203, 24056, 36084⟩,
  ⟨211, 219, 24056, 36084⟩,
  ⟨82, 87, 24056, 36056⟩,
  ⟨94, 99, 24056, 36056⟩,
  ⟨99, 104, 24056, 36056⟩,
  ⟨109, 114, 24056, 36056⟩,
  ⟨114, 119, 24056, 36056⟩,
  ⟨128, 133, 24056, 36056⟩,
  ⟨133, 138, 24056, 36056⟩,
  ⟨72, 76, 24056, 34056⟩,
  ⟨76, 79, 24056, 34056⟩,
  ⟨138, 141, 24056, 34056⟩,
  ⟨79, 82, 24056, 33584⟩,
  ⟨28, 31, 24056, 29056⟩,
  ⟨31, 34, 24056, 29056⟩,
  ⟨34, 38, 24056, 29056⟩,
  ⟨38, 39, 24056, 29056⟩,
  ⟨39, 41, 24056, 29056⟩,
  ⟨41, 42, 24056, 29056⟩,
  ⟨42, 46, 24056, 29056⟩,
  ⟨46, 50, 24056, 29056⟩,
  ⟨50, 53, 24056, 29056⟩,
  ⟨87, 88, 24056, 29056⟩,
  ⟨104, 105, 24056, 29056⟩,
  ⟨0, 3, 24056, 27063⟩,
  ⟨3, 5, 24056, 27063⟩,
  ⟨5, 7, 24056, 27063⟩,
  ⟨7, 10, 24056, 27063⟩,
  ⟨10, 12, 24056, 27063⟩,
  ⟨12, 14, 24056, 27063⟩,
  ⟨14, 17, 24056, 27063⟩,
  ⟨17, 19, 24056, 27063⟩,
  ⟨19, 21, 24056, 27063⟩,
  ⟨21, 24, 24056, 27063⟩,
  ⟨24, 26, 24056, 27063⟩,
  ⟨26, 28, 24056, 27063⟩,
  ⟨61, 62, 25000, 30000⟩,
  ⟨70, 72, 25000, 30000⟩,
  ⟨93, 94, 25000, 30000⟩,
  ⟨0, 3, 27063, 30070⟩,
  ⟨3, 5, 27063, 30070⟩,
  ⟨5, 7, 27063, 30070⟩,
  ⟨7, 10, 27063, 30070⟩,
  ⟨10, 12, 27063, 30070⟩,
  ⟨12, 14, 27063, 30070⟩,
  ⟨14, 15, 27063, 30070⟩,
  ⟨15, 17, 27063, 30070⟩,
  ⟨17, 19, 27063, 30070⟩,
  ⟨19, 21, 27063, 30070⟩,
  ⟨21, 22, 27063, 30070⟩,
  ⟨22, 24, 27063, 30070⟩,
  ⟨24, 26, 27063, 30070⟩,
  ⟨26, 27, 27063, 30070⟩,
  ⟨27, 28, 27063, 30070⟩,
  ⟨53, 57, 28028, 36028⟩,
  ⟨62, 66, 28056, 38056⟩,
  ⟨105, 109, 28056, 38056⟩,
  ⟨28, 31, 29056, 34056⟩,
  ⟨31, 34, 29056, 34056⟩,
  ⟨38, 39, 29056, 34056⟩,
  ⟨41, 42, 29056, 34056⟩,
  ⟨42, 46, 29056, 34056⟩,
  ⟨46, 50, 29056, 34056⟩,
  ⟨50, 53, 29056, 34056⟩,
  ⟨87, 88, 29056, 34056⟩,
  ⟨104, 105, 29056, 34056⟩,
  ⟨39, 41, 29056, 32084⟩,
  ⟨34, 38, 29056, 32056⟩,
  ⟨61, 62, 30000, 35000⟩,
  ⟨66, 70, 30000, 35000⟩,
  ⟨70, 72, 30000, 35000⟩,
  ⟨93, 94, 30000, 35000⟩,
  ⟨0, 3, 30070, 33077⟩,
  ⟨3, 5, 30070, 33077⟩,
  ⟨5, 7, 30070, 33077⟩,
  ⟨7, 10, 30070, 33077⟩,
  ⟨10, 12, 30070, 33077⟩,
  ⟨12, 14, 30070, 33077⟩,
  ⟨14, 17, 30070, 33077⟩,
  ⟨17, 19, 30070, 33077⟩,
  ⟨19, 21, 30070, 33077⟩,
  ⟨21, 24, 30070, 33077⟩,
  ⟨24, 26, 30070, 33077⟩,
  ⟨26, 28, 30070, 33077⟩,
  ⟨57, 61, 32000, 37000⟩,
  ⟨34, 38, 32056, 40056⟩,
  ⟨39, 41, 32084, 40084⟩,
  ⟨186, 190, 32084, 40084⟩,
  ⟨0, 3, 33077, 36084⟩,
  ⟨3, 5, 33077, 36084⟩,
  ⟨5, 7, 33077, 36084⟩,
  ⟨7, 10, 33077, 36084⟩,
  ⟨10, 12, 33077, 36084⟩,
  ⟨12, 14, 33077, 36084⟩,
  ⟨14, 15, 33077, 36084⟩,
  ⟨15, 17, 33077, 36084⟩,
  ⟨17, 19, 33077, 36084⟩,
  ⟨19, 21, 33077, 36084⟩,
  ⟨21, 22, 33077, 36084⟩,
  ⟨22, 24, 33077, 36084⟩,
  ⟨24, 26, 33077, 36084⟩,
  ⟨26, 28, 33077, 36084⟩,
  ⟨79, 82, 33584, 38584⟩,
  ⟨138, 141, 34056, 44056⟩,
  ⟨29, 30, 34056, 39056⟩,
  ⟨30, 31, 34056, 39056⟩,
  ⟨31, 34, 34056, 39056⟩,
  ⟨42, 46, 34056, 39056⟩,
  ⟨46, 50, 34056, 39056⟩,
  ⟨50, 53, 34056, 39056⟩,
  ⟨72, 76, 34056, 39056⟩,
  ⟨76, 79, 34056, 39056⟩,
  ⟨87, 88, 34056, 39056⟩,
  ⟨104, 105, 34056, 39056⟩,
  ⟨28, 29, 34056, 36556⟩,
  ⟨38, 39, 34056, 34084⟩,
  ⟨41, 42, 34056, 34084⟩,
  ⟨38, 42, 34084, 38084⟩,
  ⟨61, 62, 35000, 40000⟩,
  ⟨66, 70, 35000, 40000⟩,
  ⟨70, 72, 35000, 40000⟩,
  ⟨93, 94, 35000, 40000⟩,
  ⟨88, 92, 36000, 41000⟩,
  ⟨92, 93, 36000, 41000⟩,
  ⟨53, 57, 36028, 41028⟩,
  ⟨117, 119, 36056, 46056⟩,
  ⟨82, 86, 36056, 41056⟩,
  ⟨86, 87, 36056, 41056⟩,
  ⟨94, 98, 36056, 41056⟩,
  ⟨98, 102, 36056, 41056⟩,
  ⟨102, 104, 36056, 41056⟩,
  ⟨109, 113, 36056, 41056⟩,
  ⟨113, 117, 36056, 41056⟩,
  ⟨128, 132, 36056, 41056⟩,
  ⟨132, 136, 36056, 41056⟩,
  ⟨136, 138, 36056, 41056⟩,
  ⟨151, 154, 36084, 48112⟩,
  ⟨158, 161, 36084, 48112⟩,
  ⟨173, 180, 36084, 48112⟩,
  ⟨180, 184, 36084, 48112⟩,
  ⟨188, 191, 36084, 48112⟩,
  ⟨191, 195, 36084, 48112⟩,
  ⟨195, 203, 36084, 48112⟩,
  ⟨211, 219, 36084, 48112⟩,
  ⟨161, 166, 36084, 48084⟩,
  ⟨166, 171, 36084, 48084⟩,
  ⟨154, 158, 36084, 46084⟩,
  ⟨119, 123, 36084, 41084⟩,
  ⟨123, 127, 36084, 41084⟩,
  ⟨127, 128, 36084, 41084⟩,
  ⟨141, 145, 36084, 41084⟩,
  ⟨145, 149, 36084, 41084⟩,
  ⟨149, 151, 36084, 41084⟩,
  ⟨171, 173, 36084, 41084⟩,
  ⟨184, 186, 36084, 41084⟩,
  ⟨0, 3, 36084, 39091⟩,
  ⟨3, 5, 36084, 39091⟩,
  ⟨5, 7, 36084, 39091⟩,
  ⟨7, 10, 36084, 39091⟩,
  ⟨10, 12, 36084, 39091⟩,
  ⟨12, 14, 36084, 39091⟩,
  ⟨14, 17, 36084, 39091⟩,
  ⟨17, 19, 36084, 39091⟩,
  ⟨19, 21, 36084, 39091⟩,
  ⟨21, 24, 36084, 39091⟩,
  ⟨24, 26, 36084, 39091⟩,
  ⟨26, 27, 36084, 39091⟩,
  ⟨27, 28, 36084, 39091⟩,
  ⟨28, 29, 36556, 39056⟩,
  ⟨57, 61, 37000, 42000⟩,
  ⟨62, 66, 38056, 43056⟩,
  ⟨105, 109, 38056, 43056⟩,
  ⟨38, 39, 38084, 43084⟩,
  ⟨41, 42, 38084, 43084⟩,
  ⟨79, 82, 38584, 43584⟩,
  ⟨28, 29, 39056, 44056⟩,
  ⟨29, 30, 39056, 44056⟩,
  ⟨30, 31, 39056, 44056⟩,
  ⟨31, 34, 39056, 44056⟩,
  ⟨42, 46, 39056, 44056⟩,
  ⟨46, 50, 39056, 44056⟩,
  ⟨50, 53, 39056, 44056⟩,
  ⟨72, 76, 39056, 44056⟩,
  ⟨76, 79, 39056, 44056⟩,
  ⟨87, 88, 39056, 44056⟩,
  ⟨104, 105, 39056, 44056⟩,
  ⟨0, 1, 39091, 42098⟩,
  ⟨1, 3, 39091, 42098⟩,
  ⟨3, 5, 39091, 42098⟩,
  ⟨5, 7, 39091, 42098⟩,
  ⟨7, 8, 39091, 42098⟩,
  ⟨8, 10, 39091, 42098⟩,
  ⟨10, 12, 39091, 42098⟩,
  ⟨12, 14, 39091, 42098⟩,
  ⟨14, 15, 39091, 42098⟩,
  ⟨15, 17, 39091, 42098⟩,
  ⟨17, 19, 39091, 42098⟩,
  ⟨19, 21, 39091, 42098⟩,
  ⟨21, 22, 39091, 42098⟩,
  ⟨22, 24, 39091, 42098⟩,
  ⟨24, 25, 39091, 42098⟩,
  ⟨25, 26, 39091, 42098⟩,
  ⟨26, 27, 39091, 42098⟩,
  ⟨27, 28, 39091, 42098⟩,
  ⟨70, 72, 40000, 48112⟩,
  ⟨61, 62, 40000, 45000⟩,
  ⟨93, 94, 40000, 45000⟩,
  ⟨66, 70, 40000, 44056⟩,
  ⟨34, 38, 40056, 45056⟩,
  ⟨39, 41, 40084, 45084⟩,
  ⟨186, 188, 40084, 45084⟩,
  ⟨0, 3, 40306, 43185⟩,
  ⟨3, 5, 40306, 43185⟩,
  ⟨5, 7, 40306, 43185⟩,
  ⟨7, 10, 40306, 43185⟩,
  ⟨88, 92, 41000, 46000⟩,
  ⟨92, 93, 41000, 46000⟩,
  ⟨53, 57, 41028, 46028⟩,
  ⟨82, 86, 41056, 46056⟩,
  ⟨86, 87, 41056, 46056⟩,
  ⟨94, 98, 41056, 46056⟩,
  ⟨98, 102, 41056, 46056⟩,
  ⟨102, 104, 41056, 46056⟩,
  ⟨109, 113, 41056, 46056⟩,
  ⟨113, 117, 41056, 46056⟩,
  ⟨128, 132, 41056, 46056⟩,
  ⟨132, 136, 41056, 46056⟩,
  ⟨136, 138, 41056, 46056⟩,
  ⟨119, 123, 41084, 46084⟩,
  ⟨123, 127, 41084, 46084⟩,
  ⟨127, 128, 41084, 46084⟩,
  ⟨141, 145, 41084, 46084⟩,
  ⟨145, 149, 41084, 46084⟩,
  ⟨149, 151, 41084, 46084⟩,
  ⟨171, 173, 41084, 46084⟩,
  ⟨184, 186, 41084, 46084⟩,
  ⟨57, 61, 42000, 47000⟩,
  ⟨16, 17, 42098, 45105⟩,
  ⟨17, 18, 42098, 45105⟩,
  ⟨18, 19, 42098, 45105⟩,
  ⟨8, 9, 42098, 43601⟩,
  ⟨9, 10, 42098, 43601⟩,
  ⟨10, 11, 42098, 43601⟩,
  ⟨11, 12, 42098, 43601⟩,
  ⟨12, 13, 42098, 43601⟩,
  ⟨13, 14, 42098, 43601⟩,
  ⟨14, 15, 42098, 43601⟩,
  ⟨15, 16, 42098, 43601⟩,
  ⟨19, 20, 42098, 43601⟩,
  ⟨20, 21, 42098, 43601⟩,
  ⟨21, 22, 42098, 43601⟩,
  ⟨22, 23, 42098, 43601⟩,
  ⟨23, 24, 42098, 43601⟩,
  ⟨24, 25, 42098, 43601⟩,
  ⟨25, 26, 42098, 43601⟩,
  ⟨26, 27, 42098, 43601⟩,
  ⟨27, 28, 42098, 43601⟩,
  ⟨62, 66, 43056, 48056⟩,
  ⟨105, 109, 43056, 48056⟩,
  ⟨38, 39, 43084, 48084⟩,
  ⟨41, 42, 43084, 48084⟩,
  ⟨0, 1, 43185, 46065⟩,
  ⟨1, 2, 43185, 46065⟩,
  ⟨2, 3, 43185, 46065⟩,
  ⟨3, 4, 43185, 46065⟩,
  ⟨4, 5, 43185, 46065⟩,
  ⟨5, 6, 43185, 46065⟩,
  ⟨6, 7, 43185, 46065⟩,
  ⟨7, 8, 43185, 46065⟩,
  ⟨79, 82, 43584, 48112⟩,
  ⟨8, 9, 43601, 45105⟩,
  ⟨9, 10, 43601, 45105⟩,
  ⟨10, 11, 43601, 45105⟩,
  ⟨11, 12, 43601, 45105⟩,
  ⟨12, 13, 43601, 45105⟩,
  ⟨13, 14, 43601, 45105⟩,
  ⟨14, 15, 43601, 45105⟩,
  ⟨15, 16, 43601, 45105⟩,
  ⟨19, 20, 43601, 45105⟩,
  ⟨20, 21, 43601, 45105⟩,
  ⟨21, 22, 43601, 45105⟩,
  ⟨22, 23, 43601, 45105⟩,
  ⟨23, 24, 43601, 45105⟩,
  ⟨24, 25, 43601, 45105⟩,
  ⟨25, 26, 43601, 45105⟩,
  ⟨26, 27, 43601, 45105⟩,
  ⟨27, 28, 43601, 45105⟩,
  ⟨28, 31, 44056, 48112⟩,
  ⟨31, 34, 44056, 48112⟩,
  ⟨42, 46, 44056, 48112⟩,
  ⟨46, 50, 44056, 48112⟩,
  ⟨50, 53, 44056, 48112⟩,
  ⟨66, 70, 44056, 48112⟩,
  ⟨72, 76, 44056, 48112⟩,
  ⟨76, 79, 44056, 48112⟩,
  ⟨87, 88, 44056, 48112⟩,
  ⟨104, 105, 44056, 48112⟩,
  ⟨138, 141, 44056, 48112⟩,
  ⟨61, 62, 45000, 48112⟩,
  ⟨93, 94, 45000, 48112⟩,
  ⟨34, 38, 45056, 48112⟩,
  ⟨39, 41, 45084, 48112⟩,
  ⟨186, 188, 45084, 48112⟩,
  ⟨0, 1, 45105, 48112⟩,
  ⟨1, 2, 45105, 48112⟩,
  ⟨2, 3, 45105, 48112⟩,
  ⟨3, 5, 45105, 48112⟩,
  ⟨5, 6, 45105, 48112⟩,
  ⟨6, 7, 45105, 48112⟩,
  ⟨7, 8, 45105, 48112⟩,
  ⟨8, 9, 45105, 48112⟩,
  ⟨9, 10, 45105, 48112⟩,
  ⟨10, 11, 45105, 48112⟩,
  ⟨11, 12, 45105, 48112⟩,
  ⟨12, 13, 45105, 48112⟩,
  ⟨13, 14, 45105, 48112⟩,
  ⟨14, 15, 45105, 48112⟩,
  ⟨15, 16, 45105, 48112⟩,
  ⟨16, 17, 45105, 48112⟩,
  ⟨17, 18, 45105, 48112⟩,
  ⟨18, 19, 45105, 48112⟩,
  ⟨19, 20, 45105, 48112⟩,
  ⟨20, 21, 45105, 48112⟩,
  ⟨21, 22, 45105, 46608⟩,
  ⟨22, 23, 45105, 46608⟩,
  ⟨23, 24, 45105, 46608⟩,
  ⟨24, 25, 45105, 46608⟩,
  ⟨25, 26, 45105, 46608⟩,
  ⟨26, 27, 45105, 46608⟩,
  ⟨27, 28, 45105, 46608⟩,
  ⟨88, 92, 46000, 48112⟩,
  ⟨92, 93, 46000, 48112⟩,
  ⟨53, 57, 46028, 48112⟩,
  ⟨82, 86, 46056, 48112⟩,
  ⟨86, 87, 46056, 48112⟩,
  ⟨94, 98, 46056, 48112⟩,
  ⟨98, 102, 46056, 48112⟩,
  ⟨102, 104, 46056, 48112⟩,
  ⟨109, 113, 46056, 48112⟩,
  ⟨113, 117, 46056, 48112⟩,
  ⟨117, 119, 46056, 48112⟩,
  ⟨128, 132, 46056, 48112⟩,
  ⟨132, 136, 46056, 48112⟩,
  ⟨136, 138, 46056, 48112⟩,
  ⟨119, 123, 46084, 48112⟩,
  ⟨123, 127, 46084, 48112⟩,
  ⟨127, 128, 46084, 48112⟩,
  ⟨141, 145, 46084, 48112⟩,
  ⟨145, 149, 46084, 48112⟩,
  ⟨149, 151, 46084, 48112⟩,
  ⟨154, 158, 46084, 48112⟩,
  ⟨171, 173, 46084, 48112⟩,
  ⟨184, 186, 46084, 48112⟩,
  ⟨21, 22, 46608, 48112⟩,
  ⟨22, 23, 46608, 48112⟩,
  ⟨23, 24, 46608, 48112⟩,
  ⟨24, 25, 46608, 48112⟩,
  ⟨25, 26, 46608, 48112⟩,
  ⟨26, 27, 46608, 48112⟩,
  ⟨27, 28, 46608, 48112⟩,
  ⟨57, 61, 47000, 48112⟩,
  ⟨62, 66, 48056, 48112⟩,
  ⟨105, 109, 48056, 48112⟩,
  ⟨38, 39, 48084, 48112⟩,
  ⟨41, 42, 48084, 48112⟩,
  ⟨161, 165, 48084, 48112⟩,
  ⟨165, 169, 48084, 48112⟩,
  ⟨169, 171, 48084, 48112⟩
]

private theorem strip0 : Covers rects 0 1 48112 :=
  covers_strip rects 0 1 48112 (by decide) (by decide)

private theorem strip1 : Covers rects 1 2 48112 :=
  covers_strip rects 1 2 48112 (by decide) (by decide)

private theorem strip2 : Covers rects 2 3 48112 :=
  covers_strip rects 2 3 48112 (by decide) (by decide)

private theorem strip3 : Covers rects 3 4 48112 :=
  covers_strip rects 3 4 48112 (by decide) (by decide)

private theorem strip4 : Covers rects 4 5 48112 :=
  covers_strip rects 4 5 48112 (by decide) (by decide)

private theorem strip5 : Covers rects 5 6 48112 :=
  covers_strip rects 5 6 48112 (by decide) (by decide)

private theorem strip6 : Covers rects 6 7 48112 :=
  covers_strip rects 6 7 48112 (by decide) (by decide)

private theorem strip7 : Covers rects 7 8 48112 :=
  covers_strip rects 7 8 48112 (by decide) (by decide)

private theorem strip8 : Covers rects 8 9 48112 :=
  covers_strip rects 8 9 48112 (by decide) (by decide)

private theorem strip9 : Covers rects 9 10 48112 :=
  covers_strip rects 9 10 48112 (by decide) (by decide)

private theorem strip10 : Covers rects 10 11 48112 :=
  covers_strip rects 10 11 48112 (by decide) (by decide)

private theorem strip11 : Covers rects 11 12 48112 :=
  covers_strip rects 11 12 48112 (by decide) (by decide)

private theorem strip12 : Covers rects 12 13 48112 :=
  covers_strip rects 12 13 48112 (by decide) (by decide)

private theorem strip13 : Covers rects 13 14 48112 :=
  covers_strip rects 13 14 48112 (by decide) (by decide)

private theorem strip14 : Covers rects 14 15 48112 :=
  covers_strip rects 14 15 48112 (by decide) (by decide)

private theorem strip15 : Covers rects 15 16 48112 :=
  covers_strip rects 15 16 48112 (by decide) (by decide)

private theorem strip16 : Covers rects 16 17 48112 :=
  covers_strip rects 16 17 48112 (by decide) (by decide)

private theorem strip17 : Covers rects 17 18 48112 :=
  covers_strip rects 17 18 48112 (by decide) (by decide)

private theorem strip18 : Covers rects 18 19 48112 :=
  covers_strip rects 18 19 48112 (by decide) (by decide)

private theorem strip19 : Covers rects 19 20 48112 :=
  covers_strip rects 19 20 48112 (by decide) (by decide)

private theorem strip20 : Covers rects 20 21 48112 :=
  covers_strip rects 20 21 48112 (by decide) (by decide)

private theorem strip21 : Covers rects 21 22 48112 :=
  covers_strip rects 21 22 48112 (by decide) (by decide)

private theorem strip22 : Covers rects 22 23 48112 :=
  covers_strip rects 22 23 48112 (by decide) (by decide)

private theorem strip23 : Covers rects 23 24 48112 :=
  covers_strip rects 23 24 48112 (by decide) (by decide)

private theorem strip24 : Covers rects 24 25 48112 :=
  covers_strip rects 24 25 48112 (by decide) (by decide)

private theorem strip25 : Covers rects 25 26 48112 :=
  covers_strip rects 25 26 48112 (by decide) (by decide)

private theorem strip26 : Covers rects 26 27 48112 :=
  covers_strip rects 26 27 48112 (by decide) (by decide)

private theorem strip27 : Covers rects 27 28 48112 :=
  covers_strip rects 27 28 48112 (by decide) (by decide)

private theorem strip28 : Covers rects 28 29 48112 :=
  covers_strip rects 28 29 48112 (by decide) (by decide)

private theorem strip29 : Covers rects 29 30 48112 :=
  covers_strip rects 29 30 48112 (by decide) (by decide)

private theorem strip30 : Covers rects 30 31 48112 :=
  covers_strip rects 30 31 48112 (by decide) (by decide)

private theorem strip31 : Covers rects 31 33 48112 :=
  covers_strip rects 31 33 48112 (by decide) (by decide)

private theorem strip32 : Covers rects 33 34 48112 :=
  covers_strip rects 33 34 48112 (by decide) (by decide)

private theorem strip33 : Covers rects 34 35 48112 :=
  covers_strip rects 34 35 48112 (by decide) (by decide)

private theorem strip34 : Covers rects 35 38 48112 :=
  covers_strip rects 35 38 48112 (by decide) (by decide)

private theorem strip35 : Covers rects 38 39 48112 :=
  covers_strip rects 38 39 48112 (by decide) (by decide)

private theorem strip36 : Covers rects 39 40 48112 :=
  covers_strip rects 39 40 48112 (by decide) (by decide)

private theorem strip37 : Covers rects 40 41 48112 :=
  covers_strip rects 40 41 48112 (by decide) (by decide)

private theorem strip38 : Covers rects 41 42 48112 :=
  covers_strip rects 41 42 48112 (by decide) (by decide)

private theorem strip39 : Covers rects 42 45 48112 :=
  covers_strip rects 42 45 48112 (by decide) (by decide)

private theorem strip40 : Covers rects 45 46 48112 :=
  covers_strip rects 45 46 48112 (by decide) (by decide)

private theorem strip41 : Covers rects 46 47 48112 :=
  covers_strip rects 46 47 48112 (by decide) (by decide)

private theorem strip42 : Covers rects 47 49 48112 :=
  covers_strip rects 47 49 48112 (by decide) (by decide)

private theorem strip43 : Covers rects 49 50 48112 :=
  covers_strip rects 49 50 48112 (by decide) (by decide)

private theorem strip44 : Covers rects 50 51 48112 :=
  covers_strip rects 50 51 48112 (by decide) (by decide)

private theorem strip45 : Covers rects 51 53 48112 :=
  covers_strip rects 51 53 48112 (by decide) (by decide)

private theorem strip46 : Covers rects 53 55 48112 :=
  covers_strip rects 53 55 48112 (by decide) (by decide)

private theorem strip47 : Covers rects 55 57 48112 :=
  covers_strip rects 55 57 48112 (by decide) (by decide)

private theorem strip48 : Covers rects 57 61 48112 :=
  covers_strip rects 57 61 48112 (by decide) (by decide)

private theorem strip49 : Covers rects 61 62 48112 :=
  covers_strip rects 61 62 48112 (by decide) (by decide)

private theorem strip50 : Covers rects 62 66 48112 :=
  covers_strip rects 62 66 48112 (by decide) (by decide)

private theorem strip51 : Covers rects 66 70 48112 :=
  covers_strip rects 66 70 48112 (by decide) (by decide)

private theorem strip52 : Covers rects 70 72 48112 :=
  covers_strip rects 70 72 48112 (by decide) (by decide)

private theorem strip53 : Covers rects 72 75 48112 :=
  covers_strip rects 72 75 48112 (by decide) (by decide)

private theorem strip54 : Covers rects 75 76 48112 :=
  covers_strip rects 75 76 48112 (by decide) (by decide)

private theorem strip55 : Covers rects 76 78 48112 :=
  covers_strip rects 76 78 48112 (by decide) (by decide)

private theorem strip56 : Covers rects 78 79 48112 :=
  covers_strip rects 78 79 48112 (by decide) (by decide)

private theorem strip57 : Covers rects 79 80 48112 :=
  covers_strip rects 79 80 48112 (by decide) (by decide)

private theorem strip58 : Covers rects 80 82 48112 :=
  covers_strip rects 80 82 48112 (by decide) (by decide)

private theorem strip59 : Covers rects 82 84 48112 :=
  covers_strip rects 82 84 48112 (by decide) (by decide)

private theorem strip60 : Covers rects 84 86 48112 :=
  covers_strip rects 84 86 48112 (by decide) (by decide)

private theorem strip61 : Covers rects 86 87 48112 :=
  covers_strip rects 86 87 48112 (by decide) (by decide)

private theorem strip62 : Covers rects 87 88 48112 :=
  covers_strip rects 87 88 48112 (by decide) (by decide)

private theorem strip63 : Covers rects 88 92 48112 :=
  covers_strip rects 88 92 48112 (by decide) (by decide)

private theorem strip64 : Covers rects 92 93 48112 :=
  covers_strip rects 92 93 48112 (by decide) (by decide)

private theorem strip65 : Covers rects 93 94 48112 :=
  covers_strip rects 93 94 48112 (by decide) (by decide)

private theorem strip66 : Covers rects 94 98 48112 :=
  covers_strip rects 94 98 48112 (by decide) (by decide)

private theorem strip67 : Covers rects 98 99 48112 :=
  covers_strip rects 98 99 48112 (by decide) (by decide)

private theorem strip68 : Covers rects 99 100 48112 :=
  covers_strip rects 99 100 48112 (by decide) (by decide)

private theorem strip69 : Covers rects 100 102 48112 :=
  covers_strip rects 100 102 48112 (by decide) (by decide)

private theorem strip70 : Covers rects 102 103 48112 :=
  covers_strip rects 102 103 48112 (by decide) (by decide)

private theorem strip71 : Covers rects 103 104 48112 :=
  covers_strip rects 103 104 48112 (by decide) (by decide)

private theorem strip72 : Covers rects 104 105 48112 :=
  covers_strip rects 104 105 48112 (by decide) (by decide)

private theorem strip73 : Covers rects 105 106 48112 :=
  covers_strip rects 105 106 48112 (by decide) (by decide)

private theorem strip74 : Covers rects 106 107 48112 :=
  covers_strip rects 106 107 48112 (by decide) (by decide)

private theorem strip75 : Covers rects 107 109 48112 :=
  covers_strip rects 107 109 48112 (by decide) (by decide)

private theorem strip76 : Covers rects 109 110 48112 :=
  covers_strip rects 109 110 48112 (by decide) (by decide)

private theorem strip77 : Covers rects 110 112 48112 :=
  covers_strip rects 110 112 48112 (by decide) (by decide)

private theorem strip78 : Covers rects 112 113 48112 :=
  covers_strip rects 112 113 48112 (by decide) (by decide)

private theorem strip79 : Covers rects 113 114 48112 :=
  covers_strip rects 113 114 48112 (by decide) (by decide)

private theorem strip80 : Covers rects 114 116 48112 :=
  covers_strip rects 114 116 48112 (by decide) (by decide)

private theorem strip81 : Covers rects 116 117 48112 :=
  covers_strip rects 116 117 48112 (by decide) (by decide)

private theorem strip82 : Covers rects 117 118 48112 :=
  covers_strip rects 117 118 48112 (by decide) (by decide)

private theorem strip83 : Covers rects 118 119 48112 :=
  covers_strip rects 118 119 48112 (by decide) (by decide)

private theorem strip84 : Covers rects 119 122 48112 :=
  covers_strip rects 119 122 48112 (by decide) (by decide)

private theorem strip85 : Covers rects 122 123 48112 :=
  covers_strip rects 122 123 48112 (by decide) (by decide)

private theorem strip86 : Covers rects 123 125 48112 :=
  covers_strip rects 123 125 48112 (by decide) (by decide)

private theorem strip87 : Covers rects 125 126 48112 :=
  covers_strip rects 125 126 48112 (by decide) (by decide)

private theorem strip88 : Covers rects 126 127 48112 :=
  covers_strip rects 126 127 48112 (by decide) (by decide)

private theorem strip89 : Covers rects 127 128 48112 :=
  covers_strip rects 127 128 48112 (by decide) (by decide)

private theorem strip90 : Covers rects 128 130 48112 :=
  covers_strip rects 128 130 48112 (by decide) (by decide)

private theorem strip91 : Covers rects 130 132 48112 :=
  covers_strip rects 130 132 48112 (by decide) (by decide)

private theorem strip92 : Covers rects 132 133 48112 :=
  covers_strip rects 132 133 48112 (by decide) (by decide)

private theorem strip93 : Covers rects 133 135 48112 :=
  covers_strip rects 133 135 48112 (by decide) (by decide)

private theorem strip94 : Covers rects 135 136 48112 :=
  covers_strip rects 135 136 48112 (by decide) (by decide)

private theorem strip95 : Covers rects 136 138 48112 :=
  covers_strip rects 136 138 48112 (by decide) (by decide)

private theorem strip96 : Covers rects 138 141 48112 :=
  covers_strip rects 138 141 48112 (by decide) (by decide)

private theorem strip97 : Covers rects 141 145 48112 :=
  covers_strip rects 141 145 48112 (by decide) (by decide)

private theorem strip98 : Covers rects 145 149 48112 :=
  covers_strip rects 145 149 48112 (by decide) (by decide)

private theorem strip99 : Covers rects 149 151 48112 :=
  covers_strip rects 149 151 48112 (by decide) (by decide)

private theorem strip100 : Covers rects 151 154 48112 :=
  covers_strip rects 151 154 48112 (by decide) (by decide)

private theorem strip101 : Covers rects 154 158 48112 :=
  covers_strip rects 154 158 48112 (by decide) (by decide)

private theorem strip102 : Covers rects 158 161 48112 :=
  covers_strip rects 158 161 48112 (by decide) (by decide)

private theorem strip103 : Covers rects 161 165 48112 :=
  covers_strip rects 161 165 48112 (by decide) (by decide)

private theorem strip104 : Covers rects 165 166 48112 :=
  covers_strip rects 165 166 48112 (by decide) (by decide)

private theorem strip105 : Covers rects 166 169 48112 :=
  covers_strip rects 166 169 48112 (by decide) (by decide)

private theorem strip106 : Covers rects 169 171 48112 :=
  covers_strip rects 169 171 48112 (by decide) (by decide)

private theorem strip107 : Covers rects 171 173 48112 :=
  covers_strip rects 171 173 48112 (by decide) (by decide)

private theorem strip108 : Covers rects 173 176 48112 :=
  covers_strip rects 173 176 48112 (by decide) (by decide)

private theorem strip109 : Covers rects 176 180 48112 :=
  covers_strip rects 176 180 48112 (by decide) (by decide)

private theorem strip110 : Covers rects 180 183 48112 :=
  covers_strip rects 180 183 48112 (by decide) (by decide)

private theorem strip111 : Covers rects 183 184 48112 :=
  covers_strip rects 183 184 48112 (by decide) (by decide)

private theorem strip112 : Covers rects 184 186 48112 :=
  covers_strip rects 184 186 48112 (by decide) (by decide)

private theorem strip113 : Covers rects 186 187 48112 :=
  covers_strip rects 186 187 48112 (by decide) (by decide)

private theorem strip114 : Covers rects 187 188 48112 :=
  covers_strip rects 187 188 48112 (by decide) (by decide)

private theorem strip115 : Covers rects 188 190 48112 :=
  covers_strip rects 188 190 48112 (by decide) (by decide)

private theorem strip116 : Covers rects 190 191 48112 :=
  covers_strip rects 190 191 48112 (by decide) (by decide)

private theorem strip117 : Covers rects 191 194 48112 :=
  covers_strip rects 191 194 48112 (by decide) (by decide)

private theorem strip118 : Covers rects 194 195 48112 :=
  covers_strip rects 194 195 48112 (by decide) (by decide)

private theorem strip119 : Covers rects 195 198 48112 :=
  covers_strip rects 195 198 48112 (by decide) (by decide)

private theorem strip120 : Covers rects 198 202 48112 :=
  covers_strip rects 198 202 48112 (by decide) (by decide)

private theorem strip121 : Covers rects 202 203 48112 :=
  covers_strip rects 202 203 48112 (by decide) (by decide)

private theorem strip122 : Covers rects 203 205 48112 :=
  covers_strip rects 203 205 48112 (by decide) (by decide)

private theorem strip123 : Covers rects 205 209 48112 :=
  covers_strip rects 205 209 48112 (by decide) (by decide)

private theorem strip124 : Covers rects 209 211 48112 :=
  covers_strip rects 209 211 48112 (by decide) (by decide)

private theorem strip125 : Covers rects 211 212 48112 :=
  covers_strip rects 211 212 48112 (by decide) (by decide)

private theorem strip126 : Covers rects 212 216 48112 :=
  covers_strip rects 212 216 48112 (by decide) (by decide)

private theorem strip127 : Covers rects 216 219 48112 :=
  covers_strip rects 216 219 48112 (by decide) (by decide)

private theorem strip128 : Covers rects 219 223 48112 :=
  covers_strip rects 219 223 48112 (by decide) (by decide)

private theorem strip129 : Covers rects 223 227 48112 :=
  covers_strip rects 223 227 48112 (by decide) (by decide)

private theorem strip130 : Covers rects 227 230 48112 :=
  covers_strip rects 227 230 48112 (by decide) (by decide)

private theorem strip131 : Covers rects 230 231 48112 :=
  covers_strip rects 230 231 48112 (by decide) (by decide)

private theorem strip132 : Covers rects 231 234 48112 :=
  covers_strip rects 231 234 48112 (by decide) (by decide)

private theorem strip133 : Covers rects 234 238 48112 :=
  covers_strip rects 234 238 48112 (by decide) (by decide)

private theorem strip134 : Covers rects 238 241 48112 :=
  covers_strip rects 238 241 48112 (by decide) (by decide)

private theorem strip135 : Covers rects 241 245 48112 :=
  covers_strip rects 241 245 48112 (by decide) (by decide)

private theorem strip136 : Covers rects 245 248 48112 :=
  covers_strip rects 245 248 48112 (by decide) (by decide)

private theorem strip137 : Covers rects 248 252 48112 :=
  covers_strip rects 248 252 48112 (by decide) (by decide)

private theorem strip138 : Covers rects 252 256 48112 :=
  covers_strip rects 252 256 48112 (by decide) (by decide)

private theorem strip139 : Covers rects 256 260 48112 :=
  covers_strip rects 256 260 48112 (by decide) (by decide)

private theorem strip140 : Covers rects 260 263 48112 :=
  covers_strip rects 260 263 48112 (by decide) (by decide)

private theorem strip141 : Covers rects 263 267 48112 :=
  covers_strip rects 263 267 48112 (by decide) (by decide)

private theorem strip142 : Covers rects 267 274 48112 :=
  covers_strip rects 267 274 48112 (by decide) (by decide)

private theorem strip143 : Covers rects 274 281 48112 :=
  covers_strip rects 274 281 48112 (by decide) (by decide)

private theorem strip144 : Covers rects 281 289 48112 :=
  covers_strip rects 281 289 48112 (by decide) (by decide)

private theorem strip145 : Covers rects 289 303 48112 :=
  covers_strip rects 289 303 48112 (by decide) (by decide)

private theorem strip146 : Covers rects 303 318 48112 :=
  covers_strip rects 303 318 48112 (by decide) (by decide)

private theorem strip147 : Covers rects 318 347 48112 :=
  covers_strip rects 318 347 48112 (by decide) (by decide)

private theorem strip148 : Covers rects 347 376 48112 :=
  covers_strip rects 347 376 48112 (by decide) (by decide)

private theorem strip149 : Covers rects 376 405 48112 :=
  covers_strip rects 376 405 48112 (by decide) (by decide)

private theorem strip150 : Covers rects 405 434 48112 :=
  covers_strip rects 405 434 48112 (by decide) (by decide)

private theorem strip151 : Covers rects 434 463 48112 :=
  covers_strip rects 434 463 48112 (by decide) (by decide)

private theorem strip152 : Covers rects 463 521 48112 :=
  covers_strip rects 463 521 48112 (by decide) (by decide)

private theorem strip153 : Covers rects 521 579 48112 :=
  covers_strip rects 521 579 48112 (by decide) (by decide)

private theorem strip154 : Covers rects 579 637 48112 :=
  covers_strip rects 579 637 48112 (by decide) (by decide)

private theorem strip155 : Covers rects 637 695 48112 :=
  covers_strip rects 637 695 48112 (by decide) (by decide)

private theorem strip156 : Covers rects 695 753 48112 :=
  covers_strip rects 695 753 48112 (by decide) (by decide)

private theorem strip157 : Covers rects 753 811 48112 :=
  covers_strip rects 753 811 48112 (by decide) (by decide)

private theorem strip158 : Covers rects 811 869 48112 :=
  covers_strip rects 811 869 48112 (by decide) (by decide)

private theorem strip159 : Covers rects 869 898 48112 :=
  covers_strip rects 869 898 48112 (by decide) (by decide)

private theorem strip160 : Covers rects 898 912 48112 :=
  covers_strip rects 898 912 48112 (by decide) (by decide)

private theorem strip161 : Covers rects 912 919 48112 :=
  covers_strip rects 912 919 48112 (by decide) (by decide)

private theorem strip162 : Covers rects 919 927 48112 :=
  covers_strip rects 919 927 48112 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 48112 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 (covers_join strip3 strip4))) (covers_join (covers_join strip5 strip6) (covers_join strip7 (covers_join strip8 strip9)))) (covers_join (covers_join (covers_join strip10 strip11) (covers_join strip12 (covers_join strip13 strip14))) (covers_join (covers_join strip15 strip16) (covers_join strip17 (covers_join strip18 strip19))))) (covers_join (covers_join (covers_join (covers_join strip20 strip21) (covers_join strip22 (covers_join strip23 strip24))) (covers_join (covers_join strip25 strip26) (covers_join strip27 (covers_join strip28 strip29)))) (covers_join (covers_join (covers_join strip30 strip31) (covers_join strip32 (covers_join strip33 strip34))) (covers_join (covers_join strip35 strip36) (covers_join strip37 (covers_join strip38 strip39)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip40 strip41) (covers_join strip42 (covers_join strip43 strip44))) (covers_join (covers_join strip45 strip46) (covers_join strip47 (covers_join strip48 strip49)))) (covers_join (covers_join (covers_join strip50 strip51) (covers_join strip52 (covers_join strip53 strip54))) (covers_join (covers_join strip55 strip56) (covers_join strip57 (covers_join strip58 strip59))))) (covers_join (covers_join (covers_join (covers_join strip60 strip61) (covers_join strip62 (covers_join strip63 strip64))) (covers_join (covers_join strip65 strip66) (covers_join strip67 (covers_join strip68 strip69)))) (covers_join (covers_join (covers_join strip70 strip71) (covers_join strip72 (covers_join strip73 strip74))) (covers_join (covers_join strip75 (covers_join strip76 strip77)) (covers_join strip78 (covers_join strip79 strip80))))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip81 strip82) (covers_join strip83 (covers_join strip84 strip85))) (covers_join (covers_join strip86 strip87) (covers_join strip88 (covers_join strip89 strip90)))) (covers_join (covers_join (covers_join strip91 strip92) (covers_join strip93 (covers_join strip94 strip95))) (covers_join (covers_join strip96 strip97) (covers_join strip98 (covers_join strip99 strip100))))) (covers_join (covers_join (covers_join (covers_join strip101 strip102) (covers_join strip103 (covers_join strip104 strip105))) (covers_join (covers_join strip106 strip107) (covers_join strip108 (covers_join strip109 strip110)))) (covers_join (covers_join (covers_join strip111 strip112) (covers_join strip113 (covers_join strip114 strip115))) (covers_join (covers_join strip116 (covers_join strip117 strip118)) (covers_join strip119 (covers_join strip120 strip121)))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip122 strip123) (covers_join strip124 (covers_join strip125 strip126))) (covers_join (covers_join strip127 strip128) (covers_join strip129 (covers_join strip130 strip131)))) (covers_join (covers_join (covers_join strip132 strip133) (covers_join strip134 (covers_join strip135 strip136))) (covers_join (covers_join strip137 strip138) (covers_join strip139 (covers_join strip140 strip141))))) (covers_join (covers_join (covers_join (covers_join strip142 strip143) (covers_join strip144 (covers_join strip145 strip146))) (covers_join (covers_join strip147 strip148) (covers_join strip149 (covers_join strip150 strip151)))) (covers_join (covers_join (covers_join strip152 strip153) (covers_join strip154 (covers_join strip155 strip156))) (covers_join (covers_join strip157 (covers_join strip158 strip159)) (covers_join strip160 (covers_join strip161 strip162))))))))
end Landau.Archive0526.Slab2
