import Landau.SpectralCover
open Landau.SpectralCover
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace Landau.Archive0526.Slab0
/-- Archived terminal rectangle coordinates, reordered for the exact sweep. -/
def rects : List Rect := [
  ⟨260, 267, 0, 53230⟩,
  ⟨267, 274, 0, 53230⟩,
  ⟨274, 289, 0, 53230⟩,
  ⟨289, 303, 0, 53230⟩,
  ⟨303, 318, 0, 53230⟩,
  ⟨318, 347, 0, 53230⟩,
  ⟨347, 376, 0, 53230⟩,
  ⟨376, 405, 0, 53230⟩,
  ⟨405, 463, 0, 53230⟩,
  ⟨463, 521, 0, 53230⟩,
  ⟨521, 579, 0, 53230⟩,
  ⟨579, 637, 0, 53230⟩,
  ⟨637, 695, 0, 53230⟩,
  ⟨695, 753, 0, 53230⟩,
  ⟨753, 811, 0, 53230⟩,
  ⟨811, 869, 0, 53230⟩,
  ⟨869, 898, 0, 53230⟩,
  ⟨898, 912, 0, 53230⟩,
  ⟨912, 927, 0, 53230⟩,
  ⟨146, 154, 0, 26615⟩,
  ⟨154, 162, 0, 26615⟩,
  ⟨162, 170, 0, 26615⟩,
  ⟨170, 178, 0, 26615⟩,
  ⟨187, 190, 0, 26615⟩,
  ⟨190, 194, 0, 26615⟩,
  ⟨194, 198, 0, 26615⟩,
  ⟨198, 202, 0, 26615⟩,
  ⟨202, 205, 0, 26615⟩,
  ⟨205, 209, 0, 26615⟩,
  ⟨209, 212, 0, 26615⟩,
  ⟨212, 216, 0, 26615⟩,
  ⟨216, 219, 0, 26615⟩,
  ⟨219, 223, 0, 26615⟩,
  ⟨223, 227, 0, 26615⟩,
  ⟨227, 231, 0, 26615⟩,
  ⟨231, 234, 0, 26615⟩,
  ⟨234, 238, 0, 26615⟩,
  ⟨238, 241, 0, 26615⟩,
  ⟨241, 245, 0, 26615⟩,
  ⟨245, 248, 0, 26615⟩,
  ⟨248, 252, 0, 26615⟩,
  ⟨252, 256, 0, 26615⟩,
  ⟨256, 260, 0, 26615⟩,
  ⟨178, 187, 0, 13307⟩,
  ⟨142, 146, 0, 10000⟩,
  ⟨0, 7, 0, 6653⟩,
  ⟨7, 14, 0, 6653⟩,
  ⟨14, 21, 0, 6653⟩,
  ⟨21, 28, 0, 6653⟩,
  ⟨28, 31, 0, 6653⟩,
  ⟨31, 35, 0, 6653⟩,
  ⟨35, 38, 0, 6653⟩,
  ⟨38, 42, 0, 6653⟩,
  ⟨42, 45, 0, 6653⟩,
  ⟨45, 49, 0, 6653⟩,
  ⟨49, 53, 0, 6653⟩,
  ⟨53, 57, 0, 6653⟩,
  ⟨57, 61, 0, 5000⟩,
  ⟨61, 65, 0, 5000⟩,
  ⟨65, 69, 0, 5000⟩,
  ⟨69, 73, 0, 5000⟩,
  ⟨73, 77, 0, 5000⟩,
  ⟨77, 78, 0, 5000⟩,
  ⟨78, 82, 0, 5000⟩,
  ⟨82, 86, 0, 5000⟩,
  ⟨86, 88, 0, 5000⟩,
  ⟨88, 92, 0, 5000⟩,
  ⟨92, 96, 0, 5000⟩,
  ⟨96, 100, 0, 5000⟩,
  ⟨100, 104, 0, 5000⟩,
  ⟨104, 108, 0, 5000⟩,
  ⟨108, 112, 0, 5000⟩,
  ⟨112, 116, 0, 5000⟩,
  ⟨116, 117, 0, 5000⟩,
  ⟨117, 120, 0, 5000⟩,
  ⟨120, 124, 0, 5000⟩,
  ⟨124, 127, 0, 5000⟩,
  ⟨127, 131, 0, 5000⟩,
  ⟨131, 134, 0, 5000⟩,
  ⟨134, 138, 0, 5000⟩,
  ⟨138, 142, 0, 5000⟩,
  ⟨57, 61, 5000, 10000⟩,
  ⟨61, 65, 5000, 10000⟩,
  ⟨65, 69, 5000, 10000⟩,
  ⟨69, 73, 5000, 10000⟩,
  ⟨73, 77, 5000, 10000⟩,
  ⟨77, 78, 5000, 10000⟩,
  ⟨78, 82, 5000, 10000⟩,
  ⟨82, 86, 5000, 10000⟩,
  ⟨86, 88, 5000, 10000⟩,
  ⟨88, 92, 5000, 10000⟩,
  ⟨92, 96, 5000, 10000⟩,
  ⟨96, 100, 5000, 10000⟩,
  ⟨100, 104, 5000, 10000⟩,
  ⟨104, 108, 5000, 10000⟩,
  ⟨108, 112, 5000, 10000⟩,
  ⟨112, 116, 5000, 10000⟩,
  ⟨116, 117, 5000, 10000⟩,
  ⟨117, 120, 5000, 10000⟩,
  ⟨120, 124, 5000, 10000⟩,
  ⟨124, 127, 5000, 10000⟩,
  ⟨127, 131, 5000, 10000⟩,
  ⟨131, 134, 5000, 10000⟩,
  ⟨134, 138, 5000, 10000⟩,
  ⟨138, 142, 5000, 10000⟩,
  ⟨14, 17, 6397, 12795⟩,
  ⟨17, 21, 6397, 12795⟩,
  ⟨21, 24, 6653, 13307⟩,
  ⟨24, 28, 6653, 13307⟩,
  ⟨28, 31, 6653, 13307⟩,
  ⟨31, 35, 6653, 13307⟩,
  ⟨35, 38, 6653, 13307⟩,
  ⟨38, 42, 6653, 13307⟩,
  ⟨42, 45, 6653, 13307⟩,
  ⟨45, 49, 6653, 13307⟩,
  ⟨49, 53, 6653, 13307⟩,
  ⟨53, 57, 6653, 13307⟩,
  ⟨0, 3, 6653, 9980⟩,
  ⟨3, 7, 6653, 9980⟩,
  ⟨7, 10, 6653, 9980⟩,
  ⟨10, 14, 6653, 9980⟩,
  ⟨0, 3, 9980, 13307⟩,
  ⟨3, 7, 9980, 13307⟩,
  ⟨7, 10, 9980, 13307⟩,
  ⟨10, 14, 9980, 13307⟩,
  ⟨14, 17, 9980, 13307⟩,
  ⟨17, 21, 9980, 13307⟩,
  ⟨131, 134, 10000, 20000⟩,
  ⟨69, 73, 10000, 16000⟩,
  ⟨57, 61, 10000, 15000⟩,
  ⟨61, 65, 10000, 15000⟩,
  ⟨65, 69, 10000, 15000⟩,
  ⟨73, 77, 10000, 15000⟩,
  ⟨77, 78, 10000, 15000⟩,
  ⟨78, 82, 10000, 15000⟩,
  ⟨82, 86, 10000, 15000⟩,
  ⟨86, 88, 10000, 15000⟩,
  ⟨88, 92, 10000, 15000⟩,
  ⟨92, 96, 10000, 15000⟩,
  ⟨96, 100, 10000, 15000⟩,
  ⟨100, 104, 10000, 15000⟩,
  ⟨104, 108, 10000, 15000⟩,
  ⟨108, 112, 10000, 15000⟩,
  ⟨112, 116, 10000, 15000⟩,
  ⟨116, 117, 10000, 15000⟩,
  ⟨117, 120, 10000, 15000⟩,
  ⟨120, 124, 10000, 15000⟩,
  ⟨124, 127, 10000, 15000⟩,
  ⟨127, 131, 10000, 15000⟩,
  ⟨134, 138, 10000, 13307⟩,
  ⟨138, 142, 10000, 13307⟩,
  ⟨142, 146, 10000, 13307⟩,
  ⟨28, 31, 12795, 19193⟩,
  ⟨134, 138, 13307, 26615⟩,
  ⟨138, 146, 13307, 26615⟩,
  ⟨178, 182, 13307, 26615⟩,
  ⟨182, 187, 13307, 26615⟩,
  ⟨42, 45, 13307, 19961⟩,
  ⟨45, 49, 13307, 19961⟩,
  ⟨49, 53, 13307, 19961⟩,
  ⟨53, 57, 13307, 19961⟩,
  ⟨0, 3, 13307, 16634⟩,
  ⟨3, 7, 13307, 16634⟩,
  ⟨7, 10, 13307, 16634⟩,
  ⟨10, 14, 13307, 16634⟩,
  ⟨14, 17, 13307, 16634⟩,
  ⟨17, 21, 13307, 16634⟩,
  ⟨21, 24, 13307, 16634⟩,
  ⟨24, 28, 13307, 16634⟩,
  ⟨31, 35, 13307, 16634⟩,
  ⟨35, 38, 13307, 16634⟩,
  ⟨38, 42, 13307, 16634⟩,
  ⟨73, 77, 15000, 20000⟩,
  ⟨77, 78, 15000, 20000⟩,
  ⟨78, 82, 15000, 20000⟩,
  ⟨82, 86, 15000, 20000⟩,
  ⟨86, 88, 15000, 20000⟩,
  ⟨88, 92, 15000, 20000⟩,
  ⟨92, 96, 15000, 20000⟩,
  ⟨96, 100, 15000, 20000⟩,
  ⟨100, 104, 15000, 20000⟩,
  ⟨104, 108, 15000, 20000⟩,
  ⟨108, 112, 15000, 20000⟩,
  ⟨112, 116, 15000, 20000⟩,
  ⟨116, 117, 15000, 20000⟩,
  ⟨117, 120, 15000, 20000⟩,
  ⟨120, 124, 15000, 20000⟩,
  ⟨124, 127, 15000, 20000⟩,
  ⟨127, 131, 15000, 20000⟩,
  ⟨57, 61, 15000, 16000⟩,
  ⟨61, 65, 15000, 16000⟩,
  ⟨65, 69, 15000, 16000⟩,
  ⟨57, 61, 16000, 24000⟩,
  ⟨61, 65, 16000, 24000⟩,
  ⟨65, 69, 16000, 24000⟩,
  ⟨69, 73, 16000, 24000⟩,
  ⟨0, 3, 16634, 19961⟩,
  ⟨3, 7, 16634, 19961⟩,
  ⟨7, 10, 16634, 19961⟩,
  ⟨10, 14, 16634, 19961⟩,
  ⟨14, 17, 16634, 19961⟩,
  ⟨17, 21, 16634, 19961⟩,
  ⟨21, 24, 16634, 19961⟩,
  ⟨24, 28, 16634, 19961⟩,
  ⟨28, 29, 16634, 19961⟩,
  ⟨29, 31, 16634, 19961⟩,
  ⟨31, 33, 16634, 19961⟩,
  ⟨33, 35, 16634, 19961⟩,
  ⟨35, 38, 16634, 19961⟩,
  ⟨38, 42, 16634, 19961⟩,
  ⟨26, 28, 19193, 22392⟩,
  ⟨31, 35, 19961, 26615⟩,
  ⟨35, 38, 19961, 26615⟩,
  ⟨38, 42, 19961, 26615⟩,
  ⟨42, 45, 19961, 26615⟩,
  ⟨49, 53, 19961, 26615⟩,
  ⟨53, 57, 19961, 26615⟩,
  ⟨0, 3, 19961, 23288⟩,
  ⟨3, 5, 19961, 23288⟩,
  ⟨5, 7, 19961, 23288⟩,
  ⟨7, 10, 19961, 23288⟩,
  ⟨10, 12, 19961, 23288⟩,
  ⟨12, 14, 19961, 23288⟩,
  ⟨14, 17, 19961, 23288⟩,
  ⟨17, 19, 19961, 23288⟩,
  ⟨19, 21, 19961, 23288⟩,
  ⟨21, 24, 19961, 23288⟩,
  ⟨24, 26, 19961, 23288⟩,
  ⟨28, 29, 19961, 23288⟩,
  ⟨29, 31, 19961, 23288⟩,
  ⟨45, 49, 19961, 23288⟩,
  ⟨73, 77, 20000, 30000⟩,
  ⟨117, 120, 20000, 30000⟩,
  ⟨124, 127, 20000, 30000⟩,
  ⟨131, 134, 20000, 30000⟩,
  ⟨77, 78, 20000, 25000⟩,
  ⟨78, 82, 20000, 24000⟩,
  ⟨82, 86, 20000, 24000⟩,
  ⟨86, 88, 20000, 24000⟩,
  ⟨92, 96, 20000, 24000⟩,
  ⟨96, 100, 20000, 24000⟩,
  ⟨100, 104, 20000, 24000⟩,
  ⟨104, 108, 20000, 24000⟩,
  ⟨108, 112, 20000, 24000⟩,
  ⟨112, 116, 20000, 24000⟩,
  ⟨116, 117, 20000, 24000⟩,
  ⟨88, 92, 20000, 22615⟩,
  ⟨120, 124, 20000, 22615⟩,
  ⟨127, 131, 20000, 22615⟩,
  ⟨26, 28, 22392, 25591⟩,
  ⟨88, 92, 22615, 30615⟩,
  ⟨120, 124, 22615, 30615⟩,
  ⟨127, 131, 22615, 30615⟩,
  ⟨0, 3, 23288, 26615⟩,
  ⟨3, 7, 23288, 26615⟩,
  ⟨7, 10, 23288, 26615⟩,
  ⟨10, 12, 23288, 26615⟩,
  ⟨12, 14, 23288, 26615⟩,
  ⟨14, 17, 23288, 26615⟩,
  ⟨17, 19, 23288, 26615⟩,
  ⟨19, 21, 23288, 26615⟩,
  ⟨21, 24, 23288, 26615⟩,
  ⟨24, 26, 23288, 26615⟩,
  ⟨26, 28, 23288, 26615⟩,
  ⟨28, 29, 23288, 26615⟩,
  ⟨29, 31, 23288, 26615⟩,
  ⟨45, 47, 23288, 26615⟩,
  ⟨47, 49, 23288, 26615⟩,
  ⟨78, 83, 24000, 36000⟩,
  ⟨83, 88, 24000, 36000⟩,
  ⟨92, 97, 24000, 36000⟩,
  ⟨97, 102, 24000, 36000⟩,
  ⟨102, 107, 24000, 36000⟩,
  ⟨107, 112, 24000, 36000⟩,
  ⟨112, 117, 24000, 36000⟩,
  ⟨57, 61, 24000, 32000⟩,
  ⟨61, 65, 24000, 32000⟩,
  ⟨65, 69, 24000, 32000⟩,
  ⟨69, 73, 24000, 32000⟩,
  ⟨77, 78, 25000, 30000⟩,
  ⟨3, 7, 25591, 28790⟩,
  ⟨10, 14, 25591, 28790⟩,
  ⟨209, 214, 26615, 53230⟩,
  ⟨214, 220, 26615, 53230⟩,
  ⟨220, 225, 26615, 53230⟩,
  ⟨225, 231, 26615, 53230⟩,
  ⟨231, 234, 26615, 53230⟩,
  ⟨234, 238, 26615, 53230⟩,
  ⟨238, 241, 26615, 53230⟩,
  ⟨241, 245, 26615, 53230⟩,
  ⟨245, 248, 26615, 53230⟩,
  ⟨248, 252, 26615, 53230⟩,
  ⟨252, 256, 26615, 53230⟩,
  ⟨256, 260, 26615, 53230⟩,
  ⟨146, 150, 26615, 39922⟩,
  ⟨150, 154, 26615, 39922⟩,
  ⟨154, 162, 26615, 39922⟩,
  ⟨162, 166, 26615, 39922⟩,
  ⟨166, 170, 26615, 39922⟩,
  ⟨170, 174, 26615, 39922⟩,
  ⟨174, 178, 26615, 39922⟩,
  ⟨178, 182, 26615, 39922⟩,
  ⟨182, 187, 26615, 39922⟩,
  ⟨187, 192, 26615, 39922⟩,
  ⟨192, 198, 26615, 39922⟩,
  ⟨198, 203, 26615, 39922⟩,
  ⟨203, 209, 26615, 39922⟩,
  ⟨142, 146, 26615, 38615⟩,
  ⟨48, 50, 26615, 36615⟩,
  ⟨54, 57, 26615, 36615⟩,
  ⟨134, 138, 26615, 36615⟩,
  ⟨138, 142, 26615, 35922⟩,
  ⟨50, 54, 26615, 34615⟩,
  ⟨42, 45, 26615, 31615⟩,
  ⟨45, 48, 26615, 31615⟩,
  ⟨0, 3, 26615, 29941⟩,
  ⟨7, 10, 26615, 29941⟩,
  ⟨10, 14, 26615, 29941⟩,
  ⟨14, 17, 26615, 29941⟩,
  ⟨17, 19, 26615, 29941⟩,
  ⟨19, 21, 26615, 29941⟩,
  ⟨21, 24, 26615, 29941⟩,
  ⟨24, 26, 26615, 29941⟩,
  ⟨26, 28, 26615, 29941⟩,
  ⟨28, 31, 26615, 29941⟩,
  ⟨31, 33, 26615, 29941⟩,
  ⟨33, 35, 26615, 29941⟩,
  ⟨35, 38, 26615, 29941⟩,
  ⟨38, 42, 26615, 29941⟩,
  ⟨3, 7, 28790, 31989⟩,
  ⟨10, 14, 28790, 31989⟩,
  ⟨14, 17, 28790, 31989⟩,
  ⟨22, 24, 28790, 31989⟩,
  ⟨24, 26, 28790, 31989⟩,
  ⟨0, 3, 29941, 33268⟩,
  ⟨3, 7, 29941, 33268⟩,
  ⟨7, 10, 29941, 33268⟩,
  ⟨10, 12, 29941, 33268⟩,
  ⟨12, 14, 29941, 33268⟩,
  ⟨14, 15, 29941, 33268⟩,
  ⟨17, 19, 29941, 33268⟩,
  ⟨19, 21, 29941, 33268⟩,
  ⟨21, 22, 29941, 33268⟩,
  ⟨28, 29, 29941, 33268⟩,
  ⟨29, 31, 29941, 33268⟩,
  ⟨31, 33, 29941, 33268⟩,
  ⟨33, 35, 29941, 33268⟩,
  ⟨35, 38, 29941, 33268⟩,
  ⟨38, 40, 29941, 33268⟩,
  ⟨40, 42, 29941, 33268⟩,
  ⟨26, 28, 29941, 31604⟩,
  ⟨73, 77, 30000, 40000⟩,
  ⟨117, 120, 30000, 40000⟩,
  ⟨124, 127, 30000, 40000⟩,
  ⟨131, 134, 30000, 40000⟩,
  ⟨77, 78, 30000, 35000⟩,
  ⟨88, 92, 30615, 40615⟩,
  ⟨120, 124, 30615, 40615⟩,
  ⟨127, 131, 30615, 40615⟩,
  ⟨15, 17, 31604, 33268⟩,
  ⟨22, 24, 31604, 33268⟩,
  ⟨24, 26, 31604, 33268⟩,
  ⟨26, 28, 31604, 33268⟩,
  ⟨42, 45, 31615, 36615⟩,
  ⟨45, 48, 31615, 36615⟩,
  ⟨57, 61, 32000, 40000⟩,
  ⟨61, 65, 32000, 40000⟩,
  ⟨65, 69, 32000, 40000⟩,
  ⟨69, 73, 32000, 40000⟩,
  ⟨0, 3, 33268, 36595⟩,
  ⟨3, 5, 33268, 36595⟩,
  ⟨5, 7, 33268, 36595⟩,
  ⟨7, 10, 33268, 36595⟩,
  ⟨10, 12, 33268, 36595⟩,
  ⟨12, 14, 33268, 36595⟩,
  ⟨14, 17, 33268, 36595⟩,
  ⟨17, 19, 33268, 36595⟩,
  ⟨19, 21, 33268, 36595⟩,
  ⟨21, 24, 33268, 36595⟩,
  ⟨24, 26, 33268, 36595⟩,
  ⟨26, 28, 33268, 36595⟩,
  ⟨28, 29, 33268, 36595⟩,
  ⟨29, 31, 33268, 36595⟩,
  ⟨35, 36, 33268, 36595⟩,
  ⟨36, 38, 33268, 36595⟩,
  ⟨38, 40, 33268, 36595⟩,
  ⟨40, 42, 33268, 36595⟩,
  ⟨31, 33, 33268, 34931⟩,
  ⟨33, 35, 33268, 34931⟩,
  ⟨50, 54, 34615, 39615⟩,
  ⟨31, 33, 34931, 36595⟩,
  ⟨33, 35, 34931, 36595⟩,
  ⟨77, 78, 35000, 40000⟩,
  ⟨0, 3, 35188, 38387⟩,
  ⟨7, 10, 35188, 38387⟩,
  ⟨14, 17, 35188, 38387⟩,
  ⟨21, 24, 35188, 38387⟩,
  ⟨24, 26, 35188, 38387⟩,
  ⟨26, 28, 35188, 38387⟩,
  ⟨28, 29, 35188, 38387⟩,
  ⟨31, 33, 35188, 36787⟩,
  ⟨138, 142, 35922, 43922⟩,
  ⟨78, 82, 36000, 41000⟩,
  ⟨82, 86, 36000, 41000⟩,
  ⟨86, 88, 36000, 41000⟩,
  ⟨92, 96, 36000, 41000⟩,
  ⟨96, 100, 36000, 41000⟩,
  ⟨100, 104, 36000, 41000⟩,
  ⟨104, 108, 36000, 41000⟩,
  ⟨108, 112, 36000, 41000⟩,
  ⟨112, 116, 36000, 41000⟩,
  ⟨116, 117, 36000, 41000⟩,
  ⟨3, 5, 36595, 39922⟩,
  ⟨5, 7, 36595, 39922⟩,
  ⟨10, 12, 36595, 39922⟩,
  ⟨12, 14, 36595, 39922⟩,
  ⟨14, 15, 36595, 39922⟩,
  ⟨15, 17, 36595, 39922⟩,
  ⟨17, 19, 36595, 39922⟩,
  ⟨19, 21, 36595, 39922⟩,
  ⟨21, 22, 36595, 39922⟩,
  ⟨22, 24, 36595, 39922⟩,
  ⟨29, 31, 36595, 38258⟩,
  ⟨31, 32, 36595, 38258⟩,
  ⟨32, 33, 36595, 38258⟩,
  ⟨33, 35, 36595, 38258⟩,
  ⟨35, 36, 36595, 38258⟩,
  ⟨36, 38, 36595, 38258⟩,
  ⟨38, 40, 36595, 38258⟩,
  ⟨40, 42, 36595, 38258⟩,
  ⟨42, 45, 36615, 41615⟩,
  ⟨45, 48, 36615, 41615⟩,
  ⟨54, 57, 36615, 41615⟩,
  ⟨134, 138, 36615, 41615⟩,
  ⟨48, 50, 36615, 37922⟩,
  ⟨48, 50, 37922, 41922⟩,
  ⟨28, 29, 38258, 39922⟩,
  ⟨29, 31, 38258, 39922⟩,
  ⟨31, 33, 38258, 39922⟩,
  ⟨33, 34, 38258, 39922⟩,
  ⟨34, 35, 38258, 39922⟩,
  ⟨35, 36, 38258, 39922⟩,
  ⟨36, 37, 38258, 39922⟩,
  ⟨37, 38, 38258, 39922⟩,
  ⟨38, 39, 38258, 39922⟩,
  ⟨39, 40, 38258, 39922⟩,
  ⟨40, 42, 38258, 39922⟩,
  ⟨0, 3, 38387, 41586⟩,
  ⟨7, 10, 38387, 41586⟩,
  ⟨24, 26, 38387, 41586⟩,
  ⟨26, 28, 38387, 41586⟩,
  ⟨142, 146, 38615, 43615⟩,
  ⟨50, 54, 39615, 44615⟩,
  ⟨154, 158, 39922, 53230⟩,
  ⟨158, 162, 39922, 53230⟩,
  ⟨162, 166, 39922, 53230⟩,
  ⟨166, 170, 39922, 53230⟩,
  ⟨174, 178, 39922, 53230⟩,
  ⟨182, 187, 39922, 53230⟩,
  ⟨187, 192, 39922, 53230⟩,
  ⟨192, 195, 39922, 53230⟩,
  ⟨203, 209, 39922, 53230⟩,
  ⟨178, 182, 39922, 51922⟩,
  ⟨195, 200, 39922, 51922⟩,
  ⟨170, 174, 39922, 49922⟩,
  ⟨200, 203, 39922, 49922⟩,
  ⟨36, 37, 39922, 44922⟩,
  ⟨37, 38, 39922, 44922⟩,
  ⟨38, 40, 39922, 44922⟩,
  ⟨40, 42, 39922, 44922⟩,
  ⟨146, 150, 39922, 44922⟩,
  ⟨150, 154, 39922, 44922⟩,
  ⟨0, 3, 39922, 43249⟩,
  ⟨3, 5, 39922, 43249⟩,
  ⟨5, 7, 39922, 43249⟩,
  ⟨7, 10, 39922, 43249⟩,
  ⟨10, 12, 39922, 43249⟩,
  ⟨12, 14, 39922, 43249⟩,
  ⟨14, 17, 39922, 43249⟩,
  ⟨17, 19, 39922, 43249⟩,
  ⟨19, 21, 39922, 43249⟩,
  ⟨21, 22, 39922, 43249⟩,
  ⟨22, 24, 39922, 43249⟩,
  ⟨28, 29, 39922, 41585⟩,
  ⟨29, 30, 39922, 41585⟩,
  ⟨30, 31, 39922, 41585⟩,
  ⟨31, 32, 39922, 41585⟩,
  ⟨32, 33, 39922, 41585⟩,
  ⟨33, 34, 39922, 41585⟩,
  ⟨34, 35, 39922, 41585⟩,
  ⟨35, 36, 39922, 41585⟩,
  ⟨57, 61, 40000, 45000⟩,
  ⟨61, 65, 40000, 45000⟩,
  ⟨65, 69, 40000, 45000⟩,
  ⟨69, 73, 40000, 45000⟩,
  ⟨73, 77, 40000, 45000⟩,
  ⟨77, 78, 40000, 45000⟩,
  ⟨117, 120, 40000, 45000⟩,
  ⟨124, 127, 40000, 45000⟩,
  ⟨131, 134, 40000, 45000⟩,
  ⟨88, 92, 40615, 45615⟩,
  ⟨120, 124, 40615, 45615⟩,
  ⟨127, 131, 40615, 45615⟩,
  ⟨78, 82, 41000, 46000⟩,
  ⟨82, 86, 41000, 46000⟩,
  ⟨86, 88, 41000, 46000⟩,
  ⟨92, 96, 41000, 46000⟩,
  ⟨96, 100, 41000, 46000⟩,
  ⟨100, 104, 41000, 46000⟩,
  ⟨104, 108, 41000, 46000⟩,
  ⟨108, 112, 41000, 46000⟩,
  ⟨112, 116, 41000, 46000⟩,
  ⟨116, 117, 41000, 46000⟩,
  ⟨24, 26, 41585, 43249⟩,
  ⟨26, 28, 41585, 43249⟩,
  ⟨28, 29, 41585, 43249⟩,
  ⟨29, 31, 41585, 43249⟩,
  ⟨31, 33, 41585, 43249⟩,
  ⟨33, 34, 41585, 43249⟩,
  ⟨34, 35, 41585, 43249⟩,
  ⟨35, 36, 41585, 43249⟩,
  ⟨1, 3, 41586, 44785⟩,
  ⟨3, 5, 41586, 44785⟩,
  ⟨42, 45, 41615, 46615⟩,
  ⟨45, 48, 41615, 46615⟩,
  ⟨54, 57, 41615, 46615⟩,
  ⟨134, 138, 41615, 46615⟩,
  ⟨48, 50, 41922, 51922⟩,
  ⟨35, 36, 43249, 48249⟩,
  ⟨0, 1, 43249, 46576⟩,
  ⟨7, 8, 43249, 46576⟩,
  ⟨14, 15, 43249, 46576⟩,
  ⟨21, 22, 43249, 46576⟩,
  ⟨5, 7, 43249, 44912⟩,
  ⟨8, 10, 43249, 44912⟩,
  ⟨10, 12, 43249, 44912⟩,
  ⟨12, 14, 43249, 44912⟩,
  ⟨15, 17, 43249, 44912⟩,
  ⟨17, 19, 43249, 44912⟩,
  ⟨19, 21, 43249, 44912⟩,
  ⟨22, 24, 43249, 44912⟩,
  ⟨24, 26, 43249, 44912⟩,
  ⟨26, 28, 43249, 44912⟩,
  ⟨28, 29, 43249, 44912⟩,
  ⟨29, 30, 43249, 44912⟩,
  ⟨30, 31, 43249, 44912⟩,
  ⟨31, 32, 43249, 44912⟩,
  ⟨32, 33, 43249, 44912⟩,
  ⟨33, 34, 43249, 44912⟩,
  ⟨34, 35, 43249, 44912⟩,
  ⟨142, 146, 43615, 48615⟩,
  ⟨138, 142, 43922, 48922⟩,
  ⟨50, 54, 44615, 49615⟩,
  ⟨0, 1, 44785, 47984⟩,
  ⟨1, 3, 44785, 47984⟩,
  ⟨3, 5, 44785, 47984⟩,
  ⟨5, 7, 44785, 47984⟩,
  ⟨7, 8, 44785, 47984⟩,
  ⟨8, 10, 44785, 47984⟩,
  ⟨10, 12, 44785, 47984⟩,
  ⟨14, 15, 44785, 47984⟩,
  ⟨12, 14, 44912, 46576⟩,
  ⟨15, 17, 44912, 46576⟩,
  ⟨17, 19, 44912, 46576⟩,
  ⟨19, 21, 44912, 46576⟩,
  ⟨22, 24, 44912, 46576⟩,
  ⟨24, 26, 44912, 46576⟩,
  ⟨26, 27, 44912, 46576⟩,
  ⟨27, 28, 44912, 46576⟩,
  ⟨28, 29, 44912, 46576⟩,
  ⟨29, 30, 44912, 46576⟩,
  ⟨30, 31, 44912, 46576⟩,
  ⟨31, 32, 44912, 46576⟩,
  ⟨32, 33, 44912, 46576⟩,
  ⟨33, 34, 44912, 46576⟩,
  ⟨34, 35, 44912, 46576⟩,
  ⟨38, 40, 44922, 49922⟩,
  ⟨40, 42, 44922, 49922⟩,
  ⟨146, 150, 44922, 49922⟩,
  ⟨150, 154, 44922, 49922⟩,
  ⟨36, 37, 44922, 47422⟩,
  ⟨37, 38, 44922, 47422⟩,
  ⟨57, 61, 45000, 50000⟩,
  ⟨61, 65, 45000, 50000⟩,
  ⟨65, 69, 45000, 50000⟩,
  ⟨69, 73, 45000, 50000⟩,
  ⟨73, 77, 45000, 50000⟩,
  ⟨77, 78, 45000, 50000⟩,
  ⟨117, 120, 45000, 50000⟩,
  ⟨124, 127, 45000, 50000⟩,
  ⟨131, 134, 45000, 50000⟩,
  ⟨88, 92, 45615, 50615⟩,
  ⟨120, 124, 45615, 50615⟩,
  ⟨127, 131, 45615, 50615⟩,
  ⟨78, 82, 46000, 51000⟩,
  ⟨82, 86, 46000, 51000⟩,
  ⟨86, 88, 46000, 51000⟩,
  ⟨92, 96, 46000, 51000⟩,
  ⟨96, 100, 46000, 51000⟩,
  ⟨100, 104, 46000, 51000⟩,
  ⟨104, 108, 46000, 51000⟩,
  ⟨108, 112, 46000, 51000⟩,
  ⟨112, 116, 46000, 51000⟩,
  ⟨116, 117, 46000, 51000⟩,
  ⟨26, 28, 46384, 47984⟩,
  ⟨0, 1, 46576, 48239⟩,
  ⟨1, 3, 46576, 48239⟩,
  ⟨3, 5, 46576, 48239⟩,
  ⟨5, 7, 46576, 48239⟩,
  ⟨7, 8, 46576, 48239⟩,
  ⟨8, 10, 46576, 48239⟩,
  ⟨10, 12, 46576, 48239⟩,
  ⟨12, 14, 46576, 48239⟩,
  ⟨14, 15, 46576, 48239⟩,
  ⟨15, 17, 46576, 48239⟩,
  ⟨17, 19, 46576, 48239⟩,
  ⟨19, 21, 46576, 48239⟩,
  ⟨21, 22, 46576, 48239⟩,
  ⟨22, 24, 46576, 48239⟩,
  ⟨24, 26, 46576, 48239⟩,
  ⟨26, 28, 46576, 48239⟩,
  ⟨28, 29, 46576, 48239⟩,
  ⟨29, 30, 46576, 48239⟩,
  ⟨30, 31, 46576, 48239⟩,
  ⟨31, 32, 46576, 48239⟩,
  ⟨32, 33, 46576, 48239⟩,
  ⟨33, 34, 46576, 48239⟩,
  ⟨34, 35, 46576, 48239⟩,
  ⟨42, 45, 46615, 51615⟩,
  ⟨45, 48, 46615, 51615⟩,
  ⟨54, 57, 46615, 51615⟩,
  ⟨134, 138, 46615, 51615⟩,
  ⟨36, 37, 47422, 49922⟩,
  ⟨37, 38, 47422, 49922⟩,
  ⟨0, 1, 48239, 49903⟩,
  ⟨1, 3, 48239, 49903⟩,
  ⟨3, 5, 48239, 49903⟩,
  ⟨5, 7, 48239, 49903⟩,
  ⟨7, 8, 48239, 49903⟩,
  ⟨8, 10, 48239, 49903⟩,
  ⟨10, 12, 48239, 49903⟩,
  ⟨12, 14, 48239, 49903⟩,
  ⟨14, 15, 48239, 49903⟩,
  ⟨15, 17, 48239, 49903⟩,
  ⟨17, 19, 48239, 49903⟩,
  ⟨19, 21, 48239, 49903⟩,
  ⟨21, 22, 48239, 49903⟩,
  ⟨22, 23, 48239, 49903⟩,
  ⟨23, 24, 48239, 49903⟩,
  ⟨24, 25, 48239, 49903⟩,
  ⟨25, 26, 48239, 49903⟩,
  ⟨26, 27, 48239, 49903⟩,
  ⟨27, 28, 48239, 49903⟩,
  ⟨28, 29, 48239, 49903⟩,
  ⟨29, 30, 48239, 49903⟩,
  ⟨30, 31, 48239, 49903⟩,
  ⟨31, 32, 48239, 49903⟩,
  ⟨32, 33, 48239, 49903⟩,
  ⟨33, 34, 48239, 49903⟩,
  ⟨34, 35, 48239, 49903⟩,
  ⟨35, 36, 48249, 53230⟩,
  ⟨142, 146, 48615, 53230⟩,
  ⟨138, 142, 48922, 53230⟩,
  ⟨15, 17, 49583, 51183⟩,
  ⟨50, 54, 49615, 53230⟩,
  ⟨0, 1, 49903, 53230⟩,
  ⟨7, 8, 49903, 53230⟩,
  ⟨1, 3, 49903, 51566⟩,
  ⟨3, 5, 49903, 51566⟩,
  ⟨5, 7, 49903, 51566⟩,
  ⟨8, 10, 49903, 51566⟩,
  ⟨10, 12, 49903, 51566⟩,
  ⟨12, 14, 49903, 51566⟩,
  ⟨14, 15, 49903, 51566⟩,
  ⟨15, 16, 49903, 51566⟩,
  ⟨16, 17, 49903, 51566⟩,
  ⟨17, 18, 49903, 51566⟩,
  ⟨18, 19, 49903, 51566⟩,
  ⟨19, 20, 49903, 51566⟩,
  ⟨20, 21, 49903, 51566⟩,
  ⟨21, 22, 49903, 51566⟩,
  ⟨22, 23, 49903, 51566⟩,
  ⟨23, 24, 49903, 51566⟩,
  ⟨24, 25, 49903, 51566⟩,
  ⟨25, 26, 49903, 51566⟩,
  ⟨26, 27, 49903, 51566⟩,
  ⟨27, 28, 49903, 51566⟩,
  ⟨28, 29, 49903, 51566⟩,
  ⟨29, 30, 49903, 51566⟩,
  ⟨30, 31, 49903, 51566⟩,
  ⟨31, 32, 49903, 51566⟩,
  ⟨32, 33, 49903, 51566⟩,
  ⟨33, 34, 49903, 51566⟩,
  ⟨34, 35, 49903, 51566⟩,
  ⟨36, 40, 49922, 53230⟩,
  ⟨40, 42, 49922, 53230⟩,
  ⟨146, 150, 49922, 53230⟩,
  ⟨150, 154, 49922, 53230⟩,
  ⟨170, 174, 49922, 53230⟩,
  ⟨200, 203, 49922, 53230⟩,
  ⟨57, 61, 50000, 53230⟩,
  ⟨61, 65, 50000, 53230⟩,
  ⟨65, 69, 50000, 53230⟩,
  ⟨69, 73, 50000, 53230⟩,
  ⟨73, 77, 50000, 53230⟩,
  ⟨77, 78, 50000, 53230⟩,
  ⟨117, 120, 50000, 53230⟩,
  ⟨124, 127, 50000, 53230⟩,
  ⟨131, 134, 50000, 53230⟩,
  ⟨88, 92, 50615, 53230⟩,
  ⟨120, 124, 50615, 53230⟩,
  ⟨127, 131, 50615, 53230⟩,
  ⟨78, 82, 51000, 53230⟩,
  ⟨82, 86, 51000, 53230⟩,
  ⟨86, 88, 51000, 53230⟩,
  ⟨92, 96, 51000, 53230⟩,
  ⟨96, 100, 51000, 53230⟩,
  ⟨100, 104, 51000, 53230⟩,
  ⟨104, 108, 51000, 53230⟩,
  ⟨108, 112, 51000, 53230⟩,
  ⟨112, 116, 51000, 53230⟩,
  ⟨116, 117, 51000, 53230⟩,
  ⟨1, 3, 51566, 53230⟩,
  ⟨3, 5, 51566, 53230⟩,
  ⟨5, 7, 51566, 53230⟩,
  ⟨8, 10, 51566, 53230⟩,
  ⟨10, 12, 51566, 53230⟩,
  ⟨12, 14, 51566, 53230⟩,
  ⟨14, 15, 51566, 53230⟩,
  ⟨15, 17, 51566, 53230⟩,
  ⟨17, 19, 51566, 53230⟩,
  ⟨19, 21, 51566, 53230⟩,
  ⟨21, 22, 51566, 53230⟩,
  ⟨22, 24, 51566, 53230⟩,
  ⟨24, 25, 51566, 53230⟩,
  ⟨25, 26, 51566, 53230⟩,
  ⟨26, 27, 51566, 53230⟩,
  ⟨27, 28, 51566, 53230⟩,
  ⟨28, 29, 51566, 53230⟩,
  ⟨29, 30, 51566, 53230⟩,
  ⟨30, 31, 51566, 53230⟩,
  ⟨31, 32, 51566, 53230⟩,
  ⟨32, 33, 51566, 53230⟩,
  ⟨33, 34, 51566, 53230⟩,
  ⟨34, 35, 51566, 53230⟩,
  ⟨42, 45, 51615, 53230⟩,
  ⟨45, 48, 51615, 53230⟩,
  ⟨54, 57, 51615, 53230⟩,
  ⟨134, 138, 51615, 53230⟩,
  ⟨48, 50, 51922, 53230⟩,
  ⟨178, 182, 51922, 53230⟩,
  ⟨195, 199, 51922, 53230⟩,
  ⟨199, 200, 51922, 53230⟩
]

