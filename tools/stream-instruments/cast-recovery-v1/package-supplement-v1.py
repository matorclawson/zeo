# PROVES: Every consumer-hub target has exact bytes in a published archive or supplemental snapshot.
# PAID-FAILURE: Amended historical HTML and early production receipts remained machine-local.
# proven-at: pending upload verification
import hashlib,json,zipfile
from pathlib import Path

root=Path('/Users/rodbot/Documents/SA_Media/rigging/cast-recovery-20260911-v1')
media=root.parent
j=json.loads((root/'release-audit-v1.json').read_text())
missing=[t for t in j['hubTargets']if not t['publishedBytes']]
out=root/'cast-recovery-supplement-v1.zip'
assert not out.exists()
needed={t['sha256']for t in j['hubTargets']if t['publishedBytes']}
locations={}
for a in j['archives']:
    if a['sha256']in needed:
        locations[a['sha256']]={'release':a['release'],'asset':a['name'],'sha256':a['sha256'],'member':None}
    with zipfile.ZipFile(media/a['localArchive'])as z:
        for n in z.namelist():
            if n.endswith('/'):continue
            h=hashlib.sha256(z.read(n)).hexdigest()
            if h in needed and h not in locations:
                locations[h]={'release':a['release'],'asset':a['name'],'archiveSha256':a['sha256'],'member':n}
for t in j['hubTargets']:
    if t['publishedBytes']:t['recovery']=locations[t['sha256']]
    else:t['recovery']={'release':'quackster-expression-2026-09-11-v1','asset':out.name,'member':t['path']}
j['code']={
    'org':{'repo':'rodriveracom/org-zeroemployeeorg','branch':'principal/dtp4-authored-kits-20260909','sha':'caf90293cdb4cdea8fae5c6c3c9a70f6e31becbb'},
    'product':{'repo':'rodriveracom/ducktyper','branch':'principal/profrod-native-svg-20260910','sha':'fb4b2b0016d899b5d609c1a5ed6c6414d063d997'},
    'earlierProduct':{'branch':'principal/dtp4-limb-motion-20260909','sha':'fbc2086f55cc7efe76b067ad34861c4a75099f07'}}
(root/'recovery-manifest-v1.json').write_text(json.dumps(j,indent=2)+'\n')
readme='''CAST RECOVERY — 2026-09-11

Code and SOW history are committed in the repositories and branches recorded in recovery-manifest-v1.json. The renderer includes native SVG playback, character views/actions/equipment and continuous three-layer cardboard.

CURRENT VERSIONS
Quackster approved drawing: quackster-loose-sleeves-2026-09-11-v1 / quackster-loose-sleeves-v1.zip.
Quackster latest head/blink/feet motion: quackster-expression-2026-09-11-v1 / quackster-expression-v1.zip. Drawing approved; new motion awaits operator review.
Approved Mator: mator-wrist-join-2026-09-11-v1 / mator-wrist-join-v1.zip. Also retained in the latest Quackster archive.
Approved ProfRod with three-layer cardboard and world/prop examples: native-cardboard-layers-2026-09-10-v1 / native-cardboard-layers-v1.zip.

RESTORE A REVIEW
gh release download TAG --repo rodriveracom/ducktyper --pattern ARCHIVE.zip --dir DESTINATION
Compare its SHA256 with the manifest. Extract each archive into a separate directory and open its index.html. The latest Quackster review includes Mator and the ProfRod reference video. The localArchive field records where the ZIP was found on the original Mac; a publication-download directory is not an instruction to install there.

HISTORY
The manifest inventories 31 verified ZIPs across 27 releases and maps all 146 distinct consumer-hub destinations to exact archive/member bytes. The supplemental ZIP preserves the hub itself and 23 destinations whose exact bytes were not found in the existing source ZIPs, retaining paths relative to SA_Media/rigging. To reconstruct a historical destination, fetch the indicated asset and copy the indicated member to its recorded path after checking its SHA256. Some archived HTML expects adjacent files from its complete original review package. The manifest verifies the hub's direct destinations; it does not claim a standalone transitive reconstruction of every historical webpage.

Archived rejected studies are evidence, not approved designs. The ballooned Quackster torso and rigid collar experiments remain rejected. This is a delivery/source recovery set, not a copy of renderer caches, every exploratory frame, or environment credentials.
'''
(root/'RECOVERY-v1.txt').write_text(readme)
with zipfile.ZipFile(out,'x',zipfile.ZIP_DEFLATED)as z:
    for t in missing:z.write(media/t['path'],t['path'])
    z.write(media/'dtp4-20260909/consumer-review-v1.html','dtp4-20260909/consumer-review-v1.html')
    for name in ['recovery-manifest-v1.json','RECOVERY-v1.txt']:z.write(root/name,name)
with zipfile.ZipFile(out)as z:
    assert z.testzip()is None
    for t in missing:assert hashlib.sha256(z.read(t['path'])).hexdigest()==t['sha256']
result={'archive':out.name,'bytes':out.stat().st_size,'sha256':hashlib.sha256(out.read_bytes()).hexdigest(),'supplementalTargets':len(missing),'mappedHubTargets':len(j['hubTargets']),'members':len(missing)+3}
(root/'supplement-receipt-v1.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result))
