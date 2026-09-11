"""Container-only receipt read/write race review, independent of owner tests.
PROVES: ack/redelivery serialization and ack/recipient-rebind ordering.
PAID-FAILURE: unlocked read-check-save can overwrite a newer attempt.
proven-at: UNPROVEN until an isolated receipt is recorded.
"""
import json
import multiprocessing as mp
import tempfile
import traceback
from pathlib import Path
from zero_employee import relay
from zero_employee.scaffold import init_corpus

def fixture():
    root=Path(tempfile.mkdtemp(prefix="receipt-race-review-"))/"org"
    init_corpus(root)
    relay.register(root,seat="master",instance_id="sender",runtime="claude",thread_id="sender-a")
    relay.register(root,seat="sparring",instance_id="receiver",runtime="claude",thread_id="receiver-a")
    m=relay.send(root,from_instance="sender",to_instance="receiver",kind="canary",body="receipt race",message_id="msg_race")
    attempt=relay.begin_delivery_attempt(root,m.message_id)
    relay.mark_delivered(root,m.message_id,expected_attempt=attempt.delivery_attempts)
    return root,m.message_id,relay.load_instance(root,"receiver").runtime_address

def ack_child(root,mid,inc,boundary,ready,release,out,legacy=False):
    name="load_message" if boundary=="message" else "load_instance"
    original=getattr(relay,name)
    paused=False
    def pause(*args,**kwargs):
        nonlocal paused
        value=original(*args,**kwargs)
        if not paused and (boundary=="message" or len(args)>1 and args[1]=="receiver"):
            paused=True;ready.set()
            if not release.wait(20):raise RuntimeError("review release timeout")
        return value
    setattr(relay,name,pause)
    try:
        result=relay.ack(root,mid) if legacy else relay.ack_bound(root,mid,by_instance="receiver",expected_delivery_attempt=1)
        out.put({"ack":"accepted","receipt_incarnation":result.consumption_receipt_incarnation})
    except relay.RelayError as exc:out.put({"ack":"refused","reason":str(exc)})
    except BaseException as exc:
        out.put({"ack":"unexpected","reason":repr(exc)});raise

def mutate_child(root,mid,kind,done,out):
    try:
        if kind in ["redeliver","legacy_redeliver"]:
            attempt=relay.begin_delivery_attempt(root,mid)
            relay.mark_delivered(root,mid,expected_attempt=attempt.delivery_attempts)
        else:relay.register(root,seat="sparring",instance_id="receiver",runtime="claude",thread_id="receiver-b")
        out.put({"mutation":"completed"});done.set()
    except BaseException as exc:
        out.put({"mutation":"failed","reason":repr(exc)});done.set();raise

def case(kind):
    root,mid,inc=fixture()
    if kind=="legacy_redeliver":
        relay.ack_bound(root,mid,by_instance="receiver",expected_delivery_attempt=1)
    ready,release,done=mp.Event(),mp.Event(),mp.Event();out=mp.Queue()
    a=mp.Process(target=ack_child,args=(root,mid,inc,"message" if kind in ["redeliver","legacy_redeliver"] else "instance",ready,release,out,kind=="legacy_redeliver"))
    b=mp.Process(target=mutate_child,args=(root,mid,kind,done,out))
    a.start()
    try:
        assert ready.wait(10),"ack did not reach measured public read boundary"
        b.start()
        mutation_completed_before_release=done.wait(1)
        release.set()
        a.join(15);b.join(15)
        assert a.exitcode==0 and b.exitcode==0,("child exits",a.exitcode,b.exitcode)
        rows=[out.get(timeout=2),out.get(timeout=2)]
        ack=next(x for x in rows if "ack" in x)
        assert ack["ack"] in ["accepted","refused"],rows
        msg=relay.load_message(root,mid)
        if kind in ["redeliver","legacy_redeliver"]:
            assert msg.delivery_attempts==2,("ack overwrote redelivery",msg.model_dump(mode="json"))
            assert relay.acknowledgement_kind(msg)!="consumed",("stale ack certifies new attempt",rows)
        else:
            current=relay.load_instance(root,"receiver").runtime_address
            assert current!=inc,"rebind fixture did not change public address"
            if mutation_completed_before_release:
                assert ack["ack"]=="refused",("ack succeeded after rebind completed",rows)
        return {"mutation_completed_before_ack_release":mutation_completed_before_release,"results":rows}
    finally:
        release.set()
        for child in [a,b]:
            if child.pid is not None and child.is_alive():child.terminate();child.join(5)

results=[]
for kind in ["redeliver","rebind","legacy_redeliver"]:
    try:results.append({"case":kind,"outcome":"PASS","evidence":case(kind)})
    except Exception as exc:
        traceback.print_exc();results.append({"case":kind,"outcome":"FAIL","error":str(exc)})
    print(json.dumps(results[-1]),flush=True)
print(json.dumps({"receipt_race_review":results}),flush=True)
raise SystemExit(any(x["outcome"]!="PASS" for x in results))
