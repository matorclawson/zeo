# PROVES: The portable package contains the complete authored kit and its local references.
# PAID-FAILURE: A ZIP link inside its own ZIP points to a missing recursive archive.
# proven-at: UNPROVEN until package audit and independent browser extraction checks.
from pathlib import Path
import hashlib,json,sys,zipfile
from html.parser import HTMLParser
root=Path(sys.argv[1]); archive=root/'ducktyper-whole-sleeve-revision-v1.zip'
assert not archive.exists()
html=(root/'review-v7.html').read_text()
anchor='<a class="button download" href="ducktyper-whole-sleeve-revision-v1.zip" download>Download all 3 kits</a>'
assert html.count(anchor)==1
portable=html.replace(anchor,'<span class="download muted">All three kits are included in this folder.</span>')
readme='''DuckTyper whole-sleeve and arm proportion revision — artwork review, 2026-09-09

Open review.html directly in a browser. No server or network is required.
The original appears beside natural and held cutout motion at matched total
height. Original pose and perspective are retained; this is not a likeness score.
The revised art removes ornamental connector stems. Clothing and shells overlap;
this package does not implement a physical male/female toy fitting.
Reference-comparison PNGs are included in each character directory.
ProfRod uses complete straight/bent sleeves with shoulder and wrist joints,
frontmost hands and a visible waistband/crotch. Mator upper/forearm shell sizes
are reduced; Quackster hands are enlarged with deeper cuff overlap.
Each character directory has 16 transparent PNG drawings, a transparent atlas,
the original generated atlas, the approved identity reference, kit.json with
pixel pivots and named parent sockets, and six assembled SVG/PNG poses.
Videos contains natural, cutout, and labeled comparison MP4s for all three.
The six source videos are silent 8-second motion studies at 24 fps.

The interactive workshop swaps hands, shows attachments, isolates parts,
switches ProfRod and Quackster sleeves, and exports a self-contained SVG of a selected pose.
ProfRod includes an alternate blinking head. Other expression sets are not
included in these base construction kits.

kit.json contract: drawing pivot and axis are normalized in source PNG space;
pivotPixels is the absolute source coordinate; scale is display size and
imageAngle aligns a drawing's attachment axis. Parts declare a parent part,
parent socket name, base angle, draw order and drawing variants. player.mjs
is the deterministic reference player used for the PNGs, videos and workshop.
The part drawings are new artwork. They are not recolored crops of the approved
flat reference. The imported magenta matte becomes alpha and component-owned
atlas slicing prevents neighbouring pieces entering a PNG.

The operator judges identity, joint appearance and timing. This is a complete
base-kit review package, not automatic canonical promotion or an episode-render
adapter. Existing approved episodes and their source videos remain intact.
Generation prompts are in generation.json and targeted-prompts.json; source and output hashes are in
import-report.json, video-report.json, correction-proof.json and qa-report.json. The archive hash is
supplied separately in package-audit-whole-sleeve-v1.json beside the ZIP.
'''
(root/'README.txt').write_text(readme)
excludes={'package-audit-v3.json','review-v7.html','package-audit-v2.json','review-v4.html','portable-profrod.png','portable-mator.png','portable-quackster.png','package-audit.json','package-audit-whole-sleeve-v1.json','review.html','review-v2.html','review-v3.html','review-desktop-initial.png','downloaded-review-pose.svg'}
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
(root/'package-audit-whole-sleeve-v1.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report))