private theorem strip0 : Covers rects 0 1 53230 :=
  covers_strip rects 0 1 53230 (by decide) (by decide)

private theorem strip1 : Covers rects 1 3 53230 :=
  covers_strip rects 1 3 53230 (by decide) (by decide)

private theorem strip2 : Covers rects 3 5 53230 :=
  covers_strip rects 3 5 53230 (by decide) (by decide)

private theorem strip3 : Covers rects 5 7 53230 :=
  covers_strip rects 5 7 53230 (by decide) (by decide)

private theorem strip4 : Covers rects 7 8 53230 :=
  covers_strip rects 7 8 53230 (by decide) (by decide)

private theorem strip5 : Covers rects 8 10 53230 :=
  covers_strip rects 8 10 53230 (by decide) (by decide)

private theorem strip6 : Covers rects 10 12 53230 :=
  covers_strip rects 10 12 53230 (by decide) (by decide)

private theorem strip7 : Covers rects 12 14 53230 :=
  covers_strip rects 12 14 53230 (by decide) (by decide)

private theorem strip8 : Covers rects 14 15 53230 :=
  covers_strip rects 14 15 53230 (by decide) (by decide)

private theorem strip9 : Covers rects 15 16 53230 :=
  covers_strip rects 15 16 53230 (by decide) (by decide)

