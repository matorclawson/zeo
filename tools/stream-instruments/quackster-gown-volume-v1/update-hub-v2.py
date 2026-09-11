# PROVES: The stable consumer hub resolves to the completed gown review and every payload exists.
# PAID-FAILURE: A new media directory is not a delivered review until the known entry point reaches it.
# proven-at: pending
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlparse, unquote
import json
hub=Path('/Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/consumer-review-v1.html')
backup=hub.with_name('consumer-review-before-quackster-gown-v1.html')
s=hub.read_text();before=len(s.splitlines())
anchor='<!-- Updated 2026-09-11: curved Mator cuffs and concealed wrist joins. -->'
new='''<!-- Updated 2026-09-11: fuller Quackster gown and operator-approved Mator. -->
<article style="max-width:1100px;margin:24px 0"><h2>Quackster · a looser gown</h2><p>More room through the chest and underarms, with the existing sleeves and hands retained. Compare the same movement before and after. Mator is the approved version.</p><p><a href="../quackster-gown-volume-20260911-v1/review-v3/index.html">Open the fuller gown review</a> · <a download href="../quackster-gown-volume-20260911-v1/review-v3/quackster-gown-volume-v1.zip">Download SVG sources and all videos</a></p><video controls preload="metadata" src="../quackster-gown-volume-20260911-v1/review-v3/quackster-gown-before-after.mp4"></video><p><a download href="../quackster-gown-volume-20260911-v1/review-v3/quackster-smooth.mp4">Download Quackster motion</a> · <a download href="../quackster-gown-volume-20260911-v1/review-v3/quackster-gown-before-after.mp4">Download gown comparison</a></p></article>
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
with Path('/Users/rodbot/Documents/SA_Media/rigging/quackster-gown-volume-20260911-v1/hub-verification.json').open('x')as f:json.dump(result,f,indent=2)
print(json.dumps(result))
