from pathlib import Path
import os,subprocess,tempfile
w=Path(__file__).resolve().parent;s=w/'catalogue-source'
# macOS Unix sockets require a short spelling. Actual scratch stays in this
# workspace; only this newly created private alias directory lives in var/tmp.
with tempfile.TemporaryDirectory(prefix='pm-',dir='/private/var/tmp') as short:
 alias=Path(short)/'t';alias.symlink_to(w/'go-tmp',target_is_directory=True)
 env=dict(os.environ,GOMAXPROCS='2',GOTOOLCHAIN='local',GOFLAGS='-mod=readonly',TMPDIR=str(alias))
 args=['go','test','-p','2','-race','-count=1','./cmd/pomar']
 with (w/'catalogue-targeted-tests-short-path.log').open('wb') as out:
  r=subprocess.run(args,cwd=s,env=env,stdout=out,stderr=subprocess.STDOUT)
 (w/'catalogue-targeted-tests-short-path.exit').write_text(str(r.returncode)+'\n')
 print((w/'catalogue-targeted-tests-short-path.log').read_text())
 raise SystemExit(r.returncode)