private theorem strip10 : Covers rects 16 17 53230 :=
  covers_strip rects 16 17 53230 (by decide) (by decide)

private theorem strip11 : Covers rects 17 18 53230 :=
  covers_strip rects 17 18 53230 (by decide) (by decide)

private theorem strip12 : Covers rects 18 19 53230 :=
  covers_strip rects 18 19 53230 (by decide) (by decide)

private theorem strip13 : Covers rects 19 20 53230 :=
  covers_strip rects 19 20 53230 (by decide) (by decide)

private theorem strip14 : Covers rects 20 21 53230 :=
  covers_strip rects 20 21 53230 (by decide) (by decide)

private theorem strip15 : Covers rects 21 22 53230 :=
  covers_strip rects 21 22 53230 (by decide) (by decide)

private theorem strip16 : Covers rects 22 23 53230 :=
  covers_strip rects 22 23 53230 (by decide) (by decide)

private theorem strip17 : Covers rects 23 24 53230 :=
  covers_strip rects 23 24 53230 (by decide) (by decide)

private theorem strip18 : Covers rects 24 25 53230 :=
  covers_strip rects 24 25 53230 (by decide) (by decide)

private theorem strip19 : Covers rects 25 26 53230 :=
  covers_strip rects 25 26 53230 (by decide) (by decide)

