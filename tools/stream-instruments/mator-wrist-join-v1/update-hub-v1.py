# PROVES: The established consumer entry point leads to a complete local review and every linked payload exists.
# PAID-FAILURE: Delivering a new directory without updating the known entry point hides the work.
# proven-at: pending
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlparse, unquote
import json
hub=Path('/Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/consumer-review-v1.html')
backup=hub.with_name('consumer-review-before-mator-wrists-v1.html')
s=hub.read_text();before=len(s.splitlines())
anchor='<!-- Updated 2026-09-10: fixed shoulder mounts, complete gown contours and both Mator legs. -->'
new='<!-- Updated 2026-09-11: curved Mator cuffs and concealed wrist joins. -->\n<article style="max-width:1100px;margin:24px 0"><h2>Mator · curved wrist joins</h2><p>The forearms now end at the cuff instead of crossing the cream hands above the thumbs. The wrist closeup compares both sides through the same movement. Quackster retains his previous version.</p><p><a href="../mator-wrist-join-20260911-v1/review-v1/index.html">Open the wrist review</a> · <a download href="../mator-wrist-join-20260911-v1/review-v1/mator-wrist-join-v1.zip">Download SVG sources and all videos</a></p><video controls preload="metadata" src="../mator-wrist-join-20260911-v1/review-v1/mator-wrists-before-after.mp4"></video><p><a download href="../mator-wrist-join-20260911-v1/review-v1/mator-smooth.mp4">Download revised Mator motion</a> · <a download href="../mator-wrist-join-20260911-v1/review-v1/mator-wrists-before-after.mp4">Download wrist comparison</a></p></article>\n'
assert s.count(anchor)==1 and new not in s and not backup.exists()
candidate=s.replace(anchor,new+anchor)
class Links(HTMLParser):
 def __init__(self): super().__init__();self.paths=[]
 def handle_starttag(self,tag,attrs):
  for k,v in attrs:
   if k in ('href','src','poster') and v and not urlparse(v).scheme and not v.startswith('#'):self.paths.append(v)
p=Links();p.feed(candidate)
for x in p.paths:assert (hub.parent/unquote(x.split('#')[0])).resolve().is_file(),x
with backup.open('x') as f:f.write(s)
hub.write_text(candidate);after=len(candidate.splitlines());assert after>=before
result={'hub':str(hub),'backup':str(backup),'beforeLines':before,'afterLines':after,'localLinksVerified':len(p.paths)}
out=Path('/Users/rodbot/Documents/SA_Media/rigging/mator-wrist-join-20260911-v1/hub-verification.json')
with out.open('x')as f:json.dump(result,f,indent=2)
print(json.dumps(result))
