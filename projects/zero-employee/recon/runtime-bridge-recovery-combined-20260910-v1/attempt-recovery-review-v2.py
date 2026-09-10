"""Isolated attempt recovery review: real child lifetimes and actual replay CLI.
No live provider calls. Transport double records only actual tick effects.
"""
import json,os,sys,tempfile,subprocess,traceback
from pathlib import Path
from zero_employee import relay
from zero_employee.runtimes.codex import tick
from zero_employee.scaffold import init_corpus

def fixture():
    root=Path(tempfile.mkdtemp(prefix="attempt-recovery-"))/"org";init_corpus(root)
    relay.register(root,seat="master",instance_id="sender",runtime="codex",thread_id="sender-a")
    relay.register(root,seat="sparring",instance_id="receiver",runtime="codex",thread_id="receiver-a")
    m=relay.send(root,from_instance="sender",to_instance="receiver",kind="canary",body="recovery proof",message_id="msg_recovery")
    return root,m.message_id
def child_begin(root,mid):
    code="from pathlib import Path;import sys,json;from zero_employee import relay;print(relay.begin_delivery_attempt(Path(sys.argv[1]),sys.argv[2]).model_dump_json())"
    r=subprocess.run([sys.executable,"-c",code,str(root),mid],capture_output=True,text=True,timeout=15)
    assert r.returncode==0,(r.stdout,r.stderr)
    return json.loads(r.stdout)
def refuse(fn):
    try:fn()
    except relay.RelayError:return
    raise AssertionError("expected typed refusal")
class Transport:
    def __init__(self):self.effects=[]
    def deliver(self,thread,payload):self.effects.append({"thread":thread,"payload":payload})

def live_owner():
    root,mid=fixture();first=relay.begin_delivery_attempt(root,mid)
    assert relay.reclaim_expired_delivery_attempt(root,mid) is None
    refuse(lambda:relay.begin_delivery_attempt(root,mid))
    assert relay.load_message(root,mid).delivery_attempts==first.delivery_attempts
    return {"status":"in_flight"}
def departed_owner():
    root,mid=fixture();first=child_begin(root,mid)
    t=Transport();out=tick(root,t);after=relay.load_message(root,mid)
    assert after.delivery_attempt_status=="ambiguous",after.model_dump(mode="json")
    assert after.delivery_attempts==first["delivery_attempts"] and after.delivery_incarnation==first["delivery_incarnation"]
    assert not t.effects,"unknown outcome was automatically replayed"
    return {"tick":out,"status":after.delivery_attempt_status}
def late_completion():
    root,mid=fixture();child_begin(root,mid)
    relay.reclaim_expired_delivery_attempt(root,mid)
    relay.mark_delivered(root,mid,expected_attempt=1)
    receipt=relay.ack_bound(root,mid,by_instance="receiver",expected_delivery_attempt=1)
    assert relay.acknowledgement_kind(receipt)=="consumed"
    return {"receipt":"consumed"}
def stale_callback():
    root,mid=fixture();child_begin(root,mid);relay.reclaim_expired_delivery_attempt(root,mid)
    relay.authorize_replay_of_ambiguous(root,mid)
    second=relay.begin_delivery_attempt(root,mid)
    refuse(lambda:relay.mark_delivered(root,mid,expected_attempt=1))
    refuse(lambda:relay.mark_delivery_failed(root,mid,"late",expected_attempt=1))
    after=relay.load_message(root,mid)
    assert after.delivery_attempts==second.delivery_attempts==2 and after.delivery_attempt_status=="in_flight"
    return {"stale_completions":"refused"}
def actual_cli_replay_then_tick():
    root,mid=fixture();child_begin(root,mid);relay.reclaim_expired_delivery_attempt(root,mid)
    env=dict(os.environ);env.pop("ZEO_RELAY_ROOT",None)
    result=subprocess.run([sys.executable,"-m","zero_employee.cli","relay","replay-ambiguous","--root",str(root),"--message",mid],env=env,capture_output=True,text=True,timeout=15)
    assert result.returncode==0,(result.stdout,result.stderr)
    t=Transport();out=tick(root,t);after=relay.load_message(root,mid)
    assert len(t.effects)==1,("explicit replay CLI succeeded but subsequent tick sent nothing",result.stdout,out,after.model_dump(mode="json"))
    assert after.delivery_attempt_status=="delivered"
    return {"effects":len(t.effects),"tick":out}
def prelease_record_recovery():
    root,mid=fixture();child_begin(root,mid)
    path=relay.message_path(root,mid);record=json.loads(path.read_text())
    record.pop("delivery_attempt_owner",None);record.pop("delivery_attempt_lease_expires_at",None)
    path.write_text(json.dumps(record))
    t=Transport();out=tick(root,t);after=relay.load_message(root,mid)
    assert after.delivery_attempt_status=="ambiguous",("legacy in-flight record with no recovery metadata stranded",out,after.model_dump(mode="json"))
    assert after.delivery_attempts==1 and not t.effects
    return {"status":after.delivery_attempt_status}
results=[]
for case in [live_owner,departed_owner,late_completion,stale_callback,actual_cli_replay_then_tick,prelease_record_recovery]:
    try:results.append({"case":case.__name__,"outcome":"PASS","evidence":case()})
    except Exception as exc:
        traceback.print_exc();results.append({"case":case.__name__,"outcome":"FAIL","error":repr(exc)})
    print(json.dumps(results[-1]),flush=True)
print(json.dumps({"attempt_recovery_review":results}),flush=True)
raise SystemExit(any(r["outcome"]!="PASS" for r in results))