private theorem strip20 : Covers rects 26 27 53230 :=
  covers_strip rects 26 27 53230 (by decide) (by decide)

private theorem strip21 : Covers rects 27 28 53230 :=
  covers_strip rects 27 28 53230 (by decide) (by decide)

private theorem strip22 : Covers rects 28 29 53230 :=
  covers_strip rects 28 29 53230 (by decide) (by decide)

private theorem strip23 : Covers rects 29 30 53230 :=
  covers_strip rects 29 30 53230 (by decide) (by decide)

private theorem strip24 : Covers rects 30 31 53230 :=
  covers_strip rects 30 31 53230 (by decide) (by decide)

private theorem strip25 : Covers rects 31 32 53230 :=
  covers_strip rects 31 32 53230 (by decide) (by decide)

private theorem strip26 : Covers rects 32 33 53230 :=
  covers_strip rects 32 33 53230 (by decide) (by decide)

private theorem strip27 : Covers rects 33 34 53230 :=
  covers_strip rects 33 34 53230 (by decide) (by decide)

private theorem strip28 : Covers rects 34 35 53230 :=
  covers_strip rects 34 35 53230 (by decide) (by decide)

private theorem strip29 : Covers rects 35 36 53230 :=
  covers_strip rects 35 36 53230 (by decide) (by decide)

