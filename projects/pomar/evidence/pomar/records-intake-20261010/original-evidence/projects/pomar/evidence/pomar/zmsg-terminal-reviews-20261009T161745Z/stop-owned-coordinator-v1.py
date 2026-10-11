from pathlib import Path
import subprocess,datetime,json,os,signal,time,hashlib
p=Path(__file__).resolve().parent;old=p.parent/'peer-coordination-20261009T042209Z';exe=Path('/Users/rodbot/zeo/rt-operational-messaging-20261007/candidates/readonly-3158a52b-20261009-v1/zeo')
assert os.getuid()==503
assert hashlib.sha256(exe.read_bytes()).hexdigest()=='86fea90211a78637922ee6ede4d73dd3cd97eaf5b04541e464647d7a9d29a746'
args=[str(exe),'daemon','run','--runtime-root','/Users/rodbot/zeo/rt-operational-messaging-20261007/runtime','--development-message-bootstrap','--operator-socket','/private/var/zeo-rt-op-dev/operator.sock','--gateway-user','zeo-rt-op-dev','--gateway-command','zeo','--message-gateway-socket','/private/var/zeo-rt-msg-dev/message.sock','--message-gateway-user','zeo-rt-msg-dev','--pomar-development-socket','/Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/r7/host.sock']
def identity():
 env=dict(os.environ,LC_ALL='C')
 r=subprocess.run(['/bin/ps','-p','67578','-o','pid=,ppid=,uid=,lstart=,command='],env=env,text=True,capture_output=True)
 assert r.returncode==0 and not r.stderr
 text=r.stdout.strip();tokens=text.split();assert tokens[:3]==['67578','67577','503'];assert ' '.join(tokens[3:8])=='Fri Oct 9 06:49:07 2026';assert tokens[8:]==args
 return text
before=identity();assert not (old/'rt-owner-completion.json').exists()
inspect=subprocess.run(['/opt/homebrew/bin/python3','-I','/Users/Shared/zeo-rt-cold-owner-3158a52b-20261009-v5/owner-cold-start-v3.py','inspect'],text=True,capture_output=True,check=True)
(p/'owner-before-stop-inspect.txt').write_text(inspect.stdout)
x=json.loads(inspect.stdout[inspect.stdout.index('{'):]);assert x['coordinator']['recorded_pid']==67578 and x['coordinator']['recorded_lease_id']=='lease_86aa527ae5d4f29915b2' and x['coordinator']['fence']=='HELD';assert x['endpoints']==[]
assert 'operator.denied' in (p/'ans_cb910b8148653f2d.txt').read_text()
# This one owned coordinator implements NotifyContext(os.Interrupt, SIGTERM).
# No group-wide signal, launchd action, retry, forced kill or other PID.
identity();os.kill(67578,signal.SIGINT)
receipt={'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'before':before,'action':'one SIGINT to verified owned development coordinator67578','authorization':'operator resource release after completed bounded App follow-through','launchd_stop':False,'automatic_retry':False}
(p/'owner-stop-action.json').write_text(json.dumps(receipt,indent=2)+'\n')
for unused in range(50):
 if (old/'rt-owner-completion.json').exists():break
 time.sleep(.2)
receipt['completion_present']=(old/'rt-owner-completion.json').exists()
if receipt['completion_present']:receipt['completion']=json.loads((old/'rt-owner-completion.json').read_text());(p/'rt-owner-completion.json').write_bytes((old/'rt-owner-completion.json').read_bytes())
r=subprocess.run(['/bin/ps','-p','67578','-o','pid=,uid=,lstart=,command='],capture_output=True,text=True);receipt['post_ps']={'exit':r.returncode,'stdout':r.stdout,'stderr':r.stderr}
for name in ['/private/var/zeo-rt-op-dev/operator.sock','/private/var/zeo-rt-msg-dev/message.sock']:receipt.setdefault('post_sockets',{})[name]=os.path.lexists(name)
(p/'owner-stop-result.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps(receipt,indent=2))
