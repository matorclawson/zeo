from pathlib import Path
import subprocess,os,hashlib,json,shutil
run=Path(__file__).resolve().parent
root=run/'mutants';root.mkdir()
source='/Volumes/ZeoWork/zeroemployee/reference-consumer-176-qualified-source'
head='3c0308836c430ecedd6d5d5251b6f1394df8f11f'
archive=root/'source.tar'
archive.write_bytes(subprocess.check_output(['git','archive','--format=tar',head],cwd=source))
snapshot=root/'archive';snapshot.mkdir()
subprocess.run(['tar','-xf',str(archive),'-C',str(snapshot)],check=True)
node='/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node';npm='/Users/rodbot/.nvm/versions/node/v24.19.0/bin/npm'
config=root/'empty.npmrc';config.write_text('');globalconfig=root/'global.npmrc';globalconfig.write_text('')
env={**os.environ,'PATH':str(Path(node).parent)+':'+os.environ['PATH'],'TMPDIR':str(run/'tmp'),'npm_config_userconfig':str(config),'npm_config_globalconfig':str(globalconfig),'npm_config_cache':str(root/'npm-cache'),'npm_config_offline':'true','npm_config_ignore_scripts':'true','npm_config_audit':'false','npm_config_fund':'false'}
packs=root/'packs';packs.mkdir();files=[]
for directory in ['packages/publication-core','integrations/astro']:
 packed=json.loads(subprocess.check_output([npm,'pack','--json','--ignore-scripts','--pack-destination',str(packs)],cwd=snapshot/directory,env=env,text=True))
 files.append(str(packs/packed[0]['filename']))
consumer=root/'consumer';consumer.mkdir();(consumer/'package.json').write_text('{"private":true,"type":"module"}')
subprocess.run([npm,'install','--offline','--ignore-scripts','--no-audit','--no-fund',*files],cwd=consumer,env=env,check=True,capture_output=True)
shutil.copytree(snapshot/'examples/reference-astro/source',consumer/'source')
plan=consumer/'source/plan.mjs';original=plan.read_text();needle='length > 32';assert original.count(needle)==1
results=[]
for name,replacement in [('baseline',None),('remove-row-cap','false'),('weaken-row-cap-to33','length > 33')]:
 text=original if replacement is None else original.replace(needle,replacement)
 plan.write_text(text)
 command=[node,'--test','source/plan.test.mjs']
 r=subprocess.run(command,cwd=consumer,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
 (root/(name+'.log')).write_text(r.stdout);(root/(name+'.exit')).write_text(str(r.returncode)+'\n')
 if replacement is None:assert r.returncode==0,r.stdout
 else:
  assert r.returncode==1,r.stdout
  assert 'ERR_ASSERTION' in r.stdout and 'Missing expected exception' in r.stdout and '32-row bound accepts 32 valid rows' in r.stdout,r.stdout
 results.append({'name':name,'command':command,'exit':r.returncode,'sourcePlanSha256':hashlib.sha256(text.encode()).hexdigest(),'replacement':replacement,'classification':'positive baseline' if replacement is None else 'KILLED by named boundary assertion (not syntax/runtime crash)','logSha256':hashlib.sha256(r.stdout.encode()).hexdigest()})
 print(name+' rc='+str(r.returncode),flush=True)
report={'sow':'zeroemployee-SOW-176','head':head,'archiveSha256':hashlib.sha256(archive.read_bytes()).hexdigest(),'unmodifiedBaselineFirst':True,'results':results,'scope':'actual source-only installed-candidate assertions; no native enforcement proof'}
(run/'row-mutation-results.json').write_text(json.dumps(report,indent=2)+'\n')
shutil.rmtree(consumer)
print(json.dumps(report))
