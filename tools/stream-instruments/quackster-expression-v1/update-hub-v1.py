# PROVES: The stable consumer hub resolves to the completed gown review and every payload exists.
# PAID-FAILURE: A new media directory is not a delivered review until the known entry point reaches it.
# proven-at: pending
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlparse, unquote
import json
hub=Path('/Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/consumer-review-v1.html')
backup=hub.with_name('consumer-review-before-quackster-expression-v1.html')
s=hub.read_text();before=len(s.splitlines())
anchor='<!-- Updated 2026-09-11: restored Quackster torso, loose sleeves and female eye styling. -->'
new='''<!-- Updated 2026-09-11: Quackster head tilts, blinks and bilateral foot taps. -->
<article style="max-width:1100px;margin:24px 0"><h2>Quackster · head, eyes and feet</h2><p>Her approved drawing now tilts its head, blinks twice and taps both feet alongside the arm gestures. The neck stays continuous. Use the timestamp buttons to inspect each movement.</p><p><a href="../quackster-expression-20260911-v1/review-v1/index.html">Open the expressive motion review</a> · <a download href="../quackster-expression-20260911-v1/review-v1/quackster-expression-v1.zip">Download SVG sources and all videos</a></p><video controls preload="metadata" src="../quackster-expression-20260911-v1/review-v1/quackster-smooth.mp4"></video><p><a download href="../quackster-expression-20260911-v1/review-v1/quackster-smooth.mp4">Download smooth motion</a> · <a download href="../quackster-expression-20260911-v1/review-v1/quackster-paper.mp4">Download paper motion</a> · <a download href="../quackster-expression-20260911-v1/review-v1/quackster-expression-closeups.mp4">Download head and feet closeups</a></p></article>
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
with Path('/Users/rodbot/Documents/SA_Media/rigging/quackster-expression-20260911-v1/hub-verification.json').open('x')as f:json.dump(result,f,indent=2)
print(json.dumps(result))
