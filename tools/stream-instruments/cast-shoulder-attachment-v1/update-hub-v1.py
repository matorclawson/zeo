# PROVES: The established consumer entry point leads to a complete local review and every linked payload exists.
# PAID-FAILURE: Delivering a new directory without updating the known entry point hides the work.
# proven-at: pending
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlparse, unquote
import json
hub=Path('/Users/rodbot/Documents/SA_Media/rigging/dtp4-20260909/consumer-review-v1.html')
backup=hub.with_name('consumer-review-before-shoulder-attachment-v1.html')
s=hub.read_text();before=len(s.splitlines())
anchor='<!-- Updated 2026-09-10: clean Mator joint contours and a newly drawn Quackster canonical. -->'
new='''<!-- Updated 2026-09-10: fixed shoulder mounts, complete gown contours and both Mator legs. -->
<article style="max-width:1100px;margin:24px 0"><h2>Shoulder attachments · both Mator legs</h2><p>Mator’s orange mounting rings stay with the chassis while the round bearings and arms turn. Quackster’s sleeve no longer carries the stray tail stroke, and the exposed gown edge has its contour restored. Inspect Mator at 2.25 s and Quackster at 2.58 s; Mator moves the screen-right leg at 5.10 s, screen-left at 6.40 s, and both at 7.10 s.</p><p><a href="../cast-shoulder-attachment-20260910-v1/review-v2/index-v2.html">Open shoulder and leg review</a> · <a download href="../cast-shoulder-attachment-20260910-v1/review-v2/cast-shoulder-attachment-v1.zip">Download review, SVG sources and all videos</a></p><video controls preload="metadata" poster="../cast-shoulder-attachment-20260910-v1/review-v2/mator/smooth-0.png" src="../cast-shoulder-attachment-20260910-v1/review-v2/mator-smooth.mp4"></video><p><a download href="../cast-shoulder-attachment-20260910-v1/review-v2/mator-smooth.mp4">Download Mator motion</a> · <a download href="../cast-shoulder-attachment-20260910-v1/review-v2/quackster-smooth.mp4">Download Quackster motion</a></p></article>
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
out=Path('/Users/rodbot/Documents/SA_Media/rigging/cast-shoulder-attachment-20260910-v1/hub-verification.json')
with out.open('x')as f:json.dump(result,f,indent=2)
print(json.dumps(result))