private theorem strip30 : Covers rects 36 37 53230 :=
  covers_strip rects 36 37 53230 (by decide) (by decide)

private theorem strip31 : Covers rects 37 38 53230 :=
  covers_strip rects 37 38 53230 (by decide) (by decide)

private theorem strip32 : Covers rects 38 39 53230 :=
  covers_strip rects 38 39 53230 (by decide) (by decide)

private theorem strip33 : Covers rects 39 40 53230 :=
  covers_strip rects 39 40 53230 (by decide) (by decide)

private theorem strip34 : Covers rects 40 42 53230 :=
  covers_strip rects 40 42 53230 (by decide) (by decide)

private theorem strip35 : Covers rects 42 45 53230 :=
  covers_strip rects 42 45 53230 (by decide) (by decide)

private theorem strip36 : Covers rects 45 47 53230 :=
  covers_strip rects 45 47 53230 (by decide) (by decide)

private theorem strip37 : Covers rects 47 48 53230 :=
  covers_strip rects 47 48 53230 (by decide) (by decide)

private theorem strip38 : Covers rects 48 49 53230 :=
  covers_strip rects 48 49 53230 (by decide) (by decide)

private theorem strip39 : Covers rects 49 50 53230 :=
  covers_strip rects 49 50 53230 (by decide) (by decide)

