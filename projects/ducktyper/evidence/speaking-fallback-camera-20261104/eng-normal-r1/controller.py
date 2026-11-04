from pathlib import Path
import os,sys,subprocess,time,json,hashlib,socket
D=Path(__file__).parent;R=Path('/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio17-mobile-ingestion-20261104');B=Path('/Users/rodbot/zeo/seat-gates');tools=B/'zeomessenger/tools-v34r1'
assert socket.gethostname().startswith('ENG-UK') and os.getuid()==503
for name,sha in [('gate-bounded.py','83a9b8340ee3714e3786dc17d85e6e44e0767ddd91649d11879733c2d86c6a2d'),('gate-watchdog.py','b8992a54f633d7245356129562d2be0ef01e67ca6d1c725ad3b79cdcab837d8e')]:assert hashlib.sha256((tools/name).read_bytes()).hexdigest()==sha
assert not any((D/n).exists()for n in ['launcher.done','launcher-receipt.json','launcher.pgid','watchdog.fired'])
claims=[]
for p in B.glob('.cover-slot*/claim.json'):
 claims.append(json.loads(p.read_text()))
def rss(c):return float(c.get('rss_gib',c.get('RSS_GiB',c.get('rss_mib',0)/1024)))
assert sum(rss(c)for c in claims)+12<=40,'NORMAL_CAPACITY_NOT_AVAILABLE_NO_EXCEPTION'
assert not any(c.get('owner')=='ducktyper' for c in claims),'OWN_SEAT_CLAIM_ALREADY_EXISTS'
assert not any(14201 in(c.get('fixed_ports')or[]) for c in claims),'COMPOSE_PORT_ALREADY_CLAIMED'
p=subprocess.run(['/usr/sbin/lsof','-nP','-iTCP:14201','-sTCP:LISTEN'],capture_output=True,text=True);assert not p.stdout.strip(),'COMPOSE_PORT_ALREADY_BOUND'
slot=None
for suffix in ['']+['-'+str(i)for i in range(1,12)]:
 p=B/('.cover-slot'+suffix)
 try:p.mkdir(mode=0o700);slot=p;break
 except FileExistsError:pass
assert slot is not None,'NO_FREE_NORMAL_COVER_SLOT'
T=time.time();E=T+1800
reg={'owner':'ducktyper','repository':'rodriveracom/dt-animationstudio','id':'ducktyper-studio22-speaking-fallback-camera-20261104-r1','head':'8d226d349c7e1a81fe6a2da4d6e2d7a78e8f2767','actor':'Codex/OpenAI 01a101c7-a342-7001-9465-c67760e0c933','G':str(D),'authority':['msg-architect-arch-f2-after-count-pr-20261104','msg-dt-comic-slides-maintainer-dtcs-r128-count-working-gate-failed-compose-slot-settled-20261104'],'T0':T,'E':E,'max_end_epoch':E,'grace':10,'reserve':30,'T_stop':E-40,'rss_gib':12,'rss_mib':12288,'log_bytes':67108864,'disk_mib':8192,'cache_growth_mib':16384,'fixed_ports':[14201],'shared_database':None,'command':['git','-c','credential.helper=','-c','credential.helper=!gh auth git-credential','push','https://github.com/matorclawson/dt-animationstudio.git','refs/heads/ducktyper/speaking-fallback-camera-20261104:refs/heads/ducktyper/speaking-fallback-camera-20261104'],'source_mutations':0,'source_worktree':str(R/'ducktyper-dt-animationstudio'),'output_root':'/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio15-native-8a68-20261104/runtime-provision-output','host_sampling_seconds':2,'mode':'FRESH_NORMAL_F2_EXACT_HEAD_HOOK_AFTER_COUNT_SLOT_SETTLEMENT','old_worker_overrides':False,'capacity_exception':False,'prior_claimed_rss_gib':sum(rss(c)for c in claims),'outcomes':{'failure':'preserve hook/control/remote readback; preserve original F2 failure; no ordinary PR or automatic retry','pass':'require pinned active hook chain, pushed ref8d226d, fresh exact-head full isolation PASS, remote ref8d226d and clean source/control settlement; only then PR'}}
reg['worker_sha256']=hashlib.sha256((D/'worker.py').read_bytes()).hexdigest();reg['controller_sha256']=hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
(D/'registration.json').write_text(json.dumps(reg,indent=2)+'\n');(slot/'claim.json').write_text(json.dumps(reg,indent=2)+'\n')
(D/'tmp').mkdir(exist_ok=True)
# Bind the supported meter to the primary raw file BEFORE any producer starts.
(D/'full-verify.log').touch(exist_ok=False)
os.link(D/'full-verify.log',D/'gate.log')
a=(D/'full-verify.log').stat();b=(D/'gate.log').stat()
assert (a.st_dev,a.st_ino)==(b.st_dev,b.st_ino) and a.st_size==0
(D/'log-binding-prestart.json').write_text(json.dumps({'same_device_inode':True,'bytes':0,'before_watchdog_and_launcher':True,'raw':'full-verify.log','meter':'gate.log'},indent=2)+'\n')
env=os.environ.copy();env.pop('NODE_OPTIONS',None);env.pop('TASK_POSTIZ_CALIBRATION',None);env['TMPDIR']=env['TMP']=env['TEMP']=str(D/'tmp')
assert sum(rss(json.loads(p.read_text()))for p in B.glob('.cover-slot*/claim.json'))<=40,'CAPACITY_CHANGED_BEFORE_START'
w=subprocess.Popen(['/usr/bin/python3',str(tools/'gate-watchdog.py'),str(D),str(E)],env=env,stdout=(D/'watchdog.log').open('xb'),stderr=subprocess.STDOUT,start_new_session=True)
l=subprocess.Popen(['/usr/bin/python3',str(tools/'gate-bounded.py'),str(D),'--deadline-epoch',str(E),'--grace','10','--reserve','30','--rss-mib','12288','--log-bytes','67108864','--disk-mib','8192','--cache',str(R),'--cache-growth-mib','16384','--cache-poll','5','--watchdog-ready-timeout','5','--cmd','/usr/bin/python3',str(D/'worker.py')],env=env,stdout=(D/'launcher-original.log').open('xb'),stderr=subprocess.STDOUT,start_new_session=True)
(D/'controller-binding.json').write_text(json.dumps({'controller_pid':os.getpid(),'watchdog_pid':w.pid,'launcher_pid':l.pid,'E':E,'slot':str(slot)},indent=2)+'\n');reg.update(launcher_pid=l.pid,watchdog_pid=w.pid);(slot/'claim.json').write_text(json.dumps(reg,indent=2)+'\n')
lr=l.wait();wr=w.wait();receipt=json.loads((D/'launcher-receipt.json').read_text())if(D/'launcher-receipt.json').exists()else{}
settled=receipt.get('drain')=='clean' and(D/'launcher.done').exists()
if settled:
 (slot/'launcher-receipt.json').write_text(json.dumps(receipt,indent=2)+'\n');dest=B/'.cover-log'/reg['id'];assert not dest.exists();slot.rename(dest)
r={'launcher_exit':lr,'watchdog_exit':wr,'slot_settled':settled,'receipt':receipt};(D/'controller-result.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r));raise SystemExit(lr or wr)
