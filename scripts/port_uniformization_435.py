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
subprocess.run(['git','-C',str(root),'diff','--check'],check=True)
subprocess.run(['git','-C',str(root),'diff'],check=True)