private theorem strip40 : Covers rects 50 53 53230 :=
  covers_strip rects 50 53 53230 (by decide) (by decide)

private theorem strip41 : Covers rects 53 54 53230 :=
  covers_strip rects 53 54 53230 (by decide) (by decide)

private theorem strip42 : Covers rects 54 57 53230 :=
  covers_strip rects 54 57 53230 (by decide) (by decide)

private theorem strip43 : Covers rects 57 61 53230 :=
  covers_strip rects 57 61 53230 (by decide) (by decide)

private theorem strip44 : Covers rects 61 65 53230 :=
  covers_strip rects 61 65 53230 (by decide) (by decide)

private theorem strip45 : Covers rects 65 69 53230 :=
  covers_strip rects 65 69 53230 (by decide) (by decide)

private theorem strip46 : Covers rects 69 73 53230 :=
  covers_strip rects 69 73 53230 (by decide) (by decide)

private theorem strip47 : Covers rects 73 77 53230 :=
  covers_strip rects 73 77 53230 (by decide) (by decide)

private theorem strip48 : Covers rects 77 78 53230 :=
  covers_strip rects 77 78 53230 (by decide) (by decide)

private theorem strip49 : Covers rects 78 82 53230 :=
  covers_strip rects 78 82 53230 (by decide) (by decide)

