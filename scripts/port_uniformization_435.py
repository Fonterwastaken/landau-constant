#!/usr/bin/env python3
"""Minimal source-compatibility patch for the pinned upstream proof.
No theorem statements or proof obligations are weakened. The workflow
checks the exact upstream git revision before applying this patch.
"""
from pathlib import Path
import subprocess
root=Path('.lake/packages/jordan_pick')
assert subprocess.check_output(['git','-C',str(root),'rev-parse','HEAD'],text=True).strip()=='7905cd4c75038b823a8204e5474996905dd50800'
def patch(path,old,new):
    p=root/path
    s=p.read_text()
    assert s.count(old)==1,(path,old)
    p.write_text(s.replace(old,new,1))
patch('Rado/Surface/Charts.lean','abbrev riemannAtlas','noncomputable abbrev riemannAtlas')
patch('Uniformization/RMT/RiemannMapping.lean',
      '(eventually_mem_nhdsWithin.mono fun g hg ↦ hg.2.1)',
      '(eventually_mem_nhdsWithin.mono fun g (hg : g ∈ s) ↦ hg.2.1)')
patch('Rado/Surface/Harmonic.lean','def chartImage','noncomputable def chartImage')
patch('Uniformization/RMT/HomTrivialRMT.lean',
      '(eventually_mem_nhdsWithin.mono fun g hg ↦ hg.2.1)',
      '(eventually_mem_nhdsWithin.mono fun g (hg : g ∈ s) ↦ hg.2.1)')
patch('Rado/Surface/Barriers.lean','def configY','noncomputable def configY')
patch('Rado/Surface/Barriers.lean','def configFamily','noncomputable def configFamily')
for name in ('disk','odisk','circ','posUnion','negUnion','raw','bcircles'):
    patch('Uniformization/Surface/Piece/Data.lean',f'def {name} : Set X',f'noncomputable def {name} : Set X')
patch('Uniformization/Surface/Green.lean','(fun y hy ↦ hy.1)\n                (fun y hy ↦ hne0 y (hD_of y hy.1 hy.2.2.2.le) (hV₃ne y hy)) A',
      '(fun y (hy : y ∈ V₃) ↦ hy.1)\n                (fun y (hy : y ∈ V₃) ↦ hne0 y (hD_of y hy.1 hy.2.2.2.le) (hV₃ne y hy)) A')
for name in ('ChartDisk.core','ChartDisk.ocore'):
    patch('Uniformization/Surface/Piece/Cover.lean',f'def {name}',f'noncomputable def {name}')
patch('Uniformization/Surface/Piece/Round.lean','def posCross','noncomputable def posCross')
patch('Uniformization/Surface/Fill/BoundaryEntry.lean','rw [← Set.InjOn.image_inter hinj (fun u hu => hu.1) (fun u hu => hu.1), hMeq]','rw [← Set.InjOn.image_inter hinj (fun u (hu : u ∈ Mm) => hu.1) (fun u (hu : u ∈ Mp) => hu.1), hMeq]')
patch('Uniformization/Surface/Fill/PolyRay.lean',
      'refine Set.mem_biUnion (List.mem_take_iff_getElem.mpr\n        ⟨l, by omega, rfl⟩) ?_\n      rw [hf_at l m hml (by omega)]; exact hyl',
      'have hli : l < (Acc m).L.length := hl.trans hi\n      have hmemb : (Acc m).L[l] ∈ List.take i (Acc m).L :=\n        List.mem_take_iff_getElem.mpr ⟨l, lt_min hl hli, rfl⟩\n      have hymem : y ∈ (Acc m).L[l].img := by rw [hf_at l m hml hli]; exact hyl\n      exact Set.mem_iUnion₂.mpr ⟨(Acc m).L[l], hmemb, hymem⟩')
subprocess.run(['git','-C',str(root),'diff','--check'],check=True)
subprocess.run(['git','-C',str(root),'diff'],check=True)
