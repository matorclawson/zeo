# PROVES: The stable consumer hub resolves to the completed gown review and every payload exists.
# PAID-FAILURE: A new media directory is not a delivered review until the known entry point reaches it.
# proven-at: pending
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlparse, unquote
import json
hub=Path('/Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/consumer-review-v1.html')
backup=hub.with_name('consumer-review-before-quackster-sleeves-v1.html')
s=hub.read_text();before=len(s.splitlines())
anchor='<!-- Updated 2026-09-11: fuller Quackster gown and operator-approved Mator. -->'
new='''<!-- Updated 2026-09-11: restored Quackster torso, loose sleeves and female eye styling. -->
<article style="max-width:1100px;margin:24px 0"><h2>Quackster · loose sleeves, original torso</h2><p>Her original torso is restored. More cloth hangs beneath the sleeves, with a separate subtle eyelash study. Compare the sleeves and face closeups. Mator is the approved version.</p><p><a href="../quackster-loose-sleeves-20260911-v1/review-v1/index.html">Open the sleeve and face review</a> · <a download href="../quackster-loose-sleeves-20260911-v1/review-v1/quackster-loose-sleeves-v1.zip">Download SVG sources and all videos</a></p><video controls preload="metadata" src="../quackster-loose-sleeves-20260911-v1/review-v1/quackster-sleeves-before-after.mp4"></video><p><a download href="../quackster-loose-sleeves-20260911-v1/review-v1/quackster-smooth.mp4">Download Quackster motion</a> · <a download href="../quackster-loose-sleeves-20260911-v1/review-v1/quackster-sleeves-before-after.mp4">Download sleeve comparison</a></p></article>
'''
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
with Path('/Users/rodbot/Documents/SA_Media/rigging/quackster-loose-sleeves-20260911-v1/hub-verification.json').open('x')as f:json.dump(result,f,indent=2)
print(json.dumps(result))
