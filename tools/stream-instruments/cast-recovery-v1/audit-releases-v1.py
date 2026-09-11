# PROVES: Every published cast ZIP matches local bytes; inventories hub destinations for recovery.
# PAID-FAILURE: Local media paths alone do not survive loss of the rendering machine.
# proven-at: pending durability audit
import hashlib,json,subprocess,sys,zipfile
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import urlparse,unquote
media=Path('/Users/rodbot/Documents/SA_Media/rigging');out=Path(sys.argv[1]);out.mkdir()
releases=json.loads(Path('/tmp/cast-recovery-releases-20260911-v1.json').read_text());releases=[r for r in releases if r['tag_name'].startswith(('quackster-','mator-','cast-','native-','profrod-'))]
paths=[Path(p)for p in subprocess.check_output(['rg','--files','-g','*.zip',str(media)],text=True).splitlines()];byname={}
for p in paths:byname.setdefault(p.name,[]).append(p)
archives=[];hashes={};published_members=set()
for r in releases:
 for a in r['assets']:
  if not a['name'].endswith('.zip'):continue
  matches=[]
  for p in byname.get(a['name'],[]):
   if p.stat().st_size!=a['size']:continue
   h=hashlib.file_digest(p.open('rb'),'sha256').hexdigest();hashes[str(p)]=h
   if 'sha256:'+h==a.get('digest'):matches.append(p)
  assert matches,('No matching local archive',r['tag_name'],a['name'])
  p=matches[0]
  with zipfile.ZipFile(p)as z:
   assert z.testzip()is None
   for n in z.namelist():
    if not n.endswith('/'):published_members.add(hashlib.sha256(z.read(n)).hexdigest())
   count=len(z.namelist())
  archives.append({'release':r['tag_name'],'releaseUrl':r['html_url'],'downloadUrl':a['browser_download_url'],'name':a['name'],'bytes':a['size'],'sha256':a['digest'].split(':')[1],'localArchive':str(p.relative_to(media)),'members':count,'crcVerified':True})
  print('Verified',a['name'],flush=True)
hub=media/'dtp4-20260909/consumer-review-v1.html'
class Links(HTMLParser):
 def __init__(self):super().__init__();self.paths=set()
 def handle_starttag(self,t,attrs):
  for k,v in attrs:
   if k in ('href','src','poster')and v and not urlparse(v).scheme and not v.startswith('#'):self.paths.add((hub.parent/unquote(v.split('#')[0])).resolve())
l=Links();l.feed(hub.read_text());targets=[]
archive_hashes={a['sha256']for a in archives}
for p in sorted(l.paths):
 assert p.is_file(),p
 h=hashes.get(str(p))or hashlib.file_digest(p.open('rb'),'sha256').hexdigest()
 targets.append({'path':str(p.relative_to(media)),'bytes':p.stat().st_size,'sha256':h,'publishedBytes':h in published_members or h in archive_hashes})
result={'date':'2026-09-11','mediaRoot':str(media),'releaseCount':len(releases),'publishedAssetCount':sum(len(r['assets'])for r in releases),'archives':archives,'hubTargets':targets,'hubSha256':hashlib.sha256(hub.read_bytes()).hexdigest()}
(out/'release-audit-v1.json').write_text(json.dumps(result,indent=2)+'\n')
(out/'consumer-review-snapshot-v1.html').write_bytes(hub.read_bytes())
missing=[t for t in targets if not t['publishedBytes']];print(json.dumps({'archives':len(archives),'hubTargets':len(targets),'notFoundInPublishedArchive':missing},indent=2))