private theorem strip50 : Covers rects 82 83 53230 :=
  covers_strip rects 82 83 53230 (by decide) (by decide)

private theorem strip51 : Covers rects 83 86 53230 :=
  covers_strip rects 83 86 53230 (by decide) (by decide)

private theorem strip52 : Covers rects 86 88 53230 :=
  covers_strip rects 86 88 53230 (by decide) (by decide)

private theorem strip53 : Covers rects 88 92 53230 :=
  covers_strip rects 88 92 53230 (by decide) (by decide)

private theorem strip54 : Covers rects 92 96 53230 :=
  covers_strip rects 92 96 53230 (by decide) (by decide)

private theorem strip55 : Covers rects 96 97 53230 :=
  covers_strip rects 96 97 53230 (by decide) (by decide)

private theorem strip56 : Covers rects 97 100 53230 :=
  covers_strip rects 97 100 53230 (by decide) (by decide)

private theorem strip57 : Covers rects 100 102 53230 :=
  covers_strip rects 100 102 53230 (by decide) (by decide)

private theorem strip58 : Covers rects 102 104 53230 :=
  covers_strip rects 102 104 53230 (by decide) (by decide)

private theorem strip59 : Covers rects 104 107 53230 :=
  covers_strip rects 104 107 53230 (by decide) (by decide)

private theorem strip60 : Covers rects 107 108 53230 :=
  covers_strip rects 107 108 53230 (by decide) (by decide)

private theorem strip61 : Covers rects 108 112 53230 :=
  covers_strip rects 108 112 53230 (by decide) (by decide)

private theorem strip62 : Covers rects 112 116 53230 :=
  covers_strip rects 112 116 53230 (by decide) (by decide)

private theorem strip63 : Covers rects 116 117 53230 :=
  covers_strip rects 116 117 53230 (by decide) (by decide)

private theorem strip64 : Covers rects 117 120 53230 :=
  covers_strip rects 117 120 53230 (by decide) (by decide)

private theorem strip65 : Covers rects 120 124 53230 :=
  covers_strip rects 120 124 53230 (by decide) (by decide)

private theorem strip66 : Covers rects 124 127 53230 :=
  covers_strip rects 124 127 53230 (by decide) (by decide)

private theorem strip67 : Covers rects 127 131 53230 :=
  covers_strip rects 127 131 53230 (by decide) (by decide)

private theorem strip68 : Covers rects 131 134 53230 :=
  covers_strip rects 131 134 53230 (by decide) (by decide)

private theorem strip69 : Covers rects 134 138 53230 :=
  covers_strip rects 134 138 53230 (by decide) (by decide)

private theorem strip70 : Covers rects 138 142 53230 :=
  covers_strip rects 138 142 53230 (by decide) (by decide)

private theorem strip71 : Covers rects 142 146 53230 :=
  covers_strip rects 142 146 53230 (by decide) (by decide)

private theorem strip72 : Covers rects 146 150 53230 :=
  covers_strip rects 146 150 53230 (by decide) (by decide)

private theorem strip73 : Covers rects 150 154 53230 :=
  covers_strip rects 150 154 53230 (by decide) (by decide)

private theorem strip74 : Covers rects 154 158 53230 :=
  covers_strip rects 154 158 53230 (by decide) (by decide)

private theorem strip75 : Covers rects 158 162 53230 :=
  covers_strip rects 158 162 53230 (by decide) (by decide)

private theorem strip76 : Covers rects 162 166 53230 :=
  covers_strip rects 162 166 53230 (by decide) (by decide)

private theorem strip77 : Covers rects 166 170 53230 :=
  covers_strip rects 166 170 53230 (by decide) (by decide)

private theorem strip78 : Covers rects 170 174 53230 :=
  covers_strip rects 170 174 53230 (by decide) (by decide)

private theorem strip79 : Covers rects 174 178 53230 :=
  covers_strip rects 174 178 53230 (by decide) (by decide)

private theorem strip80 : Covers rects 178 182 53230 :=
  covers_strip rects 178 182 53230 (by decide) (by decide)

private theorem strip81 : Covers rects 182 187 53230 :=
  covers_strip rects 182 187 53230 (by decide) (by decide)

private theorem strip82 : Covers rects 187 190 53230 :=
  covers_strip rects 187 190 53230 (by decide) (by decide)

private theorem strip83 : Covers rects 190 192 53230 :=
  covers_strip rects 190 192 53230 (by decide) (by decide)

private theorem strip84 : Covers rects 192 194 53230 :=
  covers_strip rects 192 194 53230 (by decide) (by decide)

private theorem strip85 : Covers rects 194 195 53230 :=
  covers_strip rects 194 195 53230 (by decide) (by decide)

private theorem strip86 : Covers rects 195 198 53230 :=
  covers_strip rects 195 198 53230 (by decide) (by decide)

private theorem strip87 : Covers rects 198 199 53230 :=
  covers_strip rects 198 199 53230 (by decide) (by decide)

private theorem strip88 : Covers rects 199 200 53230 :=
  covers_strip rects 199 200 53230 (by decide) (by decide)

private theorem strip89 : Covers rects 200 202 53230 :=
  covers_strip rects 200 202 53230 (by decide) (by decide)

private theorem strip90 : Covers rects 202 203 53230 :=
  covers_strip rects 202 203 53230 (by decide) (by decide)

private theorem strip91 : Covers rects 203 205 53230 :=
  covers_strip rects 203 205 53230 (by decide) (by decide)

