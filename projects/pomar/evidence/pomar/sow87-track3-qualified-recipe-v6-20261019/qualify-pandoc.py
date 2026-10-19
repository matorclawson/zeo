# sow: pomar-SOW-87
from pathlib import Path,PurePosixPath
import hashlib,zipfile,json,subprocess,os,datetime
P=Path('tmp/heavy-work-20261017/track3-pandoc311-20261019').resolve()
archive=P/'pandoc-3.11-arm64-macOS.zip';expected='15806bedf9517bfead72e88fe6a6696635c3691efbb6e152173440e9c5bb50b4'
assert hashlib.sha256(archive.read_bytes()).hexdigest()==expected,'archive SHA mismatch'
with zipfile.ZipFile(archive) as z:
 entries=z.infolist();assert len(entries)<5000 and sum(i.file_size for i in entries)<300<<20
 for i in entries:
  p=PurePosixPath(i.filename);assert not p.is_absolute() and '..' not in p.parts
  # Other archive members are inventory only, never extracted or followed.
 names=[i for i in entries if i.filename.endswith('/bin/pandoc')];assert len(names)==1
 info=names[0];assert (info.external_attr>>16)&0o170000==0o100000,'selected member must be regular';b=z.read(info);assert len(b)==info.file_size and len(b)<200<<20
 binary=P/'pandoc-3.11';assert not binary.exists()
 with binary.open('xb') as f:f.write(b)
 # New task-local executable only; not a host install or existing permission change.
 binary.chmod(0o700)
env={'PATH':'/usr/bin:/bin','HOME':str(P),'LC_ALL':'C'}
version=subprocess.run([str(binary),'--version'],env=env,capture_output=True,timeout=10);assert version.returncode==0 and version.stdout.startswith(b'pandoc 3.11\n')
file=subprocess.run(['/usr/bin/file',str(binary)],capture_output=True,timeout=10)
otool=subprocess.run(['/usr/bin/otool','-L',str(binary)],capture_output=True,timeout=10)
record={'sow':'pomar-SOW-87','at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'source_url':'https://github.com/jgm/pandoc/releases/download/3.11/pandoc-3.11-arm64-macOS.zip','digest_source':'https://github.com/jgm/pandoc/releases/expanded_assets/3.11','archive_bytes':archive.stat().st_size,'archive_sha256':expected,'member':info.filename,'binary_path':str(binary),'binary_bytes':len(b),'binary_sha256':hashlib.sha256(b).hexdigest(),'version':version.stdout.decode(),'file':file.stdout.decode(),'otool_exit':otool.returncode,'dynamic_dependencies':otool.stdout.decode(),'scope':'Private task-local qualification; no host package/service/account/keychain or production-rendering change. ZIP othermembers not extracted. This is dependency verification, not a product gate.'}
Path('tmp/continuation-20261019/track3-delivery/pandoc311-qualified.json').write_text(json.dumps(record,indent=2)+'\n');print(json.dumps(record,indent=2))
