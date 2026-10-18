from pathlib import Path
import io,tarfile,json,hashlib,base64,shutil
w=Path(__file__).resolve().parent;d=w/'fd3-qualification';s=d/'source'
origin=Path('/Users/rodbot/zeo/code/profrod-peer-handoff-20261013/reviewed-fd3-25dfe971-v1')
for name in ['tooling-manifest.json','tooling-receipt.json','vitest-locked-darwin-arm64-v1.tar.gz']:
 shutil.copy2(origin/name,d/name)
m=json.loads((d/'tooling-manifest.json').read_text());lock=json.loads((s/'package-lock.json').read_text())
assert m['sourceCommit']=='25dfe9717ef330bd2e23d4ee6e78004841d7b085'
assert hashlib.sha256((s/'package-lock.json').read_bytes()).hexdigest()==m['packageLockSha256']=='c474db466bdc8da5148b60e6e907c77c6b2aebc159f194923b73d5818f87f75c'
archive=(d/'vitest-locked-darwin-arm64-v1.tar.gz').read_bytes()
assert hashlib.sha256(archive).hexdigest()=='76985b87f4a4cec8108830bf28ca7988f7b86df11a961369e33ceb095763d519' and len(archive)==7565562
packages={row['tarball']:row for row in m['packages']}
with tarfile.open(fileobj=io.BytesIO(archive),mode='r:gz') as outer:
 for member in outer:
  if member.isdir():continue
  assert member.isfile()
  if member.name=='package-lock.json':
   assert outer.extractfile(member).read()==(s/'package-lock.json').read_bytes();continue
  if member.name=='tooling-manifest.json':
   assert outer.extractfile(member).read()==(d/'tooling-manifest.json').read_bytes();continue
  assert member.name in packages,member.name
  row=packages.pop(member.name);key=row['key'];lp=lock['packages'][key]
  assert key.startswith('node_modules/') and not Path(key).is_absolute() and '..' not in Path(key).parts
  assert lp['version']==row['version'] and lp['resolved']==row['resolved'] and lp['integrity']==row['integrity']
  blob=outer.extractfile(member).read();assert len(blob)==row['bytes'] and hashlib.sha256(blob).hexdigest()==row['tarballSha256']
  algo,b64=row['integrity'].split('-',1);assert algo=='sha512' and hashlib.sha512(blob).digest()==base64.b64decode(b64)
  with tarfile.open(fileobj=io.BytesIO(blob),mode='r:gz') as package:
   for f in package:
    if f.isdir() and f.name.rstrip('/')==row['tarPrefix'].rstrip('/'):continue
    assert f.name.startswith(row['tarPrefix']),f.name
    rel=f.name[len(row['tarPrefix']):]
    if not rel:continue
    assert '..' not in Path(rel).parts and not Path(rel).is_absolute()
    p=s/key/rel;p.parent.mkdir(parents=True,exist_ok=True)
    if f.isdir():p.mkdir(exist_ok=True);continue
    assert f.isfile(),(member.name,f.name,'link/special file refused')
    body=package.extractfile(f).read()
    if p.exists():assert p.is_file() and not p.is_symlink() and p.read_bytes()==body,p
    else:p.write_bytes(body)
    p.chmod(0o755 if f.mode&0o111 else 0o644)
assert not packages,packages
print('PASS exact lock/51 packages/SHA512/SHA256; no install/lifecycle/network')
