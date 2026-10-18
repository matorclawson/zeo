from pathlib import Path
import os,subprocess,hashlib,json,datetime
w=Path(__file__).resolve().parent;d=w/'fd3-qualification';s=d/'source'
node=Path('/Users/Shared/zeo-host-lock-handoff-20261008-9c21b2f3/node')
cli=w.parent/'diagnostic-signed-6e13-20261013/pomar'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(node)=='27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1'
assert sha(cli)=='1bd1a22100f70d8ff8294b7d000e81c29667fabba40ac701e8d4b6d7e316e402'
assert os.access(cli,os.X_OK)
for name in ['actual-fd3-test.log','actual-fd3-qualification.json']:
 p=d/name
 if p.exists():
  previous=d/(name+'.before-info-correction');assert not previous.exists();p.rename(previous)
env=dict(os.environ,PROFROD_TEST_POMAR_BINARY=str(cli),PATH=str(node.parent)+':/usr/bin:/bin:/usr/sbin:/sbin',TMPDIR=str(d/'fixture-tmp'))
(d/'fixture-tmp').mkdir(mode=0o700,exist_ok=True)
args=[str(node),str(s/'node_modules/vitest/vitest.mjs'),'run','scripts/content-tools/hetzner-release.test.mjs','--testNamePattern','uses the actual Pomar CLI to check original signed bytes and reject an edited reply','--environment=node','--pool=forks','--maxWorkers=1','--minWorkers=1','--no-file-parallelism','--reporter=verbose']
cli_before=sha(cli);node_before=sha(node)
started=datetime.datetime.now(datetime.timezone.utc).isoformat()
with (d/'actual-fd3-test.log').open('wb') as out:
 r=subprocess.run(args,cwd=s,env=env,stdout=out,stderr=subprocess.STDOUT,timeout=60)
record={'schema':'pomar.offline-fd3-qualification/v1','scope':'synthetic fixture interoperability only; not caller65020, Linux, signer/profile/consumer adoption or signed CI execution','source_commit':'25dfe9717ef330bd2e23d4ee6e78004841d7b085','source_tree':'ee58fe168fa02aaa7e643f53b2fa7107ba067a34','cli_source':'6e13c4fd6eaa85639de09bd0e2d0236fc1d40e25','cli_path':str(cli),'cli_sha256_before':cli_before,'cli_sha256_after':sha(cli),'cli_sha256':sha(cli),'node_path':str(node),'node_sha256_before':node_before,'node_sha256_after':sha(node),'node_sha256':sha(node),'node_version':subprocess.check_output([str(node),'--version'],text=True).strip(),'vitest_version':'3.2.7','host':subprocess.check_output(['/usr/sbin/scutil','--get','LocalHostName'],text=True).strip(),'os':subprocess.check_output(['/usr/bin/sw_vers'],text=True).strip(),'uid':os.getuid(),'account':subprocess.check_output(['/usr/bin/id','-un'],text=True).strip(),'started_at':started,'command':args,'cwd':str(s),'exit_code':r.returncode,'log_sha256':sha(d/'actual-fd3-test.log'),'production_changes':False,'dependencies':'51 public tarballs verified against original source lock SHA512; no npm install or lifecycle scripts'}
assert sha(cli)==cli_before and sha(node)==node_before
(d/'actual-fd3-qualification.json').write_text(json.dumps(record,indent=2)+'\n')
print((d/'actual-fd3-test.log').read_text());print(json.dumps(record,indent=2))
raise SystemExit(r.returncode)
