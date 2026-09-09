# PROVES: The fit reviewer, frames, clips and QA import the same updated player.
# PAID-FAILURE: A corrected manifest cannot repair a player embedded from an older revision.
# proven-at: UNPROVEN until portable QA.
from pathlib import Path
base=Path(__file__).resolve().parent
for kind in ['stills','video','qa','review','package','portable-qa']:
 ext='py' if kind=='package' else 'mjs'
 source=base/f'dtp4-whole-sleeve-{kind}-v1.{ext}'
 s=source.read_text(); before=len(s.splitlines())
 s=s.replace('dtp4-whole-sleeve-player-v1.mjs','dtp4-canonical-fit-player-v1.mjs').replace('review-v7.html','review-v8.html').replace('ducktyper-whole-sleeve-revision-v1.zip','ducktyper-canonical-fit-v1.zip').replace('package-audit-whole-sleeve-v1.json','package-audit-canonical-fit-v1.json')
 if kind=='review':
  a='ProfRod now moves whole sleeves at the shoulders and wrists, with visible hands and pants. Mator has smaller arm shells; Quackster has larger hands fitted into the cuffs. Compare the originals with both motion styles.'
  assert s.count(a)==1;s=s.replace(a,'Canonical measurements now guide the assembled proportions. ProfRod has a sleeve-free trunk and full trousers; Mator is fitted to his three-quarter stance; Quackster’s open gloves attach at their cuffs. Compare both motion styles, then inspect the measured differences below.')
  s=s.replace('Unchanged reference · matched height','Unchanged reference · fixed 760px height')
  a='<h2>Exploded parts kit';assert s.count(a)==1;s=s.replace(a,'<h2>Canonical fit — before and after</h2><div id="fitEvidence"></div><p class="muted">The target stays fixed. Envelopes and joint landmarks guide proportions; pixel residuals then refine the real assembled rig. These scores measure this reference pose and retain differences in expression, paint and perspective.</p><p><a href="fit-report.json" download>Fit measurements and search history</a> · <a href="fit/quackster-cuffs.png" download>Both open glove attachments</a></p><h2>Exploded parts kit')
  a="function select(id){";assert s.count(a)==1;s=s.replace(a,"function select(id){$('fitEvidence').innerHTML='<img style=\"width:100%;height:auto\" src=\"fit/'+id+'-comparison.png\" alt=\"Canonical, previous and fitted '+id+' with residual heatmaps\">';")
  s=s.replace('The original keeps its original pose and perspective. Equal total height exposes proportion differences; it does not certify likeness.','The original keeps its original pose and perspective at a fixed height independent of the candidate. Residual maps expose differences; they do not certify likeness.')
  s=s.replace('48 drawings · 3 character manifests','Measured fit with preserved prior results · 48 drawings · 3 character manifests')
 if kind=='package':
  start=s.index("readme='''");end=s.index("'''",start+10)+3
  s=s[:start]+"readme='''DuckTyper canonical fitting review — 2026-09-09\n\nOpen review.html without a server. Source natural/cutout MP4 downloads, all 48 transparent parts, manifests and the shared player are included.\n\nCanonical originals are hash-pinned and evaluated at a fixed 760px visible height. fit-report.json records manual semantic envelopes and shoulder/wrist/hip landmarks, bounded parameter search history, before/after measurements and limitations. fit/ contains canonical targets, residual heatmaps and comparison boards. Raster-search files record the second optimization stage. Scores do not confer visual approval.\n\nProfRod has a new sleeve-free torso, concealed waist bridge and full trouser legs. Whole sleeves rotate only at shoulders and wrists. Mator scales and asymmetric rest attachments are fitted to canonical three-quarter placement. Quackster open palms have per-drawing wrist registration and tuck behind sleeve cuffs; gripping variants remain unchanged.\n\nrepair-import.json and targeted-prompts.json record imagegen corrections. The prior source atlas and import are retained as source history; atlas.png is the current sixteen-part review atlas. kit.json is authoritative for current part hashes and registration. Videos are six silent eight-second 24fps source studies and three comparisons. Existing production artwork is not replaced.\n'''"+s[end:]
 target=base/f'dtp4-canonical-fit-{kind}-v1.{ext}';target.open('x').write(s)
 assert len(s.splitlines())>=before/2 or kind=='package'
 print(target.name,before,'->',len(s.splitlines()))