private theorem strip92 : Covers rects 205 209 53230 :=
  covers_strip rects 205 209 53230 (by decide) (by decide)

private theorem strip93 : Covers rects 209 212 53230 :=
  covers_strip rects 209 212 53230 (by decide) (by decide)

private theorem strip94 : Covers rects 212 214 53230 :=
  covers_strip rects 212 214 53230 (by decide) (by decide)

private theorem strip95 : Covers rects 214 216 53230 :=
  covers_strip rects 214 216 53230 (by decide) (by decide)

private theorem strip96 : Covers rects 216 219 53230 :=
  covers_strip rects 216 219 53230 (by decide) (by decide)

private theorem strip97 : Covers rects 219 220 53230 :=
  covers_strip rects 219 220 53230 (by decide) (by decide)

private theorem strip98 : Covers rects 220 223 53230 :=
  covers_strip rects 220 223 53230 (by decide) (by decide)

private theorem strip99 : Covers rects 223 225 53230 :=
  covers_strip rects 223 225 53230 (by decide) (by decide)

private theorem strip100 : Covers rects 225 227 53230 :=
  covers_strip rects 225 227 53230 (by decide) (by decide)

private theorem strip101 : Covers rects 227 231 53230 :=
  covers_strip rects 227 231 53230 (by decide) (by decide)

private theorem strip102 : Covers rects 231 234 53230 :=
  covers_strip rects 231 234 53230 (by decide) (by decide)

private theorem strip103 : Covers rects 234 238 53230 :=
  covers_strip rects 234 238 53230 (by decide) (by decide)

private theorem strip104 : Covers rects 238 241 53230 :=
  covers_strip rects 238 241 53230 (by decide) (by decide)

private theorem strip105 : Covers rects 241 245 53230 :=
  covers_strip rects 241 245 53230 (by decide) (by decide)

private theorem strip106 : Covers rects 245 248 53230 :=
  covers_strip rects 245 248 53230 (by decide) (by decide)

private theorem strip107 : Covers rects 248 252 53230 :=
  covers_strip rects 248 252 53230 (by decide) (by decide)

private theorem strip108 : Covers rects 252 256 53230 :=
  covers_strip rects 252 256 53230 (by decide) (by decide)

private theorem strip109 : Covers rects 256 260 53230 :=
  covers_strip rects 256 260 53230 (by decide) (by decide)

private theorem strip110 : Covers rects 260 267 53230 :=
  covers_strip rects 260 267 53230 (by decide) (by decide)

private theorem strip111 : Covers rects 267 274 53230 :=
  covers_strip rects 267 274 53230 (by decide) (by decide)

private theorem strip112 : Covers rects 274 289 53230 :=
  covers_strip rects 274 289 53230 (by decide) (by decide)

private theorem strip113 : Covers rects 289 303 53230 :=
  covers_strip rects 289 303 53230 (by decide) (by decide)

private theorem strip114 : Covers rects 303 318 53230 :=
  covers_strip rects 303 318 53230 (by decide) (by decide)

private theorem strip115 : Covers rects 318 347 53230 :=
  covers_strip rects 318 347 53230 (by decide) (by decide)

private theorem strip116 : Covers rects 347 376 53230 :=
  covers_strip rects 347 376 53230 (by decide) (by decide)

private theorem strip117 : Covers rects 376 405 53230 :=
  covers_strip rects 376 405 53230 (by decide) (by decide)

private theorem strip118 : Covers rects 405 463 53230 :=
  covers_strip rects 405 463 53230 (by decide) (by decide)

private theorem strip119 : Covers rects 463 521 53230 :=
  covers_strip rects 463 521 53230 (by decide) (by decide)

private theorem strip120 : Covers rects 521 579 53230 :=
  covers_strip rects 521 579 53230 (by decide) (by decide)

private theorem strip121 : Covers rects 579 637 53230 :=
  covers_strip rects 579 637 53230 (by decide) (by decide)

private theorem strip122 : Covers rects 637 695 53230 :=
  covers_strip rects 637 695 53230 (by decide) (by decide)

private theorem strip123 : Covers rects 695 753 53230 :=
  covers_strip rects 695 753 53230 (by decide) (by decide)

private theorem strip124 : Covers rects 753 811 53230 :=
  covers_strip rects 753 811 53230 (by decide) (by decide)

private theorem strip125 : Covers rects 811 869 53230 :=
  covers_strip rects 811 869 53230 (by decide) (by decide)

private theorem strip126 : Covers rects 869 898 53230 :=
  covers_strip rects 869 898 53230 (by decide) (by decide)

private theorem strip127 : Covers rects 898 912 53230 :=
  covers_strip rects 898 912 53230 (by decide) (by decide)

private theorem strip128 : Covers rects 912 927 53230 :=
  covers_strip rects 912 927 53230 (by decide) (by decide)

theorem slab_covered : Covers rects 0 927 53230 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip0 strip1) (covers_join strip2 strip3)) (covers_join (covers_join strip4 strip5) (covers_join strip6 strip7))) (covers_join (covers_join (covers_join strip8 strip9) (covers_join strip10 strip11)) (covers_join (covers_join strip12 strip13) (covers_join strip14 strip15)))) (covers_join (covers_join (covers_join (covers_join strip16 strip17) (covers_join strip18 strip19)) (covers_join (covers_join strip20 strip21) (covers_join strip22 strip23))) (covers_join (covers_join (covers_join strip24 strip25) (covers_join strip26 strip27)) (covers_join (covers_join strip28 strip29) (covers_join strip30 strip31))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip32 strip33) (covers_join strip34 strip35)) (covers_join (covers_join strip36 strip37) (covers_join strip38 strip39))) (covers_join (covers_join (covers_join strip40 strip41) (covers_join strip42 strip43)) (covers_join (covers_join strip44 strip45) (covers_join strip46 strip47)))) (covers_join (covers_join (covers_join (covers_join strip48 strip49) (covers_join strip50 strip51)) (covers_join (covers_join strip52 strip53) (covers_join strip54 strip55))) (covers_join (covers_join (covers_join strip56 strip57) (covers_join strip58 strip59)) (covers_join (covers_join strip60 strip61) (covers_join strip62 strip63)))))) (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join strip64 strip65) (covers_join strip66 strip67)) (covers_join (covers_join strip68 strip69) (covers_join strip70 strip71))) (covers_join (covers_join (covers_join strip72 strip73) (covers_join strip74 strip75)) (covers_join (covers_join strip76 strip77) (covers_join strip78 strip79)))) (covers_join (covers_join (covers_join (covers_join strip80 strip81) (covers_join strip82 strip83)) (covers_join (covers_join strip84 strip85) (covers_join strip86 strip87))) (covers_join (covers_join (covers_join strip88 strip89) (covers_join strip90 strip91)) (covers_join (covers_join strip92 strip93) (covers_join strip94 strip95))))) (covers_join (covers_join (covers_join (covers_join (covers_join strip96 strip97) (covers_join strip98 strip99)) (covers_join (covers_join strip100 strip101) (covers_join strip102 strip103))) (covers_join (covers_join (covers_join strip104 strip105) (covers_join strip106 strip107)) (covers_join (covers_join strip108 strip109) (covers_join strip110 strip111)))) (covers_join (covers_join (covers_join (covers_join strip112 strip113) (covers_join strip114 strip115)) (covers_join (covers_join strip116 strip117) (covers_join strip118 strip119))) (covers_join (covers_join (covers_join strip120 strip121) (covers_join strip122 strip123)) (covers_join (covers_join strip124 strip125) (covers_join strip126 (covers_join strip127 strip128))))))))
end Landau.Archive0526.Slab0
