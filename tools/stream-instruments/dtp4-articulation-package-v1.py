# PROVES: The portable package contains the complete authored kit and its local references.
# PAID-FAILURE: A ZIP link inside its own ZIP points to a missing recursive archive.
# proven-at: UNPROVEN until package audit and independent browser extraction checks.
from pathlib import Path
import hashlib,json,sys,zipfile
from html.parser import HTMLParser
root=Path(sys.argv[1]); archive=root/'ducktyper-articulation-v1.zip'
assert not archive.exists()
html=(root/'review.html').read_text()
anchor='<a class="button download" href="ducktyper-articulation-v1.zip" download>Download all 3 kits</a>'
assert html.count(anchor)==1
portable=html.replace(anchor,'<span class="download muted">All three kits are included in this folder.</span>')
readme='''DuckTyper articulation correction — 2026-09-09

Open review.html without a server. All 49 transparent parts, three manifests, six eight-second 24fps source clips and three comparisons are included. Download links work offline.

ProfRod: separate neck, exposed waistband, corrected sleeve handedness and extended wrist attachments. Quackster: stable behind-cuff hands across every variant with cuff registration and increased clearance. Mator: forearms 20 percent smaller, hands 45 percent larger, boots facing consistently with the three-quarter stance.

corrections.json records assembly changes; generation.json records the built-in imagegen neck prompt and source. Previous identity drawings are preserved. kit.json is authoritative for artwork hashes and assembly. articulation-regression.json tests actual painted contact, unoccluded neck/waist/hand coverage, layer order at 2.85/4.60/6.19 and full motion containment. Prior fitting scores do not grade this correction. Human visual acceptance remains separate. Production canonical artwork is not replaced.
'''
(root/'README.txt').write_text(readme)
excludes={'review-v8.html','package-audit-v3.json','review.html','package-audit-v2.json','review-v4.html','portable-profrod.png','portable-mator.png','portable-quackster.png','package-audit.json','package-audit-articulation-v1.json','review.html','review-v2.html','review-v3.html','review-desktop-initial.png','downloaded-review-pose.svg'}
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
 assert len([p for p in names if '/parts/' in p and p.endswith('.png')])==49
 assert len([p for p in names if p.endswith('.mp4')])==9
 for char in ['profrod','mator','quackster']:
  kit=json.loads(z.read(char+'/kit.json'));assert len(kit['drawings'])==(17 if char=='profrod' else 16)
  for d in kit['drawings'].values():assert hashlib.sha256(z.read(char+'/'+d['file'])).hexdigest()==d['sha256']
report={'created':'2026-09-09','archive':archive.name,'bytes':archive.stat().st_size,'sha256':hashlib.sha256(archive.read_bytes()).hexdigest(),'members':len(names),'drawings':49,'characters':3,'sourceClips':6,'comparisonClips':3,'portableStaticReferences':len(parser.paths),'allManifestDrawingHashesExact':True,'zipIntegrity':True}
(root/'package-audit-articulation-v1.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report))
