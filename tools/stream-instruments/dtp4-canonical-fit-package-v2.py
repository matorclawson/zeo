# PROVES: The portable package contains the complete authored kit and its local references.
# PAID-FAILURE: A ZIP link inside its own ZIP points to a missing recursive archive.
# proven-at: UNPROVEN until package audit and independent browser extraction checks.
from pathlib import Path
import hashlib,json,sys,zipfile
from html.parser import HTMLParser
root=Path(sys.argv[1]); archive=root/'ducktyper-canonical-fit-v2.zip'
assert not archive.exists()
html=(root/'review-v9.html').read_text()
anchor='<a class="button download" href="ducktyper-canonical-fit-v2.zip" download>Download all 3 kits</a>'
assert html.count(anchor)==1
portable=html.replace(anchor,'<span class="download muted">All three kits are included in this folder.</span>')
readme='''DuckTyper canonical fitting review — 2026-09-09

Open review.html without a server. Source natural/cutout MP4 downloads, all 48 transparent parts, manifests and the shared player are included.

Canonical originals are hash-pinned and evaluated at a fixed 760px visible height. fit-report.json records manual semantic envelopes and shoulder/wrist/hip landmarks, bounded parameter search history, before/after measurements and limitations. fit/ contains canonical targets, residual heatmaps and comparison boards. Raster-search files record the second optimization stage. selection.json distinguishes selected versus rejected fitting traces. Scores do not confer visual approval.

ProfRod has a new sleeve-free torso, concealed waist bridge and full trouser legs. Whole sleeves rotate only at shoulders and wrists. Mator scales and asymmetric rest attachments are fitted to canonical three-quarter placement. Quackster open palms have per-drawing wrist registration and tuck behind sleeve cuffs; gripping variants remain unchanged.

repair-import.json and targeted-prompts.json record imagegen corrections. The prior source atlas and import are retained as source history; atlas.png is the current sixteen-part review atlas. kit.json is authoritative for current part hashes and registration. Videos are six silent eight-second 24fps source studies and three comparisons. Existing production artwork is not replaced.
'''
(root/'README.txt').write_text(readme)
excludes={'review-v8.html','package-audit-v3.json','review-v9.html','package-audit-v2.json','review-v4.html','portable-profrod.png','portable-mator.png','portable-quackster.png','package-audit.json','package-audit-canonical-fit-v2.json','review.html','review-v2.html','review-v3.html','review-desktop-initial.png','downloaded-review-pose.svg'}
files=sorted(p for p in root.rglob('*') if p.is_file() and p.name not in excludes and p.suffix!='.zip')
with zipfile.ZipFile(archive,'x',compression=zipfile.ZIP_DEFLATED,compresslevel=6) as z:
 z.writestr('review.html',portable)
 for p in files:z.write(p,p.relative_to(root))
class Links(HTMLParser):
 def __init__(self):super().__init__();self.paths=[]
 def handle_starttag(self,tag,attrs):
  for k,v in attrs:
   if k in ('href','src','poster') and v:self.paths.append(v)
with zipfile.ZipFile(archive) as z:
 assert z.testzip() is None
 names=z.namelist();parser=Links();parser.feed(z.read('review.html').decode())
 assert all(p in names for p in parser.paths),set(parser.paths)-set(names)
 assert len([p for p in names if '/parts/' in p and p.endswith('.png')])==48
 assert len([p for p in names if p.endswith('.mp4')])==9
 for char in ['profrod','mator','quackster']:
  kit=json.loads(z.read(char+'/kit.json'));assert len(kit['drawings'])==16
  for d in kit['drawings'].values():assert hashlib.sha256(z.read(char+'/'+d['file'])).hexdigest()==d['sha256']
report={'created':'2026-09-09','archive':archive.name,'bytes':archive.stat().st_size,'sha256':hashlib.sha256(archive.read_bytes()).hexdigest(),'members':len(names),'drawings':48,'characters':3,'sourceClips':6,'comparisonClips':3,'portableStaticReferences':len(parser.paths),'allManifestDrawingHashesExact':True,'zipIntegrity':True}
(root/'package-audit-canonical-fit-v2.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report))
