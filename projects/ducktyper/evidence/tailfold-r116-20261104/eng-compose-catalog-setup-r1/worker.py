from pathlib import Path
import os,subprocess,json,hashlib,socket,sys
D=Path(__file__).parent
S=Path('/Users/rodbot/zeo/seat-gates/.g/g.Tp9YcKkX/hook-store/trees/f8b66b08fa66-42063-mw2ip7ku')
assert socket.gethostname().startswith('ENG-UK') and os.getuid()==503
head=subprocess.check_output(['git','-C',str(S),'rev-parse','HEAD'],text=True).strip();assert head=='f8b66b08fa6609b21cf91d061fb6347a2d737272'
env=os.environ.copy();env.update(PATH='/Users/rodbot/zeo/seat-gates/zeo-rt/studio15-host-tools-20261104/node-v24.19.0/bin:/opt/homebrew/opt/make/libexec/gnubin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin',SA_OUTPUT_ROOT='/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio15-native-8a68-20261104/runtime-provision-output',SA_MEDIA_ROOT='/Users/rodbot/zeo/media-vault')
env.pop('NODE_OPTIONS',None)
(D/'node_modules').symlink_to(S/'node_modules',target_is_directory=True)
command=['node','--import','tsx',str(D/'diagnostic.mjs')]
with (D/'full-verify.log').open('wb') as log:
 p=subprocess.run(command,cwd=S,env=env,stdout=log,stderr=subprocess.STDOUT)
r={'kind':'ONE_CONTROLLED_CATALOG_RESPONSE_DIAGNOSTIC_NOT_FULL_OR_PRODUCTION','head':head,'exit':p.returncode,'command':command,'raw_sha256':hashlib.sha256((D/'full-verify.log').read_bytes()).hexdigest()}
(D/'full-gate-receipt.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r));raise SystemExit(p.returncode)
